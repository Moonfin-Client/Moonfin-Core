import 'dart:async';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/cupertino.dart' show CupertinoPageTransition;
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/search_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/background_service.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/recent_searches_store.dart';
import 'package:moonfin/data/services/row_data_source.dart';
import 'package:moonfin/ui/navigation/app_router.dart';
import 'package:moonfin/ui/navigation/destinations.dart';
import 'package:moonfin/ui/navigation/focus_route_observer.dart';
import 'package:moonfin/ui/screens/browse/all_genres_screen.dart';
import 'package:moonfin/ui/screens/browse/favorites_screen.dart';
import 'package:moonfin/ui/screens/browse/library_browse_screen.dart';
import 'package:moonfin/ui/screens/search/search_screen.dart';
import 'package:server_core/server_core.dart';
import 'package:moonfin/auth/models/user.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/data/models/aggregated_library.dart';
import 'package:moonfin/data/repositories/user_views_repository.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart' hide AppTheme;
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/navigation/route_lifecycle_observer.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin/ui/widgets/bottom_nav/bottom_nav_controller.dart';
import 'package:moonfin/ui/widgets/bottom_nav/bottom_nav_tab.dart';
import 'package:moonfin/ui/widgets/expandable_icon_button.dart';
import 'package:moonfin/ui/widgets/left_sidebar.dart';
import 'package:moonfin/ui/widgets/nav_styles/nav_button_style.dart';
import 'package:moonfin/ui/widgets/navigation_layout.dart';
import 'package:moonfin/ui/widgets/top_toolbar.dart';
import 'package:moonfin/ui/widgets/user_avatar_image.dart';
import 'package:moonfin/util/game_library.dart';
import 'package:moonfin/util/idiom/app_ui_idiom.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin/util/tv_ui_scale.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../support/focus_crawler.dart';
import '../widgets/bottom_nav/bottom_nav_fakes.dart';

late UserPreferences _prefs;

final _shotKey = GlobalKey();

/// Builds of each page's content, to see a transition leave it alone.
final _builds = <String, int>{};

const _libraries = [
  AggregatedLibrary(
    id: 'movies',
    name: 'Movies',
    collectionType: 'movies',
    serverId: 'server',
  ),
  AggregatedLibrary(
    id: 'shows',
    name: 'Shows',
    collectionType: 'tvshows',
    serverId: 'server',
  ),
  AggregatedLibrary(
    id: 'tv',
    name: 'Live TV',
    collectionType: 'livetv',
    serverId: 'server',
  ),
];

/// Answers the first navbar at once and every later one never, as a server
/// that takes its time would, or with an error once [fails] is set.
class _SlowViews extends ChangeNotifier implements UserViewsRepository {
  int calls = 0;
  bool fails = false;

  /// What the user hid from My Media, null before it is read.
  List<String>? hidden = const [];

  @override
  Future<List<AggregatedLibrary>> getUserViews() => calls++ == 0
      ? Future.value(_libraries)
      : fails
      ? Future.error(Exception('offline'))
      : Completer<Never>().future;

  @override
  List<String>? get cachedMyMediaExcludes => hidden;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Holds what it is asked before [changed] until [held] completes, and never
/// answers what it is asked after.
class _HeldViews extends ChangeNotifier implements UserViewsRepository {
  final held = Completer<List<AggregatedLibrary>>();
  bool changed = false;

  @override
  Future<List<AggregatedLibrary>> getUserViews() =>
      changed ? Completer<Never>().future : held.future;

  @override
  List<String>? get cachedMyMediaExcludes => changed ? const ['tv'] : const [];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// One movie library, which the server renames once [renamed] is set.
class _RenamingViews extends ChangeNotifier implements UserViewsRepository {
  bool renamed = false;

  @override
  Future<List<AggregatedLibrary>> getUserViews() async => [
    AggregatedLibrary(
      id: 'movies',
      name: renamed ? 'Films' : 'Movies',
      collectionType: 'movies',
      serverId: 'server',
    ),
  ];

  @override
  List<String>? get cachedMyMediaExcludes => const [];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

User _user(String id) => PrivateUser(
  id: id,
  name: id,
  serverId: 'server',
  accessToken: 'token',
  lastUsed: DateTime(2026),
);

class _User extends Fake implements UserRepository {
  @override
  User? currentUser = _user('user-1');

  @override
  Stream<User?> get currentUserStream => const Stream.empty();
}

class _NoGames extends Fake implements GameLibraryRegistry {
  @override
  bool get loaded => false;

  @override
  Future<void> refresh() async {}
}

void _useSlowViews() {
  GetIt.instance
    ..unregister<GameLibraryRegistry>()
    ..registerSingleton<GameLibraryRegistry>(_NoGames())
    ..unregister<UserViewsRepository>()
    ..registerSingleton<UserViewsRepository>(_SlowViews())
    ..unregister<UserRepository>()
    ..registerSingleton<UserRepository>(_User());
}

class _Page extends StatelessWidget {
  const _Page(this.label, this.color, {this.navbar = true});

  final String label;
  final Color color;

  /// Without, the page is only a Scaffold.
  final bool navbar;

  @override
  Widget build(BuildContext context) {
    final content = Center(
      child: Focus(
        autofocus: true,
        child: Builder(
          builder: (context) {
            // Depends on something inherited, so moving the page elsewhere in
            // the tree would build it again.
            MediaQuery.sizeOf(context);
            _builds[label] = (_builds[label] ?? 0) + 1;
            return Container(
              key: ValueKey('content-$label'),
              width: 120,
              height: 80,
              color: color,
              child: Text(label),
            );
          },
        ),
      ),
    );
    return Scaffold(
      body: navbar
          // No page is one the navbar marks, so the navbar is the same on all.
          ? NavigationLayout(activeRoute: '/pages', child: content)
          : content,
    );
  }
}

class _Frame {
  _Frame(this.width, this.height, this.rgba);

  final int width;
  final int height;
  final Uint8List rgba;

  /// Largest per-channel difference to [other] inside [rect].
  int diffIn(_Frame other, Rect rect) {
    var worst = 0;
    final left = rect.left.floor().clamp(0, width);
    final right = rect.right.ceil().clamp(0, width);
    final top = rect.top.floor().clamp(0, height);
    final bottom = rect.bottom.ceil().clamp(0, height);
    for (var y = top; y < bottom; y++) {
      for (var x = left; x < right; x++) {
        final i = (y * width + x) * 4;
        for (var c = 0; c < 4; c++) {
          final d = (rgba[i + c] - other.rgba[i + c]).abs();
          if (d > worst) worst = d;
        }
      }
    }
    return worst;
  }

  /// Largest per-channel difference to [other] outside [exclude].
  int diffOutside(_Frame other, Rect exclude) {
    final l = exclude.left.floor();
    final t = exclude.top.floor();
    final r = exclude.right.ceil();
    final b = exclude.bottom.ceil();
    var worst = 0;
    final pa = rgba, pb = other.rgba;
    for (var y = 0; y < height; y++) {
      final skips = y >= t && y < b;
      for (var x = 0; x < width; x++) {
        if (skips && x >= l && x < r) {
          x = r - 1;
          continue;
        }
        final i = (y * width + x) * 4;
        for (var c = 0; c < 4; c++) {
          final d = (pa[i + c] - pb[i + c]).abs();
          if (d > worst) worst = d;
        }
      }
    }
    return worst;
  }
}

Future<_Frame> _shoot(WidgetTester tester) async {
  final boundary =
      _shotKey.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  return (await tester.runAsync(() async {
    final image = await boundary.toImage();
    final bytes = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
    final frame = _Frame(
      image.width,
      image.height,
      bytes!.buffer.asUint8List(),
    );
    image.dispose();
    return frame;
  }))!;
}

enum _Layout { tv, desktop, phone }

void _useLayout(WidgetTester tester, _Layout layout) {
  switch (layout) {
    case _Layout.tv:
      useTvView(tester);
    case _Layout.desktop:
      // Windows, so the sidebar is the rail it is there and not a drawer.
      debugDefaultTargetPlatformOverride = TargetPlatform.windows;
      PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
    case _Layout.phone:
      PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
  }
}

/// Pages with a navbar: home, a over it, b and c above that, x, and s beside
/// home. plain has no navbar, and over, which has one, goes on top of it.
Future<GoRouter> _pumpApp(
  WidgetTester tester,
  _Layout layout, {
  bool glass = false,
  double miniPlayer = 0,
}) async {
  _useLayout(tester, layout);
  if (glass) {
    ThemeRegistry.setActiveById(ThemeRegistry.glassId);
    // What each layout gets in the app: the cheap tier on a TV, blur
    // elsewhere.
    GlassSettings.tier = layout == _Layout.tv
        ? GlassTier.sheen
        : GlassTier.frost;
  }
  GoRoute page(
    String path,
    String label,
    Color color, {
    bool navbar = true,
    List<RouteBase> routes = const [],
  }) {
    // The same widget each time, so the router going through its pages
    // builds none of them again.
    final page = _Page(label, color, navbar: navbar);
    return GoRoute(path: path, builder: (_, _) => page, routes: routes);
  }

  final router = GoRouter(
    initialLocation: '/',
    observers: [routeLifecycleObserver],
    routes: [
      page(
        '/',
        'home',
        Colors.red,
        routes: [
          page(
            'a',
            'a',
            Colors.blue,
            routes: [
              page(
                'b',
                'b',
                Colors.green,
                routes: [page('c', 'c', Colors.orange)],
              ),
            ],
          ),
          page('x', 'x', Colors.purple),
          page(
            'plain',
            'plain',
            Colors.teal,
            navbar: false,
            routes: [page('over', 'over', Colors.pink)],
          ),
        ],
      ),
      // Beside home, as the app's own pages are.
      page('/s', 's', Colors.yellow),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    RepaintBoundary(
      key: _shotKey,
      child: MaterialApp.router(
        theme: AppTheme.buildTheme(ThemeRegistry.active),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) {
          // As app.dart lays it out: the glass backdrop under the whole
          // window, the mini players below the navigator, and on a TV the
          // canvas scaled inside the text scale, so routes see the canvas
          // size.
          final Widget app = Stack(
            fit: StackFit.expand,
            children: [
              Positioned.fill(
                child: glass
                    ? const GlassBackdrop(animated: false)
                    : const SizedBox.shrink(),
              ),
              Column(
                children: [
                  Expanded(child: child!),
                  SizedBox(height: miniPlayer),
                ],
              ),
            ],
          );
          return layout == _Layout.tv
              ? MediaQuery(
                  data: MediaQuery.of(context).copyWith(
                    textScaler: TextScaler.linear(
                      ThemeRegistry.active.textScale,
                    ),
                  ),
                  child: TvUiScale(child: app),
                )
              : app;
        },
        routerConfig: router,
      ),
    ),
  );
  await tester.pump(const Duration(seconds: 2));
  await settleFocus(tester);
  // Icons that load from assets arrive on the real clock.
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 300)),
  );
  await tester.pump();
  return router;
}

