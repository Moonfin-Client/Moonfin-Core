import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_library.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/repositories/user_views_repository.dart';
import 'package:moonfin/data/services/background_service.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/row_data_source.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/l10n/app_localizations_en.dart';
import 'package:moonfin/preference/preference_constants.dart'
    hide AppTheme;
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/navigation/app_router.dart';
import 'package:moonfin/ui/navigation/destinations.dart';
import 'package:moonfin/ui/navigation/focus_route_observer.dart';
import 'package:moonfin/ui/navigation/route_lifecycle_observer.dart';
import 'package:moonfin/ui/screens/browse/all_genres_screen.dart';
import 'package:moonfin/ui/screens/browse/favorites_screen.dart';
import 'package:moonfin/ui/screens/browse/library_browse_screen.dart';
import 'package:moonfin/ui/screens/browse/library_genres_screen.dart';
import 'package:moonfin/ui/screens/browse/library_header_styles.dart';
import 'package:moonfin/ui/screens/browse/music_browse_screen.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin/ui/widgets/bottom_nav/bottom_nav_tab.dart';
import 'package:moonfin/ui/widgets/bottom_nav/bottom_navbar.dart';
import 'package:moonfin/ui/widgets/bottom_nav/dock_bar.dart';
import 'package:moonfin/ui/widgets/bottom_nav/strip_bar.dart';
import 'package:moonfin/ui/widgets/expandable_icon_button.dart';
import 'package:moonfin/ui/widgets/focus/focusable_toolbar_button.dart';
import 'package:moonfin/ui/widgets/genre_grid_card.dart';
import 'package:moonfin/ui/widgets/left_sidebar.dart';
import 'package:moonfin/ui/widgets/local_search_field.dart';
import 'package:moonfin/ui/widgets/media_card.dart';
import 'package:moonfin/ui/widgets/nav_styles/atlas_panel.dart';
import 'package:moonfin/ui/widgets/navigation_layout.dart';
import 'package:moonfin/ui/widgets/top_toolbar.dart';
import 'package:moonfin/util/focus/input_mode_tracker.dart';
import 'package:moonfin/util/game_library.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../../../support/focus_crawler.dart';
import '../../widgets/bottom_nav/bottom_nav_fakes.dart';

class _MockClient extends Mock implements MediaServerClient {}

class _MockPluginSync extends Mock implements PluginSyncService {}

class _MockImageApi extends Mock implements ImageApi {}

class _FakeBackgroundService extends Fake implements BackgroundService {
  @override
  Stream<String?> get backgroundStream => const Stream.empty();

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

/// A movie library twelve titles at a time, the first page once [firstPage]
/// completes. With [total] above twelve the first page leaves more to load,
/// and the next waits on [nextPage]. Titles are [title]s, or Favorites when
/// only those are asked for.
class _MoviesItemsApi extends Fake implements ItemsApi {
  _MoviesItemsApi({
    this.total = 12,
    this.firstPage,
    this.nextPage,
    this.title = 'Movie',
    this.genre = 'Genre',
  });

  final int total;
  final Future<void>? firstPage;
  final Future<void>? nextPage;
  final String title;
  final String genre;

  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName == #getItem) {
      final id = invocation.positionalArguments.first as String;
      final shows = id == 'lib-2';
      return Future.value({
        'Id': id,
        'Name': shows ? 'Shows' : 'Movies',
        'Type': 'CollectionFolder',
        'CollectionType': shows ? 'tvshows' : 'movies',
      });
    }
    if (invocation.memberName == #getGenres) {
      return Future.value({
        'Items': [
          for (var i = 0; i < 6 && i < total; i++)
            {'Id': 'genre-$i', 'Name': '$genre $i', 'Type': 'Genre'},
        ],
        'TotalRecordCount': total < 6 ? total : 6,
      });
    }
    final start = invocation.namedArguments[#startIndex] as int? ?? 0;
    final title = invocation.namedArguments[#parentId] == 'lib-2'
        ? 'Show'
        : invocation.namedArguments[#isFavorite] == true
        ? 'Favorite'
        : this.title;
    Map<String, dynamic> page() => {
      'Items': [
        for (var i = start; i < start + 12 && i < total; i++)
          {
            'Id': '${title.toLowerCase()}-$i',
            'Name': '$title $i',
            'Type': 'Movie',
            'ServerId': 'server',
            'ProductionYear': 2000 + i % 20,
            'UserData': {'Played': false, 'IsFavorite': false},
          },
      ],
      'TotalRecordCount': total,
    };
    final wait = start == 0 ? firstPage : nextPage;
    if (wait != null) return wait.then((_) => page());
    return Future.value(page());
  }
}

enum _Layout { tv, desktop, phone }

late UserPreferences _prefs;
late _MockClient _client;

_MockClient _clientAt(
  String baseUrl, {
  String title = 'Movie',
  String genre = 'Genre',
}) {
  final client = _MockClient();
  when(() => client.baseUrl).thenReturn(baseUrl);
  when(() => client.userId).thenReturn('user-1');
  when(() => client.serverType).thenReturn(ServerType.jellyfin);
  when(
    () => client.itemsApi,
  ).thenReturn(_MoviesItemsApi(title: title, genre: genre));
  when(() => client.imageApi).thenReturn(_MockImageApi());
  return client;
}

Future<void> _register() async {
  _prefs = (await setUpBottomNav()).prefs;
  await _prefs.set(UserPreferences.navbarPosition, NavbarPosition.top);
  _client = _clientAt('http://server');
  final factory =
      MediaServerClientFactory(
          deviceInfo: const DeviceInfo(
            id: 'device-1',
            name: 'Test',
            appName: 'Moonfin',
            appVersion: '0.0.0',
          ),
        )
        ..putClient('server', _client)
        // The other server has other titles in its library of the same id.
        ..putClient(
          'other',
          _clientAt('http://other', title: 'Film', genre: 'Drama'),
        );
  final plugin = _MockPluginSync();
  when(() => plugin.seerrAvailable).thenReturn(false);
  when(() => plugin.seerrEntryAvailable).thenReturn(false);
  when(() => plugin.pluginAvailable).thenReturn(false);
  when(() => plugin.calendarAvailable).thenReturn(false);
  GetIt.instance
    ..unregister<GameLibraryRegistry>()
    ..registerSingleton<GameLibraryRegistry>(_NoGameLibraries())
    ..unregister<PluginSyncService>()
    ..registerSingleton<PluginSyncService>(plugin)
    ..unregister<MediaServerClientFactory>()
    ..registerSingleton<MediaServerClientFactory>(factory)
    ..registerSingleton<MediaServerClient>(_client)
    ..registerSingleton<MdbListRepository>(
      MdbListRepository(_client, TmdbRepository(_client)),
    )
    ..registerSingleton<RowDataSource>(RowDataSource(_client))
    ..registerSingleton<BackgroundService>(_FakeBackgroundService());
}

void _useLayout(WidgetTester tester, _Layout layout) {
  switch (layout) {
    case _Layout.tv:
      useTvView(tester);
    case _Layout.desktop:
      PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
    case _Layout.phone:
      PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
      tester.view.physicalSize = const Size(390, 844) * 3;
      tester.view.devicePixelRatio = 3;
      tester.view.padding = const FakeViewPadding(top: 47 * 3, bottom: 34 * 3);
      addTearDown(tester.view.reset);
  }
}

/// [screen] pushed over an empty home route.
/// With [trackInput], keys bring focus visuals as they do in the app.
Future<void> _pumpScreen(
  WidgetTester tester,
  _Layout layout,
  Widget screen, {
  bool trackInput = false,
}) async {
  _useLayout(tester, layout);
  final router = GoRouter(
    initialLocation: '/library',
    observers: [routeLifecycleObserver],
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) => const SizedBox.shrink(),
        routes: [GoRoute(path: 'library', builder: (_, _) => screen)],
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    MaterialApp.router(
      theme: AppTheme.buildTheme(ThemeRegistry.active),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: layout == _Layout.tv
          ? tvAppBuilder
          : trackInput
          ? (_, child) => InputModeTracker(child: child!)
          : null,
      routerConfig: router,
    ),
  );
  await tester.pump(const Duration(seconds: 2));
  await settleFocus(tester);
}

Future<void> _pumpLibrary(
  WidgetTester tester,
  _Layout layout, {
  LibraryStyle style = LibraryStyle.classic,
  NavbarPosition position = NavbarPosition.top,
  bool keep = true,
  bool trackInput = false,
}) async {
  await _prefs.set(UserPreferences.libraryStyle, style);
  await _prefs.set(UserPreferences.navbarPosition, position);
  await _prefs.set(UserPreferences.keepNavbarInLibraries, keep);
  await _pumpScreen(
    tester,
    layout,
    const LibraryBrowseScreen(libraryId: 'lib-1'),
    trackInput: trackInput,
  );
}

/// Where the navbar draws. A sidebar that opens as a drawer rests as a menu
/// button, and Reel and Mosaic as a rail, or a menu button on a phone, in a
/// widget that can fill the screen.
Rect _navbarRect(WidgetTester tester, NavbarPosition position) {
  final rest = find.descendant(
    of: find.byType(LeftSidebar),
    matching: find.byWidgetPredicate(
      (w) => w is Semantics && w.properties.label == 'Open menu',
    ),
  );
  if (position == NavbarPosition.left && rest.evaluate().isNotEmpty) {
    final button = tester.getRect(rest.first);
    return PlatformDetection.useMobileUi
        ? button
        : Rect.fromLTRB(
            0,
            0,
            button.right,
            tester.getRect(find.byType(LeftSidebar)).bottom,
          );
  }
  // Strip fades the page out above its bar.
  final strip = find.descendant(
    of: find.byType(StripBarView),
    matching: find.byType(BottomNavTabCell),
  );
  if (position == NavbarPosition.bottom && strip.evaluate().isNotEmpty) {
    final bar = tester.getRect(find.byType(BottomNavbar));
    return Rect.fromLTRB(
      bar.left,
      tester.getRect(strip.first).top,
      bar.right,
      bar.bottom,
    );
  }
  final menu = find.descendant(
    of: find.byType(LeftSidebar),
    matching: find.byIcon(Icons.menu),
  );
  return switch (position) {
    NavbarPosition.top => tester.getRect(find.byType(TopToolbar)),
    NavbarPosition.left when menu.evaluate().isNotEmpty => tester.getRect(
      menu.first,
    ),
    NavbarPosition.left => tester.getRect(find.byType(LeftSidebar)),
    NavbarPosition.bottom => tester.getRect(find.byType(BottomNavbar)),
  };
}

bool _inChrome(Element element) {
  var chrome = false;
  element.visitAncestorElements((ancestor) {
    final widget = ancestor.widget;
    chrome =
        widget is TopToolbar || widget is LeftSidebar || widget is BottomNavbar;
    return !chrome;
  });
  return chrome;
}

/// Every header control, the title, the Docked panel and bar, and the first
/// card, as drawn.
Map<String, Rect> _pageRects(WidgetTester tester) {
  final rects = <String, Rect>{};
  void add(String name, Finder finder) {
    var i = 0;
    for (final element in finder.evaluate()) {
      if (_inChrome(element)) continue;
      final box = element.renderObject;
      if (box is! RenderBox || !box.hasSize) continue;
      rects['$name ${i++}'] = tester.getRect(find.byElementPredicate(
        (e) => identical(e, element),
      ));
    }
  }

  add('button', find.byType(FocusableToolbarButton));
  add('search', find.byType(LocalSearchField));
  add('title', find.text('Movies'));
  add('panel', find.byType(DockedLibraryPanel));
  add('dockedBar', find.byType(DockedLibraryBar));
  add('card', find.byType(MediaCard).first);
  return rects;
}

void _expectClearOfNavbar(WidgetTester tester, NavbarPosition position) {
  final navbar = _navbarRect(tester, position);
  final rects = _pageRects(tester);
  expect(rects.keys, contains('card 0'));
  for (final entry in rects.entries) {
    expect(
      navbar.overlaps(entry.value),
      isFalse,
      reason: '${entry.key} ${entry.value} under the navbar at $navbar',
    );
  }
}

String? get _focusLabel => FocusManager.instance.primaryFocus?.debugLabel;

Future<void> _press(WidgetTester tester, LogicalKeyboardKey key) async {
  await tester.sendKeyEvent(key);
  await settleFocus(tester);
}

bool get _navbarFocused =>
    TopToolbar.isFocusedNotifier.value || LeftSidebar.isFocusedNotifier.value;

/// Whether the focused node is in the navbar, asked of the node, as the bar's
/// flags can outlast a menu that closed with focus in it.
bool get _focusInNavbar {
  final context = FocusManager.instance.primaryFocus?.context;
  return context != null && context.mounted && _inChrome(context as Element);
}

/// The library as main draws it with the option off, measured there.
const _offRects = {
  (_Layout.tv, LibraryStyle.classic): (
    Rect.fromLTRB(51.8, 146.1, 73.5, 167.8),
    Rect.fromLTRB(368.3, 12.1, 499.8, 43.0),
    Rect.fromLTRB(50.1, 204.8, 144.4, 388.0),
  ),
  (_Layout.tv, LibraryStyle.modern): (
    Rect.fromLTRB(57.6, 60.9, 91.0, 94.3),
    Rect.fromLTRB(50.1, 13.4, 201.6, 42.6),
    Rect.fromLTRB(50.1, 235.7, 144.4, 418.9),
  ),
  (_Layout.tv, LibraryStyle.docked): (
    Rect.fromLTRB(18.4, 23.8, 51.8, 57.2),
    Rect.fromLTRB(61.8, 20.0, 193.3, 45.1),
    Rect.fromLTRB(300.5, 128.7, 389.6, 304.0),
  ),
  (_Layout.desktop, LibraryStyle.classic): (
    Rect.fromLTRB(62.0, 173.0, 88.0, 199.0),
    Rect.fromLTRB(506.3, 13.5, 663.8, 50.5),
    Rect.fromLTRB(60.0, 230.7, 162.9, 435.1),
  ),
  (_Layout.desktop, LibraryStyle.modern): (
    Rect.fromLTRB(69.0, 72.0, 109.0, 112.0),
    Rect.fromLTRB(60.0, 16.0, 241.5, 51.0),
    Rect.fromLTRB(60.0, 267.7, 162.9, 472.1),
  ),
  (_Layout.desktop, LibraryStyle.docked): (
    Rect.fromLTRB(22.0, 28.5, 62.0, 68.5),
    Rect.fromLTRB(74.0, 24.0, 231.5, 54.0),
    Rect.fromLTRB(360.0, 143.3, 470.4, 358.9),
  ),
  (_Layout.phone, LibraryStyle.classic): (
    Rect.fromLTRB(134.0, 158.0, 160.0, 184.0),
    Rect.fromLTRB(61.3, 55.0, 218.8, 92.0),
    Rect.fromLTRB(16.0, 208.0, 127.3, 425.0),
  ),
  (_Layout.phone, LibraryStyle.modern): (
    Rect.fromLTRB(18.0, 57.0, 54.0, 93.0),
    Rect.fromLTRB(64.0, 61.0, 209.5, 89.0),
    Rect.fromLTRB(16.0, 231.0, 127.3, 448.0),
  ),
  (_Layout.phone, LibraryStyle.docked): (
    Rect.fromLTRB(18.0, 57.0, 54.0, 93.0),
    Rect.fromLTRB(64.0, 61.0, 209.5, 89.0),
    Rect.fromLTRB(16.0, 177.0, 127.3, 394.0),
  ),
};

void _expectRect(Rect actual, Rect expected, String what) {
  for (final (a, e) in [
    (actual.left, expected.left),
    (actual.top, expected.top),
    (actual.right, expected.right),
    (actual.bottom, expected.bottom),
  ]) {
    expect(a, closeTo(e, 0.1), reason: '$what $actual, main has $expected');
  }
}

List<NavbarPosition> _positionsOn(_Layout layout) => [
  NavbarPosition.top,
  NavbarPosition.left,
  if (layout == _Layout.phone) NavbarPosition.bottom,
];

/// Every way each navbar can be drawn.
final _navbarStyles = <(String, NavbarPosition, Future<void> Function())>[
  for (final style in TopNavbarStyle.values)
    (
      '${style.name} top',
      NavbarPosition.top,
      () => _prefs.set(UserPreferences.topNavbarStyle, style),
    ),
  for (final style in SidebarStyle.values)
    (
      '${style.name} left',
      NavbarPosition.left,
      () => _prefs.set(UserPreferences.sidebarStyle, style),
    ),
  for (final style in BottomNavbarStyle.values)
    (
      '${style.name} bottom',
      NavbarPosition.bottom,
      () => _prefs.set(UserPreferences.bottomNavbarStyle, style),
    ),
];

const _moviesLib = AggregatedLibrary(
  id: 'lib-1',
  name: 'Movies',
  collectionType: 'movies',
  serverId: 'server',
);
const _showsLib = AggregatedLibrary(
  id: 'lib-2',
  name: 'Shows',
  collectionType: 'tvshows',
  serverId: 'server',
);
// Another server can number its libraries the same way.
const _filmsLib = AggregatedLibrary(
  id: 'lib-1',
  name: 'Films',
  collectionType: 'movies',
  serverId: 'other',
);

class _NavLibraries extends ChangeNotifier implements UserViewsRepository {
  _NavLibraries([this.libraries = const [_moviesLib, _showsLib, _filmsLib]]);

