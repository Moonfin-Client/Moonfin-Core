import 'package:flutter_test/flutter_test.dart';
import 'package:playback_core/playback_core.dart';
import 'package:playback_emby/playback_emby.dart';
import 'package:server_core/server_core.dart';

class _PlaybackApi extends Fake implements PlaybackApi {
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
        'TranscodingUrl': '/videos/1/master.m3u8?MediaSourceId=source',
        'MediaStreams': [
          {'Type': 'Video', 'Index': 0, 'Codec': 'h264'},
          {
            'Type': 'Subtitle',
            'Index': 2,
            'Codec': 'ass',
            'DeliveryMethod': 'External',
          },
          {
            'Type': 'Subtitle',
            'Index': 3,
            'Codec': 'PGSSUB',
            'DeliveryMethod': 'Encode',
          },
        ],
      },
    ],
  };
}

class _Client extends Fake implements MediaServerClient {
  @override
  final PlaybackApi playbackApi = _PlaybackApi();
  @override
  String get baseUrl => 'https://example.test';
  @override
  String? get accessToken => null;
  @override
  String? get userId => 'user';
}

Future<String?> _subtitleInUrl(int index) async {
  final result = await EmbyMediaStreamResolver(_Client()).resolve(
    <String, dynamic>{'Id': '1', 'Type': 'Movie'},
    subtitleStreamIndex: index,
    enableDirectPlay: false,
    enableDirectStream: false,
  );
  expect(result.playMethod, StreamPlayMethod.transcode);
  return Uri.parse(result.streamUrl).queryParameters['SubtitleStreamIndex'];
}

void main() {
  test('only a track Emby has to burn in goes in the transcode URL', () async {
    expect(await _subtitleInUrl(2), isNull);
    expect(await _subtitleInUrl(3), '3');
  });
}