/// The page's own box, which is meant to change.
Rect _contentRect(WidgetTester tester, String label) =>
    tester.getRect(find.byKey(ValueKey('content-$label'))).inflate(1);

/// Steps through a transition 16ms at a time. Returns the worst difference
/// to [rest] outside [content], and the worst inside it.
Future<({int navbar, int content})> _worstDuring(
  WidgetTester tester,
  _Frame rest,
  Rect content,
  FutureOr<void> Function() navigate, {
  int afterwards = 4,
}) async {
  unawaited(Future.sync(navigate));
  final speed = _prefs.get(UserPreferences.pageTransitionSpeed);
  // Off still takes Flutter's default to close a page, as it does on main.
  final duration = speed == PageTransitionSpeed.off
      ? const Duration(milliseconds: 450)
      : speed.duration;
  var navbar = 0;
  var inside = 0;
  for (var i = 0; i < duration.inMilliseconds ~/ 16 + afterwards; i++) {
    await tester.pump(const Duration(milliseconds: 16));
    final shot = await _shoot(tester);
    navbar = max(navbar, shot.diffOutside(rest, content));
    inside = max(inside, shot.diffIn(rest, content.deflate(2)));
  }
  await tester.pump(const Duration(seconds: 1));
  await settleFocus(tester);
  return (navbar: navbar, content: inside);
}

/// The scale the transition gives the page showing [label], on the frame
/// just pumped.
double _scaleOf(WidgetTester tester, String label) => tester
    .widget<ScaleTransition>(
      find
          .ancestor(
            of: find.byKey(ValueKey('content-$label')),
            matching: find.byType(ScaleTransition),
          )
          .first,
    )
    .scale
    .value;

class _MockClient extends Mock implements MediaServerClient {}

class _MockUsersApi extends Mock implements UsersApi {}

class _MockViewsApi extends Mock implements UserViewsApi {}

class _MockPluginSync extends Mock implements PluginSyncService {}

class _MockImageApi extends Mock implements ImageApi {}

class _FakeBackgroundService extends Fake implements BackgroundService {
  @override
  Stream<String?> get backgroundStream => const Stream.empty();

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

/// A movie library of twelve titles, and six genres.
class _MoviesItemsApi extends Fake implements ItemsApi {
  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName == #getItem) {
      final id = invocation.positionalArguments.first as String;
      return Future.value({
        'Id': id,
        'Name': 'Movies',
        'Type': 'CollectionFolder',
        'CollectionType': 'movies',
      });
    }
    if (invocation.memberName == #getGenres) {
      return Future.value({
        'Items': [
          for (var i = 0; i < 6; i++)
            {'Id': 'genre-$i', 'Name': 'Genre $i', 'Type': 'Genre'},
        ],
        'TotalRecordCount': 6,
      });
    }
    return Future.value({
      'Items': [
        for (var i = 0; i < 12; i++)
          {
            'Id': 'movie-$i',
            'Name': 'Movie $i',
            'Type': 'Movie',
            'ServerId': 'server',
            'ProductionYear': 2000 + i,
            'UserData': {'Played': false, 'IsFavorite': false},
          },
      ],
      'TotalRecordCount': 12,
    });
  }
}

const _movies = AggregatedLibrary(
  id: 'lib-1',
  name: 'Movies',
  collectionType: 'movies',
  serverId: 'server',
);

class _AppLibraries extends ChangeNotifier implements UserViewsRepository {
  @override
  Future<List<AggregatedLibrary>> getUserViews() async => const [_movies];

  @override
  List<String>? get cachedMyMediaExcludes => const [];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// What the app's browse screens reach for, with one movie library.
void _registerAppRoutes() {
  final client = _MockClient();
  when(() => client.baseUrl).thenReturn('http://server');
  when(() => client.userId).thenReturn('user-1');
  when(() => client.serverType).thenReturn(ServerType.jellyfin);
  when(() => client.itemsApi).thenReturn(_MoviesItemsApi());
  when(() => client.imageApi).thenReturn(_MockImageApi());
  final factory = MediaServerClientFactory(
    deviceInfo: const DeviceInfo(
      id: 'device-1',
      name: 'Test',
      appName: 'Moonfin',
      appVersion: '0.0.0',
    ),
  )..putClient('server', client);
  final plugin = _MockPluginSync();
  when(() => plugin.seerrAvailable).thenReturn(false);
  when(() => plugin.seerrEntryAvailable).thenReturn(false);
  when(() => plugin.pluginAvailable).thenReturn(false);
  when(() => plugin.calendarAvailable).thenReturn(false);
  GetIt.instance
    ..unregister<GameLibraryRegistry>()
    ..registerSingleton<GameLibraryRegistry>(_NoGames())
    ..unregister<PluginSyncService>()
    ..registerSingleton<PluginSyncService>(plugin)
    ..unregister<MediaServerClientFactory>()
    ..registerSingleton<MediaServerClientFactory>(factory)
    ..unregister<UserViewsRepository>()
    ..registerSingleton<UserViewsRepository>(_AppLibraries())
    ..registerSingleton<MediaServerClient>(client)
    ..registerSingleton<MdbListRepository>(
      MdbListRepository(client, TmdbRepository(client)),
    )
    ..registerSingleton<RowDataSource>(RowDataSource(client))
    ..registerSingleton<BackgroundService>(_FakeBackgroundService());
}

GoRoute _appRoute(String path) => appRouter.configuration.routes
    .whereType<GoRoute>()
    .firstWhere((route) => route.path == path);

/// Home as a page with the navbar, and the app's own library, genres and
/// favorites pages.
Future<GoRouter> _pumpAppRoutes(
  WidgetTester tester, {
  _Layout layout = _Layout.desktop,
}) async {
  _useLayout(tester, layout);
  final library = _appRoute(Destinations.libraryBrowse);
  final router = GoRouter(
    initialLocation: Destinations.home,
    observers: [routeLifecycleObserver, FocusRouteObserver()],
    routes: [
      GoRoute(
        path: Destinations.home,
        builder: (_, _) => const Scaffold(
          body: NavigationLayout(
            activeRoute: Destinations.home,
            child: SizedBox.expand(),
          ),
        ),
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
        Destinations.allFavorites,
        Destinations.allGenres,
        Destinations.search,
      ])
        GoRoute(path: path, builder: _appRoute(path).builder),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    // Search reads Kids Mode from a provider.
    ProviderScope(
      child: RepaintBoundary(
        key: _shotKey,
        child: MaterialApp.router(
          theme: AppTheme.buildTheme(ThemeRegistry.active),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: layout == _Layout.tv ? tvAppBuilder : null,
          routerConfig: router,
        ),
      ),
    ),
  );
  await tester.pump(const Duration(seconds: 2));
  await settleFocus(tester);
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 300)),
  );
  await tester.pump();
  return router;
}

/// A page with the navbar marking [activeRoute], and Back in it with
/// [back].
class _BackPage extends StatelessWidget {
  const _BackPage(this.label, {required this.activeRoute, this.back = false});

  final String label;
  final String activeRoute;
  final bool back;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: NavigationLayout(
      activeRoute: activeRoute,
      showBackButton: back,
      child: Center(child: Text(label)),
    ),
  );
}

/// Home, a page with Back over it, and one without Back or avatar over that,
/// as Calendar is on a phone.
Future<GoRouter> _pumpBackPages(WidgetTester tester, Size size) async {
  tester.view.physicalSize = size;
  final router = GoRouter(
    initialLocation: '/',
    observers: [routeLifecycleObserver],
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) =>
            const _BackPage('home', activeRoute: Destinations.home),
        routes: [
          GoRoute(
            path: 'back',
            builder: (_, _) =>
                const _BackPage('back', activeRoute: '/pages', back: true),
            routes: [
              GoRoute(
                path: 'none',
                builder: (_, _) =>
                    const _BackPage('none', activeRoute: '/pages'),
              ),
            ],
          ),
        ],
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    MaterialApp.router(
      theme: AppTheme.buildTheme(ThemeRegistry.active),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: router,
    ),
  );
  await tester.pump(const Duration(seconds: 2));
  await settleFocus(tester);
  return router;
}

/// Where [element] draws, to a hundredth.
String _rectOf(Element element) {
  final box = element.renderObject! as RenderBox;
  final rect = box.localToGlobal(Offset.zero) & box.size;
  String n(double v) => v.toStringAsFixed(2);
  return '${n(rect.left)},${n(rect.top)},${n(rect.right)},${n(rect.bottom)}';
}

/// What the toolbar draws, in order: its buttons, tabs, icons and texts,
/// the clock among them, but not the avatar and Back, which stand apart.
List<String> _toolbarParts(Element toolbar) {
  final parts = <String>[];
  void visit(Element element) {
    final widget = element.widget;
    if (widget is UserAvatarImage) return;
    if (widget is Icon && widget.icon == Icons.arrow_back) return;
    if (widget is ExpandableIconButton ||
        widget is TablineTabLabel ||
        widget is Icon ||
        widget is Text) {
      parts.add('${widget.runtimeType} ${_rectOf(element)}');
    }
    element.visitChildren(visit);
  }

  toolbar.visitChildren(visit);
  return parts;
}

/// Where [toolbar] draws the avatar, or null without one.
Rect? _avatarIn(Element toolbar) {
  final avatar = find
      .descendant(
        of: find.byElementPredicate((e) => identical(e, toolbar)),
        matching: find.byType(UserAvatarImage),
      )
      .evaluate();
  if (avatar.isEmpty) return null;
  final box = avatar.single.renderObject! as RenderBox;
  return box.localToGlobal(Offset.zero) & box.size;
}

/// The center of the circle [toolbar] draws Back in, or null without one.
Offset? _backIn(Element toolbar) {
  final back = find
      .descendant(
        of: find.byElementPredicate((e) => identical(e, toolbar)),
        matching: find.byIcon(Icons.arrow_back),
      )
      .evaluate();
  if (back.isEmpty) return null;
  final box = back.single.renderObject! as RenderBox;
  return box.localToGlobal(box.size.center(Offset.zero));
}

