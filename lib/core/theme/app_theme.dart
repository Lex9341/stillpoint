import 'package:material_ui/material_ui.dart';

import 'tokens.dart';

abstract final class AppTheme {
  /// Golden tests set a loaded font here; null in the app (platform font).
  @visibleForTesting
  static String? debugFontFamily;

  /// Test/screenshot rendering: fonts for scripts the main one lacks
  /// (Devanagari, CJK). On devices the system provides these.
  static List<String>? debugFontFamilyFallback;

  /// Brand palette "Signal": acid lime on warm near-black, lavender for
  /// breaks. Light variant for "As in system".
  static const brandLime = Color(0xFFCCFF33);

  static ThemeData get signalDark => _build(
    brightness: Brightness.dark,
    seed: brandLime,
    background: const Color(0xFF0C0D0A),
    surface: const Color(0xFF15170F),
    overrides: (s) => s.copyWith(
      primary: brandLime,
      onPrimary: const Color(0xFF121600),
      primaryContainer: const Color(0xFF2E3A06),
      onPrimaryContainer: const Color(0xFFE4FF9E),
      tertiary: const Color(0xFFA898FF),
      onTertiary: const Color(0xFF1A1240),
      tertiaryContainer: const Color(0xFF2D2560),
      onTertiaryContainer: const Color(0xFFE2DCFF),
      error: const Color(0xFFFF6B6B),
      onSurface: const Color(0xFFF1F4E6),
      onSurfaceVariant: const Color(0xFFA3A894),
      surfaceContainerHighest: const Color(0xFF1F2217),
    ),
    tokens: (t) =>
        // Lifted off the dark stage so the cards read as objects.
        t.copyWith(flipCard: const Color(0xFF282C1D), onFlipCard: brandLime),
  );

  static ThemeData get signalLight => _build(
    brightness: Brightness.light,
    seed: brandLime,
    background: const Color(0xFFF5F6EE),
    surface: const Color(0xFFFFFFFF),
    overrides: (s) => s.copyWith(
      primary: const Color(0xFF4C6A00),
      onPrimary: const Color(0xFFFFFFFF),
      primaryContainer: brandLime,
      onPrimaryContainer: const Color(0xFF172000),
      tertiary: const Color(0xFF5B43D6),
      onTertiary: const Color(0xFFFFFFFF),
      tertiaryContainer: const Color(0xFFE4DEFF),
      onTertiaryContainer: const Color(0xFF1A1050),
      onSurface: const Color(0xFF1A1C14),
      onSurfaceVariant: const Color(0xFF565B47),
      surfaceContainerHighest: const Color(0xFFE7EAD9),
      inverseSurface: const Color(0xFF1A1C14),
      onInverseSurface: const Color(0xFFF1F4E6),
    ),
    tokens: (t) => t.copyWith(
      flipCard: const Color(0xFF1A1C14),
      onFlipCard: brandLime,
      flipHinge: const Color(0xFFF5F6EE),
    ),
  );

  static ThemeData get dark => _build(
    brightness: Brightness.dark,
    seed: const Color(0xFF8995C7),
    background: const Color(0xFF202124),
    surface: const Color(0xFF2A2C30),
  );

  static ThemeData get softLight => _build(
    brightness: Brightness.light,
    seed: const Color(0xFF7C86B2),
    background: const Color(0xFFEAE8E3),
    surface: const Color(0xFFF5F3EF),
  );

  static ThemeData get cleanGrey => _build(
    brightness: Brightness.dark,
    seed: const Color(0xFF9AA0A8),
    background: const Color(0xFF292B2E),
    surface: const Color(0xFF34373B),
  );

  /// VIP-only theme, unlocked by [BillingRepository.hasVip].
  static ThemeData get amberGold => _build(
    brightness: Brightness.dark,
    seed: const Color(0xFFCE9B4C),
    background: const Color(0xFF201C17),
    surface: const Color(0xFF2B2620),
  );

  /// VIP-only theme.
  static ThemeData get forestNight => _build(
    brightness: Brightness.dark,
    seed: const Color(0xFF6FAF83),
    background: const Color(0xFF141C17),
    surface: const Color(0xFF1C2620),
  );

  /// VIP-only theme.
  static ThemeData get oceanDeep => _build(
    brightness: Brightness.dark,
    seed: const Color(0xFF4F9BD9),
    background: const Color(0xFF0F1823),
    surface: const Color(0xFF17222F),
  );

  /// The design-token palette: deep surfaces, cyan accent, and fixed
  /// success / warning / error colors.
  static ThemeData get midnight => _build(
    brightness: Brightness.dark,
    seed: const Color(0xFF66D9FF),
    background: const Color(0xFF0B0D12),
    surface: const Color(0xFF141821),
    overrides: (s) => s.copyWith(
      primary: const Color(0xFF66D9FF),
      onPrimary: const Color(0xFF0B0D12),
      tertiary: const Color(0xFF63D9A2),
      error: const Color(0xFFFF6B78),
      onSurface: const Color(0xFFF4F6FC),
      onSurfaceVariant: const Color(0xFF929BAD),
      surfaceContainerHighest: const Color(0xFF1C2230),
    ),
  );

