import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:server_core/server_core.dart';
import 'package:server_silo/server_silo.dart';
import 'package:test/test.dart';

import 'fixture_server.dart';

final _now = DateTime.utc(2026, 12, 5, 12);

const _device = DeviceInfo(
  id: 'own device/1',
  name: 'Test Mac',
  appName: 'Moonfin for macOS',
  appVersion: '2.7.0',
);

const _capabilitiesPath = '/api/v2/admin/sessions/command-capabilities';
const _sessionsPath = '/api/v2/admin/sessions';

SiloMediaServerClient _client(FixtureServer server) =>
    SiloMediaServerClient(
        baseUrl: 'https://silo.example',
        deviceInfo: _device,
        platform: 'macOS',
        httpClientAdapter: server,
        clock: () => _now,
      )
      ..session.setTokens(
        SiloTokens(
          accessToken: 'access',
          refreshToken: 'refresh',
          expiresAt: _now.add(const Duration(hours: 1)),
          lifetime: const Duration(hours: 1),
        ),
      );

ResponseBody Function(RequestOptions) _json(Object body, [int status = 200]) =>
    (_) => FixtureServer.json(status, jsonEncode(body));

ResponseBody Function(RequestOptions) _capabilities(List<String> actions) =>
    _json({
      'available': true,
      'actions': actions,
      'sequenced_commands': true,
      'terminate_revokes_authority': actions.contains('terminate'),
    });

Map<String, dynamic> _row({
  String id = 's-1',
  bool lane = true,
  bool paused = false,
  String? deviceId = 'tv-1',
}) => {
  'session_id': id,
  'user_id': '7',
  'username': 'alice',
  'profile_id': 'p-1',
  'profile_name': 'Alice',
  'media_item_id': 'movie-imdb-tt0000001',
  'media_title': 'The Film',
  'media_type': 'movie',
  'poster_url': '/api/v2/artwork/abc?sig=1',
  'file_duration': 3600,
  'position_seconds': 100.0,
  'position_updated_at': _now
      .subtract(const Duration(seconds: 10))
      .toIso8601String(),
  'is_paused': paused,
  'has_playback_control': lane,
  'client_name': 'Silo Web',
  'client_label': 'Silo Web 1.2',
  'client_version': '1.2.0',
  'device_id': ?deviceId,
  'device_platform': 'Chrome',
};

Map<String, dynamic> _bodyOf(RequestOptions request) =>
    Map<String, dynamic>.from(request.data as Map);

