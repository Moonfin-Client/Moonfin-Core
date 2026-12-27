import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/services/storage_path_service.dart';
import 'package:moonfin/data/services/theme_store_service.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeStoragePathService extends StoragePathService {
  final Directory dir;
  _FakeStoragePathService(this.dir);

  @override
  Future<Directory> getThemeCacheDir() async => dir;
}

Map<String, dynamic> _json(String id) =>
    ThemeRegistry.resolveById(ThemeRegistry.moonfinId).toJson()
      ..['id'] = id
      ..['displayName'] = id;

ThemeSpec _spec(String id) => ThemeSpec.fromJson(_json(id));

/// Serves catalog paths from [files], 404 for the rest, or fails every
/// request like a device with no connection.
class _CatalogAdapter implements HttpClientAdapter {
  final Map<String, Object> files = {};
  bool offline = false;
  final List<String> requested = [];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    requested.add(options.uri.path.split('/main/').last);
    if (offline) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'offline',
      );
    }
    final body = files[options.uri.path.split('/main/').last];
    if (body == null) return ResponseBody.fromString('', 404);
    return ResponseBody.fromString(jsonEncode(body), 200);
  }

  @override
  void close({bool force = false}) {}
}

Future<Map<String, dynamic>> _saved() async {
  final prefs = await SharedPreferences.getInstance();
  return Map<String, dynamic>.from(
    jsonDecode(prefs.getString('theme_store_saved_themes') ?? '{}') as Map,
  );
}

