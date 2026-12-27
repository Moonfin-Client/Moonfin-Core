import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/media_bar_style.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/settings/media_bar_settings_screen.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockPluginSyncService extends Mock implements PluginSyncService {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late UserPreferences prefs;

  setUp(() async {
    await GetIt.instance.reset();
    SharedPreferences.setMockInitialValues({'pref_last_server_id': 'srv1'});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    GetIt.instance.registerSingleton<PreferenceStore>(store);
    GetIt.instance.registerSingleton<UserPreferences>(prefs);
    final sync = _MockPluginSyncService();
    when(() => sync.pluginAvailable).thenReturn(false);
    GetIt.instance.registerSingleton<PluginSyncService>(sync);
    ThemeRegistry.setActiveById(ThemeRegistry.moonfinId);
  });

  tearDown(() => GetIt.instance.reset());

  test('only the styles that draw ratings get the section', () {
    expect(
      {
        for (final style in MediaBarStyle.values)
          if (style.drawsRatings) style,
      },
      {
        MediaBarStyle.moonfin,
        MediaBarStyle.makd,
        MediaBarStyle.gallery,
        MediaBarStyle.banner,
      },
    );
  });

  Future<AppLocalizations> pumpFor(WidgetTester tester, String mode) async {
    await prefs.set(UserPreferences.mediaBarMode, mode);
    tester.view.physicalSize = const Size(1200, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.buildTheme(ThemeRegistry.active),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const MediaBarSettingsScreen(),
      ),
    );
    await tester.pumpAndSettle();
    return AppLocalizations.delegate.load(const Locale('en'));
  }

  testWidgets('Moonfin shows all four ratings settings', (tester) async {
    final l10n = await pumpFor(tester, UserPreferences.mediaBarModeMoonfin);
    expect(find.text(l10n.additionalRatings), findsOneWidget);
    expect(find.text(l10n.ratingSources), findsOneWidget);
    expect(find.text(l10n.ratingLabels), findsOneWidget);
    expect(find.text(l10n.ratingBadges), findsOneWidget);
    expect(find.text(l10n.episodeRatings), findsNothing);
  });

  testWidgets('Banner hides the switches it ignores', (tester) async {
    final l10n = await pumpFor(tester, UserPreferences.mediaBarModeBanner);
    expect(find.text(l10n.ratingSources), findsOneWidget);
    expect(find.text(l10n.ratingLabels), findsNothing);
    expect(find.text(l10n.ratingBadges), findsNothing);
  });

  testWidgets('MakD hides the switches it ignores', (tester) async {
    final l10n = await pumpFor(tester, UserPreferences.mediaBarModeMakd);
    expect(find.text(l10n.ratingSources), findsOneWidget);
    expect(find.text(l10n.ratingLabels), findsNothing);
    expect(find.text(l10n.ratingBadges), findsNothing);
  });

  for (final (mode, layout, shown) in [
    (UserPreferences.mediaBarModeMoonfin, InterfaceLayout.desktop, true),
    (UserPreferences.mediaBarModeBanner, InterfaceLayout.desktop, false),
    (UserPreferences.mediaBarModeBookshelf, InterfaceLayout.desktop, false),
    (UserPreferences.mediaBarModeMakd, InterfaceLayout.desktop, true),
    (UserPreferences.mediaBarModeMakd, InterfaceLayout.phone, false),
    (UserPreferences.mediaBarModeAya, InterfaceLayout.phone, false),
  ]) {
    testWidgets('$mode on ${layout.name} ${shown ? 'shows' : 'hides'} the '
        'trailer settings', (tester) async {
      PlatformDetection.setInterfaceLayout(layout);
      addTearDown(
        () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
      );
      final l10n = await pumpFor(tester, mode);
      await tester.drag(find.byType(ListView).first, const Offset(0, -10000));
      await tester.pumpAndSettle();
      expect(
        find.text(l10n.trailerPreview),
        shown ? findsOneWidget : findsNothing,
      );
    });
  }

  for (final (mode, shown) in [
    (UserPreferences.mediaBarModeMoonfin, true),
    (UserPreferences.mediaBarModeMakd, true),
    (UserPreferences.mediaBarModeBanner, false),
    (UserPreferences.mediaBarModeGallery, false),
    (UserPreferences.mediaBarModeBookshelf, false),
    (UserPreferences.mediaBarModeAya, false),
  ]) {
    testWidgets('$mode ${shown ? 'shows' : 'hides'} the overlay settings', (
      tester,
    ) async {
      final l10n = await pumpFor(tester, mode);
      final found = shown ? findsOneWidget : findsNothing;
      expect(find.text(l10n.mediaBarOverlayColor), found);
      expect(find.text(l10n.mediaBarOverlayOpacity), found);
    });
  }

  testWidgets('an interval synced from Roku or Smart-TV is kept and listed', (
    tester,
  ) async {
    await prefs.set(UserPreferences.mediaBarIntervalMs, 7000);
    final l10n = await pumpFor(tester, UserPreferences.mediaBarModeMoonfin);
    await tester.scrollUntilVisible(
      find.text(l10n.autoAdvanceInterval),
      300,
      scrollable: find.byType(Scrollable).first,
    );

    expect(prefs.get(UserPreferences.mediaBarIntervalMs), 7000);
    expect(find.text(l10n.secondsCount(7)), findsOneWidget);
  });

  testWidgets('Aya has no ratings section', (tester) async {
    final l10n = await pumpFor(tester, UserPreferences.mediaBarModeAya);
    expect(find.text(l10n.ratingSources), findsNothing);
    expect(find.text(l10n.additionalRatings), findsNothing);
  });
}
