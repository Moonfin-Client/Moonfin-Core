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
    final resolution = await _resolverForClient(client).resolve(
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
    await _nativeAirPlay.loadAirPlay(
      url: streamUrl,
      title: item.name,
      positionTicks: nativeStartTicks,
      timelineOffsetTicks: timelineOffsetTicks,
    );

    await _native.showAirPlayRoutePicker();
    _serverPlayback = castNeedsSessionReports(client)
        ? CastServerPlayback(
            service: siloPluginFor(client).createPlaySessionService(),
            item: item,
            resolution: resolution,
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
    await _nativeAirPlay.seekAirPlay(positionTicks: positionTicks);
  }

  @override
  Future<void> stop(CastTargetKind kind) async {
    if (kind != CastTargetKind.airPlay) {
      throw UnsupportedError('Unsupported cast kind for AirPlayProvider.');
    }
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
