import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/theme/tokens.dart';
import '../../core/time/runs.dart';
import '../../core/time/timer_hub.dart';
import '../../core/time/timer_program.dart';
import '../../data/repositories/app_preferences_repository.dart';
import '../../data/services/flip_detector.dart';
import '../../data/services/screen_awake_service.dart';

/// Flip mode on top of a Home / Focus session run, driven only through
/// [TimerHub]:
///
/// * a session created without starting waits until the phone lies face
///   down ("Start without flipping" skips that);
/// * picking the phone up during focus (not during a break) pauses it and
///   counts an interruption on the run; putting it back down resumes - but
///   only a pause the pickup caused, never one the user made;
/// * the screen is black while face down;
/// * the screen is kept on while this layer is shown, because Android stops
///   delivering accelerometer readings once the screen turns off.
///
/// Leaving before the session ever started discards it, like before.
class FlipSessionLayer extends StatefulWidget {
  const FlipSessionLayer({super.key, required this.runId, required this.child});

  final String runId;
  final Widget child;

  /// Whether flip mode applies to [run] right now.
  static bool appliesTo(ActiveRun? run) =>
      run != null &&
      run.isSession &&
      AppPreferencesRepository.instance.flipModeEnabled &&
      FlipDetector.instance.isSupported;

  @override
  State<FlipSessionLayer> createState() => _FlipSessionLayerState();
}

class _FlipSessionLayerState extends State<FlipSessionLayer> {
  final _hub = TimerHub.instance;
  StreamSubscription<bool>? _flips;
  bool _active = false;
  bool _faceDown = false;
  bool _pausedByPickup = false;

  ActiveRun? get _run => _hub.byId(widget.runId);

  @override
  void initState() {
    super.initState();
    _active = FlipSessionLayer.appliesTo(_run);
    if (_active) {
      _flips = FlipDetector.instance.faceDownChanges().listen(_onFlip);
      unawaited(ScreenAwakeService.instance.hold(this, force: true));
    }
  }

  @override
  void dispose() {
    unawaited(_flips?.cancel());
    unawaited(ScreenAwakeService.instance.release(this));
    // Never started: nothing worth keeping (the old screens did the same).
    final run = _run;
    if (run != null && run.isSession && run.status == RunStatus.ready) {
      unawaited(_hub.dismiss(run.id));
    }
    super.dispose();
  }

  bool _inFocus(ActiveRun run) {
    if (run is! ProgramRun) return true;
    final kind = run.position(_hub.time).stage.stage.kind;
    return kind == StageKind.work || kind == StageKind.timer;
  }

  void _onFlip(bool isDown) {
    final run = _run;
    if (!mounted || run == null || run.status == RunStatus.finished) return;
    setState(() => _faceDown = isDown);
    if (isDown) {
      if (run.status == RunStatus.ready) {
        _hub.start(run.id);
      } else if (_pausedByPickup && run.status == RunStatus.paused) {
        _pausedByPickup = false;
        _hub.resume(run.id);
      }
      return;
    }
    if (run.status == RunStatus.running && _inFocus(run)) {
      _hub.pause(run.id);
      _hub.addInterruption(run.id);
      setState(() => _pausedByPickup = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_active) return widget.child;
    return ListenableBuilder(
      listenable: _hub,
      builder: (context, _) {
        final run = _run;
        // The user resumed by hand: the pickup pause is over.
        if (run != null && run.status != RunStatus.paused) {
          _pausedByPickup = false;
        }
        final waiting = run?.status == RunStatus.ready;
        final finished = run == null || run.status == RunStatus.finished;
        Widget? overlay;
        if (!finished && _faceDown && run.status == RunStatus.running) {
          overlay = const ColoredBox(color: Colors.black);
        } else if (!finished && (waiting || _pausedByPickup)) {
          overlay = _Prompt(
            waiting: waiting,
            onStart: () => _hub.start(run.id),
            onResume: () {
              setState(() => _pausedByPickup = false);
              _hub.resume(run.id);
            },
            onStop: () async {
              await _hub.finish(run.id);
              if (context.mounted) Navigator.of(context).maybePop();
            },
          );
        }
        return Stack(fit: StackFit.expand, children: [widget.child, ?overlay]);
      },
    );
  }
}

class _Prompt extends StatelessWidget {
  const _Prompt({
    required this.waiting,
    required this.onStart,
    required this.onResume,
    required this.onStop,
  });

  final bool waiting;
  final VoidCallback onStart;
  final VoidCallback onResume;
  final VoidCallback onStop;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return ColoredBox(
      color: theme.scaffoldBackgroundColor,
      child: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(Space.xxl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  waiting
                      ? Icons.screen_rotation_alt_rounded
                      : Icons.pan_tool_alt_outlined,
                  size: 56,
                  color: theme.colorScheme.primary,
                ),
                const SizedBox(height: Space.xl),
                Semantics(
                  liveRegion: true,
                  child: Text(
                    waiting ? l10n.flipToStartTitle : l10n.phonePickedUpTitle,
                    style: theme.textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: Space.md),
                Text(
                  waiting ? l10n.flipToStartBody : l10n.phonePickedUpBody,
                  style: theme.textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: Space.xxl),
                if (waiting)
                  OutlinedButton(
                    onPressed: onStart,
                    child: Text(l10n.startWithoutFlip),
                  )
                else
                  Wrap(
                    spacing: Space.md,
                    runSpacing: Space.md,
                    alignment: WrapAlignment.center,
                    children: [
                      FilledButton.tonalIcon(
                        onPressed: onResume,
                        icon: const Icon(Icons.play_arrow_rounded),
                        label: Text(l10n.resume),
                      ),
                      OutlinedButton.icon(
                        onPressed: onStop,
                        icon: const Icon(Icons.stop_rounded),
                        label: Text(l10n.clear),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
