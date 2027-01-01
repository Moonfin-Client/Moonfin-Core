import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/repositories/item_mutation_repository.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/background_service.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/row_data_source.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart'
    show
        BookLibraryStyle,
        LibraryGroupBy,
        LibraryStyle,
        MusicLibraryStyle,
        NavbarPosition;
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/browse/book_library_screen.dart';
import 'package:moonfin/ui/screens/browse/library_browse_screen.dart';
import 'package:moonfin/ui/screens/browse/music_library_screen.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin/ui/widgets/left_sidebar.dart';
import 'package:moonfin/ui/widgets/top_toolbar.dart';
import 'package:moonfin/util/device_hinge.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../support/focus_crawler.dart';
import '../screens/browse/book_category_test_harness.dart';
import '../widgets/bottom_nav/bottom_nav_fakes.dart';

class _MockClient extends Mock implements MediaServerClient {}

class _MockClientFactory extends Mock implements MediaServerClientFactory {}

class _MockPluginSync extends Mock implements PluginSyncService {}

/// A movie library of six titles.
class _MoviesItemsApi extends Fake implements ItemsApi {
  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName == #getItem) {
      return Future.value(const {
        'Id': 'lib-1',
        'Name': 'Movies',
        'Type': 'CollectionFolder',
        'CollectionType': 'movies',
      });
    }
    return Future.value({
      'Items': [
        for (var i = 0; i < 6; i++)
          {
            'Id': 'movie-$i',
            'Name': 'Movie $i',
            'Type': 'Movie',
            'ServerId': 'server',
            'ProductionYear': 2000 + i,
            'UserData': {'Played': false, 'IsFavorite': false},
          },
      ],
      'TotalRecordCount': 6,
    });
  }
}

class _MockImageApi extends Mock implements ImageApi {}

class _FakeMutations extends Fake implements ItemMutationRepository {}

class _FakeBackgroundService extends Fake implements BackgroundService {
  @override
  Stream<String?> get backgroundStream => const Stream.empty();

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

/// One song for every query, as music_library_screen_test answers, so every
/// section shows.
class _OneSongItemsApi extends Fake implements ItemsApi {
  @override
  dynamic noSuchMethod(Invocation invocation) {
    final types = invocation.namedArguments[#includeItemTypes];
    if (types is List && types.contains('Playlist')) {
      return Future.value(const {
        'Items': [
          {
            'Id': 'playlist-1',
            'Name': '2000s Road Trip',
            'Type': 'Playlist',
            'MediaType': 'Audio',
            'ChildCount': 41,
          },
        ],
        'TotalRecordCount': 1,
      });
    }
    if (invocation.memberName == #getItem) {
      return Future.value(
        invocation.positionalArguments.first == 'album-1'
            ? const {
                'Id': 'album-1',
                'Name': 'A Rush of Blood to the Head',
                'Type': 'MusicAlbum',
                'ProductionYear': 2002,
                'UserData': {'IsFavorite': false},
              }
            : const {'Id': 'lib-1', 'Name': 'Music'},
      );
    }
    return Future.value(const {
      'Items': [
        {
          'Id': 'song-1',
          'Name': 'Clocks',
          'Type': 'Audio',
          'ServerId': 'server',
          'AlbumId': 'album-1',
          'Album': 'A Rush of Blood to the Head',
          'Artists': ['Coldplay'],
          'RunTimeTicks': 3070000000,
        },
      ],
      'TotalRecordCount': 1,
    });
  }
}

/// [screen] pushed over a home route, on a TV, under [themeId].
Future<void> _pumpLibrary(
  WidgetTester tester,
  String themeId,
  Widget screen,
) async {
  useTvView(tester);
  ThemeRegistry.setActiveById(themeId);
  final router = GoRouter(
    initialLocation: '/library',
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) => const SizedBox.shrink(),
        routes: [GoRoute(path: 'library', builder: (_, _) => screen)],
      ),
    ],
    errorBuilder: (_, state) => Scaffold(body: Text(state.uri.toString())),
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    MaterialApp.router(
      theme: AppTheme.buildTheme(ThemeRegistry.active),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: tvAppBuilder,
      routerConfig: router,
    ),
  );
  await tester.pump(const Duration(seconds: 2));
  await settleFocus(tester);
}

