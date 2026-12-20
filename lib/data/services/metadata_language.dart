import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../preference/user_preferences.dart';
import 'moonbase_endpoint.dart';
import 'plugin_sync_service.dart';

/// Item types Moonbase can give another language for.
const metadataLanguageItemTypes = {'Movie', 'Series', 'Season', 'Episode'};

/// A title, overview and tagline in the viewer's language; any may be null
/// when no metadata provider has it.
typedef MetadataTranslation = ({
  String? name,
  String? overview,
  String? tagline,
});

/// The viewer's own metadata language (Metadata language setting), served by
/// Moonbase from the library's own metadata providers.
///
/// Titles, overviews and taglines are swapped into item answers as they come
/// in from Jellyfin ([interceptor]), so every screen shows them without
/// knowing about it. Search, sort orders and artwork stay the server's.
class MetadataLanguage {
  MetadataLanguage._();

  static const _maxCached = 5000;
  static const _batch = 200;
  static const _timeout = Duration(seconds: 4);

  /// Translations by language, then item id. A null value means Moonbase had
  /// nothing for that item, so it isn't asked again.
  static final Map<String, Map<String, MetadataTranslation?>> _cache = {};
  static final Dio _dio = Dio();
  static final Map<String, Future<void>> _inflight = {};
  static const _requestTimeout = Duration(seconds: 60);

  /// The language titles are shown in, or null when the server's are kept.
  static String? get textLanguage {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<UserPreferences>()) return null;
    final code = resolveMetadataLanguage(
      getIt<UserPreferences>().get(UserPreferences.metadataLanguage),
    );
    if (code.isEmpty) return null;
    if (!_moonbaseReady) {
      _warnUnsupported(code);
      return null;
    }
    _warnedUnsupported = false;
    return code;
  }

  static bool _warnedUnsupported = false;

  /// Says once why a chosen language isn't applied: the server's Moonbase is
  /// missing, or too old to report metadataLanguageSupported in its ping.
  static void _warnUnsupported(String code) {
    if (_warnedUnsupported) return;
    _warnedUnsupported = true;
    debugPrint(
      '[MetadataLanguage] metadata language "$code" not applied: the server '
      'ping does not report metadataLanguageSupported (Moonbase missing or '
      'too old)',
    );
  }

  static bool get _moonbaseReady {
    final getIt = GetIt.instance;
    return getIt.isRegistered<UserPreferences>() &&
        getIt.isRegistered<PluginSyncService>() &&
        getIt<PluginSyncService>().metadataLanguageAvailable;
  }

  /// A Dio interceptor for a Jellyfin client that puts titles and overviews in
  /// the viewer's language into item answers. [client] is read lazily since
  /// the interceptor is built before the client.
  static Interceptor interceptor(MediaServerClient Function() client) =>
      InterceptorsWrapper(
        onResponse: (response, handler) async {
          try {
            await _translate(client(), response.data);
          } catch (e) {
            debugPrint('[Moonfin] metadata language skipped: $e');
          }
          handler.next(response);
        },
      );

  static Future<void> _translate(MediaServerClient client, Object? data) async {
    final items = itemMapsIn(data);
    if (items.isEmpty) return;
    await _translateText(client, items);
  }

  static Future<void> _translateText(
    MediaServerClient client,
    List<Map<String, dynamic>> items,
  ) async {
    final language = textLanguage;
    if (language == null) return;
    final cache = _cache.putIfAbsent(language, () => {});
    final missing = idsToTranslate(items)
        .where((id) => !cache.containsKey(id))
        .toList();
    // Ids already asked by another answer wait on that request instead.
    final ask = missing
        .where((id) => !_inflight.containsKey('$language|$id'))
        .toList();
    for (var i = 0; i < ask.length; i += _batch) {
      final chunk = ask.sublist(i, (i + _batch).clamp(0, ask.length));
      final request = _fetch(client, language, chunk).then((answer) {
        // Unreachable: keep the server's text, ask again later.
        if (answer == null) return;
        if (cache.length + chunk.length > _maxCached) cache.clear();
        for (final id in chunk) {
          cache[id] = answer[id];
        }
      });
      for (final id in chunk) {
        _inflight['$language|$id'] = request;
      }
      unawaited(
        request.whenComplete(() {
          for (final id in chunk) {
            _inflight.remove('$language|$id');
          }
        }),
      );
    }
    final waits = {for (final id in missing) ?_inflight['$language|$id']};
    // A cold server can take longer than a screen should wait. Past [_timeout]
    // the screen shows the server's text and the request goes on filling the
    // cache for the next answers.
    if (waits.isNotEmpty) {
      await Future.wait(waits).timeout(_timeout, onTimeout: () => const []);
    }
    applyTranslations(items, cache);
  }

  static Future<Map<String, MetadataTranslation>?> _fetch(
    MediaServerClient client,
    String language,
    List<String> ids,
  ) async {
    final ep = await moonbaseEndpoint(client, _dio);
    if (ep == null) return null;
    try {
      final response = await _dio.get(
        '${ep.base}/Moonfin/Metadata/Translations',
        queryParameters: {'ids': ids.join(','), 'language': language},
        options: Options(
          headers: ep.headers,
          sendTimeout: _timeout,
          receiveTimeout: _requestTimeout,
        ),
      );
      final data = response.data;
      if (data is! Map || data['success'] != true) return null;
      return parseTranslations(data);
    } catch (e) {
      debugPrint('[Moonfin] metadata language fetch failed: $e');
      return null;
    }
  }

  @visibleForTesting
  static void reset() {
    _cache.clear();
  }
}

