/// Data-channel wire codec for the native Selkies stream.
///
/// The peer's input rides a WebRTC data channel the server opens (the
/// unlabeled one; a second channel labeled `pointer` carries motion).
/// Messages are UTF-8 text: `kd,<keysym>` / `ku,<keysym>` for keyboard,
/// `js,<kind>,...` for gamepads, `kh,<keysym>,...` heartbeats for held keys,
/// `SETTINGS,{json}` for client hints. Shapes mirror the Selkies web client
/// (`web/selkies-web-core/lib/input.ts`), which is what the server tunes to;
/// values are plain decimal, as JavaScript's `String(number)` prints them.
library;

import 'dart:convert';

import 'keysyms.dart';

/// A key press: `kd,97` for `a`.
String keyDown(int keysym) => 'kd,$keysym';

/// A key release: `ku,97`.
String keyUp(int keysym) => 'ku,$keysym';

/// Held-key heartbeat (`kh,<keysym>,<keysym>,...`), sent on a ~100 ms cadence
/// while anything is held; the list is the held keysyms in press order.
String keyHeartbeat(List<int> heldKeysyms) =>
    'kh,${heldKeysyms.map((k) => k.toString()).join(',')}';

/// A gamepad connects to slot [index]:
/// `js,c,<index>,<base64 id>,<n axes>,<n buttons>`.
String gamepadConnect(int index, String deviceId, int axes, int buttons) =>
    'js,c,$index,${encodeDeviceId(deviceId)},$axes,$buttons';

/// A gamepad leaves its slot: `js,d,<index>`.
String gamepadRelease(int index) => 'js,d,$index';

/// A button change: `js,b,<index>,<button>,<value 0-1>`.
String gamepadButton(int index, int button, double value) =>
    'js,b,$index,$button,${_num(value)}';

/// An axis change: `js,a,<index>,<axis>,<value -1 to 1>`, the browser's own
/// numbers for the standard layout, so a stick's Y axes carry -1 up, 1 down.
String gamepadAxis(int index, int axis, double value) =>
    'js,a,$index,$axis,${_num(value)}';

/// Per-slot held-pad heartbeat: `js,h,<index>`.
String gamepadHeartbeat(int index) => 'js,h,$index';

/// The pad id the connect line carries, encoded like the web client's
/// `btoa`: code points above U+00FF become `?`, then the result base64 of
/// the latin-1 bytes.
String encodeDeviceId(String id) {
  final bytes = <int>[];
  for (final rune in id.runes) {
    bytes.add(rune > 0xFF ? 0x3F : rune);
  }
  return base64.encode(bytes);
}

/// Translates [keyCode] to its wire keysym for the given numlock state,
/// applying the numpad rewrite the web client does at send time. Null where
/// the table has no lane.
int? wireKeysym(int keyCode, {required bool numLockOn}) {
  final keysym = keysymForKeyCode(keyCode, numLockOn: numLockOn);
  return keysym == null ? null : translateNumpad(keysym, numLockOn: numLockOn);
}

/// Prints [value] as the web client prints it: integral values without a
/// fractional part (`-1`, `0.5`), never `1.0`.
String _num(double value) {
  if (value == value.truncateToDouble() && value.isFinite) {
    return value.toInt().toString();
  }
  return value.toString();
}