  final List<AggregatedLibrary> libraries;

  @override
  Future<List<AggregatedLibrary>> getUserViews() async => libraries;

  @override
  List<String>? get cachedMyMediaExcludes => const [];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _NoGameLibraries extends Fake implements GameLibraryRegistry {
  @override
  bool get loaded => false;

  @override
  Future<void> refresh() async {}
}

String _routeOf(AggregatedLibrary lib) =>
    libraryRoute(lib.id, lib.collectionType, lib.name, serverId: lib.serverId);

/// The route of [lib]'s Atlas panel link named by [label].
String _atlasLink(
  AggregatedLibrary lib,
  String Function(AppLocalizations l10n) label,
) {
  final l10n = AppLocalizationsEn();
  return atlasLibraryLinks(
    l10n,
    lib,
  ).firstWhere((link) => link.label == label(l10n)).route;
}

/// [route] as the Atlas panel opens it from the page [router] is on.
String _fromPanel(GoRouter router, String route) =>
    withLibraryQuery(route, router.routerDelegate.currentConfiguration.uri);

GoRoute _appRoute(String path) => appRouter.configuration.routes
    .whereType<GoRoute>()
    .firstWhere((route) => route.path == path);

/// The app's own browse routes over an empty home, with the three libraries
/// in the navbar, and [location] pushed as a library tile pushes it.
Future<GoRouter> _pumpApp(
  WidgetTester tester,
  _Layout layout,
  String location, {
  bool keep = true,
  NavbarPosition position = NavbarPosition.top,
  List<AggregatedLibrary> libraries = const [_moviesLib, _showsLib, _filmsLib],
}) async {
  await _prefs.set(UserPreferences.keepNavbarInLibraries, keep);
  await _prefs.set(UserPreferences.navbarPosition, position);
  GetIt.instance
    ..unregister<UserViewsRepository>()
    ..registerSingleton<UserViewsRepository>(_NavLibraries(libraries));
  _useLayout(tester, layout);
  final library = _appRoute(Destinations.libraryBrowse);
  final router = GoRouter(
    initialLocation: Destinations.home,
    observers: [routeLifecycleObserver, FocusRouteObserver()],
    routes: [
      GoRoute(
        path: Destinations.home,
        builder: (_, _) => const SizedBox.shrink(),
      ),
      GoRoute(
        path: library.path,
        builder: library.builder,
        routes: [
          for (final child in library.routes.whereType<GoRoute>())
            GoRoute(path: child.path, builder: child.builder),
        ],
      ),
      for (final path in [
        Destinations.genreBrowse,
        Destinations.studioBrowse,
        Destinations.musicBrowse,
        Destinations.allFavorites,
        Destinations.allGenres,
      ])
        GoRoute(path: path, builder: _appRoute(path).builder),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    MaterialApp.router(
      theme: AppTheme.buildTheme(ThemeRegistry.active),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: layout == _Layout.tv ? tvAppBuilder : null,
      routerConfig: router,
    ),
  );
  await tester.pump();
  unawaited(router.push(location));
  await tester.pump(const Duration(seconds: 2));
  await settleFocus(tester);
  return router;
}

/// The library pages on the stack, the covered ones too.
int get _libraryPages =>
    find.byType(LibraryBrowseScreen, skipOffstage: false).evaluate().length;

/// Whether the focused node sits in the widget keyed [key].
bool _focusIsIn(Key key) {
  final context = FocusManager.instance.primaryFocus?.context;
  if (context == null || !context.mounted) return false;
  if (context.widget.key == key) return true;
  var found = false;
  context.visitAncestorElements((element) {
    found = element.widget.key == key;
    return !found;
  });
  return found;
}

/// Into the navbar, then on with [step] to the button keyed [key], and
/// selects it.
Future<void> _selectInNavbar(
  WidgetTester tester,
  Key key,
  LogicalKeyboardKey step,
) async {
  if (!_focusInNavbar) {
    NavigationLayout.focusNavbar();
    await settleFocus(tester);
  }
  final passed = <String?>[];
  for (var i = 0; i < 12 && !_focusIsIn(key); i++) {
    passed.add(_focusLabel);
    await _press(tester, step);
  }
  expect(_focusIsIn(key), isTrue, reason: 'no way to $key past $passed');
  await _press(tester, LogicalKeyboardKey.select);
  await tester.pump(const Duration(seconds: 2));
  await settleFocus(tester);
}

/// Exactly one Back on screen off TV, in the top bar when [inBar] and else in
/// the page's header, and none on TV.
void _expectOneBack(_Layout layout, {required bool inBar}) {
  final backs = find.byIcon(Icons.arrow_back).evaluate().toList();
  expect(backs, hasLength(layout == _Layout.tv ? 0 : 1));
  for (final back in backs) {
    expect(_inChrome(back), inBar, reason: inBar ? 'not in the bar' : 'in the bar');
    if (inBar) {
      expect(
        find.ancestor(
          of: find.byElementPredicate((e) => identical(e, back)),
          matching: find.byType(TopToolbar),
        ),
        findsOneWidget,
      );
    }
  }
}

/// The page holds the D-pad, out of the navbar.
void _expectFocusOnPage() {
  final focused = FocusManager.instance.primaryFocus;
  expect(focused, isNotNull);
  expect(focused, isNot(isA<FocusScopeNode>()));
  expect(_focusInNavbar, isFalse);
}

/// The overflows each page shows under the test font with the option off,
/// as main does: card text a pixel over its box, and headers whose title the
/// test font draws wider than a real font would.
const _mainOverflows = <(String, _Layout), Set<String>>{
  ('favorites', _Layout.tv): {'media_card.dart bottom 1.3'},
  ('favorites', _Layout.phone): {
    'media_card.dart bottom 1.2',
    'favorites_screen.dart right 0.500',
  },
  ('all genres', _Layout.phone): {'all_genres_screen.dart right 4.5'},
  ('library genres', _Layout.phone): {'library_genres_screen.dart right 96'},
};

/// What those overflows become with the navbar on top off TV, where the
/// header leaves Back to the bar and its title gets the room.
const _keptTopOverflows = <(String, _Layout), Set<String>>{
  ('library genres', _Layout.phone): {'library_genres_screen.dart right 36'},
};

/// An overflow error as the file of the widget that overflowed, the edge and
/// how far, or null for any other error.
String? _overflowOf(FlutterErrorDetails details) {
  final text = details.toString();
  final overflow = RegExp(
    r'overflowed by ([0-9.]+) pixels on the (\w+)',
  ).firstMatch(text);
  if (overflow == null) return null;
  final file = RegExp(r'(\w+\.dart):\d+:\d+').firstMatch(text)?.group(1);
  return '$file ${overflow.group(2)} ${overflow.group(1)}';
}

/// Runs [body] letting through only the overflows [page] shows on [layout]
/// on main, or with [position] those in [_keptTopOverflows], and returns those
/// it saw. Any other overflow fails the test.
Future<Set<String>> _allowingMainOverflows(
  String page,
  _Layout layout,
  Future<void> Function() body, {
  NavbarPosition? position,
  Set<String> also = const {},
}) async {
  final allowed = {
    ...?_mainOverflows[(page, layout)],
    if (position == NavbarPosition.top) ...?_keptTopOverflows[(page, layout)],
    ...also,
  };
  final seen = <String>{};
  final original = FlutterError.onError;
  FlutterError.onError = (details) {
    final overflow = _overflowOf(details);
    if (overflow != null && allowed.contains(overflow)) {
      seen.add(overflow);
      return;
    }
    original?.call(details);
  };
  try {
    await body();
  } finally {
    FlutterError.onError = original;
  }
  return seen;
}

/// Each way the navbar opens a library: what it needs set first, the layout
/// and bar it shows in, and how it picks a library.
final _libraryPickers =
    <
      (
        String,
        Future<void> Function(),
        _Layout,
        NavbarPosition,
        Future<void> Function(WidgetTester, AggregatedLibrary),
      )
    >[
      (
        'a toolbar button',
        () => _prefs.set(UserPreferences.showLibrariesIndividually, true),
        _Layout.tv,
        NavbarPosition.top,
        (tester, lib) => _selectInNavbar(
          tester,
          ObjectKey(lib),
          LogicalKeyboardKey.arrowRight,
        ),
      ),
      (
        'the toolbar menu',
        () => _prefs.set(UserPreferences.showLibrariesIndividually, false),
        _Layout.desktop,
        NavbarPosition.top,
        (tester, lib) async {
          await tester.tap(find.byKey(const ValueKey('toolbar_libraries')));
          await tester.pumpAndSettle();
          await tester.tap(find.text(lib.name).last);
          await tester.pump(const Duration(seconds: 2));
          await settleFocus(tester);
        },
      ),
      (
        'the TV toolbar menu',
        () => _prefs.set(UserPreferences.showLibrariesIndividually, false),
        _Layout.tv,
        NavbarPosition.top,
        (tester, lib) async {
          await _selectInNavbar(
            tester,
            const ValueKey('toolbar_libraries_inline_tv'),
            LogicalKeyboardKey.arrowRight,
          );
          for (var i = 0; i < 6 && !_focusedText(lib.name); i++) {
            await _press(tester, LogicalKeyboardKey.arrowRight);
          }
          expect(_focusedText(lib.name), isTrue);
          await _press(tester, LogicalKeyboardKey.select);
          await tester.pump(const Duration(seconds: 2));
          await settleFocus(tester);
        },
      ),
      (
        'an Atlas panel',
        () async {
          await _prefs.set(UserPreferences.showLibrariesIndividually, true);
          await _prefs.set(
            UserPreferences.topNavbarStyle,
            TopNavbarStyle.atlas,
          );
        },
        _Layout.tv,
        NavbarPosition.top,
        (tester, lib) async {
          if (!_focusInNavbar) {
            NavigationLayout.focusNavbar();
            await settleFocus(tester);
          }
          for (var i = 0; i < 12 && !_focusIsIn(ObjectKey(lib)); i++) {
            await _press(tester, LogicalKeyboardKey.arrowRight);
          }
          // Down opens the panel on its first link, Browse All.
          await _press(tester, LogicalKeyboardKey.arrowDown);
          await tester.pump(const Duration(milliseconds: 500));
          expect(_focusedText('Browse All'), isTrue);
          await _press(tester, LogicalKeyboardKey.select);
          await tester.pump(const Duration(seconds: 2));
          await settleFocus(tester);
        },
      ),
      (
        'the sidebar',
        () => _prefs.set(UserPreferences.showLibrariesIndividually, true),
        _Layout.tv,
        NavbarPosition.left,
        (tester, lib) => _selectInNavbar(
          tester,
          ObjectKey(lib),
          LogicalKeyboardKey.arrowDown,
        ),
      ),
      for (final style in [SidebarStyle.reel, SidebarStyle.mosaic])
        (
          'the ${style.name} sidebar',
          () => _prefs.set(UserPreferences.sidebarStyle, style),
          // Desktop hands focus back only on a desktop platform.
          _Layout.tv,
          NavbarPosition.left,
          (tester, lib) async {
            NavigationLayout.focusNavbar();
            await tester.pumpAndSettle();
            final entry = find
                .descendant(
                  of: find.byType(LeftSidebar),
                  matching: find.text(lib.name),
                )
                .hitTestable();
            // A reel turns to an entry first, and opens it on a second tap.
            for (var i = 0; i < 2 && entry.evaluate().isNotEmpty; i++) {
              await tester.tap(entry.last);
              await tester.pumpAndSettle();
            }
            await tester.pump(const Duration(seconds: 2));
            await settleFocus(tester);
          },
        ),
      (
        'the bottom navbar',
        () async {},
        _Layout.phone,
        NavbarPosition.bottom,
        (tester, lib) async {
          await tester.tap(
            find.descendant(
              of: find.byType(BottomNavbar),
              matching: find.text('Libraries'),
            ),
          );
          await tester.pumpAndSettle();
          await tester.tap(find.text(lib.name).last);
          await tester.pump(const Duration(seconds: 2));
          await settleFocus(tester);
        },
      ),
    ];

/// Whether the focused node shows [text].
bool _focusedText(String text) {
  final context = FocusManager.instance.primaryFocus?.context;
  if (context == null || !context.mounted) return false;
  return find
      .descendant(
        of: find.byElementPredicate((e) => identical(e, context)),
        matching: find.text(text),
      )
      .evaluate()
      .isNotEmpty;
}


void main() {
  setUp(_register);
  tearDown(tearDownBottomNav);

  group('with the option off', () {
    for (final layout in _Layout.values) {
      for (final style in LibraryStyle.values) {
        for (final position in _positionsOn(layout)) {
          testWidgets('${layout.name} ${style.name} with the navbar '
              '${position.name} draws as on main', (tester) async {
            await _pumpLibrary(
              tester,
              layout,
              style: style,
              position: position,
              keep: false,
            );
            expect(find.byType(NavigationLayout), findsNothing);
            final (button, title, card) = _offRects[(layout, style)]!;
            final back = find.byIcon(
              layout == _Layout.tv ? Icons.home : Icons.arrow_back,
            );
            _expectRect(tester.getRect(back.first), button, 'first button');
            _expectRect(tester.getRect(find.text('Movies').first), title, 'title');
            _expectRect(
              tester.getRect(find.byType(MediaCard).first),
              card,
              'first card',
            );
            expect(_focusLabel, 'library_home_button');
          });
        }
      }
    }
  });

  group('with the option on', () {
    for (final layout in _Layout.values) {
      for (final style in LibraryStyle.values) {
        for (final position in _positionsOn(layout)) {
          testWidgets('${layout.name} ${style.name} keeps the navbar '
              '${position.name} clear of the page', (tester) async {
            await _pumpLibrary(
              tester,
              layout,
              style: style,
              position: position,
            );
            final navigation = tester.widget<NavigationLayout>(
              find.byType(NavigationLayout),
            );
            final barBack =
                position == NavbarPosition.top && layout != _Layout.tv;
            expect(navigation.showBackButton, barBack);
            _expectClearOfNavbar(tester, position);
            // One Back off TV, in the top bar or else in the header, and
            // Home only in the bar.
            _expectOneBack(layout, inBar: barBack);
            final homeInPage = find.byIcon(Icons.home).evaluate().where(
              (e) => !_inChrome(e),
            );
            expect(homeInPage, isEmpty);
            // A phone lands on the header's first control, or on the first
            // card like elsewhere once the top bar has taken Back from it.
            expect(
              _focusLabel,
              layout != _Layout.phone || barBack
                  ? 'grid_item:0'
                  : 'library_home_button',
            );
            expect(tester.takeException(), isNull);
          });
        }
      }
    }

    for (final (style, sidebar) in [
      for (final style in LibraryStyle.values)
        for (final sidebar in SidebarStyle.values) (style, sidebar),
    ]) {
      testWidgets('the ${sidebar.name} desktop rail leaves the ${style.name} '
          'page clear', (tester) async {
        // The sidebar is a rail only on a real desktop.
        debugDefaultTargetPlatformOverride = TargetPlatform.windows;
        try {
          await _prefs.set(UserPreferences.sidebarStyle, sidebar);
          await _pumpLibrary(
            tester,
            _Layout.desktop,
            style: style,
            position: NavbarPosition.left,
          );
          expect(
            find.descendant(
              of: find.byType(LeftSidebar),
              matching: find.byIcon(Icons.menu),
            ),
            findsNothing,
          );
          _expectClearOfNavbar(tester, NavbarPosition.left);
          expect(_focusLabel, 'grid_item:0');
        } finally {
          await tester.pumpWidget(const SizedBox());
          debugDefaultTargetPlatformOverride = null;
        }
      });
    }

    for (final layout in _Layout.values) {
      for (final (name, position, pick) in _navbarStyles) {
        if (!_positionsOn(layout).contains(position)) continue;
        testWidgets('the $name navbar on ${layout.name} leaves every library '
            'style clear', (tester) async {
          await pick();
          for (final style in LibraryStyle.values) {
            await _pumpLibrary(
              tester,
              layout,
              style: style,
              position: position,
            );
            _expectClearOfNavbar(tester, position);
            expect(tester.takeException(), isNull, reason: style.name);
            await tester.pumpWidget(const SizedBox());
          }
        });
      }
    }

    testWidgets('the last row and the Docked bar clear the bottom navbar', (
      tester,
    ) async {
      await _pumpLibrary(
        tester,
        _Layout.phone,
        style: LibraryStyle.docked,
        position: NavbarPosition.bottom,
      );
      final navbar = tester.getRect(find.byType(BottomNavbar));
      expect(
        tester.getRect(find.byType(DockedLibraryBar)).bottom,
        lessThanOrEqualTo(navbar.top),
      );
      final scrollable = tester.state<ScrollableState>(
        find
            .descendant(
              of: find.byType(CustomScrollView),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      scrollable.position.jumpTo(scrollable.position.maxScrollExtent);
      await tester.pump();
      expect(
        tester.getRect(find.byType(MediaCard).last).bottom,
        lessThanOrEqualTo(tester.getRect(find.byType(DockedLibraryBar)).top),
      );
    });

    for (final layout in _Layout.values) {
      testWidgets('music playing on ${layout.name} moves the page down once, '
          'by the music bar under the top navbar', (tester) async {
        await _pumpLibrary(tester, layout);
        final title = find.text('Movies').first;
        final before = tester.getRect(title).top;
        final barBefore = tester.getRect(find.byType(TopToolbar)).height;

        GetIt.instance<PlaybackManager>().queueService.setQueue([testTrack]);
        await settleFocus(tester);
        final grown = tester.getRect(find.byType(TopToolbar)).height - barBefore;
        expect(grown, greaterThan(0));
        expect(tester.getRect(title).top - before, closeTo(grown, 0.5));
        _expectClearOfNavbar(tester, NavbarPosition.top);
      });
    }

    testWidgets('a track on the bottom navbar keeps the last row clear', (
      tester,
    ) async {
      await _pumpLibrary(
        tester,
        _Layout.phone,
        position: NavbarPosition.bottom,
      );
      GetIt.instance<PlaybackManager>().queueService.setQueue([testTrack]);
      await settleFocus(tester);
      final scrollable = tester.state<ScrollableState>(
        find
            .descendant(
              of: find.byType(CustomScrollView),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      scrollable.position.jumpTo(scrollable.position.maxScrollExtent);
      await tester.pump();
      expect(
        tester.getRect(find.byType(MediaCard).last).bottom,
        lessThanOrEqualTo(tester.getRect(find.byType(BottomNavbar)).top),
      );
    });

    testWidgets('turning it on and off follows at once', (tester) async {
      await _pumpLibrary(tester, _Layout.tv, keep: false);
      expect(find.byType(NavigationLayout), findsNothing);
      expect(find.byIcon(Icons.home), findsOneWidget);

      await _prefs.set(UserPreferences.keepNavbarInLibraries, true);
      await settleFocus(tester);
      expect(find.byType(NavigationLayout), findsOneWidget);
      _expectClearOfNavbar(tester, NavbarPosition.top);

      await _prefs.set(UserPreferences.keepNavbarInLibraries, false);
      await settleFocus(tester);
      expect(find.byType(NavigationLayout), findsNothing);
      _expectRect(
        tester.getRect(find.byType(MediaCard).first),
        _offRects[(_Layout.tv, LibraryStyle.classic)]!.$3,
        'first card',
      );
    });
  });

  group('D-pad with the option on', () {
    for (final style in LibraryStyle.values) {
      testWidgets('${style.name}: Up reaches the top navbar and Down comes '
          'back to the page', (tester) async {
        await _pumpLibrary(tester, _Layout.tv, style: style);
        expect(_focusLabel, 'grid_item:0');
        for (var i = 0; i < 6 && !_navbarFocused; i++) {
          await _press(tester, LogicalKeyboardKey.arrowUp);
        }
        expect(TopToolbar.isFocusedNotifier.value, isTrue);

        await _press(tester, LogicalKeyboardKey.arrowDown);
        expect(_navbarFocused, isFalse);
        expect(FocusManager.instance.primaryFocus, isNot(isA<FocusScopeNode>()));
      });

      testWidgets('${style.name}: Left reaches the left navbar and Right '
          'comes back to the page', (tester) async {
        await _pumpLibrary(
          tester,
          _Layout.tv,
          style: style,
          position: NavbarPosition.left,
        );
        expect(_focusLabel, 'grid_item:0');
        for (var i = 0; i < 3 && !_navbarFocused; i++) {
          await _press(tester, LogicalKeyboardKey.arrowLeft);
        }
        expect(LeftSidebar.isFocusedNotifier.value, isTrue);

        await _press(tester, LogicalKeyboardKey.arrowRight);
        expect(_navbarFocused, isFalse);
        expect(FocusManager.instance.primaryFocus, isNot(isA<FocusScopeNode>()));
      });

      for (final position in [NavbarPosition.top, NavbarPosition.left]) {
        testWidgets('${style.name}: the TV search field lets go toward the '
            '${position.name} navbar', (tester) async {
          await _pumpLibrary(
            tester,
            _Layout.tv,
            style: style,
            position: position,
          );
          tester
              .widget<LocalSearchField>(find.byType(LocalSearchField))
              .focusNode
              .requestFocus();
          await settleFocus(tester);
          expect(_navbarFocused, isFalse);
          await _press(
            tester,
            position == NavbarPosition.top
                ? LogicalKeyboardKey.arrowUp
                : LogicalKeyboardKey.arrowLeft,
          );
          expect(_navbarFocused, isTrue);
        });
      }
    }

    for (final style in LibraryStyle.values) {
      for (final position in [NavbarPosition.top, NavbarPosition.left]) {
        testWidgets('${style.name}: the D-pad reaches every control with the '
            'navbar ${position.name}', (tester) async {
          Future<void> pump() => _pumpLibrary(
            tester,
            _Layout.tv,
            style: style,
            position: position,
          );
          await pump();
          final problems = await crawlFocus(
            tester,
            screen: find.byType(LibraryBrowseScreen),
            repump: pump,
            // The bar has crawls of its own.
            isTarget: (node) {
              final element = node.context;
              return element is Element && !_inChrome(element);
            },
          );
          expect(problems, isEmpty, reason: problems.join('\n'));
        });
      }
    }

    for (final (name, position, pick) in _navbarStyles) {
      if (position == NavbarPosition.bottom) continue;
      testWidgets('the $name navbar takes the D-pad and gives it back', (
        tester,
      ) async {
        await pick();
        await _pumpLibrary(tester, _Layout.tv, position: position);
        final top = position == NavbarPosition.top;
        final into = top
            ? LogicalKeyboardKey.arrowUp
            : LogicalKeyboardKey.arrowLeft;
        for (var i = 0; i < 6 && !_navbarFocused; i++) {
          await _press(tester, into);
        }
        expect(_navbarFocused, isTrue);
        await _press(
          tester,
          top ? LogicalKeyboardKey.arrowDown : LogicalKeyboardKey.arrowRight,
        );
        expect(_navbarFocused, isFalse);
        expect(
          FocusManager.instance.primaryFocus,
          isNot(isA<FocusScopeNode>()),
        );
      });
    }

    testWidgets('the first control in the header takes over from Home', (
      tester,
    ) async {
      await _prefs.set(UserPreferences.showAlphabeticalFilters, false);
      await _pumpLibrary(tester, _Layout.tv);
      // Up from the top row goes to the header.
      await _press(tester, LogicalKeyboardKey.arrowUp);
      expect(_focusLabel, 'library_sort_button');
    });

    testWidgets('a page arriving while the navbar has focus leaves it there', (
      tester,
    ) async {
      final nextPage = Completer<void>();
      when(
        () => _client.itemsApi,
      ).thenReturn(_MoviesItemsApi(total: 40, nextPage: nextPage.future));
      await _pumpLibrary(tester, _Layout.tv);
      expect(_focusLabel, 'grid_item:0');
      for (var i = 0; i < 6 && !_navbarFocused; i++) {
        await _press(tester, LogicalKeyboardKey.arrowUp);
      }
      expect(TopToolbar.isFocusedNotifier.value, isTrue);

      nextPage.complete();
      await settleFocus(tester);
      expect(find.text('Movie 12'), findsWidgets);
      expect(TopToolbar.isFocusedNotifier.value, isTrue);
    });

    testWidgets('content that comes while the viewer is in the navbar leaves '
        'focus where they take it', (tester) async {
      final firstPage = Completer<void>();
      final nextPage = Completer<void>();
      when(() => _client.itemsApi).thenReturn(
        _MoviesItemsApi(
          total: 40,
          firstPage: firstPage.future,
          nextPage: nextPage.future,
        ),
      );
      await _pumpLibrary(tester, _Layout.tv);
      NavigationLayout.focusNavbar();
      await settleFocus(tester);
      expect(_navbarFocused, isTrue);

      firstPage.complete();
      await tester.pump(const Duration(seconds: 1));
      await settleFocus(tester);
      expect(_navbarFocused, isTrue);

      await _press(tester, LogicalKeyboardKey.arrowDown);
      expect(_navbarFocused, isFalse);
      for (var i = 0; i < 6 && !(_focusLabel?.startsWith('grid_item') ?? false); i++) {
        await _press(tester, LogicalKeyboardKey.arrowDown);
      }
      await _press(tester, LogicalKeyboardKey.arrowRight);
      final chosen = _focusLabel;
      expect(chosen, startsWith('grid_item'));
      expect(chosen, isNot('grid_item:0'));

      nextPage.complete();
      await tester.pump(const Duration(seconds: 1));
      await settleFocus(tester);
      expect(_focusLabel, chosen);
    });

    testWidgets('focus waits for the cards instead of landing in the navbar', (
      tester,
    ) async {
      final firstPage = Completer<void>();
      when(
        () => _client.itemsApi,
      ).thenReturn(_MoviesItemsApi(firstPage: firstPage.future));
      await _pumpLibrary(tester, _Layout.tv);
      expect(find.byType(MediaCard), findsNothing);
      expect(_navbarFocused, isFalse);
      firstPage.complete();
      await tester.pump(const Duration(seconds: 1));
      await settleFocus(tester);
      expect(_focusLabel, 'grid_item:0');
    });

    for (final position in [NavbarPosition.top, NavbarPosition.left]) {
      testWidgets('Back leaves from the page and from the ${position.name} '
          'navbar', (tester) async {
        await _pumpLibrary(tester, _Layout.tv, position: position);
        final screen = find.byType(LibraryBrowseScreen);
        await expectBackPops(
          tester,
          screen,
          from: FocusManager.instance.primaryFocus,
        );

        await _pumpLibrary(tester, _Layout.tv, position: position);
        NavigationLayout.focusNavbar();
        await settleFocus(tester);
        expect(_navbarFocused, isTrue);
        await expectBackPops(tester, screen);
      });
    }
  });

  group('the other library pages', () {
    /// Each page, the first card it draws, and its header and first card as
    /// main draws them on a TV and a phone with the option off.
    final pages = <String, (Widget Function(), Finder, (Rect, Rect), (Rect, Rect))>{
      'favorites': (
        () => const FavoritesScreen(),
        find.byType(MediaCard),
        (
          const Rect.fromLTRB(50.1, 140.2, 78.5, 168.6),
          const Rect.fromLTRB(50.1, 252.7, 136.7, 417.7),
        ),
        (
          const Rect.fromLTRB(159.0, 100.0, 193.0, 134.0),
          const Rect.fromLTRB(16.0, 216.0, 127.3, 425.0),
        ),
      ),
      'all genres': (
        () => const AllGenresScreen(),
        find.byType(GenreGridCard),
        (
          const Rect.fromLTRB(328.7, 16.7, 363.8, 51.8),
          const Rect.fromLTRB(50.1, 75.1, 255.0, 190.4),
        ),
        (
          const Rect.fromLTRB(16.0, 55.0, 58.0, 97.0),
          const Rect.fromLTRB(16.0, 125.0, 374.0, 326.4),
        ),
      ),
      'library genres': (
        () => const LibraryGenresScreen(libraryId: 'lib-1'),
        find.byType(GenreGridCard),
        (
          const Rect.fromLTRB(290.6, 6.7, 330.7, 46.7),
          const Rect.fromLTRB(50.1, 70.1, 145.9, 213.8),
        ),
        (
          const Rect.fromLTRB(16.0, 47.0, 64.0, 95.0),
          const Rect.fromLTRB(16.0, 123.0, 124.7, 286.0),
        ),
      ),
      'Classic music': (
        () => const MusicBrowseScreen(libraryId: 'lib-1'),
        find.text('Movie 0'),
        (
          const Rect.fromLTRB(50.1, 44.2, 93.5, 87.7),
          const Rect.fromLTRB(253.8, 213.7, 395.5, 242.1),
        ),
        (
          const Rect.fromLTRB(20.0, 100.0, 72.0, 152.0),
          const Rect.fromLTRB(142.0, 247.0, 269.8, 273.0),
        ),
      ),
    };

    Finder headerButtons() => find.byWidgetPredicate(
      (w) => w is FocusableToolbarButton || w is IconButton,
    );

    for (final MapEntry(key: name, value: (page, card, tvRects, phoneRects))
        in pages.entries) {
      for (final layout in [_Layout.tv, _Layout.phone]) {
        testWidgets('$name on ${layout.name} draws as on main with the '
            'option off', (tester) async {
          final seen = await _allowingMainOverflows(name, layout, () async {
            await _prefs.set(UserPreferences.keepNavbarInLibraries, false);
            await _pumpScreen(tester, layout, page());
            expect(find.byType(NavigationLayout), findsNothing);
            final (button, first) = layout == _Layout.tv ? tvRects : phoneRects;
            _expectRect(
              tester.getRect(headerButtons().first),
              button,
              'first button',
            );
            _expectRect(tester.getRect(card.first), first, 'first card');
          });
          // What it lets through is what this page shows on main.
          expect(seen, _mainOverflows[(name, layout)] ?? isEmpty);
        });

        for (final position in _positionsOn(layout)) {
          testWidgets('$name on ${layout.name} keeps the navbar '
              '${position.name} clear of the page', (tester) async {
            await _allowingMainOverflows(name, layout, position: position, () async {
              await _prefs.set(UserPreferences.navbarPosition, position);
              await _prefs.set(UserPreferences.keepNavbarInLibraries, true);
              await _pumpScreen(tester, layout, page());
              final barBack =
                  position == NavbarPosition.top && layout != _Layout.tv;
              expect(
                tester
                    .widget<NavigationLayout>(find.byType(NavigationLayout))
                    .showBackButton,
                barBack,
              );
              final navbar = _navbarRect(tester, position);
              final buttons = [
                for (final element in headerButtons().evaluate())
                  if (!_inChrome(element))
                    tester.getRect(
                      find.byElementPredicate((e) => identical(e, element)),
                    ),
              ];
              final firstCard = tester.getRect(card.first);
              for (final rect in [...buttons, firstCard]) {
                expect(
                  navbar.overlaps(rect),
                  isFalse,
                  reason: '$rect under the navbar at $navbar',
                );
              }
              // One Back off TV, in the top bar or else in the header, and
              // Home only in the bar.
              bool inPage(Element e) => !_inChrome(e);
              _expectOneBack(layout, inBar: barBack);
              expect(find.byIcon(Icons.home).evaluate().where(inPage), isEmpty);
              if (layout == _Layout.tv) {
                // Focus lands on the page under its header, out of the bar.
                final focused = FocusManager.instance.primaryFocus!;
                expect(focused, isNot(isA<FocusScopeNode>()));
                expect(_navbarFocused, isFalse);
                expect(
                  focused.rect.top,
                  greaterThanOrEqualTo(
                    buttons.isEmpty ? firstCard.top - 1 : buttons.first.bottom,
                  ),
                );
              }
            });
          });
        }
      }

      for (final position in [NavbarPosition.top, NavbarPosition.left]) {
        testWidgets('$name: the D-pad goes into the ${position.name} navbar '
            'and back', (tester) async {
          await _allowingMainOverflows(name, _Layout.tv, () async {
            await _prefs.set(UserPreferences.navbarPosition, position);
            await _prefs.set(UserPreferences.keepNavbarInLibraries, true);
            await _pumpScreen(tester, _Layout.tv, page());
            final start = FocusManager.instance.primaryFocus;
            expect(_navbarFocused, isFalse);
            final key = position == NavbarPosition.top
                ? LogicalKeyboardKey.arrowUp
                : LogicalKeyboardKey.arrowLeft;
            for (var i = 0; i < 6 && !_navbarFocused; i++) {
              await _press(tester, key);
            }
            expect(_navbarFocused, isTrue, reason: 'from ${start?.debugLabel}');

            await _press(
              tester,
              position == NavbarPosition.top
                  ? LogicalKeyboardKey.arrowDown
                  : LogicalKeyboardKey.arrowRight,
            );
            expect(_navbarFocused, isFalse);
            expect(
              FocusManager.instance.primaryFocus,
              isNot(isA<FocusScopeNode>()),
            );
          });
        });
      }
    }
  });

  group('empty library pages', () {
    for (final (name, page) in [
      ('favorites', () => const FavoritesScreen() as Widget),
      ('all genres', () => const AllGenresScreen()),
      ('video library', () => const LibraryBrowseScreen(libraryId: 'lib-1')),
    ]) {
      testWidgets('$name with nothing in it lands on the header, and Up '
          'reaches the navbar', (tester) async {
        when(() => _client.itemsApi).thenReturn(_MoviesItemsApi(total: 0));
        await _prefs.set(UserPreferences.keepNavbarInLibraries, true);
        await _pumpScreen(tester, _Layout.tv, page());
        final focused = FocusManager.instance.primaryFocus;
        expect(focused, isNotNull);
        expect(focused, isNot(isA<FocusScopeNode>()));
        expect(_navbarFocused, isFalse);
        expect(_inChrome(focused!.context! as Element), isFalse);
        for (var i = 0; i < 6 && !_navbarFocused; i++) {
          await _press(tester, LogicalKeyboardKey.arrowUp);
        }
        expect(TopToolbar.isFocusedNotifier.value, isTrue);
      });
    }

    testWidgets('a library without genres has nothing to focus on TV, so the '
        'navbar takes it', (tester) async {
      when(() => _client.itemsApi).thenReturn(_MoviesItemsApi(total: 0));
      await _prefs.set(UserPreferences.keepNavbarInLibraries, true);
      await _pumpScreen(
        tester,
        _Layout.tv,
        const LibraryGenresScreen(libraryId: 'lib-1'),
      );
      expect(TopToolbar.isFocusedNotifier.value, isTrue);
    });
  });

  group('moving between pages through the navbar', () {
    for (final (name, setUpBar, layout, position, pick) in _libraryPickers) {
      testWidgets('$name leaves the open library as it is, and opens another '
          'one or the same one on another server', (tester) async {
        await setUpBar();
        await _pumpApp(
          tester,
          layout,
          _routeOf(_moviesLib),
          position: position,
        );
        expect(_libraryPages, 1);

        final shows = find.text('Shows').evaluate().length;
        await pick(tester, _moviesLib);
        expect(_libraryPages, 1, reason: 'the open library went on again');
        expect(find.text('Browse All'), findsNothing);
        expect(
          find.text('Shows').evaluate().length,
          shows,
          reason: 'a menu stayed open',
        );
        if (layout != _Layout.phone) _expectFocusOnPage();

        await pick(tester, _showsLib);
        expect(_libraryPages, 2);
        expect(find.text('Show 0'), findsWidgets);

        await pick(tester, _filmsLib);
        expect(_libraryPages, 3);
      });
    }

    for (final (name, setUpBar, layout, position, pick) in _libraryPickers) {
      if (layout == _Layout.phone) continue;
      testWidgets('another library from $name lands on its first card, and '
          'Back comes back to the card left or the bar', (tester) async {
        await setUpBar();
        await _pumpApp(
          tester,
          layout,
          _routeOf(_moviesLib),
          position: position,
        );
        expect(_focusLabel, 'grid_item:0');
        await _press(tester, LogicalKeyboardKey.arrowRight);
        expect(_focusLabel, 'grid_item:1');

        await pick(tester, _showsLib);
        expect(find.text('Show 0'), findsWidgets);
        expect(_focusInNavbar, isFalse);
        expect(_focusLabel, 'grid_item:0');

        await tester.binding.handlePopRoute();
        await tester.pump(const Duration(seconds: 1));
        await settleFocus(tester);
        expect(_libraryPages, 1);
        expect(find.text('Movie 0'), findsWidgets);
        if (_focusInNavbar) {
          // Back in the bar it was left from, as on Home, and on to the page.
          await _press(
            tester,
            position == NavbarPosition.top
                ? LogicalKeyboardKey.arrowDown
                : LogicalKeyboardKey.arrowRight,
          );
          expect(_focusLabel, startsWith('grid_item'));
        } else {
          expect(_focusLabel, 'grid_item:1');
        }
      });
    }

    // Favorites has a tab of its own on the bar, and Genres sits in the hub.
    for (final (route, tile, screen) in [
      (Destinations.allGenres, 'Genres', AllGenresScreen),
    ]) {
      testWidgets('$tile in the bottom navbar hub leaves its open page as it '
          'is', (tester) async {
        await _allowingMainOverflows('all genres', _Layout.phone, () async {
          await _pumpApp(
            tester,
            _Layout.phone,
            route,
            position: NavbarPosition.bottom,
          );
          expect(find.byType(screen, skipOffstage: false), findsOneWidget);
          await tester.tap(
            find.descendant(
              of: find.byType(BottomNavbar),
              matching: find.text('You'),
            ),
          );
          await tester.pumpAndSettle();
          await tester.tap(find.text(tile).last);
          await tester.pump(const Duration(seconds: 2));
          await settleFocus(tester);
          expect(find.byType(screen, skipOffstage: false), findsOneWidget);
        });
      });
    }

    for (final keep in [false, true]) {
      testWidgets('on a page that always has the navbar, the open library '
          'opens again as on main with the option ${keep ? 'on' : 'off'}', (
        tester,
      ) async {
        await _prefs.set(UserPreferences.keepNavbarInLibraries, keep);
        await _prefs.set(UserPreferences.showLibrariesIndividually, true);
        GetIt.instance
          ..unregister<UserViewsRepository>()
          ..registerSingleton<UserViewsRepository>(_NavLibraries());
        _useLayout(tester, _Layout.desktop);
        // Like the music, book and folder pages, whose navbar the option
        // doesn't add, and which it leaves as they are.
        final router = GoRouter(
          initialLocation: _routeOf(_moviesLib),
          routes: [
            GoRoute(
              path: Destinations.libraryBrowse,
              builder: (_, state) => Scaffold(
                body: NavigationLayout(
                  activeRoute: state.uri.path,
                  child: const SizedBox.expand(),
                ),
              ),
            ),
          ],
        );
        addTearDown(router.dispose);
        await tester.pumpWidget(
          MaterialApp.router(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            routerConfig: router,
          ),
        );
        await tester.pumpAndSettle();
        // It marks the same library id on another server too.
        for (final lib in [_moviesLib, _filmsLib]) {
          final button = tester.widget<ExpandableIconButton>(
            find.descendant(
              of: find.byKey(ObjectKey(lib)),
              matching: find.byType(ExpandableIconButton),
              matchRoot: true,
            ),
          );
          expect(button.selected, isTrue, reason: lib.name);
        }
        await tester.tap(find.byKey(const ObjectKey(_moviesLib)));
        await tester.pumpAndSettle();
        expect(
          find.byType(NavigationLayout, skipOffstage: false),
          findsNWidgets(2),
        );
      });
    }

    for (final route in [
      '/genre/Action?genreId=genre-1&includeType=Movie',
      '/studio/Pixar',
    ]) {
      testWidgets('$route, in no library, marks no library in the navbar', (
        tester,
      ) async {
        await _prefs.set(UserPreferences.showLibrariesIndividually, true);
        await _pumpApp(
          tester,
          _Layout.phone,
          route,
          position: NavbarPosition.bottom,
        );
        expect(find.byType(LibraryBrowseScreen), findsOneWidget);
        expect(
          tester.widget<DockBarView>(find.byType(DockBarView)).activeIndex,
          isNull,
        );
      });
    }

    testWidgets('the toolbar marks the library switched to, and only that '
        'one', (tester) async {
      await _prefs.set(UserPreferences.showLibrariesIndividually, true);
      await _pumpApp(tester, _Layout.tv, _routeOf(_moviesLib));
      bool marked(AggregatedLibrary lib) => tester
          .widget<ExpandableIconButton>(
            find.descendant(
              of: find.byKey(ObjectKey(lib)),
              matching: find.byType(ExpandableIconButton),
              matchRoot: true,
            ),
          )
          .selected;
      expect(marked(_moviesLib), isTrue);
      expect(marked(_showsLib), isFalse);
      // The same library id on another server.
      expect(marked(_filmsLib), isFalse);

      await _selectInNavbar(
        tester,
        const ObjectKey(_showsLib),
        LogicalKeyboardKey.arrowRight,
      );
      expect(marked(_showsLib), isTrue);
      expect(marked(_moviesLib), isFalse);
    });

    // Home's My Media names the server by its address and a deep link names
    // none. The navbar has the server's id, or on Plex nothing at all.
    for (final (from, opened) in [
      ('My Media', 'http://server'),
      ('a deep link', null),
    ]) {
      for (final navbarServer in ['server', '']) {
        testWidgets('a library opened from $from is the open one in a navbar '
            'that has ${navbarServer.isEmpty ? 'no server' : 'its id'}', (
          tester,
        ) async {
          final movies = AggregatedLibrary(
            id: _moviesLib.id,
            name: _moviesLib.name,
            collectionType: _moviesLib.collectionType,
            serverId: navbarServer,
          );
          await _prefs.set(UserPreferences.showLibrariesIndividually, true);
          await _pumpApp(
            tester,
            _Layout.tv,
            Destinations.library('lib-1', serverId: opened),
            libraries: [movies, _filmsLib],
          );
          bool marked(AggregatedLibrary lib) => tester
              .widget<ExpandableIconButton>(
                find.descendant(
                  of: find.byKey(ObjectKey(lib)),
                  matching: find.byType(ExpandableIconButton),
                  matchRoot: true,
                ),
              )
              .selected;
          expect(marked(movies), isTrue);
          expect(marked(_filmsLib), isFalse);

          await _selectInNavbar(
            tester,
            ObjectKey(movies),
            LogicalKeyboardKey.arrowRight,
          );
          expect(_libraryPages, 1);
          await _selectInNavbar(
            tester,
            const ObjectKey(_filmsLib),
            LogicalKeyboardKey.arrowRight,
          );
          expect(_libraryPages, 2);
        });
      }
    }

    testWidgets('a filtered library is another page than the library', (
      tester,
    ) async {
      await _prefs.set(UserPreferences.showLibrariesIndividually, true);
      await _pumpApp(
        tester,
        _Layout.tv,
        Destinations.library('lib-1', favorites: true, serverId: 'server'),
      );
      await _selectInNavbar(
        tester,
        const ObjectKey(_moviesLib),
        LogicalKeyboardKey.arrowRight,
      );
      expect(_libraryPages, 2);
    });
  });


  group('the browser going from one library page to the next', () {
    // The web build moves between pages of the navbar with go(), which keeps
    // a page built from the same route.
    for (final (name, from, to, shown, gone) in [
      (
        'a library',
        _routeOf(_moviesLib),
        _routeOf(_showsLib),
        'Show 0',
        'Movie 0',
      ),
      (
        'the same library on another server',
        Destinations.library('lib-1', serverId: 'server'),
        Destinations.library('lib-1', serverId: 'other'),
        'Film 0',
        'Movie 0',
      ),
      (
        'a library with a filter',
        Destinations.library('lib-1', serverId: 'server'),
        Destinations.library('lib-1', favorites: true, serverId: 'server'),
        'Favorite 0',
        'Movie 0',
      ),
      (
        "a library's genres",
        Destinations.libraryGenresOf('lib-1'),
        Destinations.libraryGenresOf('lib-2'),
        'Shows',
        'Movies',
      ),
      (
        'a genre',
        '/genre/Action?genreId=genre-1&parentId=lib-1',
        '/genre/Comedy?genreId=genre-2&parentId=lib-2',
        'Comedy',
        'Action',
      ),
      ('a studio', '/studio/Pixar', '/studio/Ghibli', 'Ghibli', 'Pixar'),
      (
        'Classic music',
        Destinations.musicLibrary('lib-1'),
        Destinations.musicLibrary('lib-2'),
        'Shows',
        'Movies',
      ),
    ]) {
      testWidgets('$name shows the new page', (tester) async {
        await _prefs.set(
          UserPreferences.musicLibraryStyle,
          MusicLibraryStyle.classic,
        );
        final router = await _pumpApp(tester, _Layout.tv, from);
        router.go(from);
        await tester.pump(const Duration(seconds: 2));
        await settleFocus(tester);
        expect(find.textContaining(gone), findsWidgets);

        router.go(to);
        await tester.pump(const Duration(seconds: 2));
        await settleFocus(tester);
        expect(find.textContaining(shown), findsWidgets);
        expect(find.textContaining(gone), findsNothing);
        // And the navbar of the new page takes the D-pad.
        expect(NavigationLayout.focusNavbar(), isTrue);
        await settleFocus(tester);
        expect(_focusInNavbar, isTrue);
      });
    }
  });


  group('the browser opening a library\'s genres and going back', () {
    // go() builds the library page under Genres from Genres' URI, so the
    // Genres link carries the library's server.
    for (final from in [
      Destinations.library('lib-1'),
      _routeOf(_moviesLib),
      Destinations.library('lib-1', serverId: 'http://server'),
    ]) {
      for (final back in ['in the app', 'in the browser']) {
        testWidgets('from $from keeps the library page as it was, back '
            '$back', (tester) async {
          final router = await _pumpApp(tester, _Layout.desktop, from);
          router.go(from);
          await tester.pump(const Duration(seconds: 2));
          await settleFocus(tester);
          final library = find.byType(LibraryBrowseScreen, skipOffstage: false);
          final state = tester.state(library);
          tester
              .widget<LocalSearchField>(find.byType(LocalSearchField))
              .controller
              .text = '3';
          await tester.pump(const Duration(seconds: 1));

          router.go(_atlasLink(_moviesLib, (l10n) => l10n.genres));
          await tester.pump(const Duration(seconds: 2));
          await settleFocus(tester);
          expect(find.byType(LibraryGenresScreen), findsOneWidget);
          expect(tester.state(library), same(state), reason: 'under Genres');

          if (back == 'in the app') {
            router.pop();
          } else {
            router.go(from);
          }
          await tester.pump(const Duration(seconds: 2));
          await settleFocus(tester);
          expect(find.byType(LibraryGenresScreen), findsNothing);
          expect(tester.state(library), same(state), reason: 'back');
          expect(
            tester
                .widget<LocalSearchField>(find.byType(LocalSearchField))
                .controller
                .text,
            '3',
          );
          if (back == 'in the app') {
            // Pop keeps Genres' query.
            expect(
              router.routerDelegate.currentConfiguration.uri.toString(),
              _routeOf(_moviesLib),
            );
          }
        });
      }
    }

    // The panel's Genres link takes the filter of the library page it opens
    // from, so go() keeps that page under Genres.
    for (final from in [
      _atlasLink(_moviesLib, (l10n) => l10n.favorites),
      Destinations.library('lib-1', favorites: true),
    ]) {
      for (final back in ['in the app', 'in the browser']) {
        testWidgets('from $from keeps the filtered library page as it was, '
            'back $back', (tester) async {
          final router = await _pumpApp(tester, _Layout.desktop, from);
          router.go(from);
          await tester.pump(const Duration(seconds: 2));
          await settleFocus(tester);
          final library = find.byType(LibraryBrowseScreen, skipOffstage: false);
          final state = tester.state(library);
          tester
              .widget<LocalSearchField>(find.byType(LocalSearchField))
              .controller
              .text = '3';
          await tester.pump(const Duration(seconds: 1));

          router.go(
            _fromPanel(router, _atlasLink(_moviesLib, (l10n) => l10n.genres)),
          );
          await tester.pump(const Duration(seconds: 2));
          await settleFocus(tester);
          expect(find.byType(LibraryGenresScreen), findsOneWidget);
          expect(tester.state(library), same(state), reason: 'under Genres');

          if (back == 'in the app') {
            router.pop();
          } else {
            router.go(from);
          }
          await tester.pump(const Duration(seconds: 2));
          await settleFocus(tester);
          expect(find.byType(LibraryGenresScreen), findsNothing);
          expect(tester.state(library), same(state), reason: 'back');
          expect(
            tester
                .widget<LocalSearchField>(find.byType(LocalSearchField))
                .controller
                .text,
            '3',
          );
          expect(find.textContaining('Favorite 3'), findsWidgets);
          expect(
            router.routerDelegate.currentConfiguration.uri
                .queryParameters['favorites'],
            '1',
          );
        });
      }
    }

    testWidgets('back from Genres, a title opened over the library and a '
        'rebuild leave it as it was', (tester) async {
      final from = Destinations.library('lib-1', favorites: true);
      final router = await _pumpApp(tester, _Layout.desktop, from);
      router.go(from);
      await tester.pump(const Duration(seconds: 2));
      await settleFocus(tester);
      router.go(Destinations.libraryGenresOf('lib-1'));
      await tester.pump(const Duration(seconds: 2));
      await settleFocus(tester);
      router.pop();
      await tester.pump(const Duration(seconds: 2));
      await settleFocus(tester);
      final library = find.byType(LibraryBrowseScreen, skipOffstage: false);
      final state = tester.state(library);
      tester
          .widget<LocalSearchField>(find.byType(LocalSearchField))
          .controller
          .text = '3';
      await tester.pump(const Duration(seconds: 1));

      // As a title's page would be.
      unawaited(router.push(Destinations.allGenres));
      await tester.pump(const Duration(seconds: 2));
      await settleFocus(tester);
      // And go_router builds its pages once more.
      router.refresh();
      await tester.pump(const Duration(seconds: 1));
      expect(tester.state(library), same(state), reason: 'covered');

      router.pop();
      await tester.pump(const Duration(seconds: 2));
      await settleFocus(tester);
      expect(tester.state(library), same(state), reason: 'back');
      expect(find.textContaining('Movie 3'), findsWidgets);
    });

    testWidgets('picking the library without its filter after Favorites, '
        'Genres and back shows all of it', (tester) async {
      await _prefs.set(UserPreferences.showLibrariesIndividually, false);
      final favorites = _atlasLink(_moviesLib, (l10n) => l10n.favorites);
      final router = await _pumpApp(tester, _Layout.desktop, favorites);
      router.go(favorites);
      await tester.pump(const Duration(seconds: 2));
      await settleFocus(tester);
      expect(find.textContaining('Favorite 0'), findsWidgets);
      router.go(_atlasLink(_moviesLib, (l10n) => l10n.genres));
      await tester.pump(const Duration(seconds: 2));
      await settleFocus(tester);
      router.pop();
      await tester.pump(const Duration(seconds: 2));
      await settleFocus(tester);

      await tester.tap(find.byKey(const ValueKey('toolbar_libraries')));
      await tester.pumpAndSettle();
      await tester.tap(find.text(_moviesLib.name).last);
      await tester.pump(const Duration(seconds: 2));
      await settleFocus(tester);
      expect(find.textContaining('Movie 0'), findsWidgets);
      expect(find.textContaining('Favorite 0'), findsNothing);
    });

    testWidgets('a pushed library page keeps its filter under its pushed '
        'Genres', (tester) async {
      final router = await _pumpApp(
        tester,
        _Layout.desktop,
        _atlasLink(_moviesLib, (l10n) => l10n.favorites),
      );
      final library = find.byType(LibraryBrowseScreen, skipOffstage: false);
      final state = tester.state(library);
      tester
          .widget<LocalSearchField>(find.byType(LocalSearchField))
          .controller
          .text = '3';
      await tester.pump(const Duration(seconds: 1));

      unawaited(router.push(_atlasLink(_moviesLib, (l10n) => l10n.genres)));
      await tester.pump(const Duration(seconds: 2));
      await settleFocus(tester);
      expect(find.byType(LibraryGenresScreen), findsOneWidget);
      expect(_libraryPages, 1);

      router.pop();
      await tester.pump(const Duration(seconds: 2));
      await settleFocus(tester);
      expect(tester.state(library), same(state));
      expect(find.textContaining('Favorite 3'), findsWidgets);
    });
  });

  group('the browser showing what a library page\'s URL says', () {
    // A page that Genres covered, or that closed, leaves nothing for the
    // next library page on the same path.
    final favorites = _atlasLink(_moviesLib, (l10n) => l10n.favorites);
    final genres = _atlasLink(_moviesLib, (l10n) => l10n.genres);
    final browseAll = _atlasLink(_moviesLib, (l10n) => l10n.browseAll);
    for (final (name, steps, shown, gone) in [
      (
        'Browse All after Favorites and Genres',
        [
          Destinations.library('lib-1', favorites: true),
          Destinations.libraryGenresOf('lib-1'),
          Destinations.library('lib-1'),
        ],
        'Movie 0',
        'Favorite 0',
      ),
      (
        'Browse All after Favorites and Genres from the panel',
        [favorites, genres, browseAll],
        'Movie 0',
        'Favorite 0',
      ),
      (
        'Favorites after Home and Genres from the panel',
        [favorites, Destinations.home, genres, favorites],
        'Favorite 0',
        'Movie 0',
      ),
      (
        'Browse All after another server and Genres',
        [
          Destinations.library('lib-1', serverId: 'other'),
          Destinations.libraryGenresOf('lib-1'),
          Destinations.library('lib-1'),
        ],
        'Movie 0',
        'Film 0',
      ),
      (
        'Browse All after another server and its Genres from the panel',
        [
          _atlasLink(_filmsLib, (l10n) => l10n.browseAll),
          _atlasLink(_filmsLib, (l10n) => l10n.genres),
          browseAll,
        ],
        'Movie 0',
        'Film 0',
      ),
      (
        'another server after its Genres from the panel and back',
        [
          _atlasLink(_filmsLib, (l10n) => l10n.browseAll),
          _atlasLink(_filmsLib, (l10n) => l10n.genres),
          _atlasLink(_filmsLib, (l10n) => l10n.browseAll),
        ],
        'Film 0',
        'Movie 0',
      ),
    ]) {
      testWidgets(name, (tester) async {
        final router = await _pumpApp(tester, _Layout.desktop, steps.first);
        for (final step in steps) {
          router.go(step);
          await tester.pump(const Duration(seconds: 2));
          await settleFocus(tester);
        }
        expect(find.byType(LibraryGenresScreen), findsNothing);
        expect(find.textContaining(shown), findsWidgets);
        expect(find.textContaining(gone), findsNothing);
      });
    }
  });

  group('the browser following the panel from a filtered library', () {
    // Each step goes as the panel opens it, and Back pops in the app or goes
    // to the URL before in the browser.
    final favorites = _atlasLink(_moviesLib, (l10n) => l10n.favorites);
    final genres = _atlasLink(_moviesLib, (l10n) => l10n.genres);
    final browseAll = _atlasLink(_moviesLib, (l10n) => l10n.browseAll);
    const back = 'back';
    // What shows at the end, (shown, gone, filtered), Back in the app and in
    // the browser, which goes to the URL before.
    const favoritesShown = ('Favorite 0', 'Movie 0', true);
    for (final (name, steps, inApp, inBrowser) in [
      ('Favorites, Genres, Back', [favorites, genres, back], favoritesShown,
          favoritesShown),
      (
        'Favorites without a server, Genres, Back',
        [Destinations.library('lib-1', favorites: true), genres, back],
        favoritesShown,
        favoritesShown,
      ),
      ('Favorites, Genres, Genres, Back', [favorites, genres, genres, back],
          favoritesShown, favoritesShown),
      ('Favorites, Genres, Browse All', [favorites, genres, browseAll],
          ('Movie 0', 'Favorite 0', false), null),
      ('Favorites, Genres, Favorites', [favorites, genres, favorites],
          favoritesShown, null),
      (
        'Favorites, another library, its Genres, Back',
        [
          favorites,
          _atlasLink(_showsLib, (l10n) => l10n.browseAll),
          _atlasLink(_showsLib, (l10n) => l10n.genres),
          back,
        ],
        ('Show 0', 'Favorite 0', false),
        ('Show 0', 'Favorite 0', false),
      ),
      (
        'Favorites, the same library on another server, its Genres, Back',
        [
          favorites,
          _atlasLink(_filmsLib, (l10n) => l10n.browseAll),
          _atlasLink(_filmsLib, (l10n) => l10n.genres),
          back,
        ],
        ('Film 0', 'Favorite 0', false),
        ('Film 0', 'Favorite 0', false),
      ),
      (
        "Favorites, another server's Genres, Back",
        [favorites, _atlasLink(_filmsLib, (l10n) => l10n.genres), back],
        ('Film 0', 'Favorite 0', false),
        ('Favorite 0', 'Film 0', true),
      ),
      (
        "Another server's Favorites, its Genres, Back",
        [
          _atlasLink(_filmsLib, (l10n) => l10n.favorites),
          _atlasLink(_filmsLib, (l10n) => l10n.genres),
          back,
        ],
        favoritesShown,
        favoritesShown,
      ),
      ('Favorites, Home, Genres, Back', [favorites, Destinations.home,
          genres, back], ('Movie 0', 'Favorite 0', false), null),
    ]) {
      for (final app in [true, false]) {
        final expected = app ? inApp : inBrowser;
        if (expected == null) continue;
        final (shown, gone, filtered) = expected;
        testWidgets('$name${steps.contains(back) ? (app ? ' in the app' : ' '
            'in the browser') : ''}', (tester) async {
          final router = await _pumpApp(tester, _Layout.desktop, steps.first);
          final before = <String>[];
          for (final step in steps) {
            final here = router.routerDelegate.currentConfiguration.uri;
            if (step == back) {
              app ? router.pop() : router.go(before.removeLast());
            } else {
              final there = Uri.parse(_fromPanel(router, step));
              // The panel stays on the page it would open.
              if (there.path == here.path &&
                  mapEquals(there.queryParameters, here.queryParameters)) {
                continue;
              }
              before.add(here.toString());
              router.go(there.toString());
            }
            await tester.pump(const Duration(seconds: 2));
            await settleFocus(tester);
          }
          expect(find.byType(LibraryGenresScreen), findsNothing);
          expect(find.textContaining(shown), findsWidgets);
          expect(find.textContaining(gone), findsNothing);
          expect(
            router.routerDelegate.currentConfiguration.uri
                .queryParameters['favorites'],
            filtered ? '1' : isNull,
          );
        });
      }
    }

    test('only a page under the library on its server takes its query', () {
      final here = Uri.parse(favorites);
      expect(Uri.parse(withLibraryQuery(genres, here)).queryParameters, {
        'favorites': '1',
        'serverId': 'server',
      });
      expect(withLibraryQuery(browseAll, here), browseAll);
      expect(withLibraryQuery(favorites, here), favorites);
      final filmsGenres = _atlasLink(_filmsLib, (l10n) => l10n.genres);
      expect(withLibraryQuery(filmsGenres, here), filmsGenres);
      final showsGenres = _atlasLink(_showsLib, (l10n) => l10n.genres);
      expect(withLibraryQuery(showsGenres, here), showsGenres);
      expect(withLibraryQuery(genres, Uri.parse(Destinations.home)), genres);
      // On Genres with the filter, its own link is the page it is on.
      final filteredGenres = Uri.parse(withLibraryQuery(genres, here));
      expect(
        Uri.parse(withLibraryQuery(genres, filteredGenres)).queryParameters,
        filteredGenres.queryParameters,
      );
    });
  });

  group("a library's Genres on its own server", () {
    // Drama is the other server's genre, and Film its title.
    final moviesGenres = _atlasLink(_moviesLib, (l10n) => l10n.genres);
    final filmsGenres = _atlasLink(_filmsLib, (l10n) => l10n.genres);
    for (final (name, from, genres, shown, gone, title) in [
      (
        'Films',
        _atlasLink(_filmsLib, (l10n) => l10n.browseAll),
        filmsGenres,
        'Drama 0',
        'Genre 0',
        'Film 0',
      ),
      (
        'Films Favorites',
        _atlasLink(_filmsLib, (l10n) => l10n.favorites),
        filmsGenres,
        'Drama 0',
        'Genre 0',
        'Film 0',
      ),
      (
        'Movies Favorites to Films',
        _atlasLink(_moviesLib, (l10n) => l10n.favorites),
        filmsGenres,
        'Drama 0',
        'Genre 0',
        'Film 0',
      ),
      (
        'Movies',
        _atlasLink(_moviesLib, (l10n) => l10n.browseAll),
        moviesGenres,
        'Genre 0',
        'Drama 0',
        'Movie 0',
      ),
      (
        'Movies without a server',
        Destinations.library('lib-1'),
        Destinations.libraryGenresOf('lib-1'),
        'Genre 0',
        'Drama 0',
        'Movie 0',
      ),
    ]) {
      testWidgets('$name shows its genres, and a genre its titles', (
        tester,
      ) async {
        final router = await _pumpApp(tester, _Layout.desktop, from);
        router.go(from);
        await tester.pump(const Duration(seconds: 2));
        await settleFocus(tester);
        router.go(_fromPanel(router, genres));
        await tester.pump(const Duration(seconds: 2));
        await settleFocus(tester);
        expect(find.textContaining(shown), findsWidgets);
        expect(find.textContaining(gone), findsNothing);

        await tester.tap(find.text(shown).first);
        await tester.pump(const Duration(seconds: 2));
        await settleFocus(tester);
        expect(find.byType(LibraryGenresScreen), findsNothing);
        expect(find.textContaining(title), findsWidgets);
      });
    }

    for (final (name, genres, shown, active) in [
      ('Films', filmsGenres, 'Drama 0', false),
      ('Movies', moviesGenres, 'Genre 0', true),
      (
        'Movies without a server',
        Destinations.libraryGenresOf('lib-1'),
        'Genre 0',
        true,
      ),
    ]) {
      testWidgets('$name ${active ? 'offers' : 'leaves out'} the menu that '
          'changes artwork on the active server', (tester) async {
        await _pumpApp(tester, _Layout.desktop, genres);
        expect(find.text(shown), findsWidgets);
        final card = tester.widget<GenreGridCard>(
          find.byType(GenreGridCard).first,
        );
        expect(card.onLongPress, active ? isNotNull : isNull);
      });
    }

    testWidgets("the browser going from one server's Genres to the other's "
        'shows the new genres', (tester) async {
      final router = await _pumpApp(tester, _Layout.desktop, moviesGenres);
      for (final (genres, shown, gone) in [
        (moviesGenres, 'Genre 0', 'Drama 0'),
        (filmsGenres, 'Drama 0', 'Genre 0'),
        (moviesGenres, 'Genre 0', 'Drama 0'),
      ]) {
        router.go(genres);
        await tester.pump(const Duration(seconds: 2));
        await settleFocus(tester);
        expect(find.textContaining(shown), findsWidgets, reason: genres);
        expect(find.textContaining(gone), findsNothing, reason: genres);
      }
    });
  });

  group('the panel opening Genres off the web', () {
    testWidgets('keeps the filtered library page under it once, and Genres '
        'again stays on it', (tester) async {
      await _prefs.set(UserPreferences.showLibrariesIndividually, true);
      await _prefs.set(UserPreferences.topNavbarStyle, TopNavbarStyle.atlas);
      final router = await _pumpApp(
        tester,
        _Layout.tv,
        _atlasLink(_moviesLib, (l10n) => l10n.favorites),
      );
      final library = find.byType(LibraryBrowseScreen, skipOffstage: false);
      final state = tester.state(library);

      Future<void> openGenres() async {
        NavigationLayout.focusNavbar();
        await settleFocus(tester);
        for (var i = 0; i < 12 && !_focusIsIn(const ObjectKey(_moviesLib));
            i++) {
          await _press(tester, LogicalKeyboardKey.arrowRight);
        }
        await _press(tester, LogicalKeyboardKey.arrowDown);
        await tester.pump(const Duration(milliseconds: 500));
        for (var i = 0; i < 4 && !_focusedText('Genres'); i++) {
          await _press(tester, LogicalKeyboardKey.arrowDown);
        }
        expect(_focusedText('Genres'), isTrue);
        await _press(tester, LogicalKeyboardKey.select);
        await tester.pump(const Duration(seconds: 2));
        await settleFocus(tester);
      }

      await openGenres();
      expect(find.byType(LibraryGenresScreen), findsOneWidget);
      expect(_libraryPages, 1);
      expect(
        GoRouterState.of(
          tester.element(find.byType(LibraryGenresScreen)),
        ).uri.queryParameters['favorites'],
        '1',
      );

      await openGenres();
      expect(
        find.byType(LibraryGenresScreen, skipOffstage: false),
        findsOneWidget,
      );

      router.pop();
      await tester.pump(const Duration(seconds: 2));
      await settleFocus(tester);
      expect(find.byType(LibraryGenresScreen), findsNothing);
      expect(tester.state(library), same(state));
      expect(find.textContaining('Favorite 0'), findsWidgets);
    });
  });

  group('typing in the search field', () {
    for (final layout in [_Layout.desktop, _Layout.tv]) {
      for (final style in LibraryStyle.values) {
        testWidgets('${layout.name} ${style.name}: each letter narrows the '
            'cards and leaves focus in the field', (tester) async {
          // More than a page, so searching also loads the rest.
          when(() => _client.itemsApi).thenReturn(_MoviesItemsApi(total: 40));
          await _pumpLibrary(tester, layout, style: style);
          expect(_focusLabel, 'grid_item:0');
          final field = tester.widget<LocalSearchField>(
            find.byType(LocalSearchField),
          );
          field.focusNode.requestFocus();
          await settleFocus(tester);

          for (final text in ['3', '39', '39x', '39', '']) {
            field.controller.text = text;
            await tester.pump(const Duration(seconds: 1));
            await settleFocus(tester);
            expect(field.focusNode.hasFocus, isTrue, reason: 'after "$text"');
            if (text == '39') expect(find.byType(MediaCard), findsOneWidget);
          }

          if (layout != _Layout.tv) return;
          // The remote still gets from the field to the cards, which sit
          // beside the Docked panel and under the other headers.
          final toCards = style == LibraryStyle.docked
              ? LogicalKeyboardKey.arrowRight
              : LogicalKeyboardKey.arrowDown;
          bool onCard() => _focusLabel?.startsWith('grid_item:') ?? false;
          for (var i = 0; i < 6 && !onCard(); i++) {
            await _press(tester, toCards);
          }
          expect(onCard(), isTrue, reason: 'on $_focusLabel');
        });
      }
    }
  });

  group('focus the viewer takes while the library loads', () {
    for (final style in LibraryStyle.values) {
      testWidgets('${style.name}: the search field picked on desktop keeps '
          'focus when the cards come', (tester) async {
        final firstPage = Completer<void>();
        when(
          () => _client.itemsApi,
        ).thenReturn(_MoviesItemsApi(firstPage: firstPage.future));
        await _pumpLibrary(tester, _Layout.desktop, style: style);
        expect(find.byType(MediaCard), findsNothing);
        final search = tester
            .widget<LocalSearchField>(find.byType(LocalSearchField))
            .focusNode;
        await tester.tap(find.byType(LocalSearchField));
        await settleFocus(tester);
        expect(search.hasFocus, isTrue);

        firstPage.complete();
        await tester.pump(const Duration(seconds: 1));
        await settleFocus(tester);
        expect(find.byType(MediaCard), findsWidgets);
        expect(search.hasFocus, isTrue);
      });
    }

    for (final style in LibraryStyle.values) {
      testWidgets('${style.name} on TV, where focus is parked on the header '
          'meanwhile, still lands on the first card', (tester) async {
        await _prefs.set(UserPreferences.libraryStyle, style);
        final firstPage = Completer<void>();
        when(
          () => _client.itemsApi,
        ).thenReturn(_MoviesItemsApi(firstPage: firstPage.future));
        await _pumpApp(tester, _Layout.tv, _routeOf(_moviesLib));
        expect(find.byType(MediaCard), findsNothing);
        final parked = _focusLabel;

        firstPage.complete();
        await tester.pump(const Duration(seconds: 1));
        await settleFocus(tester);
        expect(_focusLabel, 'grid_item:0', reason: 'parked on $parked');
      });
    }

    for (final (name, route) in [
      ('favorites', Destinations.allFavorites),
      ('all genres', Destinations.allGenres),
      ('library genres', Destinations.libraryGenresOf('lib-1')),
      ('Classic music', Destinations.musicLibrary('lib-1')),
    ]) {
      testWidgets('$name on TV, with focus parked on the header meanwhile, '
          'still lands under the header', (tester) async {
        await _prefs.set(
          UserPreferences.musicLibraryStyle,
          MusicLibraryStyle.classic,
        );
        await _allowingMainOverflows(name, _Layout.tv, () async {
          await _pumpApp(tester, _Layout.tv, route);
          final focused = FocusManager.instance.primaryFocus!;
          expect(focused, isNot(isA<FocusScopeNode>()));
          expect(_focusInNavbar, isFalse);
          final header = [
            for (final element in find
                .byWidgetPredicate(
                  (w) => w is FocusableToolbarButton || w is IconButton,
                )
                .evaluate())
              if (!_inChrome(element))
                tester.getRect(
                  find.byElementPredicate((e) => identical(e, element)),
                ),
          ];
          if (header.isNotEmpty) {
            expect(focused.rect.top, greaterThanOrEqualTo(header.first.bottom));
          }
        });
      });
    }

    testWidgets('on TV, a header control the viewer moved to keeps focus '
        'when the cards come', (tester) async {
      final firstPage = Completer<void>();
      when(
        () => _client.itemsApi,
      ).thenReturn(_MoviesItemsApi(firstPage: firstPage.future));
      await _pumpApp(tester, _Layout.tv, _routeOf(_moviesLib));
      final parked = FocusManager.instance.primaryFocus;
      await _press(tester, LogicalKeyboardKey.arrowRight);
      final chosen = FocusManager.instance.primaryFocus;
      expect(chosen, isNot(same(parked)));
      expect(_focusInNavbar, isFalse);

      firstPage.complete();
      await tester.pump(const Duration(seconds: 1));
      await settleFocus(tester);
      expect(FocusManager.instance.primaryFocus, same(chosen));
    });
  });


  group('Classic music on TV', () {
    /// The focus node of the first card in the first row, or of the first
    /// category button.
    FocusNode firstOf(WidgetTester tester, String what) => Focus.of(
      tester.element(
        what == 'card'
            // In a row, past the hero that features the same title.
            ? find
                  .descendant(
                    of: find.byWidgetPredicate(
                      (w) => w is ListView && w.scrollDirection == Axis.horizontal,
                    ),
                    matching: find.text('Movie 0'),
                  )
                  .first
            : find
                  .descendant(
                    of: find.byType(MusicCategoryButton).first,
                    matching: find.byType(GestureDetector),
                  )
                  .first,
      ),
    );

    for (final what in ['card', 'category button']) {
      for (final (keep, position) in [
        (true, NavbarPosition.left),
        (true, NavbarPosition.top),
        (false, NavbarPosition.left),
      ]) {
        final passes = keep && position == NavbarPosition.left;
        testWidgets('Left from the first $what ${passes ? 'goes into' : 'stays '
            'out of'} the navbar with the option ${keep ? 'on' : 'off'} and '
            'the navbar ${position.name}', (tester) async {
          await _prefs.set(UserPreferences.navbarPosition, position);
          await _prefs.set(UserPreferences.keepNavbarInLibraries, keep);
          await _pumpScreen(
            tester,
            _Layout.tv,
            const MusicBrowseScreen(libraryId: 'lib-1'),
          );
          final first = firstOf(tester, what);
          first.requestFocus();
          await settleFocus(tester);
          expect(first.hasPrimaryFocus, isTrue);

          await _press(tester, LogicalKeyboardKey.arrowLeft);
          if (passes) {
            expect(LeftSidebar.isFocusedNotifier.value, isTrue);
            expect(_focusInNavbar, isTrue);
          } else {
            expect(first.hasPrimaryFocus, isTrue);
          }
        });
      }
    }
  });


  group('first focus on a phone', () {
    for (final (name, page) in [
      ('favorites as a grid', () => const FavoritesScreen() as Widget),
      ('all genres', () => const AllGenresScreen()),
      ('library genres', () => const LibraryGenresScreen(libraryId: 'lib-1')),
      ('Classic music', () => const MusicBrowseScreen(libraryId: 'lib-1')),
    ]) {
      for (final position in _positionsOn(_Layout.phone)) {
        testWidgets('$name with the navbar ${position.name} hands out first '
            'focus as with the option off', (tester) async {
          await _prefs.set(
            UserPreferences.favoritesViewStyle,
            FavoritesViewStyle.library,
          );
          await _prefs.set(UserPreferences.navbarPosition, position);
          await _prefs.set(UserPreferences.keepNavbarInLibraries, true);
          await _allowingMainOverflows(
            name == 'favorites as a grid' ? 'favorites' : name,
            _Layout.phone,
            position: position,
            () async {
              await _pumpScreen(tester, _Layout.phone, page());
              final focused = FocusManager.instance.primaryFocus;
              expect(focused, isNotNull);
              expect(focused, isNot(isA<FocusScopeNode>()));
              // On the page, as the first control takes it with the option
              // off, and not in the bar.
              expect(_focusInNavbar, isFalse);
            },
          );
        });
      }
    }
  });


  group('the Modern search field on TV with the navbar on top', () {
    // Home has gone to the bar, so nothing is left of the field.
    for (final (key, outcome) in [
      (LogicalKeyboardKey.arrowLeft, 'stays'),
      (LogicalKeyboardKey.arrowUp, 'navbar'),
      (LogicalKeyboardKey.arrowRight, 'library_sort_button'),
      (LogicalKeyboardKey.arrowDown, 'page'),
    ]) {
      testWidgets('${key.keyLabel} ${outcome == 'stays' ? 'leaves focus in '
          'it' : 'goes to the $outcome'}', (tester) async {
        await _pumpLibrary(tester, _Layout.tv, style: LibraryStyle.modern);
        final search = tester
            .widget<LocalSearchField>(find.byType(LocalSearchField))
            .focusNode;
        search.requestFocus();
        await settleFocus(tester);
        expect(search.hasFocus, isTrue);

        await _press(tester, key);
        switch (outcome) {
          case 'stays':
            expect(search.hasFocus, isTrue);
          case 'navbar':
            expect(_focusInNavbar, isTrue);
          case 'page':
            expect(search.hasFocus, isFalse);
            expect(_focusInNavbar, isFalse);
            expect(
              FocusManager.instance.primaryFocus,
              isNot(isA<FocusScopeNode>()),
            );
          default:
            expect(_focusLabel, outcome);
        }
      });
    }
  });


