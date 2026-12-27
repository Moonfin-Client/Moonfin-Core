import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/services/download_service.dart';
import 'package:moonfin/util/mp4_duration.dart';

List<int> _u32(int v) => [
  v >> 24 & 0xFF,
  v >> 16 & 0xFF,
  v >> 8 & 0xFF,
  v & 0xFF,
];

List<int> _u64(int v) => [..._u32(v ~/ 0x100000000), ..._u32(v % 0x100000000)];

List<int> _box(String type, List<int> payload) => [
  ..._u32(payload.length + 8),
  ...type.codeUnits,
  ...payload,
];

List<int> _fullBox(String type, int version, int flags, List<int> payload) =>
    _box(type, [version, ..._u32(flags).sublist(1), ...payload]);

List<int> _trak(int id, int timescale) => _box('trak', [
  ..._fullBox('tkhd', 0, 3, [..._u32(0), ..._u32(0), ..._u32(id)]),
  ..._box(
    'mdia',
    _fullBox('mdhd', 0, 0, [
      ..._u32(0),
      ..._u32(0),
      ..._u32(timescale),
      ..._u32(0),
    ]),
  ),
]);

/// A fragmented MP4 laid out like a server's streamed transcode: an empty
/// moov whose mehd claims ten minutes, then 2 s fragments of 12800 Hz video
/// and 48 kHz audio.
List<int> _fragmentedMp4(int fragments) {
  final out = <int>[
    ..._box('ftyp', 'isom'.codeUnits),
    ..._box('moov', [
      ..._fullBox('mvhd', 0, 0, [
        ..._u32(0),
        ..._u32(0),
        ..._u32(1000),
        ..._u32(0),
      ]),
      ..._trak(1, 12800),
      ..._trak(2, 48000),
      ..._box('mvex', [
        ..._fullBox('mehd', 0, 0, _u32(600000)),
        ..._fullBox('trex', 0, 0, [
          ..._u32(1),
          ..._u32(1),
          ..._u32(0),
          ..._u32(0),
          ..._u32(0),
        ]),
        ..._fullBox('trex', 0, 0, [
          ..._u32(2),
          ..._u32(1),
          ..._u32(1024),
          ..._u32(0),
          ..._u32(0),
        ]),
      ]),
    ]),
  ];
  for (var i = 0; i < fragments; i++) {
    // Video lists each sample's duration, size and composition offset after
    // a first-sample flags field. Audio leaves durations to the trex default.
    final video = _box('traf', [
      ..._fullBox('tfhd', 0, 0x20000, _u32(1)),
      ..._fullBox('tfdt', 1, 0, _u64(i * 50 * 512)),
      ..._fullBox('trun', 0, 0x1 | 0x4 | 0x100 | 0x200 | 0x800, [
        ..._u32(50),
        ..._u32(0),
        ..._u32(0),
        for (var s = 0; s < 50; s++) ...[..._u32(512), ..._u32(10), ..._u32(0)],
      ]),
    ]);
    final audio = _box('traf', [
      ..._fullBox('tfhd', 0, 0x20000, _u32(2)),
      ..._fullBox('tfdt', 0, 0, _u32(i * 94 * 1024)),
      ..._fullBox('trun', 0, 0x1 | 0x200, [
        ..._u32(94),
        ..._u32(0),
        for (var s = 0; s < 94; s++) ..._u32(4),
      ]),
    ]);
    out
      ..addAll(_box('moof', [...video, ...audio]))
      ..addAll(_box('mdat', List.filled(876, 0)));
  }
  return out;
}

void main() {
  late Directory dir;

  setUp(() async => dir = await Directory.systemTemp.createTemp('mp4dur'));
  tearDown(() => dir.delete(recursive: true));

  Future<Duration?> durationOf(List<int> bytes) async {
    final file = File('${dir.path}/clip.mp4');
    await file.writeAsBytes(Uint8List.fromList(bytes));
    return readMp4Duration(file);
  }

  group('readMp4Duration', () {
    test(
      'adds up fragments and ignores the duration the header claims',
      () async {
        final duration = await durationOf(_fragmentedMp4(5));
        expect(
          duration!.inMicroseconds / 1e6,
          closeTo(5 * 94 * 1024 / 48000, 0.001),
        );
      },
    );

    test('a stream that stopped early reads as only what arrived', () async {
      final full = _fragmentedMp4(5);
      final threeFragments = _fragmentedMp4(3);
      expect(full.sublist(0, threeFragments.length), threeFragments);
      final duration = await durationOf(threeFragments);
      expect(
        duration!.inMicroseconds / 1e6,
        closeTo(3 * 94 * 1024 / 48000, 0.001),
      );
    });

    test(
      'a cut inside the last fragment keeps the whole ones before it',
      () async {
        final full = _fragmentedMp4(5);
        final cut = full.sublist(0, _fragmentedMp4(3).length + 20);
        final duration = await durationOf(cut);
        expect(
          duration!.inMicroseconds / 1e6,
          closeTo(3 * 94 * 1024 / 48000, 0.001),
        );
      },
    );

    test('a plain MP4 uses the movie header', () async {
      final duration = await durationOf([
        ..._box('ftyp', 'isom'.codeUnits),
        ..._box(
          'moov',
          _fullBox('mvhd', 1, 0, [
            ..._u64(0),
            ..._u64(0),
            ..._u32(1000),
            ..._u64(2549000),
          ]),
        ),
        ..._box('mdat', List.filled(64, 0)),
      ]);
      expect(duration, const Duration(seconds: 2549));
    });

    test('a file that is not an MP4 has no duration', () async {
      expect(
        await durationOf([0x1A, 0x45, 0xDF, 0xA3, ...List.filled(64, 0)]),
        isNull,
      );
    });
  });

  group('transcodeEndedEarly', () {
    test('the reported episode, 2335 s of 2549 s, is short', () {
      expect(
        transcodeEndedEarly(
          downloaded: const Duration(seconds: 2335),
          runtime: const Duration(seconds: 2549),
        ),
        isTrue,
      );
    });

    test('a transcode within a few seconds of the runtime is complete', () {
      expect(
        transcodeEndedEarly(
          downloaded: const Duration(seconds: 2546),
          runtime: const Duration(seconds: 2549),
        ),
        isFalse,
      );
    });

    test('a long item tolerates up to 3 percent', () {
      const runtime = Duration(minutes: 120);
      expect(
        transcodeEndedEarly(
          downloaded: runtime - const Duration(seconds: 200),
          runtime: runtime,
        ),
        isFalse,
      );
      expect(
        transcodeEndedEarly(
          downloaded: runtime - const Duration(seconds: 230),
          runtime: runtime,
        ),
        isTrue,
      );
    });

    test('a short clip tolerates up to 30 s', () {
      const runtime = Duration(seconds: 60);
      expect(
        transcodeEndedEarly(
          downloaded: const Duration(seconds: 35),
          runtime: runtime,
        ),
        isFalse,
      );
      expect(
        transcodeEndedEarly(
          downloaded: const Duration(seconds: 25),
          runtime: runtime,
        ),
        isTrue,
      );
    });
  });
}
