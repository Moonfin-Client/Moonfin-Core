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
import 'package:moonfin/auth/session_epoch.dart';
import 'package:moonfin/data/repositories/seerr_repository.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/storage_path_service.dart';
import 'package:moonfin/data/services/theme_store_service.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

// An account switch leaves the last account's requests in flight. Whatever
// they bring back after the switch belongs to the account that was left, so
// none of it may land in the settings, themes or plugin state the new account
// now owns.

class _MockClient extends Mock implements MediaServerClient {}

class _MockSessionRepository extends Mock implements SessionRepository {}

class _MockSeerrRepository extends Mock implements SeerrRepository {}

Map<String, dynamic> _theme(String id) =>
    ThemeRegistry.resolveById(ThemeRegistry.moonfinId).toJson()
      ..['id'] = id
      ..['displayName'] = id;

/// Answers the plugin. A request whose path ends with a held suffix waits
/// until [release] lets it through.
class _HoldingAdapter implements HttpClientAdapter {
  Map<String, dynamic> resolvedProfile = {};
  Map<String, dynamic> notificationPrefs = {};
  Object? serverThemes = const [];
  final Map<String, Completer<void>> _held = {};
  final Map<String, Completer<void>> _arrived = {};

  void hold(String suffix) {
    _held[suffix] = Completer<void>();
    _arrived[suffix] = Completer<void>();
  }

  Future<void> arrived(String suffix) => _arrived[suffix]!.future;

