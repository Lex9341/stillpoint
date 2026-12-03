import 'dart:convert';

import 'package:stillpoint/data/models/focus_session.dart';
import 'package:stillpoint/data/models/running_checkpoint.dart';
import 'package:stillpoint/data/models/timer_session.dart';
import 'package:stillpoint/data/local/session_local_storage.dart';
import 'package:stillpoint/data/repositories/session_repository.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('repository aggregates actual timer and focus time', () async {
    final repository = SessionRepository();
    final now = DateTime.now();
    await repository.saveTimerSession(
      TimerSession(
        id: 'partial',
        createdAt: now,
        startedAt: now,
        endedAt: now,
        plannedSeconds: 1800,
        completedSeconds: 1080,
        isFinished: false,
        sessionType: SessionType.timer,
      ),
    );
    await repository.saveFocusSession(
      FocusSession(
        id: 'focus',
        createdAt: now,
        endedAt: now,
        focusSeconds: 1500,
        breakSeconds: 300,
        cyclesPlanned: 1,
        cyclesCompleted: 1,
        totalFocusCompletedSeconds: 1500,
        isFinished: true,
      ),
    );

    final stats = await repository.getStatistics();
    expect(stats.totalSeconds, 2580);
    expect(stats.todaySeconds, 2580);
    expect(stats.sessionCount, 2);
    expect(stats.partialCount, 1);
    expect(
      (await repository.getLatestSessions()).map((session) => session.type),
      containsAll([SessionType.timer, SessionType.focus]),
    );
  });

  test('corrupted timer session JSON is skipped safely', () async {
    SharedPreferences.setMockInitialValues({
      SessionLocalStorage.timerKey: ['not json'],
    });

    final repository = SessionRepository();

    expect(await repository.getTimerSessions(), isEmpty);
    expect((await repository.getStatistics()).sessionCount, 0);
  });

  test('corrupted focus session JSON is skipped safely', () async {
    SharedPreferences.setMockInitialValues({
      SessionLocalStorage.focusKey: ['{bad json'],
    });

    final repository = SessionRepository();

    expect(await repository.getFocusSessions(), isEmpty);
    expect((await repository.getStatistics()).totalSeconds, 0);
  });

  test('valid sessions still load when invalid entries exist', () async {
    final now = DateTime(2026, 6, 22, 10);
    final validTimer = TimerSession(
      id: 'valid-timer',
      createdAt: now,
      startedAt: now,
      endedAt: now,
      plannedSeconds: 1800,
      completedSeconds: 600,
      isFinished: false,
      sessionType: SessionType.timer,
    );
    final validFocus = FocusSession(
      id: 'valid-focus',
      createdAt: now,
      endedAt: now,
      focusSeconds: 1500,
      breakSeconds: 300,
      cyclesPlanned: 2,
      cyclesCompleted: 1,
      totalFocusCompletedSeconds: 1500,
      isFinished: false,
    );
    SharedPreferences.setMockInitialValues({
      SessionLocalStorage.timerKey: [
        jsonEncode(validTimer.toJson()),
        'not json',
        jsonEncode({'id': 'missing-required-fields'}),
      ],
      SessionLocalStorage.focusKey: [
        jsonEncode({'id': 'missing-required-fields'}),
        jsonEncode(validFocus.toJson()),
      ],
    });

    final repository = SessionRepository();
    final stats = await repository.getStatistics();

    expect(await repository.getTimerSessions(), hasLength(1));
    expect(await repository.getFocusSessions(), hasLength(1));
    expect(stats.totalSeconds, 2100);
    expect(stats.sessionCount, 2);
    expect(stats.partialCount, 2);
  });

  test(
    'missing required fields are ignored without breaking statistics',
    () async {
      SharedPreferences.setMockInitialValues({
        SessionLocalStorage.timerKey: [
          jsonEncode({'id': 'timer-without-time'}),
        ],
        SessionLocalStorage.focusKey: [
          jsonEncode({'id': 'focus-without-time'}),
        ],
      });

      final repository = SessionRepository();
      final stats = await repository.getStatistics();

      expect(await repository.getAllSessions(), isEmpty);
      expect(stats.totalSeconds, 0);
      expect(stats.sessionCount, 0);
    },
  );

  test('malformed stored session list returns empty history safely', () async {
    SharedPreferences.setMockInitialValues({
      SessionLocalStorage.timerKey: 'this should be a string list',
      SessionLocalStorage.focusKey: 42,
    });

    final repository = SessionRepository();

    expect(await repository.getTimerSessions(), isEmpty);
    expect(await repository.getFocusSessions(), isEmpty);
    expect((await repository.getStatistics()).sessionCount, 0);
  });

  test('deleteSession removes only the targeted session', () async {
    final now = DateTime.now();
    final repository = SessionRepository();
    await repository.saveTimerSession(
      TimerSession(
        id: 'keep',
        createdAt: now,
        startedAt: now,
        endedAt: now,
        plannedSeconds: 600,
        completedSeconds: 600,
        isFinished: true,
        sessionType: SessionType.timer,
      ),
    );
    await repository.saveTimerSession(
      TimerSession(
        id: 'remove',
        createdAt: now,
        startedAt: now,
        endedAt: now,
        plannedSeconds: 600,
        completedSeconds: 300,
        isFinished: false,
        sessionType: SessionType.timer,
      ),
    );

    await repository.deleteSession('remove', SessionType.timer);

    final remaining = await repository.getTimerSessions();
    expect(remaining, hasLength(1));
    expect(remaining.single.id, 'keep');
  });

  test('deleteAllSessions clears both timer and focus history', () async {
    final now = DateTime.now();
    final repository = SessionRepository();
    await repository.saveTimerSession(
      TimerSession(
        id: 'timer-1',
        createdAt: now,
        startedAt: now,
        endedAt: now,
        plannedSeconds: 600,
        completedSeconds: 600,
        isFinished: true,
        sessionType: SessionType.timer,
      ),
    );
    await repository.saveFocusSession(
      FocusSession(
        id: 'focus-1',
        createdAt: now,
        endedAt: now,
        focusSeconds: 1500,
        breakSeconds: 300,
        cyclesPlanned: 1,
        cyclesCompleted: 1,
        totalFocusCompletedSeconds: 1500,
        isFinished: true,
      ),
    );

    await repository.deleteAllSessions();

    expect(await repository.getAllSessions(), isEmpty);
  });

  test(
    'deleteAllSessions mirrors every deleted id to onSessionDeleted',
    () async {
      final now = DateTime.now();
      final repository = SessionRepository();
      final deleted = <(String, SessionType)>[];
      repository.onSessionDeleted = (id, type) => deleted.add((id, type));

      await repository.saveTimerSession(
        TimerSession(
          id: 'timer-1',
          createdAt: now,
          startedAt: now,
          endedAt: now,
          plannedSeconds: 600,
          completedSeconds: 600,
          isFinished: true,
          sessionType: SessionType.timer,
        ),
        mirrorToServer: false,
      );
      await repository.saveFocusSession(
        FocusSession(
          id: 'focus-1',
          createdAt: now,
          endedAt: now,
          focusSeconds: 1500,
          breakSeconds: 300,
          cyclesPlanned: 1,
          cyclesCompleted: 1,
          totalFocusCompletedSeconds: 1500,
          isFinished: true,
        ),
        mirrorToServer: false,
      );

      await repository.deleteAllSessions();

      // A signed-in user's "delete all" must tell the server about every
      // session it wiped locally - otherwise the next sync pulls them all
      // back down since the server never heard they were deleted.
      expect(
        deleted,
        containsAll([
          ('timer-1', SessionType.timer),
          ('focus-1', SessionType.focus),
        ]),
      );
    },
  );

  test('checkpoint round-trips through save, read, and clear', () async {
    final repository = SessionRepository();
    final startedAt = DateTime(2026, 6, 22, 9);
    final checkpoint = RunningCheckpoint(
      type: CheckpointType.focus,
      startedAt: startedAt,
      savedAt: startedAt.add(const Duration(minutes: 3)),
      wasRunning: true,
      plannedSeconds: 1500,
      accumulatedSeconds: 180,
      breakSeconds: 300,
      cyclesPlanned: 4,
      cyclesCompleted: 1,
      isBreakPhase: true,
      remainingInPhaseSeconds: 120,
      focusCompletedSeconds: 1680,
    );

    await repository.saveCheckpoint(checkpoint);
    final read = await repository.readCheckpoint();

    expect(read, isNotNull);
    expect(read!.type, CheckpointType.focus);
    expect(read.cyclesCompleted, 1);
    expect(read.isBreakPhase, isTrue);
    expect(read.focusCompletedSeconds, 1680);

    await repository.clearCheckpoint();
    expect(await repository.readCheckpoint(), isNull);
  });

  test(
    'discardCheckpointAsPartialSession saves a partial session and clears it',
    () async {
      final repository = SessionRepository();
      final startedAt = DateTime(2026, 6, 22, 9);
      final checkpoint = RunningCheckpoint(
        type: CheckpointType.timer,
        startedAt: startedAt,
        savedAt: startedAt,
        wasRunning: false,
        plannedSeconds: 600,
        accumulatedSeconds: 240,
      );
      await repository.saveCheckpoint(checkpoint);

      await repository.discardCheckpointAsPartialSession(checkpoint);

      final sessions = await repository.getTimerSessions();
      expect(sessions, hasLength(1));
      expect(sessions.single.isFinished, isFalse);
      expect(sessions.single.completedSeconds, 240);
      expect(await repository.readCheckpoint(), isNull);
    },
  );

  group('date boundaries', () {
    // All boundaries below are computed relative to DateTime.now() (same as
    // getStatistics() itself, which has no injectable clock) with a small
    // safety margin around exact edges to avoid flakiness from the few
    // microseconds between building a session here and getStatistics()'s
    // own DateTime.now() call. Everything is local time, not UTC - a
    // pre-existing property of getStatistics(), not something this test or
    // the feature it covers changes; a session saved right at a DST
    // transition could shift which "day" bucket it lands in on some
    // platforms, but that's out of scope here.

    Future<TimerSession> seedTimer(
      SessionRepository repository, {
      required String id,
      required DateTime endedAt,
      int completedSeconds = 600,
    }) async {
      final session = TimerSession(
        id: id,
        createdAt: endedAt,
        startedAt: endedAt,
        endedAt: endedAt,
        plannedSeconds: 600,
        completedSeconds: completedSeconds,
        isFinished: true,
        sessionType: SessionType.timer,
      );
      await repository.saveTimerSession(session, mirrorToServer: false);
      return session;
    }

    test(
      'a session today counts toward todaySeconds, yesterday does not',
      () async {
        final repository = SessionRepository();
        final now = DateTime.now();
        final today = DateTime(now.year, now.month, now.day);

        await seedTimer(
          repository,
          id: 'today',
          endedAt: today.add(const Duration(hours: 23, minutes: 59)),
          completedSeconds: 100,
        );
        await seedTimer(
          repository,
          id: 'yesterday',
          endedAt: today.subtract(const Duration(minutes: 1)),
          completedSeconds: 200,
        );

        final stats = await repository.getStatistics();
        expect(stats.todaySeconds, 100);
      },
    );

    test(
      'weekSeconds is a rolling 7x24h window, not calendar-week-aligned',
      () async {
        final repository = SessionRepository();
        final now = DateTime.now();

        // Just outside the rolling window - excluded.
        await seedTimer(
          repository,
          id: 'outside-week',
          endedAt: now.subtract(const Duration(days: 7, seconds: 5)),
          completedSeconds: 111,
        );
        // Just inside the rolling window - included.
        await seedTimer(
          repository,
          id: 'inside-week',
          endedAt: now.subtract(const Duration(days: 6, hours: 23)),
          completedSeconds: 222,
        );

        final stats = await repository.getStatistics();
        expect(stats.weekSeconds, 222);
      },
    );

    test('monthSeconds includes the 1st of this month, excludes the last '
        'moment of the previous month', () async {
      final repository = SessionRepository();
      final now = DateTime.now();
      final monthStart = DateTime(now.year, now.month);

      await seedTimer(
        repository,
        id: 'first-of-month',
        endedAt: monthStart,
        completedSeconds: 333,
      );
      await seedTimer(
        repository,
        id: 'end-of-previous-month',
        endedAt: monthStart.subtract(const Duration(seconds: 1)),
        completedSeconds: 444,
      );

      final stats = await repository.getStatistics();
      expect(stats.monthSeconds, 333);
      // Exercises the same DateTime(year, month) construction that also
      // has to roll the year back correctly when the current month is
      // January - not separately testable with a fixed December/January
      // fixture since getStatistics() has no injectable clock, it always
      // anchors on the real DateTime.now().
    });

    test(
      'currentStreakDays counts consecutive active days ending today',
      () async {
        final repository = SessionRepository();
        final now = DateTime.now();
        final today = DateTime(now.year, now.month, now.day, 12);

        await seedTimer(repository, id: 'day-0', endedAt: today);
        await seedTimer(
          repository,
          id: 'day-1',
          endedAt: today.subtract(const Duration(days: 1)),
        );
        await seedTimer(
          repository,
          id: 'day-2',
          endedAt: today.subtract(const Duration(days: 2)),
        );

        final stats = await repository.getStatistics();
        expect(stats.currentStreakDays, 3);
      },
    );

    test('a day with only zero-second (failed) sessions is a gap', () async {
      final repository = SessionRepository();
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day, 12);

      await seedTimer(repository, id: 'day-0', endedAt: today);
      await seedTimer(
        repository,
        id: 'day-1-failed',
        endedAt: today.subtract(const Duration(days: 1)),
        completedSeconds: 0,
      );
      await seedTimer(
        repository,
        id: 'day-2',
        endedAt: today.subtract(const Duration(days: 2)),
      );

      final stats = await repository.getStatistics();
      expect(stats.currentStreakDays, 1);
    });

    test('a gap the day before today breaks the streak at 1', () async {
      final repository = SessionRepository();
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day, 12);

      await seedTimer(repository, id: 'day-0', endedAt: today);
      // day-1 (yesterday) deliberately missing.
      await seedTimer(
        repository,
        id: 'day-2',
        endedAt: today.subtract(const Duration(days: 2)),
      );

      final stats = await repository.getStatistics();
      expect(stats.currentStreakDays, 1);
    });

    test(
      'no session today but one yesterday keeps the streak alive at 1',
      () async {
        final repository = SessionRepository();
        final now = DateTime.now();
        final today = DateTime(now.year, now.month, now.day, 12);

        await seedTimer(
          repository,
          id: 'day-1',
          endedAt: today.subtract(const Duration(days: 1)),
        );

        final stats = await repository.getStatistics();
        expect(stats.currentStreakDays, 1);
      },
    );

    test('no session today or yesterday resets the streak to 0', () async {
      final repository = SessionRepository();
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day, 12);

      await seedTimer(
        repository,
        id: 'day-2',
        endedAt: today.subtract(const Duration(days: 2)),
      );

      final stats = await repository.getStatistics();
      expect(stats.currentStreakDays, 0);
    });

    test('bestStreakDays keeps a past longer run even if the current run is shorter', () async {
      final repository = SessionRepository();
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day, 12);

      // Current run: today only (streak of 1).
      await seedTimer(repository, id: 'day-0', endedAt: today);
      // A past 5-day run, well before today, separated by a gap.
      for (var i = 10; i <= 14; i++) {
        await seedTimer(
          repository,
          id: 'past-day-$i',
          endedAt: today.subtract(Duration(days: i)),
        );
      }

      final stats = await repository.getStatistics();
      expect(stats.currentStreakDays, 1);
      expect(stats.bestStreakDays, 5);
    });

    group('VIP streak freeze', () {
      DateTime day(int ago) {
        final now = DateTime.now();
        return DateTime(now.year, now.month, now.day - ago, 12);
      }

      Future<SessionRepository> seeded(List<int> daysAgo) async {
        final repository = SessionRepository()..streakFreezes = () => true;
        for (final ago in daysAgo) {
          await seedTimer(repository, id: 'd$ago', endedAt: day(ago));
        }
        return repository;
      }

      test('one missed day is bridged and marked protected', () async {
        final repository = await seeded([0, 1, 3, 4]);
        final stats = await repository.getStatistics();
        expect(stats.currentStreakDays, 4);
        final missed = day(2);
        expect(stats.protectedDays, {
          DateTime(missed.year, missed.month, missed.day),
        });
        expect(stats.bestStreakDays, 4);
      });

      test('only one freeze per 7 days', () async {
        // Gaps 3 days apart: the second can't be bridged.
        final repository = await seeded([0, 1, 3, 5, 6]);
        expect((await repository.getStatistics()).currentStreakDays, 3);
      });

      test('two missed days in a row are never bridged', () async {
        final repository = await seeded([0, 3, 4]);
        expect((await repository.getStatistics()).currentStreakDays, 1);
      });

      test('without VIP a gap breaks the streak', () async {
        final repository = (await seeded([0, 1, 3, 4]))
          ..streakFreezes = () => false;
        final stats = await repository.getStatistics();
        expect(stats.currentStreakDays, 2);
        expect(stats.protectedDays, isEmpty);
      });
    });
  });
}