  /// Pure black for OLED screens.
  static ThemeData get amoled => _build(
    brightness: Brightness.dark,
    seed: const Color(0xFF66D9FF),
    background: const Color(0xFF000000),
    surface: const Color(0xFF0A0A0C),
  );

  static ThemeData get violet => _build(
    brightness: Brightness.dark,
    seed: const Color(0xFFB69CFF),
    background: const Color(0xFF120F1A),
    surface: const Color(0xFF1B1726),
  );

  static ThemeData get mint => _build(
    brightness: Brightness.dark,
    seed: const Color(0xFF63D9A2),
    background: const Color(0xFF0D1412),
    surface: const Color(0xFF151E1B),
  );

  /// No hue at all; state is still told apart by icons and labels.
  static ThemeData get mono => _build(
    brightness: Brightness.dark,
    seed: const Color(0xFF9E9E9E),
    background: const Color(0xFF111111),
    surface: const Color(0xFF1C1C1C),
    overrides: (s) => s.copyWith(
      primary: const Color(0xFFEDEDED),
      onPrimary: const Color(0xFF111111),
      secondary: const Color(0xFFBDBDBD),
      tertiary: const Color(0xFF9E9E9E),
      primaryContainer: const Color(0xFF3A3A3A),
      onPrimaryContainer: const Color(0xFFEDEDED),
    ),
  );

