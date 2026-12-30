import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/browse/library_browse_screen.dart';
import 'package:moonfin/ui/screens/browse/library_header_styles.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../support/focus_crawler.dart';
import '../../widgets/bottom_nav/bottom_nav_fakes.dart';

class _MockClient extends Mock implements MediaServerClient {}

class _MockClientFactory extends Mock implements MediaServerClientFactory {}

class _MockPluginSync extends Mock implements PluginSyncService {}

class _MockImageApi extends Mock implements ImageApi {}

class _FakeMutations extends Fake implements ItemMutationRepository {}

class _FakeBackgroundService extends Fake implements BackgroundService {
  @override
  Stream<String?> get backgroundStream => const Stream.empty();

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

const _movies = [
  ('Charade', 1963, ['Comedy', 'Mystery'], false),
  ('Metropolis', 1927, ['Drama', 'Science Fiction'], false),
  ('Night of the Living Dead', 1968, ['Horror'], true),
  ('Nosferatu', 1922, ['Horror', 'Fantasy'], false),
  ('Sherlock Jr.', 1924, ['Comedy', 'Mystery'], false),
  ('The General', 1926, ['Action', 'Comedy'], false),
  ('The Gold Rush', 1925, ['Adventure', 'Comedy'], true),
  ('The Lost World', 1925, ['Adventure', 'Science Fiction'], false),
];

/// Answers the genre, year and played filters the way a server would.
class _LibraryItemsApi extends Fake implements ItemsApi {
  String collectionType = 'movies';
  int pages = 0;

