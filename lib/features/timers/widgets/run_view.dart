import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/time/clock.dart';
import '../../../core/time/runs.dart';
import '../../../core/time/timer_hub.dart';
import '../../../core/time/timer_program.dart';
import '../../../core/widgets/app_buttons.dart';
import '../../../core/widgets/flip_clock.dart';
import '../../../data/models/session_summary.dart';
import '../../../data/repositories/app_preferences_repository.dart';
import '../../../data/repositories/session_repository.dart';
import '../../../data/repositories/toolkit_settings_repository.dart';
import '../../../data/services/screen_awake_service.dart';
import '../../../data/services/toolkit_feedback_service.dart';
import '../../session/flip_session_layer.dart';
import '../timer_labels.dart';
import 'timer_ring.dart';

/// Asks before throwing away progress; returns true to go ahead.
Future<bool> confirmAction(
  BuildContext context, {
  required String title,
  required String message,
  required String confirm,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(context.l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: Text(confirm),
        ),
      ],
    ),
  );
  return result ?? false;
}

Future<void> confirmReset(BuildContext context, ActiveRun run) async {
  final l10n = context.l10n;
  if (run.startedAt != null && run.status != RunStatus.finished) {
    final ok = await confirmAction(
      context,
      title: l10n.resetTimerTitle,
      message: l10n.resetTimerMessage,
      confirm: l10n.resetAction,
    );
    if (!ok) return;
  }
  await TimerHub.instance.reset(run.id);
}

Future<void> confirmFinish(BuildContext context, ActiveRun run) async {
  final l10n = context.l10n;
  final ok = await confirmAction(
    context,
    title: l10n.finishTimerTitle,
    message: l10n.finishTimerMessage,
    confirm: l10n.finishAction,
  );
  if (ok) await TimerHub.instance.finish(run.id);
}

/// What one frame of a run looks like, derived from the engine only.
class _Look {
  _Look(this.run, this.time, ColorScheme scheme, AppTokens tokens) {
    final r = run;
    if (r is ProgramRun) {
      final pos = r.position(time);
      final kind = pos.stage.stage.kind;
      isBreak = kind == StageKind.rest || kind == StageKind.longRest;
      final palette = runPalette(scheme);
      color = r.color > 0 && !isBreak
          ? palette[r.color % palette.length]
          : switch (kind) {
              StageKind.longRest => tokens.longBreakTint,
              StageKind.rest => tokens.breakTint,
              _ => stageColor(kind, scheme),
            };
      stageIndex = pos.index;
      stageKind = kind;
    } else {
      isBreak = false;
      color = scheme.primary;
      stageIndex = 0;
      stageKind = null;
    }
  }

  final ActiveRun run;
  final TimeSource time;
  late final bool isBreak;
  late final Color color;
  late final int stageIndex;
  late final StageKind? stageKind;
}

/// The main timer: flip-clock digits, a progress track, one status line,
/// one big primary button and a few secondary ones. Renders only what the
/// engine says; every button goes through [TimerHub].
class RunView extends StatelessWidget {
  const RunView({
    super.key,
    required this.runId,
    this.onFullscreen,
    this.showControls = true,
    this.large = false,
    this.minHeight,
    this.onDismissed,
  });

  final String runId;
  final VoidCallback? onFullscreen;
  final bool showControls;

  /// Full-focus layout: nothing but the digits.
  final bool large;

  /// When set, the view fills at least this height and pins the controls to
  /// the bottom, in reach of the thumb.
  final double? minHeight;

  /// Called after "Stop" on a finished run removed it.
  final VoidCallback? onDismissed;

