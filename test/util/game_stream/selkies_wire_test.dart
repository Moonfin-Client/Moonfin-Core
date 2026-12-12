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

}
