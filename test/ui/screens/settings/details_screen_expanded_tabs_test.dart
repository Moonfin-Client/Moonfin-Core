import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/settings/settings_side_panel.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Server extends Mock implements MediaServerClient {}

class _UserLibrary extends Mock implements UserLibraryApi {}

void main() {
  tearDown(() async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
    await GetIt.instance.reset();
  });

  testWidgets(
    'Expanded Tabs follows the details style while player thumbnails stay available',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      final store = PreferenceStore();
      await store.init();
      final prefs = UserPreferences(store);
      await prefs.set(
        UserPreferences.detailScreenStyle,
        DetailScreenStyle.modern,
      );
      GetIt.instance
        ..registerSingleton<PreferenceStore>(store)
        ..registerSingleton<UserPreferences>(prefs);

      final library = _UserLibrary();
      when(() => library.supportsNumericUserRatings).thenReturn(false);
      final server = _Server();
      when(() => server.serverType).thenReturn(ServerType.jellyfin);
      when(() => server.userLibraryApi).thenReturn(library);
      GetIt.instance.registerSingleton<MediaServerClient>(server);

      PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
      tester.view.physicalSize = const Size(1000, 6000);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: detailsScreenSettingsScreenForTesting(),
        ),
      );
      await tester.pumpAndSettle();
      final expandedTabs = find.text(
        lookupAppLocalizations(const Locale('en')).expandedTabs,
      );
      expect(expandedTabs, findsOneWidget);

      await prefs.set(
        UserPreferences.detailScreenStyle,
        DetailScreenStyle.marquee,
      );
      await tester.pumpAndSettle();
      expect(expandedTabs, findsNothing);

      await prefs.set(
        UserPreferences.detailScreenStyle,
        DetailScreenStyle.spotlight,
      );
      await tester.pumpAndSettle();
      final l10n = lookupAppLocalizations(const Locale('en'));
      expect(find.text(l10n.detailUseSeriesThumbnails), findsOneWidget);
    },
  );
}
