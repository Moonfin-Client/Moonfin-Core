import 'dart:async';

import 'package:flutter/foundation.dart';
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

  GoogleCastProvider(
    this._native,
    this._clientFactory, {
    @visibleForTesting this.resolverBuilder,
    @visibleForTesting this.sessionService,
  });

  final MediaStreamResolver Function(MediaServerClient)? resolverBuilder;
  final PlayerService Function(MediaServerClient)? sessionService;

  PlayerService _sessionServiceFor(MediaServerClient client) =>
      sessionService?.call(client) ??
      siloPluginFor(client).createPlaySessionService();

  /// The last cast's Silo session, for the cast service to report.
  CastServerPlayback? _serverPlayback;

  /// The cast on the receiver, for a seek its stream can't do itself.
  _GoogleCast? _cast;

  StreamSubscription<Map<String, dynamic>>? _events;

  /// Follows the receiver: whether it's paused (from the app, the TV's
  /// remote or anywhere else), and a session that ended, after which a seek
  /// still being served must not load anything.
  void _followReceiver() {
    _events ??= _native.googleCastEventStream().listen(
      (event) {
        if (event['kind'] != 'googleCast') return;
        final state = event['state'];
        final cast = _cast;
        if (cast == null) return;
        if (state == 'disconnected') {
          cast.loaded();
          _cast = null;
          return;
        }
        if (state == 'playing' || state == 'buffering') {
          cast.paused = false;
        } else if (state == 'paused') {
          cast.paused = true;
        }
        if (state == 'playing' || state == 'paused') {
          _followTvRemote(cast, paused: state == 'paused');
        }
        // A new stream goes idle or buffers before it plays; the old one's
        // last status, sent as the load goes out, doesn't.
        if (state == 'idle' || state == 'buffering') {
          cast.newStreamSeen = true;
        } else if (cast.newStreamSeen) {
          cast.loaded();
        }
      },
      onError: (Object e) => castDiag('cast events failed', error: e),
    );
  }

  /// Pause or Play pressed on the TV while the server prepares a seek holds
  /// for the stream that seek loads. Only a change counts: the receiver
  /// repeats its state, which may be older than the app's last press.
  void _followTvRemote(_GoogleCast cast, {required bool paused}) {
    if (paused == cast.receiverPaused) return;
    cast.receiverPaused = paused;
    if (!cast.seekRunning || cast.loading != null) return;
    // Play or Pause pressed in the app since, which this one is older than.
    if (paused ? cast.playWanted : cast.pauseSent) return;
    cast.pauseWanted = paused;
  }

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
    final customBuilder = resolverBuilder;
    if (customBuilder != null) return customBuilder(client);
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

  /// The stream for [selection], and whether the server was free to send
  /// the file as it is.
  Future<(StreamResolutionResult, bool)> _resolveForItem(
    MediaStreamResolver resolver,
    MediaServerClient client,
    PlaybackSelection selection,
  ) async {
    final item = selection.item;
    // An explicit track pick forces a transcode so the server applies it,
    // since the receiver has no track selection of its own.
    final hasExplicitIndices = selection.hasTrackPick;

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
      return (resolution, !hasExplicitIndices);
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
      return (retry, true);
    }
  }

  /// Where [ticks] on the item is in [resolution]'s stream: a stream the
  /// server started at the resume point counts from there.
  static int _inStream(int ticks, StreamResolutionResult resolution) {
    final inStream = ticks - resolution.timelineOffset.inMicroseconds * 10;
    return inStream > 0 ? inStream : 0;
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
    _followReceiver();
    // A seek still served for the cast before mustn't load its item over
    // this one; it's back if this cast fails.
    final previous = _cast;
    _cast = null;
    void restorePrevious() => _cast ??= previous;
    final client =
        _clientFactory.getClientIfExists(item.serverId) ?? GetIt.instance<MediaServerClient>();
    final resolver = _resolverForClient(client);
    final StreamResolutionResult resolution;
    final bool directAllowed;
    try {
      (resolution, directAllowed) = await _resolveForItem(
        resolver,
        client,
        selection,
      );
    } catch (_) {
      restorePrevious();
      rethrow;
    }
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
      final StreamResolutionResult entryResolution;
      try {
        entryResolution = entry.id == item.id
            ? resolution
            : (await _resolveForItem(
                resolver,
                client,
                PlaybackSelection.serverDefaults(
                  item: entry,
                  startPositionTicks: null,
                ),
              )).$1;
      } catch (_) {
        // Queues are cast only where there's no session to stop (not Silo).
        restorePrevious();
        rethrow;
      }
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
      'queue=${queuePayload.length}, ${resolution.playMethod.name}',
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
        startPositionTicks: _receiverStartTick(selection, resolution),
      );
    } catch (e) {
      castDiag('native cast load failed', error: e);
      restorePrevious();
      // The Silo session the resolve opened would otherwise wait out its
      // timeout.
      if (castNeedsSessionReports(client)) {
        unawaited(
          _sessionServiceFor(client)
              .onPlaybackStop(item, resolution, Duration.zero)
              .catchError((Object _) {}),
        );
      }
      rethrow;
    }
    final cast = _GoogleCast(
      target: target,
      client: client,
      resolver: resolver,
      selection: selection,
      resolution: resolution,
      directAllowed: directAllowed,
    );
    _cast = cast;
    _serverPlayback = castNeedsSessionReports(client)
        ? CastServerPlayback(
            service: _sessionServiceFor(client),
            item: item,
            resolution: resolution,
            // A server seek replaces the stream in the same session.
            currentResolution: () => cast.resolution,
            replacing: () => cast.seekRunning || cast.loading != null,
          )
        : null;
  }

  static int? _receiverStartTick(
    PlaybackSelection selection,
    StreamResolutionResult resolution,
  ) {
    final start = selection.startPositionTicks;
    if (start == null) return null;
    final inStream = _inStream(start, resolution);
    return inStream > 0 ? inStream : null;
  }

  /// The cast's stream replaced by one Silo starts at [positionTicks], for a
  /// stream the receiver can't seek in (a remux Silo makes as it plays).
  /// False when it can. Seeks made while one is being served only move its
  /// target; the latest is served next. A paused cast stays paused.
  Future<bool> _replanAt(_GoogleCast cast, int positionTicks) async {
    if (cast.seekRunning) {
      cast.seekTarget = positionTicks;
      return true;
    }
    // A stream the receiver can seek is seeked there, unless the point is
    // before the stream starts.
    final before =
        positionTicks < cast.resolution.timelineOffset.inMicroseconds * 10;
    if (!cast.resolution.seeksThroughServer && !before) return false;
    final resolver = cast.resolver;
    if (resolver is! StreamReplanner) return false;
    final replanner = resolver as StreamReplanner;
    if (!replanner.canReplan(cast.resolution)) return false;
    cast
      ..seekTarget = positionTicks
      ..seekRunning = true
      ..pauseWanted = cast.paused
      ..pauseSent = false
      ..playWanted = false;
    // The session has moved on to a stream the receiver didn't get.
    var stranded = false;
    try {
      int? served;
      while (identical(_cast, cast) && cast.seekTarget != served) {
        final target = cast.seekTarget!;
        try {
          final selection = cast.selection;
          final next = await replanner.replan(
            selection.item,
            cast.resolution,
            ReplanRequest(
              reason: ReplanReason.seek,
              position: Duration(microseconds: target ~/ 10),
              deviceProfile: chromecastDeviceProfile(
                maxBitrateMbps: _maxBitrateMbps,
              ),
              audioStreamIndex: selection.audioStreamIndex,
              subtitleStreamIndex: selection.subtitleStreamIndex,
              mediaSourceId: cast.resolution.mediaSourceId,
              enableDirectPlay: cast.directAllowed,
              enableDirectStream: cast.directAllowed,
            ),
          );
          served = target;
          // Stopped, ended, or another cast started, while Silo answered.
          if (!identical(_cast, cast)) {
            // Its Stop goes to the session's stream now.
            cast.resolution = next;
            return true;
          }
          castDiag('server seek to $target: ${next.playMethod.name}');
          final inStream = _inStream(target, next);
          // A paused cast loads the new stream paused.
          final autoplay = !cast.pauseWanted;
          // Until the new stream plays, its idle is the load. Set first: its
          // statuses can come in before the load call returns.
          cast.loadingNewStream();
          try {
            await _native.startGoogleCastSession(
              targetId: cast.target.id,
              streamUrl: next.streamUrl,
              contentType: _contentTypeFor(next),
              title: selection.item.name,
              subtitle: selection.item.overview,
              posterUrl: _posterUrlFor(cast.client, selection.item),
              startPositionTicks: inStream > 0 ? inStream : null,
              autoplay: autoplay,
            );
          } catch (_) {
            cast.loaded();
            cast.resolution = next;
            stranded = true;
            rethrow;
          }
          // The receiver has the new stream; its positions count from where
          // that one starts.
          cast.resolution = next;
          stranded = false;
          cast.playWanted = false;
          // Paused or played while the new stream loaded, or while the
          // command that corrects it was on its way.
          // A newer seek queued meanwhile loads with the latest choice.
          var playing = autoplay;
          while (identical(_cast, cast) &&
              cast.seekTarget == served &&
              cast.pauseWanted == playing) {
            playing = !playing;
            try {
              playing
                  ? await _native.playGoogleCast()
                  : await _native.pauseGoogleCast();
              // The latest choice, which may be newer than this command.
              cast.paused = cast.pauseWanted;
            } catch (e) {
              castDiag('play/pause after server seek failed', error: e);
              break;
            }
          }
          cast.playWanted = false;
        } catch (_) {
          // A newer seek is queued: serve it rather than drop it with this
          // one's error.
          if (identical(_cast, cast) && cast.seekTarget != target) continue;
          // Nothing plays what the server sends now.
          if (stranded && identical(_cast, cast)) {
            _cast = null;
            try {
              await _native.stopGoogleCastSession();
            } catch (_) {}
          }
          // The old stream is still on the receiver, so a Play pressed
          // meanwhile goes to it.
          if (cast.playWanted && identical(_cast, cast)) {
            cast.playWanted = false;
            try {
              await _native.playGoogleCast();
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
    if (kind != CastTargetKind.googleCast) {
      throw UnsupportedError('Unsupported cast kind for GoogleCastProvider.');
    }
    final cast = _cast;
    if (cast != null && cast.seekRunning) {
      cast
        ..pauseWanted = true
        ..pauseSent = true
        ..playWanted = false;
    }
    // Set first, for a seek made while the Pause is on its way; the
    // receiver's statuses correct it.
    cast?.paused = true;
    await _native.pauseGoogleCast();
  }

  @override
  Future<void> play(CastTargetKind kind) async {
    if (kind != CastTargetKind.googleCast) {
      throw UnsupportedError('Unsupported cast kind for GoogleCastProvider.');
    }
    final cast = _cast;
    // A seek being served starts its stream playing.
    if (cast != null && cast.seekRunning) {
      cast
        ..pauseWanted = false
        ..pauseSent = false
        ..playWanted = true
        ..paused = false;
      return;
    }
    cast?.paused = false;
    await _native.playGoogleCast();
  }

  @override
  Future<void> seek(CastTargetKind kind, {required int positionTicks}) async {
    if (kind != CastTargetKind.googleCast) {
      throw UnsupportedError('Unsupported cast kind for GoogleCastProvider.');
    }
    // [positionTicks] is on the item's timeline.
    final cast = _cast;
    if (cast == null) {
      await _native.seekGoogleCast(positionTicks: positionTicks);
      return;
    }
    if (await _replanAt(cast, positionTicks)) return;
    await _native.seekGoogleCast(
      positionTicks: _inStream(positionTicks, cast.resolution),
    );
  }

  @override
  Future<void> stop(CastTargetKind kind) async {
    if (kind != CastTargetKind.googleCast) {
      throw UnsupportedError('Unsupported cast kind for GoogleCastProvider.');
    }
    _cast = null;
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

/// A cast on the receiver: what it was asked to play and the stream it plays.
class _GoogleCast {
  _GoogleCast({
    required this.target,
    required this.client,
    required this.resolver,
    required this.selection,
    required this.resolution,
    required this.directAllowed,
  });

  final CastTarget target;
  final MediaServerClient client;
  final MediaStreamResolver resolver;
  final PlaybackSelection selection;
  StreamResolutionResult resolution;

  /// Whether the server may send the file as it is (no track pick, or the
  /// open retry).
  final bool directAllowed;

  /// Paused, as the receiver last said or the app last asked.
  bool paused = false;

  /// Paused, as the receiver itself last said.
  bool receiverPaused = false;

  bool seekRunning = false;
  int? seekTarget;

  /// Set while the receiver loads a stream a seek replaced, so its idle
  /// isn't taken as the cast ending; lapses if the stream never plays.
  Timer? loading;
  bool newStreamSeen = false;

  void loadingNewStream() {
    loading?.cancel();
    newStreamSeen = false;
    loading = Timer(const Duration(seconds: 30), loaded);
  }

  void loaded() {
    loading?.cancel();
    loading = null;
  }
  bool pauseWanted = false;
  bool playWanted = false;

  /// Pause pressed in the app during the seek being served.
  bool pauseSent = false;
}
