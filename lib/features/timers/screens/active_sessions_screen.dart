import '../../../core/theme/tokens.dart';

import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/time/runs.dart';
import '../../../core/time/timer_hub.dart';
import '../../../core/time/timer_program.dart';
import '../timer_labels.dart';
import '../widgets/run_tile.dart';
import '../widgets/timer_ring.dart';

/// Everything in the toolkit at a glance: running, paused, waiting and
/// finished-but-not-closed timers, the next one to end first.
class ActiveSessionsScreen extends StatefulWidget {
  const ActiveSessionsScreen({super.key});

  @override
  State<ActiveSessionsScreen> createState() => _ActiveSessionsScreenState();
}

class _ActiveSessionsScreenState extends State<ActiveSessionsScreen> {
  bool _byEnd = true;
  bool _grouped = false;

  /// Seconds until the run ends (current stage for runs without an end);
  /// paused / finished runs sort last.
  int _endKey(ActiveRun run, TimerHub hub) {
    if (run is! ProgramRun || run.status != RunStatus.running) return 1 << 30;
    final planned = run.plannedLength();
    final elapsed = run.tracker.elapsed(hub.time);
    if (planned == null) return run.position(hub.time).remainingSeconds;
    return (planned - elapsed).inSeconds;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final hub = TimerHub.instance;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.activeSessionsTitle),
        actions: [
          IconButton(
            tooltip: l10n.sortByEndTime,
            isSelected: _byEnd,
            onPressed: () => setState(() => _byEnd = !_byEnd),
            icon: const Icon(Icons.schedule_rounded),
          ),
          IconButton(
            tooltip: l10n.groupByCategory,
            isSelected: _grouped,
            onPressed: () => setState(() => _grouped = !_grouped),
            icon: const Icon(Icons.category_outlined),
          ),
        ],
      ),
      body: ListenableBuilder(
        listenable: hub,
        builder: (context, _) {
          final runs = hub.runs.toList();
          if (runs.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(Space.xxl),
                child: Text(l10n.noActiveTimers, textAlign: TextAlign.center),
              ),
            );
          }
          if (_byEnd) {
            runs.sort((a, b) => _endKey(a, hub).compareTo(_endKey(b, hub)));
          }
          final running = runs
              .where((r) => r.status == RunStatus.running)
              .length;
          final paused = runs
              .where(
                (r) =>
                    r.status == RunStatus.paused ||
                    r.status == RunStatus.waiting,
              )
              .length;
          final next = runs
              .whereType<ProgramRun>()
              .where((r) => r.status == RunStatus.running)
              .fold<ProgramRun?>(
                null,
                (best, r) =>
                    best == null || _endKey(r, hub) < _endKey(best, hub)
                    ? r
                    : best,
              );
          ProgramCategory categoryOf(ActiveRun r) =>
              r is ProgramRun ? r.program.category : ProgramCategory.other;
          final children = <Widget>[];
          if (_grouped) {
            for (final category in ProgramCategory.values) {
              final group = runs.where((r) => categoryOf(r) == category);
              if (group.isEmpty) continue;
              children.add(
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    Space.xs,
                    Space.md,
                    Space.xs,
                    Space.sm,
                  ),
                  child: Row(
                    children: [
                      Icon(categoryIcon(category), size: 18),
                      const SizedBox(width: Space.sm),
                      Text(
                        categoryLabel(category, l10n),
                        style: theme.textTheme.titleSmall,
                      ),
                    ],
                  ),
                ),
              );
              children.addAll(
                group.map((r) => RunTile(key: ValueKey(r.id), run: r)),
              );
            }
          } else {
            children.addAll(
              runs.map((r) => RunTile(key: ValueKey(r.id), run: r)),
            );
          }
          return ListView(
            padding: const EdgeInsets.fromLTRB(
              Space.lg,
              Space.sm,
              Space.lg,
              Space.xl,
            ),
            children: [
              Text(
                l10n.activeSummary(running, paused),
                style: theme.textTheme.titleMedium,
              ),
              if (next != null)
                LiveTicker(
                  active: true,
                  interval: const Duration(seconds: 1),
                  builder: (context) => Text(
                    l10n.nextToFinish(
                      runDisplayName(next, l10n),
                      formatClock(_endKey(next, hub)),
                    ),
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              const SizedBox(height: Space.sm),
              Wrap(
                spacing: 8,
                children: [
                  OutlinedButton.icon(
                    onPressed: running == 0 ? null : hub.pauseAll,
                    icon: const Icon(Icons.pause_rounded),
                    label: Text(l10n.pauseAllAction),
                  ),
                  OutlinedButton.icon(
                    onPressed: runs.any((r) => r.status == RunStatus.finished)
                        ? () {
                            for (final r in runs) {
                              if (r.status == RunStatus.finished) {
                                unawaited(hub.dismiss(r.id));
                              }
                            }
                          }
                        : null,
                    icon: const Icon(Icons.clear_all_rounded),
                    label: Text(l10n.clearFinishedAction),
                  ),
                ],
              ),
              const SizedBox(height: Space.sm),
              ...children,
            ],
          );
        },
      ),
    );
  }
}