/// Crawls [screen] under [themeId], then checks Back from a fresh copy.
Future<void> _crawlAndLeave(
  WidgetTester tester,
  String themeId,
  Widget screen,
) async {
  Future<void> pump() => _pumpLibrary(tester, themeId, screen);

  await pump();
  final found = find.byWidget(screen);
  final problems = await crawlFocus(
    tester,
    screen: found,
    repump: pump,
    // The nav chrome has crawls of its own. Jumping back into its stateful
    // bar here loses track of later buttons a straight path does reach.
    isTarget: (node) {
      var chrome = false;
      node.context?.visitAncestorElements((element) {
        chrome = element.widget is TopToolbar || element.widget is LeftSidebar;
        return !chrome;
      });
      return !chrome;
    },
  );
  expect(problems, isEmpty, reason: problems.join('\n'));
  await pump();
  await expectBackPops(tester, found, from: FocusManager.instance.primaryFocus);
}

void main() {
  group('book library', () {
    late UserPreferences prefs;

    setUp(() async {
      prefs = await setUpBookScreens(FakeBookLibrary());
      // Discover reaches Open Library and LibriVox over the network.
      await prefs.set(UserPreferences.showBookDiscoverTab, false);
      await prefs.set(UserPreferences.navbarPosition, NavbarPosition.top);
    });

    tearDown(tearDownBookScreens);

    for (final themeId in ThemeRegistry.builtInIds) {
      for (final style in BookLibraryStyle.values) {
        testWidgets(
          '${style.name} under $themeId',
          (tester) async {
            await prefs.set(UserPreferences.bookLibraryStyle, style);
            await _crawlAndLeave(
              tester,
              themeId,
              const BookLibraryScreen(
                libraryId: 'lib-1',
                collectionType: 'books',
              ),
            );
          },
        );
      }
    }
  });

  group('music library', () {
    late UserPreferences prefs;

    setUp(() async {
      prefs = (await setUpBottomNav()).prefs;
      await prefs.set(UserPreferences.navbarPosition, NavbarPosition.top);
      final client = _MockClient();
      when(() => client.baseUrl).thenReturn('http://server');
      when(() => client.userId).thenReturn('user-1');
      when(() => client.itemsApi).thenReturn(_OneSongItemsApi());
      when(() => client.imageApi).thenReturn(_MockImageApi());
      GetIt.instance
        ..registerSingleton<MediaServerClient>(client)
        ..registerSingleton<RowDataSource>(RowDataSource(client))
        ..registerSingleton<BackgroundService>(_FakeBackgroundService())
        ..registerSingleton<ItemMutationRepository>(_FakeMutations());
    });

    tearDown(tearDownBottomNav);

    for (final themeId in ThemeRegistry.builtInIds) {
      for (final style in MusicLibraryStyle.values) {
        testWidgets(
          '${style.name} under $themeId',
          (tester) async {
            await prefs.set(UserPreferences.musicLibraryStyle, style);
            await _crawlAndLeave(
              tester,
              themeId,
              const MusicLibraryScreen(libraryId: 'lib-1'),
            );
          },
        );
      }
    }
  });
  group('video library', () {
    late UserPreferences prefs;

    setUp(() async {
      prefs = (await setUpBottomNav()).prefs;
      await prefs.set(UserPreferences.navbarPosition, NavbarPosition.top);
      final client = _MockClient();
      when(() => client.baseUrl).thenReturn('http://server');
      when(() => client.userId).thenReturn('user-1');
      when(() => client.serverType).thenReturn(ServerType.jellyfin);
      when(() => client.itemsApi).thenReturn(_MoviesItemsApi());
      when(() => client.imageApi).thenReturn(_MockImageApi());
      final factory = _MockClientFactory();
      when(() => factory.clientForServerOrActive(any())).thenReturn(client);
      final plugin = _MockPluginSync();
      when(() => plugin.seerrAvailable).thenReturn(false);
      when(() => plugin.pluginAvailable).thenReturn(false);
      when(() => plugin.calendarAvailable).thenReturn(false);
      final tmdb = TmdbRepository(client);
      GetIt.instance
        ..unregister<PluginSyncService>()
        ..registerSingleton<PluginSyncService>(plugin)
        ..unregister<MediaServerClientFactory>()
        ..registerSingleton<MediaServerClientFactory>(factory)
        ..registerSingleton<MediaServerClient>(client)
        ..registerSingleton<MdbListRepository>(MdbListRepository(client, tmdb))
        ..registerSingleton<RowDataSource>(RowDataSource(client))
        ..registerSingleton<BackgroundService>(_FakeBackgroundService());
    });

    tearDown(tearDownBottomNav);

    for (final style in [LibraryStyle.modern, LibraryStyle.docked]) {
      testWidgets('${style.name} header puts its buttons in the Duo column', (
        tester,
      ) async {
        const column = Rect.fromLTRB(562, 233, 639, 973);
        await prefs.set(UserPreferences.libraryStyle, style);
        usePhoneView(tester, size: const Size(669, 973));
        DeviceHinge.debugVerticalBar = const VerticalBar(
          edge: VerticalBarEdge.right,
          items: column,
        );
        addTearDown(() => DeviceHinge.debugVerticalBar = null);
        await tester.pumpWidget(
          MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const LibraryBrowseScreen(libraryId: 'lib-1'),
          ),
        );
        await tester.pump(const Duration(seconds: 2));

        final back = find.byIcon(Icons.arrow_back);
        expect(back, findsOneWidget);
        expect(tester.getCenter(back).dx, column.center.dx);
        final display = find.byIcon(Icons.settings);
        if (style == LibraryStyle.modern) {
          expect(display, findsOneWidget);
          expect(tester.getCenter(display).dx, column.center.dx);
          expect(
            tester.getCenter(display).dy,
            greaterThan(tester.getCenter(back).dy),
          );
        } else {
          expect(display, findsNothing);
        }
      });
    }

    testWidgets('classic header stacks its buttons in the Duo column', (
      tester,
    ) async {
      const column = Rect.fromLTRB(562, 233, 639, 973);
      await prefs.set(UserPreferences.libraryStyle, LibraryStyle.classic);
      usePhoneView(tester, size: const Size(669, 973));
      DeviceHinge.debugVerticalBar = const VerticalBar(
        edge: VerticalBarEdge.right,
        items: column,
      );
      addTearDown(() => DeviceHinge.debugVerticalBar = null);
      await tester.pumpWidget(
        DeviceHingeScope(
          child: MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const LibraryBrowseScreen(libraryId: 'lib-1'),
          ),
        ),
      );
      await tester.pump(const Duration(seconds: 2));

      final back = tester.getCenter(find.byIcon(Icons.arrow_back));
      final sort = tester.getCenter(find.byIcon(Icons.sort));
      expect(back.dx, column.center.dx);
      expect(back.dy, column.top + 24);
      expect(sort.dx, column.center.dx);
      expect(sort.dy, greaterThan(back.dy));

      DeviceHinge.debugVerticalBar = null;
      await tester.pump();
      expect(tester.getCenter(find.byIcon(Icons.arrow_back)).dy, lessThan(233));
      expect(
        tester.getCenter(find.byIcon(Icons.arrow_back)).dx,
        lessThan(column.left),
      );
    });

    for (final themeId in ThemeRegistry.builtInIds) {
      for (final style in LibraryStyle.values) {
        testWidgets('${style.name} under $themeId', (tester) async {
          await prefs.set(UserPreferences.libraryStyle, style);
          await _crawlAndLeave(
            tester,
            themeId,
            const LibraryBrowseScreen(libraryId: 'lib-1'),
          );
        });
      }
    }

    // Docked has nothing above the grid but the group chips, so it has to hand
    // focus to them itself.
    for (final style in LibraryStyle.values) {
      testWidgets('${style.name} grouped by decade', (tester) async {
        await prefs.set(UserPreferences.libraryStyle, style);
        await prefs.set(
          UserPreferences.libraryGroupBy('lib-1'),
          LibraryGroupBy.decade,
        );
        await _crawlAndLeave(
          tester,
          ThemeRegistry.builtInIds.first,
          const LibraryBrowseScreen(libraryId: 'lib-1'),
        );
      });
    }
  });
}
