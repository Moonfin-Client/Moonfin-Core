import 'stream_resolution_result.dart';
import 'web_platform.dart';

abstract class MediaStreamResolver {
  static String extractItemId(dynamic mediaItem) {
    if (mediaItem is Map) return mediaItem['Id'] as String;
    return mediaItem.id as String;
  }

  /// Whether [mediaItem] is a live TV channel, read from the item's `Type`
  /// or from a wrapped item's `rawData`.
  static bool isLiveTvItem(dynamic mediaItem) {
    if (mediaItem == null) return false;
    try {
      final Map? map = mediaItem is Map
          ? mediaItem
          : (mediaItem as dynamic).rawData as Map?;
      final type = map?['Type']?.toString();
      return type == 'TvChannel' || type == 'LiveTvChannel';
    } catch (_) {
      return false;
    }
  }

  /// Whether [mediaItem] is a recording the server is still writing.
  static bool isRecordingInProgress(dynamic mediaItem) {
    final raw = _rawItem(mediaItem);
    return raw?['Type'] == 'Recording' && raw?['Status'] == 'InProgress';
  }

  /// How long a recording that's still being written will run, from [start]
  /// or when the recording began, to the end of its program.
  static Duration? recordingLength(dynamic mediaItem, {DateTime? start}) {
    final raw = _rawItem(mediaItem);
    DateTime? date(String key) {
      final value = DateTime.tryParse('${raw?[key]}');
      return value != null && value.year > 1 ? value : null;
    }

    final end = date('EndDate');
    final from = start ?? date('DateCreated') ?? date('StartDate');
    if (end == null || from == null || !end.isAfter(from)) return null;
    return end.difference(from);
  }

  /// Where the server had [mediaItem] resuming from when it was fetched, or
  /// null when the item carries no user data.
  static Duration? savedResumePosition(dynamic mediaItem) {
    final userData = _rawItem(mediaItem)?['UserData'];
    final ticks = userData is Map ? userData['PlaybackPositionTicks'] : null;
    return ticks is num ? Duration(microseconds: ticks.toInt() ~/ 10) : null;
  }

  /// Whether servers take a stop at [position] as [mediaItem] played to its
  /// end and drop the resume point. An audiobook keeps its own for longer.
  static bool isPlayedToEnd(dynamic mediaItem, Duration position) {
    final raw = _rawItem(mediaItem);
    final ticks = raw?['RunTimeTicks'];
    if (ticks is! num || ticks <= 0) return false;
    final runtime = Duration(microseconds: ticks.toInt() ~/ 10);
    return position >=
        (raw?['Type'] == 'AudioBook'
            ? runtime - const Duration(minutes: 5)
            : runtime * 0.9);
  }

  static Map? _rawItem(dynamic mediaItem) {
    if (mediaItem is Map) return mediaItem;
    try {
      return mediaItem.rawData as Map?;
    } catch (_) {
      return null;
    }
  }

  /// Emby's live HLS only works with MPEG-TS segments. With fragmented MP4 the
  /// playlist lists every segment with a zero duration and no init section,
  /// and an AAC channel fails outright because ffmpeg copies the ADTS stream
  /// into fMP4 without a bitstream filter. The Apple profiles lead with fMP4
  /// and the server takes the first entry it can satisfy, so a channel gets the
  /// MPEG-TS entries moved ahead of it. Jellyfin handles fMP4 live playlists
  /// fine, so only Emby needs this.
  static Map<String, dynamic>? preferMpegTsHlsForLive(
    Map<String, dynamic>? deviceProfile, {
    required bool isLiveChannel,
  }) {
    if (deviceProfile == null || !isLiveChannel) return deviceProfile;
    final profiles = deviceProfile['TranscodingProfiles'];
    if (profiles is! List) return deviceProfile;

    bool isMpegTsVideoHls(dynamic entry) =>
        _isVideoHls(entry) &&
        entry['Container']?.toString().toLowerCase() == 'ts';

    final firstVideoHls = profiles.indexWhere(_isVideoHls);
    if (firstVideoHls == -1 || isMpegTsVideoHls(profiles[firstVideoHls])) {
      return deviceProfile;
    }
    final mpegTsEntries = profiles.where(isMpegTsVideoHls).toList();
    if (mpegTsEntries.isEmpty) return deviceProfile;
    final others = profiles.where((e) => !isMpegTsVideoHls(e)).toList();
    return <String, dynamic>{
      ...deviceProfile,
      'TranscodingProfiles': [
        ...others.take(firstVideoHls),
        ...mpegTsEntries,
        ...others.skip(firstVideoHls),
      ],
    };
  }

