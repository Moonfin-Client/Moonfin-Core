import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/repositories/item_mutation_repository.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/seerr_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/background_service.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/row_data_source.dart';
import 'package:moonfin/data/services/seerr/seerr_api_models.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart' hide AppTheme;
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/browse/library_browse_screen.dart';
import 'package:moonfin/ui/screens/browse/library_header_styles.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin/ui/widgets/media_card.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../support/focus_crawler.dart';
import '../../widgets/bottom_nav/bottom_nav_fakes.dart';

class _MockClient extends Mock implements MediaServerClient {}

class _MockClientFactory extends Mock implements MediaServerClientFactory {}

class _MockPluginSync extends Mock implements PluginSyncService {}

class _MockSeerr extends Mock implements SeerrRepository {}

class _MockSeerrPreferences extends Mock implements SeerrPreferences {}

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
  bool failNewest = false;
  List<Map<String, dynamic>> similar = const [];
  Completer<void>? holdGenres;

  /// Gives the two watched films a genre, a director and a lead in common.
  bool sharedTaste = false;

  List<Map<String, String>> _people(int index) => [
    if (const [2, 6, 0, 5].contains(index))
      {'Id': 'p-1', 'Name': 'Ada Director', 'Type': 'Director'},
    if (const [2, 6, 3].contains(index))
      {'Id': 'p-2', 'Name': 'Leo Lead', 'Type': 'Actor'},
  ];

  @override
  Future<QueryFilterValues> getQueryFilters({
    String? parentId,
    List<String>? includeItemTypes,
  }) async {
    await holdGenres?.future;
    return QueryFilterValues(
    genres: {for (final movie in _movies) ...movie.$3}.toList()..sort(),
    years: {for (final movie in _movies) movie.$2}.toList()..sort(),
  );
  }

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
    if (invocation.memberName == #getSimilarItems) {
      return Future.value({'Items': similar});
    }
    if (failNewest && invocation.namedArguments[#sortBy] == 'DateCreated') {
      return Future<Map<String, dynamic>>.error(Exception('offline'));
    }
    final args = invocation.namedArguments;
    final genres = args[#genres] as List<String>?;
    final years = args[#years] as List<int>?;
    final filters = args[#filters] as List<String>?;
    final ids = args[#ids] as List<String>?;
    final people = args[#personIds] as List<String>?;
    final found = [
      for (final (index, (name, year, movieGenres, played)) in _movies.indexed)
        if ((genres == null || movieGenres.any(genres.contains)) &&
            (ids == null || ids.contains('movie-$index')) &&
            (people == null ||
                _people(index).any((p) => people.contains(p['Id']))) &&
            (years == null || years.contains(year)) &&
            !(filters?.contains('IsUnplayed') == true && played) &&
            !(filters?.contains('IsPlayed') == true && !played))
          {
            'Id': 'movie-$index',
            'Name': name,
            'Type': 'Movie',
            'ServerId': 'server',
            'ProductionYear': year,
            'ProviderIds': {'Tmdb': '${100 + index}'},
            'Genres': [
              // Everything Noir was watched, so Comedy is the one to suggest.
              if (sharedTaste && played) 'Noir',
              ...movieGenres,
              if (sharedTaste && index == 2) 'Comedy',
            ],
            if (sharedTaste) 'People': _people(index),
            if (sharedTaste) 'CommunityRating': 5.0 + index,
            'OfficialRating': movieGenres.contains('Horror') ? 'R' : 'G',
            'UserData': {
              'Played': played,
              'IsFavorite': false,
              // Metropolis, Sherlock Jr. and The Lost World are under way.
              'PlaybackPositionTicks': const [1, 4, 7].contains(index)
                  ? 1000
                  : 0,
            },
          },
    ];
    return Future.value({'Items': found, 'TotalRecordCount': found.length});
  }
}

void main() {
  late UserPreferences prefs;
  late _LibraryItemsApi items;

  setUpAll(() => registerFallbackValue(Uri()));

  setUp(() async {
    prefs = (await setUpBottomNav()).prefs;
    await prefs.set(UserPreferences.libraryCardTitles, true);
    items = _LibraryItemsApi();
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

  Future<AggregatedItem> lastWatched() async =>
      (await GetIt.instance<RowDataSource>().loadLibraryHistory(
        'lib-1',
        'http://server',
        isSeries: false,
      )).first;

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

  Finder button() => find.widgetWithText(LibraryPillButton, 'Suggestions');

  /// Through the full filter list, the one way there is to filter or clear.
  Future<void> filter(WidgetTester tester, List<String> labels) async {
    await tester.tap(find.byIcon(Icons.sort).first);
    await tester.pump(const Duration(seconds: 1));
    Finder inList(String label) => find.descendant(
      of: find.byType(Dialog),
      matching: find.text(label),
    );
    for (final (index, label) in labels.indexed) {
      // The list may open on the section already.
      if (index + 1 < labels.length &&
          inList(labels[index + 1]).evaluate().isNotEmpty) {
        continue;
      }
      final row = inList(label);
      await tester.scrollUntilVisible(
        row,
        120,
        scrollable: find
            .descendant(
              of: find.byType(Dialog),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      await tester.ensureVisible(row.last);
      await tester.pump();
      await tester.tap(row.last);
      await tester.pump(const Duration(milliseconds: 600));
    }
    // Clear Filters closes the list itself.
    if (!labels.contains('Clear Filters')) {
      Navigator.of(tester.element(find.byType(Dialog))).pop();
    }
    await tester.pump(const Duration(seconds: 1));
    await settleFocus(tester);
  }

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

  Future<void> suggest() =>
      prefs.set(UserPreferences.librarySuggestions('lib-1'), true);

  Future<void> focusButton(WidgetTester tester) async {
    tester.widget<LibraryPillButton>(button()).focusNode!.requestFocus();
    await settle(tester);
  }

  testWidgets('Suggestions swaps the grid for rows and back', (tester) async {
    useTvView(tester);
    await pumpLibrary(tester);
    expect(find.text('Recently Added'), findsNothing);

    await tap(tester, button());
    // What was started has its row on Home.
    expect(find.text('Continue Watching'), findsNothing);
    expect(find.text('Recently Added'), findsOneWidget);

    await tap(tester, button());
    expect(find.text('Recently Added'), findsNothing);
    expect(find.text('Charade'), findsOneWidget);
  });

  testWidgets('a remote walks every row down and back up to the button', (
    tester,
  ) async {
    useTvView(tester);
    await suggest();
    await pumpLibrary(tester);
    await focusButton(tester);

    final down = <String>[];
    for (var i = 0; i < 20; i++) {
      await press(tester, LogicalKeyboardKey.arrowDown);
      if (down.isNotEmpty && down.last == focused()) break;
      down.add(focused()!);
    }
    // Added, because you watched twice, unwatched, collections and all eight genres,
    // which load as the focus nears them.
    expect(down, hasLength(13));
    expect(down.first, 'library_suggestion:recentlyAdded:0');
    expect(down.last, startsWith('library_suggestion:genre:'));

    for (final row in down.reversed.skip(1)) {
      await press(tester, LogicalKeyboardKey.arrowUp);
      expect(focused(), row);
    }
    // Anything else the header keeps over the rows comes first.
    for (var i = 0; i < 3 && focused() != 'library_suggestions_button'; i++) {
      await press(tester, LogicalKeyboardKey.arrowUp);
    }
    expect(focused(), 'library_suggestions_button');
  });

  testWidgets('something to start leaves out what was started', (tester) async {
    useTvView(tester);
    await suggest();
    await pumpLibrary(tester);
    await focusButton(tester);
    for (var i = 0; i < 4; i++) {
      await press(tester, LogicalKeyboardKey.arrowDown);
    }
    expect(focused(), 'library_suggestion:unwatched:0');
    // Three of the six unwatched films are under way.
    for (var i = 0; i < 4; i++) {
      await press(tester, LogicalKeyboardKey.arrowRight);
    }
    expect(focused(), 'library_suggestion:unwatched:3');
  });

  testWidgets('a title without See All gets the whole width', (tester) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    addTearDown(
      () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
    );
    tester.view.physicalSize = const Size(412, 915);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await suggest();
    await pumpLibrary(tester);
    Rect row(String title) => tester.getRect(
      find.ancestor(of: find.text(title), matching: find.byType(Expanded)).first,
    );
    final added = row('Recently Added');
    final watched = row('Because You Watched Night of the Living Dead');
    expect(watched.right, 412 - added.left);
    expect(added.right, lessThan(watched.right));
  });

  testWidgets('a focused card stays clear of its row title', (tester) async {
    useTvView(tester);
    await suggest();
    await pumpLibrary(tester);
    final title = tester.getRect(find.text('Recently Added'));
    final card = tester.getRect(find.byType(MediaCard).first);
    // Its text only adds to the height, so this asks for a little more room.
    expect(
      card.top -
          MediaCard.focusHeadroom(card.width * 1.5, expansion: true) -
          MediaCard.focusRingOutset,
      greaterThanOrEqualTo(title.bottom),
    );
  });

  testWidgets('a row is returned to at the card it was left on', (
    tester,
  ) async {
    useTvView(tester);
    await suggest();
    await pumpLibrary(tester);
    await focusButton(tester);
    await press(tester, LogicalKeyboardKey.arrowDown);
    await press(tester, LogicalKeyboardKey.arrowRight);
    await press(tester, LogicalKeyboardKey.arrowRight);
    expect(focused(), 'library_suggestion:recentlyAdded:2');
    await press(tester, LogicalKeyboardKey.arrowDown);
    await press(tester, LogicalKeyboardKey.arrowUp);
    expect(focused(), 'library_suggestion:recentlyAdded:2');
  });

  testWidgets('See All after a genre row opens the grid on that genre', (
    tester,
  ) async {
    useTvView(tester);
    await suggest();
    await pumpLibrary(tester);
    await focusButton(tester);
    for (var i = 0; i < 6; i++) {
      await press(tester, LogicalKeyboardKey.arrowDown);
    }
    expect(focused(), 'library_suggestion:genre:Action:0');
    await press(tester, LogicalKeyboardKey.arrowRight);
    expect(focused(), 'library_suggestion:genre:Action:1');
    await press(tester, LogicalKeyboardKey.select);

    expect(find.text('Recently Added'), findsNothing);
    // The header names the title that was focused too.
    expect(find.text('The General'), findsWidgets);
    expect(find.text('Charade'), findsNothing);
    expect(focused(), 'library_suggestions_button');

    await filter(tester, ['Clear Filters']);
    expect(find.text('Recently Added'), findsNothing);
    expect(find.text('Charade'), findsOneWidget);
  });

  testWidgets('clearing the filters shows the whole library', (tester) async {
    useTvView(tester);
    await suggest();
    await pumpLibrary(tester);
    await filter(tester, ['Played Status', 'Unwatched']);
    expect(find.text('Recently Added'), findsNothing);
    expect(find.text('Night of the Living Dead'), findsNothing);

    await filter(tester, ['Clear Filters']);
    expect(find.text('Recently Added'), findsNothing);
    expect(find.text('Charade'), findsOneWidget);
    expect(find.text('Night of the Living Dead'), findsOneWidget);

    // Asked for with a filter on, the suggestions replace it.
    await filter(tester, ['Played Status', 'Unwatched']);
    await tap(tester, button());
    expect(find.text('Recently Added'), findsOneWidget);
    await tap(tester, button());
    expect(find.text('Night of the Living Dead'), findsOneWidget);
  });

  testWidgets('a blocked rating stays out of every row', (tester) async {
    useTvView(tester);
    await suggest();
    await prefs.set(UserPreferences.blockedParentalRatings, 'R');
    await pumpLibrary(tester);
    await focusButton(tester);
    for (var i = 0; i < 15; i++) {
      expect(find.text('Nosferatu'), findsNothing);
      await press(tester, LogicalKeyboardKey.arrowDown);
    }
    expect(find.text('Science Fiction'), findsOneWidget);
    expect(find.text('Horror'), findsNothing);
  });

  testWidgets('a new sort order brings the grid back', (tester) async {
    useTvView(tester);
    await suggest();
    await prefs.set(UserPreferences.libraryStyle, LibraryStyle.modern);
    await pumpLibrary(tester);
    expect(find.text('Recently Added'), findsOneWidget);
    await filter(tester, ['Sort By', 'Date Added']);
    expect(find.text('Recently Added'), findsNothing);
  });

  testWidgets('genres already on their way still get their rows', (
    tester,
  ) async {
    useTvView(tester);
    items.holdGenres = Completer();
    await pumpLibrary(tester);
    await filter(tester, const []);
    await tap(tester, button());
    items.holdGenres!.complete();
    await settle(tester);
    await focusButton(tester);
    for (var i = 0; i < 6; i++) {
      await press(tester, LogicalKeyboardKey.arrowDown);
    }
    expect(focused(), 'library_suggestion:genre:Action:0');
  });

  testWidgets('recommends from the library after the title watched last', (
    tester,
  ) async {
    useTvView(tester);
    await suggest();
    await pumpLibrary(tester);
    await settle(tester);
    await focusButton(tester);
    for (var i = 0; i < 2; i++) {
      await press(tester, LogicalKeyboardKey.arrowDown);
    }
    expect(focused(), 'library_suggestion:becauseYouWatched:Night of the Living Dead:0');
    // The horror film watched last is matched on its genre.
    expect(
      find.text('Because You Watched Night of the Living Dead'),
      findsOneWidget,
    );
  });

  testWidgets('rows follow the genre and people watched most', (tester) async {
    useTvView(tester);
    items.sharedTaste = true;
    await suggest();
    await pumpLibrary(tester);
    await focusButton(tester);
    final rows = <String>[];
    for (var i = 0; i < 9; i++) {
      await press(tester, LogicalKeyboardKey.arrowDown);
      rows.add(focused()!.split(':').skip(1).join(':'));
    }
    expect(
      rows,
      containsAllInOrder([
        'recentlyAdded:0',
        'becauseYouWatched:Night of the Living Dead:0',
        'topRated:0',
        'becauseYouEnjoyGenre:Comedy:0',
        'becauseYouEnjoyPerson:Ada Director:0',
        'unwatched:0',
        'becauseYouEnjoyPerson:Leo Lead:0',
      ]),
    );
  });

  testWidgets('one film by someone is not a liking', (tester) async {
    useTvView(tester);
    await suggest();
    await pumpLibrary(tester);
    expect(find.textContaining('Because you enjoy'), findsNothing);
  });

  testWidgets('server picks from another library stay out', (tester) async {
    useTvView(tester);
    await prefs.set(
      UserPreferences.recommendationSystemSource,
      RecommendationSystemSource.server,
    );
    items.similar = [
      {
        'Id': 'movie-0',
        'Name': 'Charade',
        'Type': 'Movie',
        'ProductionYear': 1963,
        'OfficialRating': 'G',
      },
      {
        'Id': 'other',
        'Name': 'Elsewhere',
        'Type': 'Movie',
        'ProductionYear': 1963,
        'OfficialRating': 'G',
      },
    ];
    final source = GetIt.instance<RowDataSource>();
    final found = await source.loadLibraryRecommendations(
      'lib-1',
      'http://server',
      isSeries: false,
      base: await lastWatched(),
    );
    expect(found.first.name, 'Charade');
    expect(found.map((item) => item.name), isNot(contains('Elsewhere')));
    expect(
      {for (final item in found) item.id},
      hasLength(found.length),
    );
  });

  testWidgets('TMDB picks turn into the library\'s own titles', (tester) async {
    useTvView(tester);
    await prefs.set(
      UserPreferences.recommendationSystemSource,
      RecommendationSystemSource.online,
    );
    final seerr = _MockSeerr();
    when(seerr.ensureInitialized).thenAnswer((_) async {});
    when(() => seerr.isAvailable).thenReturn(true);
    // 102 is the film watched last. 999 isn't in the library.
    when(() => seerr.getMovieRecommendations(102)).thenAnswer(
      (_) async => const SeerrDiscoverPage(
        results: [
          SeerrDiscoverItem(id: 999, mediaType: 'movie', title: 'Elsewhere'),
          SeerrDiscoverItem(id: 107, mediaType: 'movie', title: 'Lost World'),
          SeerrDiscoverItem(id: 101, mediaType: 'movie', title: 'Metropolis'),
        ],
      ),
    );
    final seerrPrefs = _MockSeerrPreferences();
    when(() => seerrPrefs.blockNsfw).thenReturn(true);
    final locator = GetIt.instance;
    if (locator.isRegistered<SeerrRepository>()) {
      locator.unregister<SeerrRepository>();
    }
    if (locator.isRegistered<SeerrPreferences>()) {
      locator.unregister<SeerrPreferences>();
    }
    locator
      ..registerSingletonAsync<SeerrRepository>(() async => seerr)
      ..registerSingleton<SeerrPreferences>(seerrPrefs);

    final found = await tester.runAsync(
      () async => locator<RowDataSource>().loadLibraryRecommendations(
        'lib-1',
        'http://server',
        isSeries: false,
        base: await lastWatched(),
      ),
    );
    final names = [for (final item in found!) item.name];
    expect(names.take(2), ['The Lost World', 'Metropolis']);
    expect(names, isNot(contains('Elsewhere')));
    expect(found.first.id, 'movie-7');
  });

  testWidgets('a row that fails is left out', (tester) async {
    useTvView(tester);
    items.failNewest = true;
    await suggest();
    await pumpLibrary(tester);
    expect(find.text('Recently Added'), findsNothing);
    expect(find.textContaining('Because You Watched'), findsWidgets);
  });

  for (final style in LibraryStyle.values) {
    for (final phone in [false, true]) {
      testWidgets('${style.name} has the button on a ${phone ? 'phone' : 'TV'}', (
        tester,
      ) async {
        if (phone) {
          PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
          addTearDown(
            () =>
                PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
          );
          tester.view.physicalSize = const Size(320, 640);
          tester.view.devicePixelRatio = 1;
          addTearDown(tester.view.reset);
        } else {
          useTvView(tester);
        }
        await prefs.set(UserPreferences.libraryStyle, style);
        await pumpLibrary(tester);
        final suggestions = find.text('Suggestions');
        expect(suggestions, findsOneWidget);
        await tap(tester, suggestions);
        expect(find.text('Recently Added'), findsOneWidget);
        await tap(tester, suggestions);
        expect(find.text('Recently Added'), findsNothing);
      });
    }
  }

  testWidgets('a library of another type has no suggestions', (tester) async {
    useTvView(tester);
    items.collectionType = 'homevideos';
    await suggest();
    await pumpLibrary(tester);
    expect(button(), findsNothing);
    expect(find.text('Charade'), findsOneWidget);
  });
}
