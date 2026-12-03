import '../../../core/theme/tokens.dart';
import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/time/timer_program.dart';
import '../../../data/repositories/program_library_repository.dart';
import '../timer_labels.dart';
import '../timer_launcher.dart';
import '../widgets/duration_picker.dart';
import '../widgets/run_view.dart';

/// Builds or edits a program: blocks of stages, each block repeatable,
/// the whole program repeatable. Stays within [ProgramLimits].
class ProgramEditorScreen extends StatefulWidget {
  const ProgramEditorScreen({
    super.key,
    this.program,
    this.initialMode = TimerMode.scenario,
  });

  /// Null creates a new program.
  final TimerProgram? program;
  final TimerMode initialMode;

  @override
  State<ProgramEditorScreen> createState() => _ProgramEditorScreenState();
}

class _ProgramEditorScreenState extends State<ProgramEditorScreen> {
  final _library = ProgramLibraryRepository.instance;
  late final TextEditingController _name;
  late final TextEditingController _description;
  late String _id;
  late TimerMode _mode;
  late ProgramCategory _category;
  late String _icon;
  late int _repeat;
  late bool _autoAdvance;
  late List<int> _warnings;
  late List<StageBlock> _blocks;
  bool _dirty = false;

  bool get _isNew =>
      widget.program == null || _library.byId(widget.program!.id) == null;

  @override
  void initState() {
    super.initState();
    final p = widget.program;
    _id = p?.id ?? _library.newId();
    _name = TextEditingController(text: p?.name ?? '');
    _description = TextEditingController(text: p?.description ?? '');
    _mode = p?.mode ?? widget.initialMode;
    _category =
        p?.category ??
        (_mode == TimerMode.interval
            ? ProgramCategory.sport
            : ProgramCategory.other);
    _icon = p?.icon ?? (_mode == TimerMode.interval ? 'sport' : 'timer');
    _repeat = p?.repeat ?? 1;
    _autoAdvance = p?.autoAdvance ?? true;
    _warnings = [...?p?.warnings];
    _blocks =
        p?.blocks ??
        (_mode == TimerMode.interval
            ? const [
                StageBlock(
                  stages: [
                    TimerStage(name: '', kind: StageKind.prepare, seconds: 10),
                  ],
                ),
                StageBlock(
                  repeat: 8,
                  stages: [
                    TimerStage(name: '', kind: StageKind.work, seconds: 30),
                    TimerStage(name: '', kind: StageKind.rest, seconds: 15),
                  ],
                ),
              ]
            : const [
                StageBlock(
                  stages: [
                    TimerStage(name: '', kind: StageKind.work, seconds: 300),
                  ],
                ),
              ]);
    _name.addListener(_markDirty);
    _description.addListener(_markDirty);
  }

  void _markDirty() => _dirty = true;

  @override
  void dispose() {
    _name.dispose();
    _description.dispose();
    super.dispose();
  }

  TimerProgram _build() => TimerProgram(
    id: _id,
    name: _name.text.trim(),
    description: _description.text.trim(),
    mode: _mode,
    category: _category,
    icon: _icon,
    repeat: _repeat,
    autoAdvance: _autoAdvance,
    warnings: _warnings,
    blocks: _blocks,
  );

  void _update(VoidCallback change) => setState(() {
    change();
    _dirty = true;
  });

  void _setBlock(int index, StageBlock block) =>
      _update(() => _blocks = [..._blocks]..[index] = block);

  void _setStage(int b, int s, TimerStage stage) {
    final stages = [..._blocks[b].stages]..[s] = stage;
    _setBlock(b, _blocks[b].copyWith(stages: stages));
  }

