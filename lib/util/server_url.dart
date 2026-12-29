import 'package:punycoder/punycoder.dart';
import 'package:server_core/server_core.dart' show MediaServerClient;

final _schemeRegex = RegExp(r'^[a-zA-Z][a-zA-Z0-9+.-]*://');

/// Whether a download row's [stored] server belongs to the server known as
/// [serverId] at [baseUrl]. Rows keep the app's server id, or the server's
/// URL when the item came straight from a client.
bool isStoredServer(
  String stored, {
  required String serverId,
  required String baseUrl,
}) {
  if (stored == serverId) return true;
  if (!stored.contains('://')) return false;
  final storedUrl = normalizeServerBaseUrl(stored);
  return storedUrl.isNotEmpty && storedUrl == normalizeServerBaseUrl(baseUrl);
}

String normalizeServerBaseUrl(String input) {
  final trimmed = input.trim();
  if (trimmed.isEmpty) return '';

  final hasScheme = _schemeRegex.hasMatch(trimmed);
  final parseTarget = hasScheme ? trimmed : 'https://$trimmed';

  Uri uri;
  try {
    uri = Uri.parse(parseTarget);
  } catch (_) {
    return _stripTrailingSlash(trimmed);
  }

  final normalizedPath = _normalizeServerPath(uri.pathSegments);
  final host = _normalizeServerHost(uri.host);
  // Uri.host drops the brackets an IPv6 address needs in a URL.
  final normalizedHost = host.contains(':') ? '[$host]' : host;

  if (hasScheme) {
    var result = '${uri.scheme}://$normalizedHost';
    if (uri.hasPort && uri.port != 80 && uri.port != 443) {
      result += ':${uri.port}';
    }
    result += normalizedPath;
    return _stripTrailingSlash(result);
  }

  if (uri.host.isEmpty) {
    return _stripTrailingSlash(trimmed);
  }

  final authority = uri.hasPort && uri.port != 80 && uri.port != 443
      ? '$normalizedHost:${uri.port}'
      : normalizedHost;

  return _stripTrailingSlash(
    normalizedPath.isEmpty ? authority : '$authority$normalizedPath',
  );
}

/// [resolvedAddress] with its host in the Unicode spelling the user typed, or
/// null when [enteredAddress] doesn't spell that same host in Unicode.
///
/// Typed Punycode is never decoded, so a lookalike entered as xn-- stays
/// encoded.
String? serverDisplayAddress({
  required String enteredAddress,
  required String resolvedAddress,
}) {
  final entered = enteredAddress.trim();
  final enteredUri = Uri.tryParse(
    _schemeRegex.hasMatch(entered) ? entered : 'https://$entered',
  );
  final resolvedUri = Uri.tryParse(resolvedAddress);
  if (enteredUri == null || resolvedUri == null) return null;

  String enteredHost;
  try {
    enteredHost = Uri.decodeComponent(enteredUri.host);
  } catch (_) {
    return null;
  }

  if (!enteredHost.runes.any((rune) => rune > 0x7f) ||
      _normalizeServerHost(enteredUri.host) != resolvedUri.host) {
    return null;
  }

  return resolvedAddress.replaceFirst(resolvedUri.host, enteredHost);
}

String _normalizeServerHost(String host) {
  if (host.isEmpty) return host;

  String decodedHost;
  try {
    decodedHost = Uri.decodeComponent(host);
  } catch (_) {
    return host;
  }

  if (!decodedHost.runes.any((rune) => rune > 0x7f)) {
    return host;
  }

  try {
    return domainToAscii(decodedHost).toLowerCase();
  } on FormatException {
    return host;
  }
}

String _normalizeServerPath(List<String> pathSegments) {
  final segments = pathSegments.where((segment) => segment.isNotEmpty).toList();
  if (segments.isEmpty) return '';

  final lower = segments.map((s) => s.toLowerCase()).toList();

  if (lower.length >= 2 &&
      lower[lower.length - 2] == 'web' &&
      lower.last == 'index.html') {
    segments.removeRange(segments.length - 2, segments.length);
  } else if (lower.last == 'web') {
    segments.removeLast();
  }

  if (segments.isEmpty) return '';
  return '/${segments.join('/')}';
}

String _stripTrailingSlash(String value) {
  if (value.endsWith('/')) {
    return value.substring(0, value.length - 1);
  }
  return value;
}

/// The jellyfin-web page that approves a Quick Connect [code], or null when
/// there is no server address or code to build it from.
///
/// Concatenated rather than resolved, which keeps a reverse proxy's base path.
/// The page reads the code from the query string, so a phone that is already
/// signed in approves with one tap instead of typing it.
String? quickConnectApprovalUrl(String baseUrl, String code) {
  final base = normalizeServerBaseUrl(baseUrl);
  final digits = code.replaceAll(RegExp(r'\s'), '');
  if (base.isEmpty || digits.isEmpty) return null;
  return '$base/web/#/quickconnect?code=${Uri.encodeQueryComponent(digits)}';
}

/// Moonbase's page for a Quick Connect [code], which opens it in the Moonfin
/// app or the web app, or null when there is no server address or code.
String? quickConnectMoonbaseUrl(String baseUrl, String code) {
  final base = normalizeServerBaseUrl(baseUrl);
  final digits = code.replaceAll(RegExp(r'\s'), '');
  if (base.isEmpty || digits.isEmpty) return null;
  return '$base/Moonfin/QuickConnect/${Uri.encodeComponent(digits)}';
}

final _tokenParam = RegExp(
  r'[?&]((?:api_?key|x-emby-token|x-plex-token|token)=[^&#]*)',
  caseSensitive: false,
);

/// The access token query parameter of [url] as `name=value`, or null when it
/// has none.
String? tokenParamOf(String url) => _tokenParam.firstMatch(url)?.group(1);

/// [url] without its access token query parameter, for anything that keeps
/// the URL on disk.
String withoutTokenParam(String url) {
  final match = _tokenParam.firstMatch(url);
  if (match == null) return url;
  final before = url.substring(0, match.start);
  final after = url.substring(match.end);
  if (!after.startsWith('&')) return '$before$after';
  return '$before${url[match.start]}${after.substring(1)}';
}

/// Appends the access token query parameter so the URL authenticates itself.
///
/// For fetches that go out without the app's Authorization header. Jellyfin
/// 12 only reads the ApiKey spelling, so the name comes from the server type.
String? tokenAuthedUrl(MediaServerClient client, String? url) {
  if (url == null) return null;
  final token = client.accessToken;
  if (token == null || token.isEmpty || tokenParamOf(url) != null) return url;
  final sep = url.contains('?') ? '&' : '?';
  return '$url$sep${client.serverType.tokenQueryParam}='
      '${Uri.encodeQueryComponent(token)}';
}
