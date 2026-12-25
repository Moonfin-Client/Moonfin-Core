import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:server_core/server_core.dart' show MediaServerClient;
import 'package:shared_preferences/shared_preferences.dart';

import '../auth/store/credential_store.dart';
import '../util/server_url.dart';

/// Car hosts and the artwork provider fetch images without the app's
/// Authorization header, so the URL has to carry the token itself.
String? carAuthedImageUrl(MediaServerClient client, String? url) =>
    tokenAuthedUrl(client, url);

/// Rewrites remote artwork URLs into content:// URIs backed by the native
/// MoonfinArtProvider.
///
/// The Android Auto host fetches browse artwork in its own process, which
/// refuses cleartext http and knows nothing about server auth, so a raw
/// http(s) URL to a home server never loads. Routing it through our provider
/// lets Moonfin download the image in its own process (where cleartext and
/// credentials work) and hand the car a content:// URI it can read. On other
/// platforms the original URL is kept: CarPlay fetches artwork in-process, so
/// it needs no rewrite.
///
/// The provider is exported so the car process can read it, so it only serves
/// hosts we have actually wrapped. [wrap] records each host and [persistHosts]
/// writes them to the shared preferences the provider checks.
///
/// The launcher and car host keep these URIs in their own storage, so [wrap]
/// also takes the server token out of the URL and the provider adds it back
/// from the device's secure storage.
class CarArtwork {
  CarArtwork._();
  static final CarArtwork instance = CarArtwork._();

  static const _hostsKey = 'moonfin_art_hosts';
  static const _tokensKey = 'moonfin_art_tokens';
  static const _tokensEntry = 'artwork';
  static const _tokenParams = {
    'apikey',
    'api_key',
    'x-emby-token',
    'x-plex-token',
    'token',
  };

  String? _authority;
  String? _package;
  Future<void>? _init;
  final Set<String> _hosts = {};
  final Map<String, String> _tokens = {};
  bool _dirty = false;

  bool get _isAndroid =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  /// Resolves the provider authority once. Callers await this before building
  /// media items so [wrap] has the authority ready.
  Future<void> ensureReady() {
    if (!_isAndroid) return Future.value();
    return _init ??= _resolve();
  }

  Future<void> _resolve() async {
    try {
      final info =
          await PackageInfo.fromPlatform().timeout(const Duration(seconds: 5));
      _package = info.packageName;
      _authority = '${info.packageName}.artwork';
    } catch (_) {
      // Do not memoize the failure: with a null authority every wrap() degrades
      // to a raw URL the car host refuses, killing all art for the session.
      // Clearing _init lets the next ensureReady try again.
      _init = null;
    }
    await _moveStoredTokens();
  }

  /// Earlier builds kept the tokens in shared preferences.
  Future<void> _moveStoredTokens() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final stored = prefs.getString(_tokensKey);
      if (stored == null) return;
      for (final entry in (jsonDecode(stored) as Map).entries) {
        _tokens.putIfAbsent('${entry.key}', () => '${entry.value}');
      }
      await _storeTokens(prefs);
    } catch (_) {}
  }

  Future<void> _storeTokens(SharedPreferences prefs) async {
    final tokens = jsonEncode(_tokens);
    final credentials = GetIt.instance<CredentialStore>();
    await credentials.saveToken(_tokensEntry, tokens);
    // A device with no usable secure storage keeps them in shared preferences.
    if (credentials.consumeSecureStorageUnavailable()) {
      await prefs.setString(_tokensKey, tokens);
    } else {
      await prefs.remove(_tokensKey);
    }
  }

  Uri? wrap(String? url) {
    if (url == null) return null;
    // Idempotent: the persisted last-session artUri is already wrapped.
    if (url.startsWith('content://')) return Uri.tryParse(url);
    final authority = _authority;
    if (authority == null) return Uri.tryParse(url);
    final parsed = Uri.tryParse(url);
    final host = parsed?.host;
    if (host != null && host.isNotEmpty && _hosts.add(host)) {
      _dirty = true;
    }
    return Uri(
      scheme: 'content',
      host: authority,
      path: '/img',
      queryParameters: {'u': _withoutToken(url, parsed)},
    );
  }

  /// One of the app's own vector drawables, for the category icons Android
  /// Auto tints. Null elsewhere since CarPlay draws its own symbols.
  Uri? icon(String drawable) {
    final package = _package;
    if (!_isAndroid || package == null) return null;
    return Uri(
      scheme: 'android.resource',
      host: package,
      path: '/drawable/$drawable',
    );
  }

  /// A browse-by-letter tile drawn by MoonfinArtProvider.
  Uri? letter(String letter) {
    final authority = _authority;
    if (!_isAndroid || authority == null) return null;
    return Uri(
      scheme: 'content',
      host: authority,
      path: '/letter',
      queryParameters: {'c': letter},
    );
  }

  String _withoutToken(String url, Uri? parsed) {
    final q = url.indexOf('?');
    if (parsed == null || q < 0) return url;
    final kept = <String>[];
    String? token;
    for (final part in url.substring(q + 1).split('&')) {
      if (_tokenParams.contains(part.split('=').first.toLowerCase())) {
        token = part;
      } else {
        kept.add(part);
      }
    }
    if (token == null) return url;
    final origin = '${parsed.scheme}://${parsed.host}:${parsed.port}';
    if (_tokens[origin] != token) {
      _tokens[origin] = token;
      _dirty = true;
    }
    final base = url.substring(0, q);
    return kept.isEmpty ? base : '$base?${kept.join('&')}';
  }

  /// Writes the hosts and tokens seen so far to where the provider reads them.
  /// Await this before returning media items so they're in place before the
  /// car requests an icon.
  Future<void> persistHosts() async {
    if (!_dirty) return;
    _dirty = false;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_hostsKey, _hosts.join(','));
      await _storeTokens(prefs);
    } catch (_) {
      _dirty = true;
    }
  }
}
