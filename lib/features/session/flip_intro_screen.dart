import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/l10n.dart';
import '../../core/theme/tokens.dart';
import '../../data/repositories/app_preferences_repository.dart';
import '../../data/services/flip_detector.dart';

/// The three-step flip tour: put it down (with a live sensor test), pick it
/// up (it pauses and is counted), what counts. Shown once before the first
/// flip session and any time from Settings.
class FlipIntroScreen extends StatefulWidget {
  const FlipIntroScreen({super.key});

  /// Shows the tour before the first flip session; later calls do nothing.
  static Future<void> maybeShow(BuildContext context) async {
    final preferences = AppPreferencesRepository.instance;
    if (preferences.flipIntroSeen) return;
    await show(context);
  }

  static Future<void> show(BuildContext context) async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => const FlipIntroScreen(),
      ),
    );
    await AppPreferencesRepository.instance.markFlipIntroSeen();
  }

  @override
  State<FlipIntroScreen> createState() => _FlipIntroScreenState();
}

enum _Sensor { checking, waiting, faceDown, missing }

class _FlipIntroScreenState extends State<FlipIntroScreen> {
  static const _steps = 3;
  final _pages = PageController();
  int _page = 0;
  _Sensor _sensor = _Sensor.checking;
  StreamSubscription<bool>? _flips;

  @override
  void initState() {
    super.initState();
    unawaited(_startSensorTest());
  }

  Future<void> _startSensorTest() async {
    final detector = FlipDetector.instance;
    final answers = await detector.sensorAnswers();
    if (!mounted) return;
    if (!answers) {
      setState(() => _sensor = _Sensor.missing);
      return;
    }
    setState(() => _sensor = _Sensor.waiting);
    _flips = detector.previewChanges().listen((down) {
      if (!mounted || !down || _sensor == _Sensor.faceDown) return;
      unawaited(HapticFeedback.mediumImpact());
      setState(() => _sensor = _Sensor.faceDown);
    });
  }

  @override
  void dispose() {
    unawaited(_flips?.cancel());
    _pages.dispose();
    super.dispose();
  }

