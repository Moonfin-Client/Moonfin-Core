import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:server_core/server_core.dart';

import '../../../auth/repositories/server_repository.dart';
import '../../../l10n/app_localizations.dart';
import '../../../util/focus/gamepad/android_gamepad_channel.dart';
import '../../../util/focus/gamepad/gamepad_suppressor.dart';
import '../../../util/game_stream/native_stream_diag.dart';
import '../../../util/game_stream/native_stream_session.dart';
import '../../../util/platform_detection.dart';
import '../../../util/system_ui.dart';
import '../../screensaver/screensaver_controller.dart';
import 'game_audio_owner.dart';
import 'game_playback_ui.dart';
import 'playback_takeover.dart';

/// What the screen shows: waiting for RomM, the stream, or why there's none.
enum _Phase { starting, playing, failed }

/// Streams a RomM game from one of RomM's emulator containers.
///
/// The server only starts, keeps and ends the session. Everything the room
/// needs after that goes straight to the station: the signaling WebSocket and
/// the WebRTC connection in [NativeStreamSession] carry the video and the
/// audio, so no WebView is in the path -- the old system
/// WebViews mangle WebRTC audio on the boxes this is built for. Saves and play
/// time are RomM's: its container saves the game when the session ends,
/// however it ends.
class GameStreamScreen extends StatefulWidget {
  const GameStreamScreen({
    super.key,
    required this.libraryId,
    required this.gameId,
    this.gameName,
    this.label,
  });

  final String libraryId;
  final String gameId;

  /// RomM's name for the game, for the waiting screen.
  final String? gameName;

  /// RomM's name for the emulator, like DuckStation, for the waiting screen.
  final String? label;

  @override
  State<GameStreamScreen> createState() => _GameStreamScreenState();
}

