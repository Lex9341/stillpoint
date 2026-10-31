import 'package:flip_focus/data/services/reminder_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  DateTime next({
    required DateTime now,
    int minuteOfDay = 19 * 60,
    int todaySeconds = 0,
    int goal = 60,
  }) => ReminderService.nextReminderAt(
    now: now,
    minuteOfDay: minuteOfDay,
    todaySeconds: todaySeconds,
    dailyGoalMinutes: goal,
  );

  test('goal not met before reminder time: remind today', () {
    expect(
      next(now: DateTime(2026, 10, 19, 9), todaySeconds: 30 * 60),
      DateTime(2026, 10, 19, 19),
    );
  });

  test('goal already met: skip today, remind tomorrow', () {
    expect(
      next(now: DateTime(2026, 10, 19, 9), todaySeconds: 60 * 60),
      DateTime(2026, 10, 20, 19),
    );
  });

  test('reminder time already passed: remind tomorrow', () {
    expect(next(now: DateTime(2026, 10, 19, 20)), DateTime(2026, 10, 20, 19));
  });

  test('without a goal, any focus today counts as done', () {
    expect(
      next(now: DateTime(2026, 10, 19, 9), goal: 0, todaySeconds: 60),
      DateTime(2026, 10, 20, 19),
    );
    expect(
      next(now: DateTime(2026, 10, 19, 9), goal: 0),
      DateTime(2026, 10, 19, 19),
    );
  });

  test('crosses month boundaries', () {
    expect(
      next(now: DateTime(2026, 10, 31, 22), minuteOfDay: 8 * 60 + 30),
      DateTime(2026, 11, 1, 8, 30),
    );
  });
}
