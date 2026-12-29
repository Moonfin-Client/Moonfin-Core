import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/preference/preference_constants.dart' hide AppTheme;
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/browse/library_browse_screen.dart';

import 'library_multi_select_harness.dart';

/// Kids Mode leaves a library to look through and open, with nothing to select.
void main() {
  setUp(() => setUpLibrary(FakeServer('a')));
  tearDown(tearDownLibrary);

  Future<void> setKidsMode(bool on) async {
    await prefs.set(UserPreferences.kidsModeEnabled, on);
    expect(prefs.get(UserPreferences.kidsModeEnabled), on);
  }

  final headerButton = find.byIcon(Icons.checklist);
  final menu = find.text('Mark as Watched');

  void expectNothingSelected() {
    expect(bar, findsNothing);
    expect(marks, findsNothing);
  }

  for (final layout in Layout.values) {
    for (final style in LibraryStyle.values) {
      testWidgets('the ${style.name} header on a ${layout.name} has no button', (
        tester,
      ) async {
        await setKidsMode(true);
        await pumpLibrary(tester, layout, style: style);

        expect(card('Title 1'), findsOneWidget);
        expect(headerButton, findsNothing);
        expect(tester.takeException(), isNull);
      });
    }
  }

  testWidgets('a long press on a phone opens the menu, and a tap the card', (
    tester,
  ) async {
    await setKidsMode(true);
    await pumpLibrary(tester, Layout.phone);

    await tester.longPress(card('Title 1'));
    await settle(tester);
    expect(menu, findsOneWidget);
    expect(find.text('Select'), findsNothing);
    expectNothingSelected();
    await backAsPopRoute(tester);

    await tapCard(tester, 'Title 1');
    expect(opened, findsOneWidget);
  });

  testWidgets('a right click on a desktop has no Select, Ctrl+A does nothing '
      'and Ctrl+click opens', (tester) async {
    await setKidsMode(true);
    await pumpLibrary(tester, Layout.desktop);

    await rightClick(tester, card('Title 1'));
    expect(menu, findsOneWidget);
    expect(find.text('Select'), findsNothing);
    await pressEsc(tester);
    expect(menu, findsNothing);

    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyA);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await settle(tester);
    expectNothingSelected();

    await clickHolding(
      tester,
      LogicalKeyboardKey.controlLeft,
      card('Title 1'),
    );
    expect(opened, findsOneWidget);
  });

  testWidgets('a held OK on a TV opens the menu without Select', (
    tester,
  ) async {
    await setKidsMode(true);
    await pumpLibrary(tester, Layout.tv);
    await focusCard(tester);

    await tester.sendKeyDownEvent(LogicalKeyboardKey.select);
    await tester.pump(const Duration(milliseconds: 600));
    await tester.sendKeyUpEvent(LogicalKeyboardKey.select);
    await settle(tester);
    expect(menu, findsOneWidget);
    expect(find.text('Select'), findsNothing);
    expectNothingSelected();
  });

  for (final layout in Layout.values) {
    testWidgets('turned on from a page on top it ends the mode on a '
        '${layout.name}, and that page keeps the focus', (tester) async {
      await pumpLibrary(tester, layout);
      if (layout == Layout.tv) await focusCard(tester, index: 1);
      await tapHeaderButton(tester);
      await tapCard(tester, 'Title 0');
      expect(selectedCards(tester), {'Title 0'});
      if (layout == Layout.tv) {
        await press(tester, LogicalKeyboardKey.arrowUp);
        expect(focusLabel, startsWith('library_selection:'));
      }

      final onTop = FocusNode(debugLabel: 'settings');
      addTearDown(onTop.dispose);
      final navigator = Navigator.of(tester.element(card('Title 0')));
      navigator.push(
        MaterialPageRoute<void>(
          builder: (_) => Focus(
            focusNode: onTop,
            autofocus: true,
            child: const Text('settings'),
          ),
        ),
      );
      await settle(tester);
      expect(focusLabel, 'settings');
      await setKidsMode(true);
      await settle(tester);
      expect(focusLabel, 'settings');

      await backAsPopRoute(tester);
      expect(find.text('settings'), findsNothing);
      expectNothingSelected();
      expect(headerButton, findsNothing);
      expect(card('Title 0'), findsOneWidget);
      if (layout == Layout.tv) expect(focusLabel, 'grid_item:1');

      await setKidsMode(false);
      await settle(tester);
      expect(headerButton, findsOneWidget);
      expectNothingSelected();
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('the settings preview still draws the button and selects '
      'nothing', (tester) async {
    await setKidsMode(true);
    await pumpLibrary(
      tester,
      Layout.desktop,
      screen: const LibraryBrowseScreen(
        libraryId: 'lib-1',
        previewStyle: LibraryStyle.classic,
      ),
    );

    await tapHeaderButton(tester);
    expectNothingSelected();
  });
}
