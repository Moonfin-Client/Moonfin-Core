/// X11 keysyms for the native Selkies stream's input wire.
///
/// Selkies' data channel carries `kd,<keysym>` / `ku,<keysym>` lines with X11
/// keysyms (`a` = 0x61, Return = 0xff0d, F1 = 0xffbe, ...). The tables below
/// give the keysym each Flutter physical key sends; a key they lack is dropped
/// at the wire, as the web client drops what its table lacks.
///
/// Values are generated, not transcribed by hand: the X11 side from Selkies'
/// own web client (`web/selkies-web-core/lib/input.ts`, `KeyTable`),
/// cross-checked against freedesktop's `X11/keysymdef.h`. The numpad's
/// NumLock-dependent keys replicate the client's
/// `NumpadTranslations_{NumLock}On/Off` already applied: the web client sends
/// a numpad key's `KP_*` keysym as its main-keyboard equivalent for the
/// NumLock state at the time, so these tables hold what it ends up sending.
library;

import 'package:flutter/services.dart';

/// The keysym of every key whose keysym does not depend on NumLock.
final Map<PhysicalKeyboardKey, int> _keysyms = <PhysicalKeyboardKey, int>{
  PhysicalKeyboardKey.numpadEnter: 0xFF0D, // XK_Return
  PhysicalKeyboardKey.f12: 0xFFC9, // XK_F12
  PhysicalKeyboardKey.f11: 0xFFC8, // XK_F11
  PhysicalKeyboardKey.f10: 0xFFC7, // XK_F10
  PhysicalKeyboardKey.f9: 0xFFC6, // XK_F9
  PhysicalKeyboardKey.f8: 0xFFC5, // XK_F8
  PhysicalKeyboardKey.f7: 0xFFC4, // XK_F7
  PhysicalKeyboardKey.f6: 0xFFC3, // XK_F6
  PhysicalKeyboardKey.f5: 0xFFC2, // XK_F5
  PhysicalKeyboardKey.f4: 0xFFC1, // XK_F4
  PhysicalKeyboardKey.f3: 0xFFC0, // XK_F3
  PhysicalKeyboardKey.f2: 0xFFBF, // XK_F2
  PhysicalKeyboardKey.f1: 0xFFBE, // XK_F1
  PhysicalKeyboardKey.insert: 0xFF63, // XK_Insert
  PhysicalKeyboardKey.end: 0xFF57, // XK_End
  PhysicalKeyboardKey.home: 0xFF50, // XK_Home
  PhysicalKeyboardKey.metaRight: 0xFFEC, // XK_Super_R
  PhysicalKeyboardKey.metaLeft: 0xFFEB, // XK_Super_L
  PhysicalKeyboardKey.scrollLock: 0xFF14, // XK_Scroll_Lock
  PhysicalKeyboardKey.capsLock: 0xFFE5, // XK_Caps_Lock
  PhysicalKeyboardKey.controlRight: 0xFFE4, // XK_Control_R
  PhysicalKeyboardKey.controlLeft: 0xFFE3, // XK_Control_L
  PhysicalKeyboardKey.escape: 0xFF1B, // XK_Escape
  PhysicalKeyboardKey.pageDown: 0xFF56, // XK_Next
  PhysicalKeyboardKey.pageUp: 0xFF55, // XK_Prior
  PhysicalKeyboardKey.slash: 0x002F, // XK_slash
  PhysicalKeyboardKey.quote: 0x0027, // XK_apostrophe
  PhysicalKeyboardKey.semicolon: 0x003B, // XK_semicolon
  PhysicalKeyboardKey.backslash: 0x005C, // XK_backslash
  PhysicalKeyboardKey.bracketRight: 0x005D, // XK_bracketright
  PhysicalKeyboardKey.bracketLeft: 0x005B, // XK_bracketleft
  PhysicalKeyboardKey.equal: 0x003D, // XK_equal
  PhysicalKeyboardKey.minus: 0x002D, // XK_minus
  PhysicalKeyboardKey.backquote: 0x0060, // XK_grave
  PhysicalKeyboardKey.backspace: 0xFF08, // XK_BackSpace
  PhysicalKeyboardKey.delete: 0xFFFF, // XK_Delete
  PhysicalKeyboardKey.enter: 0xFF0D, // XK_Return
  PhysicalKeyboardKey.space: 0x0020, // XK_space
  PhysicalKeyboardKey.tab: 0xFF09, // XK_Tab
  PhysicalKeyboardKey.shiftRight: 0xFFE2, // XK_Shift_R
  PhysicalKeyboardKey.shiftLeft: 0xFFE1, // XK_Shift_L
  PhysicalKeyboardKey.altRight: 0xFFEA, // XK_Alt_R
  PhysicalKeyboardKey.altLeft: 0xFFE9, // XK_Alt_L
  PhysicalKeyboardKey.period: 0x002E, // XK_period
  PhysicalKeyboardKey.comma: 0x002C, // XK_comma
  PhysicalKeyboardKey.keyZ: 0x007A, // XK_z
  PhysicalKeyboardKey.keyY: 0x0079, // XK_y
  PhysicalKeyboardKey.keyX: 0x0078, // XK_x
  PhysicalKeyboardKey.keyW: 0x0077, // XK_w
  PhysicalKeyboardKey.keyV: 0x0076, // XK_v
  PhysicalKeyboardKey.keyU: 0x0075, // XK_u
  PhysicalKeyboardKey.keyT: 0x0074, // XK_t
  PhysicalKeyboardKey.keyS: 0x0073, // XK_s
  PhysicalKeyboardKey.keyR: 0x0072, // XK_r
  PhysicalKeyboardKey.keyQ: 0x0071, // XK_q
  PhysicalKeyboardKey.keyP: 0x0070, // XK_p
  PhysicalKeyboardKey.keyO: 0x006F, // XK_o
  PhysicalKeyboardKey.keyN: 0x006E, // XK_n
  PhysicalKeyboardKey.keyM: 0x006D, // XK_m
  PhysicalKeyboardKey.keyL: 0x006C, // XK_l
  PhysicalKeyboardKey.keyK: 0x006B, // XK_k
  PhysicalKeyboardKey.keyJ: 0x006A, // XK_j
  PhysicalKeyboardKey.keyI: 0x0069, // XK_i
  PhysicalKeyboardKey.keyH: 0x0068, // XK_h
  PhysicalKeyboardKey.keyG: 0x0067, // XK_g
  PhysicalKeyboardKey.keyF: 0x0066, // XK_f
  PhysicalKeyboardKey.keyE: 0x0065, // XK_e
  PhysicalKeyboardKey.keyD: 0x0064, // XK_d
  PhysicalKeyboardKey.keyC: 0x0063, // XK_c
  PhysicalKeyboardKey.keyB: 0x0062, // XK_b
  PhysicalKeyboardKey.keyA: 0x0061, // XK_a
  PhysicalKeyboardKey.arrowRight: 0xFF53, // XK_Right
  PhysicalKeyboardKey.arrowLeft: 0xFF51, // XK_Left
  PhysicalKeyboardKey.arrowDown: 0xFF54, // XK_Down
  PhysicalKeyboardKey.arrowUp: 0xFF52, // XK_Up
  PhysicalKeyboardKey.digit9: 0x0039, // XK_9
  PhysicalKeyboardKey.digit8: 0x0038, // XK_8
  PhysicalKeyboardKey.digit7: 0x0037, // XK_7
  PhysicalKeyboardKey.digit6: 0x0036, // XK_6
  PhysicalKeyboardKey.digit5: 0x0035, // XK_5
  PhysicalKeyboardKey.digit4: 0x0034, // XK_4
  PhysicalKeyboardKey.digit3: 0x0033, // XK_3
  PhysicalKeyboardKey.digit2: 0x0032, // XK_2
  PhysicalKeyboardKey.digit1: 0x0031, // XK_1
  PhysicalKeyboardKey.digit0: 0x0030, // XK_0
};