void main() {
  late Directory themeDir;
  late ThemeStoreService service;
  late _CatalogAdapter catalog;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    themeDir = Directory.systemTemp.createTempSync('theme_store_test');
    catalog = _CatalogAdapter();
    service = ThemeStoreService(
      _FakeStoragePathService(themeDir),
      dio: Dio()..httpClientAdapter = catalog,
    );
  });

  tearDown(() {
    for (final spec in ThemeRegistry.storeThemes) {
      ThemeRegistry.removeStoreTheme(spec.id);
    }
    themeDir.deleteSync(recursive: true);
  });

  test('a saved theme survives losing the theme folder', () async {
    await service.saveStoreTheme(_spec('store_a'));
    ThemeRegistry.removeStoreTheme('store_a');
    themeDir.deleteSync(recursive: true);
    themeDir.createSync();

    await service.loadAndRegister();

    expect(service.savedStoreThemeIds(), {'store_a'});
  });

  test('themes saved as files by older builds move into preferences', () async {
    final legacy = Directory('${themeDir.path}/_store')..createSync();
    File(
      '${legacy.path}/store_b.json',
    ).writeAsStringSync(jsonEncode(_spec('store_b').toJson()));

    await service.loadAndRegister();

    expect(service.savedStoreThemeIds(), {'store_b'});
    expect(legacy.existsSync(), isFalse);

    ThemeRegistry.removeStoreTheme('store_b');
    await service.loadAndRegister();
    expect(service.savedStoreThemeIds(), {'store_b'});
  });

  test('a deleted theme stays deleted after a restart', () async {
    await service.saveStoreTheme(_spec('store_c'));
    await service.deleteStoreTheme('store_c');

    await service.loadAndRegister();

    expect(service.savedStoreThemeIds(), isEmpty);
  });

  test("a saved theme keeps keys this client doesn't read", () async {
    final json = _json('store_raw')
      ..['schemaVersion'] = 2
      ..['someFutureField'] = {'nested': true};
    await service.saveStoreTheme(ThemeSpec.fromJson(json));

    expect((await _saved())['store_raw']['someFutureField'], {'nested': true});
  });

  test('a reserved id is refused before anything is written', () async {
    final reserved = ThemeSpec.fromJson(_json(ThemeRegistry.glassId));

    await expectLater(service.saveStoreTheme(reserved), throwsArgumentError);
    expect(await _saved(), isEmpty);
  });

  test('dead entries are dropped on load', () async {
    await service.saveStoreTheme(_spec('store_ok'));
    final prefs = await SharedPreferences.getInstance();
    final saved = await _saved();
    saved['broken'] = {'id': 'broken'};
    saved['glass'] = _json('glass');
    await prefs.setString('theme_store_saved_themes', jsonEncode(saved));
    ThemeRegistry.removeStoreTheme('store_ok');

    await service.loadAndRegister();

    expect(service.savedStoreThemeIds(), {'store_ok'});
    expect((await _saved()).keys, ['store_ok']);
  });

  group('catalog', () {
    test('reads the swatch from index-v2.json', () async {
      catalog.files['index-v2.json'] = {
        'schemaVersion': 2,
        'themes': [
          {
            'id': 'midnight',
            'displayName': 'Midnight',
            'author': 'Someone',
            'file': 'themes/midnight.theme.json',
            'swatch': {
              'background': '#FF0B1020',
              'surface': '#FF131A2E',
              'accent': '#FF4F9DFF',
              'focus': '#FFFFFFFF',
            },
            'features': ['layout', 'fonts'],
          },
        ],
      };

      final entries = await service.fetchCatalog();

      expect(entries.single.file, 'themes/midnight.theme.json');
      expect(entries.single.swatch, const [
        Color(0xFF0B1020),
        Color(0xFF131A2E),
        Color(0xFF4F9DFF),
        Color(0xFFFFFFFF),
      ]);
      expect(catalog.requested, ['index-v2.json']);
    });

    test('falls back to index.json when there is no v2 index', () async {
      catalog.files['index.json'] = {
        'schemaVersion': 1,
        'themes': [
          {'id': 'old', 'displayName': 'Old', 'file': 'v1/old.theme.json'},
        ],
      };

      final entries = await service.fetchCatalog();

      expect(entries.single.id, 'old');
      expect(entries.single.swatch, isEmpty);
      expect(catalog.requested, ['index-v2.json', 'index.json']);
    });

    test('drops an entry whose file leaves the catalog', () async {
      catalog.files['index-v2.json'] = {
        'schemaVersion': 2,
        'themes': [
          {'id': 'up', 'displayName': 'Up', 'file': '../secret.theme.json'},
          {'id': 'away', 'displayName': 'Away', 'file': 'https://x.example/a.theme.json'},
          {'id': 'ok', 'displayName': 'Ok', 'file': 'themes/ok.theme.json'},
        ],
      };

      expect((await service.fetchCatalog()).map((e) => e.id), ['ok']);
    });

    test('a pick from another device is saved from the catalog by id', () async {
      catalog.files['index-v2.json'] = {
        'themes': [
          {'id': 'remote', 'displayName': 'Remote', 'file': 'themes/remote.theme.json'},
        ],
      };
      catalog.files['themes/remote.theme.json'] = _json('remote');

      expect(await service.saveCatalogTheme('remote'), isTrue);
      expect(await service.saveCatalogTheme('missing'), isFalse);
      expect(service.savedStoreThemeIds(), {'remote'});
    });

    test('saved themes are refreshed from the catalog once', () async {
      await service.saveStoreTheme(_spec('store_old'));
      final fresh = _json('store_old')..['edgeGlow'] = true;
      catalog.files['index-v2.json'] = {
        'themes': [
          {'id': 'store_old', 'displayName': 'Old', 'file': 'themes/store_old.theme.json'},
        ],
      };
      catalog.files['themes/store_old.theme.json'] = fresh;

      await service.refreshSavedThemesOnce();
      expect((await _saved())['store_old']['edgeGlow'], isTrue);
      expect(ThemeRegistry.storeThemes.single.edgeGlow, isTrue);

      catalog.requested.clear();
      await service.refreshSavedThemesOnce();
      expect(catalog.requested, isEmpty);
    });

    test('an offline refresh fails quietly and tries again later', () async {
      await service.saveStoreTheme(_spec('store_off'));
      catalog.offline = true;

      await service.refreshSavedThemesOnce();
      expect(service.savedStoreThemeIds(), {'store_off'});

      catalog.offline = false;
      catalog.files['index-v2.json'] = {'themes': []};
      catalog.requested.clear();
      await service.refreshSavedThemesOnce();
      expect(catalog.requested, ['index-v2.json']);
    });
  });
}
