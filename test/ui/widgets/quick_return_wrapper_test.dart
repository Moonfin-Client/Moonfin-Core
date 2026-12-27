import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/ui/navigation/route_lifecycle_observer.dart';
import 'package:moonfin/ui/widgets/bottom_nav/bottom_nav_cover.dart';
import 'package:moonfin/ui/widgets/overlay_sheet.dart';
import 'package:moonfin/ui/widgets/quick_return_wrapper.dart';
import 'package:moonfin/util/device_hinge.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';

/// Long enough that there is always somewhere left to scroll.
Widget _scrollingBody(ScrollController controller, {Axis axis = Axis.vertical}) {
  return ListView.builder(
    controller: controller,
    scrollDirection: axis,
    itemCount: 200,
    itemBuilder: (_, i) => axis == Axis.vertical
        ? SizedBox(height: 100, child: Text('item $i'))
        : SizedBox(width: 100, child: Text('item $i')),
  );
}

Widget _app(Widget home, {GlobalKey<NavigatorState>? navigatorKey}) {
  return MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    navigatorKey: navigatorKey,
    navigatorObservers: [routeLifecycleObserver],
    home: home,
  );
}

Future<ScrollController> _pumpWrapper(
  WidgetTester tester, {
  Axis axis = Axis.vertical,
  GlobalKey<NavigatorState>? navigatorKey,
}) async {
  final controller = ScrollController();
  addTearDown(controller.dispose);
  await tester.pumpWidget(
    _app(
      QuickReturnWrapper(
        scrollController: controller,
        scrollDirection: axis,
        child: _scrollingBody(controller, axis: axis),
      ),
      navigatorKey: navigatorKey,
    ),
  );
  await tester.pump();
  return controller;
}

Future<void> _tapStatusBar(WidgetTester tester) =>
    tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      SystemChannels.statusBar.name,
      SystemChannels.statusBar.codec.encodeMethodCall(
        const MethodCall('handleScrollToTop'),
      ),
      (_) {},
    );

