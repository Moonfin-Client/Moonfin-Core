import 'dart:async';
import 'dart:io';

import 'package:cronet_http/cronet_http.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:moonfin/util/image_file_service.dart';
import 'package:moonfin/util/native_read_adapter.dart';
import 'package:moonfin/util/routing_image_client.dart';
import 'package:server_core/server_core.dart';

class _Response extends http.StreamedResponse implements CronetStreamedResponse {
  _Response(this.url, this.negotiatedProtocol) : super(const Stream.empty(), 200);

  @override
  final Uri url;
  @override
  final String negotiatedProtocol;
  @override
  int get receivedByteCount => 0;
  @override
  bool get wasCached => false;
}

class _Client extends http.BaseClient {
  final calls = <http.BaseRequest>[];
  bool closed = false;
  Future<http.StreamedResponse> Function(http.BaseRequest)? answer;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    calls.add(request);
    if (answer != null) return answer!(request);
    return http.StreamedResponse(
      Stream.value([1, 2]),
      200,
      headers: {
        'set-cookie': 'session=a; Expires=Wed, 28 Jan 2037 00:00:00 GMT,id=b',
        'date': 'Wed, 28 Jan 2037 00:00:00 GMT',
        'content-length': '2',
      },
    );
  }

  @override
  void close() => closed = true;
}

