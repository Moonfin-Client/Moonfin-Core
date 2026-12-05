import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/preview/preview_mode.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';

class _MockClient extends Mock implements MediaServerClient {}

class _MockSession extends Mock implements SessionRepository {}

/// The Moonfin plugin: installed, with sync on, and counting every write.
class _Plugin implements HttpClientAdapter {
  final writes = <String>[];

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (options.method != 'GET') {
      writes.add('${options.method} ${options.uri.path}');
    }
    final body = options.uri.path.endsWith('/Moonfin/Ping')
        ? {'installed': true, 'settingsSyncEnabled': true}
        : <String, dynamic>{};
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

  tearDown(() async {
    PreviewMode.reset();
    await GetIt.instance.reset();
  });

  test('preview mode stays off outside a framed web page', () async {
    await PreviewMode.init();
    expect(PreviewMode.active, isFalse);
  });

  test('reads the profile and source from the query', () {
    PreviewMode.activate({'themePreview': '1'});
    expect(
      (PreviewMode.profile, PreviewMode.layout, PreviewMode.source),
      ('tv', InterfaceLayout.tv, PreviewSource.library),
    );
    PreviewMode.activate({
      'themePreview': '1',
      'profile': 'mobile',
      'source': 'sample',
    });
    expect(
      (PreviewMode.profile, PreviewMode.layout, PreviewMode.source),
      ('mobile', InterfaceLayout.phone, PreviewSource.sample),
    );
    PreviewMode.activate({'themePreview': '1', 'profile': 'desktop'});
    expect(PreviewMode.layout, InterfaceLayout.desktop);
  });

  test('a saved session still reads, and no write reaches real storage', () async {
    SharedPreferences.setMockInitialValues({
      'pref_last_server_id': 'srv1',
      'jellyfin_token_srv1': 'secret',
    });
    final real = SharedPreferencesStorePlatform.instance;
    final before = await real.getAll();

    PreviewMode.activate({'themePreview': '1', 'profile': 'mobile'});
    await PreviewMode.isolatePreferences();
    SharedPreferences.resetStatic();
    final store = PreferenceStore();
    await store.init();

    expect(store.getString('pref_last_server_id'), 'srv1');
    expect(store.get(UserPreferences.interfaceLayout), InterfaceLayout.phone);

    final prefs = UserPreferences(store);
    await prefs.set(UserPreferences.posterSize, PosterSize.large);
    await store.setString('pref_last_server_id', 'sample');
    await store.remove('jellyfin_token_srv1');
    await store.clear();

    expect(await real.getAll(), before);
  });

  test('settings never push from the preview', () async {
    SharedPreferences.setMockInitialValues({'pref_last_server_id': 'srv1'});
    final store = PreferenceStore();
    await store.init();
    final prefs = UserPreferences(store);
    final session = _MockSession();
    when(() => session.activeUserId).thenReturn('user1');
    GetIt.instance
      ..registerSingleton<UserPreferences>(prefs)
      ..registerSingleton<SeerrPreferences>(SeerrPreferences(store, session));
    final client = _MockClient();
    when(() => client.baseUrl).thenReturn('http://plugin.test');
    when(() => client.accessToken).thenReturn('token');
    when(() => client.userId).thenReturn('user1');
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    when(() => client.deviceInfo).thenReturn(
      const DeviceInfo(id: 'd', name: 't', appName: 'm', appVersion: '0'),
    );
    final plugin = _Plugin();
    final sync = PluginSyncService(
      prefs,
      store,
      dio: Dio()..httpClientAdapter = plugin,
    );
    await prefs.set(UserPreferences.pluginSyncEnabled, true);
    expect(await sync.refreshAvailability(client), isTrue);

    PreviewMode.activate({'themePreview': '1'});
    await prefs.set(UserPreferences.posterSize, PosterSize.small);
    await sync.pushSettings(client, force: true);
    await sync.pushNotificationPrefs(client);
    expect(plugin.writes, isEmpty);

    // The same calls do push outside the preview, so the check above means
    // something.
    PreviewMode.reset();
    await sync.pushSettings(client, force: true);
    expect(plugin.writes, isNotEmpty);
  });
}
