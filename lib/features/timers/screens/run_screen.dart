import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/time/runs.dart';
import '../../../core/time/timer_hub.dart';
import '../../../core/time/timer_program.dart';
import '../../../core/widgets/app_buttons.dart';
import '../timer_labels.dart';
import '../../session/flip_session_layer.dart';
import '../widgets/run_view.dart';
import '../widgets/stopwatch_laps.dart';

/// One run on its own page (from active sessions, the multi-timer list or a
/// notification tap).
class RunScreen extends StatelessWidget {
  const RunScreen({super.key, required this.runId});

  final String runId;

  @override
  Widget build(BuildContext context) {
    final hub = TimerHub.instance;
    return ListenableBuilder(
      listenable: hub,
      builder: (context, _) {
        final run = hub.byId(runId);
        final l10n = context.l10n;
        return Scaffold(
          appBar: AppBar(
            title: Text(run == null ? '' : runDisplayName(run, l10n)),
            actions: [
              if (run != null)
                IconButton(
                  tooltip: l10n.renameAction,
                  icon: const Icon(Icons.edit_outlined),
                  onPressed: () => renameRun(context, run),
                ),
            ],
          ),
          body: run == null
              ? Center(child: Text(l10n.timerGone))
              : FlipSessionLayer(
                  runId: runId,
                  child: SafeArea(
                    child: LayoutBuilder(
                      builder: (context, constraints) => SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(
                          Space.lg,
                          Space.sm,
                          Space.lg,
                          Space.xl,
                        ),
                        child: Column(
                          children: [
                            RunView(
                              runId: runId,
                              onFullscreen: () =>
                                  openFullscreen(context, runId),
                              onDismissed: () => Navigator.maybePop(context),
                              minHeight: run is StopwatchRun
                                  ? null
                                  : constraints.maxHeight - Space.sm - Space.xl,
                            ),
                            if (run is StopwatchRun) ...[
                              const SizedBox(height: Space.lg),
                              StopwatchLaps(runId: runId),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
        );
      },
    );
  }
}

Future<void> renameRun(BuildContext context, ActiveRun run) async {
  final l10n = context.l10n;
  final controller = TextEditingController(text: run.name);
  final name = await showDialog<String>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l10n.renameAction),
      content: TextField(
        controller: controller,
        autofocus: true,
        maxLength: 60,
        decoration: InputDecoration(hintText: l10n.timerNameHint),
        onSubmitted: (value) => Navigator.pop(context, value),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, controller.text),
          child: Text(l10n.save),
        ),
      ],
    ),
  );
  controller.dispose();
  if (name != null) TimerHub.instance.rename(run.id, name);
}

Future<void> openFullscreen(BuildContext context, String runId) =>
    Navigator.of(context).push<void>(
      PageRouteBuilder(
        pageBuilder: (_, _, _) => FullscreenRunScreen(runId: runId),
        transitionsBuilder: (_, animation, _, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );

/// Full focus: nothing but the digits (break-tinted background), the
/// screen stays on. A tap brings the controls back for a few seconds. Reset
/// needs a long press here so a stray touch can't wipe a session.
class FullscreenRunScreen extends StatefulWidget {
  const FullscreenRunScreen({super.key, required this.runId});

  final String runId;

  @override
  State<FullscreenRunScreen> createState() => _FullscreenRunScreenState();
}

class _FullscreenRunScreenState extends State<FullscreenRunScreen> {
  static const _hideAfter = Duration(seconds: 4);
  bool _controlsVisible = true;
  Timer? _hideTimer;

  @override
  void initState() {
    super.initState();
    unawaited(
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky),
    );
    _scheduleHide();
  }

  void _scheduleHide() {
    _hideTimer?.cancel();
    _hideTimer = Timer(_hideAfter, () {
      if (mounted) setState(() => _controlsVisible = false);
    });
  }

  void _showControls() {
    setState(() => _controlsVisible = true);
    _scheduleHide();
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    unawaited(SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge));
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hub = TimerHub.instance;
    final theme = Theme.of(context);
    final tokens = context.tokens;
    return ListenableBuilder(
      listenable: hub,
      builder: (context, _) {
        final run = hub.byId(widget.runId);
        if (run == null) {
          return Scaffold(body: Center(child: Text(l10n.timerGone)));
        }
        final status = run.status;
        final isBreak = switch (run) {
          ProgramRun() => switch (run.position(hub.time).stage.stage.kind) {
            StageKind.rest || StageKind.longRest => true,
            _ => false,
          },
          _ => false,
        };
        // Paused or finished: keep the controls up, nothing to hide for.
        final controlsVisible = _controlsVisible || status != RunStatus.running;
        return AnimatedContainer(
          duration: Motion.slow,
          color: isBreak
              ? Color.alphaBlend(
                  tokens.breakTint.withValues(alpha: 0.10),
                  theme.scaffoldBackgroundColor,
                )
              : theme.scaffoldBackgroundColor,
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: _showControls,
              child: SafeArea(
                child: Stack(
                  children: [
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.all(Space.xl),
                        child: RunView(
                          runId: widget.runId,
                          showControls: false,
                          large: true,
                        ),
                      ),
                    ),
                    Positioned(
                      top: Space.xs,
                      left: Space.xs,
                      child: _Fade(
                        visible: controlsVisible,
                        child: IconButton(
                          tooltip: l10n.exitFullscreen,
                          icon: const Icon(Icons.fullscreen_exit_rounded),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ),
                    ),
                    Positioned(
                      left: Space.xl,
                      right: Space.xl,
                      bottom: Space.xl,
                      child: _Fade(
                        visible: controlsVisible,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (status != RunStatus.finished)
                              PrimaryButton(
                                large: true,
                                icon: status == RunStatus.running
                                    ? Icons.pause_rounded
                                    : Icons.play_arrow_rounded,
                                label: switch (status) {
                                  RunStatus.running => l10n.pause,
                                  RunStatus.waiting => l10n.nextAction,
                                  RunStatus.ready => l10n.start,
                                  _ => l10n.resume,
                                },
                                onPressed: () {
                                  HapticFeedback.lightImpact();
                                  hub.toggle(run.id);
                                  _scheduleHide();
                                },
                              ),
                            const SizedBox(height: Space.md),
                            Wrap(
                              alignment: WrapAlignment.center,
                              spacing: Space.sm,
                              runSpacing: Space.sm,
                              children: [
                                if (run is StopwatchRun &&
                                    status == RunStatus.running)
                                  SecondaryButton(
                                    tonal: true,
                                    icon: Icons.flag_outlined,
                                    label: l10n.lapAction,
                                    onPressed: () => hub.lap(run.id),
                                  ),
                                if (run is ProgramRun &&
                                    status != RunStatus.finished)
                                  SecondaryButton(
                                    tonal: true,
                                    icon: Icons.add_rounded,
                                    label: l10n.plusMinute,
                                    onPressed: () => hub.addTime(run.id, 60),
                                  ),
                                if (run is ProgramRun &&
                                    status == RunStatus.finished)
                                  SecondaryButton(
                                    tonal: true,
                                    icon: Icons.more_time_rounded,
                                    label: l10n.plusFiveMinutes,
                                    onPressed: () => hub.extend(run.id, 5 * 60),
                                  ),
                                Tooltip(
                                  message: l10n.holdToReset,
                                  child: SecondaryButton(
                                    icon: Icons.restart_alt_rounded,
                                    label: l10n.resetAction,
                                    onPressed: () {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(l10n.holdToReset),
                                        ),
                                      );
                                    },
                                    onLongPress: () {
                                      HapticFeedback.mediumImpact();
                                      unawaited(confirmReset(context, run));
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Fade extends StatelessWidget {
  const _Fade({required this.visible, required this.child});

  final bool visible;
  final Widget child;

  @override
  Widget build(BuildContext context) => AnimatedOpacity(
    opacity: visible ? 1 : 0,
    duration: Motion.medium,
    child: IgnorePointer(ignoring: !visible, child: child),
  );
}
