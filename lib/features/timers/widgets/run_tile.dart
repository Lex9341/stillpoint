import '../../../core/theme/tokens.dart';

import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/time/runs.dart';
import '../../../core/time/timer_hub.dart';
import '../timer_labels.dart';
import '../timer_launcher.dart';
import 'run_view.dart';
import 'timer_ring.dart';

/// Compact row for one run: name, time, progress, state, pause/resume and
/// finish. Tapping opens the full run screen.
class RunTile extends StatelessWidget {
  const RunTile({super.key, required this.run, this.dragIndex});

  final ActiveRun run;

  /// Shows a drag handle when inside a ReorderableListView.
  final int? dragIndex;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final hub = TimerHub.instance;
    final palette = runPalette(theme.colorScheme);
    final color = palette[run.color % palette.length];
    final status = run.status;
    return Card(
      margin: const EdgeInsets.only(bottom: Space.sm),
      child: InkWell(
        borderRadius: BorderRadius.circular(Radii.lg),
        onTap: () => unawaited(TimerLauncher.openRun(context, run.id)),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            Space.sm,
            Space.md,
            Space.xs,
            Space.md,
          ),
          child: LiveTicker(
            active: status == RunStatus.running,
            interval: const Duration(milliseconds: 250),
            builder: (context) {
              final (
                String time,
                double progress,
                String detail,
              ) = switch (run) {
                final ProgramRun r => () {
                  final pos = r.position(hub.time);
                  final multi = (r.program.stageCount ?? 2) > 1;
                  return (
                    formatClock(
                      status == RunStatus.finished ? 0 : pos.remainingSeconds,
                    ),
                    1 - pos.stageProgress,
                    multi ? stageLabel(pos.stage.stage, l10n) : '',
                  );
                }(),
                final StopwatchRun r => (
                  formatStopwatch(
                    r.tracker.elapsed(hub.time).inMilliseconds,
                    hundredths: false,
                  ),
                  0.0,
                  l10n.modeStopwatch,
                ),
              };
              return Row(
                children: [
                  if (dragIndex != null)
                    ReorderableDragStartListener(
                      index: dragIndex!,
                      child: const Padding(
                        padding: EdgeInsets.all(Space.xs),
                        child: Icon(Icons.drag_indicator_rounded),
                      ),
                    ),
                  SizedBox(
                    width: 44,
                    height: 44,
                    child: TimerRing(
                      rings: [RingValue(progress, color)],
                      thickness: 4,
                      child: const SizedBox.shrink(),
                    ),
                  ),
                  const SizedBox(width: Space.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          runDisplayName(run, l10n),
                          style: theme.textTheme.titleMedium,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Row(
                          children: [
                            Icon(runStatusIcon(status), size: 14),
                            const SizedBox(width: Space.xs),
                            Flexible(
                              child: Text(
                                [
                                  runStatusLabel(status, l10n),
                                  if (detail.isNotEmpty) detail,
                                ].join(' · '),
                                style: theme.textTheme.bodySmall,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Text(
                    time,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                  if (status != RunStatus.finished)
                    IconButton(
                      tooltip: switch (status) {
                        RunStatus.running => l10n.pause,
                        RunStatus.waiting => l10n.nextAction,
                        RunStatus.ready => l10n.start,
                        _ => l10n.resume,
                      },
                      onPressed: () => hub.toggle(run.id),
                      icon: Icon(
                        status == RunStatus.running
                            ? Icons.pause_rounded
                            : status == RunStatus.waiting
                            ? Icons.skip_next_rounded
                            : Icons.play_arrow_rounded,
                      ),
                    ),
                  IconButton(
                    tooltip: status == RunStatus.finished
                        ? l10n.closeAction
                        : l10n.finishAction,
                    onPressed: () =>
                        status == RunStatus.finished || run.startedAt == null
                        ? unawaited(hub.dismiss(run.id))
                        : unawaited(confirmFinish(context, run)),
                    icon: Icon(
                      status == RunStatus.finished
                          ? Icons.close_rounded
                          : Icons.stop_rounded,
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
