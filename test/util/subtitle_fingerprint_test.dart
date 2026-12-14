import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/widgets/subtitle_upload_flow.dart';
import 'package:moonfin/util/subtitle_fingerprint.dart';
import 'package:server_core/server_core.dart';

Uint8List _utf8(String text) => Uint8List.fromList(utf8.encode(text));

const _lf = '1\n00:00:01,000 --> 00:00:02,000\nZażółć gęślą jaźń\n\n';

class _FakeUploadApi implements SubtitleUploadApi {
  _FakeUploadApi(this.files, {this.delay = Duration.zero});

  final Map<int, Uint8List?> files;
  final Duration delay;
  final List<int> fetched = [];

  @override
  Future<Uint8List> fetchSubtitleFile(
    String itemId, {
    required String mediaSourceId,
    required int streamIndex,
    required String format,
  }) async {
    fetched.add(streamIndex);
    if (delay > Duration.zero) await Future<void>.delayed(delay);
    final file = files[streamIndex];
    if (file == null) throw StateError('no such stream');
    return file;
  }

  @override
  Future<void> uploadSubtitle(
    String itemId, {
    required Uint8List data,
    required String language,
    required String format,
    bool isForced = false,
    bool isHearingImpaired = false,
  }) async {}
}

void main() {
  group('subtitleFingerprint', () {
    test('line endings, BOM and trailing spaces do not matter', () {
      final base = subtitleFingerprint(_utf8(_lf));
      expect(subtitleFingerprint(_utf8(_lf.replaceAll('\n', '\r\n'))), base);
      expect(subtitleFingerprint(_utf8(_lf.replaceAll('\n', '\r'))), base);
      expect(
        subtitleFingerprint(
          Uint8List.fromList([0xEF, 0xBB, 0xBF, ..._utf8(_lf)]),
        ),
        base,
      );
      expect(
        subtitleFingerprint(_utf8('${_lf.replaceAll('\n', '  \n')}  \n\n')),
        base,
      );
    });

    test('different text gives a different fingerprint', () {
      expect(
        subtitleFingerprint(_utf8(_lf)),
        isNot(subtitleFingerprint(_utf8(_lf.replaceAll('jaźń', 'jazn')))),
      );
    });

    test('a Windows-1250 file matches its UTF-8 copy', () {
      // Zażółć gęślą jaźń in Windows-1250.
      final cp1250 = Uint8List.fromList([
        ..._utf8('1\n00:00:01,000 --> 00:00:02,000\nZa'),
        0xBF, 0xF3, 0xB3, 0xE6, 0x20, 0x67, 0xEA, 0x9C, 0x6C, 0xB9, 0x20, //
        0x6A, 0x61, 0x9F, 0xF1,
        ..._utf8('\n'),
      ]);
      expect(
        normalizeSubtitleText(cp1250),
        '1\n00:00:01,000 --> 00:00:02,000\nZażółć gęślą jaźń',
      );
      expect(subtitleFingerprint(cp1250), subtitleFingerprint(_utf8(_lf)));
    });

    test('a file that is not UTF-8 is always read as Windows-1250', () {
      // No marker byte: the same rule applies, not a fall back to Latin-1.
      expect(
        normalizeSubtitleText(Uint8List.fromList([0x63, 0x61, 0x66, 0xE9])),
        'café',
      );
      // 0xE6 is ć in Windows-1250 (æ in Latin-1), 0xA3 is Ł (£ in Latin-1).
      expect(
        decodeSubtitleBytes(Uint8List.fromList([0xE6, 0xA3, 0x35])),
        'ćŁ5',
      );
      // The same bytes with a leading UTF-8 byte order mark are not UTF-8 either.
      expect(
        decodeSubtitleBytes(Uint8List.fromList([0xEF, 0xBB, 0xBF, 0xE6])),
        'ć',
      );
    });

    test('valid UTF-8 is never reinterpreted', () {
      expect(decodeSubtitleBytes(_utf8('Zażółć £5')), 'Zażółć £5');
    });
  });

  group('findDuplicateSubtitle', () {
    Map<String, dynamic> stream(int index, {bool external = true}) => {
      'Type': 'Subtitle',
      'Index': index,
      'IsExternal': external,
      'Codec': 'subrip',
      'DisplayTitle': 'Polish ($index)',
    };

    Future<String?> run(
      _FakeUploadApi api,
      List<Map<String, dynamic>> streams,
    ) => findDuplicateSubtitle(
      api: api,
      itemId: 'movie',
      mediaSourceId: 'source',
      streams: streams,
      bytes: _utf8(_lf),
      unknownName: 'Unknown',
    );

    test('names the external subtitle with the same text', () async {
      final api = _FakeUploadApi({
        3: _utf8('other\n'),
        4: _utf8(_lf.replaceAll('\n', '\r\n')),
      });
      expect(await run(api, [stream(3), stream(4)]), 'Polish (4)');
    });

    test('ignores embedded streams and finds nothing new', () async {
      final api = _FakeUploadApi({2: _utf8(_lf), 3: _utf8('other\n')});
      expect(await run(api, [stream(2, external: false), stream(3)]), isNull);
      expect(api.fetched, [3]);
    });

    test('the whole scan stops after its budget', () async {
      final api = _FakeUploadApi({
        1: _utf8('other\n'),
        2: _utf8('other\n'),
        3: _utf8(_lf),
      }, delay: const Duration(milliseconds: 60));
      final found = await findDuplicateSubtitle(
        api: api,
        itemId: 'movie',
        mediaSourceId: 'source',
        streams: [stream(1), stream(2), stream(3)],
        bytes: _utf8(_lf),
        unknownName: 'Unknown',
        budget: const Duration(milliseconds: 100),
      );
      expect(found, isNull);
      expect(api.fetched.length, lessThan(3));
    });

    test('a stream that cannot be fetched does not block the upload', () async {
      final api = _FakeUploadApi({5: null, 6: _utf8(_lf)});
      expect(await run(api, [stream(5), stream(6)]), 'Polish (6)');
      expect(await run(_FakeUploadApi({5: null}), [stream(5)]), isNull);
    });
  });

  group('subtitle upload file checks', () {
    test('the picker gets every case spelling of every extension', () {
      final extensions = subtitleUploadPickerExtensions();
      expect(
        extensions,
        containsAll(['srt', 'SRT', 'Srt', 'sRt', 'srT', 'SrT', 'vtt', 'VTT']),
      );
      expect(extensions.toSet().length, extensions.length);
      // Eight spellings for each of the five three-letter extensions.
      expect(extensions.length, kSubtitleUploadExtensions.length * 8);
      for (final spelling in extensions) {
        expect(
          kSubtitleUploadExtensions,
          contains(spelling.toLowerCase()),
          reason: spelling,
        );
        expect(isSupportedSubtitleExtension(spelling), isTrue);
      }
    });

    test('type and size are checked before the file is read', () {
      SubtitleFileProblem check(String? ext, int size) =>
          subtitleFileProblem(ext, size);
      expect(check('sRt', 1000), SubtitleFileProblem.none);
      expect(check('srt', kSubtitleUploadMaxBytes), SubtitleFileProblem.none);
      expect(
        check('srt', kSubtitleUploadMaxBytes + 1),
        SubtitleFileProblem.tooLarge,
      );
      expect(check('srt', 0), SubtitleFileProblem.empty);
      expect(check('mkv', 1000), SubtitleFileProblem.unsupportedType);
      expect(check('mkv', 1 << 30), SubtitleFileProblem.unsupportedType);
      expect(check(null, 10), SubtitleFileProblem.unsupportedType);
    });

    test('reading stops once the limit is passed', () async {
      final ok = await readSubtitleBytes(
        Stream.fromIterable([
          [1, 2],
          [3],
        ]),
        maxBytes: 3,
      );
      expect(ok, [1, 2, 3]);
      var pulled = 0;
      Stream<List<int>> chunks() async* {
        for (var i = 0; i < 100; i++) {
          pulled++;
          yield [0, 0, 0];
        }
      }

      await expectLater(
        readSubtitleBytes(chunks(), maxBytes: 5),
        throwsA(isA<SubtitleFileTooLarge>()),
      );
      expect(pulled, lessThan(5));
    });

    test('the upload language is preferred, then app, then English', () {
      String pick(String preferred, String app) =>
          pickUploadSubtitleLanguage(preferred: preferred, appLanguage: app);
      expect(pick('pl', 'en'), 'pol');
      expect(pick('', 'pl'), 'pol');
      expect(pick('', 'de'), 'deu');
      expect(pick('zz', 'pl'), 'pol');
      expect(pick('', ''), 'eng');
      expect(pick('zz', 'qq'), 'eng');
      expect(subtitleUploadLanguages('pol').first.key, 'pol');
      expect(
        subtitleUploadLanguages('pol').where((e) => e.key == 'pol'),
        hasLength(1),
      );
    });

    test('a version of the video other than the default is the target', () {
      const item = '0123456789abcdef0123456789abcdef';
      const other = 'fedcba9876543210fedcba9876543210';
      expect(subtitleUploadTargetId(item, other), other);
      expect(subtitleUploadTargetId(item, item), item);
      // Dashed and upper-case spellings of the same id are the same item.
      expect(
        subtitleUploadTargetId(
          item,
          '01234567-89AB-CDEF-0123-456789ABCDEF',
        ),
        item,
      );
      expect(subtitleUploadTargetId(item, null), item);
      expect(subtitleUploadTargetId(item, ''), item);
      // Not an item id (another kind of source): keep the item.
      expect(subtitleUploadTargetId(item, 'mediasource_1'), item);
    });

    test('playback identity must be unchanged to select the track', () {
      bool same(String? source, String? now, {String current = 'a'}) =>
          subtitleTargetUnchanged(
            itemId: 'a',
            mediaSourceId: source,
            currentItemId: current,
            currentMediaSourceId: now,
          );
      expect(same('s1', 's1'), isTrue);
      expect(same(null, ''), isTrue);
      expect(same('s1', 's2'), isFalse);
      expect(same('s1', null), isFalse);
      expect(same('s1', 's1', current: 'b'), isFalse);
    });

    test('the extension check ignores case and a leading dot', () {
      for (final ok in ['srt', 'SRT', '.Ass', 'ssa', 'vtt', ' smi ']) {
        expect(isSupportedSubtitleExtension(ok), isTrue, reason: ok);
      }
      for (final bad in ['txt', 'sub', 'xyz', 'idx', '', null]) {
        expect(isSupportedSubtitleExtension(bad), isFalse, reason: '$bad');
      }
      expect(subtitleUploadExtensionsLabel(), '.srt, .ass, .ssa, .vtt, .smi');
    });

    test('the format is the extension in lower case', () {
      expect(subtitleUploadFormat('SRT'), 'srt');
      expect(subtitleUploadFormat('Ass'), 'ass');
      expect(subtitleUploadFormat('vtt'), 'vtt');
      expect(subtitleUploadFormat('txt'), 'srt');
      expect(subtitleUploadFormat(null), 'srt');
    });

    test('an existing stream is fetched by its file extension', () {
      String fmt(Map<String, dynamic> s) => subtitleStreamFetchFormat(s);
      expect(fmt({'Path': '/m/Film.pol.SSA', 'Codec': 'ass'}), 'ssa');
      expect(fmt({'Path': r'C:\m\Film.pol.smi', 'Codec': 'sami'}), 'smi');
      expect(fmt({'Path': '/m/Film.pol.srt', 'Codec': 'subrip'}), 'srt');
      expect(fmt({'Codec': 'subrip'}), 'srt');
      expect(fmt({'Path': '/m/noext', 'Codec': 'webvtt'}), 'vtt');
      expect(fmt({'Codec': 'ssa'}), 'ass');
    });
  });
}
