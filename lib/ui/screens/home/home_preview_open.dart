import 'package:media_kit/media_kit.dart';

Future<void> setPreviewVolume(Player player, double level) =>
    player.setVolume(level);

Future<void> openPreview(
  Player player,
  Media media, {
  required Duration openTimeout,
  required void Function() onAudioBlocked,
}) => player.open(media).timeout(openTimeout);