  group('Back with the option on and the navbar on top', () {
    // The five pages, the library in each of its styles, by the name the
    // overflow lists know them by.
    final pages = <(String, String, Widget Function(), LibraryStyle?, Finder)>[
      for (final style in LibraryStyle.values)
        (
          '${style.name} library',
          'library',
          () => const LibraryBrowseScreen(libraryId: 'lib-1'),
          style,
          find.byType(MediaCard),
        ),
      (
        'favorites',
        'favorites',
        () => const FavoritesScreen(),
        null,
        find.byType(MediaCard),
      ),
      (
        'all genres',
        'all genres',
        () => const AllGenresScreen(),
        null,
        find.byType(GenreGridCard),
      ),
      (
        'library genres',
        'library genres',
        () => const LibraryGenresScreen(libraryId: 'lib-1'),
        null,
        find.byType(GenreGridCard),
      ),
      (
        'Classic music',
        'Classic music',
        () => const MusicBrowseScreen(libraryId: 'lib-1'),
        null,
        find.text('Movie 0'),
      ),
    ];

    // Favorites' cards overflow by a pixel at the desktop size, which has
    // nothing to do with the navbar.
    Set<String> desktopOverflows(String page, _Layout layout) =>
        page == 'favorites' && layout == _Layout.desktop
        ? const {'media_card.dart bottom 1.3'}
        : const {};

    Future<void> pumpPage(
      WidgetTester tester,
      _Layout layout,
      NavbarPosition position,
      Widget page,
      LibraryStyle? style,
    ) async {
      if (style != null) {
        await _prefs.set(UserPreferences.libraryStyle, style);
      }
      await _prefs.set(
        UserPreferences.favoritesViewStyle,
        FavoritesViewStyle.library,
      );
      await _prefs.set(UserPreferences.navbarPosition, position);
      await _prefs.set(UserPreferences.keepNavbarInLibraries, true);
      await _pumpScreen(tester, layout, page);
    }

    for (final (name, overflows, page, style, card) in pages) {
      for (final layout in [_Layout.desktop, _Layout.phone]) {
        for (final position in _positionsOn(layout)) {
          testWidgets('$name on ${layout.name} with the navbar '
              '${position.name} has one Back, which leaves the page', (
            tester,
          ) async {
            await _allowingMainOverflows(
              overflows,
              layout,
              position: position,
              also: desktopOverflows(overflows, layout),
              () async {
                final screen = page();
                await pumpPage(tester, layout, position, screen, style);
                final inBar = position == NavbarPosition.top;
                expect(
                  tester
                      .widget<NavigationLayout>(find.byType(NavigationLayout))
                      .showBackButton,
                  inBar,
                );
                _expectOneBack(layout, inBar: inBar);
                await tester.tap(find.byIcon(Icons.arrow_back));
                await tester.pumpAndSettle();
                expect(find.byType(screen.runtimeType), findsNothing);
              },
            );
          });
        }
      }

      testWidgets('$name on desktop opens on its first card, below the '
          'header', (tester) async {
        await _allowingMainOverflows(
          overflows,
          _Layout.desktop,
          position: NavbarPosition.top,
          also: desktopOverflows(overflows, _Layout.desktop),
          () async {
            await pumpPage(
              tester,
              _Layout.desktop,
              NavbarPosition.top,
              page(),
              style,
            );
            _expectFocusOnPage();
            if (style != null) {
              expect(_focusLabel, 'grid_item:0');
            }
            final buttons = [
              for (final element in find
                  .byWidgetPredicate(
                    (w) => w is FocusableToolbarButton || w is IconButton,
                  )
                  .evaluate())
                if (!_inChrome(element))
                  tester.getRect(
                    find.byElementPredicate((e) => identical(e, element)),
                  ),
            ];
            expect(
              FocusManager.instance.primaryFocus!.rect.top,
              greaterThanOrEqualTo(
                buttons.isEmpty
                    ? tester.getRect(card.first).top - 1
                    : buttons.first.bottom,
              ),
            );
          },
        );
      });
    }

    for (final (name, page) in [
      ('favorites', () => const FavoritesScreen() as Widget),
      ('all genres', () => const AllGenresScreen()),
      ('video library', () => const LibraryBrowseScreen(libraryId: 'lib-1')),
    ]) {
      testWidgets('$name on desktop with nothing in it lands on the header\'s '
          'first control, and Up goes on from there', (tester) async {
        when(() => _client.itemsApi).thenReturn(_MoviesItemsApi(total: 0));
        await pumpPage(
          tester,
          _Layout.desktop,
          NavbarPosition.top,
          page(),
          null,
        );
        _expectFocusOnPage();
        final focused = FocusManager.instance.primaryFocus!;
        final first = find
            .byType(FocusableToolbarButton)
            .evaluate()
            .where((e) => !_inChrome(e))
            .first;
        expect(
          focused.rect,
          tester.getRect(find.byElementPredicate((e) => identical(e, first))),
        );
        if (name == 'video library') {
          // Sort, which hands Up to the search field as Back did. A desktop
          // field keeps its arrows for the caret.
          expect(_focusLabel, 'library_sort_button');
          await _press(tester, LogicalKeyboardKey.arrowUp);
          expect(
            tester
                .widget<LocalSearchField>(find.byType(LocalSearchField))
                .focusNode
                .hasFocus,
            isTrue,
          );
          return;
        }
        for (var i = 0; i < 6 && !_navbarFocused; i++) {
          await _press(tester, LogicalKeyboardKey.arrowUp);
        }
        expect(TopToolbar.isFocusedNotifier.value, isTrue);
      });
    }

    for (final style in LibraryStyle.values) {
      testWidgets('${style.name}: Up from the top row on desktop goes on, '
          'to the header or else the navbar', (tester) async {
        await _prefs.set(UserPreferences.showAlphabeticalFilters, false);
        await _pumpLibrary(tester, _Layout.desktop, style: style);
        expect(_focusLabel, 'grid_item:0');
        await _press(tester, LogicalKeyboardKey.arrowUp);
        final focused = FocusManager.instance.primaryFocus;
        expect(focused, isNot(isA<FocusScopeNode>()));
        expect(_focusLabel, isNot(startsWith('grid_item')));
        // Docked has nothing above its grid.
        expect(_focusInNavbar, style == LibraryStyle.docked);
      });
    }

    for (final style in LibraryStyle.values) {
      testWidgets('${style.name}: the keys reach every control on desktop', (
        tester,
      ) async {
        Future<void> pump() =>
            _pumpLibrary(tester, _Layout.desktop, style: style);
        await pump();
        final problems = await crawlFocus(
          tester,
          screen: find.byType(LibraryBrowseScreen),
          repump: pump,
          isTarget: (node) {
            final element = node.context;
            return element is Element && !_inChrome(element);
          },
        );
        expect(problems, isEmpty, reason: problems.join('\n'));
      });
    }

    for (final style in LibraryStyle.values) {
      testWidgets('${style.name}: an empty library on a phone lands on a '
          'control on the page, and not in the search field', (tester) async {
        when(() => _client.itemsApi).thenReturn(_MoviesItemsApi(total: 0));
        await _pumpLibrary(tester, _Layout.phone, style: style);
        _expectFocusOnPage();
        // A phone would open its keyboard for the field.
        expect(
          FocusManager.instance.primaryFocus!.context!
              .findAncestorWidgetOfExactType<EditableText>(),
          isNull,
        );
      });
    }

    for (final layout in [_Layout.desktop, _Layout.phone]) {
      for (final (name, key) in [
        ('Enter', LogicalKeyboardKey.enter),
        ('Space', LogicalKeyboardKey.space),
      ]) {
        testWidgets('Back in the navbar on ${layout.name} takes the keyboard\'s '
            'focus, shows it, and $name leaves', (tester) async {
          final screen = find.byType(LibraryBrowseScreen);
          await _pumpLibrary(tester, layout, trackInput: true);
          final back = find.descendant(
            of: find.byType(TopToolbar),
            matching: find.byIcon(Icons.arrow_back),
          );
          final place = tester.getRect(back);
          final ring = find.descendant(
            of: find.byType(TopToolbar),
            matching: find.byWidgetPredicate(
              (w) =>
                  w is DecoratedBox &&
                  w.position == DecorationPosition.foreground &&
                  (w.decoration as BoxDecoration).border != null,
            ),
          );
          // Opening the page leaves it alone, and the bar's first focus is
          // still Home.
          expect(_focusLabel, isNot('TopToolbarBack'));
          expect(ring, findsNothing);
          expect(NavigationLayout.focusNavbar(), isTrue);
          await settleFocus(tester);
          expect(_focusLabel, 'TopToolbarHome');

          for (var i = 0; i < 4 && _focusLabel != 'TopToolbarBack'; i++) {
            await _press(tester, LogicalKeyboardKey.arrowLeft);
          }
          expect(_focusLabel, 'TopToolbarBack');
          expect(ring, findsOneWidget);
          expect(tester.getRect(back), place);
          await tester.sendKeyEvent(key);
          await tester.pumpAndSettle();
          expect(screen, findsNothing);
        });
      }
    }

    testWidgets('Back on desktop leaves from the page and from the navbar', (
      tester,
    ) async {
      final screen = find.byType(LibraryBrowseScreen);
      await _pumpLibrary(tester, _Layout.desktop);
      await expectBackPops(
        tester,
        screen,
        from: FocusManager.instance.primaryFocus,
      );
      await _pumpLibrary(tester, _Layout.desktop);
      NavigationLayout.focusNavbar();
      await settleFocus(tester);
      expect(_navbarFocused, isTrue);
      await expectBackPops(tester, screen);
    });

    for (final layout in [_Layout.desktop, _Layout.phone]) {
      testWidgets('moving the navbar on ${layout.name} moves Back with it at '
          'once', (tester) async {
        await _pumpLibrary(tester, layout);
        _expectOneBack(layout, inBar: true);
        for (final position in [..._positionsOn(layout), NavbarPosition.top]) {
          await _prefs.set(UserPreferences.navbarPosition, position);
          await tester.pump();
          final inBar = position == NavbarPosition.top;
          expect(
            tester
                .widget<NavigationLayout>(find.byType(NavigationLayout))
                .showBackButton,
            inBar,
            reason: position.name,
          );
          _expectOneBack(layout, inBar: inBar);
          await settleFocus(tester);
          _expectOneBack(layout, inBar: inBar);
          _expectClearOfNavbar(tester, position);
        }
        expect(tester.takeException(), isNull);
      });
    }
  });
}
