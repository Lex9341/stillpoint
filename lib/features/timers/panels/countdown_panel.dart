import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/time/runs.dart';
import '../../../core/time/timer_hub.dart';
import '../../../core/time/timer_program.dart';
import '../../../data/repositories/program_library_repository.dart';
import '../../../data/repositories/toolkit_settings_repository.dart';
import '../builtin_programs.dart';
import '../screens/run_screen.dart';
import '../timer_labels.dart';
import '../timer_launcher.dart';
import '../widgets/duration_picker.dart';
import '../widgets/run_view.dart';

/// Shows the current run of a mode when there is one, else [setup]. "New"
/// returns to setup; the run keeps going and stays in active timers.
class ModeRunSwitch extends StatefulWidget {
  const ModeRunSwitch({
    super.key,
    required this.findRun,
    required this.setup,
    this.below,
  });

  final ActiveRun? Function(TimerHub hub) findRun;
  final Widget setup;

  /// Extra content under the running view (e.g. stopwatch laps).
  final Widget Function(ActiveRun run)? below;

  @override
  State<ModeRunSwitch> createState() => _ModeRunSwitchState();
}

class _ModeRunSwitchState extends State<ModeRunSwitch> {
  /// Run the user stepped away from with "New timer"; hidden until another
  /// run of this mode appears.
  String? _hiddenRunId;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hub = TimerHub.instance;
    return ListenableBuilder(
      listenable: hub,
      builder: (context, _) {
        final run = widget.findRun(hub);
        if (run == null || run.id == _hiddenRunId) {
          final others = hub.runs.where((r) => r.isActive).length;
          return ListView(
            padding: const EdgeInsets.fromLTRB(
              Space.lg,
              Space.sm,
              Space.lg,
              Space.xl,
            ),
            children: [
              widget.setup,
              if (others > 0) ...[
                const SizedBox(height: Space.md),
                Center(
                  child: Text(
                    l10n.otherRunningCount(others),
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              ],
            ],
          );
        }
        final pin = widget.below == null;
        return LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(
              Space.lg,
              Space.sm,
              Space.lg,
              Space.lg,
            ),
            child: Column(
              children: [
                RunView(
                  runId: run.id,
                  onFullscreen: () => openFullscreen(context, run.id),
                  // Leaves room for the "New timer" button underneath.
                  minHeight: pin && constraints.hasBoundedHeight
                      ? (constraints.maxHeight - Space.sm - Space.lg - 56)
                            .clamp(0, double.infinity)
                      : null,
                ),
                if (widget.below != null) ...[
                  const SizedBox(height: Space.lg),
                  widget.below!(run),
                ],
                const SizedBox(height: Space.sm),
                TextButton.icon(
                  onPressed: () async {
                    if (run.status == RunStatus.finished ||
                        run.status == RunStatus.ready) {
                      await hub.dismiss(run.id);
                    } else {
                      setState(() => _hiddenRunId = run.id);
                    }
                  },
                  icon: const Icon(Icons.add_rounded),
                  label: Text(l10n.newTimerAction),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class CountdownPanel extends StatelessWidget {
  const CountdownPanel({super.key});

  @override
  Widget build(BuildContext context) => ModeRunSwitch(
    findRun: (hub) => hub.programRuns
        .where((r) => r.program.mode == TimerMode.countdown)
        .lastOrNull,
    setup: const _CountdownSetup(),
  );
}

class _CountdownSetup extends StatefulWidget {
  const _CountdownSetup();

  @override
  State<_CountdownSetup> createState() => _CountdownSetupState();
}

class _CountdownSetupState extends State<_CountdownSetup> {
  final _settings = ToolkitSettingsRepository.instance;
  final _name = TextEditingController();
  ProgramCategory _category = ProgramCategory.other;
  bool _editingPresets = false;

  ToolkitSettings get s => _settings.settings;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _setSeconds(int value) =>
      _settings.update((s) => s.countdownSeconds = value);

  Future<void> _start() async {
    final seconds = s.countdownSeconds;
    if (seconds <= 0) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l10n.setDurationFirst)));
      return;
    }
    final program = TimerProgram.countdown(
      id: TimerLauncher.quickId,
      name: _name.text.trim(),
      seconds: seconds,
      category: _category,
      repeat: s.countdownRepeat,
      warnings: s.warnings,
    );
    await TimerLauncher.start(context, program, name: _name.text.trim());
  }

  Future<void> _addPreset() async {
    final l10n = context.l10n;
    if (s.quickPresets.length >= ToolkitSettings.maxPresets) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.presetLimitReached)));
      return;
    }
    final seconds = await showDurationKeypad(context);
    if (seconds == null || !mounted) return;
    final label = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(formatClock(seconds)),
        content: TextField(
          controller: label,
          maxLength: 30,
          decoration: InputDecoration(hintText: l10n.presetLabelHint),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.save),
          ),
        ],
      ),
    );
    final text = label.text.trim();
    label.dispose();
    if (ok != true) return;
    await _settings.update(
      (s) => s.quickPresets = [...s.quickPresets, QuickPreset(seconds, text)],
    );
  }

  Future<void> _customWarning() async {
    final seconds = await showDurationKeypad(context);
    if (seconds == null || seconds > 3600) return;
    await _settings.update((s) {
      if (!s.warnings.contains(seconds) && s.warnings.length < 5) {
        s.warnings = [...s.warnings, seconds]..sort((a, b) => b - a);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return ListenableBuilder(
      listenable: _settings,
      builder: (context, _) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _Suggestions(),
          Card(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                Space.md,
                Space.sm,
                Space.md,
                Space.lg,
              ),
              child: Column(
                children: [
                  DurationPicker(
                    seconds: s.countdownSeconds,
                    onChanged: _setSeconds,
                  ),
                  const SizedBox(height: Space.md),
                  SizedBox(
                    width: 220,
                    height: 56,
                    child: FilledButton.icon(
                      onPressed: s.countdownSeconds > 0 ? _start : null,
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: Text(l10n.start),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: Space.lg),
          Row(
            children: [
              Expanded(
                child: Text(
                  l10n.quickPresetsTitle,
                  style: theme.textTheme.titleMedium,
                ),
              ),
              TextButton(
                onPressed: () =>
                    setState(() => _editingPresets = !_editingPresets),
                child: Text(
                  _editingPresets ? l10n.done : l10n.editPresetsAction,
                ),
              ),
            ],
          ),
          if (_editingPresets)
            _PresetEditor(onAdd: _addPreset)
          else
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final preset in s.quickPresets)
                  ActionChip(
                    label: Text(
                      preset.label.isEmpty
                          ? formatDurationShort(preset.seconds, l10n)
                          : '${preset.label} · ${formatClock(preset.seconds)}',
                    ),
                    onPressed: () => _setSeconds(preset.seconds),
                  ),
              ],
            ),
          const SizedBox(height: Space.lg),
          ExpansionTile(
            tilePadding: EdgeInsets.zero,
            title: Text(l10n.moreOptions),
            children: [
              TextField(
                controller: _name,
                maxLength: ProgramLimits.maxNameLength,
                decoration: InputDecoration(labelText: l10n.timerNameHint),
              ),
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
                onChanged: (value) =>
                    setState(() => _category = value ?? _category),
              ),
              const SizedBox(height: Space.md),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  l10n.repeatLabel,
                  style: theme.textTheme.titleSmall,
                ),
              ),
              const SizedBox(height: Space.sm),
              SegmentedButton<int>(
                segments: [
                  ButtonSegment(value: 1, label: Text(l10n.repeatOnce)),
                  ButtonSegment(value: 3, label: Text(l10n.repeatTimes(3))),
                  ButtonSegment(value: 5, label: Text(l10n.repeatTimes(5))),
                  ButtonSegment(value: 0, label: Text(l10n.repeatForever)),
                ],
                selected: {
                  const [1, 3, 5, 0].contains(s.countdownRepeat)
                      ? s.countdownRepeat
                      : 1,
                },
                onSelectionChanged: (value) =>
                    _settings.update((s) => s.countdownRepeat = value.first),
              ),
              const SizedBox(height: Space.md),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  l10n.warningsLabel,
                  style: theme.textTheme.titleSmall,
                ),
              ),
              const SizedBox(height: Space.sm),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final w in {10, 30, 60, ...s.warnings})
                    FilterChip(
                      label: Text(formatDurationShort(w, l10n)),
                      selected: s.warnings.contains(w),
                      onSelected: (on) => _settings.update((s) {
                        final list = [...s.warnings]..remove(w);
                        if (on && list.length < 5) list.add(w);
                        s.warnings = list..sort((a, b) => b - a);
                      }),
                    ),
                  ActionChip(
                    avatar: const Icon(Icons.add_rounded, size: 18),
                    label: Text(l10n.customWarning),
                    onPressed: _customWarning,
                  ),
                ],
              ),
              const SizedBox(height: Space.sm),
            ],
          ),
        ],
      ),
    );
  }
}