  @override
  Widget build(BuildContext context) {
    final hub = TimerHub.instance;
    return ListenableBuilder(
      listenable: Listenable.merge([hub, ToolkitSettingsRepository.instance]),
      builder: (context, _) {
        final run = hub.byId(runId);
        if (run == null) return const SizedBox.shrink();
        final settings = ToolkitSettingsRepository.instance.settings;
        final look = _Look(
          run,
          hub.time,
          Theme.of(context).colorScheme,
          context.tokens,
        );
        final dial0 = _Announcer(
          run: run,
          look: look,
          child: LiveTicker(
            active: run.status == RunStatus.running,
            interval: run is StopwatchRun && settings.showHundredths
                ? const Duration(milliseconds: 40)
                : const Duration(milliseconds: 200),
            builder: (context) => _Dial(
              run: run,
              look: look,
              settings: settings,
              large: large,
              onFullscreen: onFullscreen,
            ),
          ),
        );
        final dial = KeepScreenAwake(
          active: run.status == RunStatus.running,
          child: dial0,
        );
        if (large) return dial;
        final details = run is ProgramRun
            ? run.status == RunStatus.finished
                  ? _FinishedSummary(run: run)
                  : LiveTicker(
                      active: run.status == RunStatus.running,
                      interval: const Duration(milliseconds: 500),
                      builder: (context) =>
                          _ProgramDetails(run: run, look: look),
                    )
            : null;
        final controls = showControls
            ? _Controls(run: run, onDismissed: onDismissed)
            : null;

        return LayoutBuilder(
          builder: (context, constraints) {
            // Two columns only in landscape; a portrait tablet keeps the
            // phone layout with bigger digits.
            final wide =
                controls != null &&
                constraints.maxWidth >= 640 &&
                MediaQuery.orientationOf(context) == Orientation.landscape;
            if (wide) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    flex: 3,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        dial,
                        if (details != null) ...[
                          const SizedBox(height: Space.md),
                          details,
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: Space.xl),
                  Expanded(flex: 2, child: controls),
                ],
              );
            }
            final top = Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                dial,
                if (details != null) ...[
                  const SizedBox(height: Space.md),
                  details,
                ],
              ],
            );
            final column = Column(
              // The empty first child centres the dial in the space above
              // the controls, which stay pinned to the bottom.
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SizedBox.shrink(),
                top,
                if (controls != null) ...[
                  const SizedBox(height: Space.xl),
                  controls,
                ],
              ],
            );
            if (minHeight == null) return column;
            return ConstrainedBox(
              constraints: BoxConstraints(minHeight: minHeight!),
              child: column,
            );
          },
        );
      },
    );
  }
}

/// Speaks only the moments that matter - pause, resume, a new stage, the
/// end - never every second.
class _Announcer extends StatefulWidget {
  const _Announcer({
    required this.run,
    required this.look,
    required this.child,
  });

  final ActiveRun run;
  final _Look look;
  final Widget child;

  @override
  State<_Announcer> createState() => _AnnouncerState();
}

class _AnnouncerState extends State<_Announcer> {
  late RunStatus _status = widget.run.status;
  late int _stage = widget.look.stageIndex;

