import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/widgets/card_container.dart';

class HomeQuickNavSection extends StatelessWidget {
  const HomeQuickNavSection({super.key});

  static const _morningEveningCategoryUrl = 'morning-and-evening';

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final items = [
      _QuickNavItem(
        icon: Icons.auto_stories_outlined,
        label: l10n.quranTitle,
        onTap: () => context.push(AppRoutes.quran),
      ),
      _QuickNavItem(
        icon: Icons.menu_book_outlined,
        label: l10n.navDua,
        onTap: () => context.push(AppRoutes.dua),
      ),
       _QuickNavItem(
        icon: Icons.sports_esports_outlined,
        label: Localizations.localeOf(context).languageCode == 'bn' ? 'নলেজ ব্যাটেল' : 'Knowledge Battle',
        onTap: () => context.push(AppRoutes.battleHome),
      ),
      
      _QuickNavItem(
        icon: Icons.leaderboard_outlined,
        label: l10n.leaderboard,
        onTap: () => context.push(AppRoutes.leaderboard),
      ),
      _QuickNavItem(
        icon: Icons.wb_sunny_outlined,
        label: l10n.morningEveningDua,
        onTap: () => context.push(
          AppRoutes.dua,
          extra: _morningEveningCategoryUrl,
        ),
      ),
      _QuickNavItem(
        icon: Icons.assessment_outlined,
        label: l10n.myReports,
        onTap: () => context.push(AppRoutes.reports),
      ),
      _QuickNavItem(
        icon: Icons.calendar_month_outlined,
        label: l10n.hijriCalendar,
        onTap: () => context.push(AppRoutes.hijriCalendar),
      ),
      _QuickNavItem(
        icon: Icons.explore_outlined,
        label: l10n.qiblaTitle,
        onTap: () => context.push(AppRoutes.qibla),
      ),
      _QuickNavItem(
        icon: Icons.fiber_manual_record_outlined,
        label: l10n.dhikrCounter,
        onTap: () => context.push(AppRoutes.dhikr),
      ),
      _QuickNavItem(
        icon: Icons.auto_awesome_outlined,
        label: l10n.asmaUlHusna,
        onTap: () => context.push(AppRoutes.asmaUlHusna),
      ),
      _QuickNavItem(
        icon: Icons.menu_book_outlined,
        label: l10n.syllabusTitle,
        onTap: () => context.push(AppRoutes.syllabus),
      ),
      _QuickNavItem(
        icon: Icons.notifications_active_outlined,
        label: l10n.prayerAdhanScreenTitle,
        onTap: () => context.push(AppRoutes.prayerAdhan),
      ),
     
    ];

    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.quickNavSection,
            style: AppTextStyles.headlineMedium(context),
          ),
          SizedBox(height: 8.h),
          SizedBox(
            height: 68.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 2.w),
              itemCount: items.length,
              separatorBuilder: (_, __) => SizedBox(width: 8.w),
              itemBuilder: (context, index) {
                return _QuickNavCard(item: items[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickNavItem {
  const _QuickNavItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
}

class _QuickNavCard extends StatelessWidget {
  const _QuickNavCard({required this.item});

  final _QuickNavItem item;

  @override
  Widget build(BuildContext context) {
    // Label in normal flow (top-left); icon is absolute so it never breaks text.
    return SizedBox(
      width: 104.w,
      height: 68.h,
      child: CardContainer(
        onTap: item.onTap,
        padding: EdgeInsets.zero,
        radius: 14,
        child: Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(10.w, 8.h, 12.w, 8.h),
              child: Align(
                alignment: Alignment.topLeft,
                child: Text(
                  item.label,
                  maxLines: 2,
                  softWrap: true,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodySmall(context).copyWith(
                    fontSize: 11.5.sp,
                    fontWeight: FontWeight.w600,
                    height: 1.2,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ),
            Positioned(
              right: 4.w,
              bottom: 4.h,
              child: IgnorePointer(
                child: Transform.rotate(
                  angle: -0.28, // ~-16° — decorative tilt into the corner
                  child: Icon(
                    item.icon,
                    size: 42.r,
                    color: AppColors.gold.withValues(alpha: 0.88),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
