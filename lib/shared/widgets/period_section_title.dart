import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/colors.dart';
import '../../core/theme/text_styles.dart';

/// Section title with a muted time-window suffix, e.g.
/// "Prayer Habits · Last 30 days". Keeps the stats' period explicit.
class PeriodSectionTitle extends StatelessWidget {
  const PeriodSectionTitle({
    super.key,
    required this.title,
    required this.period,
    this.onInfoTap,
  });

  final String title;
  final String period;
  final VoidCallback? onInfoTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Flexible(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.headlineMedium(context),
          ),
        ),
        SizedBox(width: 8.w),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
          decoration: BoxDecoration(
            color: AppColors.iconWell,
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(color: AppColors.cardBorder),
          ),
          child: Text(
            period,
            style: AppTextStyles.bodySmall(context).copyWith(
              fontSize: 10.sp,
              color: AppColors.textMuted,
            ),
          ),
        ),
        if (onInfoTap != null) ...[
          const Spacer(),
          IconButton(
            onPressed: onInfoTap,
            visualDensity: VisualDensity.compact,
            padding: EdgeInsets.zero,
            constraints: BoxConstraints.tightFor(width: 32.r, height: 32.r),
            icon: Icon(
              Icons.info_outline_rounded,
              size: 18.r,
              color: AppColors.textMuted,
            ),
          ),
        ],
      ],
    );
  }
}
