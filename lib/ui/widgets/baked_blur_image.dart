import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Paints [image] blurred, drawing the blur once when the source loads.
///
/// An ImageFiltered blur runs on the GPU every time its layer is drawn, so a
/// full-screen backdrop under a crossfade or a scrolling row pays for it on
/// every frame. Baked, the backdrop is a plain image, and a fade over it can
/// apply its opacity straight to the image draw.
class BakedBlurImage extends StatefulWidget {
  const BakedBlurImage({
    super.key,
    required this.image,
    required this.sigma,
    this.fit = BoxFit.cover,
    this.alignment = Alignment.center,
  });

  final ImageProvider image;

  /// In logical pixels of the painted box, the unit an ImageFiltered around
  /// the image would use.
  final double sigma;

  final BoxFit fit;
  final Alignment alignment;

  @override
  State<BakedBlurImage> createState() => _BakedBlurImageState();
}

class _BakedBlurImageState extends State<BakedBlurImage> {
  // The blur the bake shrinks to, in its own pixels. On the web toImageSync
  // reads every baked pixel back from the GPU, and a large bake stalls a frame
  // each time the backdrop changes, so it stays as small as it can. Elsewhere
  // a bake that small shows its pixels once it's stretched over a TV screen.
  static const _bakedSigma = kIsWeb ? 2.0 : 8.0;

  // A failed load paints nothing.
  late final _listener = ImageStreamListener(_onImage, onError: (_, _) {});
  ImageStream? _stream;
  ImageInfo? _source;
  ui.Image? _baked;
  Size? _bakedSize;
  Size? _pendingSize;
  int _bakeGeneration = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _resolve();
  }

  @override
  void didUpdateWidget(BakedBlurImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.image != oldWidget.image) _resolve();
    if (widget.sigma != oldWidget.sigma || widget.fit != oldWidget.fit) {
      _bakedSize = null;
      _pendingSize = null;
    }
  }

  void _resolve() {
    final stream = widget.image.resolve(createLocalImageConfiguration(context));
    if (stream.key == _stream?.key) return;
    _stream?.removeListener(_listener);
    _stream = stream..addListener(_listener);
  }

  void _onImage(ImageInfo info, bool _) {
    setState(() {
      _source?.dispose();
      _source = info;
      _bakedSize = null;
      _pendingSize = null;
    });
  }

  @override
  void dispose() {
    _bakeGeneration++;
    _stream?.removeListener(_listener);
    _source?.dispose();
    _baked?.dispose();
    super.dispose();
  }

  void _scheduleBake(ui.Image source, Size box) {
    _pendingSize = box;
    final gen = ++_bakeGeneration;
    // Clone the source handle so it stays valid while rasterizing off-thread.
    final handle = source.clone();
    final fitted = applyBoxFit(
      widget.fit,
      Size(handle.width.toDouble(), handle.height.toDouble()),
      box,
    );
    final sigma = widget.sigma * fitted.source.width / fitted.destination.width;
    final shrink = math.min(1.0, _bakedSigma / sigma);
    final width = math.max(1, (handle.width * shrink).round());
    final height = math.max(1, (handle.height * shrink).round());
    final recorder = ui.PictureRecorder();
    Canvas(recorder).drawImageRect(
      handle,
      Rect.fromLTWH(0, 0, handle.width.toDouble(), handle.height.toDouble()),
      Rect.fromLTWH(0, 0, width.toDouble(), height.toDouble()),
      Paint()
        ..filterQuality = FilterQuality.medium
        ..imageFilter = ui.ImageFilter.blur(
          sigmaX: sigma * shrink,
          sigmaY: sigma * shrink,
          tileMode: TileMode.decal,
        ),
    );
    final picture = recorder.endRecording();
    picture.toImage(width, height).then((baked) {
      picture.dispose();
      handle.dispose();
      if (!mounted || gen != _bakeGeneration) {
        baked.dispose();
        return;
      }
      setState(() {
        _baked?.dispose();
        _baked = baked;
        _bakedSize = box;
      });
    }, onError: (_, _) {
      picture.dispose();
      handle.dispose();
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.biggest;
        final source = _source;
        if (source != null &&
            size != _bakedSize &&
            size != _pendingSize &&
            size.isFinite &&
            !size.isEmpty) {
          _scheduleBake(source.image, size);
        }
        return RawImage(
          image: _baked,
          fit: widget.fit,
          alignment: widget.alignment,
        );
      },
    );
  }
}