  @override
  void didUpdateWidget(_Announcer old) {
    super.didUpdateWidget(old);
    final status = widget.run.status;
    final stage = widget.look.stageIndex;
    String? message;
    final l10n = context.l10n;
    final run = widget.run;
    if (status != _status &&
        (status == RunStatus.paused ||
            status == RunStatus.finished ||
            (status == RunStatus.running && _status == RunStatus.paused))) {
      message = runStatusLabel(status, l10n);
    } else if (stage != _stage && run is ProgramRun) {
      message = stageLabel(
        run.position(TimerHub.instance.time).stage.stage,
        l10n,
      );
    }
    _status = status;
    _stage = stage;
    final visible =
        TickerMode.valuesOf(context).enabled &&
        (ModalRoute.of(context)?.isCurrent ?? true);
    if (message != null && visible) {
      unawaited(
        SemanticsService.sendAnnouncement(
          View.of(context),
          message,
          Directionality.of(context),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// Header, digits, progress and status - the part that changes every tick.
class _Dial extends StatelessWidget {
  const _Dial({
    required this.run,
    required this.look,
    required this.settings,
    required this.large,
    this.onFullscreen,
  });

  final ActiveRun run;
  final _Look look;
  final ToolkitSettings settings;
  final bool large;
  final VoidCallback? onFullscreen;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final time = TimerHub.instance.time;
    final status = run.status;
    final r = run;

    late final String digits;
    String? fraction;
    late final double progress;
    late final String header;
    late final String spoken;
    DateTime? endsAt;

    if (r is ProgramRun) {
      final pos = r.position(time);
      final remaining = status == RunStatus.finished ? 0 : pos.remainingSeconds;
      final stageLength = r.cursor.lengthOf(pos.index).inSeconds;
      digits = formatFixedClock(remaining, showHours: stageLength >= 3600);
      progress = status == RunStatus.finished ? 1 : pos.stageProgress;
      final multiStage = (r.program.stageCount ?? 2) > 1;
      header = multiStage
          ? stageLabel(pos.stage.stage, l10n)
          : runDisplayName(r, l10n);
      spoken = l10n.timeRemaining(formatClock(remaining));
      if (status == RunStatus.running) {
        final planned = r.plannedLength();
        final left = planned == null
            ? Duration(seconds: remaining)
            : planned - r.tracker.elapsed(time);
        endsAt = DateTime.now().add(left);
      }
    } else if (r is StopwatchRun) {
      final ms = r.tracker.elapsed(time).inMilliseconds;
      digits = formatFixedClock(ms ~/ 1000);
      if (settings.showHundredths) {
        fraction = '.${((ms % 1000) ~/ 10).toString().padLeft(2, '0')}';
      }
      final lapStart = r.laps.isEmpty ? 0 : r.laps.last;
      // Current lap against the previous one (or a minute): a visual cue.
      final reference = r.laps.isEmpty
          ? 60000
          : LapStats(r.laps).durations.last;
      progress = ((ms - lapStart) % reference) / reference;
      header = r.laps.isEmpty
          ? l10n.modeStopwatch
          : l10n.lapNumber(r.laps.length + 1);
      spoken = l10n.elapsedTime(formatClock(ms ~/ 1000));
    }

    final display = TimerDisplay(
      text: digits,
      fraction: fraction,
      maxHeight: large ? 360 : 200,
      dimmed: status == RunStatus.paused,
      tint: look.isBreak ? look.color : null,
      semanticsLabel: spoken,
      reduceMotion: settings.reduceMotion,
    );
    if (large) return display;

    final thin =
        settings.ringStyle == RingStyle.thin ||
        settings.ringStyle == RingStyle.minimal;
    final tokens = context.tokens;
    final statusColor = switch (status) {
      RunStatus.running => look.color,
      RunStatus.finished =>
        r.endReason == RunEndReason.failed
            ? tokens.failedTint
            : tokens.doneTint,
      RunStatus.paused => tokens.pausedTint,
      _ => theme.colorScheme.onSurfaceVariant,
    };
    final endsText = endsAt == null
        ? null
        : l10n.endsAt(
            MaterialLocalizations.of(context).formatTimeOfDay(
              TimeOfDay.fromDateTime(endsAt),
              alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(
                context,
              ),
            ),
          );

    return AnimatedContainer(
      duration: Motion.slow,
      padding: const EdgeInsets.fromLTRB(
        Space.xl,
        Space.md,
        Space.md,
        Space.xl,
      ),
      decoration: BoxDecoration(
        color: Color.alphaBlend(
          look.color.withValues(alpha: look.isBreak ? 0.12 : 0.04),
          theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
        ),
        borderRadius: BorderRadius.circular(Radii.lg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                look.isBreak ? Icons.local_cafe_rounded : runIconFor(r),
                size: 18,
                color: look.color,
              ),
              const SizedBox(width: Space.sm),
              Expanded(
                child: Text(
                  header,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: look.color,
                    letterSpacing: 0.4,
                  ),
                ),
              ),
              if (onFullscreen != null)
                IconButton(
                  onPressed: onFullscreen,
                  icon: const Icon(Icons.fullscreen_rounded),
                  tooltip: l10n.fullscreen,
                )
              else
                const SizedBox(height: Space.xxxl),
            ],
          ),
          const SizedBox(height: Space.sm),
          Padding(
            padding: const EdgeInsets.only(right: Space.md),
            child: Center(child: display),
          ),
          const SizedBox(height: Space.lg),
          Padding(
            padding: const EdgeInsets.only(right: Space.md),
            child: TimerProgressBar(
              value: progress,
              color: look.color,
              thickness: thin ? 4 : (settings.ringThickness / 1.5).clamp(4, 10),
              glow: settings.ringStyle == RingStyle.glow,
            ),
          ),
          const SizedBox(height: Space.md),
          Row(
            children: [
              Icon(runStatusIcon(status), size: 18, color: statusColor),
              const SizedBox(width: Space.xs),
              Flexible(
                child: Text(
                  [
                    // A flip session's break: say the phone is free.
                    if (look.isBreak &&
                        status == RunStatus.running &&
                        FlipSessionLayer.appliesTo(r))
                      l10n.breakNoFlip
                    else
                      runStatusLabel(status, l10n),
                    ?endsText,
                  ].join('  ·  '),
                  maxLines: 2,
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: statusColor,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

IconData runIconFor(ActiveRun run) => switch (run) {
  StopwatchRun() => Icons.timer_outlined,
  ProgramRun(:final program) => switch (program.mode) {
    TimerMode.pomodoro => Icons.center_focus_strong_rounded,
    TimerMode.interval => Icons.fitness_center_rounded,
    _ => Icons.hourglass_bottom_rounded,
  },
};

/// Round / next stage / Pomodoro dots / overall progress.
class _ProgramDetails extends StatelessWidget {
  const _ProgramDetails({required this.run, required this.look});

  final ProgramRun run;
  final _Look look;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final time = TimerHub.instance.time;
    final pos = run.position(time);
    final program = run.program;
    final count = program.stageCount;
    final lines = <Widget>[];

    if (program.mode == TimerMode.pomodoro) {
      final stages = program.blocks.first.stages;
      final perCycle = stages.where((s) => s.kind == StageKind.work).length;
      final done = run.completedWorkStages(time);
      final inCycle = done % perCycle;
      final current = pos.stage.stage.kind == StageKind.work
          ? inCycle + 1
          : (inCycle == 0 && done > 0 ? perCycle : inCycle);
      final filled = pos.stage.stage.kind == StageKind.work
          ? inCycle
          : (inCycle == 0 && done > 0 ? perCycle : inCycle);
      lines.add(
        Semantics(
          label: l10n.pomodoroDone(done),
          excludeSemantics: true,
          child: Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: Space.xs / 2,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: Space.sm),
                child: Text(
                  l10n.pomodoroSessionOf(current, perCycle),
                  style: theme.textTheme.titleMedium,
                ),
              ),
              for (var i = 0; i < perCycle; i++)
                Padding(
                  padding: const EdgeInsets.all(Space.xs / 2),
                  child: Icon(
                    i < filled ? Icons.circle : Icons.circle_outlined,
                    size: 12,
                    color: theme.colorScheme.primary,
                  ),
                ),
            ],
          ),
        ),
      );
    } else if (pos.stage.roundsInBlock > 1) {
      lines.add(
        Text(
          l10n.roundOf(pos.stage.round, pos.stage.roundsInBlock),
          style: theme.textTheme.titleMedium,
        ),
      );
    }
    if (program.repeatsForever || program.repeat > 1) {
      lines.add(
        Text(
          program.repeatsForever
              ? l10n.cycleNumber(pos.stage.cycle)
              : l10n.cycleOf(pos.stage.cycle, program.repeat),
          style: theme.textTheme.bodyMedium,
        ),
      );
    }
    final hasNext = count == null || pos.index < count - 1;
    if (hasNext && (count ?? 2) > 1) {
      final next = program.stageAt(pos.index + 1);
      final nextLength = run.cursor.lengthOf(pos.index + 1).inSeconds;
      lines.add(
        Text(
          l10n.nextStage(
            stageLabel(next.stage, l10n),
            formatDurationShort(nextLength, l10n),
          ),
          style: theme.textTheme.bodyMedium,
        ),
      );
    }
    final planned = run.plannedLength();
    if (planned != null && (count ?? 1) > 1) {
      final elapsed = run.tracker.elapsed(time);
      final fraction = planned.inMilliseconds == 0
          ? 0.0
          : (elapsed.inMilliseconds / planned.inMilliseconds).clamp(0.0, 1.0);
      lines.add(
        Padding(
          padding: const EdgeInsets.only(top: Space.sm),
          child: Column(
            children: [
              TimerProgressBar(
                value: fraction,
                color: theme.colorScheme.onSurfaceVariant,
                thickness: 4,
                semanticsLabel: l10n.overallProgress,
              ),
              const SizedBox(height: Space.xs),
              Text(
                l10n.totalLeft(
                  formatClock((planned - elapsed).inSeconds.clamp(0, 1 << 30)),
                ),
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        ),
      );
    }
    if (run.project != null || run.task != null) {
      lines.add(
        Padding(
          padding: const EdgeInsets.only(top: Space.xs),
          child: Text(
            [run.project, run.task].whereType<String>().join(' · '),
            style: theme.textTheme.bodySmall,
          ),
        ),
      );
    }
    if (lines.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Space.sm),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < lines.length; i++) ...[
            if (i > 0) const SizedBox(height: Space.xs),
            lines[i],
          ],
        ],
      ),
    );
  }
}

enum _MenuAction { finish, reset, minusMinute, skipStage }

/// One primary button in thumb reach; reset / +1 min / lap next to it;
/// the rest behind "More". A finished run gets big "Stop" and "+5 min".
class _Controls extends StatelessWidget {
  const _Controls({required this.run, this.onDismissed});

  final ActiveRun run;
  final VoidCallback? onDismissed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hub = TimerHub.instance;
    final status = run.status;
    final program = run is ProgramRun ? run as ProgramRun : null;

    Future<void> stop() async {
      HapticFeedback.mediumImpact();
      await hub.dismiss(run.id);
      onDismissed?.call();
    }

    if (status == RunStatus.finished) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Same width as the primary button, also on tablets.
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Row(
              children: [
                Expanded(
                  child: FilledButton.tonalIcon(
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(64),
                    ),
                    onPressed: stop,
                    icon: const Icon(Icons.stop_rounded, size: 28),
                    label: Text(l10n.stopAction),
                  ),
                ),
                if (program != null) ...[
                  const SizedBox(width: Space.md),
                  Expanded(
                    child: PrimaryButton(
                      large: true,
                      icon: Icons.more_time_rounded,
                      label: l10n.plusFiveMinutes,
                      onPressed: () {
                        HapticFeedback.lightImpact();
                        hub.extend(run.id, 5 * 60);
                      },
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (program != null) ...[
            const SizedBox(height: Space.sm),
            TextButton.icon(
              onPressed: () => hub.repeat(run.id),
              icon: const Icon(Icons.replay_rounded),
              label: Text(l10n.repeatAction),
            ),
          ],
        ],
      );
    }

    final (IconData icon, String label) = switch (status) {
      RunStatus.ready => (Icons.play_arrow_rounded, l10n.start),
      RunStatus.running => (Icons.pause_rounded, l10n.pause),
      RunStatus.paused => (Icons.play_arrow_rounded, l10n.resume),
      RunStatus.waiting => (Icons.skip_next_rounded, l10n.nextAction),
      RunStatus.finished => (Icons.replay_rounded, l10n.repeatAction),
    };

    void primary() {
      HapticFeedback.lightImpact();
      if (status == RunStatus.ready) {
        unawaited(ToolkitFeedbackService.instance.play(ToolkitEvent.start));
      }
      hub.toggle(run.id);
    }

    final multiStage = (program?.program.stageCount ?? 1) > 1;
    // Home / Focus sessions end with "Finish" (saved to statistics), so it
    // is in reach; "Reset" (discards progress) moves behind "More".
    final session = run.isSession;
    final menu = <PopupMenuEntry<_MenuAction>>[
      if (status != RunStatus.ready && !session)
        PopupMenuItem(
          value: _MenuAction.finish,
          child: ListTile(
            leading: const Icon(Icons.stop_rounded),
            title: Text(l10n.finishAction),
          ),
        ),
      if (status != RunStatus.ready && session)
        PopupMenuItem(
          value: _MenuAction.reset,
          child: ListTile(
            leading: const Icon(Icons.restart_alt_rounded),
            title: Text(l10n.resetAction),
          ),
        ),
      if (program != null)
        PopupMenuItem(
          value: _MenuAction.minusMinute,
          child: ListTile(
            leading: const Icon(Icons.remove_rounded),
            title: Text(l10n.minusMinute),
          ),
        ),
      if (multiStage)
        PopupMenuItem(
          value: _MenuAction.skipStage,
          child: ListTile(
            leading: const Icon(Icons.skip_next_rounded),
            title: Text(l10n.skipStage),
          ),
        ),
    ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        PrimaryButton(
          large: true,
          icon: icon,
          label: label,
          onPressed: primary,
        ),
        const SizedBox(height: Space.md),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: Space.sm,
          runSpacing: Space.sm,
          children: [
            if (status != RunStatus.ready)
              session
                  ? SecondaryButton(
                      icon: Icons.stop_rounded,
                      label: l10n.finishAction,
                      onPressed: () => confirmFinish(context, run),
                    )
                  : SecondaryButton(
                      icon: Icons.restart_alt_rounded,
                      label: l10n.resetAction,
                      onPressed: () => confirmReset(context, run),
                    ),
            if (program != null)
              SecondaryButton(
                tonal: true,
                icon: Icons.add_rounded,
                label: l10n.plusMinute,
                onPressed: () => hub.addTime(run.id, 60),
              ),
            if (run is StopwatchRun)
              SecondaryButton(
                tonal: true,
                icon: Icons.flag_outlined,
                label: l10n.lapAction,
                onPressed: status == RunStatus.running
                    ? () {
                        HapticFeedback.selectionClick();
                        hub.lap(run.id);
                      }
                    : null,
              ),
            if (menu.isNotEmpty)
              PopupMenuButton<_MenuAction>(
                tooltip: l10n.moreActions,
                icon: const Icon(Icons.more_horiz_rounded),
                itemBuilder: (_) => menu,
                onSelected: (action) {
                  switch (action) {
                    case _MenuAction.finish:
                      confirmFinish(context, run);
                    case _MenuAction.reset:
                      confirmReset(context, run);
                    case _MenuAction.minusMinute:
                      hub.addTime(run.id, -60);
                    case _MenuAction.skipStage:
                      hub.skipStage(run.id);
                  }
                },
              ),
          ],
        ),
      ],
    );
  }
}

/// What a finished run achieved, instead of a bare "00:00": the time spent,
/// its label, and - for focus sessions, which count toward it - where the
/// daily goal stands now.
class _FinishedSummary extends StatefulWidget {
  const _FinishedSummary({required this.run});

