import 'package:flutter/foundation.dart';
import 'package:playback_core/playback_core.dart';
import 'package:playback_emby/playback_emby.dart';
import 'package:playback_jellyfin/playback_jellyfin.dart';
import 'package:playback_plex/playback_plex.dart';
import 'package:playback_silo/playback_silo.dart';
import 'package:server_core/server_core.dart';

import 'silo_playback_environment.dart';
import 'silo_plugin_for.dart';

/// The resolver that asks [client]'s server for a stream, and the service that
/// tells the server how it plays.
({MediaStreamResolver resolver, PlayerService service}) serverPlaybackFor(
  MediaServerClient client, {
  SiloPlaybackEnvironment Function() siloEnvironment = siloPlaybackEnvironment,
}) {
  switch (client.serverType) {
    case ServerType.jellyfin:
      final plugin = JellyfinPlugin(client);
      return (
        resolver: plugin.createStreamResolver(),
        service: plugin.createPlaySessionService(),
      );
    case ServerType.emby:
      final plugin = EmbyPlugin(client);
      return (
        resolver: plugin.createStreamResolver(),
        service: plugin.createPlaySessionService(),
      );
    case ServerType.plex:
      return (
        resolver: PlexMediaStreamResolver(client),
        service: PlexPlaySessionService(client),
      );
    case ServerType.silo:
      final plugin = siloPluginFor(client, environment: siloEnvironment);
      return (
        resolver: plugin.createStreamResolver(),
        service: plugin.createPlaySessionService(),
      );
  }
}

/// H.264 and AAC no wider than 720p, which every player and browser takes.
const _cardProfile = <String, dynamic>{
  'DirectPlayProfiles': [
    {
      'Type': 'Video',
      'Container': 'mp4',
      'VideoCodec': 'h264',
      'AudioCodec': 'aac',
    },
  ],
  'TranscodingProfiles': [
    {
      'Type': 'Video',
      'Container': 'ts',
      'Protocol': 'hls',
      'VideoCodec': 'h264',
      'AudioCodec': 'aac',
    },
  ],
  'CodecProfiles': [
    {
      'Type': 'Video',
      'Codec': 'h264',
      'Conditions': [
        {
          'Condition': 'LessThanEqual',
          'Property': 'Width',
          'Value': '1280',
        },
        {
          'Condition': 'LessThanEqual',
          'Property': 'VideoBitDepth',
          'Value': '8',
        },
      ],
    },
  ],
  'PlexBurnSubtitles': false,
};

/// A small stream for a card. The player opens it at `start`, and `release`
/// lets the server drop it.
typedef CardStream = ({
  String url,
  Map<String, String> headers,
  Duration start,
  Future<void> Function() release,
});

/// A stream of [item] from [position] on, for a card whose server hands out its
/// own addresses.
Future<CardStream> openCardStream(
  MediaServerClient client,
  Object item, {
  Duration position = Duration.zero,
}) async {
  final (:resolver, :service) = serverPlaybackFor(
    client,
    // AVPlayer never starts on a file that's still being made.
    siloEnvironment: () => const SiloPlaybackEnvironment(
      traits: SiloPlayerTraits(
        playsProgressive: false,
        sendsRequestHeaders: !kIsWeb,
      ),
    ),
  );
  final stream = await resolver.resolve(
    item,
    deviceProfile: _cardProfile,
    maxStreamingBitrate: 4000000,
    startTimeTicks: position.inMicroseconds * 10,
    // Asking Plex about direct play opens a second session that can't be ended.
    enableDirectPlay: client.serverType != ServerType.plex,
  );
  final start = position - stream.timelineOffset;
  return (
    url: stream.streamUrl,
    headers: stream.requestHeaders,
    start: stream.seeksThroughServer || start.isNegative
        ? Duration.zero
        : start,
    release: () async {
      // Silo ends the session with the stream, and a stop at zero leaves the
      // resume point alone.
      if (client.serverType == ServerType.silo) {
        return service.onPlaybackStop(item, stream, Duration.zero);
      }
      await service.stopTranscoding(stream);
      // Without this, Plex counts the session against its limits for minutes.
      await client.playbackApi.reportPlaybackStopped({
        'PlaySessionId': stream.playSessionId,
      });
    },
  );
}
