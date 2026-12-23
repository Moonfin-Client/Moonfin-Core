import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';

/// Whether connections accept self-signed or otherwise untrusted TLS
/// certificates.
///
/// The app keeps it in step with its "Allow self-signed certificates" setting.
/// It's read on every failed handshake, so a change applies right away without
/// rebuilding any client. Unused on web, where the browser owns certificate
/// validation.
bool gAllowSelfSignedCertificates = false;

/// Whether [host] belongs to one of the user's own servers. The setting only
/// reaches those, so plex.tv, Emby Connect and the other outside services
/// can't be intercepted while it's on. The app points this at its servers.
bool Function(String host) gIsOwnServerHost = (_) => false;

/// Whether an untrusted certificate from [host] is let through.
bool acceptsUntrustedCertificate(String host) =>
    gAllowSelfSignedCertificates && gIsOwnServerHost(host.toLowerCase());

/// The SHA-256, in base64, of the untrusted certificate each server was
/// accepted with, by host and port. The app loads these at startup.
Map<String, String> gAcceptedCertificates = {};

/// Called when [gAcceptedCertificates] changed, for the app to save it.
void Function() gOnCertificateAccepted = () {};

/// What servers showed in place of the certificate they were accepted with,
/// refused until the user says it's fine. The latest is last.
final gRefusedCertificates = <String, String>{};

/// Called each time a server is refused for that.
void Function() gOnCertificateRefused = () {};

/// Whether the server at [host] and [port] may go on with the untrusted
/// certificate in [der]. The first one it shows is remembered, and after that
/// it has to be the same one.
bool acceptsCertificate(String host, int port, List<int> der) {
  if (!acceptsUntrustedCertificate(host)) return false;
  final server = '${host.toLowerCase()}:$port';
  final shown = base64Encode(sha256.convert(der).bytes);
  final accepted = gAcceptedCertificates[server];
  if (accepted == null) {
    acceptCertificate(server, shown);
  } else if (accepted != shown) {
    gRefusedCertificates
      ..remove(server)
      ..[server] = shown;
    gOnCertificateRefused();
    return false;
  }
  return true;
}

/// The SHA-256 of the untrusted certificate the server at [uri] was accepted
/// with, for a player that makes its own connections.
List<int>? acceptedCertificateFor(Uri uri) {
  if (!acceptsUntrustedCertificate(uri.host)) return null;
  final accepted = gAcceptedCertificates['${uri.host}:${uri.port}'];
  return accepted == null ? null : base64Decode(accepted);
}

/// Remembers [sha256] as the certificate to accept from [server].
void acceptCertificate(String server, String sha256) {
  gAcceptedCertificates[server] = sha256;
  gRefusedCertificates.remove(server);
  gOnCertificateAccepted();
}

/// Whether [error] is a TLS handshake that failed because the server's
/// certificate isn't trusted, which [gAllowSelfSignedCertificates] lets
/// through. dart:io's handshake error reaches Dio untyped, so it's matched by
/// the reason BoringSSL gives, which also keeps this safe to build for web.
bool isUntrustedCertificate(Object? error) {
  if (error is! DioException) return false;
  return error.type == DioExceptionType.badCertificate ||
      '${error.error}'.contains('CERTIFICATE_VERIFY_FAILED');
}

/// Whether [error] means the server wanted a client certificate (mTLS) and
/// didn't get one it accepts.
bool isClientCertificateRejected(Object? error) {
  if (error is! DioException) return false;
  final reason = '${error.error}';
  // TLS 1.3 servers send certificate_required. Over TLS 1.2 OpenSSL sends
  // handshake_failure and Go sends bad_certificate.
  if (reason.contains('CERTIFICATE_REQUIRED') ||
      reason.contains('SSLV3_ALERT_BAD_CERTIFICATE') ||
      reason.contains('SSLV3_ALERT_HANDSHAKE_FAILURE')) {
    return true;
  }
  // nginx finishes the handshake and answers with a 400 page instead.
  final statusCode = error.response?.statusCode;
  if (statusCode == 400 || statusCode == 496) {
    return '${error.response?.data}'.contains(
      'No required SSL certificate was sent',
    );
  }
  return false;
}
