import 'dart:js_interop';

import 'package:media_kit/media_kit.dart' show Media, Player;
// The public WebPlayer export resolves to a stub without the video element
// when the analyzer runs on the VM.
// ignore: implementation_imports
import 'package:media_kit/src/player/web/player/real.dart' show WebPlayer;
import 'package:web/web.dart' as web;

Future<void> setPreviewVolume(Player player, double level) async {
  final backend = player.platform! as WebPlayer;
  await backend.waitForPlayerInitialization;
  if (backend.disposed) return;
  // media_kit unmutes the element even for setVolume(0).
  final video = backend.element;
  if (level > 0) video.volume = level / 100;
  video.muted = level == 0;
}

Future<void> openPreview(
  Player player,
  Media media, {
  required Duration openTimeout,
  required void Function() onAudioBlocked,
}) async {
  // media_kit sends play failures to its error stream after open returns.
  // Wait for this element to start before replacing the card artwork.
  await player.open(media, play: false).timeout(openTimeout);
  // A progressive transcode can take longer to buffer than opening the player.
  // Bound the wait for playback separately, including any muted retry.
  await _startPlayback(
    player,
    onAudioBlocked,
  ).timeout(const Duration(seconds: 30));
}

Future<void> _startPlayback(
  Player player,
  void Function() onAudioBlocked,
) async {
  final backend = player.platform! as WebPlayer;
  if (backend.disposed) return;
  final video = backend.element;
  try {
    await video.play().toDart;
  } catch (error) {
    if (backend.disposed ||
        video.muted ||
        (error as web.DOMException).name != 'NotAllowedError') {
      rethrow;
    }
    onAudioBlocked();
    video.muted = true;
    await video.play().toDart;
  }
}
