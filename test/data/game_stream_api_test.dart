import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/l10n/app_localizations_en.dart';
import 'package:moonfin/ui/screens/playback/game_stream_screen.dart';
import 'package:server_core/server_core.dart';

MoonbaseGamesApi _api(
  void Function(RequestOptions, RequestInterceptorHandler) onRequest,
) => MoonbaseGamesApi(
  Dio()..interceptors.add(InterceptorsWrapper(onRequest: onRequest)),
  () => 'http://redstar.example:8101',
  () => 'test-token',
  ServerType.jellyfin,
);

void main() {
  group('library calls say whether this client plays streams', () {
    tearDown(() => MoonbaseGamesApi.playsStreams = false);

    Future<List<Map<String, dynamic>>> queries() async {
      final seen = <Map<String, dynamic>>[];
      final api = _api((options, handler) {
        seen.add(Map.of(options.queryParameters));
        handler.resolve(
          Response(
            requestOptions: options,
            statusCode: 200,
            data: options.path.endsWith('romm-42') ? {'id': 'romm-42'} : [],
          ),
        );
      });
      await api.getSystems('lib');
      await api.getGames('lib', system: 'PS3');
      await api.getRecentGames('lib');
      await api.getGame('lib', 'romm-42');
      return seen;
    }

    test('a client that plays streams asks for stream-only games', () async {
      MoonbaseGamesApi.playsStreams = true;
      final seen = await queries();
      expect(seen.map((q) => q['canStream']), everyElement('true'));
      expect(seen[1]['system'], 'PS3');
      expect(seen[2]['limit'], 16);
    });

    test('other clients leave the flag off', () async {
      final seen = await queries();
      expect(seen.where((q) => q.containsKey('canStream')), isEmpty);
      expect(seen[1], {'system': 'PS3'});
    });
  });

  test('a RomM game detail reads its stream offer', () {
    final streams = GameDetail.fromJson({
      'id': 'romm-42',
      'stream': {'label': 'DuckStation'},
    });
    expect(streams.stream?.available, isTrue);
    expect(streams.stream?.label, 'DuckStation');

    final relink = GameDetail.fromJson({
      'id': 'romm-42',
      'stream': {'needsRelink': true},
    });
    expect(relink.stream?.available, isFalse);
    expect(relink.stream?.needsRelink, isTrue);

    expect(GameDetail.fromJson({'id': 'game'}).stream, isNull);
  });

  test('stream calls go to the game\'s Stream routes', () async {
    final calls = <String>[];
    final api = _api((options, handler) {
      calls.add('${options.method} ${options.path}');
      handler.resolve(
        Response(
          requestOptions: options,
          statusCode: 200,
          data: options.method == 'POST' && !options.path.endsWith('Heartbeat')
              ? {'sessionId': 'abc', 'label': 'Station 1'}
              : {
                  'state': 'ready',
                  'roomUrl': 'https://play.example/s1/?token=t',
                },
        ),
      );
    });

    final session = await api.startStream('lib 1', 'romm-42');
    final state = await api.streamState('lib 1', 'romm-42', session.sessionId);
    await api.heartbeatStream('lib 1', 'romm-42', session.sessionId);
    await api.endStream('lib 1', 'romm-42', session.sessionId);

    expect(session.sessionId, 'abc');
    expect(state.isReady, isTrue);
    expect(state.roomUrl, 'https://play.example/s1/?token=t');
    expect(calls, [
      'POST /Moonfin/Games/lib%201/Games/romm-42/Stream',
      'GET /Moonfin/Games/lib%201/Games/romm-42/Stream/abc',
      'POST /Moonfin/Games/lib%201/Games/romm-42/Stream/abc/Heartbeat',
      'DELETE /Moonfin/Games/lib%201/Games/romm-42/Stream/abc',
    ]);
  });

  test('a refused stream carries the server\'s reason', () async {
    final api = _api(
      (options, handler) => handler.reject(
        DioException(
          requestOptions: options,
          response: Response(
            requestOptions: options,
            statusCode: 409,
            data: {'error': 'busy', 'romName': 'Crash Bandicoot'},
          ),
          type: DioExceptionType.badResponse,
        ),
      ),
    );

    final error = await api
        .startStream('lib', 'romm-42')
        .then<GameStreamException?>(
          (_) => null,
          onError: (Object e) => e as GameStreamException,
        );

    expect(error?.error, 'busy');
    expect(error?.romName, 'Crash Bandicoot');
    expect(
      describeStreamError(error!, AppLocalizationsEn()),
      contains('Crash Bandicoot'),
    );
  });

  test('a start without a session id reads as unavailable', () async {
    final api = _api(
      (options, handler) => handler.resolve(
        Response(
          requestOptions: options,
          statusCode: 200,
          data: {'label': 'Station 1'},
        ),
      ),
    );

    await expectLater(
      api.startStream('lib', 'romm-42'),
      throwsA(
        isA<GameStreamException>().having(
          (e) => e.error,
          'error',
          'unavailable',
        ),
      ),
    );
  });

  test('a plugin without streaming reads as unavailable', () async {
    final api = _api(
      (options, handler) => handler.reject(
        DioException(
          requestOptions: options,
          response: Response(requestOptions: options, statusCode: 404),
          type: DioExceptionType.badResponse,
        ),
      ),
    );

    await expectLater(
      api.startStream('lib', 'romm-42'),
      throwsA(
        isA<GameStreamException>().having(
          (e) => e.error,
          'error',
          'unavailable',
        ),
      ),
    );
  });

  Future<GameStreamException> refusal(
    Future<Object?> Function(MoonbaseGamesApi) call,
    int? status, {
    DioExceptionType type = DioExceptionType.badResponse,
    Object? body,
  }) async {
    final api = _api(
      (options, handler) => handler.reject(
        DioException(
          requestOptions: options,
          response: status == null
              ? null
              : Response(
                  requestOptions: options,
                  statusCode: status,
                  data: body,
                ),
          type: type,
        ),
      ),
    );
    try {
      await call(api);
    } on GameStreamException catch (e) {
      return e;
    }
    fail('expected a GameStreamException');
  }

  test('a failure the server may get over reads as unreachable', () async {
    for (final status in [null, 429, 500, 502, 503]) {
      final error = await refusal(
        (api) => api.heartbeatStream('lib', 'romm-42', 'abc'),
        status,
        type: status == null
            ? DioExceptionType.connectionError
            : DioExceptionType.badResponse,
      );
      expect(error.error, 'unreachable', reason: 'status $status');
    }
  });

  test('any other refusal without a reason reads as unavailable', () async {
    final error = await refusal(
      (api) => api.startStream('lib', 'romm-42'),
      401,
      body: '<html>Unauthorized</html>',
    );
    expect(error.error, 'unavailable');
  });

  test('a cancelled request is passed on, not reported', () async {
    final api = _api(
      (options, handler) => handler.reject(
        DioException(requestOptions: options, type: DioExceptionType.cancel),
      ),
    );
    await expectLater(
      api.streamState('lib', 'romm-42', 'abc'),
      throwsA(isA<DioException>()),
    );
  });

  test('a ready answer without a room is not ready', () {
    expect(
      GameStreamState.fromJson({'state': 'ready', 'roomUrl': ''}).isReady,
      isFalse,
    );
  });
}
