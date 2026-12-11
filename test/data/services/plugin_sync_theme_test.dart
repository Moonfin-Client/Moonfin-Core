import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/server_messages_service.dart';
import 'package:moonfin/data/services/storage_path_service.dart';
import 'package:moonfin/data/services/synced_fields.dart';
import 'package:moonfin/data/services/theme_store_service.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockClient extends Mock implements MediaServerClient {}

class _MockSessionRepository extends Mock implements SessionRepository {}

/// A messages read that waits for [gate], or throws when [fails].
class _SlowMessages extends ServerMessagesService {
  _SlowMessages() : super(PreferenceStore(), dio: Dio());
  final gate = Completer<void>();
  bool fails = false;
  int calls = 0;

  @override
  Future<void> refresh(MediaServerClient client, {String? serverId}) async {
    calls++;
    if (fails) throw StateError('messages read failed');
    await gate.future;
  }
}

Map<String, dynamic> _theme(String id) =>
    ThemeRegistry.resolveById(ThemeRegistry.moonfinId).toJson()
      ..['id'] = id
      ..['displayName'] = id;

/// The plugin endpoints a sync touches, plus the theme catalog.
class _Adapter implements HttpClientAdapter {
  Map<String, dynamic> resolvedProfile = {};
  Object? serverThemes = const [];
  Duration themesDelay = Duration.zero;
  final Map<String, Object> catalog = {};
  final List<Uri> requests = [];
  Map<String, dynamic>? pushedProfile;
  int pushCount = 0;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final uri = options.uri;
    requests.add(uri);
    final path = uri.path;
    Object? body;
    if (uri.host == 'raw.githubusercontent.com') {
      body = catalog[path.split('/main/').last];
    } else if (path.endsWith('/Moonfin/Ping')) {
      body = {'installed': true, 'settingsSyncEnabled': true};
    } else if (path.contains('/Moonfin/Settings/Resolved/')) {
      body = resolvedProfile;
    } else if (path.contains('/Moonfin/Settings/Profile/')) {
      if (options.method == 'POST') {
        pushCount++;
        pushedProfile = Map<String, dynamic>.from(
          (options.data as Map)['profile'] as Map,
        );
      }
      body = {};
    } else if (path.endsWith('/Moonfin/Themes')) {
      await Future<void>.delayed(themesDelay);
      body = serverThemes;
    }

    if (body == null) return ResponseBody.fromString('', 404);
    return ResponseBody.fromString(
      jsonEncode(body),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _Adapter adapter;
  late UserPreferences prefs;
  late PluginSyncService service;
  late _MockClient client;

  setUp(() async {
    SharedPreferences.setMockInitialValues({'pref_last_server_id': 'srv1'});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);

    final session = _MockSessionRepository();
    when(() => session.activeUserId).thenReturn('user1');
    GetIt.instance.registerSingleton<SeerrPreferences>(
      SeerrPreferences(store, session),
    );

    client = _MockClient();
    when(() => client.baseUrl).thenReturn('http://plugin.test');
    when(() => client.accessToken).thenReturn('token');
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    when(() => client.deviceInfo).thenReturn(
      const DeviceInfo(
        id: 'dev1',
        name: 'test',
        appName: 'moonfin',
        appVersion: '0.0.0',
      ),
    );

    adapter = _Adapter();
    final dio = Dio()..httpClientAdapter = adapter;
    service = PluginSyncService(
      prefs,
      store,
      dio: dio,
      themeStore: ThemeStoreService(_DirStorage(Directory.systemTemp), dio: dio),
    );

    await prefs.set(UserPreferences.pluginSyncEnabled, true);
    expect(await service.refreshAvailability(client), isTrue);
    GetIt.instance.registerSingleton<MediaServerClient>(client);
  });

  tearDown(() async {
    ThemeRegistry.replaceCustomThemes(const []);
    for (final spec in ThemeRegistry.storeThemes) {
      ThemeRegistry.removeStoreTheme(spec.id);
    }
    await GetIt.instance.reset();
  });

  Future<void> pull(Map<String, dynamic> profile) async {
    adapter.resolvedProfile = profile;
    await service.handleServerEvent(client, {'type': 'settingsUpdated'});
  }

