import 'package:dio/dio.dart';
import 'package:server_core/server_core.dart';
import 'package:server_jellyfin/server_jellyfin.dart';
import 'package:test/test.dart';

const _device = DeviceInfo(
  id: 'device-1',
  name: 'Test device',
  appName: 'Moonfin',
  appVersion: '1.0',
);

Future<Map<String, dynamic>> _requestHeaders(
  String Function()? acceptLanguage, {
  Future<void> Function(JellyfinMediaServerClient client)? send,
}) async {
  late Map<String, dynamic> headers;
  final client = JellyfinMediaServerClient(
    baseUrl: 'http://server.test',
    deviceInfo: _device,
    acceptLanguage: acceptLanguage,
    interceptors: [
      InterceptorsWrapper(
        onRequest: (options, handler) {
          headers = Map.of(options.headers);
          handler.reject(
            DioException(
              requestOptions: options,
              type: DioExceptionType.cancel,
            ),
          );
        },
      ),
    ],
  );
  try {
    await (send?.call(client) ?? client.systemApi.getPublicSystemInfo());
  } catch (_) {}
  return headers;
}

void main() {
  group('Accept-Language', () {
    test('carries the language the app is showing', () async {
      final headers = await _requestHeaders(() => 'de');
      expect(headers['Accept-Language'], 'de');
    });

    test('is left off requests that change something', () async {
      final headers = await _requestHeaders(
        () => 'de',
        send: (client) =>
            client.sessionApi.sendPlayStateCommand('session-1', 'PlayPause'),
      );
      expect(headers.containsKey('Accept-Language'), isFalse);
    });

    test('is left off when the app gives no language', () async {
      final headers = await _requestHeaders(null);
      expect(headers.containsKey('Accept-Language'), isFalse);
    });
  });
}