void main() {
  group('getSessions', () {
    test('maps a row to the shape the remote reads', () async {
      final server = FixtureServer({
        _capabilitiesPath: _capabilities([
          'pause',
          'resume',
          'stop',
          'message',
          'seek',
          'set_volume',
          'set_subtitle_track',
          'future_action',
        ]),
        _sessionsPath: _json({
          'items': [_row()],
          'page': {'has_more': false},
        }),
      });
      final sessions = await _client(server).sessionApi.getSessions();
      expect(sessions, hasLength(1));
      final session = sessions.single;
      expect(session['Id'], 's-1');
      expect(session['DeviceId'], 'tv-1');
      expect(session['UserName'], 'Alice');
      expect(session['Client'], 'Silo Web 1.2');
      expect(session['SupportsRemoteControl'], isTrue);
      expect(session['SupportsMediaControl'], isFalse);
      expect(session['SupportedCommands'], ['DisplayMessage', 'SetVolume']);
      expect(session[sessionPlaystateCommandsKey], [
        'Pause',
        'Unpause',
        'Seek',
        'Stop',
      ]);
      final nowPlaying = session['NowPlayingItem'] as Map;
      expect(nowPlaying['Id'], 'movie-imdb-tt0000001');
      expect(nowPlaying['Name'], 'The Film');
      expect(nowPlaying['RunTimeTicks'], 3600 * 10000000);
      expect(
        nowPlaying[sessionNowPlayingImageUrlKey],
        'https://silo.example/api/v2/artwork/abc?sig=1',
      );
      // Playing: advanced by the ten seconds since it was observed.
      expect((session['PlayState'] as Map)['PositionTicks'], 110 * 10000000);
    });

    test('a paused session keeps its reported position', () async {
      final server = FixtureServer({
        _capabilitiesPath: _capabilities(['pause', 'resume', 'stop']),
        _sessionsPath: _json({
          'items': [_row(paused: true)],
          'page': {'has_more': false},
        }),
      });
      final session = (await _client(server).sessionApi.getSessions()).single;
      expect((session['PlayState'] as Map)['PositionTicks'], 100 * 10000000);
      expect((session['PlayState'] as Map)['IsPaused'], isTrue);
    });

    test('without a control lane only stop is offered', () async {
      final server = FixtureServer({
        _capabilitiesPath: _capabilities([
          'pause',
          'resume',
          'stop',
          'message',
        ]),
        _sessionsPath: _json({
          'items': [_row(lane: false)],
          'page': {'has_more': false},
        }),
      });
      final session = (await _client(server).sessionApi.getSessions()).single;
      expect(session[sessionPlaystateCommandsKey], ['Stop']);
      expect(session['SupportedCommands'], isEmpty);
    });

    test("this device's own playback carries Moonfin's device id", () async {
      final server = FixtureServer({
        _capabilitiesPath: _capabilities(['stop']),
        _sessionsPath: _json({
          'items': [_row(deviceId: siloDeviceId(_device.id))],
          'page': {'has_more': false},
        }),
      });
      final session = (await _client(server).sessionApi.getSessions()).single;
      expect(session['DeviceId'], _device.id);
    });

    test('reads every page and stops on a repeated cursor', () async {
      final server = FixtureServer({
        _capabilitiesPath: _capabilities(['stop']),
        _sessionsPath: (request) {
          final cursor = request.uri.queryParameters['cursor'];
          return FixtureServer.json(
            200,
            jsonEncode({
              'items': [_row(id: cursor == null ? 's-1' : 's-2')],
              'page': {'has_more': true, 'next_cursor': 'c-1'},
            }),
          );
        },
      });
      final sessions = await _client(server).sessionApi.getSessions();
      expect(sessions.map((s) => s['Id']), ['s-1', 's-2']);
    });

    test('a login that is not an administrator sees none', () async {
      final server = FixtureServer({
        _capabilitiesPath: (_) =>
            FixtureServer.problem(403, 'forbidden', 'Administrators only'),
      });
      final sessions = await _client(server).sessionApi.getSessions();
      expect(sessions, isEmpty);
      expect(
        server.requests.where((r) => r.uri.path == _sessionsPath),
        isEmpty,
      );
    });
  });

  group('commands', () {
    test('pause, resume and stop send a sequenced identity', () async {
      final server = FixtureServer({
        _capabilitiesPath: _capabilities(['pause', 'resume', 'stop']),
        '$_sessionsPath/s-1/pause': _json({}, 202),
        '$_sessionsPath/s-1/resume': _json({}, 202),
        '$_sessionsPath/s-1/stop': _json({}, 202),
      });
      final api = _client(server).sessionApi;
      await api.sendPlayStateCommand('s-1', 'Pause');
      await api.sendPlayStateCommand('s-1', 'Unpause');
      await api.sendPlayStateCommand('s-1', 'Stop');
      final posts = server.requests.where((r) => r.method == 'POST').toList();
      expect(posts.map((r) => r.uri.path.split('/').last), [
        'pause',
        'resume',
        'stop',
      ]);
      final bodies = posts.map(_bodyOf).toList();
      for (final body in bodies) {
        expect(body['command_id'], matches(RegExp(r'^[0-9a-f-]{36}$')));
      }
      expect(bodies.map((b) => b['command_id']).toSet(), hasLength(3));
      final sequences = bodies.map((b) => b['sequence'] as int).toList();
      expect(sequences[0], _now.millisecondsSinceEpoch);
      expect(sequences[1], sequences[0] + 1);
      expect(sequences[2], sequences[1] + 1);
    });

    test('seek and volume send Silo units', () async {
      final server = FixtureServer({
        _capabilitiesPath: _capabilities(['seek', 'set_volume']),
        '$_sessionsPath/s-1/seek': _json({}, 202),
        '$_sessionsPath/s-1/set_volume': _json({}, 202),
      });
      final api = _client(server).sessionApi;
      await api.sendPlayStateCommand(
        's-1',
        'Seek',
        seekPositionTicks: 905000000,
      );
      await api.sendGeneralCommand(
        's-1',
        'SetVolume',
        arguments: {'Volume': '40'},
      );
      final posts = server.requests.where((r) => r.method == 'POST').toList();
      expect(_bodyOf(posts[0])['position_seconds'], 90.5);
      expect(_bodyOf(posts[1])['volume'], 0.4);
    });

    test('a message carries its title', () async {
      final server = FixtureServer({
        _capabilitiesPath: _capabilities(['message']),
        '$_sessionsPath/s-1/message': _json({}, 202),
      });
      await _client(server).sessionApi.sendGeneralCommand(
        's-1',
        'DisplayMessage',
        arguments: {'Header': 'Admin', 'Text': 'Bedtime'},
      );
      final body = _bodyOf(server.requests.last);
      expect(body['message'], 'Bedtime');
      expect(body['title'], 'Admin');
    });

    test('an action the server does not list is refused locally', () async {
      final server = FixtureServer({
        _capabilitiesPath: _capabilities(['pause', 'resume', 'stop']),
      });
      final api = _client(server).sessionApi;
      await expectLater(
        api.sendPlayStateCommand('s-1', 'Seek', seekPositionTicks: 0),
        throwsUnsupportedError,
      );
      await expectLater(
        api.sendPlayStateCommand('s-1', 'NextTrack'),
        throwsUnsupportedError,
      );
      expect(server.requests.where((r) => r.method == 'POST'), isEmpty);
    });

    test('a stale refusal retries above the latest sequence', () async {
      final latest = _now.millisecondsSinceEpoch + 5000;
      var calls = 0;
      final server = FixtureServer({
        _capabilitiesPath: _capabilities(['pause']),
        '$_sessionsPath/s-1/pause': (_) {
          calls++;
          if (calls == 1) {
            return ResponseBody.fromString(
              jsonEncode({'status': 409, 'title': 'stale'}),
              409,
              headers: {
                Headers.contentTypeHeader: ['application/problem+json'],
                'X-Silo-Latest-Sequence': ['$latest'],
              },
            );
          }
          return FixtureServer.json(202, '{}');
        },
      });
      await _client(server).sessionApi.sendPlayStateCommand('s-1', 'Pause');
      final posts = server.requests.where((r) => r.method == 'POST').toList();
      expect(posts, hasLength(2));
      expect(_bodyOf(posts[1])['sequence'], latest + 1);
      expect(
        _bodyOf(posts[1])['command_id'],
        isNot(_bodyOf(posts[0])['command_id']),
      );
    });

    test('an unknown outcome repeats the same identity', () async {
      var calls = 0;
      final server = FixtureServer({
        _capabilitiesPath: _capabilities(['pause', 'stop']),
        '$_sessionsPath/s-1/pause': (_) => ++calls == 1
            ? FixtureServer.problem(503, 'unavailable', 'No reply')
            : FixtureServer.json(200, '{}'),
        '$_sessionsPath/s-1/stop': _json({}, 202),
      });
      final api = _client(server).sessionApi;
      await expectLater(
        api.sendPlayStateCommand('s-1', 'Pause'),
        throwsA(isA<DioException>()),
      );
      await api.sendPlayStateCommand('s-1', 'Pause');
      await api.sendPlayStateCommand('s-1', 'Stop');
      final bodies = server.requests
          .where((r) => r.method == 'POST')
          .map(_bodyOf)
          .toList();
      expect(bodies[1]['command_id'], bodies[0]['command_id']);
      expect(bodies[1]['sequence'], bodies[0]['sequence']);
      expect(bodies[2]['command_id'], isNot(bodies[0]['command_id']));
      expect(bodies[2]['sequence'], greaterThan(bodies[0]['sequence'] as int));
    });
  });
}
