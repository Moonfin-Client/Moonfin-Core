import 'dart:convert';

import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import 'playback_exit_beacon.dart';

class PlaySessionService implements PlayerService {
  final MediaServerClient _client;

  /// The live stream id each session's start reported, which its stop has to
  /// report too so the server releases the stream.
  final _reportedLiveStreamIds = Expando<String>();

  /// Sessions that have stopped, so a start or progress report that finishes
  /// late can't arm the exit beacon again.
  final _stopped = Expando<bool>();

  PlaySessionService(this._client);

  @override
  Future<void> onPlaybackStart(
    dynamic mediaItem,
    StreamResolutionResult resolution, {
    int? positionTicks,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
  }) async {
    // A direct-played live stream is closed separately, so the server mustn't
    // release it again when the app disconnects.
    if (resolution.playMethod != StreamPlayMethod.directPlay &&
        (resolution.liveStreamId?.isNotEmpty ?? false)) {
      _reportedLiveStreamIds[resolution] = resolution.liveStreamId;
    }
    final report = PlaybackStartReport(
      itemId: MediaStreamResolver.extractItemId(mediaItem),
      mediaSourceId: resolution.mediaSourceId,
      playSessionId: resolution.playSessionId,
      liveStreamId: _reportedLiveStreamIds[resolution],
      playMethod: _toPlayMethod(resolution.playMethod),
      positionTicks: positionTicks,
      audioStreamIndex: audioStreamIndex,
      subtitleStreamIndex: subtitleStreamIndex,
    );
    await _client.playbackApi.reportPlaybackStart(report.toJson());
    _armExitBeacon(mediaItem, resolution, positionTicks ?? 0);
  }

  @override
  Future<void> onPlaybackProgress(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    Duration position, {
    bool isPaused = false,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    int? volumeLevel,
    bool? isMuted,
  }) async {
    final report = PlaybackProgressReport(
      itemId: MediaStreamResolver.extractItemId(mediaItem),
      mediaSourceId: resolution.mediaSourceId,
      playSessionId: resolution.playSessionId,
      liveStreamId: _reportedLiveStreamIds[resolution],
      positionTicks: position.inMicroseconds * 10,
      isPaused: isPaused,
      audioStreamIndex: audioStreamIndex,
      subtitleStreamIndex: subtitleStreamIndex,
      volumeLevel: volumeLevel,
      isMuted: isMuted ?? false,
    );
    await _client.playbackApi.reportPlaybackProgress(report.toJson());
    _armExitBeacon(mediaItem, resolution, position.inMicroseconds * 10);
  }

  @override
  Future<void> onPlaybackStop(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    Duration position, {
    bool releaseLiveStream = true,
  }) async {
    _stopped[resolution] = true;
    PlaybackExitBeacon.disarm();
    final reportedLiveStreamId = _reportedLiveStreamIds[resolution];
    final report = _stopReport(
      mediaItem,
      resolution,
      position.inMicroseconds * 10,
      liveStreamId: releaseLiveStream ? reportedLiveStreamId : null,
    );
    Object? reportError;
    StackTrace? reportStackTrace;
    try {
      if (!_isAudiobook(mediaItem)) {
        try {
          await _client.playbackApi.reportPlaybackStopped(report.toJson());
        } catch (_) {
          if (report.liveStreamId == null) rethrow;
          // Nothing else is sure to release the stream. Closing it instead
          // would leave it listed under this session, so it could be released
          // twice and cut off another viewer.
          await _client.playbackApi.reportPlaybackStopped(report.toJson());
        }
      }
    } catch (error, stackTrace) {
      reportError = error;
      reportStackTrace = stackTrace;
    }

    // Once the start has reported the stream, the stop report is what releases
    // it. Closing it here too could count out another viewer of the channel.
    final liveStreamId = resolution.liveStreamId;
    if (releaseLiveStream &&
        reportedLiveStreamId == null &&
        liveStreamId != null &&
        liveStreamId.isNotEmpty) {
      try {
        await _client.playbackApi.closeLiveStream(liveStreamId);
      } catch (_) {}
    }

    if (reportError != null) {
      Error.throwWithStackTrace(reportError, reportStackTrace!);
    }
  }

  @override
  Future<void> closeLiveStream(String liveStreamId) async {
    if (liveStreamId.isEmpty) return;
    try {
      await _client.playbackApi.closeLiveStream(liveStreamId);
    } catch (_) {}
  }

  @override
  Future<void> stopTranscoding(StreamResolutionResult resolution) async {
    final playSessionId = resolution.playSessionId;
    if (playSessionId == null || playSessionId.isEmpty) return;
    try {
      await _client.playbackApi.stopActiveEncodings(
        deviceId: _client.deviceInfo.id,
        playSessionId: playSessionId,
      );
    } catch (_) {}
  }

  void _armExitBeacon(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    int positionTicks,
  ) {
    if (!PlaybackExitBeacon.supported ||
        _stopped[resolution] == true ||
        _isAudiobook(mediaItem)) {
      return;
    }
    final token = _client.accessToken;
    if (token == null || token.isEmpty) {
      return;
    }
    final report = _stopReport(
      mediaItem,
      resolution,
      positionTicks,
      liveStreamId: _reportedLiveStreamIds[resolution],
    );
    PlaybackExitBeacon.arm(
      url: '${_client.baseUrl}/Sessions/Playing/Stopped?ApiKey=$token',
      body: jsonEncode(report.toJson()),
    );
  }

  PlaybackStopReport _stopReport(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    int positionTicks, {
    String? liveStreamId,
  }) {
    return PlaybackStopReport(
      itemId: MediaStreamResolver.extractItemId(mediaItem),
      mediaSourceId: resolution.mediaSourceId,
      playSessionId: resolution.playSessionId,
      liveStreamId: liveStreamId,
      positionTicks: positionTicks,
    );
  }

  static PlayMethod _toPlayMethod(StreamPlayMethod method) => switch (method) {
    StreamPlayMethod.directPlay => PlayMethod.directPlay,
    StreamPlayMethod.directStream => PlayMethod.directStream,
    StreamPlayMethod.transcode => PlayMethod.transcode,
  };

  bool _isAudiobook(dynamic mediaItem) {
    if (mediaItem is Map) {
      final type = mediaItem['Type']?.toString().toLowerCase();
      final mediaType = mediaItem['MediaType']?.toString().toLowerCase();
      return type == 'audiobook' || type == 'audio_book' || mediaType == 'audiobook';
    }
    try {
      final type = mediaItem.type?.toString().toLowerCase();
      final mediaType = mediaItem.mediaType?.toString().toLowerCase();
      return type == 'audiobook' || type == 'audio_book' || mediaType == 'audiobook';
    } catch (_) {
      return false;
    }
  }

  @override
  void dispose() {
    PlaybackExitBeacon.disarm();
  }
}