typedef _HomeToolbar = ({List<String> parts, Rect? avatar});

_HomeToolbar _homeToolbar() {
  final toolbar = find.byType(TopToolbar).evaluate().single;
  return (parts: _toolbarParts(toolbar), avatar: _avatarIn(toolbar));
}

/// Checks each toolbar on screen against [home], Home's own at rest: the same
/// parts in the same places, the avatar where Home has it, and on a phone
/// Back where the avatar is, or in Tabline before the tabs.
void _expectToolbarsAsOnHome(_HomeToolbar home, String when) {
  final toolbars = find.byType(TopToolbar).evaluate().toList();
  expect(toolbars, isNotEmpty, reason: when);
  for (final toolbar in toolbars) {
    expect(_toolbarParts(toolbar), home.parts, reason: when);
    final avatar = _avatarIn(toolbar);
    final back = _backIn(toolbar);
    final tabline =
        _prefs.get(UserPreferences.topNavbarStyle) == TopNavbarStyle.tabline;
    if (PlatformDetection.useMobileUi) {
      // Avatar and Back share one place, which stays empty without either.
      if (avatar != null) expect(avatar, home.avatar, reason: when);
      if (back != null && !tabline) {
        expect(
          (back - home.avatar!.center).distance,
          lessThan(0.01),
          reason: when,
        );
      }
    } else {
      expect(avatar, home.avatar, reason: when);
    }
  }
}

/// Steps through what [navigate] starts a frame at a time, checking the
/// toolbars against [home] on each frame.
Future<void> _expectStillThrough(
  WidgetTester tester,
  _HomeToolbar home,
  String what,
  FutureOr<void> Function() navigate,
) async {
  unawaited(Future.sync(navigate));
  for (var i = 0; i < 40; i++) {
    await tester.pump(const Duration(milliseconds: 16));
    _expectToolbarsAsOnHome(home, '$what, frame $i');
  }
  await tester.pump(const Duration(seconds: 1));
  await settleFocus(tester);
  _expectToolbarsAsOnHome(home, '$what, after');
}

