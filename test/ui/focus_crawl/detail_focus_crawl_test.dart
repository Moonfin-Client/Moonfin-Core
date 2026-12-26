import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/offline_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/background_service.dart';
import 'package:moonfin/data/services/blocked_content_gate.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/row_data_source.dart';
import 'package:moonfin/data/services/theme_music_service.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart'
    show DetailScreenStyle, NavbarPosition;
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/detail/item_detail_screen.dart';
import 'package:moonfin/ui/screens/detail/layout/layout_detail_content.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../../support/focus_crawler.dart';
import '../widgets/bottom_nav/bottom_nav_fakes.dart';

class _Client extends Mock implements MediaServerClient {}

class _UserLibraryApi extends Mock implements UserLibraryApi {}

class _OfflineRepository extends Mock implements OfflineRepository {}

class _PlaybackManager extends Mock implements PlaybackManager {}

class _ClientFactory extends Mock implements MediaServerClientFactory {}

class _PluginSync extends Mock implements PluginSyncService {}

class _ItemsApi extends Fake implements ItemsApi {
  Map<String, dynamic> item = _movie;
  List<Map<String, dynamic>> ancestors = const [];

  /// What a collection named by id holds.
  Map<String, List<Map<String, dynamic>>> children = {};

  /// Every episode of the show on the page.
  List<Map<String, dynamic>> episodes = const [];

  @override
  Future<List<Map<String, dynamic>>> getAncestors(String itemId) async =>
      ancestors;

  @override
  Future<Map<String, dynamic>> getItem(
    String itemId, {
    String? fields,
    String? mediaSourceId,
  }) async => item;

