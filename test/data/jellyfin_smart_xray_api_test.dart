import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:server_core/server_core.dart';
import 'package:server_jellyfin/server_jellyfin.dart';

const _device = DeviceInfo(
  id: 'device-1',
  name: 'Test device',
  appName: 'Moonfin',
  appVersion: '3.2.0',
);

const _token = 'user-session-token';

class _FakeJellyfin extends Interceptor {
  Object? reply;
  int status = 200;
  DioExceptionType? failure;
  final requests = <RequestOptions>[];

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    requests.add(options);
    if (failure != null) {
      handler.reject(
        DioException(
          requestOptions: options,
          type: failure!,
          error: 'fake transport failure',
        ),
      );
      return;
    }
    if (status >= 400) {
      handler.reject(
        DioException(
          requestOptions: options,
          type: DioExceptionType.badResponse,
          response: Response<dynamic>(
            requestOptions: options,
            statusCode: status,
            data: {'error': 'fake'},
          ),
        ),
      );
      return;
    }
    handler.resolve(
      Response<dynamic>(
        requestOptions: options,
        statusCode: status,
        data: reply,
      ),
    );
  }
}

JellyfinMediaServerClient _client(_FakeJellyfin fake) =>
    JellyfinMediaServerClient(
        baseUrl: 'http://jellyfin.test',
        deviceInfo: _device,
        interceptors: [fake],
      )
      ..accessToken = _token
      ..userId = 'user-1';

