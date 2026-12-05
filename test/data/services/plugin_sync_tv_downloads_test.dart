import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/auth/store/authentication_store.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/util/download_utils.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockClient extends Mock implements MediaServerClient {}

class _MockSessionRepository extends Mock implements SessionRepository {}

/// Serves a stored profile and keeps the profile of every push.
class _ProfileServer implements HttpClientAdapter {
  Map<String, dynamic> profile = {};
  final List<Map<String, dynamic>> pushed = [];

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
      body = profile;
    } else if (path.contains('/Moonfin/Settings/Profile/') &&
        options.method == 'POST') {
      final sent = options.data is Map
          ? options.data as Map
          : jsonDecode(
                  utf8.decode(
                    await requestStream!.expand((chunk) => chunk).toList(),
                  ),
                )
                as Map;
      pushed.add(Map<String, dynamic>.from(sent['profile'] as Map));
      body = {};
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

// Android TV's download opt-in used to be a device switch, while every Core
// device sent the synced TV button list without Download in it. Each account
// carries the switch into its list once, after its first sync, so nobody who
// never opted in sees the download actions turn up.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _ProfileServer server;
  late PreferenceStore store;
  late UserPreferences prefs;
  late PluginSyncService service;
  late _MockClient client;

  Future<void> start({bool? optedIn}) async {
    SharedPreferences.setMockInitialValues({
      'pref_last_server_id': 'srv1',
      'pref_last_user_id': 'user1',
      'tv_offline_downloads': ?optedIn,
      'authentication_store_json': jsonEncode({
        'version': 2,
        'servers': {
          'srv1': {
            'users': {'user1': <String, dynamic>{}},
          },
          'srv2': {
            'users': {'user1': <String, dynamic>{}},
          },
        },
      }),
    });
    store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    final auth = AuthenticationStore();
    await auth.init();
    GetIt.instance.registerSingleton<AuthenticationStore>(auth);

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

    server = _ProfileServer();
    service = PluginSyncService(
      prefs,
      store,
      dio: Dio()..httpClientAdapter = server,
    );
    await prefs.set(UserPreferences.pluginSyncEnabled, true);
    expect(await service.refreshAvailability(client), isTrue);
  }

  Future<void> signInTo(String serverId) async {
    await prefs.set(UserPreferences.lastServerId, serverId);
    await service.syncOnLogin(client, serverId: serverId);
  }

  List<String> pushedList() => [
    for (final id in server.pushed.last['hiddenDetailButtonsTv'] as List) '$id',
  ];

  setUp(() => PlatformDetection.setTvMode(true));

  tearDown(() async {
    service.dispose();
    PlatformDetection.setTvMode(false);
    await GetIt.instance.reset();
  });

  test('each server gets Download back after its first sync, and the old '
      'switch waits for all of them', () async {
    await start(optedIn: false);
    // What every Core device has been pushing since July.
    server.profile = {'hiddenDetailButtonsTv': <String>[]};
    await prefs.set(UserPreferences.hiddenDetailButtonsTv, '');
    expect(showsTvDownloadActions(prefs), isFalse);

    await signInTo('srv1');
    expect(showsTvDownloadActions(prefs), isFalse);
    expect(prefs.get(UserPreferences.hiddenDetailButtonsTv), 'download');
    expect(pushedList(), ['download']);
    expect(store.containsKey('tv_offline_downloads'), isTrue);

    await signInTo('srv2');
    expect(showsTvDownloadActions(prefs), isFalse);
    expect(pushedList(), ['download']);
    expect(store.containsKey('tv_offline_downloads'), isFalse);

    // Once only: a later choice on the account is the user's to keep.
    await prefs.set(UserPreferences.lastServerId, 'srv1');
    await setTvDownloadActionsShown(prefs, true);
    server.profile = {'hiddenDetailButtonsTv': <String>[]};
    await signInTo('srv1');
    expect(showsTvDownloadActions(prefs), isTrue);
  });

  test('a server with no list keeps Download hidden and gets it pushed', () async {
    await start();
    server.profile = {};
    await prefs.set(UserPreferences.hiddenDetailButtonsTv, 'trailer');
    expect(showsTvDownloadActions(prefs), isFalse);

    await signInTo('srv1');
    expect(
      prefs.get(UserPreferences.hiddenDetailButtonsTv),
      'trailer,download',
    );
    expect(pushedList(), ['trailer', 'download']);
    expect(showsTvDownloadActions(prefs), isFalse);
  });

  test('a TV that had opted in keeps the server list and its downloads', () async {
    await start(optedIn: true);
    server.profile = {'hiddenDetailButtonsTv': <String>[]};

    await signInTo('srv1');
    expect(showsTvDownloadActions(prefs), isTrue);
    expect(prefs.get(UserPreferences.hiddenDetailButtonsTv), isEmpty);
    expect(server.pushed, isEmpty);
  });

  test('a TV that had opted in with no list anywhere keeps its downloads', () async {
    await start(optedIn: true);
    server.profile = {};

    await signInTo('srv1');
    expect(showsTvDownloadActions(prefs), isTrue);
  });
}
