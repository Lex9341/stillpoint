import 'package:stillpoint/core/theme/app_theme.dart';
import 'package:stillpoint/core/theme/tokens.dart';
import 'package:stillpoint/core/widgets/flip_clock.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

/// Every theme the app can render ("As in system" counts twice).
final themes = <String, ThemeData>{
  'signalLight': AppTheme.signalLight,
  'signalDark': AppTheme.signalDark,
  'dark': AppTheme.dark,
  'softLight': AppTheme.softLight,
  'cleanGrey': AppTheme.cleanGrey,
  'midnight': AppTheme.midnight,
  'amoled': AppTheme.amoled,
  'violet': AppTheme.violet,
  'mint': AppTheme.mint,
  'mono': AppTheme.mono,
  'amberGold': AppTheme.amberGold,
  'forestNight': AppTheme.forestNight,
  'oceanDeep': AppTheme.oceanDeep,
};

const selected = {WidgetState.selected};
const unselected = <WidgetState>{};

double hueOf(Color c) => HSLColor.fromColor(c).hue;

double hueDistance(Color a, Color b) {
  final d = (hueOf(a) - hueOf(b)).abs() % 360;
  return d > 180 ? 360 - d : d;
}

/// Collects every failing pair so one run shows all problems at once.
class Audit {
  final failures = <String>[];

  void check(String what, Color a, Color b, double min) {
    final r = contrastRatio(a, b);
    if (r < min) failures.add('$what: ${r.toStringAsFixed(2)} < $min');
  }
}

void main() {
  for (final MapEntry(key: name, value: theme) in themes.entries) {
    test('$name: text and non-text contrast (WCAG 1.4.3 / 1.4.11)', () {
      final s = theme.colorScheme;
      final t = theme.extension<AppTokens>()!;
      final bg = theme.scaffoldBackgroundColor;
      final surface = s.surface;
      final a = Audit();

      // Text.
      a.check('text on background', s.onSurface, bg, 4.5);
      a.check('secondary text on card', s.onSurfaceVariant, surface, 4.5);
      a.check('button label', s.onPrimary, s.primary, 4.5);
      a.check('accent text on background', s.primary, bg, 4.5);
      a.check('accent text on card', s.primary, surface, 4.5);
      a.check(
        'text on accent fill',
        s.onPrimaryContainer,
        s.primaryContainer,
        4.5,
      );

      // Progress: focus fill, break fill (graphics, 3:1).
      final track = Color.alphaBlend(
        s.onSurface.withValues(alpha: 0.08),
        surface,
      );
      a.check('progress fill vs track', s.primary, track, 3);
      a.check('progress fill vs background', s.primary, bg, 3);
      a.check('break fill vs track', t.breakTint, track, 3);
      a.check('break fill vs background', t.breakTint, bg, 3);
      a.check('long break fill vs track', t.longBreakTint, track, 3);
      a.check('long break fill vs background', t.longBreakTint, bg, 3);

      // Phase colors are also used for status text.
      for (final (phase, c) in [
        ('paused', t.pausedTint),
        ('failed', t.failedTint),
        ('done', t.doneTint),
      ]) {
        a.check('$phase text on background', c, bg, 4.5);
        a.check('$phase text on card', c, surface, 4.5);
      }

      // Switches, both states.
      final sw = theme.switchTheme;
      final thumbOn = sw.thumbColor!.resolve(selected)!;
      final trackOn = sw.trackColor!.resolve(selected)!;
      final thumbOff = sw.thumbColor!.resolve(unselected)!;
      final trackOff = sw.trackColor!.resolve(unselected)!;
      final outlineOff = sw.trackOutlineColor!.resolve(unselected)!;
      a.check('switch on: thumb vs track', thumbOn, trackOn, 3);
      a.check('switch on: track vs card', trackOn, surface, 3);
      a.check('switch off: thumb vs track', thumbOff, trackOff, 3);
      a.check('switch off: outline vs card', outlineOff, surface, 3);

      // Control boundaries and state.
      final outlined = theme.outlinedButtonTheme.style!.side!.resolve(
        unselected,
      )!;
      a.check('outlined button border', outlined.color, surface, 3);
      a.check('outlined button border on bg', outlined.color, bg, 3);
      final chipSide = theme.chipTheme.side;
      final selectedChipBorder = chipSide is WidgetStateBorderSide
          ? chipSide.resolve(selected)!.color
          : chipSide!.color;
      a.check('selected chip border', selectedChipBorder, bg, 3);
      a.check('icons', s.onSurfaceVariant, surface, 3);

      // Flip digits: running, paused, break, break + paused.
      for (final (state, tint, dimmed) in [
        ('running', null, false),
        ('paused', null, true),
        ('break', t.breakTint, false),
        ('break paused', t.breakTint, true),
      ]) {
        final (card, ink) = TimerDisplay.digitColors(
          t,
          tint: tint,
          dimmed: dimmed,
        );
        a.check('digits $state', ink, card, 3);
      }

      expect(a.failures, isEmpty, reason: name);
    });

    test('$name: focus and break never look alike', () {
      final t = theme.extension<AppTokens>()!;
      final primary = theme.colorScheme.primary;
      // Different hue, or (for the hue-less Monochrome) clearly different
      // lightness. The state is also always named in text and icon.
      final distinct =
          hueDistance(primary, t.breakTint) >= 45 ||
          contrastRatio(primary, t.breakTint) >= 1.8;
      expect(
        distinct,
        isTrue,
        reason:
            '$name: hue ${hueDistance(primary, t.breakTint).round()}°, '
            'contrast ${contrastRatio(primary, t.breakTint).toStringAsFixed(2)}',
      );
    });
  }

  test('phase colors keep their meaning in every theme', () {
    for (final MapEntry(key: name, value: theme) in themes.entries) {
      final t = theme.extension<AppTokens>()!;
      // Amber, coral-red, green: the hue says the phase before the text.
      final paused = hueOf(t.pausedTint);
      final done = hueOf(t.doneTint);
      expect(paused, inInclusiveRange(25, 55), reason: '$name paused');
      expect(done, inInclusiveRange(90, 150), reason: '$name done');
      expect(
        hueDistance(theme.colorScheme.primary, t.longBreakTint) >= 45 ||
            contrastRatio(theme.colorScheme.primary, t.longBreakTint) >= 1.8,
        isTrue,
        reason: '$name: long break looks like focus',
      );
    }
  });

  test('brand lime is only a fill in the light theme', () {
    final s = AppTheme.signalLight.colorScheme;
    expect(s.primaryContainer, AppTheme.brandLime);
    expect(s.primary, isNot(AppTheme.brandLime));
    // Text on the lime fill is dark.
    expect(s.onPrimaryContainer.computeLuminance(), lessThan(0.05));
  });
}
