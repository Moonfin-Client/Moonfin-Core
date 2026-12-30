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
import 'package:moonfin/data/services/recording_owners_service.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockClient extends Mock implements MediaServerClient {}

class _MockSessionRepository extends Mock implements SessionRepository {}

enum _Server { noPlugin, plugin, unreachable }

/// A server without the plugin answers 404, one with it answers the ping and
/// an empty profile, and an unreachable one never answers.
class _ServerAdapter implements HttpClientAdapter {
  _Server state = _Server.noPlugin;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (state == _Server.unreachable) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'Connection refused',
      );
    }
    final path = options.uri.path;
    if (state == _Server.plugin) {
      if (path.endsWith('/Moonfin/Settings/Stream')) {
        return Completer<ResponseBody>().future;
      }
      Map<String, dynamic>? body;
      if (path.endsWith('/Moonfin/Ping')) {
        body = {'installed': true, 'settingsSyncEnabled': true};
      } else if (path.contains('/Moonfin/Settings/')) {
        body = {};
      }
      if (body != null) {
        return ResponseBody.fromString(
          jsonEncode(body),
          200,
          headers: {
            Headers.contentTypeHeader: [Headers.jsonContentType],
          },
        );
      }
    }
    return ResponseBody.fromString('', 404);
  }

  @override
  void close({bool force = false}) {}
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late UserPreferences prefs;
  late _MockClient client;
  late _ServerAdapter server;
  late PluginSyncService service;

  void useServer(ServerType type) =>
      when(() => client.serverType).thenReturn(type);

  bool missing() =>
      service.isPluginKnownMissingForServer(client, serverId: 'srv1');
  bool initialized() =>
      service.isSyncInitializedForServer(client, serverId: 'srv1');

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
    GetIt.instance.registerSingleton<SeerrPreferences>(
      SeerrPreferences(store, session),
    );

    client = _MockClient();
    when(() => client.baseUrl).thenReturn('http://no-plugin.test');
    when(() => client.accessToken).thenReturn('token');
    when(() => client.deviceInfo).thenReturn(
      const DeviceInfo(
        id: 'dev1',
        name: 'test',
        appName: 'moonfin',
        appVersion: '0.0.0',
      ),
    );
    useServer(ServerType.jellyfin);

    server = _ServerAdapter();
    service = PluginSyncService(
      prefs,
      store,
      dio: Dio()..httpClientAdapter = server,
    );
    addTearDown(service.dispose);
  });

  tearDown(() => GetIt.instance.reset());

  test('a 404 marks the plugin missing and leaves the first sync waiting',
      () async {
    await service.syncOnLogin(client, serverId: 'srv1');

    expect(missing(), isTrue);
    expect(initialized(), isFalse);
    expect(prefs.containsPreference(UserPreferences.homeSectionsJson), isFalse);
  });

  test('a plugin installed later clears the mark and turns sync on', () async {
    await service.syncOnLogin(client, serverId: 'srv1');
    expect(missing(), isTrue);

    server.state = _Server.plugin;
    await service.syncOnLogin(client, serverId: 'srv1');

    expect(missing(), isFalse);
    expect(initialized(), isTrue);
    expect(prefs.get(UserPreferences.pluginSyncEnabled), isTrue);
  });

  test("a server that doesn't answer leaves the mark as it was", () async {
    server.state = _Server.unreachable;
    await service.syncOnLogin(client, serverId: 'srv1');
    expect(missing(), isFalse);

    server.state = _Server.noPlugin;
    await service.syncOnLogin(client, serverId: 'srv1');
    server.state = _Server.unreachable;
    await service.syncOnLogin(client, serverId: 'srv1');
    expect(missing(), isTrue);
  });

  test('a removed plugin is no outage for recording owners', () async {
    final owners = RecordingOwnersService(
      client: () => client,
      dio: Dio()..httpClientAdapter = server,
    );
    addTearDown(owners.dispose);
    GetIt.instance.registerSingleton<RecordingOwnersService>(owners);
    owners.setSupported(true);
    await owners.lookup(itemIds: ['episode1']);
    expect(recordingOwnersOutage(), isTrue);

    server.state = _Server.unreachable;
    await service.refreshAvailability(client);
    expect(recordingOwnersOutage(), isTrue);

    server.state = _Server.noPlugin;
    await service.refreshAvailability(client);
    expect(recordingOwnersOutage(), isFalse);
  });

  test('Emby gets the mark too', () async {
    useServer(ServerType.emby);

    await service.syncOnLogin(client, serverId: 'srv1');

    expect(missing(), isTrue);
  });
}
