import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/services/item_membership_service.dart';
import 'package:moonfin/preference/preference_constants.dart' hide AppTheme;
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/widgets/media_card.dart';

import 'library_multi_select_harness.dart';

void main() {
  tearDown(tearDownLibrary);

  Future<void> open(
    WidgetTester tester,
    Layout layout, {
    int total = 12,
    bool grouped = true,
    LibraryGroupBy groupBy = LibraryGroupBy.none,
    LibraryScrollDirection direction = LibraryScrollDirection.vertical,
  }) async {
    await setUpLibrary(FakeServer('a', total: total));
    await prefs.set(UserPreferences.groupItemsIntoCollections, grouped);
    await prefs.set(UserPreferences.libraryGroupBy('lib-1'), groupBy);
    await prefs.set(
      UserPreferences.libraryScrollDirection('lib-1'),
      direction,
    );
    await pumpLibrary(tester, layout);
    server.itemsApi.pages.clear();
  }

  Future<void> pickFromMenu(
    WidgetTester tester,
    String action,
    String target,
  ) async {
    await tester.tap(find.text(action));
    await settle(tester);
    await tester.tap(find.text(target));
    await settle(tester);
    await settle(tester);
  }

  /// Changes My Collection the way a detail page over the library does.
  void changeOnTop({String? add, String? remove}) {
    if (add != null) {
      server.itemsApi.members.add(add);
      ItemMembershipService.instance.notifyItemAddedToCollection('a', 'col-1', [
        add,
      ]);
    }
    if (remove != null) {
      server.itemsApi.members.remove(remove);
      ItemMembershipService.instance.notifyItemRemovedFromCollection(
        'a',
        'col-1',
        remove,
      );
    }
  }

  Future<void> closeTop(WidgetTester tester) async {
    router.pop();
    await settle(tester);
    await settle(tester);
  }

  /// The title of the card the focus is on.
  String? focusedTitle() => FocusManager.instance.primaryFocus?.context
      ?.findAncestorWidgetOfExactType<MediaCard>()
      ?.title;

  final collection = card('My Collection');

  testWidgets('adding from the selection bar loads the list once, with the '
      'collection in place of its titles', (tester) async {
    await open(tester, Layout.phone);
    await tester.longPress(card('Title 0'));
    await settle(tester);
    await tapCard(tester, 'Title 2');

    await tapBar(tester, Icons.collections_bookmark);
    await answer(tester);
    await tester.tap(find.text('My Collection'));
    await settle(tester);
    await settle(tester);

    expect(server.itemsApi.pages, [0]);
    expect(card('Title 0'), findsNothing);
    expect(card('Title 2'), findsNothing);
    expect(card('Title 1'), findsOneWidget);
    expect(collection, findsOneWidget);
    expect(bar, findsNothing);
  });

  testWidgets("so does a card's own menu", (tester) async {
    await open(tester, Layout.desktop);
    await rightClick(tester, card('Title 1'));
    await pickFromMenu(tester, 'Add to Collection', 'My Collection');

    expect(server.itemsApi.pages, [0]);
    expect(card('Title 1'), findsNothing);
    expect(collection, findsOneWidget);
  });

  testWidgets('a playlist changes nothing in the list', (tester) async {
    await open(tester, Layout.desktop);
    await rightClick(tester, card('Title 1'));
    await pickFromMenu(tester, 'Add to Playlist', 'My Playlist');

    expect(server.itemsApi.added, hasLength(1));
    expect(server.itemsApi.pages, isEmpty);
  });

  testWidgets('neither does a collection while titles aren\'t grouped', (
    tester,
  ) async {
    await open(tester, Layout.desktop, grouped: false);
    await rightClick(tester, card('Title 1'));
    await pickFromMenu(tester, 'Add to Collection', 'My Collection');

    expect(server.itemsApi.added, hasLength(1));
    expect(server.itemsApi.pages, isEmpty);
    expect(card('Title 1'), findsOneWidget);
  });

  testWidgets('a change on a page over the library waits until that closes', (
    tester,
  ) async {
    await open(tester, Layout.desktop);
    await tapCard(tester, 'Title 1');
    expect(opened, findsOneWidget);
    changeOnTop(add: 'm1');
    changeOnTop(add: 'm3');
    await settle(tester);
    expect(server.itemsApi.pages, isEmpty);

    await closeTop(tester);
    expect(server.itemsApi.pages, [0]);
    expect(card('Title 1'), findsNothing);
    expect(collection, findsOneWidget);

    await tapCard(tester, 'Title 2');
    changeOnTop(remove: 'm1');
    await closeTop(tester);
    expect(server.itemsApi.pages, [0, 0]);
    expect(card('Title 1'), findsOneWidget);

    await tapCard(tester, 'Title 2');
    await closeTop(tester);
    expect(server.itemsApi.pages, [0, 0]);
  });

  testWidgets('a list scrolled past its first page comes back as far and '
      'stays where it was', (tester) async {
    await open(tester, Layout.desktop, total: 700);
    final scroll = Scrollable.of(tester.element(card('Title 1'))).position;
    scroll.jumpTo(scroll.maxScrollExtent);
    await settle(tester);
    expect(server.itemsApi.pages, [300]);
    scroll.jumpTo(scroll.maxScrollExtent - 700);
    await settle(tester);
    server.itemsApi.pages.clear();
    final at = scroll.pixels;
    final before = tester
        .widgetList<MediaCard>(find.byType(MediaCard))
        .map((card) => card.title)
        .toSet();

    changeOnTop(add: 'm1');
    await settle(tester);
    await settle(tester);

    expect(server.itemsApi.pages, [0]);
    expect(scroll.pixels, at);
    final after = tester
        .widgetList<MediaCard>(find.byType(MediaCard))
        .map((card) => card.title)
        .toSet();
    expect(after.intersection(before), isNotEmpty);
  });

  for (final layout in [Layout.desktop, Layout.tv]) {
    testWidgets('on a ${layout.name} the focus stays outside the grid when it '
        'went there from a card', (tester) async {
      await open(tester, layout);
      await focusCard(tester);
      final control = layout == Layout.tv
          ? Focus.of(tester.element(find.byIcon(Icons.checklist)))
          : tester
                .widget<EditableText>(find.byType(EditableText).first)
                .focusNode;
      control.requestFocus();
      await settle(tester);
      expect(control.hasFocus, isTrue);

      changeOnTop(add: 'm1');
      await settle(tester);
      await settle(tester);
      expect(server.itemsApi.pages, [0]);
      expect(card('Title 1'), findsNothing);
      expect(control.hasFocus, isTrue);
    });
  }

  group('on a TV', () {
    for (final direction in LibraryScrollDirection.values) {
      testWidgets('the remote stays on its card when titles before it go, '
          '${direction.name}', (tester) async {
        await open(tester, Layout.tv, total: 60, direction: direction);
        await focusCard(tester);
        for (var i = 0; i < 6; i++) {
          await press(tester, LogicalKeyboardKey.arrowDown);
          await press(tester, LogicalKeyboardKey.arrowRight);
        }
        final title = focusedTitle();
        expect(title, isNotNull);
        final at = tester.getCenter(card(title!));

        for (var i = 0; i < 3; i++) {
          server.itemsApi.members.add('m$i');
        }
        await press(tester, LogicalKeyboardKey.select);
        expect(opened, findsOneWidget);
        changeOnTop(add: 'm0');
        await closeTop(tester);

        expect(server.itemsApi.pages, [0]);
        expect(focusedTitle(), title);
        // The sideways grid is still at its start, so it has no room to move.
        if (direction == LibraryScrollDirection.vertical) {
          expect(tester.getCenter(card(title)).dy, closeTo(at.dy, 1));
        }
        expect(card(title).hitTestable(), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }

    // The first group holds only titles 10 and 11.
    for (final (name, groupBy, direction, gone, next) in [
      (
        'a plain grid',
        LibraryGroupBy.none,
        LibraryScrollDirection.vertical,
        'Title 1',
        'Title 2',
      ),
      (
        'group tabs',
        LibraryGroupBy.decade,
        LibraryScrollDirection.vertical,
        'Title 11',
        'Title 10',
      ),
      (
        'sideways groups',
        LibraryGroupBy.decade,
        LibraryScrollDirection.horizontal,
        'Title 11',
        'Title 0',
      ),
    ]) {
      testWidgets('the card next to one that went takes over in $name', (
        tester,
      ) async {
        await open(tester, Layout.tv, groupBy: groupBy, direction: direction);
        await focusCard(tester);
        await press(tester, LogicalKeyboardKey.arrowRight);
        expect(focusedTitle(), gone);

        await press(tester, LogicalKeyboardKey.contextMenu);
        await pickFromMenu(tester, 'Add to Collection', 'My Collection');

        expect(server.itemsApi.pages, [0]);
        expect(card(gone), findsNothing);
        expect(focusedTitle(), next);
      });
    }

    testWidgets('nothing left but the collection puts the remote on it', (
      tester,
    ) async {
      await open(tester, Layout.tv, total: 2);
      await tapHeaderButton(tester);
      await focusCard(tester);
      await press(tester, LogicalKeyboardKey.arrowUp);
      await press(tester, LogicalKeyboardKey.select);
      await tapBar(tester, Icons.collections_bookmark);
      await answer(tester);
      await tester.tap(find.text('My Collection'));
      await settle(tester);
      await settle(tester);

      expect(server.itemsApi.pages, [0]);
      expect(bar, findsNothing);
      expect(focusedTitle(), 'My Collection');
    });
  });
}
