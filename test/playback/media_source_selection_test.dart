import 'package:flutter_test/flutter_test.dart';
import 'package:server_core/server_core.dart';

const _min = 600000000;

PlaybackMediaSource _source(
  String id, {
  int? minutes,
  bool direct = false,
  bool stream = false,
  bool transcode = true,
}) => PlaybackMediaSource(
  id: id,
  runTimeTicks: minutes == null ? null : minutes * _min,
  supportsDirectPlay: direct,
  supportsDirectStream: stream,
  supportsTranscoding: transcode,
);

void main() {
  group('PlaybackMediaSource.selectBest', () {
    test('keeps the preferred source', () {
      final sources = [_source('a', direct: true), _source('b')];
      expect(PlaybackMediaSource.selectBest(sources, preferredId: 'b').id, 'b');
    });

    test('keeps the first source when it direct plays', () {
      final sources = [_source('a', minutes: 206, direct: true), _source('b', minutes: 213, direct: true)];
      expect(PlaybackMediaSource.selectBest(sources).id, 'a');
    });

    test('does not jump to another cut that direct plays', () {
      final sources = [
        _source('final', minutes: 213),
        _source('theatrical', minutes: 206, direct: true),
      ];
      expect(PlaybackMediaSource.selectBest(sources).id, 'final');
    });

    test('does not jump to another cut that direct streams', () {
      final sources = [
        _source('final', minutes: 213),
        _source('theatrical', minutes: 206, stream: true),
      ];
      expect(PlaybackMediaSource.selectBest(sources).id, 'final');
    });

    test('falls through to a copy of the same cut', () {
      final sources = [
        _source('4k', minutes: 206),
        _source('1080p', minutes: 206, direct: true),
      ];
      expect(PlaybackMediaSource.selectBest(sources).id, '1080p');
    });

    test('treats lengths within a minute as the same cut', () {
      final sources = [
        _source('a', minutes: 206),
        PlaybackMediaSource(
          id: 'b',
          runTimeTicks: 206 * _min + 59 * 10000000,
          supportsDirectPlay: true,
        ),
      ];
      expect(PlaybackMediaSource.selectBest(sources).id, 'b');
    });

    test('keeps the old fall through when a length is unknown', () {
      final sources = [_source('a'), _source('b', direct: true)];
      expect(PlaybackMediaSource.selectBest(sources).id, 'b');
    });

    test('an unknown preferred id falls back to the first cut', () {
      final sources = [
        _source('final', minutes: 213),
        _source('theatrical', minutes: 206, direct: true),
      ];
      expect(PlaybackMediaSource.selectBest(sources, preferredId: 'x').id, 'final');
    });

    test('reads RunTimeTicks from json', () {
      final s = PlaybackMediaSource.fromJson({'Id': 'a', 'RunTimeTicks': 123});
      expect(s.runTimeTicks, 123);
    });
  });
}
