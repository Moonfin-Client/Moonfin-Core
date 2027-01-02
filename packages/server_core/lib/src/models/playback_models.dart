import '../util/server_date.dart';
import 'enums.dart';

class PlaybackInfoRequest {
  final String itemId;
  final String? mediaSourceId;
  final int? startTimeTicks;
  final int? audioStreamIndex;
  final int? subtitleStreamIndex;
  final int? maxStreamingBitrate;
  final Map<String, dynamic>? deviceProfile;
  final bool enableDirectPlay;
  final bool enableDirectStream;
  final bool enableTranscoding;
  final bool allowVideoStreamCopy;
  final bool allowAudioStreamCopy;
  final bool autoOpenLiveStream;

  const PlaybackInfoRequest({
    required this.itemId,
    this.mediaSourceId,
    this.startTimeTicks,
    this.audioStreamIndex,
    this.subtitleStreamIndex,
    this.maxStreamingBitrate,
    this.deviceProfile,
    this.enableDirectPlay = true,
    this.enableDirectStream = true,
    this.enableTranscoding = true,
    this.allowVideoStreamCopy = true,
    this.allowAudioStreamCopy = true,
    this.autoOpenLiveStream = true,
  });

  Map<String, dynamic> toJson() => {
        if (mediaSourceId != null) 'MediaSourceId': mediaSourceId,
        if (startTimeTicks != null) 'StartTimeTicks': startTimeTicks,
        if (audioStreamIndex != null) 'AudioStreamIndex': audioStreamIndex,
        if (subtitleStreamIndex != null)
          'SubtitleStreamIndex': subtitleStreamIndex,
        if (maxStreamingBitrate != null)
          'MaxStreamingBitrate': maxStreamingBitrate,
        if (deviceProfile != null) 'DeviceProfile': deviceProfile,
        'EnableDirectPlay': enableDirectPlay,
        'EnableDirectStream': enableDirectStream,
        'EnableTranscoding': enableTranscoding,
        'AllowVideoStreamCopy': allowVideoStreamCopy,
        'AllowAudioStreamCopy': allowAudioStreamCopy,
        'AutoOpenLiveStream': autoOpenLiveStream,
      };
}

class PlaybackInfoResult {
  final List<PlaybackMediaSource> mediaSources;
  final String? playSessionId;
  final PlaybackErrorCode? errorCode;

  const PlaybackInfoResult({
    this.mediaSources = const [],
    this.playSessionId,
    this.errorCode,
  });

  factory PlaybackInfoResult.fromJson(Map<String, dynamic> json) =>
      PlaybackInfoResult(
        mediaSources: (json['MediaSources'] as List<dynamic>?)
                ?.map((e) =>
                    PlaybackMediaSource.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const [],
        playSessionId: json['PlaySessionId'] as String?,
        errorCode: json['ErrorCode'] != null
            ? PlaybackErrorCode.fromServerString(json['ErrorCode'] as String)
            : null,
      );
}

enum PlaybackErrorCode {
  noCompatibleStream,
  notAllowed,
  rateLimitExceeded,
  unknown;

  static PlaybackErrorCode fromServerString(String? value) => switch (value) {
        'NoCompatibleStream' => noCompatibleStream,
        'NotAllowed' => notAllowed,
        'RateLimitExceeded' => rateLimitExceeded,
        _ => unknown,
      };
}

class PlaybackMediaSource {
  final String id;
  final String? name;
  final String? eTag;
  final String? container;
  final int? bitrate;

  final String? path;

  final String? protocol;
  final bool isRemote;

  final bool supportsDirectPlay;
  final bool supportsDirectStream;
  final bool supportsTranscoding;
  final String? transcodingUrl;
  final String? directStreamUrl;
  final String? liveStreamId;
  final PlayMethod? defaultPlayMethod;
  final List<Map<String, dynamic>> mediaStreams;

  /// Files embedded in the container, the fonts its subtitles use among them.
  final List<Map<String, dynamic>> mediaAttachments;
  final int? defaultAudioStreamIndex;
  final int? defaultSubtitleStreamIndex;
  final List<String> transcodingReasons;

  /// The file's length. Versions of one film that differ by more than a
  /// minute are different cuts, not copies of the same one.
  final int? runTimeTicks;

  /// When the stream began, for a recording that's still being written.
  final DateTime? wallClockStart;

