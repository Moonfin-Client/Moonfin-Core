import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/util/game_stream/selkies_wire.dart';

void main() {
  group('keyboard', () {
    test('key presses are decimal keysyms', () {
      expect(keyDown(0x61), 'kd,97');
      expect(keyUp(0xFF0D), 'ku,65293');
      expect(keyDown(0xFF1B), 'kd,65307');
    });

    test('the held-key heartbeat lists pressed keysyms', () {
      expect(keyHeartbeat(const [0x61, 0x20]), 'kh,97,32');
    });
  });

  group('gamepad', () {
    test('connect announces slot, id, axes and buttons', () {
      expect(gamepadConnect(0, 'Foo', 4, 16), 'js,c,0,Rm9v,4,16');
      expect(gamepadConnect(1, 'Bar', 2, 12), 'js,c,1,QmFy,2,12');
    });

    test('release and heartbeat carry the slot', () {
      expect(gamepadRelease(2), 'js,d,2');
      expect(gamepadHeartbeat(0), 'js,h,0');
    });

    test('buttons and axes print like JavaScript numbers', () {
      expect(gamepadButton(0, 14, 0.5), 'js,b,0,14,0.5');
      expect(gamepadButton(0, 0, 1), 'js,b,0,0,1');
      expect(gamepadButton(0, 0, 0), 'js,b,0,0,0');
      expect(gamepadAxis(0, 0, -1), 'js,a,0,0,-1');
      expect(gamepadAxis(0, 3, 0.25), 'js,a,0,3,0.25');
    });

    test('device ids encode like btoa: over-U+00FF becomes ?', () {
      expect(encodeDeviceId('Foo'), 'Rm9v');
      expect(encodeDeviceId('é'), '6Q=='); // U+00E9 survives as latin-1
      expect(encodeDeviceId('🎮'), 'Pw=='); // U+1F3AE becomes ?
      expect(encodeDeviceId(''), '');
    });
  });

  group('wireKeysym', () {
    test('routes through the table and the numlock state', () {
      expect(wireKeysym(0x1D, numLockOn: true), 0x61);
      expect(wireKeysym(0x0097, numLockOn: true), 0x37); // NUMPAD_7, on -> 7
      expect(wireKeysym(0x0097, numLockOn: false), 0xFF50); // off -> Home
      expect(wireKeysym(0x023C, numLockOn: true), isNull);
    });
  });
}
