/// AOSP keycodes bridged to Flutter's physical key identities.
///
/// Generated (not transcribed): the Flutter names from the SDK's
/// `keyboard_key.g.dart`, the integers from AOSP's `KeyEvent.java`,
/// matched by name (camelCase to UPPER_SNAKE, with the letter and
/// digit families spelled out). Only keys with a wire keysym are
/// carried; anything else the stick can type that the table lacks is
/// dropped at the wire, like the web client drops what its table lacks.
library;

import "package:flutter/services.dart";

/// The AOSP keycode of each Flutter physical key the wire understands,
/// for [PhysicalKeyboardKey] lookup on the way to the keysym table.
final Map<PhysicalKeyboardKey, int> aospKeyCodeByKey = <PhysicalKeyboardKey, int>{
  PhysicalKeyboardKey.numpadEnter: 0x00a0, // 160
  PhysicalKeyboardKey.numpadComma: 0x009f, // 159
  PhysicalKeyboardKey.numpadDecimal: 0x009e, // 158
  PhysicalKeyboardKey.numpadAdd: 0x009d, // 157
  PhysicalKeyboardKey.numpadSubtract: 0x009c, // 156
  PhysicalKeyboardKey.numpadMultiply: 0x009b, // 155
  PhysicalKeyboardKey.numpadDivide: 0x009a, // 154
  PhysicalKeyboardKey.numpad9: 0x0099, // 153
  PhysicalKeyboardKey.numpad8: 0x0098, // 152
  PhysicalKeyboardKey.numpad7: 0x0097, // 151
  PhysicalKeyboardKey.numpad6: 0x0096, // 150
  PhysicalKeyboardKey.numpad5: 0x0095, // 149
  PhysicalKeyboardKey.numpad4: 0x0094, // 148
  PhysicalKeyboardKey.numpad3: 0x0093, // 147
  PhysicalKeyboardKey.numpad2: 0x0092, // 146
  PhysicalKeyboardKey.numpad1: 0x0091, // 145
  PhysicalKeyboardKey.numpad0: 0x0090, // 144
  PhysicalKeyboardKey.f12: 0x008e, // 142
  PhysicalKeyboardKey.f11: 0x008d, // 141
  PhysicalKeyboardKey.f10: 0x008c, // 140
  PhysicalKeyboardKey.f9: 0x008b, // 139
  PhysicalKeyboardKey.f8: 0x008a, // 138
  PhysicalKeyboardKey.f7: 0x0089, // 137
  PhysicalKeyboardKey.f6: 0x0088, // 136
  PhysicalKeyboardKey.f5: 0x0087, // 135
  PhysicalKeyboardKey.f4: 0x0086, // 134
  PhysicalKeyboardKey.f3: 0x0085, // 133
  PhysicalKeyboardKey.f2: 0x0084, // 132
  PhysicalKeyboardKey.f1: 0x0083, // 131
  PhysicalKeyboardKey.insert: 0x007c, // 124
  PhysicalKeyboardKey.end: 0x007b, // 123
  PhysicalKeyboardKey.home: 0x007a, // 122
  PhysicalKeyboardKey.metaRight: 0x0076, // 118
  PhysicalKeyboardKey.metaLeft: 0x0075, // 117
  PhysicalKeyboardKey.scrollLock: 0x0074, // 116
  PhysicalKeyboardKey.capsLock: 0x0073, // 115
  PhysicalKeyboardKey.controlRight: 0x0072, // 114
  PhysicalKeyboardKey.controlLeft: 0x0071, // 113
  PhysicalKeyboardKey.escape: 0x006f, // 111
  PhysicalKeyboardKey.pageDown: 0x005d, // 93
  PhysicalKeyboardKey.pageUp: 0x005c, // 92
  PhysicalKeyboardKey.slash: 0x004c, // 76
  PhysicalKeyboardKey.quote: 0x004b, // 75
  PhysicalKeyboardKey.semicolon: 0x004a, // 74
  PhysicalKeyboardKey.backslash: 0x0049, // 73
  PhysicalKeyboardKey.bracketRight: 0x0048, // 72
  PhysicalKeyboardKey.bracketLeft: 0x0047, // 71
  PhysicalKeyboardKey.equal: 0x0046, // 70
  PhysicalKeyboardKey.minus: 0x0045, // 69
  PhysicalKeyboardKey.backquote: 0x0044, // 68
  PhysicalKeyboardKey.backspace: 0x0043, // 67
  PhysicalKeyboardKey.delete: 0x0070, // 112, forward delete
  PhysicalKeyboardKey.enter: 0x0042, // 66
  PhysicalKeyboardKey.space: 0x003e, // 62
  PhysicalKeyboardKey.tab: 0x003d, // 61
  PhysicalKeyboardKey.shiftRight: 0x003c, // 60
  PhysicalKeyboardKey.shiftLeft: 0x003b, // 59
  PhysicalKeyboardKey.altRight: 0x003a, // 58
  PhysicalKeyboardKey.altLeft: 0x0039, // 57
  PhysicalKeyboardKey.period: 0x0038, // 56
  PhysicalKeyboardKey.comma: 0x0037, // 55
  PhysicalKeyboardKey.keyZ: 0x0036, // 54
  PhysicalKeyboardKey.keyY: 0x0035, // 53
  PhysicalKeyboardKey.keyX: 0x0034, // 52
  PhysicalKeyboardKey.keyW: 0x0033, // 51
  PhysicalKeyboardKey.keyV: 0x0032, // 50
  PhysicalKeyboardKey.keyU: 0x0031, // 49
  PhysicalKeyboardKey.keyT: 0x0030, // 48
  PhysicalKeyboardKey.keyS: 0x002f, // 47
  PhysicalKeyboardKey.keyR: 0x002e, // 46
  PhysicalKeyboardKey.keyQ: 0x002d, // 45
  PhysicalKeyboardKey.keyP: 0x002c, // 44
  PhysicalKeyboardKey.keyO: 0x002b, // 43
  PhysicalKeyboardKey.keyN: 0x002a, // 42
  PhysicalKeyboardKey.keyM: 0x0029, // 41
  PhysicalKeyboardKey.keyL: 0x0028, // 40
  PhysicalKeyboardKey.keyK: 0x0027, // 39
  PhysicalKeyboardKey.keyJ: 0x0026, // 38
  PhysicalKeyboardKey.keyI: 0x0025, // 37
  PhysicalKeyboardKey.keyH: 0x0024, // 36
  PhysicalKeyboardKey.keyG: 0x0023, // 35
  PhysicalKeyboardKey.keyF: 0x0022, // 34
  PhysicalKeyboardKey.keyE: 0x0021, // 33
  PhysicalKeyboardKey.keyD: 0x0020, // 32
  PhysicalKeyboardKey.keyC: 0x001f, // 31
  PhysicalKeyboardKey.keyB: 0x001e, // 30
  PhysicalKeyboardKey.keyA: 0x001d, // 29
  PhysicalKeyboardKey.arrowRight: 0x0016, // 22
  PhysicalKeyboardKey.arrowLeft: 0x0015, // 21
  PhysicalKeyboardKey.arrowDown: 0x0014, // 20
  PhysicalKeyboardKey.arrowUp: 0x0013, // 19
  PhysicalKeyboardKey.digit9: 0x0010, // 16
  PhysicalKeyboardKey.digit8: 0x000f, // 15
  PhysicalKeyboardKey.digit7: 0x000e, // 14
  PhysicalKeyboardKey.digit6: 0x000d, // 13
  PhysicalKeyboardKey.digit5: 0x000c, // 12
  PhysicalKeyboardKey.digit4: 0x000b, // 11
  PhysicalKeyboardKey.digit3: 0x000a, // 10
  PhysicalKeyboardKey.digit2: 0x0009, // 9
  PhysicalKeyboardKey.digit1: 0x0008, // 8
  PhysicalKeyboardKey.digit0: 0x0007, // 7
};
