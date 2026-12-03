import 'timer_session.dart';

class SessionSummary {
  const SessionSummary({
    required this.id,
    required this.date,
    required this.plannedSeconds,
    required this.completedSeconds,
    required this.isFinished,
    required this.type,
    this.tag,
    this.interruptions = 0,
  });

  final String id;
  final DateTime date;
  final int plannedSeconds;
  final int completedSeconds;
  final bool isFinished;
  final SessionType type;
  final String? tag;
  final int interruptions;
}

class SessionStatistics {
  const SessionStatistics({
    required this.todaySeconds,
    required this.weekSeconds,
    required this.monthSeconds,
    required this.totalSeconds,
    required this.bestDaySeconds,
    required this.bestDay,
    required this.averagePerDaySeconds,
    required this.sessionCount,
    required this.partialCount,
    required this.currentStreakDays,
    required this.bestStreakDays,
    required this.byDay,
    this.protectedDays = const {},
  });

  final int todaySeconds;
  final int weekSeconds;
  final int monthSeconds;
  final int totalSeconds;
  final int bestDaySeconds;
  final DateTime? bestDay;
  final int averagePerDaySeconds;
  final int sessionCount;
  final int partialCount;
  final int currentStreakDays;
  final int bestStreakDays;

  /// Missed days the VIP streak freeze bridged in the current streak.
  final Set<DateTime> protectedDays;

  /// Completed seconds per calendar day (y/m/d-truncated keys), every day
  /// that has at least one session - not bounded to any lookback window.
  final Map<DateTime, int> byDay;
}
