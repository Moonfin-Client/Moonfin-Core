import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/playback/mpv_letterbox_crop.dart';
import 'package:moonfin/playback/mpv_pgs_crop.dart';
import 'package:moonfin/playback/pgs_crop.dart';
import 'package:playback_core/playback_core.dart';

List<int> _u16(int x) => [x >> 8, x & 255];

List<int> _packet(int type, List<int> bytes) => [
  type,
  ..._u16(bytes.length),
  ...bytes,
];

List<int> _composition(List<int> ys) => _packet(0x16, [
  ..._u16(1920),
  ..._u16(1080),
  16,
  0,
  0,
  128,
  0,
  0,
  ys.length,
  for (var i = 0; i < ys.length; i++) ...[
    0,
    i,
    i,
    0,
    ..._u16(440),
    ..._u16(ys[i]),
  ],
]);

List<int> _windows(List<int> ys) => _packet(0x17, [
  ys.length,
  for (var i = 0; i < ys.length; i++) ...[
    i,
    ..._u16(440),
    ..._u16(ys[i]),
    0,
    1,
    0,
    70,
  ],
]);

final _palette = _packet(0x14, [0, 0, 1, 235, 128, 128, 255]);
List<int> _bitmap(int id) => _packet(0x15, [
  0,
  id,
  0,
  0xc0,
  0,
  0,
  214,
  0,
  1,
  0,
  70,
  for (var line = 0; line < 70; line++) ...[1, 0, 0],
]);

Uint8List _sup(List<List<int>> positions) {
  final bytes = BytesBuilder();
  var pts = 90000;
  for (final ys in [...positions, <int>[]]) {
    for (final packet in [
      _composition(ys),
      if (ys.isNotEmpty) ...[
        _windows(ys),
        _palette,
        for (var i = 0; i < ys.length; i++) _bitmap(i),
      ],
      [0x80, 0, 0],
    ]) {
      bytes.add([
        80,
        71,
        ..._u16(pts >> 16),
        ..._u16(pts & 65535),
        0,
        0,
        0,
        0,
        ...packet,
      ]);
    }
    pts += 90000;
  }
  return bytes.takeBytes();
}

Uint8List? _crop(Uint8List sup) =>
    croppedPgsTrack(sup, sourceHeight: 2160, top: 276, height: 1608);

const _rect = LetterboxCropRect(w: 3840, h: 1608, x: 0, y: 276);

class _Host implements MpvLetterboxHost {
  final props = {
    'sid': '1',
    'secondary-sid': 'no',
    'video-crop': _rect.videoCrop,
    'width': '3840',
    'height': '2160',
    'current-tracks/sub/codec': 'hdmv_pgs_subtitle',
    'sub-scale': '1',
    'sub-pos': '100',
    'blend-subtitles': 'no',
    'stretch-image-subs-to-screen': 'no',
    'image-subs-video-resolution': 'no',
  };
  final writes = <String>[];
  @override
  bool get isDisposed => false;
  @override
  Duration get position => const Duration(seconds: 5);
  @override
  Future<String?> getProperty(String key) async => props[key];
  @override
  Future<void> setProperty(String key, String value) async {
    writes.add('$key=$value');
    props[key] = value;
  }

