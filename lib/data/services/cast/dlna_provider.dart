import 'dart:async';

import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';
import 'package:playback_core/playback_core.dart';
import 'package:playback_emby/playback_emby.dart';
import 'package:playback_jellyfin/playback_jellyfin.dart';
import 'package:playback_plex/playback_plex.dart';
import 'package:playback_audiobookshelf/playback_audiobookshelf.dart';
import 'package:server_core/server_core.dart';

import '../../../util/platform_detection.dart';
import '../../../playback/silo_playback_environment.dart';
import '../../../ui/navigation/destinations.dart';
import '../../../playback/silo_plugin_for.dart';
import '../../models/aggregated_item.dart';
import '../media_server_client_factory.dart';
import 'cast_provider.dart';
import 'cast_session_reporter.dart';
import 'cast_target.dart';
import 'cast_transport_controls.dart';
import 'native_dlna_channel.dart';
import 'receiver_device_profiles.dart';

/// The MIME type a DLNA renderer is told the stream has. Some renderers (LG)
/// refuse a URI whose metadata names none, and the server's extension-less
/// stream paths leave nothing else to go by.
String dlnaMimeType(StreamResolutionResult resolution) {
  final audio = resolution.mediaType.toLowerCase() == 'audio';
  final path = Uri.tryParse(resolution.streamUrl)?.path.toLowerCase() ?? '';
  // ffprobe names an MP4 'mov,mp4,m4a,3gp,3g2,mj2', so MP4 wins a list.
  final containers = (resolution.container ?? '').toLowerCase().split(',');
  final container = containers.contains('mp4') ? 'mp4' : containers.first;
  if (path.endsWith('.m3u8') || container == 'hls' || container == 'm3u8') {
    return 'application/vnd.apple.mpegurl';
  }
  // Jellyfin and Emby report the source's container for a conversion too.
  // The DLNA profile converts audio to MP3, and video to one MPEG-TS stream
  // whose path ends in .ts.
  if (audio && resolution.playMethod == StreamPlayMethod.transcode) {
    return 'audio/mpeg';
  }
  if (!audio && path.endsWith('.ts')) return 'video/mp2t';
  return switch (container) {
    'mkv' || 'matroska' => audio ? 'audio/x-matroska' : 'video/x-matroska',
    'mp4' || 'm4v' => audio ? 'audio/mp4' : 'video/mp4',
    'mov' => 'video/quicktime',
    'ts' || 'mpegts' || 'm2ts' => 'video/mp2t',
    'webm' => audio ? 'audio/webm' : 'video/webm',
    'avi' => 'video/x-msvideo',
    'mp3' => 'audio/mpeg',
    'aac' => 'audio/aac',
    'm4a' || 'm4b' => 'audio/mp4',
    'flac' => 'audio/flac',
    'wav' => 'audio/wav',
    'ogg' || 'oga' => 'audio/ogg',
    _ => audio ? 'audio/*' : 'video/*',
  };
}

/// The DLNA fourth field of the res protocolInfo. A file the server sends as
/// it is takes byte-range seeks, and without that flag some renderers (LG)
/// accept a Seek and stay where they are. A remux, transcode or HLS playlist
/// is produced as it plays and has no bytes to seek in, so it claims nothing.
String dlnaFeatures(StreamResolutionResult resolution) {
  if (resolution.playMethod != StreamPlayMethod.directPlay ||
      dlnaMimeType(resolution) == 'application/vnd.apple.mpegurl') {
    return '*';
  }
  return 'DLNA.ORG_OP=01;DLNA.ORG_CI=0;DLNA.ORG_FLAGS=01500000000000000000000000000000';
}

