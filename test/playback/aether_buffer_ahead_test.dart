import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/playback/aether_buffer_ahead.dart';

void main() {
  test('the default leaves the engine its own window', () {
    expect(aetherForwardBufferSegments('default'), isNull);
  });

  test('a length in seconds rounds up to whole segments', () {
    expect(aetherForwardBufferSegments('15'), 4);
    expect(aetherForwardBufferSegments('60'), 15);
    expect(aetherForwardBufferSegments('600'), 150);
  });

  test('the whole video asks for the most the engine takes', () {
    expect(aetherForwardBufferSegments('whole'), 2700);
  });
}
