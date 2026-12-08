import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/util/desktop_gamepad_ports.dart';
import 'package:moonfin/util/native_controller_player_assignments.dart';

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

    test('a connected pinned pad takes its player without joining', () {
      final ports = DesktopGamepadPorts()
        ..setAssignments(const NativeControllerPlayerAssignments({1: 'pad:b'}))
        ..sync(['pad:a', 'pad:b']);
      expect(ports.portOf('pad:b'), 0);
      expect(ports.isPinned('pad:b'), isTrue);
      expect(ports.join('pad:a'), 1);
      expect(ports.isPinned('pad:a'), isFalse);
    });

    test('an assignment change reallocates: pins first, then join order', () {
      final ports = DesktopGamepadPorts()
        ..sync(['pad:a', 'pad:b', 'pad:c'])
        ..join('pad:a')
        ..join('pad:b')
        ..join('pad:c');
      ports.setAssignments(
        const NativeControllerPlayerAssignments({1: 'pad:c'}),
      );
      expect(ports.portOf('pad:c'), 0);
      expect(ports.portOf('pad:a'), 1);
      expect(ports.portOf('pad:b'), 2);
    });

    test('a pinned pad whose player is taken plays elsewhere, unpinned', () {
      // Nobody is moved mid-game to make room; the next reallocation (an
      // assignment change or a new session) puts it back.
      final ports = DesktopGamepadPorts()
        ..setAssignments(const NativeControllerPlayerAssignments({1: 'pad:b'}))
        ..join('pad:a');
      ports.sync(['pad:a', 'pad:b']);
      expect(ports.portOf('pad:a'), 0);
      expect(ports.portOf('pad:b'), isNull);
      expect(ports.join('pad:b'), 1);
      expect(ports.isPinned('pad:b'), isFalse);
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
