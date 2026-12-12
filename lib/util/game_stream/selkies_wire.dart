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

/// A key press: `kd,97` for `a`.
String keyDown(int keysym) => 'kd,$keysym';

/// A key release: `ku,97`.
String keyUp(int keysym) => 'ku,$keysym';

/// Held-key heartbeat (`kh,<keysym>,<keysym>,...`), sent on a ~100 ms cadence
/// while anything is held; the list is the held keysyms in press order.
String keyHeartbeat(List<int> heldKeysyms) =>
    'kh,${heldKeysyms.map((k) => k.toString()).join(',')}';
