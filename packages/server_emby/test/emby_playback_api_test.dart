import 'package:dio/dio.dart';
import 'package:server_core/server_core.dart';
import 'package:server_emby/src/api/emby_playback_api.dart';
import 'package:server_emby/src/emby_media_server_client.dart';
import 'package:test/test.dart';

/// Intercepts requests before they hit the network so we can assert on the
/// exact body sent and reply with a chosen status, mimicking how a strict
/// Jellyfin/Emby-compatible server (e.g. remux) responds.
class _FakeServer extends Interceptor {
  _FakeServer(this.handle);

  final void Function(RequestOptions options, RequestInterceptorHandler h)
  handle;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler h) =>
      handle(options, h);
}

void main() {
  group('EmbyPlaybackApi.getPlaybackInfo body-rejection fallback', () {
    test(
      '422 on full body retries without DeviceProfile and returns the 200 body',
      () async {
        final bodies = <Map<String, dynamic>>[];
        final dio = Dio()
          ..interceptors.add(
            _FakeServer((options, h) {
              final data = Map<String, dynamic>.from(
                options.data as Map<String, dynamic>,
              );
              bodies.add(data);
              if (data.containsKey('DeviceProfile')) {
                h.reject(
                  DioException(
                    requestOptions: options,
                    type: DioExceptionType.badResponse,
                    response: Response(
                      requestOptions: options,
                      statusCode: 422,
                      data: {'error': 'failed to deserialize device_profile'},
                    ),
                  ),
                );
              } else {
                h.resolve(
                  Response(
                    requestOptions: options,
                    statusCode: 200,
                    data: {
                      'MediaSources': <dynamic>[],
                      'PlaySessionId': 'session-1',
                    },
                  ),
                );
              }
            }),
          );

        final api = EmbyPlaybackApi(dio, () => 'http://remux.local');
        final result = await api.getPlaybackInfo(
          'channel-1',
          userId: 'user-1',
          requestBody: <String, dynamic>{
            'DeviceProfile': {'CodecProfiles': <dynamic>[]},
            'AutoOpenLiveStream': true,
            'EnableDirectPlay': true,
          },
        );

        expect(result['PlaySessionId'], 'session-1');
        expect(bodies.length, 2);
        expect(bodies[0].containsKey('DeviceProfile'), isTrue);
        expect(bodies[1].containsKey('DeviceProfile'), isFalse);
        expect(bodies[1]['AutoOpenLiveStream'], isTrue);
        expect(bodies[1]['UserId'], 'user-1');
      },
    );

    test('non-body-rejection status (401) is rethrown, no retry', () async {
      var attempts = 0;
      final dio = Dio()
        ..interceptors.add(
          _FakeServer((options, h) {
            attempts++;
            h.reject(
              DioException(
                requestOptions: options,
                type: DioExceptionType.badResponse,
                response: Response(
                  requestOptions: options,
                  statusCode: 401,
                ),
              ),
            );
          }),
        );

      final api = EmbyPlaybackApi(dio, () => 'http://emby.local');

      await expectLater(
        api.getPlaybackInfo(
          'item-1',
          userId: 'user-1',
          requestBody: <String, dynamic>{'DeviceProfile': <String, dynamic>{}},
        ),
        throwsA(isA<DioException>()),
      );
      expect(attempts, 1);
    });

    test('200 on the first try returns immediately with no retry', () async {
      var requests = 0;
      final dio = Dio()
        ..interceptors.add(
          _FakeServer((options, h) {
            requests++;
            h.resolve(
              Response(
                requestOptions: options,
                statusCode: 200,
                data: {'PlaySessionId': 'ok'},
              ),
            );
          }),
        );

      final api = EmbyPlaybackApi(dio, () => 'http://emby.local');
      final result = await api.getPlaybackInfo(
        'item-1',
        userId: 'user-1',
        requestBody: <String, dynamic>{
          'DeviceProfile': <String, dynamic>{},
          'AutoOpenLiveStream': true,
        },
      );

      // Happy path is untouched: one request, DeviceProfile intact, no fallback.
      expect(result['PlaySessionId'], 'ok');
      expect(requests, 1);
    });
  });

  group('stopActiveEncodings', () {
    test('issues DELETE /Videos/ActiveEncodings with both params', () async {
      RequestOptions? captured;
      final dio = Dio()
        ..interceptors.add(
          _FakeServer((options, h) {
            captured = options;
            h.resolve(Response(requestOptions: options, statusCode: 204));
          }),
        );

      final api = EmbyPlaybackApi(dio, () => 'http://emby.local');
      await api.stopActiveEncodings(
        deviceId: 'device-1',
        playSessionId: 'session-1',
      );

      expect(captured!.method, 'DELETE');
      expect(captured!.path, '/Videos/ActiveEncodings');
      expect(captured!.queryParameters, {
        'deviceId': 'device-1',
        'playSessionId': 'session-1',
      });
    });

    test('omits playSessionId when null or empty', () async {
      final queries = <Map<String, dynamic>>[];
      final dio = Dio()
        ..interceptors.add(
          _FakeServer((options, h) {
            queries.add(options.queryParameters);
            h.resolve(Response(requestOptions: options, statusCode: 204));
          }),
        );

      final api = EmbyPlaybackApi(dio, () => 'http://emby.local');
      await api.stopActiveEncodings(deviceId: 'device-1');
      await api.stopActiveEncodings(deviceId: 'device-1', playSessionId: '');

      expect(queries, [
        {'deviceId': 'device-1'},
        {'deviceId': 'device-1'},
      ]);
    });
  });

  group('play reports', () {
    late List<(String, Map<String, dynamic>)> sent;
    late EmbyPlaybackApi api;

    setUp(() {
      sent = [];
      final dio = Dio()
        ..interceptors.add(
          _FakeServer((options, h) {
            sent.add((options.path, options.data as Map<String, dynamic>));
            h.resolve(Response(requestOptions: options, statusCode: 204));
          }),
        );
      api = EmbyPlaybackApi(dio, () => 'http://emby.local');
    });

    test('a downloaded file plays under a made-up session id', () async {
      await api.reportPlaybackStart({'ItemId': '28862', 'PositionTicks': 0});
      await api.reportPlaybackProgress({
        'ItemId': '28862',
        'PositionTicks': 10,
      });
      await api.reportPlaybackStopped({'ItemId': '28862', 'PositionTicks': 20});

      expect(sent.map((r) => r.$1), [
        '/Sessions/Playing',
        '/Sessions/Playing/Progress',
        '/Sessions/Playing/Stopped',
      ]);
      expect(
        sent.map((r) => r.$2['PlaySessionId']),
        everyElement('moonfin-28862'),
      );
    });

    test('a stop with no start before it opens the play first', () async {
      await api.reportPlaybackStopped({'ItemId': '28862', 'PositionTicks': 20});

      expect(sent.map((r) => r.$1), [
        '/Sessions/Playing',
        '/Sessions/Playing/Stopped',
      ]);
      expect(sent.first.$2['PositionTicks'], 20);
      expect(
        sent.map((r) => r.$2['PlaySessionId']),
        everyElement('moonfin-28862'),
      );
    });

    test("leaves a server's own session id alone", () async {
      await api.reportPlaybackStopped({
        'ItemId': '28862',
        'PlaySessionId': 'server-session',
      });

      expect(sent.map((r) => r.$1), ['/Sessions/Playing/Stopped']);
      expect(sent.single.$2, {
        'ItemId': '28862',
        'PlaySessionId': 'server-session',
      });
    });
  });

  test('a stream address carries the device id the client signs in with', () {
    final client = EmbyMediaServerClient(
      baseUrl: 'http://emby.local',
      deviceInfo: const DeviceInfo(
        id: 'dev 01&x',
        name: 'Test',
        appName: 'Moonfin',
        appVersion: '1.0.0',
      ),
    );

    final url = client.playbackApi.getStreamUrl(
      'item',
      mediaSourceId: 'source',
    );

    expect(Uri.parse(url).queryParameters, {
      'MediaSourceId': 'source',
      'DeviceId': 'dev 01&x',
      'Static': 'true',
    });
  });
}
