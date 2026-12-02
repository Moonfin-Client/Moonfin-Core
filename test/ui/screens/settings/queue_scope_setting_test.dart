import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/settings/settings_side_panel.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets(
    'native Player Buttons scope setting persists selection beside existing switches',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final store = PreferenceStore();
      await store.init();
      final prefs = UserPreferences(store);
      GetIt.instance.registerSingleton<PreferenceStore>(store);
      GetIt.instance.registerSingleton<UserPreferences>(prefs);
      PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
      addTearDown(() async {
        PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
        await GetIt.instance.reset();
      });
      tester.view.physicalSize = const Size(1000, 4000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: queueButtonSettingsScreenForTesting(),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Playback queue visibility'), findsOneWidget);
      expect(find.text('Playback queue'), findsOneWidget);
      expect(
        prefs.get(UserPreferences.playerQueueScope),
        PlayerQueueScope.playlistOnly,
      );
      await tester.tap(find.text('Playback queue visibility'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Always show when a queue is available').last);
      await tester.pumpAndSettle();
      expect(
        prefs.get(UserPreferences.playerQueueScope),
        PlayerQueueScope.always,
      );
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    },
  );
}
