import 'package:material_ui/material_ui.dart';

/// Colors the user can give a timer (besides the theme primary).
const kRunColors = [
  Color(0xFF66D9FF),
  Color(0xFF63D9A2),
  Color(0xFFFFCA78),
  Color(0xFFFF6B78),
  Color(0xFFB69CFF),
  Color(0xFFFF9ED2),
];

/// Spacing scale. Static constants so `const` widgets can use them; the same
/// values are exposed through [AppTokens] for code that reads the theme.
abstract final class Space {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 48;
}

/// Corner radii.
abstract final class Radii {
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
}

/// Animation durations.
abstract final class Motion {
  static const fast = Duration(milliseconds: 150);
  static const medium = Duration(milliseconds: 250);
  static const slow = Duration(milliseconds: 400);
}

/// Everything a screen needs from the design system that [ColorScheme] and
/// [TextTheme] don't carry: the flip-clock look, the break tint, the scrim,
/// the user-pickable run colors and the timer digit style.
@immutable
class AppTokens extends ThemeExtension<AppTokens> {
  const AppTokens({
    required this.flipCard,
    required this.onFlipCard,
    required this.flipHinge,
    required this.breakTint,
    required this.longBreakTint,
    required this.pausedTint,
    required this.failedTint,
    required this.doneTint,
    required this.scrim,
    required this.runPalette,
    required this.timerDigits,
  });

  /// Default tokens derived from a color scheme.
  factory AppTokens.fromScheme(ColorScheme scheme) {
    final dark = scheme.brightness == Brightness.dark;
    return AppTokens(
      flipCard: dark
          ? Color.alphaBlend(
              scheme.onSurface.withValues(alpha: 0.07),
              scheme.surface,
            )
          : scheme.inverseSurface,
      onFlipCard: dark ? scheme.onSurface : scheme.onInverseSurface,
      flipHinge: dark
          ? Colors.black.withValues(alpha: 0.55)
          : scheme.surface.withValues(alpha: 0.7),
      breakTint: scheme.tertiary,
      longBreakTint: scheme.tertiary,
      pausedTint: ensureContrast(
        dark ? const Color(0xFFF2B544) : const Color(0xFF8A5A00),
        scheme.surface,
        4.5,
      ),
      failedTint: ensureContrast(scheme.error, scheme.surface, 4.5),
      doneTint: ensureContrast(
        dark ? const Color(0xFF6BCB77) : const Color(0xFF2E7D32),
        scheme.surface,
        4.5,
      ),
      scrim: Colors.black.withValues(alpha: 0.4),
      runPalette: kRunColors,
      timerDigits: const TextStyle(
        fontWeight: FontWeight.w600,
        height: 1,
        letterSpacing: 0,
        fontFeatures: [FontFeature.tabularFigures()],
      ),
    );
  }

  final Color flipCard;
  final Color onFlipCard;
  final Color flipHinge;

  /// Breaks (rest stages) are tinted with this so focus and rest never look
  /// the same.
  final Color breakTint;

  /// The long break: deeper than [breakTint], so a long rest reads as a
  /// different phase in every mode, notification and widget.
  final Color longBreakTint;

  /// Phase colors shared by every mode (see docs/design: "Цвет по фазам"):
  /// paused because the phone was picked up (a warning without alarm),
  /// a failed strict session, and a finished one. Always paired with text.
  final Color pausedTint;
  final Color failedTint;
  final Color doneTint;
  final Color scrim;

  /// Run colors the user picks to tell timers apart (index 0 is the theme
  /// primary and is not part of this list).
  final List<Color> runPalette;

  /// Base style of the big digits: tabular figures so the width never jumps.
  final TextStyle timerDigits;

