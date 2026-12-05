/// X11 keysym translation for the native Selkies stream's input wire.
///
/// Selkies' data channel carries `kd,<keysym>` / `ku,<keysym>` lines with X11
/// keysyms (`a` = 0x61, Return = 0xff0d, F1 = 0xffbe, ...). The table below
/// converts Android `KeyEvent.KEYCODE_*` values into that space.
///
/// Values are generated, not transcribed by hand: the Android side from
/// AOSP's `KeyEvent.java`, the X11 side from Selkies' own web client
/// (`web/selkies-web-core/lib/input.ts`, `KeyTable`), cross-checked against
/// freedesktop's `X11/keysymdef.h`. The numpad state tables replicate the
/// client's `NumpadTranslations_{NumLock}On/Off`: numpad rows land on the
/// `KP_*` keysyms, which are rewritten to main-keyboard equivalents at send
/// time, per the numlock state then held.
library;

const Map<int, int> androidKeyCodeToKeysym = <int, int>{
  0x001D: 0x0061, // KEYCODE_A -> XK_a
  0x001E: 0x0062, // KEYCODE_B -> XK_b
  0x001F: 0x0063, // KEYCODE_C -> XK_c
  0x0020: 0x0064, // KEYCODE_D -> XK_d
  0x0021: 0x0065, // KEYCODE_E -> XK_e
  0x0022: 0x0066, // KEYCODE_F -> XK_f
  0x0023: 0x0067, // KEYCODE_G -> XK_g
  0x0024: 0x0068, // KEYCODE_H -> XK_h
  0x0025: 0x0069, // KEYCODE_I -> XK_i
  0x0026: 0x006A, // KEYCODE_J -> XK_j
  0x0027: 0x006B, // KEYCODE_K -> XK_k
  0x0028: 0x006C, // KEYCODE_L -> XK_l
  0x0029: 0x006D, // KEYCODE_M -> XK_m
  0x002A: 0x006E, // KEYCODE_N -> XK_n
  0x002B: 0x006F, // KEYCODE_O -> XK_o
  0x002C: 0x0070, // KEYCODE_P -> XK_p
  0x002D: 0x0071, // KEYCODE_Q -> XK_q
  0x002E: 0x0072, // KEYCODE_R -> XK_r
  0x002F: 0x0073, // KEYCODE_S -> XK_s
  0x0030: 0x0074, // KEYCODE_T -> XK_t
  0x0031: 0x0075, // KEYCODE_U -> XK_u
  0x0032: 0x0076, // KEYCODE_V -> XK_v
  0x0033: 0x0077, // KEYCODE_W -> XK_w
  0x0034: 0x0078, // KEYCODE_X -> XK_x
  0x0035: 0x0079, // KEYCODE_Y -> XK_y
  0x0036: 0x007A, // KEYCODE_Z -> XK_z
  0x0007: 0x0030, // KEYCODE_0 -> XK_0
  0x0008: 0x0031, // KEYCODE_1 -> XK_1
  0x0009: 0x0032, // KEYCODE_2 -> XK_2
  0x000A: 0x0033, // KEYCODE_3 -> XK_3
  0x000B: 0x0034, // KEYCODE_4 -> XK_4
  0x000C: 0x0035, // KEYCODE_5 -> XK_5
  0x000D: 0x0036, // KEYCODE_6 -> XK_6
  0x000E: 0x0037, // KEYCODE_7 -> XK_7
  0x000F: 0x0038, // KEYCODE_8 -> XK_8
  0x0010: 0x0039, // KEYCODE_9 -> XK_9
  0x003E: 0x0020, // KEYCODE_SPACE -> XK_space
  0x0042: 0xFF0D, // KEYCODE_ENTER -> XK_Return
  0x003D: 0xFF09, // KEYCODE_TAB -> XK_Tab
  0x006F: 0xFF1B, // KEYCODE_ESCAPE -> XK_Escape
  0x0043: 0xFF08, // KEYCODE_DEL -> XK_BackSpace
  0x0070: 0xFFFF, // KEYCODE_FORWARD_DEL -> XK_Delete
  0x007A: 0xFF50, // KEYCODE_MOVE_HOME -> XK_Home
  0x007B: 0xFF57, // KEYCODE_MOVE_END -> XK_End
  0x005C: 0xFF55, // KEYCODE_PAGE_UP -> XK_Prior
  0x005D: 0xFF56, // KEYCODE_PAGE_DOWN -> XK_Next
  0x0013: 0xFF52, // KEYCODE_DPAD_UP -> XK_Up
  0x0014: 0xFF54, // KEYCODE_DPAD_DOWN -> XK_Down
  0x0015: 0xFF51, // KEYCODE_DPAD_LEFT -> XK_Left
  0x0016: 0xFF53, // KEYCODE_DPAD_RIGHT -> XK_Right
  0x003B: 0xFFE1, // KEYCODE_SHIFT_LEFT -> XK_Shift_L
  0x003C: 0xFFE2, // KEYCODE_SHIFT_RIGHT -> XK_Shift_R
  0x0071: 0xFFE3, // KEYCODE_CTRL_LEFT -> XK_Control_L
  0x0072: 0xFFE4, // KEYCODE_CTRL_RIGHT -> XK_Control_R
  0x0075: 0xFFEB, // KEYCODE_META_LEFT -> XK_Super_L
  0x0076: 0xFFEC, // KEYCODE_META_RIGHT -> XK_Super_R
  0x0039: 0xFFE9, // KEYCODE_ALT_LEFT -> XK_Alt_L
  0x003A: 0xFFEA, // KEYCODE_ALT_RIGHT -> XK_Alt_R
  0x0045: 0x002D, // KEYCODE_MINUS -> XK_minus
  0x0046: 0x003D, // KEYCODE_EQUALS -> XK_equal
  0x0047: 0x005B, // KEYCODE_LEFT_BRACKET -> XK_bracketleft
  0x0048: 0x005D, // KEYCODE_RIGHT_BRACKET -> XK_bracketright
  0x0049: 0x005C, // KEYCODE_BACKSLASH -> XK_backslash
  0x004A: 0x003B, // KEYCODE_SEMICOLON -> XK_semicolon
  0x004B: 0x0027, // KEYCODE_APOSTROPHE -> XK_apostrophe
  0x0044: 0x0060, // KEYCODE_GRAVE -> XK_grave
  0x0037: 0x002C, // KEYCODE_COMMA -> XK_comma
  0x0038: 0x002E, // KEYCODE_PERIOD -> XK_period
  0x004C: 0x002F, // KEYCODE_SLASH -> XK_slash
  0x004E: 0xFF7F, // KEYCODE_NUM -> XK_Num_Lock
  0x0073: 0xFFE5, // KEYCODE_CAPS_LOCK -> XK_Caps_Lock
  0x0074: 0xFF14, // KEYCODE_SCROLL_LOCK -> XK_Scroll_Lock
  0x0052: 0xFF67, // KEYCODE_MENU -> XK_Menu
  0x007C: 0xFF63, // KEYCODE_INSERT -> XK_Insert
  0x0083: 0xFFBE, // KEYCODE_F1 -> XK_F1
  0x0084: 0xFFBF, // KEYCODE_F2 -> XK_F2
  0x0085: 0xFFC0, // KEYCODE_F3 -> XK_F3
  0x0086: 0xFFC1, // KEYCODE_F4 -> XK_F4
  0x0087: 0xFFC2, // KEYCODE_F5 -> XK_F5
  0x0088: 0xFFC3, // KEYCODE_F6 -> XK_F6
  0x0089: 0xFFC4, // KEYCODE_F7 -> XK_F7
  0x008A: 0xFFC5, // KEYCODE_F8 -> XK_F8
  0x008B: 0xFFC6, // KEYCODE_F9 -> XK_F9
  0x008C: 0xFFC7, // KEYCODE_F10 -> XK_F10
  0x008D: 0xFFC8, // KEYCODE_F11 -> XK_F11
  0x008E: 0xFFC9, // KEYCODE_F12 -> XK_F12
  0x0090: 0xFFB0, // KEYCODE_NUMPAD_0 -> XK_KP_0
  0x00A0: 0xFF8D, // KEYCODE_NUMPAD_ENTER -> XK_KP_Enter
  0x009D: 0xFFAB, // KEYCODE_NUMPAD_ADD -> XK_KP_Add
  0x009C: 0xFFAD, // KEYCODE_NUMPAD_SUBTRACT -> XK_KP_Subtract
  0x009B: 0xFFAA, // KEYCODE_NUMPAD_MULTIPLY -> XK_KP_Multiply
  0x009A: 0xFFAF, // KEYCODE_NUMPAD_DIVIDE -> XK_KP_Divide
  0x009E: 0xFFAE, // KEYCODE_NUMPAD_DOT -> XK_KP_Decimal
  0x009F: 0xFFAC, // KEYCODE_NUMPAD_COMMA -> XK_KP_Separator
};

