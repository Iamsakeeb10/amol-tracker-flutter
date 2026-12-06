import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/router/routes.dart';
import '../../../../core/services/analytics_service.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../shared/widgets/app_scaffold.dart';
import '../../../../shared/widgets/card_container.dart';
import '../../donate_constants.dart';
import '../widgets/donate_payment_method_tile.dart';

class DonateScreen extends StatefulWidget {
  const DonateScreen({super.key});

  @override
  State<DonateScreen> createState() => _DonateScreenState();
}

class _DonateScreenState extends State<DonateScreen> {
  /// 0 = bKash, 1 = Nagad, null = none expanded.
  int? _expandedIndex = 0;

  @override
  void initState() {
    super.initState();
    AnalyticsService.instance.logScreenViewed('donate');
  }

  void _toggle(int index) {
    setState(() {
      _expandedIndex = _expandedIndex == index ? null : index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AppScaffold(
      handleExitBack: false,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, size: 22.r),
          onPressed: () =>
              context.canPop() ? context.pop() : context.go(AppRoutes.home),
        ),
        title: Text(
          l10n.donateScreenTitle,
          style: AppTextStyles.headlineMedium(context),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 32.h),
        children: [
          CardContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.donateImpactLine1,
                  style: AppTextStyles.bodyMedium(context).copyWith(
                    color: AppColors.textSecondary,
                    height: 1.4,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  l10n.donateImpactLine2,
                  style: AppTextStyles.headlineMedium(context).copyWith(
                    color: AppColors.gold,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16.h),
          DonatePaymentMethodTile(
            title: l10n.donateBkashTitle,
            assetPath: DonateConstants.bkashAsset,
            instructions: l10n.donateBkashInstructions,
            accountLabel: l10n.donateAccountLabel,
            expanded: _expandedIndex == 0,
            onToggle: () => _toggle(0),
          ),
          SizedBox(height: 12.h),
          DonatePaymentMethodTile(
            title: l10n.donateNagadTitle,
            assetPath: DonateConstants.nagadAsset,
            instructions: l10n.donateNagadInstructions,
            accountLabel: l10n.donateAccountLabel,
            expanded: _expandedIndex == 1,
            onToggle: () => _toggle(1),
          ),
          SizedBox(height: 20.h),
          Text(
            l10n.donateMayAllahAccept,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySmall(context).copyWith(
              color: AppColors.textMuted,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }
}
