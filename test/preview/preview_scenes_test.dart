import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/auth/store/authentication_store.dart';
import 'package:moonfin/data/database/offline_database.dart';
import 'package:moonfin/data/models/home_row.dart';
import 'package:moonfin/data/offline/offline_catalog.dart';
import 'package:moonfin/data/repositories/offline_repository.dart';
import 'package:moonfin/data/services/connectivity_service.dart';
import 'package:moonfin/data/services/pending_rating_store.dart';
import 'package:moonfin/data/services/recent_searches_store.dart';
import 'package:moonfin/data/services/storage_path_service.dart';
import 'package:moonfin/di/modules/app_module.dart';
import 'package:moonfin/di/modules/auth_module.dart';
import 'package:moonfin/di/modules/preference_module.dart';
import 'package:moonfin/di/modules/server_module.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart'
    show NavbarPosition;
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/preview/preview_mode.dart';
import 'package:moonfin/preview/preview_scenes.dart';
import 'package:moonfin/preview/preview_session.dart';
import 'package:moonfin/ui/navigation/app_router.dart';
import 'package:moonfin/ui/screens/browse/book_library_screen.dart';
import 'package:moonfin/ui/screens/browse/library_browse_screen.dart';
import 'package:moonfin/ui/screens/browse/music_library_screen.dart';
import 'package:moonfin/ui/screens/calendar/calendar_screen.dart';
import 'package:moonfin/ui/screens/detail/item_detail_screen.dart';
import 'package:moonfin/ui/screens/home/home_screen.dart';
import 'package:moonfin/ui/screens/home/home_view_model.dart';
import 'package:moonfin/ui/screens/livetv/live_tv_guide_screen.dart';
import 'package:moonfin/ui/screens/search/search_screen.dart';
import 'package:moonfin/ui/screens/seerr/seerr_discover_screen.dart';
import 'package:moonfin/ui/screens/settings/settings_side_panel.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin/ui/widgets/expandable_icon_button.dart';
import 'package:moonfin/ui/widgets/settings/settings_preview_scope.dart';
import 'package:moonfin/ui/widgets/settings/settings_sheet.dart';
import 'package:moonfin/ui/widgets/vertical_bar_column.dart';
import 'package:moonfin/util/device_hinge.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../support/focus_crawler.dart';
import 'sample_server_test.dart' show loadSample;

/// Nothing is playing, and the screens only look.
class _Playback extends Fake implements PlaybackManager {
  @override
  final PlayerState state = PlayerState();

