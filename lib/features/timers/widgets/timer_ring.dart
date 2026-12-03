import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter/scheduler.dart';

import '../../../data/repositories/toolkit_settings_repository.dart';

/// Rebuilds [builder] at most every [interval] while [active], driven by a
/// Ticker: the work stops by itself when the route or tab is hidden
/// (TickerMode) or nothing runs. Only this subtree repaints, not the screen.
///
/// The builder only *reads* time from the engine; it never counts it.
class LiveTicker extends StatefulWidget {
  const LiveTicker({
    super.key,
    required this.active,
    required this.builder,
    this.interval = const Duration(milliseconds: 100),
  });

  final bool active;
  final Duration interval;
  final WidgetBuilder builder;

  @override
  State<LiveTicker> createState() => _LiveTickerState();
}

class _LiveTickerState extends State<LiveTicker>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker = createTicker(_onTick);
  Duration _last = Duration.zero;

  @override
  void initState() {
    super.initState();
    if (widget.active) _ticker.start();
  }

  @override
  void didUpdateWidget(LiveTicker old) {
    super.didUpdateWidget(old);
    if (widget.active && !_ticker.isActive) {
      _last = Duration.zero;
      _ticker.start();
    } else if (!widget.active && _ticker.isActive) {
      _ticker.stop();
    }
  }

  void _onTick(Duration elapsed) {
    if (elapsed - _last < widget.interval) return;
    _last = elapsed;
    setState(() {});
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(context);
}

/// One ring of a [TimerRing].
class RingValue {
  const RingValue(this.progress, this.color);

  /// 0..1 of the arc that is filled.
  final double progress;
  final Color color;
}

/// The circular progress indicator: one ring per value (several for the
/// multi-timer composition), styled by [RingStyle].
class TimerRing extends StatelessWidget {
  const TimerRing({
    super.key,
    required this.rings,
    required this.child,
    this.style = RingStyle.thick,
    this.thickness = 12,
    this.semanticsLabel,
  });

  final List<RingValue> rings;
  final Widget child;
  final RingStyle style;
  final double thickness;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      label: semanticsLabel,
      value: rings.isEmpty ? null : '${(rings.first.progress * 100).round()}%',
      child: AspectRatio(
        aspectRatio: 1,
        child: RepaintBoundary(
          child: CustomPaint(
            painter: _RingPainter(
              rings: rings,
              style: style,
              thickness: thickness,
              track: scheme.onSurface.withValues(alpha: 0.08),
            ),
            child: Center(
              child: Padding(
                padding: EdgeInsets.all(thickness * 2 + 12),
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({
    required this.rings,
    required this.style,
    required this.thickness,
    required this.track,
  });

  final List<RingValue> rings;
  final RingStyle style;
  final double thickness;
  final Color track;

  double get _stroke => switch (style) {
    RingStyle.thin => math.max(2, thickness / 3),
    RingStyle.minimal => math.max(2, thickness / 4),
    _ => thickness,
  };

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = _stroke;
    final gap = stroke * 0.8;
    var radius =
        size.shortestSide / 2 - stroke / 2 - (style == RingStyle.glow ? 8 : 0);
    for (final ring in rings) {
      if (radius <= stroke) break;
      _paintRing(canvas, size.center(Offset.zero), radius, stroke, ring);
      if (style == RingStyle.double) {
        final inner = radius - stroke - gap / 2;
        if (inner > stroke) {
          canvas.drawCircle(
            size.center(Offset.zero),
            inner,
            Paint()
              ..style = PaintingStyle.stroke
              ..strokeWidth = 1
              ..color = ring.color.withValues(alpha: 0.35),
          );
        }
        radius -= stroke + gap;
      }
      radius -= stroke + gap;
    }
  }

  void _paintRing(
    Canvas canvas,
    Offset center,
    double radius,
    double stroke,
    RingValue ring,
  ) {
    final rect = Rect.fromCircle(center: center, radius: radius);
    if (style != RingStyle.minimal) {
      canvas.drawCircle(
        center,
        radius,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = stroke
          ..color = track,
      );
    }
    final sweep = 2 * math.pi * ring.progress.clamp(0.0, 1.0);
    if (sweep <= 0) return;
    if (style == RingStyle.glow) {
      canvas.drawArc(
        rect,
        -math.pi / 2,
        sweep,
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = stroke * 1.6
          ..strokeCap = StrokeCap.round
          ..color = ring.color.withValues(alpha: 0.35)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10),
      );
    }
    canvas.drawArc(
      rect,
      -math.pi / 2,
      sweep,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.round
        ..color = ring.color,
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.style != style ||
      old.thickness != thickness ||
      old.track != track ||
      old.rings.length != rings.length ||
      [
        for (var i = 0; i < rings.length; i++)
          rings[i].progress != old.rings[i].progress ||
              rings[i].color != old.rings[i].color,
      ].any((changed) => changed);
}
