import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';
import 'package:playback_core/playback_core.dart';
import 'package:playback_emby/playback_emby.dart';
import 'package:playback_jellyfin/playback_jellyfin.dart';
import 'package:playback_plex/playback_plex.dart';
import 'package:server_core/server_core.dart';

import '../../../preference/user_preferences.dart';
import '../../../util/platform_detection.dart';
import '../../../playback/silo_playback_environment.dart';
import '../../../playback/silo_plugin_for.dart';
import '../../models/aggregated_item.dart';
import '../media_server_client_factory.dart';
import 'cast_provider.dart';
import 'cast_session_reporter.dart';
import 'cast_target.dart';
import 'playback_selection.dart';
import 'cast_transport_controls.dart';
import 'native_cast_channel.dart';
import 'receiver_device_profiles.dart';

class GoogleCastProvider
    implements CastProvider, CastTransportControls, CastServerPlaybackSource {
  final NativeCastChannel _native;
  final MediaServerClientFactory _clientFactory;

  static final Logger _logger = Logger();

  GoogleCastProvider(this._native, this._clientFactory);

  /// The last cast's Silo session, for the cast service to report.
  CastServerPlayback? _serverPlayback;

  @override
  CastServerPlayback? takeServerPlayback() {
    final playback = _serverPlayback;
    _serverPlayback = null;
    return playback;
  }

  // The receiver pulls the stream itself, so the ceiling that matters is the
  // one the user set for their own network, the same value the local players
  // read. Unset leaves the profile on its own default.
  int? get _maxBitrateMbps {
    if (!GetIt.instance.isRegistered<UserPreferences>()) return null;
    return int.tryParse(
      GetIt.instance<UserPreferences>().get(UserPreferences.maxBitrate),
    );
  }

  MediaStreamResolver _resolverForClient(MediaServerClient client) {
    return switch (client.serverType) {
      ServerType.jellyfin => JellyfinPlugin(client).createStreamResolver(),
      ServerType.emby => EmbyPlugin(client).createStreamResolver(),
      ServerType.plex => PlexMediaStreamResolver(client),
      // The receiver loads the stream itself.
      ServerType.silo => siloPluginFor(
        client,
        environment: () =>
            siloReceiverEnvironment('chromecast', manufacturer: 'Google'),
      ).createStreamResolver(),
    };
  }

  Future<StreamResolutionResult> _resolveForItem(
    MediaServerClient client,
    PlaybackSelection selection,
  ) async {
    final item = selection.item;
    // An explicit track pick forces a transcode so the server applies it,
    // since the receiver has no track selection of its own.
    final hasExplicitIndices = selection.hasTrackPick;
    final resolver = _resolverForClient(client);

    Future<StreamResolutionResult> attempt({required bool open}) =>
        resolver.resolve(
          item,
          deviceProfile: chromecastDeviceProfile(
            maxBitrateMbps: _maxBitrateMbps,
          ),
          mediaSourceId: selection.mediaSourceId,
          pinMediaSource: selection.pinMediaSource,
          audioStreamIndex: selection.audioStreamIndex,
          subtitleStreamIndex: selection.subtitleStreamIndex,
          // Silo may answer with a remux that grows from where it starts and
          // can't be seeked past what it has made, so it starts at the resume
          // point. The other servers' streams are seeked on the receiver.
          startTimeTicks: client.serverType == ServerType.silo
              ? selection.startPositionTicks
              : null,
          enableDirectPlay: open || !hasExplicitIndices,
          enableDirectStream: open || !hasExplicitIndices,
        );

    try {
      final resolution = await attempt(open: false);
      castDiag(
        'resolved ${item.id}: ${resolution.playMethod.name}, '
        'container=${resolution.container ?? '?'}, '
        'explicitTracks=$hasExplicitIndices',
      );
      return resolution;
    } catch (e) {
      // A pick is worth less than the cast itself. Whatever refused the
      // constrained request gets one open retry, where the server is free to
      // offer anything, before the failure reaches the user.
      if (!hasExplicitIndices) {
        castDiag('resolve failed for ${item.id}', error: e);
        rethrow;
      }
      castDiag(
        'constrained resolve failed for ${item.id}, retrying open',
        error: e,
      );
      final retry = await attempt(open: true);
      castDiag(
        'open retry for ${item.id}: ${retry.playMethod.name}, '
        'container=${retry.container ?? '?'}',
      );
      return retry;
    }
  }

  /// Where the receiver starts in [resolution]'s stream: a stream the server
  /// started at the resume point is already there.
  static int? _receiverStartTicks(
    PlaybackSelection selection,
    StreamResolutionResult resolution,
  ) {
    final start = selection.startPositionTicks;
    if (start == null) return null;
    final inStream = start - resolution.timelineOffset.inMicroseconds * 10;
    return inStream > 0 ? inStream : null;
  }

  // The receiver picks its player from the MIME type, since the stream URL
  // carries no file extension to go on.
  String _contentTypeFor(StreamResolutionResult resolution) {
    if (resolution.streamUrl.contains('.mpd')) return 'application/dash+xml';
    if (resolution.playMethod == StreamPlayMethod.transcode ||
        resolution.streamUrl.contains('.m3u8')) {
      return 'application/x-mpegURL';
    }
    final container =
        resolution.container?.split(',').first.trim().toLowerCase();
    return container == 'webm' ? 'video/webm' : 'video/mp4';
  }

  String? _posterUrlFor(MediaServerClient client, AggregatedItem item) {
    final tag = item.primaryImageTag;
    if (tag == null || tag.isEmpty) return null;
    return client.imageApi.getPrimaryImageUrl(item.id, maxWidth: 800, tag: tag);
  }

  @override
  Set<CastTargetKind> get supportedKinds => {CastTargetKind.googleCast};

  @override
  Set<CastTargetKind> get controllableKinds => {CastTargetKind.googleCast};

  @override
  Future<List<CastTarget>> discoverTargets(AggregatedItem item) async {
    if (!PlatformDetection.isAndroid && !PlatformDetection.isIOS) {
      return const [];
    }

    try {
      return await _native.discoverGoogleCastTargets();
    } catch (e, st) {
      _logger.w('Google Cast discovery failed', error: e, stackTrace: st);
      return const [];
    }
  }

  @override
  Future<void> playToTarget(CastTarget target, PlaybackSelection selection) async {
    final item = selection.item;
    final client =
        _clientFactory.getClientIfExists(item.serverId) ?? GetIt.instance<MediaServerClient>();
    final resolution = await _resolveForItem(client, selection);
    final streamUrl = resolution.streamUrl;
    // Every queued item is resolved up front, and on Silo each resolve opens
    // a session that ends after 45 s without reports, so only the item itself
    // is cast there.
    final queueItems = selection.queueItems;
    final effectiveQueueItems =
        (queueItems == null ||
            queueItems.isEmpty ||
            castNeedsSessionReports(client))
        ? <AggregatedItem>[item]
        : queueItems;
    final queuePayload = <Map<String, dynamic>>[];
    for (final entry in effectiveQueueItems) {
      final entryResolution = entry.id == item.id
          ? resolution
          : await _resolveForItem(
              client,
              PlaybackSelection.serverDefaults(
                item: entry,
                startPositionTicks: null,
              ),
            );
      final posterUrl = _posterUrlFor(client, entry);
      queuePayload.add(
        <String, dynamic>{
          'streamUrl': entryResolution.streamUrl,
          'contentType': _contentTypeFor(entryResolution),
          'title': entry.name,
          if (entry.overview?.isNotEmpty == true) 'subtitle': entry.overview,
          'posterUrl': ?posterUrl,
        },
      );
    }

    final contentType = _contentTypeFor(resolution);
    castDiag(
      'loading on ${target.id}: $contentType, '
      'queue=${queuePayload.length}, url=$streamUrl',
    );
    try {
      await _native.startGoogleCastSession(
        targetId: target.id,
        streamUrl: streamUrl,
        contentType: contentType,
        title: item.name,
        subtitle: item.overview,
        posterUrl: _posterUrlFor(client, item),
        queueItems: queuePayload.length > 1 ? queuePayload : null,
        startPositionTicks: _receiverStartTicks(selection, resolution),
      );
    } catch (e) {
      castDiag('native cast load failed', error: e);
      rethrow;
    }
    _serverPlayback = castNeedsSessionReports(client)
        ? CastServerPlayback(
            service: siloPluginFor(client).createPlaySessionService(),
            item: item,
            resolution: resolution,
          )
        : null;
  }

  @override
  Future<void> pause(CastTargetKind kind) async {
    if (kind != CastTargetKind.googleCast) {
      throw UnsupportedError('Unsupported cast kind for GoogleCastProvider.');
    }
    await _native.pauseGoogleCast();
  }

  @override
  Future<void> play(CastTargetKind kind) async {
    if (kind != CastTargetKind.googleCast) {
      throw UnsupportedError('Unsupported cast kind for GoogleCastProvider.');
    }
    await _native.playGoogleCast();
  }

  @override
  Future<void> seek(CastTargetKind kind, {required int positionTicks}) async {
    if (kind != CastTargetKind.googleCast) {
      throw UnsupportedError('Unsupported cast kind for GoogleCastProvider.');
    }
    await _native.seekGoogleCast(positionTicks: positionTicks);
  }

  @override
  Future<void> stop(CastTargetKind kind) async {
    if (kind != CastTargetKind.googleCast) {
      throw UnsupportedError('Unsupported cast kind for GoogleCastProvider.');
    }
    await _native.stopGoogleCastSession();
  }

  @override
  Future<double?> getVolume(CastTargetKind kind) async {
    if (kind != CastTargetKind.googleCast) {
      throw UnsupportedError('Unsupported cast kind for GoogleCastProvider.');
    }
    return _native.getGoogleCastVolume();
  }

  @override
  Future<void> setVolume(CastTargetKind kind, {required double volume}) async {
    if (kind != CastTargetKind.googleCast) {
      throw UnsupportedError('Unsupported cast kind for GoogleCastProvider.');
    }
    await _native.setGoogleCastVolume(volume: volume);
  }
}
