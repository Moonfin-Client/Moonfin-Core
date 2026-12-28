import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/models/user.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/data/services/item_membership_service.dart';
import 'package:moonfin/preference/detail_section_layout.dart';
import 'package:moonfin/preference/preference_constants.dart' hide AppTheme;
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/browse/library_browse_screen.dart';
import 'package:moonfin/ui/screens/browse/library_selection.dart';
import 'package:moonfin/ui/screens/browse/library_selection_bar.dart';
import 'package:moonfin/ui/screens/detail/detail_backdrop.dart';
import 'package:moonfin/ui/screens/detail/item_detail_screen.dart';
import 'package:moonfin/ui/screens/detail/layout/layout_detail_content.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_collection.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_rows.dart';
import 'package:moonfin/ui/screens/detail/marquee/marquee_tabs.dart';
import 'package:moonfin/ui/screens/detail/nouveau/shared/nouveau_landscape_media_card.dart';
import 'package:moonfin/ui/screens/detail/nouveau/shared/nouveau_poster_card.dart';
import 'package:moonfin/ui/screens/detail/quick_look/quick_look_detail_content.dart';
import 'package:moonfin/ui/widgets/focus/locked_focus_row.dart';
import 'package:moonfin/ui/widgets/left_sidebar.dart';
import 'package:moonfin/ui/widgets/navigation_layout.dart';
import 'package:moonfin/ui/widgets/top_toolbar.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart' show ServerType;

import '../../../support/focus_crawler.dart';
import '../browse/library_multi_select_harness.dart'
    hide card, selectedCards, tapCard, tapHeaderButton;
import 'collection_select_harness.dart';

const _control = LogicalKeyboardKey.controlLeft;
const _shift = LogicalKeyboardKey.shiftLeft;
const _removeIcon = Icons.playlist_remove;