/// The nine numpad keys (1-9) type like the main row with NumLock on: the
/// `KP_1`-`KP_9` keysyms, which [`numpadTranslationNumLockOn`] rewrites to
/// digits at send time.
const Map<int, int> numpadKeysNumLockOn = <int, int>{
  0x0091: 0xFFB1, // KEYCODE_NUMPAD_1
  0x0092: 0xFFB2, // KEYCODE_NUMPAD_2
  0x0093: 0xFFB3, // KEYCODE_NUMPAD_3
  0x0094: 0xFFB4, // KEYCODE_NUMPAD_4
  0x0095: 0xFFB5, // KEYCODE_NUMPAD_5
  0x0096: 0xFFB6, // KEYCODE_NUMPAD_6
  0x0097: 0xFFB7, // KEYCODE_NUMPAD_7
  0x0098: 0xFFB8, // KEYCODE_NUMPAD_8
  0x0099: 0xFFB9, // KEYCODE_NUMPAD_9
};

/// The same nine keys form the cursor and editing cluster with NumLock off:
/// 7-8-9 = Home/Up/PgUp, 4-5-6 = Left/Clear/Right, 1-2-3 = End/Down/PgDn
/// (the `KP_Home`-family keysyms, which [`numpadTranslationNumLockOff`]
/// rewrites at send time).
const Map<int, int> numpadKeysNumLockOff = <int, int>{
  0x0097: 0xFF95, // KEYCODE_NUMPAD_7 -> XK_KP_Home
  0x0098: 0xFF97, // KEYCODE_NUMPAD_8 -> XK_KP_Up
  0x0099: 0xFF9A, // KEYCODE_NUMPAD_9 -> XK_KP_Prior
  0x0094: 0xFF96, // KEYCODE_NUMPAD_4 -> XK_KP_Left
  0x0095: 0xFF9D, // KEYCODE_NUMPAD_5 -> XK_KP_Begin
  0x0096: 0xFF98, // KEYCODE_NUMPAD_6 -> XK_KP_Right
  0x0091: 0xFF9C, // KEYCODE_NUMPAD_1 -> XK_KP_End
  0x0092: 0xFF99, // KEYCODE_NUMPAD_2 -> XK_KP_Down
  0x0093: 0xFF9B, // KEYCODE_NUMPAD_3 -> XK_KP_Next
};

