abstract class SessionApi {
  Future<void> reportCapabilities(Map<String, dynamic> capabilities);
  Future<List<Map<String, dynamic>>> getSessions({
    String? controllableByUserId,
    int? activeWithinSeconds,
  });

  Future<void> sendPlayCommand(
    String sessionId, {
    required String playCommand,
    required List<String> itemIds,
    int? startPositionTicks,
    String? mediaSourceId,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    int? startIndex,
  });

  Future<void> sendPlayStateCommand(
    String sessionId,
    String command, {
    int? seekPositionTicks,
  });

  Future<void> sendMessage(
    String sessionId,
    String text, {
    String? header,
    int? timeoutMs,
  });

  Future<void> sendGeneralCommand(
    String sessionId,
    String commandName, {
    Map<String, String>? arguments,
  });

  /// Ends [sessionId] on the server and revokes its playback, for a session
  /// that carries [sessionCanTerminateKey]. A server without it throws
  /// [UnsupportedError].
  Future<void> terminateSession(String sessionId, {String? reason});
}

/// Optional key on a session from [SessionApi.getSessions]: the
/// [SessionApi.sendPlayStateCommand] commands the session takes, for a server
/// that says. Without it, a remote offers the usual playstate commands.
const sessionPlaystateCommandsKey = 'MoonfinPlaystateCommands';

/// Optional key on a session's `NowPlayingItem`: a ready poster URL, for a
/// server whose sessions name artwork Moonfin hasn't seen yet.
const sessionNowPlayingImageUrlKey = 'MoonfinImageUrl';

/// Optional key on a session's `PlayState`: false for a server that never
/// reports the session's volume, so a remote sets it without showing a level.
const sessionReportsVolumeKey = 'MoonfinReportsVolume';

/// Optional key on a session from [SessionApi.getSessions]: true when
/// [SessionApi.terminateSession] can end it.
const sessionCanTerminateKey = 'MoonfinCanTerminate';
