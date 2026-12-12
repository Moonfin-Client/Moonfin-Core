/// The input lane: the stick's keyboard and gamepads onto the Selkies wire.
///
/// The web client's input is one object per page (`web/selkies-web-core/lib/
/// input.ts`); this is its native twin for the data channel the server opens
/// without a label. Keyboard rides `kd`/`ku`/`kh`, pads ride
/// `js,c`/`js,d`/`js,b`/`js,a`/`js,h`. Cadences and the deadzone mirror the
/// web client: key heartbeats every 100 ms while anything is held, pad
/// heartbeats the same while any control is away from rest, sticks within
/// 0.05 of center snapped to center. The numpad state follows the keyboard's
/// numlock as [HardwareKeyboard] reports it, the same source the web client
/// reads.
///
/// Pads come from the `gamepads` package's normalized events on every
/// platform (flutter-gamepad-ref is the reference): one vocabulary, unique
/// per-pad ids and the analog axes the wire's standard pad has. The slots
/// those pads drive are the ones the server grants this client (its
/// `AUTH_SUCCESS`/`ROLE_UPDATE` verdict, one-based there, zero-based here).
/// A slot is a resource: a pad takes the lowest free one when it first acts,
/// keeps it while it is present, and hands it back when it leaves. So a pad
/// that arrives after the game started still joins if a slot is advertised,
/// and a replacement pad lands on the slot the dead one held.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:gamepads/gamepads.dart';

import 'keysyms.dart';
import 'native_stream_diag.dart';
import 'selkies_wire.dart';

/// One pad on the wire: the slot it holds and what it last sent, so the
/// channel sees changes, not echoes.
///
/// Buttons and axes keep separate last-sent maps on purpose: the wire's index
/// spaces overlap (buttons 0-3 are A/B/X/Y, axes 0-3 are the four stick
/// directions), so one shared map would dedupe a face-button press against a
/// stick's deflection at the same index and swallow it.
class _PadLane {
  _PadLane(this.deviceId);

  final String deviceId;

  /// The granted wire slot this pad drives, or null while it waits for one.
  int? slot;

  /// Whether this pad has reported an analog trigger axis. Until it has, its
  /// trigger buttons carry the triggers: some pads (Switch Pro, Joy-Cons,
  /// many D-input pads) only have digital ones.
  bool analogTriggers = false;

  final Map<int, double> _buttons = {};
  final Map<int, double> _axes = {};

  Map<int, double> _of(bool axis) => axis ? _axes : _buttons;

  /// The value last sent (or kept, while the pad waits for a slot) for a
  /// control.
  double? lastSent(int control, {required bool axis}) => _of(axis)[control];

  void mark(int control, double value, {required bool axis}) {
    _of(axis)[control] = value;
  }

  /// Every control this lane has sent, with its kind.
  Iterable<(int, bool)> get sent => [
        for (final control in _buttons.keys) (control, false),
        for (final control in _axes.keys) (control, true),
      ];

  /// The controls away from rest, which a new slot starts from.
  List<(int, double, bool)> get held => [
        for (final MapEntry(:key, :value) in _buttons.entries)
          if (value != 0) (key, value, false),
        for (final MapEntry(:key, :value) in _axes.entries)
          if (value != 0) (key, value, true),
      ];

  bool get offRest =>
      _buttons.values.any((v) => v != 0) || _axes.values.any((v) => v != 0);

  void clear() {
    _buttons.clear();
    _axes.clear();
  }
}

/// Ctrl and Alt held: with Escape, the chord that opens a stream's quit
/// menu. Plain Escape goes to the game, which may well use it.
bool streamMenuChordHeld() =>
    HardwareKeyboard.instance.isControlPressed &&
    HardwareKeyboard.instance.isAltPressed;

