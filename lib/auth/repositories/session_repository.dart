import 'dart:async';

import 'package:custom_tv_text_field/custom_tv_text_field.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show visibleForTesting;
import 'package:flutter/widgets.dart'
    show
        Actions,
        ActivateIntent,
        AppLifecycleState,
        FocusManager,
        PageRoute,
        WidgetsBinding;

import '../../l10n/current_app_localizations.dart';
import '../../ui/navigation/app_router.dart';
import '../../ui/navigation/destinations.dart';
import '../../ui/navigation/home_refresh_bus.dart';
import '../../ui/screensaver/screensaver_controller.dart';
import '../../ui/widgets/overlay_sheet.dart';
import '../../ui/widgets/floating_notification.dart';

import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:volume_controller/volume_controller.dart';
import 'package:logger/logger.dart';
import 'package:playback_core/playback_core.dart';
import 'package:playback_silo/playback_silo.dart' show siloEndedOnServerMessage;
import 'package:server_core/server_core.dart';
import 'package:server_silo/server_silo.dart'
    show SiloTokens, SiloUsersApi, siloAccessChangedEvent;

import '../../data/models/aggregated_item.dart';
import '../../data/services/carplay_service.dart';
import '../../data/services/connectivity_service.dart';
import '../../data/services/cast/cast_service.dart';
import '../../data/services/crash_report_service.dart';
import '../../data/services/download_notification_service.dart';
import '../../data/services/ios_widget_service.dart';
import '../../data/services/topshelf_service.dart';
import '../../data/services/tv_channels_service.dart';
import '../../data/services/watch_next_service.dart';
import '../../data/services/media_server_client_factory.dart';
import '../services/jellyfin_web_login.dart';
import '../services/silo_household.dart';
import '../services/silo_token_storage.dart';
import '../../data/services/achievements_service.dart';
import '../../data/services/item_membership_service.dart';
import '../../data/utils/merged_copies.dart';
import '../../data/services/plex_tv_service.dart';
import '../../data/services/plugin_sync_service.dart';
import '../../data/services/push_messaging_service.dart';
import '../../data/services/remote_search_session.dart';
import '../../data/services/server_messages_service.dart';
import '../../data/services/silo_playback_control_socket.dart';
import '../../data/services/socket_handler.dart';
import '../../playback/remote_media_notification_service.dart';
import '../../data/services/user_data_sync.dart';
import '../../di/modules/app_module.dart';
import '../../di/modules/playback_module.dart';
import '../../di/modules/server_module.dart';
import '../../playback/media_kit_player_backend.dart';
import '../../playback/native_apple_player_backend.dart';
import '../../playback/audio_handler.dart';
import '../../playback/headless_session_bootstrap.dart';
import '../../playback/last_playback_session_store.dart';
import '../../playback/media_browse_service.dart';
import '../../playback/system_volume.dart';
import '../../preference/preference_constants.dart';
import '../../preference/user_preferences.dart';
import '../../syncplay/syncplay_manager.dart';
import '../../util/fullscreen_helper.dart';
import '../../util/platform_detection.dart';
import '../../util/focus/gamepad/gamepad_key_synthesizer.dart';
import '../store/authentication_preferences.dart';
import '../store/authentication_store.dart';
import '../store/credential_store.dart';
import '../models/server.dart';
import '../models/user.dart';
import 'server_repository.dart';
import 'user_repository.dart';
import '../../watch_party/silo_watch_party_manager.dart';
import '../../preview/preview_mode.dart';

enum SessionState { ready, restoring, switching }

class SessionRepository {
  static const List<String> _baseSupportedRemoteCommands = [
    'DisplayMessage',
    'SetVolume',
    'Mute',
    'Unmute',
    'ToggleMute',
    'SetAudioStreamIndex',
    'SetSubtitleStreamIndex',
    'SetRepeatMode',
    'SetShuffleQueue',
    'GoHome',
    'GoToSearch',
    'SendString',
    'VolumeUp',
    'VolumeDown',
  ];

  static const List<String> _navigationRemoteCommands = [
    'MoveUp',
    'MoveDown',
    'MoveLeft',
    'MoveRight',
    'Select',
    'Back',
  ];

  List<String> get _supportedRemoteCommands => [
    ..._baseSupportedRemoteCommands,
    ..._navigationRemoteCommands,
    // Nothing but a desktop has a window to resize, so anywhere else would be
    // offering a button that does nothing.
    if (PlatformDetection.isDesktop) 'ToggleFullscreen',
  ];

  static const double _volumeStep = 10;
  static const Duration _initialLoginSyncWait = Duration(seconds: 3);

  /// How long the token check waits for the server to answer a ping before
  /// startup goes on to the offline experience. A link that reports up but
  /// routes nowhere would otherwise hold startup for the client's full connect
  /// timeout.
  static const Duration _tokenCheckPingWait = Duration(seconds: 2);

  final AuthenticationStore _authStore;
  final AuthenticationPreferences _authPrefs;
  final CredentialStore _credentialStore;
  final MediaServerClientFactory _clientFactory;
  final SocketHandler _socketHandler;
  final ServerRepository _serverRepository;
  final UserRepository _userRepository;
  final PluginSyncService _pluginSyncService;
  final _logger = Logger();

  String? _activeServerId;
  String? _activeUserId;
  SessionState _state = SessionState.ready;
  int _accountSelectionGeneration = 0;
  int _accountChangesInProgress = 0;
  StreamSubscription<ServerWebSocketMessage>? _remoteCommandSubscription;

  /// Silo's per-session control lane, for a Silo session playing from any
  /// server. Made at the first sign-in.
  SiloPlaybackControlSocket? _siloPlaybackControl;
  RemoteSearchSession? _remoteSearch;
  StreamSubscription<ServerWebSocketMessage>? _pluginEventSubscription;
  StreamSubscription<ServerWebSocketMessage>? _accessChangedSubscription;
  StreamSubscription<void>? _socketConnectionSubscription;
  StreamSubscription<void>? _socketDropSubscription;
  double _lastUnmutedVolume = 100;
  Future<void> _remoteVolumeFlight = Future.value();
  int _remoteVolumeGeneration = 0;
  bool _hasCheckedWriteAccess = false;

  static const Duration _socketIdleGrace = Duration(seconds: 60);
  Timer? _socketIdleTimer;
  bool _socketSuspended = false;

  final _stateController = StreamController<SessionState>.broadcast();

  SessionRepository(
    this._authStore,
    this._authPrefs,
    this._credentialStore,
    this._clientFactory,
    this._socketHandler,
    this._serverRepository,
    this._userRepository,
    this._pluginSyncService, {
    GoRouter? router,
    this._jellyfinWebLogin,
  }) : _router = router ?? appRouter;

  late final _siloTokens = SiloTokenStorage(_authStore);

  final GoRouter _router;

  /// Null unless Moonbase serves the page next to Jellyfin Web.
  final JellyfinWebLogin? _jellyfinWebLogin;

  String get _remoteRoutePath =>
      _router.routerDelegate.currentConfiguration.isEmpty
      ? _router.routeInformationProvider.value.uri.path
      : _router.state.uri.path;

  String? get activeServerId => _activeServerId;
  String? get activeUserId => _activeUserId;

  /// Changes when the current account starts changing. No selection is stable
  /// while a switch or sign-out is in progress.
  int? get accountSelectionGeneration =>
      _accountChangesInProgress == 0 ? _accountSelectionGeneration : null;

  // save or clear the auto login target based on the chosen behavior.
  Future<void> applyAutoLoginForBehavior(UserSelectBehavior behavior) async {
    if (behavior == UserSelectBehavior.currentUser) {
      final serverId = _activeServerId;
      final userId = _activeUserId;
      if (serverId != null && userId != null) {
        await _authPrefs.setAutoLogin(serverId, userId);
      }
    } else {
      await _authPrefs.clearAutoLogin();
    }
  }

  // true when the person using the app right now is the saved auto login user.
  bool get activeUserIsAutoLoginTarget =>
      _activeUserId != null &&
      _activeServerId != null &&
      _authPrefs.savedAutoLoginUserId == _activeUserId &&
      _authPrefs.savedAutoLoginServerId == _activeServerId;

  // the name of the saved auto-login user or null if none.
  String? autoLoginTargetDisplayName() {
    final serverId = _authPrefs.savedAutoLoginServerId;
    final userId = _authPrefs.savedAutoLoginUserId;
    if (serverId.isEmpty || userId.isEmpty) return null;
    return _authStore.getUser(serverId, userId)?.name;
  }

  SessionState get state => _state;
  Stream<SessionState> get stateStream => _stateController.stream;

  bool get hasCheckedWriteAccess => _hasCheckedWriteAccess;
  set hasCheckedWriteAccess(bool value) => _hasCheckedWriteAccess = value;

  Future<bool> restoreSession() async {
    _setState(SessionState.restoring);

    final behavior = _authPrefs.loginBehavior;
    String serverId;
    String userId;

    switch (behavior) {
      case UserSelectBehavior.disabled:
        _setState(SessionState.ready);
        return false;
      case UserSelectBehavior.lastUser:
        serverId = _authPrefs.savedLastServerId;
        userId = _authPrefs.savedLastUserId;
      case UserSelectBehavior.currentUser:
        serverId = _authPrefs.savedAutoLoginServerId;
        userId = _authPrefs.savedAutoLoginUserId;
    }

    if (serverId.isEmpty || userId.isEmpty) {
      _setState(SessionState.ready);
      return false;
    }

    try {
      return await switchCurrentSession(
        serverId: serverId,
        userId: userId,
        validateToken: true,
      );
    } catch (error) {
      // Secure storage refuses on a machine whose keychain the app cannot
      // reach, and an escape from here leaves the session mid switch forever,
      // which strands the startup screen waiting to become ready.
      _logger.w('Restoring the last session failed: $error');
      _setState(SessionState.ready);
      return false;
    }
  }

