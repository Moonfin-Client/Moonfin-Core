import 'package:flutter_test/flutter_test.dart';
import 'package:playback_core/playback_core.dart';
import 'package:playback_emby/playback_emby.dart';
import 'package:server_core/server_core.dart';

/// Offers the original file whatever the request refused.
class _StubbornPlaybackApi extends Fake implements PlaybackApi {
  _StubbornPlaybackApi(this.changes);

  final Map<String, dynamic> changes;

  @override
  Future<Map<String, dynamic>> getPlaybackInfo(
    String itemId, {
    Map<String, dynamic>? requestBody,
    String? userId,
    int? startTimeTicks,
    bool waitForMediaProbe = false,
  }) async => <String, dynamic>{
    'PlaySessionId': 'ps1',
    'MediaSources': <Map<String, dynamic>>[
      <String, dynamic>{
        'Id': 'source',
        'SupportsDirectPlay': true,
        'SupportsDirectStream': true,
        'DirectStreamUrl': '/videos/1/original.mkv?MediaSourceId=source',
        'SupportsTranscoding': true,
        'TranscodingUrl': '/videos/1/master.m3u8?MediaSourceId=source',
        'MediaStreams': <Map<String, dynamic>>[
          <String, dynamic>{'Type': 'Video', 'Codec': 'hevc', 'Index': 0},
        ],
        ...changes,
      },
    ],
  };

  @override
  String getStreamUrl(
    String itemId, {
    String? mediaSourceId,
    String? audioStreamIndex,
    String? subtitleStreamIndex,
    String? liveStreamId,
  }) => 'http://emby:8096/Videos/$itemId/stream?MediaSourceId=$mediaSourceId';
}

class _FakeClient extends Fake implements MediaServerClient {
  _FakeClient(this.playbackApi);

  @override
  final PlaybackApi playbackApi;
  @override
  String get baseUrl => 'http://emby:8096';
  @override
  String? get accessToken => 'token';
  @override
  String? get userId => 'u1';
}

const _noTranscode = <String, dynamic>{
  'SupportsTranscoding': false,
  'TranscodingUrl': null,
};

void main() {
  Future<StreamResolutionResult> resolve({
    required bool directPlay,
    required bool directStream,
    Map<String, dynamic> changes = const {},
    String type = 'Movie',
  }) =>
      EmbyMediaStreamResolver(_FakeClient(_StubbornPlaybackApi(changes)))
          .resolve(
            <String, dynamic>{'Id': '1', 'Type': type},
            enableDirectPlay: directPlay,
            enableDirectStream: directStream,
          );

  test('the original file plays when nothing is refused', () async {
    final result = await resolve(directPlay: true, directStream: true);

    expect(result.playMethod, StreamPlayMethod.directPlay);
  });

  test('a refused direct play moves on to the direct stream', () async {
    final result = await resolve(directPlay: false, directStream: true);

    expect(result.playMethod, StreamPlayMethod.directStream);
    expect(result.streamUrl, contains('/videos/1/original.mkv'));
  });

  test('a request that refuses both gets the transcode', () async {
    final result = await resolve(directPlay: false, directStream: false);

    expect(result.playMethod, StreamPlayMethod.transcode);
    expect(result.streamUrl, contains('/videos/1/master.m3u8'));
  });

  test('a server with no transcode to give still plays something', () async {
    final streamed = await resolve(
      directPlay: false,
      directStream: false,
      changes: _noTranscode,
    );
    expect(streamed.playMethod, StreamPlayMethod.directStream);

    final played = await resolve(
      directPlay: false,
      directStream: false,
      changes: {..._noTranscode, 'DirectStreamUrl': null},
    );
    expect(played.playMethod, StreamPlayMethod.directPlay);
  });

  test('a channel with no transcode to give keeps its live stream', () async {
    final result = await resolve(
      directPlay: false,
      directStream: false,
      type: 'TvChannel',
      changes: {
        ..._noTranscode,
        'SupportsDirectPlay': false,
        'LiveStreamId': 'live1',
        'DirectStreamUrl': '/videos/1/stream.ts?LiveStreamId=live1',
      },
    );

    expect(result.playMethod, StreamPlayMethod.directStream);
    expect(
      result.streamUrl,
      contains('/videos/1/stream.ts?LiveStreamId=live1'),
    );
  });
}
