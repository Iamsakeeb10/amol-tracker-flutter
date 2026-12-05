import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/theme/colors.dart';
import '../../core/theme/text_styles.dart';

class StreakBadge extends StatelessWidget {
  final int days;
  final String? label;
  final bool compact;

  const StreakBadge({
    super.key,
    required this.days,
    this.label,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8.w : 10.w,
        vertical: compact ? 4.h : 6.h,
      ),
      decoration: BoxDecoration(
        // Primary: solid tan chip so dark streak text stays crisp.
        color: AppColors.active.isLight
            ? AppColors.accentSoft
            : AppColors.warningLight,
        borderRadius: BorderRadius.circular(99.r),
        border: Border.all(
          color: AppColors.active.isLight
              ? AppColors.gold.withValues(alpha: 0.12)
              : AppColors.warning.withValues(alpha: 0.4),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.local_fire_department,
            color: AppColors.warning,
            size: compact ? 12.r : 14.r,
          ),
          SizedBox(width: 4.w),
          Text(
            '$days${label != null ? ' $label' : 'd'}',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.pill(context).copyWith(
              fontSize: compact ? 10.sp : 11.sp,
              // Primary: goldPale is a cream fill token — use dark text.
              // Greenish: keep pale gold on the warm streak chip.
              color: AppColors.active.isLight
                  ? AppColors.textPrimary
                  : AppColors.goldPale,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class Pill extends StatelessWidget {
  final String text;
  final Color? color;
  final Color? textColor;
  final IconData? icon;

  const Pill({
    super.key,
    required this.text,
    this.color,
    this.textColor,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final bg = color ?? AppColors.goldCard;
    final fg = textColor ?? AppColors.gold;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(99.r),
        border: Border.all(color: fg.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, color: fg, size: 12.r),
            SizedBox(width: 4.w),
          ],
          Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.pill(
              context,
            ).copyWith(color: fg, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