  group('visualTheme', () {
    test('accepts the snake ids older Smart-TV builds send', () async {
      await pull({'visualTheme': 'neon_pulse'});
      expect(prefs.get(UserPreferences.visualTheme), VisualThemeId.neonPulse);

      await pull({'visualTheme': '8bit_hero'});
      expect(prefs.get(UserPreferences.visualTheme), VisualThemeId.eightbitHero);
    });

    test('accepts the camelCase names', () async {
      await pull({'visualTheme': 'eightbitHero'});
      expect(prefs.get(UserPreferences.visualTheme), VisualThemeId.eightbitHero);

      await pull({'visualTheme': 'glass'});
      expect(prefs.get(UserPreferences.visualTheme), VisualThemeId.glass);
    });

    test('goes out in camelCase with the snake id beside it', () async {
      await prefs.set(UserPreferences.visualTheme, VisualThemeId.neonPulse);
      await prefs.set(UserPreferences.customThemeId, 'neon_pulse');

      await service.pushSettings(client, force: true);

      expect(adapter.pushedProfile?['visualTheme'], 'neonPulse');
      expect(adapter.pushedProfile?['customThemeId'], 'neon_pulse');
    });
  });

  group('focusColor', () {
    test("an empty value means Theme Default and goes back out as ''",
        () async {
      await pull({'focusColor': ''});
      expect(prefs.get(UserPreferences.focusColor), AppTheme.themeDefault);

      await service.pushSettings(client, force: true);
      expect(adapter.pushedProfile?['focusColor'], '');
    });

    test('a named color still round trips by name', () async {
      await pull({'focusColor': 'moonfinCyan'});
      expect(prefs.get(UserPreferences.focusColor), AppTheme.moonfinCyan);

      await service.pushSettings(client, force: true);
      expect(adapter.pushedProfile?['focusColor'], 'moonfinCyan');
    });
  });

  test('server themes are asked for in version 2', () async {
    await service.handleServerEvent(client, {'type': 'themesChanged'});

    final themes = adapter.requests.where(
      (u) => u.path.endsWith('/Moonfin/Themes'),
    );
    expect(themes.single.queryParameters['schemaVersion'], '2');
  });

  test('a server theme is cached as it was sent, unknown keys included',
      () async {
    final dir = Directory.systemTemp.createTempSync('theme_cache_test');
    addTearDown(() => dir.deleteSync(recursive: true));
    GetIt.instance.registerSingleton<StoragePathService>(_DirStorage(dir));
    adapter.serverThemes = [
      _theme('server_raw')..['someFutureField'] = 'kept',
    ];

    await service.handleServerEvent(client, {'type': 'themesChanged'});

    final cached = dir
        .listSync(recursive: true)
        .whereType<File>()
        .singleWhere((f) => f.path.endsWith('server_raw.json'));
    expect(jsonDecode(cached.readAsStringSync())['someFutureField'], 'kept');
  });

  test("the last server's cached themes register before sign-in", () async {
    final dir = Directory.systemTemp.createTempSync('theme_cache_test');
    addTearDown(() => dir.deleteSync(recursive: true));
    GetIt.instance.registerSingleton<StoragePathService>(_DirStorage(dir));
    Directory('${dir.path}/srv1').createSync();
    File('${dir.path}/srv1/cached_theme.json')
        .writeAsStringSync(jsonEncode(_theme('cached_theme')));

    await PluginSyncService.hydrateCachedThemesForStartup('srv1');

    expect(ThemeRegistry.availableThemes, contains('cached_theme'));
  });

  test('a sign-in sync applies a server theme its settings pick', () async {
    final dir = Directory.systemTemp.createTempSync('theme_cache_test');
    addTearDown(() => dir.deleteSync(recursive: true));
    GetIt.instance.registerSingleton<StoragePathService>(_DirStorage(dir));
    adapter.serverThemes = [_theme('picked_theme')];
    // The theme list answers after the settings, which are read alongside.
    adapter.themesDelay = const Duration(milliseconds: 50);
    adapter.resolvedProfile = {'customThemeId': 'picked_theme'};

    await service.syncOnLogin(client, serverId: 'srv1');

    expect(ThemeRegistry.availableThemes, contains('picked_theme'));
    expect(prefs.get(UserPreferences.customThemeId), 'picked_theme');
    expect(File('${dir.path}/srv1/picked_theme.json').existsSync(), isTrue);
  });

