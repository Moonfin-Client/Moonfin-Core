import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/util/game_stream/keysyms.dart';

int? on(PhysicalKeyboardKey key) => wireKeysym(key, numLockOn: true);
int? off(PhysicalKeyboardKey key) => wireKeysym(key, numLockOn: false);

void main() {
  group('wireKeysym', () {
    test('printable keys land on their ASCII keysyms', () {
      expect(on(PhysicalKeyboardKey.keyA), 0x61);
      expect(on(PhysicalKeyboardKey.keyZ), 0x7A);
      expect(on(PhysicalKeyboardKey.digit0), 0x30);
      expect(on(PhysicalKeyboardKey.digit9), 0x39);
      expect(on(PhysicalKeyboardKey.space), 0x20);
      expect(on(PhysicalKeyboardKey.comma), 0x2C);
      expect(on(PhysicalKeyboardKey.period), 0x2E);
      expect(on(PhysicalKeyboardKey.quote), 0x27);
      expect(on(PhysicalKeyboardKey.backquote), 0x60);
      expect(on(PhysicalKeyboardKey.bracketLeft), 0x5B);
    });

    test('editing and navigation keys use their X11 function keysyms', () {
      expect(on(PhysicalKeyboardKey.enter), 0xFF0D);
      expect(on(PhysicalKeyboardKey.tab), 0xFF09);
      expect(on(PhysicalKeyboardKey.escape), 0xFF1B);
      expect(on(PhysicalKeyboardKey.backspace), 0xFF08);
      expect(on(PhysicalKeyboardKey.delete), 0xFFFF);
      expect(on(PhysicalKeyboardKey.home), 0xFF50);
      expect(on(PhysicalKeyboardKey.end), 0xFF57);
      expect(on(PhysicalKeyboardKey.arrowLeft), 0xFF51);
      expect(on(PhysicalKeyboardKey.arrowUp), 0xFF52);
      expect(on(PhysicalKeyboardKey.arrowRight), 0xFF53);
      expect(on(PhysicalKeyboardKey.arrowDown), 0xFF54);
      expect(on(PhysicalKeyboardKey.f1), 0xFFBE);
      expect(on(PhysicalKeyboardKey.f12), 0xFFC9);
    });

    test('each modifier keeps its side', () {
      expect(on(PhysicalKeyboardKey.shiftLeft), 0xFFE1);
      expect(on(PhysicalKeyboardKey.shiftRight), 0xFFE2);
      expect(on(PhysicalKeyboardKey.controlLeft), 0xFFE3);
      expect(on(PhysicalKeyboardKey.controlRight), 0xFFE4);
      expect(on(PhysicalKeyboardKey.altLeft), 0xFFE9);
      expect(on(PhysicalKeyboardKey.altRight), 0xFFEA);
      expect(on(PhysicalKeyboardKey.metaLeft), 0xFFEB);
      expect(on(PhysicalKeyboardKey.metaRight), 0xFFEC);
    });

    test('with NumLock on the numpad types like the main row', () {
      expect(on(PhysicalKeyboardKey.numpad0), 0x30);
      expect(on(PhysicalKeyboardKey.numpad1), 0x31);
      expect(on(PhysicalKeyboardKey.numpad7), 0x37);
      expect(on(PhysicalKeyboardKey.numpadDivide), 0x2F);
      expect(on(PhysicalKeyboardKey.numpadMultiply), 0x2A);
      expect(on(PhysicalKeyboardKey.numpadDecimal), 0x2E);
    });

    test('with NumLock off the numpad digits are the cursor cluster', () {
      expect(off(PhysicalKeyboardKey.numpad7), 0xFF50); // Home
      expect(off(PhysicalKeyboardKey.numpad8), 0xFF52); // Up
      expect(off(PhysicalKeyboardKey.numpad9), 0xFF55); // Page Up
      expect(off(PhysicalKeyboardKey.numpad4), 0xFF51); // Left
      expect(off(PhysicalKeyboardKey.numpad1), 0xFF57); // End
      expect(off(PhysicalKeyboardKey.numpad3), 0xFF56); // Page Down
      // The rest keep their keypad keysyms, as the web client sends them.
      expect(off(PhysicalKeyboardKey.numpad0), 0xFFB0);
      expect(off(PhysicalKeyboardKey.numpadDivide), 0xFFAF);
    });

    test('numpad Enter is Return either way', () {
      expect(on(PhysicalKeyboardKey.numpadEnter), 0xFF0D);
      expect(off(PhysicalKeyboardKey.numpadEnter), 0xFF0D);
    });

    test('keys without a wire lane have no keysym', () {
      expect(on(PhysicalKeyboardKey.power), isNull);
      expect(on(PhysicalKeyboardKey.audioVolumeUp), isNull);
    });
  });
}
