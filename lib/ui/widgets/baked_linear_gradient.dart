import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';

/// Fills its box with a vertical or horizontal [gradient] stretched from a
/// thin image of it, drawn once.
///
/// Low-end GPUs, common in TV boxes, shade a gradient per pixel far slower
/// than they sample an image, so a large gradient costs much less this way.
class BakedLinearGradient extends StatelessWidget {
  BakedLinearGradient({super.key, required this.gradient})
    : assert(
        _alongAnAxis(gradient),
        'Only a vertical or horizontal gradient keeps its look when stretched',
      );

  final LinearGradient gradient;

  static bool _alongAnAxis(LinearGradient gradient) {
    final begin = gradient.begin;
    final end = gradient.end;
    return begin is Alignment &&
        end is Alignment &&
        gradient.transform == null &&
        (begin.x == end.x || begin.y == end.y);
  }

  // Only a handful are in use at once. The cap keeps theme switches from
  // piling up old ones.
  static const _maxImages = 16;
  static final _images = <LinearGradient, ui.Image>{};

  static ui.Image _imageFor(LinearGradient gradient) {
    final cached = _images.remove(gradient);
    if (cached != null) return _images[gradient] = cached;
    final vertical =
        (gradient.begin as Alignment).x == (gradient.end as Alignment).x;
    final rect = vertical
        ? const Rect.fromLTWH(0, 0, 1, 256)
        : const Rect.fromLTWH(0, 0, 256, 1);
    final recorder = ui.PictureRecorder();
    Canvas(recorder)
        .drawRect(rect, Paint()..shader = gradient.createShader(rect));
    final picture = recorder.endRecording();
    final image = picture.toImageSync(rect.width.toInt(), rect.height.toInt());
    picture.dispose();
    if (_images.length >= _maxImages) {
      _images.remove(_images.keys.first)?.dispose();
    }
    return _images[gradient] = image;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: CustomPaint(painter: _BakedGradientPainter(gradient)),
    );
  }
}

class _BakedGradientPainter extends CustomPainter {
  const _BakedGradientPainter(this.gradient);

  final LinearGradient gradient;

  @override
  void paint(Canvas canvas, Size size) {
    final image = BakedLinearGradient._imageFor(gradient);
    canvas.drawImageRect(
      image,
      Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
      Offset.zero & size,
      Paint()..filterQuality = FilterQuality.low,
    );
  }

  @override
  bool shouldRepaint(_BakedGradientPainter oldDelegate) =>
      oldDelegate.gradient != gradient;
}
