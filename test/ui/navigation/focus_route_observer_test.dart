import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/navigation/focus_route_observer.dart';
import 'package:moonfin/ui/widgets/focus/request_initial_focus.dart';
import 'package:moonfin/ui/widgets/navigation_layout.dart';
import 'package:moonfin/util/platform_detection.dart';

/// Mirrors the left navbar layout: content fills the stack and the rail sits
/// on the left edge. Passing [cardVisible] lets a test bring the content in
/// late, the way home rows arrive after the route lands.
Widget _appWithRail({
  required FocusNode rail,
  required FocusNode card,
  ValueListenable<bool>? cardVisible,
}) {
  final content = Focus(
    focusNode: card,
    child: const SizedBox(width: 200, height: 120),
  );
  return MaterialApp(
    navigatorObservers: [FocusRouteObserver()],
    home: Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Center(
              child: cardVisible == null
                  ? content
                  : ValueListenableBuilder<bool>(
                      valueListenable: cardVisible,
                      builder: (_, visible, _) =>
                          visible ? content : const SizedBox.shrink(),
                    ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            bottom: 0,
            child: Focus(
              focusNode: rail,
              child: const SizedBox(width: 72),
            ),
          ),
        ],
      ),
    ),
  );
}

void main() {
  tearDown(() {
    PlatformDetection.setTvMode(false);
    NavigationLayout.chromeFocusRoots.clear();
  });

  testWidgets('leaves focus alone on desktop so the rail stays collapsed',
      (tester) async {
    final rail = FocusNode(debugLabel: 'Rail');
    final card = FocusNode(debugLabel: 'Card');
    addTearDown(rail.dispose);
    addTearDown(card.dispose);

    await tester.pumpWidget(_appWithRail(rail: rail, card: card));
    // Outlast the observer's full retry window.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    expect(rail.hasFocus, isFalse);
    expect(card.hasFocus, isFalse);
  }, variant: TargetPlatformVariant.only(TargetPlatform.linux));

  testWidgets('still hands the d-pad a starting point on TV', (tester) async {
    PlatformDetection.setTvMode(true);
    final rail = FocusNode(debugLabel: 'Rail');
    final card = FocusNode(debugLabel: 'Card');
    addTearDown(rail.dispose);
    addTearDown(card.dispose);

    await tester.pumpWidget(_appWithRail(rail: rail, card: card));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    expect(rail.hasFocus || card.hasFocus, isTrue);
  });

  testWidgets('prefers content over registered chrome on TV', (tester) async {
    PlatformDetection.setTvMode(true);
    final rail = FocusNode(debugLabel: 'Rail');
    final card = FocusNode(debugLabel: 'Card');
    addTearDown(rail.dispose);
    addTearDown(card.dispose);
    NavigationLayout.chromeFocusRoots.add(rail);

    await tester.pumpWidget(_appWithRail(rail: rail, card: card));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    expect(card.hasFocus, isTrue);
    expect(rail.hasFocus, isFalse);
  });

  testWidgets('focuses nothing when only chrome is available', (tester) async {
    PlatformDetection.setTvMode(true);
    final rail = FocusNode(debugLabel: 'Rail');
    final card = FocusNode(debugLabel: 'Card');
    final cardVisible = ValueNotifier<bool>(false);
    addTearDown(rail.dispose);
    addTearDown(card.dispose);
    addTearDown(cardVisible.dispose);
    NavigationLayout.chromeFocusRoots.add(rail);

    await tester.pumpWidget(
      _appWithRail(rail: rail, card: card, cardVisible: cardVisible),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    expect(rail.hasFocus, isFalse);
  });

  testWidgets('waits for late content instead of landing in the rail',
      (tester) async {
    PlatformDetection.setTvMode(true);
    final rail = FocusNode(debugLabel: 'Rail');
    final card = FocusNode(debugLabel: 'Card');
    final cardVisible = ValueNotifier<bool>(false);
    addTearDown(rail.dispose);
    addTearDown(card.dispose);
    addTearDown(cardVisible.dispose);
    NavigationLayout.chromeFocusRoots.add(rail);

    await tester.pumpWidget(
      _appWithRail(rail: rail, card: card, cardVisible: cardVisible),
    );
    await tester.pump();
    // A couple of retries pass with nothing to focus but the rail.
    await tester.pump(const Duration(milliseconds: 120));
    expect(rail.hasFocus, isFalse);

    cardVisible.value = true;
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(card.hasFocus, isTrue);
    expect(rail.hasFocus, isFalse);
  });

  testWidgets(
    "leaves a screen's own first focus to it while that can't take focus yet",
    (tester) async {
      PlatformDetection.setTvMode(true);
      final play = FocusNode(debugLabel: 'Play');
      final section = FocusNode(debugLabel: 'Section');
      final ready = ValueNotifier<bool>(false);
      addTearDown(play.dispose);
      addTearDown(section.dispose);
      addTearDown(ready.dispose);

      await tester.pumpWidget(
        MaterialApp(
          navigatorObservers: [FocusRouteObserver()],
          home: RequestInitialFocus(
            targetNode: play,
            child: Column(
              children: [
                ValueListenableBuilder<bool>(
                  valueListenable: ready,
                  builder: (_, ready, _) => ExcludeFocus(
                    excluding: !ready,
                    child: Focus(
                      focusNode: play,
                      child: const SizedBox(height: 40),
                    ),
                  ),
                ),
                Focus(focusNode: section, child: const SizedBox(height: 40)),
              ],
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      expect(section.hasFocus, isFalse);

      ready.value = true;
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(play.hasFocus, isTrue);
      expect(section.hasFocus, isFalse);
    },
  );

  testWidgets(
    'still waits for that first focus when it only arrives after a loading '
    'screen',
    (tester) async {
      PlatformDetection.setTvMode(true);
      final play = FocusNode(debugLabel: 'Play');
      final section = FocusNode(debugLabel: 'Section');
      final loaded = ValueNotifier<bool>(false);
      final ready = ValueNotifier<bool>(false);
      addTearDown(play.dispose);
      addTearDown(section.dispose);
      addTearDown(loaded.dispose);
      addTearDown(ready.dispose);

      await tester.pumpWidget(
        MaterialApp(
          navigatorObservers: [FocusRouteObserver()],
          home: ValueListenableBuilder<bool>(
            valueListenable: loaded,
            builder: (_, loaded, _) => RequestInitialFocus(
              targetNode: loaded ? play : null,
              child: loaded
                  ? Column(
                      children: [
                        ValueListenableBuilder<bool>(
                          valueListenable: ready,
                          builder: (_, ready, _) => ExcludeFocus(
                            excluding: !ready,
                            child: Focus(
                              focusNode: play,
                              child: const SizedBox(height: 40),
                            ),
                          ),
                        ),
                        Focus(
                          focusNode: section,
                          child: const SizedBox(height: 40),
                        ),
                      ],
                    )
                  : const SizedBox.shrink(),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 80));

      loaded.value = true;
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      expect(section.hasFocus, isFalse);

      ready.value = true;
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(play.hasFocus, isTrue);
      expect(section.hasFocus, isFalse);
    },
  );
}
