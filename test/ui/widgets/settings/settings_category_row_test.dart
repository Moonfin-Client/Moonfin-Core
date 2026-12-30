import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/widgets/settings/settings_category_row.dart';

void main() {
  group('categoriesInView', () {
    // Two names and the gap between them fit in 202.
    final widths = List.filled(5, 100.0);

    test('moves no further than it takes to fit the shown name', () {
      expect(categoriesInView(widths, 202, first: 0, show: 1), (
        first: 0,
        last: 1,
      ));
      expect(categoriesInView(widths, 202, first: 0, show: 3), (
        first: 2,
        last: 3,
      ));
      expect(categoriesInView(widths, 202, first: 2, show: 1), (
        first: 1,
        last: 2,
      ));
    });

    test('never starts past the last full row', () {
      expect(categoriesInView(widths, 202, first: 4), (first: 3, last: 4));
      expect(categoriesInView(widths, 1000, first: 4), (first: 0, last: 4));
    });

    test('a name wider than the row still gets one to itself', () {
      expect(categoriesInView(widths, 50, first: 0, show: 2), (
        first: 2,
        last: 2,
      ));
    });
  });

  group('SettingsCategoryRow', () {
    const names = ['One', 'Two', 'Three', 'Four', 'Five', 'Six', 'Seven'];
    late FocusNode node;
    late List<String> left;
    late int selected;

    setUp(() {
      node = FocusNode();
      left = [];
      selected = 0;
    });
    tearDown(() => node.dispose());

    Future<void> pumpRow(WidgetTester tester) => tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 320,
              child: StatefulBuilder(
                builder: (context, setState) => SettingsCategoryRow(
                  labels: names,
                  selectedIndex: selected,
                  focusNode: node,
                  onChanged: (index) => setState(() => selected = index),
                  onExitEnd: () => left.add('end'),
                  onVerticalNavigation: (up) => left.add(up ? 'up' : 'down'),
                ),
              ),
            ),
          ),
        ),
      ),
    );

    testWidgets('a remote reaches every name and leaves past the last', (
      tester,
    ) async {
      await pumpRow(tester);
      node.requestFocus();
      await tester.pump();
      for (var i = 0; i < names.length; i++) {
        expect(selected, i);
        expect(find.text(names[i]), findsOneWidget);
        expect(node.hasPrimaryFocus, isTrue);
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
        await tester.pump();
      }
      expect(selected, names.length - 1);
      expect(left, ['end']);

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      expect(left, ['end', 'up', 'down', 'down']);
    });

    testWidgets('presses that land inside one frame all count', (tester) async {
      await pumpRow(tester);
      node.requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(selected, 3);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      expect(selected, 1);
    });

    testWidgets('the arrows page through the names and leave the rest alone', (
      tester,
    ) async {
      await pumpRow(tester);
      node.requestFocus();
      await tester.pump();
      expect(find.text(names.last), findsNothing);

      final seen = <String>{};
      void look() => seen.addAll(
        names.where((name) => find.text(name).evaluate().isNotEmpty),
      );
      look();
      for (var i = 0; i < names.length; i++) {
        await tester.tap(find.byIcon(Icons.chevron_right));
        await tester.pump();
        look();
      }
      expect(seen, names.toSet());
      expect(find.text(names.last), findsOneWidget);
      expect(selected, 0);
      expect(node.hasPrimaryFocus, isTrue);

      for (var i = 0; i < names.length; i++) {
        await tester.tap(find.byIcon(Icons.chevron_left));
        await tester.pump();
      }
      expect(find.text(names.first), findsOneWidget);
    });
  });
}
