import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/playback/buffer_ahead.dart';
import 'package:moonfin/playback/media_kit_player_backend.dart';

const _defaults = {
  'cache-secs': '3600000.000000',
  'demuxer-readahead-secs': '1.000000',
  'demuxer-max-bytes': '268435456',
  'cache-on-disk': 'yes',
  'demuxer-cache-dir': '',
};

Map<String, String> _options(int seconds, {int? free = 400 << 30}) =>
    MediaKitPlayerBackend.mpvBufferAheadOptions(
      seconds: seconds,
      defaults: _defaults,
      freeBytes: free,
      cacheDir: '/cache/mpv-buffer-ahead',
    );

void main() {
  test('choices parse to seconds', () {
    expect(bufferAheadSeconds('default'), 0);
    expect(bufferAheadSeconds('120'), 120);
    expect(bufferAheadSeconds('whole'), bufferAheadWhole);
  });

  test('default puts back what mpv had', () {
    expect(_options(0), _defaults);
  });

  test('a choice that fits the byte limit stays in memory', () {
    final options = MediaKitPlayerBackend.mpvBufferAheadOptions(
      seconds: 15,
      defaults: _defaults,
      bitrate: 40 * 1000 * 1000,
      freeBytes: 400 << 30,
      cacheDir: '/cache/mpv-buffer-ahead',
    );
    expect(options, {
      ..._defaults,
      'cache-secs': '15',
      'demuxer-readahead-secs': '15',
    });
  });

  test('a known low bitrate keeps a longer choice in memory', () {
    final options = MediaKitPlayerBackend.mpvBufferAheadOptions(
      seconds: 120,
      defaults: _defaults,
      bitrate: 8 * 1000 * 1000,
      freeBytes: 400 << 30,
      cacheDir: '/cache/mpv-buffer-ahead',
    );
    expect(options['cache-secs'], '120');
    expect(options['cache-on-disk'], 'yes');
    expect(options['demuxer-cache-dir'], '');
    expect(options['demuxer-max-bytes'], '268435456');
  });

  test('a longer choice moves to disk, capped at a quarter of free space', () {
    final options = _options(600, free: 4 << 30);
    expect(options['cache-secs'], '600');
    expect(options['cache-on-disk'], 'yes');
    expect(options['demuxer-cache-dir'], '/cache/mpv-buffer-ahead');
    expect(options['demuxer-max-bytes'], '${1 << 30}');
  });

  test('whole video keeps the time limit and fills the storage share', () {
    final options = _options(bufferAheadWhole, free: 8 << 30);
    expect(options['cache-secs'], _defaults['cache-secs']);
    expect(options['demuxer-max-bytes'], '${2 << 30}');
  });

  test('unknown free space keeps the cache in memory', () {
    expect(_options(bufferAheadWhole, free: null), _defaults);
  });
}
