/// The input lane: the stick's keyboard onto the Selkies wire.
///
/// The web client's input is one object per page (`web/selkies-web-core/lib/
/// input.ts`); this is its native twin for the data channel the server opens
/// without a label. Keyboard rides `kd`/`ku`/`kh`, with key heartbeats every
/// 100 ms while anything is held, as the web client sends them. The numpad
/// state follows the keyboard's numlock as [HardwareKeyboard] reports it, the
/// same source the web client reads.
library;

import 'dart:async';

import 'package:flutter/services.dart';

import 'keysyms.dart';
import 'native_stream_diag.dart';
import 'selkies_wire.dart';

/// Ctrl and Alt held: with Escape, the chord that leaves a stream. Plain Escape goes to the game, which may well use it.
bool streamMenuChordHeld() =>
    HardwareKeyboard.instance.isControlPressed &&
    HardwareKeyboard.instance.isAltPressed;

/// Drives the Selkies input wire from the stick's keyboard.
///
/// Give it one sink that takes wire lines (the input data channel's writer).
/// [start] arms the keyboard listener; [dispose] releases everything the
/// server believes is still held, so a torn-down session leaves the game's
/// keys up.
class NativeStreamInput {
  NativeStreamInput(
    this._send, {
    bool Function()? numLock,
    bool Function()? menuChordHeld,
  })  : _numLockOn = numLock ?? _numLockOnDefault,
        _menuChordHeld = menuChordHeld ?? streamMenuChordHeld;

  /// The numpad state as [HardwareKeyboard] reports it, the same source the
  /// web client reads from the browser.
  static bool _numLockOnDefault() =>
      HardwareKeyboard.instance.lockModesEnabled.contains(KeyboardLockMode.numLock);

  /// One wire line for the input data channel.
  final void Function(String line) _send;

  final bool Function() _numLockOn;
  final bool Function() _menuChordHeld;

  late final KeyEventCallback _keyHandler = _onKey;

  static const Duration _beat = Duration(milliseconds: 100);

  /// Held keys in press order, keyed by identity so a second down on the
  /// same key is not re-sent.
  final Map<PhysicalKeyboardKey, int> _held = {};
  Timer? _keyBeat;

  bool _armed = false;

  /// Arms the keyboard listener. Idempotent.
  void start() {
    if (_armed) return;
    _armed = true;
    diag('input: start');
    HardwareKeyboard.instance.addHandler(_keyHandler);
  }

  /// Cancels everything and releases what the server believes is held.
  Future<void> dispose() async {
    _armed = false;
    HardwareKeyboard.instance.removeHandler(_keyHandler);
    _keyBeat?.cancel();
    _keyBeat = null;
    for (final keysym in _held.values.toSet()) {
      _send(keyUp(keysym));
    }
    _held.clear();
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
    // chord for leaving, which the game never sees. An Escape the game already
    // holds is still released to it, whatever is held by then.
    if (event.physicalKey == PhysicalKeyboardKey.escape &&
        !_held.containsKey(PhysicalKeyboardKey.escape) &&
        _menuChordHeld()) {
      return false;
    }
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
}