  double get spaceXs => Space.xs;
  double get spaceSm => Space.sm;
  double get spaceMd => Space.md;
  double get spaceLg => Space.lg;
  double get spaceXl => Space.xl;
  double get spaceXxl => Space.xxl;
  double get spaceXxxl => Space.xxxl;
  double get radiusSm => Radii.sm;
  double get radiusMd => Radii.md;
  double get radiusLg => Radii.lg;
  Duration get fast => Motion.fast;
  Duration get medium => Motion.medium;
  Duration get slow => Motion.slow;

  @override
  AppTokens copyWith({
    Color? flipCard,
    Color? onFlipCard,
    Color? flipHinge,
    Color? breakTint,
    Color? longBreakTint,
    Color? pausedTint,
    Color? failedTint,
    Color? doneTint,
    Color? scrim,
    List<Color>? runPalette,
    TextStyle? timerDigits,
  }) => AppTokens(
    flipCard: flipCard ?? this.flipCard,
    onFlipCard: onFlipCard ?? this.onFlipCard,
    flipHinge: flipHinge ?? this.flipHinge,
    breakTint: breakTint ?? this.breakTint,
    longBreakTint: longBreakTint ?? this.longBreakTint,
    pausedTint: pausedTint ?? this.pausedTint,
    failedTint: failedTint ?? this.failedTint,
    doneTint: doneTint ?? this.doneTint,
    scrim: scrim ?? this.scrim,
    runPalette: runPalette ?? this.runPalette,
    timerDigits: timerDigits ?? this.timerDigits,
  );

  @override
  AppTokens lerp(AppTokens? other, double t) {
    if (other == null) return this;
    return AppTokens(
      flipCard: Color.lerp(flipCard, other.flipCard, t)!,
      onFlipCard: Color.lerp(onFlipCard, other.onFlipCard, t)!,
      flipHinge: Color.lerp(flipHinge, other.flipHinge, t)!,
      breakTint: Color.lerp(breakTint, other.breakTint, t)!,
      longBreakTint: Color.lerp(longBreakTint, other.longBreakTint, t)!,
      pausedTint: Color.lerp(pausedTint, other.pausedTint, t)!,
      failedTint: Color.lerp(failedTint, other.failedTint, t)!,
      doneTint: Color.lerp(doneTint, other.doneTint, t)!,
      scrim: Color.lerp(scrim, other.scrim, t)!,
      runPalette: t < 0.5 ? runPalette : other.runPalette,
      timerDigits: TextStyle.lerp(timerDigits, other.timerDigits, t)!,
    );
  }
}

extension AppTokensX on BuildContext {
  /// Design tokens of the current theme (falls back to scheme-derived ones,
  /// e.g. in tests that build a bare [ThemeData]).
  AppTokens get tokens {
    final theme = Theme.of(this);
    return theme.extension<AppTokens>() ??
        AppTokens.fromScheme(theme.colorScheme);
  }
}

/// WCAG 2 contrast ratio of two opaque colors (1..21).
double contrastRatio(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final hi = la > lb ? la : lb;
  final lo = la > lb ? lb : la;
  return (hi + 0.05) / (lo + 0.05);
}

/// [fg] moved just far enough toward black or white (whichever is further
/// from [bg]) to reach [min] contrast against it; unchanged if it already
/// does. Keeps the hue, so a theme's character survives.
Color ensureContrast(Color fg, Color bg, double min) {
  if (contrastRatio(fg, bg) >= min) return fg;
  final target = bg.computeLuminance() > 0.18 ? Colors.black : Colors.white;
  for (var t = 0.05; t <= 1.0; t += 0.05) {
    final c = Color.lerp(fg, target, t)!;
    if (contrastRatio(c, bg) >= min) return c;
  }
  return target;
}

/// Paused digits: faded toward the card, but never below the 3:1 that large
/// text and graphics need (WCAG 1.4.3 / 1.4.11).
Color dimmedInk(Color ink, Color card) {
  for (var a = 0.5; a < 1.0; a += 0.05) {
    final c = Color.alphaBlend(ink.withValues(alpha: a), card);
    if (contrastRatio(c, card) >= 3.2) return c;
  }
  return ink;
}
