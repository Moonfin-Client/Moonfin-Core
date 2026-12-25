import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../auth/repositories/session_repository.dart';
import '../../l10n/current_app_localizations.dart';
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
/// in from the active Jellyfin server ([interceptor]), so every screen shows
/// them without knowing about it. Search, sort orders and artwork stay the
/// server's, and so does anything read inside [serverText].
class MetadataLanguage {
  MetadataLanguage._();

  static const _maxCached = 5000;
  static const _batch = 200;
  static const _timeout = Duration(seconds: 4);

  /// How long a translation, or Moonbase having none, is kept before it is
  /// asked again, so a metadata refresh on the server shows up.
  static const _keepFound = Duration(hours: 1);
  static const _keepMissing = Duration(minutes: 10);

  /// Translations by server and language, then item id. A null value means
  /// Moonbase had nothing for that item.
  static final Map<String, Map<String, _Cached>> _cache = {};
  static final Dio _dio = Dio();
  static final Map<String, Future<Map<String, MetadataTranslation>?>>
  _inflight = {};
  static const _requestTimeout = Duration(seconds: 60);

  static const _serverTextZone = #moonfinMetadataServerText;
  static const _serverTextExtra = 'moonfinMetadataServerText';

  /// Runs [action] with the server's own titles and summaries in every item
  /// it reads: for code that saves an item back or keeps it, like the
  /// metadata editor and downloads.
  static Future<T> serverText<T>(Future<T> Function() action) =>
      runZoned(action, zoneValues: {_serverTextZone: true});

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

  /// A Dio interceptor for the Jellyfin client of [serverId] that puts titles
  /// and overviews in the viewer's language into item answers. [client] is
  /// read lazily since the interceptor is built before the client.
  ///
  /// Only the active server's answers change: the setting, and the ping that
  /// says Moonbase can translate, are the active server's. Search answers
  /// keep the server's text, since a search matches the server's titles.
  static Interceptor interceptor(
    String serverId,
    MediaServerClient Function() client,
  ) => InterceptorsWrapper(
    onRequest: (options, handler) {
      if (Zone.current[_serverTextZone] == true) {
        options.extra[_serverTextExtra] = true;
      }
      handler.next(options);
    },
    onResponse: (response, handler) async {
      try {
        if (_translates(serverId, response.requestOptions)) {
          await _translate(serverId, client(), response.data);
        }
      } catch (e) {
        debugPrint('[Moonfin] metadata language skipped: $e');
      }
      handler.next(response);
    },
  );

  static bool _translates(String serverId, RequestOptions request) {
    if (request.extra[_serverTextExtra] == true) return false;
    if (request.queryParameters.keys.any(
      (key) => key.toLowerCase() == 'searchterm',
    )) {
      return false;
    }
    final getIt = GetIt.instance;
    return !getIt.isRegistered<SessionRepository>() ||
        getIt<SessionRepository>().activeServerId == serverId;
  }

  static Future<void> _translate(
    String serverId,
    MediaServerClient client,
    Object? data,
  ) async {
    final items = itemMapsIn(data);
    if (items.isEmpty) return;
    await _translateText(serverId, client, items);
  }

