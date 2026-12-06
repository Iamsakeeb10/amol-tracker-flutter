import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/utils/time_display_helper.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../models/user_model.dart';
import '../../../../providers/auth_provider.dart';
import '../../../../providers/color_theme_provider.dart';
import '../../../../providers/leaderboard_provider.dart';
import '../../../../providers/locale_provider.dart';
import '../../../../providers/notification_provider.dart';
import '../../../../shared/widgets/app_scaffold.dart';
import '../../../../shared/widgets/card_container.dart';
import '../../../../shared/widgets/gender_selection_modal.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../../../shared/widgets/toggle_row.dart';
import '../../../widget/widget_pin_service.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _showInLeaderboard = true;
  bool _anonymousDisplay = false;
  String? _lastSyncedUid;
  String _version = '';

  @override
  void initState() {
    super.initState();
    AnalyticsService.instance.logScreenViewed('settings');
    _loadVersion();
  }

  Future<void> _loadVersion() async {
    final info = await PackageInfo.fromPlatform();
    if (mounted) {
      setState(() {
        _version = info.version;
      });
    }
  }

  Future<void> _setAnonymous(bool value) async {
    final uid = ref.read(authStateProvider).asData?.value?.uid;
    if (uid == null) return;
    setState(() => _anonymousDisplay = value);
    AnalyticsService.instance.logAnonymousModeChanged(enabled: value);
    AnalyticsService.instance.setAnonymousMode(value);
    await ref
        .read(firestoreServiceProvider)
        .updateUserDisplayFields(uid, isAnonymousDisplay: value);
    ref.invalidate(dailyLeaderboardProvider);
    ref.invalidate(weeklyLeaderboardProvider);
    ref.invalidate(streakLeaderboardProvider);
  }

  Future<void> _setShowOnLeaderboard(bool value) async {
    final uid = ref.read(authStateProvider).asData?.value?.uid;
    if (uid == null) return;
    final previous = _showInLeaderboard;
    setState(() => _showInLeaderboard = value);
    try {
      await ref
          .read(firestoreServiceProvider)
          .updateUserDisplayFields(uid, showOnLeaderboard: value);
      ref.invalidate(dailyLeaderboardProvider);
      ref.invalidate(weeklyLeaderboardProvider);
      ref.invalidate(streakLeaderboardProvider);
    } catch (_) {
      if (mounted) {
        setState(() => _showInLeaderboard = previous);
      }
    }
  }

  Future<void> _confirmSignOut() async {
    final l10n = AppLocalizations.of(context)!;
    final shouldSignOut = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.signOutTitle),
        content: Text(l10n.signOutConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(l10n.signOut),
          ),
        ],
      ),
    );
    if (shouldSignOut != true) return;
    await ref.read(authServiceProvider).signOut();
    if (!mounted) return;
    context.go(AppRoutes.signIn);
  }

  Future<void> _confirmDeleteAccount() async {
    final l10n = AppLocalizations.of(context)!;
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.deleteAccountTitle),
        content: Text(l10n.deleteAccountConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: TextButton.styleFrom(foregroundColor: AppColors.danger),
            child: Text(l10n.deleteAccount),
          ),
        ],
      ),
    );
    if (shouldDelete != true) return;
    if (!mounted) return;

    // Capture before async gaps (context may be stale after awaits)
    final navigator = Navigator.of(context, rootNavigator: true);
    final messenger = ScaffoldMessenger.of(context);
    final failedMsg = l10n.deleteAccountFailed;

    // Show loading indicator
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => const Center(child: CircularProgressIndicator()),
    );

    try {
      final authUid = ref.read(authStateProvider).asData?.value?.uid;
      if (authUid != null) {
        await ref.read(firestoreServiceProvider).deleteUserDoc(authUid);
      }
      await ref.read(authServiceProvider).deleteAccount();
      // Do NOT pop the dialog or navigate manually here.
      // deleteAccount() triggers a Firebase auth sign-out event, which causes
      // GoRouter's redirect guard to fire immediately and navigate to sign-in.
      // Calling navigator.pop() after that point crashes with !_debugLocked
      // because the navigator is already being disposed by the redirect.
    } catch (e) {
      // Only on failure: the navigator is still alive, safe to pop and show error.
      if (navigator.canPop()) {
        navigator.pop(); // dismiss loading dialog
      }
      messenger.showSnackBar(SnackBar(content: Text(failedMsg)));
    }
  }

  Future<void> _showThemeSheet() async {
    final l10n = AppLocalizations.of(context)!;
    // Select inside the sheet; apply after it fully closes so the MaterialApp
    // theme rebuild does not race with modal route disposal (which can leave
    // Settings / More in a broken layout state).
    final selected = await showModalBottomSheet<AppColorThemeId>(
      context: context,
      backgroundColor: AppColors.emeraldMid,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18.r)),
      ),
      builder: (ctx) {
        return Consumer(
          builder: (ctx, ref, _) {
            final themeId = ref.watch(colorThemeProvider);
            final maxListHeight = MediaQuery.sizeOf(ctx).height * 0.55;
            return SafeArea(
              top: false,
              child: Padding(
                padding: EdgeInsets.fromLTRB(18.w, 16.h, 18.w, 22.h),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.theme, style: AppTextStyles.headlineMedium(ctx)),
                    SizedBox(height: 16.h),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.cardDark,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(color: AppColors.cardBorder),
                      ),
                      constraints: BoxConstraints(maxHeight: maxListHeight),
                      child: ListView.separated(
                        shrinkWrap: true,
                        padding: EdgeInsets.zero,
                        itemCount: _themeOptions.length,
                        separatorBuilder: (_, _) => const Divider(height: 1),
                        itemBuilder: (_, i) {
                          final option = _themeOptions[i];
                          return _ThemeOptionTile(
                            title: _themeLabel(l10n, option.id),
                            selected: themeId == option.id,
                            swatchColors: option.swatchColors,
                            onTap: () => Navigator.pop(ctx, option.id),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );

    if (!mounted || selected == null) return;
    await ref.read(colorThemeProvider.notifier).setTheme(selected);
    AnalyticsService.instance.logColorThemeChanged(
      theme: selected.storageValue,
    );
  }

  Future<void> _showLanguageSheet() async {
    final l10n = AppLocalizations.of(context)!;
    final selected = await showModalBottomSheet<Locale>(
      context: context,
      backgroundColor: AppColors.emeraldMid,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18.r)),
      ),
      builder: (ctx) {
        return Consumer(
          builder: (ctx, ref, _) {
            final locale = ref.watch(localeProvider);
            return SafeArea(
              top: false,
              child: Padding(
                padding: EdgeInsets.fromLTRB(18.w, 16.h, 18.w, 22.h),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.language,
                      style: AppTextStyles.headlineMedium(ctx),
                    ),
                    SizedBox(height: 16.h),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.cardDark,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(color: AppColors.cardBorder),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ListTile(
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 16.w,
                            ),
                            leading: Icon(
                              Icons.language_outlined,
                              size: 20.r,
                              color: AppColors.gold,
                            ),
                            title: Text(
                              l10n.english,
                              style: AppTextStyles.bodyLarge(ctx),
                            ),
                            trailing: Icon(
                              locale.languageCode == 'en'
                                  ? Icons.radio_button_checked
                                  : Icons.radio_button_off,
                              color: locale.languageCode == 'en'
                                  ? AppColors.gold
                                  : AppColors.textMuted,
                            ),
                            onTap: () => Navigator.pop(ctx, const Locale('en')),
                          ),
                          const Divider(height: 1),
                          ListTile(
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 16.w,
                            ),
                            leading: Icon(
                              Icons.language_outlined,
                              size: 20.r,
                              color: AppColors.gold,
                            ),
                            title: Text(
                              l10n.bangla,
                              style: AppTextStyles.bodyLarge(ctx),
                            ),
                            trailing: Icon(
                              locale.languageCode == 'bn'
                                  ? Icons.radio_button_checked
                                  : Icons.radio_button_off,
                              color: locale.languageCode == 'bn'
                                  ? AppColors.gold
                                  : AppColors.textMuted,
                            ),
                            onTap: () => Navigator.pop(ctx, const Locale('bn')),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );

    if (!mounted || selected == null) return;
    await ref.read(localeProvider.notifier).setLocale(selected);
    AnalyticsService.instance.logLanguageChanged(
      language: selected.languageCode,
    );
  }

  Future<void> _showHomeWidgetSheet() async {
    final l10n = AppLocalizations.of(context)!;
    var isSubmitting = false;
    var showFallback = false;
    var statusMessage = '';

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.emeraldMid,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18.r)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            final isAndroid = Theme.of(ctx).platform == TargetPlatform.android;
            return Padding(
              padding: EdgeInsets.fromLTRB(18.w, 16.h, 18.w, 22.h),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.homeWidgetSetupTitle,
                    style: AppTextStyles.headlineMedium(ctx),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    l10n.homeWidgetSetupBody,
                    style: AppTextStyles.bodyMedium(
                      ctx,
                    ).copyWith(color: AppColors.textSecondary),
                  ),
                  SizedBox(height: 14.h),
                  if (isAndroid)
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: isSubmitting
                            ? null
                            : () async {
                                setModalState(() {
                                  isSubmitting = true;
                                  statusMessage = '';
                                });
                                final supported =
                                    await WidgetPinService.isPinSupported();
                                if (!supported) {
                                  setModalState(() {
                                    showFallback = true;
                                    statusMessage =
                                        l10n.homeWidgetUnsupportedMessage;
                                    isSubmitting = false;
                                  });
                                  return;
                                }

                                final requested =
                                    await WidgetPinService.requestPin();
                                setModalState(() {
                                  showFallback = !requested;
                                  statusMessage = requested
                                      ? l10n.homeWidgetPinRequested
                                      : l10n.homeWidgetPinFailed;
                                  isSubmitting = false;
                                });
                              },
                        icon: Icon(Icons.add_box_outlined, size: 18.r),
                        label: Text(l10n.homeWidgetAddButton),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.gold,
                          foregroundColor: AppColors.emeraldDeep,
                          textStyle: AppTextStyles.button(
                            ctx,
                          ).copyWith(color: AppColors.emeraldDeep),
                          padding: EdgeInsets.symmetric(vertical: 12.h),
                        ),
                      ),
                    )
                  else
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(12.r),
                      decoration: BoxDecoration(
                        color: AppColors.cardDark,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(color: AppColors.cardBorder),
                      ),
                      child: Text(
                        l10n.homeWidgetIosGuide,
                        style: AppTextStyles.bodyMedium(ctx),
                      ),
                    ),
                  if (statusMessage.isNotEmpty) ...[
                    SizedBox(height: 10.h),
                    Text(
                      statusMessage,
                      style: AppTextStyles.bodySmall(
                        ctx,
                      ).copyWith(color: AppColors.textSecondary),
                    ),
                  ],
                  if (showFallback || !isAndroid) ...[
                    SizedBox(height: 12.h),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(12.r),
                      decoration: BoxDecoration(
                        color: AppColors.cardDark,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(color: AppColors.goldBorder),
                      ),
                      child: Text(
                        l10n.homeWidgetFallbackSteps,
                        style: AppTextStyles.bodySmall(ctx),
                      ),
                    ),
                  ],
                ],
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _requestReview() async {
    final l10n = AppLocalizations.of(context)!;
    final inAppReview = InAppReview.instance;
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    try {
      debugPrint('[Rating] Checking if InAppReview is available...');
      final isAvailable = await inAppReview.isAvailable();
      debugPrint('[Rating] InAppReview available: $isAvailable');

      if (isAvailable) {
        debugPrint('[Rating] Attempting to request in-app review dialog...');
        await inAppReview.requestReview();
        debugPrint(
          '[Rating] requestReview completed (Note: dialog may not show if quota reached or on emulator).',
        );
      } else {
        debugPrint(
          '[Rating] In-app review unavailable, falling back to url launcher...',
        );
        final url = Uri.parse(
          'https://play.google.com/store/apps/details?id=com.shakib.amol.amol_tracker_app',
        );
        if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
          throw Exception('Could not launch $url');
        }
      }
    } catch (e, stack) {
      debugPrint('[Rating] Error occurred during review process: $e');
      debugPrint('[Rating] Stack trace: $stack');
      if (mounted) {
        scaffoldMessenger.showSnackBar(
          SnackBar(content: Text(l10n.rateAppError)),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final prefs = ref.watch(notificationPrefsProvider);
    final prefsNotifier = ref.read(notificationPrefsProvider.notifier);
    final me = ref.watch(currentUserProvider).asData?.value;
    final locale = ref.watch(localeProvider);
    final colorTheme = ref.watch(colorThemeProvider);
    final authUid = ref.watch(authStateProvider).asData?.value?.uid;
    if (me != null && _lastSyncedUid != authUid) {
      _showInLeaderboard = me.showOnLeaderboard;
      _anonymousDisplay = me.isAnonymousDisplay;
      _lastSyncedUid = authUid;
    }
    return AppScaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, size: 22.r),
          onPressed: () =>
              context.canPop() ? context.pop() : context.go('/more'),
        ),
        title: Text(
          l10n.settings,
          style: AppTextStyles.headlineMedium(context),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(0, 4.h, 0, 24.h),
        children: [
          SectionHeader(title: l10n.notificationsSection),
          CardContainer(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 4.h),
            child: Column(
              children: [
                ToggleRow(
                  icon: Icons.notifications_active_outlined,
                  title: l10n.morningNotification,
                  subtitle: formatBdTime(context, prefs.morningTime),
                  value: prefs.morningEnabled,
                  onChanged: (v) => prefsNotifier.setMorningEnabled(v),
                ),
                const Divider(),
                ToggleRow(
                  icon: Icons.wb_twighlight,
                  title: l10n.eveningNotification,
                  subtitle: formatBdTime(context, prefs.eveningTime),
                  value: prefs.eveningEnabled,
                  onChanged: (v) => prefsNotifier.setEveningEnabled(v),
                ),
                const Divider(),
                InkWell(
                  onTap: () => context.pushNamed('reminderTimes'),
                  borderRadius: BorderRadius.circular(12.r),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    child: Row(
                      children: [
                        Container(
                          width: 34.r,
                          height: 34.r,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: AppColors.iconWell,
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Icon(
                            Icons.schedule_outlined,
                            size: 16.r,
                            color: AppColors.gold,
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Text(
                            l10n.reminderTimes,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.bodyLarge(
                              context,
                            ).copyWith(fontSize: 14.sp),
                          ),
                        ),
                        SizedBox(width: 8.w),
                        ConstrainedBox(
                          constraints: BoxConstraints(maxWidth: 100.w),
                          child: Text(
                            formatBdTime(context, prefs.morningTime),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.end,
                            style: AppTextStyles.bodyMedium(
                              context,
                            ).copyWith(color: AppColors.textMuted),
                          ),
                        ),
                        SizedBox(width: 6.w),
                        Icon(
                          Icons.chevron_right,
                          color: AppColors.textMuted,
                          size: 18.r,
                        ),
                      ],
                    ),
                  ),
                ),
                const Divider(),
                ToggleRow(
                  icon: Icons.local_fire_department_outlined,
                  title: l10n.streakWarning,
                  subtitle: l10n.streakWarningSubtitle,
                  value: prefs.streakEnabled,
                  onChanged: (v) => prefsNotifier.setStreakEnabled(v),
                ),
                const Divider(),
                ToggleRow(
                  icon: Icons.group_outlined,
                  title: l10n.communityActivity,
                  subtitle: l10n.communityActivitySubtitle,
                  value: prefs.communityEnabled,
                  onChanged: (v) => prefsNotifier.setCommunityEnabled(v),
                ),
                const Divider(),
                InkWell(
                  onTap: () => context.push(AppRoutes.quietHours),
                  borderRadius: BorderRadius.circular(12.r),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    child: Row(
                      children: [
                        Container(
                          width: 34.r,
                          height: 34.r,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: AppColors.iconWell,
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Icon(
                            Icons.do_not_disturb_on_outlined,
                            size: 16.r,
                            color: AppColors.gold,
                          ),
                        ),
                        SizedBox(width: 12.w),
                        Expanded(
                          child: Text(
                            l10n.quietHours,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.bodyLarge(
                              context,
                            ).copyWith(fontSize: 14.sp),
                          ),
                        ),
                        SizedBox(width: 8.w),
                        ConstrainedBox(
                          constraints: BoxConstraints(maxWidth: 120.w),
                          child: Text(
                            '${formatBdTime(context, prefs.quietFrom)} — ${formatBdTime(context, prefs.quietTo)}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.end,
                            style: AppTextStyles.bodyMedium(
                              context,
                            ).copyWith(color: AppColors.textMuted),
                          ),
                        ),
                        SizedBox(width: 6.w),
                        Icon(
                          Icons.chevron_right,
                          color: AppColors.textMuted,
                          size: 18.r,
                        ),
                      ],
                    ),
                  ),
                ),
                const Divider(),
                NavRow(
                  icon: Icons.graphic_eq_outlined,
                  title: l10n.prayerAdhanReminder,
                  onTap: () => context.push(AppRoutes.prayerAdhan),
                ),
              ],
            ),
          ),
          SizedBox(height: 16.h),
          SectionHeader(title: l10n.privacySection),
          CardContainer(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 4.h),
            child: Column(
              children: [
                ToggleRow(
                  icon: Icons.leaderboard_outlined,
                  title: l10n.showOnLeaderboard,
                  value: me?.showOnLeaderboard ?? _showInLeaderboard,
                  onChanged: _setShowOnLeaderboard,
                ),
                const Divider(),
                ToggleRow(
                  icon: Icons.visibility_outlined,
                  title: l10n.showAnonymous,
                  subtitle: l10n.showAnonymousSubtitle,
                  value: me?.isAnonymousDisplay ?? _anonymousDisplay,
                  onChanged: _setAnonymous,
                ),
              ],
            ),
          ),
          SizedBox(height: 16.h),
          SectionHeader(title: l10n.personalizationSection),
          CardContainer(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 4.h),
            child: Column(
              children: [
                NavRow(
                  icon: Icons.palette_outlined,
                  title: l10n.theme,
                  trailing: _themeLabel(l10n, colorTheme),
                  onTap: _showThemeSheet,
                ),
                const Divider(),
                NavRow(
                  icon: Icons.person_outline_rounded,
                  title: l10n.settingsGender,
                  trailing: me?.gender != null
                      ? (me!.gender == 'male'
                            ? l10n.genderMale
                            : l10n.genderFemale)
                      : null,
                  onTap: () {
                    AnalyticsService.instance.logGenderSettingsOpened();
                    AnalyticsService.instance.logMessage(
                      'Gender settings opened',
                    );
                    showDialog<void>(
                      context: context,
                      barrierDismissible: true,
                      barrierColor: Colors.black.withValues(alpha: 0.54),
                      builder: (_) =>
                          const GenderSelectionModal(customSubtitle: ''),
                    );
                  },
                ),
                if (me?.amalProfile == UserAmalProfile.female) ...[
                  const Divider(),
                  ToggleRow(
                    icon: Icons.wb_twilight_rounded,
                    title: l10n.specialTimeToggleTitle,
                    subtitle: l10n.specialTimeToggleSubtitle,
                    value: me?.specialTimeActive ?? false,
                    onChanged: (v) async {
                      final authUid = ref
                          .read(authStateProvider)
                          .asData
                          ?.value
                          ?.uid;
                      if (authUid == null) return;
                      await ref
                          .read(firestoreServiceProvider)
                          .updateUserGenderPreferences(
                            authUid,
                            specialTimeActive: v,
                          );
                      ref.invalidate(currentUserProvider);
                    },
                  ),
                ],
              ],
            ),
          ),
          SizedBox(height: 16.h),
          SectionHeader(title: l10n.languageSection),
          CardContainer(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 4.h),
            child: Column(
              children: [
                NavRow(
                  icon: Icons.language_outlined,
                  title: l10n.language,
                  trailing: locale.languageCode == 'bn'
                      ? l10n.bangla
                      : l10n.english,
                  onTap: _showLanguageSheet,
                ),
              ],
            ),
          ),
          SizedBox(height: 16.h),
          SectionHeader(title: l10n.appSection),
          CardContainer(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 4.h),
            child: Column(
              children: [
                NavRow(
                  icon: Icons.widgets_outlined,
                  title: l10n.homeWidgetSettingsTitle,
                  trailing: l10n.homeWidgetSettingsSubtitle,
                  onTap: _showHomeWidgetSheet,
                ),
                const Divider(),
                NavRow(
                  icon: Icons.favorite_outline_rounded,
                  title: l10n.donateMoreTitle,
                  subtitle: l10n.donateMoreSubtitle,
                  onTap: () {
                    AnalyticsService.instance.logFeatureTapped(
                      'donate',
                      screen: 'settings',
                    );
                    context.push(AppRoutes.donate);
                  },
                ),
                const Divider(),
                NavRow(
                  icon: Icons.star_outline_rounded,
                  title: l10n.rateApp,
                  subtitle: l10n.rateAppSubtitle,
                  onTap: _requestReview,
                ),
                const Divider(),
                NavRow(
                  icon: Icons.chat_bubble_outline_rounded,
                  title: l10n.sendFeedback,
                  subtitle: l10n.sendFeedbackSubtitle,
                  onTap: () => context.push(AppRoutes.feedback),
                ),
                const Divider(),
                NavRow(
                  icon: Icons.description_outlined,
                  title: l10n.termsAndConditions,
                  onTap: () => launchUrl(
                    Uri.parse(
                      'https://iamsakeeb10.github.io/amol-tracker-legal/terms_conditions.html',
                    ),
                  ),
                ),
                const Divider(),
                NavRow(
                  icon: Icons.privacy_tip_outlined,
                  title: l10n.privacyPolicy,
                  onTap: () => launchUrl(
                    Uri.parse(
                      'https://iamsakeeb10.github.io/amol-tracker-legal/privacy_policy.html',
                    ),
                  ),
                ),
                const Divider(),
                NavRow(
                  icon: Icons.delete_forever_outlined,
                  title: l10n.deleteAccount,
                  destructiveColor: AppColors.danger,
                  onTap: _confirmDeleteAccount,
                ),
                const Divider(),
                NavRow(
                  icon: Icons.logout_rounded,
                  title: l10n.signOut,
                  destructiveColor: AppColors.danger,
                  onTap: _confirmSignOut,
                ),
              ],
            ),
          ),
          if (_version.isNotEmpty) ...[
            SizedBox(height: 24.h),
            Center(
              child: Text(
                l10n.appVersion(_version),
                style: AppTextStyles.bodyMedium(
                  context,
                ).copyWith(color: AppColors.textMuted),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

String _themeLabel(AppLocalizations l10n, AppColorThemeId id) {
  switch (id) {
    case AppColorThemeId.primary:
      return l10n.themePrimary;
    case AppColorThemeId.greenish:
      return l10n.themeGreenish;
    case AppColorThemeId.sage:
      return l10n.themeSage;
    case AppColorThemeId.mist:
      return l10n.themeMist;
    case AppColorThemeId.lavender:
      return l10n.themeLavender;
    case AppColorThemeId.midnight:
      return l10n.themeMidnight;
    case AppColorThemeId.paper:
      return l10n.themePaper;
    case AppColorThemeId.charcoal:
      return l10n.themeCharcoal;
  }
}

class _ThemePickerOption {
  const _ThemePickerOption({
    required this.id,
    required this.swatchColors,
  });

  final AppColorThemeId id;
  final List<Color> swatchColors;
}

const _themeOptions = <_ThemePickerOption>[
  _ThemePickerOption(
    id: AppColorThemeId.primary,
    swatchColors: [
      Color(0xFFFFF9F0),
      Color(0xFFFFF3DE),
      Color(0xFF093033),
      Color(0xFFF8E5C0),
    ],
  ),
  _ThemePickerOption(
    id: AppColorThemeId.greenish,
    swatchColors: [
      Color(0xFF0D3D2E),
      Color(0xFF1A5C42),
      Color(0xFFC9A84C),
      Color(0xFFF5DFA0),
    ],
  ),
  _ThemePickerOption(
    id: AppColorThemeId.sage,
    swatchColors: [
      Color(0xFFF3F6F1),
      Color(0xFFE8EFE4),
      Color(0xFF1F3D2B),
      Color(0xFFD9E5D3),
    ],
  ),
  _ThemePickerOption(
    id: AppColorThemeId.mist,
    swatchColors: [
      Color(0xFFF4F7F9),
      Color(0xFFE8EEF3),
      Color(0xFF1E3A4C),
      Color(0xFFD6E2EB),
    ],
  ),
  _ThemePickerOption(
    id: AppColorThemeId.lavender,
    swatchColors: [
      Color(0xFFF7F5FA),
      Color(0xFFEEEAF5),
      Color(0xFF3B2F5C),
      Color(0xFFE0D9EE),
    ],
  ),
  _ThemePickerOption(
    id: AppColorThemeId.midnight,
    swatchColors: [
      Color(0xFF111A1F),
      Color(0xFF1A2730),
      Color(0xFFD9B77A),
      Color(0xFFEFD9AE),
    ],
  ),
  _ThemePickerOption(
    id: AppColorThemeId.paper,
    swatchColors: [
      Color(0xFFF5EDDF),
      Color(0xFFEBE1CF),
      Color(0xFF3F2A1D),
      Color(0xFFE0D2B8),
    ],
  ),
  _ThemePickerOption(
    id: AppColorThemeId.charcoal,
    swatchColors: [
      Color(0xFF141618),
      Color(0xFF1E2228),
      Color(0xFFB7C0CC),
      Color(0xFFD5DCE4),
    ],
  ),
];

class _ThemeOptionTile extends StatelessWidget {
  const _ThemeOptionTile({
    required this.title,
    required this.selected,
    required this.swatchColors,
    required this.onTap,
  });

  final String title;
  final bool selected;
  final List<Color> swatchColors;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = swatchColors.take(4).toList(growable: false);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Row(
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (var i = 0; i < colors.length; i++)
                  Container(
                    width: 10.r,
                    height: 10.r,
                    margin: EdgeInsets.only(
                      right: i == colors.length - 1 ? 0 : 2.w,
                    ),
                    decoration: BoxDecoration(
                      color: colors[i],
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.textMuted.withValues(alpha: 0.35),
                        width: 0.5,
                      ),
                    ),
                  ),
              ],
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.bodyLarge(context),
              ),
            ),
            SizedBox(width: 8.w),
            Icon(
              selected ? Icons.radio_button_checked : Icons.radio_button_off,
              color: selected ? AppColors.gold : AppColors.textMuted,
              size: 22.r,
            ),
          ],
        ),
      ),
    );
  }
}
