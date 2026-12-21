import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/widgets/scroll_gutter.dart';

void main() {
  Future<ScrollController> pump(
    WidgetTester tester,
    VoidCallback onTap, {
    VoidCallback? onLongPress,
  }) async {
    final controller = ScrollController();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ScrollGutter(
            left: 0,
            right: 80,
            child: ListView.builder(
              controller: controller,
              itemCount: 50,
              itemBuilder: (_, i) =>
                  ListTile(
                    title: Text('Row $i'),
                    onTap: onTap,
                    onLongPress: onLongPress,
                  ),
            ),
          ),
        ),
      ),
    );
    return controller;
  }

  testWidgets('a tap in the gutter does nothing', (tester) async {
    var taps = 0;
    await pump(tester, () => taps++);
    final width = tester.getSize(find.byType(Scaffold)).width;
    await tester.tapAt(Offset(width - 40, 100));
    await tester.pumpAndSettle();
    expect(taps, 0);
  });

  testWidgets('a long press in the gutter does nothing', (tester) async {
    var presses = 0;
    await pump(tester, () {}, onLongPress: () => presses++);
    final width = tester.getSize(find.byType(Scaffold)).width;
    await tester.longPressAt(Offset(width - 40, 100));
    await tester.pumpAndSettle();
    expect(presses, 0);
  });

  testWidgets('a tap on the list still reaches its row', (tester) async {
    var taps = 0;
    await pump(tester, () => taps++);
    await tester.tap(find.text('Row 1'));
    await tester.pumpAndSettle();
    expect(taps, 1);
  });

  testWidgets('a drag in the gutter scrolls the list', (tester) async {
    final controller = await pump(tester, () {});
    final width = tester.getSize(find.byType(Scaffold)).width;
    await tester.dragFrom(Offset(width - 40, 400), const Offset(0, -300));
    await tester.pumpAndSettle();
    expect(controller.offset, greaterThan(0));
  });
}
