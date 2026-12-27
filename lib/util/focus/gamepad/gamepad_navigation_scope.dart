import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:gamepads/gamepads.dart';
import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';

import '../../../playback/native_apple_player_backend.dart';
import '../../../preference/user_preferences.dart';
import '../../platform_detection.dart';
import 'android_gamepad_channel.dart';
import 'gamepad_axis_gate.dart';
import 'gamepad_connection_status.dart';
import 'gamepad_key_synthesizer.dart';
import 'gamepad_suppressor.dart';

import '../../focus/dpad_keys.dart' show isGamepadKeyEvent;

/// Drives the UI from a game controller by turning pad input into the same key
/// events a keyboard or TV remote would produce.
///
/// Mount once, inside MaterialApp and above the router's Navigator. Android
/// goes through the native channel instead, since pad buttons already arrive
/// there as real key events and only the left stick needs bridging.
///
/// Everything here answers to [UserPreferences.gamepadNavigationEnabled], which
/// is off by default everywhere but Apple TV. The stream is only listened to
/// while it's on, and the platforms that gate the pad natively are told
/// whenever it changes.
///
/// This reads the normalized event stream directly rather than using the
/// companion flutter_gamepads widget layer, which resolves its intents against
/// the focused widget and drops them when nothing has focus, and which reports
/// one-shot activations so a held direction never repeats. Axis edge detection
/// and repeat timing are all it would have contributed, and both are here.
class GamepadNavigationScope extends StatefulWidget {
  const GamepadNavigationScope({
    super.key,
    required this.child,
    this.events,
    this.connections,
  });

  final Widget child;

  /// Stands in for the plugin stream in tests.
  final Stream<NormalizedGamepadEvent>? events;

  /// Stands in for the plugin's connection stream in tests. When [events] is
  /// given and this is not, connection monitoring is skipped so tests never
  /// touch a platform channel.
  final Stream<GamepadConnectionEvent>? connections;

  // Only Android and Apple TV hand pad input to Flutter natively, so a desktop
  // set to the TV layout still needs it read here. isIOS leaves out Apple TV.
  static bool get isSupported =>
      PlatformDetection.isDesktop || PlatformDetection.isIOS;

  /// Whether a pad can reach the UI here at all, so the settings know whether
  /// to offer the switch. Android and Apple TV hand pad input to Flutter
  /// natively and are gated there instead.
  static bool get isConfigurable =>
      isSupported || PlatformDetection.isAndroid || PlatformDetection.isAppleTV;

  @override
  State<GamepadNavigationScope> createState() => _GamepadNavigationScopeState();
}

class _GamepadNavigationScopeState extends State<GamepadNavigationScope> {
  /// Below this the stick counts as centred.
  static const double _deadzone = 0.35;

  /// While a direction is held the stick has to fall back inside this before
  /// it lets go, so noise around the deadzone edge can't chatter focus.
  static const double _releaseDeadzone = 0.20;

  static const double _triggerPressThreshold = 0.5;
  static const double _triggerReleaseThreshold = 0.25;

  static const MethodChannel _appleTvSystem = MethodChannel(
    'moonfin/appletv_system',
  );

  final GamepadKeyRepeater _keys = GamepadKeyRepeater(
    _PlayerAwareSynthesizer(),
  );
  final GamepadDuplicateGuard _duplicateGuard = GamepadDuplicateGuard();
  final GamepadAxisGate _axisGate = GamepadAxisGate(deadzone: _deadzone);
  late final GamepadScrollRepeater _scroll = GamepadScrollRepeater(
    deadzone: _deadzone,
    onStep: _fireScroll,
  );

  late final UserPreferences _prefs;
  bool _enabled = false;

  StreamSubscription<NormalizedGamepadEvent>? _subscription;
  StreamSubscription<GamepadConnectionEvent>? _connections;

