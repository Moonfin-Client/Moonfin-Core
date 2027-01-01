import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockClient extends Mock implements MediaServerClient {}

class _MockSessionRepository extends Mock implements SessionRepository {}

/// Keeps one profile, which a push replaces.
class _ProfileServer implements HttpClientAdapter {
  Map<String, dynamic> profile = {};
  int pushes = 0;
  bool refusesPushes = false;
  FutureOr<void> Function()? duringRead;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final path = options.uri.path;
    Object? body;
    if (path.endsWith('/Moonfin/Ping')) {
      body = {'installed': true, 'settingsSyncEnabled': true};
    } else if (path.contains('/Moonfin/Settings/Resolved/')) {
      body = Map.of(profile);
      await duringRead?.call();
    } else if (path.contains('/Moonfin/Settings/Profile/') &&
        options.method == 'POST' &&
        !refusesPushes) {
      final sent =
          jsonDecode(
                utf8.decode(
                  await requestStream!.expand((chunk) => chunk).toList(),
                ),
              )
              as Map;
      profile = Map<String, dynamic>.from(sent['profile'] as Map);
      pushes++;
      body = {};
    } else if (options.method == 'DELETE') {
      body = {};
    }
    return ResponseBody.fromString(
      jsonEncode(body ?? {}),
      body == null ? 404 : 200,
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

  final synced = UserPreferences.pluginSyncEnabled;
  final overview = UserPreferences.showDescriptionOnPause;
  const overviewKey = 'showDescriptionOnPause';

  late _ProfileServer server;
  late UserPreferences prefs;
  late SeerrPreferences seerr;
  late PluginSyncService service;
  late _MockClient client;

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'pref_last_server_id': 'srv1',
      'pref_last_user_id': 'user1',
    });
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    final session = _MockSessionRepository();
    when(() => session.activeUserId).thenReturn('user1');
    seerr = SeerrPreferences(store, session);
    GetIt.instance.registerSingleton<SeerrPreferences>(seerr);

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

    server = _ProfileServer();
    service = PluginSyncService(
      prefs,
      store,
      dio: Dio()..httpClientAdapter = server,
    );
    await prefs.set(synced, true);
    expect(await service.refreshAvailability(client), isTrue);
    await service.pushSettings(client);
  });

  tearDown(() async {
    service.dispose();
    await GetIt.instance.reset();
  });

  group('catching up with the server', () {
    test('takes what another device changed', () async {
      final before = prefs.get(overview);
      server.profile[overviewKey] = !before;

      await service.pullLatestSettings(client);

      expect(prefs.get(overview), !before);
      expect(server.pushes, 1);
    });

    test('sends a change that was still waiting first', () async {
      final changed = !prefs.get(overview);
      await prefs.set(overview, changed);

      await service.pullLatestSettings(client);

      expect(prefs.get(overview), changed);
      expect(server.profile[overviewKey], changed);
    });

    test('does the same when the server says settings changed', () async {
      final changed = !prefs.get(overview);
      await prefs.set(overview, changed);

      await service.handleServerEvent(client, {'type': 'settingsUpdated'});

      expect(prefs.get(overview), changed);
      expect(server.profile[overviewKey], changed);
    });

    test('keeps a change the server would not take', () async {
      final changed = !prefs.get(overview);
      await prefs.set(overview, changed);
      server.refusesPushes = true;

      await service.pullLatestSettings(client);

      expect(prefs.get(overview), changed);
    });

    test('keeps a change made while the answer was on its way', () async {
      final changed = !prefs.get(overview);
      server.duringRead = () => prefs.set(overview, changed);

      await service.pullLatestSettings(client);

      expect(prefs.get(overview), changed);
    });

    test('does nothing with sync turned off', () async {
      final before = prefs.get(overview);
      await prefs.set(synced, false);
      server.profile[overviewKey] = !before;

      await service.pullLatestSettings(client);

      expect(prefs.get(overview), before);
    });
  });

  test('the Seerr NSFW filter syncs both ways under its own name', () async {
    expect(seerr.blockNsfw, isTrue);
    expect(server.profile['seerrHideNsfw'], isTrue);
    expect(server.profile, isNot(contains('seerrBlockNsfw')));

    await seerr.setBlockNsfw(false);
    await service.pushSettings(client);
    expect(server.profile['seerrHideNsfw'], isFalse);

    server.profile['seerrHideNsfw'] = true;
    await service.pullLatestSettings(client);
    expect(seerr.blockNsfw, isTrue);
  });

  test('the old NSFW value older versions stored is not read', () async {
    server.profile = {'seerrBlockNsfw': false};
    await service.pullLatestSettings(client);
    expect(seerr.blockNsfw, isTrue);
  });

  test('a reset turns the NSFW filter back on', () async {
    await seerr.setBlockNsfw(false);
    server.profile = {};
    await service.resetProfileToDefaults(client, profile: service.syncProfile);
    expect(seerr.blockNsfw, isTrue);
  });

  test('the old word for any language reads as no preference', () async {
    await prefs.set(UserPreferences.fallbackAudioLanguage, 'eng');
    await service.pushSettings(client);
    server.profile['fallbackAudioLanguage'] = 'anyLanguage';

    await service.pullLatestSettings(client);

    expect(prefs.get(UserPreferences.fallbackAudioLanguage), isEmpty);
  });
}
