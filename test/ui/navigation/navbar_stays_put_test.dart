import 'dart:async';
import 'dart:math';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/preference_constants.dart' hide AppTheme;
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/navigation/route_lifecycle_observer.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin/ui/widgets/navigation_layout.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin/util/tv_ui_scale.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../support/focus_crawler.dart';
import '../widgets/bottom_nav/bottom_nav_fakes.dart';

late UserPreferences _prefs;

final _shotKey = GlobalKey();

class _Page extends StatelessWidget {
  const _Page(this.label, this.color);

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: NavigationLayout(
      activeRoute: '/$label',
      child: Center(
        child: Focus(
          autofocus: true,
          child: Container(
            key: ValueKey('content-$label'),
            width: 120,
            height: 80,
            color: color,
            child: Text(label),
          ),
        ),
      ),
    ),
  );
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

Future<GoRouter> _pumpApp(
  WidgetTester tester,
  _Layout layout, {
  ThemeData? theme,
  Widget? backdrop,
  double strip = 0,
}) async {
  _useLayout(tester, layout);
  final router = GoRouter(
    initialLocation: '/a',
    observers: [routeLifecycleObserver],
    routes: [
      GoRoute(
        path: '/a',
        builder: (_, _) => const _Page('a', Colors.red),
        routes: [
          GoRoute(path: 'b', builder: (_, _) => const _Page('b', Colors.blue)),
        ],
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    RepaintBoundary(
      key: _shotKey,
      child: MaterialApp.router(
        theme: theme ?? AppTheme.buildTheme(ThemeRegistry.active),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) {
          // As app.dart lays it out: the backdrop fills the window and the
          // mini players take a strip below the navigator.
          final Widget app = Stack(
            fit: StackFit.expand,
            children: [
              Positioned.fill(child: backdrop ?? const SizedBox.shrink()),
              Column(
                children: [
                  Expanded(child: child!),
                  SizedBox(height: strip),
                ],
              ),
            ],
          );
          // app.dart scales the canvas inside the text scale, so routes see
          // the canvas size.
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

/// Everything but the page's own content box.
Rect _contentRect(WidgetTester tester, String label) =>
    tester.getRect(find.byKey(ValueKey('content-$label'))).inflate(1);

int _worstOutside(_Frame a, _Frame b, List<Rect> exclude) {
  final boxes = [
    for (final r in exclude)
      (r.left.floor(), r.top.floor(), r.right.ceil(), r.bottom.ceil()),
  ];
  var worst = 0;
  final pa = a.rgba, pb = b.rgba;
  for (var y = 0; y < a.height; y++) {
    var x = 0;
    while (x < a.width) {
      var skipTo = -1;
      for (final (l, t, r, bt) in boxes) {
        if (y >= t && y < bt && x >= l && x < r) skipTo = r;
      }
      if (skipTo >= 0) {
        x = skipTo;
        continue;
      }
      final i = (y * a.width + x) * 4;
      for (var c = 0; c < 4; c++) {
        final d = (pa[i + c] - pb[i + c]).abs();
        if (d > worst) worst = d;
      }
      x++;
    }
  }
  return worst;
}

/// Steps through a transition 16ms at a time. Returns the worst difference
/// to [rest] outside [content], and the worst inside it.
Future<({int navbar, int content})> _worstDuring(
  WidgetTester tester,
  _Frame rest,
  Rect content,
  void Function() navigate,
) async {
  navigate();
  var navbar = 0;
  var inside = 0;
  for (var i = 0; i < 40; i++) {
    await tester.pump(const Duration(milliseconds: 16));
    final shot = await _shoot(tester);
    navbar = max(navbar, _worstOutside(shot, rest, [content]));
    inside = max(inside, shot.diffIn(rest, content.deflate(2)));
  }
  await tester.pump(const Duration(seconds: 1));
  return (navbar: navbar, content: inside);
}

/// Fades a page in without scaling it, the transition the change aims for,
/// over [underlay] when given.
class _FadeOnlyBuilder extends PageTransitionsBuilder {
  const _FadeOnlyBuilder({this.underlay});

  final Widget? underlay;

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) => FadeTransition(
    opacity: CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    ),
    child: underlay == null
        ? child
        : Stack(
            fit: StackFit.passthrough,
            children: [
              Positioned.fill(
                child: ClipRect(
                  child: OverflowBox(
                    alignment: Alignment.topLeft,
                    minWidth: MediaQuery.sizeOf(context).width,
                    maxWidth: MediaQuery.sizeOf(context).width,
                    minHeight: MediaQuery.sizeOf(context).height,
                    maxHeight: MediaQuery.sizeOf(context).height,
                    child: underlay,
                  ),
                ),
              ),
              child,
            ],
          ),
  );
}

void main() {
  setUp(() async {
    _prefs = (await setUpBottomNav()).prefs;
    await _prefs.set(UserPreferences.navbarOpacity, 50);
    await _prefs.set(UserPreferences.clockBehavior, ClockBehavior.never);
  });

  tearDown(tearDownBottomNav);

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
      final home = ModalRoute.of(
        tester.element(find.text('home', skipOffstage: false)),
      );
      expect(find.text('b', skipOffstage: false), findsNothing);
      expect(routeLifecycleObserver.pageBelow(routeOf(tester, 'c')), home);
      await tester.pumpAndSettle();
    });

    testWidgets('go home from several pages up', (tester) async {
      await pumpPlain(tester);
      router.go('/a/b/c');
      await tester.pumpAndSettle();
      final home = ModalRoute.of(
        tester.element(find.text('home', skipOffstage: false)),
      );
      expect(await belowDuring(tester, 'c', () => router.go('/')), home);
    });

    testWidgets('pushReplacement', (tester) async {
      await pumpPlain(tester);
      router.push('/a');
      await tester.pumpAndSettle();
      final home = ModalRoute.of(
        tester.element(find.text('home', skipOffstage: false)),
      );
      expect(
        await belowDuring(tester, 'x', () => router.pushReplacement('/x')),
        home,
      );
      expect(await belowDuring(tester, 'x', router.pop), home);
    });

    testWidgets('a Navigator replace', (tester) async {
      await pumpPlain(tester);
      router.push('/a');
      await tester.pumpAndSettle();
      final home = ModalRoute.of(
        tester.element(find.text('home', skipOffstage: false)),
      );
      final navigator = Navigator.of(tester.element(find.text('a')));
      navigator.replace(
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
      router.push('/a');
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

  // Fading an opaque page over one with the same navbar draws that navbar
  // unchanged on every frame. Only the scale moves it. A see-through page
  // needs what lies under the navigator drawn under it as well.
  group('fading alone keeps the navbar in place', () {
    tearDown(() => GlassSettings.tier = GlassTier.solid);
    for (final glass in [false, true]) {
      for (final layout in _Layout.values) {
        for (final position in NavbarPosition.values) {
          if (position == NavbarPosition.bottom && layout != _Layout.phone) {
            continue;
          }
          for (final variant in ['scale', 'fade', 'fade+underlay']) {
            if (variant == 'fade+underlay' && !glass) continue;
            final name =
                '${glass ? 'glass' : 'moonfin'} ${layout.name} '
                '${position.name} $variant';
            testWidgets(name, (tester) async {
              if (glass) {
                ThemeRegistry.setActiveById(ThemeRegistry.glassId);
                GlassSettings.tier = GlassTier.frost;
              }
              await _prefs.set(UserPreferences.navbarPosition, position);
              final base = AppTheme.buildTheme(ThemeRegistry.active);
              const backdrop = GlassBackdrop(animated: false);
              final theme = variant == 'scale'
                  ? base
                  : base.copyWith(
                      pageTransitionsTheme: PageTransitionsTheme(
                        builders: {
                          TargetPlatform.android: _FadeOnlyBuilder(
                            underlay: variant == 'fade+underlay'
                                ? backdrop
                                : null,
                          ),
                        },
                      ),
                    );
              final router = await _pumpApp(
                tester,
                layout,
                theme: theme,
                backdrop: glass ? backdrop : null,
                // A mini player under the navigator. A blurred bottom navbar
                // would blur it, which a page fading in can't see.
                strip: glass && position != NavbarPosition.bottom ? 60 : 0,
              );
              // Both boxes sit in the middle, and the scale only shrinks.
              final content = _contentRect(tester, 'a');
              final rest = await _shoot(tester);
              final push = await _worstDuring(
                tester,
                rest,
                content,
                () => router.push('/a/b'),
              );
              expect(find.byKey(const ValueKey('content-b')), findsOneWidget);
              final pop = await _worstDuring(tester, rest, content, router.pop);
              expect(find.byKey(const ValueKey('content-b')), findsNothing);
              // The pages themselves do change.
              expect(push.content, greaterThan(100));
              expect(pop.content, greaterThan(100));
              final kept =
                  variant == 'fade+underlay' || (variant == 'fade' && !glass);
              if (kept) {
                expect(push.navbar, lessThanOrEqualTo(2));
                expect(pop.navbar, lessThanOrEqualTo(2));
              } else {
                expect(push.navbar, greaterThan(2));
                expect(pop.navbar, greaterThan(2));
              }
            });
          }
        }
      }
    }
  });
}
