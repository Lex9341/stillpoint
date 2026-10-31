import 'package:flip_focus/data/models/focus_session.dart';
import 'package:flip_focus/data/models/running_checkpoint.dart';
import 'package:flip_focus/data/models/timer_session.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final at = DateTime(2026, 10, 19, 12);

  test('sessions saved before tags existed still load', () {
    final timer = TimerSession.fromJson({
      'id': '1',
      'createdAt': at.toIso8601String(),
      'startedAt': at.toIso8601String(),
      'endedAt': at.toIso8601String(),
      'plannedSeconds': 60,
      'completedSeconds': 60,
      'isFinished': true,
      'sessionType': 'timer',
    });
    expect(timer.tag, isNull);
    expect(timer.interruptions, 0);
    // Untouched sessions serialize exactly as before (no new keys), so the
    // server and older app versions see the same payload.
    expect(timer.toJson().containsKey('tag'), isFalse);
    expect(timer.toJson().containsKey('interruptions'), isFalse);
  });

  test('tag and interruptions round-trip through JSON', () {
    final focus = FocusSession(
      id: '2',
      createdAt: at,
      endedAt: at,
      focusSeconds: 1500,
      breakSeconds: 300,
      cyclesPlanned: 4,
      cyclesCompleted: 2,
      totalFocusCompletedSeconds: 3000,
      isFinished: false,
      tag: 'English',
      interruptions: 3,
    );
    final copy = FocusSession.fromJson(focus.toJson());
    expect(copy.tag, 'English');
    expect(copy.interruptions, 3);

    final checkpoint = RunningCheckpoint.fromJson(
      RunningCheckpoint(
        type: CheckpointType.timer,
        startedAt: at,
        savedAt: at,
        wasRunning: true,
        plannedSeconds: 60,
        accumulatedSeconds: 10,
        tag: '@work',
        interruptions: 1,
      ).toJson(),
    );
    expect(checkpoint.tag, '@work');
    expect(checkpoint.interruptions, 1);
  });
}
