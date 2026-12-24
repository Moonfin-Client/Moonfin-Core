import 'dart:async';
import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin/auth/models/user.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/data/models/aggregated_library.dart';
import 'package:moonfin/data/repositories/user_views_repository.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart' hide AppTheme;
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/navigation/route_lifecycle_observer.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin/ui/widgets/bottom_nav/bottom_nav_tab.dart';
import 'package:moonfin/ui/widgets/navigation_layout.dart';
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
/// that takes its time would.
class _SlowViews extends ChangeNotifier implements UserViewsRepository {
  int calls = 0;

  @override
  Future<List<AggregatedLibrary>> getUserViews() =>
      calls++ == 0 ? Future.value(_libraries) : Completer<Never>().future;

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

void _useSlowViews() {
  GetIt.instance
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

/// Pages with a navbar: home, a over it, b and c above that, and x. plain has
/// no navbar, and over, which has one, goes on top of it.
Future<GoRouter> _pumpApp(
  WidgetTester tester,
  _Layout layout, {
  bool glass = false,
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
          // As app.dart lays it out: the glass backdrop under the navigator,
          // and on a TV the canvas scaled inside the text scale, so routes
          // see the canvas size.
          final Widget app = Stack(
            fit: StackFit.expand,
            children: [
              Positioned.fill(
                child: glass
                    ? const GlassBackdrop(animated: false)
                    : const SizedBox.shrink(),
              ),
              child!,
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
  FutureOr<void> Function() navigate,
) async {
  unawaited(Future.sync(navigate));
  final speed = _prefs.get(UserPreferences.pageTransitionSpeed);
  // Off still takes Flutter's default to close a page, as it does on main.
  final duration = speed == PageTransitionSpeed.off
      ? const Duration(milliseconds: 450)
      : speed.duration;
  var navbar = 0;
  var inside = 0;
  for (var i = 0; i < duration.inMilliseconds ~/ 16 + 4; i++) {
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

    testWidgets('push and pop', (tester) async {
      await pumpPlain(tester);
      final home = routeOf(tester, 'home');
      expect(await belowDuring(tester, 'a', () => router.push('/a')), home);
      expect(await belowDuring(tester, 'a', router.pop), home);
    });

    testWidgets('go forward over several pages', (tester) async {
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

    testWidgets('go home from several pages up', (tester) async {
      await pumpPlain(tester);
      router.go('/a/b/c');
      await tester.pumpAndSettle();
      final home = coveredRouteOf(tester, 'home');
      expect(await belowDuring(tester, 'c', () => router.go('/')), home);
    });

    testWidgets('pushReplacement', (tester) async {
      await pumpPlain(tester);
      unawaited(router.push('/a'));
      await tester.pumpAndSettle();
      final home = coveredRouteOf(tester, 'home');
      expect(
        await belowDuring(tester, 'x', () => router.pushReplacement('/x')),
        home,
      );
      expect(await belowDuring(tester, 'x', router.pop), home);
    });

    testWidgets('a Navigator replace', (tester) async {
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

    testWidgets('a dialog in between is passed over', (tester) async {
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
            testWidgets(name, (tester) async {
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
      testWidgets('${layout.name} ${position.name}', (tester) async {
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
      testWidgets('none of them after a $change switch', (tester) async {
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

    testWidgets('a page without NavigationLayout scales as on main', (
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

    testWidgets('a page with only a Scaffold and NavigationLayout keeps the '
        'navbar without being listed anywhere', (tester) async {
      final router = await _pumpApp(tester, _Layout.desktop);
      await pumpTo(tester, () => router.push('/a'));
      expect(_scaleOf(tester, 'a'), 1);
      await tester.pumpAndSettle();
      await pumpTo(tester, router.pop);
      expect(_scaleOf(tester, 'a'), 1);
      await tester.pumpAndSettle();
    });

    testWidgets('the pages are not built again', (tester) async {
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
