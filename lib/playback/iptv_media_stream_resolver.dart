import 'package:playback_core/playback_core.dart';

import '../data/services/iptv/iptv_source_service.dart';

/// Resolves direct IPTV channels (`iptv:<playlist>:<stream>`) straight to
/// their live stream URL without asking the media server. Everything else
/// goes to [_inner].
class IptvMediaStreamResolver extends MediaStreamResolver
    implements StreamReplanner, StreamCredentialRefresher {
  IptvMediaStreamResolver({
    required MediaStreamResolver inner,
    required IptvSourceService iptv,
  }) : _inner = inner,
       _iptv = iptv;

  final MediaStreamResolver _inner;
  final IptvSourceService _iptv;

  @override
  Future<StreamResolutionResult> resolve(
    dynamic mediaItem, {
    Map<String, dynamic>? deviceProfile,
    int? maxStreamingBitrate,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    int? startTimeTicks,
    String? mediaSourceId,
    bool pinMediaSource = false,
    bool enableDirectPlay = true,
    bool enableDirectStream = true,
    bool enableTranscoding = true,
  }) async {
    final itemId = MediaStreamResolver.extractItemId(mediaItem);
    if (isIptvChannelId(itemId)) {
      final url = await _iptv.resolveStreamUrl(itemId);
      if (url == null || url.isEmpty) {
        throw StateError('No stream URL for IPTV channel $itemId');
      }
      final lower = url.toLowerCase();
      final container = lower.contains('.m3u8') ? 'hls' : 'ts';
      return StreamResolutionResult(
        streamUrl: url,
        mediaSourceId: itemId,
        playMethod: StreamPlayMethod.directPlay,
        container: container,
        mediaType: 'Video',
      );
    }
    return _inner.resolve(
      mediaItem,
      deviceProfile: deviceProfile,
      maxStreamingBitrate: maxStreamingBitrate,
      audioStreamIndex: audioStreamIndex,
      subtitleStreamIndex: subtitleStreamIndex,
      startTimeTicks: startTimeTicks,
      mediaSourceId: mediaSourceId,
      pinMediaSource: pinMediaSource,
      enableDirectPlay: enableDirectPlay,
      enableDirectStream: enableDirectStream,
      enableTranscoding: enableTranscoding,
    );
  }

  @override
  bool canReplan(StreamResolutionResult current) {
    if (isIptvChannelId(current.mediaSourceId)) return false;
    final inner = _inner;
    return inner is StreamReplanner &&
        (inner as StreamReplanner).canReplan(current);
  }

  @override
  Future<StreamResolutionResult> replan(
    dynamic mediaItem,
    StreamResolutionResult current,
    ReplanRequest request,
  ) {
    final inner = _inner;
    if (isIptvChannelId(current.mediaSourceId) || inner is! StreamReplanner) {
      throw StateError('${inner.runtimeType} cannot replan');
    }
    return (inner as StreamReplanner).replan(mediaItem, current, request);
  }

  @override
  Future<StreamCredentials?> currentCredentials(
    StreamResolutionResult current, {
    bool refresh = false,
  }) async {
    if (isIptvChannelId(current.mediaSourceId)) return null;
    final inner = _inner;
    if (inner is! StreamCredentialRefresher) return null;
    return (inner as StreamCredentialRefresher).currentCredentials(
      current,
      refresh: refresh,
    );
  }
}

/// Skips server session reports for direct IPTV channels so the media server
/// never gets fake start/progress/stop calls for streams it didn't serve.
class IptvAwarePlayerService implements PlayerService {
  IptvAwarePlayerService(this._inner);

  final PlayerService _inner;

  bool _isDirectIptv(dynamic mediaItem) {
    try {
      return isIptvChannelId(MediaStreamResolver.extractItemId(mediaItem));
    } catch (_) {
      return false;
    }
  }

  @override
  Future<void> onPlaybackStart(
    dynamic mediaItem,
    StreamResolutionResult resolution, {
    int? positionTicks,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
  }) async {
    if (_isDirectIptv(mediaItem)) return;
    await _inner.onPlaybackStart(
      mediaItem,
      resolution,
      positionTicks: positionTicks,
      audioStreamIndex: audioStreamIndex,
      subtitleStreamIndex: subtitleStreamIndex,
    );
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
    if (_isDirectIptv(mediaItem)) return;
    await _inner.onPlaybackProgress(
      mediaItem,
      resolution,
      position,
      isPaused: isPaused,
      audioStreamIndex: audioStreamIndex,
      subtitleStreamIndex: subtitleStreamIndex,
      volumeLevel: volumeLevel,
      isMuted: isMuted,
    );
  }

  @override
  Future<void> onPlaybackStop(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    Duration position, {
    bool releaseLiveStream = true,
  }) async {
    if (_isDirectIptv(mediaItem)) return;
    await _inner.onPlaybackStop(
      mediaItem,
      resolution,
      position,
      releaseLiveStream: releaseLiveStream,
    );
  }

  @override
  Future<void> closeLiveStream(String liveStreamId) =>
      _inner.closeLiveStream(liveStreamId);

  @override
  Future<void> stopTranscoding(StreamResolutionResult resolution) async {
    if (isIptvChannelId(resolution.mediaSourceId)) return;
    return _inner.stopTranscoding(resolution);
  }

  @override
  void dispose() => _inner.dispose();
}