  /// Last quantised direction per axis, one of -1, 0 or 1.
  final Map<GamepadAxis, int> _axisDirection = <GamepadAxis, int>{};
  final Set<GamepadAxis> _heldTriggers = <GamepadAxis>{};

  @override
  void initState() {
    super.initState();
    // Installed here rather than when a game opens, so stick navigation works
    // from launch.
    AndroidGamepadChannel.ensureInstalled();
    HardwareKeyboard.instance.addHandler(_onHardwareKey);
    _prefs = GetIt.instance<UserPreferences>();
    _prefs.addListener(_onPreferencesChanged);
    _apply(_prefs.get(UserPreferences.gamepadNavigationEnabled));
    _watchConnections();
  }

  @override
  void dispose() {
    _prefs.removeListener(_onPreferencesChanged);
    HardwareKeyboard.instance.removeHandler(_onHardwareKey);
    _connections?.cancel();
    _connections = null;
    _stopListening();
    super.dispose();
  }

  /// Any real pad key event proves a controller is attached. This is how
  /// Android reports pads, whose buttons arrive as native key events rather
  /// than through the plugin stream.
  bool _onHardwareKey(KeyEvent event) {
    if (event is KeyDownEvent &&
        !GamepadKeySynthesizer.isSynthetic(event.physicalKey) &&
        isGamepadKeyEvent(event)) {
      GamepadConnectionStatus.markInput();
    }
    return false;
  }

  /// Tracks controllers being attached and removed so the UI can show their
  /// status and a freshly attached pad starts working immediately.
  void _watchConnections() {
    if (!GamepadNavigationScope.isConfigurable) return;
    if (widget.events != null && widget.connections == null) return;
    try {
      final stream = widget.connections ?? Gamepads.connectionEvents;
      _connections = stream.listen((event) {
        if (event.type == GamepadConnectionEventType.connected) {
          GamepadConnectionStatus.setConnected(true);
        } else {
          unawaited(_refreshConnectionStatus());
        }
      }, onError: (Object _) {});
    } catch (_) {}
    if (widget.connections == null) {
      unawaited(_refreshConnectionStatus());
    }
  }

  Future<void> _refreshConnectionStatus() async {
    // Android's native channel owns the real pad list there.
    if (PlatformDetection.isAndroid) return;
    try {
      final pads = await Gamepads.list();
      for (final pad in pads) {
        pad.dispose();
      }
      GamepadConnectionStatus.setConnected(pads.isNotEmpty);
    } catch (_) {}
  }

  void _onPreferencesChanged() {
    final enabled = _prefs.get(UserPreferences.gamepadNavigationEnabled);
    if (enabled != _enabled) _apply(enabled);
  }

  void _apply(bool enabled) {
    _enabled = enabled;
    unawaited(_tellNative(enabled));
    if (!GamepadNavigationScope.isSupported) return;
    if (enabled) {
      _startListening();
    } else {
      _stopListening();
    }
  }

  /// A channel failure shouldn't take the app down. The user is left with
  /// whatever the native side last heard, and the preference default matches
  /// what it starts with.
  Future<void> _tellNative(bool enabled) async {
    try {
      if (PlatformDetection.isAndroid) {
        await AndroidGamepadChannel.setNavigationEnabled(enabled);
      } else if (PlatformDetection.isAppleTV) {
        await _appleTvSystem.invokeMethod(
          'setGamepadNavigationEnabled',
          enabled,
        );
      }
    } catch (_) {}
  }

  void _startListening() {
    if (_subscription != null) return;
    _duplicateGuard.start();
    GamepadSuppressor.depth.addListener(_onSuppressionChanged);
    _subscription = (widget.events ?? Gamepads.normalizedEvents).listen(
      _onGamepadEvent,
      // A plugin-side failure shouldn't take the app down. The user falls back
      // to keyboard and pointer input.
      onError: (Object _) {},
    );
  }

