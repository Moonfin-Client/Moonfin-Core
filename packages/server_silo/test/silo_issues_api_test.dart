import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:server_core/server_core.dart';
import 'package:server_silo/server_silo.dart';
import 'package:test/test.dart';

import 'fixture_server.dart';

final _now = DateTime.utc(2026, 12, 5, 12);

const _device = DeviceInfo(
  id: 'device-1',
  name: 'Test TV',
  appName: 'Moonfin',
  appVersion: '2.7.0',
);

/// `GET /issues/status` as Silo 95df9d7ae answers it (schema
/// `IssueFeatureStatus`).
Map<String, dynamic> _status({
  String state = 'available',
  bool allowed = true,
  bool shared = false,
}) => {
  'state': state,
  'allowed': allowed,
  'categories': ['video', 'audio', 'subtitles', 'metadata', 'version', 'other'],
  'comments_supported': true,
  'shared_with_tracker': shared,
  'tracker_categories': <String>[],
  'comments_shared_with_tracker': false,
};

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
          expiresAt: _now.add(const Duration(hours: 1)),
          lifetime: const Duration(hours: 1),
        ),
      );

Future<SiloIssueReportFailure> _failureOf(
  ResponseBody Function(RequestOptions) answer,
) async {
  final server = FixtureServer({'/api/v2/issues': answer});
  try {
    await _client(server).issuesApi.create(
      submissionId: 'sub-12345678',
      kind: 'movie',
      contentId: 'movie-imdb-tt0000001',
      category: 'video',
    );
  } on SiloIssueReportError catch (e) {
    return e.failure;
  }
  fail('create did not throw');
}

void main() {
  group('status', () {
    test('reads the categories and the tracker notice', () async {
      final server = FixtureServer({
        '/api/v2/issues/status': (_) =>
            FixtureServer.json(200, jsonEncode(_status(shared: true))),
      });

      final status = await _client(server).issuesApi.status();

      expect(status.canReport, isTrue);
      expect(status.categories, [
        'video',
        'audio',
        'subtitles',
        'metadata',
        'version',
        'other',
      ]);
      expect(status.sharedWithTracker, isTrue);
      expect(status.sharesWithTracker('audio'), isTrue);
    });

    test('the tracker notice follows tracker_categories', () {
      final status = SiloIssueStatus.fromJson({
        ..._status(shared: true),
        'tracker_categories': ['video', 'subtitles'],
      });

      expect(status.sharesWithTracker('video'), isTrue);
      expect(status.sharesWithTracker('audio'), isFalse);
      expect(
        SiloIssueStatus.fromJson({
          ..._status(),
          'tracker_categories': ['video'],
        }).sharesWithTracker('video'),
        isFalse,
      );
    });

    test('reporting is off when disabled or not allowed', () {
      expect(
        SiloIssueStatus.fromJson(_status(state: 'disabled')).canReport,
        isFalse,
      );
      expect(
        SiloIssueStatus.fromJson(_status(allowed: false)).canReport,
        isFalse,
      );
    });

    test('leaves out categories Moonfin has no label for', () {
      Map<String, dynamic> withCategories(List<Object?> categories) =>
          _status()..['categories'] = categories;

      final status = SiloIssueStatus.fromJson(
        withCategories(['video', 'playback', 42, 'other']),
      );
      expect(status.categories, ['video', 'other']);
      expect(
        SiloIssueStatus.fromJson(withCategories(['playback'])).canReport,
        isFalse,
      );
    });

    test('a Silo without issues answers off', () async {
      final status = await _client(FixtureServer({})).issuesApi.status();
      expect(status.canReport, isFalse);
    });
  });

  group('create', () {
    test('posts the target, category and description', () async {
      final server = FixtureServer({
        '/api/v2/issues': (_) => FixtureServer.json(201, '{"id": "r1"}'),
      });

      await _client(server).issuesApi.create(
        submissionId: 'sub-12345678',
        kind: 'episode',
        contentId: 'episode-imdb-tt1641384-1-3',
        category: 'audio',
        description: '  Out of sync  ',
      );

      final request = server.requests.single;
      expect(request.method, 'POST');
      expect(request.data, {
        'submission_id': 'sub-12345678',
        'target': {'kind': 'episode', 'content_id': 'episode-imdb-tt1641384-1-3'},
        'category': 'audio',
        'description': 'Out of sync',
      });
    });

    test('leaves out an empty description', () async {
      final server = FixtureServer({
        '/api/v2/issues': (_) => FixtureServer.json(201, '{"id": "r1"}'),
      });

      await _client(server).issuesApi.create(
        submissionId: 'sub-12345678',
        kind: 'movie',
        contentId: 'movie-imdb-tt0000001',
        category: 'video',
        description: '   ',
      );

      expect(
        (server.requests.single.data as Map).containsKey('description'),
        isFalse,
      );
    });

    test('names why Silo refused it', () async {
      expect(
        await _failureOf(
          (_) => FixtureServer.problem(404, 'not_found', 'Not found.'),
        ),
        SiloIssueReportFailure.unavailable,
      );
      expect(
        await _failureOf(
          (_) => FixtureServer.problem(409, 'capability_disabled', 'Off.'),
        ),
        SiloIssueReportFailure.disabled,
      );
      expect(
        await _failureOf(
          (_) => FixtureServer.problem(429, 'rate_limited', 'Too many open.'),
        ),
        SiloIssueReportFailure.quota,
      );
      expect(
        await _failureOf(
          (_) => ResponseBody.fromString(
            jsonEncode({
              'type': 'https://siloserver.org/docs/api/v2/problems/rate_limited',
              'title': 'Rate limited',
              'status': 429,
              'detail': 'Too many today.',
            }),
            429,
            headers: {
              Headers.contentTypeHeader: ['application/problem+json'],
              'retry-after': ['3600'],
            },
          ),
        ),
        SiloIssueReportFailure.later,
      );
      expect(
        await _failureOf(
          (_) => FixtureServer.problem(409, 'conflict', 'Reused id.'),
        ),
        SiloIssueReportFailure.other,
      );
    });
  });
}