  /// Jellyfin and Emby cut 6 s segments for a stream copy when the user agent
  /// looks like AVPlayer, and hold live.m3u8 until three of them exist. Behind
  /// a tuner that reads at native frame rate that wait runs past AVPlayer's
  /// 20 s playlist timeout. Asking for two 3 s segments gets the playlist back
  /// well before that. A value the profile already sets is kept.
  static Map<String, dynamic>? shortenLiveHlsStartup(
    Map<String, dynamic>? deviceProfile, {
    required bool isLiveChannel,
  }) {
    if (deviceProfile == null || !isLiveChannel) return deviceProfile;
    final profiles = deviceProfile['TranscodingProfiles'];
    if (profiles is! List || !profiles.any(_isVideoHls)) return deviceProfile;
    return <String, dynamic>{
      ...deviceProfile,
      'TranscodingProfiles': [
        for (final entry in profiles)
          if (_isVideoHls(entry))
            <String, dynamic>{
              'SegmentLength': 3,
              'MinSegments': 2,
              ...Map<String, dynamic>.from(entry as Map),
            }
          else
            entry,
      ],
    };
  }

  static bool isHlsUrl(String url) =>
      Uri.tryParse(url)?.path.toLowerCase().endsWith('.m3u8') == true;

  static bool _isVideoHls(dynamic entry) =>
      entry is Map &&
      entry['Type']?.toString() == 'Video' &&
      entry['Protocol']?.toString().toLowerCase() == 'hls';

  static String? resolveStaticMediaSourceId(
    dynamic mediaItem,
    String? mediaSourceId,
  ) {
    if (mediaSourceId == null || mediaSourceId.isEmpty) return mediaSourceId;
    final sources = _staticMediaSources(mediaItem);
    if (sources == null || sources.isEmpty) return mediaSourceId;
    final staticIds = sources.map(_mediaSourceId).toSet();
    if (staticIds.contains(mediaSourceId)) return mediaSourceId;
    // A live session id maps back to the static source that opened it.
    for (final source in sources) {
      if (source is Map && source['LiveStreamId']?.toString() == mediaSourceId) {
        return _mediaSourceId(source);
      }
    }
    // With one version the id can only be a stale session id, so remap it.
    // With several versions the id is the caller's explicit pick, and servers
    // whose ids drift from the cached item, like remux, still resolve it, so
    // collapsing to the first version here would discard the selection.
    if (staticIds.length == 1) return staticIds.first;
    return mediaSourceId;
  }

  /// The ids of the item's cached static media sources, empty when the item
  /// carries none. Lets callers tell a verified id from one that only passed
  /// through [resolveStaticMediaSourceId] for the server to resolve.
  static Set<String> staticMediaSourceIds(dynamic mediaItem) {
    final sources = _staticMediaSources(mediaItem);
    if (sources == null || sources.isEmpty) return const <String>{};
    return sources.map(_mediaSourceId).toSet();
  }

  /// Whether a PlaybackInfo pinned to [mediaSourceId] that failed may retry
  /// with no id and take the server's own pick. An id the item does not list
  /// is stale. A single version item gets the same title back either way,
  /// which matters when the server swaps the source, like the live stream of
  /// a recording that is still being written. Several versions keep the
  /// caller's explicit pick.
  static bool canRetryWithoutMediaSourceId(
    dynamic mediaItem,
    String? mediaSourceId,
  ) {
    if (mediaSourceId == null || mediaSourceId.isEmpty) return false;
    final staticIds = staticMediaSourceIds(mediaItem);
    return staticIds.isNotEmpty &&
        (staticIds.length == 1 || !staticIds.contains(mediaSourceId));
  }

