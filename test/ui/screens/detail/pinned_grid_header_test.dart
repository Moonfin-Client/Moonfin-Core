import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/screens/detail/modern/widgets/pinned_grid_header.dart';

void main() {
  late ScrollController controller;

  setUp(() => controller = ScrollController());
  tearDown(() => controller.dispose());

  // A 600 tall page: 300 of hero, the header's 50 of room, a grid of ten
  // 100 tall cards, then 800 of page below it.
  Widget page({void Function(int card)? onCardTap, FocusNode? headerNode}) =>
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            controller: controller,
            child: Column(
              children: [
                const SizedBox(height: 300),
                PinnedGridHeader(
                  height: 50,
                  header: Focus(focusNode: headerNode, child: const Text('header')),
                  child: Column(
                    children: [
                      for (var i = 0; i < 10; i++)
                        SizedBox(
                          height: 100,
                          width: 200,
                          child: TextButton(
                            onPressed: () => onCardTap?.call(i),
                            child: Text('card $i'),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 800),
              ],
            ),
          ),
        ),
      );

  double headerTop(WidgetTester tester) =>
      tester.getTopLeft(find.text('header')).dy;

  testWidgets('sits in its room above the grid until that scrolls off', (
    tester,
  ) async {
    await tester.pumpWidget(page());
    expect(headerTop(tester), 300);
    expect(tester.getTopLeft(find.text('card 0')).dy, greaterThanOrEqualTo(350));

    controller.jumpTo(100);
    await tester.pump();
    expect(headerTop(tester), 200);
  });

  testWidgets('stays at the top while the grid scrolls under it', (
    tester,
  ) async {
    await tester.pumpWidget(page());

    controller.jumpTo(500);
    await tester.pump();
    expect(headerTop(tester), 0);

    controller.jumpTo(1000);
    await tester.pump();
    expect(headerTop(tester), 0);
  });

  testWidgets('leaves with the bottom of the grid', (tester) async {
    await tester.pumpWidget(page());

    // The grid ends at 1350, so 1400 down the header is 50 past it.
    controller.jumpTo(1400);
    await tester.pump();
    expect(headerTop(tester), -100);
  });

  testWidgets('cuts off the cards under it, so a tap there misses them', (
    tester,
  ) async {
    final taps = <int>[];
    await tester.pumpWidget(page(onCardTap: taps.add));

    // The grid's top is 50 over the top of the page, so the header at the top
    // covers the first card, and the second starts right at its bottom edge,
    // where a tap just under the header reaches it.
    controller.jumpTo(400);
    await tester.pump();
    await tester.tapAt(const Offset(50, 25));
    await tester.tapAt(const Offset(50, 52));
    await tester.pump();

    expect(taps, [1]);
  });

  testWidgets('lets a tap through to a card it doesn\'t cover', (tester) async {
    final taps = <int>[];
    await tester.pumpWidget(page(onCardTap: taps.add));

    await tester.tap(find.text('card 0'));
    await tester.pump();

    expect(taps, [0]);
  });

  testWidgets('takes no focus', (tester) async {
    final headerNode = FocusNode();
    addTearDown(headerNode.dispose);
    await tester.pumpWidget(page(headerNode: headerNode));

    headerNode.requestFocus();
    await tester.pump();

    expect(headerNode.hasFocus, isFalse);
  });
}
