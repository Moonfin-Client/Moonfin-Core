import 'package:flutter_test/flutter_test.dart';
import 'package:playback_core/playback_core.dart';
import 'package:playback_emby/playback_emby.dart';
import 'package:server_core/server_core.dart';

class _EmbyPlaybackApi extends Fake implements PlaybackApi {
  _EmbyPlaybackApi(this.source);

  final Map<String, dynamic> source;

  @override
  Future<Map<String, dynamic>> getPlaybackInfo(
    String itemId, {
    Map<String, dynamic>? requestBody,
    String? userId,
    int? startTimeTicks,
    bool waitForMediaProbe = false,
  }) async {
    return <String, dynamic>{
      'PlaySessionId': 'ps-emby-1',
      'MediaSources': <Map<String, dynamic>>[source],
    };
  }

  @override
  String getStreamUrl(
    String itemId, {
    String? mediaSourceId,
    String? audioStreamIndex,
    String? subtitleStreamIndex,
    String? liveStreamId,
  }) =>
      'https://emby.example.com/Videos/$itemId/stream'
      '?MediaSourceId=$mediaSourceId&Static=true';
}

class _FakeEmbyClient extends Fake implements MediaServerClient {
  _FakeEmbyClient(this.playbackApi);

  @override
  final PlaybackApi playbackApi;

  @override
  String get baseUrl => 'https://emby.example.com';

  @override
  String? get accessToken => 'tok-123';

  @override
  String? get userId => 'u-1';

  @override
  DeviceInfo get deviceInfo => const DeviceInfo(
        id: 'dev-mac-001',
        name: 'MacBook',
        appName: 'Moonfin',
        appVersion: '3.1.1',
      );
}

void main() {
  group('EmbyMediaStreamResolver DeviceId query parameter', () {
    test('appends DeviceId on direct play stream URLs without auth headers',
        () async {
      final api = _EmbyPlaybackApi(<String, dynamic>{
        'Id': 'ms-1',
        'Protocol': 'File',
        'Path': '/media/movie.mkv',
        'Container': 'mkv',
        'SupportsDirectPlay': true,
        'SupportsDirectStream': true,
        'SupportsTranscoding': false,
        'MediaStreams': <Map<String, dynamic>>[
          <String, dynamic>{'Type': 'Video', 'Codec': 'hevc', 'Index': 0},
          <String, dynamic>{'Type': 'Audio', 'Codec': 'eac3', 'Index': 1},
        ],
      });
      final resolver = EmbyMediaStreamResolver(_FakeEmbyClient(api));

      final result = await resolver.resolve(
        <String, dynamic>{'Id': '1001', 'Type': 'Movie'},
      );

      final uri = Uri.parse(result.streamUrl);
      expect(result.playMethod, StreamPlayMethod.directPlay);
      expect(uri.queryParameters['DeviceId'], 'dev-mac-001');
      expect(uri.queryParameters['api_key'], 'tok-123');
      expect(result.requestHeaders, isEmpty);
    });

    test('appends DeviceId on fallback direct play stream URLs', () async {
      final api = _EmbyPlaybackApi(<String, dynamic>{
        'Id': 'ms-fallback',
        'Protocol': 'File',
        'Path': '/media/movie.mkv',
        'Container': 'mkv',
        'SupportsDirectPlay': false,
        'SupportsDirectStream': false,
        'SupportsTranscoding': false,
        'MediaStreams': <Map<String, dynamic>>[
          <String, dynamic>{'Type': 'Video', 'Codec': 'hevc', 'Index': 0},
        ],
      });
      final resolver = EmbyMediaStreamResolver(_FakeEmbyClient(api));

      final result = await resolver.resolve(
        <String, dynamic>{'Id': '1002', 'Type': 'Movie'},
      );

      final uri = Uri.parse(result.streamUrl);
      expect(result.playMethod, StreamPlayMethod.directPlay);
      expect(uri.queryParameters['DeviceId'], 'dev-mac-001');
      expect(uri.queryParameters['api_key'], 'tok-123');
      expect(result.requestHeaders, isEmpty);
    });

    test('leaves remote upstream direct-play URLs unchanged', () async {
      final api = _EmbyPlaybackApi(<String, dynamic>{
        'Id': 'ms-remote',
        'Protocol': 'Http',
        'IsRemote': true,
        'Path': 'https://cdn.example.net/stream/video.mkv',
        'Container': 'mkv',
        'SupportsDirectPlay': true,
        'SupportsDirectStream': false,
        'SupportsTranscoding': false,
        'MediaStreams': <Map<String, dynamic>>[
          <String, dynamic>{'Type': 'Video', 'Codec': 'h264', 'Index': 0},
        ],
      });
      final resolver = EmbyMediaStreamResolver(_FakeEmbyClient(api));

      final result = await resolver.resolve(
        <String, dynamic>{'Id': '1003', 'Type': 'Movie'},
      );

      expect(result.streamUrl, 'https://cdn.example.net/stream/video.mkv');
      expect(result.requestHeaders, isEmpty);
    });
  });
}