  Future<bool> _save() async {
    final l10n = context.l10n;
    if (_name.text.trim().isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.nameRequired)));
      return false;
    }
    try {
      await _library.save(_build());
    } on StateError {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.tooManyTimers)));
      }
      return false;
    }
    _dirty = false;
    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.programSaved)));
    }
    return true;
  }

  Future<void> _editStage(int b, int s) async {
    final stage = _blocks[b].stages[s];
    final result = await showModalBottomSheet<TimerStage>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _StageSheet(stage: stage),
    );
    if (result != null) _setStage(b, s, result);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final program = _build();
    final total = program.totalSeconds;
    return PopScope(
      canPop: !_dirty,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final leave = await confirmAction(
          context,
          title: l10n.discardChangesTitle,
          message: '',
          confirm: l10n.discardAction,
        );
        if (leave && context.mounted) {
          _dirty = false;
          Navigator.pop(context);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(_isNew ? l10n.editorNewTitle : l10n.editorEditTitle),
          actions: [TextButton(onPressed: _save, child: Text(l10n.save))],
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              Space.lg,
              Space.sm,
              Space.lg,
              Space.xxl,
            ),
            children: [
              Text(l10n.editorIntro, style: theme.textTheme.bodyMedium),
              const SizedBox(height: Space.md),
              TextField(
                controller: _name,
                maxLength: ProgramLimits.maxNameLength,
                decoration: InputDecoration(labelText: l10n.nameLabel),
              ),
              TextField(
                controller: _description,
                maxLength: ProgramLimits.maxDescriptionLength,
                maxLines: 2,
                decoration: InputDecoration(labelText: l10n.descriptionLabel),
              ),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<ProgramCategory>(
                      initialValue: _category,
                      isExpanded: true,
                      decoration: InputDecoration(
                        labelText: l10n.categoryLabel,
                      ),
                      items: [
                        for (final c in ProgramCategory.values)
                          DropdownMenuItem(
                            value: c,
                            child: Text(categoryLabel(c, l10n)),
                          ),
                      ],
                      onChanged: (v) => _update(() => _category = v!),
                    ),
                  ),
                  const SizedBox(width: Space.md),
                  Expanded(
                    child: DropdownButtonFormField<TimerMode>(
                      initialValue: _mode,
                      isExpanded: true,
                      decoration: InputDecoration(labelText: l10n.typeLabel),
                      items: [
                        for (final m in const [
                          TimerMode.scenario,
                          TimerMode.interval,
                          TimerMode.countdown,
                        ])
                          DropdownMenuItem(
                            value: m,
                            child: Text(timerModeLabel(m, l10n)),
                          ),
                        if (_mode == TimerMode.pomodoro)
                          DropdownMenuItem(
                            value: TimerMode.pomodoro,
                            child: Text(l10n.modePomodoro),
                          ),
                      ],
                      onChanged: (v) => _update(() => _mode = v!),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: Space.lg),
              Text(l10n.iconLabel, style: theme.textTheme.titleSmall),
              const SizedBox(height: Space.sm),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final entry in programIcons.entries)
                    ChoiceChip(
                      label: Icon(
                        entry.value,
                        size: 20,
                        semanticLabel: entry.key,
                      ),
                      selected: _icon == entry.key,
                      showCheckmark: false,
                      onSelected: (_) => _update(() => _icon = entry.key),
                    ),
                ],
              ),
              const SizedBox(height: Space.lg),
              for (var b = 0; b < _blocks.length; b++) _blockCard(b),
              OutlinedButton.icon(
                onPressed: _blocks.length >= ProgramLimits.maxBlocks
                    ? null
                    : () => _update(
                        () => _blocks = [
                          ..._blocks,
                          const StageBlock(
                            stages: [
                              TimerStage(
                                name: '',
                                kind: StageKind.work,
                                seconds: 60,
                              ),
                            ],
                          ),
                        ],
                      ),
                icon: const Icon(Icons.add_box_outlined),
                label: Text(l10n.addBlockAction),
              ),
              const SizedBox(height: Space.lg),
              Card(
                child: Column(
                  children: [
                    _RepeatTile(
                      label: l10n.programRepeatLabel,
                      value: _repeat,
                      allowForever: true,
                      onChanged: (v) => _update(() => _repeat = v),
                    ),
                    SwitchListTile(
                      title: Text(l10n.autoAdvanceLabel),
                      subtitle: Text(l10n.autoAdvanceHint),
                      value: _autoAdvance,
                      onChanged: (v) => _update(() => _autoAdvance = v),
                    ),
                    ListTile(
                      title: Text(l10n.warningsLabel),
                      subtitle: Wrap(
                        spacing: 6,
                        children: [
                          for (final w in const [10, 30, 60])
                            FilterChip(
                              label: Text(formatDurationShort(w, l10n)),
                              selected: _warnings.contains(w),
                              onSelected: (on) => _update(() {
                                _warnings = [..._warnings]..remove(w);
                                if (on) _warnings.add(w);
                                _warnings.sort((a, b) => b - a);
                              }),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: Space.lg),
              Text(l10n.previewTitle, style: theme.textTheme.titleMedium),
              const SizedBox(height: Space.sm),
              _Timeline(program: program),
              const SizedBox(height: Space.sm),
              Text(
                total == null
                    ? '${formatDurationShort(program.cycleSeconds, l10n)} · ${l10n.foreverLabel}'
                    : l10n.totalDurationLabel(formatDurationShort(total, l10n)),
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: Space.xl),
              FilledButton.icon(
                onPressed: () async {
                  if (!await _save() || !context.mounted) return;
                  unawaited(
                    TimerLauncher.start(context, _build(), openScreen: true),
                  );
                },
                icon: const Icon(Icons.play_arrow_rounded),
                label: Text(l10n.startNowAction),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _blockCard(int b) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final block = _blocks[b];
    return Card(
      margin: const EdgeInsets.only(bottom: Space.md),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          Space.lg,
          Space.sm,
          Space.xs,
          Space.sm,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.blockTitle(b + 1),
                    style: theme.textTheme.titleMedium,
                  ),
                ),
                IconButton(
                  tooltip: l10n.moveUpAction,
                  onPressed: b == 0
                      ? null
                      : () => _update(() {
                          final list = [..._blocks];
                          list.insert(b - 1, list.removeAt(b));
                          _blocks = list;
                        }),
                  icon: const Icon(Icons.arrow_upward_rounded),
                ),
                IconButton(
                  tooltip: l10n.moveDownAction,
                  onPressed: b == _blocks.length - 1
                      ? null
                      : () => _update(() {
                          final list = [..._blocks];
                          list.insert(b + 1, list.removeAt(b));
                          _blocks = list;
                        }),
                  icon: const Icon(Icons.arrow_downward_rounded),
                ),
                IconButton(
                  tooltip: l10n.removeBlockAction,
                  onPressed: _blocks.length == 1
                      ? null
                      : () =>
                            _update(() => _blocks = [..._blocks]..removeAt(b)),
                  icon: const Icon(Icons.delete_outline_rounded),
                ),
              ],
            ),
            ReorderableListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              buildDefaultDragHandles: false,
              onReorderItem: (oldIndex, newIndex) {
                final stages = [...block.stages];
                stages.insert(newIndex, stages.removeAt(oldIndex));
                _setBlock(b, block.copyWith(stages: stages));
              },
              children: [
                for (var s = 0; s < block.stages.length; s++)
                  ListTile(
                    key: ValueKey('b$b-s$s-${block.stages[s].hashCode}'),
                    contentPadding: EdgeInsets.zero,
                    leading: ReorderableDragStartListener(
                      index: s,
                      child: Icon(
                        Icons.drag_indicator_rounded,
                        color: stageColor(
                          block.stages[s].kind,
                          theme.colorScheme,
                        ),
                      ),
                    ),
                    title: Text(stageLabel(block.stages[s], l10n)),
                    subtitle: Text(
                      '${stageKindLabel(block.stages[s].kind, l10n)} · '
                      '${formatClock(block.stages[s].seconds)}',
                    ),
                    onTap: () => _editStage(b, s),
                    trailing: IconButton(
                      tooltip: l10n.removeStageAction,
                      onPressed: block.stages.length == 1
                          ? null
                          : () => _setBlock(
                              b,
                              block.copyWith(
                                stages: [...block.stages]..removeAt(s),
                              ),
                            ),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ),
              ],
            ),
            Row(
              children: [
                TextButton.icon(
                  onPressed:
                      block.stages.length >= ProgramLimits.maxStagesPerBlock
                      ? null
                      : () => _setBlock(
                          b,
                          block.copyWith(
                            stages: [
                              ...block.stages,
                              TimerStage(
                                name: '',
                                kind: block.stages.last.kind == StageKind.work
                                    ? StageKind.rest
                                    : StageKind.work,
                                seconds: 30,
                              ),
                            ],
                          ),
                        ),
                  icon: const Icon(Icons.add_rounded),
                  label: Text(l10n.addStageAction),
                ),
                const Spacer(),
              ],
            ),
            _RepeatTile(
              label: l10n.blockRepeatLabel,
              value: block.repeat,
              onChanged: (v) => _setBlock(b, block.copyWith(repeat: v)),
            ),
          ],
        ),
      ),
    );
  }
}

