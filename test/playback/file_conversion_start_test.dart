import 'package:flutter_test/flutter_test.dart';
import 'package:playback_core/playback_core.dart';
import 'package:playback_emby/playback_emby.dart';
import 'package:playback_jellyfin/playback_jellyfin.dart';
import 'package:server_core/server_core.dart';

class _PlaybackApi extends Fake implements PlaybackApi {
  _PlaybackApi(this.name);

  final String name;

  @override
  Future<Map<String, dynamic>> getPlaybackInfo(
    String itemId, {
    Map<String, dynamic>? requestBody,
    String? userId,
    int? startTimeTicks,
    bool waitForMediaProbe = false,
  }) async => <String, dynamic>{
    'PlaySessionId': 'session',
    'MediaSources': [
      {
        'Id': 'source',
        'SupportsTranscoding': true,
        'TranscodingUrl': '/videos/1/$name?StartTimeTicks=5&a=b',
        'MediaStreams': [
          {'Type': 'Video', 'Index': 0, 'Codec': 'h264'},
        ],
      },
    ],
  };
}

class _Client extends Fake implements MediaServerClient {
  _Client(String name) : playbackApi = _PlaybackApi(name);

  @override
  final PlaybackApi playbackApi;
  @override
  String get baseUrl => 'https://example.test';
  @override
  String? get accessToken => null;
  @override
  String? get userId => 'user';
  @override
  DeviceInfo get deviceInfo => const DeviceInfo(
    id: 'd',
    name: 'test',
    appName: 'Moonfin',
    appVersion: '1',
  );
}

void main() {
  for (final (server, resolver) in <(String, MediaStreamResolver Function(MediaServerClient))>[
    ('Jellyfin', JellyfinMediaStreamResolver.new),
    ('Emby', EmbyMediaStreamResolver.new),
  ]) {
    Future<StreamResolutionResult> resolve(String name) =>
        resolver(_Client(name)).resolve(
          <String, dynamic>{'Id': '1', 'Type': 'Movie'},
          startTimeTicks: 600000000,
        );

    test('a $server conversion in one file starts where it was asked', () async {
      final result = await resolve('stream.ts');
      expect(
        result.streamUrl,
        'https://example.test/videos/1/stream.ts?a=b&StartTimeTicks=600000000',
      );
      expect(result.timelineOffset, const Duration(minutes: 1));
      expect(result.seeksThroughServer, isTrue);
    });

    test('a $server playlist keeps the whole timeline', () async {
      final result = await resolve('master.m3u8');
      expect(
        result.streamUrl,
        'https://example.test/videos/1/master.m3u8?a=b',
      );
      expect(result.timelineOffset, Duration.zero);
      expect(result.seeksThroughServer, isFalse);
    });
  }
}
