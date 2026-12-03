import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/time/timer_program.dart';
import '../../../data/repositories/activity_repository.dart';
import '../../../data/repositories/toolkit_settings_repository.dart';
import '../timer_labels.dart';
import '../../../core/widgets/tag_picker.dart';
import '../../../data/repositories/tags_repository.dart';
import '../../session/session_launcher.dart';
import '../timer_launcher.dart';
import 'countdown_panel.dart';

class PomodoroPanel extends StatelessWidget {
  const PomodoroPanel({super.key});

  @override
  Widget build(BuildContext context) => ModeRunSwitch(
    findRun: (hub) => hub.programRuns
        .where((r) => r.program.mode == TimerMode.pomodoro)
        .lastOrNull,
    setup: const _PomodoroSetup(),
    below: (_) => const _TodayWork(),
  );
}

/// Work time recorded today across all toolkit runs - measured activity,
/// not a productivity score.
class _TodayWork extends StatelessWidget {
  const _TodayWork();

  @override
  Widget build(BuildContext context) {
    final repo = ActivityRepository.instance;
    return ListenableBuilder(
      listenable: repo,
      builder: (context, _) {
        final now = DateTime.now();
        final today = DateTime(now.year, now.month, now.day);
        final seconds = repo.records
            .where((r) => !r.startedAt.isBefore(today))
            .fold<int>(0, (sum, r) => sum + r.workSeconds);
        if (seconds == 0) return const SizedBox.shrink();
        return Center(
          child: Text(
            context.l10n.todayWork(formatDurationShort(seconds, context.l10n)),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        );
      },
    );
  }
}

class _PomodoroSetup extends StatefulWidget {
  const _PomodoroSetup();

  @override
  State<_PomodoroSetup> createState() => _PomodoroSetupState();
}

class _PomodoroSetupState extends State<_PomodoroSetup> {
  final _repo = ToolkitSettingsRepository.instance;
  late final _project = TextEditingController(
    text: _repo.settings.pomodoroProject,
  );
  final _task = TextEditingController();

  @override
  void dispose() {
    _project.dispose();
    _task.dispose();
    super.dispose();
  }