  const PlaybackMediaSource({
    required this.id,
    this.name,
    this.eTag,
    this.container,
    this.bitrate,
    this.path,
    this.protocol,
    this.isRemote = false,
    this.supportsDirectPlay = false,
    this.supportsDirectStream = false,
    this.supportsTranscoding = false,
    this.transcodingUrl,
    this.directStreamUrl,
    this.liveStreamId,
    this.defaultPlayMethod,
    this.mediaStreams = const [],
    this.mediaAttachments = const [],
    this.defaultAudioStreamIndex,
    this.defaultSubtitleStreamIndex,
    this.transcodingReasons = const [],
    this.runTimeTicks,
    this.wallClockStart,
  });

  factory PlaybackMediaSource.fromJson(Map<String, dynamic> json) =>
      PlaybackMediaSource(
        id: json['Id'] as String? ?? '',
        name: json['Name'] as String?,
        eTag: (json['ETag'] as String?) ?? (json['Etag'] as String?),
        container: json['Container'] as String?,
        bitrate: json['Bitrate'] as int?,
        path: json['Path'] as String?,
        protocol: json['Protocol'] as String?,
        isRemote: json['IsRemote'] as bool? ?? false,
        supportsDirectPlay: json['SupportsDirectPlay'] as bool? ?? false,
        supportsDirectStream: json['SupportsDirectStream'] as bool? ?? false,
        supportsTranscoding: json['SupportsTranscoding'] as bool? ?? false,
        transcodingUrl: json['TranscodingUrl'] as String?,
        directStreamUrl: json['DirectStreamUrl'] as String?,
        liveStreamId: json['LiveStreamId'] as String?,
        mediaStreams: (json['MediaStreams'] as List?)
                ?.cast<Map<String, dynamic>>() ??
            const [],
        mediaAttachments: (json['MediaAttachments'] as List?)
                ?.whereType<Map<String, dynamic>>()
                .toList() ??
            const [],
        defaultAudioStreamIndex: json['DefaultAudioStreamIndex'] as int?,
        defaultSubtitleStreamIndex: json['DefaultSubtitleStreamIndex'] as int?,
        defaultPlayMethod: json['PlayMethod'] != null
            ? PlayMethod.fromServerString(json['PlayMethod'] as String?)
            : null,
        transcodingReasons: _parseTranscodingReasons(json),
        runTimeTicks: (json['RunTimeTicks'] as num?)?.toInt(),
        wallClockStart: parseServerDate(json['WallClockStart']),
      );

  /// Nothing probed and nothing to offer but a transcode, which is how an Emby
  /// channel item's placeholder source comes back. A live stream is left out,
  /// since its streams only show up once it's tuned.
  bool get isUnprobedPlaceholder =>
      mediaStreams.isEmpty &&
      !supportsDirectPlay &&
      !supportsDirectStream &&
      (liveStreamId?.isEmpty ?? true);

  /// How far apart two versions' lengths can be and still be copies of one cut.
  static const sameCutTolerance = Duration(seconds: 60);

  /// Picks the source to play from a PlaybackInfo answer.
  ///
  /// With no usable [preferredId] the first source is the server's own pick.
  /// A later source only stands in for it when it is a copy of the same cut,
  /// so a cut that has to transcode isn't swapped for another cut that
  /// direct plays, which would resume the wrong film at the same timestamp.
  static PlaybackMediaSource selectBest(
    List<PlaybackMediaSource> sources, {
    String? preferredId,
  }) {
    if (preferredId != null) {
      final preferred = sources.where((s) => s.id == preferredId).firstOrNull;
      if (preferred != null) return preferred;
    }
    final first = sources.first;
    final firstTicks = first.runTimeTicks;
    final toleranceTicks = sameCutTolerance.inMicroseconds * 10;
    PlaybackMediaSource? directStream;
    PlaybackMediaSource? transcode;
    for (final s in sources) {
      final ticks = s.runTimeTicks;
      final sameCut =
          identical(s, first) ||
          firstTicks == null ||
          ticks == null ||
          (ticks - firstTicks).abs() <= toleranceTicks;
      if (!sameCut) continue;
      if (s.supportsDirectPlay) return s;
      directStream ??= s.supportsDirectStream ? s : null;
      transcode ??= s.supportsTranscoding ? s : null;
    }
    return directStream ?? transcode ?? first;
  }

