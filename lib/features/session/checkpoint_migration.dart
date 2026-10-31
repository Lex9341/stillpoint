import '../../core/time/runs.dart';
import '../../core/time/timer_hub.dart';
import '../../core/time/timer_program.dart';
import '../../data/models/running_checkpoint.dart';
import '../../l10n/generated/app_localizations.dart';

/// Where a session saved by the pre-1.3.1 Home / Focus screens had got to,
/// as elapsed time of the equivalent program.
Duration checkpointElapsed(RunningCheckpoint c) {
  if (c.type == CheckpointType.timer) {
    return Duration(seconds: c.accumulatedSeconds.clamp(0, c.plannedSeconds));
  }
  final focus = c.plannedSeconds;
  final rest = c.breakSeconds;
  final done = c.cyclesCompleted.clamp(0, c.cyclesPlanned);
  final phase = c.isBreakPhase ? rest : focus;
  final remaining = c.remainingInPhaseSeconds.clamp(0, phase);
  // A break follows every completed focus block except the last.
  final breaksPassed = c.isBreakPhase ? done - 1 : done;
  final seconds =
      done * focus +
      (rest > 0 ? breaksPassed.clamp(0, done) * rest : 0) +
      (phase - remaining);
  return Duration(seconds: seconds);
}

TimerProgram checkpointProgram(RunningCheckpoint c, AppLocalizations l10n) =>
    c.type == CheckpointType.timer
    ? TimerProgram.countdown(
        id: 'home',
        name: l10n.timer,
        seconds: c.plannedSeconds,
        category: ProgramCategory.work,
      )
    : TimerProgram.pomodoro(
        id: 'focus',
        name: l10n.focus,
        workSeconds: c.plannedSeconds,
        shortBreakSeconds: c.breakSeconds,
        longBreakSeconds: 0,
        sessionsBeforeLong: c.cyclesPlanned,
      );

/// Continues an old checkpoint as a [TimerHub] run, paused or running as it
/// was saved. Time while the app was closed is not counted - the old screens
/// resumed the same way.
ProgramRun adoptCheckpoint(RunningCheckpoint c, AppLocalizations l10n) =>
    TimerHub.instance.adoptSession(
      checkpointProgram(c, l10n),
      elapsed: checkpointElapsed(c),
      running: c.wasRunning,
      source: c.type == CheckpointType.timer ? RunSource.home : RunSource.focus,
      startedAt: c.startedAt,
      tag: c.tag,
      interruptions: c.interruptions,
    );