class _PresetEditor extends StatelessWidget {
  const _PresetEditor({required this.onAdd});

  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repo = ToolkitSettingsRepository.instance;
    final presets = repo.settings.quickPresets;
    return Card(
      child: Column(
        children: [
          ReorderableListView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            buildDefaultDragHandles: false,
            onReorderItem: (oldIndex, newIndex) => repo.update((s) {
              final list = [...s.quickPresets];
              final item = list.removeAt(oldIndex);
              list.insert(newIndex, item);
              s.quickPresets = list;
            }),
            children: [
              for (var i = 0; i < presets.length; i++)
                ListTile(
                  key: ValueKey('preset-$i-${presets[i].seconds}'),
                  leading: ReorderableDragStartListener(
                    index: i,
                    child: const Icon(Icons.drag_handle_rounded),
                  ),
                  title: Text(formatClock(presets[i].seconds)),
                  subtitle: presets[i].label.isEmpty
                      ? null
                      : Text(presets[i].label),
                  trailing: IconButton(
                    tooltip: l10n.delete,
                    icon: const Icon(Icons.delete_outline_rounded),
                    onPressed: () => repo.update((s) {
                      s.quickPresets = [...s.quickPresets]..removeAt(i);
                    }),
                  ),
                ),
            ],
          ),
          ListTile(
            leading: const Icon(Icons.add_rounded),
            title: Text(l10n.addPresetAction),
            onTap: onAdd,
          ),
          ListTile(
            leading: const Icon(Icons.settings_backup_restore_rounded),
            title: Text(l10n.restoreDefaultsAction),
            onTap: () => repo.update(
              (s) => s.quickPresets = ToolkitSettings.defaultPresets,
            ),
          ),
        ],
      ),
    );
  }
}