void main() {
  tearDown(tearDownLibrary);

  Future<void> setUpMixed({ServerType type = ServerType.jellyfin}) =>
      setUpCollection(
        FakeCollectionServer(items: mixedTitles(), serverType: type),
      );

  Future<void> changedElsewhere(
    WidgetTester tester,
    void Function(List<Map<String, dynamic>> items) change,
  ) async {
    change(server.items);
    ItemMembershipService.instance.notifyItemAddedToCollection(
      'a',
      'box',
      const [],
    );
    await settle(tester);
  }

  /// Another collection than the one of the group.
  Future<void> setUpAgain(List<Map<String, dynamic>> items) async {
    await tearDownLibrary();
    await setUpCollection(FakeCollectionServer(items: items));
  }

  final snackBar = find.byType(SnackBar);

  /// The one message in sight. The page under a panel or a window shows it too,
  /// but out of reach.
  void expectMessage(SelectingStyle selecting, String text) {
    final message = selecting.panel || selecting.window
        ? snackBar.hitTestable()
        : snackBar;
    expect(message, findsOneWidget);
    expect(
      find.descendant(of: message, matching: find.textContaining(text)),
      findsOneWidget,
    );
  }

  for (final selecting in selectingStyles) {
    final style = selecting.style;
    final frost = style == DetailScreenStyle.frost;
    // What Select All takes of mixedTitles.
    final everything = selecting.tabs ? 4 : 8;
    Future<void> pump(
      WidgetTester tester,
      Layout layout, {
      Size? size,
      NavbarPosition navbar = NavbarPosition.top,
      EdgeInsets padding = EdgeInsets.zero,
      bool overLibrary = false,
    }) async {
      await pumpCollection(
        tester,
        layout,
        style: style,
        size: size,
        navbar: navbar,
        padding: padding,
        overLibrary: overLibrary,
      );
      if (selecting.window) await openTitles(tester);
      // On a TV it stays on Play.
      if (frost && layout != Layout.tv && selectionAllowed) {
        await openFrostItems(tester);
      }
    }

    group('${style.name}: starting', () {
      setUp(setUpMixed);

      for (final layout in Layout.values) {
        testWidgets('the button on a ${layout.name} turns it on with nothing '
            'selected, and off again', (tester) async {
          await pump(tester, layout);
          expect(bar, findsNothing);
          expect(marks, findsNothing);

          await tapHeaderButton(tester);
          expect(bar, findsOneWidget);
          expect(selectedCount(0), findsOneWidget);
          expect(marks, findsWidgets);

          await tapHeaderButton(tester);
          expect(bar, findsNothing);
          expect(marks, findsNothing);
          expect(tester.takeException(), isNull);
        });
      }

      testWidgets('a long press on a phone selects that card, and a tap '
          'opens one outside selection mode', (tester) async {
        await pump(tester, Layout.phone);
        await showCard(tester, 'Movie 2');
        await tester.longPress(card('Movie 2'));
        await settle(tester);
        expect(selectedCards(tester), {'Movie 2'});
        expect(find.text('Mark as Watched'), findsNothing);

        await tapCard(tester, 'Movie 2');
        expect(selectedCount(0), findsOneWidget);
        await tapBar(tester, Icons.close);
        await showCard(tester, 'Movie 2');
        await tapCard(tester, 'Movie 2');
        expect(opened, findsOneWidget);
      });

      testWidgets('Ctrl+click and Select in the menu on a desktop', (
        tester,
      ) async {
        await pump(tester, Layout.desktop);
        await showCard(tester, 'Movie 0');
        await clickHolding(tester, _control, card('Movie 2'));
        expect(selectedCards(tester), {'Movie 2'});
        expect(opened, findsNothing);
        await tapBar(tester, Icons.close);

        await rightClick(tester, card('Movie 0'));
        await tester.tap(find.text('Select'));
        await settle(tester);
        expect(selectedCards(tester), {'Movie 0'});
        await rightClick(tester, card('Movie 2'));
        expect(find.text('Mark as Watched'), findsNothing);
      });

      testWidgets('a held OK on a TV offers Select', (tester) async {
        await pump(tester, Layout.tv);
        await focusTitle(tester, 'Movie 2');
        await tester.sendKeyDownEvent(LogicalKeyboardKey.select);
        await tester.pump(const Duration(seconds: 1));
        await tester.sendKeyUpEvent(LogicalKeyboardKey.select);
        await settle(tester);
        await tester.tap(find.text('Select'));
        await settle(tester);
        expect(selectedCards(tester), {'Movie 2'});
        expect(focusedTitle, 'Movie 2');
      });

      testWidgets('Kids Mode has no way in', (tester) async {
        await prefs.set(UserPreferences.kidsModeEnabled, true);
        await pump(tester, Layout.desktop);
        expect(find.byIcon(Icons.checklist), findsNothing);
        expect(marks, findsNothing);
      });
    });

    testWidgets('${style.name}: a collection with nothing to select has no '
        'button', (tester) async {
      await setUpCollection(
        FakeCollectionServer(items: [fakeItem('e1', type: 'Episode')]),
      );
      await pump(tester, Layout.desktop);
      expect(card('e1'), findsOneWidget);
      expect(find.byIcon(Icons.checklist), findsNothing);
    });

    group('${style.name}: selecting', () {
      setUp(setUpMixed);

      testWidgets('Shift+click counts on over the rows', (tester) async {
        await pump(tester, Layout.desktop, size: const Size(1280, 1500));
        final order = shownOrder(selecting, server.items);
        // Another tab drops the selection.
        final other = selecting.tabs ? 'Movie 2' : 'Series 4';
        final ends = [order.indexOf('Movie 7'), order.indexOf(other)]..sort();
        await showCard(tester, 'Movie 7');
        await clickHolding(tester, _control, card('Movie 7'));
        await showCard(tester, other);
        await clickHolding(tester, _shift, card(other));
        final expected = order.sublist(ends[0], ends[1] + 1).toSet();
        expect(selectedCount(expected.length), findsOneWidget);
        expect(selectedCards(tester), expected);
      });

      testWidgets('Select All, Invert, Deselect All and Ctrl+A', (
        tester,
      ) async {
        await pump(tester, Layout.desktop);
        await tapHeaderButton(tester);
        await tapBar(tester, Icons.select_all);
        expect(selectedCount(everything), findsOneWidget);
        await tapBar(tester, Icons.deselect);
        expect(selectedCount(0), findsOneWidget);
        await showCard(tester, 'Movie 0');
        await tapCard(tester, 'Movie 0');
        await tapBar(tester, Icons.flip_to_front);
        expect(selectedCount(everything - 1), findsOneWidget);

        await tester.sendKeyDownEvent(_control);
        await tester.sendKeyEvent(LogicalKeyboardKey.keyA);
        await tester.sendKeyUpEvent(_control);
        await settle(tester);
        expect(selectedCount(everything), findsOneWidget);
      });
    });

    testWidgets('${style.name}: a title only in Seerr can\'t be selected and '
        'still opens', (tester) async {
      await setUpCollection(
        FakeCollectionServer(
          items: [
            ...films(2),
            fakeItem('tmdb:movie:5', name: 'Missing film'),
          ],
        ),
      );
      await pump(tester, Layout.desktop);
      await tapHeaderButton(tester);
      await tapBar(tester, Icons.select_all);
      expect(selectedCount(2), findsOneWidget);
      expect(marks, findsNWidgets(2));
      await showCard(tester, 'Missing film');
      await tapCard(tester, 'Missing film');
      expect(opened, findsOneWidget);
    });

    group('${style.name}: a collection of more than a page', () {
      setUp(() => setUpCollection(FakeCollectionServer(items: films(120))));

      testWidgets('Select All loads the rest, also after a page failed', (
        tester,
      ) async {
        // Marquee reads the whole collection as it opens.
        box.failsLater = style == DetailScreenStyle.marquee;
        await pump(tester, Layout.desktop);
        await tapHeaderButton(tester);
        box.failsLater = true;
        await tapBar(tester, Icons.select_all);
        expect(selectedCount(50), findsOneWidget);
        expect(barButton(Icons.select_all), findsOneWidget);
        expectMessage(selecting, "Couldn't load");

        box.failsLater = false;
        await tapBar(tester, Icons.select_all);
        await settle(tester);
        expect(selectedCount(120), findsOneWidget);
        expect(barButton(Icons.deselect), findsOneWidget);
      });

      testWidgets('taking most of the first page out brings in the next', (
        tester,
      ) async {
        await pump(tester, Layout.desktop);
        await tapHeaderButton(tester);
        final selection = tester.widget<LibrarySelectionBar>(bar).selection;
        selection.source.shownCards.take(45).toList().forEach(selection.toggle);
        await settle(tester);
        await tapBar(tester, _removeIcon);
        await answer(tester);
        await settle(tester);
        expect(box.removed.single, hasLength(45));
        expect([
          for (final item in selection.source.shownCards) item.name,
        ], contains('Title 94'));
      });

      testWidgets('all of it can be removed, in pieces', (tester) async {
        await pump(tester, Layout.desktop);
        await tapHeaderButton(tester);
        await tapBar(tester, Icons.select_all);
        await settle(tester);
        await tapBar(tester, _removeIcon);
        await answer(tester);
        await settle(tester);
        expect(box.removed.map((ids) => ids.length), [50, 50, 20]);
        expect(bar, findsNothing);
        expect(marks, findsNothing);
        expect(tester.takeException(), isNull);
      });
    });

    group('${style.name}: the actions', () {
      testWidgets('mark as watched asks first and shows on the cards', (
        tester,
      ) async {
        await setUpMixed();
        await pump(tester, Layout.desktop);
        await showCard(tester, 'Movie 0');
        await clickHolding(tester, _control, card('Movie 0'));
        await tapCard(tester, 'Movie 2');
        await tapBar(tester, Icons.visibility_outlined);
        expect(confirmDialog, findsOneWidget);
        expect(server.userLibraryApi.sent, isEmpty);
        await answer(tester);
        expect(server.userLibraryApi.sent.toSet(), {'+t0', '+t2'});
        expect(bar, findsNothing);
        // Its tiles have no badges.
        if (frost) return;
        for (final (title, played) in [
          ('Movie 0', true),
          ('Movie 2', true),
          ('Movie 5', false),
        ]) {
          expect(showsPlayed(tester, title), played);
        }
      });

      testWidgets('add to a collection and to a playlist', (tester) async {
        await setUpMixed();
        await pump(tester, Layout.desktop);
        for (final (icon, name) in [
          (Icons.collections_bookmark, 'My Collection'),
          (Icons.playlist_add, 'My Playlist'),
        ]) {
          await showCard(tester, 'Movie 0');
          await clickHolding(tester, _control, card('Movie 0'));
          await tapBar(tester, icon);
          await answer(tester);
          await tester.tap(find.text(name));
          await settle(tester);
          expect(bar, findsNothing);
        }
        expect(box.added.join(), '(col-1, [t0])(pl-1, [t0])');
      });

      testWidgets('removing asks with the number, takes the cards away and '
          'tells other pages', (tester) async {
        await setUpMixed();
        await pump(tester, Layout.desktop);
        final changes = ItemMembershipService.instance.collectionChanges.value;
        await showCard(tester, 'Movie 0');
        await clickHolding(tester, _control, card('Movie 0'));
        await tapCard(tester, 'Movie 2');
        await tapBar(tester, _removeIcon);
        expect(
          find.text('Remove 2 items from The Box? They stay in your library.'),
          findsOneWidget,
        );
        await answer(tester, yes: false);
        expect(box.removed, isEmpty);
        expect(selectedCount(2), findsOneWidget);

        await tapBar(tester, _removeIcon);
        await answer(tester);
        expect(box.removed, [
          ['t0', 't2'],
        ]);
        expect(card('Movie 0'), findsNothing);
        expect(card('Movie 5'), findsOneWidget);
        expect(bar, findsNothing);
        expect(
          ItemMembershipService.instance.collectionChanges.value,
          changes + 1,
        );
      });

      testWidgets('what the server refuses stays selected, with one message', (
        tester,
      ) async {
        await setUpMixed(type: ServerType.plex);
        await pump(tester, Layout.desktop);
        box.refuses.addAll(['t0', 't5']);
        await showCard(tester, 'Movie 0');
        await clickHolding(tester, _control, card('Movie 0'));
        await tapCard(tester, 'Movie 2');
        await tapCard(tester, 'Movie 5');
        await tapBar(tester, _removeIcon);
        await answer(tester);
        await settle(tester);

        expect(card('Movie 2'), findsNothing);
        expect(selectedCards(tester), {'Movie 0', 'Movie 5'});
        expect(selectedCount(2), findsOneWidget);
        expectMessage(selecting, "2 items couldn't be removed");
      });

      testWidgets('Back stops a removal before it leaves', (tester) async {
        await setUpMixed(type: ServerType.plex);
        await pump(tester, Layout.desktop);
        box.removeGate = Completer();
        await showCard(tester, 'Movie 0');
        await clickHolding(tester, _control, card('Movie 0'));
        await tapCard(tester, 'Movie 2');
        await tapBar(tester, _removeIcon);
        await answer(tester);
        await pressEsc(tester);
        box.removeGate!.complete();
        await settle(tester);

        expect(box.removed, [
          ['t0'],
        ]);
        expect(selectedCards(tester), {'Movie 2'});
        await pressEsc(tester);
        expect(bar, findsNothing);
        expect(find.byType(ItemDetailScreen), findsOneWidget);
      });

      testWidgets('nothing more is sent once another account signs in', (
        tester,
      ) async {
        await setUpMixed(type: ServerType.plex);
        await pump(tester, Layout.desktop);
        box.removeGate = Completer();
        await tapHeaderButton(tester);
        await tapBar(tester, Icons.select_all);
        await tapBar(tester, _removeIcon);
        await answer(tester);
        when(() => session.accountSelectionGeneration).thenReturn(2);
        box.removeGate!.complete();
        await settle(tester);
        expect(box.removed, hasLength(1));
      });

      testWidgets('without the right to change collections there is no '
          'Remove', (tester) async {
        await setUpMixed();
        GetIt.instance
          ..unregister<UserRepository>()
          ..registerSingleton<UserRepository>(
            UserRepository()..setCurrentUser(
              PrivateUser(
                id: 'user-1',
                name: 'Test',
                serverId: 'a',
                accessToken: 'token',
                lastUsed: DateTime(2026),
              ),
            ),
          );
        await pump(tester, Layout.desktop);
        await tapHeaderButton(tester);
        expect(barButton(Icons.visibility_outlined), findsOneWidget);
        expect(barButton(_removeIcon), findsNothing);
      });
    });

    group('${style.name}: leaving', () {
      setUp(setUpMixed);

      for (final (name, back) in [
        ('Esc', pressEsc),
        ('Back on Android 13', backAsPopRoute),
        ('Back on Android 12', backAsKey),
      ]) {
        for (final layout in Layout.values) {
          testWidgets('$name on a ${layout.name} ends the selection first', (
            tester,
          ) async {
            await pump(tester, layout);
            await tapHeaderButton(tester);
            await back(tester);
            expect(bar, findsNothing);
            expect(find.byType(ItemDetailScreen), findsOneWidget);
            if (selecting.window) {
              expect(titlesWindow, findsOneWidget);
              await back(tester);
              await settle(tester);
              expect(titlesWindow, findsNothing);
              expect(find.byType(ItemDetailScreen), findsOneWidget);
            }
            // Back on a TV goes to its first tab before it leaves.
            if (frost && layout == Layout.tv && name != 'Esc') {
              await back(tester);
              expect(card('Movie 0'), findsNothing);
              expect(find.byType(ItemDetailScreen), findsOneWidget);
            }
            await back(tester);
            await settle(tester);
            expect(find.byType(ItemDetailScreen), findsNothing);
          });
        }
      }

      testWidgets('Kids Mode turned on over the page ends it', (tester) async {
        await pump(tester, Layout.desktop);
        await tapHeaderButton(tester);
        await prefs.set(UserPreferences.kidsModeEnabled, true);
        await settle(tester);
        expect(bar, findsNothing);
        expect(tester.takeException(), isNull);
      });
    });

    group('${style.name}: the navbar', () {
      setUp(setUpMixed);

      // A window covers it, and leaves it alone.
      for (final layout
          in selecting.panel || selecting.window
              ? <Layout>[]
              : Layout.values) {
        for (final navbar in [NavbarPosition.top, NavbarPosition.left]) {
          testWidgets('at the ${navbar.name} on a ${layout.name} makes way '
              'for the bar', (tester) async {
            await pump(tester, layout, navbar: navbar);
            final chrome = navbar == NavbarPosition.top
                ? find.byType(TopToolbar)
                : find.byType(LeftSidebar);
            bool shown() =>
                chrome.evaluate().isNotEmpty &&
                tester
                        .widget<AnimatedOpacity>(
                          find
                              .ancestor(
                                of: chrome,
                                matching: find.byType(AnimatedOpacity),
                              )
                              .first,
                        )
                        .opacity ==
                    1;
            expect(shown(), isTrue);
            await tapHeaderButton(tester);
            expect(shown(), isFalse);
            expect(find.byIcon(Icons.arrow_back), findsNothing);

            // A mouse at the top edge would bring it back.
            final mouse = await tester.createGesture(
              kind: PointerDeviceKind.mouse,
            );
            await mouse.addPointer(location: const Offset(300, 300));
            await mouse.moveTo(const Offset(300, 80));
            await settle(tester);
            expect(shown(), isFalse);

            await tapHeaderButton(tester);
            await showTop(tester);
            expect(shown(), isTrue);
            await mouse.removePointer();
          });
        }
      }
    });

    for (final layout in [
      if (!selecting.panel) ...[Layout.phone, Layout.desktop],
    ]) {
      testWidgets('${style.name}: the navbar is back on a ${layout.name} once '
          'taking everything out brought the page back to its top', (
        tester,
      ) async {
        await setUpMixed();
        await pump(tester, layout);
        await showCard(tester, 'Series 1');
        await tapHeaderButton(tester);
        await showCard(tester, 'Series 1');
        await tapBar(tester, Icons.select_all);
        await tapBar(tester, _removeIcon);
        await answer(tester);
        await settle(tester);
        expect(bar, findsNothing);
        // Its first screen fills the window, or another tab has titles left, so
        // there's still some to scroll.
        if (style == DetailScreenStyle.premiere || selecting.tabs) {
          await showTop(tester);
        }
        expect(find.byIcon(Icons.arrow_back).hitTestable(), findsOneWidget);
      });
    }

    group('${style.name}: the page under the bar', () {
      setUp(setUpMixed);

      for (final layout in Layout.values) {
        testWidgets('stays where it was on a ${layout.name}, scrolled or '
            'not, and starts below the bar', (tester) async {
          await pump(
            tester,
            layout,
            padding: layout == Layout.phone
                ? const EdgeInsets.only(top: 40, bottom: 20)
                : EdgeInsets.zero,
          );
          // Nouveau's can end up all the way behind the bar.
          final start = selecting.window
              ? find.descendant(
                  of: titlesWindow,
                  matching: find.byIcon(Icons.checklist),
                )
              : find.byIcon(Icons.checklist, skipOffstage: false);
          Rect button() => tester.getRect(start.first);
          Rect first() => tester.getRect(card('Movie 0'));

          await tester.ensureVisible(start.first);
          await settle(tester);
          final before = button();
          await tapHeaderButton(tester);
          expect(button().center.dy, closeTo(before.center.dy, 1));
          expect(
            tester.getSize(bar).height,
            closeTo(
              LibrarySelectionBar.heightFor(compact: layout == Layout.phone),
              0.01,
            ),
          );
          if (layout == Layout.phone && !selecting.window) {
            expect(
              tester.getRect(bar).top,
              selecting.panel ? tester.getRect(quickLookPanel).top : 40,
            );
          }

          await showCard(tester, 'Movie 0');
          final scrolled = first();
          expect(
            scrolled.top,
            greaterThanOrEqualTo(tester.getRect(bar).bottom - 0.01),
          );
          await tapBar(tester, Icons.close);
          expect(first().top, closeTo(scrolled.top, 1));
          expect(tester.takeException(), isNull);
        });
      }

      // The bar grows with it. Without a film Modern has no Up Next, and less
      // room over its heading.
      for (final layout in [Layout.desktop, Layout.tv]) {
        for (final film in [true, if (selecting.tabs) false]) {
          testWidgets('stays where it was on a ${layout.name} at the largest '
              'UI scale, ${film ? 'with' : 'without'} a film', (
            tester,
          ) async {
            if (!film) {
              await setUpAgain([
                for (final item in mixedTitles())
                  if (item['Type'] != 'Movie') item,
              ]);
            }
            await prefs.set(
              UserPreferences.desktopUiScale,
              DesktopUiScale.greatGrandparents,
            );
            await pump(tester, layout);
            final button = selecting.window
                ? find.descendant(
                    of: titlesWindow,
                    matching: find.byIcon(Icons.checklist),
                  )
                : find.byIcon(Icons.checklist, skipOffstage: false);
            await tester.ensureVisible(button.first);
            await settle(tester);
            final before = tester.getCenter(button.first).dy;
            await tapHeaderButton(tester);
            expect(bar, findsOneWidget);
            expect(tester.getCenter(button.first).dy, closeTo(before, 1));
            await tapBar(tester, Icons.close);
            expect(tester.getCenter(button.first).dy, closeTo(before, 1));
          });
        }
      }

      for (final layout in Layout.values) {
        testWidgets('stays where it was on a ${layout.name} after a question '
            'and after removing', (tester) async {
          await pump(tester, layout);
          await tapHeaderButton(tester);
          await showCard(tester, 'Series 4');
          await tapCard(tester, 'Series 4');
          // In a grid the ones after it move up a place.
          final grid = selecting.window || frost;
          final left = grid ? 'Series 1' : 'Series 6';
          Rect other() => tester.getRect(card(left));
          if (selecting.window && layout == Layout.tv) {
            await focusBarButton(tester, Icons.visibility_outlined);
          }
          final before = other();
          for (final icon in [Icons.visibility_outlined, _removeIcon]) {
            await tapBar(tester, icon);
            await answer(tester, yes: false);
            expect(other(), before);
          }
          await tapBar(tester, _removeIcon);
          await answer(tester);
          await settle(tester);
          expect(card('Series 4'), findsNothing);
          // A grid this short scrolls back when a row goes, and a remote's
          // focus goes to a card, which brings that to the middle.
          if (grid) return;
          expect(other().top, closeTo(before.top, 1));

          await tapHeaderButton(tester);
          await showCard(tester, left);
          await tapCard(tester, left);
          final marked = other();
          await tapBar(tester, Icons.visibility_outlined);
          await answer(tester);
          await settle(tester);
          expect(bar, findsNothing);
          expect(other().top, closeTo(marked.top, 1));
        });
      }

      for (final width in [390.0, 360.0]) {
        testWidgets('every button fits on a phone of $width wide', (
          tester,
        ) async {
          await pump(tester, Layout.phone, size: Size(width, 780));
          await tapHeaderButton(tester);
          for (final count in [0, 1, 2]) {
            expect(selectedCount(count), findsOneWidget);
            for (final icon in [
              Icons.close,
              Icons.visibility_outlined,
              Icons.visibility_off_outlined,
              Icons.flip_to_front,
              _removeIcon,
              Icons.more_vert,
            ]) {
              final rect = tester.getRect(barButton(icon));
              expect(rect.left, greaterThanOrEqualTo(0));
              expect(rect.right, lessThanOrEqualTo(width));
              expect(barButton(icon).hitTestable(), findsOneWidget);
            }
            if (count == 2) break;
            await showCard(tester, 'Movie ${count * 2}');
            await tapCard(tester, 'Movie ${count * 2}');
          }
          expect(tester.takeException(), isNull);

          // For several titles the menu holds what doesn't fit.
          await tapBar(tester, Icons.more_vert);
          expect(find.text('Add to Collection'), findsOneWidget);
          await tester.tap(find.text('Add to Playlist'));
          await settle(tester);
          expect(confirmDialog, findsOneWidget);
          await answer(tester);
          await tester.tap(find.text('My Playlist'));
          await settle(tester);
          expect(box.added.join(), '(pl-1, [t0, t2])');
        });
      }

      testWidgets('on a TV the two that add are in the menu', (
        tester,
      ) async {
        await pump(tester, Layout.tv);
        await focusTitle(tester, 'Movie 0');
        await tapHeaderButton(tester);
        await tapBar(tester, Icons.select_all);
        expect(barButton(Icons.playlist_add), findsNothing);
        await focusBarButton(tester, _removeIcon);
        await press(tester, LogicalKeyboardKey.arrowRight);
        await press(tester, LogicalKeyboardKey.select);
        await settle(tester);
        // Classic has a button of that name on the page under it.
        expect(find.text('Add to Playlist').hitTestable(), findsOneWidget);
        await press(tester, LogicalKeyboardKey.arrowDown);
        await press(tester, LogicalKeyboardKey.select);
        await settle(tester);
        expect(confirmDialog, findsOneWidget);
      });

      testWidgets('for one title the phone\'s menu is the card\'s own', (
        tester,
      ) async {
        await pump(tester, Layout.phone);
        await showCard(tester, 'Movie 0');
        await tester.longPress(card('Movie 0'));
        await settle(tester);
        await tapBar(tester, Icons.more_vert);
        expect(find.text('Add to Favorites'), findsOneWidget);
        await tester.tap(find.text('Remove from Collection'));
        await settle(tester);
        await answer(tester);
        expect(box.removed, [
          ['t0'],
        ]);
        expect(card('Movie 0'), findsNothing);
        expect(selectedCount(0), findsOneWidget);
      });
    });

    group('${style.name}: a remote', () {
      setUp(setUpMixed);

      testWidgets('goes up to the bar from the cards and back to the same '
          'one', (tester) async {
        await pump(tester, Layout.tv);
        await tapHeaderButton(tester);
        await focusTitle(tester, 'Movie 5');
        await pressToBar(tester, selecting);
        if (!selecting.tabsUnderBar) {
          await press(tester, LogicalKeyboardKey.arrowUp);
          expect(focusInBar, isTrue);
        }
        await pressToCards(tester, selecting);
        expect(focusedTitle, 'Movie 5');
        // With room for the ring around it.
        void expectClear(String title) {
          final rect = tester.getRect(card(title));
          expect(rect.top, greaterThan(tester.getRect(bar).bottom + 2));
        }

        if (selecting.tabs || selecting.together) return;
        // A row further down goes through the ones over it.
        await press(tester, LogicalKeyboardKey.arrowDown);
        expect(focusedTitle, startsWith('Series'));
        await settle(tester);
        expectClear(focusedTitle!);
        await press(tester, LogicalKeyboardKey.arrowUp);
        expect(focusedTitle, 'Movie 5');
        await settle(tester);
        expectClear('Movie 5');
      });

      for (final navbar in [
        if (!selecting.window) ...[NavbarPosition.top, NavbarPosition.left],
      ]) {
        testWidgets('reaches the bar from the page\'s own buttons with the '
            'navbar at the ${navbar.name}', (tester) async {
          await pump(tester, Layout.tv, navbar: navbar);
          final play = FocusManager.instance.primaryFocus!;
          await tapHeaderButton(tester);
          play.requestFocus();
          await settle(tester);
          await press(tester, LogicalKeyboardKey.arrowUp);
          // They're under the titles there.
          if (frost) {
            expect(focusedTitle, 'Movie 0');
            await press(tester, LogicalKeyboardKey.arrowUp);
          }
          expect(focusInBar, isTrue);
          await pressToCards(tester, selecting);
          expect(focusedTitle, 'Movie 0');
        });
      }

      testWidgets('is never stuck while the bar is up', (tester) async {
        await pump(tester, Layout.tv);
        await tapHeaderButton(tester);
        await focusTitle(tester, 'Movie 0');
        final problems = await crawlFocus(
          tester,
          screen: selecting.window
              ? titlesWindow
              : find.byType(ItemDetailScreen),
        );
        // The page's own buttons are left out of the way between the cards and
        // the bar until the mode ends.
        problems.removeWhere(
          (problem) =>
              (problem.startsWith('detail_') ||
                  problem.startsWith('detailBoxSetActionButtons')) &&
              problem.endsWith('is never reached'),
        );
        expect(problems, isEmpty, reason: problems.join('\n'));
      });

      testWidgets('goes on from its card when the mode ends in the bar', (
        tester,
      ) async {
        await pump(tester, Layout.tv);
        await tapHeaderButton(tester);
        await focusTitle(tester, 'Movie 5');
        await pressToBar(tester, selecting);
        await backAsPopRoute(tester);
        expect(bar, findsNothing);
        expect(focusedTitle, 'Movie 5');
      });

      // In a window the bar takes the place of the button.
      testWidgets('stays on the button that ended it', skip: selecting.window, (
        tester,
      ) async {
        await pump(tester, Layout.tv);
        // Classic opens just over the middle of its buttons.
        if (style == DetailScreenStyle.classic) {
          await press(tester, LogicalKeyboardKey.arrowDown);
          await press(tester, LogicalKeyboardKey.arrowLeft);
          await press(tester, LogicalKeyboardKey.arrowLeft);
          await press(tester, LogicalKeyboardKey.arrowLeft);
        }
        for (var i = 0; i < 4; i++) {
          if (focusedIcon == Icons.checklist) break;
          await press(tester, LogicalKeyboardKey.arrowRight);
          if (focusedIcon == Icons.checklist) break;
          await press(tester, LogicalKeyboardKey.arrowDown);
        }
        final button = FocusManager.instance.primaryFocus;
        await press(tester, LogicalKeyboardKey.select);
        await settle(tester);
        expect(bar, findsOneWidget);
        await press(tester, LogicalKeyboardKey.select);
        await settle(tester);
        expect(bar, findsNothing);
        expect(FocusManager.instance.primaryFocus, button);
      });

      testWidgets('lands next to what it removed, and on Play when nothing '
          'is left', (tester) async {
        await pump(tester, Layout.tv);
        final play = FocusManager.instance.primaryFocus;
        await tapHeaderButton(tester);
        await focusTitle(tester, 'Movie 7');
        await press(tester, LogicalKeyboardKey.select);
        await showCard(tester, selecting.tabs ? 'Movie 0' : 'Series 1');
        await tapBar(tester, _removeIcon);
        await answer(tester);
        await settle(tester);
        expect(bar, findsNothing);
        final next = switch (style) {
          DetailScreenStyle.nouveau => 'Series 6',
          _ when selecting.together => 'Series 1',
          _ => 'Movie 5',
        };
        expect(focusedTitle, next);
        // With room for the ring around it.
        expect(tester.getRect(card(next)).top, greaterThan(5));

        for (var tab = 0; tab < (selecting.tabs ? 3 : 1); tab++) {
          await tapHeaderButton(tester);
          await tapBar(tester, Icons.select_all);
          await focusBarButton(tester, _removeIcon);
          await press(tester, LogicalKeyboardKey.select);
          await answer(tester);
          await settle(tester);
          expect(bar, findsNothing);
        }
        expect(find.byIcon(Icons.checklist), findsNothing);
        switch (style) {
          case DetailScreenStyle.classic:
            expect(focusLabel, 'detailBoxSetActionButtons');
          // The window closed, with nothing left to show.
          case _ when selecting.window:
            expect(titlesWindow, findsNothing);
            expect(focusLabel, 'detailInitialContent');
          default:
            expect(FocusManager.instance.primaryFocus, play);
        }
        expect(tester.takeException(), isNull);
      });
    });

    group('${style.name}: a change made elsewhere', () {
      setUp(setUpMixed);

      testWidgets('shows at once and leaves the rest of the selection', (
        tester,
      ) async {
        await pump(tester, Layout.desktop);
        await showCard(tester, 'Movie 0');
        await clickHolding(tester, _control, card('Movie 0'));
        await tapCard(tester, 'Movie 2');
        final place = tester.getRect(card('Movie 0'));

        await changedElsewhere(tester, (items) {
          items.removeWhere((item) => item['Id'] == 't2');
          items.add(fakeItem('new', name: 'New film'));
        });

        expect(card('Movie 2'), findsNothing);
        expect(selectedCards(tester), {'Movie 0'});
        expect(selectedCount(1), findsOneWidget);
        expect(tester.getRect(card('Movie 0')), place);
        await showCard(tester, 'New film');
        expect(card('New film'), findsOneWidget);
      });

      testWidgets('waits for the page on top to close', (tester) async {
        await pump(tester, Layout.desktop);
        unawaited(router.push('/library'));
        await settle(tester);
        box.pages.clear();
        await changedElsewhere(
          tester,
          (items) => items.removeWhere((item) => item['Id'] == 't2'),
        );
        router.pop();
        await settle(tester);
        await settle(tester);
        await showCard(tester, 'Movie 0');
        expect(card('Movie 2'), findsNothing);
      });

      testWidgets('a removal here shows in the library under it', (
        tester,
      ) async {
        await prefs.set(UserPreferences.groupItemsIntoCollections, true);
        await pump(tester, Layout.desktop, overLibrary: true);
        // The library stays in sight beside a panel, with the same titles.
        final film = find.descendant(
          of: selecting.window
              ? titlesWindow
              : find.byType(ItemDetailScreen),
          matching: card('Movie 0'),
        );
        await tester.ensureVisible(film);
        await settle(tester);
        await clickHolding(tester, _control, film);
        await tapBar(tester, _removeIcon);
        await answer(tester);
        box.pages.clear();
        router.pop();
        await settle(tester);
        if (selecting.window) router.pop();
        await settle(tester);
        await settle(tester);
        expect(find.byType(LibraryBrowseScreen), findsOneWidget);
        expect(box.pages, isNotEmpty);
      });
    });
  }

  for (final selecting in selectingStyles.where((style) => style.window)) {
    final style = selecting.style;
    group('${style.name}: the window', () {
      setUp(setUpMixed);

      Future<void> pump(
        WidgetTester tester,
        Layout layout, {
        Size? size,
        bool open = true,
      }) async {
        await pumpCollection(tester, layout, style: style, size: size);
        if (open) await openTitles(tester);
      }

      // The page's own button, past the way tapHeaderButton picks one.
      final pageButton = find.descendant(
        of: find.byType(ItemDetailScreen),
        matching: find.byIcon(Icons.checklist),
      );

      for (final layout in Layout.values) {
        testWidgets('opens with the bar up from the page\'s own button on a '
            '${layout.name}', (tester) async {
          await pump(tester, layout, open: false);
          expect(pageButton, findsOneWidget);
          await tester.tap(pageButton);
          await settleFocus(tester);
          await settle(tester);
          expect(titlesWindow, findsOneWidget);
          expect(bar, findsOneWidget);
          expect(selectedCount(0), findsOneWidget);
          if (layout == Layout.tv) expect(focusedTitle, 'Movie 0');

          await backAsPopRoute(tester);
          expect(bar, findsNothing);
          expect(titlesWindow, findsOneWidget);
          await tapHeaderButton(tester);
          expect(bar, findsOneWidget);
        });
      }

      testWidgets('leaves the page under it as it was', (tester) async {
        await pump(tester, Layout.desktop);
        final before = tester.getRect(find.byType(TopToolbar));
        await tapHeaderButton(tester);
        expect(bar, findsOneWidget);
        expect(tester.getRect(find.byType(TopToolbar)), before);
        expect(find.byIcon(Icons.arrow_back), findsOneWidget);
      });

      Future<void> escKey(WidgetTester tester) async {
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await settle(tester);
      }

      // As the app does with a mouse's back button, and Android 13 with Back.
      Future<void> maybePop(WidgetTester tester) async {
        unawaited(router.routerDelegate.navigatorKey.currentState!.maybePop());
        await settle(tester);
      }

      Future<void> pop(WidgetTester tester) async {
        router.pop();
        await settle(tester);
      }

      Future<void> tapBeside(WidgetTester tester) async {
        await tester.tapAt(const Offset(12, 300));
        await settle(tester);
      }

      for (final (name, layouts, leave) in [
        ('Esc', Layout.values, escKey),
        ('a mouse\'s back button', [Layout.desktop], maybePop),
        ('a pop of the route', Layout.values, pop),
        ('a click beside it', [Layout.desktop], tapBeside),
      ]) {
        for (final layout in layouts) {
          testWidgets('$name on a ${layout.name} ends the selection, and only '
              'then closes it, twice over', (tester) async {
            await pump(tester, layout);
            for (var round = 0; round < 2; round++) {
              await tapHeaderButton(tester);
              await tapCard(tester, 'Movie 0');
              await leave(tester);
              expect(bar, findsNothing);
              expect(titlesWindow, findsOneWidget);
            }
            await leave(tester);
            await settle(tester);
            expect(titlesWindow, findsNothing);
            expect(find.byType(ItemDetailScreen), findsOneWidget);

            await openTitles(tester);
            await leave(tester);
            await settle(tester);
            expect(titlesWindow, findsNothing);
            expect(tester.takeException(), isNull);
          });
        }
      }

      testWidgets('closed and opened again at once it has the one bar', (
        tester,
      ) async {
        await pump(tester, Layout.desktop);
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 50));
        expect(titlesWindow, findsOneWidget);
        await tester.tap(pageButton);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 20));
        await tester.pump(const Duration(milliseconds: 20));
        expect(titlesWindow, findsNWidgets(2));
        expect(tester.takeException(), isNull);
        expect(bar, findsOneWidget);
        await settle(tester);
        expect(titlesWindow, findsOneWidget);
        await tapCard(tester, 'Movie 0');
        expect(selectedCount(1), findsOneWidget);
        await pressEsc(tester);
        expect(bar, findsNothing);
        expect(titlesWindow, findsOneWidget);
        expect(tester.takeException(), isNull);
      });

      testWidgets('a held Back ends only the selection', (tester) async {
        await pump(tester, Layout.tv);
        await tapHeaderButton(tester);
        await tester.sendKeyDownEvent(LogicalKeyboardKey.escape);
        await tester.sendKeyRepeatEvent(LogicalKeyboardKey.escape);
        await tester.sendKeyUpEvent(LogicalKeyboardKey.escape);
        await settle(tester);
        expect(bar, findsNothing);
        expect(titlesWindow, findsOneWidget);
      });

      testWidgets('its X makes way for the bar\'s, which ends the selection', (
        tester,
      ) async {
        await pump(tester, Layout.desktop);
        final close = find.descendant(
          of: titlesWindow,
          matching: find.byIcon(Icons.close),
        );
        expect(close.hitTestable(), findsOneWidget);
        await tapHeaderButton(tester);
        expect(close.hitTestable(), findsOneWidget);
        await tester.tap(close.hitTestable());
        await settle(tester);
        expect(bar, findsNothing);
        await tester.tap(close.hitTestable());
        await settle(tester);
        await settle(tester);
        expect(titlesWindow, findsNothing);
      });

      testWidgets('the bar has no names and fits, and the titles stay where '
          'they are', (tester) async {
        for (final layout in Layout.values) {
          await pump(tester, layout);
          final before = tester.getRect(card('Movie 0'));
          await tapHeaderButton(tester);
          await tapBar(tester, Icons.select_all);
          expect(tester.getRect(card('Movie 0')), before);
          expect(
            find.descendant(of: bar, matching: find.text('Mark as Watched')),
            findsNothing,
          );
          for (final icon in [
            Icons.close,
            Icons.deselect,
            Icons.flip_to_front,
            Icons.visibility_outlined,
            _removeIcon,
          ]) {
            expect(barButton(icon).hitTestable(), findsOneWidget);
          }
          expect(tester.takeException(), isNull);
          await tester.pumpWidget(const SizedBox.shrink());
        }
      });

      for (final layout in [Layout.phone, Layout.desktop]) {
        testWidgets('taking a title out of many on a ${layout.name} leaves the '
            'ones before it in place', (tester) async {
          await setUpAgain(films(40));
          await pump(tester, layout);
          await tapHeaderButton(tester);
          await showCard(tester, 'Title 20');
          await tapCard(tester, 'Title 20');
          final before = tester.getRect(card('Title 19'));
          await tapBar(tester, _removeIcon);
          await answer(tester);
          await settle(tester);
          expect(card('Title 20'), findsNothing);
          expect(tester.getRect(card('Title 19')), before);
        });
      }

      testWidgets('a remote goes up to its button and down again, and never '
          'starts on it', (tester) async {
        await pump(tester, Layout.tv);
        expect(focusedTitle, 'Movie 0');
        await press(tester, LogicalKeyboardKey.arrowRight);
        expect(focusedTitle, 'Movie 2');
        await press(tester, LogicalKeyboardKey.arrowUp);
        expect(focusLabel, 'SpotlightModalSelect');
        await press(tester, LogicalKeyboardKey.arrowDown);
        expect(focusedTitle, 'Movie 2');
        await press(tester, LogicalKeyboardKey.arrowUp);
        await press(tester, LogicalKeyboardKey.select);
        await settle(tester);
        expect(focusInBar, isTrue);
        await press(tester, LogicalKeyboardKey.arrowDown);
        expect(focusedTitle, 'Movie 2');
        await press(tester, LogicalKeyboardKey.arrowDown);
        expect(focusedTitle, startsWith('Series'));
      });

      testWidgets('a question and the menu give the focus back in it', (
        tester,
      ) async {
        await pump(tester, Layout.tv);
        await tapHeaderButton(tester);
        await focusTitle(tester, 'Movie 2');
        await press(tester, LogicalKeyboardKey.select);
        await focusBarButton(tester, _removeIcon);
        await press(tester, LogicalKeyboardKey.select);
        expect(confirmDialog, findsOneWidget);
        await answer(tester, yes: false);
        expect(focusInBar, isTrue);
        await tapBar(tester, Icons.close);
        expect(focusedTitle, 'Movie 2');

        await tester.sendKeyDownEvent(LogicalKeyboardKey.select);
        await tester.pump(const Duration(seconds: 1));
        await tester.sendKeyUpEvent(LogicalKeyboardKey.select);
        await settle(tester);
        expect(find.text('Select'), findsOneWidget);
        await backAsPopRoute(tester);
        await settleFocus(tester);
        expect(find.text('Select'), findsNothing);
        expect(focusedTitle, 'Movie 2');
        expect(titlesWindow, findsOneWidget);
      });

      testWidgets('the menu marks a title and takes one out, and shows it at '
          'once', (tester) async {
        await pump(tester, Layout.desktop);
        await rightClick(tester, card('Movie 0'));
        await tester.tap(find.text('Mark as Watched'));
        await settle(tester);
        expect(showsPlayed(tester, 'Movie 0'), isTrue);

        await rightClick(tester, card('Movie 0'));
        await tester.tap(find.text('Remove from Collection'));
        await settle(tester);
        await answer(tester);
        expect(box.removed, [
          ['t0'],
        ]);
        expect(card('Movie 0'), findsNothing);
        expect(card('Movie 2'), findsOneWidget);
      });

      testWidgets('Play in the menu opens over it, and Back comes back to it', (
        tester,
      ) async {
        await pump(tester, Layout.desktop);
        await rightClick(tester, card('Movie 0'));
        await tester.tap(find.text('Play'));
        await settle(tester);
        await settle(tester);
        expect(opened, findsOneWidget);
        await backAsPopRoute(tester);
        await settle(tester);
        expect(opened, findsNothing);
        expect(titlesWindow, findsOneWidget);
        await backAsPopRoute(tester);
        await settle(tester);
        expect(titlesWindow, findsNothing);
        expect(find.byType(ItemDetailScreen), findsOneWidget);
      });

      for (final refuses in [false, true]) {
        testWidgets('the last title out with the menu closes it'
            '${refuses ? ', unless the server refuses' : ''}', (tester) async {
          await setUpAgain(films(1));
          await pump(tester, Layout.desktop);
          box.removeGate = Completer();
          if (refuses) box.refuses.add('m0');
          await rightClick(tester, card('Title 0'));
          await tester.tap(find.text('Remove from Collection'));
          await settle(tester);
          await answer(tester);
          expect(card('Title 0'), findsNothing);
          expect(titlesWindow, findsOneWidget);
          box.removeGate!.complete();
          await settle(tester);
          await settle(tester);
          expect(titlesWindow, refuses ? findsOneWidget : findsNothing);
          expect(card('Title 0'), refuses ? findsOneWidget : findsNothing);
          expect(find.byType(ItemDetailScreen), findsOneWidget);
          refuses
              ? expectMessage(selecting, 'remove')
              : expect(focusLabel, 'detailInitialContent');
          expect(tester.takeException(), isNull);
        });
      }

      testWidgets('doesn\'t take a page over it along when the last title goes',
          (tester) async {
        await setUpAgain(films(1));
        await pump(tester, Layout.desktop);
        box.removeGate = Completer();
        await rightClick(tester, card('Title 0'));
        await tester.tap(find.text('Remove from Collection'));
        await settle(tester);
        await answer(tester);
        unawaited(router.push('/elsewhere'));
        await settle(tester);
        box.removeGate!.complete();
        await settle(tester);
        await settle(tester);
        expect(opened, findsOneWidget);
        router.pop();
        await settle(tester);
        await settle(tester);
        expect(opened, findsNothing);
        expect(titlesWindow, findsNothing);
        expect(find.byType(ItemDetailScreen), findsOneWidget);
      });

      testWidgets('closes when the last title went elsewhere, once what is '
          'over it is gone', (tester) async {
        await setUpAgain(films(1));
        await pump(tester, Layout.desktop);
        await clickHolding(tester, _control, card('Title 0'));
        await tapBar(tester, Icons.visibility_outlined);
        expect(confirmDialog, findsOneWidget);
        await changedElsewhere(tester, (items) => items.clear());
        expect(confirmDialog, findsOneWidget);
        await answer(tester, yes: false);
        await settle(tester);
        await settle(tester);
        expect(titlesWindow, findsNothing);
        expect(find.byType(ItemDetailScreen), findsOneWidget);
        expect(tester.takeException(), isNull);
      });

      testWidgets('keeps a remote in it when the card with the focus goes '
          'elsewhere', (tester) async {
        await pump(tester, Layout.tv);
        await focusTitle(tester, 'Movie 7');
        await changedElsewhere(
          tester,
          (items) => items.removeWhere((item) => item['Id'] == 't7'),
        );
        await settleFocus(tester);
        expect(focusedTitle, 'Movie 5');
        // Another title that goes leaves the focus on the one that has it.
        await changedElsewhere(
          tester,
          (items) => items.removeWhere((item) => item['Id'] == 't0'),
        );
        await settleFocus(tester);
        expect(focusedTitle, 'Movie 5');
      });

      testWidgets('loads on while its titles don\'t fill it, and leaves a page '
          'that failed alone', (tester) async {
        await setUpAgain(films(60));
        box.failsLater = true;
        await pump(tester, Layout.desktop, size: const Size(1280, 3200));
        expect(card('Title 49'), findsOneWidget);
        final asked = box.pages.length;
        await settle(tester);
        await settle(tester);
        expect(box.pages, hasLength(asked));
        await tester.pumpWidget(const SizedBox.shrink());

        box.failsLater = false;
        await pump(tester, Layout.desktop, size: const Size(1280, 3200));
        await settle(tester);
        expect(card('Title 59'), findsOneWidget);
      });

      testWidgets('Kids Mode has no button, no menu and no bar in it', (
        tester,
      ) async {
        await prefs.set(UserPreferences.kidsModeEnabled, true);
        for (final layout in Layout.values) {
          await pump(tester, layout);
          expect(titlesWindow, findsOneWidget);
          expect(card('Movie 0'), findsOneWidget);
          expect(find.byIcon(Icons.checklist), findsNothing);
          if (layout == Layout.desktop) {
            await clickHolding(tester, _control, card('Movie 0'));
            expect(opened, findsOneWidget);
          } else {
            await tester.longPress(card('Movie 0'));
            await settle(tester);
          }
          expect(bar, findsNothing);
          expect(marks, findsNothing);
          expect(find.text('Mark as Watched'), findsNothing);
          await tester.pumpWidget(const SizedBox.shrink());
        }
      });
    });
  }

  testWidgets('premiere: Up from any of its buttons goes to the bar, and only '
      'while that is up', (tester) async {
    await setUpMixed();
    await pumpCollection(
      tester,
      Layout.tv,
      style: DetailScreenStyle.premiere,
      navbar: NavbarPosition.left,
    );
    await press(tester, LogicalKeyboardKey.arrowRight);
    final button = FocusManager.instance.primaryFocus!;
    expect(focusedIcon, Icons.checklist);
    await press(tester, LogicalKeyboardKey.arrowUp);
    expect(FocusManager.instance.primaryFocus, button);

    await press(tester, LogicalKeyboardKey.select);
    await settle(tester);
    await press(tester, LogicalKeyboardKey.arrowUp);
    expect(focusInBar, isTrue);
  });

  testWidgets('premiere: the picture goes on behind the bar and scrolls with '
      'the page', (tester) async {
    await setUpMixed();
    await pumpCollection(
      tester,
      Layout.desktop,
      style: DetailScreenStyle.premiere,
    );
    final pictures = find.byType(DetailBackdropImage);
    double top(Finder picture) => tester.getTopLeft(picture).dy;
    expect(top(pictures), 0);
    await tapHeaderButton(tester);
    expect(pictures, findsNWidgets(2));
    await showCard(tester, 'Movie 0');
    expect(top(pictures.first), lessThan(0));
    expect(top(pictures.last), top(pictures.first));
    await showTop(tester);
    expect([top(pictures.first), top(pictures.last)], [0, 0]);
    await tapBar(tester, Icons.close);
    expect(pictures, findsOneWidget);
  });

  testWidgets('classic: Shift+click counts in the order of release, which is '
      'how it shows them', (tester) async {
    await setUpCollection(
      FakeCollectionServer(
        items: [
          for (final (id, year) in [
            ('last', 2010),
            ('first', 2001),
            ('third', 2005),
            ('second', 2003),
          ])
            fakeItem(id, name: id, year: year),
        ],
      ),
    );
    await pumpCollection(
      tester,
      Layout.desktop,
      style: DetailScreenStyle.classic,
    );
    await showCard(tester, 'first');
    await clickHolding(tester, _control, card('first'));
    await clickHolding(tester, _shift, card('third'));
    expect(selectedCards(tester), {'first', 'second', 'third'});
  });

  for (final style in const [
    DetailScreenStyle.classic,
    DetailScreenStyle.stage,
    DetailScreenStyle.premiere,
    DetailScreenStyle.nouveau,
    DetailScreenStyle.marquee,
  ]) {
    testWidgets('${style.name}: Back on a TV ends the selection before it '
        'scrolls the page back up', (tester) async {
      await setUpMixed();
      await pumpCollection(tester, Layout.tv, style: style);
      // All of it fits a TV otherwise, with nothing to scroll.
      if (style == DetailScreenStyle.marquee) {
        tester.view.physicalSize = const Size(960, 360);
        await settle(tester);
      }
      await tapHeaderButton(tester);
      await focusTitle(tester, 'Series 4');
      final place = tester.getRect(card('Series 4'));
      await backAsPopRoute(tester);
      expect(bar, findsNothing);
      expect(focusedTitle, 'Series 4');
      expect(tester.getRect(card('Series 4')).top, closeTo(place.top, 1));

      await backAsPopRoute(tester);
      expect(find.byType(ItemDetailScreen), findsOneWidget);
      expect(tester.getRect(card('Series 4')).top, greaterThan(place.top));
      await backAsPopRoute(tester);
      expect(find.byType(ItemDetailScreen), findsNothing);
    });
  }

  testWidgets('classic: a remote lands on Play once the last title went, and '
      'its crew with it', (tester) async {
    await setUpCollection(
      FakeCollectionServer(
        items: [
          for (final film in films(2))
            {
              ...film,
              'People': const [
                {'Name': 'A Director', 'Id': 'p', 'Type': 'Director'},
              ],
            },
        ],
      ),
    );
    await pumpCollection(
      tester,
      Layout.tv,
      style: DetailScreenStyle.classic,
      fromCard: false,
    );
    expect(find.text('A Director'), findsOneWidget);
    await tapHeaderButton(tester);
    await tapBar(tester, Icons.select_all);
    await focusBarButton(tester, _removeIcon);
    await press(tester, LogicalKeyboardKey.select);
    await answer(tester);
    await settle(tester);
    expect(find.text('A Director'), findsNothing);
    expect(focusLabel, 'detailBoxSetActionButtons');
  });

  testWidgets('classic: a remote leaves a row where it was scrolled to, and '
      'finds the same card on the way back', (tester) async {
    await setUpCollection(
      FakeCollectionServer(
        items: [
          for (var i = 0; i < 20; i++)
            fakeItem('m$i', name: 'Title $i', year: 1990 + i),
          fakeItem('s', name: 'A show', type: 'Series'),
        ],
      ),
    );
    await pumpCollection(tester, Layout.tv, style: DetailScreenStyle.classic);
    await tapHeaderButton(tester);
    await focusTitle(tester, 'Title 0');
    for (var i = 0; i < 9; i++) {
      await press(tester, LogicalKeyboardKey.arrowRight);
    }
    final left = tester.getRect(card('Title 9')).left;
    await press(tester, LogicalKeyboardKey.arrowDown);
    expect(focusedTitle, 'A show');
    await press(tester, LogicalKeyboardKey.arrowUp);
    expect(focusedTitle, 'Title 9');
    expect(tester.getRect(card('Title 9')).left, left);
  });

  group('quickLook:', () {
    setUp(setUpMixed);

    Future<void> pump(WidgetTester tester, Layout layout, {Size? size}) =>
        pumpCollection(
          tester,
          layout,
          style: DetailScreenStyle.quickLook,
          size: size,
        );

    for (final layout in [Layout.desktop, Layout.phone]) {
      testWidgets('a tap beside the panel on a ${layout.name} ends the '
          'selection first, and closes the panel after', (tester) async {
        await pump(tester, layout);
        await tapHeaderButton(tester);
        await tester.tapAt(const Offset(20, 20));
        await settle(tester);
        expect(bar, findsNothing);
        expect(find.byType(ItemDetailScreen), findsOneWidget);
        await tester.tapAt(const Offset(20, 20));
        await settle(tester);
        expect(find.byType(ItemDetailScreen), findsNothing);
      });
    }

    for (final layout in [Layout.desktop, Layout.phone]) {
      testWidgets('the button to the full page makes room for the titles on '
          'a ${layout.name}, without moving the end of the page', (
        tester,
      ) async {
        await pump(tester, layout);
        final open = find
            .byKey(const ValueKey('quick-look-open'))
            .hitTestable();
        expect(open, findsOneWidget);
        final scroll = Scrollable.of(
          tester.element(find.text('Movies')),
        ).position;
        scroll.jumpTo(scroll.maxScrollExtent);
        await settle(tester);
        double place() => tester.getRect(card('Series 1')).top;
        final before = place();

        layout == Layout.phone
            ? await tester.longPress(card('Series 1'))
            : await clickHolding(tester, _control, card('Series 1'));
        await settle(tester);
        expect(selectedCards(tester), {'Series 1'});
        expect(open, findsNothing);
        expect(place(), closeTo(before, 0.01));
        await tapBar(tester, Icons.close);
        expect(open, findsOneWidget);
        expect(place(), closeTo(before, 0.01));
      });
    }

    testWidgets('the sheet on a phone reaches up for the bar, and nothing on '
        'it moves', (tester) async {
      await pump(tester, Layout.phone);
      final sheet = tester.getRect(quickLookPanel);
      final first = tester.getRect(card('Movie 0'));
      await tester.longPress(card('Movie 0'));
      await settle(tester);
      expect(tester.getRect(quickLookPanel).top, lessThan(sheet.top));
      expect(tester.getRect(card('Movie 0')), first);
      expect(
        tester.getRect(find.text('The Box')).top,
        greaterThanOrEqualTo(tester.getRect(bar).bottom),
      );
      await tapBar(tester, Icons.close);
      expect(tester.getRect(quickLookPanel), sheet);
    });

    for (final width in [1280.0, 800.0]) {
      testWidgets('the bar stays in the panel of a window of $width wide, '
          'with every button in sight', (tester) async {
        await pump(tester, Layout.desktop, size: Size(width, 800));
        await tapHeaderButton(tester);
        await tapBar(tester, Icons.select_all);
        final panel = tester.getRect(quickLookPanel);
        final icons = [
          Icons.close,
          Icons.flip_to_front,
          Icons.visibility_outlined,
          Icons.visibility_off_outlined,
          _removeIcon,
          if (width > 1000) ...[
            Icons.collections_bookmark,
            Icons.playlist_add,
          ] else
            Icons.more_vert,
        ];
        for (final icon in icons) {
          expect(barButton(icon).hitTestable(), findsOneWidget);
          final rect = tester.getRect(barButton(icon));
          expect(rect.left, greaterThanOrEqualTo(panel.left));
          expect(rect.right, lessThanOrEqualTo(panel.right));
        }
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('on a TV the bar has no names', (tester) async {
      await pump(tester, Layout.tv);
      await tapHeaderButton(tester);
      expect(
        find.descendant(of: bar, matching: find.text('Select All')),
        findsNothing,
      );
    });
  });

  group('modern:', () {
    Future<void> pump(
      WidgetTester tester,
      Layout layout, {
      DetailScreenStyle style = DetailScreenStyle.modern,
    }) => pumpCollection(tester, layout, style: style);

    testWidgets('another tab drops the selection and leaves the bar up', (
      tester,
    ) async {
      await setUpMixed();
      await pump(tester, Layout.desktop);
      await tapHeaderButton(tester);
      await tapBar(tester, Icons.select_all);
      expect(selectedCount(4), findsOneWidget);

      await openTab(tester, 'Series');
      expect(selectedCount(0), findsOneWidget);
      await tapBar(tester, Icons.flip_to_front);
      expect(selectedCards(tester), {'Series 1', 'Series 4', 'Series 6'});

      await openTab(tester, 'Playlist');
      expect(selectedCount(0), findsOneWidget);
      expect(marks, findsNothing);
      await tapBar(tester, Icons.select_all);
      expect(selectedCount(0), findsOneWidget);

      await openTab(tester, 'Movies');
      expect(selectedCount(0), findsOneWidget);
      expect(marks, findsNWidgets(4));
      expect(tester.takeException(), isNull);
    });

    for (final expanded in [true, false]) {
      testWidgets('the button goes to the first tab with something to select '
          'from ${expanded ? 'one without' : 'none open'}', (tester) async {
        await setUpCollection(
          FakeCollectionServer(
            items: [
              fakeItem('tmdb:movie:5', name: 'Missing film'),
              ...mixedTitles().where((item) => item['Type'] != 'Movie'),
            ],
          ),
        );
        await prefs.set(UserPreferences.detailExpandedTabs, expanded);
        await pump(tester, Layout.desktop);
        if (expanded) await openTab(tester, 'Playlist');
        expect(card('Series 1'), findsNothing);
        await tapHeaderButton(tester);
        expect(bar, findsOneWidget);
        expect(card('Series 1'), findsOneWidget);
        expect(marks, findsNWidgets(3));
        await tapBar(tester, Icons.select_all);
        expect(selectedCount(3), findsOneWidget);
      });
    }

    testWidgets('Select All takes every film, also when the rest of the '
        'collection is mostly shows', (tester) async {
      await setUpCollection(
        FakeCollectionServer(
          items: [
            ...films(10),
            for (var i = 0; i < 100; i++) fakeItem('s$i', type: 'Series'),
            for (var i = 10; i < 25; i++) fakeItem('m$i', name: 'Title $i'),
          ],
        ),
      );
      await pump(tester, Layout.desktop);
      await tapHeaderButton(tester);
      await tapBar(tester, Icons.select_all);
      await settle(tester);
      expect(selectedCount(25), findsOneWidget);
      expect(barButton(Icons.deselect), findsOneWidget);
    });

    testWidgets('loads on while its titles don\'t fill the window, and leaves '
        'a page that failed alone', (tester) async {
      Future<void> open() => pumpCollection(
        tester,
        Layout.desktop,
        style: DetailScreenStyle.modern,
        size: const Size(1280, 3200),
      );
      await setUpCollection(FakeCollectionServer(items: films(75)));
      await open();
      await settle(tester);
      expect(card('Title 74'), findsOneWidget);
      await tester.pumpWidget(const SizedBox.shrink());

      box.failsLater = true;
      await open();
      final asked = box.pages.length;
      await settle(tester);
      await settle(tester);
      expect(box.pages, hasLength(asked));
      expect(card('Title 49'), findsOneWidget);
    });

    testWidgets('loads on for a tab with few titles, past pages without any', (
      tester,
    ) async {
      await setUpCollection(
        FakeCollectionServer(
          items: [
            ...films(3),
            for (var i = 0; i < 120; i++) fakeItem('s$i', type: 'Series'),
            fakeItem('m3', name: 'Title 3'),
          ],
        ),
      );
      await pumpCollection(
        tester,
        Layout.desktop,
        style: DetailScreenStyle.modern,
        size: const Size(1280, 1500),
      );
      await settle(tester);
      expect(card('Title 3'), findsOneWidget);
    });

    testWidgets('the open tab stays when one loads in front of it', (
      tester,
    ) async {
      await setUpCollection(
        FakeCollectionServer(
          items: [
            for (var i = 0; i < 60; i++) fakeItem('s$i', type: 'Series'),
            ...films(5),
          ],
        ),
      );
      await pump(tester, Layout.desktop);
      expect(find.text('Movies'), findsNothing);
      await tapHeaderButton(tester);
      await tapBar(tester, Icons.select_all);
      await settle(tester);
      expect(find.text('Movies'), findsOneWidget);
      expect(selectedCount(60), findsOneWidget);
      expect(card('s0'), findsOneWidget);
    });

    for (final expanded in [true, false]) {
      testWidgets('a tab that went with its last title makes way for the '
          'others, with Expanded Tabs ${expanded ? 'on' : 'off'}', (
        tester,
      ) async {
        await setUpMixed();
        await prefs.set(UserPreferences.detailExpandedTabs, expanded);
        await pump(tester, Layout.tv);
        await tapHeaderButton(tester);
        await openTab(tester, 'Series');
        await tapBar(tester, Icons.select_all);
        await focusBarButton(tester, _removeIcon);
        await press(tester, LogicalKeyboardKey.select);
        await answer(tester);
        await settle(tester);
        expect(bar, findsNothing);
        expect(find.text('Series'), findsNothing);
        expect(focusedTitle, startsWith('Movie'));
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('Shift+click counts in the order of the playlist, which is how '
        'it shows them', (tester) async {
      await setUpCollection(FakeCollectionServer(items: films(4)));
      box.playlistOrder = ['m2', 'm0', 'm3', 'm1'];
      await pump(tester, Layout.desktop);
      await showCard(tester, 'Title 2');
      expect(
        tester.getRect(card('Title 2')).left,
        lessThan(tester.getRect(card('Title 0')).left),
      );
      await clickHolding(tester, _control, card('Title 2'));
      await clickHolding(tester, _shift, card('Title 3'));
      expect(selectedCards(tester), {'Title 2', 'Title 0', 'Title 3'});
    });

    testWidgets('Back on a TV ends the selection before it scrolls the page '
        'back up', (tester) async {
      await setUpCollection(FakeCollectionServer(items: films(40)));
      await pump(tester, Layout.tv);
      await tapHeaderButton(tester);
      await focusTitle(tester, 'Title 30');
      final place = tester.getRect(card('Title 30'));
      await backAsPopRoute(tester);
      expect(bar, findsNothing);
      expect(focusedTitle, 'Title 30');
      expect(tester.getRect(card('Title 30')).top, closeTo(place.top, 1));

      await backAsPopRoute(tester);
      expect(find.byType(ItemDetailScreen), findsOneWidget);
      await backAsPopRoute(tester);
      expect(find.byType(ItemDetailScreen), findsNothing);
    });

    testWidgets('a remote goes from the button by the tabs to the titles of '
        'another one', (tester) async {
      await setUpMixed();
      await pump(tester, Layout.tv);
      await press(tester, LogicalKeyboardKey.arrowRight);
      expect(focusedIcon, Icons.checklist);
      await press(tester, LogicalKeyboardKey.select);
      await press(tester, LogicalKeyboardKey.arrowDown);
      expect(focusLabel, 'tab_0');
      await press(tester, LogicalKeyboardKey.arrowRight);
      expect(focusLabel, 'tab_1');
      expect(bar, findsOneWidget);
      await press(tester, LogicalKeyboardKey.arrowDown);
      await settle(tester);
      expect(focusedTitle, 'Series 1');
      await press(tester, LogicalKeyboardKey.arrowRight);
      await press(tester, LogicalKeyboardKey.select);
      expect(selectedCards(tester), {'Series 4'});
      for (final (key, tab) in [
        (LogicalKeyboardKey.arrowUp, true),
        (LogicalKeyboardKey.arrowUp, false),
        (LogicalKeyboardKey.arrowDown, true),
      ]) {
        await press(tester, key);
        tab ? expect(focusLabel, 'tab_1') : expect(focusInBar, isTrue);
      }
      await press(tester, LogicalKeyboardKey.arrowDown);
      expect(focusedTitle, 'Series 4');
      expect(selectedCards(tester), {'Series 4'});
    });

    for (final layout in [Layout.tv, Layout.desktop]) {
      for (final expanded in [true, false]) {
        testWidgets('arrows on a ${layout.name} go by the tabs in sight, with '
            'Expanded Tabs ${expanded ? 'on' : 'off'}', (tester) async {
          await setUpCollection(FakeCollectionServer(items: films(40)));
          await prefs.set(UserPreferences.detailExpandedTabs, expanded);
          await pump(tester, layout);
          await tapHeaderButton(tester);
          await focusTitle(tester, 'Title 2');
          await press(tester, LogicalKeyboardKey.arrowUp);
          await settle(tester);
          expect(focusLabel, 'tab_0');
          expect(
            tester.getRect(find.text('Movies')).top,
            greaterThan(tester.getRect(bar).bottom),
          );
          await press(tester, LogicalKeyboardKey.arrowUp);
          expect(focusInBar, isTrue);
          await press(tester, LogicalKeyboardKey.arrowUp);
          expect(focusInBar, isTrue);
          await press(tester, LogicalKeyboardKey.arrowDown);
          expect(focusLabel, 'tab_0');
          await press(tester, LogicalKeyboardKey.arrowDown);
          expect(focusedTitle, 'Title 2');

          // Further down they're out of sight, and it's straight back.
          await focusTitle(tester, 'Title 30');
          await focusBarButton(tester, Icons.close);
          await press(tester, LogicalKeyboardKey.arrowDown);
          expect(focusedTitle, 'Title 30');
        });
      }
    }

    testWidgets('a remote that started on a card gets to another tab with '
        'arrows, with the bar still up', (tester) async {
      await setUpMixed();
      await pump(tester, Layout.tv);
      await focusTitle(tester, 'Movie 2');
      await tester.sendKeyDownEvent(LogicalKeyboardKey.select);
      await tester.pump(const Duration(seconds: 1));
      await tester.sendKeyUpEvent(LogicalKeyboardKey.select);
      await settle(tester);
      await tester.tap(find.text('Select'));
      await settle(tester);
      await press(tester, LogicalKeyboardKey.arrowUp);
      expect(focusLabel, 'tab_0');
      expect(selectedCards(tester), {'Movie 2'});
      await press(tester, LogicalKeyboardKey.arrowRight);
      await press(tester, LogicalKeyboardKey.arrowDown);
      await settle(tester);
      expect(selectedCount(0), findsOneWidget);
      await press(tester, LogicalKeyboardKey.select);
      expect(selectedCards(tester), {'Series 1'});
    });

    testWidgets('a remote goes from the bar to the tabs when the open one has '
        'no titles', (tester) async {
      await setUpMixed();
      await pump(tester, Layout.tv);
      await tapHeaderButton(tester);
      await openTab(tester, 'Playlist');
      await focusBarButton(tester, Icons.close);
      await press(tester, LogicalKeyboardKey.arrowDown);
      expect(focusLabel, startsWith('tab_'));
      await press(tester, LogicalKeyboardKey.arrowUp);
      expect(focusInBar, isTrue);
    });

    testWidgets('selects in the full page that Quick Look opens too', (
      tester,
    ) async {
      await setUpMixed();
      await pump(
        tester,
        Layout.desktop,
        style: DetailScreenStyle.quickLook,
      );
      await tester.tap(
        find.byKey(const ValueKey('quick-look-open')).hitTestable(),
      );
      await tester.pump(const Duration(seconds: 3));
      await settle(tester);
      expect(find.byType(QuickLookFrame), findsNothing);
      await showCard(tester, 'Movie 0');
      await clickHolding(tester, _control, card('Movie 0'));
      expect(selectedCards(tester), {'Movie 0'});
    });
  });

  group('nouveau:', () {
    setUp(setUpMixed);

    Future<void> pump(
      WidgetTester tester,
      Layout layout, {
      NavbarPosition navbar = NavbarPosition.top,
    }) => pumpCollection(
      tester,
      layout,
      style: DetailScreenStyle.nouveau,
      navbar: navbar,
    );

    final playlist = find.byType(NouveauLandscapeMediaCard);

    testWidgets('the playlist under the titles has no marks, and still opens '
        'them', (tester) async {
      await pump(tester, Layout.desktop);
      await tapHeaderButton(tester);
      await tapBar(tester, Icons.select_all);
      final film = find
          .descendant(of: playlist, matching: find.text('Movie 0'))
          .first;
      await tester.ensureVisible(film);
      await settle(tester);
      expect(find.descendant(of: playlist, matching: marks), findsNothing);
      await tester.tap(film);
      await settle(tester);
      expect(opened, findsOneWidget);
      router.pop();
      await settle(tester);
      expect(selectedCount(8), findsOneWidget);
    });

    testWidgets('OK takes a title in and out, and a held one does nothing '
        'more', (tester) async {
      await pump(tester, Layout.tv);
      await tapHeaderButton(tester);
      await focusTitle(tester, 'Series 1');
      await press(tester, LogicalKeyboardKey.select);
      expect(selectedCards(tester), {'Series 1'});
      await press(tester, LogicalKeyboardKey.arrowRight);
      expect(focusedTitle, 'Movie 2');
      await press(tester, LogicalKeyboardKey.select);
      expect(selectedCards(tester), {'Series 1', 'Movie 2'});
      await press(tester, LogicalKeyboardKey.select);
      expect(selectedCards(tester), {'Series 1'});

      await tester.sendKeyDownEvent(LogicalKeyboardKey.select);
      await tester.pump(const Duration(seconds: 1));
      await tester.sendKeyUpEvent(LogicalKeyboardKey.select);
      await settle(tester);
      expect(find.text('Add to Favorites'), findsNothing);
      expect(selectedCards(tester), {'Series 1'});
    });

    testWidgets('Left of the first title stays there while the sidebar is '
        'gone', (tester) async {
      await pump(tester, Layout.tv, navbar: NavbarPosition.left);
      await tapHeaderButton(tester);
      await focusTitle(tester, 'Movie 0');
      await press(tester, LogicalKeyboardKey.arrowLeft);
      expect(focusedTitle, 'Movie 0');
    });

    for (final fails in [false, true]) {
      testWidgets('the row keeps its place while a slow server is asked for '
          'the titles${fails ? ', and goes when that fails' : ''}', (
        tester,
      ) async {
        final first = box.pageGates[0] = Completer<void>();
        // Long after the page stopped waiting for its buttons.
        await pump(tester, Layout.desktop);
        expect(find.text('Collection'), findsOneWidget);
        expect(find.byType(NouveauPosterCard), findsNothing);
        final place = tester.getRect(playlist.first);

        fails ? first.completeError(StateError('offline')) : first.complete();
        await settle(tester);
        if (fails) {
          expect(find.text('Collection'), findsNothing);
          expect(tester.getRect(playlist.first).top, lessThan(place.top));
        } else {
          expect(card('Movie 0'), findsOneWidget);
          expect(tester.getRect(playlist.first), place);
        }
      });
    }

    testWidgets('the last title goes from both rows', (tester) async {
      await pump(tester, Layout.tv);
      final play = FocusManager.instance.primaryFocus;
      expect(playlist, findsWidgets);
      expect(find.text('Collection'), findsOneWidget);
      await tapHeaderButton(tester);
      await tapBar(tester, Icons.select_all);
      await focusBarButton(tester, _removeIcon);
      await press(tester, LogicalKeyboardKey.select);
      await answer(tester);
      await settle(tester);
      expect(find.byType(NouveauPosterCard), findsNothing);
      expect(playlist, findsNothing);
      expect(find.text('Collection'), findsNothing);
      expect(FocusManager.instance.primaryFocus, play);
      expect(tester.takeException(), isNull);
    });
  });

  group('marquee:', () {
    // The first three watched, so Play goes on with the fourth.
    setUp(
      () => setUpCollection(
        FakeCollectionServer(
          items: [
            for (var i = 0; i < 8; i++)
              {
                ...fakeItem(
                  'm$i',
                  name: 'Title $i',
                  year: 2000 + (i * 3) % 8,
                  played: i < 3,
                ),
                'People': const [
                  {'Name': 'An Actor', 'Id': 'p', 'Type': 'Actor'},
                ],
              },
          ],
        ),
      ),
    );

    Future<void> pump(
      WidgetTester tester,
      Layout layout, {
      NavbarPosition navbar = NavbarPosition.top,
    }) => pumpCollection(
      tester,
      layout,
      style: DetailScreenStyle.marquee,
      navbar: navbar,
    );

    final sort = find.byType(MarqueeSortButton);

    Future<void> openMarqueeTab(WidgetTester tester, String name) async {
      final tab = find.descendant(
        of: find.byType(MarqueeTabs),
        matching: find.text(name),
      );
      await tester.ensureVisible(tab);
      await tester.tap(tab);
      await settle(tester);
    }

    for (final layout in [Layout.phone, Layout.desktop]) {
      testWidgets('the row on a ${layout.name} stays on the title it was '
          'scrolled to', (tester) async {
        await pump(tester, layout);
        double left(String title) => tester.getRect(card(title)).left;
        final next = left('Title 3');
        if (layout == Layout.phone) {
          // It opens on the one Play goes on with.
          expect(next, 16);
          await tester.longPress(card('Title 4'));
        } else {
          await clickHolding(tester, _control, card('Title 4'));
        }
        await settle(tester);
        expect(selectedCards(tester), {'Title 4'});
        expect(left('Title 3'), next);

        await showCard(tester, 'Title 5');
        final scrolled = left('Title 5');
        await tapCard(tester, 'Title 5');
        await tapBar(tester, Icons.visibility_outlined);
        await answer(tester);
        expect(bar, findsNothing);
        expect(left('Title 5'), scrolled);
        await tapHeaderButton(tester);
        await tapBar(tester, Icons.close);
        expect(left('Title 5'), scrolled);
      });
    }

    testWidgets('another order keeps the selection, and Shift+click counts in '
        'it', (tester) async {
      await pump(tester, Layout.desktop);
      await showCard(tester, 'Title 0');
      await clickHolding(tester, _control, card('Title 0'));
      await tester.tap(sort);
      await settle(tester);
      await tester.tap(find.text('Release Order (Descending)'));
      await settle(tester);
      expect(selectedCount(1), findsOneWidget);
      expect(selectedCards(tester), {'Title 0'});

      final titles = [
        for (final item in tester.widget<LockedFocusRow>(lockedRow).items)
          (item as MarqueeCard).title,
      ];
      expect(titles.first, isNot('Title 0'));
      expect(titles.last, 'Title 0');
      final other = titles[titles.length - 4];
      await showCard(tester, other);
      await clickHolding(tester, _shift, card(other));
      expect(selectedCards(tester), titles.skip(titles.length - 4).toSet());
    });

    testWidgets('Shift+click counts by the row while more of it loads, and '
        'Select All takes the rest too', (tester) async {
      await setUpAgain(films(150));
      // One of the second page comes between the first two titles.
      box.playlistOrder = [
        'm0',
        'm60',
        for (var i = 1; i < 150; i++)
          if (i != 60) 'm$i',
      ];
      box.failsLater = true;
      await pump(tester, Layout.desktop);
      expect(card('Title 0'), findsOneWidget);
      box.failsLater = false;
      final last = box.pageGates[100] = Completer<void>();
      // Near the end of the row it asks for more again.
      tester.state<LockedFocusRowState>(lockedRow).requestFocusAt(49);
      await settle(tester);
      expect(box.pages, contains(50));
      List<String> row() => [
        for (final item in tester.widget<LockedFocusRow>(lockedRow).items)
          (item as MarqueeCard).title,
      ];
      expect(row(), hasLength(50));

      await showCard(tester, 'Title 0');
      await clickHolding(tester, _control, card('Title 0'));
      await clickHolding(tester, _shift, card('Title 1'));
      expect(selectedCount(2), findsOneWidget);
      expect(selectedCards(tester), {'Title 0', 'Title 1'});

      last.complete();
      await settle(tester);
      expect(row().take(3), ['Title 0', 'Title 60', 'Title 1']);
      expect(selectedCount(2), findsOneWidget);
      await tapBar(tester, Icons.select_all);
      expect(selectedCount(150), findsOneWidget);
    });

    testWidgets('the counts on the page follow what leaves it', (tester) async {
      await pump(tester, Layout.desktop);
      expect(find.text('NOW SHOWING · 8 FILMS'), findsOneWidget);
      expect(find.text('Movies · 8'), findsOneWidget);
      expect(find.text('4 of 8'), findsOneWidget);
      await showCard(tester, 'Title 0');
      await clickHolding(tester, _control, card('Title 0'));
      await tapCard(tester, 'Title 1');
      await tapBar(tester, _removeIcon);
      await answer(tester);
      expect(find.text('NOW SHOWING · 6 FILMS'), findsOneWidget);
      expect(find.text('Movies · 6'), findsOneWidget);
      expect(find.text('2 of 6'), findsOneWidget);
    });

    testWidgets('the tab without titles drops the selection and leaves the bar '
        'up, and starting there goes back to them', (tester) async {
      await pump(tester, Layout.desktop);
      await clickHolding(tester, _control, card('Title 3'));
      await openMarqueeTab(tester, 'Cast & Crew');
      expect(find.text('An Actor'), findsOneWidget);
      expect(selectedCount(0), findsOneWidget);
      await tapBar(tester, Icons.select_all);
      expect(selectedCount(0), findsOneWidget);
      await tapBar(tester, Icons.close);

      await tapHeaderButton(tester);
      expect(marks, findsWidgets);
      await tapBar(tester, Icons.select_all);
      expect(selectedCount(8), findsOneWidget);
    });

    testWidgets('a tab that goes while it\'s open leaves the selection made '
        'after that alone', (tester) async {
      await pump(tester, Layout.desktop);
      await tapHeaderButton(tester);
      await openMarqueeTab(tester, 'Cast & Crew');
      await prefs.set(
        detailSectionLayout.hiddenPreference,
        [DetailSection.cast.id, DetailSection.crew.id].join(','),
      );
      await settle(tester);
      expect(find.text('An Actor'), findsNothing);
      await tapCard(tester, 'Title 3');
      expect(selectedCount(1), findsOneWidget);
      await changedElsewhere(tester, (_) {});
      expect(selectedCount(1), findsOneWidget);
    });

    testWidgets('a remote reaches the tabs and the sort control', (
      tester,
    ) async {
      await pump(tester, Layout.tv);
      final play = FocusManager.instance.primaryFocus!;
      await tapHeaderButton(tester);
      await focusTitle(tester, 'Title 5');
      await press(tester, LogicalKeyboardKey.arrowUp);
      expect(focusInBar, isTrue);
      await press(tester, LogicalKeyboardKey.arrowUp);
      expect(focusLabel, 'detail-tab-main');
      await press(tester, LogicalKeyboardKey.arrowRight);
      await press(tester, LogicalKeyboardKey.select);
      expect(find.text('An Actor'), findsOneWidget);
      await press(tester, LogicalKeyboardKey.arrowUp);
      expect(focusInBar, isTrue);
      await press(tester, LogicalKeyboardKey.arrowDown);
      expect(FocusManager.instance.primaryFocus, play);

      await openMarqueeTab(tester, 'Collection');
      play.requestFocus();
      await settle(tester);
      await press(tester, LogicalKeyboardKey.arrowDown);
      expect(focusLabel, 'detail-collection-sort');
      await press(tester, LogicalKeyboardKey.arrowDown);
      expect(focusedTitle, 'Title 5');
    });

    testWidgets('the art on a phone goes on behind the bar', (tester) async {
      await pump(tester, Layout.phone);
      final art = find.byType(ValueListenableBuilder<String?>);
      expect(art, findsOneWidget);
      final before = tester.getRect(art);
      await tapHeaderButton(tester);
      expect(art, findsNWidgets(2));
      expect(tester.getRect(art.first), before);
      expect(tester.getRect(art.last), before);
      await showCard(tester, 'Title 3');
      expect(tester.getRect(art.last), tester.getRect(art.first));
    });
  });

  group('frost:', () {
    Future<void> setUpWithActor(List<Map<String, dynamic>> items) =>
        setUpCollection(
          FakeCollectionServer(
            items: [
              for (final item in items)
                {
                  ...item,
                  'People': const [
                    {'Name': 'An Actor', 'Id': 'p', 'Type': 'Actor'},
                  ],
                },
            ],
          ),
        );

    Future<void> pump(
      WidgetTester tester,
      Layout layout, {
      NavbarPosition navbar = NavbarPosition.top,
    }) => pumpCollection(
      tester,
      layout,
      style: DetailScreenStyle.frost,
      navbar: navbar,
    );

    /// Between the bar and the end of the screen, with nothing over it.
    void expectInReach(WidgetTester tester, String title) {
      expect(card(title).hitTestable(), findsOneWidget);
      final screen = tester.view.physicalSize / tester.view.devicePixelRatio;
      final rect = tester.getRect(card(title));
      expect(rect.top, greaterThan(tester.getRect(bar).bottom));
      expect(rect.bottom, lessThan(screen.height));
    }

    testWidgets('starting on another tab brings up the titles, and another tab '
        'drops the selection', (tester) async {
      await setUpWithActor(mixedTitles());
      await pump(tester, Layout.desktop);
      expect(card('Movie 0'), findsNothing);
      await tapHeaderButton(tester);
      expect(card('Movie 0'), findsOneWidget);
      await tapCard(tester, 'Movie 0');
      await tester.tap(find.text('Cast & Crew'));
      await settle(tester);
      expect(find.text('An Actor'), findsOneWidget);
      expect(selectedCount(0), findsOneWidget);
      await tapBar(tester, Icons.select_all);
      expect(selectedCount(0), findsOneWidget);
      await tapBar(tester, Icons.close);
      expect(find.text('An Actor'), findsOneWidget);
    });

    testWidgets('a remote has to press OK to leave the titles for another tab', (
      tester,
    ) async {
      await setUpWithActor(mixedTitles());
      await pump(tester, Layout.tv);
      await tapHeaderButton(tester);
      await focusTitle(tester, 'Movie 0');
      await press(tester, LogicalKeyboardKey.select);
      final play = NavigationLayout.focusDetailsPlayButtonNotifier.value!
        ..requestFocus();
      await settle(tester);
      await press(tester, LogicalKeyboardKey.arrowDown);
      expect(focusLabel, 'detail-tab-items');
      await press(tester, LogicalKeyboardKey.arrowRight);
      expect(focusLabel, 'detail-tab-cast');
      expect(selectedCards(tester), {'Movie 0'});
      await press(tester, LogicalKeyboardKey.select);
      expect(find.text('An Actor'), findsOneWidget);
      expect(selectedCount(0), findsOneWidget);

      // The bar has nothing to go down to there but the buttons.
      play.requestFocus();
      await settle(tester);
      await press(tester, LogicalKeyboardKey.arrowUp);
      await press(tester, LogicalKeyboardKey.arrowUp);
      expect(focusInBar, isTrue);
      await press(tester, LogicalKeyboardKey.arrowDown);
      expect(FocusManager.instance.primaryFocus, play);
    });

    for (final click in [false, true]) {
      testWidgets('${click ? 'a click on' : 'OK on'} the tab a remote was on '
          'when the selection ended opens it', (tester) async {
        await setUpWithActor(mixedTitles());
        await pump(tester, Layout.tv);
        await tapHeaderButton(tester);
        NavigationLayout.focusDetailsPlayButtonNotifier.value!.requestFocus();
        await settle(tester);
        await press(tester, LogicalKeyboardKey.arrowDown);
        await press(tester, LogicalKeyboardKey.arrowRight);
        expect(focusLabel, 'detail-tab-cast');
        await pressEsc(tester);
        expect(bar, findsNothing);
        expect(focusLabel, 'detail-tab-cast');
        expect(find.text('An Actor'), findsNothing);

        click
            ? await tester.tap(find.text('Cast & Crew'))
            : await press(tester, LogicalKeyboardKey.select);
        await settle(tester);
        expect(find.text('An Actor'), findsOneWidget);
        expect(focusLabel, 'detail-tab-cast');
      });
    }

    testWidgets('OK opens a title once it\'s let go, and a held one has the '
        'menu with Remove from Collection', (tester) async {
      await setUpMixed();
      await pump(tester, Layout.tv);
      await focusTitle(tester, 'Movie 2');
      await tester.sendKeyDownEvent(LogicalKeyboardKey.select);
      await tester.pump(const Duration(seconds: 1));
      await tester.sendKeyUpEvent(LogicalKeyboardKey.select);
      await settle(tester);
      expect(opened, findsNothing);
      expect(find.text('Remove from Collection'), findsOneWidget);
      await pressEsc(tester);
      expect(focusedTitle, 'Movie 2');
      await press(tester, LogicalKeyboardKey.select);
      await settle(tester);
      expect(opened, findsOneWidget);
    });

    testWidgets('on a phone the buttons over the titles go, and come back', (
      tester,
    ) async {
      await setUpMixed();
      await pump(tester, Layout.phone);
      final button = find.byIcon(Icons.checklist).hitTestable();
      await openFrostItems(tester);
      expect(button, findsOneWidget);
      final place = tester.getRect(card('Movie 0'));
      await tester.longPress(card('Movie 0'));
      await settle(tester);
      expect(button, findsNothing);
      expect(tester.getRect(card('Movie 0')), place);
      await tester.drag(find.byType(ListView), const Offset(0, -2000));
      await settle(tester);
      expectInReach(tester, 'BoxSet 3');
      await tapBar(tester, Icons.close);
      expect(button, findsOneWidget);
    });

    testWidgets('on a phone Select All brings in every title, each in reach', (
      tester,
    ) async {
      await setUpCollection(FakeCollectionServer(items: films(120)));
      await pump(tester, Layout.phone);
      await openFrostItems(tester);
      expect(card('Title 119', skipOffstage: false), findsNothing);
      await tapHeaderButton(tester);
      await tapBar(tester, Icons.select_all);
      await settle(tester);
      expect(selectedCount(120), findsOneWidget);
      // The first one only takes the sheet up.
      for (var i = 0; i < 2; i++) {
        await tester.drag(find.byType(ListView), const Offset(0, -9000));
        await settle(tester);
      }
      expectInReach(tester, 'Title 119');
      await tapCard(tester, 'Title 119');
      expect(selectedCount(119), findsOneWidget);
    });

    for (final layout in [Layout.tv, Layout.desktop]) {
      testWidgets('without a navbar over it on a ${layout.name} the bar takes '
          'the place of the heading, clear of the titles', (tester) async {
        await setUpMixed();
        await pump(tester, layout, navbar: NavbarPosition.left);
        await openFrostItems(tester);
        final heading = find.text('THE BOX');
        expect(heading, findsOneWidget);
        final before = tester.getRect(card('Movie 0'));
        await tapHeaderButton(tester);
        expect(heading, findsNothing);
        expect(tester.getRect(card('Movie 0')), before);
        expect(before.top, greaterThan(tester.getRect(bar).bottom));
        await tapHeaderButton(tester);
        expect(heading, findsOneWidget);
      });

      testWidgets('under a navbar on a ${layout.name} the bar stays clear of '
          'the heading', (tester) async {
        await setUpMixed();
        await pump(tester, layout);
        await tapHeaderButton(tester);
        expect(
          tester.getRect(find.text('THE BOX')).top,
          greaterThan(tester.getRect(bar).bottom),
        );
      });
    }
  });

  for (final style in [
    DetailScreenStyle.modern,
    DetailScreenStyle.nouveau,
    DetailScreenStyle.marquee,
    DetailScreenStyle.frost,
  ]) {
    testWidgets('${style.name}: Left of Play stays there while the sidebar is '
        'gone, and leaves that shut', (tester) async {
      await setUpMixed();
      await pumpCollection(
        tester,
        Layout.tv,
        style: style,
        navbar: NavbarPosition.left,
      );
      final play = FocusManager.instance.primaryFocus!;
      await tapHeaderButton(tester);
      play.requestFocus();
      await settle(tester);
      final width = tester.getSize(find.byType(LeftSidebar)).width;
      await press(tester, LogicalKeyboardKey.arrowLeft);
      await settle(tester);
      expect(FocusManager.instance.primaryFocus, play);
      expect(tester.getSize(find.byType(LeftSidebar)).width, width);
      await focusTitle(tester, 'Movie 0');
      await press(tester, LogicalKeyboardKey.arrowLeft);
      expect(focusedTitle, 'Movie 0');
    });
  }

  for (final selecting in selectingStyles) {
    for (final navbar in [NavbarPosition.top, NavbarPosition.left]) {
      testWidgets('${selecting.style.name}: Left and Right stay in the row of '
          'titles while selecting, with the navbar at the ${navbar.name}', (
        tester,
      ) async {
        await setUpCollection(FakeCollectionServer(items: films(30)));
        await pumpCollection(
          tester,
          Layout.tv,
          style: selecting.style,
          navbar: navbar,
        );
        if (selecting.window) await openTitles(tester);
        await tapHeaderButton(tester);
        await focusTitle(tester, 'Title 0');
        final first = tester.getRect(card('Title 0'));
        // In a grid there's one under it.
        final under = [
          for (var i = 1; i < 30; i++)
            if (card('Title $i').evaluate().isNotEmpty)
              if (tester.getRect(card('Title $i')) case final rect
                  when rect.top > first.top && (rect.left - first.left).abs() < 1)
                'Title $i',
        ];
        for (final title in ['Title 0', ...under.take(1)]) {
          await focusTitle(tester, title);
          await press(tester, LogicalKeyboardKey.arrowLeft);
          expect(focusedTitle, title);
        }
        // Right stops at the end of the row, or of the grid's.
        await focusTitle(tester, 'Title 0');
        for (var i = 0; i < 31; i++) {
          await press(tester, LogicalKeyboardKey.arrowRight);
          expect(focusInBar, isFalse);
        }
        final grid =
            selecting.window ||
            selecting.tabs ||
            selecting.style == DetailScreenStyle.frost;
        expect(under, grid ? isNotEmpty : isEmpty);
      });
    }
  }

  test('every style can select', () {
    expect({
      for (final selecting in selectingStyles) selecting.style,
    }, DetailScreenStyle.values.toSet());
  });

  for (final (from, to) in [
    (DetailScreenStyle.stage, DetailScreenStyle.classic),
    (DetailScreenStyle.modern, DetailScreenStyle.spotlight),
    (DetailScreenStyle.spotlight, DetailScreenStyle.modern),
  ]) {
    testWidgets('${from.name}: turning into ${to.name} ends the selection, and '
        'another setting doesn\'t', (tester) async {
      await setUpMixed();
      await pumpCollection(tester, Layout.desktop, style: from);
      if (from == DetailScreenStyle.spotlight) await openTitles(tester);
      await tapHeaderButton(tester);
      await tapBar(tester, Icons.select_all);
      await prefs.set(
        UserPreferences.watchedIndicatorBehavior,
        WatchedIndicatorBehavior.never,
      );
      await settle(tester);
      expect(bar, findsOneWidget);
      expect(selectedCount(0), findsNothing);

      // As a change synced from another device does.
      await prefs.set(UserPreferences.detailScreenStyle, to);
      await settle(tester);
      expect(bar, findsNothing);
      expect(marks, findsNothing);
      if (to == DetailScreenStyle.spotlight) await openTitles(tester);
      await tapHeaderButton(tester);
      expect(bar, findsOneWidget);
      expect(selectedCount(0), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('a layout of the theme can\'t select, and ends it when it\'s '
      'turned on', (tester) async {
    await setUpMixed();
    await pumpCollection(tester, Layout.desktop);
    await tapHeaderButton(tester);
    expect(bar, findsOneWidget);

    ThemeRegistry.setActiveSpec(
      ThemeSpec.fromJson({
        ...ThemeRegistry.resolveById(ThemeRegistry.moonfinId).toStoredJson(),
        'screens': {
          'details': {
            'global': {
              'type': 'column',
              'children': ['actions', 'collection'],
            },
          },
        },
      }),
    );
    addTearDown(() => ThemeRegistry.setActiveById(ThemeRegistry.moonfinId));
    await prefs.set(UserPreferences.themeScreenLayouts, true);
    await settle(tester);
    expect(find.byType(LayoutDetailContent), findsOneWidget);
    expect(bar, findsNothing);
    expect(marks, findsNothing);
    expect(find.byIcon(Icons.checklist), findsNothing);

    // Its cards still have the menu, without Select.
    await showCard(tester, 'Movie 0');
    await rightClick(tester, card('Movie 0'));
    expect(find.text('Remove from Collection'), findsOneWidget);
    expect(find.text('Select'), findsNothing);
  });
}

/// The icon of whatever has the focus.
IconData? get focusedIcon {
  IconData? icon;
  void visit(Element element) {
    final widget = element.widget;
    if (icon == null && widget is Icon) icon = widget.icon;
    if (icon == null) element.visitChildren(visit);
  }

  final context = FocusManager.instance.primaryFocus?.context;
  if (context is Element) visit(context);
  return icon;
}

/// Quick Look's drawer or sheet.
final quickLookPanel = find
    .descendant(of: find.byType(QuickLookFrame), matching: find.byType(Material))
    .first;

/// Up from the cards to the bar, by the tabs where those are in between.
Future<void> pressToBar(WidgetTester tester, SelectingStyle selecting) async {
  await press(tester, LogicalKeyboardKey.arrowUp);
  if (selecting.tabs) {
    expect(focusLabel, startsWith('tab_'));
    await press(tester, LogicalKeyboardKey.arrowUp);
  }
  expect(focusInBar, isTrue);
}

/// Down from the bar to the cards, the same way back.
Future<void> pressToCards(WidgetTester tester, SelectingStyle selecting) async {
  await press(tester, LogicalKeyboardKey.arrowDown);
  if (selecting.tabs) {
    expect(focusLabel, startsWith('tab_'));
    await press(tester, LogicalKeyboardKey.arrowDown);
  }
}

Future<void> focusBarButton(WidgetTester tester, IconData icon) async {
  Focus.of(tester.element(barButton(icon))).requestFocus();
  await settle(tester);
}
