import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/widgets/scroll_gutter.dart';

void main() {
  Future<ScrollController> pump(
    WidgetTester tester,
    VoidCallback onTap, {
    VoidCallback? onLongPress,
    double right = 80,
  }) async {
    final controller = ScrollController();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ScrollGutter(
            left: 0,
            right: right,
            child: ListView.builder(
              controller: controller,
              itemCount: 50,
              itemBuilder: (_, i) => ListTile(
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

  testWidgets('a tap on the last pixel of a row reaches it', (tester) async {
    var taps = 0;
    await pump(tester, () => taps++, right: 0);
    final width = tester.getSize(find.byType(Scaffold)).width;
    await tester.tapAt(Offset(width - 0.5, 100));
    await tester.pumpAndSettle();
    expect(taps, 1);
  });

  testWidgets('a right gutter drag scrolls the list beside it in RTL', (
    tester,
  ) async {
    final first = ScrollController();
    final second = ScrollController();
    Widget list(ScrollController c) => ListView.builder(
      controller: c,
      itemCount: 50,
      itemBuilder: (_, i) => SizedBox(height: 56, child: Text('Row $i')),
    );
    await tester.pumpWidget(
      MaterialApp(
        home: Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            body: ScrollGutter(
              left: 0,
              right: 100,
              child: Row(
                children: [
                  Expanded(child: list(first)),
                  Expanded(child: list(second)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    final width = tester.getSize(find.byType(Scaffold)).width;
    await tester.dragFrom(Offset(width - 50, 400), const Offset(0, -300));
    await tester.pumpAndSettle();
    expect(tester.getRect(find.byType(ListView).first).right, width - 100);
    expect(first.offset, greaterThan(0));
    expect(second.offset, 0);
  });

  testWidgets('a drag in a side inset scrolls a list inside the safe area', (
    tester,
  ) async {
    final controller = ScrollController();
    await tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: const MediaQueryData(padding: EdgeInsets.only(right: 80)),
          child: Scaffold(
            body: ScrollGutterSafeArea(
              child: ListView.builder(
                controller: controller,
                itemCount: 50,
                itemBuilder: (_, i) => ListTile(title: Text('Row $i')),
              ),
            ),
          ),
        ),
      ),
    );
    final width = tester.getSize(find.byType(Scaffold)).width;
    expect(tester.getRect(find.byType(ListView)).right, width - 80);
    await tester.dragFrom(Offset(width - 40, 400), const Offset(0, -300));
    await tester.pumpAndSettle();
    expect(controller.offset, greaterThan(0));
  });
}
