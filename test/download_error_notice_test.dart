import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/auth/models/login_state.dart';
import 'package:moonfin/auth/models/server.dart';
import 'package:moonfin/auth/repositories/auth_repository.dart';
import 'package:moonfin/auth/repositories/server_repository.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/auth/store/authentication_preferences.dart';
import 'package:moonfin/auth/store/authentication_store.dart';
import 'package:moonfin/auth/store/credential_store_web.dart';
import 'package:moonfin/data/database/offline_database.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/offline/offline_catalog.dart';
import 'package:moonfin/data/repositories/offline_repository.dart';
import 'package:moonfin/data/services/background_download_coordinator.dart';
import 'package:moonfin/data/services/download_service.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/services/pending_rating_store.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/saved_media_presence.dart';
import 'package:moonfin/data/services/socket_handler.dart';
import 'package:moonfin/data/services/storage_path_service.dart';
import 'package:moonfin/di/modules/preference_module.dart';
import 'package:moonfin/di/modules/server_module.dart';
import 'package:moonfin/playback/offline_stream_resolver.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/widgets/download_error_listener.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';
import 'package:server_jellyfin/server_jellyfin.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _IdlePlayback extends Fake implements PlaybackManager {
  @override
  Future<void> stop({bool userInitiated = true}) async {}

  @override
  void setResolver(MediaStreamResolver resolver) {}

  @override
  void setPlayerService(PlayerService service) {}
}

class _DisconnectedSocket extends SocketHandler {
  @override
  void connectTo(MediaServerClient client) {}
}

class _KnownJellyfinServers extends ServerRepository {
  _KnownJellyfinServers(super.store, super.factory);

  @override
  Future<Server> withCheckedType(Server server) async => server;
}

