import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show AppLifecycleState, WidgetsBinding;
import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../../auth/repositories/session_repository.dart';
import '../../preview/preview_mode.dart';
import '../../util/platform_detection.dart';
import 'sync_service.dart';
import 'remove_watched_service.dart';

class ConnectivityService extends ChangeNotifier {
  final Connectivity _connectivity;
  StreamSubscription<List<ConnectivityResult>>? _subscription;
  Timer? _recheckDebounce;

  /// Startup, a network flip and the retry below can all ask at once, and two
  /// probes would each open a connection and each read the verdict from before
  /// either answered.
  Future<void>? _inFlightProbe;

  /// An unreachable verdict sends every browse call to the downloads catalog,
  /// and nothing else asks again until the network flips, so the verdict is
  /// re-checked on a growing delay for as long as it stands.
  Timer? _retryTimer;
  int _retryAttempt = 0;
  final Duration _retryBase;
  static const _retryCap = Duration(seconds: 30);

  static const _probeAttempts = 2;

  /// The least time between probes asked for by a dropped socket or a resume.
  final Duration _troubleGap;
  final Duration _resumeGap;
  DateTime? _troubleProbeAt;
  DateTime? _resumeProbeAt;

  /// How long those probes wait first, like a network flip, so a radio that is
  /// still waking doesn't read as the server being down.
  final Duration _troubleDelay;
  Timer? _troubleTimer;

  /// How long an answered probe stands in for a fresh one when startup asks
  /// again. The probe the server client's arrival starts usually answered a
  /// moment ago, and asking again behind the session's first requests could
  /// run past startup's budget on a server that is fine.
  static const _freshAnswer = Duration(seconds: 10);
  DateTime? _answeredAt;

  bool get _answeredRecently {
    final at = _answeredAt;
    return _serverReachable &&
        at != null &&
        DateTime.now().difference(at) < _freshAnswer;
  }

  bool _isOnline = true;
  bool get isOnline => _isOnline;

  bool _serverReachable = true;
  bool get serverReachable => _serverReachable;

  bool get canReachServer => _isOnline && _serverReachable;

  /// Whether the reconnect sync (ratings, progress, metadata, then removing
  /// watched downloads) is running.
  bool get isSyncing => _inFlightSync != null;

  /// Whether the only link is mobile data. Read by prefetchers that should
  /// not spend a metered connection on artwork the user may never scroll to.
  /// False until the first probe answers, and false on a link the platform
  /// can't classify, since holding back on a healthy Wi-Fi costs more than
  /// warming a few posters on a plan.
  bool get isCellularOnly => _isCellularOnly;
  bool _isCellularOnly = false;

  static bool _hasNetwork(List<ConnectivityResult> results) =>
      results.any((r) => r != ConnectivityResult.none);

  static bool _cellularOnly(List<ConnectivityResult> results) {
    final live = results.where((r) => r != ConnectivityResult.none).toList();
    return live.isNotEmpty &&
        live.every((r) => r == ConnectivityResult.mobile);
  }

  /// Whether the initial connectivity check has completed.
  /// Stream events are ignored until this is true to prevent
  /// a false "offline" flash at boot.
  bool _initialCheckDone = false;

  /// Set when a sync was skipped because the app was backgrounded.
  bool _pendingSync = false;

  /// The app server id of the registered client, handed over with it by
  /// [onServerClientReady] so the sync never pairs one server's rows with
  /// another server's client.
  String? _serverId;

  /// The boot-time check, a sign-in and a network flip can all ask for the
  /// sync within a second of each other, and only the progress step guards
  /// itself, so a second chain would repeat the ratings push and the whole
  /// metadata sweep. A request for a client that registered since the running
  /// chain started waits for it and then runs once.
  Future<void>? _inFlightSync;
  MediaServerClient? _inFlightSyncClient;
  bool _syncQueued = false;

