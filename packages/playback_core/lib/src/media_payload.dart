/// What a backend is asked to play: the stream's address and what's known
/// about it before it opens.
///
/// `PlayerBackend.play` takes it as the map `PlaybackManager` builds, or as a
/// bare address. Every backend reads that through here, so a key is spelled
/// once and comes out as one type.
final class MediaPayload {
  MediaPayload.of(Object? mediaItem)
    : _fields = mediaItem is Map ? mediaItem : const {},
      url = mediaItem is String
          ? mediaItem
          : mediaItem is Map
          ? mediaItem['url']?.toString() ?? ''
          : '';

  final Map<dynamic, dynamic> _fields;

  /// Empty when there's nothing to open.
  final String url;

  String? _string(String key) => _fields[key]?.toString();

  int? _int(String key) {
    final value = _fields[key];
    return value is num ? value.toInt() : null;
  }

  double? _double(String key) {
    final value = _fields[key];
    return value is num ? value.toDouble() : null;
  }

  bool get autoPlay => _fields['autoPlay'] != false;
  bool get isLive => _fields['isLive'] == true;

  /// A muted trailer or preview, not what the viewer sat down to watch.
  bool get isPreview => _fields['preview'] == true;

  /// `audio` or `video`.
  String? get mediaType => _string('mediaType');
  String? get container => _string('container');

  Map<String, String> get headers {
    final raw = _fields['headers'];
    return {
      if (raw is Map)
        for (final entry in raw.entries)
          if (entry.key != null && entry.value != null)
            '${entry.key}': '${entry.value}',
    };
  }

  /// Set for a recording that's still being written.
  int? get declaredDurationMs => _int('declaredDurationMs');

  /// A stream with no length that the server seeks, so a dropped connection
  /// has to open it again at the position.
  bool get reopenOnConnectionLoss =>
      _fields['reopenOnConnectionLoss'] == true;

  int? get sourceBitrate => _int('sourceBitrate');
  double? get normalizationGainDb => _double('normalizationGainDb');

  String? get videoCodec => _string('videoCodec');
  String? get videoRangeType => _string('videoRangeType');
  int? get videoDvProfile => _int('videoDvProfile');
  int? get videoDvBlCompatId => _int('videoDvBlCompatId');
  double? get videoFrameRate => _double('videoFrameRate');
  double? get videoRealFrameRate => _double('videoRealFrameRate');
  double? get videoAverageFrameRate => _double('videoAverageFrameRate');

  /// What the server's metadata says, or null when it doesn't.
  bool? get videoInterlaced {
    final value = _fields['videoInterlaced'];
    return value is bool ? value : null;
  }

  /// The size the picture is stored at.
  int? get videoWidth => _int('videoWidth');
  int? get videoHeight => _int('videoHeight');

  /// Only set when the pixels aren't square, as `16:9`.
  String? get videoAspectRatio => _string('videoAspectRatio');
  int? get videoRotation => _int('videoRotation');

  String? get audioCodec => _string('audioCodec');
  String? get audioProfile => _string('audioProfile');
  int? get audioChannels => _int('audioChannels');

  /// The chosen audio track by the container's own numbering.
  int? get audioStreamIndex => _int('audioStreamIndex');

  /// The chosen audio track counted among the audio tracks.
  int? get audioTrackOrdinal => _int('audioTrackOrdinal');
  String? get preferredAudioLanguage => _string('preferredAudioLanguage');
  String? get preferredTextLanguage => _string('preferredTextLanguage');

  /// Subtitle files beside the stream, as the maps the manager declared.
  List<dynamic> get externalSubtitles {
    final value = _fields['externalSubtitles'];
    return value is List ? value : const [];
  }

  String? get selectedExternalSubtitleUrl =>
      _string('selectedExternalSubtitleUrl');
  int? get subtitleDelaySessionId => _int('subtitleDelaySessionId');

  int? get secondarySubtitleTrackId => _int('secondarySubtitleTrackId');
  String? get secondarySubtitleUrl => _string('secondarySubtitleUrl');
  String? get secondarySubtitleCodec => _string('secondarySubtitleCodec');
  String? get secondarySubtitleLanguage => _string('secondarySubtitleLanguage');
  int? get secondarySubtitleDelayMs => _int('secondarySubtitleDelayMs');
  double get secondarySubtitleDelaySeconds =>
      (secondarySubtitleDelayMs ?? 0) / 1000;
  double? get secondarySubtitleOffset => _double('secondarySubtitleOffset');
  double? get secondarySubtitleFontSize => _double('secondarySubtitleFontSize');
  int? get secondarySubtitleTextColor => _int('secondarySubtitleTextColor');
}