  void _stopListening() {
    if (_subscription == null) return;
    _subscription!.cancel();
    _subscription = null;
    GamepadSuppressor.depth.removeListener(_onSuppressionChanged);
    _duplicateGuard.stop();
    _releaseEverything();
  }

  void _onSuppressionChanged() {
    if (!GamepadSuppressor.suppressed) return;
    // Something else took the pad mid-hold, so drop everything we think is
    // down rather than leaving a key stuck or a scroll running.
    _releaseEverything();
  }

  void _releaseEverything() {
    _axisDirection.clear();
    _heldTriggers.clear();
    _keys.releaseAll();
    _scroll.stop();
  }

  void _onGamepadEvent(NormalizedGamepadEvent event) {
    if (GamepadSuppressor.suppressed) return;
    final button = event.button;
    if (button != null) {
      GamepadConnectionStatus.markInput();
      _onButton(button, pressed: event.value != 0);
      return;
    }
    final axis = event.axis;
    if (axis == null) return;
    if (!_axisGate.admit(event.gamepadId, axis, event.value)) return;
    GamepadConnectionStatus.markInput();
    _onAxis(axis, event.value);
  }

  void _onButton(GamepadButton button, {required bool pressed}) {
    final navKey = _navKeyForButton(button);
    if (navKey == null) return;
    if (pressed) {
      _press(navKey);
    } else {
      _release(navKey);
    }
  }

  /// The event stream reports buttons by position on an Xbox-style layout, so
  /// A is always the bottom face button whatever the pad prints on it.
  GamepadNavKey? _navKeyForButton(GamepadButton button) => switch (button) {
    GamepadButton.dpadUp => GamepadNavKey.up,
    GamepadButton.dpadDown => GamepadNavKey.down,
    GamepadButton.dpadLeft => GamepadNavKey.left,
    GamepadButton.dpadRight => GamepadNavKey.right,
    GamepadButton.a => GamepadNavKey.select,
    GamepadButton.b => GamepadNavKey.back,
    GamepadButton.x => GamepadNavKey.contextMenu,
    GamepadButton.y => GamepadNavKey.buttonY,
    GamepadButton.leftBumper => GamepadNavKey.leftBumper,
    GamepadButton.rightBumper => GamepadNavKey.rightBumper,
    GamepadButton.leftTrigger => GamepadNavKey.leftTrigger,
    GamepadButton.rightTrigger => GamepadNavKey.rightTrigger,
    GamepadButton.start => GamepadNavKey.start,
    GamepadButton.back => GamepadNavKey.view,
    _ => null,
  };

  void _onAxis(GamepadAxis axis, double value) {
    // The right stick scrolls rather than moving focus, and Scrollable already
    // handles ScrollIntent, so no key synthesis is needed for it.
    if (axis == GamepadAxis.rightStickX || axis == GamepadAxis.rightStickY) {
      _scroll.onAxis(axis, value);
      return;
    }
    // Analog triggers synthesize leftTrigger / rightTrigger presses with
    // hysteresis so media playback shortcuts work across Xbox/DualSense/8BitDo.
    if (axis == GamepadAxis.leftTrigger || axis == GamepadAxis.rightTrigger) {
      final navKey = axis == GamepadAxis.leftTrigger
          ? GamepadNavKey.leftTrigger
          : GamepadNavKey.rightTrigger;
      final isHeld = _heldTriggers.contains(axis);
      if (!isHeld && value >= _triggerPressThreshold) {
        _heldTriggers.add(axis);
        _press(navKey);
      } else if (isHeld && value <= _triggerReleaseThreshold) {
        _heldTriggers.remove(axis);
        _release(navKey);
      }
      return;
    }
    if (axis != GamepadAxis.leftStickX && axis != GamepadAxis.leftStickY) {
      return;
    }

    final previous = _axisDirection[axis] ?? 0;
    final direction = _quantiseWithHysteresis(value, previous);
    if (direction == previous) return;
    _axisDirection[axis] = direction;

    // Stick Y reports +1 as up, which is the negative screen direction, so the
    // vertical pair is deliberately inverted relative to the horizontal one.
    final (negative, positive) = axis == GamepadAxis.leftStickX
        ? (GamepadNavKey.left, GamepadNavKey.right)
        : (GamepadNavKey.down, GamepadNavKey.up);
    // Let go of the old direction first, so flicking straight across can't
    // strand a key down.
    if (previous == -1) _release(negative);
    if (previous == 1) _release(positive);
    if (direction == -1) _press(negative);
    if (direction == 1) _press(positive);
  }

