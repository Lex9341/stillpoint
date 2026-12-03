import 'package:material_ui/material_ui.dart';

import '../../../core/theme/tokens.dart';
import '../../../core/time/runs.dart';
import '../../../core/time/timer_hub.dart';
import '../screens/run_screen.dart';
import '../widgets/run_view.dart';
import '../widgets/stopwatch_laps.dart';

/// The stopwatch is always there: when none exists a ready one is created
/// (after the frame, never while widgets build), so Start is one tap away.
class StopwatchPanel extends StatelessWidget {
  const StopwatchPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final hub = TimerHub.instance;
    return ListenableBuilder(
      listenable: hub,
      builder: (context, _) {
        final current = hub.stopwatches
            .where((r) => r.status != RunStatus.finished)
            .lastOrNull;
        if (current == null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (hub.stopwatches.every((r) => r.status == RunStatus.finished)) {
              hub.createStopwatch();
            }
          });
          return const SizedBox.shrink();
        }
        return ListView(
          padding: const EdgeInsets.fromLTRB(
            Space.lg,
            Space.sm,
            Space.lg,
            Space.xl,
          ),
          children: [
            RunView(
              runId: current.id,
              onFullscreen: () => openFullscreen(context, current.id),
            ),
            const SizedBox(height: Space.lg),
            StopwatchLaps(runId: current.id),
          ],
        );
      },
    );
  }
}
