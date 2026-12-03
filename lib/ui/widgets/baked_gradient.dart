import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';

/// Fills its box with [gradient], drawn from a small image of it baked once.
///
/// Low-end GPUs, common in TV boxes, shade a gradient per pixel far slower
/// than they sample an image, so a large gradient costs much less this way. A
/// vertical or horizontal gradient running edge to edge is baked as a thin
/// strip and drawn only where it isn't fully clear. Any other gradient is baked
/// as a small image of the box's shape, again whenever the box changes size.
class BakedGradient extends StatelessWidget {
  const BakedGradient({super.key, required this.gradient});

  final Gradient gradient;

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: CustomPaint(
        painter: _BakedGradientPainter(
          gradient,
          Directionality.maybeOf(context),
        ),
      ),
    );
  }
}

class _BakedGradientPainter extends CustomPainter {
  _BakedGradientPainter(this.gradient, this.textDirection);

  final Gradient gradient;
  final TextDirection? textDirection;

  // The longest side of a baked image that isn't a strip. Gradients are smooth
  // enough that stretching this across a TV screen looks the same.
  static const _maxSide = 256;
  static const _stripLength = 256;

  // Only a handful are in use at once. The cap keeps theme switches from
  // piling up old ones.
  static const _maxImages = 24;
  static final _images = <Object, ui.Image>{};

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final paint = Paint()..filterQuality = FilterQuality.low;
    final strip = _Strip.of(gradient);
    if (strip == null) {
      final scale = _maxSide / size.longestSide;
      final w = math.max(1, (size.width * scale).round());
      final h = math.max(1, (size.height * scale).round());
      final image = _bake(
        (gradient, w, h),
        w,
        h,
        (rect) => gradient.createShader(rect, textDirection: textDirection),
      );
      canvas.drawImageRect(image, _bounds(image), Offset.zero & size, paint);
      return;
    }
    final span = strip.visible();
    if (span == null) return;
    final (start, end) = span;
    final image = _bake(
      gradient,
      strip.vertical ? 1 : _stripLength,
      strip.vertical ? _stripLength : 1,
      (rect) => strip.shader(rect, start, end),
    );
    canvas.drawImageRect(
      image,
      _bounds(image),
      strip.area(size, start, end),
      paint,
    );
  }

  static Rect _bounds(ui.Image image) =>
      Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble());

  static ui.Image _bake(
    Object key,
    int width,
    int height,
    Shader Function(Rect rect) shader,
  ) {
    final cached = _images.remove(key);
    if (cached != null) return _images[key] = cached;
    final rect = Rect.fromLTWH(0, 0, width.toDouble(), height.toDouble());
    final recorder = ui.PictureRecorder();
    Canvas(recorder).drawRect(rect, Paint()..shader = shader(rect));
    final picture = recorder.endRecording();
    final image = picture.toImageSync(width, height);
    picture.dispose();
    if (_images.length >= _maxImages) {
      _images.remove(_images.keys.first)?.dispose();
    }
    return _images[key] = image;
  }

  @override
  bool shouldRepaint(_BakedGradientPainter oldDelegate) =>
      oldDelegate.gradient != gradient ||
      oldDelegate.textDirection != textDirection;
}

/// A [LinearGradient] running straight from one edge of the box to the
/// opposite one.
class _Strip {
  _Strip(this.vertical, this.reversed, this.colors, this.stops);

  final bool vertical;

  /// Whether it starts at the bottom or right edge.
  final bool reversed;
  final List<Color> colors;
  final List<double> stops;

  static _Strip? of(Gradient gradient) {
    if (gradient is! LinearGradient ||
        gradient.transform != null ||
        gradient.tileMode != TileMode.clamp) {
      return null;
    }
    final begin = gradient.begin;
    final end = gradient.end;
    if (begin is! Alignment || end is! Alignment) return null;
    final vertical =
        begin.x == end.x && begin.y.abs() == 1 && end.y == -begin.y;
    final across = begin.y == end.y && begin.x.abs() == 1 && end.x == -begin.x;
    if (!vertical && !across) return null;
    final colors = gradient.colors;
    final stops =
        gradient.stops ??
        [
          for (var i = 0; i < colors.length; i++)
            colors.length == 1 ? 0.0 : i / (colors.length - 1),
        ];
    return _Strip(
      vertical,
      vertical ? begin.y > 0 : begin.x > 0,
      colors,
      stops,
    );
  }

  /// Where along the run the gradient isn't fully clear, or null if nowhere.
  (double, double)? visible() {
    var first = 0;
    while (first < colors.length && colors[first].a == 0) {
      first++;
    }
    if (first == colors.length) return null;
    var last = colors.length - 1;
    while (colors[last].a == 0) {
      last--;
    }
    final start = first == 0 ? 0.0 : stops[first - 1];
    final end = last == colors.length - 1 ? 1.0 : stops[last + 1];
    return end > start ? (start, end) : null;
  }

  /// The part of the gradient between [start] and [end], laid over [rect].
  Shader shader(Rect rect, double start, double end) {
    final from = reversed
        ? (vertical ? rect.bottomLeft : rect.topRight)
        : rect.topLeft;
    final to = reversed
        ? rect.topLeft
        : (vertical ? rect.bottomLeft : rect.topRight);
    return ui.Gradient.linear(from, to, colors, [
      for (final s in stops) ((s - start) / (end - start)).clamp(0.0, 1.0),
    ]);
  }

  /// The part of a box of [size] the run covers between [start] and [end].
  Rect area(Size size, double start, double end) {
    final length = vertical ? size.height : size.width;
    final a = (reversed ? 1 - end : start) * length;
    final b = (reversed ? 1 - start : end) * length;
    return vertical
        ? Rect.fromLTRB(0, a, size.width, b)
        : Rect.fromLTRB(a, 0, b, size.height);
  }
}
