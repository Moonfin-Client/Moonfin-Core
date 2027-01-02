import 'dart:async';
import 'dart:collection';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';

import '../diagnostics/server_log_sink.dart';
import 'client_certificates.dart';
import 'insecure_certificates.dart';
import 'native_server_transport.dart';
import 'request_priority.dart';
import 'server_user_agent.dart';

/// How many requests of one kind may be reaching the server at once.
///
/// dart:io speaks HTTP/1.1 with no ALPN, so every request in flight is its own
/// TCP and TLS handshake, where a browser multiplexes a whole screen over one
/// HTTP/2 connection. Six is what a browser allows itself per host without
/// multiplexing, and it keeps a screen from opening a burst that a reverse
/// proxy reads as a flood.
const _requestSlots = 6;

/// Extra slots that only requests from the screen in front may use, so they
/// never wait for a full set of background requests to finish.
const _foregroundReserve = 2;

/// How long a connection may sit unused before the pool drops it.
///
/// dart:io hands out a pooled connection without checking it is still open, so
/// the longer one is held the better the odds the peer let go of it in the
/// meantime. Anything on screen keeps the pool warm inside this, and playback
/// reports progress every five seconds.
const _idleTimeout = Duration(seconds: 15);

/// [limitRequests] off is for requests that each go to a different host, like
/// probing a server's addresses, where the slots only queue them up.
void configureServerDio(
  Dio dio, {
  Duration? idleTimeout,
  bool limitRequests = true,
}) {
  dio.transformer = FusedTransformer(contentLengthIsolateThreshold: 50 * 1024);

  final adapter = IOHttpClientAdapter(
    createHttpClient: () {
      final client = HttpClient();

      client.userAgent = serverUserAgent;

      client.badCertificateCallback =
          (_, host, _) => acceptsUntrustedCertificate(host);

      // The app's HttpOverrides already do this, and replacing their
      // connection factory would undo any other override.
      if (HttpOverrides.current == null) applyClientCertificates(client);

      client.idleTimeout = idleTimeout ?? _idleTimeout;

      // Deliberately above the slot count. A slot frees as soon as the
      // headers land but dart:io keeps the connection until the body has
      // drained, so matching the two sends the overflow into a queue inside
      // dart:io that nothing times out and Dio bills to its connect timeout.
      client.maxConnectionsPerHost = _requestSlots * 2;

      return client;
    },
  );
  // Probes without a limiter and download clients with custom idle budgets
  // keep their own pools. Admission still precedes every routing decision.
  final transport = nativeServerTransport;
  final inner = transport != null && idleTimeout == null && limitRequests
      ? RoutingServerAdapter(adapter, transport)
      : adapter;
  dio.httpClientAdapter = limitRequests
      ? _SlotLimitedAdapter(inner, _requestSlots)
      : adapter;

  dio.interceptors.add(_retryDeadConnection(dio));
}

const _retriedKey = 'moonfin.connectionRetry';

/// Asks again on a fresh connection when a pooled one died before answering.
///
/// dart:io reuses an idle connection without checking it is still alive, so a
/// socket the peer let go of is written to and only fails once TCP gives up,
/// which on a phone is around eighteen seconds. The failure takes that
/// connection out of the pool, so one more try is all it takes and a second
/// failure is a different problem.
Interceptor _retryDeadConnection(Dio dio) => InterceptorsWrapper(
  onError: (e, handler) async {
    final options = e.requestOptions;
    // A half received response surfaces as a parse failure rather than a
    // socket error, which is what keeps work the server already did out of
    // the retry.
    final connectionDied =
        e.type == DioExceptionType.unknown &&
        (e.error is HttpException || e.error is SocketException);

    // Only a read can go out a second time without changing anything.
    if (!connectionDied ||
        options.extra[_retriedKey] == true ||
        options.method.toUpperCase() != 'GET') {
      handler.next(e);
      return;
    }

    options.extra[_retriedKey] = true;
    ServerLog.network(
      'Connection died before answering, asking again: '
      '${options.method} ${options.uri}',
      level: ServerLogLevel.warning,
      error: e.error,
    );

    try {
      handler.resolve(await dio.fetch(options));
    } on DioException catch (retryFailure) {
      // The second attempt ran the whole chain, so it reported itself.
      handler.reject(retryFailure);
    }
  },
);

/// Holds a request back until one of a fixed number of slots is free.
///
/// Dio starts its connect timeout only once the request is handed on, so the
/// wait sits outside it and a busy screen queues without any of it reading as
/// the host failing to answer. A slot covers the connect and the wait for the
/// headers. The body drains after that, bounded by the client's per host limit.
class _SlotLimitedAdapter implements HttpClientAdapter {
  _SlotLimitedAdapter(this._inner, this._slots);

  final HttpClientAdapter _inner;
  final int _slots;
  int _foreground = 0;
  int _background = 0;
  final _waitingForeground = Queue<Completer<void>>();
  final _waitingBackground = Queue<Completer<void>>();

  bool _canStart(bool background) => background
      ? _foreground + _background < _slots
      : _foreground < _slots &&
            _foreground + _background < _slots + _foregroundReserve;

  Future<void> _acquire(bool background) {
    final waiting = background ? _waitingBackground : _waitingForeground;
    if (waiting.isEmpty && _canStart(background)) {
      background ? _background++ : _foreground++;
      return Future.value();
    }
    final waiter = Completer<void>();
    waiting.add(waiter);
    return waiter.future;
  }

  void _release(bool background) {
    background ? _background-- : _foreground--;
    while (_waitingForeground.isNotEmpty && _canStart(false)) {
      _foreground++;
      _waitingForeground.removeFirst().complete();
    }
    while (_waitingBackground.isNotEmpty && _canStart(true)) {
      _background++;
      _waitingBackground.removeFirst().complete();
    }
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final background = isBackgroundRequest;
    await _acquire(background);
    try {
      return await _inner.fetch(options, requestStream, cancelFuture);
    } finally {
      _release(background);
    }
  }

  @override
  void close({bool force = false}) => _inner.close(force: force);
}
