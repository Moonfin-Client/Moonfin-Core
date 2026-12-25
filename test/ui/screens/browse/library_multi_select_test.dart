import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/utils/merged_copies.dart';
import 'package:moonfin/preference/preference_constants.dart' hide AppTheme;
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/browse/library_browse_screen.dart';
import 'package:moonfin/ui/widgets/media_card.dart';
import 'package:mocktail/mocktail.dart';
import 'package:server_core/server_core.dart' show ServerType;

import 'library_multi_select_harness.dart';

const _control = LogicalKeyboardKey.controlLeft;
const _shift = LogicalKeyboardKey.shiftLeft;

void main() {
  tearDown(tearDownLibrary);

  group('starting', () {
    setUp(() => setUpLibrary(FakeServer('a')));

    for (final layout in Layout.values) {
      for (final style in LibraryStyle.values) {
        testWidgets('the ${style.name} header on a ${layout.name} turns it on '
            'with nothing selected, and off again', (tester) async {
          await pumpLibrary(tester, layout, style: style);
          expect(bar, findsNothing);
          expect(marks, findsNothing);
          expect(find.byIcon(Icons.checklist), findsOneWidget);

          await tapHeaderButton(tester);
          expect(bar, findsOneWidget);
          expect(find.text('0 selected'), findsOneWidget);
          expect(marks, findsWidgets);
          expect(selectedCards(tester), isEmpty);

          await tapHeaderButton(tester);
          expect(bar, findsNothing);
          expect(marks, findsNothing);
          expect(tester.takeException(), isNull);
        });
      }
    }

    testWidgets('a finger\'s long press on a phone selects that card, with '
        'a buzz and no menu', (tester) async {
      final buzzes = <Object?>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'HapticFeedback.vibrate') {
            buzzes.add(call.arguments);
          }
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );
      await pumpLibrary(tester, Layout.phone);

      await tester.longPress(card('Title 1'));
      await settle(tester);

      expect(selectedCards(tester), {'Title 1'});
      expect(buzzes, ['HapticFeedbackType.mediumImpact']);
      expect(find.text('Mark as Watched'), findsNothing);
      expect(opened, findsNothing);
    });

    testWidgets('a right click, a held mouse button and the menu key on a '
        'phone still open the menu, without Select', (tester) async {
      await pumpLibrary(tester, Layout.phone);

      for (final open in [
        () => rightClick(tester, card('Title 1')),
        () => tester.longPress(card('Title 1'), kind: PointerDeviceKind.mouse),
        () async {
          await focusCard(tester);
          await tester.sendKeyEvent(LogicalKeyboardKey.contextMenu);
        },
      ]) {
        await open();
        await settle(tester);
        expect(find.text('Mark as Watched'), findsOneWidget);
        expect(find.text('Select'), findsNothing);
        expect(bar, findsNothing);
        await backAsPopRoute(tester);
        expect(find.text('Mark as Watched'), findsNothing);
      }
    });

    testWidgets('on a Mac it is Cmd+click', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      try {
        await pumpLibrary(tester, Layout.desktop);
        await clickHolding(
          tester,
          LogicalKeyboardKey.metaLeft,
          card('Title 2'),
        );
        expect(selectedCards(tester), {'Title 2'});
        await tapBar(tester, Icons.close);
        await clickHolding(tester, _control, card('Title 2'));
        expect(bar, findsNothing);
      } finally {
        debugDefaultTargetPlatformOverride = null;
      }
    });

    testWidgets('Ctrl+click on a desktop selects, a plain click opens', (
      tester,
    ) async {
      await pumpLibrary(tester, Layout.desktop);

      await clickHolding(tester, _control, card('Title 2'));
      expect(selectedCards(tester), {'Title 2'});
      expect(opened, findsNothing);

      await tapBar(tester, Icons.close);
      await tapCard(tester, 'Title 2');
      expect(opened, findsOneWidget);
    });

    testWidgets('Select in the right click menu selects that card', (
      tester,
    ) async {
      await pumpLibrary(tester, Layout.desktop);

      await rightClick(tester, card('Title 3'));
      await tester.tap(find.text('Select'));
      await settle(tester);

      expect(selectedCards(tester), {'Title 3'});
    });

    testWidgets('a held OK on a TV offers Select, which keeps the focus on '
        'the card', (tester) async {
      await pumpLibrary(tester, Layout.tv);
      await focusCard(tester);

      await tester.sendKeyDownEvent(LogicalKeyboardKey.select);
      await tester.pump(const Duration(milliseconds: 600));
      await tester.sendKeyUpEvent(LogicalKeyboardKey.select);
      await settle(tester);
      expect(find.text('Select'), findsOneWidget);
      await tester.tap(find.text('Select'));
      await settle(tester);

      expect(selectedCards(tester), {'Title 0'});
      expect(focusLabel, 'grid_item:0');
    });
  });

  group('selecting', () {
    setUp(() => setUpLibrary(FakeServer('a')));

    testWidgets('a tap toggles and never opens, and the last card off keeps '
        'the mode on', (tester) async {
      await pumpLibrary(tester, Layout.phone);
      await tester.longPress(card('Title 0'));
      await settle(tester);

      await tapCard(tester, 'Title 1');
      expect(selectedCards(tester), {'Title 0', 'Title 1'});
      expect(find.text('2 selected'), findsOneWidget);

      await tapCard(tester, 'Title 0');
      await tester.longPress(card('Title 1'));
      await settle(tester);
      expect(selectedCards(tester), isEmpty);
      expect(bar, findsOneWidget);
      expect(opened, findsNothing);
    });

    testWidgets('no menu opens over a card on a desktop or a TV', (
      tester,
    ) async {
      await pumpLibrary(tester, Layout.desktop);
      await clickHolding(tester, _control, card('Title 0'));

      await rightClick(tester, card('Title 1'));
      expect(find.text('Play'), findsNothing);
      expect(selectedCards(tester), {'Title 0'});
      await tapBar(tester, Icons.close);

      await pumpLibrary(tester, Layout.tv);
      await focusCard(tester);
      await tapHeaderButton(tester);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.select);
      await tester.pump(const Duration(milliseconds: 600));
      await tester.sendKeyUpEvent(LogicalKeyboardKey.select);
      await settle(tester);
      expect(find.text('Play'), findsNothing);
      expect(selectedCards(tester), isEmpty);

      await press(tester, LogicalKeyboardKey.select);
      expect(selectedCards(tester), {'Title 0'});
    });

    testWidgets('Shift+click takes the range from the card toggled last, in '
        'either direction', (tester) async {
      await pumpLibrary(tester, Layout.desktop);
      await clickHolding(tester, _control, card('Title 4'));

      await clickHolding(tester, _shift, card('Title 2'));
      expect(selectedCards(tester), {'Title 2', 'Title 3', 'Title 4'});

      await tapCard(tester, 'Title 6');
      await clickHolding(tester, _shift, card('Title 7'));
      expect(selectedCards(tester), {
        'Title 2',
        'Title 3',
        'Title 4',
        'Title 6',
        'Title 7',
      });
    });

    testWidgets('Ctrl+A selects everything, but not from the search field', (
      tester,
    ) async {
      await pumpLibrary(tester, Layout.desktop);
      Future<void> selectAll() async {
        await tester.sendKeyDownEvent(_control);
        await tester.sendKeyEvent(LogicalKeyboardKey.keyA);
        await tester.sendKeyUpEvent(_control);
        await settle(tester);
      }

      await selectAll();
      expect(bar, findsNothing, reason: 'only once selecting');

      await clickHolding(tester, _control, card('Title 0'));
      await tester.tap(find.byType(TextField));
      await settle(tester);
      await selectAll();
      expect(find.text('1 selected'), findsOneWidget);

      FocusManager.instance.primaryFocus!.unfocus();
      await settle(tester);
      await selectAll();
      expect(find.text('12 selected'), findsOneWidget);
    });

    testWidgets('a screen reader hears which cards are selected', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await pumpLibrary(tester, Layout.phone);
      await tester.longPress(card('Title 0'));
      await settle(tester);

      expect(
        tester.getSemantics(card('Title 0')),
        isSemantics(hasSelectedState: true, isSelected: true),
      );
      expect(
        tester.getSemantics(card('Title 1')),
        isSemantics(hasSelectedState: true, isSelected: false),
      );
      handle.dispose();
    });

    testWidgets('the menu button is there for exactly one card on a phone and '
        'opens its usual menu', (tester) async {
      await pumpLibrary(tester, Layout.phone);
      await tester.longPress(card('Title 0'));
      await settle(tester);
      expect(barButton(Icons.more_vert), findsOneWidget);

      await tapCard(tester, 'Title 1');
      expect(barButton(Icons.more_vert), findsNothing);

      await tapCard(tester, 'Title 0');
      await tapBar(tester, Icons.more_vert);
      expect(find.text('Mark as Watched'), findsOneWidget);
      expect(find.text('Add to Favorites'), findsOneWidget);
      expect(find.text('Select'), findsNothing);
      await backAsPopRoute(tester);
      expect(find.text('Add to Favorites'), findsNothing);
      expect(selectedCards(tester), {'Title 1'}, reason: 'only the menu closes');
    });

    testWidgets('the mark stays clear of every badge a card can have', (
      tester,
    ) async {
      await pumpLibrary(tester, Layout.phone);
      await tester.longPress(card('Title 0'));
      await settle(tester);

      final poster = tester.getRect(
        find.descendant(of: card('Title 0'), matching: find.byType(ClipRRect)).first,
      );
      final mark = tester.getRect(
        find.descendant(
          of: find.descendant(of: card('Title 0'), matching: marks),
          matching: find.byIcon(Icons.check_rounded),
        ),
      );
      expect((mark.center - poster.center).distance, lessThan(1));
    });
  });

  group('cards that can\'t be selected', () {
    testWidgets('an album list has no button, and a long press opens the '
        'menu', (tester) async {
      await setUpLibrary(
        FakeServer('a', type: 'MusicAlbum', collectionType: 'music'),
      );
      await pumpLibrary(tester, Layout.phone);
      expect(find.byIcon(Icons.checklist), findsNothing);

      await tester.longPress(card('Title 0'));
      await settle(tester);
      expect(find.text('Mark as Watched'), findsOneWidget);
      expect(bar, findsNothing);
    });

    testWidgets('one among movies keeps its tap and menu, and Select All and '
        'a range skip it', (tester) async {
      await setUpLibrary(
        FakeServer(
          'a',
          items: [
            fakeItem('m0', name: 'First'),
            fakeItem('p1', name: 'A Playlist', type: 'Playlist'),
            fakeItem('s1', name: 'Show', type: 'Series'),
            fakeItem('b1', name: 'Set', type: 'BoxSet'),
          ],
        ),
      );
      await pumpLibrary(tester, Layout.desktop);

      await clickHolding(tester, _control, card('First'));
      await clickHolding(tester, _shift, card('Set'));
      expect(selectedCards(tester), {'First', 'Show', 'Set'});
      await tapBar(tester, Icons.select_all);
      expect(find.text('3 selected'), findsOneWidget);

      await rightClick(tester, card('A Playlist'));
      expect(find.text('Select'), findsNothing);
      await tapCard(tester, 'A Playlist');
      expect(opened, findsOneWidget);
    });
  });

  group('Select All', () {
    testWidgets('loads the rest of the list first and shows it is working', (
      tester,
    ) async {
      await setUpLibrary(FakeServer('a', total: 200));
      await pumpLibrary(tester, Layout.phone);
      await tapHeaderButton(tester);
      expect(server.itemsApi.pages, [0]);

      await tester.ensureVisible(barButton(Icons.select_all));
      await tester.tap(barButton(Icons.select_all));
      await tester.pump(Duration.zero);
      await settle(tester);

      expect(server.itemsApi.pages.length, greaterThan(1));
      expect(find.text('200 selected'), findsOneWidget);
    });

    testWidgets('takes only what a search leaves', (tester) async {
      await setUpLibrary(FakeServer('a', total: 200));
      await pumpLibrary(tester, Layout.desktop);
      await tester.enterText(find.byType(TextField), 'Title 19');
      await tester.pump(const Duration(seconds: 1));
      await tapHeaderButton(tester);

      await tapBar(tester, Icons.select_all);

      // 19 and 190 to 199.
      expect(find.text('11 selected'), findsOneWidget);
    });

    testWidgets('says so when the rest can\'t load', (tester) async {
      await setUpLibrary(FakeServer('a', total: 200));
      await pumpLibrary(tester, Layout.phone);
      server.itemsApi.failsLater = true;
      await tapHeaderButton(tester);

      await tapBar(tester, Icons.select_all);

      expect(find.text('75 selected'), findsOneWidget);
      expect(
        find.text(
          "Couldn't load the whole list, so only what is loaded is selected",
        ),
        findsOneWidget,
      );
    });

    testWidgets('takes only the open group tab', (tester) async {
      await setUpLibrary(FakeServer('a', total: 12));
      await prefs.set(
        UserPreferences.libraryGroupBy('lib-1'),
        LibraryGroupBy.decade,
      );
      await pumpLibrary(tester, Layout.desktop);
      await tapHeaderButton(tester);

      // 2010 and 2011 come first, as the newest decade.
      await tapBar(tester, Icons.select_all);
      expect(find.text('2 selected'), findsOneWidget);

      await tester.tap(find.text('2000s (10)'));
      await settle(tester);
      expect(find.text('0 selected'), findsOneWidget, reason: 'another tab');
      await tapBar(tester, Icons.select_all);
      expect(find.text('10 selected'), findsOneWidget);
    });
  });

  testWidgets('a page that brings a newer group leaves the open tab and its '
      'selection alone', (tester) async {
    await setUpLibrary(
      FakeServer(
        'a',
        items: [
          for (var i = 0; i < 80; i++)
            fakeItem('m$i', name: 'Title $i', year: 1995),
          fakeItem('new', name: 'Newest', year: 2025),
        ],
      ),
    );
    await prefs.set(
      UserPreferences.libraryGroupBy('lib-1'),
      LibraryGroupBy.decade,
    );
    final gate = server.itemsApi.laterGate = Completer();
    await pumpLibrary(tester, Layout.desktop);
    await clickHolding(tester, _control, card('Title 0'));
    expect(find.text('1990s (75)'), findsOneWidget);

    gate.complete();
    await settle(tester);

    expect(find.text('2020s (1)'), findsOneWidget);
    expect(selectedCards(tester), {'Title 0'});
    expect(find.text('1 selected'), findsOneWidget);
  });

  group('what drops the selection', () {
    setUp(() => setUpLibrary(FakeServer('a', total: 120)));

    Future<void> selectTwo(WidgetTester tester) async {
      await clickHolding(tester, _control, card('Title 0'));
      await tapCard(tester, 'Title 1');
      expect(find.text('2 selected'), findsOneWidget);
    }

    testWidgets('a search does, and keeps the mode on', (tester) async {
      await pumpLibrary(tester, Layout.desktop);
      await selectTwo(tester);

      await tester.enterText(find.byType(TextField), 'Title 1');
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('0 selected'), findsOneWidget);
      expect(selectedCards(tester), isEmpty);
    });

    for (final (what, options) in [
      ('a sort', ['Name', 'Date Added']),
      ('a played filter', ['Unwatched']),
    ]) {
      testWidgets('$what does', (tester) async {
        await pumpLibrary(tester, Layout.desktop);
        await selectTwo(tester);

        await tester.tap(find.byIcon(Icons.sort).first);
        await settle(tester);
        if (what == 'a played filter') {
          await tester.tap(find.text('Played Status').first);
        } else {
          await tester.tap(find.text('Sort By').last);
        }
        await settle(tester);
        await tester.tap(find.text(options.last).last);
        await tester.pump(const Duration(seconds: 1));
        await settle(tester);

        expect(find.text('0 selected', skipOffstage: false), findsOneWidget);
      });
    }

    testWidgets('another page of the list doesn\'t', (tester) async {
      await pumpLibrary(tester, Layout.desktop);
      await selectTwo(tester);
      final before = server.itemsApi.pages.length;

      for (var i = 0; i < 12; i++) {
        await tester.drag(
          find.byType(CustomScrollView),
          const Offset(0, -900),
        );
        await settle(tester);
      }

      expect(server.itemsApi.pages.length, greaterThan(before));
      expect(find.text('2 selected'), findsOneWidget);
    });
  });

  group('marking', () {
    setUp(() => setUpLibrary(FakeServer('a')));

    Future<void> select(WidgetTester tester, List<int> cards) async {
      await tester.longPress(card('Title ${cards.first}'));
      await settle(tester);
      for (final index in cards.skip(1)) {
        await tapCard(tester, 'Title $index');
      }
    }

    testWidgets('asks first with the number, and Cancel changes nothing', (
      tester,
    ) async {
      await pumpLibrary(tester, Layout.phone);
      await select(tester, [0, 1, 2]);

      await tapBar(tester, Icons.visibility_outlined);
      expect(find.text('Mark 3 items as watched?'), findsOneWidget);
      await answer(tester, yes: false);

      expect(server.userLibraryApi.sent, isEmpty);
      expect(selectedCards(tester), {'Title 0', 'Title 1', 'Title 2'});
    });

    testWidgets('marks each one, shows it and ends the mode', (tester) async {
      await pumpLibrary(tester, Layout.phone);
      await select(tester, [0, 1, 2]);

      await tapBar(tester, Icons.visibility_outlined);
      await answer(tester);

      expect(server.userLibraryApi.sent, ['+m0', '+m1', '+m2']);
      expect(bar, findsNothing);
      expect(tester.widget<MediaCard>(card('Title 1')).isPlayed, isTrue);
      expect(tester.widget<MediaCard>(card('Title 3')).isPlayed, isFalse);
    });

    testWidgets('unwatched says resume positions are lost', (tester) async {
      await pumpLibrary(tester, Layout.phone);
      await select(tester, [0]);

      await tapBar(tester, Icons.visibility_off_outlined);
      expect(
        find.text(
          'Mark 1 item as unwatched? Its resume position will be lost.',
        ),
        findsOneWidget,
      );
      await answer(tester);
      expect(server.userLibraryApi.sent, ['-m0']);
    });

    testWidgets('nothing selected leaves every action off', (tester) async {
      await pumpLibrary(tester, Layout.phone);
      await tapHeaderButton(tester);

      for (final icon in [
        Icons.visibility_outlined,
        Icons.visibility_off_outlined,
        Icons.collections_bookmark,
        Icons.playlist_add,
      ]) {
        await tapBar(tester, icon);
        expect(confirmDialog, findsNothing);
      }
    });

    testWidgets('what fails stays selected and is told in one message', (
      tester,
    ) async {
      server.userLibraryApi.fails.addAll(['m1', 'm3']);
      await pumpLibrary(tester, Layout.phone);
      await select(tester, [0, 1, 2, 3]);

      await tapBar(tester, Icons.visibility_outlined);
      await answer(tester);

      expect(selectedCards(tester), {'Title 1', 'Title 3'});
      expect(find.text("2 items couldn't be changed"), findsOneWidget);

      // Another try only sends those.
      server.userLibraryApi
        ..fails.clear()
        ..sent.clear();
      await tapBar(tester, Icons.visibility_outlined);
      await answer(tester);
      expect(server.userLibraryApi.sent, ['+m1', '+m3']);
      expect(bar, findsNothing);
    });

    testWidgets('sends four at once at most, shows how far it is, and Cancel '
        'sends no more', (tester) async {
      server.userLibraryApi.gate = Completer();
      await pumpLibrary(tester, Layout.phone);
      await select(tester, [0]);
      await tapBar(tester, Icons.select_all);
      await tapBar(tester, Icons.visibility_outlined);
      await answer(tester);

      expect(server.userLibraryApi.sent, hasLength(4));
      expect(find.text('0 of 12'), findsOneWidget);

      // A second press and a tap on a card do nothing meanwhile.
      await tapBar(tester, Icons.visibility_outlined);
      expect(confirmDialog, findsNothing);
      await tapCard(tester, 'Title 0');

      await tapBar(tester, Icons.close);
      expect(bar, findsOneWidget, reason: 'the first press only cancels');
      server.userLibraryApi.gate!.complete();
      await settle(tester);

      expect(server.userLibraryApi.sent, hasLength(4));
      expect(server.userLibraryApi.mostInFlight, 4);
      expect(find.text('8 selected'), findsOneWidget);
    });

    testWidgets('goes on after the page is left', (tester) async {
      server.userLibraryApi.gate = Completer();
      server.userLibraryApi.fails.add('m5');
      await pumpLibrary(tester, Layout.phone);
      await select(tester, [0]);
      await tapBar(tester, Icons.select_all);
      await tapBar(tester, Icons.visibility_outlined);
      await answer(tester);

      router.go('/');
      await settle(tester);
      await settle(tester);
      expect(find.byType(LibraryBrowseScreen), findsNothing);
      server.userLibraryApi.gate!.complete();
      await settle(tester);

      expect(server.userLibraryApi.sent, hasLength(12));
      expect(find.text("1 item couldn't be changed"), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('sends nothing more once another user signs in', (
      tester,
    ) async {
      server.userLibraryApi.gate = Completer();
      await pumpLibrary(tester, Layout.phone);
      await select(tester, [0]);
      await tapBar(tester, Icons.select_all);
      await tapBar(tester, Icons.visibility_outlined);
      await answer(tester);

      // As a switch does: the account starts changing, then the same client
      // acts for the new user.
      when(() => session.accountSelectionGeneration).thenReturn(null);
      when(() => server.client.userId).thenReturn('user-2');
      server.userLibraryApi.gate!.complete();
      await settle(tester);

      expect(server.userLibraryApi.sent, hasLength(4));
      expect(find.textContaining("couldn't be changed"), findsNothing);
      expect(
        tester.widget<MediaCard>(card('Title 0')).isPlayed,
        isFalse,
        reason: 'the new user has watched nothing',
      );
    });

    testWidgets('a watched card isn\'t sent again', (tester) async {
      server.items[1]['UserData'] = {'Played': true};
      await pumpLibrary(tester, Layout.phone);
      await select(tester, [0, 1]);

      await tapBar(tester, Icons.visibility_outlined);
      await answer(tester);

      expect(server.userLibraryApi.sent, ['+m0']);
      expect(bar, findsNothing);
    });

    testWidgets('under a played filter the list loads again, but not while '
        'failed cards are selected', (tester) async {
      await prefs.set(
        UserPreferences.libraryPlayedFilter('lib-1'),
        PlayedStatusFilter.unwatched,
      );
      server.userLibraryApi.fails.add('m1');
      await pumpLibrary(tester, Layout.phone);
      await select(tester, [0, 1]);

      await tapBar(tester, Icons.visibility_outlined);
      await answer(tester);
      expect(selectedCards(tester), {'Title 1'});
      expect(card('Title 0'), findsOneWidget);

      server.userLibraryApi.fails.clear();
      await tapBar(tester, Icons.visibility_outlined);
      await answer(tester);
      await tester.pump(const Duration(seconds: 1));

      expect(bar, findsNothing);
      expect(card('Title 0'), findsNothing);
      expect(card('Title 1'), findsNothing);
      expect(card('Title 2'), findsOneWidget);
    });
  });

  testWidgets('shows and collections are said to include what is in them, '
      'but not when added to a collection', (tester) async {
    await setUpLibrary(
      FakeServer('a', type: 'Series', collectionType: 'tvshows'),
    );
    await pumpLibrary(tester, Layout.phone);
    await tester.longPress(card('Title 0'));
    await settle(tester);
    final note = find.textContaining(
      'Shows and collections include everything in them.',
    );

    for (final (icon, said) in [
      (Icons.visibility_outlined, true),
      (Icons.visibility_off_outlined, true),
      (Icons.playlist_add, true),
      (Icons.collections_bookmark, false),
    ]) {
      await tapBar(tester, icon);
      expect(confirmDialog, findsOneWidget);
      expect(note, said ? findsOneWidget : findsNothing);
      await answer(tester, yes: false);
    }
  });

  group('adding', () {
    for (final (what, icon, target, id) in [
      ('collection', Icons.collections_bookmark, 'My Collection', 'col-1'),
      ('playlist', Icons.playlist_add, 'My Playlist', 'pl-1'),
    ]) {
      testWidgets('to a $what asks, then sends every id at once and ends the '
          'mode', (tester) async {
        await setUpLibrary(FakeServer('a'));
        await pumpLibrary(tester, Layout.phone);
        await tester.longPress(card('Title 0'));
        await settle(tester);
        await tapCard(tester, 'Title 2');

        await tapBar(tester, icon);
        expect(find.text('Add 2 items to a $what?'), findsOneWidget);
        await answer(tester);
        await tester.tap(find.text(target));
        await settle(tester);

        expect(server.itemsApi.added, hasLength(1));
        expect(server.itemsApi.added.single.$1, id);
        expect(server.itemsApi.added.single.$2, ['m0', 'm2']);
        expect(bar, findsNothing);
      });
    }

    testWidgets('leaves out playlists for a server without them', (
      tester,
    ) async {
      await setUpLibrary(FakeServer('a', serverType: ServerType.silo));
      await pumpLibrary(tester, Layout.phone);
      await tester.longPress(card('Title 0'));
      await settle(tester);

      expect(barButton(Icons.playlist_add), findsNothing);
      expect(barButton(Icons.collections_bookmark), findsOneWidget);
    });
  });

  group('merged servers', () {
    late FakeServer other;

    /// Ids clash on purpose: 'x' is another title on each server.
    setUp(() async {
      other = FakeServer(
        'b',
        items: [
          fakeItem('x', name: 'Beta only'),
          fakeItem('b-shared', name: 'Shared', tmdb: '603'),
          fakeItem('b-twin', name: 'Twin', tmdb: '604'),
        ],
      );
      await setUpLibrary(
        FakeServer(
          'a',
          items: [
            fakeItem('x', name: 'Alpha only'),
            fakeItem('a-shared', name: 'Shared', tmdb: '603'),
            fakeItem('a-twin', name: 'Twin', tmdb: '604'),
          ],
        ),
        others: [other],
      );
    });

    Future<void> pump(WidgetTester tester) => pumpLibrary(
      tester,
      Layout.phone,
      screen: LibraryBrowseScreen(libraryId: mergedLibraryId('movies')),
    );

    testWidgets('one id on two servers selects one card', (tester) async {
      await pump(tester);
      await tester.longPress(card('Alpha only'));
      await settle(tester);

      expect(selectedCards(tester), {'Alpha only'});
      await tapCard(tester, 'Beta only');
      await tapBar(tester, Icons.visibility_outlined);
      await answer(tester);
      expect(server.userLibraryApi.sent, ['+x']);
      expect(other.userLibraryApi.sent, ['+x']);
    });

    testWidgets('a title is marked on every server, and one that refuses is '
        'named', (tester) async {
      other.userLibraryApi.fails.add('b-shared');
      await pump(tester);
      await tester.longPress(card('Shared'));
      await settle(tester);
      await tapCard(tester, 'Twin');

      await tapBar(tester, Icons.visibility_outlined);
      await answer(tester);

      expect(server.userLibraryApi.sent, ['+a-shared', '+a-twin']);
      expect(other.userLibraryApi.sent, ['+b-shared', '+b-twin']);
      expect(selectedCards(tester), {'Shared'});
      expect(
        find.text("1 item couldn't be changed. Not changed on Server b"),
        findsOneWidget,
      );
    });

    testWidgets('a playlist gets the ids of the one server with all of them', (
      tester,
    ) async {
      await pump(tester);
      await tester.longPress(card('Shared'));
      await settle(tester);
      await tapCard(tester, 'Beta only');

      await tapBar(tester, Icons.playlist_add);
      await answer(tester);
      await tester.tap(find.text('My Playlist'));
      await settle(tester);

      expect(server.itemsApi.added, isEmpty);
      expect(other.itemsApi.added.single.$2.toSet(), {'b-shared', 'x'});
    });

    testWidgets('titles no one server has together aren\'t added', (
      tester,
    ) async {
      await pump(tester);
      await tester.longPress(card('Alpha only'));
      await settle(tester);
      await tapCard(tester, 'Beta only');

      for (final icon in [Icons.collections_bookmark, Icons.playlist_add]) {
        await tapBar(tester, icon);
        expect(confirmDialog, findsNothing);
        expect(
          find.text(
            'No server can take all the selected items together, so nothing '
            'was added',
          ),
          findsWidgets,
        );
      }
      expect(server.itemsApi.added, isEmpty);
      expect(other.itemsApi.added, isEmpty);
      expect(selectedCards(tester), hasLength(2));
    });
  });

  group('leaving', () {
    setUp(() => setUpLibrary(FakeServer('a', total: 60)));

    final ways = <String, Future<void> Function(WidgetTester)>{
      'Back as popRoute': backAsPopRoute,
      'Back as a key and popRoute': backAsKey,
      'Esc': pressEsc,
      'the X': (tester) => tapBar(tester, Icons.close),
      // What a mouse's back button does.
      'a pop of the route': (tester) async {
        router.pop();
        await settle(tester);
      },
    };
    for (final layout in Layout.values) {
      for (final MapEntry(key: name, value: leave) in ways.entries) {
        testWidgets('$name on a ${layout.name} ends the mode, and only the '
            'next Back leaves the library', (tester) async {
          await pumpLibrary(tester, layout);
          await tapHeaderButton(tester);
          await tapCard(tester, 'Title 1');
          expect(find.text('1 selected'), findsOneWidget);

          await leave(tester);
          expect(bar, findsNothing);
          expect(find.byType(LibraryBrowseScreen), findsOneWidget);

          await (name == 'the X' ? backAsPopRoute : leave)(tester);
          await tester.pump(const Duration(seconds: 1));
          expect(find.byType(LibraryBrowseScreen), findsNothing);
          expect(find.text('home page'), findsOneWidget);
        });
      }
    }

    for (final MapEntry(key: name, value: leave) in ways.entries) {
      testWidgets('$name ends the mode where the library is the only page', (
        tester,
      ) async {
        await pumpLibrary(tester, Layout.phone, onlyPage: true);
        expect(systemBacks.lastOrNull, isNot(true));
        await tester.longPress(card('Title 0'));
        await settle(tester);
        expect(systemBacks.last, isTrue);

        await leave(tester);
        expect(bar, findsNothing);
        expect(find.byType(LibraryBrowseScreen), findsOneWidget);
        expect(systemBacks.last, isFalse);
      });
    }

    testWidgets('the header\'s back arrow ends the mode first too', (
      tester,
    ) async {
      await pumpLibrary(tester, Layout.desktop);
      await clickHolding(tester, _control, card('Title 0'));

      await tester.tap(find.byIcon(Icons.arrow_back));
      await settle(tester);
      expect(bar, findsNothing);
      expect(find.byType(LibraryBrowseScreen), findsOneWidget);
    });

    testWidgets('a scrolled TV grid and the letters wait for the mode to end', (
      tester,
    ) async {
      await prefs.set(UserPreferences.showAlphabeticalFilters, true);
      await pumpLibrary(tester, Layout.tv);
      await focusCard(tester);
      await tapHeaderButton(tester);
      for (var i = 0; i < 3; i++) {
        await press(tester, LogicalKeyboardKey.arrowDown);
      }
      final focused = focusLabel;
      expect(focused, startsWith('grid_item:'));
      expect(focused, isNot('grid_item:0'));

      await backAsKey(tester);
      expect(bar, findsNothing);
      expect(focusLabel, focused, reason: 'the card keeps the focus');

      await backAsKey(tester);
      await settle(tester);
      expect(focusLabel, 'grid_item:0', reason: 'then back to the top');
    });

    testWidgets('Back closes a dialog before the mode', (tester) async {
      await pumpLibrary(tester, Layout.phone);
      await tester.longPress(card('Title 0'));
      await settle(tester);
      await tapBar(tester, Icons.visibility_outlined);
      expect(confirmDialog, findsOneWidget);

      await backAsPopRoute(tester);
      expect(confirmDialog, findsNothing);
      expect(selectedCards(tester), {'Title 0'});
    });

    testWidgets('Back during a run cancels it, and the next ends the mode', (
      tester,
    ) async {
      server.userLibraryApi.gate = Completer();
      await pumpLibrary(tester, Layout.phone);
      await tester.longPress(card('Title 0'));
      await settle(tester);
      await tapBar(tester, Icons.select_all);
      await tapBar(tester, Icons.visibility_outlined);
      await answer(tester);

      await backAsPopRoute(tester);
      expect(bar, findsOneWidget);
      await backAsPopRoute(tester);
      expect(bar, findsNothing);
      expect(find.byType(LibraryBrowseScreen), findsOneWidget);

      server.userLibraryApi.gate!.complete();
      await settle(tester);
      expect(server.userLibraryApi.sent, hasLength(4));
      expect(tester.takeException(), isNull);
    });
  });

  group('with a remote', () {
    setUp(() => setUpLibrary(FakeServer('a')));

    for (final style in LibraryStyle.values) {
      for (final (name, direction, group) in [
        ('', LibraryScrollDirection.vertical, LibraryGroupBy.none),
        (' sideways', LibraryScrollDirection.horizontal, LibraryGroupBy.none),
        (
          ' in sideways groups',
          LibraryScrollDirection.horizontal,
          LibraryGroupBy.decade,
        ),
        (' in group tabs', LibraryScrollDirection.vertical, LibraryGroupBy.decade),
      ]) {
        testWidgets('Up reaches the bar and then the header, Down goes back, '
            'and closing returns to the card, in ${style.name}$name', (
          tester,
        ) async {
          await prefs.set(UserPreferences.showAlphabeticalFilters, true);
          await prefs.set(
            UserPreferences.libraryScrollDirection('lib-1'),
            direction,
          );
          await prefs.set(UserPreferences.libraryGroupBy('lib-1'), group);
          await pumpLibrary(tester, Layout.tv, style: style);
          await tapHeaderButton(tester);
          await focusCard(tester);
          await press(tester, LogicalKeyboardKey.arrowRight);
          final onCard = focusLabel;
          expect(onCard, startsWith('grid_item:'));
          await press(tester, LogicalKeyboardKey.select);
          expect(selectedCards(tester), hasLength(1));

          final tabs = group != LibraryGroupBy.none &&
              direction == LibraryScrollDirection.vertical;
          await press(tester, LogicalKeyboardKey.arrowUp);
          if (tabs) {
            expect(focusLabel, startsWith('library_group_chip:'));
            await press(tester, LogicalKeyboardKey.arrowUp);
          }
          expect(focusLabel, 'library_selection:watched');

          // Every button in turn, and it stops at each end.
          await press(tester, LogicalKeyboardKey.arrowRight);
          expect(focusLabel, 'library_selection:unwatched');
          for (var i = 0; i < 4; i++) {
            await press(tester, LogicalKeyboardKey.arrowRight);
          }
          expect(focusLabel, 'library_selection:playlist');

          await press(tester, LogicalKeyboardKey.arrowDown);
          if (tabs) {
            expect(focusLabel, startsWith('library_group_chip:'));
            await press(tester, LogicalKeyboardKey.arrowDown);
          }
          expect(focusLabel, onCard);

          await press(tester, LogicalKeyboardKey.arrowUp);
          if (tabs) await press(tester, LogicalKeyboardKey.arrowUp);
          await press(tester, LogicalKeyboardKey.arrowUp);
          expect(
            focusLabel,
            style == LibraryStyle.docked
                ? 'library_home_button'
                : 'alpha_all_letter',
          );

          await focusCard(tester, index: int.parse(onCard!.split(':').last));
          await press(tester, LogicalKeyboardKey.arrowUp);
          if (tabs) await press(tester, LogicalKeyboardKey.arrowUp);
          for (var i = 0; i < 2; i++) {
            await press(tester, LogicalKeyboardKey.arrowLeft);
          }
          expect(focusLabel, 'library_selection:close');
          await press(tester, LogicalKeyboardKey.select);
          expect(bar, findsNothing);
          expect(focusLabel, onCard);
          expect(tester.takeException(), isNull);
        });
      }
    }

    testWidgets('Left from the first button goes to the docked panel', (
      tester,
    ) async {
      await pumpLibrary(tester, Layout.tv, style: LibraryStyle.docked);
      await tapHeaderButton(tester);
      await focusCard(tester);
      await press(tester, LogicalKeyboardKey.arrowUp);
      expect(focusLabel, 'library_selection:selectAll');
      await press(tester, LogicalKeyboardKey.arrowLeft);
      await press(tester, LogicalKeyboardKey.arrowLeft);
      expect(
        FocusManager.instance.primaryFocus!.nearestScope!.debugLabel,
        'library_docked_panel',
      );
    });

    testWidgets('marking from the bar goes back to the card', (tester) async {
      await pumpLibrary(tester, Layout.tv);
      await tapHeaderButton(tester);
      await focusCard(tester);
      await press(tester, LogicalKeyboardKey.arrowRight);
      await press(tester, LogicalKeyboardKey.select);
      await press(tester, LogicalKeyboardKey.arrowUp);
      await press(tester, LogicalKeyboardKey.select);
      expect(confirmDialog, findsOneWidget);

      await answer(tester);
      await settle(tester);
      expect(server.userLibraryApi.sent, ['+m1']);
      expect(bar, findsNothing);
      expect(focusLabel, 'grid_item:1');
    });

    testWidgets('the header button keeps the focus when it ends the mode', (
      tester,
    ) async {
      await pumpLibrary(tester, Layout.tv);
      final button = Focus.of(tester.element(find.byIcon(Icons.checklist)));
      button.requestFocus();
      await settle(tester);

      await press(tester, LogicalKeyboardKey.select);
      expect(bar, findsOneWidget);
      await press(tester, LogicalKeyboardKey.select);
      expect(bar, findsNothing);
      expect(button.hasPrimaryFocus, isTrue);
    });
  });

  testWidgets('arrows on a desktop reach the bar and go back up the rows', (
    tester,
  ) async {
    await setUpLibrary(FakeServer('a'));
    await prefs.set(
      UserPreferences.libraryScrollDirection('lib-1'),
      LibraryScrollDirection.horizontal,
    );
    await prefs.set(
      UserPreferences.libraryGroupBy('lib-1'),
      LibraryGroupBy.decade,
    );
    await pumpLibrary(tester, Layout.desktop);
    await clickHolding(tester, _control, card('Title 10'));
    // The second row starts after the two titles of the newest decade.
    await focusCard(tester, index: 2);

    await press(tester, LogicalKeyboardKey.arrowUp);
    expect(focusLabel, 'grid_item:0');
    await press(tester, LogicalKeyboardKey.arrowUp);
    expect(focusLabel, 'library_selection:watched');
  });

  for (final width in [320.0, 390.0]) {
    for (final style in LibraryStyle.values) {
      testWidgets('nothing overflows on a phone ${width.toInt()} wide in '
          '${style.name}', (tester) async {
        await setUpLibrary(FakeServer('a', total: 200));
        await pumpLibrary(
          tester,
          Layout.phone,
          style: style,
          size: Size(width, 640),
        );
        expect(tester.takeException(), isNull);

        await tester.longPress(find.byType(MediaCard).first);
        await settle(tester);
        expect(barButton(Icons.more_vert).hitTestable(), findsOneWidget);
        await tapBar(tester, Icons.playlist_add);
        expect(confirmDialog, findsOneWidget);
        await answer(tester, yes: false);
        await tapBar(tester, Icons.select_all);
        expect(tester.takeException(), isNull);
      });
    }
  }

  testWidgets('the settings preview draws the button and selects nothing', (
    tester,
  ) async {
    await setUpLibrary(FakeServer('a'));
    await pumpLibrary(
      tester,
      Layout.desktop,
      screen: const LibraryBrowseScreen(
        libraryId: 'lib-1',
        previewStyle: LibraryStyle.classic,
      ),
    );

    await tapHeaderButton(tester);
    expect(bar, findsNothing);
    await rightClick(tester, card('Title 1'));
    expect(find.text('Select'), findsNothing);
  });

  testWidgets('a favorites list can be selected from too', (tester) async {
    await setUpLibrary(FakeServer('a'));
    await pumpLibrary(
      tester,
      Layout.phone,
      screen: const LibraryBrowseScreen(
        libraryId: 'lib-1',
        favoritesOnly: true,
      ),
    );
    await tester.longPress(card('Title 0'));
    await settle(tester);
    expect(selectedCards(tester), {'Title 0'});
  });
}

/// Puts the focus on a card the way an arrow from the header would.
Future<void> focusCard(WidgetTester tester, {int index = 0}) async {
  final node = [
    for (final element in find.byType(MediaCard).evaluate())
      (element.widget as MediaCard).focusNode!,
  ].firstWhere((node) => node.debugLabel == 'grid_item:$index');
  node.requestFocus();
  await settle(tester);
}