/// Whether the cast needs the server to apply the track pick. A DLNA TV
/// playing the file plays the audio track the file flags as default (or its
/// first) and no subtitle, so only another audio track or a subtitle has to
/// be converted in. The server's DefaultAudioStreamIndex follows the user's
/// language preference, not the file, so it doesn't count. When the version
/// or its tracks are unknown, the server applies the pick. The cast sheet
/// passes the default audio track too, and treating that as a pick converted
/// every cast, which Emby and Jellyfin then send as HLS that some TVs (LG)
/// never start.
bool dlnaNeedsServerTrackPick(
  AggregatedItem item, {
  String? mediaSourceId,
  int? audioStreamIndex,
  int? subtitleStreamIndex,
}) {
  if (subtitleStreamIndex != null && subtitleStreamIndex >= 0) return true;
  if (audioStreamIndex == null) return false;
  final sources = item.mediaSources;
  final source = mediaSourceId == null
      ? (sources.length == 1 ? sources.single : null)
      : sources.where((s) => s['Id'] == mediaSourceId).firstOrNull;
  if (source == null) return true;
  final fileDefault = _defaultAudioIndex(_toStreams(source['MediaStreams']));
  return fileDefault == null || audioStreamIndex != fileDefault;
}

List<Map<String, dynamic>> _toStreams(Object? value) => value is List
    ? value.whereType<Map>().map((m) => m.cast<String, dynamic>()).toList()
    : const [];

int? _defaultAudioIndex(List<Map<String, dynamic>> streams) {
  final audio = streams.where((s) => s['Type'] == 'Audio');
  final chosen =
      audio.where((s) => s['IsDefault'] == true).firstOrNull ??
      audio.firstOrNull;
  return (chosen?['Index'] as num?)?.toInt();
}

/// [resolution] as the renderer sees it. A Jellyfin or Emby conversion is
/// produced as it plays, so the renderer can't seek in it: it starts where
/// it was asked ([startTicks]), and a seek asks the server for a new one, as
/// Silo's remuxes say of themselves. Emby leaves the start out of the
/// conversion URL it answers, so it is added there. Anything else is returned
/// as it is, and so is a Live TV feed ([liveTv]).
StreamResolutionResult dlnaServerTimeline(
  ServerType serverType,
  StreamResolutionResult resolution,
  int? startTicks, {
  bool liveTv = false,
}) {
  if (serverType != ServerType.jellyfin && serverType != ServerType.emby) {
    return resolution;
  }
  if (resolution.playMethod == StreamPlayMethod.directPlay) return resolution;
  // A live TV feed has no timeline to start a conversion in.
  if (liveTv ||
      resolution.liveStreamId != null ||
      resolution.streamUrl.toLowerCase().contains('/livetv/')) {
    return resolution;
  }
  final r = resolution;
  final start = startTicks ?? 0;
  final hasStart =
      Uri.tryParse(r.streamUrl)?.queryParameters.keys
          .any((k) => k.toLowerCase() == 'starttimeticks') ??
      false;
  final streamUrl = start > 0 && !hasStart
      ? '${r.streamUrl}${r.streamUrl.contains('?') ? '&' : '?'}StartTimeTicks=$start'
      : r.streamUrl;
  return StreamResolutionResult(
    streamUrl: streamUrl,
    mediaSourceId: r.mediaSourceId,
    liveStreamId: r.liveStreamId,
    playSessionId: r.playSessionId,
    requestHeaders: r.requestHeaders,
    playMethod: r.playMethod,
    container: r.container,
    videoRangeType: r.videoRangeType,
    mediaType: r.mediaType,
    normalizationGainDb: r.normalizationGainDb,
    externalSubtitles: r.externalSubtitles,
    embeddedTextSubtitles: r.embeddedTextSubtitles,
    mediaStreams: r.mediaStreams,
    selectedAudioStreamIndex: r.selectedAudioStreamIndex,
    selectedSubtitleStreamIndex: r.selectedSubtitleStreamIndex,
    transcodingReasons: r.transcodingReasons,
    hybridAudioUrl: r.hybridAudioUrl,
    serverOfferedDirectPlay: r.serverOfferedDirectPlay,
    directPlayRequested: r.directPlayRequested,
    sourceBitrate: r.sourceBitrate,
    isLocalMedia: r.isLocalMedia,
    timelineOffset: Duration(microseconds: start ~/ 10),
    seeksThroughServer: true,
    reopenAfterPause: r.reopenAfterPause,
  );
}

