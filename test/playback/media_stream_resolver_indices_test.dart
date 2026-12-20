import 'package:flutter_test/flutter_test.dart';
import 'package:playback_core/playback_core.dart';

Map<String, String> _params(String url) => Uri.parse(url).queryParameters;

void main() {
  group('MediaStreamResolver.applyStreamIndices', () {
    test('emits a single canonical AudioStreamIndex', () {
      final url = MediaStreamResolver.applyStreamIndices(
        'https://server/videos/abc/master.m3u8?DeviceId=d&AudioStreamIndex=3',
        1,
        null,
      );

      final params = _params(url);
      expect(params['AudioStreamIndex'], '1');
      expect(
        params.keys.where((k) => k.toLowerCase() == 'audiostreamindex'),
        hasLength(1),
      );
    });

    test('strips every casing of a pre-existing audio index param', () {
      // Emby/Jellyfin bind query params case-insensitively: any surviving
      // duplicate casing merges into "1,1" server-side and 500s the manifest.
      final url = MediaStreamResolver.applyStreamIndices(
        'https://server/videos/abc/master.m3u8'
        '?audioStreamIndex=3&AUDIOSTREAMINDEX=4&audiostreamindex=5',
        1,
        null,
      );

      final params = _params(url);
      expect(params['AudioStreamIndex'], '1');
      expect(
        params.keys.where((k) => k.toLowerCase() == 'audiostreamindex'),
        hasLength(1),
      );
    });

    test('subtitle index -1 removes every casing and writes nothing', () {
      final url = MediaStreamResolver.applyStreamIndices(
        'https://server/videos/abc/master.m3u8'
        '?SubtitleStreamIndex=2&subtitleStreamIndex=2&DeviceId=d',
        null,
        -1,
      );

      final params = _params(url);
      expect(
        params.keys.where((k) => k.toLowerCase() == 'subtitlestreamindex'),
        isEmpty,
      );
      expect(params['DeviceId'], 'd');
    });

    test('subtitle index >= 0 leaves one canonical param', () {
      final url = MediaStreamResolver.applyStreamIndices(
        'https://server/videos/abc/master.m3u8?subtitlestreamindex=9',
        null,
        4,
      );

      final params = _params(url);
      expect(params['SubtitleStreamIndex'], '4');
      expect(
        params.keys.where((k) => k.toLowerCase() == 'subtitlestreamindex'),
        hasLength(1),
      );
    });

    test('null indices leave the url untouched', () {
      const original =
          'https://server/videos/abc/master.m3u8?audioStreamIndex=3';
      final url = MediaStreamResolver.applyStreamIndices(original, null, null);
      expect(_params(url)['audioStreamIndex'], '3');
    });
  });

  group('MediaStreamResolver.subtitleIndexForUrl', () {
    int? forUrl(int? index, [StreamPlayMethod? method]) =>
        MediaStreamResolver.subtitleIndexForUrl(
          method ?? StreamPlayMethod.transcode,
          const [
            {'Type': 'Audio', 'Index': 1},
            {'Type': 'Subtitle', 'Index': 2, 'DeliveryMethod': 'External'},
            {'Type': 'Subtitle', 'Index': 3, 'DeliveryMethod': 'Encode'},
            {'Type': 'Subtitle', 'Index': 4},
          ],
          index,
        );

    test('leaves out a track the server hands out as a file', () {
      expect(forUrl(2), isNull);
      expect(forUrl(2, StreamPlayMethod.directStream), 2);
    });

    test('keeps every other choice', () {
      expect([3, 4, -1, null].map(forUrl), [3, 4, -1, null]);
    });
  });
}
