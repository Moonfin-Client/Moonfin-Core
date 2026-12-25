import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';
import 'package:playback_emby/playback_emby.dart';
import 'package:playback_jellyfin/playback_jellyfin.dart';
import 'package:playback_plex/playback_plex.dart';
import 'package:server_core/server_core.dart';

import '../../../l10n/current_app_localizations.dart';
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
import 'native_airplay_channel.dart';
import 'native_cast_channel.dart';
import 'receiver_device_profiles.dart';

class AirPlayProvider
    implements CastProvider, CastTransportControls, CastServerPlaybackSource {
  final NativeCastChannel _native;
  final NativeAirPlayChannel _nativeAirPlay;
  final MediaServerClientFactory _clientFactory;
  @visibleForTesting
  final MediaStreamResolver Function(MediaServerClient)? resolverBuilder;

  AirPlayProvider(
    this._native,
    this._nativeAirPlay,
    this._clientFactory, {
    @visibleForTesting this.resolverBuilder,
  });

  /// The last cast's Silo session, for the cast service to report.
  CastServerPlayback? _serverPlayback;

  /// The cast in the player, for a seek its stream can't do itself.
  _AirPlayCast? _cast;

  @override
  CastServerPlayback? takeServerPlayback() {
    final playback = _serverPlayback;
    _serverPlayback = null;
    return playback;
  }

  MediaStreamResolver _resolverForClient(MediaServerClient client) {
    final customBuilder = resolverBuilder;
    if (customBuilder != null) {
      return customBuilder(client);
    }
    return switch (client.serverType) {
      ServerType.jellyfin => JellyfinPlugin(client).createStreamResolver(),
      ServerType.emby => EmbyPlugin(client).createStreamResolver(),
      ServerType.plex => PlexMediaStreamResolver(client),
      // The Apple TV loads the stream itself.
      ServerType.silo => siloPluginFor(
        client,
        environment: () =>
            siloReceiverEnvironment('airplay', manufacturer: 'Apple'),
      ).createStreamResolver(),
    };
  }

  @override
  Set<CastTargetKind> get supportedKinds => {CastTargetKind.airPlay};

  @override
  Set<CastTargetKind> get controllableKinds => {CastTargetKind.airPlay};

  @override
  Future<List<CastTarget>> discoverTargets(AggregatedItem item) async {
    if (!PlatformDetection.isIOS) {
      return const [];
    }

    final isAvailable = await _native.isAirPlayRoutePickerAvailable();
    if (!isAvailable) {
      return const [];
    }

    final l10n = currentAppLocalizations();
    return [
      CastTarget(
        id: 'airplay-system-picker',
        kind: CastTargetKind.airPlay,
        title: l10n.castAirPlay,
        subtitle: l10n.openIosRoutePicker,
      ),
    ];
  }

  @override
  Future<void> playToTarget(CastTarget target, PlaybackSelection selection) async {
    final item = selection.item;
    final isAvailable = await _native.isAirPlayRoutePickerAvailable();
    if (!isAvailable) {
      throw StateError(currentAppLocalizations().airPlayRoutePickerUnavailable);
    }

    final client =
        _clientFactory.getClientIfExists(item.serverId) ?? GetIt.instance<MediaServerClient>();
    // An explicit track pick forces a transcode so the server applies it,
    // since AVPlayer is never told which embedded track to use.
    final hasTrackPick = selection.hasTrackPick;
    final startPositionTicks = selection.startPositionTicks;
    final isSilo = client.serverType == ServerType.silo;
    final resolver = _resolverForClient(client);
    final resolution = await resolver.resolve(
      item,
      deviceProfile: airPlayDeviceProfile(),
      audioStreamIndex: selection.audioStreamIndex,
      subtitleStreamIndex: selection.subtitleStreamIndex,
      // Silo is asked to start at the resume point, since a growing remux
      // can't be seeked past what it has made; AVPlayer seeks within
      // whatever Silo returns, from its timelineOffset. The other servers'
      // streams start at 0 and AVPlayer seeks across the whole timeline.
      startTimeTicks: isSilo ? startPositionTicks : null,
      mediaSourceId: selection.mediaSourceId,
      pinMediaSource: selection.pinMediaSource,
      enableDirectPlay: !hasTrackPick,
      enableDirectStream: !hasTrackPick,
    );

    var streamUrl = resolution.streamUrl;
    final token = client.accessToken;
    // Silo's resolver puts the token in the URLs that take one, and only on
    // its own origin. Appending it here would repeat it, or hand it to a
    // proxy node.
    if (!castNeedsSessionReports(client) &&
        token != null &&
        token.isNotEmpty &&
        !streamUrl.toLowerCase().contains('api_key=') &&
        !streamUrl.toLowerCase().contains('apikey=')) {
      final separator = streamUrl.contains('?') ? '&' : '?';
      streamUrl =
          '$streamUrl$separator${client.serverType.tokenQueryParam}=${Uri.encodeComponent(token)}';
    }

    streamUrl = streamUrl.replaceFirst('?&', '?');

    // Native AVPlayer seeks to the requested start within the stream once
    // ready, and adds timelineOffsetTicks when reporting media-timeline
    // positions (and subtracts it on seek). A stream Silo started at the
    // resume point can still begin a little before it (a remux cut at the
    // keyframe before), so the difference is sought too.
    final requestedTicks =
        startPositionTicks != null && startPositionTicks > 0
            ? startPositionTicks
            : 0;
    final timelineOffsetTicks = resolution.timelineOffset.inMicroseconds * 10;
    final nativeStartTicks = requestedTicks > timelineOffsetTicks
        ? requestedTicks - timelineOffsetTicks
        : 0;
    // Set first, so a seek still served for the last cast loads nothing over
    // this one; it's back if this one doesn't load.
    final previous = _cast;
    final cast = _cast = _AirPlayCast(resolver, selection, resolution);
    try {
      await _nativeAirPlay.loadAirPlay(
        url: streamUrl,
        title: item.name,
        positionTicks: nativeStartTicks,
        timelineOffsetTicks: timelineOffsetTicks,
      );
    } catch (_) {
      if (identical(_cast, cast)) _cast = previous;
      rethrow;
    }

    await _native.showAirPlayRoutePicker();
    _serverPlayback = castNeedsSessionReports(client)
        ? CastServerPlayback(
            service: siloPluginFor(client).createPlaySessionService(),
            item: item,
            resolution: resolution,
            currentResolution: () => cast.resolution,
            positionsOnMediaTimeline: true,
          )
        : null;
  }

  @override
  Future<void> play(CastTargetKind kind) async {
    if (kind != CastTargetKind.airPlay) {
      throw UnsupportedError('Unsupported cast kind for AirPlayProvider.');
    }
    await _nativeAirPlay.playAirPlay();
  }

  @override
  Future<void> pause(CastTargetKind kind) async {
    if (kind != CastTargetKind.airPlay) {
      throw UnsupportedError('Unsupported cast kind for AirPlayProvider.');
    }
    await _nativeAirPlay.pauseAirPlay();
  }

  @override
  Future<void> seek(CastTargetKind kind, {required int positionTicks}) async {
    if (kind != CastTargetKind.airPlay) {
      throw UnsupportedError('Unsupported cast kind for AirPlayProvider.');
    }
    final cast = _cast;
    if (cast != null && await _replanAt(cast, positionTicks)) return;
    await _nativeAirPlay.seekAirPlay(positionTicks: positionTicks);
  }

  /// The cast's stream replaced by one Silo starts at [positionTicks], for a
  /// point AVPlayer can't reach: before the stream starts, or anywhere in one
  /// Silo makes as it plays. False when it can. Seeks made while one is being
  /// served only move its target.
  Future<bool> _replanAt(_AirPlayCast cast, int positionTicks) async {
    if (cast.seekRunning) {
      cast.seekTarget = positionTicks;
      return true;
    }
    final before =
        positionTicks < cast.resolution.timelineOffset.inMicroseconds * 10;
    if (!cast.resolution.seeksThroughServer && !before) return false;
    final resolver = cast.resolver;
    if (resolver is! StreamReplanner) return false;
    final replanner = resolver as StreamReplanner;
    if (!replanner.canReplan(cast.resolution)) return false;
    cast
      ..seekTarget = positionTicks
      ..seekRunning = true;
    try {
      int? served;
      while (identical(_cast, cast) && cast.seekTarget != served) {
        final target = served = cast.seekTarget!;
        final selection = cast.selection;
        final StreamResolutionResult next;
        try {
          next = await replanner.replan(
            selection.item,
            cast.resolution,
            ReplanRequest(
              reason: ReplanReason.seek,
              position: Duration(microseconds: target ~/ 10),
              deviceProfile: airPlayDeviceProfile(),
              audioStreamIndex: selection.audioStreamIndex,
              subtitleStreamIndex: selection.subtitleStreamIndex,
              mediaSourceId: cast.resolution.mediaSourceId,
              enableDirectPlay: !selection.hasTrackPick,
              enableDirectStream: !selection.hasTrackPick,
            ),
          );
        } catch (_) {
          if (identical(_cast, cast) && cast.seekTarget != target) continue;
          rethrow;
        }
        // Set before anything else: the session's Stop goes to this stream.
        cast.resolution = next;
        // Stopped, or another cast started, while Silo answered.
        if (!identical(_cast, cast)) return true;
        final offsetTicks = next.timelineOffset.inMicroseconds * 10;
        await _nativeAirPlay.replaceAirPlayStream(
          url: next.streamUrl,
          positionTicks: target > offsetTicks ? target - offsetTicks : 0,
          timelineOffsetTicks: offsetTicks,
        );
      }
    } finally {
      cast.seekRunning = false;
    }
    return true;
  }

  @override
  Future<void> stop(CastTargetKind kind) async {
    if (kind != CastTargetKind.airPlay) {
      throw UnsupportedError('Unsupported cast kind for AirPlayProvider.');
    }
    _cast = null;
    await _nativeAirPlay.stopAirPlay();
  }

  @override
  Future<double?> getVolume(CastTargetKind kind) async {
    if (kind != CastTargetKind.airPlay) {
      throw UnsupportedError('Unsupported cast kind for AirPlayProvider.');
    }
    return null;
  }

  @override
  Future<void> setVolume(CastTargetKind kind, {required double volume}) async {
    if (kind != CastTargetKind.airPlay) {
      throw UnsupportedError('Unsupported cast kind for AirPlayProvider.');
    }
  }
}

class _AirPlayCast {
  _AirPlayCast(this.resolver, this.selection, this.resolution);

  final MediaStreamResolver resolver;
  final PlaybackSelection selection;

  /// The stream in the player, replaced by a seek Silo serves.
  StreamResolutionResult resolution;

  bool seekRunning = false;
  int? seekTarget;
}