  static Future<void> _translateText(
    String serverId,
    MediaServerClient client,
    List<Map<String, dynamic>> items,
  ) async {
    final language = textLanguage;
    if (language == null) return;
    final scope = '$serverId|$language';
    final cache = _cache.putIfAbsent(scope, () => {});
    final now = DateTime.now();
    cache.removeWhere((_, entry) => !entry.freshAt(now));
    final ids = idsToTranslate(items);
    // This answer's own translations: a later request may clear the cache
    // while this one waits, and that must not drop the ones it already has.
    final found = <String, MetadataTranslation?>{
      for (final id in ids)
        if (cache[id] case final cached?) id: cached.value,
    };
    final missing = ids.where((id) => !found.containsKey(id)).toList();
    // Ids already asked by another answer wait on that request instead.
    final ask = missing
        .where((id) => !_inflight.containsKey('$scope|$id'))
        .toList();
    for (var i = 0; i < ask.length; i += _batch) {
      final chunk = ask.sublist(i, (i + _batch).clamp(0, ask.length));
      final request = _fetch(client, language, chunk).then((answer) {
        // Unreachable: keep the server's text, ask again later.
        if (answer == null) return null;
        if (cache.length + chunk.length > _maxCached) cache.clear();
        final at = DateTime.now();
        for (final id in chunk) {
          cache[id] = _Cached(answer[id], at);
        }
        return answer;
      });
      for (final id in chunk) {
        _inflight['$scope|$id'] = request;
      }
      unawaited(
        request.whenComplete(() {
          for (final id in chunk) {
            _inflight.remove('$scope|$id');
          }
        }),
      );
    }
    final waits = {for (final id in missing) ?_inflight['$scope|$id']};
    // A cold server can take longer than a screen should wait. Past [_timeout]
    // the screen shows the server's text and the request goes on filling the
    // cache for the next answers.
    if (waits.isNotEmpty) {
      await Future.wait(
        waits.map(
          (request) => request.then((answer) {
            if (answer != null) found.addAll(answer);
          }),
        ),
      ).timeout(_timeout, onTimeout: () => const []);
    }
    // The setting changed while this answer waited: the screen that asked is
    // reloading in the new language, so this one keeps the server's text.
    if (textLanguage != language) return;
    applyTranslations(items, found);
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
          connectTimeout: _timeout,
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

class _Cached {
  _Cached(this.value, this.at);

  final MetadataTranslation? value;
  final DateTime at;

  bool freshAt(DateTime now) =>
      now.difference(at) <
      (value == null
          ? MetadataLanguage._keepMissing
          : MetadataLanguage._keepFound);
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
/// for them stays as small as it was. A translated item keeps its server name
/// as `SortName` when it had none, so sorting in the app matches the
/// server's.
@visibleForTesting
void applyTranslations(
  List<Map<String, dynamic>> items,
  Map<String, MetadataTranslation?> cache,
) {
  for (final item in items) {
    // The server's value of each field changed, for [withServerText].
    void swap(String field, Object value) {
      final kept = item.putIfAbsent(serverTextField, () => <String, dynamic>{});
      if (kept is Map<String, dynamic>) {
        kept.putIfAbsent(field, () => item[field]);
      }
      item[field] = value;
    }

    final own = cache[item['Id']];
    if (own?.name case final String name) {
      if (item['SortName'] == null && item['Name'] is String) {
        swap('SortName', item['Name'] as String);
      }
      swap('Name', name);
    }
    if (own?.overview case final String overview
        when item.containsKey('Overview')) {
      swap('Overview', overview);
    }
    if (own?.tagline case final String tagline
        when item['Taglines'] is List &&
            (item['Taglines'] as List).isNotEmpty) {
      swap('Taglines', [tagline]);
    }
    if (cache[item['SeriesId']]?.name case final String series
        when item.containsKey('SeriesName')) {
      swap('SeriesName', series);
    }
    if (cache[item['SeasonId']]?.name case final String season
        when item.containsKey('SeasonName')) {
      swap('SeasonName', season);
    }
  }
}

/// Where [applyTranslations] keeps the server's own value of each field it
/// changed.
const serverTextField = 'MoonfinServerText';

/// [data] as the server sent it: the fields [applyTranslations] changed
/// get the server's values back. [data] itself when nothing was changed.
Map<String, dynamic> withServerText(Map<String, dynamic> data) {
  final kept = data[serverTextField];
  if (kept is! Map) return data;
  final restored = {...data}..remove(serverTextField);
  for (final MapEntry(:key, :value) in kept.entries) {
    if (value == null) {
      restored.remove(key);
    } else {
      restored[key as String] = value;
    }
  }
  return restored;
}

/// Whether settings show Metadata language: only when the active server's
/// Moonbase can translate, which also leaves out Emby, Plex and Silo.
bool metadataLanguageSettingShown() {
  final getIt = GetIt.instance;
  return getIt.isRegistered<PluginSyncService>() &&
      getIt<PluginSyncService>().metadataLanguageAvailable;
}

/// The Metadata language setting's value for "Same as app language".
const metadataLanguageApp = 'app';

/// The Metadata language setting as a language code: [metadataLanguageApp]
/// becomes the language the app's interface is shown in ([appLanguage], else
/// the app's resolved locale), region and script included ("pt-BR"), and
/// empty stays empty (the server's).
String resolveMetadataLanguage(String stored, {String? appLanguage}) {
  final code = stored.trim();
  if (code != metadataLanguageApp) return code;
  final tag = appLanguage ?? currentAppLocale().toLanguageTag();
  return tag.replaceAll('_', '-');
}