  void release(String suffix) => _held.remove(suffix)!.complete();

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final path = options.uri.path;
    if (path.endsWith('/Moonfin/Settings/Stream')) {
      return Completer<ResponseBody>().future;
    }
    for (final entry in _held.entries.toList()) {
      if (path.contains(entry.key)) {
        final arrived = _arrived[entry.key]!;
        if (!arrived.isCompleted) arrived.complete();
        await entry.value.future;
      }
    }
    Object? body;
    if (path.endsWith('/Moonfin/Ping')) {
      body = {
        'installed': true,
        'settingsSyncEnabled': true,
        'notificationCenter': true,
      };
    } else if (path.contains('/Moonfin/Settings/Resolved/')) {
      body = resolvedProfile;
    } else if (path.contains('/Moonfin/Settings/Profile/')) {
      body = {};
    } else if (path.endsWith('/Moonfin/Themes')) {
      body = serverThemes;
    } else if (path.endsWith('/Moonfin/Notifications/Prefs')) {
      body = notificationPrefs;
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

class _DirStorage extends StoragePathService {
  _DirStorage(this.dir);
  final Directory dir;

  @override
  Future<Directory> getThemeCacheDir() async => dir;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _HoldingAdapter adapter;
  late UserPreferences prefs;
  late SeerrPreferences seerrPrefs;
  late PluginSyncService service;
  late SessionEpoch epoch;
  late _MockClient client;

  setUp(() async {
    SharedPreferences.setMockInitialValues({'pref_last_server_id': 'srv1'});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);

    final session = _MockSessionRepository();
    when(() => session.activeUserId).thenReturn('user1');
    seerrPrefs = SeerrPreferences(store, session);
    GetIt.instance.registerSingleton<SeerrPreferences>(seerrPrefs);

    client = _MockClient();
    when(() => client.baseUrl).thenReturn('http://plugin.test');
    when(() => client.accessToken).thenReturn('token');
    when(() => client.userId).thenReturn('user1');
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    when(() => client.deviceInfo).thenReturn(
      const DeviceInfo(
        id: 'dev1',
        name: 'test',
        appName: 'moonfin',
        appVersion: '0.0.0',
      ),
    );
    GetIt.instance.registerSingleton<MediaServerClient>(client);

    final dir = Directory.systemTemp.createTempSync('session_epoch_themes');
    addTearDown(() => dir.deleteSync(recursive: true));
    GetIt.instance.registerSingleton<StoragePathService>(_DirStorage(dir));

    adapter = _HoldingAdapter();
    final dio = Dio()..httpClientAdapter = adapter;
    epoch = SessionEpoch();
    service = PluginSyncService(
      prefs,
      store,
      dio: dio,
      themeStore: ThemeStoreService(_DirStorage(dir), dio: dio),
      sessionEpoch: epoch,
    );
    await prefs.set(UserPreferences.pluginSyncEnabled, true);
  });

  tearDown(() async {
    ThemeRegistry.replaceCustomThemes(const []);
    await GetIt.instance.reset();
  });

  /// What [SessionRepository] does when the account changes.
  void switchAccount() {
    epoch.bump();
    service.resetState();
  }

  group('a settings pull', () {
    setUp(() async {
      expect(await service.refreshAvailability(client), isTrue);
    });

    test('is applied when the account stays', () async {
      adapter.resolvedProfile = {'visualTheme': 'glass'};
      await service.handleServerEvent(client, {'type': 'settingsUpdated'});
      expect(prefs.get(UserPreferences.visualTheme), VisualThemeId.glass);
    });

    test('that answers after a switch is dropped', () async {
      final before = prefs.get(UserPreferences.visualTheme);
      adapter
        ..resolvedProfile = {'visualTheme': 'glass'}
        ..hold('/Moonfin/Settings/Resolved/');
      final pull = service.handleServerEvent(client, {
        'type': 'settingsUpdated',
      });
      await adapter.arrived('/Moonfin/Settings/Resolved/');

      epoch.bump();
      adapter.release('/Moonfin/Settings/Resolved/');
      await pull;

      expect(prefs.get(UserPreferences.visualTheme), before);
    });
  });

  test('a sign-in sync left behind by a switch leaves the new account alone',
      () async {
    final before = prefs.get(UserPreferences.visualTheme);
    adapter
      ..resolvedProfile = {'visualTheme': 'glass'}
      ..hold('/Moonfin/Settings/Resolved/');
    final sync = service.syncOnLogin(client, serverId: 'srv1');
    await adapter.arrived('/Moonfin/Settings/Resolved/');

    // The next account signs in and its own ping finds the plugin.
    switchAccount();
    expect(await service.refreshAvailability(client), isTrue);

    adapter.release('/Moonfin/Settings/Resolved/');
    await sync;

    expect(prefs.get(UserPreferences.visualTheme), before);
    expect(
      service.pluginAvailable,
      isTrue,
      reason: 'the left sync must not reset the new account',
    );
    expect(
      service.hasReadSignInSettings(client, serverId: 'srv1'),
      isFalse,
      reason: "the new account's settings haven't been read yet",
    );
  });

  test('a sign-in sync whose ping answers after a switch writes nothing',
      () async {
    adapter.hold('/Moonfin/Ping');
    final sync = service.syncOnLogin(client, serverId: 'srv1');
    await adapter.arrived('/Moonfin/Ping');

    switchAccount();
    adapter.release('/Moonfin/Ping');
    await sync;

    expect(service.pluginAvailable, isFalse);
  });

  test('server themes that arrive after a switch are not registered',
      () async {
    expect(await service.refreshAvailability(client), isTrue);
    adapter
      ..serverThemes = [_theme('left_account_theme')]
      ..hold('/Moonfin/Themes');
    final event = service.handleServerEvent(client, {'type': 'themesChanged'});
    await adapter.arrived('/Moonfin/Themes');

    switchAccount();
    adapter.release('/Moonfin/Themes');
    await event;

    expect(
      ThemeRegistry.availableThemes,
      isNot(contains('left_account_theme')),
    );
  });

  test('notification choices that arrive after a switch are not saved',
      () async {
    expect(await service.refreshAvailability(client), isTrue);
    final before = seerrPrefs.notifyOnIssues;
    adapter
      ..notificationPrefs = {'notifyOnIssues': !before}
      ..hold('/Moonfin/Notifications/Prefs');
    final sync = service.syncNotificationPrefs(client);
    await adapter.arrived('/Moonfin/Notifications/Prefs');

    epoch.bump();
    adapter.release('/Moonfin/Notifications/Prefs');
    await sync;

    expect(seerrPrefs.notifyOnIssues, before);
  });

  test('a Seerr sign-in for an account that was left does nothing', () async {
    final seerr = _MockSeerrRepository();
    GetIt.instance.registerLazySingletonAsync<SeerrRepository>(
      () async => seerr,
    );
    final left = epoch.capture();
    epoch.bump();

    expect(await service.configureSeerr(client, session: left), isFalse);
    verifyNever(() => seerr.ensureInitialized(force: any(named: 'force')));
  });
}
