import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:in_app_review/in_app_review.dart';

import '../../core/l10n/l10n.dart';
import '../../data/repositories/app_preferences_repository.dart';
import '../../data/repositories/session_repository.dart';
import '../../data/services/notification_service.dart';
import '../../core/time/runs.dart';
import '../../core/time/timer_hub.dart';
import '../../core/time/timer_program.dart';
import '../../data/repositories/toolkit_settings_repository.dart';
import '../../data/services/flip_detector.dart';
import '../../data/services/toolkit_feedback_service.dart';
import '../timers/screens/run_screen.dart';
import 'flip_intro_screen.dart';

/// Starts sessions from the home and focus tabs, with the one-time setup
/// around them: notification permission and the exact-alarm explanation
/// before the first session, and the store review prompt after a few
/// successful ones.
abstract final class SessionLauncher {
  /// Finished sessions before asking for a review: by then the user knows
  /// whether the app works for them, and is asking right after a success.
  static const reviewAfterFinishedSessions = 3;

  static Future<void> startTimer(
    BuildContext context, {
    required int minutes,
    String? tag,
  }) async {
    await AppPreferencesRepository.instance.setLastTimerMinutes(minutes);
    if (!context.mounted) return;
    await _start(
      context,
      program: TimerProgram.countdown(
        id: 'home',
        name: context.l10n.timer,
        seconds: minutes * 60,
        category: ProgramCategory.work,
      ),
      source: RunSource.home,
      tag: tag,
    );
  }

  /// Focus cycles are a Pomodoro program: [cycles] focus blocks with a
  /// break between them and none after the last - the same sequence the
  /// old focus screen ran.
  static Future<void> startFocus(
    BuildContext context, {
    required int focusMinutes,
    required int breakMinutes,
    required int cycles,
    String? tag,
  }) => _start(
    context,
    program: focusProgram(
      name: context.l10n.focus,
      focusMinutes: focusMinutes,
      breakMinutes: breakMinutes,
      cycles: cycles,
    ),
    source: RunSource.focus,
    tag: tag,
  );

  /// A Pomodoro from the Timers tab is a focus session too: it gets the
  /// label, flip mode and the full-screen run, like the old Focus tab did.
  static Future<void> startPomodoro(
    BuildContext context,
    TimerProgram program, {
    String? name,
    String? project,
    String? task,
    String? tag,
  }) => _start(
    context,
    program: program,
    source: RunSource.focus,
    tag: tag,
    name: name,
    project: project,
    task: task,
  );

  static TimerProgram focusProgram({
    required String name,
    required int focusMinutes,
    required int breakMinutes,
    required int cycles,
  }) => TimerProgram.pomodoro(
    id: 'focus',
    name: name,
    workSeconds: focusMinutes * 60,
    shortBreakSeconds: breakMinutes * 60,
    longBreakSeconds: 0,
    sessionsBeforeLong: cycles,
  );

  /// Creates the run in [TimerHub] and opens it. With flip mode the run
  /// waits until the phone is put face down.
  static Future<void> _start(
    BuildContext context, {
    required TimerProgram program,
    required RunSource source,
    String? tag,
    String? name,
    String? project,
    String? task,
  }) async {
    await prepareAlerts(context);
    if (!context.mounted) return;
    final flip =
        AppPreferencesRepository.instance.flipModeEnabled &&
        FlipDetector.instance.isSupported;
    if (flip) {
      await FlipIntroScreen.maybeShow(context);
      if (!context.mounted) return;
    }
    final ProgramRun run;
    try {
      run = TimerHub.instance.startProgram(
        program,
        name: name,
        project: project,
        task: task,
        source: source,
        tag: tag,
        autoStart: !flip,
      );
    } on StateError {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(context.l10n.tooManyTimers)));
      return;
    }
    if (!flip) {
      unawaited(ToolkitFeedbackService.instance.play(ToolkitEvent.start));
    }
    await Navigator.of(
      context,
    ).push<void>(MaterialPageRoute(builder: (_) => RunScreen(runId: run.id)));
    await maybeRequestReview();
  }

  /// The running Home / Focus session, if any (one at a time, like before).
  static ActiveRun? activeSession([RunSource? source]) => TimerHub.instance.runs
      .where(
        (r) =>
            r.isSession &&
            (source == null || r.source == source) &&
            r.status != RunStatus.finished,
      )
      .lastOrNull;

  static Future<void> prepareAlerts(BuildContext context) async {
    final preferences = AppPreferencesRepository.instance;
    if (!preferences.notificationsEnabled) return;
    final notifications = NotificationService.instance;
    final allowed = await notifications.requestPermission();
    if (!allowed || preferences.exactAlarmPromptShown) return;
    if (await notifications.canScheduleExact()) return;
    await preferences.markExactAlarmPromptShown();
    if (!context.mounted) return;
    final l10n = context.l10n;
    final allow = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.alarm_on_outlined),
        title: Text(l10n.exactAlarmDialogTitle),
        content: Text(l10n.exactAlarmDialogBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.notNowAction),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.allowAction),
          ),
        ],
      ),
    );
    if (allow ?? false) await notifications.requestExactAlarms();
  }

  /// Asks once, only on mobile, and only right after a finished session.
  static Future<void> maybeRequestReview() async {
    final preferences = AppPreferencesRepository.instance;
    if (preferences.reviewRequested || kIsWeb) return;
    if (defaultTargetPlatform != TargetPlatform.android &&
        defaultTargetPlatform != TargetPlatform.iOS) {
      return;
    }
    final sessions = await SessionRepository.instance.getAllSessions();
    if (sessions.isEmpty || !sessions.first.isFinished) return;
    final finished = sessions.where((s) => s.isFinished).length;
    if (finished < reviewAfterFinishedSessions) return;
    try {
      final review = InAppReview.instance;
      if (!await review.isAvailable()) return;
      await preferences.markReviewRequested();
      await review.requestReview();
    } on Object {
      // The store decides whether to show the dialog; failures are harmless.
    }
  }
}
