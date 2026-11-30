import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

/// A ring of bulbs around the selected season tab, like the lights round a
/// cinema sign. They chase round once when the tab is picked, keep chasing
/// while [chasing] is true, which is while the season loads, and then stay
/// lit. With animations off they are simply lit.
class MarqueeBulbs extends StatefulWidget {
  final bool chasing;

  const MarqueeBulbs({super.key, required this.chasing});

  @override
  State<MarqueeBulbs> createState() => _MarqueeBulbsState();
}

class _MarqueeBulbsState extends State<MarqueeBulbs>
    with SingleTickerProviderStateMixin {
  late final _lap = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 450),
  )..addStatusListener(_onLapStatus);

  bool _started = false;

  bool get _still => MediaQuery.disableAnimationsOf(context);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (_still) {
      _lap.value = 1;
    } else {
      _lap.forward();
    }
  }

  @override
  void didUpdateWidget(MarqueeBulbs oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.chasing && !_lap.isAnimating && !_still) {
      _lap.forward(from: 0);
    }
  }

  void _onLapStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed && widget.chasing && !_still) {
      _lap.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _lap.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(
        painter: _BulbsPainter(
          lap: _lap,
          chasing: widget.chasing,
          color: AppColorScheme.onSurface,
          square: AppColorScheme.isPixel,
          reversed: Directionality.of(context) == TextDirection.rtl,
        ),
      ),
    );
  }
}

class _BulbsPainter extends CustomPainter {
  _BulbsPainter({
    required this.lap,
    required this.chasing,
    required this.color,
    required this.square,
    required this.reversed,
  }) : super(repaint: lap);

  final AnimationController lap;
  final bool chasing;
  final Color color;
  final bool square;
  final bool reversed;

  // Just inside the segment's own rounded edge, clear of its label.
  static const _inset = 5.0;
  static const _cornerRadius = 11.0;
  static const _spacing = 8.0;
  static const _radius = 1.35;
  static const _headRadius = 1.9;
  static const _tail = 4.0;

  static const _dim = 0.22;
  static const _lit = 0.82;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= _inset * 2 || size.height <= _inset * 2) return;
    final track = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          (Offset.zero & size).deflate(_inset),
          const Radius.circular(_cornerRadius),
        ),
      );
    final metric = track.computeMetrics().first;
    final count = math.max(8, (metric.length / _spacing).round());
    final step = metric.length / count;
    final settled = !lap.isAnimating;
    final head = lap.value * count;
    final paint = Paint();

    for (var i = 0; i < count; i++) {
      // How many bulbs this one sits behind the head of the chase.
      final behind = head - i;
      var alpha = _lit;
      var isHead = false;
      if (!settled) {
        if (chasing) {
          final distance = behind % count;
          isHead = distance < 1;
          alpha = distance < _tail
              ? 1 - (1 - _dim) * distance / _tail
              : _dim;
        } else {
          // The last lap lights each bulb as the head passes it.
          isHead = behind >= 0 && behind < 1;
          alpha = behind < 0 ? _dim : (isHead ? 1 : _lit);
        }
      }

      final along = reversed ? (count - i) % count * step : i * step;
      final at = metric.getTangentForOffset(along)!.position;
      final radius = isHead ? _headRadius : _radius;
      paint.color = color.withValues(alpha: alpha);
      if (square) {
        canvas.drawRect(
          Rect.fromCenter(center: at, width: radius * 2, height: radius * 2),
          paint,
        );
      } else {
        canvas.drawCircle(at, radius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_BulbsPainter oldDelegate) =>
      oldDelegate.chasing != chasing ||
      oldDelegate.color != color ||
      oldDelegate.square != square ||
      oldDelegate.reversed != reversed;
}