/// Drives the Selkies input wire from the stick's physical controls.
///
/// Give it one sink that takes wire lines (the input data channel's writer).
/// [start] arms the keyboard listener and the roster sweep; [dispose]
/// releases everything the server believes is still held, so a torn-down
/// session leaves the game's keys up and its pads at rest.
class NativeStreamInput {
  NativeStreamInput(
    this._send, {
    bool Function()? numLock,
    bool Function()? menuChordHeld,
    Future<Iterable<String>> Function()? listPadIds,
    void Function(int pads)? onPadsPresent,
  })  : _numLockOn = numLock ?? _numLockOnDefault,
        _menuChordHeld = menuChordHeld ?? streamMenuChordHeld,
        _listPadIds = listPadIds ?? _padIdsFromPlugin,
        // A private field can't be a named parameter's initializing formal.
        // ignore: prefer_initializing_formals
        _onPadsPresent = onPadsPresent;

  /// The numpad state as [HardwareKeyboard] reports it, the same source the
  /// web client reads from the browser.
  static bool _numLockOnDefault() =>
      HardwareKeyboard.instance.lockModesEnabled.contains(KeyboardLockMode.numLock);

  /// The connected pads' ids from the `gamepads` package's roster, which the
  /// event stream reports against. Each listed controller subscribes to its
  /// pad's events, so every one is disposed once its id is read.
  static Future<Iterable<String>> _padIdsFromPlugin() async {
    final pads = await Gamepads.list();
    try {
      return [for (final pad in pads) pad.id];
    } finally {
      for (final pad in pads) {
        unawaited(pad.dispose());
      }
    }
  }

  /// One wire line for the input data channel.
  final void Function(String line) _send;

  final bool Function() _numLockOn;
  final bool Function() _menuChordHeld;
  final Future<Iterable<String>> Function() _listPadIds;

  /// Told how many pads have acted, after each new one and on every sweep. A
  /// host with more pads than the server granted this client slots uses it to
  /// ask for the rest; the sweep repeats the count so a refused ask can be
  /// made again without a timer of its own.
  final void Function(int pads)? _onPadsPresent;

  late final KeyEventCallback _keyHandler = _onKey;

  static const Duration _beat = Duration(milliseconds: 100);
  static const Duration _padSweepEvery = Duration(seconds: 2);
  static const double _stickDeadzone = 0.05;

  /// Selkies' four uinput gamepads (js0-js3), the wire's four slots.
  static const int _maxPads = 4;

  /// The W3C standard pad the wire announces: buttons 0-16 (see
  /// [_buttonStd]) and the four stick axes.
  static const int _wireButtons = 17;
  static const int _wireAxes = 4;

  // The standard-layout button index of each normalized button; null where
  // the standard pad has no lane (the touchpad).
  static const Map<GamepadButton, int> _buttonStd = {
    GamepadButton.a: 0,
    GamepadButton.b: 1,
    GamepadButton.x: 2,
    GamepadButton.y: 3,
    GamepadButton.leftBumper: 4,
    GamepadButton.rightBumper: 5,
    GamepadButton.back: 8,
    GamepadButton.start: 9,
    GamepadButton.leftStick: 10,
    GamepadButton.rightStick: 11,
    GamepadButton.dpadUp: 12,
    GamepadButton.dpadDown: 13,
    GamepadButton.dpadLeft: 14,
    GamepadButton.dpadRight: 15,
    // The W3C standard layout's Menu/Guide slot, index 16.
    GamepadButton.home: 16,
  };

  static const Map<GamepadAxis, int> _axisStd = {
    GamepadAxis.leftStickX: 0,
    GamepadAxis.leftStickY: 1,
    GamepadAxis.rightStickX: 2,
    GamepadAxis.rightStickY: 3,
  };

  /// The stick axes the two conventions disagree on, so their sign crosses
  /// here. The wire carries the W3C standard pad the Selkies web client sends
  /// straight out of `navigator.getGamepads()`: axes 1 and 3 run -1 for up to
  /// 1 for down. `gamepads` normalizes the other way round (its
  /// `PlatformMapping` Y-axis convention is up = +1.0, and `gamepads_android`
  /// already inverts AXIS_Y, AXIS_RZ and AXIS_RY before Dart sees them), so
  /// an unconverted value reaches the station flipped. X axes, triggers and
  /// buttons need nothing: their sign means the same thing at both ends,
  /// which is why this reads as a vertical stick flip in every emulator
  /// behind the station while the d-pad stays right.
  static const Set<GamepadAxis> _wireFlippedAxes = {
    GamepadAxis.leftStickY,
    GamepadAxis.rightStickY,
  };