void main() {
  tearDown(() => PlatformDetection.setTvMode(false));

  setUp(() async {
    await GetIt.instance.reset();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
  });

  group('on TV', () {
    setUp(() => PlatformDetection.setTvMode(true));

    testWidgets('takes the back key only once the screen has scrolled', (
      tester,
    ) async {
      final controller = await _pumpWrapper(tester);

      expect(
        InlineBackInterceptor.handleBack(),
        isFalse,
        reason: 'at the top, back belongs to the router',
      );

      controller.jumpTo(500);
      await tester.pump();

      expect(InlineBackInterceptor.handleBack(), isTrue);
      await tester.pumpAndSettle();
      expect(controller.offset, 0);
    });

    testWidgets('gives the back key up while another route covers it', (
      tester,
    ) async {
      final navigator = GlobalKey<NavigatorState>();
      final controller = await _pumpWrapper(tester, navigatorKey: navigator);

      controller.jumpTo(500);
      await tester.pump();
      expect(InlineBackInterceptor.handleBack(), isTrue);
      await tester.pumpAndSettle();

      controller.jumpTo(500);
      await tester.pump();

      // Whatever is pushed over the screen owns back from then on. Without
      // that the covered screen keeps swallowing it and the new route never
      // pops.
      navigator.currentState!.push(
        MaterialPageRoute<void>(builder: (_) => const Text('pushed')),
      );
      await tester.pumpAndSettle();

      expect(InlineBackInterceptor.handleBack(), isFalse);

      navigator.currentState!.pop();
      await tester.pumpAndSettle();

      expect(
        InlineBackInterceptor.handleBack(),
        isTrue,
        reason: 'still scrolled, so it takes back again once uncovered',
      );
      await tester.pumpAndSettle();
    });

    testWidgets('gives Back up once the return has put focus on the top', (
      tester,
    ) async {
      final controller = ScrollController();
      addTearDown(controller.dispose);
      final top = FocusNode();
      addTearDown(top.dispose);
      await tester.pumpWidget(
        _app(
          QuickReturnWrapper(
            scrollController: controller,
            topFocusNode: top,
            child: Column(
              children: [
                Focus(focusNode: top, child: const SizedBox(height: 40)),
                Expanded(child: _scrollingBody(controller)),
              ],
            ),
          ),
        ),
      );
      await tester.pump();

      controller.jumpTo(500);
      await tester.pump();
      expect(InlineBackInterceptor.wouldHandleBack, isTrue);
      expect(InlineBackInterceptor.handleBack(), isTrue);
      await tester.pumpAndSettle();
      expect(top.hasFocus, isTrue);

      // Issue #1686: a return that left the offset past the threshold kept
      // the handler, so every later Back repeated it instead of leaving.
      controller.jumpTo(500);
      await tester.pump();
      expect(InlineBackInterceptor.wouldHandleBack, isFalse);
      expect(InlineBackInterceptor.handleBack(), isFalse);
    });

    testWidgets('leaves nothing registered after disposal', (tester) async {
      final controller = await _pumpWrapper(tester);
      controller.jumpTo(500);
      await tester.pump();

      await tester.pumpWidget(_app(const SizedBox()));

      expect(InlineBackInterceptor.handleBack(), isFalse);
    });

    testWidgets('shows no floating button', (tester) async {
      final controller = await _pumpWrapper(tester);
      controller.jumpTo(500);
      await tester.pump();

      expect(find.byIcon(Icons.arrow_upward_rounded), findsNothing);
    });
  });

  group('off TV', () {
    testWidgets('fades the button in once scrolled and returns on tap', (
      tester,
    ) async {
      final controller = await _pumpWrapper(tester);

      double opacity() =>
          tester.widget<AnimatedOpacity>(find.byType(AnimatedOpacity)).opacity;
      expect(opacity(), 0.0);

      controller.jumpTo(500);
      await tester.pumpAndSettle();
      expect(opacity(), 1.0);

      await tester.tap(find.byIcon(Icons.arrow_upward_rounded));
      await tester.pumpAndSettle();

      expect(controller.offset, 0);
      expect(opacity(), 0.0);
    });

    testWidgets('points left for a horizontal grid', (tester) async {
      final controller = await _pumpWrapper(tester, axis: Axis.horizontal);
      controller.jumpTo(500);
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.arrow_back_rounded), findsOneWidget);
      expect(find.byIcon(Icons.arrow_upward_rounded), findsNothing);
    });

    testWidgets('carries a label for assistive tech', (tester) async {
      final controller = await _pumpWrapper(tester);
      controller.jumpTo(500);
      await tester.pumpAndSettle();

      expect(find.bySemanticsLabel('Scroll to top'), findsAtLeastNWidgets(1));
    });

    testWidgets('registers no back handler', (tester) async {
      final controller = await _pumpWrapper(tester);
      controller.jumpTo(500);
      await tester.pump();

      expect(InlineBackInterceptor.handleBack(), isFalse);
    });
  });

  testWidgets('ignores the offset while two scroll views share a controller', (
    tester,
  ) async {
    final controller = ScrollController();
    addTearDown(controller.dispose);

    // Switching a library between vertical and horizontal briefly attaches
    // both grids, and reading the offset then throws instead of picking one.
    await tester.pumpWidget(
      _app(
        QuickReturnWrapper(
          scrollController: controller,
          child: Column(
            children: [
              Expanded(child: _scrollingBody(controller)),
              Expanded(child: _scrollingBody(controller)),
            ],
          ),
        ),
      ),
    );
    await tester.pump();

    expect(tester.takeException(), isNull);
  });

  testWidgets('toggles the navbar once per trip from the start, and never '
      'on TV', (tester) async {
    final controller = ScrollController();
    addTearDown(controller.dispose);
    final reports = <bool>[];
    await tester.pumpWidget(
      _app(
        QuickReturnWrapper(
          scrollController: controller,
          onToggleNavbar: reports.add,
          child: _scrollingBody(controller),
        ),
      ),
    );
    await tester.pump();

    controller.jumpTo(500);
    controller.jumpTo(900);
    controller.jumpTo(0);
    expect(reports, [false, true]);

    PlatformDetection.setTvMode(true);
    controller.jumpTo(500);
    expect(reports, [false, true]);
  });

  test('a handler with nothing to do passes Back to the one below it', () {
    var below = 0;
    bool closeBelow() {
      below++;
      return true;
    }

    bool nothingLeft() => false;

    InlineBackInterceptor.push(closeBelow);
    InlineBackInterceptor.push(nothingLeft);
    addTearDown(() {
      InlineBackInterceptor.remove(nothingLeft);
      InlineBackInterceptor.remove(closeBelow);
    });

    expect(InlineBackInterceptor.handleBack(), isTrue);
    expect(below, 1);

    InlineBackInterceptor.remove(closeBelow);
    expect(InlineBackInterceptor.handleBack(), isFalse);
  });

  group('driven by a notifier instead of a controller', () {
    testWidgets('follows the notifier and calls back on return', (
      tester,
    ) async {
      final isAtStart = ValueNotifier<bool>(true);
      addTearDown(isAtStart.dispose);
      var returned = 0;

      await tester.pumpWidget(
        _app(
          QuickReturnWrapper(
            isAtStart: isAtStart,
            onReturn: () => returned++,
            child: const SizedBox.expand(),
          ),
        ),
      );
      await tester.pump();

      double opacity() =>
          tester.widget<AnimatedOpacity>(find.byType(AnimatedOpacity)).opacity;
      expect(opacity(), 0.0);

      isAtStart.value = false;
      await tester.pumpAndSettle();
      expect(opacity(), 1.0);

      await tester.tap(find.byIcon(Icons.arrow_upward_rounded));
      await tester.pumpAndSettle();

      // The screen owns the scrolling, so all this does is ask.
      expect(returned, 1);
    });

    testWidgets('takes the back key on TV while away from the start', (
      tester,
    ) async {
      PlatformDetection.setTvMode(true);
      final isAtStart = ValueNotifier<bool>(true);
      addTearDown(isAtStart.dispose);
      var returned = 0;

      await tester.pumpWidget(
        _app(
          QuickReturnWrapper(
            isAtStart: isAtStart,
            onReturn: () => returned++,
            child: const SizedBox.expand(),
          ),
        ),
      );
      await tester.pump();

      expect(InlineBackInterceptor.handleBack(), isFalse);

      isAtStart.value = false;
      await tester.pump();

      expect(InlineBackInterceptor.handleBack(), isTrue);
      expect(returned, 1);
    });

    testWidgets('does not take the back key on TV when mounted under a modal route', (
      tester,
    ) async {
      PlatformDetection.setTvMode(true);
      final navKey = GlobalKey<NavigatorState>();
      final isAtStart = ValueNotifier<bool>(false);
      addTearDown(isAtStart.dispose);
      var returned = 0;

      // Pump an app where a dialog is pushed over the home screen.
      await tester.pumpWidget(
        _app(
          Builder(
            builder: (context) {
              return Scaffold(
                body: ElevatedButton(
                  onPressed: () {
                    showDialog<void>(
                      context: context,
                      builder: (_) => const Text('Dialog'),
                    );
                  },
                  child: const Text('Open'),
                ),
              );
            },
          ),
          navigatorKey: navKey,
        ),
      );
      await tester.pumpAndSettle();

      // Open the dialog so route.isCurrent becomes false for the base route.
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      // Mount QuickReturnWrapper into the base route underneath the open dialog.
      await tester.pumpWidget(
        _app(
          Scaffold(
            body: QuickReturnWrapper(
              isAtStart: isAtStart,
              onReturn: () => returned++,
              child: const SizedBox.expand(),
            ),
          ),
          navigatorKey: navKey,
        ),
      );
      await tester.pump();

      // Since a dialog is on top, QuickReturnWrapper should not register its interceptor.
      expect(InlineBackInterceptor.handleBack(), isFalse);
      expect(returned, 0);
    });
  });

  group('status-bar tap', () {
    testWidgets('returns to the start', (tester) async {
      final controller = await _pumpWrapper(tester);
      controller.jumpTo(2000);
      await tester.pump();

      await _tapStatusBar(tester);
      await tester.pumpAndSettle();
      expect(controller.offset, 0);
    });

    testWidgets('does nothing while another route is on top', (tester) async {
      final navigatorKey = GlobalKey<NavigatorState>();
      final controller = await _pumpWrapper(tester, navigatorKey: navigatorKey);
      controller.jumpTo(2000);
      await tester.pump();
      navigatorKey.currentState!.push(
        MaterialPageRoute<void>(builder: (_) => const Scaffold()),
      );
      await tester.pumpAndSettle();

      await _tapStatusBar(tester);
      await tester.pumpAndSettle();
      expect(controller.offset, 2000);
    });
  });

  testWidgets('sits at the foot of the side status bar column', (tester) async {
    tester.view.physicalSize = const Size(466, 678) * 3;
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    DeviceHinge.debugVerticalBar = const VerticalBar(
      edge: VerticalBarEdge.right,
      items: Rect.fromLTRB(394, 160, 442, 640),
    );
    addTearDown(() => DeviceHinge.debugVerticalBar = null);
    final controller = ScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      _app(
        QuickReturnWrapper(
          scrollController: controller,
          inVerticalBar: true,
          child: _scrollingBody(controller),
        ),
      ),
    );
    controller.jumpTo(500);
    await tester.pumpAndSettle();

    final button = tester.getRect(find.byIcon(Icons.arrow_upward_rounded));
    expect(button.center.dx, 418);
    expect(button.bottom, 626);
  });

  testWidgets('stays above a bar laid out under the column', (tester) async {
    tester.view.physicalSize = const Size(466, 678) * 3;
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    DeviceHinge.debugVerticalBar = const VerticalBar(
      edge: VerticalBarEdge.right,
      items: Rect.fromLTRB(394, 160, 442, 640),
    );
    addTearDown(() => DeviceHinge.debugVerticalBar = null);
    final controller = ScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      _app(
        Column(
          children: [
            Expanded(
              child: QuickReturnWrapper(
                scrollController: controller,
                inVerticalBar: true,
                child: _scrollingBody(controller),
              ),
            ),
            const SizedBox(height: 80),
          ],
        ),
      ),
    );
    controller.jumpTo(500);
    await tester.pumpAndSettle();

    final button = tester.getRect(find.byIcon(Icons.arrow_upward_rounded));
    expect(button.center.dx, 418);
    expect(button.bottom, 584);
  });

  testWidgets('rises above a bottom navbar pane under the column', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(466, 678) * 3;
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    DeviceHinge.debugVerticalBar = const VerticalBar(
      edge: VerticalBarEdge.right,
      items: Rect.fromLTRB(394, 160, 442, 640),
    );
    addTearDown(() => DeviceHinge.debugVerticalBar = null);
    final cover = BottomNavCover();
    addTearDown(cover.dispose);
    final controller = ScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      _app(
        BottomNavCoverScope(
          cover: cover,
          active: true,
          child: QuickReturnWrapper(
            scrollController: controller,
            inVerticalBar: true,
            child: _scrollingBody(controller),
          ),
        ),
      ),
    );
    controller.jumpTo(500);
    await tester.pumpAndSettle();
    Rect button() => tester.getRect(find.byIcon(Icons.arrow_upward_rounded));
    expect(button().bottom, 626);

    final pane = Object();
    cover.report(pane, const Rect.fromLTRB(0, 560, 300, 678));
    await tester.pump();
    expect(button().bottom, 626);

    cover.report(pane, const Rect.fromLTRB(0, 600, 466, 678));
    await tester.pump();
    expect(button().bottom, 586);

    cover.report(pane, null);
    await tester.pump();
    expect(button().bottom, 626);
  });

  testWidgets('stays at the lower right with only a top bar band', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(669, 951) * 3;
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    DeviceHinge.debugTopBar = const Rect.fromLTRB(0, 24, 560, 72);
    addTearDown(() => DeviceHinge.debugTopBar = null);
    final controller = ScrollController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      _app(
        QuickReturnWrapper(
          scrollController: controller,
          inVerticalBar: true,
          child: _scrollingBody(controller),
        ),
      ),
    );
    controller.jumpTo(500);
    await tester.pumpAndSettle();

    final button = tester.getRect(find.byIcon(Icons.arrow_upward_rounded));
    expect(button.right, greaterThan(600));
    expect(button.top, greaterThan(800));
  });
}
