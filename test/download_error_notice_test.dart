import 'dart:async';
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

const _movieId = '99a95460c0b74545810b8306f73fb20b';
const _errorText =
    'Harbor Light: Download source not found (404). The file may no longer be available.';

void main() {
  final notice = find.widgetWithText(SnackBar, _errorText);
  const platform = TargetPlatformVariant({TargetPlatform.fuchsia});
  const timeout = Timeout(Duration(seconds: 30));

  testWidgets(
    'shows download errors after password sign-in and a server switch',
    (tester) async {
      final fixture = await _setUpSessions();
      await _mountListener(tester);
      final first = (await tester.runAsync(() => fixture.signIn('primary')))!;
      await _failDownload(tester, first, fixture.movie('primary'));
      expect(
        notice,
        findsOneWidget,
        reason: 'A password sign-in must enable download error notices.',
      );
      tester
          .state<ScaffoldMessengerState>(find.byType(ScaffoldMessenger))
          .removeCurrentSnackBar();
      await tester.pumpAndSettle();
      final second = (await tester.runAsync(
        () => fixture.signIn('secondary'),
      ))!;
      await _failDownload(tester, first, fixture.movie('primary'));
      expect(notice, findsNothing);
      await _failDownload(tester, second, fixture.movie('secondary'));
      expect(notice, findsOneWidget);
    },
    variant: platform,
    timeout: timeout,
  );

  testWidgets(
    'a download that fails after sign-out shows no notice',
    (tester) async {
      final fixture = await _setUpSessions();
      await _mountListener(tester);
      await tester.runAsync(() async {
        final metadataRequested = Completer<void>();
        final releaseFailure = Completer<void>();
        final service = await fixture.signIn(
          'primary',
          beforeMetadataFailure: () {
            metadataRequested.complete();
            return releaseFailure.future;
          },
        );
        final error = service.errors.first;
        final download = service.downloadItem(fixture.movie('primary'));
        await metadataRequested.future.timeout(const Duration(seconds: 3));
        try {
          await fixture.session.destroyCurrentSession(tokenKnownInvalid: true);
          expect(fixture.session.activeUserId, isNull);
        } finally {
          releaseFailure.complete();
        }
        await download;
        expect(await error.timeout(const Duration(seconds: 3)), _errorText);
      });
      await tester.pumpAndSettle();
      expect(
        notice,
        findsNothing,
        reason: 'A prior account title must stay hidden after sign-out.',
      );
    },
    variant: platform,
    timeout: timeout,
  );

  testWidgets(
    'an error queued before a server switch is dropped',
    (tester) async {
      final fixture = await _setUpSessions();
      final secondary = (await tester.runAsync(
        () => fixture.signIn('secondary'),
      ))!;
      final client = fixture.factory.getClientIfExists('secondary')!;
      final first = (await tester.runAsync(() => fixture.signIn('primary')))!;
      var switched = false;
      final switchOnDelivery = activeDownloadErrors.listen((_) {
        if (switched) return;
        switched = true;
        setActiveServerClient(client);
      });
      addTearDown(switchOnDelivery.cancel);
      await _mountListener(tester);
      try {
        await _failDownload(tester, first, fixture.movie('primary'));
        expect(switched, isTrue);
        expect(GetIt.instance<DownloadService>(), isNot(same(first)));
        expect(
          notice,
          findsNothing,
          reason: 'A queued notice must not cross a server switch.',
        );
      } finally {
        final current = GetIt.instance<DownloadService>();
        if (current != first && current != secondary) current.dispose();
      }
    },
    variant: platform,
    timeout: timeout,
  );
}

Future<void> _mountListener(WidgetTester tester) async {
  await tester.pumpWidget(
    const MaterialApp(home: DownloadErrorListener(child: Scaffold())),
  );
  addTearDown(() => tester.pumpWidget(const SizedBox.shrink()));
}

Future<void> _failDownload(
  WidgetTester tester,
  DownloadService service,
  AggregatedItem movie,
) async {
  final message = await tester.runAsync(() async {
    final error = service.errors.first;
    await service.downloadItem(movie);
    return error.timeout(const Duration(seconds: 3));
  });
  expect(message, _errorText);
  await tester.pumpAndSettle();
}

typedef _SessionFixture = ({
  Future<DownloadService> Function(
    String, {
    Future<void> Function()? beforeMetadataFailure,
  })
  signIn,
  SessionRepository session,
  MediaServerClientFactory factory,
  AggregatedItem Function(String) movie,
});

Future<_SessionFixture> _setUpSessions() async {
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
    ..registerSingleton<OfflineCatalog>(catalog, dispose: (s) => s.dispose())
    ..registerSingleton<StoragePathService>(StoragePathService())
    ..registerSingleton<PendingRatingStore>(PendingRatingStore(store))
    ..registerSingleton<OfflineStreamResolver>(OfflineStreamResolver(offline))
    ..registerSingleton<PlaybackManager>(playback)
    ..registerSingleton<SocketHandler>(socket, dispose: (s) => s.dispose())
    ..registerSingleton<SeerrPreferences>(SeerrPreferences(store, session))
    ..registerSingleton<UserRepository>(users, dispose: (s) => s.dispose())
    ..registerSingleton<SessionRepository>(session, dispose: (s) => s.dispose())
    ..registerSingleton<ServerRepository>(servers, dispose: (s) => s.dispose());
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

  const item = {
    'Id': _movieId,
    'Type': 'Movie',
    'Name': 'Harbor Light',
    'ProductionYear': 2020,
  };
  Future<DownloadService> signIn(
    String name, {
    Future<void> Function()? beforeMetadataFailure,
  }) async {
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
          onRequest: (options, handler) async {
            if (options.path == '/Items/$_movieId') {
              await beforeMetadataFailure?.call();
            }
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
              Response(requestOptions: options, statusCode: status, data: data),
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

  AggregatedItem movie(String serverId) =>
      AggregatedItem(id: _movieId, serverId: serverId, rawData: Map.of(item));

  return (signIn: signIn, session: session, factory: factory, movie: movie);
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
