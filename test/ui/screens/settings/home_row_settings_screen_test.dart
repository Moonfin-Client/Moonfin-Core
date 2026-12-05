import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/home_rows.dart';
import 'package:moonfin/preference/home_section_config.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/settings/home_row_settings_screen.dart';
import 'package:moonfin/ui/screens/settings/live_preview/preview_row_options_home.dart';
import 'package:moonfin/ui/widgets/settings/settings_preview_scope.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:shared_preferences/shared_preferences.dart';

HomeSectionConfig _row(HomeSectionType type) => HomeSectionConfig(type: type);

class _MockSyncService extends Mock implements PluginSyncService {}

void main() {
  late UserPreferences prefs;

  setUp(() async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    await prefs.setHomeRows(
      const HomeRowsSettings(allType: HomeRowKind.modern, allDetails: true),
    );
    GetIt.instance.registerSingleton<UserPreferences>(prefs);
    final sync = _MockSyncService();
    when(() => sync.pluginAvailable).thenReturn(false);
    GetIt.instance.registerSingleton<PluginSyncService>(sync);
  });

  tearDown(() async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
    await GetIt.instance.reset();
  });

  Future<void> pump(
    WidgetTester tester,
    HomeSectionType section, {
    SettingsPreviewController? controller,
  }) async {
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    Widget page = HomeRowSettingsScreen(
      section: HomeSectionConfig(type: section),
      title: 'Row',
    );
    if (controller != null) {
      page = SettingsPreviewScope(controller: controller, child: page);
    }
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: page,
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('a type picked on a row page is that row\'s alone', (
    tester,
  ) async {
    await pump(tester, HomeSectionType.resume);
    expect(find.text('Details'), findsNothing);

    await tester.tap(find.text('Carousel'));
    await tester.pumpAndSettle();

    final rows = prefs.homeRowsSettings;
    expect(rows.kindFor(_row(HomeSectionType.resume)), HomeRowKind.carousel);
    expect(rows.kindFor(_row(HomeSectionType.nextUp)), HomeRowKind.modern);
    expect(rows.allType, HomeRowKind.modern);
    // A row with a type of its own gets its own Details switch.
    expect(find.text('Details'), findsOneWidget);
  });

  testWidgets('picking Carousel turns its details on, as without them it '
      'draws like Modern', (tester) async {
    await prefs.setHomeRows(
      const HomeRowsSettings(allType: HomeRowKind.modern, allDetails: false),
    );
    await pump(tester, HomeSectionType.resume);

    await tester.tap(find.text('Carousel'));
    await tester.pumpAndSettle();

    final rows = prefs.homeRowsSettings;
    expect(rows.kindFor(_row(HomeSectionType.resume)), HomeRowKind.carousel);
    expect(rows.detailsFor(_row(HomeSectionType.resume)), isTrue);
    expect(rows.allDetails, isFalse);
  });

  testWidgets('All rows set to Carousel turns its details on too', (
    tester,
  ) async {
    await prefs.setHomeRows(
      const HomeRowsSettings(allType: HomeRowKind.modern, allDetails: false),
    );
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: ListView(children: const [HomeRowsAllTiles()])),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Row Type'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Carousel').last);
    await tester.pumpAndSettle();

    final rows = prefs.homeRowsSettings;
    expect(rows.allType, HomeRowKind.carousel);
    expect(rows.allDetails, isTrue);
  });

  testWidgets('following All rows again drops the row\'s details and keeps '
      'its image type', (tester) async {
    await prefs.setHomeRows(
      prefs.homeRowsSettings.withRow(
        _row(HomeSectionType.resume),
        const HomeRowEntry(
          type: HomeRowKind.classic,
          details: false,
          imageType: ImageType.thumb,
        ),
      ),
    );
    await pump(tester, HomeSectionType.resume);

    await tester.tap(find.text('Follow All rows'));
    await tester.pumpAndSettle();

    final entry = prefs.homeRowsSettings.entryFor(_row(HomeSectionType.resume));
    expect(entry.type, isNull);
    expect(entry.details, isNull);
    expect(entry.imageType, ImageType.thumb);
  });

  testWidgets('picking the image type All rows shows clears it on rows '
      'that follow', (tester) async {
    await prefs.setHomeRows(
      const HomeRowsSettings(
        allType: HomeRowKind.classic,
        allDetails: true,
      ).withRow(
        _row(HomeSectionType.resume),
        const HomeRowEntry(imageType: ImageType.thumb),
      ),
    );
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: ListView(children: const [HomeRowsAllTiles()])),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Image Type'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Poster').last);
    await tester.pumpAndSettle();

    final rows = prefs.homeRowsSettings;
    expect(rows.entryFor(_row(HomeSectionType.resume)).imageType, isNull);
    expect(rows.imageTypeFor(_row(HomeSectionType.resume)), ImageType.poster);
  });

  testWidgets('a type under the pointer is tried in the preview until the '
      'page closes', (tester) async {
    final controller = SettingsPreviewController();
    addTearDown(controller.dispose);
    await pump(tester, HomeSectionType.resume, controller: controller);
    final key = homeRowsPreviewKey(_row(HomeSectionType.resume), 'type');

    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    addTearDown(mouse.removePointer);
    await mouse.addPointer(location: Offset.zero);
    await mouse.moveTo(tester.getCenter(find.text('Carousel')));
    await tester.pumpAndSettle();

    expect(controller.focused?.prefKey, key);
    final tried = controller.tryingValue(key) as HomeRowsSettings;
    expect(tried.kindFor(_row(HomeSectionType.resume)), HomeRowKind.carousel);
    expect(controller.tryingIndex(key), 1);
    // Nothing is saved until it's picked.
    expect(
      prefs.homeRowsSettings.entryFor(_row(HomeSectionType.resume)).type,
      isNull,
    );

    await tester.pumpWidget(const SizedBox());
    expect(controller.isTrying(key), isFalse);
    await tester.pump(SettingsPreviewController.focusRest);
  });

  testWidgets('a music row offers no Carousel and says why', (tester) async {
    await pump(tester, HomeSectionType.audioAlbums);

    expect(find.text('Carousel'), findsNothing);
    expect(find.text('Modern'), findsOneWidget);
    expect(
      find.textContaining('Music rows keep square covers'),
      findsOneWidget,
    );
  });

  testWidgets('a wide artwork row offers no Carousel, and only Classic has '
      'its details', (tester) async {
    await pump(tester, HomeSectionType.seerrMovieGenres);
    expect(find.text('Carousel'), findsNothing);

    await tester.tap(find.text('Modern'));
    await tester.pumpAndSettle();
    expect(find.text('Details'), findsNothing);

    await tester.tap(find.text('Classic'));
    await tester.pumpAndSettle();
    expect(find.text('Details'), findsOneWidget);
    // Genre cards draw the same artwork whatever the image type.
    expect(find.text('Image Type'), findsNothing);
  });

  testWidgets('a music row says it follows All rows as Modern when All rows '
      'is Carousel', (tester) async {
    await prefs.setHomeRows(
      const HomeRowsSettings(allType: HomeRowKind.carousel, allDetails: true),
    );
    await pump(tester, HomeSectionType.audioAlbums);

    expect(find.textContaining('Modern right now'), findsOneWidget);
    expect(find.textContaining('Carousel right now'), findsNothing);
  });

  testWidgets('Next Up merged into Continue Watching says so and keeps its '
      'look settings out of reach', (tester) async {
    await prefs.set(UserPreferences.mergeContinueWatchingNextUp, true);
    await pump(tester, HomeSectionType.nextUp);

    expect(
      find.textContaining('Merged with Continue Watching'),
      findsOneWidget,
    );
    expect(
      homeRowTypeLine(
        _row(HomeSectionType.nextUp),
        prefs.homeRowsSettings,
        lookupAppLocalizations(const Locale('en')),
      ),
      startsWith('Merged with Continue Watching'),
    );

    await tester.tap(find.text('Classic'), warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(prefs.homeRowsSettings.followsAll(_row(HomeSectionType.nextUp)), isTrue);
  });

  testWidgets('on TV, merged Next Up\'s page starts on Show on Home', (
    tester,
  ) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    await prefs.set(UserPreferences.mergeContinueWatchingNextUp, true);
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: HomeRowSettingsScreen(
          section: _row(HomeSectionType.nextUp),
          title: 'Row',
          shownOnHome: true,
          onShownOnHomeChanged: (_) {},
        ),
      ),
    );
    await tester.pumpAndSettle();

    final focused = FocusManager.instance.primaryFocus?.context;
    expect(focused?.findAncestorWidgetOfExactType<SwitchListTile>(), isNotNull);
  });
}
