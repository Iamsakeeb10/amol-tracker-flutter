import '../../models/amal_log_model.dart';

/// Canonical prayer slot labels in daily order.
const List<String> kPrayerKeys = [
  'fajr',
  'dhuhr',
  'asr',
  'maghrib',
  'isha',
];

/// Completion statistics for a single prayer slot across a list of logs.
class PrayerStat {
  const PrayerStat({
    required this.prayerKey,
    required this.doneCount,
    required this.eligibleDays,
  });

  /// Prayer identifier: one of [kPrayerKeys].
  final String prayerKey;

  /// Number of days this prayer was performed.
  final int doneCount;

  /// Days this prayer could have been performed in the period.
  final int eligibleDays;

  /// Completion rate in [0, 1]. Safe — returns 0 when eligibleDays == 0.
  double get rate => eligibleDays == 0 ? 0 : doneCount / eligibleDays;
}

/// Pure computation helper — no Flutter dependencies, easy to unit-test.
///
/// Computes per-prayer-slot completion stats for a single expandable amal
/// field (e.g. `fard_salah`) across a list of submitted logs.
///
/// Logs that pre-date prayer tracking (i.e. `log.prayers` is empty) are
/// treated as "prayer data unavailable" — they do not contribute to either
/// [PrayerStat.doneCount] or [PrayerStat.eligibleDays].  This keeps rates
/// accurate for the subset of logs that actually have per-prayer data.
class PrayerAnalytics {
  PrayerAnalytics._();

  /// Returns one [PrayerStat] per prayer slot (always [slotCount] entries).
  ///
  /// [fieldId]   — e.g. `'fard_salah'`.
  /// [slotCount] — number of prayer slots for this field (typically 5).
  /// [periodEligibleDays] — number of days in the viewed period the user
  /// *could* have logged (account-floor → today, excluding an unsubmitted
  /// today). When provided, days with **no log at all** count as missed, so a
  /// single fully-prayed log no longer reads as 100%. Logged days that carry no
  /// per-prayer data for this field (legacy logs / field inactive) are still
  /// excluded from the denominator. When null, only logged days are used.
  static List<PrayerStat> compute({
    required List<AmalLogModel> logs,
    required String fieldId,
    int slotCount = 5,
    int? periodEligibleDays,
  }) {
    final clampedSlots = slotCount.clamp(1, kPrayerKeys.length);

    // One entry per day — guard against duplicate docs for the same date.
    final byDate = <String, AmalLogModel>{
      for (final log in logs) log.hijriDate: log,
    };

    // Logs with per-prayer data for this field. A post-tracking log where the
    // field was active but no prayer was ticked counts as 0 for every slot.
    final relevant = <AmalLogModel>[];
    var loggedWithoutData = 0;
    for (final log in byDate.values) {
      final hasKey = log.prayers.containsKey(fieldId);
      final trackedZero = !hasKey &&
          log.prayers.isNotEmpty &&
          log.activeFieldIds.contains(fieldId);
      if (hasKey || trackedZero) {
        relevant.add(log);
      } else {
        loggedWithoutData++;
      }
    }

    var eligible = relevant.length;
    if (periodEligibleDays != null) {
      final fromPeriod = periodEligibleDays - loggedWithoutData;
      if (fromPeriod > eligible) eligible = fromPeriod;
    }

    // Tally done count per slot index (unique slots per day).
    final doneCounts = List<int>.filled(clampedSlots, 0);
    for (final log in relevant) {
      final slots = (log.prayers[fieldId] ?? const <int>[]).toSet();
      for (final slotIndex in slots) {
        if (slotIndex >= 0 && slotIndex < clampedSlots) {
          doneCounts[slotIndex]++;
        }
      }
    }

    return List<PrayerStat>.generate(clampedSlots, (i) {
      return PrayerStat(
        prayerKey: kPrayerKeys[i],
        doneCount: doneCounts[i],
        eligibleDays: eligible,
      );
    });
  }

  /// Whether any of [logs] contains per-prayer data for [fieldId].
  static bool hasPrayerData(List<AmalLogModel> logs, String fieldId) {
    return logs.any((log) => log.prayers.containsKey(fieldId));
  }
}