/// Numpad keysyms sent as their main-keyboard equivalents, the NumLock-on set
/// (the keypad types like the main row).
const Map<int, int> numpadTranslationNumLockOn = <int, int>{
  0xFF80: 0x0020,
  0xFF8D: 0xFF0D,
  0xFFAA: 0x002A,
  0xFFAB: 0x002B,
  0xFFAC: 0x002C,
  0xFFAD: 0x002D,
  0xFFAE: 0x002E,
  0xFFAF: 0x002F,
  0xFFB0: 0x0030,
  0xFFB1: 0x0031,
  0xFFB2: 0x0032,
  0xFFB3: 0x0033,
  0xFFB4: 0x0034,
  0xFFB5: 0x0035,
  0xFFB6: 0x0036,
  0xFFB7: 0x0037,
  0xFFB8: 0x0038,
  0xFFB9: 0x0039,
  0xFFBD: 0x003D,
};

/// Numpad keysyms sent as their main-keyboard equivalents, the NumLock-off
/// set (the keypad is the cursor and editing cluster).
const Map<int, int> numpadTranslationNumLockOff = <int, int>{
  0xFF8D: 0xFF0D,
  0xFF95: 0xFF50,
  0xFF96: 0xFF51,
  0xFF97: 0xFF52,
  0xFF98: 0xFF53,
  0xFF99: 0xFF54,
  0xFF9A: 0xFF55,
  0xFF9B: 0xFF56,
  0xFF9C: 0xFF57,
  0xFF9D: 0xFF0B,
  0xFF9E: 0xFF63,
  0xFF9F: 0xFFFF,
};

/// The keysym [keyCode] types as for the given numlock state, or null where
/// this table has no lane for it (media keys, navigation clusters,
/// layout-exotic rows). The state picks which keysym the numpad's 1-9 keys
/// generate.
int? keysymForKeyCode(int keyCode, {required bool numLockOn}) {
  final numpad = numLockOn ? numpadKeysNumLockOn : numpadKeysNumLockOff;
  return numpad[keyCode] ?? androidKeyCodeToKeysym[keyCode];
}

/// Rewrites a numpad keysym to what the wire carries for the given numlock
/// state, mirroring the Selkies web client; non-numpad keysyms pass through.
int translateNumpad(int keysym, {required bool numLockOn}) =>
    (numLockOn ? numpadTranslationNumLockOn : numpadTranslationNumLockOff)[
        keysym] ??
    keysym;
