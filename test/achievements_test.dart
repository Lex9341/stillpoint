import 'package:stillpoint/data/models/achievement.dart';
import 'package:stillpoint/data/models/session_summary.dart';
import 'package:stillpoint/data/models/timer_session.dart';
import 'package:flutter_test/flutter_test.dart';

SessionSummary _session(DateTime date, int seconds, {bool finished = true}) =>
    SessionSummary(
      id: date.toIso8601String(),
      date: date,
      plannedSeconds: seconds,
      completedSeconds: seconds,
      isFinished: finished,
      type: SessionType.timer,
    );

SessionStatistics _stats(List<SessionSummary> sessions, {int bestStreak = 0}) {
  final byDay = <DateTime, int>{};
  for (final s in sessions) {
    final day = DateTime(s.date.year, s.date.month, s.date.day);
    byDay.update(
      day,
      (v) => v + s.completedSeconds,
      ifAbsent: () => s.completedSeconds,
    );
  }
  final total = sessions.fold<int>(0, (t, s) => t + s.completedSeconds);
  return SessionStatistics(
    todaySeconds: 0,
    weekSeconds: 0,
    monthSeconds: 0,
    totalSeconds: total,
    bestDaySeconds: 0,
    bestDay: null,
    averagePerDaySeconds: 0,
    sessionCount: sessions.length,
    partialCount: 0,
    currentStreakDays: 0,
    bestStreakDays: bestStreak,
    byDay: byDay,
  );
}

Map<AchievementId, AchievementProgress> _evaluate(
  List<SessionSummary> sessions, {
  int bestStreak = 0,
  int goal = 60,
}) => {
  for (final a in Achievements.evaluate(
    sessions: sessions,
    stats: _stats(sessions, bestStreak: bestStreak),
    dailyGoalMinutes: goal,
  ))
    a.id: a,
};

void main() {
  test('nothing is unlocked without sessions', () {
    final result = _evaluate([]);
    expect(result.values.where((a) => a.unlocked), isEmpty);
    expect(result, hasLength(AchievementId.values.length));
  });

  test('partial sessions do not count toward finished-session goals', () {
    final result = _evaluate([
      _session(DateTime(2026, 10, 1, 12), 600, finished: false),
    ]);
    expect(result[AchievementId.firstFocus]!.unlocked, isFalse);
  });

  test('a single long morning session unlocks several achievements', () {
    final result = _evaluate([_session(DateTime(2026, 10, 1, 8, 30), 3700)]);
    expect(result[AchievementId.firstFocus]!.unlocked, isTrue);
    expect(result[AchievementId.deepWork]!.unlocked, isTrue);
    expect(result[AchievementId.earlyBird]!.unlocked, isTrue);
    expect(result[AchievementId.hours1]!.unlocked, isTrue);
    expect(result[AchievementId.nightOwl]!.unlocked, isFalse);
    expect(result[AchievementId.hours10]!.current, 1);
  });

  test('late sessions, streaks and goal days use their thresholds', () {
    final sessions = [
      for (var day = 1; day <= 7; day++)
        _session(DateTime(2026, 10, day, 23), 3600),
    ];
    final result = _evaluate(sessions, bestStreak: 7);
    expect(result[AchievementId.nightOwl]!.unlocked, isTrue);
    expect(result[AchievementId.streak7]!.unlocked, isTrue);
    expect(result[AchievementId.streak30]!.fraction, closeTo(7 / 30, 1e-9));
    expect(result[AchievementId.goalWeek]!.unlocked, isTrue);
    expect(_evaluate(sessions, goal: 0)[AchievementId.goalWeek]!.current, 0);
  });
}