/// The numpad keys with NumLock on: they type like the main row.
final Map<PhysicalKeyboardKey, int> _numpadNumLockOn = <PhysicalKeyboardKey, int>{
  PhysicalKeyboardKey.numpadComma: 0x002C, // XK_comma
  PhysicalKeyboardKey.numpadDecimal: 0x002E, // XK_period
  PhysicalKeyboardKey.numpadAdd: 0x002B,
  PhysicalKeyboardKey.numpadSubtract: 0x002D, // XK_minus
  PhysicalKeyboardKey.numpadMultiply: 0x002A,
  PhysicalKeyboardKey.numpadDivide: 0x002F, // XK_slash
  PhysicalKeyboardKey.numpad9: 0x0039, // XK_9
  PhysicalKeyboardKey.numpad8: 0x0038, // XK_8
  PhysicalKeyboardKey.numpad7: 0x0037, // XK_7
  PhysicalKeyboardKey.numpad6: 0x0036, // XK_6
  PhysicalKeyboardKey.numpad5: 0x0035, // XK_5
  PhysicalKeyboardKey.numpad4: 0x0034, // XK_4
  PhysicalKeyboardKey.numpad3: 0x0033, // XK_3
  PhysicalKeyboardKey.numpad2: 0x0032, // XK_2
  PhysicalKeyboardKey.numpad1: 0x0031, // XK_1
  PhysicalKeyboardKey.numpad0: 0x0030, // XK_0
};