  @override
  Future<QueryFilterValues> getQueryFilters({
    String? parentId,
    List<String>? includeItemTypes,
  }) async => QueryFilterValues(
    genres: {for (final movie in _movies) ...movie.$3}.toList()..sort(),
    years: {for (final movie in _movies) movie.$2}.toList()..sort(),
  );

  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName == #getItem) {
      return Future.value({
        'Id': 'lib-1',
        'Name': 'Movies',
        'Type': 'CollectionFolder',
        'CollectionType': collectionType,
      });
    }
    pages++;
    final args = invocation.namedArguments;
    final genres = args[#genres] as List<String>?;
    final years = args[#years] as List<int>?;
    final filters = args[#filters] as List<String>?;
    final found = [
      for (final (index, (name, year, movieGenres, played)) in _movies.indexed)
        if ((genres == null || movieGenres.any(genres.contains)) &&
            (years == null || years.contains(year)) &&
            !(filters?.contains('IsUnplayed') == true && played))
          {
            'Id': 'movie-$index',
            'Name': name,
            'Type': 'Movie',
            'ServerId': 'server',
            'ProductionYear': year,
            'Genres': movieGenres,
            'UserData': {'Played': played, 'IsFavorite': false},
          },
    ];
    return Future.value({'Items': found, 'TotalRecordCount': found.length});
  }
}

void main() {
  late UserPreferences prefs;
  late _LibraryItemsApi items;
  late GenreKeys keys;

  setUpAll(() => registerFallbackValue(Uri()));

  setUp(() async {
    prefs = (await setUpBottomNav()).prefs;
    await prefs.set(UserPreferences.libraryCardTitles, true);
    items = _LibraryItemsApi();
    keys = GenreKeys(prefs);
    final client = _MockClient();
    when(() => client.baseUrl).thenReturn('http://server');
    when(() => client.userId).thenReturn('user-1');
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    when(() => client.itemsApi).thenReturn(items);
    when(() => client.imageApi).thenReturn(_MockImageApi());
    final factory = _MockClientFactory();
    when(() => factory.clientForServerOrActive(any())).thenReturn(client);
    final plugin = _MockPluginSync();
    when(() => plugin.seerrAvailable).thenReturn(false);
    when(() => plugin.pluginAvailable).thenReturn(false);
    when(() => plugin.calendarAvailable).thenReturn(false);
    GetIt.instance
      ..unregister<PluginSyncService>()
      ..registerSingleton<PluginSyncService>(plugin)
      ..unregister<MediaServerClientFactory>()
      ..registerSingleton<MediaServerClientFactory>(factory)
      ..registerSingleton<MediaServerClient>(client)
      ..registerSingleton<MdbListRepository>(
        MdbListRepository(client, TmdbRepository(client)),
      )
      ..registerSingleton<RowDataSource>(RowDataSource(client))
      ..registerSingleton<BackgroundService>(_FakeBackgroundService());
    if (!GetIt.instance.isRegistered<ItemMutationRepository>()) {
      GetIt.instance.registerSingleton<ItemMutationRepository>(
        _FakeMutations(),
      );
    }
  });

  tearDown(tearDownBottomNav);

  Future<void> pumpLibrary(WidgetTester tester) async {
    final router = GoRouter(
      initialLocation: '/library',
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => const SizedBox.shrink(),
          routes: [
            GoRoute(
              path: 'library',
              builder: (_, _) => const LibraryBrowseScreen(libraryId: 'lib-1'),
            ),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.buildTheme(ThemeRegistry.active),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: PlatformDetection.isTV
            ? tvAppBuilder
            : null,
        routerConfig: router,
      ),
    );
    await tester.pump(const Duration(seconds: 2));
    await settleFocus(tester);
  }

  Finder chip(String label) => find.widgetWithText(LibraryFilterChip, label);

  Future<void> settle(WidgetTester tester) async {
    await tester.pump(const Duration(milliseconds: 400));
    await settleFocus(tester);
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.tap(finder);
    await settle(tester);
  }

  Future<void> press(WidgetTester tester, LogicalKeyboardKey key) async {
    await tester.sendKeyEvent(key);
    await settle(tester);
  }

  String? focused() => FocusManager.instance.primaryFocus?.debugLabel;

  testWidgets('a filter left on from last time shows on its picker', (
    tester,
  ) async {
    useTvView(tester);
    await keys.genres(['Horror']);
    await pumpLibrary(tester);

    expect(find.text('Charade'), findsNothing);
    expect(chip('Genres'), findsNothing);
    expect(chip('Horror'), findsOneWidget);

    await tap(tester, chip('Clear Filters'));

    expect(chip('Horror'), findsNothing);
    expect(chip('Genres'), findsOneWidget);
    expect(chip('Clear Filters'), findsNothing);
    expect(find.text('Charade'), findsOneWidget);
  });

  testWidgets('a filter with no picker of its own gets a chip', (
    tester,
  ) async {
    useTvView(tester);
    await prefs.set(UserPreferences.libraryFavoriteFilter('lib-1'), true);
    await pumpLibrary(tester);

    tester
        .widget<LibraryFilterChip>(chip('Favorites'))
        .focusNode!
        .requestFocus();
    await settle(tester);
    await press(tester, LogicalKeyboardKey.select);

    expect(chip('Favorites'), findsNothing);
    expect(focused(), 'library_filter_chip:all');
  });

  testWidgets('Clear Filters takes off every filter at once', (tester) async {
    useTvView(tester);
    await keys.genres(['Comedy', 'Horror']);
    await keys.years(['1922', '1924']);
    await pumpLibrary(tester);
    expect(find.text('Nosferatu'), findsOneWidget);
    expect(find.text('Charade'), findsNothing);
    expect(chip('Comedy +1'), findsOneWidget);

    await tap(tester, chip('Clear Filters').first);

    expect(find.text('Charade'), findsOneWidget);
    expect(chip('Comedy +1'), findsNothing);
    expect(chip('Years'), findsOneWidget);
  });

  testWidgets('Unwatched is one press and has no second chip', (tester) async {
    useTvView(tester);
    await pumpLibrary(tester);
    expect(find.text('Night of the Living Dead'), findsOneWidget);

    await tap(tester, chip('Unwatched'));

    expect(find.text('Night of the Living Dead'), findsNothing);
    expect(chip('Unwatched'), findsOneWidget);
    expect(chip('Clear Filters'), findsOneWidget);
  });

  testWidgets('the genre picker opens on the first genre and filters', (
    tester,
  ) async {
    useTvView(tester);
    await pumpLibrary(tester);
    await tap(tester, chip('Genres'));

    final first = tester.widget<LibraryFilterChip>(chip('Action'));
    expect(first.focusNode!.hasFocus, isTrue);

    await tap(tester, chip('Horror'));
    await tap(tester, chip('Done'));

    expect(find.text('Charade'), findsNothing);
    expect(find.text('Nosferatu'), findsOneWidget);
    expect(chip('Horror'), findsOneWidget);
  });

  testWidgets('a decade is one choice, one request and one chip', (
    tester,
  ) async {
    useTvView(tester);
    await pumpLibrary(tester);
    await tap(tester, chip('Years'));
    final before = items.pages;

    await tap(tester, chip('1920s'));
    expect(items.pages, before + 1);
    await tap(tester, chip('Done'));

    expect(chip('1920s'), findsOneWidget);
    expect(find.text('Charade'), findsNothing);
    expect(find.text('Metropolis'), findsOneWidget);
  });

  testWidgets('filters that match nothing offer the way out', (tester) async {
    useTvView(tester);
    await keys.genres(['Horror']);
    await keys.years(['1963']);
    await pumpLibrary(tester);
    expect(find.text('No items found'), findsOneWidget);

    tester.widget<LibraryFilterChip>(chip('Filters')).focusNode!.requestFocus();
    await settle(tester);
    await press(tester, LogicalKeyboardKey.arrowDown);
    expect(focused(), 'library_nothing_found_clear');
    await press(tester, LogicalKeyboardKey.select);

    expect(find.text('Charade'), findsOneWidget);
    expect(focused(), 'library_filter_chip:all');
  });

  testWidgets('Up from the grid reaches the filters and Down returns', (
    tester,
  ) async {
    useTvView(tester);
    await pumpLibrary(tester);
    tester.widget<LibraryFilterChip>(chip('Genres')).focusNode!.requestFocus();
    await settle(tester);
    await press(tester, LogicalKeyboardKey.arrowDown);
    expect(focused(), isNot(startsWith('library_filter_chip')));
    await press(tester, LogicalKeyboardKey.arrowUp);
    expect(focused(), 'library_filter_chip:genres');
  });

  testWidgets('a phone counts the filters where they stay in sight', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    addTearDown(
      () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
    );
    await keys.genres(['Comedy']);
    await keys.years(['1922', '1924', '1925', '1926', '1927']);
    await pumpLibrary(tester);
    expect(chip('2'), findsOneWidget);
    expect(tester.getRect(chip('2')).left, lessThan(40));
  });

  testWidgets('Classic names its order in the bar instead of an icon', (
    tester,
  ) async {
    useTvView(tester);
    await pumpLibrary(tester);
    expect(find.byIcon(Icons.sort), findsOneWidget);
    expect(chip('Name'), findsOneWidget);
    await tap(tester, chip('Name'));
    expect(find.text('Date Added'), findsOneWidget);
  });

  testWidgets('a library of another type only shows the bar when filtered', (
    tester,
  ) async {
    useTvView(tester);
    items.collectionType = 'homevideos';
    await pumpLibrary(tester);
    expect(find.byType(LibraryFilterBar), findsNothing);

    await prefs.set(UserPreferences.libraryFavoriteFilter('lib-1'), true);
    await tester.pumpWidget(const SizedBox.shrink());
    await pumpLibrary(tester);
    expect(chip('Favorites'), findsOneWidget);
  });
}

/// Saves filters the way an earlier visit would have.
class GenreKeys {
  GenreKeys(this.prefs);

  final UserPreferences prefs;

  Future<void> genres(List<String> values) =>
      prefs.set(UserPreferences.libraryGenreFilters('lib-1'), values);

  Future<void> years(List<String> values) =>
      prefs.set(UserPreferences.libraryYearFilters('lib-1'), values);
}
