import '../../core/time/timer_program.dart';
import 'activity_record.dart';

/// Aggregates over toolkit history. Pure: everything is computed from the
/// stored records, nothing is estimated or invented.
class ActivityStats {
  ActivityStats(List<ActivityRecord> records, {DateTime? now})
    : _records = records,
      _now = now ?? DateTime.now();

  final List<ActivityRecord> _records;
  final DateTime _now;

  static DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

  /// Monday of the week containing [d].
  static DateTime weekStart(DateTime d) =>
      _day(d).subtract(Duration(days: d.weekday - 1));

  int get totalSeconds => _records.fold(0, (s, r) => s + r.activeSeconds);
  int get completed => _records.where((r) => r.completed).length;
  int get stopped => _records.length - completed;

  int get averageSeconds =>
      _records.isEmpty ? 0 : totalSeconds ~/ _records.length;

  ActivityRecord? get longest => _records.isEmpty
      ? null
      : _records.reduce((a, b) => a.activeSeconds >= b.activeSeconds ? a : b);

  Map<ActivityMode, int> get secondsByMode {
    final map = <ActivityMode, int>{};
    for (final r in _records) {
      map[r.mode] = (map[r.mode] ?? 0) + r.activeSeconds;
    }
    return map;
  }

  Map<ProgramCategory, int> get secondsByCategory {
    final map = <ProgramCategory, int>{};
    for (final r in _records) {
      map[r.category] = (map[r.category] ?? 0) + r.activeSeconds;
    }
    return Map.fromEntries(
      map.entries.toList()..sort((a, b) => b.value.compareTo(a.value)),
    );
  }

  /// Active seconds per day for the last [days] days, oldest first.
  List<(DateTime, int)> daily(int days) {
    final today = _day(_now);
    final buckets = {
      for (var i = days - 1; i >= 0; i--) today.subtract(Duration(days: i)): 0,
    };
    for (final r in _records) {
      final key = _day(r.startedAt);
      if (buckets.containsKey(key)) {
        buckets[key] = buckets[key]! + r.activeSeconds;
      }
    }
    return buckets.entries.map((e) => (e.key, e.value)).toList();
  }

  /// Active seconds per Monday-based week, last [weeks] weeks.
  List<(DateTime, int)> weekly(int weeks) {
    final current = weekStart(_now);
    final buckets = {
      for (var i = weeks - 1; i >= 0; i--)
        DateTime(current.year, current.month, current.day - 7 * i): 0,
    };
    for (final r in _records) {
      final key = weekStart(r.startedAt);
      if (buckets.containsKey(key)) {
        buckets[key] = buckets[key]! + r.activeSeconds;
      }
    }
    return buckets.entries.map((e) => (e.key, e.value)).toList();
  }

  /// Active seconds per calendar month, last [months] months.
  List<(DateTime, int)> monthly(int months) {
    final buckets = {
      for (var i = months - 1; i >= 0; i--)
        DateTime(_now.year, _now.month - i): 0,
    };
    for (final r in _records) {
      final key = DateTime(r.startedAt.year, r.startedAt.month);
      if (buckets.containsKey(key)) {
        buckets[key] = buckets[key]! + r.activeSeconds;
      }
    }
    return buckets.entries.map((e) => (e.key, e.value)).toList();
  }

  /// (this week, last week) in active seconds.
  (int, int) weekOverWeek() {
    final w = weekly(2);
    return (w[1].$2, w[0].$2);
  }

  /// Names (or programs) started most often: (name, count, seconds).
  List<(String, int, int)> topNames({int max = 5}) {
    final counts = <String, (int, int)>{};
    for (final r in _records) {
      if (r.name.isEmpty) continue;
      final old = counts[r.name] ?? (0, 0);
      counts[r.name] = (old.$1 + 1, old.$2 + r.activeSeconds);
    }
    final list =
        counts.entries.map((e) => (e.key, e.value.$1, e.value.$2)).toList()
          ..sort((a, b) => b.$2.compareTo(a.$2));
    return list.take(max).toList();
  }
}