  group('the sign-in messages read', () {
    late _SlowMessages messages;

    setUp(() {
      final dir = Directory.systemTemp.createTempSync('theme_cache_test');
      addTearDown(() => dir.deleteSync(recursive: true));
      GetIt.instance.registerSingleton<StoragePathService>(_DirStorage(dir));
      messages = _SlowMessages();
      GetIt.instance.registerSingleton<ServerMessagesService>(messages);
      adapter.serverThemes = [_theme('picked_theme')];
      adapter.resolvedProfile = {'customThemeId': 'picked_theme'};
    });

    test('comes after the settings, which apply without waiting for it',
        () async {
      final sync = service.syncOnLogin(client, serverId: 'srv1');
      for (var i = 0;
          i < 100 && !service.hasReadSignInSettings(client, serverId: 'srv1');
          i++) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }

      expect(prefs.get(UserPreferences.customThemeId), 'picked_theme');
      // Whoever waits on the settings goes on before the messages finish.
      expect(service.hasReadSignInSettings(client, serverId: 'srv1'), isTrue);
      expect(messages.gate.isCompleted, isFalse);
      messages.gate.complete();
      expect(await sync, isTrue);
    });

    test('and the settings are dropped when the account changes meanwhile',
        () async {
      adapter.themesDelay = const Duration(milliseconds: 200);
      messages.gate.complete();
      final sync = service.syncOnLogin(client, serverId: 'srv1');
      for (var i = 0;
          i < 100 &&
              !adapter.requests.any((u) => u.path.endsWith('/Moonfin/Themes'));
          i++) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }

      service.resetState();

      // False, so the post-login steps leave the next account alone too.
      expect(await sync, isFalse);
      expect(messages.calls, 0);
      expect(prefs.get(UserPreferences.customThemeId), isEmpty);
    });

