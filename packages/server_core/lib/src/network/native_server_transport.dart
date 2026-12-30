import 'dart:typed_data';

import 'package:dio/dio.dart';

import 'client_certificate_material.dart';
import 'insecure_certificates.dart';

/// Installed by the app after loading trust preferences and identities. A null
/// factory result means the provider is unavailable before any request started.
class NativeServerTransport {
  NativeServerTransport({required this.isConfigured, required this.create});

  final bool Function(Uri uri) isConfigured;
  final HttpClientAdapter? Function() create;

  bool allows(Uri uri) =>
      uri.isScheme('https') &&
      uri.host.isNotEmpty &&
      uri.userInfo.isEmpty &&
      !uri.hasFragment &&
      isConfigured(uri) &&
      !acceptsUntrustedCertificate(uri.host) &&
      clientCertificateFor(uri.host) == null;
}

NativeServerTransport? nativeServerTransport;

/// A redirect chain that started on native must stay on the original origin,
/// even if a subsequent hop has to use IO after a policy change.
const nativeRedirectKey = 'moonfin.nativeRedirect';

class RoutingServerAdapter implements HttpClientAdapter {
  RoutingServerAdapter(this._io, this._transport);

  final HttpClientAdapter _io;
  final NativeServerTransport _transport;
  HttpClientAdapter? _native;
  bool _unavailable = false;
  bool _closed = false;

  bool _eligible(RequestOptions options) {
    final base = Uri.tryParse(options.baseUrl);
    return options.method == 'GET' &&
        options.data == null &&
        !options.followRedirects &&
        options.persistentConnection &&
        !options.preserveHeaderCase &&
        options.responseType != ResponseType.stream &&
        options.headers.values.every((value) => value is String) &&
        !options.headers.containsKey('host') &&
        !options.headers.containsKey('accept-encoding') &&
        base != null &&
        base.isScheme('https') &&
        base.host.isNotEmpty &&
        _transport.allows(options.uri) &&
        base.origin == options.uri.origin;
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (_closed) throw StateError('Adapter is closed');
    if (!_unavailable && requestStream == null && _eligible(options)) {
      // A CancelToken may have fired while this request waited for a slot.
      final cancelled = options.cancelToken?.cancelError;
      if (cancelled != null) throw cancelled;
      final adapter = _native ??= _transport.create();
      if (adapter != null) {
        final response = await adapter.fetch(options, null, cancelFuture);
        response.extra[nativeRedirectKey] = true;
        return response;
      }
      _unavailable = true;
    }
    return _io.fetch(options, requestStream, cancelFuture);
  }

  @override
  void close({bool force = false}) {
    _closed = true;
    _io.close(force: force);
    _native?.close(force: force);
  }
}
