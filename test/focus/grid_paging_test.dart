import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/util/focus/grid_paging.dart';

void main() {
  const GridGeometry tall = (
    perLine: 6,
    lineExtent: 180,
    lineSpacing: 20,
    leadingPad: 20,
  );

  test('a page forward moves as many lines as the viewport shows whole', () {
    final page = gridPageTarget(
      tall,
      fromIndex: 8,
      direction: 1,
      itemCount: 600,
      scrollOffset: 0,
      viewportExtent: 1000,
      maxScrollExtent: 20000,
    )!;
    expect(page.index, 8 + 5 * 6);
    expect(page.offset, 5 * 200);
  });

  test('a page back keeps the column and the place on screen', () {
    final page = gridPageTarget(
      tall,
      fromIndex: 63,
      direction: -1,
      itemCount: 600,
      scrollOffset: 2000,
      viewportExtent: 1000,
      maxScrollExtent: 20000,
    )!;
    expect(page.index % 6, 63 % 6);
    expect(page.index, 63 - 5 * 6);
    expect(page.offset, 1000);
  });

  test('a part-scrolled grid pages onto a line boundary', () {
    final page = gridPageTarget(
      tall,
      fromIndex: 20,
      direction: 1,
      itemCount: 600,
      scrollOffset: 250,
      viewportExtent: 1000,
      maxScrollExtent: 20000,
    )!;
    expect(page.index, 20 + 4 * 6);
    expect(page.offset, 6 * 200);
  });

  test('the paged-to card lands whole in view at any scale and screen', () {
    // Card extents stand in for UI scale and poster size, viewports for 720p
    // to 4K displays and horizontal grids, pads for the focus zoom room.
    for (final extent in [120.0, 180.0, 260.0, 420.0, 700.0]) {
      for (final spacing in [12.0, 30.0]) {
        for (final pad in [8.0, 40.0]) {
          for (final viewport in [600.0, 1000.0, 1500.0, 2100.0]) {
            for (final perLine in [1, 3, 7]) {
              final GridGeometry geometry = (
                perLine: perLine,
                lineExtent: extent,
                lineSpacing: spacing,
                leadingPad: pad,
              );
              final stride = extent + spacing;
              for (var scroll = stride * 3; scroll < stride * 6; scroll += 7) {
                for (var line = 0; line < 12; line++) {
                  for (final direction in [1, -1]) {
                    final from = line * perLine + perLine ~/ 2;
                    final page = gridPageTarget(
                      geometry,
                      fromIndex: from,
                      direction: direction,
                      itemCount: perLine * 200,
                      scrollOffset: scroll,
                      viewportExtent: viewport,
                      maxScrollExtent: 1e9,
                    );
                    if (page == null) continue;
                    final reason =
                        'extent $extent, viewport $viewport, scroll $scroll, '
                        'line $line, direction $direction';
                    expect(page.index % perLine, from % perLine, reason: reason);
                    expect(
                      direction > 0 ? page.index > from : page.index < from,
                      isTrue,
                      reason: reason,
                    );
                    final start = gridLineStart(geometry, page.index);
                    expect(
                      start - pad,
                      greaterThanOrEqualTo(page.offset - 0.5),
                      reason: reason,
                    );
                    // A card taller than the screen can only show its start.
                    if (extent + pad <= viewport) {
                      expect(
                        start + extent,
                        lessThanOrEqualTo(page.offset + viewport + 0.5),
                        reason: reason,
                      );
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  });

  test('bigger cards page fewer lines', () {
    const GridGeometry big = (
      perLine: 4,
      lineExtent: 380,
      lineSpacing: 20,
      leadingPad: 20,
    );
    final page = gridPageTarget(
      big,
      fromIndex: 1,
      direction: 1,
      itemCount: 200,
      scrollOffset: 0,
      viewportExtent: 1000,
      maxScrollExtent: 20000,
    )!;
    expect(page.index, 1 + 2 * 4);
  });

  test('a card too big to show whole still pages a line', () {
    const GridGeometry huge = (
      perLine: 2,
      lineExtent: 1200,
      lineSpacing: 20,
      leadingPad: 20,
    );
    final page = gridPageTarget(
      huge,
      fromIndex: 0,
      direction: 1,
      itemCount: 20,
      scrollOffset: 0,
      viewportExtent: 1000,
      maxScrollExtent: 20000,
    )!;
    expect(page.index, 2);
  });

  test('a horizontal grid pages columns and keeps the row', () {
    const GridGeometry wide = (
      perLine: 3,
      lineExtent: 138,
      lineSpacing: 12,
      leadingPad: 60,
    );
    final page = gridPageTarget(
      wide,
      fromIndex: 4,
      direction: 1,
      itemCount: 300,
      scrollOffset: 0,
      viewportExtent: 1800,
      maxScrollExtent: 20000,
    )!;
    expect(page.index, 4 + 11 * 3);
    expect(page.index % 3, 1);
  });

  test('stops at the ends of what has loaded', () {
    final last = gridPageTarget(
      tall,
      fromIndex: 50,
      direction: 1,
      itemCount: 56,
      scrollOffset: 0,
      viewportExtent: 1000,
      maxScrollExtent: 900,
    )!;
    expect(last.index, 55);
    expect(last.offset, 900);

    final first = gridPageTarget(
      tall,
      fromIndex: 9,
      direction: -1,
      itemCount: 56,
      scrollOffset: 200,
      viewportExtent: 1000,
      maxScrollExtent: 900,
    )!;
    expect(first.index, 3);
    expect(first.offset, 0);

    expect(
      gridPageTarget(
        tall,
        fromIndex: 2,
        direction: -1,
        itemCount: 56,
        scrollOffset: 0,
        viewportExtent: 1000,
        maxScrollExtent: 900,
      ),
      isNull,
    );
  });

  group('pageGrid', () {
    const geometry = (
      perLine: 4,
      lineExtent: 180.0,
      lineSpacing: 20.0,
      leadingPad: 20.0,
    );
    late List<FocusNode> nodes;
    late ScrollController controller;
    late ValueNotifier<bool> built;
    late FocusNode header;

    // Lazily built, so the card a page away doesn't exist yet.
    Future<void> pumpGrid(WidgetTester tester) async {
      tester.view.physicalSize = const Size(800, 1000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      nodes = List.generate(200, (i) => FocusNode(debugLabel: 'card$i'));
      controller = ScrollController();
      built = ValueNotifier(true);
      header = FocusNode(debugLabel: 'header');
      addTearDown(() {
        built.dispose();
        header.dispose();
        for (final node in nodes) {
          node.dispose();
        }
        controller.dispose();
      });
      await tester.pumpWidget(
        MaterialApp(
          home: Stack(
            children: [
              GridView.builder(
                controller: controller,
                padding: const EdgeInsets.only(top: 20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  mainAxisExtent: 180,
                  mainAxisSpacing: 20,
                ),
                itemCount: nodes.length,
                // Stands in for a TV building cards a few a frame.
                itemBuilder: (_, i) => ValueListenableBuilder(
                  valueListenable: built,
                  builder: (_, ready, _) => ready || i < 20
                      ? Focus(focusNode: nodes[i], child: const SizedBox.expand())
                      : const SizedBox.expand(),
                ),
              ),
              Focus(focusNode: header, child: const SizedBox(height: 1)),
            ],
          ),
        ),
      );
      nodes[1].requestFocus();
      await tester.pump();
    }

    bool page(WidgetTester tester, int from, int direction) => pageGrid(
      tester.element(find.byType(GridView)),
      controller: controller,
      geometry: geometry,
      fromIndex: from,
      direction: direction,
      itemCount: nodes.length,
      focusNodeFor: (i) => nodes[i],
    );

    testWidgets('pages the rows shown whole and back again', (tester) async {
      await pumpGrid(tester);

      // Five rows show whole: the fifth ends right at 1000.
      expect(page(tester, 1, 1), isTrue);
      await tester.pump();
      expect(nodes[21].hasPrimaryFocus, isTrue);
      expect(controller.offset, 5 * 200);

      expect(page(tester, 21, -1), isTrue);
      await tester.pump();
      expect(nodes[1].hasPrimaryFocus, isTrue);
      expect(page(tester, 1, -1), isFalse);
    });

    testWidgets('a repeat before the next frame pages on from the target', (
      tester,
    ) async {
      await pumpGrid(tester);
      expect(page(tester, 1, 1), isTrue);
      expect(page(tester, 1, 1), isTrue);
      await tester.pump();
      expect(nodes[41].hasPrimaryFocus, isTrue);
      expect(controller.offset, 10 * 200);
    });

    testWidgets('moves focus when the view is already at the end', (
      tester,
    ) async {
      await pumpGrid(tester);
      controller.jumpTo(controller.position.maxScrollExtent);
      await tester.pump();
      nodes[185].requestFocus();
      await tester.pump();
      expect(tester.binding.hasScheduledFrame, isFalse);

      expect(page(tester, 185, 1), isTrue);
      await tester.pump();
      expect(nodes[197].hasPrimaryFocus, isTrue);
    });

    testWidgets('a repeat pages on from a card that has yet to build', (
      tester,
    ) async {
      await pumpGrid(tester);
      built.value = false;
      page(tester, 1, 1);
      await tester.pump();
      await tester.pump();
      page(tester, 1, 1);
      await tester.pump();
      built.value = true;
      await tester.pump();
      await tester.pump();
      expect(nodes[41].hasPrimaryFocus, isTrue);

      // The card passed over must not claim focus when it does get built.
      page(tester, 41, -1);
      page(tester, 41, -1);
      await tester.pump();
      await tester.pump();
      expect(nodes[1].hasPrimaryFocus, isTrue);
    });

    testWidgets('a repeat looks its card up in the list as it is by then', (
      tester,
    ) async {
      await pumpGrid(tester);
      void pageOver(List<FocusNode> loaded) => pageGrid(
        tester.element(find.byType(GridView)),
        controller: controller,
        geometry: geometry,
        fromIndex: 1,
        direction: 1,
        itemCount: loaded.length,
        focusNodeFor: (i) => loaded[i],
      );
      pageOver(nodes.sublist(0, 30));
      // More arrive before the page lands.
      pageOver(nodes);
      await tester.pump();
      expect(tester.takeException(), isNull);
      expect(nodes[41].hasPrimaryFocus, isTrue);
    });

    testWidgets('moving focus elsewhere drops a page still landing', (
      tester,
    ) async {
      await pumpGrid(tester);
      // The row just above stays built, as the grid keeps some off screen.
      nodes[17].requestFocus();
      await tester.pump();
      built.value = false;
      page(tester, 17, 1);
      await tester.pump();
      nodes[18].requestFocus();
      await tester.pump();
      built.value = true;
      await tester.pump();
      await tester.pump();
      expect(nodes[18].hasPrimaryFocus, isTrue);
    });

    testWidgets('moving to the header before the page draws drops it', (
      tester,
    ) async {
      await pumpGrid(tester);
      page(tester, 1, 1);
      header.requestFocus();
      await tester.pump();
      await tester.pump();
      expect(header.hasPrimaryFocus, isTrue);
    });

    testWidgets('a card that takes too long to build never takes focus', (
      tester,
    ) async {
      await pumpGrid(tester);
      built.value = false;
      page(tester, 1, 1);
      for (var i = 0; i < 70; i++) {
        await tester.pump(const Duration(milliseconds: 16));
      }
      built.value = true;
      await tester.pump();
      await tester.pump();
      expect(nodes[21].hasFocus, isFalse);
    });

    testWidgets('each press gets the full wait for its card', (tester) async {
      await pumpGrid(tester);
      built.value = false;
      for (var press = 0; press < 2; press++) {
        page(tester, 1, 1);
        for (var i = 0; i < 40; i++) {
          await tester.pump(const Duration(milliseconds: 16));
        }
      }
      built.value = true;
      await tester.pump();
      await tester.pump();
      expect(nodes[41].hasPrimaryFocus, isTrue);
    });

    testWidgets('a press from another card replaces the page it dropped', (
      tester,
    ) async {
      await pumpGrid(tester);
      nodes[17].requestFocus();
      await tester.pump();
      page(tester, 17, 1);
      nodes[18].requestFocus();
      await tester.idle();
      page(tester, 18, 1);
      await tester.pump();
      expect(nodes[38].hasPrimaryFocus, isTrue);
    });

    testWidgets('a press after the list is replaced starts from its own card', (
      tester,
    ) async {
      await pumpGrid(tester);
      var replaced = false;
      pageGrid(
        tester.element(find.byType(GridView)),
        controller: controller,
        geometry: geometry,
        fromIndex: 1,
        direction: 1,
        itemCount: nodes.length,
        focusNodeFor: (i) => replaced ? null : nodes[i],
      );
      replaced = true;
      controller.jumpTo(0);
      page(tester, 1, 1);
      await tester.pump();
      expect(nodes[21].hasPrimaryFocus, isTrue);
    });

    testWidgets('a page is dropped when its list is gone', (tester) async {
      await pumpGrid(tester);
      pageGrid(
        tester.element(find.byType(GridView)),
        controller: controller,
        geometry: geometry,
        fromIndex: 1,
        direction: 1,
        itemCount: nodes.length,
        focusNodeFor: (_) => null,
      );
      await tester.pump();
      expect(nodes[21].hasFocus, isFalse);
      controller.jumpTo(0);
      await tester.pump();
      expect(page(tester, 1, 1), isTrue);
      await tester.pump();
      expect(nodes[21].hasPrimaryFocus, isTrue, reason: 'nothing left over');
    });

    testWidgets('paging back to the focused card leaves nothing behind', (
      tester,
    ) async {
      await pumpGrid(tester);
      page(tester, 1, 1);
      page(tester, 1, -1);
      await tester.pump();
      expect(nodes[1].hasPrimaryFocus, isTrue);
      expect(takePagedFocus(nodes[1]), isFalse);
    });

    testWidgets('the paged-to card reports its focus came from paging', (
      tester,
    ) async {
      await pumpGrid(tester);
      page(tester, 1, 1);
      await tester.pump();
      expect(takePagedFocus(nodes[21]), isTrue);
      expect(takePagedFocus(nodes[21]), isFalse);
    });
  });
}
