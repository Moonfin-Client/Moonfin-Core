import 'dart:async';

import 'package:clock/clock.dart';
import 'package:flutter/widgets.dart';
import 'package:playback_core/playback_core.dart';

import '../data/models/aggregated_item.dart';
import '../ui/navigation/destinations.dart';
import '../util/platform_detection.dart';
import 'media3_player_backend.dart';

class _StaleVideoClaim {
  _StaleVideoClaim({
    required this.item,
    required this.position,
    required this.wasPlaying,
    required this.stoppedAt,
  });

  AggregatedItem item;
  Duration position;
  bool wasPlaying;
  final DateTime stoppedAt;
  late final Future<bool> cleanup;
}

class PlaybackLifecycleHandler with WidgetsBindingObserver {
  // Detaching the render surface can regress the backend position, but only
  // right after the app goes to the background. _restoreState runs the same
  // correction on resume, so ten seconds of ticks is enough.
  static const int _maxBgCorrectionTicks = 40;
  static const Duration _videoBackgroundGracePeriod = Duration(seconds: 3);

  /// How long away counts as having moved on rather than stepped out.
  static const Duration staleAfter = Duration(minutes: 30);
  static const int _maxStopRetries = 20;
  static const Duration _stopRetryDelay = Duration(milliseconds: 100);

  final PlaybackManager _manager;
  final bool isAppleTv;
  Duration? _savedPosition;
  bool? _wasPlaying;
  Timer? _bgCorrectionTimer;
  int _bgCorrectionTicks = 0;
  bool _bgSeekInFlight = false;
  bool _screenLocked = false;
  bool _inBackground = false;
  Timer? _videoStopTimer;
  AggregatedItem? _videoStopItem;
  dynamic _savedStateItem;
  _StaleVideoClaim? _staleVideoClaim;
  _StaleVideoClaim? _staleRestoreClaim;

  final _staleReturnController = StreamController<void>.broadcast();

  /// The viewer came back to an Apple TV player after [staleAfter] or more.
  /// Its video stays stopped, so the player closes. Live TV always starts
  /// again.
  Stream<void> get staleReturnStream => _staleReturnController.stream;

  void setScreenLocked(bool locked) {
    _screenLocked = locked;
    // Android TV can resume the app before it reports the unlock. The resume
    // left the stopped video closed then, so it reopens here.
    if (!locked && !_inBackground && _staleVideoClaim != null) {
      unawaited(_restoreState());
    }
  }

  PlaybackLifecycleHandler(
    this._manager, {
    @visibleForTesting this.isAppleTv = PlatformDetection.isAppleTV,
  }) {
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _inBackground = false;
      _cancelVideoStop();
    } else if (state == AppLifecycleState.paused) {
      _inBackground = true;
    }

