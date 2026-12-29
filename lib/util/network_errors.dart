import 'dart:async';

import 'package:dio/dio.dart';

const _connectionMarkers = [
  'socketexception',
  'handshakeexception',
  'failed host lookup',
  'connection refused',
  'connection reset',
  'network is unreachable',
  'no route to host',
];

/// Whether [error] is the server being unreachable rather than a bug, so a
/// screen can show its localized connection message instead of the raw
/// exception text.
bool isNetworkException(Object? error) {
  if (error is! DioException) return false;
  return switch (error.type) {
    DioExceptionType.connectionTimeout ||
    DioExceptionType.sendTimeout ||
    DioExceptionType.receiveTimeout ||
    DioExceptionType.connectionError => true,
    _ => false,
  };
}

/// Whether [error] indicates the server could not be reached at all (timeout,
/// connection drop, TLS handshake failure, DNS/socket failure), matching the
/// errors that present "Unable to connect to server".
bool isServerUnreachableError(Object? error) {
  if (error is TimeoutException) return true;
  if (error is! DioException) return false;
  switch (error.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.transformTimeout:
    case DioExceptionType.connectionError:
    case DioExceptionType.badCertificate:
      return true;
    case DioExceptionType.badResponse:
    case DioExceptionType.cancel:
      return false;
    case DioExceptionType.unknown:
      final cause = error.error?.toString().toLowerCase() ?? '';
      return _connectionMarkers.any(cause.contains);
  }
}

/// Whether [error] is the server refusing a sign in outright, which is a 403
/// where a wrong password is a 401.
///
/// Jellyfin only puts the reason in the body when it runs in development and
/// answers "Error processing request." otherwise, so the status is all there is
/// to go on. It covers an access schedule that doesn't allow the current time,
/// a disabled account and a lockout alike.
bool isSignInForbidden(DioException error) =>
    error.response?.statusCode == 403;

/// Whether a list request that failed with [error] is worth one lighter try at
/// once. Heavy fields or a costly sort can make a server fail with a 5xx, but a
/// 503 means it's too busy, and asking again right away only adds to the load.
bool worthLighterRetry(DioException error) {
  final status = error.response?.statusCode ?? 0;
  return status >= 500 && status != 503;
}
