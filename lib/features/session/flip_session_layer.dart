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
/// * in strict mode a pickup starts a countdown (also shown as a
///   notification); not back face down in time fails the session;
/// * on Android a native service reads the sensor, so the screen may turn
///   off; elsewhere the screen is kept on while this layer is shown.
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

  /// Strict mode: seconds left to put the phone back, while counting down.
  int? _graceLeft;
  Timer? _graceTimer;
  bool _failed = false;
  bool _sensorDone = false;

  ActiveRun? get _run => _hub.byId(widget.runId);
  bool get _strict => AppPreferencesRepository.instance.strictModeEnabled;

  @override
  void initState() {
    super.initState();
    _active = FlipSessionLayer.appliesTo(_run);
    if (_active) {
      _hub.addListener(_onHub);
      // didChangeDependencies subscribes: the notification text needs l10n.
      // Without a background sensor (iOS) readings stop with the screen,
      // so it has to stay on.
      if (!FlipDetector.instance.worksInBackground) {
        unawaited(ScreenAwakeService.instance.hold(this, force: true));
      }
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_active && _flips == null && !_sensorDone) {
      final l10n = context.l10n;
      _flips = FlipDetector.instance
          .faceDownChanges(
            title: l10n.notifFocusRunningTitle,
            body: l10n.notifRunningBody,
          )
          .listen(_onFlip);
    }
  }

  /// Nothing left to watch once the run ends: stop the sensor (and the
  /// Android service with its ongoing notification) right away. A hub
  /// listener, not build(): with the screen off no frames are built.
  void _onHub() {
    final run = _run;
    if (_flips == null || (run != null && run.status != RunStatus.finished)) {
      return;
    }
    unawaited(_flips!.cancel());
    _flips = null;
    _sensorDone = true;
  }

  @override
  void dispose() {
    _hub.removeListener(_onHub);
    _graceTimer?.cancel();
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

  void _stopGrace() {
    if (_graceTimer != null) unawaited(FlipDetector.instance.showAlert(null));
    _graceTimer?.cancel();
    _graceTimer = null;
    _graceLeft = null;
  }

  /// The countdown also goes to a notification: with the screen off the
  /// phone shows the lock screen, not this page.
  void _announceGrace() {
    final l10n = context.l10n;
    unawaited(
      FlipDetector.instance.showAlert(
        l10n.strictGraceTitle(_graceLeft ?? 0),
        l10n.strictGraceBody,
      ),
    );
  }

  void _announceFailed() {
    final l10n = context.l10n;
    unawaited(
      FlipDetector.instance.showAlert(
        l10n.strictFailedTitle,
        l10n.strictFailedBody,
      ),
    );
  }

  void _startGrace(String runId) {
    _stopGrace();
    _graceLeft = AppPreferencesRepository.strictGraceSeconds;
    _announceGrace();
    _graceTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return timer.cancel();
      final left = (_graceLeft ?? 0) - 1;
      if (left > 0) {
        setState(() => _graceLeft = left);
        _announceGrace();
        return;
      }
      setState(() {
        _stopGrace();
        _pausedByPickup = false;
        _failed = true;
      });
      _announceFailed();
      unawaited(_hub.fail(runId));
    });
  }

  void _onFlip(bool isDown) {
    final run = _run;
    if (!mounted || run == null || run.status == RunStatus.finished) return;
    setState(() => _faceDown = isDown);
    if (isDown) {
      if (run.status == RunStatus.ready) {
        _hub.start(run.id);
      } else if (_pausedByPickup && run.status == RunStatus.paused) {
        setState(() {
          _stopGrace();
          _pausedByPickup = false;
        });
        _hub.resume(run.id);
      }
      return;
    }
    if (run.status == RunStatus.running && _inFocus(run)) {
      _hub.pause(run.id);
      _hub.addInterruption(run.id);
      setState(() {
        _pausedByPickup = true;
        if (_strict) _startGrace(run.id);
      });
    }
  }

  Future<void> _close(BuildContext context) async {
    final run = _run;
    if (run != null && run.status != RunStatus.finished) {
      await _hub.finish(run.id);
    }
    if (context.mounted) Navigator.of(context).maybePop();
  }

  @override
  Widget build(BuildContext context) {
    if (!_active) return widget.child;
    return ListenableBuilder(
      listenable: _hub,
      builder: (context, _) {
        final run = _run;
        // The user resumed by hand: the pickup pause is over.
        if (run != null &&
            run.status != RunStatus.paused &&
            _graceLeft == null) {
          _pausedByPickup = false;
        }
        final waiting = run?.status == RunStatus.ready;
        final finished = run == null || run.status == RunStatus.finished;

        Widget? overlay;
        if (_failed) {
          overlay = _Prompt(
            kind: _PromptKind.failed,
            onStop: () => _close(context),
          );
        } else if (!finished && _faceDown && run.status == RunStatus.running) {
          overlay = const ColoredBox(color: Colors.black);
        } else if (!finished && _graceLeft != null) {
          overlay = _Prompt(
            kind: _PromptKind.strictGrace,
            secondsLeft: _graceLeft,
            onStop: () async {
              _stopGrace();
              setState(() => _failed = true);
              await _hub.fail(run.id);
            },
          );
        } else if (!finished && (waiting || _pausedByPickup)) {
          overlay = _Prompt(
            kind: waiting ? _PromptKind.waiting : _PromptKind.pickedUp,
            onStart: () => _hub.start(run.id),
            onResume: () {
              setState(() => _pausedByPickup = false);
              _hub.resume(run.id);
            },
            onStop: () => _close(context),
          );
        }
        return Stack(fit: StackFit.expand, children: [widget.child, ?overlay]);
      },
    );
  }
}

