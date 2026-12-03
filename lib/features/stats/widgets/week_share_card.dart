import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/theme/tokens.dart';
import '../../../core/utils/time_formatters.dart';
import '../../../data/models/session_summary.dart';

const playStoreUrl =
    'https://play.google.com/store/apps/details?id=com.akiro.stillpoint';

/// Shows a preview of the weekly card and shares it as an image, with a
/// store link in the text so every share is also an invite.
Future<void> shareWeek(BuildContext context, SessionStatistics stats) async {
  final boundaryKey = GlobalKey();
  final l10n = context.l10n;
  await showDialog<void>(
    context: context,
    builder: (dialogContext) => Dialog(
      insetPadding: const EdgeInsets.all(Space.xl),
      child: Padding(
        padding: const EdgeInsets.all(Space.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FittedBox(
              child: RepaintBoundary(
                key: boundaryKey,
                child: WeekShareCard(stats: stats),
              ),
            ),
            const SizedBox(height: Space.lg),
            FilledButton.icon(
              icon: const Icon(Icons.ios_share_rounded),
              label: Text(l10n.shareAction),
              onPressed: () async {
                final ok = await _shareBoundary(
                  boundaryKey,
                  l10n.shareText(formatDuration(stats.weekSeconds, l10n)),
                );
                if (!dialogContext.mounted) return;
                Navigator.pop(dialogContext);
                if (!ok && context.mounted) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(l10n.shareFailed)));
                }
              },
            ),
          ],
        ),
      ),
    ),
  );
}

Future<bool> _shareBoundary(GlobalKey key, String text) async {
  try {
    final boundary =
        key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 3);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    if (bytes == null) return false;
    await SharePlus.instance.share(
      ShareParams(
        text: '$text $playStoreUrl',
        files: [
          XFile.fromData(
            bytes.buffer.asUint8List(),
            mimeType: 'image/png',
            name: 'stillpoint_week.png',
          ),
        ],
        fileNameOverrides: const ['stillpoint_week.png'],
      ),
    );
    return true;
  } on Object {
    return false;
  }
}

/// The shareable image: this week's total, a 7-day bar chart and the streak.
class WeekShareCard extends StatelessWidget {
  const WeekShareCard({required this.stats, super.key});

  final SessionStatistics stats;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final days = [
      for (var i = 6; i >= 0; i--) today.subtract(Duration(days: i)),
    ];
    final values = [for (final day in days) stats.byDay[day] ?? 0];
    final maxValue = values.fold<int>(1, (a, b) => b > a ? b : a);

    return Container(
      width: 360,
      height: 450,
      padding: const EdgeInsets.all(Space.xxl),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color.alphaBlend(
              scheme.primary.withValues(alpha: 0.28),
              theme.scaffoldBackgroundColor,
            ),
            theme.scaffoldBackgroundColor,
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.screen_rotation_alt_rounded, color: scheme.primary),
              const SizedBox(width: Space.sm),
              Text(
                l10n.appTitle,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: Space.xl),
          Text(l10n.shareCardTitle, style: theme.textTheme.bodyLarge),
          const SizedBox(height: Space.xs),
          Text(
            formatDuration(stats.weekSeconds, l10n),
            style: theme.textTheme.displaySmall?.copyWith(
              fontWeight: FontWeight.w800,
              color: scheme.primary,
            ),
          ),
          const SizedBox(height: Space.xl),
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (var i = 0; i < days.length; i++)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: Space.xs),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Flexible(
                            child: FractionallySizedBox(
                              heightFactor: values[i] == 0
                                  ? 0.03
                                  : (values[i] / maxValue).clamp(0.06, 1.0),
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: values[i] == 0
                                      ? scheme.outlineVariant
                                      : scheme.primary,
                                  borderRadius: BorderRadius.circular(Radii.sm),
                                ),
                                child: const SizedBox(width: double.infinity),
                              ),
                            ),
                          ),
                          const SizedBox(height: Space.sm),
                          Text(
                            DateFormat.E(locale).format(days[i]),
                            style: theme.textTheme.labelSmall,
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: Space.lg),
          Row(
            children: [
              Icon(
                Icons.local_fire_department_rounded,
                color: scheme.tertiary,
                size: 20,
              ),
              const SizedBox(width: Space.sm),
              Text(
                '${l10n.currentStreak}: ${l10n.streakDaysValue(stats.currentStreakDays)}',
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
          const SizedBox(height: Space.md),
          Text(
            l10n.shareCardFooter,
            style: theme.textTheme.labelMedium?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
