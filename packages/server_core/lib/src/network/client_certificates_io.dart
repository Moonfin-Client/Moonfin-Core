import 'dart:io';

import 'client_certificate_material.dart';
import 'insecure_certificates.dart';

final _contexts = Expando<SecurityContext>();

/// Makes [client] present the certificate bound to each host it connects to,
/// and hold a server with an untrusted certificate to the one it was accepted
/// with.
///
/// An [HttpClient] holds one [SecurityContext] for its whole life, so the
/// context has to be picked per connection instead. dart:io tunnels proxied
/// connections with the client's own context, so mTLS through a proxy isn't
/// supported.
void applyClientCertificates(HttpClient client, {SecurityContext? fallback}) {
  // Only used through a proxy, where the server's own certificate can't be told
  // from the rest of its chain, so it isn't remembered.
  client.badCertificateCallback = (_, host, _) =>
      acceptsUntrustedCertificate(host);
  client.connectionFactory = (uri, proxyHost, proxyPort) async {
    if (proxyHost != null) return Socket.startConnect(proxyHost, proxyPort!);
    final secure = uri.isScheme('https') || uri.isScheme('wss');
    // WebSocket upgrades arrive here as https://host:0, and dart:io only fills
    // in the default port on its own connect path.
    final port = uri.port != 0 ? uri.port : (secure ? 443 : 80);
    if (!secure) return Socket.startConnect(uri.host, port);
    final certificate = clientCertificateFor(uri.host);
    var untrusted = false;
    final connecting = await SecureSocket.startConnect(
      uri.host,
      port,
      context: certificate == null
          ? fallback
          : _contexts[certificate] ??= _contextFor(certificate),
      // This can get any certificate of the chain, and more than once, so the
      // server's own is checked below.
      onBadCertificate: (_) =>
          untrusted = acceptsUntrustedCertificate(uri.host),
    );
    return ConnectionTask.fromSocket(
      connecting.socket.then((socket) {
        final shown = socket.peerCertificate;
        if (untrusted &&
            (shown == null ||
                !acceptsCertificate(uri.host, port, shown.der))) {
          socket.destroy();
          throw const HandshakeException(
            'CERTIFICATE_VERIFY_FAILED: not the certificate accepted before',
          );
        }
        return socket;
      }),
      connecting.cancel,
    );
  };
}

SecurityContext _contextFor(ClientCertificateMaterial certificate) {
  return SecurityContext(withTrustedRoots: true)
    ..useCertificateChainBytes(certificate.chainPem.codeUnits)
    ..usePrivateKeyBytes(certificate.keyPem.codeUnits)
    // Same as the default context, for proxies that still renegotiate.
    ..allowLegacyUnsafeRenegotiation = true;
}