class _GameStreamScreenState extends State<GameStreamScreen>
    with GameAudioOwner, ImmersiveSystemUi, WidgetsBindingObserver {
  /// RomM ends a session after three minutes without a heartbeat; its own
  /// player beats every 30 seconds.
  static const Duration _heartbeatEvery = Duration(seconds: 30);
  static const Duration _pollEvery = Duration(milliseconds: 1500);

  /// Large games unpack before they launch, so the wait is generous.
  static const Duration _startTimeout = Duration(minutes: 5);

  /// How long a ready room may take to show its first picture.
  static const Duration _firstFrameTimeout = Duration(minutes: 1);

  /// Containers are scarce, so a session left in the background is saved and
  /// ended rather than held. A quick app switch keeps it.
  static const Duration _backgroundGrace = Duration(seconds: 60);

  /// Heartbeats missed in a row before RomM has surely ended the session:
  /// three minutes' worth.
  static const int _maxMissedBeats = 6;

  /// State polls that may fail in a row while a game starts before the start
  /// is given up: a network blip mid-unpack shouldn't cost the session.
  static const int _maxMissedPolls = 5;

  late AppLocalizations _l10n;

  final MediaServerClient _client = GetIt.instance<MediaServerClient>();
  ScreensaverController? _screensaver;
  NativeStreamSession? _session;

  /// Stops trusting the station's self-signed certificate once its stream ends.
  void Function()? _untrustStation;

  _Phase _phase = _Phase.starting;
  String? _sessionId;

  /// The station's phase while the game starts, as RomM reports it.
  String? _serverPhase;
  String? _failure;

  Timer? _heartbeat;
  Timer? _backgroundTimer;
  Timer? _firstFrameTimer;
  bool _ended = false;
  bool _exiting = false;
  bool _firstFrame = false;
  int _missedBeats = 0;

  /// Left, given up, or failed: whatever RomM answers now is no longer wanted.
  bool get _abandoned => !mounted || _exiting || _phase == _Phase.failed;

  /// Holds focus for the stream, so the route below (the game page, whose
  /// Play button had focus) can't act on keys meant for the game: the focus
  /// tree sees every key whatever the keyboard handlers return.
  final FocusNode _keysFocus = FocusNode(debugLabel: 'game stream keys');

  /// The failure screen's Back button, focused once it shows: [_keysFocus]
  /// already holds focus, so the button's autofocus alone wouldn't take.
  final FocusNode _failedBackFocus = FocusNode(debugLabel: 'game stream back');

  GamesApi? get _games => _client.gamesApi;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    GamePlaybackSystemUi.enter(this, immersive: true);
    detachTextInputForPlayback();
    if (GetIt.instance.isRegistered<ScreensaverController>()) {
      _screensaver = GetIt.instance<ScreensaverController>()
        ..setPlaybackActive(true);
    }
    GamepadSuppressor.push();
    claimGameAudio();
    // The global Escape handler stands aside for this route: Escape leaves
    // the stream through the screen's own back, like the remote's Back.
    HardwareKeyboard.instance.addHandler(_onKey);
    if (PlatformDetection.isAndroid) {
      // Keeping the game active holds the router's labels off the UI; the
      // screen reads the remote's Back and OK from them.
      AndroidGamepadChannel.ensureInstalled();
      AndroidGamepadChannel.setGameActive(true);
      AndroidGamepadChannel.setEmulatorInputHandler(_onRemoteLabel);
    }
    // After the first frame, so localizations are in hand for a failure the
    // request reports immediately.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(_start());
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _l10n = AppLocalizations.of(context);
    // Runs again when a route covers the stream or uncovers it. A player on
    // top needs the remote, so the stream only holds it while it's current.
    final current = ModalRoute.of(context)?.isCurrent ?? false;
    if (PlatformDetection.isAndroid) {
      AndroidGamepadChannel.setGameActive(current);
    }
    if (_phase == _Phase.failed) _focusFailedBack();
  }

  bool _onKey(KeyEvent event) {
    // A dialog over the stream owns its keys: its Escape closes it, not the game.
    if (!mounted || !(ModalRoute.of(context)?.isCurrent ?? false)) return false;
    final key = event.logicalKey;
    // Browser Back too: the global Back handler stands aside on this route.
    final backs = key == LogicalKeyboardKey.browserBack ||
        key == LogicalKeyboardKey.escape;
    if (!backs) return false;
    if (event is KeyDownEvent) _back();
    // Both edges, so Android never treats it as unhandled: Alt+Escape and
    // Ctrl+Escape have fallbacks there (Home and Menu).
    return true;
  }

  @override
  void dispose() {
    _keysFocus.dispose();
    _failedBackFocus.dispose();
    HardwareKeyboard.instance.removeHandler(_onKey);
    WidgetsBinding.instance.removeObserver(this);
    _heartbeat?.cancel();
    _backgroundTimer?.cancel();
    // Left some other way than Save & quit: RomM still saves on its way out.
    _endSession();
    _teardownStream();
    _screensaver?.setPlaybackActive(false);
    releaseGameAudio();
    if (PlatformDetection.isAndroid) {
      AndroidGamepadChannel.setEmulatorInputHandler(null);
      AndroidGamepadChannel.setGameActive(false);
    }
    GamepadSuppressor.pop();
    unawaited(GamePlaybackSystemUi.restore(this, immersive: true));
    super.dispose();
  }

  /// Another player took the audio, as when a remote Play pushed the video
  /// player over this route. Ends the stream where it stands rather than
  /// popping: the route on top now isn't this one.
  @override
  Future<void> pauseForAudioClaim() async {
    if (_exiting || _phase == _Phase.failed) return;
    _fail(_l10n.streamEndedForOtherAudio);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Tracked while starting too: a game that becomes ready in the background
    // must not hold its container with nobody watching. The heartbeat runs on
    // meanwhile: quick app switches that kept restarting it would starve RomM.
    if (_ended || _phase == _Phase.failed) return;
    if (state == AppLifecycleState.resumed) {
      _backgroundTimer?.cancel();
      _backgroundTimer = null;
    } else if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      _backgroundTimer ??= Timer(_backgroundGrace, () {
        _fail(_l10n.streamEndedInBackground);
      });
    }
  }

  Future<void> _start() async {
    final games = _games;
    if (games == null) {
      _fail(_l10n.streamNoGames);
      return;
    }
    try {
      final session = await games.startStream(widget.libraryId, widget.gameId);
      if (_abandoned) {
        // Left (or gave up) while RomM was still claiming: don't hold its
        // container.
        _ended = true;
        unawaited(_endFor(games, session.sessionId));
        return;
      }
      _sessionId = session.sessionId;
      // RomM ends a session after three minutes without a heartbeat, and a
      // large game can unpack for longer than that, so beat from the claim.
      _startHeartbeat();
      final deadline = DateTime.now().add(_startTimeout);
      var missedPolls = 0;
      while (!_abandoned) {
        final GameStreamState state;
        try {
          state = await games.streamState(
            widget.libraryId,
            widget.gameId,
            session.sessionId,
          );
          missedPolls = 0;
        } catch (e) {
          // A refusal stands; only an unanswered poll is worth asking again.
          final transient =
              e is! GameStreamException || e.error == 'unreachable';
          if (!transient ||
              ++missedPolls >= _maxMissedPolls ||
              DateTime.now().isAfter(deadline)) {
            rethrow;
          }
          diag('stream state poll failed ($missedPolls): $e');
          await Future<void>.delayed(_pollEvery);
          continue;
        }
        if (_abandoned) return;
        if (state.isReady) {
          final roomUrl = state.roomUrl;
          if (roomUrl == null) {
            _fail(_l10n.streamNoRoom);
            return;
          }
          setState(() => _phase = _Phase.playing);
          _beginStream(roomUrl);
          return;
        }
        if (state.hasEnded) {
          _ended = true;
          _fail(_l10n.streamCouldNotStart);
          return;
        }
        if (DateTime.now().isAfter(deadline)) {
          _fail(_l10n.streamTooSlow);
          return;
        }
        if (state.phase != _serverPhase) {
          setState(() => _serverPhase = state.phase);
        }
        await Future<void>.delayed(_pollEvery);
      }
    } on GameStreamException catch (e) {
      _fail(describeStreamError(e, _l10n));
    } catch (e) {
      _fail(_l10n.streamStartFailed('$e'));
    }
  }

  /// Raises the room's WebRTC session. A ready room is a new session, never a
  /// reused one, so a re-stream can't inherit a disposed peer.
  void _beginStream(String roomUrl) {
    _firstFrame = false;
    _untrustStation = GetIt.instance.isRegistered<ServerRepository>()
        ? GetIt.instance<ServerRepository>().trustStreamHost(roomUrl)
        : null;
    _firstFrameTimer = Timer(_firstFrameTimeout, () {
      _fail(_l10n.streamSetupFailed);
    });
    final stream = _session =
        NativeStreamSession(roomUrl,
            onFirstFrame: () {
              _firstFrameTimer?.cancel();
              if (mounted) setState(() => _firstFrame = true);
            },
            onError: (failure) => _fail(_describeFailure(failure)));
    unawaited(stream.start().catchError((Object e) {
      _fail(_l10n.streamPlayerFailed('$e'));
    }));
  }

  /// Drops the WebRTC session: its socket, its peer, and its input lanes.
  void _teardownStream() {
    _firstFrameTimer?.cancel();
    _untrustStation?.call();
    _untrustStation = null;
    final stream = _session;
    _session = null;
    if (stream != null) unawaited(stream.dispose().catchError((Object _) {}));
  }

  void _startHeartbeat() {
    _heartbeat?.cancel();
    _heartbeat = Timer.periodic(_heartbeatEvery, (_) => unawaited(_beat()));
  }

  Future<void> _beat() async {
    final games = _games;
    final sessionId = _sessionId;
    if (games == null || sessionId == null || _ended) return;
    try {
      final state = await games.heartbeatStream(
        widget.libraryId,
        widget.gameId,
        sessionId,
      );
      _missedBeats = 0;
      if (state.hasEnded && mounted && !_exiting) {
        _ended = true;
        _heartbeat?.cancel();
        _fail(_l10n.streamEnded);
      }
    } catch (_) {
      // One missed beat is fine; RomM waits three minutes. After that the
      // session is gone, and the screen says so instead of playing on.
      if (++_missedBeats >= _maxMissedBeats && mounted && !_exiting) {
        // Unanswered isn't proof RomM ended it: _fail still tries to release.
        _fail(_l10n.streamEnded);
      }
    }
  }

  void _fail(String message) {
    // The first failure is the cause; anything after it is fallout.
    if (_phase == _Phase.failed) return;
    _heartbeat?.cancel();
    _backgroundTimer?.cancel();
    _backgroundTimer = null;
    // A stream that can't go on still holds a container: release it (RomM
    // saves on the way out). A session RomM already reported ended is skipped.
    _endSession();
    _teardownStream();
    if (!mounted) return;
    setState(() {
      _phase = _Phase.failed;
      _failure = message;
    });
    _focusFailedBack();
  }

  /// Focuses the failure screen's Back, unless another route is on top: that
  /// one keeps its keys.
  void _focusFailedBack() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && (ModalRoute.of(context)?.isCurrent ?? false)) {
        _failedBackFocus.requestFocus();
      }
    });
  }

  /// Ends the session at most once, without waiting.
  void _endSession() {
    final games = _games;
    final sessionId = _sessionId;
    if (_ended || games == null || sessionId == null) return;
    _ended = true;
    unawaited(_endFor(games, sessionId));
  }

  Future<void> _endFor(GamesApi games, String sessionId) => games
      .endStream(widget.libraryId, widget.gameId, sessionId)
      .timeout(const Duration(seconds: 10))
      .catchError((Object _) {});

  /// Saves in RomM, ends the session and leaves.
  Future<void> _quit() async {
    if (_exiting) return;
    _exiting = true;
    _heartbeat?.cancel();
    // Puts up the saving message.
    if (mounted) setState(() {});
    final games = _games;
    final sessionId = _sessionId;
    if (!_ended && games != null && sessionId != null) {
      _ended = true;
      await _endFor(games, sessionId);
    }
    if (!mounted) return;
    if (ModalRoute.of(context)?.isCurrent ?? false) {
      context.pop();
      return;
    }
    // Something was pushed over the stream while it saved: popping now would
    // close that instead. Stay, ended, with a Back for when it's on top again.
    _teardownStream();
    setState(() {
      _exiting = false;
      _phase = _Phase.failed;
      _failure = _l10n.streamEnded;
    });
  }

  /// The TV remote's keys, in the router's label vocabulary: its Back leaves,
  /// and so does OK on the failure screen's Back button.
  Future<dynamic> _onRemoteLabel(MethodCall call) async {
    if (call.method != 'onButton') return null;
    final args = (call.arguments as Map).cast<String, dynamic>();
    final label = args['label'] as String?;
    if (label == null || args['pressed'] != true) return null;
    if (label == 'BACK' ||
        label == 'BUTTON_1' ||
        (label == 'BUTTON_2' && _phase == _Phase.failed)) {
      unawaited(_quit());
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      focusNode: _keysFocus,
      autofocus: true,
      // Every key stops here, except on the failure screen, where the Back
      // button takes Enter. The keyboard handlers have already read them.
      // Android's Back passes too, as it only reaches PopScope if unhandled
      // here, and so do the volume keys, which Android acts on itself.
      onKeyEvent: (_, event) =>
          _failedBackFocus.hasFocus ||
              const [
                LogicalKeyboardKey.goBack,
                LogicalKeyboardKey.audioVolumeUp,
                LogicalKeyboardKey.audioVolumeDown,
                LogicalKeyboardKey.audioVolumeMute,
              ].contains(event.logicalKey)
          ? KeyEventResult.ignored
          : KeyEventResult.handled,
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _back();
        },
        child: Scaffold(
          backgroundColor: Colors.black,
          body: Stack(
            children: [
              if (_session != null)
                Positioned.fill(child: _RoomPlayer(session: _session!)),
              // The spinner stays until the first picture: a ready room still
              // has WebRTC to negotiate.
              if (_phase != _Phase.playing || _exiting || !_firstFrame)
                _message(),
              // Touch and mouse have no Back on iOS. While starting it cancels;
              // once playing it saves and quits.
              if (_phase != _Phase.failed &&
                  !_exiting &&
                  !PlatformDetection.isTV)
                Positioned(
                  top: 8,
                  left: 8,
                  child: SafeArea(
                    child: IconButton(
                      tooltip: _phase == _Phase.playing
                          ? _l10n.streamSaveAndQuit
                          : _l10n.cancel,
                      color: Colors.white70,
                      style: IconButton.styleFrom(
                        backgroundColor: const Color(0x66000000),
                      ),
                      icon: const Icon(Icons.close),
                      onPressed: () => unawaited(_quit()),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _message() {
    final failed = _phase == _Phase.failed && !_exiting;
    final title = widget.gameName ?? '';
    final text = failed
        ? _failure ?? ''
        : _exiting
        ? _l10n.gameSavingBeforeExit
        : (widget.label == null
                  ? _l10n.streamStarting
                  : _l10n.streamStartingNamed(widget.label!)) +
              _startingNote();
    return Positioned.fill(
      child: ColoredBox(
        color: Colors.black,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (title.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Text(
                      title,
                      textAlign: TextAlign.center,
                      style:
                          const TextStyle(color: Colors.white, fontSize: 22),
                    ),
                  ),
                if (!failed)
                  const Padding(
                    padding: EdgeInsets.only(bottom: 16),
                    child: CircularProgressIndicator(),
                  ),
                Text(
                  text,
                  textAlign: TextAlign.center,
                  style:
                      const TextStyle(color: Colors.white70, fontSize: 16),
                ),
                if (failed)
                  Padding(
                    padding: const EdgeInsets.only(top: 24),
                    child: FilledButton(
                      autofocus: true,
                      focusNode: _failedBackFocus,
                      onPressed: () => unawaited(_quit()),
                      child: Text(_l10n.back),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Back, Escape and the remote's Back all save and quit.
  void _back() => unawaited(_quit());

  /// The one station phase worth putting on screen while a game starts, such
  /// as unpacking a large one. The session's own progress lines are a trace for
  /// whoever is debugging it, not something to show a player.
  String _startingNote() {
    // The station says what it unpacks: extracting_archive, extracting_pkg.
    final unpacking = _serverPhase?.startsWith('extracting') ?? false;
    return unpacking ? '\n${_l10n.streamUnpacking}' : '';
  }

  String _describeFailure(StreamFailure failure) => switch (failure) {
    StreamFailure.setup => _l10n.streamSetupFailed,
    StreamFailure.connectionLost => _l10n.streamConnectionLost,
    StreamFailure.stationEnded => _l10n.streamEnded,
    StreamFailure.superseded => _l10n.streamTakenOver,
    StreamFailure.webRtcOff => _l10n.streamWebRtcOff,
  };
}

/// The room's picture: the session's video renderer, and nothing over it once
/// the game is up. Progress belongs to the starting overlay, which a spinner
/// and one line carry; a strip of trace text over the game helps nobody.
class _RoomPlayer extends StatelessWidget {
  const _RoomPlayer({required this.session});

  final NativeStreamSession session;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.black,
      child: RTCVideoView(session.renderer),
    );
  }
}

/// The message for a stream the server couldn't start.
String describeStreamError(GameStreamException e, AppLocalizations l10n) =>
    switch (e.error) {
      'busy' =>
        e.romName == null
            ? l10n.streamBusy
            : l10n.streamBusyWithGame(e.romName!),
      'alreadyPlaying' =>
        e.romName == null
            ? l10n.streamAlreadyPlaying
            : l10n.streamAlreadyPlayingWithGame(e.romName!),
      'needsRelink' => l10n.streamNeedsRelink,
      'notLinked' => l10n.streamNotLinked,
      'needsCardImport' => l10n.streamNeedsCardImport,
      'unreachable' => l10n.streamUnreachable,
      _ => l10n.streamUnavailable,
    };
