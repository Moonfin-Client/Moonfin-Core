import 'package:flutter_test/flutter_test.dart';
import 'package:playback_core/playback_core.dart';
import 'package:playback_jellyfin/playback_jellyfin.dart';
import 'package:server_core/server_core.dart';

class _PlaybackApi extends Fake implements PlaybackApi {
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
      {
        'Id': 'source',
        'Container': 'mkv',
        'SupportsTranscoding': true,
        'TranscodingUrl': '/videos/$itemId/master.m3u8?MediaSourceId=source',
        'MediaStreams': [
          {'Type': 'Video', 'Codec': 'hevc', 'Index': 0},
          {'Type': 'Audio', 'Codec': 'aac', 'Index': 1},
        ],
        'MediaAttachments': [
          {
            'Index': 2,
            'FileName': 'Signs.ttf',
            'MimeType': 'application/x-truetype-font',
            'DeliveryUrl': '/Videos/$itemId/source/Attachments/2',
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
  String get baseUrl => 'https://server';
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
  List<String> urls(List<Map<String, dynamic>> attachments) =>
      MediaStreamResolver.extractSubtitleFontUrls(
        attachments,
        'https://server',
      );

  test('fonts are picked by file name or by any of their MIME types', () {
    expect(
      urls([
        {'FileName': 'A.TTF', 'DeliveryUrl': '/a'},
        {'FileName': 'b.otf', 'MimeType': '', 'DeliveryUrl': '/b'},
        {'MimeType': 'application/x-font-ttf', 'DeliveryUrl': '/c'},
        {'MimeType': 'application/vnd.ms-opentype', 'DeliveryUrl': '/d'},
        {'MimeType': 'font/sfnt', 'DeliveryUrl': '/e'},
      ]),
      [for (final name in 'abcde'.split('')) 'https://server/$name'],
    );
  });

  test('covers and attachments without a link are left out', () {
    expect(
      urls([
        {
          'FileName': 'cover.jpg',
          'MimeType': 'image/jpeg',
          'DeliveryUrl': '/cover',
        },
        {'FileName': 'font.ttf'},
        {'FileName': 'font.ttf', 'DeliveryUrl': ''},
      ]),
      isEmpty,
    );
  });

  test('a transcode carries signed links to the fonts of its file', () async {
    final result = await JellyfinMediaStreamResolver(_Client()).resolve(
      <String, dynamic>{'Id': 'film', 'Type': 'Movie'},
    );

    final url = Uri.parse(result.subtitleFontUrls.single);
    expect(url.path, '/Videos/film/source/Attachments/2');
    expect(url.queryParameters.values, contains('token'));
  });
}
