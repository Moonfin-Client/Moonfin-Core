import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/widgets/focus/hub_focus_memory.dart';
import 'package:moonfin/ui/widgets/focus/locked_focus_row.dart';

void main() {
  late FocusNode node;
  final rowKey = GlobalKey<LockedFocusRowState<String>>();

  setUp(() {
    node = FocusNode();
    HubFocusMemory.clearAll();
  });

  tearDown(() {
    node.dispose();
    HubFocusMemory.clearAll();
  });

  Widget row() => MaterialApp(
    home: LockedFocusRow<String>(
      key: rowKey,
      items: [for (var i = 0; i < 30; i++) 'e$i'],
      hubKey: 'row',
      itemExtent: 40,
      itemSpacing: 0,
      height: 40,
      focusNode: node,
      itemBuilder: (context, item, index, isFocused) =>
          SizedBox(width: 40, child: Text(item)),
    ),
  );

  testWidgets('a place remembered after the row was built is shown, and is '
      'where focus lands when it enters directly', (tester) async {
    await tester.pumpWidget(row());
    // Next up arrives after the row read its place.
    HubFocusMemory.set('row', 3);
    rowKey.currentState!.showFromMemory();
    await tester.pump();
    expect(node.hasFocus, isFalse);
    expect(
      tester.state<ScrollableState>(find.byType(Scrollable)).position.pixels,
      120,
    );

    node.requestFocus();
    await tester.pump();
    expect(rowKey.currentState!.focusedIndex, 3);
  });

  testWidgets('a row with focus keeps its own place', (tester) async {
    await tester.pumpWidget(row());
    node.requestFocus();
    await tester.pump();
    HubFocusMemory.set('row', 4);
    rowKey.currentState!.showFromMemory();
    await tester.pump();
    expect(rowKey.currentState!.focusedIndex, 0);
  });
}
