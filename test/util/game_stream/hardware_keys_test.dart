import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/util/game_stream/hardware_keys.dart';
import 'package:moonfin/util/game_stream/keysyms.dart';

void main() {
  group('bridge table', () {
    test('every entry resolves to a wire keysym', () {
      for (final entry in aospKeyCodeByKey.entries) {
        final keysym = keysymForKeyCode(entry.value, numLockOn: true);
        expect(keysym, isNotNull,
            reason: '${entry.key} ($entry.value) has no keysym lane');
      }
    });

    test('letters and digits land on their ASCII keysyms', () {
      expect(aospKeyCodeByKey[PhysicalKeyboardKey.keyA], 0x001D);
      expect(aospKeyCodeByKey[PhysicalKeyboardKey.keyZ], 0x0036);
      expect(aospKeyCodeByKey[PhysicalKeyboardKey.digit0], 0x0007);
      expect(aospKeyCodeByKey[PhysicalKeyboardKey.digit9], 0x0010);
    });

    test('arrows ride the dpad codes the stick reports', () {
      expect(aospKeyCodeByKey[PhysicalKeyboardKey.arrowUp], 0x0013);
      expect(aospKeyCodeByKey[PhysicalKeyboardKey.arrowDown], 0x0014);
      expect(aospKeyCodeByKey[PhysicalKeyboardKey.arrowLeft], 0x0015);
      expect(aospKeyCodeByKey[PhysicalKeyboardKey.arrowRight], 0x0016);
    });

    test('the navigation cluster is move-home/move-end, not the home button',
        () {
      expect(aospKeyCodeByKey[PhysicalKeyboardKey.home], 0x007A);
      expect(aospKeyCodeByKey[PhysicalKeyboardKey.end], 0x007B);
    });

    test('delete erases forward and the keypad decimal types a point', () {
      expect(
        keysymForKeyCode(aospKeyCodeByKey[PhysicalKeyboardKey.delete]!,
            numLockOn: true),
        0xFFFF,
      );
      expect(
        keysymForKeyCode(aospKeyCodeByKey[PhysicalKeyboardKey.backspace]!,
            numLockOn: true),
        0xFF08,
      );
      expect(aospKeyCodeByKey[PhysicalKeyboardKey.numpadDecimal], 0x009E);
    });

    test('numpad rows stay in the numpad family', () {
      expect(aospKeyCodeByKey[PhysicalKeyboardKey.numpad0], 0x0090);
      expect(aospKeyCodeByKey[PhysicalKeyboardKey.numpad7], 0x0097);
      expect(aospKeyCodeByKey[PhysicalKeyboardKey.numpadEnter], 0x00A0);
    });

    test('the punctuation the cabinet reaches for daily', () {
      expect(aospKeyCodeByKey[PhysicalKeyboardKey.comma], 0x0037);
      expect(aospKeyCodeByKey[PhysicalKeyboardKey.period], 0x0038);
      expect(aospKeyCodeByKey[PhysicalKeyboardKey.quote], 0x004B);
      expect(aospKeyCodeByKey[PhysicalKeyboardKey.backquote], 0x0044);
      expect(aospKeyCodeByKey[PhysicalKeyboardKey.bracketLeft], 0x0047);
      expect(aospKeyCodeByKey[PhysicalKeyboardKey.semicolon], isNotNull);
    });

    test('controls and editors', () {
      expect(aospKeyCodeByKey[PhysicalKeyboardKey.enter], 0x0042);
      expect(aospKeyCodeByKey[PhysicalKeyboardKey.escape], 0x006F);
      expect(aospKeyCodeByKey[PhysicalKeyboardKey.backspace], 0x0043);
      expect(aospKeyCodeByKey[PhysicalKeyboardKey.space], 0x003E);
      expect(aospKeyCodeByKey[PhysicalKeyboardKey.tab], 0x003D);
      expect(aospKeyCodeByKey[PhysicalKeyboardKey.shiftLeft], 0x003B);
      expect(aospKeyCodeByKey[PhysicalKeyboardKey.controlLeft], 0x0071);
      expect(aospKeyCodeByKey[PhysicalKeyboardKey.controlRight], 0x0072);
      expect(aospKeyCodeByKey[PhysicalKeyboardKey.altLeft], 0x0039);
    });

    test('numpad digits follow the numlock state at the keysym table', () {
      final code = aospKeyCodeByKey[PhysicalKeyboardKey.numpad1]!;
      final asDigit = keysymForKeyCode(code, numLockOn: true);
      final asNavigate = keysymForKeyCode(code, numLockOn: false);
      expect(asDigit, isNot(equals(asNavigate)));
    });
  });
}
