import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/di/injection.dart' show resolveWebDeviceName;

const _macSafari =
    'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.1 Safari/605.1.15';

String _nameFor(String? userAgent, {int maxTouchPoints = 0}) {
  return resolveWebDeviceName(
    WebBrowserInfo.fromMap({
      'userAgent': userAgent,
      'maxTouchPoints': maxTouchPoints,
    }),
  );
}

void main() {
  group('resolveWebDeviceName', () {
    test('names the browser and the operating system', () {
      const expected = {
        'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36':
            'Chrome on macOS',
        'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36 Edg/131.0.0.0':
            'Edge on Windows',
        'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/130.0.0.0 Safari/537.36 OPR/115.0.0.0':
            'Opera on Windows',
        'Mozilla/5.0 (X11; Linux x86_64; rv:133.0) Gecko/20100101 Firefox/133.0':
            'Firefox on Linux',
        _macSafari: 'Safari on macOS',
        'Mozilla/5.0 (iPhone; CPU iPhone OS 18_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.1 Mobile/15E148 Safari/604.1':
            'Safari on iOS',
        'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36':
            'Chrome on Android',
        'Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) SamsungBrowser/27.0 Chrome/125.0.0.0 Mobile Safari/537.36':
            'Samsung Internet on Android',
        'Mozilla/5.0 (X11; CrOS x86_64 14541.0.0) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Safari/537.36':
            'Chrome on ChromeOS',
      };

      expected.forEach((userAgent, name) {
        expect(_nameFor(userAgent), name, reason: userAgent);
      });
    });

    test('an iPad asking for the desktop site is iOS, not macOS', () {
      expect(_nameFor(_macSafari, maxTouchPoints: 5), 'Safari on iOS');
    });

    test('keeps the part it knows when the other one is unknown', () {
      expect(
        _nameFor(
          'Mozilla/5.0 (PlayStation; PlayStation 5/2.26) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/13.0 Safari/605.1.15',
        ),
        'Safari',
      );
      expect(_nameFor('SomeAgent/1.0 (Windows NT 10.0)'), 'Windows');
    });

    test('falls back to Web Browser when nothing is recognised', () {
      expect(_nameFor('SomeAgent/1.0'), 'Web Browser');
      expect(_nameFor(null), 'Web Browser');
    });
  });
}
