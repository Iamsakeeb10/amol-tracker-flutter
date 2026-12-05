import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/widgets/card_container.dart';
import '../../../../shared/widgets/score_bar.dart';

class HomeProgressCard extends StatelessWidget {
  const HomeProgressCard({
    super.key,
    required this.done,
    required this.total,
    required this.score,
    required this.maxScore,
    this.header,
  });

  final int done;
  final int total;
  final int score;
  final int maxScore;

  /// Optional row rendered above the progress content, separated by a divider.
  final Widget? header;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final onHero = AppColors.onHero;
    final onHeroMuted = onHero.withValues(alpha: 0.78);

    return CardContainer(
      color: AppColors.heroSurface,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (header != null) ...[
            header!,
          ],
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.todaysProgress,
                  style: AppTextStyles.bodySmall(
                    context,
                  ).copyWith(color: onHeroMuted, fontSize: 13.sp),
                ),
              ),
              Text(
                '$done/$total',
                style: AppTextStyles.goldNumeric(
                  context,
                ).copyWith(fontSize: 14.sp, color: onHero),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          ScoreBar(
            value: total == 0 ? 0 : done / total,
            height: 4,
            color: AppColors.accentSoft,
            trackColor: onHero.withValues(alpha: 0.2),
          ),
          SizedBox(height: 10.h),
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
              decoration: BoxDecoration(
                color: AppColors.accentSoft,
                borderRadius: BorderRadius.circular(999.r),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.workspace_premium_outlined,
                    color: AppColors.onAccentSoft,
                    size: 14.r,
                  ),
                  SizedBox(width: 6.w),
                  Text(
                    l10n.scoreOutOfPoints(score, maxScore),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.bodySmall(context).copyWith(
                      color: AppColors.onAccentSoft,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