  /// Every theme variant is built from the same recipe so they all get the
  /// same type scale, card/button/input/nav-bar shapes, and hairline
  /// borders - previously only [dark] defined a text theme, input theme,
  /// and nav bar theme at all, so the other three fell back to plain
  /// Material defaults and looked/behaved subtly differently from each
  /// other and from `dark`.
  static ThemeData _build({
    required Brightness brightness,
    required Color seed,
    required Color background,
    required Color surface,
    ColorScheme Function(ColorScheme)? overrides,
    AppTokens Function(AppTokens)? tokens,
  }) {
    final seeded = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: brightness,
      surface: surface,
    );
    final scheme = overrides == null ? seeded : overrides(seeded);
    final hairline = scheme.outlineVariant.withValues(alpha: 0.6);
    const radius = Radii.lg;
    const controlRadius = Radii.md;
    // Every interactive boundary and state graphic reaches 3:1 against what
    // it sits on (WCAG 1.4.11), whatever the seed produced.
    final accentLine = ensureContrast(
      ensureContrast(scheme.primary, surface, 3),
      background,
      3,
    );
    final controlOutline = ensureContrast(
      ensureContrast(scheme.outline, surface, 3),
      background,
      3,
    );
    // Components take their type from the text theme: one type scale.
    final text = _textTheme(scheme);
    final breakTint = _breakTint(scheme, surface, background);
    final baseTokens = AppTokens.fromScheme(scheme).copyWith(
      breakTint: breakTint,
      longBreakTint: _longBreakTint(scheme, breakTint, surface, background),
      pausedTint: ensureContrast(
        ensureContrast(
          brightness == Brightness.dark
              ? const Color(0xFFF2B544)
              : const Color(0xFF8A5A00),
          surface,
          4.5,
        ),
        background,
        4.5,
      ),
      failedTint: ensureContrast(
        ensureContrast(scheme.error, surface, 4.5),
        background,
        4.5,
      ),
      doneTint: ensureContrast(
        ensureContrast(
          brightness == Brightness.dark
              ? const Color(0xFF6BCB77)
              : const Color(0xFF2E7D32),
          surface,
          4.5,
        ),
        background,
        4.5,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      fontFamilyFallback: debugFontFamilyFallback,
      brightness: brightness,
      extensions: [tokens == null ? baseTokens : tokens(baseTokens)],
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      dividerColor: hairline,
      splashFactory: InkSparkle.splashFactory,
      textTheme: text,
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: const BorderRadius.all(Radius.circular(radius)),
          side: BorderSide(color: hairline),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: surface,
        selectedColor: scheme.primaryContainer,
        // The selected chip is marked by a 3:1 border, not only by its fill
        // (a lime fill on white is nearly invisible as a state).
        side: WidgetStateBorderSide.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? BorderSide(color: accentLine, width: 1.5)
              : BorderSide(color: hairline),
        ),
        labelStyle: text.labelLarge?.copyWith(color: scheme.onSurface),
        secondaryLabelStyle: text.labelLarge?.copyWith(
          color: scheme.onPrimaryContainer,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(controlRadius),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: Space.md,
          vertical: Space.sm,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: Space.lg,
          vertical: Space.md,
        ),
        border: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(controlRadius)),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(controlRadius)),
          borderSide: BorderSide(color: scheme.primary, width: 1.5),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        indicatorColor: scheme.primary.withValues(alpha: 0.18),
        elevation: 0,
        labelTextStyle: WidgetStatePropertyAll(
          text.labelMedium?.copyWith(height: 1.4),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(controlRadius),
          ),
          minimumSize: const Size(64, 48),
          padding: const EdgeInsets.symmetric(horizontal: Space.lg),
          textStyle: text.titleMedium,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(controlRadius),
          ),
          side: BorderSide(color: controlOutline),
          minimumSize: const Size(64, 48),
          padding: const EdgeInsets.symmetric(horizontal: Space.lg),
          textStyle: text.titleMedium,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(controlRadius),
          ),
          textStyle: text.labelLarge,
        ),
      ),
      listTileTheme: ListTileThemeData(
        iconColor: scheme.onSurfaceVariant,
        titleTextStyle: text.titleMedium,
        subtitleTextStyle: text.bodyMedium,
      ),
      switchTheme: SwitchThemeData(
        // Selected: light thumb on the accent track, so the thumb never
        // disappears into a track of its own color.
        thumbColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? ensureContrast(scheme.onPrimary, accentLine, 3)
              : ensureContrast(
                  scheme.outline,
                  scheme.surfaceContainerHighest,
                  3,
                ),
        ),
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? accentLine
              : scheme.surfaceContainerHighest,
        ),
        trackOutlineColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? Colors.transparent
              : controlOutline,
        ),
      ),
    );
  }

  /// Breaks need a hue of their own: the theme's tertiary when it is
  /// clearly different from the accent, else lavender or amber - and always
  /// at least 3:1 against the card and the background.
  static Color _breakTint(ColorScheme s, Color surface, Color background) {
    bool distinct(Color c) {
      final a = HSLColor.fromColor(s.primary).hue;
      final b = HSLColor.fromColor(c).hue;
      final d = (a - b).abs() % 360;
      return (d > 180 ? 360 - d : d) >= 45 ||
          contrastRatio(s.primary, c) >= 1.8;
    }

    final light = s.brightness == Brightness.light;
    final candidate = [
      s.tertiary,
      light ? const Color(0xFF5B43D6) : const Color(0xFFB69CFF),
      light ? const Color(0xFF8A5A00) : const Color(0xFFFFCA78),
    ].firstWhere(distinct, orElse: () => s.tertiary);
    return ensureContrast(ensureContrast(candidate, surface, 3), background, 3);
  }

  /// The long break: the short break's hue turned 30° and a little deeper,
  /// so "long rest" is its own phase but still reads as rest. Kept away
  /// from the focus hue and at 3:1 like every progress fill.
  static Color _longBreakTint(
    ColorScheme s,
    Color breakTint,
    Color surface,
    Color background,
  ) {
    final hsl = HSLColor.fromColor(breakTint);
    final focusHue = HSLColor.fromColor(s.primary).hue;
    double away(double hue) {
      final d = (hue - focusHue).abs() % 360;
      return d > 180 ? 360 - d : d;
    }

    final a = (hsl.hue + 30) % 360;
    final b = (hsl.hue + 330) % 360;
    final hue = away(a) >= away(b) ? a : b;
    final dark = s.brightness == Brightness.dark;
    final c = hsl
        .withHue(hue)
        .withSaturation((hsl.saturation * 0.9).clamp(0.0, 1.0))
        .withLightness((hsl.lightness + (dark ? -0.08 : 0.06)).clamp(0.0, 1.0))
        .toColor();
    return ensureContrast(ensureContrast(c, surface, 3), background, 3);
  }

  /// Five sizes (12 / 14 / 16 / 20 / 28) and two weights (400 / 600).
  /// `displayLarge` is only a fallback for big digits; timer digits use
  /// [AppTokens.timerDigits] with tabular figures.
  static TextTheme _textTheme(ColorScheme scheme) {
    TextStyle style(double size, FontWeight weight, Color color, [double? h]) =>
        TextStyle(
          fontSize: size,
          fontWeight: weight,
          color: color,
          height: h,
          fontFamily: debugFontFamily,
          fontFamilyFallback: debugFontFamilyFallback,
        );
    const regular = FontWeight.w400;
    const semi = FontWeight.w600;
    final on = scheme.onSurface;
    final muted = scheme.onSurfaceVariant;
    return TextTheme(
      displayLarge: style(
        96,
        semi,
        on,
        1,
      ).copyWith(fontFeatures: const [FontFeature.tabularFigures()]),
      headlineLarge: style(28, semi, on, 1.2).copyWith(letterSpacing: -0.5),
      headlineMedium: style(28, semi, on, 1.2),
      headlineSmall: style(20, semi, on, 1.25),
      titleLarge: style(20, semi, on, 1.25),
      titleMedium: style(16, semi, on, 1.3),
      titleSmall: style(14, semi, muted, 1.3),
      bodyLarge: style(16, regular, on, 1.45),
      bodyMedium: style(14, regular, muted, 1.45),
      bodySmall: style(12, regular, muted, 1.4),
      labelLarge: style(14, semi, on),
      labelMedium: style(12, semi, on),
      labelSmall: style(12, semi, muted),
    );
  }
}
