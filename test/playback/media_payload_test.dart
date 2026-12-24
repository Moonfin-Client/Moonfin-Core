import 'package:flutter_test/flutter_test.dart';
import 'package:playback_core/playback_core.dart';

void main() {
  test('a bare address is a payload with only its url', () {
    final payload = MediaPayload.of('https://host/film.mkv');
    expect(payload.url, 'https://host/film.mkv');
    expect(payload.autoPlay, isTrue);
    expect(payload.isLive, isFalse);
    expect(payload.headers, isEmpty);
    expect(payload.mediaType, isNull);
  });

  test('nothing to open has an empty url', () {
    expect(MediaPayload.of(null).url, isEmpty);
    expect(MediaPayload.of(const <String, dynamic>{}).url, isEmpty);
  });

  test('a value of the wrong type reads as missing', () {
    final payload = MediaPayload.of(const {
      'url': 'https://host/film.mkv',
      'videoWidth': '1920',
      'videoInterlaced': 'yes',
      'externalSubtitles': 'none',
    });
    expect(payload.videoWidth, isNull);
    expect(payload.videoInterlaced, isNull);
    expect(payload.externalSubtitles, isEmpty);
  });

  test('headers come out as strings, without the ones that are null', () {
    final payload = MediaPayload.of(const {
      'url': 'https://host/film.mkv',
      'headers': {'X-Count': 2, 'X-Empty': null},
    });
    expect(payload.headers, {'X-Count': '2'});
  });
}
