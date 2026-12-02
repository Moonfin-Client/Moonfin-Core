import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/widgets/navigation_layout.dart';
import 'package:moonfin/ui/widgets/quick_return_wrapper.dart';

import 'bottom_nav/bottom_nav_fakes.dart';

Widget _list(ScrollController controller, String label) => ListView.builder(
  controller: controller,
  itemCount: 100,
  itemBuilder: (_, i) => SizedBox(height: 60, child: Text('$label $i')),
);

Future<void> _tapStatusBar(WidgetTester tester) =>
    tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      SystemChannels.statusBar.name,
      SystemChannels.statusBar.codec.encodeMethodCall(
        const MethodCall('handleScrollToTop'),
      ),
      (_) {},
    );

void main() {
  setUp(setUpBottomNav);
  tearDown(tearDownBottomNav);

  testWidgets('a status-bar tap returns every list on the page', (
    tester,
  ) async {
    usePhoneView(tester);
    final list = ScrollController();
    final pane = ScrollController();
    addTearDown(list.dispose);
    addTearDown(pane.dispose);
    await tester.pumpWidget(
      bottomNavApp(
        child: Row(
          children: [
            Expanded(child: _list(list, 'list')),
            Expanded(child: _list(pane, 'pane')),
          ],
        ),
      ),
    );
    await tester.pump();

    await tester.drag(find.text('list 3'), const Offset(0, -400));
    await tester.drag(find.text('pane 3'), const Offset(0, -400));
    await tester.pumpAndSettle();
    expect(list.offset, greaterThan(0));
    expect(pane.offset, greaterThan(0));

    await _tapStatusBar(tester);
    await tester.pumpAndSettle();
    expect(list.offset, 0);
    expect(pane.offset, 0);
  });

  testWidgets('a re-tapped tab reports whether anything moved', (tester) async {
    usePhoneView(tester);
    final list = ScrollController();
    addTearDown(list.dispose);
    await tester.pumpWidget(bottomNavApp(child: _list(list, 'list')));
    await tester.pump();
    final context = tester.element(find.byType(ListView));

    expect(NavigationLayout.scrollContentToTop(context), isFalse);
    await tester.drag(find.text('list 3'), const Offset(0, -400));
    await tester.pumpAndSettle();
    expect(NavigationLayout.scrollContentToTop(context), isTrue);
    await tester.pumpAndSettle();
    expect(list.offset, 0);
  });

  testWidgets('Quick Return under a layout handles a status-bar tap once', (
    tester,
  ) async {
    usePhoneView(tester);
    final isAtStart = ValueNotifier(false);
    addTearDown(isAtStart.dispose);
    var returned = 0;
    await tester.pumpWidget(
      bottomNavApp(
        child: QuickReturnWrapper(
          isAtStart: isAtStart,
          onReturn: () => returned++,
          child: const SizedBox.expand(),
        ),
      ),
    );
    await tester.pump();

    await _tapStatusBar(tester);
    await tester.pumpAndSettle();
    expect(returned, 1);
  });

  testWidgets('Quick Return and a sibling list both return, once each', (
    tester,
  ) async {
    usePhoneView(tester);
    final list = ScrollController();
    final pane = ScrollController();
    addTearDown(list.dispose);
    addTearDown(pane.dispose);
    var returned = 0;
    await tester.pumpWidget(
      bottomNavApp(
        child: Row(
          children: [
            Expanded(
              child: QuickReturnWrapper(
                scrollController: list,
                onReturn: () => returned++,
                child: _list(list, 'list'),
              ),
            ),
            Expanded(child: _list(pane, 'pane')),
          ],
        ),
      ),
    );
    await tester.pump();

    await tester.drag(find.text('list 3'), const Offset(0, -400));
    await tester.drag(find.text('pane 3'), const Offset(0, -400));
    await tester.pumpAndSettle();
    expect(list.offset, greaterThan(0));
    expect(pane.offset, greaterThan(0));

    await _tapStatusBar(tester);
    await tester.pumpAndSettle();
    expect(list.offset, 0);
    expect(pane.offset, 0);
    expect(returned, 1);
  });

  testWidgets('a list still flinging returns to the top', (tester) async {
    usePhoneView(tester);
    final list = ScrollController();
    addTearDown(list.dispose);
    await tester.pumpWidget(bottomNavApp(child: _list(list, 'list')));
    await tester.pump();

    await tester.fling(find.text('list 3'), const Offset(0, -400), 3000);
    await tester.pump(const Duration(milliseconds: 50));
    expect(list.position.isScrollingNotifier.value, isTrue);

    await _tapStatusBar(tester);
    await tester.pumpAndSettle();
    expect(list.offset, 0);
  });
}
