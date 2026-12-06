import 'package:amol_tracker_app/core/utils/prayer_analytics.dart';
import 'package:amol_tracker_app/core/utils/report_calculator.dart';
import 'package:amol_tracker_app/models/amal_log_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest.dart' as tz;

void main() {
  setUpAll(() {
    tz.initializeTimeZones();
  });

  AmalLogModel log(String date, {Map<String, List<int>> prayers = const {}}) {
    return AmalLogModel(
      uid: 'u1',
      displayName: 'Test',
      photoUrl: '',
      isAnonymousDisplay: false,
      hijriDate: date,
      toggles: const {},
      score: 50,
      submittedAt: DateTime.utc(2026, 1, 1),
      prayers: prayers,
      activeFieldIds: const ['fard_salah'],
    );
  }

  group('PrayerAnalytics period denominator', () {
    test('one full log in a 30-day window is not 100%', () {
      final logs = [
        log('1447-01-10', prayers: {'fard_salah': [0, 1, 2, 3, 4]}),
      ];
      final stats = PrayerAnalytics.compute(
        logs: logs,
        fieldId: 'fard_salah',
        periodEligibleDays: 30,
      );
      expect(stats.first.doneCount, 1);
      expect(stats.first.eligibleDays, 30);
      expect(stats.first.rate, closeTo(1 / 30, 1e-9));
    });

    test('legacy logs without prayer data are excluded', () {
      final logs = [
        log('1447-01-09'),
        log('1447-01-10', prayers: {'fard_salah': [0]}),
      ];
      final stats = PrayerAnalytics.compute(
        logs: logs,
        fieldId: 'fard_salah',
        periodEligibleDays: 5,
      );
      expect(stats.first.eligibleDays, 4);
    });

    test('without period falls back to logged days', () {
      final stats = PrayerAnalytics.compute(
        logs: [log('1447-01-10', prayers: {'fard_salah': [0]})],
        fieldId: 'fard_salah',
      );
      expect(stats.first.rate, 1.0);
    });
  });

  group('ReportCalculator window helpers', () {
    test('rollingWindowKeys returns N consecutive days ending today', () {
      final keys = ReportCalculator.rollingWindowKeys('1447-01-10', 7);
      expect(keys.length, 7);
      expect(keys.last, '1447-01-10');
      expect(keys.first, '1447-01-04');
    });

    test('eligibleDayCount respects account floor and open today', () {
      final keys = ReportCalculator.rollingWindowKeys('1447-01-10', 7);
      expect(
        ReportCalculator.eligibleDayCount(
          dayKeys: keys,
          loggedDates: const {},
          todayStr: '1447-01-10',
          accountCreatedHijri: '1447-01-08',
        ),
        2, // 08, 09 — today not yet logged
      );
      expect(
        ReportCalculator.eligibleDayCount(
          dayKeys: keys,
          loggedDates: const {'1447-01-10'},
          todayStr: '1447-01-10',
          accountCreatedHijri: '1447-01-01',
        ),
        7,
      );
    });
  });
}