  /// Whether [mediaSourceId] names the item's only cached source and that
  /// source lists no media streams.
  ///
  /// An Emby channel item, like one from a plugin's virtual library, caches a
  /// bare placeholder source. PlaybackInfo probes the real file and returns it
  /// under a different id, while asking for the placeholder by id gets back
  /// only the placeholder, which the server can do nothing with but transcode,
  /// and that transcode fails. With a single version there is no pick to keep,
  /// so the id is better left off for the server to answer with its default.
  /// A live TV channel's source has no streams until it's tuned, and an item
  /// that lists its own streams was probed, so both keep their id.
  static bool isStreamlessStaticSource(
    dynamic mediaItem,
    String? mediaSourceId,
  ) {
    if (mediaSourceId == null ||
        mediaSourceId.isEmpty ||
        isLiveTvItem(mediaItem) ||
        (_itemMediaStreams(mediaItem)?.isNotEmpty ?? false)) {
      return false;
    }
    final sources = _staticMediaSources(mediaItem);
    if (sources == null || sources.length != 1) return false;
    final source = sources.first;
    if (_mediaSourceId(source) != mediaSourceId) return false;
    try {
      final streams = source is Map
          ? source['MediaStreams'] as List<dynamic>?
          : source.mediaStreams as List<dynamic>?;
      return streams == null || streams.isEmpty;
    } catch (_) {
      return false;
    }
  }

  static List<dynamic>? _staticMediaSources(dynamic mediaItem) {
    if (mediaItem is Map) return mediaItem['MediaSources'] as List<dynamic>?;
    try {
      return mediaItem.mediaSources as List<dynamic>?;
    } catch (_) {
      return null;
    }
  }

  static List<dynamic>? _itemMediaStreams(dynamic mediaItem) {
    if (mediaItem is Map) return mediaItem['MediaStreams'] as List<dynamic>?;
    try {
      return mediaItem.mediaStreams as List<dynamic>?;
    } catch (_) {
      return null;
    }
  }

  static String _mediaSourceId(dynamic source) {
    if (source is Map) return (source['Id'] ?? source['id']).toString();
    return source.id.toString();
  }

  /// Whether a managed live stream (Live TV) should be played directly from its
  /// source `path` instead of the server's HLS transcode session.
  ///
  /// Live sources are reported by the server as transcode-only, so without this
  /// they always transcode. The source `path` is a direct/remux feed: either the
  /// upstream URL, or the server's own remuxed stream (e.g. Jellyfin's
  /// `/LiveTv/LiveStreamFiles/.../stream.ts`). Playing it directly avoids the
  /// re-encoding HLS pipeline (the manager's error -> re-resolve-with-transcode
  /// fallback covers codecs the player can't handle). Excluded on web
  /// (cross-origin direct play is blocked there).
  static bool isLiveSourceDirectPlayEligible({
    required bool enableDirectPlay,
    required bool isManagedLiveStream,
    required String? path,
  }) {
    if (!enableDirectPlay || isWebPlatform || !isManagedLiveStream) return false;
    return path != null &&
        (path.startsWith('http://') || path.startsWith('https://'));
  }

  /// Whether a remote HTTP source `path` (typically a `.strm` file, which the
  /// server reports as `Protocol: Http` + `IsRemote: true` with the URL from the
  /// file as its `Path`) can be fetched by this client instead of streaming
  /// through the server.
  ///
  /// A `.strm` URL is written from the server's point of view, so it often names
  /// a host only the server can reach: loopback, or a LAN address. Handing that
  /// to the player from a device outside that network gives a black screen. The
  /// server can always reach it, so the safe answer is to fall through to
  /// `/Videos/{id}/stream` and let the server pull the source.
  ///
  /// Loopback is never usable. A private/LAN host is only usable when we reached
  /// the server itself over a private address, which means we're on that network.
  /// Public hosts stay direct so genuine internet sources aren't proxied for no
  /// reason. Excluded on web (cross-origin direct play is blocked there) and
  /// whenever direct play is off, so a forced transcode isn't handed a raw URL.
  static bool isRemoteDirectPlayEligible({
    required bool enableDirectPlay,
    required bool isRemote,
    required bool isManagedLiveStream,
    required bool supportsDirectPlay,
    required String? protocol,
    required String? path,
    required String serverBaseUrl,
  }) {
    if (!enableDirectPlay || isWebPlatform) return false;
    if (!isRemote || !supportsDirectPlay || isManagedLiveStream) return false;
    if (protocol?.toLowerCase() != 'http') return false;
    if (path == null ||
        !(path.startsWith('http://') || path.startsWith('https://'))) {
      return false;
    }

    final host = Uri.tryParse(path)?.host.toLowerCase() ?? '';
    if (host.isEmpty || _isLoopbackHost(host)) return false;
    if (!_isPrivateHost(host)) return true;

    final serverHost = Uri.tryParse(serverBaseUrl)?.host.toLowerCase() ?? '';
    return _isPrivateHost(serverHost);
  }

