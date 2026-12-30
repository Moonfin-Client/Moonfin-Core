import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:fake_async/fake_async.dart';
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

enum _Server { noPlugin, plugin, unreachable }

/// A server without the plugin answers 404, one with it answers the ping and
/// an empty profile, and an unreachable one never answers.
class _ServerAdapter implements HttpClientAdapter {
  _Server state = _Server.unreachable;
  int pings = 0;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    if (options.uri.path.endsWith('/Moonfin/Ping')) pings++;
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

  late _MockClient client;
  late _ServerAdapter server;
  late PluginSyncService service;

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'pref_last_server_id': 'srv1',
      'pref_last_user_id': 'user1',
    });
    final store = PreferenceStore();
    await store.init();
    final prefs = UserPreferences(store);

    final session = _MockSessionRepository();
    when(() => session.activeUserId).thenReturn('user1');
    GetIt.instance.registerSingleton<SeerrPreferences>(
      SeerrPreferences(store, session),
    );

    client = _MockClient();
    when(() => client.baseUrl).thenReturn('http://offline.test');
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

    server = _ServerAdapter();
    service = PluginSyncService(
      prefs,
      store,
      dio: Dio()..httpClientAdapter = server,
    );
    addTearDown(service.dispose);
  });

  tearDown(() => GetIt.instance.reset());

  test('a ping with no answer leaves the check unanswered', () async {
    await service.syncOnLogin(client, serverId: 'srv1');

    expect(service.signInSyncUnanswered, isTrue);
    expect(service.pluginAvailable, isFalse);
  });

  test(
    'signing in again once the server answers turns the plugin on',
    () async {
      await service.syncOnLogin(client, serverId: 'srv1');

      server.state = _Server.plugin;
      await service.syncOnLogin(client, serverId: 'srv1');

      expect(service.signInSyncUnanswered, isFalse);
      expect(service.pluginAvailable, isTrue);
    },
  );

  test('a later availability check leaves the sign-in sync unanswered',
      () async {
    await service.syncOnLogin(client, serverId: 'srv1');

    server.state = _Server.plugin;
    await service.refreshAvailability(client);

    expect(service.pluginAvailable, isTrue);
    expect(service.signInSyncUnanswered, isTrue);
  });

  test('a server without the plugin is an answer', () async {
    server.state = _Server.noPlugin;
    await service.syncOnLogin(client, serverId: 'srv1');

    expect(service.signInSyncUnanswered, isFalse);
  });

  test('signing out forgets the unanswered check', () async {
    await service.syncOnLogin(client, serverId: 'srv1');

    service.resetState();

    expect(service.signInSyncUnanswered, isFalse);
  });

  test('each sign-in gets its own retries', () {
    fakeAsync((async) {
      service.syncOnLogin(client, serverId: 'srv1');
      async.elapse(const Duration(seconds: 30));
      expect(server.pings, 4);

      service.syncOnLogin(client, serverId: 'srv1');
      async.elapse(const Duration(seconds: 30));
      expect(server.pings, 8);
    });
  });
}
