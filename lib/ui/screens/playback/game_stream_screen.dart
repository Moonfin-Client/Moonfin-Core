import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:gamepads/gamepads.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:server_core/server_core.dart';

import '../../../l10n/app_localizations.dart';
import '../../../util/focus/gamepad/android_gamepad_channel.dart';
import '../../../util/focus/gamepad/gamepad_suppressor.dart';
import '../../../util/game_stream/native_stream_diag.dart';
import '../../../util/game_stream/native_stream_input.dart';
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
/// the WebRTC connection in [NativeStreamSession] carry the video, the audio
/// and the controller, so no WebView is in the path -- the old system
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

  /// Containers are scarce, so a session left in the background is saved and
  /// ended rather than held. A quick app switch keeps it.
  static const Duration _backgroundGrace = Duration(seconds: 60);

  /// Start and Select held together this long opens the quit menu.
  static const Duration _comboHold = Duration(milliseconds: 800);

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
  StreamSubscription<NormalizedGamepadEvent>? _padsSub;

  _Phase _phase = _Phase.starting;
  String? _sessionId;

  /// The station's phase while the game starts, as RomM reports it.
  String? _serverPhase;
  String? _failure;

  Timer? _heartbeat;
  Timer? _backgroundTimer;
  bool _ended = false;
  bool _exiting = false;
  bool _inBackground = false;
  bool _firstFrame = false;
  int _missedBeats = 0;

  /// Left, given up, or failed: whatever RomM answers now is no longer wanted.
  bool get _abandoned => !mounted || _exiting || _phase == _Phase.failed;

  bool _menuOpen = false;

  /// Keys pressed since the menu opened. Only their releases act in it: the
  /// Escape of the chord that opened it is still held, and its release must
  /// not close it again.
  final Set<PhysicalKeyboardKey> _menuPressed = {};

  /// Holds focus for the stream, so the route below (the game page, whose
  /// Play button had focus) can't act on keys meant for the game: the focus
  /// tree sees every key whatever the keyboard handlers return.
  final FocusNode _keysFocus = FocusNode(debugLabel: 'game stream keys');

  /// The failure screen's Back button, focused once it shows: [_keysFocus]
  /// already holds focus, so the button's autofocus alone wouldn't take.
  final FocusNode _failedBackFocus = FocusNode(debugLabel: 'game stream back');
  int _menuSelected = 0;

  /// Start and Select held, per pad: the quit gesture is one player's.
  final Map<String, Set<GamepadButton>> _comboHeld = {};
  Timer? _comboTimer;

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
    // The global Escape handler stands aside for this route. While a game
    // runs, plain Escape is the game's and Ctrl+Alt+Escape opens the menu
    // (through the screen's own back, like the remote's Back). Added before
    // the stream's own keyboard handler, so the menu pauses keys before the
    // stream reads the chord's Escape.
    HardwareKeyboard.instance.addHandler(_onKey);
    if (PlatformDetection.isAndroid) {
      // Hand pad keys and motion to the `gamepads` plugin for the session:
      // its normalized stream is the one gamepad contract, and the app's own
      // router must not claim the events first. Keeping the game active holds
      // whatever the router still sees off the UI.
      AndroidGamepadChannel.ensureInstalled();
      unawaited(AndroidGamepadChannel.setStreamInputActive(true));
      AndroidGamepadChannel.setGameActive(true);
      // The remote keeps the router's label path (the plugin only takes real
      // pads), and the menu is index-driven, so it needs those labels.
      AndroidGamepadChannel.setEmulatorInputHandler(_onRemoteLabel);
    }
    // Every platform's pads arrive on this one stream.
    _padsSub = Gamepads.normalizedEvents.listen(
      _onPadEvent,
      // A plugin-side failure shouldn't take the stream down; the player
      // keeps the keyboard.
      onError: (Object _) {},
    );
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
  }

  bool _onKey(KeyEvent event) {
    // A dialog over the stream owns its keys: its Escape closes it, not the game.
    if (!mounted || !(ModalRoute.of(context)?.isCurrent ?? false)) return false;
    if (_menuOpen && _phase == _Phase.playing && _menuKey(event)) return true;
    final key = event.logicalKey;
    // Browser Back too: the global Back handler stands aside on this route.
    // Escape opens the menu only as Ctrl+Alt+Escape while a game runs; before
    // that, and on the failure screen, plain Escape leaves.
    final backs = key == LogicalKeyboardKey.browserBack ||
        (key == LogicalKeyboardKey.escape &&
            (_phase != _Phase.playing || streamMenuChordHeld()));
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
    _comboTimer?.cancel();
    // Left some other way than Save & quit: RomM still saves on its way out.
    _endSession();
    _teardownStream();
    _padsSub?.cancel();
    _padsSub = null;
    _screensaver?.setPlaybackActive(false);
    releaseGameAudio();
    if (PlatformDetection.isAndroid) {
      AndroidGamepadChannel.setEmulatorInputHandler(null);
      unawaited(AndroidGamepadChannel.setStreamInputActive(false));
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
    // must not hold its container on heartbeats nobody is watching.
    if (_ended || _phase == _Phase.failed) return;
    if (state == AppLifecycleState.resumed) {
      _inBackground = false;
      _backgroundTimer?.cancel();
      _backgroundTimer = null;
      if (_sessionId != null) _startHeartbeat();
    } else if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      _inBackground = true;
      _heartbeat?.cancel();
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
      if (!_inBackground) _startHeartbeat();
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
          // A browser page over https refuses the socket an http room address
          // implies, so this deployment's RomM setting, not the game, is what
          // is wrong. Say so instead of waiting on a socket that never opens.
          if (PlatformDetection.isWeb && browserCannotOpenRoomUrl(roomUrl)) {
            // The session is allocated all the same: _fail releases it.
            _fail(_l10n.streamInsecureRoomUrl);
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
    final stream = _session =
        NativeStreamSession(roomUrl,
            onFirstFrame: () {
              if (mounted) setState(() => _firstFrame = true);
            },
            onError: (failure) => _fail(_describeFailure(failure)));
    unawaited(stream.start().catchError((Object e) {
      _fail(_l10n.streamPlayerFailed('$e'));
    }));
  }

  /// Drops the WebRTC session: its socket, its peer, and its input lanes.
  void _teardownStream() {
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
      _menuOpen = false;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _failedBackFocus.requestFocus();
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
    if (mounted) setState(() => _menuOpen = false);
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

  void _openMenu() {
    // Saving on the way out: the menu has nothing left to offer, and "Keep
    // playing" would hand the input back to a game that is ending.
    if (_exiting || _phase != _Phase.playing) return;
    // The menu takes the controllers, the keyboard and the mouse; nothing may
    // stay held in the game.
    _session?.releasePads();
    _session?.pauseLocalInput(true);
    // The close button leaves with the menu up, without an exit event.
    _session?.pointerOverChrome(false);
    _menuPressed.clear();
    setState(() {
      _menuOpen = true;
      _menuSelected = 0;
    });
  }

  void _closeMenu() {
    _session?.pauseLocalInput(false);
    setState(() => _menuOpen = false);
  }

  /// Every pad control from the `gamepads` package's normalized stream: to
  /// the wire while the game runs, to the menu while it is open.
  void _onPadEvent(NormalizedGamepadEvent event) {
    final button = event.button;
    final pressed = event.value != 0;
    diag('pad ui: ${button ?? event.axis}=${event.value} '
        'phase=$_phase menu=$_menuOpen');
    if (button == GamepadButton.start || button == GamepadButton.back) {
      _trackCombo(event.gamepadId, button!, pressed);
    }

    if (_phase != _Phase.playing || _menuOpen) {
      if (!pressed) return;
      if (_menuOpen) {
        button != null ? _menuInput(button) : _menuStick(event);
      } else if (button == GamepadButton.b ||
          (button == GamepadButton.a && _phase == _Phase.failed)) {
        // While starting only B leaves, as the remote's Back does: an A
        // pressed out of habit must not cancel a long unpack. On the failure
        // screen A presses its Back button.
        unawaited(_quit());
      }
      return;
    }
    _session?.padNormalized(event);
  }

  /// Start and Select held together open the menu, the one gesture that works
  /// on every pad.
  void _trackCombo(String pad, GamepadButton button, bool pressed) {
    final held = _comboHeld.putIfAbsent(pad, () => <GamepadButton>{});
    pressed ? held.add(button) : held.remove(button);
    if (_comboHeld.values.any((h) => h.length == 2)) {
      _comboTimer ??= Timer(_comboHold, () {
        _comboTimer = null;
        if (mounted && _phase == _Phase.playing && !_menuOpen) _openMenu();
      });
    } else {
      _comboTimer?.cancel();
      _comboTimer = null;
    }
  }

  /// The TV remote's keys, in the router's label vocabulary. Only the open
  /// menu consumes them: pads ride the plugin stream, and the game gets
  /// nothing from this path.
  Future<dynamic> _onRemoteLabel(MethodCall call) async {
    if (call.method != 'onButton') return null;
    final args = (call.arguments as Map).cast<String, dynamic>();
    final label = args['label'] as String?;
    if (label == null || args['pressed'] != true) return null;
    if (_phase != _Phase.playing) {
      // The waiting and failure screens: the router still owns the remote, so
      // its Back leaves, and so does OK on the failure screen's Back button.
      if (label == 'BACK' ||
          label == 'BUTTON_1' ||
          (label == 'BUTTON_2' && _phase == _Phase.failed)) {
        unawaited(_quit());
      }
      return null;
    }
    if (!_menuOpen) return null;
    switch (label) {
      // A direction picks a side rather than toggling, so a held key that
      // repeats can't flip the choice back and forth.
      case 'DPAD_UP':
      case 'DPAD_LEFT':
        setState(() => _menuSelected = 0);
      case 'DPAD_DOWN':
      case 'DPAD_RIGHT':
        setState(() => _menuSelected = 1);
      case 'BUTTON_2':
        _menuChoose(_menuSelected);
      case 'BUTTON_1':
      case 'BACK':
        _closeMenu();
    }
    return null;
  }

  /// A hardware keyboard drives the quit menu like the remote does. The
  /// stream ignores keys while the menu is up, so they reach this. Enter,
  /// Space and Escape act on release: closing the menu on the press would
  /// unpause the stream inside the same dispatch and hand it the press.
  bool _menuKey(KeyEvent event) {
    final key = event.logicalKey;
    if (event is KeyDownEvent) _menuPressed.add(event.physicalKey);
    final released =
        event is KeyUpEvent && _menuPressed.remove(event.physicalKey);
    if (key == LogicalKeyboardKey.arrowUp ||
        key == LogicalKeyboardKey.arrowLeft) {
      if (event is! KeyUpEvent) setState(() => _menuSelected = 0);
      return true;
    }
    if (key == LogicalKeyboardKey.arrowDown ||
        key == LogicalKeyboardKey.arrowRight) {
      if (event is! KeyUpEvent) setState(() => _menuSelected = 1);
      return true;
    }
    if (key == LogicalKeyboardKey.enter ||
        key == LogicalKeyboardKey.numpadEnter ||
        key == LogicalKeyboardKey.space) {
      if (released) _menuChoose(_menuSelected);
      return true;
    }
    // Escape closes the menu, with or without the chord, also on release, so
    // the press doesn't land in the game once keys unpause.
    if (key == LogicalKeyboardKey.escape) {
      if (released) _closeMenu();
      return true;
    }
    return false;
  }

  void _menuInput(GamepadButton? button) {
    switch (button) {
      case GamepadButton.dpadUp:
      case GamepadButton.dpadLeft:
        setState(() => _menuSelected = 0);
      case GamepadButton.dpadDown:
      case GamepadButton.dpadRight:
        setState(() => _menuSelected = 1);
      case GamepadButton.a:
        _menuChoose(_menuSelected);
      case GamepadButton.b:
        _closeMenu();
      default:
        break;
    }
  }

  /// The left stick moves through the menu as the d-pad does, as it moves
  /// focus in the rest of the app. Up is positive once normalized.
  void _menuStick(NormalizedGamepadEvent event) {
    const tilt = 0.5;
    final value = event.value;
    final int? choice = switch (event.axis) {
      GamepadAxis.leftStickY when value > tilt => 0,
      GamepadAxis.leftStickY when value < -tilt => 1,
      GamepadAxis.leftStickX when value < -tilt => 0,
      GamepadAxis.leftStickX when value > tilt => 1,
      _ => null,
    };
    if (choice != null && choice != _menuSelected) {
      setState(() => _menuSelected = choice);
    }
  }

  void _menuChoose(int index) {
    if (index == 0) {
      _closeMenu();
    } else {
      unawaited(_quit());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      focusNode: _keysFocus,
      autofocus: true,
      // Every key stops here, except on the failure screen, where the Back
      // button takes Enter. The keyboard handlers have already read them.
      onKeyEvent: (_, _) => _failedBackFocus.hasFocus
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
              // once playing it opens the quit menu.
              if (_phase != _Phase.failed &&
                  !_menuOpen &&
                  !_exiting &&
                  !PlatformDetection.isTV)
                Positioned(
                  top: 8,
                  left: 8,
                  child: SafeArea(
                    child: MouseRegion(
                      onEnter: (_) => _session?.pointerOverChrome(true),
                      onExit: (_) => _session?.pointerOverChrome(false),
                      child: IconButton(
                        tooltip: _phase == _Phase.playing
                            ? _l10n.streamSaveAndQuit
                            : _l10n.cancel,
                        color: Colors.white70,
                        style: IconButton.styleFrom(
                          backgroundColor: const Color(0x66000000),
                        ),
                        icon: const Icon(Icons.close),
                        onPressed: _phase == _Phase.playing
                            ? _openMenu
                            : () => unawaited(_quit()),
                      ),
                    ),
                  ),
                ),
              if (_menuOpen) _menu(),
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

  Widget _menu() {
    Widget option(int index, String label) {
      final selected = _menuSelected == index;
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: selected
            ? FilledButton(
                onPressed: () => _menuChoose(index),
                child: Text(label),
              )
            : OutlinedButton(
                onPressed: () => _menuChoose(index),
                child: Text(label),
              ),
      );
    }

    return Positioned.fill(
      child: ColoredBox(
        color: const Color(0xCC000000),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                _l10n.streamQuitTitle,
                style: const TextStyle(color: Colors.white, fontSize: 20),
              ),
              const SizedBox(height: 8),
              Text(
                _l10n.streamQuitSubtitle,
                style: const TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  option(0, _l10n.gameKeepPlaying),
                  option(1, _l10n.gameSaveAndExit),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _back() {
    switch (_phase) {
      case _Phase.playing:
        if (_menuOpen) {
          _closeMenu();
        } else {
          _openMenu();
        }
      case _Phase.starting:
      case _Phase.failed:
        unawaited(_quit());
    }
  }

  /// The one station phase worth putting on screen while a game starts, such
  /// as unpacking a large one. The session's own progress lines are a trace for
  /// whoever is debugging it, not something to show a player.
  String _startingNote() {
    final phase = _serverPhase;
    return phase == 'extracting' || phase == 'unpacking'
        ? '\n${_l10n.streamUnpacking}'
        : '';
  }

  String _describeFailure(StreamFailure failure) => switch (failure) {
    StreamFailure.setup => _l10n.streamSetupFailed,
    StreamFailure.connectionLost => _l10n.streamConnectionLost,
    StreamFailure.stationEnded => _l10n.streamEnded,
    StreamFailure.superseded => _l10n.streamTakenOver,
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