  /// The standard layout's triggers are buttons 6 and 7 with analog values;
  /// the axis of the same name carries the travel, the button edge only the
  /// threshold, so the axis is what the wire gets.
  static const Map<GamepadAxis, int> _triggerAxisStd = {
    GamepadAxis.leftTrigger: 6,
    GamepadAxis.rightTrigger: 7,
  };

  static const Set<GamepadButton> _triggerButtons = {
    GamepadButton.leftTrigger,
    GamepadButton.rightTrigger,
  };

  /// Held keys in press order, keyed by identity so a second down on the
  /// same key is not re-sent.
  final Map<PhysicalKeyboardKey, int> _held = {};
  Timer? _keyBeat;

  /// Pads by device id, in the order they first acted.
  final Map<String, _PadLane> _pads = {};
  Timer? _padSweep;
  Timer? _padBeat;
  bool _sweeping = false;

  /// The wire slots this client may drive, zero-based, in the server's grant
  /// order. Until a verdict says otherwise every slot is fair game; a pad
  /// past the grant waits without driving anything, as the web client's pads
  /// do when their token holds no slot for them.
  List<int> _slots = const [0, 1, 2, 3];

  /// How many pads have acted this session, capped at the wire's four. Pads
  /// that never act (a TV's phantom roster entries) never count.
  int get padsPresent => _pads.length;

  bool _armed = false;

  /// Arms the listeners, the roster sweep and the heartbeats. Idempotent;
  /// pads are fed by [padNormalized] as the host's stream delivers them.
  void start() {
    if (_armed) return;
    _armed = true;
    diag('input: start');
    HardwareKeyboard.instance.addHandler(_keyHandler);
    _padSweep ??= Timer.periodic(_padSweepEvery, (_) {
      unawaited(sweepPads());
    });
  }

  bool _keysPaused = false;

  /// While the host's own menu is open the keyboard belongs to the menu: keys
  /// stop reaching the game, and any held when it opens are released.
  set keysPaused(bool paused) {
    if (_keysPaused == paused) return;
    _keysPaused = paused;
    if (!paused) return;
    for (final keysym in _held.values.toSet()) {
      _send(keyUp(keysym));
    }
    _held.clear();
    _keyBeat?.cancel();
    _keyBeat = null;
  }

  /// Cancels everything and releases what the server believes is held.
  Future<void> dispose() async {
    _armed = false;
    HardwareKeyboard.instance.removeHandler(_keyHandler);
    _keyBeat?.cancel();
    _keyBeat = null;
    _padSweep?.cancel();
    _padSweep = null;
    _padBeat?.cancel();
    _padBeat = null;
    for (final keysym in _held.values.toSet()) {
      _send(keyUp(keysym));
    }
    _held.clear();
    for (final pad in _pads.values) {
      _retire(pad);
    }
    _pads.clear();
  }

  /// The key handler attached to [HardwareKeyboard]; exposed so a test can
  /// drive it without a bound keyboard.
  ///
  /// True for a key the game owns, repeats included, so it is reported
  /// handled. On Android an unhandled key goes back to the platform, which
  /// then gives it its own meaning. (The focus tree still sees every key;
  /// the screen keeps it from acting on them.)
  bool handleKeyEvent(KeyEvent event) => _onKey(event);

