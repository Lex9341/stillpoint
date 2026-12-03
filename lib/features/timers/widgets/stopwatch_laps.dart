import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/time/runs.dart';
import '../../../core/time/timer_hub.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../timer_labels.dart';

/// Laps as plain text (also what "copy" and "share" produce).
String lapsAsText(List<int> laps, AppLocalizations l10n) {
  final stats = LapStats(laps);
  final buffer = StringBuffer()
    ..writeln('#\t${l10n.lapTime}\t${l10n.lapTotal}\t${l10n.lapDiff}');
  for (var i = 0; i < laps.length; i++) {
    final delta = stats.deltaOf(i);
    buffer.writeln(
      '${i + 1}\t${formatStopwatch(stats.durations[i])}\t'
      '${formatStopwatch(laps[i])}\t'
      '${delta == null ? '' : _signed(delta)}',
    );
  }
  if (stats.average != null) {
    buffer.writeln('${l10n.lapAverage}: ${formatStopwatch(stats.average!)}');
  }
  return buffer.toString();
}

String _signed(int ms) => '${ms < 0 ? '−' : '+'}${formatStopwatch(ms.abs())}';

class StopwatchLaps extends StatefulWidget {
  const StopwatchLaps({super.key, required this.runId});

  final String runId;

  @override
  State<StopwatchLaps> createState() => _StopwatchLapsState();
}

class _StopwatchLapsState extends State<StopwatchLaps> {
  bool _byDuration = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return ListenableBuilder(
      listenable: TimerHub.instance,
      builder: (context, _) {
        final run = TimerHub.instance.byId(widget.runId);
        if (run is! StopwatchRun || run.laps.isEmpty) {
          return Padding(
            padding: const EdgeInsets.all(Space.md),
            child: Text(
              l10n.noLapsYet,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
          );
        }
        final stats = LapStats(run.laps);
        final order = [for (var i = run.laps.length - 1; i >= 0; i--) i];
        if (_byDuration) {
          order.sort(
            (a, b) => stats.durations[a].compareTo(stats.durations[b]),
          );
        }
        final headerStyle = theme.textTheme.bodySmall;
        return Card(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              Space.lg,
              Space.sm,
              Space.sm,
              Space.md,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.lapsTitle(run.laps.length),
                        style: theme.textTheme.titleMedium,
                      ),
                    ),
                    IconButton(
                      tooltip: _byDuration
                          ? l10n.sortByNumber
                          : l10n.sortByLapTime,
                      icon: Icon(
                        _byDuration
                            ? Icons.format_list_numbered_rounded
                            : Icons.sort_rounded,
                      ),
                      onPressed: () =>
                          setState(() => _byDuration = !_byDuration),
                    ),
                    IconButton(
                      tooltip: l10n.copyAction,
                      icon: const Icon(Icons.copy_rounded),
                      onPressed: () async {
                        await Clipboard.setData(
                          ClipboardData(text: lapsAsText(run.laps, l10n)),
                        );
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text(l10n.copied)));
                      },
                    ),
                    IconButton(
                      tooltip: l10n.shareAction,
                      icon: const Icon(Icons.ios_share_rounded),
                      onPressed: () => SharePlus.instance.share(
                        ShareParams(text: lapsAsText(run.laps, l10n)),
                      ),
                    ),
                  ],
                ),
                if (stats.best != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: Space.sm),
                    child: Wrap(
                      spacing: 16,
                      children: [
                        Text(
                          '${l10n.lapBest}: ${formatStopwatch(stats.best!)}',
                        ),
                        Text(
                          '${l10n.lapWorst}: ${formatStopwatch(stats.worst!)}',
                        ),
                        Text(
                          '${l10n.lapAverage}: ${formatStopwatch(stats.average!)}',
                        ),
                      ],
                    ),
                  ),
                Row(
                  children: [
                    SizedBox(width: 36, child: Text('#', style: headerStyle)),
                    Expanded(child: Text(l10n.lapTime, style: headerStyle)),
                    Expanded(child: Text(l10n.lapTotal, style: headerStyle)),
                    Expanded(child: Text(l10n.lapDiff, style: headerStyle)),
                    const SizedBox(width: Space.xxl),
                  ],
                ),
                const Divider(),
                for (final i in order)
                  _LapRow(
                    number: i + 1,
                    duration: stats.durations[i],
                    total: run.laps[i],
                    delta: stats.deltaOf(i),
                    best: stats.best == stats.durations[i],
                    worst: stats.worst == stats.durations[i],
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _LapRow extends StatelessWidget {
  const _LapRow({
    required this.number,
    required this.duration,
    required this.total,
    required this.delta,
    required this.best,
    required this.worst,
  });

  final int number;
  final int duration;
  final int total;
  final int? delta;
  final bool best;
  final bool worst;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final mono = theme.textTheme.bodyMedium!.copyWith(
      color: theme.colorScheme.onSurface,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    final mark = best
        ? (
            Icons.arrow_downward_rounded,
            theme.colorScheme.tertiary,
            l10n.lapBest,
          )
        : worst
        ? (Icons.arrow_upward_rounded, theme.colorScheme.error, l10n.lapWorst)
        : null;
    return Semantics(
      label:
          '${l10n.lapNumber(number)}, ${formatStopwatch(duration)}'
          '${mark == null ? '' : ', ${mark.$3}'}',
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: Space.sm),
        child: Row(
          children: [
            SizedBox(width: 36, child: Text('$number', style: mono)),
            Expanded(
              child: Text(
                formatStopwatch(duration),
                style: mono.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
            Expanded(child: Text(formatStopwatch(total), style: mono)),
            Expanded(
              child: Text(
                delta == null ? '—' : _signed(delta!),
                style: mono.copyWith(
                  color: delta == null
                      ? null
                      : delta! < 0
                      ? theme.colorScheme.tertiary
                      : theme.colorScheme.error,
                ),
              ),
            ),
            SizedBox(
              width: 28,
              child: mark == null
                  ? null
                  : Icon(mark.$1, size: 18, color: mark.$2),
            ),
          ],
        ),
      ),
    );
  }
}
