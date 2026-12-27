import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/playback/server_playback.dart';
import 'package:server_core/server_core.dart';

class _PlaybackApi extends Fake implements PlaybackApi {
  Map<String, dynamic>? request;
  final stops = <Object?>[];

  @override
  Future<Map<String, dynamic>> getPlaybackInfo(
    String itemId, {
    Map<String, dynamic>? requestBody,
    String? userId,
    int? startTimeTicks,
    bool waitForMediaProbe = false,
  }) async {
    request = requestBody;
    return {
      'PlaySessionId': 'session',
      'MediaSources': [
        {
          'Id': '37',
          'SupportsDirectPlay': false,
          'SupportsTranscoding': true,
          'TranscodingUrl': '/video/:/transcode/universal/start.m3u8?a=b',
          'MediaStreams': <Map<String, dynamic>>[],
        },
      ],
    };
  }

  @override
  Future<void> stopActiveEncodings({
    required String deviceId,
    String? playSessionId,
  }) async => stops.add(playSessionId);

  @override
  Future<void> reportPlaybackStopped(Map<String, dynamic> info) async =>
      stops.add(info);
}

class _PlexClient extends Fake implements MediaServerClient {
  @override
  final _PlaybackApi playbackApi = _PlaybackApi();
  @override
  ServerType get serverType => ServerType.plex;
  @override
  String get baseUrl => 'https://example.test';
  @override
  String? get accessToken => 'token';
  @override
  DeviceInfo get deviceInfo => const DeviceInfo(
    id: 'device',
    name: 'test',
    appName: 'Moonfin',
    appVersion: '1',
  );
}

void main() {
  test('a card asks Plex for a small stream and stops the one it got', () async {
    final client = _PlexClient();
    final stream = await openCardStream(
      client,
      {'Id': '37', 'Type': 'Movie'},
      position: const Duration(minutes: 3),
    );

    expect(
      stream.url,
      'https://example.test/video/:/transcode/universal/start.m3u8'
      '?a=b&X-Plex-Token=token',
    );
    // Plex's playlist covers the whole film, so the player does the seeking.
    expect(stream.start, const Duration(minutes: 3));
    expect(client.playbackApi.request?['MaxStreamingBitrate'], 4000000);
    expect(client.playbackApi.request?['EnableDirectPlay'], isFalse);
    expect(client.playbackApi.request?['AudioStreamIndex'], isNull);
    // A choice of none would turn the viewer's subtitles off on the server.
    expect(client.playbackApi.request?['SubtitleStreamIndex'], isNull);
    expect(
      client.playbackApi.request?['DeviceProfile'],
      containsPair('PlexBurnSubtitles', false),
    );

    await stream.release();
    expect(client.playbackApi.stops, [
      'session',
      {'PlaySessionId': 'session'},
    ]);
  });
}
