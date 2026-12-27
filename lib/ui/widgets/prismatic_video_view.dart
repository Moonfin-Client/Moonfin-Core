import 'package:flutter/material.dart';

import '../../playback/prismatic_backend.dart';
import '../../preference/preference_constants.dart';
import '../screens/playback/hdr_overlay_capture.dart';

/// The Prismatic Engine's video. While the engine draws on a surface of its
/// own under the Flutter view, this paints nothing and puts that surface under
/// this box instead.
class PrismaticVideoView extends StatefulWidget {
  const PrismaticVideoView(
    this.engine, {
    super.key,
    required this.owner,
    this.fit,
    this.followsPosition = false,
  });

  final PrismaticBackend engine;

  /// Who shows the video, for [PrismaticBackend.underShownBy].
  final Object owner;

  /// How the video fills this box. Null keeps the surface's last fit.
  final BoxFit? fit;

  /// See [HdrVideoGeometry.followsPosition].
  final bool followsPosition;

  @override
  State<PrismaticVideoView> createState() => _PrismaticVideoViewState();
}

class _PrismaticVideoViewState extends State<PrismaticVideoView> {
  @override
  void initState() {
    super.initState();
    widget.engine.displayRate.viewCame();
  }

  @override
  void dispose() {
    widget.engine.displayRate.viewLeft();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<bool>(
    valueListenable: widget.engine.underlay,
    builder: (context, under, _) {
      final PrismaticVideoView(:engine, :owner, :fit, :followsPosition) =
          widget;
      if (fit != null) engine.underFit = fit;
      if (!under) {
        return ColoredBox(
          color: Colors.black,
          child: engine.buildView(fit: fit ?? BoxFit.contain),
        );
      }
      final pixelRatio = View.of(context).devicePixelRatio;
      final route = ModalRoute.of(context);
      return HdrVideoGeometry(
        followsPosition: followsPosition,
        // A closing screen can still move for a few frames after the next one
        // has taken the video.
        onGeometry: (rect) {
          if (route?.isActive ?? true) {
            engine.placeUnder(rect, by: owner, pixelRatio: pixelRatio);
          }
        },
        onDetached: () => engine.placeUnder(null, by: owner),
        // The engine zooms its picture by itself.
        zoomMode: ZoomMode.fit,
        onZoomMode: (_) {},
      );
    },
  );
}
