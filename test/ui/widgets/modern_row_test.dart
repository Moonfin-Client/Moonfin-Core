import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/widgets/focus/row_glide.dart';
import 'package:moonfin/ui/widgets/modern_row.dart';
import 'package:moonfin/util/focus/input_mode_tracker.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('ModernCardExpansion', () {
    test('a focused card grows', () {
      final expansion = ModernCardExpansion();

      expect(
        expansion.isExpanded('a', isFocused: true, isTouch: false),
        isTrue,
      );
      expect(
        expansion.isExpanded('b', isFocused: false, isTouch: false),
        isFalse,
      );
      expansion.dispose();
    });

    test('a hovered card grows without focus', () {
      final expansion = ModernCardExpansion();
      expansion.hoveredKey.value = 'a';

      expect(
        expansion.isExpanded('a', isFocused: false, isTouch: false),
        isTrue,
      );
      expansion.dispose();
    });

    test('a pointer in use on another card takes the growth from the focused one', () {
      final expansion = ModernCardExpansion();
      expansion.hoveredKey.value = 'b';
      bool grown(String key, {required bool pointerLive}) => expansion.isExpanded(
            key,
            isFocused: key == 'a',
            isTouch: false,
            pointerLive: pointerLive,
          );

      expect(grown('a', pointerLive: true), isFalse);
      expect(grown('b', pointerLive: true), isTrue);
      expect(grown('a', pointerLive: false), isTrue);
      expansion.dispose();
    });

    test('touch grows a card on the first tap and opens it on the second', () {
      final expansion = ModernCardExpansion();
      bool grown() => expansion.isExpanded(
            'a',
            isFocused: false,
            isTouch: true,
          );

      expect(expansion.tapToOpen('a'), isFalse);
      expect(grown(), isTrue);
      expect(expansion.tapToOpen('a'), isTrue);
      expect(grown(), isFalse);
      expansion.dispose();
    });
  });

  group('modernDetailsWidth', () {
    // An 800px row (the test window) of 20 cards, 100px apart plus 10px spacing, growing to 300.
    Future<ScrollController> row(WidgetTester tester, {double offset = 0}) async {
      final controller = ScrollController(initialScrollOffset: offset);
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Center(
            child: SizedBox(
              width: 800,
              height: 100,
              child: ListView(
                controller: controller,
                scrollDirection: Axis.horizontal,
                children: const [SizedBox(width: 5000)],
              ),
            ),
          ),
        ),
      );
      return controller;
    }

    double width(ScrollController controller, int index, {bool hovered = false}) =>
        modernDetailsWidth(
          controller: controller,
          index: index,
          itemCount: 20,
          itemExtent: 100,
          itemSpacing: 10,
          focusedWidth: 300,
          maxWidth: 2000,
          leadingInset: 0,
          trailingInset: 0,
          hovered: hovered,
        );

    testWidgets('stops at twice the card width', (tester) async {
      expect(width(await row(tester), 0), 600);
    });

    testWidgets('a card that cannot scroll to the edge gets the room left', (tester) async {
      expect(width(await row(tester), 19), 300);
    });

    testWidgets('a hovered card gets the room from where it sits', (tester) async {
      expect(width(await row(tester), 5, hovered: true), 250);
    });

    testWidgets('a hovered card in a scrolled row starts from the offset', (tester) async {
      expect(width(await row(tester, offset: 500), 9, hovered: true), 310);
    });

    testWidgets('a TV keeps the whole row', (tester) async {
      PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
      addTearDown(() => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic));
      expect(width(await row(tester), 0), 800);
    });
  });

  group('ModernGlideBuilder', () {
    testWidgets('only the hovered card stays grown while the mouse is in use', (tester) async {
      SharedPreferences.setMockInitialValues({});
      final store = PreferenceStore();
      await store.init();
      final prefs = UserPreferences(store);
      final glide = RowGlide(prefs)
        ..active = true
        ..jumpTo(0);
      while (glide.tick(0.016)) {}
      final expansion = ModernCardExpansion();
      addTearDown(glide.dispose);
      addTearDown(expansion.dispose);
      final cards = <String, (double, bool)>{};

      Widget card(String key, int index) => ModernGlideBuilder(
            glide: glide,
            expansion: expansion,
            cardKey: key,
            index: index,
            isFocused: index == 0,
            prefs: prefs,
            builder: (context, open, highlighted) {
              cards[key] = (open, highlighted);
              return const SizedBox(width: 10, height: 10);
            },
          );

      await tester.pumpWidget(
        InputModeTracker(
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: Column(children: [card('a', 0), card('b', 1)]),
          ),
        ),
      );
      expect(cards, {'a': (1.0, true), 'b': (0.0, false)});

      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      addTearDown(mouse.removePointer);
      await mouse.addPointer(location: const Offset(5, 5));
      await mouse.moveTo(const Offset(5, 15));
      expansion.hoveredKey.value = 'b';
      await tester.pumpAndSettle();
      expect(cards, {'a': (0.0, false), 'b': (1.0, true)});

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(cards, {'a': (1.0, true), 'b': (0.0, false)});
    });
  });

  group('ModernHoverBuilder', () {
    late ModernCardExpansion expansion;
    late ScrollController controller;
    late List<bool> builds;

    Future<void> pump(WidgetTester tester) async {
      expansion = ModernCardExpansion();
      controller = ScrollController();
      addTearDown(expansion.dispose);
      addTearDown(controller.dispose);
      builds = [];
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Column(
            children: [
              SizedBox(
                height: 100,
                child: ListView(
                  controller: controller,
                  scrollDirection: Axis.horizontal,
                  children: const [SizedBox(width: 5000)],
                ),
              ),
              ModernHoverBuilder(
                expansion: expansion,
                cardKey: 'a',
                controller: controller,
                builder: (context, hovered) {
                  builds.add(hovered);
                  return const SizedBox();
                },
              ),
            ],
          ),
        ),
      );
    }

    testWidgets('rebuilds when the pointer lands on a card focus already grew', (tester) async {
      await pump(tester);
      expansion.hoveredKey.value = 'a';
      await tester.pump();
      expect(builds, [false, true]);
    });

    testWidgets('follows the row only while hovered', (tester) async {
      await pump(tester);
      controller.jumpTo(100);
      await tester.pump();
      expect(builds, [false]);

      expansion.hoveredKey.value = 'a';
      await tester.pump();
      controller.jumpTo(200);
      await tester.pump();
      expect(builds, [false, true, true]);
    });
  });
}