class DlnaProvider
    implements CastProvider, CastTransportControls, CastServerPlaybackSource {
  final NativeDlnaChannel _native;
  final MediaServerClientFactory _clientFactory;

  static final Logger _logger = Logger();

  DlnaProvider(this._native, this._clientFactory);

  /// The last cast's Silo session, for the cast service to report.
  CastServerPlayback? _serverPlayback;

  /// The cast on the renderer, for a seek its stream can't do itself.
  _DlnaCast? _cast;

  /// Bumped by each cast request and by Stop, so a request that one of them
  /// overtook while it waited leaves the renderer and the controls alone.
  int _castGeneration = 0;

  @override
  CastServerPlayback? takeServerPlayback() {
    final playback = _serverPlayback;
    _serverPlayback = null;
    return playback;
  }

  MediaStreamResolver _resolverForClient(MediaServerClient client) {
    return switch (client.serverType) {
      ServerType.jellyfin => JellyfinPlugin(client).createStreamResolver(),
      ServerType.emby => EmbyPlugin(client).createStreamResolver(),
      ServerType.plex => PlexMediaStreamResolver(client),
      // The renderer loads the stream itself.
      ServerType.silo => siloPluginFor(
        client,
        environment: () => siloReceiverEnvironment('dlna'),
      ).createStreamResolver(),
      ServerType.audiobookshelf => AbsMediaStreamResolver(client),
    };
  }

  @override
  Set<CastTargetKind> get supportedKinds => {CastTargetKind.dlna};

  @override
  Set<CastTargetKind> get controllableKinds => {CastTargetKind.dlna};

  @override
  Future<List<CastTarget>> discoverTargets(AggregatedItem item) async {
    if (!PlatformDetection.isAndroid && !PlatformDetection.isIOS) {
      return const [];
    }

    try {
      return await _native.discoverDlnaTargets();
    } catch (e, st) {
      _logger.w('DLNA discovery failed', error: e, stackTrace: st);
      return const [];
    }
  }

  @override
  Future<void> playToTarget(
    CastTarget target, {
    required AggregatedItem item,
    List<AggregatedItem>? queueItems,
    int? startPositionTicks,
    String? mediaSourceId,
    bool pinMediaSource = false,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
  }) async {
    final client =
        _clientFactory.getClientIfExists(item.serverId) ??
        GetIt.instance<MediaServerClient>();
    final hasExplicitIndices = dlnaNeedsServerTrackPick(
      item,
      mediaSourceId: mediaSourceId,
      audioStreamIndex: audioStreamIndex,
      subtitleStreamIndex: subtitleStreamIndex,
    );
    // A seek still served for the cast before stops sending its stream; the
    // cast is back if this one can't start.
    final previous = _cast;
    _cast = null;
    final generation = ++_castGeneration;
    // The cast before is back when this one can't start, unless Stop or a
    // newer cast came in meanwhile.
    void restorePrevious() {
      if (generation != _castGeneration) return;
      _cast = previous != null && !previous.stopped ? previous : null;
    }

    final resolver = _resolverForClient(client);
    final serverType = client.serverType;
    final StreamResolutionResult resolution;
    try {
      resolution = dlnaServerTimeline(
        serverType,
        await resolver.resolve(
          item,
          deviceProfile: dlnaDeviceProfile(),
          audioStreamIndex: audioStreamIndex,
          subtitleStreamIndex: subtitleStreamIndex,
          // Silo starts a remux there, and Jellyfin and Emby a conversion; a
          // file sent as it is is seeked on the renderer once it plays.
          startTimeTicks: serverType == ServerType.plex
              ? null
              : startPositionTicks,
          mediaSourceId: mediaSourceId,
          pinMediaSource: pinMediaSource,
          enableDirectPlay: !hasExplicitIndices,
          enableDirectStream: !hasExplicitIndices,
        ),
        startPositionTicks,
        liveTv:
            MediaStreamResolver.isLiveTvItem(item) ||
            Destinations.isLiveTvProgramType(item.type),
      );
    } catch (_) {
      restorePrevious();
      rethrow;
    }
    if (generation != _castGeneration) {
      _discard(client, item, resolution);
      throw const DlnaCastSuperseded(
        'DLNA cast was stopped or replaced before it started',
      );
    }
    _cast = _DlnaCast(
      target: target,
      item: item,
      resolver: resolver,
      serverType: serverType,
      resolution: resolution,
      audioStreamIndex: audioStreamIndex,
      subtitleStreamIndex: subtitleStreamIndex,
      mediaSourceId: mediaSourceId,
      pinMediaSource: pinMediaSource,
      directAllowed: !hasExplicitIndices,
    );
    final cast = _cast!;

    try {
      await _send(
        target,
        item,
        resolution,
        startPositionTicks: resolution.seeksThroughServer
            ? null
            : startPositionTicks,
      );
    } catch (_) {
      // The controls and the session reports still describe the cast before.
      if (identical(_cast, cast)) {
        _cast = null;
        restorePrevious();
      }
      _discard(client, item, cast.resolution);
      rethrow;
    }
    if (cast.stopped) {
      // A stop that crossed the send: the renderer may have started it.
      if (_cast == null) {
        try {
          await _native.stopDlna();
        } catch (_) {}
      }
      _discard(client, item, cast.resolution);
      throw const DlnaCastSuperseded('DLNA cast was stopped before it started');
    }
    // A newer cast took over while this one was sent; its reports stand.
    if (!identical(_cast, cast)) {
      _discard(client, item, cast.resolution);
      throw const DlnaCastSuperseded(
        'DLNA cast was replaced before it started',
      );
    }
    _serverPlayback = castNeedsSessionReports(client)
        ? CastServerPlayback(
            service: siloPluginFor(client).createPlaySessionService(),
            item: item,
            resolution: resolution,
            currentResolution: () => cast.resolution,
            replacing: () => cast.seekRunning,
            positionsOnMediaTimeline: true,
          )
        : null;
  }

  /// Closes the server session of a cast that never got to play, so it
  /// isn't left open until it times out. It ends at zero, which Silo takes
  /// as no progress, so the saved resume point stays as it was.
  void _discard(
    MediaServerClient client,
    AggregatedItem item,
    StreamResolutionResult resolution,
  ) {
    if (!castNeedsSessionReports(client)) return;
    unawaited(
      siloPluginFor(client)
          .createPlaySessionService()
          .onPlaybackStop(item, resolution, Duration.zero)
          .catchError((Object _) {}),
    );
  }

  /// Hands [resolution]'s stream to [target], told its MIME type, flags and
  /// the runtime it covers (from where it starts to the end).
  Future<void> _send(
    CastTarget target,
    AggregatedItem item,
    StreamResolutionResult resolution, {
    int? startPositionTicks,
  }) {
    final offset = resolution.timelineOffset.inMicroseconds * 10;
    final runtime = item.runTimeTicks;
    return _native.playToDlnaDevice(
      targetId: target.id,
      streamUrl: resolution.streamUrl,
      title: item.name,
      mimeType: dlnaMimeType(resolution),
      dlnaFeatures: dlnaFeatures(resolution),
      startPositionTicks: startPositionTicks,
      durationTicks: runtime != null && runtime > offset
          ? runtime - offset
          : null,
      positionOffsetTicks: offset,
    );
  }

  /// The cast's stream replaced by one Silo starts at [positionTicks], for
  /// a stream the renderer can't seek in. False when it can. Seeks made while
  /// one is being served only move its target; the latest is served next.
  Future<bool> _replanAt(int positionTicks, {bool keepPaused = false}) async {
    final cast = _cast;
    if (cast == null) return false;
    if (cast.seekRunning) {
      cast.seekTarget = positionTicks;
      return true;
    }
    if (!cast.resolution.seeksThroughServer) return false;
    final resolver = cast.resolver;
    // Silo replans its session; Jellyfin and Emby are asked for a new
    // conversion that starts there.
    final replanner = resolver is StreamReplanner
        ? resolver as StreamReplanner
        : null;
    if (replanner != null && !replanner.canReplan(cast.resolution)) {
      return false;
    }
    cast
      ..seekTarget = positionTicks
      ..seekRunning = true
      ..pauseWanted = keepPaused
      ..playWanted = false;
    try {
      int? served;
      while (identical(_cast, cast) && cast.seekTarget != served) {
        final target = cast.seekTarget!;
        try {
          final next = replanner != null
              ? await replanner.replan(
                  cast.item,
                  cast.resolution,
                  ReplanRequest(
                    reason: ReplanReason.seek,
                    position: Duration(microseconds: target ~/ 10),
                    deviceProfile: dlnaDeviceProfile(),
                    audioStreamIndex: cast.audioStreamIndex,
                    subtitleStreamIndex: cast.subtitleStreamIndex,
                    mediaSourceId: cast.mediaSourceId,
                    enableDirectPlay: cast.directAllowed,
                    enableDirectStream: cast.directAllowed,
                  ),
                )
              : dlnaServerTimeline(
                  cast.serverType,
                  await resolver.resolve(
                    cast.item,
                    deviceProfile: dlnaDeviceProfile(),
                    audioStreamIndex: cast.audioStreamIndex,
                    subtitleStreamIndex: cast.subtitleStreamIndex,
                    startTimeTicks: target,
                    mediaSourceId: cast.mediaSourceId,
                    pinMediaSource: cast.pinMediaSource,
                    enableDirectPlay: cast.directAllowed,
                    enableDirectStream: cast.directAllowed,
                  ),
                  target,
                );
          // Silo's session plays the new stream from here, whatever the
          // renderer does with it.
          cast.resolution = next;
          served = target;
          // Stopped, or another cast started, while Silo answered.
          if (!identical(_cast, cast)) return true;
          await _send(
            cast.target,
            cast.item,
            next,
            // A stream that doesn't start there is seeked on the renderer.
            startPositionTicks: next.seeksThroughServer ? null : target,
          );
          // The new stream starts out playing, which covers any Play pressed
          // before now.
          cast.playWanted = false;
          // A stop that crossed the send: the renderer may have started it.
          // Unless another cast has the renderer now.
          if (cast.stopped) {
            if (_cast == null) {
              try {
                await _native.stopDlna();
              } catch (_) {}
            }
          } else if (cast.pauseWanted && identical(_cast, cast)) {
            // Paused before or during the seek, so the new stream is paused
            // too.
            try {
              await _native.pauseDlna();
            } catch (_) {}
            // Play pressed while that Pause was on its way.
            if (cast.playWanted && identical(_cast, cast)) {
              cast.playWanted = false;
              try {
                await _native.playDlna();
              } catch (_) {}
            }
          }
        } catch (_) {
          // A newer seek is queued: serve it rather than drop it with this
          // one's error.
          if (identical(_cast, cast) && cast.seekTarget != target) continue;
          // The old stream is still on the renderer, so a Play pressed
          // meanwhile goes to it.
          if (cast.playWanted && identical(_cast, cast)) {
            cast.playWanted = false;
            try {
              await _native.playDlna();
            } catch (_) {}
          }
          rethrow;
        }
      }
    } finally {
      cast.seekRunning = false;
    }
    return true;
  }

  @override
  Future<void> pause(CastTargetKind kind) async {
    if (kind != CastTargetKind.dlna) {
      throw UnsupportedError('Unsupported cast kind for DlnaProvider.');
    }
    final cast = _cast;
    if (cast != null && cast.seekRunning) {
      cast
        ..pauseWanted = true
        ..playWanted = false;
    }
    await _native.pauseDlna();
  }

  @override
  Future<void> play(CastTargetKind kind) async {
    if (kind != CastTargetKind.dlna) {
      throw UnsupportedError('Unsupported cast kind for DlnaProvider.');
    }
    // A seek being served starts its stream playing.
    if (_cast?.seekRunning ?? false) {
      _cast!
        ..pauseWanted = false
        ..playWanted = true;
      return;
    }
    // The server has dropped a stream paused this long (by the phone or the
    // TV's remote): start a new one at the position instead.
    final idle = _cast?.resolution.reopenAfterPause;
    final pausedSince = _native.pausedSince;
    if (idle != null &&
        pausedSince != null &&
        DateTime.now().difference(pausedSince) >= idle &&
        await _replanAt(_native.lastPositionTicks)) {
      return;
    }
    await _native.playDlna();
  }

  @override
  Future<void> seek(CastTargetKind kind, {required int positionTicks}) async {
    if (kind != CastTargetKind.dlna) {
      throw UnsupportedError('Unsupported cast kind for DlnaProvider.');
    }
    // A paused cast stays paused on the stream that starts there.
    if (await _replanAt(
      positionTicks,
      keepPaused: _native.pausedSince != null,
    )) {
      return;
    }
    await _native.seekDlna(positionTicks: positionTicks);
  }

  @override
  Future<void> stop(CastTargetKind kind) async {
    if (kind != CastTargetKind.dlna) {
      throw UnsupportedError('Unsupported cast kind for DlnaProvider.');
    }
    // Cleared first, so a seek Silo is still answering doesn't recast, and a
    // cast still being resolved doesn't start.
    _cast?.stopped = true;
    _cast = null;
    _castGeneration++;
    await _native.stopDlna();
  }

  @override
  Future<double?> getVolume(CastTargetKind kind) async {
    if (kind != CastTargetKind.dlna) {
      throw UnsupportedError('Unsupported cast kind for DlnaProvider.');
    }
    return _native.getDlnaVolume();
  }

  @override
  Future<void> setVolume(CastTargetKind kind, {required double volume}) async {
    if (kind != CastTargetKind.dlna) {
      throw UnsupportedError('Unsupported cast kind for DlnaProvider.');
    }
    await _native.setDlnaVolume(volume: volume);
  }
}

