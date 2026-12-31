import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin_design/moonfin_design.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'Android loads the subtitle font only when Han glyphs are missing',
    () async {
      const channel = MethodChannel('org.moonfin.androidtv/platform');
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      var supported = true;
      final calls = <String>[];
      messenger.setMockMethodCallHandler(channel, (call) async {
        calls.add(call.method);
        return supported;
      });
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

      List<String> fallback(String id) =>
          AppTheme.buildTheme(ThemeRegistry.availableThemes[id]!)
              .textTheme
              .bodySmall!
              .fontFamilyFallback!;

      await AppTheme.loadMissingHanFallback();
      final original = fallback('moonfin');
      expect(original, isNot(contains('MoonfinHan')));
      supported = false;
      await AppTheme.loadMissingHanFallback();
      await AppTheme.loadMissingHanFallback();
      expect(calls, ['hasHanGlyph', 'hasHanGlyph']);
      for (final id in ['moonfin', 'cinema']) {
        expect(fallback(id), [...original, 'MoonfinHan']);
      }
    },
  );
}