void main() {
  const origin = 'https://media.test';
  final url = Uri.parse('$origin/art?key=a%2Fb');
  late _Client io;
  late _Client native;
  late RoutingImageClient images;
  late NativeServerTransport policy;
  setUp(() {
    native = _Client();
    io = _Client();
    images = RoutingImageClient(io, () => native);
    policy = NativeServerTransport(
      isConfigured: (uri) => uri.origin == origin,
      create: () => NativeReadAdapter(native),
    );
    nativeServerTransport = policy;
    gIsOwnServerHost = (host) => host == 'media.test';
  });
  tearDown(() {
    images.close();
    nativeServerTransport = null;
    gAllowSelfSignedCertificates = false;
    gIsOwnServerHost = (_) => false;
    setClientCertificates([]);
  });

  test('only Cronet responses log host, protocol and status', () async {
    final lines = <String?>[];
    final previous = debugPrint;
    debugPrint = (message, {wrapWidth}) => lines.add(message);
    addTearDown(() => debugPrint = previous);
    await images.get(url);
    native.answer = (_) async => _Response(url, 'h3');
    await images.get(url);
    native.answer = (_) async => _Response(url, 'h2');
    final adapter = NativeReadAdapter(native);
    addTearDown(() => adapter.close());
    final body = await adapter.fetch(
      RequestOptions(path: url.toString()),
      null,
      null,
    );
    await body.stream.drain<void>();
    expect(lines, [
      '[Cronet] host=media.test protocol=h3 status=200',
      '[Cronet] host=media.test protocol=h2 status=200',
    ]);
  });

  test(
    'artwork checks policy on every request, including after bootstrap',
    () async {
      nativeServerTransport = null;
      await images.get(url);
      nativeServerTransport = policy;
      await images.get(url.replace(scheme: 'http'));
      await images.get(url.replace(host: 'unknown.test'));
      gAllowSelfSignedCertificates = true;
      await images.get(url);
      gAllowSelfSignedCertificates = false;
      setClientCertificates([
        const ClientCertificateMaterial(
          host: 'media.test',
          chainPem: '',
          keyPem: '',
        ),
      ]);
      await images.get(url);
      setClientCertificates([]);
      await images.get(url, headers: {'User-Agent': 'custom'});
      expect(io.calls, hasLength(5));
      expect(native.calls.single.url, url);
      expect(native.calls.single.headers['user-agent'], 'custom');
      images.close();
      expect(io.closed && native.closed, isTrue);
    },
  );

  test('disabled artwork provider falls back before sending', () async {
    var builds = 0;
    final client = RoutingImageClient(io, () {
      builds++;
      return null;
    });
    await client.get(url);
    await client.get(url);
    expect(io.calls, hasLength(2));
    expect(builds, 1);
    client.close();
  });

  test('artwork follows same origin only and blocks a port change', () async {
    native.answer = (request) async {
      expect(request.followRedirects, isFalse);
      expect(request.headers['X-Emby-Token'], 'secret');
      return http.StreamedResponse(
        const Stream.empty(),
        302,
        isRedirect: true,
        headers: {
          'location': request.url == url
              ? '/next'
              : 'https://media.test:9999/leak',
        },
      );
    };
    final response = await images.get(url, headers: {'X-Emby-Token': 'secret'});
    expect(response.statusCode, 302);
    expect(native.calls.map((r) => r.url.path), ['/art', '/next']);
    expect(io.calls, isEmpty);
  });

  test('image service never replays a native trust failure on IO', () async {
    native.answer = (_) async {
      gAllowSelfSignedCertificates = true;
      throw const HandshakeException();
    };
    await expectLater(
      BoundedImageFileService(images).get(url.toString()),
      throwsA(isA<HandshakeException>()),
    );
    expect(native.calls, hasLength(1));
    expect(io.calls, isEmpty);
  });

  test(
    'Dio bridge preserves UA, query, progress and cookie boundaries',
    () async {
      final dio = Dio(BaseOptions(baseUrl: origin, followRedirects: false));
      configureServerDio(dio);
      addTearDown(dio.close);
      var received = 0;
      final response = await dio.get<List<int>>(
        '/art?key=a%2Fb',
        options: Options(responseType: ResponseType.bytes),
        onReceiveProgress: (n, total) => received = n,
      );
      expect(native.calls.single.url, url);
      expect(native.calls.single.headers['User-Agent'], serverUserAgent);
      expect(native.calls.single.followRedirects, isFalse);
      expect(received, 2);
      expect(response.data, [1, 2]);
      expect(response.headers['set-cookie'], hasLength(2));
      expect(response.headers['date'], hasLength(1));
    },
  );

  test('native 304 keeps the validator and does not replay', () async {
    native.answer = (_) async => http.StreamedResponse(
      const Stream.empty(),
      304,
      headers: {'etag': '"a,b"'},
    );
    final response = await BoundedImageFileService(images)
        .get(url.toString(), headers: {'If-None-Match': '"a,b"'});
    expect(response.statusCode, 304);
    expect(response.eTag, '"a,b"');
    expect(native.calls.single.headers['if-none-match'], '"a,b"');
  });

  test('header timeout aborts without retrying on IO', () async {
    final dio = Dio(
      BaseOptions(
        baseUrl: origin,
        followRedirects: false,
        receiveTimeout: const Duration(milliseconds: 20),
      ),
    );
    configureServerDio(dio);
    addTearDown(dio.close);
    final aborted = Completer<void>();
    native.answer = (request) async {
      await (request as http.AbortableRequest).abortTrigger;
      aborted.complete();
      throw http.RequestAbortedException(request.url);
    };
    await expectLater(
      dio.get('/slow'),
      throwsA(
        isA<DioException>().having(
          (e) => e.type,
          'type',
          DioExceptionType.receiveTimeout,
        ),
      ),
    );
    await aborted.future;
    expect(native.calls, hasLength(1));
    expect(io.calls, isEmpty);
  });

  test('cancelling during transfer aborts the native request', () async {
    final dio = Dio(BaseOptions(baseUrl: origin, followRedirects: false));
    configureServerDio(dio);
    addTearDown(dio.close);
    final token = CancelToken();
    final aborted = Completer<void>();
    native.answer = (request) async {
      Stream<List<int>> body() async* {
        yield [1];
        await (request as http.AbortableRequest).abortTrigger;
        aborted.complete();
      }

      return http.StreamedResponse(body(), 200);
    };
    await expectLater(
      dio.get(
        '/items',
        cancelToken: token,
        onReceiveProgress: (_, _) => token.cancel(),
      ),
      throwsA(
        isA<DioException>().having(
          (e) => e.type,
          'type',
          DioExceptionType.cancel,
        ),
      ),
    );
    await aborted.future;
    expect(native.calls, hasLength(1));
  });

  test('force close aborts a pending request before engine shutdown', () async {
    final adapter = NativeReadAdapter(native);
    native.answer = (request) async {
      await (request as http.AbortableRequest).abortTrigger;
      expect(native.closed, isFalse);
      throw http.RequestAbortedException(request.url);
    };
    final pending = adapter.fetch(
      RequestOptions(path: url.toString()),
      null,
      null,
    );
    adapter.close(force: true);
    await expectLater(pending, throwsA(isA<http.RequestAbortedException>()));
    expect(native.closed, isTrue);
  });
}