/// A cast on a DLNA renderer: what [DlnaProvider] needs to ask the server for
/// the same stream starting elsewhere.
class _DlnaCast {
  _DlnaCast({
    required this.target,
    required this.item,
    required this.resolver,
    required this.serverType,
    required this.resolution,
    required this.audioStreamIndex,
    required this.subtitleStreamIndex,
    required this.mediaSourceId,
    required this.pinMediaSource,
    required this.directAllowed,
  });

  final CastTarget target;
  final AggregatedItem item;
  final MediaStreamResolver resolver;
  final ServerType serverType;

  /// The stream on the renderer, replaced by a seek Silo serves.
  StreamResolutionResult resolution;

  /// The position the latest seek asked for, and whether one is being
  /// served.
  int? seekTarget;
  bool seekRunning = false;

  /// Whether the streams a seek serves end up paused, because the cast was
  /// paused when the seek began or the viewer paused since. Only Play
  /// clears it, so a queued seek stays paused too.
  bool pauseWanted = false;

  /// Whether the viewer pressed Play during a seek, and no new stream has
  /// started playing since.
  bool playWanted = false;

  /// Whether the viewer stopped this cast.
  bool stopped = false;
  final int? audioStreamIndex;
  final int? subtitleStreamIndex;
  final String? mediaSourceId;
  final bool pinMediaSource;
  final bool directAllowed;
}
