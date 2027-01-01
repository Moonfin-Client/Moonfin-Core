import 'package:playback_core/playback_core.dart';

/// Stops playback on the way out of a player. A channel that failed can leave
/// the core unable to stop, and leaving must not depend on it.
Future<void> stopForExit(PlaybackManager manager) async {
  try {
    await manager
        .stop(userInitiated: false)
        .timeout(const Duration(seconds: 5));
  } catch (_) {}
}