  @override
  Future<bool> command(List<String> args) async {
    writes.add(args.first);
    if (args.first == 'sub-add') {
      if (!File(args[1]).existsSync()) return false;
      props['track-list'] = args[1];
    } else if (args.first == 'sub-remove') {
      props.remove('track-list');
    }
    return true;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  test('moves both 1080p objects and windows together on 4K video', () {
    final sup = _sup([
      [163, 847],
    ]);
    final original = sup.sublist(0);
    final mks = _crop(sup)!;
    expect(sup, original);
    expect(mks.take(4), [0x1a, 0x45, 0xdf, 0xa3]);
    final data = latin1.decode(mks);
    expect(data, contains('S_HDMV/PGS'));
    expect(
      data,
      contains(
        latin1.decode([
          ..._composition([46, 964]),
          ..._windows([46, 964]),
          ..._palette,
          ..._bitmap(0),
          ..._bitmap(1),
        ]),
      ),
    );
  });

  test('preserves bar, overlap and mixed cues within the same track', () {
    final unchanged = [
      [10],
      [990],
      [120],
      [900],
      [10, 847],
      [163, 990],
    ];
    final data = latin1.decode(
      _crop(
        _sup([
          [163],
          ...unchanged,
        ]),
      )!,
    );
    for (final ys in unchanged) {
      expect(
        data,
        contains(latin1.decode([..._composition(ys), ..._windows(ys)])),
      );
    }
    expect(_crop(_sup(unchanged)), isNull);
  });

  test('rejects truncated, dependent, out-of-range and invalid streams', () {
    final valid = _sup([
      [847],
    ]);
    expect(_crop(valid.sublist(0, valid.length - 1)), isNull);
    expect(_crop(valid.sublist(0)..[20] = 0), isNull);
    expect(
      _crop(
        _sup([
          [1060],
        ]),
      ),
      isNull,
    );
    expect(_crop(valid.sublist(0)..[0] = 0), isNull);
    expect(_crop(Uint8List(0)), isNull);
  });

  test('maps only embedded PGS by server index and keeps server prefix', () {
    for (final emby in [false, true]) {
      final urls = MediaStreamResolver.embeddedPgsUrls(
        [
          {'Type': 'Subtitle', 'Index': 42, 'Codec': 'PGSSUB'},
          {'Type': 'Subtitle', 'Index': 43, 'Codec': 'pgs', 'IsExternal': true},
          {'Type': 'Subtitle', 'Index': 44, 'Codec': 'srt'},
          {'Type': 'Audio', 'Index': 45, 'Codec': 'pgs'},
        ],
        'https://example.org/prefix/',
        itemId: 'item',
        mediaSourceId: 'source',
        emby: emby,
        authenticate: (url) => '$url?test=1',
      );
      expect(urls, {
        42: 'https://example.org/prefix/Videos/item/source/Subtitles/42/0/Stream.${emby ? "sup" : "pgssub"}?test=1',
      });
    }
  });

  group('selected PGS download', () {
    late HttpServer server;
    late _Host host;
    late MpvPgsCrop controller;
    late String url;
    late List<int> statuses;
    late Uint8List body;
    late Completer<void> retry;
    late Completer<void> resume;
    late List<int> delays;
    late int calls;

    setUp(() async {
      calls = 0;
      retry = Completer();
      resume = Completer();
      delays = [];
      statuses = [200];
      body = _sup([
        [163, 847],
      ]);
      host = _Host();
      controller = MpvPgsCrop(
        host,
        (tracks, path) => tracks == path ? '3' : null,
        wait: (delay) async {
          delays.add(delay.inSeconds);
          if (!retry.isCompleted) retry.complete();
          await resume.future;
        },
      );
      server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      url = 'http://127.0.0.1:${server.port}/selected.sup';
      server.listen((req) async {
        expect(req.uri.path, '/selected.sup');
        final code = statuses[calls.clamp(0, statuses.length - 1)];
        calls++;
        req.response.statusCode = code;
        if (code == 200) req.response.add(body);
        await req.response.close();
      });
    });

    tearDown(() async {
      await controller.clear();
      await server.close(force: true);
    });

    test('reuses the download when recropping and writes only sid', () async {
      await controller.update(url, '1', _rect);
      expect(controller.originalSid('3'), '1');
      await controller.clear(keepSource: true);
      const next = LetterboxCropRect(w: 3840, h: 1660, x: 0, y: 250);
      host.props['video-crop'] = next.videoCrop;
      await controller.update(url, '1', next);
      await controller.update(url, '1', next);
      expect(calls, 1);
      expect(host.writes, [
        'sub-add',
        'sid=3',
        'sid=1',
        'sub-remove',
        'sub-add',
        'sid=3',
      ]);
      host.props['sid'] = '2';
      await controller.clear();
      expect(host.props['sid'], '2');
    });

    test('the original sidecar and cropped track share one download', () async {
      final path = await controller.cacheSidecar(url);
      final original = latin1.decode(await File(path!).readAsBytes());
      expect(original, contains('S_HDMV/PGS'));
      expect(original, contains(latin1.decode(_composition([163, 847]))));
      await controller.update(url, '1', _rect);
      expect(host.writes, ['sub-add', 'sid=3']);
      await controller.clear(keepSource: true);
      expect(host.props['sid'], '1');
      expect(await controller.cacheSidecar(url), path);
      expect(calls, 1);
    });

    test('an error document cannot be loaded as a SUP file', () async {
      body = Uint8List.fromList(utf8.encode('<html>error</html>'));
      expect(await controller.cacheSidecar(url), isNull);
      expect(host.writes, isEmpty);
      expect(calls, 1);
    });

    test('a seek before attachment reopens only the local subtitle', () async {
      await controller.update(url, '1', _rect);
      await controller.afterSeek(const Duration(seconds: 8));
      expect(host.writes, ['sub-add', 'sid=3']);
      await controller.afterSeek(const Duration(seconds: 2));
      await controller.afterSeek(const Duration(seconds: 4));
      host.props['sid'] = '2';
      await controller.afterSeek(Duration.zero);
      expect(host.writes, ['sub-add', 'sid=3', 'sub-reload']);
      expect(calls, 1);
    });

    test(
      'a less aggressive crop can move a previously overlapping cue',
      () async {
        body = _sup([
          [120],
        ]);
        await controller.update(url, '1', _rect);
        expect(host.writes, isEmpty);
        const next = LetterboxCropRect(w: 3840, h: 1760, x: 0, y: 200);
        host.props['video-crop'] = next.videoCrop;
        await controller.update(url, '1', next);
        expect(host.writes, ['sub-add', 'sid=3']);
        expect(calls, 1);
      },
    );

    test('skips dual subtitles, custom positioning and text tracks', () async {
      for (final entry in {
        'secondary-sid': '2',
        'sub-scale': '1.3',
        'sub-pos': '90',
        'blend-subtitles': 'yes',
        'current-tracks/sub/codec': 'subrip',
      }.entries) {
        final old = host.props[entry.key]!;
        host.props[entry.key] = entry.value;
        await controller.update(url, '1', _rect);
        await controller.clear();
        host.props[entry.key] = old;
      }
      expect(calls, 0);
      expect(host.writes, isEmpty);
    });

    for (final replies in const [
      [504, 200],
      [504, 504, 200],
      [504, 504, 504],
      [504, 403],
    ]) {
      test('bounded gateway retries for $replies', () async {
        statuses = replies;
        final work = controller.update(url, '1', _rect);
        await retry.future;
        expect(host.writes, isEmpty);
        resume.complete();
        await work;
        expect(delays, [2, 4].take(replies.length - 1));
        expect(calls, replies.length);
        expect(
          host.writes,
          replies.last == 200 ? ['sub-add', 'sid=3'] : isEmpty,
        );
      });
    }

    test('cancels a 504 retry on deselection', () async {
      statuses = [504, 200];
      final work = controller.update(url, '1', _rect);
      await retry.future;
      await controller.clear();
      resume.complete();
      await work;
      expect(calls, 1);
      expect(host.writes, isEmpty);
    });

    for (final status in [200, 403, 500]) {
      test('no retry or player changes for unusable HTTP $status', () async {
        statuses = [status];
        body = Uint8List(0);
        await controller.update(url, '1', _rect);
        await controller.clear(keepSource: true);
        await controller.update(url, '1', _rect);
        expect(calls, 1);
        expect(host.writes, isEmpty);
      });
    }
  }, skip: !Platform.isLinux);
}