  @override
  Future<List<Map<String, dynamic>>> getIntros(String itemId) async => const [];

  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName == #getEpisodes) {
      return Future<Map<String, dynamic>>.value({
        'Items': episodes,
        'TotalRecordCount': episodes.length,
      });
    }
    final held = invocation.memberName == #getItems
        ? children[invocation.namedArguments[#parentId]]
        : null;
    if (held != null) {
      return Future<Map<String, dynamic>>.value({
        'Items': held,
        'TotalRecordCount': held.length,
      });
    }
    if (invocation.memberName == #getItems &&
        invocation.namedArguments[#parentId] == 'box-1') {
      return Future<Map<String, dynamic>>.value({
        'Items': [item],
        'TotalRecordCount': 1,
      });
    }
    return Future.value(const {'Items': [], 'TotalRecordCount': 0});
  }
}

class _ImageApi extends Fake implements ImageApi {
  @override
  dynamic noSuchMethod(Invocation invocation) => 'http://test-server/image';
}

class _BackgroundService extends Fake implements BackgroundService {
  @override
  Stream<String?> get backgroundStream => const Stream.empty();

  @override
  List<String> backdropUrlsFor(AggregatedItem item) => const [];

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class _ThemeMusic extends Fake implements ThemeMusicService {
  @override
  Future<void> playForItem(AggregatedItem item) async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

const _movie = {
  'Id': 'item-1',
  'Name': 'A Movie',
  'Type': 'Movie',
  'Overview': 'Somebody goes somewhere and something happens.',
  'ProductionYear': 2020,
  'RunTimeTicks': 54000000000,
  'CommunityRating': 7.5,
  'OfficialRating': 'PG-13',
  'Genres': ['Drama', 'Comedy'],
  'UserData': {
    'Played': false,
    'IsFavorite': false,
    'PlaybackPositionTicks': 0,
  },
};

/// A movie with people, studios and an overview long enough to open up, so
/// a layout tree has blocks besides the buttons to move between.
final _fullMovie = {
  ..._movie,
  'Overview': List.filled(
    12,
    'Somebody goes somewhere and something happens on the way back.',
  ).join(' '),
  'Studios': [
    {'Name': 'A Studio', 'Id': 'studio-1'},
  ],
  'People': [
    {'Name': 'A Director', 'Id': 'p-d', 'Type': 'Director'},
    {'Name': 'A Writer', 'Id': 'p-w', 'Type': 'Writer'},
    for (var i = 0; i < 8; i++)
      {'Name': 'Actor $i', 'Id': 'p-$i', 'Type': 'Actor', 'Role': 'Role $i'},
  ],
};

/// The shared fixture's details trees, by scope.
Map<String, dynamic> _fixtureTrees() =>
    (jsonDecode(
          File(
            'packages/design/test/fixtures/themes/good/fixture_v2_screens.theme.json',
          ).readAsStringSync(),
        ) as Map<String, dynamic>)['screens']['details']
        as Map<String, dynamic>;

/// [themeId] with [tree] as its TV details tree.
ThemeSpec _withTree(String themeId, Object tree) => ThemeSpec.fromJson({
  ...ThemeRegistry.resolveById(themeId).toStoredJson(),
  'screens': {
    'details': {'tv': tree},
  },
});

/// What each style hands to Modern instead of drawing, per
/// detail_layout_metrics.dart.
List<Map<String, dynamic>> _fallbacks(DetailScreenStyle style) =>
    switch (style) {
      DetailScreenStyle.spotlight ||
      DetailScreenStyle.minimalist ||
      DetailScreenStyle.nouveau => [_playlist],
      DetailScreenStyle.stage ||
      DetailScreenStyle.premiere ||
      DetailScreenStyle.quickLook ||
      DetailScreenStyle.frost => [_album],
      _ => const [],
    };

const _playlist = {
  'Id': 'item-1',
  'Name': 'A Playlist',
  'Type': 'Playlist',
  'MediaType': 'Video',
  'ChildCount': 3,
  'UserData': {'IsFavorite': false},
};

const _album = {
  'Id': 'item-1',
  'Name': 'An Album',
  'Type': 'MusicAlbum',
  'AlbumArtist': 'Somebody',
  'ProductionYear': 2002,
  'UserData': {'IsFavorite': false},
};

void main() {
  late UserPreferences prefs;
  late _ItemsApi itemsApi;

  setUp(() async {
    prefs = (await setUpBottomNav()).prefs;
    final client = _Client();
    final userLibrary = _UserLibraryApi();
    when(() => userLibrary.supportsNumericUserRatings).thenReturn(false);
    itemsApi = _ItemsApi();
    when(() => client.itemsApi).thenReturn(itemsApi);
    when(() => client.userLibraryApi).thenReturn(userLibrary);
    when(() => client.imageApi).thenReturn(_ImageApi());
    when(() => client.baseUrl).thenReturn('http://test-server');
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    final offline = _OfflineRepository();
    when(() => offline.getItem(any())).thenAnswer((_) async => null);
    when(() => offline.getSeriesEpisodes(any()))
        .thenAnswer((_) async => const []);
    when(() => offline.getSeasonEpisodes(any()))
        .thenAnswer((_) async => const []);
    final playback = _PlaybackManager();
    when(() => playback.state).thenReturn(PlayerState());
    when(() => playback.queueService).thenReturn(QueueService());
    final factory = _ClientFactory();
    when(() => factory.clientForServerOrActive(any())).thenReturn(client);
    final plugin = _PluginSync();
    when(() => plugin.seerrAvailable).thenReturn(false);
    when(() => plugin.seerrEntryAvailable).thenReturn(false);
    when(() => plugin.pluginAvailable).thenReturn(false);
    when(() => plugin.calendarAvailable).thenReturn(false);
    final tmdb = TmdbRepository(client);
    GetIt.instance
      ..unregister<PlaybackManager>()
      ..registerSingleton<PlaybackManager>(playback)
      ..unregister<MediaServerClientFactory>()
      ..registerSingleton<MediaServerClientFactory>(factory)
      ..unregister<PluginSyncService>()
      ..registerSingleton<PluginSyncService>(plugin)
      ..registerSingleton<MediaServerClient>(client)
      ..registerSingleton<TmdbRepository>(tmdb)
      ..registerSingleton<MdbListRepository>(MdbListRepository(client, tmdb))
      ..registerSingleton<RowDataSource>(RowDataSource(client))
      ..registerSingleton<OfflineRepository>(offline)
      ..registerSingleton<BackgroundService>(_BackgroundService())
      ..registerSingleton<ThemeMusicService>(_ThemeMusic())
      ..registerSingleton<BlockedContentGate>(
        BlockedContentGate(client, prefs),
      );
  });

  tearDown(tearDownBottomNav);

  Future<void> pumpDetails(
    WidgetTester tester,
    String themeId,
    DetailScreenStyle style, {
    Map<String, dynamic> item = _movie,
    Duration wait = const Duration(seconds: 3),
    ThemeSpec? spec,
    NavbarPosition navbar = NavbarPosition.top,
    Locale? locale,
    bool desktop = false,
  }) async {
    useTvView(tester);
    if (desktop) {
      PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
      tester.view.physicalSize = const Size(1600, 900);
    }
    if (spec != null) {
      ThemeRegistry.setActiveSpec(spec);
      addTearDown(() => ThemeRegistry.setActiveById(ThemeRegistry.moonfinId));
    } else {
      ThemeRegistry.setActiveById(themeId);
    }
    await prefs.set(UserPreferences.themeScreenLayouts, spec != null);
    itemsApi.item = item;
    await prefs.set(UserPreferences.navbarPosition, navbar);
    await prefs.set(UserPreferences.detailScreenStyle, style);
    // Quick Look swaps itself for the full page through the router, at the
    // same address with full=true.
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => const SizedBox.shrink(),
          routes: [
            GoRoute(
              path: 'item/:itemId',
              builder: (_, state) => ItemDetailScreen(
                itemId: state.pathParameters['itemId']!,
                cardItem: AggregatedItem(
                  id: 'item-1',
                  serverId: 'srv1',
                  rawData: item,
                ),
                quickLook:
                    style == DetailScreenStyle.quickLook &&
                    state.uri.queryParameters['full'] != 'true',
              ),
            ),
          ],
        ),
      ],
      errorBuilder: (_, state) => Scaffold(body: Text(state.uri.toString())),
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        theme: AppTheme.buildTheme(ThemeRegistry.active),
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: desktop ? null : tvAppBuilder,
        routerConfig: router,
      ),
    );
    unawaited(router.push('/item/item-1'));
    // The page asks for Play's focus again for a while after it loads.
    if (wait == Duration.zero) return;
    await tester.pump(wait);
    await settleFocus(tester);
  }

  Future<void> crawl(
    WidgetTester tester, {
    Future<void> Function()? repump,
    bool arrowsFollowScreen = false,
  }) async {
    final problems = await crawlFocus(
      tester,
      screen: find.byType(ItemDetailScreen),
      repump: repump,
      arrowsFollowScreen: arrowsFollowScreen,
    );
    expect(problems, isEmpty, reason: problems.join('\n'));
  }

  for (final themeId in ThemeRegistry.builtInIds) {
    for (final style in DetailScreenStyle.values) {
      testWidgets('${style.name} details under $themeId', (tester) async {
        await pumpDetails(tester, themeId, style);
        await crawl(tester);
      });

      for (final item in _fallbacks(style)) {
        testWidgets(
          '${style.name} hands a ${item['Type']} to Modern under $themeId',
          (tester) async {
            await pumpDetails(tester, themeId, style, item: item);
            await crawl(tester);
          },
        );
      }

      testWidgets('Back leaves ${style.name} details under $themeId', (
        tester,
      ) async {
        await pumpDetails(tester, themeId, style);
        await expectBackPops(
          tester,
          find.byType(ItemDetailScreen),
          from: FocusManager.instance.primaryFocus,
        );
      });
    }
  }

  // The arrows follow each style's own path, which goes past the ratings, so
  // Tab is the keyboard's way to their links.
  for (final style in DetailScreenStyle.values) {
    testWidgets('Shift+Tab goes from Play to the ratings of ${style.name} '
        'details on a desktop', (tester) async {
      await pumpDetails(
        tester,
        ThemeRegistry.moonfinId,
        style,
        item: {
          ..._fullMovie,
          'ProviderIds': {'Imdb': 'tt0073195'},
        },
        desktop: true,
      );
      bool onRating() {
        var found = false;
        FocusManager.instance.primaryFocus?.context?.visitAncestorElements((e) {
          final widget = e.widget;
          found = widget is Tooltip && widget.message == 'imdb.com';
          return !found;
        });
        return found;
      }

      for (var i = 0; i < 30 && !onRating(); i++) {
        await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
        await tester.sendKeyEvent(LogicalKeyboardKey.tab);
        await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
        await settleFocus(tester);
      }
      expect(onRating(), isTrue);
    });
  }

  for (final navbar in NavbarPosition.values) {
    testWidgets('right to left, Left and Right on Frost details go the way '
        'they point with the navbar at the ${navbar.name}', (tester) async {
      await pumpDetails(
        tester,
        ThemeRegistry.moonfinId,
        DetailScreenStyle.frost,
        item: _fullMovie,
        navbar: navbar,
        locale: const Locale('he'),
      );
      await crawl(tester, arrowsFollowScreen: true);
    });
  }

  // A theme's tree lays the page out from Stage's parts, and focus moves
  // between them by the tree.
  final trees = _fixtureTrees();
  for (final scope in ['global', 'tv', 'desktop']) {
    for (final themeId
        in scope == 'tv'
            ? ThemeRegistry.builtInIds
            : [ThemeRegistry.moonfinId]) {
      testWidgets('the fixture $scope tree under $themeId', (tester) async {
        await pumpDetails(
          tester,
          themeId,
          DetailScreenStyle.classic,
          item: _fullMovie,
          spec: _withTree(themeId, trees[scope] as Object),
        );
        expect(find.byType(LayoutDetailContent), findsOneWidget);
        await crawl(tester);
      });
    }
  }

  testWidgets('a show in the fixture tv tree has its people and studios', (
    tester,
  ) async {
    await pumpDetails(
      tester,
      ThemeRegistry.moonfinId,
      DetailScreenStyle.stage,
      item: {..._fullMovie, 'Type': 'Series'},
      spec: _withTree(ThemeRegistry.moonfinId, trees['tv'] as Object),
    );
    expect(find.byType(DetailMetadataSection), findsOneWidget);
    await crawl(tester);
  });

  // A show with one season still gets a season tab that opens the season
  // page on OK, so Up from its episodes has to reach it.
  final oneSeason = [
    for (var i = 1; i <= 3; i++)
      {
        'Id': 'ep-$i',
        'Name': 'Episode $i',
        'Type': 'Episode',
        'IndexNumber': i,
        'ParentIndexNumber': 1,
        'SeasonId': 'season-1',
        'SeriesId': 'item-1',
      },
  ];
  final show = {..._fullMovie, 'Type': 'Series', 'ChildCount': 1};

  for (final style in [
    DetailScreenStyle.minimalist,
    DetailScreenStyle.nouveau,
    DetailScreenStyle.stage,
    DetailScreenStyle.premiere,
    null,
  ]) {
    final name = style?.name ?? 'the fixture tv tree';
    Future<void> pumpShow(WidgetTester tester) async {
      itemsApi.episodes = oneSeason;
      await pumpDetails(
        tester,
        ThemeRegistry.moonfinId,
        style ?? DetailScreenStyle.stage,
        item: show,
        spec: style == null
            ? _withTree(ThemeRegistry.moonfinId, trees['tv'] as Object)
            : null,
      );
    }

    testWidgets('a one-season show on $name', (tester) async {
      await pumpShow(tester);
      expect(find.text('Season 1'), findsOneWidget);
      await crawl(tester, repump: () async {
        await tester.pumpWidget(const SizedBox.shrink());
        await pumpShow(tester);
      });
    });

    testWidgets('Up from a one-season show\'s episodes on $name reaches the '
        'season tab, which opens the season', (tester) async {
      await pumpShow(tester);
      final episodes = switch (style) {
        DetailScreenStyle.minimalist => 'MinimalistEpisodes',
        DetailScreenStyle.nouveau => 'LockedFocusRow:nouveau-episodes-',
        _ => 'detail-episodes',
      };
      FocusManager.instance.rootScope.descendants
          .firstWhere((node) => node.debugLabel?.startsWith(episodes) == true)
          .requestFocus();
      await settleFocus(tester);
      for (final key in [
        LogicalKeyboardKey.arrowUp,
        LogicalKeyboardKey.select,
      ]) {
        await tester.sendKeyEvent(key);
        await settleFocus(tester);
      }
      expect(
        tester.widget<ItemDetailScreen>(find.byType(ItemDetailScreen)).itemId,
        'season-1',
      );
    });
  }

  testWidgets('the fixture tv tree beside a sidebar', (tester) async {
    await pumpDetails(
      tester,
      ThemeRegistry.moonfinId,
      DetailScreenStyle.stage,
      item: _fullMovie,
      spec: _withTree(ThemeRegistry.moonfinId, trees['tv'] as Object),
      navbar: NavbarPosition.left,
    );
    await crawl(tester);
  });

  testWidgets('Back leaves a tree page', (tester) async {
    await pumpDetails(
      tester,
      ThemeRegistry.moonfinId,
      DetailScreenStyle.classic,
      item: _fullMovie,
      spec: _withTree(ThemeRegistry.moonfinId, trees['tv'] as Object),
    );
    await expectBackPops(
      tester,
      find.byType(ItemDetailScreen),
      from: FocusManager.instance.primaryFocus,
    );
  });

  testWidgets('without the switch the picked style draws', (tester) async {
    await pumpDetails(
      tester,
      ThemeRegistry.moonfinId,
      DetailScreenStyle.classic,
      item: _fullMovie,
      spec: _withTree(ThemeRegistry.moonfinId, trees['tv'] as Object),
    );
    await prefs.set(UserPreferences.themeScreenLayouts, false);
    await tester.pump();
    expect(find.byType(LayoutDetailContent), findsNothing);
  });

  // The page asks for Play's focus until it lands. An arrow pressed the
  // moment it has landed isn't pulled back to Play. Right from Stage's Play
  // has nowhere to go on a movie.
  for (final style in DetailScreenStyle.values.where(
    (s) => s != DetailScreenStyle.stage,
  )) {
    testWidgets('an early arrow leaves Play on ${style.name} details', (
      tester,
    ) async {
      await pumpDetails(
        tester,
        ThemeRegistry.moonfinId,
        style,
        wait: Duration.zero,
      );
      FocusNode? play;
      for (var frame = 0; frame < 120 && play == null; frame++) {
        await tester.pump(const Duration(milliseconds: 16));
        final focused = FocusManager.instance.primaryFocus;
        if (focused is! FocusScopeNode) play = focused;
      }
      await tester.pump(const Duration(milliseconds: 16));

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(FocusManager.instance.primaryFocus, isNot(play));
      for (var frame = 0; frame < 180; frame++) {
        await tester.pump(const Duration(milliseconds: 16));
        expect(FocusManager.instance.primaryFocus, isNot(play));
      }
    });
  }

  testWidgets('Frost opens the parent collection before its titles', (
    tester,
  ) async {
    itemsApi.ancestors = const [
      {'Id': 'box-1', 'Name': 'Movie collection', 'Type': 'BoxSet'},
    ];
    await pumpDetails(tester, ThemeRegistry.moonfinId, DetailScreenStyle.frost);
    for (final key in [
      LogicalKeyboardKey.arrowDown,
      LogicalKeyboardKey.arrowRight,
      LogicalKeyboardKey.select,
      LogicalKeyboardKey.select,
    ]) {
      await tester.sendKeyEvent(key);
      await settleFocus(tester);
    }
    expect(
      tester.widget<ItemDetailScreen>(find.byType(ItemDetailScreen)).itemId,
      'box-1',
    );
  });

  // Focusing a Frost tab picks it, so Back from Play with another tab picked
  // first switches back to Overview while Play keeps focus.
  testWidgets('Back leaves Frost from Play after another tab was picked', (
    tester,
  ) async {
    await pumpDetails(tester, ThemeRegistry.moonfinId, DetailScreenStyle.frost);
    final play = FocusManager.instance.primaryFocus!;
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await settleFocus(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await settleFocus(tester);
    expect(
      FocusManager.instance.primaryFocus?.debugLabel,
      'detail-tab-details',
    );

    await expectBackPops(tester, find.byType(ItemDetailScreen), from: play);
  });

  testWidgets('Up from Frost Play stays put with nothing above it', (
    tester,
  ) async {
    await pumpDetails(
      tester,
      ThemeRegistry.moonfinId,
      DetailScreenStyle.frost,
      item: {..._movie}..remove('Overview'),
    );
    final play = FocusManager.instance.primaryFocus;
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await settleFocus(tester);
    expect(FocusManager.instance.primaryFocus, play);
  });

  testWidgets('Right off the last Modern button lands on the first tab', (
    tester,
  ) async {
    await prefs.set(UserPreferences.detailExpandedTabs, false);
    await pumpDetails(
      tester,
      ThemeRegistry.moonfinId,
      DetailScreenStyle.modern,
      item: _fullMovie,
    );
    for (var i = 0; i < 12; i++) {
      if (FocusManager.instance.primaryFocus?.debugLabel == 'tab_0') break;
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await settleFocus(tester);
    }
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'tab_0');
  });

  testWidgets('Modern box set Cast skips a first title with no cast', (
    tester,
  ) async {
    itemsApi.children = {
      'item-1': [
        {'Id': 'm-1', 'Name': 'No Cast', 'Type': 'Movie'},
        {
          'Id': 'm-2',
          'Name': 'With Cast',
          'Type': 'Movie',
          'People': [
            {'Name': 'Actor', 'Id': 'p-1', 'Type': 'Actor', 'Role': 'Role'},
          ],
        },
      ],
    };
    await pumpDetails(
      tester,
      ThemeRegistry.moonfinId,
      DetailScreenStyle.modern,
      item: const {'Id': 'item-1', 'Name': 'A Collection', 'Type': 'BoxSet'},
    );
    for (final key in [
      LogicalKeyboardKey.arrowDown,
      LogicalKeyboardKey.arrowRight,
      LogicalKeyboardKey.arrowDown,
    ]) {
      await tester.sendKeyEvent(key);
      await settleFocus(tester);
    }
    expect(FocusManager.instance.primaryFocus?.debugLabel, 'castFirst');
  });

  testWidgets('Marquee calls a collection of movies and shows Items', (
    tester,
  ) async {
    itemsApi.children = {
      'item-1': [
        {'Id': 'm-1', 'Name': 'A Film', 'Type': 'Movie'},
        {'Id': 's-1', 'Name': 'A Show', 'Type': 'Series'},
      ],
    };
    await pumpDetails(
      tester,
      ThemeRegistry.moonfinId,
      DetailScreenStyle.marquee,
      item: const {'Id': 'item-1', 'Name': 'A Collection', 'Type': 'BoxSet'},
    );
    expect(find.textContaining('Items'), findsOneWidget);
    expect(find.textContaining('Movies'), findsNothing);
  });

  for (final type in ['Season', 'Photo']) {
    testWidgets('Down from a Classic $type overview comes back to Play', (
      tester,
    ) async {
      await pumpDetails(
        tester,
        ThemeRegistry.moonfinId,
        DetailScreenStyle.classic,
        item: {..._fullMovie, 'Type': type},
      );
      final play = FocusManager.instance.primaryFocus;
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await settleFocus(tester);
      expect(
        FocusManager.instance.primaryFocus?.debugLabel,
        'detailHeaderOverview',
      );
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await settleFocus(tester);
      expect(FocusManager.instance.primaryFocus, play);
    });
  }
}
