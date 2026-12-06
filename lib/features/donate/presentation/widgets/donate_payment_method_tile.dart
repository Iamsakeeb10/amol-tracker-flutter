import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/widgets/card_container.dart';
import '../../donate_constants.dart';

/// Expandable payment method card (bKash / Nagad) with account number + copy.
class DonatePaymentMethodTile extends StatelessWidget {
  const DonatePaymentMethodTile({
    super.key,
    required this.title,
    required this.assetPath,
    required this.instructions,
    required this.accountLabel,
    required this.expanded,
    required this.onToggle,
  });

  final String title;
  final String assetPath;
  final String instructions;
  final String accountLabel;
  final bool expanded;
  final VoidCallback onToggle;

  Future<void> _copyNumber(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    await Clipboard.setData(
      const ClipboardData(text: DonateConstants.accountNumber),
    );
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.donateCopied),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return CardContainer(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            onTap: onToggle,
            borderRadius: BorderRadius.circular(AppRadius.lg.r),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8.r),
                    child: Image.asset(
                      assetPath,
                      width: 36.r,
                      height: 36.r,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Text(
                      title,
                      style: AppTextStyles.bodyLarge(context).copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: 15.sp,
                      ),
                    ),
                  ),
                  Icon(
                    expanded
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    color: AppColors.textMuted,
                    size: 22.r,
                  ),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeInOut,
            alignment: Alignment.topCenter,
            child: expanded
                ? Padding(
                    padding: EdgeInsets.fromLTRB(14.w, 0, 14.w, 16.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Divider(height: 1.h, color: AppColors.cardBorder),
                        SizedBox(height: 12.h),
                        Text(
                          instructions,
                          style: AppTextStyles.bodyMedium(context).copyWith(
                            color: AppColors.textSecondary,
                            height: 1.4,
                          ),
                        ),
                        SizedBox(height: 14.h),
                        Text(
                          accountLabel,
                          style: AppTextStyles.bodySmall(context).copyWith(
                            color: AppColors.textMuted,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                DonateConstants.accountNumber,
                                style: AppTextStyles.bodyLarge(context)
                                    .copyWith(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 16.sp,
                                  letterSpacing: 0.3,
                                ),
                              ),
                            ),
                            SizedBox(width: 8.w),
                            TextButton.icon(
                              onPressed: () => _copyNumber(context),
                              style: TextButton.styleFrom(
                                foregroundColor: AppColors.gold,
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10.w,
                                  vertical: 6.h,
                                ),
                                visualDensity: VisualDensity.compact,
                              ),
                              icon: Icon(Icons.copy_rounded, size: 16.r),
                              label: Text(
                                l10n.donateCopy,
                                style: AppTextStyles.label(context).copyWith(
                                  color: AppColors.gold,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}
