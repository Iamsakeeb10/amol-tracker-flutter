import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/services/islamic_date_service.dart';
import '../../core/theme/colors.dart';
import '../../core/theme/text_styles.dart';
import '../../core/utils/report_calculator.dart';
import '../../l10n/app_localizations.dart';
import '../../models/amal_log_model.dart';
import 'card_container.dart';

/*
Purpose:
Rolling N-day score bar chart (default 7) keyed by actual Hijri date.

Business Rules:
- One slot per calendar day ending today; a log is placed on its own date,
  never by list position (old logs must not appear as "this week").
- Days before the account existed → "--" (not joined).
- Past days without a log → 0 (missed).
- Today without a log yet → "--" (still open).
*/
class RecentDaysScoreChart extends StatelessWidget {
  const RecentDaysScoreChart({
    super.key,
    required this.logs,
    required this.todayStr,
    required this.accountCreatedHijri,
    this.days = 7,
  });

  final List<AmalLogModel> logs;
  final String todayStr;
  final String accountCreatedHijri;
  final int days;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bars = _buildBars(l10n);
    return CardContainer(
      child: SizedBox(
        height: 130.h,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: bars
              .map(
                (b) => Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 4.w),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          b.placeholder ? '--' : '${b.score}',
                          style: AppTextStyles.bodySmall(context).copyWith(
                            fontSize: 9.sp,
                            color: b.placeholder
                                ? AppColors.textMuted
                                : (b.missed
                                      ? AppColors.danger
                                      : AppColors.gold),
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Container(
                          height: 80.h *
                              (b.placeholder
                                  ? 0
                                  : (b.score / b.maxScore).clamp(0.0, 1.0)),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                              colors: b.missed
                                  ? [AppColors.danger, AppColors.dangerLight]
                                  : [AppColors.gold, AppColors.goldLight],
                            ),
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(4.r),
                            ),
                          ),
                        ),
                        SizedBox(height: 6.h),
                        Text(
                          b.label,
                          style: AppTextStyles.bodySmall(
                            context,
                          ).copyWith(fontSize: 10.sp),
                        ),
                      ],
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ),
    );
  }

  List<_Bar> _buildBars(AppLocalizations l10n) {
    final byDate = <String, AmalLogModel>{
      for (final log in logs) log.hijriDate: log,
    };
    final keys = ReportCalculator.rollingWindowKeys(todayStr, days);
    return keys.map((key) {
      final label = _weekdayLabel(key, l10n);
      final log = byDate[key];
      final notJoined = key.compareTo(accountCreatedHijri) < 0;
      if (log != null && !notJoined) {
        final logMax = log.maxScore <= 0 ? 1 : log.maxScore;
        final score = log.score.clamp(0, logMax);
        return _Bar(
          label: label,
          score: score,
          maxScore: logMax,
          missed: score < (logMax * 0.5).round(),
        );
      }
      if (notJoined || key == todayStr) {
        return _Bar(label: label, placeholder: true);
      }
      return _Bar(label: label, missed: true);
    }).toList();
  }

  static String _weekdayLabel(String hijriKey, AppLocalizations l10n) {
    switch (IslamicDateService.weekdayEnglishForStorage(hijriKey)) {
      case 'Monday':
        return l10n.weekdayMon;
      case 'Tuesday':
        return l10n.weekdayTue;
      case 'Wednesday':
        return l10n.weekdayWed;
      case 'Thursday':
        return l10n.weekdayThu;
      case 'Friday':
        return l10n.weekdayFri;
      case 'Saturday':
        return l10n.weekdaySat;
      case 'Sunday':
        return l10n.weekdaySun;
      default:
        return hijriKey.split('-').last;
    }
  }
}

class _Bar {
  const _Bar({
    required this.label,
    this.score = 0,
    this.maxScore = 1,
    this.missed = false,
    this.placeholder = false,
  });

  final String label;
  final int score;
  final int maxScore;
  final bool missed;
  final bool placeholder;
}