    test('failing keeps the settings already applied', () async {
      messages.fails = true;

      await service.syncOnLogin(client, serverId: 'srv1');

      expect(prefs.get(UserPreferences.customThemeId), 'picked_theme');
    });
  });

  group('a missing theme never clears the choice', () {
    test('when the server no longer has it', () async {
      await pull({'customThemeId': 'gone_theme'});
      adapter.serverThemes = const [];

      await service.handleServerEvent(client, {'type': 'themesChanged'});
      await Future<void>.delayed(Duration.zero);

      expect(prefs.get(UserPreferences.customThemeId), 'gone_theme');
    });

    test('when the theme list fails to load', () async {
      await pull({'customThemeId': 'gone_theme'});
      adapter.serverThemes = null;

      await service.handleServerEvent(client, {'type': 'themesChanged'});
      await Future<void>.delayed(Duration.zero);

      expect(prefs.get(UserPreferences.customThemeId), 'gone_theme');
    });

    test('a store pick from another device is found in the catalog', () async {
      adapter.catalog['index-v2.json'] = {
        'themes': [
          {
            'id': 'catalog_pick',
            'displayName': 'Catalog pick',
            'file': 'themes/catalog_pick.theme.json',
          },
        ],
      };
      adapter.catalog['themes/catalog_pick.theme.json'] = _theme(
        'catalog_pick',
      );

      await pull({'customThemeId': 'catalog_pick'});
      for (var i = 0; i < 10 && ThemeRegistry.storeThemes.isEmpty; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 10));
      }

      expect(prefs.get(UserPreferences.customThemeId), 'catalog_pick');
      expect(ThemeRegistry.storeThemes.map((s) => s.id), ['catalog_pick']);
    });
  });

  group('theme layouts', () {
    tearDown(() {
      PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
    });

    test("merges global, then this device's own scope", () {
      // Tests run as a phone.
      final changes = service.themeLayoutChanges({
        'global': {'detailScreenStyle': 'premiere', 'posterSize': 'small'},
        'mobile': {'posterSize': 'large'},
        'tv': {'posterSize': 'medium', 'sidebarStyle': 'reel'},
        'desktop': {'topNavbarStyle': 'atlas'},
      });

      expect(changes, {'detailScreenStyle': 'premiere', 'posterSize': 'large'});
    });

    test('a TV reads the tv scope and skips the bottom bar', () {
      PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);

      final changes = service.themeLayoutChanges({
        'global': {'navbarPosition': 'bottom', 'bottomNavbarStyle': 'split'},
        'mobile': {'libraryStyle': 'docked'},
        'tv': {'sidebarStyle': 'reel'},
      });

      expect(changes, {'sidebarStyle': 'reel'});
    });

    test('skips unknown keys and unsupported values one at a time', () {
      final changes = service.themeLayoutChanges({
        'global': {
          'detailScreenStyle': 'sideways',
          'mediaBarMode': 'spinner',
          'homeBackdropStyle': 'everywhere',
          'calendarStyle': 3,
          // A synced setting, but not one a layout may set.
          'focusColor': 'neonPulseMagenta',
          'someFutureKey': 'x',
          'libraryStyle': 'docked',
          'detailsScreenBlur': 20,
          'browsingBlur': '4',
        },
      });

      expect(changes, {
        'libraryStyle': 'docked',
        'detailsScreenBlur': '20',
        'browsingBlur': '4',
      });
    });

    test('leaves out what already matches, so nothing is asked', () async {
      await prefs.set(UserPreferences.libraryStyle, LibraryStyle.docked);

      expect(
        service.themeLayoutChanges({
          'global': {'libraryStyle': 'docked'},
        }),
        isEmpty,
      );
      expect(service.themeLayoutChanges(null), isEmpty);
      expect(service.themeLayoutChanges({'global': 'nope'}), isEmpty);
    });

    test('Use its layout keeps a snapshot that Restore writes back', () async {
      await prefs.set(UserPreferences.mediaBarMode, 'makd');
      final before = prefs.get(UserPreferences.detailScreenStyle);

      await service.applyThemeLayout(
        service.themeLayoutChanges({
          'global': {
            'detailScreenStyle': 'premiere',
            'mediaBarMode': 'off',
            'homeBackdropStyle': 'off',
            'browsingBlur': 5,
          },
        }),
      );

      expect(prefs.get(UserPreferences.detailScreenStyle), DetailScreenStyle.premiere);
      expect(prefs.get(UserPreferences.mediaBarMode), 'off');
      expect(prefs.get(UserPreferences.mediaBarEnabled), isFalse);
      expect(prefs.get(UserPreferences.homeBackdropStyle), 'off');
      expect(prefs.get(UserPreferences.homeBackdropEnabled), isFalse);
      expect(prefs.get(UserPreferences.browsingBackgroundBlurAmount), 5);
      expect(service.hasThemeLayoutSnapshot, isTrue);

      await service.restoreThemeLayout();

      expect(prefs.get(UserPreferences.detailScreenStyle), before);
      expect(prefs.get(UserPreferences.mediaBarMode), 'makd');
      expect(prefs.get(UserPreferences.mediaBarEnabled), isTrue);
      expect(
        prefs.get(UserPreferences.homeBackdropStyle),
        UserPreferences.homeBackdropFullScreen,
      );
      expect(prefs.get(UserPreferences.homeBackdropEnabled), isTrue);
      expect(prefs.get(UserPreferences.browsingBackgroundBlurAmount), 10);
      expect(service.hasThemeLayoutSnapshot, isFalse);
    });

    test('a newer layout replaces the older snapshot', () async {
      await service.applyThemeLayout({'posterSize': 'small'});
      await service.applyThemeLayout({'posterSize': 'large'});

      await service.restoreThemeLayout();

      expect(prefs.get(UserPreferences.posterSize), PosterSize.small);
    });

    test('the snapshot stays on the device, per server and user', () async {
      final shared = await SharedPreferences.getInstance();
      await shared.setString('pref_last_user_id', 'user1');

      await service.applyThemeLayout({'posterSize': 'small'});

      expect(shared.getString('pref_theme_layout_snapshot_srv1_user1'), isNotEmpty);
      expect(shared.containsKey('pref_theme_layout_snapshot'), isFalse);
      expect(
        syncedFields.map((f) => f.pref.key),
        isNot(contains(UserPreferences.themeLayoutSnapshot.key)),
      );
    });

    test('Use its layout pushes once, like a change made in settings', () async {
      await service.applyThemeLayout(
        service.themeLayoutChanges({
          'global': {'detailScreenStyle': 'premiere', 'posterSize': 'small'},
        }),
      );
      await Future<void>.delayed(const Duration(milliseconds: 1300));

      expect(adapter.pushCount, 1);
      expect(adapter.pushedProfile?['detailScreenStyle'], 'premiere');
      expect(adapter.pushedProfile?['posterSize'], 'small');
      expect(adapter.pushedProfile, isNot(contains('themeLayoutSnapshot')));
    });

    test('a sync never applies a theme layout', () async {
      final before = prefs.get(UserPreferences.detailScreenStyle);
      adapter.serverThemes = [
        _theme('laid_out')
          ..['layout'] = {
            'global': {'detailScreenStyle': 'premiere', 'posterSize': 'small'},
          },
      ];

      await service.handleServerEvent(client, {'type': 'themesChanged'});
      await pull({'customThemeId': 'laid_out'});
      await Future<void>.delayed(Duration.zero);

      expect(prefs.get(UserPreferences.customThemeId), 'laid_out');
      expect(ThemeRegistry.availableThemes['laid_out']?.layout, isNotNull);
      expect(prefs.get(UserPreferences.detailScreenStyle), before);
      expect(prefs.get(UserPreferences.posterSize), PosterSize.medium);
      expect(service.hasThemeLayoutSnapshot, isFalse);
    });
  });
}

class _DirStorage extends StoragePathService {
  _DirStorage(this.dir);
  final Directory dir;

  @override
  Future<Directory> getThemeCacheDir() async => dir;
}