void main() {
  testWidgets(
    'shows download errors after password sign-in and a server switch',
    (tester) async {
      final getIt = GetIt.instance;
      SharedPreferences.setMockInitialValues({});
      final store = PreferenceStore();
      await store.init();
      registerPreferenceModule(store);
      final prefs = getIt<UserPreferences>();
      final playback = _IdlePlayback();
      final db = OfflineDatabase(NativeDatabase.memory());
      final offline = OfflineRepository(db);
      final catalog = OfflineCatalog(offline);
      final credentials = CredentialStoreImpl();
      final authStore = AuthenticationStore(credentials);
      await authStore.init();
      final authPrefs = AuthenticationPreferences(store);
      const device = DeviceInfo(
        id: 'moonfin-test',
        name: 'Moonfin test device',
        appName: 'Moonfin',
        appVersion: '3.2.0',
      );
      getIt.registerSingleton(device);
      registerServerModule();
      await getIt.unregister<BackgroundDownloadCoordinator>();
      final factory = getIt<MediaServerClientFactory>();
      final servers = _KnownJellyfinServers(authStore, factory);
      final socket = _DisconnectedSocket();
      final users = UserRepository();
      final pluginDio = Dio()
        ..interceptors.add(InterceptorsWrapper(onRequest: _notFound));
      final plugin = PluginSyncService(prefs, store, dio: pluginDio);
      final session = SessionRepository(
        authStore,
        authPrefs,
        credentials,
        factory,
        socket,
        servers,
        users,
        plugin,
      );
      final auth = AuthRepository(authStore, authPrefs, session, users);
      getIt
        ..registerSingleton<OfflineRepository>(offline)
        ..registerSingleton<OfflineCatalog>(
          catalog,
          dispose: (s) => s.dispose(),
        )
        ..registerSingleton<StoragePathService>(StoragePathService())
        ..registerSingleton<PendingRatingStore>(PendingRatingStore(store))
        ..registerSingleton<OfflineStreamResolver>(
          OfflineStreamResolver(offline),
        )
        ..registerSingleton<PlaybackManager>(playback)
        ..registerSingleton<SocketHandler>(socket, dispose: (s) => s.dispose())
        ..registerSingleton<SeerrPreferences>(SeerrPreferences(store, session))
        ..registerSingleton<UserRepository>(users, dispose: (s) => s.dispose())
        ..registerSingleton<SessionRepository>(
          session,
          dispose: (s) => s.dispose(),
        )
        ..registerSingleton<ServerRepository>(
          servers,
          dispose: (s) => s.dispose(),
        );
      final downloaders = <DownloadService>[];
      final clients = <MediaServerClient>[];
      addTearDown(() async {
        auth.dispose();
        if (getIt.isRegistered<SavedMediaPresence>()) {
          getIt<SavedMediaPresence>().dispose();
        }
        for (final downloader in downloaders) {
          downloader.dispose();
        }
        await getIt.reset();
        for (final client in clients) {
          client.dispose();
        }
        plugin.dispose();
        pluginDio.close();
        await db.close();
      });

      final user = jsonDecode(
        File('test/fixtures/admin/user.json').readAsStringSync(),
      ) as Map<String, dynamic>;
      const movieId = '99a95460c0b74545810b8306f73fb20b';
      const item = {
        'Id': movieId,
        'Type': 'Movie',
        'Name': 'Harbor Light',
        'ProductionYear': 2020,
      };
      Future<DownloadService> signIn(String name) async {
        final server = Server(
          id: name,
          name: name,
          address: 'http://$name.invalid',
          serverType: ServerType.jellyfin,
          version: '12.4.0',
          dateAdded: DateTime.utc(2026),
        );
        await servers.saveServer(server);
        await prefs.set(UserPreferences.pluginMissingOnServer(name), true);
        final client = JellyfinMediaServerClient(
          baseUrl: server.address,
          deviceInfo: device,
          interceptors: [
            InterceptorsWrapper(
              onRequest: (options, handler) {
                final (status, data) = switch (options.path) {
                  '/Users/AuthenticateByName' => (
                    200,
                    {'User': user, 'AccessToken': 'test-session'},
                  ),
                  '/Users/Me' => (200, user),
                  '/Sessions/Capabilities/Full' => (204, null),
                  '/System/Ping' => (200, 'Jellyfin Server'),
                  _ => (404, null),
                };
                if (status == 404) return _notFound(options, handler);
                handler.resolve(
                  Response(
                    requestOptions: options,
                    statusCode: status,
                    data: data,
                  ),
                );
              },
            ),
          ],
        );
        clients.add(client);
        factory.putClient(server.id, client);
        final login = await auth.authenticate(
          client: client,
          serverId: server.id,
          username: 'viewer',
          password: 'disposable-test-password',
        );
        expect(login, isA<Authenticated>());
        expect(
          await session.switchCurrentSession(
            serverId: server.id,
            userId: (login as Authenticated).userId,
          ),
          isTrue,
        );
        final service = getIt<DownloadService>();
        downloaders.add(service);
        return service;
      }

      Future<void> failDownload(
        DownloadService service,
        String serverId,
      ) async {
        final message = await tester.runAsync(() async {
          final error = service.errors.first;
          await service.downloadItem(
            AggregatedItem(
              id: movieId,
              serverId: serverId,
              rawData: Map.of(item),
            ),
          );
          return error.timeout(const Duration(seconds: 3));
        });
        expect(message, contains('404'));
        await tester.pumpAndSettle();
      }

      await tester.pumpWidget(
        const MaterialApp(home: DownloadErrorListener(child: Scaffold())),
      );
      final snackBar = find.widgetWithText(
        SnackBar,
        'Harbor Light: Download source not found (404). The file may no longer be available.',
      );
      try {
        final first = (await tester.runAsync(() => signIn('primary')))!;
        await failDownload(first, 'primary');
        expect(
          snackBar,
          findsOneWidget,
          reason: 'A password sign-in must enable download error notices.',
        );
        tester
            .state<ScaffoldMessengerState>(find.byType(ScaffoldMessenger))
            .removeCurrentSnackBar();
        await tester.pumpAndSettle();
        final second = (await tester.runAsync(() => signIn('secondary')))!;
        await failDownload(first, 'primary');
        expect(snackBar, findsNothing);
        await failDownload(second, 'secondary');
        expect(snackBar, findsOneWidget);
      } finally {
        await tester.pumpWidget(const SizedBox.shrink());
      }
    },
    variant: TargetPlatformVariant({TargetPlatform.fuchsia}),
    timeout: const Timeout(Duration(seconds: 30)),
  );
}

void _notFound(RequestOptions options, RequestInterceptorHandler handler) {
  handler.reject(
    DioException.badResponse(
      statusCode: 404,
      requestOptions: options,
      response: Response(requestOptions: options, statusCode: 404),
    ),
  );
}
