import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_library.dart';
import 'package:moonfin/data/models/media_bar_slide_item.dart';
import 'package:moonfin/data/repositories/user_views_repository.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/settings/live_preview/settings_live_preview.dart';
import 'package:moonfin/ui/screens/setup/setup_wizard_previews.dart';
import 'package:moonfin/ui/widgets/settings/settings_preview_scope.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/preview_screen.dart';

class _Views extends Mock implements UserViewsRepository {}

/// Items with no artwork URLs, so every image resolves to the placeholder and
/// nothing touches the network. The layout code runs exactly the same either
/// way, which is what these tests are for.
List<MediaBarSlideItem> _fakeItems() => [
  for (var i = 0; i < 4; i++)
    MediaBarSlideItem(
      itemId: 'item$i',
      serverId: 'server',
      title: 'Sample Title $i',
      overview:
          'A long enough overview to wrap across a couple of lines in '
          'the preview and exercise the text layout paths.',
      officialRating: 'PG-13',
      year: 2020 + i,
      genres: const ['Action', 'Drama'],
      runtime: const Duration(hours: 1, minutes: 52),
      communityRating: 7.8,
    ),
];

const _mediaBarModes = [
  UserPreferences.mediaBarModeMoonfin,
  UserPreferences.mediaBarModeMakd,
  UserPreferences.mediaBarModeBookshelf,
  UserPreferences.mediaBarModeGallery,
  UserPreferences.mediaBarModeBanner,
  UserPreferences.mediaBarModeAya,
  UserPreferences.mediaBarModeOff,
];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'pref_last_server_id': 'http://server',
      'pref_last_user_id': 'user',
    });
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
  });

  tearDown(() async {
    SetupPreviewData.debugOverride = null;
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
    debugDefaultTargetPlatformOverride = null;
    await GetIt.instance.unregister<UserPreferences>();
  });

  test('loading the same libraries again redraws nothing', () async {
    AggregatedLibrary library(String name) => AggregatedLibrary(
      id: 'id',
      name: name,
      collectionType: 'movies',
      serverId: 'server',
    );
    final views = _Views();
    GetIt.instance.registerSingleton<UserViewsRepository>(views);
    addTearDown(() => GetIt.instance.unregister<UserViewsRepository>());
    addTearDown(() => SetupPreviewData.libraries.value = const []);
    var redraws = 0;
    void count() => redraws++;
    SetupPreviewData.libraries.addListener(count);
    addTearDown(() => SetupPreviewData.libraries.removeListener(count));

    when(views.getUserViews).thenAnswer((_) async => [library('Films')]);
    await SetupPreviewData.loadLibraries();
    await SetupPreviewData.loadLibraries();
    expect(redraws, 1);

    when(views.getUserViews).thenAnswer((_) async => [library('Movies')]);
    await SetupPreviewData.loadLibraries();
    expect(redraws, 2);
  });

  Future<void> pumpPreview(WidgetTester tester, Widget preview) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Center(child: SizedBox(width: 320, child: preview)),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
  }

  test('a reload of the bar keeps the titles the previews drew', () {
    List<String> ids(List<MediaBarSlideItem> items) => [
      for (final item in items) item.itemId,
    ];
    MediaBarSlideItem item(String id, {double? rating}) => MediaBarSlideItem(
      itemId: id,
      serverId: 'server',
      title: id,
      communityRating: rating,
    );
    final drawn = _fakeItems();
    // A fresh random pick that still has one drawn title, now with a rating.
    final reloaded = [
      item('item3', rating: 9.1),
      for (var i = 0; i < 4; i++) item('new-item$i'),
    ];

    final kept = SetupPreviewData.keepDrawn(drawn, reloaded);
    expect(ids(kept), ['item0', 'item1', 'item2', 'item3', 'new-item0']);
    expect(kept[3].communityRating, 9.1);

    // A smaller count cuts from the end, so the lead stays.
    expect(ids(SetupPreviewData.keepDrawn(drawn, reloaded.take(2).toList())), [
      'item0',
      'item1',
    ]);
    expect(ids(SetupPreviewData.keepDrawn(const [], reloaded)), ids(reloaded));
    // Turning the bar off empties it, and the rows still need titles to draw.
    expect(ids(SetupPreviewData.keepDrawn(drawn, const [])), ids(drawn));
  });

  testWidgets('a show in the detail preview follows the Show switch only', (
    tester,
  ) async {
    final prefs = GetIt.instance<UserPreferences>();
    SetupPreviewData.debugOverride = ValueNotifier([
      const MediaBarSlideItem(
        itemId: 'show',
        serverId: 'server',
        title: 'Sample Show',
        overview: 'What the show is about',
        itemType: 'Series',
      ),
    ]);
    await prefs.set(UserPreferences.hideDetailsMediaDescriptionMovie, true);
    await pumpPreview(tester, detailStylePreview(DetailScreenStyle.premiere));
    expect(find.text('What the show is about'), findsOneWidget);

    await prefs.set(UserPreferences.hideDetailsMediaDescriptionShow, true);
    await pumpPreview(tester, detailStylePreview(DetailScreenStyle.premiere));
    expect(find.text('What the show is about'), findsNothing);
  });

  testWidgets('a movie follows the old description switch until its own is set', (
    tester,
  ) async {
    final prefs = GetIt.instance<UserPreferences>();
    SetupPreviewData.debugOverride = ValueNotifier([
      const MediaBarSlideItem(
        itemId: 'film',
        serverId: 'server',
        title: 'Sample Film',
        overview: 'What the film is about',
        itemType: 'Movie',
      ),
    ]);
    await prefs.set(UserPreferences.hideDetailsMediaDescription, true);
    await pumpPreview(tester, detailStylePreview(DetailScreenStyle.premiere));
    expect(find.text('What the film is about'), findsNothing);

    await prefs.set(UserPreferences.hideDetailsMediaDescriptionMovie, false);
    await pumpPreview(tester, detailStylePreview(DetailScreenStyle.premiere));
    expect(find.text('What the film is about'), findsOneWidget);
  });

  testWidgets('an iPad previews at its own size, not a phone\'s', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    // An iPad uses the phone interface on its own wide screen.
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
    expect(PlatformDetection.useMobileUi, isTrue);

    usePreviewScreen(const Size(1024, 1366));
    expect(setupPreviewSize(), const Size(1024, 1366));
    // Playback turns the screen sideways, so the player previews landscape.
    expect(settingsPreviewAspect(SettingsPreviewScene.player), 1366 / 1024);

    usePreviewScreen(const Size(1366, 1024));
    expect(setupPreviewSize(), const Size(1366, 1024));
    expect(settingsPreviewAspect(SettingsPreviewScene.player), 1366 / 1024);

    SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
    await pumpPreview(tester, homeRowsPreview(modern: true));
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('desktop keeps its fixed screens whatever the window', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.linux;
    usePreviewScreen(const Size(1920, 1080));
    PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
    expect(setupPreviewSize(), const Size(1280, 800));
    expect(settingsPreviewAspect(SettingsPreviewScene.player), 1280 / 800);

    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    expect(setupPreviewSize(), const Size(390, 844));
    expect(settingsPreviewAspect(SettingsPreviewScene.player), 844 / 390);
    debugDefaultTargetPlatformOverride = null;
  });

  group('a phone or tablet on its side', () {
    // iOS in the automatic layout, as an iPad or iPhone runs the app.
    void useDevice(Size screen) {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
      usePreviewScreen(screen);
      SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
    }

    for (final (device, screen) in [
      ('an iPad', const Size(1194, 834)),
      ('a phone', const Size(844, 390)),
    ]) {
      testWidgets('$device lays out every detail style', (tester) async {
        useDevice(screen);
        for (final style in DetailScreenStyle.values) {
          await pumpPreview(tester, detailStylePreview(style));
        }
        debugDefaultTargetPlatformOverride = null;
      });
    }

    testWidgets('a native phone previews the player on its side', (
      tester,
    ) async {
      useDevice(const Size(390, 844));
      expect(settingsPreviewAspect(SettingsPreviewScene.player), 844 / 390);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('Modern draws the layout the real page does', (tester) async {
      final l10n = lookupAppLocalizations(const Locale('en'));
      // Only the landscape layout has a More Like This tab beside the others.
      Future<Finder> moreLikeThis(Size screen) async {
        useDevice(screen);
        await pumpPreview(tester, detailStylePreview(DetailScreenStyle.modern));
        return find.text(l10n.moreLikeThis);
      }

      expect(await moreLikeThis(const Size(1194, 834)), findsOneWidget);
      expect(await moreLikeThis(const Size(834, 1194)), findsNothing);
      // A phone on its side keeps its upright canvas and portrait mock.
      expect(await moreLikeThis(const Size(844, 390)), findsNothing);
      expect(setupPreviewSize(), const Size(390, 844));
      debugDefaultTargetPlatformOverride = null;
    });
  });

  for (final layout in [
    InterfaceLayout.tv,
    InterfaceLayout.desktop,
    InterfaceLayout.phone,
  ]) {
    group('$layout', () {
      // The framework verifies the platform override is back to null before
      // tearDown callbacks run, so each test resets it in its own body.
      void setPlatform() {
        debugDefaultTargetPlatformOverride = layout == InterfaceLayout.desktop
            ? TargetPlatform.linux
            : TargetPlatform.android;
        PlatformDetection.setInterfaceLayout(layout);
        usePreviewScreenOf(layout);
      }

      testWidgets('live previews lay out with real items', (tester) async {
        setPlatform();
        SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
        for (final mode in _mediaBarModes) {
          await pumpPreview(tester, mediaBarPreview(mode));
        }
        for (final position in NavbarPosition.values) {
          await pumpPreview(tester, navbarPreview(position));
        }
        for (final style in BottomNavbarStyle.values) {
          await pumpPreview(tester, bottomNavbarStylePreview(style));
        }
        await pumpPreview(tester, homeRowsPreview(modern: false));
        await pumpPreview(tester, homeRowsPreview(modern: true));
        for (final style in DetailScreenStyle.values) {
          await pumpPreview(tester, detailStylePreview(style));
        }
        debugDefaultTargetPlatformOverride = null;
      });

      testWidgets('the screens lay out at the size the real one has', (
        tester,
      ) async {
        setPlatform();
        SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
        // A TV lays out on the canvas TvUiScale gives every panel. A phone
        // lays out at its own screen and a desktop at a typical one.
        final canvas = switch (layout) {
          InterfaceLayout.tv => const Size(1150, 1150 * 1080 / 1920),
          InterfaceLayout.phone => const Size(390, 844),
          _ => const Size(1280, 800),
        };
        expect(setupPreviewSize(), canvas);
        Finder laidOutAt(Size size) => find.byWidgetPredicate(
          (widget) =>
              widget is SizedBox &&
              widget.width == size.width &&
              widget.height == size.height,
        );
        await pumpPreview(tester, homeRowsPreview(modern: false));
        expect(laidOutAt(canvas), findsOneWidget);
        await pumpPreview(tester, detailStylePreview(DetailScreenStyle.modern));
        expect(laidOutAt(canvas), findsOneWidget);
        debugDefaultTargetPlatformOverride = null;
      });

      testWidgets('an empty library falls back to the drawn stand-ins', (
        tester,
      ) async {
        setPlatform();
        SetupPreviewData.debugOverride = ValueNotifier(const []);
        for (final mode in _mediaBarModes) {
          await pumpPreview(tester, mediaBarPreview(mode));
        }
        for (final position in NavbarPosition.values) {
          await pumpPreview(tester, navbarPreview(position));
        }
        for (final style in BottomNavbarStyle.values) {
          await pumpPreview(tester, bottomNavbarStylePreview(style));
        }
        await pumpPreview(tester, homeRowsPreview(modern: false));
        for (final style in DetailScreenStyle.values) {
          await pumpPreview(tester, detailStylePreview(style));
        }
        debugDefaultTargetPlatformOverride = null;
      });
    });
  }
}
