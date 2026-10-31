import 'session_summary.dart';

enum AchievementId {
  firstFocus,
  sessions10,
  sessions50,
  sessions100,
  hours1,
  hours10,
  hours50,
  hours100,
  streak3,
  streak7,
  streak30,
  deepWork,
  earlyBird,
  nightOwl,
  goalWeek,
}

class AchievementProgress {
  const AchievementProgress({
    required this.id,
    required this.current,
    required this.target,
  });

  final AchievementId id;
  final int current;
  final int target;

  bool get unlocked => current >= target;
  double get fraction => target == 0 ? 1 : (current / target).clamp(0, 1);
}

/// Achievements are derived from session history every time instead of being
/// stored, so they can't drift from the data (sync, deletes, imports).
abstract final class Achievements {
  static List<AchievementProgress> evaluate({
    required List<SessionSummary> sessions,
    required SessionStatistics stats,
    required int dailyGoalMinutes,
  }) {
    final finished = sessions.where((s) => s.isFinished).toList();
    final hours = stats.totalSeconds ~/ 3600;
    final deepWork = finished.any((s) => s.completedSeconds >= 3600) ? 1 : 0;
    // Session time is stamped at its end; a session ending before 9:00 was
    // focused on in the early morning.
    final earlyBird = finished.any((s) => s.date.hour >= 4 && s.date.hour < 9)
        ? 1
        : 0;
    final nightOwl = finished.any((s) => s.date.hour >= 22 || s.date.hour < 4)
        ? 1
        : 0;
    final goalSeconds = dailyGoalMinutes * 60;
    final goalDays = goalSeconds <= 0
        ? 0
        : stats.byDay.values.where((seconds) => seconds >= goalSeconds).length;

    AchievementProgress p(AchievementId id, int current, int target) =>
        AchievementProgress(id: id, current: current, target: target);

    return [
      p(AchievementId.firstFocus, finished.length, 1),
      p(AchievementId.sessions10, finished.length, 10),
      p(AchievementId.sessions50, finished.length, 50),
      p(AchievementId.sessions100, finished.length, 100),
      p(AchievementId.hours1, hours, 1),
      p(AchievementId.hours10, hours, 10),
      p(AchievementId.hours50, hours, 50),
      p(AchievementId.hours100, hours, 100),
      p(AchievementId.streak3, stats.bestStreakDays, 3),
      p(AchievementId.streak7, stats.bestStreakDays, 7),
      p(AchievementId.streak30, stats.bestStreakDays, 30),
      p(AchievementId.deepWork, deepWork, 1),
      p(AchievementId.earlyBird, earlyBird, 1),
      p(AchievementId.nightOwl, nightOwl, 1),
      p(AchievementId.goalWeek, goalDays, 7),
    ];
  }
}
