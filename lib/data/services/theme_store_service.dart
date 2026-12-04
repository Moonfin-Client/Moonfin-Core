import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui' show Color;

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:moonfin_design/moonfin_design.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'storage_path_service.dart';

class ThemeStoreCatalogEntry {
  final String id;
  final String displayName;
  final String? description;
  final String file;

  /// Background, surface, accent and focus colors from `index-v2.json`.
  /// Empty for a version 1 catalog.
  final List<Color> swatch;

  const ThemeStoreCatalogEntry({
    required this.id,
    required this.displayName,
    this.description,
    required this.file,
    this.swatch = const [],
  });

  factory ThemeStoreCatalogEntry.fromJson(Map<dynamic, dynamic> entry) {
    final swatch = entry['swatch'];
    return ThemeStoreCatalogEntry(
      id: entry['id']?.toString() ?? '',
      displayName:
          entry['displayName']?.toString() ?? entry['id']?.toString() ?? '',
      description: entry['description']?.toString(),
      file: entry['file']?.toString() ?? '',
      swatch: swatch is Map
          ? [
              for (final key in const ['background', 'surface', 'accent', 'focus'])
                ?tryParseThemeColor(swatch[key]),
            ]
          : const [],
    );
  }
}

/// Fetches the community theme catalog from the Moonfin Themes repo and keeps
/// saved themes apart from the server themes that plugin sync rewrites.
class ThemeStoreService {
  ThemeStoreService(this._storagePaths, {@visibleForTesting Dio? dio})
    : _http = dio ?? _dio;

  final StoragePathService _storagePaths;
  final Dio _http;

  static const String _baseUrl =
      'https://raw.githubusercontent.com/Moonfin-Client/Themes/main/';

