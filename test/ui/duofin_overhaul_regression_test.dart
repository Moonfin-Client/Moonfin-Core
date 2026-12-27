import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/detail/modern/widgets/season_card.dart';
import 'package:moonfin/ui/screens/playback/osd_buttons.dart';
import 'package:moonfin/ui/widgets/focus/dpad_list_tile.dart';
import 'package:moonfin/util/focus/dpad_keys.dart';
import 'package:moonfin/util/focus/gamepad/gamepad_key_synthesizer.dart';
import 'package:moonfin/util/focus/input_mode_tracker.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<PreferenceStore>(store);
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
  });

  tearDown(() async {
    await GetIt.instance.reset();
  });

  testWidgets('SeasonCard isNextUp does not paint a static focusBorder outline', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Row(
            children: [
              SeasonCard(
                title: 'Season 1',
                subtitle: '10 Episodes',
                imageUrl: null,
                isFallbackImage: true,
                landscape: false,
                isNextUp: true,
                onTap: () {},
              ),
              SeasonCard(
                title: 'Season 2',
                subtitle: '10 Episodes',
                imageUrl: null,
                isFallbackImage: true,
                landscape: false,
                isNextUp: false,
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );

    final containers = tester.widgetList<Container>(
      find.descendant(
        of: find.byType(SeasonCard).first,
        matching: find.byType(Container),
      ),
    );
    // No unfocused Container inside the isNextUp SeasonCard should draw the
    // thick accent focus border.
    for (final c in containers) {
      final dec = c.decoration;
      if (dec is BoxDecoration && dec.border is Border) {
        final border = dec.border! as Border;
        expect(border.top.width, lessThan(1.5));
      }
    }
  });

  testWidgets('GamepadKeySynthesizer maps extended playback buttons cleanly', (
    tester,
  ) async {
    expect(
      GamepadKeySynthesizer.logicalKeyFor(GamepadNavKey.leftBumper),
      LogicalKeyboardKey.gameButtonLeft1,
    );
    expect(
      GamepadKeySynthesizer.logicalKeyFor(GamepadNavKey.rightBumper),
      LogicalKeyboardKey.gameButtonRight1,
    );
    expect(
      GamepadKeySynthesizer.logicalKeyFor(GamepadNavKey.leftTrigger),
      LogicalKeyboardKey.gameButtonLeft2,
    );
    expect(
      GamepadKeySynthesizer.logicalKeyFor(GamepadNavKey.rightTrigger),
      LogicalKeyboardKey.gameButtonRight2,
    );
    expect(
      GamepadKeySynthesizer.logicalKeyFor(GamepadNavKey.buttonY),
      LogicalKeyboardKey.gameButtonY,
    );
    expect(
      GamepadKeySynthesizer.logicalKeyFor(GamepadNavKey.start),
      LogicalKeyboardKey.gameButtonStart,
    );
    expect(
      GamepadKeySynthesizer.logicalKeyFor(GamepadNavKey.view),
      LogicalKeyboardKey.gameButtonSelect,
    );
    expect(LogicalKeyboardKey.gameButtonA.isSelectKey, isTrue);
    expect(LogicalKeyboardKey.gameButtonB.isBackKey, isTrue);
    expect(LogicalKeyboardKey.gameButtonRight1.isRightBumper, isTrue);
    expect(LogicalKeyboardKey.gameButtonLeft1.isLeftBumper, isTrue);
  });

  testWidgets('compact 4:3 osdRowButtonSize and osdCenterTransport fit tightly', (
    tester,
  ) async {
    final compact = osdRowButtonSize(landscape: true, compact: true);
    final wide = osdRowButtonSize(landscape: true, compact: false);
    expect(compact.extent, lessThan(wide.extent));
    expect(compact.icon, lessThan(wide.icon));

    await tester.binding.setSurfaceSize(const Size(640, 480));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: const [Locale('en')],
          home: Scaffold(
            body: Center(
              child: osdCenterTransport(
                1.0,
                compact: true,
                (btn, iconSize, extent) => SizedBox(
                  width: extent,
                  height: extent,
                  child: Icon(Icons.play_arrow, size: iconSize),
                ),
              ),
            ),
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('DpadListTile responds to gameButtonA in controller mode', (
    tester,
  ) async {
    var tapped = 0;
    final focusNode = FocusNode();
    addTearDown(focusNode.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: InputModeTracker(
          child: Scaffold(
            body: DpadListTile(
              focusNode: focusNode,
              title: const Text('Appearance Option'),
              onTap: () => tapped++,
            ),
          ),
        ),
      ),
    );

    focusNode.requestFocus();
    await tester.pump();
    await tester.sendKeyDownEvent(LogicalKeyboardKey.gameButtonA);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.gameButtonA);
    await tester.pump();
    expect(tapped, 1);
  });
}
