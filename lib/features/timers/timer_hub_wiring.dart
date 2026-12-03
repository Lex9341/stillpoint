import 'dart:async';
import 'dart:convert';
import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/time/clock.dart';
import '../../core/time/runs.dart';
import '../../core/time/timer_hub.dart';
import '../../core/time/timer_program.dart';
import '../../data/models/activity_record.dart';
import '../../data/models/focus_session.dart';
import '../../data/models/timer_session.dart';
import '../../data/repositories/activity_repository.dart';
import '../../data/repositories/app_preferences_repository.dart';
import '../../data/repositories/session_repository.dart';
import '../../data/repositories/toolkit_settings_repository.dart';
import '../../data/services/notification_service.dart';
import '../../data/services/toolkit_feedback_service.dart';
import '../../l10n/generated/app_localizations.dart';
import 'timer_labels.dart';

class SharedPrefsRunStore implements RunStore {
  static const key = 'timer_hub_runs_v1';

  @override
  Future<List<Map<String, dynamic>>> load() async {
    final raw = (await SharedPreferences.getInstance()).getString(key);
    if (raw == null) return const [];
    final decoded = jsonDecode(raw);
    if (decoded is! List) return const [];
    return [
      for (final entry in decoded)
        if (entry is Map<String, dynamic>) entry,
    ];
  }

  @override
  Future<void> save(List<Map<String, dynamic>> runs) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(key, jsonEncode(runs));
  }
}

/// The app's side of [HubEffects]: sounds and haptics, history, and system
/// notifications while in background.
class AppHubEffects implements HubEffects {
  static const actionPause = 'tk_pause';
  static const actionStop = 'tk_stop';

  /// Localized strings without a BuildContext (notifications are built
  /// while the app is going to background).
  static AppLocalizations l10n() {
    final language = AppPreferencesRepository.instance.language;
    final locale = language == 'system'
        ? PlatformDispatcher.instance.locale
        : Locale(language);
    try {
      return lookupAppLocalizations(Locale(locale.languageCode));
    } on Object {
      return lookupAppLocalizations(const Locale('en'));
    }
  }

  @override
  void cue(TimerCue cue) {
    final event = switch (cue.kind) {
      CueKind.tick => ToolkitEvent.lastSeconds,
      CueKind.warning => ToolkitEvent.warning,
      CueKind.finished => ToolkitEvent.finish,
      CueKind.stageStart => switch (cue.stageKind) {
        StageKind.rest || StageKind.longRest => ToolkitEvent.restStart,
        _ => ToolkitEvent.workStart,
      },
    };
    unawaited(ToolkitFeedbackService.instance.play(event));
  }

  @override
  Future<void> recordHistory(ActiveRun run, TimeSource time) async {
    final now = time.now();
    final ActivityRecord record;
    switch (run) {
      case ProgramRun():
        final pos = run.position(time);
        final work = run.workSeconds(time);
        record = ActivityRecord.fromRun(
          run,
          now,
          activeSeconds: run.activeTime(time).inSeconds,
          workSeconds: work,
          stagesCompleted: pos.finished ? pos.index + 1 : pos.index,
          stagesPlanned: run.program.stageCount,
          plannedSeconds: run.plannedLength()?.inSeconds,
        );
        if (run.source == RunSource.home) {
          await _mirrorTimer(run, record);
        } else if (run.source == RunSource.focus ||
            (run.program.mode == TimerMode.pomodoro && work >= 60)) {
          await _mirrorPomodoro(run, record, time);
        }
      case StopwatchRun():
        record = ActivityRecord.fromRun(
          run,
          now,
          activeSeconds: run.tracker.elapsed(time).inSeconds,
        );
    }
    await ActivityRepository.instance.save(record);
  }

  /// Pomodoro work also counts as focus time, so it feeds the daily goal,
  /// streaks, achievements and (when signed in) sync like Focus sessions.
  /// Same id on every save, so an extended run updates instead of adding.
  Future<void> _mirrorPomodoro(
    ProgramRun run,
    ActivityRecord record,
    TimeSource time,
  ) async {
    final stages = run.program.blocks.first.stages;
    int firstOf(StageKind kind) => stages
        .firstWhere(
          (s) => s.kind == kind,
          orElse: () =>
              const TimerStage(name: '', kind: StageKind.rest, seconds: 0),
        )
        .seconds;
    final workPerCycle = stages.where((s) => s.kind == StageKind.work).length;
    final failed = record.reason == RunEndReason.failed;
    final completed = failed ? 0 : run.completedWorkStages(time);
    try {
      await SessionRepository.instance.saveFocusSession(
        FocusSession(
          id: 'tk-${run.id}',
          createdAt: record.startedAt,
          endedAt: record.endedAt,
          focusSeconds: firstOf(StageKind.work),
          breakSeconds: firstOf(StageKind.rest),
          cyclesPlanned: run.program.repeatsForever
              ? completed
              : workPerCycle * run.program.repeat,
          cyclesCompleted: completed,
          totalFocusCompletedSeconds: failed ? 0 : record.workSeconds,
          isFinished: record.completed,
          tag: run.tag,
          interruptions: run.interruptions,
        ),
      );
    } on Object {
      // The toolkit history entry is what matters; focus stats are a bonus.
    }
  }