enum _PromptKind { waiting, pickedUp, strictGrace, failed }

class _Prompt extends StatelessWidget {
  const _Prompt({
    required this.kind,
    required this.onStop,
    this.onStart,
    this.onResume,
    this.secondsLeft,
  });

  final _PromptKind kind;
  final VoidCallback? onStart;
  final VoidCallback? onResume;
  final VoidCallback onStop;
  final int? secondsLeft;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final danger =
        kind == _PromptKind.strictGrace || kind == _PromptKind.failed;
    final (icon, title, body) = switch (kind) {
      _PromptKind.waiting => (
        Icons.screen_rotation_alt_rounded,
        l10n.flipToStartTitle,
        l10n.flipToStartBody,
      ),
      _PromptKind.pickedUp => (
        Icons.pan_tool_alt_outlined,
        l10n.phonePickedUpTitle,
        l10n.phonePickedUpBody,
      ),
      _PromptKind.strictGrace => (
        Icons.timer_outlined,
        l10n.strictGraceTitle(secondsLeft ?? 0),
        l10n.strictGraceBody,
      ),
      _PromptKind.failed => (
        Icons.heart_broken_outlined,
        l10n.strictFailedTitle,
        l10n.strictFailedBody,
      ),
    };
    final Widget actions = switch (kind) {
      _PromptKind.waiting => OutlinedButton(
        onPressed: onStart,
        child: Text(l10n.startWithoutFlip),
      ),
      _PromptKind.pickedUp => Wrap(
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
      _PromptKind.strictGrace => OutlinedButton.icon(
        onPressed: onStop,
        icon: const Icon(Icons.flag_outlined),
        label: Text(l10n.strictGiveUp),
      ),
      _PromptKind.failed => FilledButton(
        onPressed: onStop,
        child: Text(l10n.closeAction),
      ),
    };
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
                  icon,
                  size: 56,
                  color: danger
                      ? theme.colorScheme.error
                      : theme.colorScheme.primary,
                ),
                const SizedBox(height: Space.xl),
                Semantics(
                  liveRegion: true,
                  child: Text(
                    title,
                    style: theme.textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: Space.md),
                Text(
                  body,
                  style: theme.textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: Space.xxl),
                actions,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
