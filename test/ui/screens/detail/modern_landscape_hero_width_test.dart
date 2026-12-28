import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/detail/modern/modern_landscape_layout.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    await GetIt.instance.reset();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
  });

  tearDown(GetIt.instance.reset);

  // A phone on its side with the camera cutout on one edge and the three
  // button navigation bar on the other.
  testWidgets('a button at the end of the hero column takes taps', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(851, 393);
    tester.view.devicePixelRatio = 1;
    tester.view.padding = const FakeViewPadding(left: 49, right: 48);
    addTearDown(tester.view.reset);

    var taps = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ModernLandscapeLayout(
            backdrop: const SizedBox.expand(),
            hero: Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => taps++,
                child: const SizedBox(width: 60, height: 60),
              ),
            ),
            tabBar: null,
            tabContent: const SizedBox(height: 40),
            topInset: 12,
          ),
        ),
      ),
    );

    await tester.tap(find.byType(GestureDetector));
    expect(taps, 1);
  });
}