  bool _onKey(KeyEvent event) {
    // The heartbeats carry the hold, but a held key's repeats are still the
    // game's: the focus tree mustn't act on them either.
    if (event is KeyRepeatEvent) return _held.containsKey(event.physicalKey);
    // Plain Escape is the game's. With Ctrl and Alt held it is the screen's
    // quit-menu chord, which the game never sees. An Escape the game already
    // holds is still released to it, whatever is held by then.
    if (event.physicalKey == PhysicalKeyboardKey.escape &&
        !_held.containsKey(PhysicalKeyboardKey.escape) &&
        _menuChordHeld()) {
      return false;
    }
    if (_keysPaused) return false;
    final physical = event.physicalKey;
    final keysym = wireKeysym(physical, numLockOn: _numLockOn());
    if (keysym == null) return false;
    diag('key: ${event.runtimeType} $physical -> $keysym');
    if (event is KeyDownEvent) {
      if (_held.containsKey(physical)) return true;
      // Two physical keys can share a keysym (main-row 7 and numpad 7): the
      // wire key goes down with the first and up with the last.
      final already = _held.containsValue(keysym);
      _held[physical] = keysym;
      if (!already) _send(keyDown(keysym));
      _keyBeat ??= Timer.periodic(_beat, _keyHeartbeat);
    } else if (event is KeyUpEvent) {
      // Release what was pressed: NumLock may have changed while it was held.
      final pressed = _held.remove(physical);
      if (pressed == null) return false;
      if (!_held.containsValue(pressed)) _send(keyUp(pressed));
      if (_held.isEmpty) {
        _keyBeat?.cancel();
        _keyBeat = null;
      }
    }
    return true;
  }

  void _keyHeartbeat(Timer _) {
    if (_held.isEmpty) {
      _keyBeat?.cancel();
      _keyBeat = null;
      return;
    }
    _send(keyHeartbeat(_held.values.toList()));
  }

  /// A normalized pad event from the `gamepads` package: the one contract
  /// every platform's pads arrive on.
  void padNormalized(NormalizedGamepadEvent event) {
    final pad = _adopt(event.gamepadId);
    if (pad == null) return; // Beyond the pad limit.
    final button = event.button;
    diag('pad event: ${event.gamepadId} '
        '${button != null ? 'button:$button' : 'axis:${event.axis}'}=${event.value}');
    if (button != null) {
      if (_triggerButtons.contains(button)) {
        // An analog trigger's axis carries its travel; a digital one has
        // only this edge.
        if (pad.analogTriggers) return;
        _padChange(
          pad,
          button == GamepadButton.leftTrigger ? 6 : 7,
          event.value,
          axis: false,
        );
        return;
      }
      final index = _buttonStd[button];
      if (index == null) return;
      _padChange(pad, index, event.value, axis: false);
      return;
    }
    final axis = event.axis;
    if (axis == null) return;
    final trigger = _triggerAxisStd[axis];
    if (trigger != null) {
      pad.analogTriggers = true;
      _padChange(pad, trigger, event.value, axis: false);
      return;
    }
    final index = _axisStd[axis];
    if (index == null) return;
    var value = event.value;
    if (_wireFlippedAxes.contains(axis)) value = -value;
    if (value.abs() < _stickDeadzone) value = 0;
    _padChange(pad, index, value, axis: true);
  }

  /// Applies the server's grant: the zero-based wire slots this client may
  /// drive, in the order pads take them. Pads take the granted slots in the
  /// order they first acted, as the web client maps its pads onto the list; a
  /// pad whose slot moved is let go of the old one and announced on the new
  /// one, still holding what it held.
  void setSlots(List<int> slots) {
    if (listEquals(slots, _slots)) return;
    _slots = List<int>.unmodifiable(slots);
    diag('slots granted: $_slots');
    final held = <_PadLane, List<(int, double, bool)>>{};
    final pads = _pads.values.toList();
    for (var i = 0; i < pads.length; i++) {
      final pad = pads[i];
      final old = pad.slot;
      if (old == null || (i < _slots.length && _slots[i] == old)) continue;
      held[pad] = pad.held;
      _retire(pad);
    }
    _assignSlots(held);
  }

  /// The roster sweep: a pad the plugin no longer lists is gone (battery,
  /// range, unplug), so its held controls are released, its slot is handed
  /// back, and any waiting pad takes it. A roster that cannot be read keeps
  /// the lanes as they are.
  Future<void> sweepPads() async {
    if (_sweeping || !_armed) return;
    _sweeping = true;
    try {
      final present = (await _listPadIds()).toSet();
      for (final pad in _pads.values.toList()) {
        if (present.contains(pad.deviceId)) continue;
        diag('pad gone: ${pad.deviceId}');
        _retire(pad);
        _pads.remove(pad.deviceId);
      }
      _assignSlots();
      _onPadsPresent?.call(_pads.length);
    } catch (_) {
      // Unknown presence: keep what is holding a slot.
    } finally {
      _sweeping = false;
    }
  }