  static final RegExp _privateIpv6 = RegExp(r'^(f[cd]|fe[89ab])');

  static bool _isLoopbackHost(String host) =>
      host == 'localhost' || host == '::1' || host.startsWith('127.');

  /// Hosts that only resolve inside the server's own network: RFC1918 and
  /// link-local ranges, unique-local and link-local IPv6, mDNS names, and bare
  /// single-label hostnames.
  static bool _isPrivateHost(String host) {
    if (_isLoopbackHost(host)) return true;
    if (host.contains(':')) return _privateIpv6.hasMatch(host);
    if (host.startsWith('10.') ||
        host.startsWith('192.168.') ||
        host.startsWith('169.254.')) {
      return true;
    }
    if (host.startsWith('172.')) {
      final parts = host.split('.');
      final secondOctet = parts.length > 1 ? int.tryParse(parts[1]) : null;
      if (secondOctet != null && secondOctet >= 16 && secondOctet <= 31) {
        return true;
      }
    }
    if (host.endsWith('.local')) return true;
    return !host.contains('.');
  }

  /// Re-authorities a server-owned Live TV path onto the connected server base.
  ///
  /// Emby/Jellyfin can return the server's own remux endpoint
  /// (`/LiveTv/LiveStreamFiles/{id}/stream.ts`) as an ABSOLUTE URL built with
  /// the server's internal bind address — loopback or a container-private host
  /// (e.g. `http://127.0.0.1:8096/LiveTv/LiveStreamFiles/…`) — when it sits
  /// behind a reverse proxy that doesn't set a published server URL. That host
  /// is unreachable from a remote client, so the direct-play/-stream branch must
  /// not use it verbatim. This swaps the scheme+host+port to [baseUrl] while
  /// preserving the path and query. Genuine remote upstream URLs (not a server
  /// LiveStreamFiles endpoint and not a loopback host) are returned unchanged.
  static String rebaseLiveServerPath(String path, String baseUrl) {
    final uri = Uri.tryParse(path);
    if (uri == null || !uri.hasAuthority) return path;

    final host = uri.host.toLowerCase();
    final isLoopback =
        host == 'localhost' || host == '::1' || host.startsWith('127.');
    final isServerRemux = uri.path.contains('/LiveTv/LiveStreamFiles/');
    if (!isLoopback && !isServerRemux) return path;

    final base = baseUrl.endsWith('/')
        ? baseUrl.substring(0, baseUrl.length - 1)
        : baseUrl;
    return uri.hasQuery ? '$base${uri.path}?${uri.query}' : '$base${uri.path}';
  }

