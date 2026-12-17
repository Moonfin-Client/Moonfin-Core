import 'package:flutter/material.dart';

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
