import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/time/runs.dart';
import '../../core/time/timer_hub.dart';
import '../../core/time/timer_program.dart';
import '../../data/repositories/toolkit_settings_repository.dart';
import '../../data/services/toolkit_feedback_service.dart';
import '../session/session_launcher.dart';
import 'screens/run_screen.dart';

/// Starting toolkit timers from any screen: notification permission on the
/// first start, the start cue, usage for suggestions, then the engine.
abstract final class TimerLauncher {
  static Future<ProgramRun?> start(
    BuildContext context,
    TimerProgram program, {
    String? name,
    String? project,
    String? task,
    int color = 0,
    bool openScreen = false,
  }) async {
    await SessionLauncher.prepareAlerts(context);
    if (!context.mounted) return null;
    final ProgramRun run;
    try {
      run = TimerHub.instance.startProgram(
        program,
        name: name,
        project: project,
        task: task,
        color: color,
      );
    } on StateError {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l10n.tooManyTimers)));
      return null;
    }
    unawaited(ToolkitFeedbackService.instance.play(ToolkitEvent.start));
    unawaited(
      ToolkitSettingsRepository.instance.recordUse(
        usageKeyFor(program),
        DateTime.now(),
      ),
    );
    if (openScreen && context.mounted) {
      unawaited(openRun(context, run.id));
    }
    return run;
  }

  /// Id of programs built on the fly (a countdown from the picker, a
  /// Pomodoro from its settings) rather than taken from the library.
  static const quickId = 'quick';

  /// Quick countdowns are remembered by length, library programs by id.
  static String usageKeyFor(TimerProgram program) =>
      program.id == quickId && program.mode == TimerMode.countdown
      ? 'countdown:${program.blocks.first.stages.first.seconds}'
      : 'program:${program.id}';

  static Future<void> openRun(BuildContext context, String runId) =>
      Navigator.of(
        context,
      ).push<void>(MaterialPageRoute(builder: (_) => RunScreen(runId: runId)));
}
