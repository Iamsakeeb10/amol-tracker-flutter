import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'dart:io' show Platform;

import 'core/router/router.dart';
import 'core/router/safe_back_button_dispatcher.dart';
import 'core/services/analytics_service.dart';
import 'core/services/background_cleanup_service.dart';
import 'core/services/islamic_date_service.dart';
import 'core/services/notification_service.dart';
import 'core/theme/app_palette.dart';
import 'core/theme/colors.dart';
import 'core/theme/theme.dart';
import 'features/badges/presentation/widgets/badge_celebration_overlay.dart';
import 'features/syllabus/presentation/widgets/lms_level_up_overlay.dart';
import 'l10n/app_localizations.dart';
import 'providers/amal_fields_provider.dart';
import 'providers/amal_provider.dart';
import 'providers/auth_provider.dart';
import 'providers/badge_celebration_provider.dart';
import 'providers/color_theme_provider.dart';
import 'providers/date_provider.dart';
import 'providers/history_provider.dart';
import 'providers/locale_provider.dart';

class AmolTrackerApp extends ConsumerStatefulWidget {
  const AmolTrackerApp({super.key});

  @override
  ConsumerState<AmolTrackerApp> createState() => _AmolTrackerAppState();
}

class _AmolTrackerAppState extends ConsumerState<AmolTrackerApp>
    with WidgetsBindingObserver {
  late final GoRouter _router;
  late final SafeBackButtonDispatcher _backButtonDispatcher;
  Timer? _midnightRolloverTimer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    final setup = buildAppRouter();
    _router = setup.router;
    _backButtonDispatcher = setup.backButtonDispatcher;
    unawaited(_initNotifications());
    unawaited(_setupCustomAnalyticsKeys());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      FlutterNativeSplash.remove();
      unawaited(ref.read(appBootstrapProvider.future));
      _scheduleSmartReminders();
      _scheduleMidnightRollover();
    });
  }

  Future<void> _setupCustomAnalyticsKeys() async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      final locale = Platform.localeName;
      final lang = ref.read(localeProvider).languageCode;
      await AnalyticsService.instance.setCustomKeys(
        appVersion: packageInfo.version,
        buildNumber: packageInfo.buildNumber,
        language: lang,
        deviceLocale: locale,
      );
    } catch (_) {}
  }

  Future<void> _initNotifications() async {
    await NotificationService.instance.initialize(
      onDeepLink: (route) {
        if (!mounted) return;
        _router.go(route);
      },
    );
  }

  Future<void> _onAppResumed() async {
    final previousDate = ref.read(currentHijriDateProvider);
    ref.invalidate(currentHijriDateProvider);
    final nextDate = ref.read(currentHijriDateProvider);
    if (previousDate != nextDate) {
      final uid = ref.read(currentUserProvider).asData?.value?.uid;
      if (uid != null) {
        unawaited(ref.read(amalProvider(uid).notifier).reloadForNewDay());
      }
    }
    await NotificationService.instance.rescheduleAll();
    _scheduleSmartReminders();
    _scheduleMidnightRollover();
    if (!mounted) return;
    ref.read(badgeCelebrationProvider.notifier).retryPendingWrites();
    ref.read(amalFieldsProvider.notifier).refreshIfStale();
    unawaited(BackgroundCleanupService.runIfDue());
  }

  void _scheduleMidnightRollover() {
    _midnightRolloverTimer?.cancel();

    try {
      final now = IslamicDateService.nowInBD();
      final nextMidnight = DateTime(now.year, now.month, now.day).add(const Duration(days: 1));
      final delay = nextMidnight.difference(now);

      if (delay.isNegative || delay.inHours > 25) return;

      _midnightRolloverTimer = Timer(delay, _onMidnightRollover);
    } catch (_) {}
  }

  Future<void> _onMidnightRollover() async {
    if (!mounted) return;
    final previousDate = ref.read(currentHijriDateProvider);
    ref.invalidate(currentHijriDateProvider);
    final nextDate = ref.read(currentHijriDateProvider);
    if (previousDate != nextDate) {
      final uid = ref.read(currentUserProvider).asData?.value?.uid;
      if (uid != null) {
        unawaited(ref.read(amalProvider(uid).notifier).reloadForNewDay());
      }
    }
    if (!mounted) return;
    ref.read(badgeCelebrationProvider.notifier).retryPendingWrites();
    unawaited(BackgroundCleanupService.runIfDue());
    // Force bypass the 5-minute cooldown: midnight rollover is an explicit
    // scheduled trigger that must always re-register tomorrow's reminders.
    await NotificationService.instance.rescheduleAll(force: true);
    if (!mounted) return;
    _scheduleSmartReminders();
    _scheduleMidnightRollover();
  }

  void _scheduleSmartReminders() {
    final user = ref.read(currentUserProvider).asData?.value;
    if (user == null) return;
    final locale = ref.read(localeProvider).languageCode;
    // Use the same live streak source as the home screen, bottom sheet,
    // and profile screens. Fall back to Firestore only if the provider
    // hasn't loaded yet.
    final liveStreak = ref.read(liveStreakProvider).value;
    final currentStreak = liveStreak ?? user.currentStreak;
    unawaited(
      NotificationService.instance.scheduleSmartReminders(
        uid: user.uid,
        currentStreak: currentStreak,
        lastLogDate: user.lastLogDate,
        locale: locale,
      ),
    );
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.resumed) {
      unawaited(_onAppResumed());
    }
  }

  @override
  void dispose() {
    _midnightRolloverTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    NotificationService.instance.dispose();
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Listen to auth state changes to set analytics user ID.
    ref.listen(authStateProvider, (prev, next) {
      final user = next.asData?.value;
      if (user != null) {
        AnalyticsService.instance.setUserIdentifier(user.uid);
      } else {
        AnalyticsService.instance.setUserIdentifier('');
      }
    });

    final locale = ref.watch(localeProvider);
    final colorTheme = ref.watch(colorThemeProvider);
    final palette = colorTheme.palette;
    AppColors.apply(palette);
    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      debugShowCheckedModeBanner: false,
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: AppTheme.build(context, locale: locale, palette: palette),
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
          child: LmsLevelUpHost(
            child: BadgeCelebrationHost(child: child!),
          ),
        );
      },
      routeInformationProvider: _router.routeInformationProvider,
      routeInformationParser: _router.routeInformationParser,
      routerDelegate: _router.routerDelegate,
      backButtonDispatcher: _backButtonDispatcher,
    );
  }
}
