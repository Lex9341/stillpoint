import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/time/timer_program.dart';
import '../../../data/repositories/program_library_repository.dart';
import '../builtin_programs.dart';
import '../screens/program_editor_screen.dart';
import '../widgets/program_card.dart';
import 'countdown_panel.dart';

/// Interval / sport timers: pick a saved workout or build a new one.
class IntervalPanel extends StatelessWidget {
  const IntervalPanel({super.key});

  @override
  Widget build(BuildContext context) => ModeRunSwitch(
    findRun: (hub) => hub.programRuns
        .where(
          (r) =>
              r.program.mode == TimerMode.interval ||
              r.program.mode == TimerMode.scenario,
        )
        .lastOrNull,
    setup: const _WorkoutList(),
  );
}

class _WorkoutList extends StatelessWidget {
  const _WorkoutList();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final library = ProgramLibraryRepository.instance;
    return ListenableBuilder(
      listenable: library,
      builder: (context, _) {
        final mine = library.programs
            .where((p) => p.mode == TimerMode.interval)
            .toList();
        final templates = builtInPrograms(l10n)
            .where((p) => p.mode == TimerMode.interval)
            .toList();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FilledButton.tonalIcon(
              onPressed: () => Navigator.of(context).push<void>(
                MaterialPageRoute(
                  builder: (_) => const ProgramEditorScreen(
                    initialMode: TimerMode.interval,
                  ),
                ),
              ),
              icon: const Icon(Icons.add_rounded),
              label: Text(l10n.newWorkoutAction),
            ),
            if (mine.isNotEmpty) ...[
              const SizedBox(height: Space.lg),
              Text(
                l10n.myProgramsTitle,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: Space.sm),
              for (final p in mine) ProgramCard(program: p),
            ],
            const SizedBox(height: Space.lg),
            Text(
              l10n.templatesTitle,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: Space.sm),
            for (final p in templates) ProgramCard(program: p, builtIn: true),
          ],
        );
      },
    );
  }
}
