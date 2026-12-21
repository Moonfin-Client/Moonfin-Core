import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';

import '../../../playback/prismatic_backend.dart';
import '../prismatic_video_view.dart';

/// The native player's picture while the app shows something of its own: its
/// frames, or the Prismatic Engine's video when that's what it was showing.
class NativePlayerPicture extends StatelessWidget {
  const NativePlayerPicture(this.textureId, {super.key, required this.owner});

  /// Null when the player had no frames to hand over.
  final int? textureId;

  /// Who shows the picture, as in [PrismaticVideoView.owner].
  final Object owner;

  @override
  Widget build(BuildContext context) {
    final textureId = this.textureId;
    if (textureId == null) {
      final backend = GetIt.instance<PlaybackManager>().backend;
      return backend is PrismaticBackend
          ? PrismaticVideoView(backend, owner: owner)
          : const SizedBox.shrink();
    }
    // The box only gives the frames a shape, since a texture has no size.
    return FittedBox(
      child: SizedBox(
        width: 1920,
        height: 1080,
        child: Texture(textureId: textureId),
      ),
    );
  }
}

/// Builds a screen, told whether the Prismatic Engine's video is drawn under
/// it for [owner], so the screen can leave its background clear.
class EngineUnderBuilder extends StatelessWidget {
  const EngineUnderBuilder({
    super.key,
    required this.owner,
    required this.builder,
  });

  final Object? owner;
  final Widget Function(bool engineUnder) builder;

  @override
  Widget build(BuildContext context) {
    if (owner == null || !GetIt.instance.isRegistered<PrismaticBackend>()) {
      return builder(false);
    }
    return ValueListenableBuilder<Object?>(
      valueListenable: GetIt.instance<PrismaticBackend>().underShownBy,
      builder: (context, shownBy, _) => builder(identical(shownBy, owner)),
    );
  }
}
