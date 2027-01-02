import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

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

SiloMediaServerClient _client(
  FixtureServer server, {
  DateTime Function()? clock,
}) =>
    SiloMediaServerClient(
        baseUrl: 'https://silo.example',
        deviceInfo: _device,
        platform: 'macOS',
        httpClientAdapter: server,
        clock: clock ?? () => _now,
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

List<RequestOptions> _posts(FixtureServer server) =>
    server.requests.where((r) => r.method == 'POST').toList();

ResponseBody Function(RequestOptions) _listing(
  List<Map<String, dynamic>> Function() rows,
) =>
    (_) => FixtureServer.json(
      200,
      jsonEncode({
        'items': rows(),
        'page': {'has_more': false},
      }),
    );

/// A [FixtureServer] that holds answers to [heldPath] until [release].
class _HeldServer extends FixtureServer {
  _HeldServer(super.routes, this.heldPath);

  final String heldPath;
  final _held = Completer<void>();

  void release() => _held.complete();

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (options.uri.path == heldPath) {
      requests.add(options);
      await _held.future;
      return routes[heldPath]!(options);
    }
    return super.fetch(options, requestStream, cancelFuture);
  }
}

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

    test('stops paging after maxPages', () async {
      var page = 0;
      final server = FixtureServer({
        _capabilitiesPath: _capabilities(['stop']),
        _sessionsPath: (_) {
          page++;
          return FixtureServer.json(
            200,
            jsonEncode({
              'items': [_row(id: 's-$page')],
              'page': {'has_more': true, 'next_cursor': 'c-$page'},
            }),
          );
        },
      });
      final sessions = await _client(server).sessionApi.getSessions();
      expect(sessions, hasLength(SiloSessionApi.maxPages));
      expect(page, SiloSessionApi.maxPages);
    });

    test('a poster on another origin is left out', () async {
      final server = FixtureServer({
        _capabilitiesPath: _capabilities(['stop']),
        _sessionsPath: _listing(
          () => [
            _row(id: 's-1')..['poster_url'] = 'https://elsewhere.example/a.jpg',
            _row(id: 's-2')
              ..['poster_url'] = 'https://silo.example/api/v2/artwork/b?sig=2',
          ],
        ),
      });
      final sessions = await _client(server).sessionApi.getSessions();
      Object? poster(int i) =>
          (sessions[i]['NowPlayingItem'] as Map)[sessionNowPlayingImageUrlKey];
      expect(poster(0), isNull);
      expect(poster(1), 'https://silo.example/api/v2/artwork/b?sig=2');
    });

    test('a session says whether it can be terminated', () async {
      Future<Map<String, dynamic>> session(List<String> actions) async {
        final server = FixtureServer({
          _capabilitiesPath: _capabilities(actions),
          _sessionsPath: _listing(() => [_row(lane: false)]),
        });
        return (await _client(server).sessionApi.getSessions()).single;
      }

      final terminable = await session(['terminate']);
      expect(terminable[sessionCanTerminateKey], isTrue);
      expect(terminable['SupportsRemoteControl'], isTrue);
      expect((await session(['stop']))[sessionCanTerminateKey], isFalse);
    });

    test('stops paging once Silo says there are no more', () async {
      final server = FixtureServer({
        _capabilitiesPath: _capabilities(['stop']),
        _sessionsPath: (request) {
          final cursor = request.uri.queryParameters['cursor'];
          return FixtureServer.json(
            200,
            jsonEncode({
              'items': [_row(id: cursor == null ? 's-1' : 's-2')],
              'page': cursor == null
                  ? {'has_more': true, 'next_cursor': 'c-1'}
                  : {'has_more': false, 'next_cursor': 'c-2'},
            }),
          );
        },
      });
      final sessions = await _client(server).sessionApi.getSessions();
      expect(sessions.map((s) => s['Id']), ['s-1', 's-2']);
      expect(
        server.requests.where((r) => r.uri.path == _sessionsPath),
        hasLength(2),
      );
    });

    test('activeWithinSeconds leaves out sessions not updated since', () async {
      final server = FixtureServer({
        _capabilitiesPath: _capabilities(['stop']),
        _sessionsPath: _listing(
          () => [
            {
              ..._row(id: 'recent'),
              'updated_at': _now
                  .subtract(const Duration(seconds: 30))
                  .toIso8601String(),
            },
            {
              ..._row(id: 'idle'),
              'updated_at': _now
                  .subtract(const Duration(minutes: 10))
                  .toIso8601String(),
            },
          ],
        ),
      });
      final api = _client(server).sessionApi;
      final active = await api.getSessions(activeWithinSeconds: 60);
      expect(active.map((s) => s['Id']), ['recent']);
      final all = await api.getSessions();
      expect(all.map((s) => s['Id']), ['recent', 'idle']);
    });

    test("sessions name the server they're on", () async {
      final server = FixtureServer({
        _capabilitiesPath: _capabilities(['stop']),
        _sessionsPath: _listing(() => [_row()]),
      });
      final session = (await _client(server).sessionApi.getSessions()).single;
      expect(session['ServerId'], 'https://silo.example');
    });

    test('a refusal is not kept, so a later administrator sees all', () async {
      var refuse = true;
      final server = FixtureServer({
        _capabilitiesPath: (_) => refuse
            ? FixtureServer.problem(403, 'forbidden', 'Administrators only')
            : _capabilities(['stop'])(RequestOptions()),
        _sessionsPath: _listing(() => [_row()]),
      });
      final api = _client(server).sessionApi;
      expect(await api.getSessions(), isEmpty);
      refuse = false;
      expect(await api.getSessions(), hasLength(1));
    });

    test('forget drops the kept capabilities', () async {
      final server = FixtureServer({
        _capabilitiesPath: _capabilities(['stop']),
      });
      final api = _client(server).sessionApi;
      await api.commandCapabilities();
      await api.commandCapabilities();
      api.forget();
      await api.commandCapabilities();
      expect(
        server.requests.where((r) => r.uri.path == _capabilitiesPath),
        hasLength(2),
      );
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

    test('another command in between drops a kept identity', () async {
      var calls = 0;
      final server = FixtureServer({
        _capabilitiesPath: _capabilities(['pause', 'message']),
        '$_sessionsPath/s-1/pause': (_) => ++calls == 1
            ? FixtureServer.problem(503, 'unavailable', 'No reply')
            : FixtureServer.json(200, '{}'),
        '$_sessionsPath/s-1/message': _json({}, 202),
      });
      final api = _client(server).sessionApi;
      await expectLater(
        api.sendPlayStateCommand('s-1', 'Pause'),
        throwsA(isA<DioException>()),
      );
      await api.sendMessage('s-1', 'Hello');
      await api.sendPlayStateCommand('s-1', 'Pause');
      final bodies = _posts(server).map(_bodyOf).toList();
      expect(bodies[2]['command_id'], isNot(bodies[0]['command_id']));
      expect(bodies[2]['sequence'], greaterThan(bodies[1]['sequence'] as int));
    });

    test('a message repeated after another command is a new one', () async {
      var calls = 0;
      final server = FixtureServer({
        _capabilitiesPath: _capabilities(['pause', 'message']),
        '$_sessionsPath/s-1/message': (_) => ++calls == 1
            ? FixtureServer.problem(503, 'unavailable', 'No reply')
            : FixtureServer.json(202, '{}'),
        '$_sessionsPath/s-1/pause': _json({}, 202),
      });
      final api = _client(server).sessionApi;
      await expectLater(
        api.sendMessage('s-1', 'Hello'),
        throwsA(isA<DioException>()),
      );
      await api.sendPlayStateCommand('s-1', 'Pause');
      await api.sendMessage('s-1', 'Hello');
      final bodies = _posts(server).map(_bodyOf).toList();
      expect(bodies[2]['command_id'], isNot(bodies[0]['command_id']));
      expect(bodies[2]['sequence'], greaterThan(bodies[1]['sequence'] as int));
    });

    test('a kept identity expires', () async {
      var now = _now;
      var calls = 0;
      final server = FixtureServer({
        _capabilitiesPath: _capabilities(['pause']),
        '$_sessionsPath/s-1/pause': (_) => ++calls == 1
            ? FixtureServer.problem(503, 'unavailable', 'No reply')
            : FixtureServer.json(202, '{}'),
      });
      final api = _client(server, clock: () => now).sessionApi;
      await expectLater(
        api.sendPlayStateCommand('s-1', 'Pause'),
        throwsA(isA<DioException>()),
      );
      now = now.add(SiloSessionApi.unsettledLifetime);
      await api.sendPlayStateCommand('s-1', 'Pause');
      final bodies = _posts(server).map(_bodyOf).toList();
      expect(bodies[1]['command_id'], isNot(bodies[0]['command_id']));
    });

    test('a play state change since the failure drops kept identities', () async {
      var paused = false;
      var calls = 0;
      final server = FixtureServer({
        _capabilitiesPath: _capabilities(['pause']),
        _sessionsPath: _listing(() => [_row(paused: paused)]),
        '$_sessionsPath/s-1/pause': (_) => ++calls == 1
            ? FixtureServer.problem(503, 'unavailable', 'No reply')
            : FixtureServer.json(202, '{}'),
      });
      final api = _client(server).sessionApi;
      await api.getSessions();
      await expectLater(
        api.sendPlayStateCommand('s-1', 'Pause'),
        throwsA(isA<DioException>()),
      );
      paused = true;
      await api.getSessions();
      await api.sendPlayStateCommand('s-1', 'Pause');
      final bodies = _posts(server).map(_bodyOf).toList();
      expect(bodies[1]['command_id'], isNot(bodies[0]['command_id']));
    });

    test('commands to one session reach Silo in order', () async {
      final server = _HeldServer({
        _capabilitiesPath: _capabilities(['pause', 'stop']),
        '$_sessionsPath/s-1/pause': _json({}, 202),
        '$_sessionsPath/s-1/stop': _json({}, 202),
      }, '$_sessionsPath/s-1/pause');
      final api = _client(server).sessionApi;
      final pause = api.sendPlayStateCommand('s-1', 'Pause');
      final stop = api.sendPlayStateCommand('s-1', 'Stop');
      while (_posts(server).isEmpty) {
        await Future<void>.delayed(const Duration(milliseconds: 5));
      }
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(_posts(server).map((r) => r.uri.path.split('/').last), ['pause']);
      server.release();
      await Future.wait([pause, stop]);
      final posts = _posts(server);
      expect(posts.map((r) => r.uri.path.split('/').last), ['pause', 'stop']);
      expect(
        _bodyOf(posts[1])['sequence'] as int,
        greaterThan(_bodyOf(posts[0])['sequence'] as int),
      );
    });

    test('stale refusals give up after a few allocations', () async {
      final server = FixtureServer({
        _capabilitiesPath: _capabilities(['pause']),
        '$_sessionsPath/s-1/pause': (request) => ResponseBody.fromString(
          jsonEncode({'status': 409, 'title': 'stale'}),
          409,
          headers: {
            Headers.contentTypeHeader: ['application/problem+json'],
            'X-Silo-Latest-Sequence': [
              '${(_bodyOf(request)['sequence'] as int) + 10}',
            ],
          },
        ),
      });
      await expectLater(
        _client(server).sessionApi.sendPlayStateCommand('s-1', 'Pause'),
        throwsA(isA<DioException>()),
      );
      expect(_posts(server), hasLength(SiloSessionApi.maxStaleRetries + 1));
    });

    test('a player that refuses the command is reported', () async {
      final server = FixtureServer({
        _capabilitiesPath: _capabilities(['set_volume']),
        '$_sessionsPath/s-1/set_volume': _json({
          'outcome': 'applied',
          'delivery': 'rejected',
        }, 202),
      });
      await expectLater(
        _client(server).sessionApi.sendGeneralCommand(
          's-1',
          'SetVolume',
          arguments: {'Volume': '40'},
        ),
        throwsA(
          isA<SiloCommandRejected>().having(
            (e) => e.action,
            'action',
            'set_volume',
          ),
        ),
      );
    });

    test('terminate needs the action and sends only a reason', () async {
      final server = FixtureServer({
        _capabilitiesPath: _capabilities(['stop', 'terminate']),
        '$_sessionsPath/s-1/terminate': _json({'authority_revoked': true}),
      });
      await _client(
        server,
      ).sessionApi.terminateSession('s-1', reason: 'Bedtime');
      expect(_bodyOf(_posts(server).single), {'reason': 'Bedtime'});

      final without = FixtureServer({
        _capabilitiesPath: _capabilities(['stop']),
      });
      await expectLater(
        _client(without).sessionApi.terminateSession('s-1'),
        throwsUnsupportedError,
      );
      expect(_posts(without), isEmpty);
    });

    test('terminate waits for a command already on its way', () async {
      final server = _HeldServer({
        _capabilitiesPath: _capabilities(['pause', 'terminate']),
        '$_sessionsPath/s-1/pause': _json({}, 202),
        '$_sessionsPath/s-1/terminate': _json({'authority_revoked': true}),
      }, '$_sessionsPath/s-1/pause');
      final api = _client(server).sessionApi;
      final pause = api.sendPlayStateCommand('s-1', 'Pause');
      final terminate = api.terminateSession('s-1');
      while (_posts(server).isEmpty) {
        await Future<void>.delayed(const Duration(milliseconds: 5));
      }
      await Future<void>.delayed(const Duration(milliseconds: 50));
      expect(_posts(server).map((r) => r.uri.path.split('/').last), ['pause']);
      server.release();
      await Future.wait([pause, terminate]);
      expect(_posts(server).map((r) => r.uri.path.split('/').last), [
        'pause',
        'terminate',
      ]);
      expect(_bodyOf(_posts(server).last), isEmpty);
    });

    for (final change in ['forget', 'identity']) {
      test('a command queued before a login change ($change) is not sent', () async {
        final server = _HeldServer({
          _capabilitiesPath: _capabilities(['pause', 'stop']),
          '$_sessionsPath/s-1/pause': _json({}, 202),
          '$_sessionsPath/s-1/stop': _json({}, 202),
        }, '$_sessionsPath/s-1/pause');
        final client = _client(server);
        final api = client.sessionApi;
        final pause = api.sendPlayStateCommand('s-1', 'Pause');
        final stop = api.sendPlayStateCommand('s-1', 'Stop');
        while (_posts(server).isEmpty) {
          await Future<void>.delayed(const Duration(milliseconds: 5));
        }
        if (change == 'forget') {
          api.forget();
        } else {
          client.session.identityChanged();
        }
        server.release();
        await pause.catchError((Object _) {});
        await expectLater(stop, throwsA(isA<SiloLoginChanged>()));
        expect(_posts(server).map((r) => r.uri.path.split('/').last), [
          'pause',
        ]);
      });
    }

    test('a different body for the same action drops its kept identity', () async {
      var calls = 0;
      final server = FixtureServer({
        _capabilitiesPath: _capabilities(['seek']),
        '$_sessionsPath/s-1/seek': (_) => ++calls == 1
            ? FixtureServer.problem(503, 'unavailable', 'No reply')
            : FixtureServer.json(202, '{}'),
      });
      final api = _client(server).sessionApi;
      Future<void> seek(int seconds) => api.sendPlayStateCommand(
        's-1',
        'Seek',
        seekPositionTicks: seconds * 10000000,
      );
      await expectLater(seek(30), throwsA(isA<DioException>()));
      await seek(60);
      await seek(30);
      final ids = _posts(server).map((r) => _bodyOf(r)['command_id']).toList();
      expect(ids.toSet(), hasLength(3));
    });

    test('a position at the seek target drops a kept seek', () async {
      var position = 100.0;
      var calls = 0;
      final server = FixtureServer({
        _capabilitiesPath: _capabilities(['seek']),
        _sessionsPath: _listing(
          () => [_row(paused: true)..['position_seconds'] = position],
        ),
        '$_sessionsPath/s-1/seek': (_) => ++calls == 1
            ? FixtureServer.problem(503, 'unavailable', 'No reply')
            : FixtureServer.json(202, '{}'),
      });
      final api = _client(server).sessionApi;
      Future<void> seek() => api.sendPlayStateCommand(
        's-1',
        'Seek',
        seekPositionTicks: 30 * 10000000,
      );
      await api.getSessions();
      await expectLater(seek(), throwsA(isA<DioException>()));
      position = 32;
      await api.getSessions();
      await seek();
      final bodies = _posts(server).map(_bodyOf).toList();
      expect(bodies[1]['command_id'], isNot(bodies[0]['command_id']));
    });

    test('ordinary progress keeps a kept seek', () async {
      var position = 100.0;
      var calls = 0;
      final server = FixtureServer({
        _capabilitiesPath: _capabilities(['seek']),
        _sessionsPath: _listing(
          () => [_row()..['position_seconds'] = position],
        ),
        '$_sessionsPath/s-1/seek': (_) => ++calls == 1
            ? FixtureServer.problem(503, 'unavailable', 'No reply')
            : FixtureServer.json(202, '{}'),
      });
      final api = _client(server).sessionApi;
      Future<void> seek() => api.sendPlayStateCommand(
        's-1',
        'Seek',
        seekPositionTicks: 30 * 10000000,
      );
      await api.getSessions();
      await expectLater(seek(), throwsA(isA<DioException>()));
      position = 105;
      await api.getSessions();
      await seek();
      final bodies = _posts(server).map(_bodyOf).toList();
      expect(bodies[1]['command_id'], bodies[0]['command_id']);
    });

    test('a pause change keeps a kept message', () async {
      var paused = false;
      var calls = 0;
      final server = FixtureServer({
        _capabilitiesPath: _capabilities(['message']),
        _sessionsPath: _listing(() => [_row(paused: paused)]),
        '$_sessionsPath/s-1/message': (_) => ++calls == 1
            ? FixtureServer.problem(503, 'unavailable', 'No reply')
            : FixtureServer.json(200, '{}'),
      });
      final api = _client(server).sessionApi;
      await api.getSessions();
      await expectLater(
        api.sendMessage('s-1', 'Hello'),
        throwsA(isA<DioException>()),
      );
      paused = true;
      await api.getSessions();
      await api.sendMessage('s-1', 'Hello');
      final bodies = _posts(server).map(_bodyOf).toList();
      expect(bodies[1]['command_id'], bodies[0]['command_id']);
    });

    test('a kept identity lasts from when its outcome became unknown', () async {
      var now = _now;
      var calls = 0;
      final server = FixtureServer({
        _capabilitiesPath: _capabilities(['pause']),
        '$_sessionsPath/s-1/pause': (request) {
          expect(request.receiveTimeout, SiloSessionApi.commandTimeout);
          if (++calls > 1) return FixtureServer.json(200, '{}');
          // The answer took most of the lifetime to fail.
          now = now.add(SiloSessionApi.unsettledLifetime);
          return FixtureServer.problem(503, 'unavailable', 'No reply');
        },
      });
      final api = _client(server, clock: () => now).sessionApi;
      await expectLater(
        api.sendPlayStateCommand('s-1', 'Pause'),
        throwsA(isA<DioException>()),
      );
      now = now.add(const Duration(seconds: 30));
      await api.sendPlayStateCommand('s-1', 'Pause');
      final bodies = _posts(server).map(_bodyOf).toList();
      expect(bodies[1]['command_id'], bodies[0]['command_id']);
    });
  });
}