  Future<bool> switchCurrentSession({
    required String serverId,
    required String userId,
    String? username,
    String? password,
    bool validateToken = false,
  }) => _whileChangingAccount(
    () async {
      final switched = await _switchCurrentSession(
        serverId: serverId,
        userId: userId,
        username: username,
        password: password,
        validateToken: validateToken,
      );
      // Widgets kept for this account would outlive a failed sign-in.
      if (!switched && PlatformDetection.isIOS) await IosWidgetService.clear();
      return switched;
    },
    keepWidgetsOf: (serverId: serverId, userId: userId),
  );

  Future<bool> _switchCurrentSession({
    required String serverId,
    required String userId,
    required String? username,
    required String? password,
    required bool validateToken,
  }) async {
    if (serverId != _activeServerId || userId != _activeUserId) {
      await _stopPlaybackForSessionChange();
    }
    _setState(SessionState.switching);
    _remoteVolumeGeneration++;
    _remoteNavigationGeneration++;
    _remoteSearch?.close();
    _pluginSyncService.resetState();
    _pluginRetryQueued = false;
    _pluginRetryAt = null;
    ItemMembershipService.instance.clearCache();
    forgetOpenedCopies();
    if (GetIt.instance.isRegistered<AchievementsService>()) {
      GetIt.instance<AchievementsService>().reset();
    }
    if (GetIt.instance.isRegistered<ServerMessagesService>()) {
      GetIt.instance<ServerMessagesService>().clear();
    }

    final stored = _serverRepository.getServer(serverId);
    if (stored == null) {
      _logger.w('Server $serverId not found in stored servers');
      _setState(SessionState.ready);
      return false;
    }
    final server = await _serverRepository.withCheckedType(stored);

    final users = _authStore.getUsers(serverId);
    final userIndex = users.indexWhere((u) => u.id == userId);
    if (userIndex < 0) {
      _logger.w('User $userId not found for server $serverId');
      _setState(SessionState.ready);
      return false;
    }
    var user = users[userIndex];

    // A PIN-locked Silo profile without a live proof can't act yet: whoever
    // switches asks for the PIN first. At start-up this sends the
    // person to the server's user grid, where tapping the profile asks.
    if (_siloTokens.needsPin(user)) {
      _logger.i('Silo profile $userId needs its PIN before it can be used');
      _setState(SessionState.ready);
      return false;
    }

    final webLogin = _jellyfinWebLogin;
    if (webLogin != null) {
      final restored = await webLogin.restore(server, user);
      if (restored == null) {
        _logger.i('Signed out of Jellyfin Web, so Moonfin signs out too');
        await _removeEndedLogin(serverId, userId);
        _router.go(Destinations.serverSelect);
        return false;
      }
      user = restored;
    }

    final token = await _credentialStore.getToken(serverId);
    final accessToken = user.accessToken.isNotEmpty ? user.accessToken : token;

    if (accessToken == null || accessToken.isEmpty) {
      _logger.w(
        'No access token available for user $userId on server $serverId',
      );
      _setState(SessionState.ready);
      return false;
    }

    // An address that never answers would hold startup for the whole probe,
    // so the saved one is used past a short wait. The probe carries on and
    // saves a better one for next time.
    final address = await _bestPlexAddress(server)
        .timeout(const Duration(seconds: 2), onTimeout: () => server.address);
    final client = _clientFactory.getClient(
      serverId: serverId,
      serverType: server.serverType,
      baseUrl: address,
    );
    // A client kept from an earlier session still has the old address.
    if (address != server.address) client.baseUrl = address;

    // A Silo profile restores its account's token pair and profile, because
    // the stored access token alone can't refresh.
    _siloTokens.putLogin(
      client: client,
      user: user,
      accessToken: accessToken,
      onEnded: () => _onSiloLoginEnded(serverId, userId, user.name),
    );
    siloClientOf(client)?.onProfileProofRejected = () =>
        _onSiloProofRejected(serverId, userId);
    client.userId = userId;

    // A stored token can be long dead, and everything past this point fires
    // authenticated requests in parallel. One rejected probe here keeps a dead
    // token to a single 401 instead of a burst that trips fail2ban jails.
    ServerUser? validatedUser;
    // The token check itself can be several requests on a slow server, so it
    // keeps the client's timeouts and only a server that doesn't answer a
    // ping in time skips it.
    final serverSilent = validateToken && !await _pingsInTime(client);
    if (serverSilent) {
      // The same verdict the startup probe would reach, taken now so the
      // requests the session fires next go to the downloads catalog instead
      // of each waiting out the connect timeout. The retry keeps asking.
      _reportServerUnanswered();
    } else if (validateToken) {
      try {
        validatedUser = await client.usersApi.getCurrentUser();
      } on DioException catch (e) {
        if (e.response?.statusCode == 401) {
          _logger.w('Stored access token was rejected. Logging out.');
          await _removeEndedLogin(serverId, userId);
          appRouter.go(
            '${Destinations.login}?serverId=$serverId&username=${Uri.encodeComponent(user.name)}',
          );
          return false;
        }
        // Anything else is the server being unreachable, and startup still
        // has to reach the offline experience.
      } catch (_) {}
    }

    setActiveServerClient(client);
    if (GetIt.instance.isRegistered<RemoteMediaNotificationService>()) {
      GetIt.instance<RemoteMediaNotificationService>().clearSessions();
    }
    resetUserScopedSingletons();
    setActiveStreamResolver(client);
    _cancelSocketIdleTimer();
    // A headless boot has no UI to serve, and car browse, playback, and
    // progress reporting all go over REST, so skip the socket there and let
    // onAppResumed connect it if the user opens the app later.
    _socketSuspended = _isHeadlessAndroidBoot();
    if (!_socketSuspended) {
      _socketHandler.connectTo(client);
    }
    _bindRemoteCommandHandling();
    _bindSiloPlaybackControl();
    _bindCapabilityReporting(client);
    _bindPluginEventHandling(client);
    _bindAccessChanges(client);
    userDataSync.bindTo(_socketHandler.events, userId: userId);
    _refreshCarBrowseTree(signedIn: true);

    if (serverId != _activeServerId || userId != _activeUserId) {
      _forgetUnrememberedPinOfActive();
    }
    _activeServerId = serverId;
    _activeUserId = userId;

    // A Silo profile records when it was last used: the account switcher
    // sorts by it, and another server's rows read the most recent one.
    var activeUser = user;
    if (user.isSiloProfile) {
      activeUser = user.copyWith(lastUsed: DateTime.now());
      await _authStore.putUser(activeUser);
    }
    _userRepository.setCurrentUser(activeUser);
    await _authPrefs.setLastServerId(serverId);
    await _authPrefs.setLastUserId(userId);

    // A server that said last time it has no plugin has nothing to sync yet,
    // and on a far away server the wait would run its full length.
    final shouldPrioritizeInitialSync =
        !serverSilent &&
        !_pluginSyncService.isSyncInitializedForServer(
          client,
          serverId: serverId,
        ) &&
        !_pluginSyncService.isPluginKnownMissingForServer(
          client,
          serverId: serverId,
        );
    final Future<void> postLoginSyncFuture = _postLoginSync(
      client,
      user,
      serverId,
      username,
      password,
      preFetchedServerUser: validatedUser,
    ).catchError((_) {});
    _trackPluginSync(postLoginSyncFuture);

    if (shouldPrioritizeInitialSync) {
      // Give first-login server sync a short head start so Home can build
      // from synced preferences, without blocking startup indefinitely.
      await Future.any<void>([
        postLoginSyncFuture,
        Future<void>.delayed(_initialLoginSyncWait),
      ]);
    } else {
      unawaited(postLoginSyncFuture);
    }

    _setState(SessionState.ready);

    return true;
  }

  /// The best address a Plex server answers at right now, saved when it
  /// changed. Without an answer the saved one stays.
  Future<String> _bestPlexAddress(Server server) async {
    if (server.candidateAddresses.length < 2 ||
        !GetIt.instance.isRegistered<PlexTvService>()) {
      return server.address;
    }
    final best = await GetIt.instance<PlexTvService>().findReachableUri(
      server.candidateAddresses,
      server.id,
    );
    if (best == null || best == server.address) return server.address;
    await _serverRepository.saveServer(server.copyWith(address: best));
    return best;
  }

  Future<void> _postLoginSync(
    MediaServerClient client,
    PrivateUser user,
    String serverId,
    String? username,
    String? password, {
    ServerUser? preFetchedServerUser,
  }) async {
    await _reportRemoteCapabilities(client);

    // A server is signed in now, so crash reports from earlier runs can go.
    try {
      unawaited(GetIt.instance<CrashReportService>().flushPending());
    } catch (_) {}

    if (!await _refreshServerUser(
      client,
      user,
      serverId,
      preFetched: preFetchedServerUser,
    )) {
      return;
    }
    unawaited(_syncSiloHousehold(client, user, serverId));

    // The settings entry and the friends button stay hidden until this
    // answers. It doesn't wait for the settings sync, which on a first
    // connection can take long enough to leave them hidden on the home screen.
    if (GetIt.instance.isRegistered<AchievementsService>()) {
      final achievements = GetIt.instance<AchievementsService>();
      unawaited(
        achievements.refreshAvailability(client).then((available) {
          if (available) achievements.startPolling(client);
        }),
      );
    }

    final seerrCameUp = await _syncPlugin(
      client,
      serverId,
      username: username ?? user.name,
      password: password,
    );
    if (seerrCameUp) {
      homeRefreshBus.requestNowOrAfterNavigation(newSectionsOnly: true);
    }
  }