/// [testWidgets], putting back the platform a desktop layout switches to
/// before Flutter checks it was.
void _testWidgets(String name, WidgetTesterCallback body) =>
    testWidgets(name, (tester) async {
      try {
        await body(tester);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

void main() {
  setUp(() async {
    _builds.clear();
    _prefs = (await setUpBottomNav()).prefs;
    await _prefs.set(UserPreferences.navbarOpacity, 50);
    // A minute turning over halfway would change the navbar.
    await _prefs.set(UserPreferences.clockBehavior, ClockBehavior.never);
  });

  tearDown(() async {
    GlassSettings.tier = GlassTier.solid;
    await tearDownBottomNav();
  });

  group('the page below', () {
    late GoRouter router;

    Future<void> pumpPlain(WidgetTester tester) async {
      Widget page(String label) => Scaffold(body: Text(label));
      GoRoute route(String path, [List<RouteBase> routes = const []]) =>
          GoRoute(path: path, builder: (_, _) => page(path), routes: routes);
      router = GoRouter(
        initialLocation: '/',
        observers: [routeLifecycleObserver],
        routes: [
          GoRoute(
            path: '/',
            builder: (_, _) => page('home'),
            routes: [
              route('a', [
                route('b', [route('c')]),
              ]),
              route('x'),
            ],
          ),
          // Beside home, as the app's pages are.
          route('/s'),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      await tester.pumpAndSettle();
    }

    Route<dynamic> routeOf(WidgetTester tester, String label) =>
        ModalRoute.of(tester.element(find.text(label)))!;

    Route<dynamic> coveredRouteOf(WidgetTester tester, String label) =>
        ModalRoute.of(tester.element(find.text(label, skipOffstage: false)))!;

    // Asked halfway through the transition, where the answer is used.
    Future<Route<dynamic>?> belowDuring(
      WidgetTester tester,
      String label,
      void Function() navigate,
    ) async {
      navigate();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      final below = routeLifecycleObserver.pageBelow(routeOf(tester, label));
      await tester.pumpAndSettle();
      return below;
    }

    _testWidgets('push and pop', (tester) async {
      await pumpPlain(tester);
      final home = routeOf(tester, 'home');
      expect(await belowDuring(tester, 'a', () => router.push('/a')), home);
      expect(await belowDuring(tester, 'a', router.pop), home);
    });

    _testWidgets('go forward over several pages', (tester) async {
      await pumpPlain(tester);
      expect(routeLifecycleObserver.pageBelow(routeOf(tester, 'home')), isNull);
      router.go('/a/b/c');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      // The pages in between are only added once the top one is in, so
      // home is what shows under it.
      expect(find.text('b', skipOffstage: false), findsNothing);
      expect(
        routeLifecycleObserver.pageBelow(routeOf(tester, 'c')),
        coveredRouteOf(tester, 'home'),
      );
      await tester.pumpAndSettle();
    });

    _testWidgets('go home from several pages up', (tester) async {
      await pumpPlain(tester);
      router.go('/a/b/c');
      await tester.pumpAndSettle();
      final home = coveredRouteOf(tester, 'home');
      expect(await belowDuring(tester, 'c', () => router.go('/')), home);
    });

    _testWidgets('go to a page beside it and back', (tester) async {
      await pumpPlain(tester);
      // go() takes the old page off at once, though it stays on screen
      // under the new one until that is in.
      final home = routeOf(tester, 'home');
      expect(await belowDuring(tester, '/s', () => router.go('/s')), home);
      final side = routeOf(tester, '/s');
      expect(await belowDuring(tester, 'home', () => router.go('/')), side);
    });

    _testWidgets('pushReplacement', (tester) async {
      await pumpPlain(tester);
      unawaited(router.push('/a'));
      await tester.pumpAndSettle();
      final home = coveredRouteOf(tester, 'home');
      // The page it replaces stays on screen until the new one is in.
      final a = routeOf(tester, 'a');
      expect(
        await belowDuring(tester, 'x', () => router.pushReplacement('/x')),
        a,
      );
      expect(await belowDuring(tester, 'x', router.pop), home);
    });

    _testWidgets('go from a page over home to the one beside it', (
      tester,
    ) async {
      await pumpPlain(tester);
      router.go('/a');
      await tester.pumpAndSettle();
      final a = routeOf(tester, 'a');
      router.go('/x');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      // The page going away still shows, and covers home.
      expect(find.text('a'), findsOneWidget);
      expect(find.text('home'), findsNothing);
      expect(routeLifecycleObserver.pageBelow(routeOf(tester, 'x')), a);
      await tester.pumpAndSettle();
      expect(
        routeLifecycleObserver.pageBelow(routeOf(tester, 'x')),
        coveredRouteOf(tester, 'home'),
      );
    });

    _testWidgets('a run of go() holds on to no old pages', (tester) async {
      await pumpPlain(tester);
      for (var i = 0; i < 10; i++) {
        router.go('/s');
        await tester.pumpAndSettle();
        router.go('/');
        await tester.pumpAndSettle();
      }
      // At most the page last left, gone since.
      expect(
        routeLifecycleObserver.heldBelow(routeOf(tester, 'home')),
        lessThanOrEqualTo(1),
      );
    });

    _testWidgets('a Navigator replace', (tester) async {
      await pumpPlain(tester);
      unawaited(router.push('/a'));
      await tester.pumpAndSettle();
      final home = coveredRouteOf(tester, 'home');
      Navigator.of(tester.element(find.text('a'))).replace(
        oldRoute: routeOf(tester, 'a'),
        newRoute: MaterialPageRoute<void>(
          builder: (_) => const Scaffold(body: Text('y')),
        ),
      );
      await tester.pumpAndSettle();
      expect(routeLifecycleObserver.pageBelow(routeOf(tester, 'y')), home);
    });

    _testWidgets('a dialog in between is passed over', (tester) async {
      await pumpPlain(tester);
      unawaited(router.push('/a'));
      await tester.pumpAndSettle();
      final a = routeOf(tester, 'a');
      unawaited(
        showDialog<void>(
          context: tester.element(find.text('a')),
          builder: (_) => const Text('dialog'),
        ),
      );
      await tester.pumpAndSettle();
      expect(await belowDuring(tester, 'b', () => router.push('/a/b')), a);
      expect(await belowDuring(tester, 'b', router.pop), a);
    });
  });

  group('the navbar stands still between two pages that have it', () {
    for (final glass in [false, true]) {
      for (final layout in _Layout.values) {
        for (final position in NavbarPosition.values) {
          if (position == NavbarPosition.bottom && layout != _Layout.phone) {
            continue;
          }
          for (final speed in PageTransitionSpeed.values) {
            final name =
                '${glass ? 'glass' : 'moonfin'} ${layout.name} '
                '${position.name} ${speed.name}';
            _testWidgets(name, (tester) async {
              await _prefs.set(UserPreferences.navbarPosition, position);
              await _prefs.set(UserPreferences.pageTransitionSpeed, speed);
              final router = await _pumpApp(tester, layout, glass: glass);
              // Every page's box sits in the same place.
              final content = _contentRect(tester, 'home');

              Future<void> expectStill(
                String what,
                FutureOr<void> Function() navigate,
                String arrives,
              ) async {
                final rest = await _shoot(tester);
                final worst = await _worstDuring(
                  tester,
                  rest,
                  content,
                  navigate,
                );
                expect(
                  find.byKey(ValueKey('content-$arrives')),
                  findsOneWidget,
                  reason: what,
                );
                expect(worst.navbar, lessThanOrEqualTo(2), reason: what);
                expect(worst.content, greaterThan(100), reason: what);
              }

              await expectStill('push', () => router.push('/a'), 'a');
              await expectStill('pop', router.pop, 'home');
              await expectStill('go forward', () => router.go('/a/b/c'), 'c');
              await expectStill('go home', () => router.go('/'), 'home');
              await expectStill('go beside', () => router.go('/s'), 's');
              await expectStill('go back beside', () => router.go('/'), 'home');
              unawaited(router.push('/a'));
              await tester.pumpAndSettle();
              await expectStill(
                'pushReplacement',
                () => router.pushReplacement('/x'),
                'x',
              );
            });
          }
        }
      }
    }
  });

  group('a new navbar has its libraries from the first frame', () {
    // What a navbar shows of the libraries: the Live TV button and the
    // libraries button, or the Libraries tab.
    int libraryButtons(NavbarPosition position) => switch (position) {
      NavbarPosition.top =>
        find.byKey(const ValueKey('toolbar_libraries')).evaluate().length +
            find.byKey(const ValueKey('toolbar_livetv')).evaluate().length,
      NavbarPosition.left =>
        find.byKey(const ValueKey('sidebar-libraries')).evaluate().length +
            find.byIcon(Icons.live_tv_rounded).evaluate().length,
      NavbarPosition.bottom =>
        find
            .byWidgetPredicate(
              (w) => w is BottomNavTabCell && w.item.id == 'libraries',
            )
            .evaluate()
            .length,
    };

    for (final (layout, position) in [
      (_Layout.desktop, NavbarPosition.top),
      (_Layout.desktop, NavbarPosition.left),
      (_Layout.tv, NavbarPosition.top),
      (_Layout.phone, NavbarPosition.bottom),
    ]) {
      _testWidgets('${layout.name} ${position.name}', (tester) async {
        _useSlowViews();
        await _prefs.set(UserPreferences.showLiveTvButton, true);
        await _prefs.set(UserPreferences.navbarPosition, position);
        final router = await _pumpApp(tester, layout);
        final onHome = libraryButtons(position);
        expect(onHome, greaterThan(0));

        final rest = await _shoot(tester);
        unawaited(router.push('/a'));
        await tester.pump();
        // The first frame draws the page fully faded out, the second is the
        // first to show it.
        await tester.pump(const Duration(milliseconds: 16));
        expect(libraryButtons(position), onHome * 2);
        final worst = await _worstDuring(
          tester,
          rest,
          _contentRect(tester, 'home'),
          () {},
        );
        expect(worst.navbar, lessThanOrEqualTo(2));
      });
    }

    for (final change in ['user', 'server']) {
      _testWidgets('none of them after a $change switch', (tester) async {
        _useSlowViews();
        await _prefs.set(UserPreferences.showLiveTvButton, true);
        await _prefs.set(UserPreferences.navbarPosition, NavbarPosition.top);
        final router = await _pumpApp(tester, _Layout.desktop);
        final onHome = libraryButtons(NavbarPosition.top);
        expect(onHome, greaterThan(0));

        if (change == 'user') {
          (GetIt.instance<UserRepository>() as _User).currentUser = _user(
            'user-2',
          );
        } else {
          GetIt.instance
            ..unregister<UserViewsRepository>()
            ..registerSingleton<UserViewsRepository>(_SlowViews()..calls = 1);
        }
        unawaited(router.push('/a'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 16));
        expect(libraryButtons(NavbarPosition.top), onHome);
        await tester.pumpAndSettle();
      });
    }

    // Hiding a library from My Media tells the repository's listeners, and
    // the reload that follows may never answer.
    _testWidgets('none of them after the libraries change', (tester) async {
      _useSlowViews();
      await _prefs.set(UserPreferences.showLiveTvButton, true);
      await _prefs.set(UserPreferences.navbarPosition, NavbarPosition.top);
      final router = await _pumpApp(tester, _Layout.desktop);
      final onHome = libraryButtons(NavbarPosition.top);
      expect(onHome, greaterThan(0));

      (GetIt.instance<UserViewsRepository>() as _SlowViews)
        ..hidden = const ['tv']
        ..notifyListeners();
      unawaited(router.push('/a'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 16));
      expect(libraryButtons(NavbarPosition.top), onHome);
      await tester.pumpAndSettle();
    });

    _testWidgets('none of them after the libraries change with no navbar '
        'on screen', (tester) async {
      _useSlowViews();
      await _prefs.set(UserPreferences.showLiveTvButton, true);
      await _prefs.set(UserPreferences.navbarPosition, NavbarPosition.top);
      await _pumpApp(tester, _Layout.desktop);
      expect(libraryButtons(NavbarPosition.top), greaterThan(0));

      await tester.pumpWidget(const SizedBox());
      (GetIt.instance<UserViewsRepository>() as _SlowViews)
        ..hidden = const ['tv']
        ..notifyListeners();
      await _pumpApp(tester, _Layout.desktop);
      expect(libraryButtons(NavbarPosition.top), 0);
    });

    _testWidgets('none of them from a load the change overtook', (
      tester,
    ) async {
      final views = _HeldViews();
      _useSlowViews();
      GetIt.instance
        ..unregister<UserViewsRepository>()
        ..registerSingleton<UserViewsRepository>(views);
      await _prefs.set(UserPreferences.showLiveTvButton, true);
      await _prefs.set(UserPreferences.navbarPosition, NavbarPosition.top);
      final router = await _pumpApp(tester, _Layout.desktop);
      expect(libraryButtons(NavbarPosition.top), 0, reason: 'not held');

      // The answer to a request made before the change comes after it.
      views
        ..changed = true
        ..notifyListeners()
        ..held.complete(_libraries);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 16));
      final onHome = libraryButtons(NavbarPosition.top);
      expect(onHome, greaterThan(0));
      unawaited(router.push('/a'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 16));
      expect(find.byType(TopToolbar), findsNWidgets(2), reason: 'not opened');
      expect(libraryButtons(NavbarPosition.top), onHome);
      await tester.pumpAndSettle();
    });

    // Refreshing Home reads the libraries again without changing them.
    for (final fails in [false, true]) {
      _testWidgets('all of them after a refresh that changes nothing and '
          '${fails ? 'fails' : 'never answers'}', (tester) async {
        _useSlowViews();
        await _prefs.set(UserPreferences.showLiveTvButton, true);
        await _prefs.set(UserPreferences.navbarPosition, NavbarPosition.top);
        final router = await _pumpApp(tester, _Layout.desktop);
        final onHome = libraryButtons(NavbarPosition.top);
        expect(onHome, greaterThan(0));

        (GetIt.instance<UserViewsRepository>() as _SlowViews)
          ..fails = fails
          ..notifyListeners();
        await tester.pump();
        unawaited(router.push('/a'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 16));
        expect(libraryButtons(NavbarPosition.top), onHome * 2);
        await tester.pumpAndSettle();
      });
    }

    _testWidgets('the newer list when a load from before a change lands '
        'after the one from after it', (tester) async {
      final views = _SlowViews();
      _useSlowViews();
      GetIt.instance
        ..unregister<UserViewsRepository>()
        ..registerSingleton<UserViewsRepository>(views);
      final before = NavigationLayout.librariesOwner();
      views.hidden = const ['tv'];
      final after = NavigationLayout.librariesOwner();
      final shown = _libraries.where((l) => l.id != 'tv').toList();
      NavigationLayout.rememberLibraries(after, shown);
      NavigationLayout.rememberLibraries(before, _libraries);
      expect(NavigationLayout.lastLibraries(), shown);
    });

    _testWidgets('the list of the first load, which reads what is hidden', (
      tester,
    ) async {
      final views = _SlowViews()..hidden = null;
      _useSlowViews();
      GetIt.instance
        ..unregister<UserViewsRepository>()
        ..registerSingleton<UserViewsRepository>(views);
      final owner = NavigationLayout.librariesOwner();
      views.hidden = const ['tv'];
      final shown = _libraries.where((l) => l.id != 'tv').toList();
      NavigationLayout.rememberLibraries(owner, shown);
      expect(NavigationLayout.lastLibraries(), shown);
    });

    _testWidgets('none from a first load that a library was hidden during', (
      tester,
    ) async {
      final views = _SlowViews()..hidden = null;
      _useSlowViews();
      GetIt.instance
        ..unregister<UserViewsRepository>()
        ..registerSingleton<UserViewsRepository>(views);
      final owner = NavigationLayout.librariesOwner();
      views.hidden = const ['tv'];
      NavigationLayout.rememberLibraries(owner, _libraries);
      expect(NavigationLayout.lastLibraries(), isEmpty);
    });

    // The repository the app has, which reads what is hidden with the first
    // load, and Home's refresh, which reads the libraries again.
    _testWidgets('all of them from the first load and after Home refreshes, '
        'and none once a library is hidden', (tester) async {
      registerFallbackValue(const UserConfiguration());
      final users = _MockUsersApi();
      final viewsApi = _MockViewsApi();
      final client = _MockClient();
      when(() => client.usersApi).thenReturn(users);
      when(() => client.userViewsApi).thenReturn(viewsApi);
      when(
        () => users.getUserConfiguration(),
      ).thenAnswer((_) async => const UserConfiguration(myMediaExcludes: []));
      when(() => users.updateUserConfiguration(any())).thenAnswer((_) async {});
      var answered = false;
      when(() => viewsApi.getUserViews(includeHidden: true)).thenAnswer((_) {
        if (answered) return Completer<Map<String, dynamic>>().future;
        answered = true;
        return Future.value({
          'Items': [
            for (final lib in _libraries)
              {
                'Id': lib.id,
                'Name': lib.name,
                'CollectionType': lib.collectionType,
                'ServerId': lib.serverId,
              },
          ],
        });
      });
      final repo = UserViewsRepository(client);
      _useSlowViews();
      GetIt.instance
        ..unregister<UserViewsRepository>()
        ..registerSingleton<UserViewsRepository>(repo);
      await _prefs.set(UserPreferences.showLiveTvButton, true);
      await _prefs.set(UserPreferences.navbarPosition, NavbarPosition.top);
      final router = await _pumpApp(tester, _Layout.desktop);
      final onHome = libraryButtons(NavbarPosition.top);
      expect(onHome, 2);

      repo.invalidateViews();
      await tester.pump();
      unawaited(router.push('/a'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 16));
      expect(libraryButtons(NavbarPosition.top), onHome * 2, reason: 'refresh');
      await tester.pumpAndSettle();

      await repo.updateUserConfiguration(
        const UserConfiguration(myMediaExcludes: ['tv']),
      );
      await tester.pump();
      unawaited(router.push('/x'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 16));
      // Only the page under it has them.
      expect(libraryButtons(NavbarPosition.top), onHome, reason: 'hidden');
      await tester.pumpAndSettle();
    });

    testWidgets('a renamed library has its new name in the next bottom bar', (
      tester,
    ) async {
      final views = _RenamingViews();
      GetIt.instance
        ..unregister<GameLibraryRegistry>()
        ..registerSingleton<GameLibraryRegistry>(_NoGames())
        ..unregister<UserViewsRepository>()
        ..registerSingleton<UserViewsRepository>(views)
        ..unregister<UserRepository>()
        ..registerSingleton<UserRepository>(_User());
      final first = BottomNavController();
      addTearDown(first.dispose);
      await tester.pump();
      expect(first.navLibraries.map((l) => l.name), ['Movies']);

      views.renamed = true;
      final next = BottomNavController();
      addTearDown(next.dispose);
      // From the first frame, as the last bar had it.
      expect(next.navLibraries.map((l) => l.name), ['Movies']);
      await tester.pump();
      expect(next.navLibraries.map((l) => l.name), ['Films']);
    });
  });

  group(
    'the button under the pointer or focus looks the same on both pages',
    () {
      _testWidgets('hovered on desktop', (tester) async {
        await _prefs.set(UserPreferences.navbarPosition, NavbarPosition.top);
        final router = await _pumpApp(tester, _Layout.desktop);
        final content = _contentRect(tester, 'home');
        final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
        await mouse.addPointer(location: Offset.zero);
        addTearDown(mouse.removePointer);
        await mouse.moveTo(
          tester.getCenter(find.byKey(const ValueKey('toolbar_search'))),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        expect(find.text('Search'), findsOneWidget, reason: 'not opened');

        var rest = await _shoot(tester);
        var worst = await _worstDuring(
          tester,
          rest,
          content,
          () => router.push('/a'),
        );
        expect(worst.navbar, lessThanOrEqualTo(2), reason: 'push');
        expect(find.text('Search'), findsOneWidget, reason: 'closed after');

        rest = await _shoot(tester);
        worst = await _worstDuring(tester, rest, content, router.pop);
        expect(worst.navbar, lessThanOrEqualTo(2), reason: 'pop');
        expect(find.text('Search'), findsOneWidget, reason: 'closed after pop');
      });

      _testWidgets('the library row a TV opens in the toolbar', (tester) async {
        _useSlowViews();
        await _prefs.set(UserPreferences.navbarPosition, NavbarPosition.top);
        final router = await _pumpApp(tester, _Layout.tv);
        final content = _contentRect(tester, 'home');
        await tester.tap(
          find.byKey(const ValueKey('toolbar_libraries_trigger')),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 400));
        expect(find.text('Shows'), findsOneWidget, reason: 'not opened');

        final rest = await _shoot(tester);
        final worst = await _worstDuring(
          tester,
          rest,
          content,
          () => router.push('/a'),
          afterwards: 0,
        );
        expect(worst.navbar, lessThanOrEqualTo(2));
        // Focus isn't in it, so it closes once the page is in.
        await tester.pump(const Duration(seconds: 1));
        expect(find.text('Shows'), findsNothing);
      });

      _testWidgets('the library row a TV opens in the toolbar with No Fade', (
        tester,
      ) async {
        _useSlowViews();
        await _prefs.set(UserPreferences.navbarPosition, NavbarPosition.top);
        await _prefs.set(
          UserPreferences.pageTransitionSpeed,
          PageTransitionSpeed.off,
        );
        final router = await _pumpApp(tester, _Layout.tv);
        await tester.tap(
          find.byKey(const ValueKey('toolbar_libraries_trigger')),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 400));
        expect(find.text('Shows'), findsOneWidget, reason: 'not opened');

        unawaited(router.push('/a'));
        for (var i = 0; i < 10; i++) {
          await tester.pump(const Duration(milliseconds: 16));
        }
        await tester.pump(const Duration(seconds: 1));
        expect(find.byKey(const ValueKey('content-a')), findsOneWidget);
        expect(find.text('Shows'), findsNothing);
      });

      _testWidgets('scrolled sideways on a phone', (tester) async {
        _useSlowViews();
        await _prefs.set(UserPreferences.navbarPosition, NavbarPosition.top);
        await _prefs.set(UserPreferences.showLibrariesIndividually, true);
        await _prefs.set(UserPreferences.showLiveTvButton, true);
        final router = await _pumpApp(tester, _Layout.phone);
        final content = _contentRect(tester, 'home');
        final row = tester.state<ScrollableState>(
          find
              .descendant(
                of: find.byType(TopToolbar),
                matching: find.byType(Scrollable),
              )
              .first,
        );
        expect(row.position.maxScrollExtent, greaterThan(40));
        row.position.jumpTo(40);
        await tester.pump();

        var rest = await _shoot(tester);
        var worst = await _worstDuring(
          tester,
          rest,
          content,
          () => router.push('/a'),
        );
        expect(worst.navbar, lessThanOrEqualTo(2), reason: 'push');

        final top = tester.state<ScrollableState>(
          find
              .descendant(
                of: find.byType(TopToolbar),
                matching: find.byType(Scrollable),
              )
              .last,
        );
        top.position.jumpTo(10);
        await tester.pump();
        rest = await _shoot(tester);
        worst = await _worstDuring(tester, rest, content, router.pop);
        expect(worst.navbar, lessThanOrEqualTo(2), reason: 'pop');
      });

      // go() takes each page away once the next is in, the page whose
      // scroll the next one took among them.
      _testWidgets('scrolled sideways on a phone, through one go() after '
          'another', (tester) async {
        _useSlowViews();
        await _prefs.set(UserPreferences.navbarPosition, NavbarPosition.top);
        await _prefs.set(UserPreferences.showLibrariesIndividually, true);
        await _prefs.set(UserPreferences.showLiveTvButton, true);
        final router = await _pumpApp(tester, _Layout.phone);
        final content = _contentRect(tester, 'home');
        final row = tester.state<ScrollableState>(
          find
              .descendant(
                of: find.byType(TopToolbar),
                matching: find.byType(Scrollable),
              )
              .first,
        );
        row.position.jumpTo(40);
        await tester.pump();

        for (final to in ['/s', '/', '/s']) {
          final rest = await _shoot(tester);
          final worst = await _worstDuring(
            tester,
            rest,
            content,
            () => router.go(to),
          );
          expect(worst.navbar, lessThanOrEqualTo(2), reason: 'to $to');
        }
      });

      _testWidgets('focused on a TV', (tester) async {
        await _prefs.set(UserPreferences.navbarPosition, NavbarPosition.top);
        final router = await _pumpApp(tester, _Layout.tv);
        final content = _contentRect(tester, 'home');
        NavigationLayout.focusNavbar();
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
        await settleFocus(tester);
        expect(find.text('Search'), findsOneWidget, reason: 'not focused');

        final rest = await _shoot(tester);
        // Focus goes to the page that opens, so the button may close once that
        // is in, though not before.
        final worst = await _worstDuring(
          tester,
          rest,
          content,
          () => router.push('/a'),
          afterwards: 0,
        );
        expect(worst.navbar, lessThanOrEqualTo(2));
      });
    },
  );

  group('the toolbar keeps Back\'s place, so its buttons stand still between '
      'pages with and without it', () {
    for (final (name, layout, size) in [
      ('desktop', _Layout.desktop, const Size(1280, 800)),
      ('portrait desktop', _Layout.desktop, const Size(800, 1280)),
      ('phone', _Layout.phone, const Size(390, 844)),
      ('landscape phone', _Layout.phone, const Size(844, 390)),
    ]) {
      for (final style in TopNavbarStyle.values) {
        for (final clock in [false, true]) {
          _testWidgets('$name ${style.name} with the clock '
              '${clock ? 'on' : 'off'}', (tester) async {
            _useSlowViews();
            await _prefs.set(UserPreferences.navbarPosition, NavbarPosition.top);
            await _prefs.set(UserPreferences.topNavbarStyle, style);
            await _prefs.set(
              UserPreferences.clockBehavior,
              clock ? ClockBehavior.always : ClockBehavior.never,
            );
            _useLayout(tester, layout);
            final router = await _pumpBackPages(tester, size);
            final home = _homeToolbar();
            expect(home.parts, isNotEmpty);
            expect(home.avatar, isNotNull);

            await _expectStillThrough(
              tester,
              home,
              'to Back',
              () => router.push('/back'),
            );
            expect(find.byIcon(Icons.arrow_back), findsOneWidget);
            await _expectStillThrough(
              tester,
              home,
              'to no Back',
              () => router.push('/back/none'),
            );
            expect(find.byIcon(Icons.arrow_back), findsNothing);
            await _expectStillThrough(tester, home, 'back to Back', router.pop);
            await _expectStillThrough(tester, home, 'back to Home', router.pop);
            expect(find.text('home'), findsOneWidget);
          });
        }
      }
    }

    // Classic centers its pill in the room the avatar and the clock leave,
    // so only a pill that fills that room shows a change in it.
    _testWidgets('desktop classic with a pill that fills the bar', (
      tester,
    ) async {
      _useSlowViews();
      await _prefs.set(UserPreferences.navbarPosition, NavbarPosition.top);
      await _prefs.set(UserPreferences.topNavbarStyle, TopNavbarStyle.classic);
      await _prefs.set(UserPreferences.clockBehavior, ClockBehavior.never);
      await _prefs.set(UserPreferences.navbarAlwaysExpanded, true);
      await _prefs.set(UserPreferences.showLibrariesIndividually, true);
      await _prefs.set(UserPreferences.showLiveTvButton, true);
      await _prefs.set(UserPreferences.showGenresButton, true);
      await _prefs.set(UserPreferences.showFavoritesButton, true);
      _useLayout(tester, _Layout.desktop);
      final router = await _pumpBackPages(tester, const Size(1280, 800));
      final pill = tester.state<ScrollableState>(
        find
            .descendant(
              of: find.byType(TopToolbar),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      expect(pill.position.maxScrollExtent, greaterThan(0));
      final home = _homeToolbar();
      await _expectStillThrough(
        tester,
        home,
        'to Back',
        () => router.push('/back'),
      );
      await _expectStillThrough(
        tester,
        home,
        'to no Back',
        () => router.push('/back/none'),
      );
      await _expectStillThrough(tester, home, 'back to Back', router.pop);
      await _expectStillThrough(tester, home, 'back to Home', router.pop);
    });
  });

  // Only a library page that keeps the navbar moves its own Back into it.
  _testWidgets('Back in the toolbar of any other page takes no focus, as on '
      'main', (tester) async {
    _useSlowViews();
    await _prefs.set(UserPreferences.navbarPosition, NavbarPosition.top);
    _useLayout(tester, _Layout.desktop);
    final router = await _pumpBackPages(tester, const Size(1280, 800));
    unawaited(router.push('/back'));
    await tester.pump(const Duration(seconds: 1));
    await settleFocus(tester);
    expect(find.byIcon(Icons.arrow_back), findsOneWidget);
    expect(NavigationLayout.focusNavbar(), isTrue);
    await settleFocus(tester);
    final seen = <String?>{};
    for (var i = 0; i < 4; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await settleFocus(tester);
      seen.add(FocusManager.instance.primaryFocus?.debugLabel);
    }
    expect(seen, isNot(contains('TopToolbarBack')));
  });

  group('Back in the toolbar leaves its buttons in place in the app\'s own '
      'routes', () {
    setUp(() async {
      _registerAppRoutes();
      GetIt.instance
        ..registerSingleton<SearchRepository>(
          SearchRepository(GetIt.instance<MediaServerClient>()),
        )
        ..registerSingleton<RecentSearchesStore>(
          RecentSearchesStore(GetIt.instance<PreferenceStore>()),
        );
      await _prefs.set(UserPreferences.navbarPosition, NavbarPosition.top);
      await _prefs.set(UserPreferences.keepNavbarInLibraries, true);
      await _prefs.set(UserPreferences.showLibrariesIndividually, true);
      await _prefs.set(UserPreferences.showGenresButton, true);
      await _prefs.set(UserPreferences.showFavoritesButton, true);
      await _prefs.set(UserPreferences.clockBehavior, ClockBehavior.always);
    });

    for (final layout in [_Layout.desktop, _Layout.phone]) {
      for (final style in TopNavbarStyle.values) {
        _testWidgets('${layout.name} ${style.name}', (tester) async {
          // The pages' cards and headers overflow a little under the test
          // font, which has nothing to do with the navbar. The toolbar's
          // own would still fail.
          final original = FlutterError.onError;
          FlutterError.onError = (details) {
            final text = details.toString();
            if (text.contains('overflowed by') &&
                !text.contains('top_toolbar.dart')) {
              return;
            }
            original?.call(details);
          };
          addTearDown(() => FlutterError.onError = original);
          await _prefs.set(UserPreferences.topNavbarStyle, style);
          final router = await _pumpAppRoutes(tester, layout: layout);
          final home = _homeToolbar();
          expect(home.avatar, isNotNull);
          for (final (route, page) in [
            (Destinations.search, SearchScreen),
            ('/library/lib-1', LibraryBrowseScreen),
            (Destinations.allGenres, AllGenresScreen),
            (Destinations.allFavorites, FavoritesScreen),
          ]) {
            await _expectStillThrough(
              tester,
              home,
              'to $route',
              () => router.push(route),
            );
            expect(find.byType(page), findsOneWidget, reason: route);
            // The one Back, in the toolbar.
            expect(
              find.byIcon(Icons.arrow_back),
              findsOneWidget,
              reason: route,
            );
            expect(
              find.descendant(
                of: find.byType(TopToolbar),
                matching: find.byIcon(Icons.arrow_back),
              ),
              findsOneWidget,
              reason: route,
            );
            await _expectStillThrough(tester, home, 'from $route', router.pop);
            expect(find.byType(page), findsNothing, reason: route);
          }
        });
      }
    }
  });

  group('go() between the app\'s own pages, which sit side by side, as the '
      'web moves', () {
    setUp(() async {
      _registerAppRoutes();
      GetIt.instance
        ..registerSingleton<SearchRepository>(
          SearchRepository(GetIt.instance<MediaServerClient>()),
        )
        ..registerSingleton<RecentSearchesStore>(
          RecentSearchesStore(GetIt.instance<PreferenceStore>()),
        );
      await _prefs.set(UserPreferences.keepNavbarInLibraries, true);
      await _prefs.set(UserPreferences.showLibrariesIndividually, true);
      await _prefs.set(UserPreferences.showFavoritesButton, true);
    });

    for (final (layout, position) in [
      (_Layout.desktop, NavbarPosition.top),
      (_Layout.desktop, NavbarPosition.left),
      (_Layout.phone, NavbarPosition.top),
    ]) {
      _testWidgets('${layout.name} ${position.name}', (tester) async {
        // The pages' cards and headers overflow a little under the test
        // font, which has nothing to do with the navbar.
        final original = FlutterError.onError;
        FlutterError.onError = (details) {
          final text = details.toString();
          if (text.contains('overflowed by') &&
              !text.contains('top_toolbar.dart') &&
              !text.contains('left_sidebar.dart')) {
            return;
          }
          original?.call(details);
        };
        addTearDown(() => FlutterError.onError = original);
        await _prefs.set(UserPreferences.navbarPosition, position);
        final router = await _pumpAppRoutes(tester, layout: layout);
        for (final (to, page) in [
          (Destinations.search, SearchScreen),
          (Destinations.home, null),
          (Destinations.library('lib-1', serverId: 'server'), null),
          // The same page of the router, which only swaps what it shows.
          (Destinations.library('lib-2', serverId: 'server'), null),
          (Destinations.home, null),
          (Destinations.allFavorites, FavoritesScreen),
          (Destinations.home, null),
        ]) {
          router.go(to);
          var both = false;
          for (var i = 0; i < 25; i++) {
            await tester.pump(const Duration(milliseconds: 16));
            final layouts = find.byType(NavigationLayout).evaluate();
            both |= layouts.length > 1;
            for (final element in layouts) {
              ScaleTransition? scale;
              element.visitAncestorElements((ancestor) {
                final widget = ancestor.widget;
                if (widget is ScaleTransition) scale = widget;
                return scale == null;
              });
              expect(scale?.scale.value ?? 1, 1, reason: 'to $to, frame $i');
            }
          }
          await tester.pump(const Duration(seconds: 1));
          await settleFocus(tester);
          if (page != null) expect(find.byType(page), findsOneWidget);
          // The page left stays on screen under the new one while that
          // fades in.
          if (!to.contains('lib-2')) expect(both, isTrue, reason: 'to $to');
        }
      });
    }
  });

  group('a click in the app\'s own routes with the option on', () {
    setUp(() async {
      _registerAppRoutes();
      await _prefs.set(UserPreferences.navbarPosition, NavbarPosition.top);
      await _prefs.set(UserPreferences.keepNavbarInLibraries, true);
      await _prefs.set(UserPreferences.showLibrariesIndividually, true);
      await _prefs.set(UserPreferences.showGenresButton, true);
      await _prefs.set(UserPreferences.showFavoritesButton, true);
    });

    for (final (name, button, page) in [
      ('a library', ObjectKey(_movies) as Key, LibraryBrowseScreen),
      ('Genres', const ValueKey('toolbar_genres') as Key, AllGenresScreen),
      (
        'Favorites',
        const ValueKey('toolbar_favorites') as Key,
        FavoritesScreen,
      ),
    ]) {
      _testWidgets('from Home to $name leaves the label and the buttons '
          'beside it in place', (tester) async {
        // Favorites' cards overflow by a pixel at this size, which has
        // nothing to do with the navbar.
        final original = FlutterError.onError;
        FlutterError.onError = (details) {
          final text = details.toString();
          if (page == FavoritesScreen &&
              text.contains('overflowed by 1.3 pixels on the bottom') &&
              text.contains('media_card.dart')) {
            return;
          }
          original?.call(details);
        };
        addTearDown(() => FlutterError.onError = original);
        await _pumpAppRoutes(tester);
        final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
        await mouse.addPointer(location: Offset.zero);
        addTearDown(mouse.removePointer);
        final target = tester.getCenter(find.byKey(button));
        await mouse.moveTo(target);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        final row = tester.getRect(
          find
              .descendant(
                of: find.byType(TopToolbar),
                matching: find.byType(SingleChildScrollView),
              )
              .first,
        );
        final rest = await _shoot(tester);

        await mouse.down(target);
        await mouse.up();
        var worst = 0;
        for (var i = 0; i < 300 ~/ 16 + 4; i++) {
          await tester.pump(const Duration(milliseconds: 16));
          worst = max(worst, (await _shoot(tester)).diffIn(rest, row));
        }
        await tester.pump(const Duration(seconds: 1));
        expect(find.byType(page), findsOneWidget);
        expect(worst, lessThanOrEqualTo(2));
      });
    }

    _testWidgets('a library picked from the open desktop rail leaves the '
        'rail open on both pages', (tester) async {
      await _prefs.set(UserPreferences.navbarPosition, NavbarPosition.left);
      await _pumpAppRoutes(tester);
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);
      final target = tester.getCenter(find.byKey(ObjectKey(_movies)));
      await mouse.moveTo(target);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      double railWidth(Element sidebar) => tester
          .getSize(
            find
                .descendant(
                  of: find.byWidget(sidebar.widget),
                  matching: find.byType(AnimatedContainer),
                )
                .first,
          )
          .width;
      final open = railWidth(find.byType(LeftSidebar).evaluate().single);
      expect(find.text('Home'), findsOneWidget, reason: 'rail not open');

      await mouse.down(target);
      await mouse.up();
      for (var i = 0; i < 300 ~/ 16 + 4; i++) {
        await tester.pump(const Duration(milliseconds: 16));
        final rails = find.byType(LeftSidebar).evaluate().toList();
        for (final rail in rails) {
          expect(railWidth(rail), open, reason: 'frame $i');
        }
        expect(find.text('Home'), findsNWidgets(rails.length));
      }
      await tester.pump(const Duration(seconds: 1));
      expect(find.byType(LibraryBrowseScreen), findsOneWidget);
    });

    _testWidgets('the Libraries group in the desktop rail stands as on the '
        'page in front, there and back', (
      tester,
    ) async {
      await _prefs.set(UserPreferences.navbarPosition, NavbarPosition.left);
      await _prefs.set(UserPreferences.showLibrariesIndividually, false);
      final router = await _pumpAppRoutes(tester);
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);
      final group = tester.getCenter(
        find.byKey(const ValueKey('sidebar-libraries')),
      );
      await mouse.moveTo(group);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      await mouse.down(group);
      await mouse.up();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      const item = ObjectKey('lib-1');
      expect(find.byKey(item), findsOneWidget, reason: 'group not open');
      final target = tester.getCenter(find.byKey(item));
      await mouse.moveTo(target);
      await tester.pump();

      // The group stands as on the page in front, on both rails.
      Future<void> expectGroupThrough(String what, {required bool open}) async {
        for (var i = 0; i < 300 ~/ 16 + 4; i++) {
          await tester.pump(const Duration(milliseconds: 16));
          final rails = find.byType(LeftSidebar).evaluate().length;
          expect(
            find.byKey(item),
            findsNWidgets(open ? rails : 0),
            reason: '$what $i',
          );
          final heights = find
              .byWidgetPredicate(
                (w) =>
                    w is AnimatedSize &&
                    '${w.key}'.contains('sidebar-libraries-children'),
              )
              .evaluate()
              .map((e) => (e.renderObject! as RenderBox).size.height)
              .toSet();
          expect(heights, hasLength(1), reason: '$what $i');
        }
        await tester.pump(const Duration(seconds: 1));
        expect(
          find.byKey(item),
          open ? findsOneWidget : findsNothing,
          reason: '$what, after',
        );
      }

      await mouse.down(target);
      await mouse.up();
      await expectGroupThrough('to the library', open: true);
      expect(find.byType(LibraryBrowseScreen), findsOneWidget);

      // Closed on the library page, it closes on Home as that comes back.
      await mouse.moveTo(group);
      await tester.pump();
      await mouse.down(group);
      await mouse.up();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.byKey(item), findsNothing, reason: 'group not closed');
      router.pop();
      await expectGroupThrough('back', open: false);
      expect(find.byType(LibraryBrowseScreen), findsNothing);
    });

    _testWidgets('a library picked in the toolbar row a TV opens leaves the '
        'row open on both pages', (tester) async {
      await _prefs.set(UserPreferences.showLibrariesIndividually, false);
      await _pumpAppRoutes(tester, layout: _Layout.tv);
      await tester.tap(find.byKey(const ValueKey('toolbar_libraries_trigger')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      const item = ValueKey('toolbar_library_lib-1');
      expect(find.byKey(item), findsOneWidget, reason: 'row not open');
      final row = tester.getRect(
        find
            .descendant(
              of: find.byType(TopToolbar),
              matching: find.byType(SingleChildScrollView),
            )
            .first,
      );
      final rest = await _shoot(tester);

      await tester.tap(find.byKey(item));
      var worst = 0;
      for (var i = 0; i < 300 ~/ 16; i++) {
        await tester.pump(const Duration(milliseconds: 16));
        expect(
          find.byKey(item),
          findsNWidgets(find.byType(TopToolbar).evaluate().length),
          reason: 'frame $i',
        );
        worst = max(worst, (await _shoot(tester)).diffIn(rest, row));
      }
      await tester.pump(const Duration(seconds: 1));
      expect(find.byType(LibraryBrowseScreen), findsOneWidget);
      expect(worst, lessThanOrEqualTo(2));
    });

    _testWidgets('a library with the option off scales in as on main', (
      tester,
    ) async {
      await _prefs.set(UserPreferences.keepNavbarInLibraries, false);
      final router = await _pumpAppRoutes(tester);
      unawaited(router.push('/library/lib-1'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      final scale = tester
          .widget<ScaleTransition>(
            find
                .ancestor(
                  of: find.byType(LibraryBrowseScreen),
                  matching: find.byType(ScaleTransition),
                )
                .first,
          )
          .scale
          .value;
      expect(scale, lessThan(0.99));
      expect(
        find.descendant(
          of: find.byType(LibraryBrowseScreen),
          matching: find.byType(NavigationLayout),
        ),
        findsNothing,
      );
      await tester.pumpAndSettle();
    });
  });

  group('the desktop rail opened by the pointer', () {
    // A spot on the rail below its items.
    Offset onRail(WidgetTester tester) =>
        Offset(30, tester.getRect(find.byType(LeftSidebar).first).bottom - 20);

    _testWidgets('stays open into the next page and back', (tester) async {
      await _prefs.set(UserPreferences.navbarPosition, NavbarPosition.left);
      final router = await _pumpApp(tester, _Layout.desktop);
      final content = _contentRect(tester, 'home');
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);
      await mouse.moveTo(onRail(tester));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text('Home'), findsOneWidget, reason: 'not opened');

      var rest = await _shoot(tester);
      var worst = await _worstDuring(
        tester,
        rest,
        content,
        () => router.push('/a'),
      );
      expect(worst.navbar, lessThanOrEqualTo(2), reason: 'push');
      expect(find.text('Home'), findsOneWidget, reason: 'folded after');

      rest = await _shoot(tester);
      worst = await _worstDuring(tester, rest, content, router.pop);
      expect(worst.navbar, lessThanOrEqualTo(2), reason: 'pop');
      expect(find.text('Home'), findsOneWidget, reason: 'folded after pop');
    });

    _testWidgets('folds once the next page is in without the pointer', (
      tester,
    ) async {
      await _prefs.set(UserPreferences.navbarPosition, NavbarPosition.left);
      final router = await _pumpApp(tester, _Layout.desktop);
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);
      await mouse.moveTo(onRail(tester));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      unawaited(router.push('/a'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 16));
      expect(find.text('Home'), findsNWidgets(2), reason: 'new rail folded');
      await mouse.moveTo(const Offset(640, 700));
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('Home'), findsNothing);
    });

    // go() takes each page away once the next is in, the page whose rail the
    // next one took among them.
    _testWidgets('stays open through one go() after another', (tester) async {
      await _prefs.set(UserPreferences.navbarPosition, NavbarPosition.left);
      final router = await _pumpApp(tester, _Layout.desktop);
      final content = _contentRect(tester, 'home');
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);
      await mouse.moveTo(onRail(tester));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text('Home'), findsOneWidget, reason: 'not opened');

      for (final to in ['/s', '/', '/s']) {
        final rest = await _shoot(tester);
        final worst = await _worstDuring(
          tester,
          rest,
          content,
          () => router.go(to),
        );
        expect(worst.navbar, lessThanOrEqualTo(2), reason: 'to $to');
        expect(find.text('Home'), findsOneWidget, reason: 'folded at $to');
      }
    });

    // The open rail on Home, in a window short enough that it scrolls.
    Future<({GoRouter router, TestGesture mouse})> pumpScrollingRail(
      WidgetTester tester,
    ) async {
      await _prefs.set(UserPreferences.navbarPosition, NavbarPosition.left);
      await _prefs.set(UserPreferences.showLibrariesIndividually, false);
      _useSlowViews();
      final router = await _pumpApp(tester, _Layout.desktop);
      tester.view.physicalSize = const Size(1280, 360);
      await tester.pump();
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);
      await mouse.moveTo(onRail(tester));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text('Home'), findsOneWidget, reason: 'not opened');
      return (router: router, mouse: mouse);
    }

    List<ScrollPosition> rails(WidgetTester tester) => [
      for (final rail in find.byType(LeftSidebar).evaluate())
        tester
            .state<ScrollableState>(
              find
                  .descendant(
                    of: find.byElementPredicate((e) => e == rail),
                    matching: find.byType(Scrollable),
                  )
                  .first,
            )
            .position,
    ];

    // Every rail on screen open and at [offset] on each frame of the move,
    // stepped frame by frame so the rail in front is hovered.
    Future<void> expectRailsAt(
      WidgetTester tester,
      double offset,
      String what,
    ) async {
      for (var i = 0; i < 300 ~/ 16 + 4; i++) {
        await tester.pump(const Duration(milliseconds: 16));
        final all = rails(tester);
        expect(all.map((p) => p.pixels).toSet(), {offset}, reason: '$what $i');
        expect(
          find.text('Home'),
          findsNWidgets(all.length),
          reason: '$what $i, folded',
        );
      }
      await tester.pump(const Duration(seconds: 1));
      expect(rails(tester).single.pixels, offset, reason: '$what, after');
      expect(find.text('Home'), findsOneWidget, reason: '$what, folded');
    }

    const group = ValueKey('sidebar-libraries');

    Future<void> setGroup(
      WidgetTester tester,
      TestGesture mouse, {
      required bool open,
    }) async {
      final item = find.byKey(const ObjectKey('movies'));
      if (item.evaluate().isNotEmpty == open) return;
      await tester.ensureVisible(find.byKey(group));
      await tester.pump();
      await mouse.moveTo(tester.getCenter(find.byKey(group)));
      await tester.pump();
      await mouse.down(tester.getCenter(find.byKey(group)));
      await mouse.up();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(item, open ? findsOneWidget : findsNothing);
    }

    _testWidgets('keeps where it was scrolled into the next page and back', (
      tester,
    ) async {
      final (:router, :mouse) = await pumpScrollingRail(tester);
      await setGroup(tester, mouse, open: true);
      final content = _contentRect(tester, 'home');
      final home = rails(tester).single;
      expect(home.maxScrollExtent, greaterThan(40), reason: "doesn't scroll");
      home.jumpTo(home.maxScrollExtent);
      // Off the rows, and with the scrollbar faded.
      await mouse.moveTo(onRail(tester));
      await tester.pump();
      await tester.pump(const Duration(seconds: 2));
      final far = home.pixels;

      final rest = await _shoot(tester);
      final worst = await _worstDuring(
        tester,
        rest,
        content,
        () => router.push('/a'),
      );
      expect(worst.navbar, lessThanOrEqualTo(2), reason: 'push');
      expect(rails(tester).single.pixels, far, reason: 'after push');

      final mid = (far / 2).roundToDouble();
      rails(tester).single.jumpTo(mid);
      await tester.pump();
      router.pop();
      await expectRailsAt(tester, mid, 'pop');
    });

    _testWidgets('folded, keeps where it was scrolled into the next page and '
        'back', (tester) async {
      final (:router, :mouse) = await pumpScrollingRail(tester);
      // Short enough that the icons alone scroll too.
      tester.view.physicalSize = const Size(1280, 240);
      await mouse.moveTo(const Offset(900, 120));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('Home'), findsNothing, reason: 'still open');
      final home = rails(tester).single;
      expect(home.maxScrollExtent, greaterThan(40), reason: "doesn't scroll");

      Future<void> expectFoldedAt(double offset, String what) async {
        for (var i = 0; i < 300 ~/ 16 + 4; i++) {
          await tester.pump(const Duration(milliseconds: 16));
          expect(
            rails(tester).map((rail) => rail.pixels).toSet(),
            {offset},
            reason: '$what $i',
          );
        }
        await tester.pump(const Duration(seconds: 1));
        expect(rails(tester).single.pixels, offset, reason: '$what, after');
        expect(find.text('Home'), findsNothing, reason: '$what, opened');
      }

      home.jumpTo(home.maxScrollExtent);
      await tester.pump();
      final far = home.pixels;
      unawaited(router.push('/a'));
      await expectFoldedAt(far, 'push');

      final mid = (far / 2).roundToDouble();
      rails(tester).single.jumpTo(mid);
      await tester.pump();
      router.pop();
      await expectFoldedAt(mid, 'pop');
    });

    _testWidgets('keeps its place in range on the way back to a page with '
        'less to scroll', (tester) async {
      final (:router, :mouse) = await pumpScrollingRail(tester);
      await setGroup(tester, mouse, open: true);
      unawaited(router.push('/a'));
      await expectRailsAt(tester, rails(tester).single.pixels, 'push');
      final front = rails(tester).single;
      front.jumpTo(front.maxScrollExtent);
      await tester.pump();
      await setGroup(tester, mouse, open: false);
      final closed = rails(tester).single.pixels;
      router.pop();
      await expectRailsAt(tester, closed, 'pop');
      final back = rails(tester).single;
      expect(back.pixels, lessThanOrEqualTo(back.maxScrollExtent));
    });

    _testWidgets('keeps its place on the way back to a page with more to '
        'scroll', (tester) async {
      final (:router, :mouse) = await pumpScrollingRail(tester);
      await setGroup(tester, mouse, open: false);
      final closed = rails(tester).single.pixels;
      unawaited(router.push('/a'));
      await expectRailsAt(tester, closed, 'push');
      await setGroup(tester, mouse, open: true);
      final front = rails(tester).single;
      front.jumpTo(front.maxScrollExtent);
      await tester.pump();
      final open = front.pixels;
      expect(open, greaterThan(closed), reason: 'nothing more to scroll');
      router.pop();
      await expectRailsAt(tester, open, 'pop');
    });

    _testWidgets('gives the next page where it is after it folds and opens '
        'again', (tester) async {
      final (:router, :mouse) = await pumpScrollingRail(tester);
      await setGroup(tester, mouse, open: true);
      final home = rails(tester).single;
      home.jumpTo(home.maxScrollExtent);
      await tester.pump();
      final far = home.pixels;
      await mouse.moveTo(const Offset(640, 300));
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('Home'), findsNothing, reason: 'not folded');
      await mouse.moveTo(onRail(tester));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text('Home'), findsOneWidget, reason: 'not opened again');
      final now = rails(tester).single.pixels;
      expect(now, lessThan(far), reason: 'folding left it in place');
      unawaited(router.push('/a'));
      await expectRailsAt(tester, now, 'push');
    });

    // The page that comes back may not build again once it's in, after the
    // page it took its rail from is gone.
    _testWidgets('opens the next page as it stands after Back', (tester) async {
      final (:router, :mouse) = await pumpScrollingRail(tester);
      await setGroup(tester, mouse, open: true);
      final home = rails(tester).single;
      home.jumpTo(home.maxScrollExtent);
      await tester.pump();
      final far = home.pixels;
      unawaited(router.push('/a'));
      await expectRailsAt(tester, far, 'push');
      router.pop();
      await expectRailsAt(tester, far, 'pop');
      unawaited(router.push('/a'));
      await expectRailsAt(tester, far, 'push again');
    });

    // go() takes away the page the next rail took its place from.
    _testWidgets('keeps its place through one go() after another', (
      tester,
    ) async {
      final (:router, :mouse) = await pumpScrollingRail(tester);
      await setGroup(tester, mouse, open: true);
      final home = rails(tester).single;
      home.jumpTo(home.maxScrollExtent);
      await tester.pump();
      final far = home.pixels;
      for (final to in ['/s', '/', '/s']) {
        router.go(to);
        await expectRailsAt(tester, far, 'to $to');
      }
    });

    _testWidgets('shows its labels on the next page opened before they '
        'showed', (tester) async {
      await _prefs.set(UserPreferences.navbarPosition, NavbarPosition.left);
      final router = await _pumpApp(tester, _Layout.desktop);
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);
      await mouse.moveTo(onRail(tester));
      // The rail opens on this frame, and its labels follow 100ms later.
      await tester.pump();
      expect(find.text('Home'), findsNothing, reason: 'labels already in');

      unawaited(router.push('/a'));
      for (var i = 0; i < 30; i++) {
        await tester.pump(const Duration(milliseconds: 16));
      }
      await tester.pump(const Duration(seconds: 1));
      expect(find.byKey(const ValueKey('content-a')), findsOneWidget);
      expect(find.text('Home'), findsOneWidget);
    });
  });

  _testWidgets('a TV toolbar scrolled away holds still while a page covers '
      'it', (tester) async {
    useTvView(tester);
    await _prefs.set(UserPreferences.navbarPosition, NavbarPosition.top);
    final router = GoRouter(
      initialLocation: '/',
      observers: [routeLifecycleObserver],
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => Scaffold(
            body: NavigationLayout(
              child: ListView(
                children: [
                  for (var i = 0; i < 40; i++)
                    SizedBox(height: 80, child: Text('row $i')),
                ],
              ),
            ),
          ),
          routes: [
            GoRoute(
              path: 'a',
              builder: (_, _) => const _Page('a', Colors.blue),
            ),
          ],
        ),
      ],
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
    await tester.pump(const Duration(seconds: 1));
    await tester.drag(find.text('row 3'), const Offset(0, -400));
    await tester.pump(const Duration(seconds: 1));
    final away = tester.getRect(find.byType(TopToolbar)).top;
    expect(away, lessThan(-20), reason: 'toolbar not scrolled away');

    unawaited(router.push('/a'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    // The page on top taking focus into its toolbar brings toolbars in.
    TopToolbar.isFocusedNotifier.value = true;
    addTearDown(() => TopToolbar.isFocusedNotifier.value = false);
    await tester.pump(const Duration(milliseconds: 16));
    expect(tester.getRect(find.byType(TopToolbar).first).top, away);
    await tester.pumpAndSettle();
  });

  group('glass with a mini player under the navigator', () {
    for (final (layout, position) in [
      (_Layout.desktop, NavbarPosition.top),
      (_Layout.desktop, NavbarPosition.left),
      (_Layout.tv, NavbarPosition.top),
      (_Layout.phone, NavbarPosition.top),
    ]) {
      _testWidgets('${layout.name} ${position.name}', (tester) async {
        await _prefs.set(UserPreferences.navbarPosition, position);
        final router = await _pumpApp(
          tester,
          layout,
          glass: true,
          miniPlayer: 60,
        );
        final content = _contentRect(tester, 'home');
        var rest = await _shoot(tester);
        var worst = await _worstDuring(
          tester,
          rest,
          content,
          () => router.push('/a'),
        );
        expect(worst.navbar, lessThanOrEqualTo(2), reason: 'push');
        rest = await _shoot(tester);
        worst = await _worstDuring(tester, rest, content, router.pop);
        expect(worst.navbar, lessThanOrEqualTo(2), reason: 'pop');
      });
    }
  });

  _testWidgets('the Apple style still slides pages with a navbar', (
    tester,
  ) async {
    _useLayout(tester, _Layout.phone);
    AppUiIdiomResolver.setOverride(InterfaceStyle.apple);
    addTearDown(() => AppUiIdiomResolver.setOverride(InterfaceStyle.automatic));
    final router = GoRouter(
      initialLocation: '/',
      observers: [routeLifecycleObserver],
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => const _Page('home', Colors.red),
          routes: [
            GoRoute(
              path: 'a',
              builder: (_, _) => const _Page('a', Colors.blue),
            ),
          ],
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        theme: AppTheme.buildTheme(ThemeRegistry.active),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    );
    await tester.pump(const Duration(seconds: 1));
    unawaited(router.push('/a'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(
      find.ancestor(
        of: find.byKey(const ValueKey('content-a')),
        matching: find.byType(CupertinoPageTransition),
      ),
      findsOneWidget,
    );
    await tester.pumpAndSettle();
    router.pop();
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('content-a')), findsNothing);
    expect(find.byKey(const ValueKey('content-home')), findsOneWidget);
  });

  group('pages join in by having a navbar', () {
    // Medium scales from 0.94 on an ease out cubic.
    final medium = 0.94 + 0.06 * Curves.easeOutCubic.transform(100 / 300);

    Future<void> pumpTo(
      WidgetTester tester,
      FutureOr<void> Function() navigate,
    ) async {
      unawaited(Future.sync(navigate));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
    }

    _testWidgets('a page without NavigationLayout scales as on main', (
      tester,
    ) async {
      final router = await _pumpApp(tester, _Layout.desktop);
      await pumpTo(tester, () => router.push('/plain'));
      expect(_scaleOf(tester, 'plain'), closeTo(medium, 0.01));
      await tester.pumpAndSettle();

      // A page with a navbar over one without scales too, there being no
      // navbar to keep.
      await pumpTo(tester, () => router.push('/plain/over'));
      expect(_scaleOf(tester, 'over'), closeTo(medium, 0.01));
      await tester.pumpAndSettle();

      await pumpTo(tester, router.pop);
      expect(_scaleOf(tester, 'over'), lessThan(0.99));
      await tester.pumpAndSettle();

      await pumpTo(tester, router.pop);
      expect(_scaleOf(tester, 'plain'), lessThan(0.99));
      await tester.pumpAndSettle();
    });

    _testWidgets('a page with it scales after go() from one without it '
        'beside it, over a page with it', (tester) async {
      final router = await _pumpApp(tester, _Layout.desktop);
      router.go('/plain');
      await tester.pumpAndSettle();
      await pumpTo(tester, () => router.go('/x'));
      expect(_scaleOf(tester, 'x'), closeTo(medium, 0.01));
      await tester.pumpAndSettle();
    });

    _testWidgets('a page with only a Scaffold and NavigationLayout keeps the '
        'navbar without being listed anywhere', (tester) async {
      final router = await _pumpApp(tester, _Layout.desktop);
      await pumpTo(tester, () => router.push('/a'));
      expect(_scaleOf(tester, 'a'), 1);
      await tester.pumpAndSettle();
      await pumpTo(tester, router.pop);
      expect(_scaleOf(tester, 'a'), 1);
      await tester.pumpAndSettle();
    });

    _testWidgets('the pages are not built again', (tester) async {
      final router = await _pumpApp(tester, _Layout.desktop, glass: true);
      final element = tester.element(
        find.byKey(const ValueKey('content-home')),
      );
      _builds.clear();
      unawaited(router.push('/a'));
      for (var i = 0; i < 25; i++) {
        await tester.pump(const Duration(milliseconds: 16));
      }
      router.pop();
      for (var i = 0; i < 25; i++) {
        await tester.pump(const Duration(milliseconds: 16));
      }
      expect(_builds['home'], isNull, reason: 'home built again');
      expect(_builds['a'], 1, reason: 'a built more than once');
      expect(
        tester.element(find.byKey(const ValueKey('content-home'))),
        same(element),
      );
    });
  });
}
