import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:server_core/server_core.dart';
import 'package:server_silo/server_silo.dart';
import 'package:test/test.dart';

import 'fixture_server.dart';

final _start = DateTime.utc(2026, 12, 6, 12);
var _now = _start;

const _device = DeviceInfo(
  id: 'device-1',
  name: 'Test TV',
  appName: 'Moonfin',
  appVersion: '2.7.0',
);

const _syncPath = '/api/v2/subtitles/4598/sync/stored-17';

SiloMediaServerClient _client(FixtureServer server) =>
    SiloMediaServerClient(
        baseUrl: 'https://silo.example',
        deviceInfo: _device,
        httpClientAdapter: server,
        clock: () => _now,
      )
      ..session.setTokens(
        SiloTokens(
          accessToken: 'access-1',
          refreshToken: 'refresh-1',
          expiresAt: _now.add(const Duration(days: 1)),
          lifetime: const Duration(days: 1),
        ),
      );

/// `SubtitleSyncState` as Silo 1e1826e answers it.
Map<String, dynamic> _state({
  int offsetMs = 0,
  double scale = 1,
  Map<String, dynamic>? job,
}) => {
  'subtitle': {
    'key': 'stored-17',
    'media_file_id': '4598',
    'source': 'downloaded',
    'stored_subtitle_id': '17',
    'language': 'en',
    'format': 'srt',
    'label': 'Movie.2002.1080p.BluRay',
    'timing': {'offset_ms': offsetMs, 'scale': scale},
    'sync': ?job,
  },
};

ResponseBody _json(int status, Object body, {String? etag}) =>
    ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: ['application/json'],
        'etag': ?(etag == null ? null : [etag]),
      },
    );

void main() {
  setUp(() => _now = _start);

  group('status', () {
    test('available and allowed can sync, sidecars only when external', () async {
      final server = FixtureServer({
        '/api/v2/subtitles/sync/status': (_) => _json(200, {
          'state': 'available',
          'allowed': true,
          'auto_sync': true,
          'external': false,
          'revision': 'r1',
        }),
      });

      final status = await _client(server).subtitleSyncApi.status();

      expect(status.canSync, isTrue);
      expect(status.canSyncKey('stored-17'), isTrue);
      expect(status.canSyncKey('external-1f0e'), isFalse);
    });

    test('off when disabled, not allowed, missing or unavailable', () async {
      expect(
        SiloSubtitleSyncStatus.fromJson({
          'state': 'disabled',
          'allowed': true,
        }).canSync,
        isFalse,
      );
      expect(
        SiloSubtitleSyncStatus.fromJson({
          'state': 'available',
          'allowed': false,
        }).canSync,
        isFalse,
      );
      final missing = await _client(FixtureServer({})).subtitleSyncApi.status();
      expect(missing.canSync, isFalse);
      final unavailable = await _client(
        FixtureServer({
          '/api/v2/subtitles/sync/status': (_) => FixtureServer.problem(
            503,
            'dependency_unavailable',
            'Subtitle sync is off',
          ),
        }),
      ).subtitleSyncApi.status();
      expect(unavailable.canSync, isFalse);
    });

    test('is kept for a minute, and forgotten on request', () async {
      final server = FixtureServer({
        '/api/v2/subtitles/sync/status': (_) =>
            _json(200, {'state': 'available', 'allowed': true}),
      });
      final api = _client(server).subtitleSyncApi;

      await Future.wait([api.status(), api.status()]);
      expect(server.requests, hasLength(1));
      _now = _now.add(const Duration(seconds: 50));
      await api.status();
      expect(server.requests, hasLength(1));
      _now = _now.add(const Duration(seconds: 20));
      await api.status();
      expect(server.requests, hasLength(2));
      // As after a profile change.
      api.forgetStatus();
      await api.status();
      expect(server.requests, hasLength(3));
    });
  });

  group('a subtitle', () {
    test('reads its timing, job and validator', () async {
      final server = FixtureServer({
        _syncPath: (_) => _json(
          200,
          _state(
            offsetMs: 1200,
            job: {
              'id': '9',
              'status': 'running',
              'trigger': 'manual',
              'phase': 'analyzing',
              'progress': 0.4,
              'confidence': null,
              'created_at': '2026-12-06T12:00:00Z',
              'finished_at': null,
            },
          ),
          etag: '"t1"',
        ),
      });

      final state = await _client(server).subtitleSyncApi.get(
        '4598',
        'stored-17',
      );

      expect(state.timing.offsetMs, 1200);
      expect(state.timing.isOriginal, isFalse);
      expect(state.job?.isActive, isTrue);
      expect(state.job?.phase, 'analyzing');
      expect(state.job?.progress, 0.4);
      expect(state.etag, '"t1"');
    });

    test('a sync posts to the subtitle', () async {
      final server = FixtureServer({
        _syncPath: (_) => _json(
          202,
          _state(
            job: {
              'id': '9',
              'status': 'pending',
              'trigger': 'manual',
              'phase': 'queued',
              'confidence': null,
              'created_at': '2026-12-06T12:00:00Z',
              'finished_at': null,
            },
          ),
        ),
      });

      final state = await _client(server).subtitleSyncApi.start(
        '4598',
        'stored-17',
      );

      expect(server.requests.single.method, 'POST');
      expect(state.job?.status, 'pending');
    });

    test('a reset sends the original timing with the validator', () async {
      final server = FixtureServer({
        '$_syncPath/timing': (_) => _json(200, _state(), etag: '"t2"'),
      });

      final state = await _client(server).subtitleSyncApi.reset(
        '4598',
        'stored-17',
        etag: '"t1"',
      );

      final request = server.requests.single;
      expect(request.method, 'PUT');
      expect(request.headers['If-Match'], '"t1"');
      expect(request.data, {'offset_ms': 0, 'scale': 1.0});
      expect(state.timing.isOriginal, isTrue);
    });

    test('a stale validator is read again and the reset sent once more', () async {
      var puts = 0;
      final server = FixtureServer({
        _syncPath: (_) => _json(200, _state(offsetMs: 900), etag: '"t3"'),
        '$_syncPath/timing': (options) => ++puts == 1
            ? FixtureServer.problem(412, 'precondition_failed', 'Stale')
            : _json(200, _state(), etag: '"t4"'),
      });

      final state = await _client(server).subtitleSyncApi.reset(
        '4598',
        'stored-17',
        etag: '"t1"',
      );

      expect(state.timing.isOriginal, isTrue);
      expect(
        server.requests
            .where((r) => r.method == 'PUT')
            .map((r) => r.headers['If-Match']),
        ['"t1"', '"t3"'],
      );
    });
  });
}
