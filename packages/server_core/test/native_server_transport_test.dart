import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:server_core/server_core.dart';
import 'package:server_core/src/network/native_server_transport.dart';
import 'package:test/test.dart';

class _Adapter implements HttpClientAdapter {
  final calls = <RequestOptions>[];
  bool? forced;
  Future<ResponseBody> Function(RequestOptions)? answer;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    calls.add(options);
    return answer == null
        ? ResponseBody.fromString('', 204)
        : await answer!(options);
  }

  @override
  void close({bool force = false}) => forced = force;
}

void main() {
  const origin = 'https://media.test';
  late _Adapter native;
  late _Adapter io;
  late Dio dio;
  late NativeServerTransport transport;
  setUp(() {
    native = _Adapter();
    io = _Adapter();
    transport = NativeServerTransport(
      isConfigured: (uri) => uri.origin == origin,
      create: () => native,
    );
    nativeServerTransport = transport;
    gIsOwnServerHost = (host) => host == 'media.test';
    dio = Dio(BaseOptions(baseUrl: origin, followRedirects: false));
    configureServerDio(dio);
  });
  tearDown(() {
    dio.close(force: true);
    nativeServerTransport = null;
    gIsOwnServerHost = (_) => false;
    gAllowSelfSignedCertificates = false;
    setClientCertificates([]);
  });

  test('routes before reading a body and consults live policy', () async {
    dio.httpClientAdapter = RoutingServerAdapter(io, transport);
    await dio.get('/items?q=a%2Fb');
    await dio.get('http://media.test/a');
    await dio.get('https://other.test/a');
    await dio.get('https://media.test:8443/a');
    await dio.get('/auto', options: Options(followRedirects: true));
    await dio.get('/body', data: 'read');
    await dio.get(
      '/list',
      options: Options(
        headers: {
          'x': ['a', 'b'],
        },
      ),
    );
    gAllowSelfSignedCertificates = true;
    await dio.get('/insecure');
    gAllowSelfSignedCertificates = false;
    setClientCertificates([
      const ClientCertificateMaterial(
        host: 'MEDIA.test.',
        chainPem: '',
        keyPem: '',
      ),
    ]);
    await dio.get('/identity');
    setClientCertificates([]);
    await dio.get('/again');
    expect(native.calls.map((o) => o.uri.toString()), [
      '$origin/items?q=a%2Fb',
      '$origin/again',
    ]);
    expect(io.calls, hasLength(8));
    dio.close(force: true);
    expect(native.forced, isTrue);
    expect(io.forced, isTrue);
  });

  test('provider disabled selects IO once before dispatch', () async {
    var builds = 0;
    dio.httpClientAdapter = RoutingServerAdapter(
      io,
      NativeServerTransport(
        isConfigured: (_) => true,
        create: () {
          builds++;
          return null;
        },
      ),
    );
    await dio.get('/a');
    await dio.get('/b');
    expect(builds, 1);
    expect(io.calls, hasLength(2));
  });

  test('native reads share six background and two reserved slots', () async {
    final gate = Completer<void>();
    final six = Completer<void>();
    final eight = Completer<void>();
    native.answer = (_) async {
      if (native.calls.length == 6) six.complete();
      if (native.calls.length == 8) eight.complete();
      await gate.future;
      return ResponseBody.fromString('', 204);
    };
    final background = runAsBackgroundRequests(
      () => Future.wait(List.generate(8, (i) => dio.get('/b$i'))),
    );
    await six.future;
    expect(native.calls, hasLength(6));
    final foreground = Future.wait(List.generate(3, (i) => dio.get('/f$i')));
    await eight.future;
    expect(native.calls, hasLength(8));
    gate.complete();
    await background;
    await foreground;
    expect(native.calls, hasLength(11));
  });

  test('one dead GET retry, no POST replay or TLS fallback', () async {
    dio.httpClientAdapter = RoutingServerAdapter(io, transport);
    native.answer = io.answer = (_) async =>
        throw const HttpException('closed');
    await expectLater(dio.get('/a'), throwsA(isA<DioException>()));
    expect(native.calls, hasLength(2));
    await expectLater(dio.post('/write'), throwsA(isA<DioException>()));
    expect(io.calls, hasLength(1));
    native.answer = (_) async => throw const HandshakeException();
    await expectLater(dio.get('/b'), throwsA(isA<DioException>()));
    expect(native.calls, hasLength(3));
    expect(io.calls, hasLength(1));
  });

  test('native redirects cannot forward credentials across origins', () async {
    dio.httpClientAdapter = RoutingServerAdapter(io, transport);
    dio.interceptors.add(redirectInterceptor(dio));
    dio.options.headers['X-Emby-Token'] = 'secret';
    native.answer = (options) async => ResponseBody.fromString(
      '',
      302,
      headers: {
        'location': [
          options.path == '/start' ? '/next' : 'https://outside.test/',
        ],
      },
    );
    await expectLater(dio.get('/start'), throwsA(isA<DioException>()));
    expect(native.calls.map((o) => o.uri.path), ['/start', '/next']);
    expect(io.calls, isEmpty);
  });
}