  /// The sign-in or recovery run of the Moonbase steps, if one is going.
  Future<void>? _pluginSyncInFlight;

  /// Set when a retry was asked for while a run was going, so the run is
  /// followed by another if its own check got no answer.
  bool _pluginRetryQueued = false;

  /// When the last retry started, so retries against a server whose Moonbase
  /// keeps failing stay spaced out.
  DateTime? _pluginRetryAt;
  static const _pluginRetryGap = Duration(minutes: 1);

  void _trackPluginSync(Future<void> sync) {
    _pluginSyncInFlight = sync;
    sync.whenComplete(() {
      if (!identical(_pluginSyncInFlight, sync)) return;
      _pluginSyncInFlight = null;
      if (_pluginRetryQueued) {
        _pluginRetryQueued = false;
        _retryUnansweredPluginSync(queued: true);
      }
    });
  }

  /// Runs the Moonbase steps of sign-in: settings sync, push enrollment and
  /// Seerr. Returns whether Seerr came up.
  Future<bool> _syncPlugin(
    MediaServerClient client,
    String serverId, {
    required String username,
    String? password,
  }) async {
    await _pluginSyncService.syncOnLogin(client, serverId: serverId);

    // Register the FCM token now that a session exists. This is where Firebase
    // first starts, and only when the plugin can deliver push.
    if (PlatformDetection.isMobile) {
      try {
        if (GetIt.instance.isRegistered<PushMessagingService>()) {
          await GetIt.instance<PushMessagingService>()
              .registerWithCurrentToken();
        }
      } catch (_) {}
    }
    await _pluginSyncService.syncNotificationPrefs(client);

    return _pluginSyncService.configureSeerr(
      client,
      username: username,
      password: password,
    );
  }

  /// Runs the Moonbase steps again if the sign-in sync got no answer.
  void _retryUnansweredPluginSync({bool queued = false}) {
    if (_pluginSyncInFlight != null) {
      _pluginRetryQueued = true;
      return;
    }
    if (!_pluginSyncService.signInSyncUnanswered) return;
    final at = _pluginRetryAt;
    if (!queued &&
        at != null &&
        DateTime.now().difference(at) < _pluginRetryGap) {
      return;
    }
    final serverId = _activeServerId;
    final userId = _activeUserId;
    final user = _userRepository.currentUser;
    if (serverId == null || userId == null || user == null) return;
    final client = _clientFactory.getClientIfExists(serverId);
    if (client == null) return;
    _pluginRetryAt = DateTime.now();
    _logger.i('Retrying the Moonbase sync');
    _trackPluginSync(
      _syncPlugin(client, serverId, username: user.name)
          .then((_) {
            if (_activeServerId != serverId ||
                _activeUserId != userId ||
                !_pluginSyncService.pluginAvailable) {
              return;
            }
            homeRefreshBus.requestNowOrAfterNavigation(newSectionsOnly: true);
          })
          .catchError((_) {}),
    );
  }

  /// Reads the signed-in user from the server and keeps the stored user's
  /// permissions and the language preferences in step with it. Answers false
  /// when the server turned the login down and the session was ended.
  Future<bool> _refreshServerUser(
    MediaServerClient client,
    PrivateUser user,
    String serverId, {
    ServerUser? preFetched,
  }) async {
    try {
      final serverUser = preFetched ?? await client.usersApi.getCurrentUser();
      final isAdmin = serverUser.policy?.isAdministrator ?? false;
      final canDownload = serverUser.policy?.enableContentDownloading ?? false;
      final canManageSubtitles =
          serverUser.policy?.canFetchRemoteSubtitles ?? false;
      final canManageCollections =
          serverUser.policy?.enableCollectionManagement ?? false;
      final canManageLiveTv =
          serverUser.policy?.enableLiveTvManagement ?? false;

      // The avatar URLs carry this tag, so syncing it shows a picture changed
      // on another device. The client is shared by the server's users, so a
      // reply for someone else keeps the stored tag.
      final imageTag =
          client.serverType == ServerType.plex || serverUser.id != user.id
          ? user.imageTag
          : serverUser.primaryImageTag;
      final imageTagChanged = (imageTag ?? '') != (user.imageTag ?? '');

      if (isAdmin != user.isAdministrator ||
          canDownload != user.canDownload ||
          canManageSubtitles != user.canManageSubtitles ||
          canManageCollections != user.canManageCollections ||
          canManageLiveTv != user.canManageLiveTv ||
          imageTagChanged) {
        // The stored copy can be newer than [user].
        final stored = _authStore.getUser(serverId, user.id) ?? user;
        final updatedUser = stored.copyWith(
          isAdministrator: isAdmin,
          canDownload: canDownload,
          canManageSubtitles: canManageSubtitles,
          canManageCollections: canManageCollections,
          canManageLiveTv: canManageLiveTv,
          imageTag: imageTag,
          clearImageTag: imageTag == null || imageTag.isEmpty,
        );
        await _authStore.putUser(updatedUser);
        // Another user may have signed in during the save.
        if (_activeServerId == serverId && _activeUserId == user.id) {
          _userRepository.setCurrentUser(updatedUser);
        }
      }

      // init language prefs if not already set
      if (serverUser.configuration != null &&
          GetIt.instance.isRegistered<UserPreferences>()) {
        GetIt.instance<UserPreferences>().initLanguagePrefs(
          serverUser.configuration!,
          expectedProfileScope: '${serverId}_${user.id}',
        );
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        _logger.w('Access token expired or unauthorized. Logging out.');
        await destroyCurrentSession(tokenKnownInvalid: true);
        appRouter.go(
          '${Destinations.login}?serverId=$serverId&username=${Uri.encodeComponent(user.name)}',
        );
        return false;
      }
    } catch (_) {}
    return true;
  }

  /// Reads the active Silo account's household again and stores it, so
  /// profiles added, renamed, deleted or locked with a PIN on the web since
  /// sign-in show in the user grid and the switcher. A login stored with the
  /// main profile alone gets its other profiles this way. Best effort: the
  /// next start tries again.
  Future<void> _syncSiloHousehold(
    MediaServerClient client,
    PrivateUser user,
    String serverId,
  ) async {
    final accountId = user.siloAccountId;
    final silo = siloClientOf(client);
    if (accountId == null || silo == null) return;
    try {
      final members = await (silo.usersApi as SiloUsersApi).getHousehold();
      if (members.isEmpty) return;
      await SiloHousehold(_authStore).store(
        serverId: serverId,
        accountId: accountId,
        members: members,
        accessToken: silo.session.accessToken ?? user.accessToken,
      );
    } catch (e) {
      _logger.w('Reading the Silo household failed: $e');
    }
  }

  /// Silo said the login's access changed: the libraries, rating limits or
  /// permissions it decides may be different now. The Silo client has
  /// already forgotten its reads. This reads the user again (a refused login
  /// ends the session as at start) and reloads Home.
  Future<void> _onSiloAccessChanged(MediaServerClient client) async {
    final serverId = _activeServerId;
    final userId = _activeUserId;
    if (serverId == null || userId == null) return;
    final user = _authStore
        .getUsers(serverId)
        .where((u) => u.id == userId)
        .firstOrNull;
    if (user == null) return;
    if (await _refreshServerUser(client, user, serverId)) {
      homeRefreshBus.requestNowOrAfterNavigation();
    }
  }

  /// Called when the app moves to the background. After a grace period this
  /// drops the server websocket, taking the keepalive and reconnect timers
  /// with it, unless something still needs the socket.
  void onAppBackgrounded() {
    _socketIdleTimer?.cancel();
    _socketIdleTimer = Timer(_socketIdleGrace, _evaluateSocketIdle);
  }

  /// Called when the app returns to the foreground. Reconnects the websocket
  /// if it was dropped while backgrounded, and retries an unanswered
  /// Moonbase sync.
  void onAppResumed() {
    _cancelSocketIdleTimer();
    _retryUnansweredPluginSync();
    if (!_socketSuspended) {
      // A socket that dropped while the app sat idle is waiting out its
      // backoff, and the user is here now, so do not make them wait for it.
      _socketHandler.retryNow();
    } else {
      _socketSuspended = false;
      final serverId = _activeServerId;
      if (serverId != null) {
        final client = _clientFactory.getClientIfExists(serverId);
        if (client != null) {
          _socketHandler.connectTo(client);
        }
      }
    }
    if (GetIt.instance.isRegistered<RemoteMediaNotificationService>()) {
      unawaited(GetIt.instance<RemoteMediaNotificationService>().refresh());
    }
  }

  /// Called when the device regains a network or the server answers again, so
  /// a socket part way through its backoff reconnects now rather than at the
  /// end of the wait, and a Moonbase check that got no answer runs again.
  void onNetworkRegained() {
    _retryUnansweredPluginSync();
    if (_socketSuspended) return;
    _socketHandler.retryNow();
  }

