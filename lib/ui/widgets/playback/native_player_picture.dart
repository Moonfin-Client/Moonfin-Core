import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../../../playback/prismatic_backend.dart';

/// The native player's frames while the app shows something of its own. The
/// box only gives them a shape, since a texture has no size.
class NativePlayerPicture extends StatelessWidget {
  const NativePlayerPicture(this.textureId, {super.key});

  final int textureId;

  @override
  Widget build(BuildContext context) => FittedBox(
    child: SizedBox(
      width: 1920,
      height: 1080,
      child: Texture(textureId: textureId),
    ),
  );
}

/// Builds a native player screen, told whether the Prismatic Engine's video is
/// drawn under it for [player], so the screen can leave its background clear.
class EngineUnderBuilder extends StatelessWidget {
  const EngineUnderBuilder({
    super.key,
    required this.player,
    required this.builder,
  });

  final Object? player;
  final Widget Function(bool engineUnder) builder;

  @override
  Widget build(BuildContext context) {
    if (player == null || !GetIt.instance.isRegistered<PrismaticBackend>()) {
      return builder(false);
    }
    return ValueListenableBuilder<Object?>(
      valueListenable: GetIt.instance<PrismaticBackend>().underShownBy,
      builder: (context, shownBy, _) => builder(identical(shownBy, player)),
    );
  }
}