  Future<void> _start() async {
    final s = _repo.settings;
    final project = _project.text.trim();
    await _repo.update((s) => s.pomodoroProject = project);
    if (!mounted) return;
    final program = TimerProgram.pomodoro(
      id: TimerLauncher.quickId,
      name: project,
      workSeconds: s.pomodoroWork,
      shortBreakSeconds: s.pomodoroShort,
      longBreakSeconds: s.pomodoroLong,
      sessionsBeforeLong: s.pomodoroBeforeLong,
      cycles: s.pomodoroCycles,
      autoAdvance: s.pomodoroAutoAdvance,
      warnings: s.warnings.where((w) => w >= 30).toList(),
    );
    // A focus session: label, flip mode and the full-screen timer.
    await SessionLauncher.startPomodoro(
      context,
      program,
      name: project.isEmpty ? context.l10n.modePomodoro : project,
      project: project.isEmpty ? null : project,
      task: _task.text.trim().isEmpty ? null : _task.text.trim(),
      tag: TagsRepository.instance.selected,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListenableBuilder(
      listenable: _repo,
      builder: (context, _) {
        final s = _repo.settings;
        Widget minutes(
          String label,
          int seconds,
          int min,
          int max,
          void Function(ToolkitSettings, int) set,
        ) => _Stepper(
          label: label,
          value: '${seconds ~/ 60}',
          unit: l10n.unitMinutes,
          onMinus: seconds ~/ 60 > min
              ? () => _repo.update((s) => set(s, seconds - 60))
              : null,
          onPlus: seconds ~/ 60 < max
              ? () => _repo.update((s) => set(s, seconds + 60))
              : null,
        );
        final total =
            s.pomodoroBeforeLong * s.pomodoroWork +
            (s.pomodoroBeforeLong - 1) * s.pomodoroShort +
            s.pomodoroLong;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: Space.sm),
                child: Column(
                  children: [
                    minutes(
                      l10n.pomodoroWorkLabel,
                      s.pomodoroWork,
                      1,
                      180,
                      (s, v) => s.pomodoroWork = v,
                    ),
                    minutes(
                      l10n.pomodoroShortLabel,
                      s.pomodoroShort,
                      0,
                      60,
                      (s, v) => s.pomodoroShort = v,
                    ),
                    minutes(
                      l10n.pomodoroLongLabel,
                      s.pomodoroLong,
                      0,
                      120,
                      (s, v) => s.pomodoroLong = v,
                    ),
                    _Stepper(
                      label: l10n.pomodoroBeforeLongLabel,
                      value: '${s.pomodoroBeforeLong}',
                      onMinus: s.pomodoroBeforeLong > 1
                          ? () => _repo.update((s) => s.pomodoroBeforeLong--)
                          : null,
                      onPlus: s.pomodoroBeforeLong < 12
                          ? () => _repo.update((s) => s.pomodoroBeforeLong++)
                          : null,
                    ),
                    _Stepper(
                      label: l10n.pomodoroCyclesLabel,
                      value: s.pomodoroCycles == 0
                          ? '∞'
                          : '${s.pomodoroCycles}',
                      onMinus: s.pomodoroCycles != 1
                          ? () => _repo.update(
                              (s) => s.pomodoroCycles = s.pomodoroCycles == 0
                                  ? 20
                                  : s.pomodoroCycles - 1,
                            )
                          : null,
                      onPlus: s.pomodoroCycles != 0
                          ? () => _repo.update(
                              (s) => s.pomodoroCycles = s.pomodoroCycles >= 20
                                  ? 0
                                  : s.pomodoroCycles + 1,
                            )
                          : null,
                    ),
                    SwitchListTile(
                      title: Text(l10n.autoStartNextLabel),
                      value: s.pomodoroAutoAdvance,
                      onChanged: (v) =>
                          _repo.update((s) => s.pomodoroAutoAdvance = v),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: Space.md),
            TextField(
              controller: _project,
              maxLength: 60,
              decoration: InputDecoration(
                labelText: l10n.projectLabel,
                prefixIcon: const Icon(Icons.folder_outlined),
              ),
            ),
            TextField(
              controller: _task,
              maxLength: 60,
              decoration: InputDecoration(
                labelText: l10n.taskLabel,
                prefixIcon: const Icon(Icons.task_alt_rounded),
              ),
            ),
            const SizedBox(height: Space.xs),
            const TagPicker(),
            const SizedBox(height: Space.md),
            Text(
              l10n.totalDurationLabel(formatDurationShort(total, l10n)),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: Space.md),
            Center(
              child: SizedBox(
                width: 220,
                height: 56,
                child: FilledButton.icon(
                  onPressed: _start,
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: Text(l10n.start),
                ),
              ),
            ),
            const SizedBox(height: Space.md),
            const _TodayWork(),
          ],
        );
      },
    );
  }
}

class _Stepper extends StatelessWidget {
  const _Stepper({
    required this.label,
    required this.value,
    required this.onMinus,
    required this.onPlus,
    this.unit = '',
  });

  final String label;
  final String value;
  final String unit;
  final VoidCallback? onMinus;
  final VoidCallback? onPlus;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: Space.lg,
        vertical: Space.xs / 2,
      ),
      child: Row(
        children: [
          Expanded(child: Text(label, style: theme.textTheme.titleMedium)),
          IconButton(
            onPressed: onMinus,
            tooltip: '${l10n.decrease} $label',
            icon: const Icon(Icons.remove_circle_outline_rounded),
          ),
          SizedBox(
            width: 64,
            child: Text(
              unit.isEmpty ? value : '$value $unit',
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.copyWith(
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
          IconButton(
            onPressed: onPlus,
            tooltip: '${l10n.increase} $label',
            icon: const Icon(Icons.add_circle_outline_rounded),
          ),
        ],
      ),
    );
  }
}
