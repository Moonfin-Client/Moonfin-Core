import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:cronet_http/cronet_http.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show debugPrint, kDebugMode;
import 'package:http/http.dart' as http;
import 'package:server_core/server_core.dart';

// Chromium ERR_CONNECTION_CLOSED and ERR_CONNECTION_RESET. Only classify
// failures before headers. The existing interceptor owns the one GET retry.
bool isDeadConnection(Object error) =>
    error is NetworkException &&
    (error.cronetInternalErrorCode == -100 ||
        error.cronetInternalErrorCode == -101);

void debugLogCronetProtocol(http.StreamedResponse response) {
  if (!kDebugMode || response is! CronetStreamedResponse) return;
  final protocol = response.negotiatedProtocol;
  debugPrint(
    '[Cronet] host=${response.url.host} '
    'protocol=${protocol.isEmpty ? 'unknown' : protocol} '
    'status=${response.statusCode}',
  );
}

/// Bridges bodyless GETs only. Dio still handles progress, cancellation and
/// inactivity timeouts on the response stream above the adapter.
class NativeReadAdapter implements HttpClientAdapter {
  NativeReadAdapter(this._client);

  final http.Client _client;
  final _active = <Completer<void>>{};
  bool _closed = false;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (_closed) throw StateError('Adapter is closed');
    final abort = Completer<void>();
    void cancel() {
      if (!abort.isCompleted) abort.complete();
    }

    void finish() {
      if (_active.remove(abort) && _closed && _active.isEmpty) _client.close();
    }

    final request =
        http.AbortableRequest('GET', options.uri, abortTrigger: abort.future)
          ..followRedirects = false
          ..headers.addAll(options.headers.cast<String, String>())
          ..headers.putIfAbsent('User-Agent', () => serverUserAgent);
    _active.add(abort);
    unawaited(cancelFuture?.then((_) => cancel()));
    var timedOut = false;
    try {
      // Cronet exposes one wait through headers, with no connected callback.
      final budget =
          (options.connectTimeout ?? Duration.zero) +
          (options.receiveTimeout ?? Duration.zero);
      final pending = _client.send(request);
      final response = budget == Duration.zero
          ? await pending
          : await pending.timeout(
              budget,
              onTimeout: () {
                timedOut = true;
                cancel();
                // Wait for native cancellation before shutting down the engine.
                unawaited(
                  pending
                      .then<void>(
                        (lateResponse) =>
                            lateResponse.stream.listen(null).cancel(),
                        onError: (Object _) {},
                      )
                      .whenComplete(finish),
                );
                throw DioException.receiveTimeout(
                  timeout: budget,
                  requestOptions: options,
                );
              },
            );
      debugLogCronetProtocol(response);
      final headers = response.headersSplitValues;
      // package:http folds repeated fields. Preserve commas in singleton
      // values, in particular redirect targets, HTTP dates and entity tags.
      for (final name in const [
        'location',
        'date',
        'last-modified',
        'expires',
        'retry-after',
        'etag',
        'content-disposition',
        'content-type',
      ]) {
        final value = response.headers[name];
        if (value != null) headers[name] = [value];
      }
      // Dio can abandon a response without listening (rejected status or
      // cancellation). Observe native completion even in that case so the
      // engine can shut down once its last request has actually stopped.
      final body = StreamController<Uint8List>(onCancel: cancel);
      response.stream.listen(
        (bytes) =>
            body.add(bytes is Uint8List ? bytes : Uint8List.fromList(bytes)),
        onError: body.addError,
        onDone: () {
          finish();
          unawaited(body.close());
        },
      );
      return ResponseBody(
        body.stream,
        response.statusCode,
        statusMessage: response.reasonPhrase,
        isRedirect: response.isRedirect,
        headers: headers,
        onClose: cancel,
      );
    } catch (error) {
      if (!timedOut) finish();
      if (isDeadConnection(error) && !abort.isCompleted) {
        throw const HttpException('Native connection closed before headers');
      }
      if (error is CronetException && error.message.contains('ERR_CERT_')) {
        throw DioException.badCertificate(
          requestOptions: options,
          error: error,
        );
      }
      rethrow;
    }
  }

  @override
  void close({bool force = false}) {
    if (_closed) return;
    _closed = true;
    if (force) {
      for (final abort in _active) {
        if (!abort.isCompleted) abort.complete();
      }
    }
    if (_active.isEmpty) _client.close();
  }
}