/// The item maps in a Jellyfin answer that Moonbase can translate: a query
/// result (`Items`), a plain list (`/Items/Latest`) or a single item.
@visibleForTesting
List<Map<String, dynamic>> itemMapsIn(Object? data) {
  final List<Object?> candidates = switch (data) {
    {'Items': final List<Object?> items} => items,
    final List<Object?> list => list,
    {'Id': _, 'Type': _} => [data],
    _ => const [],
  };
  return [
    for (final c in candidates)
      if (c is Map<String, dynamic> &&
          c['Id'] is String &&
          metadataLanguageItemTypes.contains(c['Type']))
        c,
  ];
}

/// The ids to ask Moonbase for: the items, and their series and seasons so
/// `SeriesName` and `SeasonName` can follow.
@visibleForTesting
Set<String> idsToTranslate(List<Map<String, dynamic>> items) => {
  for (final item in items) ...[
    item['Id'] as String,
    if (item['SeriesId'] case final String series when series.isNotEmpty)
      series,
    if (item['SeasonId'] case final String season when season.isNotEmpty)
      season,
  ],
};

@visibleForTesting
Map<String, MetadataTranslation> parseTranslations(
  Map<dynamic, dynamic> data,
) => {
  if (data['items'] case final Map<dynamic, dynamic> items)
    for (final MapEntry(:key, :value) in items.entries)
      if (key is String && value is Map)
        key: (
          name: _text(value['name']),
          overview: _text(value['overview']),
          tagline: _text(value['tagline']),
        ),
};

String? _text(Object? value) =>
    value is String && value.trim().isNotEmpty ? value : null;

/// Puts the cached translations into the item maps. Overview and taglines are
/// only replaced where the answer has them, so a list query that didn't ask
/// for them stays as small as it was.
@visibleForTesting
void applyTranslations(
  List<Map<String, dynamic>> items,
  Map<String, MetadataTranslation?> cache,
) {
  for (final item in items) {
    final own = cache[item['Id']];
    if (own?.name case final String name) item['Name'] = name;
    if (own?.overview case final String overview
        when item.containsKey('Overview')) {
      item['Overview'] = overview;
    }
    if (own?.tagline case final String tagline
        when item['Taglines'] is List &&
            (item['Taglines'] as List).isNotEmpty) {
      item['Taglines'] = [tagline];
    }
    if (cache[item['SeriesId']]?.name case final String series
        when item.containsKey('SeriesName')) {
      item['SeriesName'] = series;
    }
    if (cache[item['SeasonId']]?.name case final String season
        when item.containsKey('SeasonName')) {
      item['SeasonName'] = season;
    }
  }
}

/// The Metadata language setting's value for "Same as app language".
const metadataLanguageApp = 'app';

/// The Metadata language setting as a language code: [metadataLanguageApp]
/// becomes the app's interface language ([appLanguage], else the device's),
/// and empty stays empty (the server's).
String resolveMetadataLanguage(String stored, {String? appLanguage}) {
  final code = stored.trim();
  if (code != metadataLanguageApp) return code;
  final String tag =
      appLanguage ??
      GetIt.instance<UserPreferences>().get(UserPreferences.languageOverride) ??
      'system';
  final locale = tag == 'system' || tag.isEmpty
      ? PlatformDispatcher.instance.locale.languageCode
      : tag;
  return locale.split(RegExp('[-_]'))[0].toLowerCase();
}