  /// A Home timer is a focus-statistics session, exactly like the timer
  /// screen used to save it (with its label and flip-mode interruptions).
  Future<void> _mirrorTimer(ProgramRun run, ActivityRecord record) async {
    final planned = run.plannedLength()?.inSeconds ?? record.activeSeconds;
    try {
      await SessionRepository.instance.saveTimerSession(
        TimerSession(
          id: 'tk-${run.id}',
          createdAt: record.startedAt,
          startedAt: record.startedAt,
          endedAt: record.endedAt,
          plannedSeconds: planned,
          completedSeconds: record.reason == RunEndReason.failed
              ? 0
              : record.completed
              ? planned
              : record.activeSeconds.clamp(0, planned),
          isFinished: record.completed,
          sessionType: SessionType.timer,
          tag: run.tag,
          interruptions: run.interruptions,
        ),
      );
    } on Object {
      // Same as above: never let statistics break the timer.
    }
  }

  @override
  Future<void> scheduleBackgroundAlerts(
    List<ActiveRun> active,
    List<BackgroundAlert> alerts,
  ) async {
    final preferences = AppPreferencesRepository.instance;
    if (!preferences.notificationsEnabled) return;
    final notifications = NotificationService.instance;
    final strings = l10n();
    final now = DateTime.now();
    final time = TimerHub.instance.time;
    final slots = <String, int>{};
    for (final run in active.take(NotificationService.toolkitSlots)) {
      final slot = slots.length;
      slots[run.id] = slot;
      final actions = [
        (actionPause, strings.pause),
        (actionStop, strings.finishAction),
      ];
      switch (run) {
        case ProgramRun():
          final pos = run.position(time);
          await notifications.showToolkitOngoing(
            slot: slot,
            title: runDisplayName(run, strings),
            body: stageLabel(pos.stage.stage, strings),
            payload: run.id,
            actions: actions,
            until: now.add(pos.stageRemaining),
          );
        case StopwatchRun():
          await notifications.showToolkitOngoing(
            slot: slot,
            title: runDisplayName(run, strings),
            body: strings.modeStopwatch,
            payload: run.id,
            actions: actions,
            countingUpFrom: now.subtract(run.tracker.elapsed(time)),
          );
      }
    }
    final perRun = <String, int>{};
    for (final alert in alerts) {
      final slot = slots[alert.run.id];
      if (slot == null) continue;
      final index = perRun[alert.run.id] = (perRun[alert.run.id] ?? -1) + 1;
      final name = runDisplayName(alert.run, strings);
      final stage = alert.stage;
      await notifications.scheduleToolkitAlert(
        slot: slot,
        index: index,
        at: alert.at,
        title: alert.finishesRun
            ? strings.timerDoneTitle(name)
            : stage == null
            ? strings.stageEndedTitle(name)
            : '$name · ${stageLabel(stage.stage, strings)}',
        body: alert.finishesRun
            ? strings.timerDoneBody
            : stage == null || !alert.run.program.autoAdvance
            ? strings.stageWaitingBody
            : stage.roundsInBlock > 1
            ? strings.roundOf(stage.round, stage.roundsInBlock)
            : strings.nextStageStarted,
        payload: alert.run.id,
        vibrate: ToolkitFeedbackService.vibrates(ToolkitEvent.finish),
        nextBoundaryAt: alert.nextBoundaryAt,
      );
    }
  }

  @override
  Future<void> cancelBackgroundAlerts() =>
      NotificationService.instance.cancelToolkit();
}

/// Asks the app shell to show a run (from a notification tap).
final timerOpenRequests = ValueNotifier<String?>(null);

/// Connects [TimerHub.instance] to the app: storage, effects, lifecycle and
/// notification actions. Call once from main.
Future<void> wireTimerHub() async {
  final hub = TimerHub.instance = TimerHub(
    store: SharedPrefsRunStore(),
    effects: AppHubEffects(),
  );
  // Anything still on screen from a previous process is replaced by the
  // restored state below.
  await NotificationService.instance.cancelToolkit();
  await NotificationService.instance.cancelLegacySessionAlerts();
  await hub.restore();
  WidgetsBinding.instance.addObserver(_HubLifecycle(hub));
  NotificationService.instance.responses.listen(_handleResponse);
  final launch = await NotificationService.instance.launchResponse();
  if (launch != null) _handleResponse(launch);
}

void _handleResponse(NotificationResponse response) {
  final runId = response.payload;
  final action = response.actionId;
  if (runId == null || runId.isEmpty) return;
  final hub = TimerHub.instance;
  if (hub.byId(runId) == null) return;
  switch (action) {
    case AppHubEffects.actionPause:
      hub.pause(runId);
    case AppHubEffects.actionStop:
      unawaited(hub.finish(runId));
    default:
      break;
  }
  timerOpenRequests.value = runId;
}

class _HubLifecycle with WidgetsBindingObserver {
  _HubLifecycle(this.hub);

  final TimerHub hub;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        unawaited(hub.setForeground(true));
      case AppLifecycleState.paused:
      case AppLifecycleState.hidden:
        unawaited(hub.setForeground(false));
      case AppLifecycleState.inactive:
      case AppLifecycleState.detached:
        break;
    }
  }
}