  void _next() {
    if (_page == _steps - 1) {
      Navigator.of(context).maybePop();
      return;
    }
    unawaited(
      _pages.nextPage(duration: Motion.medium, curve: Curves.easeOutCubic),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final last = _page == _steps - 1;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          if (!last)
            TextButton(
              onPressed: () => Navigator.of(context).maybePop(),
              child: Text(l10n.flipIntroSkip),
            ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: _pages,
                onPageChanged: (i) => setState(() => _page = i),
                children: [
                  _Step(
                    art: FlipPhoneAnimation(
                      faceDown: _sensor == _Sensor.faceDown,
                    ),
                    title: l10n.flipIntroTitle1,
                    body: l10n.flipIntroBody1,
                    footer: _SensorStatus(state: _sensor),
                  ),
                  _Step(
                    art: Icon(
                      Icons.pan_tool_alt_outlined,
                      size: 96,
                      color: context.tokens.pausedTint,
                    ),
                    title: l10n.flipIntroTitle2,
                    body: l10n.flipIntroBody2,
                  ),
                  _Step(
                    art: Icon(
                      Icons.insights_rounded,
                      size: 96,
                      color: theme.colorScheme.primary,
                    ),
                    title: l10n.flipIntroTitle3,
                    body: l10n.flipIntroBody3,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                Space.xl,
                Space.md,
                Space.xl,
                Space.xl,
              ),
              child: Row(
                children: [
                  for (var i = 0; i < _steps; i++)
                    AnimatedContainer(
                      duration: Motion.medium,
                      margin: const EdgeInsets.only(right: Space.sm),
                      width: i == _page ? 24 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: i == _page
                            ? theme.colorScheme.primary
                            : theme.colorScheme.onSurfaceVariant.withValues(
                                alpha: 0.4,
                              ),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  const Spacer(),
                  FilledButton(
                    onPressed: _next,
                    child: Text(last ? l10n.flipIntroDone : l10n.nextAction),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step({
    required this.art,
    required this.title,
    required this.body,
    this.footer,
  });

  final Widget art;
  final String title;
  final String body;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: Space.xxl),
      child: Column(
        children: [
          const SizedBox(height: Space.xxl),
          SizedBox(height: 180, child: Center(child: art)),
          const SizedBox(height: Space.xxl),
          Text(
            title,
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall,
          ),
          const SizedBox(height: Space.md),
          Text(
            body,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          if (footer != null) ...[const SizedBox(height: Space.xl), footer!],
        ],
      ),
    );
  }
}

class _SensorStatus extends StatelessWidget {
  const _SensorStatus({required this.state});

  final _Sensor state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final tokens = context.tokens;
    final theme = Theme.of(context);
    final (icon, color, text) = switch (state) {
      _Sensor.checking || _Sensor.waiting => (
        Icons.hourglass_top_rounded,
        theme.colorScheme.onSurfaceVariant,
        l10n.flipIntroSensorWaiting,
      ),
      _Sensor.faceDown => (
        Icons.check_circle_rounded,
        tokens.doneTint,
        l10n.flipIntroSensorOk,
      ),
      _Sensor.missing => (
        Icons.sensors_off_rounded,
        tokens.pausedTint,
        l10n.flipIntroNoSensor,
      ),
    };
    return Semantics(
      liveRegion: true,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(width: Space.sm),
          Flexible(
            child: Text(
              text,
              style: theme.textTheme.titleSmall?.copyWith(color: color),
            ),
          ),
        ],
      ),
    );
  }
}

/// A phone that turns face down and back, on a loop - the gesture the
/// "Ready" screen asks for. With [faceDown] it stays down. Still when the
/// system asks for less motion.
class FlipPhoneAnimation extends StatefulWidget {
  const FlipPhoneAnimation({super.key, this.faceDown = false, this.size = 120});

  final bool faceDown;
  final double size;

  @override
  State<FlipPhoneAnimation> createState() => _FlipPhoneAnimationState();
}

class _FlipPhoneAnimationState extends State<FlipPhoneAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2600),
  );
  bool _shown = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  @override
  void didUpdateWidget(FlipPhoneAnimation oldWidget) {
    super.didUpdateWidget(oldWidget);
    _sync();
  }

  void _sync() {
    final still = widget.faceDown || MediaQuery.disableAnimationsOf(context);
    if (still) {
      _c.stop();
    } else if (!_c.isAnimating && !_shown) {
      // A few turns teach the gesture; then it rests face up instead of
      // moving forever at the edge of the eye.
      _shown = true;
      unawaited(_c.repeat(count: 3));
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  /// 0..1 of the loop to the flip angle: hold up, turn, hold down, turn back.
  static double _angle(double t) {
    double ease(double x) => Curves.easeInOutCubic.transform(x.clamp(0, 1));
    if (t < 0.2) return 0;
    if (t < 0.45) return math.pi * ease((t - 0.2) / 0.25);
    if (t < 0.75) return math.pi;
    return math.pi * (1 - ease((t - 0.75) / 0.25));
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final w = widget.size * 0.56;
    final h = widget.size;
    return ExcludeSemantics(
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          final angle = widget.faceDown ? math.pi : _angle(_c.value);
          final front = math.cos(angle) >= 0;
          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.0015)
              ..rotateX(angle),
            child: Container(
              width: w,
              height: h,
              decoration: BoxDecoration(
                color: front
                    ? scheme.surfaceContainerHighest
                    : scheme.onSurface.withValues(alpha: 0.85),
                borderRadius: BorderRadius.circular(w * 0.18),
                border: Border.all(
                  color: front ? scheme.primary : scheme.onSurface,
                  width: 3,
                ),
              ),
              child: front
                  ? Center(
                      child: Icon(
                        Icons.timer_outlined,
                        color: scheme.primary,
                        size: w * 0.5,
                      ),
                    )
                  : null,
            ),
          );
        },
      ),
    );
  }
}