  void _evaluateSocketIdle() {
    if (_shouldKeepSocketAlive()) {
      // Check again later so the socket still drops once playback or casting
      // ends while the app stays backgrounded.
      _socketIdleTimer = Timer(_socketIdleGrace, _evaluateSocketIdle);
      return;
    }
    _socketIdleTimer = null;
    _socketHandler.disconnect();
    _socketSuspended = true;
  }

  void _cancelSocketIdleTimer() {
    _socketIdleTimer?.cancel();
    _socketIdleTimer = null;
  }

  /// True when this engine was booted without a UI, which on Android happens
  /// when Android Auto or media resumption binds the media browser service.
  /// Such an engine never receives an activity lifecycle event, so its state
  /// stays null or detached. Treat inactive as having a UI to avoid false
  /// positives.
  bool _isHeadlessAndroidBoot() {
    if (!PlatformDetection.isAndroid) return false;
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    return lifecycle == null || lifecycle == AppLifecycleState.detached;
  }

  /// Background audio still needs the socket for remote control and SyncPlay,
  /// and a joined group or a live cast session needs it too.
  bool _shouldKeepSocketAlive() {
    final getIt = GetIt.instance;
    if (getIt.isRegistered<PlaybackManager>()) {
      final manager = getIt<PlaybackManager>();
      // A paused stream still shows on the server, and the server only
      // offers remote control (Stop included) while the socket is open. A
      // phone keeps a paused video loaded in the background indefinitely, so
      // it still drops the socket to save battery.
      // An external player isn't playing through the manager, and Jellyfin
      // closes the live channel it's playing if the socket goes.
      if (manager.state.isPlaying ||
          manager.playbackDeferredToExternalPlayer ||
          (!PlatformDetection.isMobile && manager.currentResolution != null)) {
        return true;
      }
    }
    if (getIt.isRegistered<SyncPlayManager>() &&
        getIt<SyncPlayManager>().state.groupId != null) {
      return true;
    }
    if (getIt.isRegistered<CastService>() &&
        getIt<CastService>().activeKindNotifier.value != null) {
      return true;
    }
    if (getIt.isRegistered<RemoteMediaNotificationService>() &&
        getIt<RemoteMediaNotificationService>().keepsSocketAlive) {
      return true;
    }
    return false;
  }

  /// Silo refused to renew the login of [userId] on [serverId] (revoked from
  /// Silo's sessions page, or idle past the refresh token's expiry). If that
  /// is still the active session, sign out the way a rejected token at
  /// start-up does, and open the login screen with the name filled in.
  ///
  /// Jellyfin and Emby have no equivalent signal mid-session. Silo's refused
  /// refresh is unambiguous, since only a 401 on the refresh ends a session.
  void _onSiloLoginEnded(String serverId, String userId, String name) {
    if (_activeServerId != serverId || _activeUserId != userId) return;
    // Ended by the removal's own sign-out: removeServer finishes it and the
    // app stays on server select.
    if (_removingServerId == serverId) return;
    _logger.w('Silo refused to renew the login. Signing out.');
    unawaited(() async {
      // The login was the whole account's: its other profiles can't act
      // without it either.
      await _removeSiloSiblings(serverId, userId);
      await destroyCurrentSession(tokenKnownInvalid: true);
      _router.go(
        '${Destinations.login}?serverId=$serverId&username=${Uri.encodeComponent(name)}',
      );
    }());
  }

  /// Silo no longer takes the active profile's PIN proof (its PIN was set,
  /// changed or reset elsewhere). The proof goes, and the server's profiles
  /// open, where picking the profile asks for the PIN again.
  void _onSiloProofRejected(String serverId, String userId) {
    if (_activeServerId != serverId || _activeUserId != userId) return;
    final user = _authStore
        .getUsers(serverId)
        .where((u) => u.id == userId)
        .firstOrNull;
    if (user == null) return;
    _logger.w('Silo refused the profile\'s PIN proof. Asking for the PIN.');
    unawaited(() async {
      try {
        await _siloTokens.forgetProfileToken(user);
      } catch (e) {
        _logger.w('Forgetting the refused PIN proof failed: $e');
      }
      final silo = _clientFactory.getClientIfExists(serverId);
      if (silo != null) siloClientOf(silo)?.profileToken = null;
      _router.go('${Destinations.server}?serverId=$serverId');
    }());
  }

  bool _hasOtherSignedInUser(String? serverId, String? userId) =>
      _authStore.getServers().any(
        (server) => _authStore.getUsers(server.id).any(
          (u) =>
              u.accessToken.isNotEmpty &&
              !(u.serverId == serverId && u.id == userId),
        ),
      );

  /// The other stored profiles of [userId]'s Silo account on [serverId].
  /// Empty for Jellyfin and Emby users and for a lone profile.
  List<PrivateUser> _siloSiblings(String serverId, String? userId) {
    final users = _authStore.getUsers(serverId);
    final accountId = users
        .where((u) => u.id == userId)
        .firstOrNull
        ?.siloAccountId;
    if (accountId == null) return const [];
    return [
      for (final u in users)
        if (u.siloAccountId == accountId && u.id != userId) u,
    ];
  }

  Future<void> _removeSiloSiblings(String serverId, String userId) async {
    for (final sibling in _siloSiblings(serverId, userId)) {
      await _authStore.removeUser(serverId, sibling.id);
    }
  }

  /// How many other profiles of the active user's Silo account are stored
  /// here. "Sign out" takes them too.
  int get activeSiloSiblingCount {
    final serverId = _activeServerId;
    return serverId == null ? 0 : _siloSiblings(serverId, _activeUserId).length;
  }

  Future<bool> _pingsInTime(MediaServerClient client) async {
    try {
      return await client.systemApi.ping().timeout(
        _tokenCheckPingWait,
        onTimeout: () => false,
      );
    } catch (_) {
      // Ping shouldn't throw, but a client that does still means no answer.
      return false;
    }
  }

