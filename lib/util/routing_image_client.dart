import 'package:http/http.dart' as http;
import 'package:server_core/server_core.dart';

import 'image_file_service.dart';
import 'native_read_adapter.dart';

/// Lives inside the cache's UA wrapper. The cache is constructed before DI
/// loads certificate policy, so consult the installed transport on each send.
class RoutingImageClient extends http.BaseClient {
  RoutingImageClient(this._io, this._create);

  final http.Client _io;
  final http.Client? Function() _create;
  http.Client? _native;
  bool _unavailable = false;
  bool _closed = false;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) async {
    if (_closed) throw http.ClientException('Client is closed', request.url);
    if (_unavailable ||
        request is! http.Request ||
        request.method != 'GET' ||
        request.contentLength != 0 ||
        !request.persistentConnection ||
        request.headers.containsKey('host') ||
        request.headers.containsKey('accept-encoding') ||
        nativeServerTransport?.allows(request.url) != true) {
      return _io.send(request);
    }
    final client = _native ??= _create();
    if (client == null) {
      _unavailable = true;
      return _io.send(request);
    }

    // Never let Cronet copy arbitrary authentication headers to a new origin.
    // Return blocked redirects intact for the cache's non-success handling.
    final follow = request.followRedirects;
    http.Request current = request;
    for (var hops = 0; ; hops++) {
      current.followRedirects = false;
      final http.StreamedResponse response;
      try {
        response = await client.send(current);
      } catch (error) {
        if (isDeadConnection(error)) rethrow;
        throw ImageRequestFailure(error);
      }
      debugLogCronetProtocol(response);
      final location = response.headers['location'];
      if (!follow ||
          !response.isRedirect ||
          location == null ||
          hops >= request.maxRedirects) {
        return response;
      }
      final reference = Uri.tryParse(location);
      if (reference == null) return response;
      final target = current.url.resolveUri(reference);
      if (nativeServerTransport?.allows(target) != true ||
          target.origin != request.url.origin) {
        return response;
      }
      await response.stream.drain<void>();
      current = http.Request('GET', target)..headers.addAll(request.headers);
    }
  }

  @override
  void close() {
    if (_closed) return;
    _closed = true;
    _io.close();
    _native?.close();
  }
}
