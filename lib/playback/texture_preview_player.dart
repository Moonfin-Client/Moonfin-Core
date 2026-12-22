import 'package:flutter/widgets.dart';

/// Plays a trailer or preview into a Flutter texture, so it sits inside the
/// app's own layout.
abstract class TexturePreviewPlayer {
  int? textureId;

  /// Shows the video under [textureId] when that one only has the subtitles.
  int? underTextureId;

  /// What the video under there is drawn through.
  ColorFilter? underFilter;

  /// The size the picture is laid out at.
  Size get pictureSize => const Size(1920, 1080);

  /// The size of the whole texture, larger where it has bars around the
  /// picture. Those are cut off.
  Size get textureSize => pictureSize;

  /// The picture, or nothing until there is one.
  Widget buildView({required BoxFit fit}) {
    final id = textureId;
    if (id == null) return const SizedBox.shrink();
    final under = underTextureId;
    final filter = underFilter;
    return FittedBox(
      fit: fit,
      clipBehavior: Clip.hardEdge,
      child: ClipRect(
        child: SizedOverflowBox(
          size: pictureSize,
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (under != null)
                SizedBox.fromSize(
                  size: pictureSize,
                  child: filter == null
                      ? Texture(textureId: under)
                      : ColorFiltered(
                          colorFilter: filter,
                          child: Texture(textureId: under),
                        ),
                ),
              SizedBox.fromSize(
                size: textureSize,
                child: Texture(textureId: id),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Stream<void> get completedStream;

  /// Where playback is, or null from a player that doesn't tell and can't
  /// [seek].
  Stream<Duration>? get positionStream => null;

  /// [audioLanguage] picks the soundtrack when the stream carries several.
  Future<void> open(
    String url, {
    Map<String, String>? headers,
    double volume = 0,
    Duration startPosition = Duration.zero,
    String? audioLanguage,
  });

  Future<void> resume();

  Future<void> pause();

  Future<void> stop();

  Future<void> seek(Duration position) async {}

  Future<void> setVolume(double volume);

  Future<void> dispose();
}
