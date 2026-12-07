import 'package:server_core/server_core.dart';
import 'package:test/test.dart';

void main() {
  group('moonbaseUserAgent', () {
    // The version is process-wide, so clear it to keep tests independent.
    tearDown(() => setServerUserAgentVersion(''));

    test('names the app version, the device and its platform', () {
      setServerUserAgentVersion('2.3.2');

      expect(
        moonbaseUserAgent(device: 'Living Room', platform: 'Android TV'),
        'Mozilla/5.0 (compatible; Moonfin/2.3.2; Living Room; Android TV)',
      );
    });

    test('keeps a device name from breaking the header or the comment', () {
      expect(
        moonbaseUserAgent(
          device: "Sam's iPhone (2); “Pro”\r\nX-Injected: 1",
          platform: 'iOS',
        ),
        "Mozilla/5.0 (compatible; Moonfin/Flutter; Sam's iPhone 2 Pro "
        'X-Injected: 1; iOS)',
      );
    });

    test("keeps the typographic apostrophe of Apple's device names", () {
      expect(
        moonbaseUserAgent(device: 'Sam’s Mac mini', platform: 'macOS'),
        "Mozilla/5.0 (compatible; Moonfin/Flutter; Sam's Mac mini; macOS)",
      );
    });

    test('shortens a long device name and stands in for a blank one', () {
      final agent = moonbaseUserAgent(device: 'x' * 200, platform: '  ');

      expect(agent, contains('; ${'x' * 80}; Unknown)'));
    });
  });
}
