import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/services/sponsorblock_service.dart';

/// Answers like SponsorBlock's hash prefix endpoint, with a second video that
/// shares the prefix.
class _PrefixAnswer implements HttpClientAdapter {
  final List<Uri> requested = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requested.add(options.uri);
    final body = [
      {
        'videoID': 'otherVideo1',
        'segments': [
          {'segment': [0, 5], 'category': 'sponsor', 'UUID': 'x'},
        ],
      },
      {
        'videoID': 'dQw4w9WgXcQ',
        'segments': [
          {'segment': [10, 20], 'category': 'intro', 'UUID': 'a'},
        ],
      },
    ];
    return ResponseBody.fromString(jsonEncode(body), 200, headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    });
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  test('sends only a hash prefix and keeps the requested video', () async {
    final adapter = _PrefixAnswer();
    final service = SponsorBlockService(dio: Dio()..httpClientAdapter = adapter);

    final segments = await service.fetchSegments(
      'dQw4w9WgXcQ',
      categories: {'intro', 'sponsor'},
    );

    final prefix = sha256
        .convert(utf8.encode('dQw4w9WgXcQ'))
        .toString()
        .substring(0, 4);
    expect(adapter.requested.single.path, '/api/skipSegments/$prefix');
    expect(segments.map((s) => s.category), ['intro']);
    expect(segments.single.start, const Duration(seconds: 10));
  });

  group('SponsorBlockSkipper', () {
    late SponsorBlockSkipper skipper;
    late StreamController<Duration> positions;
    late List<int> seeks;

    setUp(() {
      skipper = SponsorBlockSkipper(
        service: SponsorBlockService(
          dio: Dio()..httpClientAdapter = _PrefixAnswer(),
        ),
      );
      positions = StreamController.broadcast(sync: true);
      seeks = [];
    });

    Future<void> seek(Duration position) async => seeks.add(position.inSeconds);

    void playTo(int seconds) => positions.add(Duration(seconds: seconds));

    test('jumps to the end of a listed part, once', () async {
      await skipper.start('dQw4w9WgXcQ', positions.stream, seek);
      playTo(9);
      expect(seeks, isEmpty);
      playTo(12);
      await pumpEventQueue();
      playTo(13);
      expect(seeks, [20]);
    });

    test('drops the trailer before it', () async {
      final first = skipper.start('dQw4w9WgXcQ', positions.stream, seek);
      await skipper.start(null, positions.stream, seek);
      await first;
      playTo(12);
      expect(seeks, isEmpty);
      expect(positions.hasListener, isFalse);
    });

    test('goes on after a seek that failed', () async {
      await skipper.start('dQw4w9WgXcQ', positions.stream, (position) async {
        await seek(position);
        throw StateError('no video');
      });
      playTo(12);
      await pumpEventQueue();
      playTo(5);
      playTo(12);
      expect(seeks, [20, 20]);
    });
  });
}
