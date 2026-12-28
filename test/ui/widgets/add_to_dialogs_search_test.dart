import 'package:custom_tv_text_field/custom_tv_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/services/item_membership_service.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/widgets/add_to_collection_dialog.dart';
import 'package:moonfin/ui/widgets/add_to_playlist_dialog.dart';
import 'package:moonfin/ui/widgets/focusable_dialog_row.dart';
import 'package:moonfin/ui/widgets/local_search_field.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../support/focus_crawler.dart';

class _MockClient extends Mock implements MediaServerClient {}

class _MockClientFactory extends Mock implements MediaServerClientFactory {}

class _ItemsApi extends Fake implements ItemsApi {
  _ItemsApi(this.names);

  final List<String> names;
  final added = <(String, List<String>)>[];

  /// Every request to add fails, after a new list was made for it.
  bool fails = false;
  int playlistReads = 0;

  @override
  dynamic noSuchMethod(Invocation invocation) {
    switch (invocation.memberName) {
      case #getPlaylistItems:
        return Future.value(const <String, dynamic>{'Items': <dynamic>[]});
      case #createPlaylist || #createCollection:
        names.add(invocation.namedArguments[#name] as String);
        if (invocation.memberName == #createPlaylist && fails) {
          return Future<Map<String, dynamic>>.error(StateError('halfway'));
        }
        return Future.value(<String, dynamic>{'Id': 'l${names.length - 1}'});
      case #addToCollection || #addToPlaylist when fails:
        return Future<void>.error(StateError('halfway'));
      case #getItems || #getPlaylists:
        if (invocation.memberName == #getPlaylists) playlistReads++;
        return Future.value(<String, dynamic>{
          'Items': <Map<String, dynamic>>[
            for (final (i, name) in names.indexed) {'Id': 'l$i', 'Name': name},
          ],
        });
      case #addToCollection || #addToPlaylist:
        added.add((
          invocation.positionalArguments[0] as String,
          invocation.positionalArguments[1] as List<String>,
        ));
        return Future<void>.value();
    }
    return super.noSuchMethod(invocation);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late _ItemsApi api;

  tearDown(() async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
    await GetIt.instance.reset();
  });

  final many = [
    for (var i = 1; i <= 30; i++) 'List $i',
    'Amélie and friends',
    'Zorro',
  ];

  /// Opens the dialog for a collection, or for a playlist, over a page with
  /// one button.
  Future<void> open(
    WidgetTester tester,
    InterfaceLayout layout, {
    bool playlist = false,
    List<String>? names,
    Size size = const Size(1280, 800),
  }) async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    final client = _MockClient();
    api = _ItemsApi(names ?? many);
    when(() => client.itemsApi).thenReturn(api);
    when(() => client.baseUrl).thenReturn('http://server');
    when(() => client.serverType).thenReturn(ServerType.plex);
    final factory = _MockClientFactory();
    when(() => factory.serverIdOf(client)).thenReturn('a');
    when(() => factory.clientForServerOrActive(any())).thenReturn(client);
    GetIt.instance
      ..registerSingleton<UserPreferences>(UserPreferences(store))
      ..registerSingleton<MediaServerClient>(client)
      ..registerSingleton<MediaServerClientFactory>(factory);
    if (layout == InterfaceLayout.tv) {
      useTvView(tester);
    } else {
      PlatformDetection.setInterfaceLayout(layout);
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
    }
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: layout == InterfaceLayout.tv ? tvAppBuilder : null,
        home: Scaffold(
          body: Builder(
            builder: (context) => TextButton(
              onPressed: () => playlist
                  ? AddToPlaylistDialog.show(context, itemIds: const ['1'])
                  : AddToCollectionDialog.show(context, itemIds: const ['1']),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pump();
    await settleFocus(tester);
  }

  final field = find.byType(LocalSearchField);
  final input = find.descendant(of: field, matching: find.byType(TextField));

  Future<void> search(WidgetTester tester, String text) async {
    await tester.enterText(input, text);
    await settleFocus(tester);
  }

  Future<void> press(WidgetTester tester, LogicalKeyboardKey key) async {
    await tester.sendKeyEvent(key);
    await settleFocus(tester);
  }

  /// Whether the row with [text] has the focus.
  bool onRow(WidgetTester tester, String text) =>
      Focus.of(tester.element(find.text(text))).hasPrimaryFocus;

  bool onField() =>
      FocusManager.instance.primaryFocus?.debugLabel == 'pickListSearch';

  for (final (what, playlist, create, none) in [
    ('collection', false, 'Create Collections', 'None found'),
    ('playlist', true, 'Create New Playlist', 'No playlists found'),
  ]) {
    group('adding to a $what', () {
      testWidgets('finds one by part of its name, in any case and without its '
          'accents', (tester) async {
        await open(tester, InterfaceLayout.desktop, playlist: playlist);
        expect(find.text('Zorro'), findsNothing, reason: 'too far down');

        await search(tester, ' ORR');
        expect(find.text('Zorro'), findsOneWidget);
        expect(find.text('List 1'), findsNothing);

        await search(tester, 'amelie');
        expect(find.text('Amélie and friends'), findsOneWidget);
        await search(tester, 'AMÉL');
        await tester.tap(find.text('Amélie and friends'));
        await settleFocus(tester);

        expect(api.added.single.$1, 'l30');
        expect(find.byType(Dialog), findsNothing);
      });

      testWidgets('says so when nothing matches, and clearing brings all back', (
        tester,
      ) async {
        await open(tester, InterfaceLayout.desktop, playlist: playlist);
        final at = tester.getTopLeft(field);

        await search(tester, 'nothing like it');
        expect(find.text(none), findsOneWidget);
        expect(field, findsOneWidget);
        expect(tester.getTopLeft(field), at, reason: 'it stays under the mouse');

        await tester.tap(find.byIcon(Icons.close));
        await settleFocus(tester);
        expect(find.text(none), findsNothing);
        expect(find.text('List 1'), findsOneWidget);
      });

      for (final layout in [
        InterfaceLayout.phone,
        InterfaceLayout.desktop,
        InterfaceLayout.tv,
      ]) {
        for (final count in [1, 3]) {
          testWidgets('a list of $count on a ${layout.name} has the field, is '
              'as high as it needs and stays so', (tester) async {
            await open(
              tester,
              layout,
              playlist: playlist,
              names: many.take(count).toList(),
              size: layout == InterfaceLayout.phone
                  ? const Size(390, 844)
                  : const Size(1280, 800),
            );
            expect(field, findsOneWidget);
            expect(onRow(tester, create), isTrue);
            expect(tester.testTextInput.isVisible, isFalse);
            expect(CustomTVTextField.hasOpenKeyboard, isFalse);

            final dialog = find.descendant(
              of: find.byType(Dialog),
              matching: find.byType(Column),
            ).first;
            final before = tester.getRect(dialog);
            final row = tester.getSize(find.byType(FocusableDialogRow).first);
            final last = tester.getRect(find.text('List $count'));
            final cancel = tester.getRect(find.text('Cancel'));
            expect(cancel.top - last.bottom, lessThan(row.height));

            final controller = tester.widget<LocalSearchField>(field).controller;
            for (final (text, found) in [
              ('LIST 1', 1),
              ('nothing like it', 0),
              ('list', count),
              ('', count),
            ]) {
              controller.text = text;
              await settleFocus(tester);
              expect(find.text(none), found == 0 ? findsOneWidget : findsNothing);
              expect(find.textContaining('List '), findsNWidgets(found));
              expect(tester.getRect(dialog), before, reason: 'at "$text"');
            }
            expect(tester.takeException(), isNull);
          });
        }
      }

      testWidgets('nothing to pick from needs no field', (tester) async {
        await open(
          tester,
          InterfaceLayout.desktop,
          playlist: playlist,
          names: const [],
        );
        expect(find.text(none), findsOneWidget);
        expect(field, findsNothing);
      });

      testWidgets('arrows reach only what a search in a short list left, and '
          'Esc closes the dialog', (tester) async {
        await open(
          tester,
          InterfaceLayout.desktop,
          playlist: playlist,
          names: many.take(3).toList(),
        );
        await press(tester, LogicalKeyboardKey.arrowDown);
        expect(onField(), isTrue);
        await search(tester, 'list 3');
        await press(tester, LogicalKeyboardKey.arrowDown);
        expect(onRow(tester, 'List 3'), isTrue);
        await press(tester, LogicalKeyboardKey.arrowDown);
        expect(onRow(tester, 'Cancel'), isTrue);

        await press(tester, LogicalKeyboardKey.escape);
        expect(find.byType(Dialog), findsNothing);
        expect(api.added, isEmpty);
      });

      testWidgets('a remote starts on Create and walks through the field both '
          'ways', (tester) async {
        await open(tester, InterfaceLayout.tv, playlist: playlist);
        expect(onRow(tester, create), isTrue);

        await press(tester, LogicalKeyboardKey.arrowDown);
        expect(onField(), isTrue);
        await press(tester, LogicalKeyboardKey.arrowDown);
        expect(onRow(tester, 'List 1'), isTrue);
        await press(tester, LogicalKeyboardKey.arrowDown);
        expect(onRow(tester, 'List 2'), isTrue);

        await press(tester, LogicalKeyboardKey.arrowUp);
        await press(tester, LogicalKeyboardKey.arrowUp);
        expect(onField(), isTrue);
        await press(tester, LogicalKeyboardKey.arrowUp);
        expect(onRow(tester, create), isTrue);
        expect(tester.takeException(), isNull);
      });

      testWidgets('a remote searches with the TV keyboard and goes on to what '
          'was found, or to Cancel', (tester) async {
        await open(tester, InterfaceLayout.tv, playlist: playlist);
        await press(tester, LogicalKeyboardKey.arrowDown);
        await press(tester, LogicalKeyboardKey.select);
        expect(CustomTVTextField.hasOpenKeyboard, isTrue);
        final controller = tester.widget<LocalSearchField>(field).controller;
        controller.text = 'zor';
        CustomTVTextField.closeTopKeyboard();
        await settleFocus(tester);
        expect(find.byType(Dialog), findsOneWidget);
        expect(onField(), isTrue);

        await press(tester, LogicalKeyboardKey.arrowDown);
        expect(onRow(tester, 'Zorro'), isTrue);
        await press(tester, LogicalKeyboardKey.arrowDown);
        expect(onRow(tester, 'Cancel'), isTrue);

        controller.text = 'nothing like it';
        await settleFocus(tester);
        await press(tester, LogicalKeyboardKey.arrowUp);
        expect(onField(), isTrue);
        await press(tester, LogicalKeyboardKey.arrowDown);
        expect(onRow(tester, 'Cancel'), isTrue);
      });

      testWidgets('arrows and Tab leave the field on a desktop', (
        tester,
      ) async {
        await open(tester, InterfaceLayout.desktop, playlist: playlist);
        expect(onRow(tester, create), isTrue);

        await press(tester, LogicalKeyboardKey.arrowDown);
        expect(onField(), isTrue);
        await press(tester, LogicalKeyboardKey.arrowDown);
        expect(onRow(tester, 'List 1'), isTrue);
        await press(tester, LogicalKeyboardKey.arrowUp);
        expect(onField(), isTrue);
        await press(tester, LogicalKeyboardKey.arrowUp);
        expect(onRow(tester, create), isTrue);

        await press(tester, LogicalKeyboardKey.tab);
        expect(onField(), isTrue);
        await press(tester, LogicalKeyboardKey.tab);
        expect(onRow(tester, 'List 1'), isTrue);
      });

      testWidgets('Tab and a screen reader pass by what a search left out', (
        tester,
      ) async {
        final semantics = tester.ensureSemantics();
        await open(tester, InterfaceLayout.desktop, playlist: playlist);
        await search(tester, 'zor');
        expect(find.text('List 1', skipOffstage: false), findsOneWidget);

        final passed = <String?>{};
        for (var i = 0; i < 10; i++) {
          await press(tester, LogicalKeyboardKey.tab);
          final row = FocusManager.instance.primaryFocus?.context
              ?.findAncestorWidgetOfExactType<FocusableDialogRow>();
          if (row != null) passed.add(row.label);
        }
        expect(passed, {'Zorro', 'Cancel', create});
        expect(find.semantics.byLabel('Zorro'), findsOne);
        expect(find.semantics.byLabel(RegExp('List')), findsNothing);
        semantics.dispose();
      });

      testWidgets('part of a long list can be in when adding it fails, so what '
          'shows it reads again', (tester) async {
        await open(tester, InterfaceLayout.desktop, playlist: playlist);
        final service = ItemMembershipService.instance;
        addTearDown(service.clearCache);
        const item = AggregatedItem(id: '1', serverId: '', rawData: {});
        await service.getPlaylistsContaining(item);
        final reads = api.playlistReads;
        final changes = service.collectionChanges.value;
        api.fails = true;

        await tester.tap(find.text('List 1'));
        await settleFocus(tester);
        expect(find.byType(Dialog), findsOneWidget);
        expect(find.byType(SnackBar), findsOneWidget);
        if (playlist) {
          await service.getPlaylistsContaining(item);
          expect(api.playlistReads, reads + 1);
        } else {
          expect(service.collectionChanges.value, changes + 1);
        }
      });

      testWidgets('a new list that was made before adding failed is there to '
          'pick', (tester) async {
        await open(
          tester,
          InterfaceLayout.desktop,
          playlist: playlist,
          names: many.take(2).toList(),
        );
        api.fails = true;
        await tester.tap(find.text(create));
        await settleFocus(tester);
        await tester.enterText(find.byType(TextField).last, 'Half a list');
        await tester.testTextInput.receiveAction(TextInputAction.done);
        await settleFocus(tester);

        expect(find.byType(SnackBar), findsOneWidget);
        expect(find.text('Half a list'), findsOneWidget);
        expect(find.text('List 1'), findsOneWidget);
      });

      for (final size in const [Size(320, 568), Size(568, 320)]) {
        testWidgets('fits a phone of ${size.width.toInt()} by '
            '${size.height.toInt()}, also with the keyboard open', (
          tester,
        ) async {
          await open(
            tester,
            InterfaceLayout.phone,
            playlist: playlist,
            size: size,
          );
          expect(tester.takeException(), isNull);
          expect(tester.testTextInput.isVisible, isFalse);

          await tester.ensureVisible(input);
          await tester.tap(input);
          tester.view.viewInsets = FakeViewPadding(bottom: size.height * 0.45);
          await settleFocus(tester);
          expect(tester.testTextInput.isVisible, isTrue);
          expect(onField(), isTrue, reason: 'the layout keeps the field');
          await search(tester, 'zor');
          expect(tester.takeException(), isNull);

          await tester.ensureVisible(find.text('Zorro'));
          await settleFocus(tester);
          await tester.tap(find.text('Zorro'));
          await settleFocus(tester);
          expect(api.added.single.$1, 'l31');
        });
      }
    });
  }
}
