import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:server_core/server_core.dart';

import '../auth/models/server.dart';
import '../auth/models/user.dart';
import '../auth/repositories/server_repository.dart';
import '../auth/repositories/session_repository.dart';
import '../auth/repositories/user_repository.dart';
import '../auth/store/authentication_preferences.dart';
import '../auth/store/authentication_store.dart';
import '../data/preview/sample_catalog.dart';
import '../data/preview/sample_server.dart';
import '../data/preview/sample_stand_ins.dart';
import '../data/repositories/calendar_repository.dart';
import '../data/repositories/offline_repository.dart';
import '../data/repositories/seerr_repository.dart';
import '../data/services/media_server_client_factory.dart';
import '../data/services/pending_rating_store.dart';
import '../data/services/plugin_sync_service.dart';
import '../data/services/storage_path_service.dart';
import '../di/modules/app_module.dart';
import '../di/modules/server_module.dart';
import '../preference/preference_constants.dart';
import '../preference/user_preferences.dart';
import '../ui/navigation/app_router.dart';
import '../ui/navigation/destinations.dart';
import '../ui/theme/app_theme_controller.dart';
import '../util/pin_code_util.dart';
import 'preview_bridge.dart';
import 'preview_mode.dart';
import 'preview_mode_io.dart'
    if (dart.library.js_interop) 'preview_mode_web.dart'
    as impl;
import 'preview_scenes.dart';

PreviewScenes? _scenes;

/// Reads `preview/library.json` beside the app. A test reads its fixture.
@visibleForTesting
Future<SampleCatalog> Function() loadSampleCatalog = () =>
    SampleCatalog.load(impl.appBaseUri.resolve('preview/library.json'));

/// Hands the editor's messages to a bridge, which queues them until
/// [startPreviewSession] says the preview is ready.
void attachPreviewBridge(AppThemeController theme) {
  if (!PreviewMode.active) return;
  final bridge = PreviewBridge(
    origin: impl.pageOrigin,
    post: impl.postToParent,
    theme: theme,
    prefs: GetIt.instance<UserPreferences>(),
    sync: GetIt.instance<PluginSyncService>(),
    openScene: (scene) async => _scenes?.open(appRouter, scene),
  );
  PreviewBridge.instance = bridge;
  impl.subscribe(bridge.receive);
}

/// Signs the preview in, opens Home and tells the editor it's ready. The
/// browser's own session restores for `source=library`, and the sample
/// library stands in when it doesn't or when the editor asked for it.
Future<void> startPreviewSession() async {
  final hasSession = _hasSavedSession();
  final restored =
      PreviewMode.source == PreviewSource.library &&
      hasSession &&
      await _restoreBrowserSession();

  SampleCatalog? catalog;
  var sampleMissing = false;
  if (!restored) {
    try {
      catalog = await loadSampleCatalog();
    } catch (_) {
      sampleMissing = true;
      catalog = SampleCatalog.fromJson(const {}, impl.appBaseUri);
    }
    await startSampleSession(catalog);
  }

  final scenes = _scenes = await PreviewScenes.resolve(sample: !restored);
  appRouter.go(Destinations.home);

  final bridge = PreviewBridge.instance;
  if (bridge == null) return;
  await bridge.ready((
    profile: PreviewMode.profile,
    source: restored ? 'library' : 'sample',
    // On the sample library, whether My library has a session to try.
    signedIn: PreviewMode.source == PreviewSource.library
        ? restored
        : hasSession,
    scenes: scenes.available,
    licenseLine: catalog?.licenseLine,
  ));
  if (sampleMissing) {
    bridge.error(
      'no-sample-library',
      "The sample library didn't load, so the preview has nothing to show.",
    );
  }
}

bool _hasSavedSession() {
  final getIt = GetIt.instance;
  final authPrefs = getIt<AuthenticationPreferences>();
  final serverId = authPrefs.savedLastServerId;
  final userId = authPrefs.savedLastUserId;
  return serverId.isNotEmpty &&
      userId.isNotEmpty &&
      getIt<AuthenticationStore>().getUser(serverId, userId) != null;
}

Future<bool> _restoreBrowserSession() async {
  final getIt = GetIt.instance;
  final authPrefs = getIt<AuthenticationPreferences>();
  if (authPrefs.shouldAlwaysAuthenticate) return false;
  final userId = authPrefs.loginBehavior == UserSelectBehavior.currentUser
      ? authPrefs.savedAutoLoginUserId
      : authPrefs.savedLastUserId;
  // A PIN guards this profile, and the preview has nobody to ask for it.
  if (userId.isNotEmpty &&
      PinCodeUtil(getIt<PreferenceStore>(), userId).isPinEnabled) {
    return false;
  }
  final session = getIt<SessionRepository>();
  return await session.restoreSession() && session.activeUserId != null;
}

/// Signs in to the sample server. Every write here stays in memory, and the
/// browser's own servers are dropped from it so nothing reads from them.
Future<void> startSampleSession(SampleCatalog catalog) async {
  final getIt = GetIt.instance;
  final authStore = getIt<AuthenticationStore>();
  for (final server in authStore.getServers()) {
    await authStore.removeServer(server.id);
  }
  final now = DateTime.now();
  await authStore.putServer(
    Server(
      id: sampleServerId,
      name: 'Moonfin Sample Library',
      address: sampleServerAddress,
      version: '10.11.0',
      serverType: ServerType.jellyfin,
      dateAdded: now,
    ),
  );
  final user = PrivateUser(
    id: sampleUserId,
    name: sampleUserName,
    serverId: sampleServerId,
    accessToken: 'sample',
    lastUsed: now,
  );
  await authStore.putUser(user);
  await getIt<ServerRepository>().loadStoredServers();

  final client = SampleMediaServerClient(
    catalog,
    deviceInfo: getIt<DeviceInfo>(),
    storagePath: getIt<StoragePathService>(),
    pendingRatings: getIt<PendingRatingStore>(),
    offlineRepo: getIt<OfflineRepository>(),
  );
  getIt<MediaServerClientFactory>().putClient(sampleServerId, client);
  setActiveServerClient(client, offlineRouting: false);
  resetUserScopedSingletons();
  getIt
    ..unregister<CalendarRepository>()
    ..registerLazySingleton<CalendarRepository>(
      () => SampleCalendarRepository(client, catalog),
    )
    ..unregister<SeerrRepository>()
    ..registerLazySingletonAsync<SeerrRepository>(
      () async => SampleSeerrRepository(
        getIt<PreferenceStore>(),
        getIt<SessionRepository>(),
        client,
        catalog,
      ),
    );
  getIt<UserRepository>().setCurrentUser(user);
  getIt<SessionRepository>().startPreviewSession(sampleServerId, sampleUserId);
}