  static List<String> _parseTranscodingReasons(Map<String, dynamic> json) {
    // Jellyfin may return this as 'TranscodingReasons' or 'TranscodeReasons'.
    final raw = json['TranscodingReasons'] ?? json['TranscodeReasons'];
    if (raw is List) return raw.cast<String>();
    var text = raw is String ? raw : '';
    final url = json['TranscodingUrl'];
    if (text.isEmpty && url is String) {
      // Jellyfin usually leaves the field out of the JSON and only writes the
      // reasons into the transcode URL.
      text = Uri.tryParse(url)?.queryParameters['TranscodeReasons'] ?? '';
    }
    return text
        .split(',')
        .map((reason) => reason.trim())
        .where((reason) => reason.isNotEmpty)
        .toList(growable: false);
  }
}

class PlaybackStartReport {
  final String itemId;
  final String? mediaSourceId;
  final String? playSessionId;
  final String? liveStreamId;
  final int? audioStreamIndex;
  final int? subtitleStreamIndex;
  final PlayMethod? playMethod;
  final int? positionTicks;

  const PlaybackStartReport({
    required this.itemId,
    this.mediaSourceId,
    this.playSessionId,
    this.liveStreamId,
    this.audioStreamIndex,
    this.subtitleStreamIndex,
    this.playMethod,
    this.positionTicks,
  });

  Map<String, dynamic> toJson() => {
        'ItemId': itemId,
        if (mediaSourceId != null) 'MediaSourceId': mediaSourceId,
        if (playSessionId != null) 'PlaySessionId': playSessionId,
        if (liveStreamId != null) 'LiveStreamId': liveStreamId,
        if (audioStreamIndex != null) 'AudioStreamIndex': audioStreamIndex,
        if (subtitleStreamIndex != null)
          'SubtitleStreamIndex': subtitleStreamIndex,
        if (playMethod != null) 'PlayMethod': playMethod!.toServerString(),
        if (positionTicks != null) 'PositionTicks': positionTicks,
      };
}

class PlaybackProgressReport {
  final String itemId;
  final String? mediaSourceId;
  final String? playSessionId;
  final String? liveStreamId;
  final int? audioStreamIndex;
  final int? subtitleStreamIndex;
  final int? positionTicks;
  final bool isPaused;
  final bool isMuted;
  final int? volumeLevel;

  const PlaybackProgressReport({
    required this.itemId,
    this.mediaSourceId,
    this.playSessionId,
    this.liveStreamId,
    this.audioStreamIndex,
    this.subtitleStreamIndex,
    this.positionTicks,
    this.isPaused = false,
    this.isMuted = false,
    this.volumeLevel,
  });

  Map<String, dynamic> toJson() => {
        'ItemId': itemId,
        if (mediaSourceId != null) 'MediaSourceId': mediaSourceId,
        if (playSessionId != null) 'PlaySessionId': playSessionId,
        if (liveStreamId != null) 'LiveStreamId': liveStreamId,
        if (audioStreamIndex != null) 'AudioStreamIndex': audioStreamIndex,
        if (subtitleStreamIndex != null) 'SubtitleStreamIndex': subtitleStreamIndex,
        if (positionTicks != null) 'PositionTicks': positionTicks,
        'IsPaused': isPaused,
        'IsMuted': isMuted,
        if (volumeLevel != null) 'VolumeLevel': volumeLevel,
      };
}

class PlaybackStopReport {
  final String itemId;
  final String? mediaSourceId;
  final String? playSessionId;
  final String? liveStreamId;
  final int? positionTicks;

  /// The item's length. Plex drops a position that comes without one.
  final int? runTimeTicks;

  const PlaybackStopReport({
    required this.itemId,
    this.mediaSourceId,
    this.playSessionId,
    this.liveStreamId,
    this.positionTicks,
    this.runTimeTicks,
  });

  Map<String, dynamic> toJson() => {
        'ItemId': itemId,
        if (mediaSourceId != null) 'MediaSourceId': mediaSourceId,
        if (playSessionId != null) 'PlaySessionId': playSessionId,
        if (liveStreamId != null) 'LiveStreamId': liveStreamId,
        if (positionTicks != null) 'PositionTicks': positionTicks,
        if (runTimeTicks != null) 'RunTimeTicks': runTimeTicks,
      };
}