  @override
  final QueueService queueService = QueueService();

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

/// What each scene should put on screen.
const _screens = <String, Type>{
  'home': HomeScreen,
  'details-movie': ItemDetailScreen,
  'details-series': ItemDetailScreen,
  'person': ItemDetailScreen,
  'library-video': LibraryBrowseScreen,
  'library-music': MusicLibraryScreen,
  'library-books': BookLibraryScreen,
  'player': PreviewPlayerScene,
  'search': SearchScreen,
  'livetv': LiveTvGuideScreen,
  'settings': SettingsSidePanel,
  'seerr': SeerrDiscoverScreen,
  'calendar': CalendarScreen,
};

/// A sample title each scene shows once its content has loaded.
const _titles = {
  'person': 'Ada Lane',
  'library-video': 'Night Train',
  'library-books': 'The Quiet Shore',
  'library-music': 'Tide Songs',
  'livetv': 'Morning Tide',
  'search': 'Blue Harbor',
  'calendar': 'Harbor Lights',
};

/// The app's own registrations, minus the native player and the platform
/// probes, with the downloads database in memory.
Future<void> _registerApp() async {
  final getIt = GetIt.instance;
  final store = PreferenceStore();
  await store.init();
  getIt.registerSingleton<DeviceInfo>(
    const DeviceInfo(
      id: 'dev',
      name: 'test',
      appName: 'Moonfin',
      appVersion: '0.0.0',
    ),
  );
  registerPreferenceModule(store);
  getIt.registerLazySingleton(() => RecentSearchesStore(store));
  getIt.registerSingleton(StoragePathService());
  final db = OfflineDatabase(NativeDatabase.memory());
  final repo = OfflineRepository(db);
  getIt
    ..registerSingleton<OfflineDatabase>(db)
    ..registerSingleton<OfflineRepository>(repo)
    ..registerSingleton<OfflineCatalog>(OfflineCatalog(repo))
    ..registerSingleton(PendingRatingStore(store))
    ..registerSingleton(ConnectivityService());
  registerServerModule();
  registerAuthModule();
  await getIt<AuthenticationStore>().init();
  getIt
    ..registerSingleton<PlaybackManager>(_Playback())
    ..registerSingleton(PlaybackArbiter());
  registerAppModule();
}

void main() {
  for (final (profile, layout) in [
    ('tv', InterfaceLayout.tv),
    ('mobile', InterfaceLayout.phone),
  ]) {
    testWidgets('every scene opens on the sample server, $profile', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({});
      // The download engine has no plugin under test, and nothing downloads.
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('com.bbflight.background_downloader'),
        (_) async => null,
      );
      PreviewMode.activate({
        'themePreview': '1',
        'profile': profile,
        'source': 'sample',
      });
      PlatformDetection.setInterfaceLayout(layout);
      if (profile == 'tv') {
        useTvView(tester);
      } else {
        tester.view.physicalSize = const Size(390, 844);
        tester.view.devicePixelRatio = 1;
      }
      addTearDown(() {
        tester.view.reset();
        PreviewMode.reset();
        PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
      });
      // The test font draws every glyph a full em wide, so labels that fit
      // in the app overflow here.
      final reportError = FlutterError.onError;
      FlutterError.onError = (details) {
        if (details.exceptionAsString().contains('overflowed by')) return;
        reportError?.call(details);
      };
      await tester.runAsync(_registerApp);
      Future<void> useNavbar(NavbarPosition position) => tester.runAsync(
        () => GetIt.instance<UserPreferences>().set(
          UserPreferences.navbarPosition,
          position,
        ),
      );
      // The default is worked out once, for whichever profile ran first.
      if (profile == 'mobile') await useNavbar(NavbarPosition.bottom);
      final catalog = await tester.runAsync(
        () => loadSample('test/fixtures/preview/library.json'),
      );
      loadSampleCatalog = () async => catalog!;

      await tester.pumpWidget(
        ProviderScope(
          child: MaterialApp.router(
            theme: AppTheme.buildTheme(ThemeRegistry.active),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (context, child) => DeviceHingeScope(
              child: profile == 'tv' ? tvAppBuilder(context, child) : child!,
            ),
            routerConfig: appRouter,
          ),
        ),
      );
      // The startup screen signs in to the sample server and opens Home.
      for (var i = 0; i < 20 && find.byType(HomeScreen).evaluate().isEmpty; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 50)));
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(find.byType(HomeScreen), findsOneWidget);

      final scenes = (await tester.runAsync(
        () => PreviewScenes.resolve(sample: true),
      ))!;
      expect(scenes.available, PreviewScenes.ids);

      Future<void> open(String scene) async {
        final opening = scenes.open(appRouter, scene);
        for (var i = 0; i < 8; i++) {
          await tester.pump(const Duration(milliseconds: 100));
        }
        await opening;
        await tester.pump(const Duration(milliseconds: 500));
      }

      for (final scene in scenes.available) {
        await open(scene);
        expect(
          find.byType(_screens[scene]!),
          findsWidgets,
          reason: '$scene should show ${_screens[scene]}',
        );
        if (_titles[scene] case final title?) {
          expect(find.textContaining(title), findsWidgets, reason: scene);
        }
        expect(tester.takeException(), isNull, reason: scene);
        if (scene == 'seerr' && profile == 'mobile') {
          // The buttons share the back button's line, with no room left over
          // for a navbar that sits along the bottom.
          Rect icon(IconData data) => tester.getRect(
            find.descendant(
              of: find.byType(SeerrDiscoverScreen),
              matching: find.byIcon(data),
            ),
          );
          expect(
            icon(Icons.move_to_inbox_outlined).center.dy,
            closeTo(icon(Icons.arrow_back).center.dy, 4),
          );
          // The other navbars keep buttons of their own in that corner, so
          // Discover's stay below them.
          for (final position in [NavbarPosition.left, NavbarPosition.top]) {
            await useNavbar(position);
            await open(scene);
            expect(
              icon(Icons.move_to_inbox_outlined).top,
              greaterThan(icon(Icons.arrow_back).bottom),
              reason: '$position',
            );
          }
          await useNavbar(NavbarPosition.bottom);
        }
      }