  static final Dio _dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 8),
      receiveTimeout: const Duration(seconds: 8),
      responseType: ResponseType.plain,
    ),
  );

  /// A catalog file is a theme in the catalog's own folders, so a stray path
  /// can't point the app anywhere else on the host.
  static final _catalogFile = RegExp(r'^(themes|v1)/[a-z0-9_-]+\.theme\.json$');

  /// Reads `index-v2.json`, or `index.json` when the catalog has no v2 index.
  Future<List<ThemeStoreCatalogEntry>> fetchCatalog() async {
    try {
      return await _fetchIndex('index-v2.json');
    } on DioException catch (e) {
      if (e.response?.statusCode != 404) rethrow;
      return _fetchIndex('index.json');
    }
  }

  Future<List<ThemeStoreCatalogEntry>> _fetchIndex(String name) async {
    final response = await _http.get<String>('$_baseUrl$name');
    final decoded = jsonDecode(response.data ?? '{}');
    final themes = decoded is Map ? decoded['themes'] : null;
    if (themes is! List) return const [];
    return themes
        .whereType<Map>()
        .map(ThemeStoreCatalogEntry.fromJson)
        .where((e) => e.id.isNotEmpty && _catalogFile.hasMatch(e.file))
        .toList();
  }

  /// Fetches and validates a theme. Throws [ThemeSpecParseException] or
  /// [FormatException] on a malformed theme and [DioException] when the
  /// catalog can't be reached.
  Future<ThemeSpec> fetchThemeSpec(String file) async {
    final response = await _http.get<String>('$_baseUrl$file');
    final decoded = jsonDecode(response.data ?? '');
    if (decoded is! Map) {
      throw const ThemeSpecParseException('Theme must be a JSON object.');
    }
    return ThemeSpec.fromJson(Map<String, dynamic>.from(decoded));
  }

  /// Saves the catalog theme with [id], for a pick made on another device.
  /// Returns false when the catalog has no such theme. Throws when the
  /// catalog can't be reached.
  Future<bool> saveCatalogTheme(String id) async {
    final entry = (await fetchCatalog()).where((e) => e.id == id).firstOrNull;
    if (entry == null) return false;
    final spec = await fetchThemeSpec(entry.file);
    if (spec.id != id) return false;
    await saveStoreTheme(spec);
    return true;
  }

  static const _refreshedKey = 'theme_store_v2_refreshed';

  /// 3.1 re-saved store themes through `toJson`, which dropped every key it
  /// didn't know. This saves each one again from the catalog, once.
  Future<void> refreshSavedThemesOnce() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (prefs.getBool(_refreshedKey) ?? false) return;
      final saved = _readSaved(prefs);
      if (saved.isNotEmpty) {
        for (final entry in await _fetchIndex('index-v2.json')) {
          if (!saved.containsKey(entry.id)) continue;
          try {
            final spec = await fetchThemeSpec(entry.file);
            if (spec.id == entry.id) await saveStoreTheme(spec);
          } on DioException {
            return;
          } catch (_) {}
        }
      }
      await prefs.setBool(_refreshedKey, true);
    } catch (_) {}
  }

  // Saved themes live in preferences because tvOS clears the offline root on
  // updates, and the root moves when the download location changes.
  static const _prefsKey = 'theme_store_saved_themes';

  Map<String, dynamic> _readSaved(SharedPreferences prefs) {
    try {
      final decoded = jsonDecode(prefs.getString(_prefsKey) ?? '{}');
      if (decoded is Map) return Map<String, dynamic>.from(decoded);
    } catch (_) {}
    return {};
  }

  /// Moves themes that older builds saved as files into [saved] and deletes
  /// the files once that's written.
  Future<void> _migrateLegacyFiles(
    SharedPreferences prefs,
    Map<String, dynamic> saved,
  ) async {
    try {
      final root = await _storagePaths.getThemeCacheDir();
      final dir = Directory('${root.path}/_store');
      if (!await dir.exists()) return;
      final files = dir
          .listSync()
          .whereType<File>()
          .where((f) => f.path.toLowerCase().endsWith('.json'));
      for (final file in files) {
        try {
          final decoded = jsonDecode(await file.readAsString());
          if (decoded is! Map) continue;
          final json = Map<String, dynamic>.from(decoded);
          saved.putIfAbsent(ThemeSpec.fromJson(json).id, () => json);
        } catch (_) {}
      }
      if (await prefs.setString(_prefsKey, jsonEncode(saved))) {
        await dir.delete(recursive: true);
      }
    } catch (_) {}
  }

  /// Loads saved store themes and registers them. Call once at startup,
  /// before the active theme is resolved.
  Future<void> loadAndRegister() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = _readSaved(prefs);
      await _migrateLegacyFiles(prefs, saved);
      final dead = <String>[];
      for (final MapEntry(:key, :value) in saved.entries) {
        try {
          ThemeRegistry.registerStoreTheme(
            ThemeSpec.fromJson(Map<String, dynamic>.from(value as Map)),
          );
        } catch (_) {
          dead.add(key);
        }
      }
      if (dead.isNotEmpty) {
        saved.removeWhere((key, _) => dead.contains(key));
        await prefs.setString(_prefsKey, jsonEncode(saved));
      }
    } catch (_) {}
  }

  /// Registers first, so a reserved id throws before anything is written.
  Future<void> saveStoreTheme(ThemeSpec spec) async {
    ThemeRegistry.registerStoreTheme(spec);
    final prefs = await SharedPreferences.getInstance();
    final saved = _readSaved(prefs)..[spec.id] = spec.toStoredJson();
    await prefs.setString(_prefsKey, jsonEncode(saved));
  }

  Future<void> deleteStoreTheme(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final saved = _readSaved(prefs)..remove(id);
    await prefs.setString(_prefsKey, jsonEncode(saved));
    ThemeRegistry.removeStoreTheme(id);
  }

  Set<String> savedStoreThemeIds() =>
      ThemeRegistry.storeThemes.map((s) => s.id).toSet();
}
