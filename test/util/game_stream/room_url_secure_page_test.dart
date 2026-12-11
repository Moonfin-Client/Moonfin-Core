import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/util/game_stream/native_stream_session.dart';

// Measured in Chromium from a page served over https: `new
// WebSocket('ws://<remote>/')` throws SecurityError at construction (its
// console says mixed content and demands wss), while `ws://localhost` and
// `ws://127.0.0.1` are reached and fail only at the handshake.
void main() {
  group('a secure page and an insecure room address', () {
    test('refuses the http room address a remote station carries', () {
      expect(
          browserCannotOpenRoomUrl('http://play.example.us/s1/stream/',
              pageScheme: 'https'),
          isTrue);
      expect(
          browserCannotOpenRoomUrl('ws://play.example.us/s1/stream/',
              pageScheme: 'https'),
          isTrue);
    });

    test('accepts the https room address of a normal deployment', () {
      expect(
          browserCannotOpenRoomUrl('https://play.example.us/s1/stream/',
              pageScheme: 'https'),
          isFalse);
      expect(browserCannotOpenRoomUrl('wss://play.example.us/s1/',
          pageScheme: 'https'),
          isFalse);
    });

    test('leaves loopback alone, as the browser does', () {
      for (final host in ['localhost', '127.0.0.1', '::1']) {
        expect(
            browserCannotOpenRoomUrl('http://$host:8100/s1/',
                pageScheme: 'https'),
            isFalse,
            reason: host);
      }
    });

    test('says nothing when the page itself is plain http', () {
      expect(
          browserCannotOpenRoomUrl('http://play.example.us/s1/',
              pageScheme: 'http'),
          isFalse);
    });

    test('leaves anything it cannot parse to the normal failure path', () {
      expect(browserCannotOpenRoomUrl('not a url', pageScheme: 'https'), isFalse);
      expect(browserCannotOpenRoomUrl('ftp://station.example/', pageScheme: 'https'),
          isFalse);
    });
  });
}
