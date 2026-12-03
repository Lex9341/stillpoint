import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/tokens.dart';

/// One split-flap digit card.
///
/// When [value] changes the upper flap with the old digit falls forward,
/// revealing the new upper half, then the lower flap with the new digit
/// lands over the old lower half - [Motion.medium] in total. With
/// [animate] off (system "remove animations" or the app's reduce-motion
/// setting) the digit cross-fades instead of rotating.
class FlipDigit extends StatefulWidget {
  const FlipDigit({
    super.key,
    required this.value,
    required this.height,
    this.cardColor,
    this.inkColor,
    this.animate = true,
  });

  /// A single character, normally 0-9.
  final String value;
  final double height;
  final Color? cardColor;
  final Color? inkColor;
  final bool animate;

  /// Card width as a fraction of its height.
  static const aspect = 0.68;

  @override
  State<FlipDigit> createState() => _FlipDigitState();
}

class _FlipDigitState extends State<FlipDigit>
    with SingleTickerProviderStateMixin {
  late final AnimationController _flip = AnimationController(
    vsync: this,
    duration: Motion.medium,
    value: 1,
  );
  late String _current = widget.value;
  String? _previous;

  @override
  void didUpdateWidget(FlipDigit old) {
    super.didUpdateWidget(old);
    if (widget.value == _current) return;
    if (widget.animate) {
      _previous = _current;
      _current = widget.value;
      _flip.forward(from: 0);
    } else {
      _previous = null;
      _current = widget.value;
      _flip.value = 1;
    }
  }

  @override
  void dispose() {
    _flip.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final h = widget.height;
    final w = h * FlipDigit.aspect;
    final card = widget.cardColor ?? tokens.flipCard;
    final ink = widget.inkColor ?? tokens.onFlipCard;
    final radius = BorderRadius.circular(h * 0.12);
    final hinge = math.max(1.0, h * 0.018);

    Widget face(String char) => Container(
      width: w,
      height: h,
      decoration: BoxDecoration(color: card, borderRadius: radius),
      alignment: Alignment.center,
      child: Text(
        char,
        maxLines: 1,
        textScaler: TextScaler.noScaling,
        style: tokens.timerDigits.copyWith(fontSize: h * 0.78, color: ink),
      ),
    );

    Widget half(String char, {required bool top}) => ClipRect(
      child: Align(
        alignment: top ? Alignment.topCenter : Alignment.bottomCenter,
        heightFactor: 0.5,
        child: face(char),
      ),
    );

    Widget withHinge(Widget child) => Stack(
      alignment: Alignment.center,
      children: [
        child,
        Container(height: hinge, width: w, color: tokens.flipHinge),
      ],
    );

    if (!widget.animate) {
      return withHinge(
        AnimatedSwitcher(
          duration: Motion.fast,
          child: KeyedSubtree(key: ValueKey(_current), child: face(_current)),
        ),
      );
    }

    return AnimatedBuilder(
      animation: _flip,
      builder: (context, _) {
        final t = _flip.value;
        final previous = _previous;
        if (previous == null || t >= 1) {
          return withHinge(face(_current));
        }
        // Upper flap: 0 -> 90 degrees over the first half.
        final topT = Curves.easeIn.transform((t * 2).clamp(0.0, 1.0));
        // Lower flap: 90 -> 0 degrees over the second half.
        final bottomT = Curves.easeOut.transform(
          ((t - 0.5) * 2).clamp(0.0, 1.0),
        );
        final perspective = 0.004 / (h / 100);
        return withHinge(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                children: [
                  half(_current, top: true),
                  if (t < 0.5)
                    Transform(
                      alignment: Alignment.bottomCenter,
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, perspective)
                        ..rotateX(-math.pi / 2 * topT),
                      child: half(previous, top: true),
                    ),
                ],
              ),
              Stack(
                children: [
                  half(previous, top: false),
                  if (t >= 0.5)
                    Transform(
                      alignment: Alignment.topCenter,
                      transform: Matrix4.identity()
                        ..setEntry(3, 2, perspective)
                        ..rotateX(math.pi / 2 * (1 - bottomT)),
                      child: half(_current, top: false),
                    ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Clock text in a fixed shape: `MM:SS`, or `H:MM:SS` when [showHours].
/// Minutes are always two digits so the width never jumps (10:00 -> 09:59).
String formatFixedClock(int totalSeconds, {bool showHours = false}) {
  final s = totalSeconds < 0 ? 0 : totalSeconds;
  final h = s ~/ 3600;
  final m = (s % 3600) ~/ 60;
  final sec = s % 60;
  String two(int v) => v.toString().padLeft(2, '0');
  if (showHours || h > 0) return '$h:${two(m)}:${two(sec)}';
  return '${two(m)}:${two(sec)}';
}

/// The main timer read-out: a row of [FlipDigit]s sized to the available
/// width (capped by [maxHeight]), wrapped in a [RepaintBoundary] so a flip
/// never repaints the rest of the screen.
///
/// Screen readers get [semanticsLabel] when focused; nothing is announced
/// on every tick (key moments are announced separately by the screens).
class TimerDisplay extends StatelessWidget {
  const TimerDisplay({
    super.key,
    required this.text,
    this.fraction,
    this.maxHeight = 160,
    this.dimmed = false,
    this.tint,
    this.semanticsLabel,
    this.reduceMotion = false,
  });

  /// The app's own reduce-motion setting; the system one is read from
  /// [MediaQuery] as well.
  final bool reduceMotion;

  /// Pre-formatted digits and colons, see [formatFixedClock].
  final String text;

  /// Small non-flipping tail, e.g. stopwatch hundredths (".45").
  final String? fraction;
  final double maxHeight;

  /// Paused: the digits fade (not the cards) so the state reads at a
  /// glance while staying above 3:1 contrast.
  final bool dimmed;

  /// Break tint: cards take this hue so rest never looks like focus.
  final Color? tint;
  final String? semanticsLabel;

  /// Card and digit colors for a state: break-tinted cards, and paused
  /// digits that fade but stay above 3:1 against their card.
  static (Color card, Color ink) digitColors(
    AppTokens tokens, {
    Color? tint,
    bool dimmed = false,
  }) {
    final card = tint == null
        ? tokens.flipCard
        : Color.alphaBlend(tint.withValues(alpha: 0.24), tokens.flipCard);
    final bright = tint == null
        ? tokens.onFlipCard
        : ensureContrast(Color.lerp(tint, Colors.white, 0.35)!, card, 4.5);
    return (card, dimmed ? dimmedInk(bright, card) : bright);
  }

  static const _groupGap = 0.06;
  static const _colonWidth = 0.3;
  static const _fractionScale = 0.42;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final animate =
        !reduceMotion &&
        !MediaQuery.disableAnimationsOf(context) &&
        TickerMode.valuesOf(context).enabled;
    final chars = text.split('');
    final digits = chars.where((c) => c != ':').length;
    final colons = chars.length - digits;
    final (card, ink) = digitColors(tokens, tint: tint, dimmed: dimmed);

    return Semantics(
      label: semanticsLabel ?? text,
      excludeSemantics: true,
      child: RepaintBoundary(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final fractionUnits = fraction == null
                ? 0.0
                : _groupGap + fraction!.length * 0.7 * _fractionScale;
            final units =
                digits * FlipDigit.aspect +
                (digits - 1) * _groupGap +
                colons * _colonWidth +
                fractionUnits;
            final byWidth = constraints.maxWidth.isFinite
                ? constraints.maxWidth / units
                : maxHeight;
            final h = math.min(byWidth, maxHeight).floorToDouble();
            final gap = h * _groupGap;
            final children = <Widget>[];
            for (var i = 0; i < chars.length; i++) {
              final c = chars[i];
              if (c == ':') {
                // Dots in the digit color: card-colored dots vanish on a dark
                // background.
                children.add(_Colon(height: h, color: ink));
              } else {
                if (i > 0 && chars[i - 1] != ':') {
                  children.add(SizedBox(width: gap));
                }
                children.add(
                  FlipDigit(
                    // Keyed by position from the right so a new hours digit
                    // on the left doesn't make every card flip.
                    key: ValueKey(chars.length - i),
                    value: c,
                    height: h,
                    cardColor: card,
                    inkColor: ink,
                    animate: animate,
                  ),
                );
              }
            }
            if (fraction != null) {
              children.add(
                Padding(
                  padding: EdgeInsets.only(left: gap),
                  child: Text(
                    fraction!,
                    textScaler: TextScaler.noScaling,
                    style: tokens.timerDigits.copyWith(
                      fontSize: h * _fractionScale,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              );
            }
            // The estimate above is exact for the cards; the scale-down only
            // guards the text tail against unusual fonts.
            return FittedBox(
              fit: BoxFit.scaleDown,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: children,
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Colon extends StatelessWidget {
  const _Colon({required this.height, required this.color});

  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final dot = height * 0.11;
    Widget circle() => Container(
      width: dot,
      height: dot,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
    return SizedBox(
      width: height * TimerDisplay._colonWidth,
      height: height,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          circle(),
          SizedBox(height: height * 0.22),
          circle(),
        ],
      ),
    );
  }
}

/// Thin progress track for peripheral vision: a pill that fills with
/// [color]. [value] is 0..1.
class TimerProgressBar extends StatelessWidget {
  const TimerProgressBar({
    super.key,
    required this.value,
    required this.color,
    this.thickness = 6,
    this.glow = false,
    this.semanticsLabel,
  });

  final double value;
  final Color color;
  final double thickness;
  final bool glow;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final track = Theme.of(
      context,
    ).colorScheme.onSurface.withValues(alpha: 0.08);
    final v = value.clamp(0.0, 1.0);
    return Semantics(
      label: semanticsLabel,
      value: '${(v * 100).round()}%',
      child: Container(
        height: thickness,
        decoration: BoxDecoration(
          color: track,
          borderRadius: BorderRadius.circular(thickness),
        ),
        alignment: AlignmentDirectional.centerStart,
        child: FractionallySizedBox(
          widthFactor: v,
          child: Container(
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(thickness),
              boxShadow: glow
                  ? [
                      BoxShadow(
                        color: color.withValues(alpha: 0.5),
                        blurRadius: thickness * 2,
                      ),
                    ]
                  : null,
            ),
          ),
        ),
      ),
    );
  }
}