  /// Quantises with hysteresis: a held direction only releases once the stick
  /// comes back well inside the deadzone, so a stick resting near the edge
  /// can't flicker focus on and off.
  int _quantiseWithHysteresis(double value, int previous) {
    if (previous == -1) {
      if (value <= -_releaseDeadzone) return -1;
      if (value >= _deadzone) return 1;
      return 0;
    }
    if (previous == 1) {
      if (value >= _releaseDeadzone) return 1;
      if (value <= -_deadzone) return -1;
      return 0;
    }
    return quantiseAxis(value, _deadzone);
  }

  void _fireScroll(GamepadAxis axis, int direction) {
    final axisDirection = axis == GamepadAxis.rightStickX
        ? (direction < 0 ? AxisDirection.left : AxisDirection.right)
        : (direction < 0 ? AxisDirection.down : AxisDirection.up);
    Actions.maybeInvoke(
      primaryFocus?.context ?? context,
      ScrollIntent(direction: axisDirection),
    );
  }

  void _press(GamepadNavKey key) {
    if (_shouldDropAsDuplicate(key)) return;
    _keys.press(key, repeat: _repeats(key));
  }

  void _release(GamepadNavKey key) => _keys.release(key);

  /// Only directions auto-repeat. Repeating select or back would fire long
  /// presses and unwind the navigation stack on a single held button.
  bool _repeats(GamepadNavKey key) => switch (key) {
    GamepadNavKey.up ||
    GamepadNavKey.down ||
    GamepadNavKey.left ||
    GamepadNavKey.right => true,
    _ => false,
  };

  /// Directions only. Where a pad is mirrored to a virtual keyboard the d-pad
  /// shows up as arrow keys, but the face buttons become mouse clicks, so they
  /// can't collide with our select and back keys.
  bool _shouldDropAsDuplicate(GamepadNavKey key) =>
      _repeats(key) &&
      !_keys.isHeld(key) &&
      _duplicateGuard.shouldDrop(GamepadKeySynthesizer.logicalKeyFor(key));

  @override
  Widget build(BuildContext context) => widget.child;
}

/// The native Apple player draws over Flutter, where a synthesized key can't
/// reach it, so while it's up the pad goes to it as remote commands.
class _PlayerAwareSynthesizer extends GamepadKeySynthesizer {
  static const _commands = {
    GamepadNavKey.up: 'moveup',
    GamepadNavKey.down: 'movedown',
    GamepadNavKey.left: 'moveleft',
    GamepadNavKey.right: 'moveright',
    GamepadNavKey.select: 'select',
    GamepadNavKey.back: 'back',
  };

  bool _sendToPlayer(GamepadNavKey key) {
    if (!GetIt.instance.isRegistered<PlaybackManager>()) return false;
    final backend = GetIt.instance<PlaybackManager>().backend;
    if (backend is! NativeApplePlayerBackend || !backend.isPlayerOnScreen) {
      return false;
    }
    final command = _commands[key];
    if (command != null) unawaited(backend.sendRemoteNavigation(command));
    return true;
  }

  @override
  void press(GamepadNavKey key) {
    if (!_sendToPlayer(key)) super.press(key);
  }

  @override
  void repeat(GamepadNavKey key) {
    if (!_sendToPlayer(key)) super.repeat(key);
  }
}
