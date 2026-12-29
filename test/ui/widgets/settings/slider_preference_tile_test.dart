import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/widgets/settings/preference_tiles.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Holding Left or Right on a slider repeats about 20 times a second. Each step
// is saved at once so the preview follows, but onChangeEnd (usually a settings
// sync push) waits until the hold ends.
void main() {
  const padding = Preference<int>(
    key: 'test_slider_padding',
    defaultValue: 360,
  );
  const other = Preference<int>(key: 'test_slider_other', defaultValue: 0);
  late PreferenceStore store;
  late int changeEnds;

  setUp(() async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    SharedPreferences.setMockInitialValues(const <String, Object>{});
    store = PreferenceStore();
    await store.init();
    GetIt.instance
      ..registerSingleton<PreferenceStore>(store)
      ..registerSingleton<UserPreferences>(UserPreferences(store));
    changeEnds = 0;
  });

  tearDown(() {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
    return GetIt.instance.reset();
  });

  Future<void> pumpTiles(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: Scaffold(
          body: Column(
            children: [
              SliderPreferenceTile(
                preference: padding,
                title: 'Row Padding',
                min: 360,
                max: 560,
                divisions: 10,
                autofocus: true,
                onChangeEnd: () => changeEnds++,
              ),
              const SliderPreferenceTile(
                preference: other,
                title: 'Other',
                min: 0,
                max: 10,
              ),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('a held key saves every step and ends the change once', (
    tester,
  ) async {
    await pumpTiles(tester);

    await simulateKeyDownEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(store.get(padding), 380);
    for (var i = 0; i < 3; i++) {
      await simulateKeyRepeatEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
    }
    expect(store.get(padding), 440);
    expect(changeEnds, 0);

    await simulateKeyUpEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(changeEnds, 1);
  });

  testWidgets('a press at the end of the range changes nothing', (
    tester,
  ) async {
    await pumpTiles(tester);

    await simulateKeyDownEvent(LogicalKeyboardKey.arrowLeft);
    await simulateKeyUpEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pump();
    expect(store.get(padding), 360);
    expect(changeEnds, 0);
  });

  testWidgets('moving focus away during a hold still ends the change', (
    tester,
  ) async {
    await pumpTiles(tester);

    await simulateKeyDownEvent(LogicalKeyboardKey.arrowRight);
    await simulateKeyDownEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    final otherTile = tester
        .widgetList<Focus>(
          find.ancestor(of: find.text('Other'), matching: find.byType(Focus)),
        )
        .map((f) => f.focusNode)
        .firstWhere((n) => n?.debugLabel == 'SliderPrefTileOuter');
    expect(otherTile!.hasPrimaryFocus, isTrue);
    expect(changeEnds, 1);

    await simulateKeyUpEvent(LogicalKeyboardKey.arrowDown);
    await simulateKeyUpEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(changeEnds, 1);
  });

  testWidgets('another key coming up during a hold does not end it', (
    tester,
  ) async {
    await pumpTiles(tester);

    await simulateKeyDownEvent(LogicalKeyboardKey.arrowRight);
    await simulateKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await simulateKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await simulateKeyRepeatEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(changeEnds, 0);

    await simulateKeyUpEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(changeEnds, 1);
  });

  testWidgets('a value synced while open is shown and stepped from', (
    tester,
  ) async {
    await pumpTiles(tester);
    Slider slider() => tester.widget<Slider>(find.byType(Slider).first);
    expect(slider().value, 360);

    await GetIt.instance<UserPreferences>().set(padding, 500);
    await tester.pump();
    expect(slider().value, 500);
    expect(changeEnds, 0);

    await simulateKeyDownEvent(LogicalKeyboardKey.arrowLeft);
    await simulateKeyUpEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pump();
    expect(store.get(padding), 480);
  });
}