  void _reportServerUnanswered() {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<ConnectivityService>()) return;
    getIt<ConnectivityService>().reportServerUnanswered();
  }

  /// Leaving a Silo profile whose PIN is asked for every time locks it
  /// again, however it is left: a switch, a sign-out or a rejected token.
  void _forgetUnrememberedPinOfActive() {
    final serverId = _activeServerId;
    final userId = _activeUserId;
    if (serverId == null || userId == null) return;
    final user = _authStore
        .getUsers(serverId)
        .where((u) => u.id == userId)
        .firstOrNull;
    if (user != null) _siloTokens.forgetUnrememberedPin(user);
  }

  /// Signs out a saved login that has ended before it became the active one.
  Future<void> _removeEndedLogin(String serverId, String userId) {
    // Point the teardown at this session so it removes the right stored
    // credentials.
    _forgetUnrememberedPinOfActive();
    _activeServerId = serverId;
    _activeUserId = userId;
    return destroyCurrentSession(tokenKnownInvalid: true);
  }

  /// Signs the whole Silo account out on this device: every stored
  /// profile of the active user's account goes, the login is ended on Silo
  /// and its tokens are forgotten. For any other user it is the same as
  /// [destroyCurrentSession].
  Future<void> signOutSiloAccount() async {
    final serverId = _activeServerId;
    final userId = _activeUserId;
    if (serverId != null && userId != null) {
      await _removeSiloSiblings(serverId, userId);
    }
    await destroyCurrentSession();
  }

  /// [tokenKnownInvalid] is set when the server has already rejected the
  /// token. The push unregister, the logout and the SyncPlay Leave all
  /// authenticate with it, so sending them would only add 401s to the burst
  /// that got us here.
  // Music left playing in the background belongs to the user being left, and
  // the sign-in screen has no mini player to stop it. Running before the token
  // changes reports the stop for that user and takes them out of their
  // SyncPlay group.
  Future<void> _stopPlaybackForSessionChange({
    bool tokenKnownInvalid = false,
  }) async {
    if (GetIt.instance.isRegistered<SyncPlayManager>()) {
      GetIt.instance<SyncPlayManager>().leaveForSessionChange(
        notifyServer: !tokenKnownInvalid,
      );
    }
    if (!GetIt.instance.isRegistered<PlaybackManager>()) return;
    try {
      await GetIt.instance<PlaybackManager>().stop(userInitiated: false);
    } catch (_) {}
  }

  String? _removingServerId;

  /// Removes [serverId] with its saved users, and ends their logins on the
  /// server in the background. The signed-in server is signed out of first,
  /// as with Sign Out.
  Future<void> removeServer(String serverId) async {
    _removingServerId = serverId;
    try {
      if (_activeServerId == serverId) {
        await destroyCurrentSession();
      }
    } finally {
      _removingServerId = null;
      final removed = _serverRepository.getServer(serverId);
      // Read before the store entry goes. The sign-out above has already
      // ended the signed-in login.
      final logins = removed == null
          ? const <(String, SiloTokens?)>[]
          : _savedLogins(removed);
      await _serverRepository.deleteServer(serverId);
      if (removed != null && logins.isNotEmpty) {
        unawaited(
          _serverRepository.whileTrusted(
            removed,
            () => _endLogins(removed, logins),
          ),
        );
      }
    }
  }

  /// The logins saved for [server], each as its token and, for Silo, the
  /// account's pair (its profiles share one). Jellyfin and Emby keep one
  /// access token per user. Plex has no server-side sign-out. A token another
  /// saved server still holds (the same server under a second address) is
  /// left alone, so that entry stays signed in.
  List<(String, SiloTokens?)> _savedLogins(Server server) {
    final List<(String, SiloTokens?)> logins = switch (server.serverType) {
      ServerType.silo => [
        for (final accountId in _authStore.getSiloAccountIds(server.id))
          if (_siloTokens.read(server.id, accountId) case final pair?)
            (pair.refreshToken, pair),
      ],
      ServerType.jellyfin || ServerType.emby => [
        for (final token in {
          for (final user in _authStore.getUsers(server.id))
            if (user.accessToken.isNotEmpty) user.accessToken,
        })
          (token, null),
      ],
      ServerType.plex => const [],
    };
    if (logins.isEmpty) return logins;
    final elsewhere = _tokensElsewhere(server.id);
    return [
      for (final login in logins)
        if (!elsewhere.contains(login.$1)) login,
    ];
  }

  /// The tokens the saved servers other than [serverId] hold: each user's
  /// access token and each Silo account's refresh token. Also the ones Jellyfin
  /// Web still uses in this browser.
  Set<String> _tokensElsewhere(String serverId) => {
    for (final user in _authStore.getUsers(serverId)) ?user.jellyfinWebToken,
    for (final other in _authStore.getServers())
      if (other.id != serverId) ...[
        for (final user in _authStore.getUsers(other.id)) user.accessToken,
        for (final accountId in _authStore.getSiloAccountIds(other.id))
          ?_siloTokens.read(other.id, accountId)?.refreshToken,
      ],
  }..remove('');

  /// Whether another saved server or Jellyfin Web holds [userId]'s login on
  /// [serverId], so ending it there would sign that one out too.
  bool _loginHeldElsewhere(String serverId, String userId) {
    final user = _authStore
        .getUsers(serverId)
        .where((u) => u.id == userId)
        .firstOrNull;
    if (user == null) return false;
    final accountId = user.siloAccountId;
    final token = accountId == null
        ? user.accessToken
        : _siloTokens.read(serverId, accountId)?.refreshToken ?? '';
    return token.isNotEmpty && _tokensElsewhere(serverId).contains(token);
  }

  /// Signs [logins] out on [server], each on a client of its own so nothing
  /// is saved back for the removed server. Best effort: a server that is off
  /// or slow only costs the wait, and the login stays valid there.
  ///
  /// The stored pair is gone by now, so the pair read before the removal is
  /// set directly rather than through [SiloTokenStorage.putLogin].
  Future<void> _endLogins(
    Server server,
    List<(String, SiloTokens?)> logins,
  ) async {
    Future<void> end((String, SiloTokens?) login) async {
      MediaServerClient? client;
      try {
        client = _clientFactory.createStandaloneClient(
          serverId: server.id,
          serverType: server.serverType,
          baseUrl: server.address,
        );
        final (token, pair) = login;
        if (pair != null) {
          siloClientOf(client)!.session.setTokens(pair);
        } else {
          client.accessToken = token;
        }
        await client.authApi.logout().timeout(logoutTimeout);
      } catch (e) {
        _logger.w('Ending a saved login of removed server ${server.id}: $e');
      } finally {
        client?.dispose();
      }
    }

    await Future.wait(logins.map(end));
  }

  /// How long a sign-out waits on the server's logout.
  static const logoutTimeout = Duration(seconds: 5);

  Future<void> destroyCurrentSession({bool tokenKnownInvalid = false}) =>
      _whileChangingAccount(
        () => _destroyCurrentSession(tokenKnownInvalid: tokenKnownInvalid),
      );

  Future<void> _destroyCurrentSession({required bool tokenKnownInvalid}) async {
    _forgetUnrememberedPinOfActive();
    await _stopPlaybackForSessionChange(tokenKnownInvalid: tokenKnownInvalid);
    _remoteVolumeGeneration++;
    _remoteNavigationGeneration++;
    _remoteSearch?.close();
    final serverId = _activeServerId;
    final userId = _activeUserId;

    _cancelSocketIdleTimer();
    _socketSuspended = false;

    // Drop this device's push registration while the session/token is still
    // live, otherwise the plugin keeps sending closed-app pushes after logout.
    if (PlatformDetection.isMobile && !tokenKnownInvalid) {
      try {
        if (GetIt.instance.isRegistered<PushMessagingService>()) {
          await GetIt.instance<PushMessagingService>().unregister(
            deleteToken: !_hasOtherSignedInUser(serverId, userId),
          );
        }
      } catch (_) {}
    }

    _pluginSyncService.resetState();
    ItemMembershipService.instance.clearCache();
    forgetOpenedCopies();
    if (GetIt.instance.isRegistered<SiloWatchPartyManager>()) {
      GetIt.instance<SiloWatchPartyManager>().onSessionChanged(
        signedOut: true,
      );
    }
    if (GetIt.instance.isRegistered<AchievementsService>()) {
      GetIt.instance<AchievementsService>().reset();
    }
    if (GetIt.instance.isRegistered<ServerMessagesService>()) {
      GetIt.instance<ServerMessagesService>().clear();
    }

    // A Silo login belongs to the account, not the profile: signing out of
    // one profile keeps it for the account's other stored profiles, and
    // only the last one ends it on Silo. The tokens go with that
    // last profile too (AuthenticationStore.removeUser).
    final keepsSiloLogin =
        serverId != null && _siloSiblings(serverId, userId).isNotEmpty;
    final signedOut = serverId == null
        ? null
        : _clientFactory.getClientIfExists(serverId);
    // A login held elsewhere stays valid, so that place stays signed in.
    // Checked only when a logout would be sent.
    bool heldElsewhere() =>
        serverId != null &&
        userId != null &&
        _loginHeldElsewhere(serverId, userId);
    if (!tokenKnownInvalid && !keepsSiloLogin && !heldElsewhere()) {
      try {
        // An unreachable server doesn't hold up the sign-out. Past the wait,
        // the login may stay valid there.
        await signedOut?.authApi.logout().timeout(logoutTimeout);
      } catch (_) {}
    }
    if (!tokenKnownInvalid) {
      _jellyfinWebLogin?.rememberSignOut(signedOut?.serverType);
    }

    _remoteCommandSubscription?.cancel();
    _remoteCommandSubscription = null;
    // The lane outlives the sign-in: only a session on the server signed
    // out of loses it (its stop normally closes it already).
    if (signedOut != null) _siloPlaybackControl?.forget(signedOut);
    _pluginEventSubscription?.cancel();
    _pluginEventSubscription = null;
    _accessChangedSubscription?.cancel();
    _accessChangedSubscription = null;
    _socketConnectionSubscription?.cancel();
    _socketConnectionSubscription = null;
    _socketDropSubscription?.cancel();
    _socketDropSubscription = null;
    _pluginRetryQueued = false;
    _pluginRetryAt = null;
    userDataSync.reset();
    if (GetIt.instance.isRegistered<RemoteMediaNotificationService>()) {
      GetIt.instance<RemoteMediaNotificationService>().clearSessions();
    }
    _socketHandler.disconnect();

    if (serverId != null) {
      await _credentialStore.deleteToken(serverId);
      // A profile whose account stays signed in stays listed, so the user
      // grid still offers every profile of the account.
      if (userId != null && !keepsSiloLogin) {
        await _authStore.removeUser(serverId, userId);
      }
      _clientFactory.removeClient(serverId);
      resetActiveStreamResolver();
      clearAutoDownloadForSignOut();
    }

    await _authPrefs.setLastServerId('');
    await _authPrefs.setLastUserId('');
    if (_authPrefs.loginBehavior != UserSelectBehavior.currentUser) {
      await _authPrefs.clearAutoLogin();
    }

    _activeServerId = null;
    _activeUserId = null;
    _hasCheckedWriteAccess = false;
    _userRepository.setCurrentUser(null);
    _refreshCarBrowseTree(signedIn: false);
    _setState(SessionState.ready);
  }

  // Keep car clients (Android Auto / CarPlay) in sync with sign-in changes:
  // drop cached browse data and make the car re-query its root. On sign-out
  // the persisted resumption queue is cleared too.
  void _refreshCarBrowseTree({required bool signedIn}) {
    try {
      GetIt.instance<HeadlessSessionBootstrap>().invalidate();
      GetIt.instance<MediaBrowseService>().clearCache();
      if (signedIn) {
        WatchNextService().schedulePeriodicRefresh();
        // Building the channels asks the server for every row, so with the
        // app open it waits until the app is in the background rather than
        // slow Home's first load. A headless boot has nothing to wait for.
        if (_isHeadlessAndroidBoot()) {
          unawaited(TvChannelsService().publish());
        } else {
          TvChannelsService().update();
        }
      } else {
        unawaited(GetIt.instance<LastPlaybackSessionStore>().clear());
        WatchNextService().clear();
        WatchNextService().cancelPeriodicRefresh();
        TvChannelsService().clear();
        TopShelfService().clear();
      }
      if (GetIt.instance.isRegistered<MoonfinAudioHandler>()) {
        GetIt.instance<MoonfinAudioHandler>().notifyChildrenChanged();
      }
      if (GetIt.instance.isRegistered<CarPlayService>()) {
        GetIt.instance<CarPlayService>().notifySignInChanged(signedIn: signedIn);
      }
    } catch (_) {}
  }

  Future<T> _whileChangingAccount<T>(
    Future<T> Function() change, {
    ({String serverId, String userId})? keepWidgetsOf,
  }) async {
    _accountSelectionGeneration++;
    _accountChangesInProgress++;
    try {
      if (PlatformDetection.isIOS) {
        await IosWidgetService.clear(keep: keepWidgetsOf);
      }
      return await change();
    } finally {
      _accountChangesInProgress--;
    }
  }

  void _setState(SessionState state) {
    _state = state;
    _stateController.add(state);
  }

  void _bindRemoteCommandHandling() {
    _remoteCommandSubscription?.cancel();
    _remoteCommandSubscription = _socketHandler.events.listen(
      (event) => unawaited(
        _handleRemoteCommand(event).catchError((Object error) {
          _logger.w('Remote command failed: ${error.runtimeType}');
        }),
      ),
    );
  }

  /// Silo sends an administrator's message, pause, resume and stop on a lane
  /// of the playing session rather than on the events socket. It runs through
  /// the same handling as a Jellyfin remote. Not tied to the events socket or
  /// to the signed-in server: it is open only while a Silo session plays, on
  /// the server that session is on, so a title from another signed-in server
  /// gets its lane too.
  void _bindSiloPlaybackControl() {
    _siloPlaybackControl ??= SiloPlaybackControlSocket.forApp(
      handle: (message) {
        // In a watch party the room's controls take pause and resume, and a
        // guest of a host-only room can't: say so rather than `completed`.
        // Only that room's interceptor refuses; a cast or SyncPlay one
        // carries the action on.
        if (message is PlaystateMessage &&
            message.command.toLowerCase() != 'stop' &&
            GetIt.instance.isRegistered<PlaybackManager>() &&
            GetIt.instance<PlaybackManager>().hasTransportInterceptor &&
            GetIt.instance.isRegistered<SiloWatchPartyManager>() &&
            GetIt.instance<SiloWatchPartyManager>().blocksTransport) {
          throw StateError('Transport belongs to the watch party');
        }
        return _handleRemoteCommand(message);
      },
      terminate: (sessionId, reason) async {
        if (!GetIt.instance.isRegistered<PlaybackManager>()) return;
        // Like a remote Stop, it outdates any PlayNow still on its way.
        _remoteNavigationGeneration++;
        await GetIt.instance<PlaybackManager>().endSessionByServer(
          sessionId,
          reason == null
              ? siloEndedOnServerMessage
              : '$siloEndedOnServerMessage\n$reason',
        );
      },
      // An admin's stop with a reason: the remote Stop runs as usual (sheets
      // closed, player dismissed, position reported), then the reason is
      // shown the way a server message is, so it lands with no player
      // screen left to show it. In the foreground it shows in the app, so it
      // doesn't depend on notification permission. Showing it doesn't hold
      // up or fail the stop.
      stopWithReason: (sessionId, reason) async {
        await _handleRemoteCommand(const PlaystateMessage(command: 'Stop'));
        unawaited(
          _showRemoteMessage(
            reason,
            currentAppLocalizations().siloPlaybackStoppedOnServer,
            inAppInForeground: true,
          ).catchError((Object error) {
            _logger.w('Showing a Silo stop reason failed: $error');
          }),
        );
      },
      // A replan clears the resolution until the new one is up, but the
      // player still streams from its session.
      playedHere: (sessionId) {
        if (!GetIt.instance.isRegistered<PlaybackManager>()) return false;
        final manager = GetIt.instance<PlaybackManager>();
        return manager.currentResolution?.playSessionId == sessionId ||
            manager.ownedPlaySessionId == sessionId;
      },
    );
  }

  /// A server that restarts forgets every session it held, and the one it
  /// builds for the next request carries no capabilities, which is what makes
  /// it refuse remote control. Saying them again on each connect is what puts
  /// the session back in a controllable state.
  void _bindCapabilityReporting(MediaServerClient client) {
    _socketConnectionSubscription?.cancel();
    _socketConnectionSubscription = _socketHandler.connections.listen(
      (_) => unawaited(_reportRemoteCapabilities(client)),
    );
    _socketDropSubscription?.cancel();
    _socketDropSubscription = _socketHandler.drops.listen((_) {
      final getIt = GetIt.instance;
      if (!getIt.isRegistered<ConnectivityService>()) return;
      getIt<ConnectivityService>().reportServerTrouble();
    });
    if (GetIt.instance.isRegistered<RemoteMediaNotificationService>()) {
      unawaited(GetIt.instance<RemoteMediaNotificationService>().refresh());
    }
  }

  // Plugin events pushed over the session websocket (Emby transport) get
  // forwarded to the same dispatch the SSE stream uses.
  void _bindPluginEventHandling(MediaServerClient client) {
    _pluginEventSubscription?.cancel();
    _pluginEventSubscription = _socketHandler.events.listen((event) {
      if (event is! ServerEventMessage || event.type != 'MoonfinEvent') {
        return;
      }
      try {
        unawaited(
          _pluginSyncService
              .handleServerEvent(client, event.data)
              .catchError((_) {}),
        );
      } catch (_) {}
    });
  }

  void _bindAccessChanges(MediaServerClient client) {
    _accessChangedSubscription?.cancel();
    _accessChangedSubscription = _socketHandler.events.listen((event) {
      if (event is ServerEventMessage && event.type == siloAccessChangedEvent) {
        unawaited(_onSiloAccessChanged(client));
      }
    });
  }

  Future<void> _reportRemoteCapabilities(MediaServerClient client) async {
    if (PreviewMode.active) return;
    try {
      await client.sessionApi.reportCapabilities({
        'PlayableMediaTypes': const ['Audio', 'Video'],
        'SupportsMediaControl': true,
        'SupportedCommands': _supportedRemoteCommands,
      });
    } catch (_) {}
  }

  Future<void> _handleRemoteCommand(ServerWebSocketMessage event) async {
    switch (event) {
      case PlayMessage():
        await _handlePlayMessage(event);
      case PlaystateMessage():
        await _handlePlaystateMessage(event);
      case GeneralCommandMessage():
        if (const {
          'setvolume',
          'volumeup',
          'volumedown',
          'mute',
          'unmute',
          'togglemute',
        }.contains(event.name.toLowerCase())) {
          final generation = _remoteVolumeGeneration;
          final result = _remoteVolumeFlight.then((_) async {
            if (generation == _remoteVolumeGeneration) {
              await _handleGeneralCommandMessage(event);
            }
          });
          // A failed setter shouldn't block the next adjustment.
          _remoteVolumeFlight = result.catchError((_) {});
          await result;
        } else {
          await _handleGeneralCommandMessage(event);
        }
      default:
        break;
    }
  }

  /// The theme preview's sample session, which has no server to sign in to.
  /// The caller registers the sample client and user.
  void startPreviewSession(String serverId, String userId) {
    _activeServerId = serverId;
    _activeUserId = userId;
    _setState(SessionState.ready);
  }

  /// Marks [userId] on [serverId] as the active session without starting
  /// it, for tests of what happens to an active session, such as sign-out.
  @visibleForTesting
  void setActiveSessionForTest(String serverId, String userId) {
    _activeServerId = serverId;
    _activeUserId = userId;
  }

  /// Lets a test drive a command straight in, so every name a control surface
  /// sends can be checked against what the receiver does with it.
  @visibleForTesting
  Future<void> handleRemoteCommandForTest(ServerWebSocketMessage event) =>
      _handleRemoteCommand(event);

  int? _parseIntArg(Map<String, String> args, String key) {
    final value = args[key];
    if (value == null) {
      return null;
    }
    return int.tryParse(value);
  }

  Future<void> _setLocalVolume(PlaybackManager manager, double volume) async {
    final clamped = volume.clamp(0, maxPlayerVolume).toDouble();
    final backend = manager.backend;
    if (backend == null) return;
    if (PlatformDetection.isMobile) {
      // Mobile playback keeps player gain at full and adjusts system volume.
      await setSystemVolume(clamped / 100);
      final actual = await VolumeController.instance.getVolume();
      manager.reportVolumeState(
        volume: actual * 100,
        isMuted: actual <= 0,
        reportImmediately: true,
      );
    } else {
      await backend.setVolume(clamped);
      manager.reportVolumeState(
        volume: clamped,
        isMuted: clamped <= 0,
        reportImmediately: true,
      );
    }
    if (manager.volume > 0) _lastUnmutedVolume = manager.volume;
  }

  Future<void> _setRemoteMuted(PlaybackManager manager, bool muted) async {
    final current = await _currentVolume(manager);
    if (muted && current > 0) {
      _lastUnmutedVolume = current;
      await _setLocalVolume(manager, 0);
    } else if (!muted && current <= 0) {
      await _setLocalVolume(manager, _lastUnmutedVolume);
    }
  }

  Future<double> _currentVolume(PlaybackManager manager) async =>
      PlatformDetection.isMobile && manager.backend != null
      ? await VolumeController.instance.getVolume() * 100
      : manager.volume;

  void _wakeRemoteScreen() {
    if (!GetIt.instance.isRegistered<ScreensaverController>()) return;
    final screensaver = GetIt.instance<ScreensaverController>();
    screensaver.dismissIfVisible();
    screensaver.notifyInteraction();
  }

  final _remoteKeys = GamepadKeySynthesizer.remote();
  int _remoteNavigationGeneration = 0;

  Future<void> _navigateRemote(String command, GamepadNavKey key) async {
    final backend = GetIt.instance<PlaybackManager>().backend;
    if (backend is NativeApplePlayerBackend && backend.isPlayerOnScreen) {
      // Native playback owns its input, including any menu above the player.
      await backend.sendRemoteNavigation(command);
      return;
    }
    final handled = _remoteKeys.tap(key);
    if (!handled && key == GamepadNavKey.select) {
      // Cupertino's default shortcuts don't map the TV Select key.
      final context = FocusManager.instance.primaryFocus?.context;
      if (context != null) Actions.maybeInvoke(context, const ActivateIntent());
    }
    if (!handled && key == GamepadNavKey.back) {
      await _router.routerDelegate.navigatorKey.currentState?.maybePop();
    }
  }

  double? _normalizeVolume(String raw) {
    final parsed = double.tryParse(raw);
    if (parsed == null || !parsed.isFinite) return null;
    // Session commands send a percentage, so 1 means 1%. Only a value between
    // 0 and 1 is read as a fraction.
    if (parsed > 0 && parsed < 1) {
      return (parsed * 100).clamp(0, 100).toDouble();
    }
    return parsed.clamp(0, 100).toDouble();
  }

  Future<void> _setRepeatMode(PlaybackManager manager, String mode) async {
    final target = switch (mode) {
      'repeatall' => RepeatMode.repeatAll,
      'repeatone' => RepeatMode.repeatOne,
      _ => RepeatMode.none,
    };

    var attempts = 0;
    while (manager.state.repeatMode != target && attempts < 3) {
      manager.toggleRepeat();
      attempts++;
    }
  }

  Future<void> _setShuffleMode(PlaybackManager manager, String mode) async {
    final wantsShuffle = mode.toLowerCase() == 'shuffle';
    if (manager.state.isShuffled != wantsShuffle) {
      manager.toggleShuffle();
    }
  }

  Duration? _durationFromTicks(int? ticks) {
    if (ticks == null || ticks <= 0) {
      return null;
    }
    return Duration(microseconds: ticks ~/ 10);
  }

  Future<void> _handlePlayMessage(PlayMessage message) async {
    final serverId = _activeServerId;
    if (serverId == null || message.itemIds.isEmpty) {
      return;
    }

    final client = _clientFactory.getClientIfExists(serverId);
    if (client == null) {
      return;
    }

    final command = message.playCommand.toLowerCase();
    final queuesOnly =
        command == 'playnext' || command == 'playlast' || command == 'enqueue';
    // A command that starts playback takes its turn on arrival, before its
    // items load, so a Stop sent after it outdates it even while they load.
    final generation = queuesOnly
        ? _remoteNavigationGeneration
        : ++_remoteNavigationGeneration;

    final loaded = await Future.wait(
      message.itemIds.map((itemId) async {
        try {
          final itemData = await client.itemsApi.getItem(itemId);
          return AggregatedItem(
            id: itemId,
            serverId: serverId,
            rawData: itemData,
          );
        } catch (_) {
          return null;
        }
      }),
    );
    final items = loaded.whereType<AggregatedItem>().toList(growable: false);

    if (items.isEmpty) {
      return;
    }

    final startIndex = message.startIndex.clamp(0, items.length - 1).toInt();
    final manager = GetIt.instance<PlaybackManager>();

    switch (command) {
      case 'playnow':
        await _playRemoteItems(manager, items, startIndex, message, generation);
        break;
      case 'playnext':
        for (final item in items.reversed) {
          manager.queueService.insertNext(item);
        }
        break;
      case 'playlast':
      case 'enqueue':
        manager.queueService.addItems(items);
        break;
      default:
        await _playRemoteItems(manager, items, startIndex, message, generation);
        break;
    }
  }

  /// Plays [items] for a remote command that took [generation] on arrival,
  /// unless a newer remote command took over while its items loaded.
  Future<void> _playRemoteItems(
    PlaybackManager manager,
    List<AggregatedItem> items,
    int startIndex,
    PlayMessage message,
    int generation,
  ) async {
    if (generation != _remoteNavigationGeneration) return;
    _remoteSearch?.close();
    final item = items[startIndex];
    final isLiveTv = _isLiveTvItem(item);
    final allowDirect = isLiveTv
        ? GetIt.instance<UserPreferences>().get(
            UserPreferences.liveTvDirectPlayEnabled,
          )
        : true;

    if (!await _ensurePlayerRouteForItem(item, generation)) return;
    await manager.playItems(
      _isPlaylistLike(items) ? items.map(_asRemoteQueueItem).toList() : items,
      startIndex: startIndex,
      startPosition:
          _durationFromTicks(message.startPositionTicks) ?? Duration.zero,
      audioStreamIndex: message.audioStreamIndex,
      subtitleStreamIndex: message.subtitleStreamIndex,
      mediaSourceId: message.mediaSourceId,
      enableDirectPlay: allowDirect,
      enableDirectStream: allowDirect,
      enableTranscoding: !isLiveTv || !allowDirect,
    );
  }

  /// Several items that aren't just the episodes of one show.
  bool _isPlaylistLike(List<AggregatedItem> items) =>
      items.length > 1 &&
      (items.any((item) => item.type != 'Episode') ||
          items.map((item) => item.seriesId).toSet().length > 1);

  /// The server sends a playlist as plain item ids, so the queue button needs
  /// this mark in place of the playlist's own entry ids.
  AggregatedItem _asRemoteQueueItem(AggregatedItem item) => AggregatedItem(
    id: item.id,
    serverId: item.serverId,
    rawData: {...item.rawData, '__moonfinRemoteQueue': true},
  );

  bool _isLiveTvItem(AggregatedItem item) {
    final type = item.type;
    return type == 'TvChannel' ||
        type == 'LiveTvChannel' ||
        type == 'Program' ||
        item.rawData['ChannelId'] != null ||
        item.rawData['TimerId'] != null;
  }

  /// Opens the player [item] plays in, unless one is already open. Returns
  /// false when a newer remote command took over while Live TV was closing.
  Future<bool> _ensurePlayerRouteForItem(
    AggregatedItem item,
    int generation,
  ) async {
    // A pushed player leaves the configuration's uri on the page under it, so
    // only the top route shows a player already open. Reading the uri pushed a
    // second player, which a later Stop left behind empty.
    final currentPath = _remoteRoutePath;
    if (currentPath == Destinations.videoPlayer ||
        currentPath == Destinations.audioPlayer) {
      return true;
    }
    if (currentPath == Destinations.liveTvPlayer) {
      // Pushed over Live TV, the new player left it underneath for Stop to
      // uncover. Live TV stops the manager when its page goes, so it has to be
      // gone before the new item starts or it would stop that one too.
      final liveTv = _closeDialogsAbovePage();
      _leaveTopPage();
      if (liveTv != null) {
        await liveTv.completed;
        await WidgetsBinding.instance.endOfFrame;
      }
      if (generation != _remoteNavigationGeneration) return false;
    }

    final mediaType = item.rawData['MediaType'] as String?;
    final isAudio =
        item.type == 'Audio' ||
        item.type == 'MusicAlbum' ||
        item.type == 'AudioBook' ||
        mediaType == 'Audio';

    _router.push(
      isAudio ? Destinations.audioPlayer : Destinations.videoPlayer,
    );
    return true;
  }

  /// Closes any dialog above the top page and returns that page, so a later
  /// step can tell it is still the same page and not just one at its path.
  PageRoute<dynamic>? _closeDialogsAbovePage() {
    PageRoute<dynamic>? page;
    _router.routerDelegate.navigatorKey.currentState?.popUntil((route) {
      if (route is! PageRoute) return false;
      page = route;
      return true;
    });
    return page;
  }

  /// Leaves the top page the way the viewer's own Back would, or goes home
  /// when nothing is under it.
  void _leaveTopPage() {
    if (_router.canPop()) {
      _router.pop();
    } else {
      _router.go(Destinations.home);
    }
  }

  Future<void> _handlePlaystateMessage(PlaystateMessage message) async {
    final manager = GetIt.instance<PlaybackManager>();
    switch (message.command.toLowerCase()) {
      case 'pause':
        await manager.pause();
      case 'unpause':
      case 'play':
        await manager.resume();
      case 'stop':
        await _stopRemotePlayback(manager);
      case 'seek':
        final seek = _durationFromTicks(message.seekPositionTicks);
        if (seek != null) {
          await manager.seekTo(seek);
        }
      case 'nexttrack':
        await manager.next();
      case 'previoustrack':
        await manager.previous();
      case 'playpause':
        // The backend knows before the state does, so a track still being
        // brought up reads as paused rather than as already playing.
        if (manager.backend?.isPlaying ?? manager.state.isPlaying) {
          await manager.pause();
        } else {
          await manager.resume();
        }
      case 'rewind':
        await _remoteSkip(manager, forward: false);
      case 'fastforward':
        await _remoteSkip(manager, forward: true);
      default:
        break;
    }
  }

  /// Screens that show what the playback manager plays, and so are left empty
  /// once it stops.
  static const _remoteStopPlayerRoutes = {
    Destinations.videoPlayer,
    Destinations.audioPlayer,
    Destinations.liveTvPlayer,
  };

  /// Stops playback and leaves its player the way the viewer's own Back would,
  /// so a remote Stop doesn't strand an empty player on screen. Any other page
  /// stays where it is.
  Future<void> _stopRemotePlayback(PlaybackManager manager) async {
    // Stop outdates any PlayNow still on its way, even one that left Live TV
    // for the page under it and has not opened its player yet.
    final generation = ++_remoteNavigationGeneration;
    if (!_remoteStopPlayerRoutes.contains(_remoteRoutePath)) {
      await manager.stop(userInitiated: false);
      return;
    }
    final player = _closeDialogsAbovePage();
    final backend = manager.backend;
    if (OverlaySheetController.hasOpenSheet) {
      await OverlaySheetController.closeAllSheets();
    }
    // A PlayNow while the sheets closed started something this Stop predates.
    if (generation != _remoteNavigationGeneration) return;
    await manager.stop(userInitiated: false);
    if (generation != _remoteNavigationGeneration) return;
    if (backend is NativeApplePlayerBackend) await backend.dismissPlayer();
    if (generation != _remoteNavigationGeneration) return;
    // The player may have closed itself while playback stopped, or the viewer
    // may have left it, even for another player at the same path.
    if (!_remoteStopPlayerRoutes.contains(_remoteRoutePath)) return;
    if (player != null && !player.isCurrent) return;
    _leaveTopPage();
  }

  /// Moves playback by the same amount this device's own skip buttons use, so
  /// a jump from a remote lands where a local one would.
  Future<void> _remoteSkip(
    PlaybackManager manager, {
    required bool forward,
  }) async {
    final prefs = GetIt.instance<UserPreferences>();
    final length = Duration(
      milliseconds: prefs.get(
        forward
            ? UserPreferences.skipForwardLength
            : UserPreferences.skipBackLength,
      ),
    );
    final position = manager.state.position;
    final target = forward ? position + length : position - length;
    if (target < Duration.zero) {
      await manager.seekTo(Duration.zero);
      return;
    }
    // A duration of zero means nothing has reported one yet, and clamping to
    // it would send every skip back to the start.
    final duration = manager.state.duration;
    if (duration > Duration.zero && target > duration) {
      await manager.seekTo(duration);
      return;
    }
    await manager.seekTo(target);
  }

  Future<void> _handleGeneralCommandMessage(
    GeneralCommandMessage message,
  ) async {
    final manager = GetIt.instance<PlaybackManager>();
    switch (message.name.toLowerCase()) {
      case 'displaymessage':
        final text = message.arguments['Text'];
        if (text != null && text.trim().isNotEmpty) {
          await _showRemoteMessage(text, message.arguments['Header']);
        }
      case 'setvolume':
        final raw = message.arguments['Volume'];
        if (raw != null) {
          final volume = _normalizeVolume(raw);
          if (volume != null) await _setLocalVolume(manager, volume);
        }
      case 'mute':
        await _setRemoteMuted(manager, true);
      case 'unmute':
        await _setRemoteMuted(manager, false);
      case 'togglemute':
        await _setRemoteMuted(manager, await _currentVolume(manager) > 0);
      case 'volumeup':
        final raised = await _currentVolume(manager) + _volumeStep;
        await _setLocalVolume(manager, raised);
      case 'volumedown':
        final lowered = await _currentVolume(manager) - _volumeStep;
        await _setLocalVolume(manager, lowered);
      case 'togglefullscreen':
        await FullscreenHelper.toggle();
      case 'moveup':
        await _navigateRemote('moveup', GamepadNavKey.up);
      case 'movedown':
        await _navigateRemote('movedown', GamepadNavKey.down);
      case 'moveleft':
        await _navigateRemote('moveleft', GamepadNavKey.left);
      case 'moveright':
        await _navigateRemote('moveright', GamepadNavKey.right);
      case 'select':
        await _navigateRemote('select', GamepadNavKey.select);
      case 'back':
        _remoteNavigationGeneration++;
        // An attached Search ends with its route. Back may only hide a keyboard.
        if (_remoteSearch?.opening == true) _remoteSearch?.close();
        await _navigateRemote('back', GamepadNavKey.back);
      case 'setaudiostreamindex':
        final index = _parseIntArg(message.arguments, 'Index');
        if (index != null) {
          await manager.changeAudioTrack(index);
        }
      case 'setsubtitlestreamindex':
        final index = _parseIntArg(message.arguments, 'Index');
        if (index == null) {
          return;
        }
        if (index < 0) {
          await manager.disableSubtitles();
          return;
        }
        await manager.changeSubtitleTrack(index);
      case 'setrepeatmode':
        final mode = message.arguments['RepeatMode'];
        if (mode != null) {
          await _setRepeatMode(manager, mode.toLowerCase());
        }
      case 'setshufflequeue':
        final mode = message.arguments['ShuffleMode'];
        if (mode != null) {
          await _setShuffleMode(manager, mode);
        }
      case 'gohome':
        _wakeRemoteScreen();
        final generation = ++_remoteNavigationGeneration;
        _remoteSearch?.close();
        CustomTVTextField.closeTopKeyboard();
        _router.routerDelegate.navigatorKey.currentState?.popUntil(
          (route) => route is PageRoute,
        );
        final backend = manager.backend;
        if (OverlaySheetController.hasOpenSheet) {
          await OverlaySheetController.closeAllSheets();
        }
        if (generation != _remoteNavigationGeneration) return;
        await manager.stop(userInitiated: false);
        if (generation != _remoteNavigationGeneration) return;
        if (backend is NativeApplePlayerBackend) await backend.dismissPlayer();
        if (generation != _remoteNavigationGeneration) return;
        _router.go(Destinations.home);
      case 'gotosearch':
        await _openRemoteSearch(
          manager,
          RemoteSearchSession(message.arguments['MoonfinInputId']),
        );
      case 'sendstring':
        final search = _remoteSearch;
        if (search != null &&
            !search.opening &&
            _remoteRoutePath != Destinations.search) {
          search.close();
        }
        if (search != null && search.active) {
          _wakeRemoteScreen();
          search.receive(message.arguments);
        } else if (message.arguments['MoonfinInputId'] == null) {
          // Another controller's text has no Search to land in yet, so it
          // opens one. Edits from a phone whose input session ended stay
          // dropped.
          final opened = RemoteSearchSession(null)
            ..receive(message.arguments);
          await _openRemoteSearch(manager, opened);
        }
      default:
        break;
    }
  }

  /// Opens Search for [search] once dialogs, the TV keyboard and playback are
  /// out of the way. A stopped player or an earlier Search is replaced rather
  /// than kept, so Back skips it. From anywhere else Search is pushed, so Back
  /// returns to where the viewer was.
  Future<void> _openRemoteSearch(
    PlaybackManager manager,
    RemoteSearchSession search,
  ) async {
    _remoteNavigationGeneration++;
    _remoteSearch?.close();
    _remoteSearch = search;
    _wakeRemoteScreen();
    try {
      CustomTVTextField.closeTopKeyboard();
      _router.routerDelegate.navigatorKey.currentState?.popUntil(
        (route) => route is PageRoute,
      );
      if (OverlaySheetController.hasOpenSheet) {
        await OverlaySheetController.closeAllSheets();
      }
      if (!search.active) return;
      await manager.stop(userInitiated: false);
      if (!search.active) return;
      // Native tvOS playback is presented above Flutter's routes.
      final backend = manager.backend;
      if (backend is NativeApplePlayerBackend) await backend.dismissPlayer();
      if (!search.active) return;
      final path = _remoteRoutePath;
      if (path == Destinations.search || Destinations.isPlayerRoute(path)) {
        unawaited(_router.pushReplacement(Destinations.search, extra: search));
      } else {
        unawaited(_router.push(Destinations.search, extra: search));
      }
    } catch (_) {
      search.close();
      rethrow;
    }
  }

  /// Shows a message another client sent to this one. It takes the system
  /// notification where the device has them and an in-app banner where it
  /// doesn't, so a message the sender saw go through always lands somewhere.
  ///
  /// [inAppInForeground] skips the notification while the app is in the
  /// foreground, for a message that must be seen even where notifications
  /// are turned off.
  Future<void> _showRemoteMessage(
    String text,
    String? header, {
    bool inAppInForeground = false,
  }) async {
    // The Apple native player sits above every Flutter page, so while it is
    // on screen a message drawn by Flutter would be hidden behind the video:
    // the player's own alert shows it. In the background a notification is
    // tried first, and the alert waits for the viewer where there is none
    // (tvOS has no notifications).
    final backend = GetIt.instance.isRegistered<PlaybackManager>()
        ? GetIt.instance<PlaybackManager>().backend
        : null;
    final nativePlayer = backend is NativeApplePlayerBackend &&
            backend.isPlayerOnScreen
        ? backend
        : null;
    final background = switch (WidgetsBinding.instance.lifecycleState) {
      AppLifecycleState.paused ||
      AppLifecycleState.hidden ||
      AppLifecycleState.detached => true,
      _ => false,
    };
    final l10n = currentAppLocalizations();
    final title = (header != null && header.trim().isNotEmpty)
        ? header.trim()
        : l10n.serverMessagesNotificationTitle;
    Future<void> showOnPlayer(NativeApplePlayerBackend player) =>
        player.showMessage(
          text.trim(),
          title: title,
          closeLabel: l10n.close,
        );

    if (nativePlayer != null && !background) {
      await showOnPlayer(nativePlayer);
      return;
    }
    final delivered = !(inAppInForeground && !background) &&
        await GetIt.instance<DownloadNotificationService>()
            .showRemoteMessage(text: text, header: header);
    if (delivered) return;
    if (nativePlayer != null) {
      await showOnPlayer(nativePlayer);
      return;
    }

    final context = appRouter.routerDelegate.navigatorKey.currentContext;
    if (context == null || !context.mounted) return;
    FloatingNotification.show(context, title, text.trim(), null);
  }

  void dispose() {
    _remoteVolumeGeneration++;
    _remoteNavigationGeneration++;
    _remoteKeys.releaseAll();
    _remoteSearch?.close();
    _remoteCommandSubscription?.cancel();
    _siloPlaybackControl?.dispose();
    _siloPlaybackControl = null;
    _pluginEventSubscription?.cancel();
    _accessChangedSubscription?.cancel();
    _stateController.close();
  }
}
