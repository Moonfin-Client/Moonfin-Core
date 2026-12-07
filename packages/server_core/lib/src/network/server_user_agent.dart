// User agent sent with every request Moonfin makes to a media server.
//
// Dart's default `Dart/<version> (dart:io)` is rejected outright by some
// reverse proxies and WAFs, so an otherwise reachable server looks
// unreachable and the connection probes exhaust themselves. The
// `Mozilla/5.0 (compatible; ...)` prefix clears those filters while still
// naming Moonfin and its version, so admins can pick the traffic out of
// their access logs.

/// Stands in until startup records the real version.
const _fallbackVersion = 'Flutter';

String _version = _fallbackVersion;

/// The `User-Agent` value for all media-server traffic.
String get serverUserAgent => 'Mozilla/5.0 (compatible; Moonfin/$_version)';

/// The `User-Agent` for Moonbase requests, which also names the device and
/// its platform. Silo's plugin proxy forwards the agent but drops
/// `Authorization` and the `X-Silo-*` headers, so on Silo this is all Moonbase
/// learns about the client calling it, for example on an uploaded log.
String moonbaseUserAgent({required String device, required String platform}) =>
    'Mozilla/5.0 (compatible; Moonfin/$_version; '
    '${_commentPart(device, 80)}; ${_commentPart(platform, 40)})';

/// For `Image.network` and `NetworkImage`, which fetch through a shared client
/// of Flutter's own that nothing can configure, so each call site passes the
/// agent as a header instead.
Map<String, String> get serverImageHeaders => {'User-Agent': serverUserAgent};

/// Records the running app version so it shows up in server access logs.
///
/// Called once during startup. Anything sent before that falls back to an
/// unversioned agent rather than failing, so the ordering isn't critical.
void setServerUserAgentVersion(String version) {
  final sanitized = _versionToken.firstMatch(version.trim())?.group(0) ?? '';
  _version = sanitized.isEmpty ? _fallbackVersion : sanitized;
}

/// A version is one token, so anything the platform reports is taken only up
/// to the first character that doesn't belong in a header. Truncating beats
/// stripping here, which would splice trailing junk onto the number.
final _versionToken = RegExp(r'^[A-Za-z0-9.\-+_]{1,32}');

/// [value] made safe for one `;`-separated part of the agent's comment:
/// printable ASCII only, without the characters that end a part or the
/// comment, and at most [max] characters.
String _commentPart(String value, int max) {
  var part = value
      .replaceAll(_curlyApostrophe, "'")
      .replaceAll(_notCommentText, ' ')
      .replaceAll(_spaces, ' ')
      .trim();
  if (part.length > max) part = part.substring(0, max).trimRight();
  return part.isEmpty ? 'Unknown' : part;
}

/// Apple's default device names ("Sam’s Mac mini") use a typographic
/// apostrophe, which would otherwise turn into a space.
final _curlyApostrophe = RegExp('[\u2018\u2019]');
final _notCommentText = RegExp(r'[^\x20-\x7E]|[();\\]');
final _spaces = RegExp(r'\s+');
