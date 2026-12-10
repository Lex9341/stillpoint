import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/theme/tokens.dart';
import '../../core/time/runs.dart';
import '../../core/time/timer_hub.dart';
import '../../core/time/timer_program.dart';
import '../../data/repositories/app_preferences_repository.dart';
import '../../data/services/flip_detector.dart';
import '../../data/services/screen_awake_service.dart';
import '../timers/screens/run_screen.dart';
import 'flip_intro_screen.dart';

/// Flip mode on top of a Home / Focus session run, driven only through
/// [TimerHub]:
///
/// * a session created without starting waits until the phone lies face
///   down for [AppPreferencesRepository.flipArmSeconds] ("Start without
///   flipping" skips that); lifting it during that countdown cancels it;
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

  /// Face down before the start: seconds left until it starts.
  int? _armLeft;
  Timer? _armTimer;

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
    // Time ran out face down: a long buzz says "done" without a look.
    if (run?.endReason == RunEndReason.completed) {
      unawaited(HapticFeedback.vibrate());
    }
    unawaited(_flips!.cancel());
    _flips = null;
    _sensorDone = true;
  }

  @override
  void dispose() {
    _hub.removeListener(_onHub);
    _graceTimer?.cancel();
    _armTimer?.cancel();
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

  void _stopArm() {
    _armTimer?.cancel();
    _armTimer = null;
    _armLeft = null;
  }

  /// Face down: count [AppPreferencesRepository.flipArmSeconds] before the
  /// start, so a phone only put down for a moment does not start a session.
  void _startArm(String runId) {
    _stopArm();
    _armLeft = AppPreferencesRepository.flipArmSeconds;
    _armTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return timer.cancel();
      final left = (_armLeft ?? 0) - 1;
      if (left > 0) {
        setState(() => _armLeft = left);
        return;
      }
      setState(_stopArm);
      final run = _run;
      if (run == null || run.status != RunStatus.ready || !_faceDown) return;
      _hub.start(runId);
      unawaited(HapticFeedback.mediumImpact());
    });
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
      unawaited(HapticFeedback.heavyImpact());
      unawaited(_hub.fail(runId));
    });
  }

  /// One buzz for a pickup; two in strict mode, where the clock is ticking.
  Future<void> _pickupHaptic() async {
    await HapticFeedback.heavyImpact();
    if (!_strict) return;
    await Future<void>.delayed(const Duration(milliseconds: 180));
    await HapticFeedback.heavyImpact();
  }

  void _onFlip(bool isDown) {
    final run = _run;
    if (!mounted || run == null || run.status == RunStatus.finished) return;
    setState(() => _faceDown = isDown);
    if (isDown) {
      if (run.status == RunStatus.ready) {
        setState(() => _startArm(run.id));
      } else if (_pausedByPickup && run.status == RunStatus.paused) {
        setState(() {
          _stopGrace();
          _pausedByPickup = false;
        });
        _hub.resume(run.id);
      }
      return;
    }
    if (_armLeft != null) setState(_stopArm);
    if (run.status == RunStatus.running && _inFocus(run)) {
      _hub.pause(run.id);
      _hub.addInterruption(run.id);
      unawaited(_pickupHaptic());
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

  /// After a failed strict session: the same session again, waiting for
  /// the flip, on a fresh screen.
  void _restart(BuildContext context) {
    final fresh = _hub.repeat(widget.runId, autoStart: false);
    if (fresh == null) {
      Navigator.of(context).maybePop();
      return;
    }
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => RunScreen(runId: fresh.id)),
    );
  }

  void _startByHand(ActiveRun run) {
    setState(_stopArm);
    _hub.start(run.id);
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
            onStart: () => _restart(context),
          );
        } else if (!finished && _faceDown && run.status == RunStatus.running) {
          overlay = const ColoredBox(color: Colors.black);
        } else if (!finished && _graceLeft != null) {
          overlay = _Prompt(
            kind: _PromptKind.strictGrace,
            secondsLeft: _graceLeft,
            pickups: run.interruptions,
            onStop: () async {
              _stopGrace();
              setState(() => _failed = true);
              await _hub.fail(run.id);
            },
          );
        } else if (!finished && (waiting || _pausedByPickup)) {
          overlay = _Prompt(
            kind: waiting ? _PromptKind.waiting : _PromptKind.pickedUp,
            strict: _strict,
            secondsLeft: waiting ? _armLeft : null,
            pickups: run.interruptions,
            onStart: () => _startByHand(run),
            onResume: () {
              setState(() => _pausedByPickup = false);
              _hub.resume(run.id);
            },
            onStop: () => _close(context),
            onHelp: waiting ? () => FlipIntroScreen.show(context) : null,
          );
        }
        return Stack(fit: StackFit.expand, children: [widget.child, ?overlay]);
      },
    );
  }
}

enum _PromptKind { waiting, pickedUp, strictGrace, failed }

/// Every flip state has its own screen, color and text, so it is never a
/// guess whether time is running: ready (or starting), paused by a pickup
/// (amber, with the pickup count), strict countdown (coral ring), failed.
class _Prompt extends StatelessWidget {
  const _Prompt({
    required this.kind,
    required this.onStop,
    this.onStart,
    this.onResume,
    this.onHelp,
    this.secondsLeft,
    this.pickups = 0,
    this.strict = false,
  });