void main() {
  late _FakeJellyfin fake;
  late JellyfinMediaServerClient client;
  late SmartXRayApi api;

  setUp(() {
    fake = _FakeJellyfin();
    client = _client(fake);
    api = client.smartXRayApi;
  });

  tearDown(() => client.dispose());

  test('the scene request uses the normal Jellyfin session', () async {
    fake.reply = {
      'itemId': 'item-1',
      'inScene': true,
      'startMs': 2000,
      'endMs': 9000,
      'language': 'de',
      'edition': 'Demo, 40 Sekunden',
      'entries': [
        {'key': 'mira', 'name': 'Mira', 'role': 'Navigatorin'},
      ],
      'tmdb': false,
      'estimated': false,
    };

    final result = await api.getScene(
      itemId: 'item-1',
      positionMs: 5000,
      language: 'deu',
    );

    final request = fake.requests.single;
    expect(request.method, 'GET');
    expect(request.uri.path, '/SmartXRay/Items/item-1');
    expect(request.uri.queryParameters, {
      'positionMs': '5000',
      'language': 'deu',
    });
    expect(request.uri.toString(), isNot(contains(_token)));
    expect(request.uri.toString(), isNot(contains('api_key')));
    expect(request.uri.toString(), isNot(contains('token')));
    final authorization = request.headers['Authorization'] as String;
    expect(authorization, startsWith('MediaBrowser '));
    expect(authorization, contains('Token="$_token"'));
    expect(authorization, contains('DeviceId="device-1"'));
    expect(result.inScene, isTrue);
    expect(result.entries.single.name, 'Mira');
  });

  test('no language parameter is sent when the audio track has none', () async {
    fake.reply = {'itemId': 'item-1', 'inScene': false, 'entries': []};
    await api.getScene(itemId: 'item-1', positionMs: 0);
    final request = fake.requests.single;
    expect(request.uri.queryParameters, {'positionMs': '0'});
    expect(request.uri.queryParameters.containsKey('language'), isFalse);
  });

  test(
    'a malformed over-long language tag falls back to the session',
    () async {
      fake.reply = {'itemId': 'item-1', 'inScene': false, 'entries': []};
      await api.getScene(itemId: 'item-1', positionMs: 0, language: 'x' * 36);
      expect(fake.requests.single.uri.queryParameters, {'positionMs': '0'});
    },
  );

  test('character portraits use the authenticated plugin route', () async {
    fake.reply = Uint8List.fromList([0xff, 0xd8, 0xff, 0xd9]);

    final bytes = await api.getCharacterImage(
      itemId: 'item-1',
      key: 'night-moth',
    );

    final request = fake.requests.single;
    expect(
      request.uri.path,
      '/SmartXRay/Items/item-1/Characters/night-moth/Image',
    );
    expect(request.uri.queryParameters, isEmpty);
    expect(request.headers['Authorization'], contains('Token="$_token"'));
    expect(request.uri.toString(), isNot(contains(_token)));
    expect(bytes, [0xff, 0xd8, 0xff, 0xd9]);
  });

  test(
    'performer portraits are fetched with the same header, not a URL token',
    () async {
      fake.reply = Uint8List.fromList([1, 2, 3, 4]);

      final bytes = await api.getPersonImage(
        personId: 'person-7',
        maxHeight: 180,
      );

      final request = fake.requests.single;
      expect(request.uri.path, '/Items/person-7/Images/Primary');
      expect(request.uri.queryParameters, {
        'maxHeight': '180',
        'quality': '90',
      });
      expect(request.headers['Authorization'], contains('Token="$_token"'));
      expect(request.uri.toString(), isNot(contains(_token)));
      expect(bytes, [1, 2, 3, 4]);
    },
  );

  test('an unexpected role key is rejected without sending a request', () {
    expect(
      () => api.getCharacterImage(itemId: 'item-1', key: '../other/item'),
      throwsA(
        isA<SmartXRayException>().having(
          (error) => error.kind,
          'kind',
          SmartXRayErrorKind.invalidResponse,
        ),
      ),
    );
    expect(fake.requests, isEmpty);
  });

  test(
    'definitive HTTP failures are classified for the button and the panel',
    () async {
      for (final (status, kind) in [
        (401, SmartXRayErrorKind.unauthorized),
        (403, SmartXRayErrorKind.forbidden),
        (404, SmartXRayErrorKind.notFound),
        (400, SmartXRayErrorKind.badRequest),
        (409, SmartXRayErrorKind.conflict),
        (500, SmartXRayErrorKind.server),
        (503, SmartXRayErrorKind.server),
      ]) {
        fake.status = status;
        fake.reply = {'error': 'fake'};
        await expectLater(
          api.getScene(itemId: 'item-1', positionMs: 1),
          throwsA(
            isA<SmartXRayException>()
                .having((error) => error.kind, 'kind', kind)
                .having((error) => error.statusCode, 'status', status),
          ),
        );
      }
      expect((await _expectError(api, fake)).isUnavailable, isTrue);
    },
  );

  test('transport failures become timeout, network or cancelled', () async {
    for (final (type, kind) in [
      (DioExceptionType.receiveTimeout, SmartXRayErrorKind.timeout),
      (DioExceptionType.connectionTimeout, SmartXRayErrorKind.timeout),
      (DioExceptionType.connectionError, SmartXRayErrorKind.network),
      (DioExceptionType.cancel, SmartXRayErrorKind.cancelled),
    ]) {
      fake.status = 200;
      fake.failure = type;
      await expectLater(
        api.getScene(itemId: 'item-1', positionMs: 1),
        throwsA(
          isA<SmartXRayException>().having((error) => error.kind, 'kind', kind),
        ),
      );
    }
  });

  test(
    'malformed or empty answers are reported as invalid, never as a cast',
    () async {
      fake.reply = 'not json';
      await expectLater(
        api.getScene(itemId: 'item-1', positionMs: 1),
        throwsA(
          isA<SmartXRayException>().having(
            (error) => error.kind,
            'kind',
            SmartXRayErrorKind.invalidResponse,
          ),
        ),
      );

      fake.reply = Uint8List(0);
      await expectLater(
        api.getCharacterImage(itemId: 'item-1', key: 'mira'),
        throwsA(
          isA<SmartXRayException>().having(
            (error) => error.kind,
            'kind',
            SmartXRayErrorKind.invalidResponse,
          ),
        ),
      );
    },
  );
}

Future<SmartXRayException> _expectError(
  SmartXRayApi api,
  _FakeJellyfin fake,
) async {
  fake.status = 404;
  try {
    await api.getScene(itemId: 'item-1', positionMs: 1);
  } on SmartXRayException catch (error) {
    return error;
  }
  throw StateError('expected a SmartXRayException');
}
