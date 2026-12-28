import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/widgets/focus/focus_pager.dart';
import 'package:moonfin/ui/widgets/focus/hub_focus_memory.dart';
import 'package:moonfin/ui/widgets/focus/locked_focus_row.dart';

const _forward = LogicalKeyboardKey.mediaFastForward;
const _back = LogicalKeyboardKey.mediaRewind;

void main() {
  Future<void> press(WidgetTester tester, LogicalKeyboardKey key) async {
    await tester.sendKeyEvent(key);
    await tester.pumpAndSettle();
  }

  Future<void> pump(WidgetTester tester, Widget child) async {
    tester.view.physicalSize = const Size(1000, 600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(home: Material(child: child)));
    await tester.pumpAndSettle();
  }

  group('a row', () {
    // Four whole 200 px cards and their 20 px gaps fit in 1000 px.
    late FocusNode node;

    setUp(() {
      HubFocusMemory.clearAll();
      node = FocusNode();
    });
    tearDown(() => node.dispose());

    Future<LockedFocusRowState<int>> row(
      WidgetTester tester, {
      bool pageKeys = true,
      LockedFocusItemBuilder<int>? itemBuilder,
    }) async {
      await pump(
        tester,
        LockedFocusRow<int>(
          items: List.generate(10, (i) => i),
          hubKey: 'row',
          focusNode: node,
          autofocus: true,
          itemExtent: 200,
          itemSpacing: 20,
          height: 100,
          pageKeys: pageKeys,
          itemBuilder: itemBuilder ?? (_, i, _, _) => Text('$i'),
        ),
      );
      return tester.state(find.byType(LockedFocusRow<int>));
    }

    testWidgets('pages a screenful and stops at its ends', (tester) async {
      final state = await row(tester);
      await press(tester, _forward);
      expect(state.focusedIndex, 4);
      await press(tester, _forward);
      await press(tester, _forward);
      expect(state.focusedIndex, 9);
      await press(tester, _forward);
      expect(state.focusedIndex, 9);
      await press(tester, _back);
      expect(state.focusedIndex, 5);
      await press(tester, _back);
      await press(tester, _back);
      expect(state.focusedIndex, 0);
      expect(node.hasPrimaryFocus, isTrue);
    });

    testWidgets('takes focus back from a control inside a card', (tester) async {
      final inner = FocusNode();
      addTearDown(inner.dispose);
      final state = await row(
        tester,
        itemBuilder: (_, i, _, _) => i == 0
            ? Focus(focusNode: inner, child: const Text('0'))
            : Text('$i'),
      );
      inner.requestFocus();
      await tester.pumpAndSettle();
      expect(inner.hasPrimaryFocus, isTrue);
      await press(tester, _forward);
      expect(state.focusedIndex, 4);
      expect(node.hasPrimaryFocus, isTrue);
    });

    testWidgets('leaves the keys alone unless asked', (tester) async {
      final state = await row(tester, pageKeys: false);
      await press(tester, _forward);
      expect(state.focusedIndex, 0);
    });
  });

  // Scaled to fill the 600 px high screen, like Frost's stage on a TV.
  for (final (scale, landsOn) in [(0.75, 7), (1.0, 5), (1.5, 3)]) {
    testWidgets('a list drawn at ${scale}x pages by what it shows', (
      tester,
    ) async {
      final cards = List.generate(20, (_) => FocusNode());
      addTearDown(() {
        for (final card in cards) {
          card.dispose();
        }
      });
      await pump(
        tester,
        FittedBox(
          child: SizedBox(
            width: 1000 / scale,
            height: 600 / scale,
            child: SingleChildScrollView(
              child: FocusPager(
                child: Column(
                  children: [
                    for (final card in cards)
                      Focus(
                        focusNode: card,
                        child: const SizedBox(height: 100, width: 300),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
      cards.first.requestFocus();
      await tester.pumpAndSettle();
      await press(tester, _forward);
      expect(cards.indexWhere((card) => card.hasPrimaryFocus), landsOn);
    });
  }

  for (final (axis, rtl) in [
    (Axis.vertical, false),
    (Axis.horizontal, false),
    (Axis.horizontal, true),
  ]) {
    testWidgets('no card goes by unseen, ${axis.name}${rtl ? ' rtl' : ''}', (
      tester,
    ) async {
      final cards = List.generate(60, (_) => FocusNode());
      final controller = ScrollController();
      addTearDown(() {
        controller.dispose();
        for (final card in cards) {
          card.dispose();
        }
      });
      await pump(
        tester,
        Directionality(
          textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
          child: SingleChildScrollView(
            controller: controller,
            scrollDirection: axis,
            child: FocusPager(
              axis: axis,
              child: Flex(
                direction: axis,
                children: [
                  for (final card in cards)
                    Focus(
                      focusNode: card,
                      // Cards scroll themselves near the top on focus, some
                      // at once and some a frame later.
                      onFocusChange: (focused) {
                        void scroll() => Scrollable.ensureVisible(
                          card.context!,
                          alignment: 0.2,
                          duration: const Duration(milliseconds: 220),
                        );
                        if (!focused) return;
                        if (cards.indexOf(card).isEven) return scroll();
                        WidgetsBinding.instance.addPostFrameCallback(
                          (_) => scroll(),
                        );
                      },
                      child: const SizedBox.square(dimension: 90),
                    ),
                ],
              ),
            ),
          ),
        ),
      );
      final length = axis == Axis.vertical ? 600.0 : 1000.0;
      (int, int) showing() => (
        (controller.offset / 90).ceil(),
        ((controller.offset + length) / 90).floor() - 1,
      );
      for (final key in [_forward, _back]) {
        controller.jumpTo(2000);
        final (first, last) = showing();
        for (var from = first; from <= last; from++) {
          cards[from].requestFocus();
          await tester.pumpAndSettle();
          controller.jumpTo(2000);
          await tester.pump();
          await press(tester, key);
          final (firstNow, lastNow) = showing();
          final to = cards.indexWhere((card) => card.hasPrimaryFocus);
          expect(to, key == _forward ? greaterThan(from) : lessThan(from));
          if (key == _forward) {
            // The card cut off at the edge may be the one cut off now.
            expect(firstNow, lessThanOrEqualTo(last + 2), reason: '$from');
          } else {
            expect(lastNow, greaterThanOrEqualTo(first - 2), reason: '$from');
          }
        }
      }
    });
  }

  group('a list of cards', () {
    late List<FocusNode> nodes;
    late FocusNode outside;

    setUp(() {
      nodes = List.generate(20, (i) => FocusNode(debugLabel: 'card $i'));
      outside = FocusNode(debugLabel: 'outside');
    });
    tearDown(() {
      for (final node in [...nodes, outside]) {
        node.dispose();
      }
    });

    int focused() => nodes.indexWhere((n) => n.hasPrimaryFocus);

    Widget card(int i, {double width = double.infinity}) => Focus(
      focusNode: nodes[i],
      child: SizedBox(width: width, height: 100, child: Text('$i')),
    );

    Widget page(Widget list) => SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FocusPager(child: list),
          Focus(focusNode: outside, child: const SizedBox(height: 100)),
        ],
      ),
    );

    testWidgets('pages a screenful, keeps the card on screen, and stops at its '
        'ends', (tester) async {
      await pump(
        tester,
        page(Column(children: [for (var i = 0; i < 20; i++) card(i)])),
      );
      nodes[0].requestFocus();
      await tester.pumpAndSettle();

      await press(tester, _forward);
      expect(focused(), 5);
      final rect = tester.getRect(find.text('5'));
      expect(rect.top, greaterThanOrEqualTo(0));
      expect(rect.bottom, lessThanOrEqualTo(600));

      for (var i = 0; i < 5; i++) {
        await press(tester, _forward);
      }
      expect(focused(), 19);
      expect(outside.hasFocus, isFalse);
      await press(tester, _back);
      expect(focused(), 14);
      for (var i = 0; i < 5; i++) {
        await press(tester, _back);
      }
      expect(focused(), 0);
    });

    testWidgets('keeps its column in a grid', (tester) async {
      await pump(
        tester,
        page(Wrap(children: [for (var i = 0; i < 20; i++) card(i, width: 500)])),
      );
      nodes[1].requestFocus();
      await tester.pumpAndSettle();
      await press(tester, _forward);
      expect(focused(), 11);
      await press(tester, _back);
      expect(focused(), 1);
    });

    for (final direction in TextDirection.values) {
      testWidgets('pages a sideways list forward, ${direction.name}', (
        tester,
      ) async {
        await pump(
          tester,
          Directionality(
            textDirection: direction,
            child: FocusPager(
              axis: Axis.horizontal,
              child: SizedBox(
                height: 100,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    for (var i = 0; i < 20; i++) card(i, width: 200),
                  ],
                ),
              ),
            ),
          ),
        );
        nodes[0].requestFocus();
        await tester.pumpAndSettle();
        await press(tester, _forward);
        expect(focused(), 4);
        await press(tester, _back);
        expect(focused(), 0);
      });
    }
  });
}