      // A scene opened again builds afresh, so a setting it reads once shows.
      Future<State> openGuide() async {
        await open('livetv');
        return tester.state(find.byType(LiveTvGuideScreen));
      }

      final guide = await openGuide();
      expect(await openGuide(), isNot(same(guide)));
      expect(tester.takeException(), isNull);

      if (profile == 'tv') {
        await open('settings');
        Future<String> pageAfter(LogicalKeyboardKey key) async {
          await tester.sendKeyEvent(key);
          await tester.pump(const Duration(milliseconds: 20));
          await tester.pump(const Duration(milliseconds: 20));
          return tester
              .widget<SettingsPreviewPath>(find.byType(SettingsPreviewPath))
              .path
              .single;
        }

        // A page waits for the pill to rest, unless Down asks for it first.
        expect(await pageAfter(LogicalKeyboardKey.arrowRight), 'Account');
        expect(await pageAfter(LogicalKeyboardKey.arrowRight), 'Account');
        expect(await pageAfter(LogicalKeyboardKey.arrowDown), 'Appearance');
        expect(await pageAfter(LogicalKeyboardKey.arrowUp), 'Appearance');
        expect(await pageAfter(LogicalKeyboardKey.arrowRight), 'Appearance');
        await tester.pump(const Duration(milliseconds: 150));
        expect(await pageAfter(LogicalKeyboardKey.arrowRight), 'Playback');
        expect(tester.takeException(), isNull);

        String? focused() => FocusManager.instance.primaryFocus?.debugLabel;
        Future<String?> press(LogicalKeyboardKey key, [int times = 1]) async {
          for (var i = 0; i < times; i++) {
            await tester.sendKeyEvent(key);
            await settleFocus(tester);
          }
          return focused();
        }

        Future<String?> back() async {
          await tester.binding.handlePopRoute();
          await settleFocus(tester);
          return focused();
        }

        const right = LogicalKeyboardKey.arrowRight;
        const left = LogicalKeyboardKey.arrowLeft;
        const down = LogicalKeyboardKey.arrowDown;
        const up = LogicalKeyboardKey.arrowUp;

        // The list, the scenes and the button beside them, there and back.
        await press(down, 2);
        final tile = FocusManager.instance.primaryFocus;
        expect(await press(right), 'SettingsPreviewScenes');
        expect(await press(left), tile?.debugLabel);
        expect(FocusManager.instance.primaryFocus, tile);
        expect(await press(right, 8), 'SettingsHideButton');

        // Back shows hidden settings again before it goes anywhere.
        expect(find.text('Hide settings'), findsOneWidget);
        await press(LogicalKeyboardKey.enter);
        expect(find.text('Show settings'), findsOneWidget);
        expect(await back(), 'SettingsHideButton');
        expect(find.text('Hide settings'), findsOneWidget);
        await back();
        expect(FocusManager.instance.primaryFocus, tile);

        expect(await press(up, 2), 'SettingsCategories');
        expect(await press(up), 'SettingsSearchField');
        expect(await press(down), 'SettingsCategories');
        // Seerr's page has nothing to focus without its plugin, and the keys
        // still lead out of it.
        await press(right);
        await press(down);
        await press(LogicalKeyboardKey.enter);
        expect(FocusManager.instance.primaryFocus, isA<FocusScopeNode>());
        expect(await press(right), 'SettingsPreviewScenes');
        await back();
        expect(await press(up), 'SettingsCategories');
        await back();

        // Past Integrations and About.
        expect(await press(right, 2), 'SettingsPreviewScenes');
        expect(await back(), 'SettingsCategories');
        expect(tester.takeException(), isNull);

        // Back leaves the Recently Added rows alone, and the Home button loads
        // them again.
        await open('home');
        Future<HomeRow> latestAfter(void Function() leave) async {
          appRouter.push(scenes.routes['details-movie']!);
          await tester.pump(const Duration(seconds: 1));
          leave();
          for (var i = 0; i < 10; i++) {
            await tester.pump(const Duration(milliseconds: 100));
          }
          expect(find.byType(ItemDetailScreen), findsNothing);
          return GetIt.instance<HomeViewModel>().rows.firstWhere(
            (row) => row.rowType == HomeRowType.latestMedia,
          );
        }

        final latest = await latestAfter(appRouter.pop);
        expect(await latestAfter(appRouter.pop), same(latest));
        // The navbar of the page on top is hidden until focus moves up to it.
        final homeButtons = find.byKey(
          const ValueKey('toolbar_home'),
          skipOffstage: false,
        );
        final reloaded = await latestAfter(
          () => tester
              .widget<ExpandableIconButton>(homeButtons.last)
              .onPressed(),
        );
        expect(reloaded, isNot(same(latest)));
        expect(tester.takeException(), isNull);
      } else {
        await open('settings');
        final sheet = find.byType(SettingsSheet);
        final before = tester.getSize(sheet).height;
        await tester.tap(find.text('Appearance'));
        await tester.pump();
        expect(
          tester
              .widget<SettingsPreviewPath>(find.byType(SettingsPreviewPath))
              .path,
          ['Appearance'],
        );
        await tester.timedDragFrom(
          tester.getTopLeft(sheet) + const Offset(195, 10),
          const Offset(0, -200),
          const Duration(seconds: 1),
        );
        await tester.pump(const Duration(milliseconds: 500));
        expect(tester.getSize(sheet).height, closeTo(before + 200, 30));

        // The list reaches down to the keyboard, and no less.
        await tester.tap(
          find.descendant(of: sheet, matching: find.byIcon(Icons.search)),
        );
        tester.view.viewInsets = const FakeViewPadding(bottom: 300);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 500));
        expect(
          tester
              .getRect(
                find
                    .descendant(of: sheet, matching: find.byType(ListView))
                    .first,
              )
              .bottom,
          closeTo(844 - 300, 1),
        );
        tester.view.resetViewInsets();
        await tester.pump();

        // A status bar column takes the sheet's buttons, and the sheet stays.
        final sheetElement = tester.element(sheet);
        DeviceHinge.debugVerticalBar = const VerticalBar(
          edge: VerticalBarEdge.right,
          items: Rect.fromLTRB(334, 120, 382, 600),
        );
        addTearDown(() => DeviceHinge.debugVerticalBar = null);
        await tester.pump();
        final column = find.byType(VerticalBarColumn);
        expect(
          find.descendant(of: column, matching: find.byIcon(Icons.close)),
          findsOneWidget,
        );
        expect(
          find.descendant(of: sheet, matching: find.byIcon(Icons.close)),
          findsNothing,
        );
        // Search is still open, so only Close is there.
        expect(
          find.descendant(of: column, matching: find.byIcon(Icons.search)),
          findsNothing,
        );
        expect(tester.element(sheet), same(sheetElement));
        await tester.tap(
          find.descendant(
            of: sheet,
            matching: find.byIcon(Icons.keyboard_arrow_up),
          ),
        );
        await tester.pump();
        expect(
          find.descendant(of: column, matching: find.byIcon(Icons.search)),
          findsOneWidget,
        );
        DeviceHinge.debugVerticalBar = null;
        await tester.pump();
        expect(tester.takeException(), isNull);
      }

      // Lets the screens' own timers run out before the tree goes.
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(minutes: 1));
      await tester.runAsync(() => GetIt.instance<OfflineDatabase>().close());
      // Disposes the screensaver's idle timer with everything else.
      await GetIt.instance.reset();
      FlutterError.onError = reportError;
    });
  }
}
