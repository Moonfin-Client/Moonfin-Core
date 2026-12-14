import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/widgets/subtitle_upload_flow.dart';
import 'package:moonfin/util/subtitle_fingerprint.dart';
import 'package:server_core/server_core.dart';

Uint8List _utf8(String text) => Uint8List.fromList(utf8.encode(text));

const _lf = '1\n00:00:01,000 --> 00:00:02,000\nZażółć gęślą jaźń\n\n';

class _FakeUploadApi implements SubtitleUploadApi {
  _FakeUploadApi(this.files);

  final Map<int, Uint8List?> files;
  final List<int> fetched = [];

  @override
  Future<Uint8List> fetchSubtitleFile(
    String itemId, {
    required String mediaSourceId,
    required int streamIndex,
    required String format,
  }) async {
    fetched.add(streamIndex);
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

    test('a Latin-1 file is read as Latin-1', () {
      expect(
        normalizeSubtitleText(Uint8List.fromList([0x63, 0x61, 0x66, 0xE9])),
        'café',
      );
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

    test('a stream that cannot be fetched does not block the upload', () async {
      final api = _FakeUploadApi({5: null, 6: _utf8(_lf)});
      expect(await run(api, [stream(5), stream(6)]), 'Polish (6)');
      expect(await run(_FakeUploadApi({5: null}), [stream(5)]), isNull);
    });
  });

  group('subtitle upload file checks', () {
    test('the picker gets every extension in three spellings', () {
      final extensions = subtitleUploadPickerExtensions();
      expect(extensions, containsAll(['srt', 'SRT', 'Srt', 'vtt', 'VTT']));
      expect(extensions.toSet().length, extensions.length);
      expect(extensions.length, kSubtitleUploadExtensions.length * 3);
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