  final ProgramRun run;

  @override
  State<_FinishedSummary> createState() => _FinishedSummaryState();
}

class _FinishedSummaryState extends State<_FinishedSummary> {
  late Future<SessionStatistics> _stats;

  @override
  void initState() {
    super.initState();
    _stats = SessionRepository.instance.getStatistics();
    // The session is saved a moment after the run finishes; pick it up.
    SessionRepository.instance.addListener(_reload);
  }

  @override
  void dispose() {
    SessionRepository.instance.removeListener(_reload);
    super.dispose();
  }

  void _reload() {
    if (!mounted) return;
    setState(() => _stats = SessionRepository.instance.getStatistics());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final run = widget.run;
    final time = TimerHub.instance.time;
    final work = run.workSeconds(time);
    final seconds = work > 0 ? work : run.activeTime(time).inSeconds;
    final goal = AppPreferencesRepository.instance.dailyGoalMinutes;
    final countsTowardGoal = run.isSession && goal > 0;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: Space.sm),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.check_circle_rounded,
                color: context.tokens.doneTint,
                size: 22,
              ),
              const SizedBox(width: Space.sm),
              Flexible(
                child: Text(
                  l10n.sessionComplete,
                  style: theme.textTheme.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: Space.xs),
          Text(
            formatDurationShort(seconds, l10n),
            style: theme.textTheme.headlineMedium?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (run.tag != null || run.project != null) ...[
            const SizedBox(height: Space.xs),
            Text(
              [run.tag, run.project, run.task].whereType<String>().join(' · '),
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
          ],
          // The pickup count is a mirror of attention, not a penalty.
          if (FlipSessionLayer.appliesTo(run) ||
              (run.isSession && run.interruptions > 0)) ...[
            const SizedBox(height: Space.xs),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.pan_tool_alt_outlined,
                  size: 16,
                  color: run.interruptions == 0
                      ? context.tokens.doneTint
                      : theme.colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: Space.xs),
                Flexible(
                  child: Text(
                    l10n.pickupsSummary(run.interruptions),
                    style: theme.textTheme.bodySmall,
                  ),
                ),
              ],
            ),
          ],
          if (countsTowardGoal)
            FutureBuilder<SessionStatistics>(
              future: _stats,
              builder: (context, snapshot) {
                final stats = snapshot.data;
                if (stats == null) return const SizedBox(height: 44);
                final done = stats.todaySeconds ~/ 60;
                final reached = done >= goal;
                return ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 320),
                  child: Padding(
                    padding: const EdgeInsets.only(top: Space.md),
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(Radii.sm),
                          child: LinearProgressIndicator(
                            value: (done / goal).clamp(0.0, 1.0),
                            minHeight: 8,
                          ),
                        ),
                        const SizedBox(height: Space.xs),
                        Text(
                          reached
                              ? l10n.goalReached
                              : '${l10n.goalProgress(done, goal)} · '
                                    '${l10n.goalRemaining(goal - done)}',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}
