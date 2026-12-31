import 'package:flutter_test/flutter_test.dart';
import 'package:playback_core/playback_core.dart';
import 'package:playback_emby/playback_emby.dart';
import 'package:playback_jellyfin/playback_jellyfin.dart';
import 'package:playback_plex/playback_plex.dart';
import 'package:server_core/server_core.dart';

const _server = 'https://media.example';

class _FakePlaybackApi extends Fake implements PlaybackApi {
  _FakePlaybackApi(this.source);

  final Map<String, dynamic> source;

  @override
  Future<Map<String, dynamic>> getPlaybackInfo(
    String itemId, {
    Map<String, dynamic>? requestBody,
    String? userId,
    int? startTimeTicks,
    bool waitForMediaProbe = false,
  }) async => {
    'PlaySessionId': 'ps1',
    'MediaSources': [
      {'Id': 'source', 'MediaStreams': <Map<String, dynamic>>[], ...source},
    ],
  };
}

class _FakeClient extends Fake implements MediaServerClient {
  _FakeClient(this.playbackApi);

  @override
  final PlaybackApi playbackApi;
  @override
  String get baseUrl => _server;
  @override
  String? get accessToken => 'token';
  @override
  String? get userId => 'u1';
  @override
  DeviceInfo get deviceInfo => const DeviceInfo(
    id: 'd',
    name: 'test',
    appName: 'Moonfin',
    appVersion: '1',
  );
}

void main() {
  final resolvers = <String, MediaStreamResolver Function(MediaServerClient)>{
    'Emby': EmbyMediaStreamResolver.new,
    'Jellyfin': JellyfinMediaStreamResolver.new,
    'Plex': PlexMediaStreamResolver.new,
  };

  resolvers.forEach((name, create) {
    Future<StreamResolutionResult> resolve(Map<String, dynamic> source) =>
        create(_FakeClient(_FakePlaybackApi(source)))
            .resolve({'Id': '1', 'Type': 'Movie'});

    test('$name streams from the server name Moonfin', () async {
      final result = await resolve({
        'SupportsTranscoding': true,
        'TranscodingUrl': '/videos/1/master.m3u8?MediaSourceId=source',
      });

      expect(result.streamUrl, startsWith(_server));
      expect(
        result.requestHeaders,
        containsPair('User-Agent', serverUserAgent),
      );
    });

    test('$name streams from another host keep the player\'s agent', () async {
      final result = await resolve({
        'SupportsDirectPlay': true,
        'Protocol': 'Http',
        'IsRemote': true,
        'Path': 'https://channels.example/live/1.ts',
      });

      expect(result.streamUrl, startsWith('https://channels.example'));
      expect(result.requestHeaders, isEmpty);
    });
  });
}