    final currentItem = _manager.queueService.currentItem;
    bool isAudio = false;
    if (currentItem is AggregatedItem) {
      isAudio = currentItem.isAudioLike;
    } else if (currentItem is String) {
      final meta = _manager.currentOfflineMetadata;
      if (meta != null) {
        final type = meta['Type']?.toString();
        final mediaType = meta['MediaType']?.toString();
        isAudio =
            type == 'Audio' || type == 'AudioBook' || mediaType == 'Audio';
      }
    }
    if (isAudio) {
      // Music took over from the video while away, so nothing reopens.
      if (state == AppLifecycleState.resumed) {
        _staleVideoClaim = null;
        _clearSavedState();
      }
      return;
    }
    switch (state) {
      case AppLifecycleState.inactive:
        if (PlatformDetection.isMobile) _saveState();
        break;
      case AppLifecycleState.hidden:
      case AppLifecycleState.paused:
        _saveState();
        final backend = _manager.backend;
        if (backend is Media3PlayerBackend) {
          unawaited(backend.appPaused());
        }
        _scheduleVideoStop(currentItem);
        break;
      case AppLifecycleState.resumed:
        final backend = _manager.backend;
        if (backend is Media3PlayerBackend &&
            !identical(_staleVideoClaim?.item, currentItem) &&
            !identical(_staleRestoreClaim?.item, currentItem)) {
          unawaited(backend.appResumed());
        }
        unawaited(_restoreState());
        break;
      default:
        break;
    }
  }

  void _scheduleVideoStop(dynamic currentItem) {
    final isAndroidTv = PlatformDetection.isAndroid && PlatformDetection.isTV;
    // An external player in front is what took Moonfin away, and stopping
    // here would close a live channel it is still playing.
    if (!(isAndroidTv || isAppleTv) ||
        currentItem is! AggregatedItem ||
        _manager.playbackDeferredToExternalPlayer) {
      return;
    }

    // A SyncPlay group or a Watch Party goes on without this Apple TV.
    if (isAppleTv && _manager.hasTransportInterceptor) return;

    if (identical(_videoStopItem, currentItem) ||
        identical(_staleVideoClaim?.item, currentItem)) {
      return;
    }

    _videoStopTimer?.cancel();
    _videoStopItem = currentItem;
    // tvOS suspends the app within seconds, so there is no time to wait.
    final grace = isAppleTv ? Duration.zero : _videoBackgroundGracePeriod;
    _videoStopTimer = Timer(grace, () {
      _videoStopTimer = null;
      if (!identical(_videoStopItem, currentItem) ||
          !identical(_manager.queueService.currentItem, currentItem)) {
        return;
      }
      final claim = _StaleVideoClaim(
        item: currentItem,
        position: _isLiveTv(currentItem)
            ? Duration.zero
            : (_savedPosition ?? Duration.zero),
        wasPlaying: _wasPlaying ?? false,
        stoppedAt: clock.now(),
      );
      if (isAppleTv) _correctForStart(claim);
      claim.cleanup = _cleanupVideoSession(claim);
      _staleVideoClaim = claim;
      // Nothing is left to seek back.
      _stopBgCorrection();
      unawaited(claim.cleanup);
    });
  }

  /// The player's own state says nothing yet about a video still starting.
  void _correctForStart(_StaleVideoClaim claim) {
    final reopening = _staleRestoreClaim;
    if (reopening != null && identical(reopening.item, claim.item)) {
      claim
        ..position = reopening.position
        ..wasPlaying = reopening.wasPlaying;
    } else if (_manager.isStarting && !_isLiveTv(claim.item)) {
      claim.position = _manager.lastStartPosition;
    }
  }

  Future<bool> _cleanupVideoSession(_StaleVideoClaim claim) async {
    try {
      for (var i = 0; i <= _maxStopRetries; i++) {
        final stopped = await _manager.stopForBackground(claim.item);
        if (!isAppleTv) return stopped;
        // Next, Previous or a queue pick starts its item once a stop is over,
        // so that item has to be stopped too.
        await Future<void>.delayed(_stopRetryDelay);
        // Music took over, so this claim was dropped.
        if (!identical(_staleVideoClaim, claim) &&
            !identical(_staleRestoreClaim, claim)) {
          return false;
        }
        final item = _manager.queueService.currentItem;
        if (item is! AggregatedItem ||
            item.isAudioLike ||
            _manager.playbackDeferredToExternalPlayer) {
          return false;
        }
        if (!identical(item, claim.item)) {
          claim
            ..item = item
            ..position = _isLiveTv(item)
                ? Duration.zero
                : _manager.lastStartPosition
            ..wasPlaying = true;
        } else if (stopped) {
          return true;
        }
      }
      return false;
    } catch (_) {
      return false;
    }
  }

  bool _isLiveTv(AggregatedItem item) =>
      Destinations.isLiveTvChannelType(item.type) ||
      (Destinations.isLiveTvProgramType(item.type) && item.channelId != null);

  void _cancelVideoStop() {
    _videoStopTimer?.cancel();
    _videoStopTimer = null;
    _videoStopItem = null;
  }

  /// Apple's player doesn't report playing while it starts or buffers.
  bool get _isPlayingOrAboutTo {
    final state = _manager.state;
    if (state.isPlaying) return true;
    if (!isAppleTv || _manager.viewerPaused) return false;
    return _manager.isStarting ? _manager.lastStartAutoPlay : state.isBuffering;
  }

  void _saveState() {
    final currentItem = _manager.queueService.currentItem;
    if (currentItem == null) return;
    if (!identical(_savedStateItem, currentItem)) {
      _clearSavedState();
      _savedStateItem = currentItem;
    }

    final newPos = _manager.state.position;
    if (_savedPosition != null && newPos < _savedPosition!) {
      return;
    }

    _savedPosition = newPos;
    _wasPlaying = _isPlayingOrAboutTo || (_wasPlaying == true);

    if (_wasPlaying != true) {
      _bgCorrectionTimer?.cancel();
      _bgCorrectionTimer = null;
      return;
    }

    _bgCorrectionTimer?.cancel();
    _bgCorrectionTicks = 0;
    _bgCorrectionTimer = Timer.periodic(const Duration(milliseconds: 250), (_) {
      if (++_bgCorrectionTicks > _maxBgCorrectionTicks) {
        _stopBgCorrection();
        return;
      }
      _bgCorrect();
    });
    unawaited(_bgCorrect());
  }

  void _clearSavedState() {
    _savedPosition = null;
    _wasPlaying = null;
    _savedStateItem = null;
  }

  void _stopBgCorrection() {
    _bgCorrectionTimer?.cancel();
    _bgCorrectionTimer = null;
  }

  Future<void> _bgCorrect() async {
    final saved = _savedPosition;
    if (saved == null) return;
    if (!identical(_manager.queueService.currentItem, _savedStateItem)) {
      _stopBgCorrection();
      return;
    }
    // Under SyncPlay the group moves the player, and on web the tab being
    // hidden is exactly when a group starts a new item at a lower position.
    // A corrective seek here would go to the whole group as a request.
    if (_manager.hasTransportInterceptor) {
      _stopBgCorrection();
      return;
    }
    if (_bgSeekInFlight) return;

    final currentPos = _manager.backend?.position ?? _manager.state.position;
    if (currentPos >= saved - const Duration(seconds: 1)) return;

    final regressedBy = saved - currentPos;
    if (saved > const Duration(seconds: 1) &&
        regressedBy > const Duration(seconds: 2)) {
      _bgSeekInFlight = true;
      try {
        await _manager.seekTo(saved);
      } finally {
        _bgSeekInFlight = false;
      }
    }
  }

  Future<void> _restoreState() async {
    _bgCorrectionTimer?.cancel();
    _bgCorrectionTimer = null;
    _bgSeekInFlight = false;

    if (_screenLocked) return;

    if (_staleRestoreClaim != null) return;

    final savedPos = _savedPosition;
    final wasPlaying = _wasPlaying;
    final savedItem = _savedStateItem;
    _clearSavedState();

    final staleClaim = _staleVideoClaim;
    if (staleClaim != null) {
      _staleVideoClaim = null;
      _staleRestoreClaim = staleClaim;

      try {
        final cleanupSucceeded = await staleClaim.cleanup;
        // After a failed stop on Android TV, the scheduled one tries again.
        if ((_inBackground || _screenLocked) &&
            (isAppleTv || cleanupSucceeded)) {
          // Gone again. The next return or unlock starts it.
          final newer = _staleVideoClaim;
          // A second stop during a slow first one was refused, so its claim
          // would never reopen the video.
          if (newer == null ||
              (!isAppleTv && identical(newer.item, staleClaim.item))) {
            _staleVideoClaim = staleClaim;
          }
          // It's stopped already, and a second stop would save no position.
          if (identical(_videoStopItem, staleClaim.item)) {
            _cancelVideoStop();
            _stopBgCorrection();
          }
          return;
        }
        final current = _manager.queueService.currentItem;
        final sameItem = identical(current, staleClaim.item);
        if (isAppleTv &&
            (sameItem || current == null) &&
            !_isLiveTv(staleClaim.item) &&
            clock.now().difference(staleClaim.stoppedAt) >= staleAfter) {
          _staleReturnController.add(null);
          return;
        }
        if (!cleanupSucceeded || !sameItem) return;
        await _manager.startQueuedPlayback(
          startPosition: staleClaim.position,
          freshResolution: true,
          // Apple's player reports playing too late for the pause below.
          autoPlay: !isAppleTv || staleClaim.wasPlaying,
        );
        // Next Up can have moved on while this one was reopening.
        if (!staleClaim.wasPlaying &&
            identical(_manager.queueService.currentItem, staleClaim.item) &&
            _manager.state.isPlaying) {
          await _manager.pause();
        }
      } catch (_) {
      } finally {
        if (identical(_staleRestoreClaim, staleClaim)) {
          _staleRestoreClaim = null;
          // Away and back again while this one was reopening.
          if (_staleVideoClaim != null && !_inBackground) {
            unawaited(_restoreState());
          }
        }
      }
      return;
    }

    if (savedPos == null || wasPlaying == null) return;
    // Another item can have started while away.
    if (!identical(_manager.queueService.currentItem, savedItem)) return;
    // The group may well have unpaused or seeked while we were hidden;
    // restoring what we saved would pause or seek every member back.
    if (_manager.hasTransportInterceptor) return;

    try {
      if (!wasPlaying && _manager.state.isPlaying) {
        await _manager.pause();
      }

      final currentPos = _manager.backend?.position ?? _manager.state.position;
      final regressedBy = savedPos - currentPos;
      if (savedPos > const Duration(seconds: 1) &&
          regressedBy > const Duration(seconds: 2)) {
        await _manager.seekTo(savedPos);

        await Future.delayed(const Duration(milliseconds: 120));
        final verifyPos = _manager.backend?.position ?? _manager.state.position;
        if (verifyPos < savedPos - const Duration(seconds: 3)) {
          await _manager.seekTo(savedPos);
        }
      }

      if (wasPlaying && !_manager.state.isPlaying) {
        await _manager.resume();
      }
    } catch (_) {}
  }
}
