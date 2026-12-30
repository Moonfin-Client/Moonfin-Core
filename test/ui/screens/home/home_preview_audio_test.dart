import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/home/home_preview_audio.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('canceling a touch scroll does not enable hover audio', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    final prefs = UserPreferences(store);
    final audio = HomePreviewAudio();
    await tester.pumpWidget(
      Listener(
        onPointerDown: audio.markUserGesture,
        onPointerUp: audio.markUserGesture,
        behavior: HitTestBehavior.opaque,
        child: const SizedBox.expand(),
      ),
    );

    final scroll = await tester.startGesture(const Offset(10, 20));
    await scroll.moveBy(const Offset(0, 90));
    await scroll.cancel();
    expect(audio.level(prefs), kIsWeb ? 0 : 100);
    final tap = await tester.startGesture(const Offset(10, 20));
    expect(audio.level(prefs), kIsWeb ? 0 : 100);
    await tap.up();
    expect(audio.level(prefs), 100);
  });

  test(
    'a gesture before hover applies to later previews and respects mute',
    () async {
      SharedPreferences.setMockInitialValues({});
      final store = PreferenceStore();
      await store.init();
      final prefs = UserPreferences(store);
      final audio = HomePreviewAudio();
      await prefs.set(UserPreferences.previewVolume, 33);
      expect(audio.level(prefs), kIsWeb ? 0 : 33);

      audio.markUserGesture(
        const PointerDownEvent(kind: PointerDeviceKind.mouse),
      );
      expect(audio.level(prefs), 33);
      await prefs.set(UserPreferences.previewAudioEnabled, false);
      expect(audio.level(prefs), 0);
      await prefs.set(UserPreferences.previewVolume, 21);
      expect(audio.level(prefs), 0);
      await prefs.set(UserPreferences.previewAudioEnabled, true);
      expect(audio.level(prefs), 21);
      audio.blockAudio();
      expect(audio.level(prefs), 0);
      audio.markUserGesture();
      expect(audio.level(prefs), 21);
      expect(HomePreviewAudio().level(prefs), kIsWeb ? 0 : 21);
    },
  );
}