/// The most used presets and programs, with the reason shown. Hidden when
/// the user turned suggestions off or there's nothing to suggest yet.
class _Suggestions extends StatelessWidget {
  const _Suggestions();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repo = ToolkitSettingsRepository.instance;
    final suggestions = repo.suggestions(DateTime.now());
    if (suggestions.isEmpty) return const SizedBox.shrink();
    final builtIns = {for (final p in builtInPrograms(l10n)) p.id: p};
    final library = ProgramLibraryRepository.instance;
    final chips = <Widget>[];
    for (final entry in suggestions) {
      final key = entry.key;
      final reason = l10n.suggestionReason(entry.value.count);
      if (key.startsWith('countdown:')) {
        final seconds = int.tryParse(key.substring(10));
        if (seconds == null) continue;
        chips.add(
          Tooltip(
            message: reason,
            child: ActionChip(
              avatar: const Icon(Icons.history_rounded, size: 18),
              label: Text(formatDurationShort(seconds, l10n)),
              onPressed: () => repo.update((s) => s.countdownSeconds = seconds),
            ),
          ),
        );
      } else if (key.startsWith('program:')) {
        final id = key.substring(8);
        final program = builtIns[id] ?? library.byId(id);
        if (program == null) continue;
        chips.add(
          Tooltip(
            message: reason,
            child: ActionChip(
              avatar: Icon(programIcon(program.icon), size: 18),
              label: Text(program.name),
              onPressed: () => unawaited(
                TimerLauncher.start(context, program, openScreen: true),
              ),
            ),
          ),
        );
      }
    }
    if (chips.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: Space.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                l10n.suggestedTitle,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              IconButton(
                iconSize: 18,
                visualDensity: VisualDensity.compact,
                tooltip: l10n.suggestionsExplain,
                icon: const Icon(Icons.info_outline_rounded),
                onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.suggestionsExplain)),
                ),
              ),
            ],
          ),
          Wrap(spacing: 8, runSpacing: 8, children: chips),
        ],
      ),
    );
  }
}