  ConnectivityService({
    @visibleForTesting Connectivity? connectivity,
    @visibleForTesting Duration retryBase = const Duration(seconds: 5),
    @visibleForTesting Duration troubleGap = const Duration(seconds: 15),
    @visibleForTesting Duration resumeGap = const Duration(seconds: 30),
    @visibleForTesting Duration troubleDelay = const Duration(seconds: 2),
  }) : _connectivity = connectivity ?? Connectivity(),
       _retryBase = retryBase,
       _troubleGap = troubleGap,
       _resumeGap = resumeGap,
       _troubleDelay = troubleDelay;

  void initialize() {
    _subscription =
        _connectivity.onConnectivityChanged.listen(_onConnectivityChanged);
    _checkInitialState();
  }

  Future<void> _checkInitialState() async {
    final results = await _connectivity.checkConnectivity();
    _isOnline = _hasNetwork(results);
    _isCellularOnly = _cellularOnly(results);
    await (_isOnline ? _checkServerReachability() : _checkWithoutNetwork());
    if (_serverReachable) _triggerSync();
    _initialCheckDone = true;
    notifyListeners();
  }

  void _onConnectivityChanged(List<ConnectivityResult> results) {
    if (!_initialCheckDone) return;

    final wasOnline = _isOnline;
    final wasReachable = _serverReachable;
    _isOnline = _hasNetwork(results);
    _isCellularOnly = _cellularOnly(results);

    if (!_isOnline) {
      _checkWithoutNetwork().then((_) {
        if (_serverReachable && !wasReachable) _triggerSync();
      });
      return;
    }

    if (!wasOnline) {
      notifyListeners();
    }

    _recheckDebounce?.cancel();
    _recheckDebounce = Timer(const Duration(seconds: 2), () {
      _checkServerReachability().then((_) {
        if (_serverReachable && !wasReachable) {
          _triggerSync();
        }
      });
    });
  }

  /// Called when the app returns to the foreground. Runs a sync that was
  /// deferred while the app was backgrounded, and asks the server again.
  void onAppResumed() {
    if (_pendingSync) {
      _pendingSync = false;
      _triggerSync();
    }
    if (!_initialCheckDone || !_isOnline) return;
    final at = _resumeProbeAt;
    if (at != null && DateTime.now().difference(at) < _resumeGap) return;
    _resumeProbeAt = DateTime.now();
    _probeAndSyncOnReturn();
  }

  /// Probes the server after its socket dropped. Only the probe can mark the
  /// server down.
  void reportServerTrouble() {
    if (!_initialCheckDone || !_isOnline || !_serverReachable) return;
    if (PreviewMode.active) return;
    final at = _troubleProbeAt;
    if (at != null && DateTime.now().difference(at) < _troubleGap) return;
    _troubleProbeAt = DateTime.now();
    ServerLog.network('Server connection dropped, checking the server');
    _probeAndSyncOnReturn();
  }

  void _probeAndSyncOnReturn() {
    _troubleTimer?.cancel();
    _troubleTimer = Timer(_troubleDelay, () {
      _troubleTimer = null;
      final wasReachable = _serverReachable;
      _checkServerReachability().then((_) {
        if (_serverReachable && !wasReachable) _triggerSync();
      });
    });
  }