  final _PromptKind kind;
  final VoidCallback? onStart;
  final VoidCallback? onResume;
  final VoidCallback onStop;
  final VoidCallback? onHelp;

  /// Waiting: the start countdown while face down. Strict: the grace left.
  final int? secondsLeft;
  final int pickups;
  final bool strict;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final tokens = context.tokens;
    final arming = kind == _PromptKind.waiting && secondsLeft != null;
    final accent = switch (kind) {
      _PromptKind.waiting => theme.colorScheme.primary,
      _PromptKind.pickedUp => tokens.pausedTint,
      _PromptKind.strictGrace || _PromptKind.failed => tokens.failedTint,
    };
    final (title, body) = switch (kind) {
      _PromptKind.waiting => (
        arming ? l10n.flipStartingIn(secondsLeft!) : l10n.flipToStartTitle,
        l10n.flipToStartBody,
      ),
      _PromptKind.pickedUp => (l10n.phonePickedUpTitle, l10n.phonePickedUpBody),
      _PromptKind.strictGrace => (
        l10n.strictGraceTitle(secondsLeft ?? 0),
        l10n.strictGraceBody,
      ),
      _PromptKind.failed => (l10n.strictFailedTitle, l10n.strictFailedBody),
    };
    final Widget art = switch (kind) {
      _PromptKind.waiting => FlipPhoneAnimation(faceDown: arming),
      _PromptKind.pickedUp => Icon(
        Icons.pan_tool_alt_outlined,
        size: 64,
        color: accent,
      ),
      _PromptKind.strictGrace => _GraceRing(
        secondsLeft: secondsLeft ?? 0,
        color: accent,
      ),
      _PromptKind.failed => Icon(
        Icons.self_improvement_rounded,
        size: 64,
        color: accent,
      ),
    };
    final Widget actions = switch (kind) {
      _PromptKind.waiting => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          OutlinedButton(
            onPressed: onStart,
            child: Text(l10n.startWithoutFlip),
          ),
          if (onHelp != null)
            TextButton.icon(
              onPressed: onHelp,
              icon: const Icon(Icons.help_outline_rounded),
              label: Text(l10n.flipIntroSetting),
            ),
        ],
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
      _PromptKind.failed => Wrap(
        spacing: Space.md,
        runSpacing: Space.md,
        alignment: WrapAlignment.center,
        children: [
          FilledButton.icon(
            onPressed: onStart,
            icon: const Icon(Icons.replay_rounded),
            label: Text(l10n.restartSession),
          ),
          TextButton(onPressed: onStop, child: Text(l10n.closeAction)),
        ],
      ),
    };
    final showPickups =
        pickups > 0 &&
        (kind == _PromptKind.pickedUp || kind == _PromptKind.strictGrace);
    return ColoredBox(
      color: theme.scaffoldBackgroundColor,
      child: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(Space.xxl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (strict &&
                    (kind == _PromptKind.waiting ||
                        kind == _PromptKind.pickedUp)) ...[
                  _Badge(
                    icon: Icons.lock_rounded,
                    text: l10n.strictModeBadge,
                    color: tokens.failedTint,
                  ),
                  const SizedBox(height: Space.xl),
                ],
                SizedBox(height: 140, child: Center(child: art)),
                const SizedBox(height: Space.xl),
                Semantics(
                  liveRegion: true,
                  child: Text(
                    title,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: kind == _PromptKind.waiting ? null : accent,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: Space.md),
                Text(
                  body,
                  style: theme.textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                if (showPickups) ...[
                  const SizedBox(height: Space.lg),
                  _Badge(
                    icon: Icons.pan_tool_alt_outlined,
                    text: l10n.pickupsCount(pickups),
                    color: tokens.pausedTint,
                  ),
                ],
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

class _Badge extends StatelessWidget {
  const _Badge({required this.icon, required this.text, required this.color});

  final IconData icon;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(Radii.lg),
      border: Border.all(color: color.withValues(alpha: 0.5)),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: Space.md,
        vertical: Space.xs + 2,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: Space.xs + 2),
          Flexible(
            child: Text(
              text,
              style: Theme.of(context).textTheme.labelLarge
                  ?.copyWith(color: color),
            ),
          ),
        ],
      ),
    ),
  );
}

/// Strict mode: the seconds left to put the phone back, big, inside a
/// coral ring that empties.
class _GraceRing extends StatelessWidget {
  const _GraceRing({required this.secondsLeft, required this.color});

  final int secondsLeft;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final total = AppPreferencesRepository.strictGraceSeconds;
    return SizedBox.square(
      dimension: 132,
      child: Stack(
        fit: StackFit.expand,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(end: secondsLeft / total),
            duration: Motion.slow,
            builder: (context, value, _) => CircularProgressIndicator(
              value: value,
              strokeWidth: 8,
              color: color,
              backgroundColor: color.withValues(alpha: 0.15),
            ),
          ),
          Center(
            child: ExcludeSemantics(
              child: Text(
                '$secondsLeft',
                style: context.tokens.timerDigits.copyWith(
                  fontSize: 56,
                  color: color,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