  /// Returns every control to rest without retiring any pad, so an overlay
  /// that takes the controllers cannot leave a button held in a game.
  void releasePads() {
    for (final pad in _pads.values) {
      if (pad.slot == null) continue;
      for (final (control, axis) in pad.sent.toList()) {
        _padChange(pad, control, 0, axis: axis);
      }
    }
  }

  void _padChange(_PadLane pad, int control, double value,
      {required bool axis}) {
    if (pad.lastSent(control, axis: axis) == value) return;
    // Kept while the pad waits too, so the slot it gets starts from what the
    // player is holding.
    pad.mark(control, value, axis: axis);
    final slot = pad.slot;
    if (slot == null) return;
    _send(_padLine(slot, control, value, axis: axis));
    _padHeartbeatArm();
  }

  static String _padLine(int slot, int control, double value,
          {required bool axis}) =>
      axis
          ? gamepadAxis(slot, control, value)
          : gamepadButton(slot, control, value);

  /// The pads holding a granted slot and a control away from rest.
  Iterable<_PadLane> get _beating =>
      _pads.values.where((pad) => pad.slot != null && pad.offRest);

  void _padHeartbeatArm() {
    if (_padBeat != null || _beating.isEmpty) return;
    _padBeat = Timer.periodic(_beat, (_) {
      final beating = _beating.toList();
      if (beating.isEmpty) {
        _padBeat?.cancel();
        _padBeat = null;
        return;
      }
      for (final pad in beating) {
        _send(gamepadHeartbeat(pad.slot!));
      }
    });
  }

  /// Claims a lane for a pad that first acted. Adoption order is the order
  /// pads take the granted slots in.
  _PadLane? _adopt(String id) {
    final known = _pads[id];
    if (known != null) return known;
    if (_pads.length >= _maxPads) return null;
    final pad = _pads[id] = _PadLane(id);
    _assignSlots();
    _onPadsPresent?.call(_pads.length);
    return pad;
  }

  /// Hands each waiting pad a free granted slot, first: a pad holding a slot
  /// the grant no longer names is retired. A pad that waited presses what it
  /// holds now; one in [moved] presses what it held on its old slot.
  void _assignSlots([Map<_PadLane, List<(int, double, bool)>> moved = const {}]) {
    for (final pad in _pads.values) {
      final slot = pad.slot;
      if (slot != null && !_slots.contains(slot)) _retire(pad);
    }
    final taken = {for (final pad in _pads.values) ?pad.slot};
    for (final pad in _pads.values) {
      if (pad.slot != null) continue;
      final free = _slots.where((slot) => !taken.contains(slot));
      if (free.isEmpty) break;
      final slot = pad.slot = free.first;
      taken.add(slot);
      _announce(pad, slot, held: moved[pad] ?? pad.held);
    }
  }

  /// Announces [pad] on [slot] and presses what it holds there.
  void _announce(_PadLane pad, int slot,
      {List<(int, double, bool)> held = const []}) {
    diag('pad ${pad.deviceId} -> slot $slot');
    _send(gamepadConnect(slot, pad.deviceId, _wireAxes, _wireButtons));
    for (final (control, value, axis) in held) {
      _send(_padLine(slot, control, value, axis: axis));
      pad.mark(control, value, axis: axis);
    }
    _padHeartbeatArm();
  }

  /// Releases everything [pad] holds on its slot, retires the slot, and
  /// leaves the pad waiting for another.
  void _retire(_PadLane pad) {
    final slot = pad.slot;
    if (slot != null) {
      for (final (control, axis) in pad.sent) {
        _send(_padLine(slot, control, 0, axis: axis));
      }
      _send(gamepadRelease(slot));
    }
    pad.clear();
    pad.slot = null;
  }
}
