import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/background_service.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/row_data_source.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart'
    hide AppTheme;
import 'package:moonfin/preference/user_preferences.dart';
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
import 'package:moonfin/ui/widgets/bottom_nav/strip_bar.dart';
import 'package:moonfin/ui/widgets/focus/focusable_toolbar_button.dart';
import 'package:moonfin/ui/widgets/genre_grid_card.dart';
import 'package:moonfin/ui/widgets/left_sidebar.dart';
import 'package:moonfin/ui/widgets/local_search_field.dart';
import 'package:moonfin/ui/widgets/media_card.dart';
import 'package:moonfin/ui/widgets/navigation_layout.dart';
import 'package:moonfin/ui/widgets/top_toolbar.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../../../support/focus_crawler.dart';
import '../../widgets/bottom_nav/bottom_nav_fakes.dart';

class _MockClient extends Mock implements MediaServerClient {}

class _MockClientFactory extends Mock implements MediaServerClientFactory {}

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
/// and the next waits on [nextPage].
class _MoviesItemsApi extends Fake implements ItemsApi {
  _MoviesItemsApi({this.total = 12, this.firstPage, this.nextPage});

  final int total;
  final Future<void>? firstPage;
  final Future<void>? nextPage;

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
    if (invocation.memberName == #getGenres) {
      return Future.value({
        'Items': [
          for (var i = 0; i < 6 && i < total; i++)
            {'Id': 'genre-$i', 'Name': 'Genre $i', 'Type': 'Genre'},
        ],
        'TotalRecordCount': total < 6 ? total : 6,
      });
    }
    final start = invocation.namedArguments[#startIndex] as int? ?? 0;
    Map<String, dynamic> page() => {
      'Items': [
        for (var i = start; i < start + 12 && i < total; i++)
          {
            'Id': 'movie-$i',
            'Name': 'Movie $i',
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

Future<void> _register() async {
  _prefs = (await setUpBottomNav()).prefs;
  await _prefs.set(UserPreferences.navbarPosition, NavbarPosition.top);
  _client = _MockClient();
  when(() => _client.baseUrl).thenReturn('http://server');
  when(() => _client.userId).thenReturn('user-1');
  when(() => _client.serverType).thenReturn(ServerType.jellyfin);
  when(() => _client.itemsApi).thenReturn(_MoviesItemsApi());
  when(() => _client.imageApi).thenReturn(_MockImageApi());
  final factory = _MockClientFactory();
  when(() => factory.clientForServerOrActive(any())).thenReturn(_client);
  final plugin = _MockPluginSync();
  when(() => plugin.seerrAvailable).thenReturn(false);
  when(() => plugin.seerrEntryAvailable).thenReturn(false);
  when(() => plugin.pluginAvailable).thenReturn(false);
  when(() => plugin.calendarAvailable).thenReturn(false);
  GetIt.instance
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
Future<void> _pumpScreen(
  WidgetTester tester,
  _Layout layout,
  Widget screen,
) async {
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
      builder: layout == _Layout.tv ? tvAppBuilder : null,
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
}) async {
  await _prefs.set(UserPreferences.libraryStyle, style);
  await _prefs.set(UserPreferences.navbarPosition, position);
  await _prefs.set(UserPreferences.keepNavbarInLibraries, keep);
  await _pumpScreen(
    tester,
    layout,
    const LibraryBrowseScreen(libraryId: 'lib-1'),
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
/// on main, and returns those it saw. Any other overflow fails the test.
Future<Set<String>> _allowingMainOverflows(
  String page,
  _Layout layout,
  Future<void> Function() body,
) async {
  final allowed = _mainOverflows[(page, layout)] ?? const <String>{};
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
            expect(navigation.showBackButton, isFalse);
            _expectClearOfNavbar(tester, position);
            // One Back, in the header off TV, and Home only in the bar.
            expect(
              find.byIcon(Icons.arrow_back),
              layout == _Layout.tv ? findsNothing : findsOneWidget,
            );
            final homeInPage = find.byIcon(Icons.home).evaluate().where(
              (e) => !_inChrome(e),
            );
            expect(homeInPage, isEmpty);
            expect(
              _focusLabel,
              layout == _Layout.phone ? 'library_home_button' : 'grid_item:0',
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
            await _allowingMainOverflows(name, layout, () async {
              await _prefs.set(UserPreferences.navbarPosition, position);
              await _prefs.set(UserPreferences.keepNavbarInLibraries, true);
              await _pumpScreen(tester, layout, page());
              expect(
                tester
                    .widget<NavigationLayout>(find.byType(NavigationLayout))
                    .showBackButton,
                isFalse,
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
              // One Back, in the header off TV, and Home only in the bar.
              bool inPage(Element e) => !_inChrome(e);
              expect(
                find.byIcon(Icons.arrow_back).evaluate().where(inPage),
                hasLength(layout == _Layout.tv ? 0 : 1),
              );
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
}
