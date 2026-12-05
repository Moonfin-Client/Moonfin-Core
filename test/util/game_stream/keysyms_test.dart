import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/util/game_stream/keysyms.dart';

void main() {
  group('keysymForKeyCode', () {
    test('letters, digits and the main row', () {
      expect(keysymForKeyCode(0x1D, numLockOn: true), 0x61); // A -> a
      expect(keysymForKeyCode(0x07, numLockOn: true), 0x30); // 0 -> 0
      expect(keysymForKeyCode(0x3E, numLockOn: true), 0x20); // SPACE -> space
      expect(keysymForKeyCode(0x42, numLockOn: true), 0xFF0D); // ENTER
      expect(keysymForKeyCode(0x3D, numLockOn: true), 0xFF09); // TAB
      expect(keysymForKeyCode(0x43, numLockOn: true), 0xFF08); // DEL -> BS
      expect(keysymForKeyCode(0x70, numLockOn: true), 0xFFFF); // FWD_DEL
    });

    test('modifiers keep their sides', () {
      expect(keysymForKeyCode(0x3B, numLockOn: true), 0xFFE1);
      expect(keysymForKeyCode(0x3C, numLockOn: true), 0xFFE2);
      expect(keysymForKeyCode(0x71, numLockOn: true), 0xFFE3);
      expect(keysymForKeyCode(0x72, numLockOn: true), 0xFFE4);
      expect(keysymForKeyCode(0x75, numLockOn: true), 0xFFEB);
      expect(keysymForKeyCode(0x76, numLockOn: true), 0xFFEC);
      expect(keysymForKeyCode(0x39, numLockOn: true), 0xFFE9);
      expect(keysymForKeyCode(0x3A, numLockOn: true), 0xFFEA);
    });

    test('function row and unlisted keys', () {
      expect(keysymForKeyCode(0x83, numLockOn: true), 0xFFBE); // F1
      expect(keysymForKeyCode(0x8E, numLockOn: true), 0xFFC9); // F12
      expect(keysymForKeyCode(0x023C, numLockOn: true), isNull); // POWER
    });

    test('numpad 1-9 change character with the numlock state', () {
      // Digit mode: the KP digit keysyms (rewritten to digits at send time).
      expect(keysymForKeyCode(0x0097, numLockOn: true), 0xFFB7);
      expect(keysymForKeyCode(0x0091, numLockOn: true), 0xFFB1);
      // Editing mode: the KP cursor-cluster keysyms.
      expect(keysymForKeyCode(0x0097, numLockOn: false), 0xFF95); // 7 -> Home
      expect(keysymForKeyCode(0x0098, numLockOn: false), 0xFF97); // 8 -> Up
      expect(keysymForKeyCode(0x0099, numLockOn: false), 0xFF9A); // 9 -> PgUp
      expect(keysymForKeyCode(0x0091, numLockOn: false), 0xFF9C); // 1 -> End
      expect(keysymForKeyCode(0x0093, numLockOn: false), 0xFF9B); // 3 -> PgDn
      // Operators and KP_0 are numlock-independent.
      expect(keysymForKeyCode(0x009A, numLockOn: true), 0xFFAF); // /
      expect(keysymForKeyCode(0x0090, numLockOn: false), 0xFFB0); // 0
    });
  });

  group('translateNumpad', () {
    test('numlock on: the keypad types like the main row', () {
      expect(translateNumpad(0xFFB7, numLockOn: true), 0x37); // KP_7 -> 7
      expect(translateNumpad(0xFFAE, numLockOn: true), 0x2E); // KP_Decimal
      expect(translateNumpad(0xFFAA, numLockOn: true), 0x2A); // KP_Mult -> *
      expect(translateNumpad(0xFFB0, numLockOn: true), 0x30); // KP_0 -> 0
    });

    test('numlock off: the keypad is the editing cluster', () {
      expect(translateNumpad(0xFF95, numLockOn: false), 0xFF50); // Home
      expect(translateNumpad(0xFF97, numLockOn: false), 0xFF52); // Up
      expect(translateNumpad(0xFF9A, numLockOn: false), 0xFF55); // PgUp
      expect(translateNumpad(0xFF96, numLockOn: false), 0xFF51); // Left
      expect(translateNumpad(0xFF9B, numLockOn: false), 0xFF56); // PgDn
      expect(translateNumpad(0xFF9F, numLockOn: false), 0xFFFF); // Delete
    });

    test('numpad enter is Return either way; others pass through', () {
      expect(translateNumpad(0xFF8D, numLockOn: true), 0xFF0D);
      expect(translateNumpad(0xFF8D, numLockOn: false), 0xFF0D);
      expect(translateNumpad(0x61, numLockOn: true), 0x61);
      expect(translateNumpad(0xFFB7, numLockOn: false), 0xFFB7);
    });
  });

  group('table integrity', () {
    test('every entry lands in a sane keysym range', () {
      for (final entry in androidKeyCodeToKeysym.entries) {
        expect(entry.key, greaterThan(0),
            reason: 'keycode 0x${entry.key.toRadixString(16)}');
        expect(entry.value, inInclusiveRange(0x20, 0xFFFFFF),
            reason: 'keysym for keycode 0x${entry.key.toRadixString(16)}');
      }
    });

    test('keys are unique', () {
      final keys = androidKeyCodeToKeysym.keys.toList();
      expect(keys.toSet().length, keys.length);
    });
  });
}