/// The same keys with NumLock off: 7-8-9 = Home/Up/PgUp, 4-5-6 =
/// Left/Clear/Right, 1-2-3 = End/Down/PgDn; the rest keep their keypad
/// keysyms.
final Map<PhysicalKeyboardKey, int> _numpadNumLockOff = <PhysicalKeyboardKey, int>{
  PhysicalKeyboardKey.numpadComma: 0xFFAC, // XK_KP_Separator
  PhysicalKeyboardKey.numpadDecimal: 0xFFAE, // XK_KP_Decimal
  PhysicalKeyboardKey.numpadAdd: 0xFFAB, // XK_KP_Add
  PhysicalKeyboardKey.numpadSubtract: 0xFFAD, // XK_KP_Subtract
  PhysicalKeyboardKey.numpadMultiply: 0xFFAA, // XK_KP_Multiply
  PhysicalKeyboardKey.numpadDivide: 0xFFAF, // XK_KP_Divide
  PhysicalKeyboardKey.numpad9: 0xFF55, // XK_Prior
  PhysicalKeyboardKey.numpad8: 0xFF52, // XK_Up
  PhysicalKeyboardKey.numpad7: 0xFF50, // XK_Home
  PhysicalKeyboardKey.numpad6: 0xFF53, // XK_Right
  PhysicalKeyboardKey.numpad5: 0xFF0B,
  PhysicalKeyboardKey.numpad4: 0xFF51, // XK_Left
  PhysicalKeyboardKey.numpad3: 0xFF56, // XK_Next
  PhysicalKeyboardKey.numpad2: 0xFF54, // XK_Down
  PhysicalKeyboardKey.numpad1: 0xFF57, // XK_End
  PhysicalKeyboardKey.numpad0: 0xFFB0, // XK_KP_0
};

/// The keysym [key] sends for the given NumLock state, or null where the wire
/// has no lane for it (media keys, layout-exotic rows).
int? wireKeysym(PhysicalKeyboardKey key, {required bool numLockOn}) =>
    (numLockOn ? _numpadNumLockOn : _numpadNumLockOff)[key] ?? _keysyms[key];
