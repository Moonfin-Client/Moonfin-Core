import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/playback/prismatic_backend.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/settings/settings_side_panel.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  final l10n = lookupAppLocalizations(const Locale('en'));
  late UserPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    GetIt.instance
      ..registerSingleton<PreferenceStore>(store)
      ..registerSingleton<UserPreferences>(prefs)
      ..registerSingleton<PrismaticBackend>(PrismaticBackend(prefs));
  });

  tearDown(() => GetIt.instance.reset());

  Future<void> show(WidgetTester tester, Widget screen) async {
    tester.view.physicalSize = const Size(1000, 4000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        key: UniqueKey(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: screen,
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> pickPrismatic() => prefs.set(
    UserPreferences.playbackEnginePreference,
    PlaybackEnginePreference.prismatic,
  );

  testWidgets('an engine whose library is missing is only offered to leave it', (
    tester,
  ) async {
    await show(tester, playerSettingsScreenForTesting());
    expect(find.text(l10n.settingsPlaybackEngineLinux), findsNothing);

    await pickPrismatic();
    await show(tester, playerSettingsScreenForTesting());
    expect(find.text(l10n.settingsPlaybackEngineLinux), findsOneWidget);
  }, variant: TargetPlatformVariant.only(TargetPlatform.linux));

  testWidgets('settings the engine has no use for go when it is picked', (
    tester,
  ) async {
    final unused = [
      l10n.upscaleLowResolutionVideo,
      l10n.hdrToneMapping,
      l10n.settingsVideoStartDelay,
    ];
    await show(tester, qualitySettingsScreenForTesting());
    for (final title in unused) {
      expect(find.text(title), findsOneWidget, reason: title);
    }

    await pickPrismatic();
    await show(tester, qualitySettingsScreenForTesting());
    for (final title in unused) {
      expect(find.text(title), findsNothing, reason: title);
    }
    expect(find.text(l10n.hardwareDecoding), findsOneWidget);
  }, variant: TargetPlatformVariant.only(TargetPlatform.macOS));

  testWidgets('settings only mpv follows on Linux go when the engine is picked', (
    tester,
  ) async {
    final screens = {
      l10n.cropBlackBars: playerSettingsScreenForTesting,
      l10n.enableCustomMpvConf: advancedSettingsScreenForTesting,
    };
    for (final MapEntry(key: title, value: screen) in screens.entries) {
      await show(tester, screen());
      expect(find.text(title), findsOneWidget, reason: title);
    }

    await pickPrismatic();
    for (final MapEntry(key: title, value: screen) in screens.entries) {
      await show(tester, screen());
      expect(find.text(title), findsNothing, reason: title);
    }
  }, variant: TargetPlatformVariant.only(TargetPlatform.linux));
}