  static String applyStreamIndices(String url, int? audioStreamIndex, int? subtitleStreamIndex) {
    try {
      final uri = Uri.parse(url);
      final params = Map<String, String>.from(uri.queryParameters);

      // Emby & Jellyfin streaming URLs use PascalCase stream indices. Emby's
      // query-parameter binding is case-INSENSITIVE, so emitting BOTH
      // `AudioStreamIndex` and `audioStreamIndex` makes the server merge the two
      // values into "1,1", which fails integer parsing -> HTTP 500 on the
      // manifest ("Failed to open" / source error, especially when resuming an
      // audio-transcoded stream). Emit a single canonical key and strip every
      // other casing (exact-key remove would miss e.g. server-echoed variants).
      if (audioStreamIndex != null) {
        params.removeWhere((key, _) => key.toLowerCase() == 'audiostreamindex');
        params['AudioStreamIndex'] = '$audioStreamIndex';
      }

      if (subtitleStreamIndex != null &&
          (subtitleStreamIndex >= 0 || subtitleStreamIndex == -1)) {
        params.removeWhere(
          (key, _) => key.toLowerCase() == 'subtitlestreamindex',
        );
        if (subtitleStreamIndex >= 0) {
          params['SubtitleStreamIndex'] = '$subtitleStreamIndex';
        }
      }

      return uri.replace(queryParameters: params).toString();
    } catch (_) {
      return url;
    }
  }

  /// The subtitle index to put in a stream's URL.
  ///
  /// A server that converts the video and hands the picked subtitle out as a
  /// file leaves the index off the URL, so the player draws the sub itself.
  /// Adding it back makes the server burn it in, and Emby first pulls it out
  /// of the whole file, which keeps the stream from starting.
  static int? subtitleIndexForUrl(
    StreamPlayMethod playMethod,
    List<Map<String, dynamic>> mediaStreams,
    int? subtitleStreamIndex,
  ) {
    final separateFile = playMethod == StreamPlayMethod.transcode &&
        mediaStreams.any(
          (s) =>
              s['Type'] == 'Subtitle' &&
              s['Index'] == subtitleStreamIndex &&
              s['DeliveryMethod']?.toString().toLowerCase() == 'external',
        );
    return separateFile ? null : subtitleStreamIndex;
  }

  static const _pgsCodecs = {'pgs', 'pgssub', 'hdmv_pgs_subtitle'};

  static const _subtitleFileExtensions = {'srt', 'vtt'};

  static bool isPgsCodec(String? codec) =>
      _pgsCodecs.contains(codec?.toLowerCase());

  static bool isEmbeddedPgsSubtitle(Map<String, dynamic> stream) =>
      stream['Type'] == 'Subtitle' &&
      stream['IsExternal'] != true &&
      isPgsCodec(stream['Codec'] as String?);

  static List<ExternalSubtitle> extractExternalSubtitles(
    List<Map<String, dynamic>> mediaStreams,
    String baseUrl,
  ) {
    final subs = <ExternalSubtitle>[];
    for (final stream in mediaStreams) {
      if (stream['Type'] != 'Subtitle') continue;
      final deliveryUrl = stream['DeliveryUrl'] as String?;
      if (deliveryUrl == null || deliveryUrl.isEmpty) continue;
      // The server has to extract all of an embedded PGS track before it
      // sends the file, which can take minutes.
      if (isEmbeddedPgsSubtitle(stream)) continue;
      final isExternal = stream['IsExternal'] == true;
      final supportsExternal = stream['SupportsExternalStream'] == true;
      if (!isExternal && !supportsExternal) continue;
      // The server converts a track it can't send as is, such as MP4 timed
      // text, so the file's extension names the format the player gets.
      final extension =
          Uri.tryParse(deliveryUrl)?.path.split('.').last.toLowerCase();
      subs.add(ExternalSubtitle(
        deliveryUrl: '$baseUrl$deliveryUrl',
        title: stream['DisplayTitle'] as String? ??
            stream['Title'] as String?,
        language: stream['Language'] as String?,
        codec: _subtitleFileExtensions.contains(extension)
            ? extension!
            : (stream['Codec'] as String?) ?? 'srt',
        isDefault: stream['IsDefault'] as bool? ?? false,
        isForced: stream['IsForced'] as bool? ?? false,
        streamIndex: stream['Index'] as int?,
      ));
    }
    return subs;
  }

