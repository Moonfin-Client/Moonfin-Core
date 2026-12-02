import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/widgets/focus/hub_focus_memory.dart';
import 'package:moonfin/ui/widgets/focus/locked_focus_row.dart';
import 'package:moonfin/ui/widgets/focus/row_glide.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late RowGlide glide;
  late FocusNode node;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    glide = RowGlide(UserPreferences(store))..growth = 80;
    HubFocusMemory.set('glide', 0);
  });

  tearDown(() => glide.dispose());

  Future<void> pumpRow(
    WidgetTester tester, {
    bool focus = true,
    bool glided = true,
    bool newNode = true,
  }) async {
    tester.view.physicalSize = const Size(400, 200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    if (newNode) {
      node = FocusNode();
      addTearDown(node.dispose);
    }
    await tester.pumpWidget(
      MaterialApp(
        home: LockedFocusRow<int>(
          items: List.generate(30, (i) => i),
          hubKey: 'glide',
          itemExtent: 40,
          height: 40,
          focusNode: node,
          glide: glided ? glide : null,
          itemBuilder: (context, item, index, isFocused) => ListenableBuilder(
            listenable: glide,
            builder: (context, _) => SizedBox(
              key: ValueKey('card-$index'),
              width: 40 + 80 * glide.openness(index),
              height: 40,
            ),
          ),
        ),
      ),
    );
    if (focus) node.requestFocus();
    await tester.pumpAndSettle();
  }

  Rect card(WidgetTester tester, int index) =>
      tester.getRect(find.byKey(ValueKey('card-$index')));

  testWidgets('presses park the grown card at the start of the row', (
    tester,
  ) async {
    await pumpRow(tester);
    expect(card(tester, 0).width, 120);

    for (var i = 0; i < 5; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump(const Duration(milliseconds: 60));
    }
    await tester.pumpAndSettle();

    expect(card(tester, 5).left, 0);
    expect(card(tester, 5).width, 120);
    expect(card(tester, 6).width, 40);
  });

  testWidgets('holding a direction folds the row until the key comes up', (
    tester,
  ) async {
    await pumpRow(tester);

    await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);
    for (var i = 0; i < 4; i++) {
      await tester.sendKeyRepeatEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump(const Duration(milliseconds: 50));
    }
    await tester.pumpAndSettle();
    expect(card(tester, 5).left, 0);
    expect(card(tester, 5).width, 40);

    await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(card(tester, 5).left, 0);
    expect(card(tester, 5).width, 120);
  });

  testWidgets('a card only grows while its row has focus', (tester) async {
    await pumpRow(tester);
    node.unfocus();
    await tester.pumpAndSettle();
    expect(card(tester, 0).width, 40);

    node.requestFocus();
    await tester.pumpAndSettle();
    expect(card(tester, 0).width, 120);
  });

  testWidgets('a row built again without focus starts folded', (tester) async {
    await pumpRow(tester);
    expect(card(tester, 0).width, 120);

    await tester.pumpWidget(const SizedBox());
    await pumpRow(tester, focus: false);
    expect(card(tester, 0).width, 40);

    node.requestFocus();
    await tester.pumpAndSettle();
    expect(card(tester, 0).width, 120);
  });

  testWidgets('a row built again mid catch-up does not jump', (tester) async {
    HubFocusMemory.set('glide', 10);
    await pumpRow(tester);
    final scroll = tester.state<ScrollableState>(find.byType(Scrollable));
    expect(scroll.position.pixels, 400);

    // A wheel scroll moves the row, then losing focus starts the catch-up.
    scroll.position.jumpTo(0);
    node.unfocus();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 16));

    await tester.pumpWidget(const SizedBox());
    await pumpRow(tester, focus: false);
    node.requestFocus();
    await tester.pump();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 16));
    final rebuilt = tester.state<ScrollableState>(find.byType(Scrollable));
    expect(rebuilt.position.pixels, lessThan(100));
    await tester.pumpAndSettle();
    expect(rebuilt.position.pixels, 400);
  });

  testWidgets('a focused row grows its card when it gets a glide', (
    tester,
  ) async {
    await pumpRow(tester, glided: false);
    expect(card(tester, 0).width, 40);

    await pumpRow(tester, focus: false, newNode: false);
    await tester.pumpAndSettle();
    expect(card(tester, 0).width, 120);
  });

  testWidgets('a row that gets its glide back without focus is folded', (
    tester,
  ) async {
    await pumpRow(tester);
    expect(card(tester, 0).width, 120);

    await pumpRow(tester, focus: false, glided: false, newNode: false);
    node.unfocus();
    await tester.pumpAndSettle();
    await pumpRow(tester, focus: false, newNode: false);
    expect(card(tester, 0).width, 40);
  });
}
