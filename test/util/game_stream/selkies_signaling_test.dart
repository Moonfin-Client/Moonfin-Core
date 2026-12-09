import 'dart:convert';
import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/util/game_stream/selkies_signaling.dart';

void main() {
  group('hello line', () {
    test('carries the wire fields in the server\'s names', () {
      final line = helloLine(const HelloParams(
        clientType: 'controller',
        displayId: 'primary',
        displayPosition: 'right',
        clientTabId: 'tab-1',
        resumeKey: 'k',
      ));
      expect(line.startsWith('HELLO client '), isTrue);
      final meta =
          jsonDecode(line.substring('HELLO client '.length)) as Map<String, Object?>;
      expect(meta['client_type'], 'controller');
      expect(meta['client_slot'], isNull);
      expect(meta['client_strict_viewer'], false);
      expect(meta['display_id'], 'primary');
      expect(meta['display_position'], 'right');
      expect(meta['client_tab_id'], 'tab-1');
      expect(meta['resume_key'], 'k');
      expect(meta.containsKey('client_token'), isFalse);
      expect(meta.containsKey('cc_start_kbps'), isFalse);
    });

    test('optional fields appear when supplied', () {
      final meta =
          jsonDecode(helloLine(const HelloParams(
                clientType: 'viewer',
                clientSlot: 2,
                clientStrictViewer: true,
                clientToken: 'tok',
                displayId: 'primary',
                displayPosition: 'right',
                clientTabId: 't',
                resumeKey: 'k',
                pageSize: [1920, 1080],
              )).substring('HELLO client '.length)) as Map<String, Object?>;
      expect(meta['client_slot'], 2);
      expect(meta['client_strict_viewer'], true);
      expect(meta['client_token'], 'tok');
      expect(meta['page_size'], [1920, 1080]);
    });
  });

  group('session and peer lines', () {
    test('the session request is a fixed line', () {
      expect(sessionRequestLine(), 'SESSION server');
    });

    test('sdp lines round-trip through the parser', () {
      final line = sdpLine('7', SdpType.answer, 'v=0\r\nb=x');
      final parsed = parseLine(line);
      expect(parsed, isA<RemoteSdp>());
      final sdp = parsed as RemoteSdp;
      expect(sdp.peerId, '7');
      expect(sdp.type, SdpType.answer);
      expect(sdp.sdp, 'v=0\r\nb=x');
    });

    test('ice lines round-trip, optional fields included when set', () {
      final line = iceLine(
          '7', 'candidate:1 1 udp 2130706431 1.2.3.4 5678 typ host', '0', 0,
          'frag');
      final parsed = parseLine(line) as RemoteIce;
      expect(parsed.peerId, '7');
      expect(parsed.candidate,
          'candidate:1 1 udp 2130706431 1.2.3.4 5678 typ host');
      expect(parsed.sdpMid, '0');
      expect(parsed.sdpMLineIndex, 0);
      expect(parsed.usernameFragment, 'frag');

      final bare = parseLine(
              iceLine('3', 'candidate:2 1 tcp 5 1.2.3.4 9 typ host', '1'))
          as RemoteIce;
      expect(bare.sdpMLineIndex, isNull);
      expect(bare.usernameFragment, isNull);
    });
  });

  group('parser', () {
    test('the registration ack is the bare HELLO', () {
      expect(parseLine('HELLO'), isA<ServerRegistered>());
    });

    test('session grant and resume carry the peer id', () {
      expect(parseLine('SESSION_OK 42'), const SessionGranted('42'));
      expect(parseLine('RESUMED 42'), const SessionResumed('42'));
    });

    test('errors keep the reason', () {
      expect(parseLine('ERROR peer server not found'),
          const SignalError('peer server not found'));
    });

    test('offers parse with their type', () {
      // The server sends the SDP JSON-encoded, so line breaks in it arrive
      // escaped; a raw CRLF would be illegal JSON.
      final sdp = 'v=0\r\no=- 0 0 IN IP4 0.0.0.0';
      final line = '1 ${jsonEncode({'sdp': {'type': 'offer', 'sdp': sdp}})}';
      final parsed = parseLine(line) as RemoteSdp;
      expect(parsed.peerId, '1');
      expect(parsed.type, SdpType.offer);
      expect(parsed.sdp, sdp);
    });

    test('garbage parses as unparsable, not an exception', () {
      expect(parseLine('7 {"sdp":{"type":"bogus","sdp":"x"}}'),
          isA<UnparsableLine>());
      expect(parseLine('7 not-json-at-all'), isA<UnparsableLine>());
      expect(parseLine('7 {}'), isA<UnparsableLine>());
      expect(parseLine('SESSION_OK'), isA<UnparsableLine>());
      expect(parseLine('RESUMED '), isA<UnparsableLine>());
      expect(parseLine('7 {"sdp":{"type":1,"sdp":"x"}}'),
          isA<UnparsableLine>());
      expect(parseLine('7 {"ice":{"candidate":5,"sdpMid":"0"}}'),
          isA<UnparsableLine>());
    });
  });

  group('close dispositions', () {
    test('mirrors the web client\'s recovery table', () {
      expect(classifyClose(4000, intentional: false, resumable: true),
          CloseDisposition.verdictAlert);
      expect(classifyClose(4001, intentional: false, resumable: true),
          CloseDisposition.superseded);
      expect(classifyClose(1000, intentional: true, resumable: false),
          CloseDisposition.clean);
      expect(classifyClose(1001, intentional: true, resumable: true),
          CloseDisposition.clean);
      expect(classifyClose(1006, intentional: false, resumable: true),
          CloseDisposition.resume);
      expect(classifyClose(1006, intentional: false, resumable: false),
          CloseDisposition.reconnect);
    });
  });

  group('role verdicts', () {
    test('the WebRTC system envelope is unwrapped', () {
      const envelope =
          '{"type": "system", "data": {"action": "auth_success,{'
          '\\"role\\": \\"controller\\", \\"slot\\": 1}"}}';
      expect(channelAction(envelope),
          'auth_success,{"role": "controller", "slot": 1}');
      expect(channelAction('auth_success,{"role":"controller","slot":1}'),
          'auth_success,{"role":"controller","slot":1}');
      expect(channelAction('{"type":"cursor","data":{}}'), isNull);
      expect(channelAction(''), isNull);
    });

    test('a data-channel body parses like a signaling line', () {
      // The WebRTC transport carries the same JSON as an auth_success /
      // role_update data-channel message instead of a signaling line.
      expect(
        parseVerdictBody('{"role":"controller","slot":[2,1]}'),
        const RoleVerdict('controller', [2, 1]),
      );
      expect(parseVerdictBody('{"role":"viewer"}'),
          const RoleVerdict('viewer', []));
      expect(parseVerdictBody('not json'), isNull);
    });

    test('a single slot is read one-based', () {
      expect(parseLine('AUTH_SUCCESS,{"role":"controller","slot":1}'),
          const RoleVerdict('controller', [1]));
    });

    test('a slot list keeps its order', () {
      expect(parseLine('ROLE_UPDATE,{"role":"controller","slot":[2,1]}'),
          const RoleVerdict('controller', [2, 1]));
    });

    test('numeric strings name the same slot', () {
      expect(parseLine('ROLE_UPDATE,{"role":"controller","slot":"3"}'),
          const RoleVerdict('controller', [3]));
    });

    test('a verdict with no slot names none', () {
      expect(parseLine('AUTH_SUCCESS,{"role":"viewer"}'),
          const RoleVerdict('viewer', []));
      expect(parseLine('AUTH_SUCCESS,{"role":"viewer","slot":null}'),
          const RoleVerdict('viewer', []));
    });

    test('zero and negative slots are not slots', () {
      expect(parseLine('AUTH_SUCCESS,{"role":"controller","slot":0}'),
          const RoleVerdict('controller', []));
    });

    test('a malformed verdict is kept for logging', () {
      final line = parseLine('AUTH_SUCCESS,not json');
      expect(line, isA<UnparsableLine>());
    });
  });

  group('ids', () {
    test('resume keys are 32 hex digits', () {
      final key = newResumeKey(Random(1));
      expect(key, matches(RegExp(r'^[0-9a-f]{32}$')));
    });

    test('tab ids are uuid-shaped', () {
      final id = newTabId(Random(1));
      expect(id,
          matches(RegExp(r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89abcdef]'
              r'[0-9a-f]{3}-[0-9a-f]{12}$')));
    });
  });
}
