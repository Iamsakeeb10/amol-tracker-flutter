import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/services/islamic_date_service.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../providers/auth_provider.dart';
import '../../../../providers/leaderboard_provider.dart';
import '../../../../shared/widgets/avatar_chip.dart';
import '../../../../shared/widgets/card_container.dart';

/// Full-width auto-advancing carousel for today, week, month, and streak
/// top performers.
class HomeTopPerformers extends ConsumerStatefulWidget {
  const HomeTopPerformers({super.key});

  @override
  ConsumerState<HomeTopPerformers> createState() => _HomeTopPerformersState();
}

class _HomeTopPerformersState extends ConsumerState<HomeTopPerformers> {
  static const int _pageCount = 4;
  /// Large multiple of page count so we always animate forward (never reverse).
  static const int _initialPage = 1000;
  static const Duration _autoAdvanceInterval = Duration(seconds: 7);
  static const Duration _pageAnimDuration = Duration(milliseconds: 560);

  late final PageController _pageController;
  Timer? _autoTimer;
  int _logicalIndex = 0;
  bool _userInteracting = false;
  bool _autoAdvanceArmed = false;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _initialPage);
  }

  @override
  void dispose() {
    _autoTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  bool _isSettled(AsyncValue<List<LeaderboardEntry>> value) =>
      !value.isLoading;

  void _syncAutoAdvance({
    required AsyncValue<List<LeaderboardEntry>> daily,
    required AsyncValue<List<LeaderboardEntry>> weekly,
    required AsyncValue<List<LeaderboardEntry>> monthly,
    required AsyncValue<List<LeaderboardEntry>> streak,
  }) {
    final ready = _isSettled(daily) &&
        _isSettled(weekly) &&
        _isSettled(monthly) &&
        _isSettled(streak);
    if (ready && !_autoAdvanceArmed) {
      _autoAdvanceArmed = true;
      _startAutoAdvance();
    } else if (!ready && _autoAdvanceArmed) {
      _autoAdvanceArmed = false;
      _autoTimer?.cancel();
    }
  }

  void _startAutoAdvance() {
    _autoTimer?.cancel();
    if (!_autoAdvanceArmed) return;
    _autoTimer = Timer.periodic(_autoAdvanceInterval, (_) {
      if (!mounted ||
          _userInteracting ||
          !_autoAdvanceArmed ||
          !_pageController.hasClients) {
        return;
      }
      // Always step forward so wrap from streak → today loops visually.
      final current =
          (_pageController.page ?? _pageController.initialPage).round();
      final next = current + 1;
      _pageController.animateToPage(
        next,
        duration: _pageAnimDuration,
        curve: Curves.easeInOutCubic,
      );
    });
  }

  void _onPageChanged(int index) {
    setState(() => _logicalIndex = index % _pageCount);
    if (!_userInteracting && _autoAdvanceArmed) {
      _startAutoAdvance();
    }
  }

  bool _onScrollNotification(ScrollNotification notification) {
    if (notification is ScrollStartNotification &&
        notification.dragDetails != null) {
      _userInteracting = true;
      _autoTimer?.cancel();
    } else if (notification is ScrollEndNotification) {
      if (_userInteracting) {
        _userInteracting = false;
        if (_autoAdvanceArmed) _startAutoAdvance();
      }
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final dailyAsync = ref.watch(dailyLeaderboardProvider);
    final weeklyAsync = ref.watch(weeklyLeaderboardProvider);
    final monthlyAsync = ref.watch(monthlyLeaderboardProvider);
    final streakAsync = ref.watch(streakLeaderboardProvider);
    final authUid = ref.watch(authStateProvider).asData?.value?.uid;
    final languageCode = Localizations.localeOf(context).languageCode;
    final currentMonthName = IslamicDateService.getCurrentHijriMonthName(
      languageCode: languageCode,
    );

    final slides = <_PerformerSlide>[
      _PerformerSlide(
        title: l10n.todayTop,
        badgeLabel: l10n.todayLabel,
        asyncData: dailyAsync,
        scoreSuffix: l10n.pointsAbbr,
        leaderboardTabIndex: 2,
      ),
      _PerformerSlide(
        title: l10n.weekTop,
        badgeLabel: l10n.weekly,
        asyncData: weeklyAsync,
        scoreSuffix: l10n.pointsAbbr,
        leaderboardTabIndex: 0,
      ),
      _PerformerSlide(
        title: l10n.monthTop,
        badgeLabel: currentMonthName,
        asyncData: monthlyAsync,
        scoreSuffix: l10n.pointsAbbr,
        leaderboardTabIndex: 1,
      ),
      _PerformerSlide(
        title: l10n.streakTop,
        badgeLabel: l10n.streak,
        asyncData: streakAsync,
        scoreSuffix: l10n.historyDays,
        leaderboardTabIndex: 3,
      ),
    ];

    // Arm auto-advance only after all slides have settled (not mid-load).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _syncAutoAdvance(
        daily: dailyAsync,
        weekly: weeklyAsync,
        monthly: monthlyAsync,
        streak: streakAsync,
      );
    });

    // Title + gap + max(name, Me chip) + score gap + score; avatar 36.
    // Me chip: 8.sp + 1.h*2. Extra buffer covers font metrics / ScreenUtil rounding
    // that previously overflowed by <1px under a tight height.
    final nameLineHeight = math.max(15.sp, 8.sp + 2.h);
    final textBlockHeight =
        12.sp + 3.h + nameLineHeight + 3.h + 2 + 12.sp;
    final carouselHeight =
        14.h * 2 + math.max(36.r, textBlockHeight) + 4.h + 2.h;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: carouselHeight,
          child: NotificationListener<ScrollNotification>(
            onNotification: _onScrollNotification,
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: _onPageChanged,
              itemBuilder: (context, index) {
                final slide = slides[index % _pageCount];
                return _PerformerCard(
                  title: slide.title,
                  badgeLabel: slide.badgeLabel,
                  asyncData: slide.asyncData,
                  scoreSuffix: slide.scoreSuffix,
                  currentUserId: authUid,
                  onTap: () => context.push(
                    AppRoutes.leaderboard,
                    extra: slide.leaderboardTabIndex,
                  ),
                );
              },
            ),
          ),
        ),
        SizedBox(height: 8.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_pageCount, (i) {
            final isActive = i == _logicalIndex;
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 3.w),
              child: AnimatedContainer(
                duration: _pageAnimDuration,
                curve: Curves.easeInOutCubic,
                width: isActive ? 18.w : 6.w,
                height: 6.h,
                decoration: BoxDecoration(
                  color: AppColors.gold.withValues(
                    alpha: isActive ? 1.0 : 0.25,
                  ),
                  borderRadius: BorderRadius.circular(999.r),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}

class _PerformerSlide {
  const _PerformerSlide({
    required this.title,
    required this.badgeLabel,
    required this.asyncData,
    required this.scoreSuffix,
    required this.leaderboardTabIndex,
  });

  final String title;
  final String badgeLabel;
  final AsyncValue<List<LeaderboardEntry>> asyncData;
  final String scoreSuffix;
  final int leaderboardTabIndex;
}

class _PerformerCard extends StatelessWidget {
  const _PerformerCard({
    required this.title,
    required this.badgeLabel,
    required this.asyncData,
    required this.scoreSuffix,
    required this.onTap,
    this.currentUserId,
  });

  final String title;
  final String badgeLabel;
  final AsyncValue<List<LeaderboardEntry>> asyncData;
  final String scoreSuffix;
  final VoidCallback onTap;
  final String? currentUserId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return CardContainer(
      onTap: onTap,
      radius: 20,
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 14.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(child: _buildBody(context, l10n)),
          SizedBox(width: 8.w),
          _buildBadge(context),
        ],
      ),
    );
  }

  static const double _avatarSize = 36;
  static const double _avatarFontSize = 14;

  /// Padding between title ↔ name (no line-height).
  static EdgeInsets get _labelSpacing => EdgeInsets.only(top: 3.h);

  /// Slightly more air between name ↔ points (~+2px).
  static EdgeInsets get _scoreSpacing => EdgeInsets.only(top: 3.h + 2);

  /// Matches home secondary labels (bodySmall).
  TextStyle _titleStyle(BuildContext context) =>
      AppTextStyles.bodySmall(context).copyWith(
        color: AppColors.textSecondary,
        fontWeight: FontWeight.w600,
        height: 1.0,
      );

  /// Matches home bodyLarge emphasis for primary content.
  TextStyle _nameStyle(BuildContext context) =>
      AppTextStyles.bodyLarge(context).copyWith(
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
        height: 1.0,
      );

  /// Matches home muted meta (bodySmall).
  TextStyle _scoreStyle(BuildContext context) =>
      AppTextStyles.bodySmall(context).copyWith(
        color: AppColors.textSecondary,
        height: 1.0,
      );

  Widget _buildBadge(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: AppColors.iconWell,
        borderRadius: BorderRadius.circular(999.r),
      ),
      child: asyncData.isLoading
          ? Shimmer.fromColors(
              baseColor: AppColors.shimmerBase,
              highlightColor: AppColors.shimmerHighlight,
              child: Container(
                height: 11.h,
                width: 32.w,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6.r),
                ),
              ),
            )
          : Text(
              badgeLabel,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.pill(context).copyWith(
                color: AppColors.gold,
                fontWeight: FontWeight.w600,
                height: 1.0,
              ),
            ),
    );
  }

  Widget _buildBody(BuildContext context, AppLocalizations l10n) {
    return asyncData.when(
      data: (entries) {
        if (entries.isEmpty || entries.first.score == 0) {
          return Row(
            children: [
              AvatarChip(
                initial: kAnonymousInitial,
                color: AppColors.iconWell,
                foregroundColor: AppColors.goldLight,
                size: _avatarSize,
                fontSize: _avatarFontSize,
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: _titleStyle(context)),
                    Padding(
                      padding: _labelSpacing,
                      child: Text(
                        l10n.noOneYet,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: _nameStyle(context),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        }

        final top = entries.first;
        final isMe = top.uid == currentUserId;

        final name = top.isAnonymousDisplay
            ? (isMe ? 'Me (Anonymous)' : 'Anonymous')
            : (isMe && top.displayName.isEmpty ? 'You' : top.displayName);

        final initial = name.isEmpty ? '?' : name.substring(0, 1).toUpperCase();

        return Row(
          children: [
            AvatarChip(
              initial: top.isAnonymousDisplay ? kAnonymousInitial : initial,
              color: AppColors.iconWell,
              foregroundColor: AppColors.goldLight,
              size: _avatarSize,
              fontSize: _avatarFontSize,
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: _titleStyle(context)),
                  Padding(
                    padding: _labelSpacing,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Flexible(
                          child: Text(
                            name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: _nameStyle(context),
                          ),
                        ),
                        if (isMe) ...[
                          SizedBox(width: 6.w),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 4.w,
                              vertical: 1.h,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.success.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(4.r),
                              border: Border.all(
                                color: AppColors.success.withValues(alpha: 0.3),
                              ),
                            ),
                            child: Text(
                              l10n.meLabel,
                              style: AppTextStyles.bodySmall(context).copyWith(
                                color: AppColors.success,
                                fontSize: 8.sp,
                                fontWeight: FontWeight.bold,
                                height: 1.0,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  Padding(
                    padding: _scoreSpacing,
                    child: Text(
                      '${top.score} $scoreSuffix',
                      style: _scoreStyle(context),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
      loading: () => Shimmer.fromColors(
        baseColor: AppColors.shimmerBase,
        highlightColor: AppColors.shimmerHighlight,
        child: Row(
          children: [
            Container(
              width: _avatarSize.r,
              height: _avatarSize.r,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 11.h,
                    width: 72.w,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  ),
                  SizedBox(height: 3.h),
                  Container(
                    height: 14.h,
                    width: 100.w,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  ),
                  SizedBox(height: 3.h),
                  Container(
                    height: 11.h,
                    width: 48.w,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      error: (_, _) => Row(
        children: [
          AvatarChip(
            initial: '!',
            color: AppColors.iconWell,
            foregroundColor: AppColors.danger,
            size: _avatarSize,
            fontSize: _avatarFontSize,
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: _titleStyle(context)),
                Padding(
                  padding: _labelSpacing,
                  child: Icon(
                    Icons.error_outline,
                    size: 18.r,
                    color: AppColors.danger,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