  /// Embedded SRT and WebVTT tracks the server can also hand out as a file,
  /// for the secondary subtitle overlay, which fetches its track itself. Kept
  /// apart from [extractExternalSubtitles] so the primary subtitle paths keep
  /// treating these tracks as embedded.
  static List<ExternalSubtitle> extractEmbeddedTextSubtitles(
    List<Map<String, dynamic>> mediaStreams,
    String baseUrl, {
    required String itemId,
    required String mediaSourceId,
  }) {
    if (itemId.isEmpty || mediaSourceId.isEmpty) return const [];
    final base = Uri.parse(baseUrl.endsWith('/') ? baseUrl : '$baseUrl/');
    final subs = <ExternalSubtitle>[];
    for (final stream in mediaStreams) {
      if (stream['Type'] != 'Subtitle') continue;
      final deliveryUrl = (stream['DeliveryUrl'] as String?)?.trim();
      if (deliveryUrl != null && deliveryUrl.isNotEmpty) continue;
      if (stream['SupportsExternalStream'] != true) continue;
      final index = stream['Index'];
      if (index is! int) continue;
      final codec = (stream['Codec'] as String?)?.trim().toLowerCase();
      final extension = switch (codec) {
        'srt' || 'subrip' => 'srt',
        'vtt' || 'webvtt' => 'vtt',
        _ => null,
      };
      if (extension == null) continue;
      subs.add(ExternalSubtitle(
        deliveryUrl: base
            .resolve(
              'Videos/${Uri.encodeComponent(itemId)}/'
              '${Uri.encodeComponent(mediaSourceId)}/Subtitles/$index/0/'
              'Stream.$extension',
            )
            .toString(),
        title: stream['DisplayTitle'] as String? ??
            stream['Title'] as String?,
        language: stream['Language'] as String?,
        codec: codec!,
        isDefault: stream['IsDefault'] as bool? ?? false,
        isForced: stream['IsForced'] as bool? ?? false,
        streamIndex: index,
      ));
    }
    return subs;
  }

  static String detectMediaType(
    List<Map<String, dynamic>> mediaStreams, {
    String fallbackUrl = '',
  }) {
    var hasVideo = false;
    var hasAudio = false;

    for (final stream in mediaStreams) {
      final type = stream['Type']?.toString().toUpperCase();
      if (type == 'VIDEO') {
        hasVideo = true;
      } else if (type == 'AUDIO') {
        hasAudio = true;
      }
      if (hasVideo && hasAudio) {
        break;
      }
    }

    if (hasVideo) {
      return 'video';
    }
    if (hasAudio) {
      return 'audio';
    }

    final uri = Uri.tryParse(fallbackUrl);
    final path = uri?.path.toLowerCase() ?? fallbackUrl.toLowerCase();
    const audioExtensions = <String>{
      '.mp3',
      '.flac',
      '.aac',
      '.m4a',
      '.ogg',
      '.opus',
      '.wav',
      '.alac',
      '.ape',
      '.wma',
    };
    for (final ext in audioExtensions) {
      if (path.endsWith(ext)) {
        return 'audio';
      }
    }

    return 'video';
  }

  static double? extractNormalizationGainDb(
    List<Map<String, dynamic>> mediaStreams,
  ) {
    for (final stream in mediaStreams) {
      if ((stream['Type']?.toString().toUpperCase() ?? '') != 'AUDIO') {
        continue;
      }

      for (final key in const <String>[
        'NormalizationGain',
        'normalizationGain',
        'ReplayGain',
        'replayGain',
        'TrackGain',
        'trackGain',
      ]) {
        final parsed = _parseGain(stream[key]);
        if (parsed != null) {
          return parsed;
        }
      }
    }
    return null;
  }

  /// The leveling gain [mediaItem] carries itself, which is where Jellyfin
  /// puts it.
  static double? itemNormalizationGainDb(dynamic mediaItem) =>
      _parseGain(_rawItem(mediaItem)?['NormalizationGain']);

  static double? _parseGain(dynamic value) {
    if (value is num) {
      return value.toDouble();
    }
    if (value is String) {
      final normalized = value.trim().replaceAll(
        RegExp(r'\s*dB\s*$', caseSensitive: false),
        '',
      );
      return double.tryParse(normalized);
    }
    return null;
  }

  /// [pinMediaSource] asks the server to play [mediaSourceId] itself, not
  /// another version of the item it plans better (the viewer picked it).
  /// Servers that always play the source named ignore it.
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
  });
}