  /// Every path that reports the network came back lands here, and that is
  /// the moment a socket part way through its backoff should stop waiting.
  void _nudgeSocket() {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<SessionRepository>()) return;
    getIt<SessionRepository>().onNetworkRegained();
  }

  /// A server client was just registered for [serverId] (session restore,
  /// sign-in, account or server switch). The boot-time check runs before any
  /// client exists and a sign-in brings no reachability edge, so this is the
  /// moment that reconciles progress recorded offline.
  Future<void> onServerClientReady(String serverId) async {
    // An answer from the last server says nothing about this one, so startup
    // waits for this server's own probe.
    final switched = serverId != _serverId;
    if (switched) _answeredAt = null;
    _serverId = serverId;
    if (switched) await _inFlightProbe;
    await _checkServerReachability();
    if (_serverReachable) _triggerSync();
  }

  void _triggerSync() {
    if (PreviewMode.active) return;
    _nudgeSocket();
    // Every network flip lands here, and the full progress and metadata sync
    // keeps the radio and CPU busy on a device nobody is looking at. Defer it
    // until the app is visible again, unless playback is active and progress
    // sync still matters.
    if (!_isForegroundOrPlaying()) {
      _pendingSync = true;
      return;
    }
    _startSyncChain();
  }

  void _startSyncChain() {
    final getIt = GetIt.instance;
    final serverId = _serverId;
    if (serverId == null ||
        !getIt.isRegistered<SyncService>() ||
        !getIt.isRegistered<MediaServerClient>()) {
      ServerLog.network('Progress sync skipped: no server client yet');
      return;
    }
    final syncService = getIt<SyncService>();
    final client = getIt<MediaServerClient>();
    if (_inFlightSync != null) {
      if (!identical(client, _inFlightSyncClient)) _syncQueued = true;
      return;
    }
    _inFlightSyncClient = client;
    // Ratings push first, so the metadata refresh at the end of the chain
    // pulls back items that already carry them.
    _inFlightSync = syncService
        .syncPendingRatings(client, serverId: serverId)
        .then(
          (_) => syncService.syncPlaybackProgress(client, serverId: serverId),
        )
        .then((_) => syncService.refreshMetadata(client, serverId: serverId))
        // Last, so it judges the played state the refresh just pulled in.
        .then((_) async {
          if (!getIt.isRegistered<RemoveWatchedService>()) return;
          await getIt<RemoveWatchedService>().runSafely(
            client,
            serverId: serverId,
          );
        })
        .catchError((Object e) {
          ServerLog.network(
            'Progress sync failed',
            level: ServerLogLevel.warning,
            error: e,
          );
        })
        .whenComplete(() {
          _inFlightSync = null;
          _inFlightSyncClient = null;
          if (_syncQueued) {
            _syncQueued = false;
            _startSyncChain();
          }
        });
  }

  bool _isForegroundOrPlaying() {
    final lifecycle = WidgetsBinding.instance.lifecycleState;
    // A null state means no lifecycle event has arrived yet. On desktop that
    // can last the whole run so it counts as foreground, while on Android it
    // marks a headless engine and counts as background.
    final backgrounded = lifecycle == AppLifecycleState.paused ||
        lifecycle == AppLifecycleState.hidden ||
        lifecycle == AppLifecycleState.detached ||
        (lifecycle == null && PlatformDetection.isAndroid);
    if (!backgrounded) return true;

    final getIt = GetIt.instance;
    return getIt.isRegistered<PlaybackManager>() &&
        getIt<PlaybackManager>().state.isPlaying;
  }

  Future<void> _checkServerReachability() => _inFlightProbe ??= _probeServer()
      .whenComplete(() => _inFlightProbe = null);

  /// Windows reports no network whenever it can't see the internet, even on a
  /// LAN that still reaches the server, and a server on this device answers
  /// with every radio off. So the ping still runs, and an answer counts as
  /// online.
  Future<void> _checkWithoutNetwork() async {
    _retryTimer?.cancel();
    await _checkServerReachability();
    if (_isOnline) return;
    _serverReachable = false;
    notifyListeners();
  }

  Future<void> _probeServer() async {
    if (!GetIt.instance.isRegistered<MediaServerClient>()) return;
    final client = GetIt.instance<MediaServerClient>();
    final serverId = _serverId;
    var reachable = false;
    // A pooled connection the server already dropped fails exactly like a
    // server that went away, and sending the whole app to the downloads
    // catalog over one of those is worse than asking twice. The failure takes
    // the bad connection with it, so the second try needs no wait in front.
    // Each server type pings its own route (Silo has no /System/Ping), and
    // the client's ping counts a 401 as an answer (see SystemApi.ping).
    for (var attempt = 0; attempt < _probeAttempts && !reachable; attempt++) {
      try {
        reachable = await client.systemApi.ping();
      } catch (_) {
        // Ping shouldn't throw, but a client that does still means no answer.
      }
    }
    // Drop the result if the server was switched while the pings ran.
    if (serverId != _serverId) return;
    // Read after the pings, since startup's budget can mark the server down
    // while they run.
    final wasReachable = _serverReachable;
    _serverReachable = reachable;
    if (reachable) _answeredAt = DateTime.now();
    if (reachable) _isOnline = true;
    if (!_serverReachable && wasReachable) {
      ServerLog.network(
        'Server marked unreachable, every probe failed',
        level: ServerLogLevel.warning,
      );
    }
    if (_serverReachable) {
      if (!wasReachable) ServerLog.network('Server reachable again');
      _retryAttempt = 0;
      _retryTimer?.cancel();
      _retryTimer = null;
    } else if (_isOnline) {
      _scheduleRetry();
    }
    notifyListeners();
  }

  /// A ping from outside the probe (startup's token check) went unanswered,
  /// the verdict a probe would reach. Taking it now sends the requests that
  /// follow to the downloads catalog instead of each waiting out the connect
  /// timeout. The retry keeps asking.
  void reportServerUnanswered() {
    if (!_serverReachable) return;
    _serverReachable = false;
    ServerLog.network(
      'Server marked unreachable, a ping went unanswered',
      level: ServerLogLevel.warning,
    );
    if (_isOnline) _scheduleRetry();
    notifyListeners();
  }

  void _scheduleRetry() {
    _retryTimer?.cancel();
    final delay = _retryBase * (1 << _retryAttempt);
    _retryTimer = Timer(delay < _retryCap ? delay : _retryCap, () {
      _retryTimer = null;
      if (!_isOnline || _serverReachable) return;
      if (_retryAttempt < 6) _retryAttempt++;
      _checkServerReachability().then((_) {
        if (_serverReachable) _triggerSync();
      });
    });
  }

  /// Resolves true as soon as the device reports online, or false after
  /// [timeout]. Lets cold-boot startup wait out the Wi-Fi association window
  /// instead of committing to the offline fallback immediately.
  Future<bool> waitForOnline(Duration timeout) async {
    if (_isOnline && _initialCheckDone) return true;
    final completer = Completer<bool>();
    void onChange() {
      if (_isOnline && !completer.isCompleted) {
        completer.complete(true);
      }
    }

    addListener(onChange);
    final timer = Timer(timeout, () {
      if (!completer.isCompleted) completer.complete(_isOnline);
    });
    final result = await completer.future;
    timer.cancel();
    removeListener(onChange);
    return result;
  }

  /// With a [budget], a server that hasn't answered by then counts as
  /// unreachable for now, so startup can open offline instead of waiting out
  /// both pings on a link that reports up but routes nowhere. The probe keeps
  /// going and its answer, late or not, settles the verdict.
  Future<void> recheckNow({Duration? budget}) async {
    final results = await _connectivity.checkConnectivity();
    _isOnline = _hasNetwork(results);
    _isCellularOnly = _cellularOnly(results);
    if (budget != null && _isOnline && _answeredRecently) return;
    final check = _isOnline
        ? _checkServerReachability()
        : _checkWithoutNetwork();
    if (budget == null) return check;
    await check.timeout(budget, onTimeout: () {
      if (_inFlightProbe == null || !_serverReachable || _answeredRecently) {
        return;
      }
      _serverReachable = false;
      ServerLog.network(
        'Server marked unreachable for now, no answer within '
        '${budget.inMilliseconds} ms',
        level: ServerLogLevel.warning,
      );
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _subscription?.cancel();
    _recheckDebounce?.cancel();
    _retryTimer?.cancel();
    _troubleTimer?.cancel();
    super.dispose();
  }
}
