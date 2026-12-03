import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/theme/tokens.dart';
import '../../core/time/runs.dart';
import '../../core/time/timer_hub.dart';
import '../../core/widgets/flip_clock.dart';
import '../timers/timer_labels.dart';
import '../timers/timer_launcher.dart';
import '../timers/widgets/timer_ring.dart';
import 'session_launcher.dart';

/// "Back to your session": shown on Home / Focus while a session started
/// there is still going (leaving the session screen no longer ends it).
class ActiveSessionCard extends StatelessWidget {
  const ActiveSessionCard({super.key, required this.source});

  final RunSource source;

  @override
  Widget build(BuildContext context) {
    final hub = TimerHub.instance;
    return ListenableBuilder(
      listenable: hub,
      builder: (context, _) {
        final run = SessionLauncher.activeSession(source);
        if (run is! ProgramRun) return const SizedBox.shrink();
        final l10n = context.l10n;
        final theme = Theme.of(context);
        return Padding(
          padding: const EdgeInsets.only(bottom: Space.xl),
          child: Card(
            color: theme.colorScheme.primaryContainer,
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => TimerLauncher.openRun(context, run.id),
              child: Padding(
                padding: const EdgeInsets.all(Space.lg),
                child: LiveTicker(
                  active: run.status == RunStatus.running,
                  interval: const Duration(milliseconds: 500),
                  builder: (context) {
                    final pos = run.position(hub.time);
                    final remaining = run.status == RunStatus.finished
                        ? 0
                        : pos.remainingSeconds;
                    return Row(
                      children: [
                        SizedBox(
                          width: 120,
                          child: TimerDisplay(
                            text: formatFixedClock(remaining),
                            maxHeight: 40,
                            dimmed: run.status == RunStatus.paused,
                            semanticsLabel: l10n.timeRemaining(
                              formatClock(remaining),
                            ),
                          ),
                        ),
                        const SizedBox(width: Space.lg),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                (run.program.stageCount ?? 1) > 1
                                    ? stageLabel(pos.stage.stage, l10n)
                                    : runDisplayName(run, l10n),
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: theme.colorScheme.onPrimaryContainer,
                                ),
                              ),
                              Text(
                                runStatusLabel(run.status, l10n),
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: theme.colorScheme.onPrimaryContainer,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.chevron_right_rounded,
                          color: theme.colorScheme.onPrimaryContainer,
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