class _RepeatTile extends StatelessWidget {
  const _RepeatTile({
    required this.label,
    required this.value,
    required this.onChanged,
    this.allowForever = false,
  });

  final String label;
  final int value;
  final bool allowForever;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: Space.lg),
      title: Text(label),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            tooltip: '${l10n.decrease} $label',
            onPressed: value == 1
                ? null
                : () => onChanged(value == 0 ? 20 : value - 1),
            icon: const Icon(Icons.remove_rounded),
          ),
          SizedBox(
            width: 36,
            child: Text(
              value == 0 ? '∞' : '×$value',
              textAlign: TextAlign.center,
            ),
          ),
          IconButton(
            tooltip: '${l10n.increase} $label',
            onPressed:
                value == 0 ||
                    (!allowForever && value >= ProgramLimits.maxRepeats)
                ? null
                : () => onChanged(allowForever && value >= 20 ? 0 : value + 1),
            icon: const Icon(Icons.add_rounded),
          ),
        ],
      ),
    );
  }
}

/// One cycle drawn as proportional colored segments.
class _Timeline extends StatelessWidget {
  const _Timeline({required this.program});

  final TimerProgram program;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final stages = program.flattenCycle(1);
    final total = program.cycleSeconds;
    if (total == 0) return const SizedBox.shrink();
    return ExcludeSemantics(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(Radii.sm),
        child: SizedBox(
          height: 18,
          child: Row(
            children: [
              for (final s in stages)
                Expanded(
                  flex: (s.stage.seconds * 1000 / total).ceil().clamp(1, 1000),
                  child: Container(
                    margin: const EdgeInsets.only(right: 1),
                    color: stageColor(s.stage.kind, scheme),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StageSheet extends StatefulWidget {
  const _StageSheet({required this.stage});

  final TimerStage stage;

  @override
  State<_StageSheet> createState() => _StageSheetState();
}

class _StageSheetState extends State<_StageSheet> {
  late final _name = TextEditingController(text: widget.stage.name);
  late StageKind _kind = widget.stage.kind;
  late int _seconds = widget.stage.seconds;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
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
              maxLength: ProgramLimits.maxNameLength,
              decoration: InputDecoration(labelText: l10n.stageNameHint),
            ),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final k in StageKind.values)
                  ChoiceChip(
                    label: Text(stageKindLabel(k, l10n)),
                    selected: _kind == k,
                    onSelected: (_) => setState(() => _kind = k),
                  ),
              ],
            ),
            const SizedBox(height: Space.sm),
            DurationPicker(
              seconds: _seconds,
              onChanged: (v) => setState(() => _seconds = v),
            ),
            const SizedBox(height: Space.md),
            FilledButton(
              onPressed: _seconds < 1
                  ? null
                  : () => Navigator.pop(
                      context,
                      TimerStage(
                        name: _name.text.trim(),
                        kind: _kind,
                        seconds: _seconds,
                      ),
                    ),
              child: Text(l10n.done),
            ),
          ],
        ),
      ),
    );
  }
}
