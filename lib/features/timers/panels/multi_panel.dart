import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/time/runs.dart';
import '../../../core/time/timer_hub.dart';
import '../../../core/time/timer_program.dart';
import '../../../data/repositories/toolkit_settings_repository.dart';
import '../timer_labels.dart';
import '../timer_launcher.dart';
import '../widgets/duration_picker.dart';
import '../widgets/run_tile.dart';
import '../widgets/timer_ring.dart';

/// Several independent timers side by side.
class MultiPanel extends StatefulWidget {
  const MultiPanel({super.key});

  @override
  State<MultiPanel> createState() => _MultiPanelState();
}

class _MultiPanelState extends State<MultiPanel> {
  String _query = '';

  Future<void> _add() async {
    final result = await showModalBottomSheet<_NewTimer>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => const _AddTimerSheet(),
    );
    if (result == null || !mounted) return;
    await TimerLauncher.start(
      context,
      TimerProgram.countdown(
        id: TimerLauncher.quickId,
        name: result.name,
        seconds: result.seconds,
        category: result.category,
        warnings: ToolkitSettingsRepository.instance.settings.warnings,
      ),
      name: result.name,
      color: result.color,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hub = TimerHub.instance;
    return ListenableBuilder(
      listenable: hub,
      builder: (context, _) {
        final all = hub.programRuns.toList();
        final query = _query.toLowerCase();
        final runs = query.isEmpty
            ? all
            : all
                  .where(
                    (r) =>
                        runDisplayName(r, l10n).toLowerCase().contains(query),
                  )
                  .toList();
        final running = all.where((r) => r.status == RunStatus.running);
        return ListView(
          padding: const EdgeInsets.fromLTRB(
            Space.lg,
            Space.sm,
            Space.lg,
            Space.xl,
          ),
          children: [
            if (running.isNotEmpty)
              Center(
                child: SizedBox(
                  width: 200,
                  height: 200,
                  child: LiveTicker(
                    active: true,
                    interval: const Duration(milliseconds: 500),
                    builder: (context) => _Composition(runs: running.take(4)),
                  ),
                ),
              ),
            const SizedBox(height: Space.sm),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: l10n.searchTimersHint,
                      prefixIcon: const Icon(Icons.search_rounded),
                      isDense: true,
                    ),
                    onChanged: (v) => setState(() => _query = v),
                  ),
                ),
                const SizedBox(width: Space.sm),
                IconButton(
                  tooltip: l10n.pauseAllAction,
                  onPressed: running.isEmpty ? null : hub.pauseAll,
                  icon: const Icon(Icons.pause_circle_outline_rounded),
                ),
              ],
            ),
            const SizedBox(height: Space.md),
            FilledButton.tonalIcon(
              onPressed: _add,
              icon: const Icon(Icons.add_rounded),
              label: Text(l10n.addTimerAction),
            ),
            const SizedBox(height: Space.md),
            if (all.isEmpty)
              Padding(
                padding: const EdgeInsets.all(Space.xl),
                child: Text(
                  l10n.multiEmpty,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              )
            else if (query.isNotEmpty)
              for (final run in runs) RunTile(key: ValueKey(run.id), run: run)
            else
              ReorderableListView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                buildDefaultDragHandles: false,
                onReorderItem: (oldIndex, newIndex) {
                  final ids = runs.map((r) => r.id).toList();
                  ids.insert(newIndex, ids.removeAt(oldIndex));
                  hub.setOrder(ids);
                },
                children: [
                  for (var i = 0; i < runs.length; i++)
                    RunTile(
                      key: ValueKey(runs[i].id),
                      run: runs[i],
                      dragIndex: i,
                    ),
                ],
              ),
          ],
        );
      },
    );
  }
}

/// Up to four running timers as concentric rings.
class _Composition extends StatelessWidget {
  const _Composition({required this.runs});

  final Iterable<ProgramRun> runs;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final palette = runPalette(scheme);
    final time = TimerHub.instance.time;
    final settings = ToolkitSettingsRepository.instance.settings;
    final values = [
      for (final (i, run) in runs.indexed)
        RingValue(
          1 - run.position(time).stageProgress,
          palette[(run.color == 0 ? i + 1 : run.color) % palette.length],
        ),
    ];
    final soonest = runs
        .map((r) => r.position(time).remainingSeconds)
        .reduce((a, b) => a < b ? a : b);
    return TimerRing(
      rings: values,
      style: settings.ringStyle == RingStyle.double
          ? RingStyle.thick
          : settings.ringStyle,
      thickness: 8,
      child: FittedBox(
        child: Text(
          formatClock(soonest),
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ),
    );
  }
}

class _NewTimer {
  const _NewTimer(this.name, this.seconds, this.category, this.color);

  final String name;
  final int seconds;
  final ProgramCategory category;
  final int color;
}

class _AddTimerSheet extends StatefulWidget {
  const _AddTimerSheet();

  @override
  State<_AddTimerSheet> createState() => _AddTimerSheetState();
}

class _AddTimerSheetState extends State<_AddTimerSheet> {
  final _name = TextEditingController();
  int _seconds = 5 * 60;
  ProgramCategory _category = ProgramCategory.cooking;
  int _color = 1;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final palette = runPalette(Theme.of(context).colorScheme);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        0,
        16,
        16 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _name,
              autofocus: true,
              maxLength: ProgramLimits.maxNameLength,
              decoration: InputDecoration(labelText: l10n.timerNameHint),
            ),
            DurationPicker(
              seconds: _seconds,
              onChanged: (v) => setState(() => _seconds = v),
            ),
            const SizedBox(height: Space.sm),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final seconds in const [60, 180, 300, 600, 900, 1800])
                  ActionChip(
                    label: Text(formatDurationShort(seconds, l10n)),
                    onPressed: () => setState(() => _seconds = seconds),
                  ),
              ],
            ),
            const SizedBox(height: Space.md),
            DropdownButtonFormField<ProgramCategory>(
              initialValue: _category,
              decoration: InputDecoration(labelText: l10n.categoryLabel),
              items: [
                for (final c in ProgramCategory.values)
                  DropdownMenuItem(
                    value: c,
                    child: Text(categoryLabel(c, l10n)),
                  ),
              ],
              onChanged: (v) => setState(() => _category = v ?? _category),
            ),
            const SizedBox(height: Space.md),
            Text(l10n.colorLabel),
            const SizedBox(height: Space.sm),
            Wrap(
              spacing: 8,
              children: [
                for (var i = 1; i < palette.length; i++)
                  Semantics(
                    selected: _color == i,
                    button: true,
                    label: '${l10n.colorLabel} $i',
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () => setState(() => _color = i),
                      child: CircleAvatar(
                        radius: 18,
                        backgroundColor: palette[i],
                        child: _color == i
                            ? const Icon(
                                Icons.check_rounded,
                                color: Colors.black,
                              )
                            : null,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: Space.lg),
            FilledButton.icon(
              onPressed: _seconds < 1
                  ? null
                  : () => Navigator.pop(
                      context,
                      _NewTimer(_name.text.trim(), _seconds, _category, _color),
                    ),
              icon: const Icon(Icons.play_arrow_rounded),
              label: Text(l10n.start),
            ),
          ],
        ),
      ),
    );
  }
}
