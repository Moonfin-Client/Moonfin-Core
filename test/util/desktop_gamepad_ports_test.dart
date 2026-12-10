import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/util/desktop_gamepad_ports.dart';

void main() {
  group('DesktopGamepadPorts', () {
    test('listing a pad gives it no player until it joins', () {
      // Linux lists anything joydev calls a joystick, gamepad or not.
      final ports = DesktopGamepadPorts()..sync(['pad:mouse', 'pad:a']);
      expect(ports.usedPorts, isEmpty);
      expect(ports.join('pad:a'), 0);
      expect(ports.portOf('pad:mouse'), isNull);
    });

    test('pads take the lowest free ports in the order they join', () {
      final ports = DesktopGamepadPorts()..sync(['pad:a', 'pad:b']);
      expect(ports.join('pad:b'), 0);
      expect(ports.join('pad:a'), 1);
      expect(ports.join('pad:b'), 0, reason: 'joining again changes nothing');
      expect(ports.usedPorts, [0, 1]);
    });

    test('a fifth pad gets no port', () {
      final ports = DesktopGamepadPorts();
      for (final id in ['pad:a', 'pad:b', 'pad:c', 'pad:d']) {
        ports.join(id);
      }
      expect(ports.join('pad:e'), isNull);
      expect(ports.portOf('pad:e'), isNull);
    });

    test('a disconnect moves nobody, and the next pad fills the gap', () {
      final ports = DesktopGamepadPorts()
        ..join('pad:a')
        ..join('pad:b')
        ..join('pad:c');
      expect(ports.disconnect('pad:b'), 1);
      expect(ports.portOf('pad:a'), 0);
      expect(ports.portOf('pad:c'), 2);
      expect(ports.join('pad:d'), 1);
    });

    test('a pad that naps gets its old port back when it is still free', () {
      final ports = DesktopGamepadPorts()
        ..join('pad:a')
        ..join('pad:b');
      ports
        ..disconnect('pad:a')
        ..disconnect('pad:b');
      expect(ports.join('pad:b'), 1);
      expect(ports.join('pad:a'), 0);
    });

    test('sync drops missing pads and reports the ports they held', () {
      final ports = DesktopGamepadPorts()
        ..join('pad:a')
        ..join('pad:b');
      expect(ports.sync(['pad:b', 'pad:c']), [0]);
      expect(ports.portOf('pad:a'), isNull);
      expect(ports.portOf('pad:b'), 1);
      expect(ports.portOf('pad:c'), isNull);
    });
  });
}
