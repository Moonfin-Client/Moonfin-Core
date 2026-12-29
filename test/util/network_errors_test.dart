import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/util/network_errors.dart';

DioException _dio(DioExceptionType type, {int? status, Object? error}) {
  final request = RequestOptions(path: '/Items');
  return DioException(
    requestOptions: request,
    type: type,
    error: error,
    response: status == null
        ? null
        : Response(requestOptions: request, statusCode: status),
  );
}

// The library and favorites screens key their localized connection message on
// this, so a wrong answer shows raw exception text to the user again.
void main() {
  test('unreachable server shapes count as network errors', () {
    expect(
      isNetworkException(_dio(DioExceptionType.connectionTimeout)),
      isTrue,
    );
    expect(isNetworkException(_dio(DioExceptionType.connectionError)), isTrue);
    expect(isNetworkException(_dio(DioExceptionType.sendTimeout)), isTrue);
    expect(isNetworkException(_dio(DioExceptionType.receiveTimeout)), isTrue);
  });

  test('server answers and plain bugs do not', () {
    expect(isNetworkException(_dio(DioExceptionType.badResponse)), isFalse);
    expect(isNetworkException(_dio(DioExceptionType.cancel)), isFalse);
    expect(isNetworkException(StateError('bug')), isFalse);
    expect(isNetworkException(null), isFalse);
  });

  test('a 5xx other than 503 is worth one lighter try at once', () {
    bool worth(int status) =>
        worthLighterRetry(_dio(DioExceptionType.badResponse, status: status));
    expect(worth(500), isTrue);
    expect(worth(504), isTrue);
    expect(worth(503), isFalse);
    expect(worth(404), isFalse);
    expect(worthLighterRetry(_dio(DioExceptionType.connectionError)), isFalse);
  });

  test('isServerUnreachableError matches timeouts, TLS, and socket causes', () {
    expect(isServerUnreachableError(TimeoutException('timed out')), isTrue);
    expect(
      isServerUnreachableError(_dio(DioExceptionType.connectionTimeout)),
      isTrue,
    );
    expect(
      isServerUnreachableError(_dio(DioExceptionType.connectionError)),
      isTrue,
    );
    expect(
      isServerUnreachableError(_dio(DioExceptionType.badCertificate)),
      isTrue,
    );
    expect(
      isServerUnreachableError(
        _dio(
          DioExceptionType.unknown,
          error: Exception('SocketException: Failed host lookup'),
        ),
      ),
      isTrue,
    );
    expect(
      isServerUnreachableError(
        _dio(DioExceptionType.badResponse, status: 404),
      ),
      isFalse,
    );
    expect(isServerUnreachableError(_dio(DioExceptionType.cancel)), isFalse);
    expect(
      isServerUnreachableError(
        _dio(DioExceptionType.unknown, error: StateError('other')),
      ),
      isFalse,
    );
    expect(isServerUnreachableError(StateError('bug')), isFalse);
  });
}
