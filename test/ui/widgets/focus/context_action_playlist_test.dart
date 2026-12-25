import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:moonfin/auth/models/user.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/repositories/item_mutation_repository.dart';
import 'package:moonfin/data/services/item_membership_service.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/widgets/focus/context_action.dart';

class _MockClient extends Mock implements MediaServerClient {}

class _MockFactory extends Mock implements MediaServerClientFactory {}

class _MockItemsApi extends Mock implements ItemsApi {}

class _MockMutations extends Mock implements ItemMutationRepository {}

AggregatedItem _playlist({
  String id = 'pl-1',
  String name = 'Road Trip',
  Map<String, dynamic>? userData,
  bool? canDelete,
}) => AggregatedItem(
  id: id,
  serverId: 'server-1',
  rawData: {
    'Id': id,
    'Type': 'Playlist',
    'Name': name,
    'UserData': ?userData,
    'CanDelete': ?canDelete,
  },
);

const _sampleCollectionMemberships = [
  ItemCollectionMembership(
    collectionId: 'col-1',
    collectionName: 'Favorites Box',
  ),
];

const _samplePlaylistMemberships = [
  ItemPlaylistMembership(
    playlistId: 'pl-other',
    playlistName: 'Other Playlist',
    entryId: 'entry-1',
  ),
];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _MockClient client;
  late _MockFactory factory;
  late _MockItemsApi itemsApi;
  late UserRepository users;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();

    client = _MockClient();
    factory = _MockFactory();
    itemsApi = _MockItemsApi();

    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    when(() => client.baseUrl).thenReturn('http://server-1');
    when(() => client.itemsApi).thenReturn(itemsApi);
    when(() => factory.clientForServerOrActive(any())).thenReturn(client);
    when(() => itemsApi.renamePlaylist(any(), any())).thenAnswer((_) async {});
    when(() => itemsApi.deletePlaylist(any())).thenAnswer((_) async {});

    users = UserRepository();

    GetIt.instance.registerSingleton<MediaServerClient>(client);
    GetIt.instance.registerSingleton<MediaServerClientFactory>(factory);
    GetIt.instance.registerSingleton<UserRepository>(users);
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
    GetIt.instance.registerSingleton<ItemMutationRepository>(_MockMutations());
  });

  tearDown(() => GetIt.instance.reset());

  void signIn({bool admin = false, bool canManageCollections = false}) {
    users.setCurrentUser(
      PrivateUser(
        id: 'u1',
        name: 'Test',
        serverId: 'server-1',
        accessToken: 'token',
        lastUsed: DateTime(2026),
        isAdministrator: admin,
        canManageCollections: canManageCollections,
      ),
    );
  }

  Future<List<ItemContextAction>> buildActions(
    WidgetTester tester,
    AggregatedItem item, {
    VoidCallback? onChanged,
    VoidCallback? onStructuralChange,
    List<ItemPlaylistMembership>? playlistMemberships,
    List<ItemCollectionMembership>? collectionMemberships,
    TargetPlatform? platform,
  }) async {
    late List<ItemContextAction> actions;
    await tester.pumpWidget(
      MaterialApp(
        theme: platform == null ? null : ThemeData(platform: platform),
        home: Scaffold(
          body: Builder(
            builder: (context) {
              actions = contextActionsFor(
                context,
                item,
                onChanged: onChanged,
                onStructuralChange: onStructuralChange,
                playlistMemberships: playlistMemberships,
                collectionMemberships: collectionMemberships,
              );
              return const SizedBox.shrink();
            },
          ),
        ),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    );
    return actions;
  }

  group('non-admin user', () {
    testWidgets(
      'offers Play, Mark as Watched, Add to Favorites, and Rename Playlist',
      (tester) async {
        signIn();
        final actions = await buildActions(
          tester,
          _playlist(userData: {'Played': false, 'IsFavorite': false}),
        );
        final labels = actions.map((a) => a.label).toList();

        expect(labels, contains('Play'));
        expect(labels, contains('Mark as Watched'));
        expect(labels, contains('Add to Favorites'));
        expect(labels, contains('Rename Playlist'));
      },
    );

    testWidgets(
      'offers Resume and Restart when PlayedPercentage > 0 without ticks',
      (tester) async {
        signIn();
        final actions = await buildActions(
          tester,
          _playlist(
            userData: {'PlaybackPositionTicks': 0, 'PlayedPercentage': 40.0},
          ),
        );
        final labels = actions.map((a) => a.label).toList();

        expect(labels, contains('Resume'));
        expect(labels, contains('Restart'));
        expect(labels, isNot(contains('Play')));
      },
    );

    testWidgets('offers Delete Playlist when CanDelete is true', (
      tester,
    ) async {
      signIn();
      final actions = await buildActions(
        tester,
        _playlist(canDelete: true),
      );
      expect(actions.map((a) => a.label), contains('Delete Playlist'));
    });

    testWidgets('offers Mark as Unwatched and Remove from Favorites when set', (
      tester,
    ) async {
      signIn();
      final actions = await buildActions(
        tester,
        _playlist(userData: {'Played': true, 'IsFavorite': true}),
      );
      final labels = actions.map((a) => a.label).toList();

      expect(labels, contains('Mark as Unwatched'));
      expect(labels, isNot(contains('Mark as Watched')));
      expect(labels, contains('Remove from Favorites'));
      expect(labels, isNot(contains('Add to Favorites')));
    });

    testWidgets(
      'excludes collection, playlist membership, and admin actions',
      (tester) async {
        signIn(canManageCollections: true);
        final actions = await buildActions(
          tester,
          _playlist(),
          collectionMemberships: _sampleCollectionMemberships,
          playlistMemberships: _samplePlaylistMemberships,
        );
        final labels = actions.map((a) => a.label).toList();

        for (final forbidden in const [
          'Add to Collection',
          'Remove from Collection',
          'Add to Playlist',
          'Remove from Playlist',
          'Refresh Metadata',
          'Identify',
          'Change Artwork',
          'Delete Playlist',
        ]) {
          expect(labels, isNot(contains(forbidden)));
        }
      },
    );
  });

  group('admin user', () {
    testWidgets(
      'offers non-admin actions plus Rename Playlist, Change Artwork, Delete Playlist',
      (tester) async {
        signIn(admin: true);
        final actions = await buildActions(
          tester,
          _playlist(userData: {'Played': false, 'IsFavorite': false}),
        );
        final labels = actions.map((a) => a.label).toList();

        expect(
          labels,
          containsAll([
            'Play',
            'Mark as Watched',
            'Add to Favorites',
            'Rename Playlist',
            'Change Artwork',
            'Delete Playlist',
          ]),
        );
      },
    );

    testWidgets(
      'excludes collection, playlist membership, Refresh Metadata, and Identify',
      (tester) async {
        signIn(admin: true);
        final actions = await buildActions(
          tester,
          _playlist(),
          collectionMemberships: _sampleCollectionMemberships,
          playlistMemberships: _samplePlaylistMemberships,
        );
        final labels = actions.map((a) => a.label).toList();

        for (final forbidden in const [
          'Add to Collection',
          'Remove from Collection',
          'Add to Playlist',
          'Remove from Playlist',
          'Refresh Metadata',
          'Identify',
        ]) {
          expect(labels, isNot(contains(forbidden)));
        }
      },
    );
  });

  group('Rename Playlist action', () {
    testWidgets(
      'pre-fills current name, calls renamePlaylist on Save, and invokes onChanged',
      (tester) async {
        signIn(admin: true);
        var changedCount = 0;
        final actions = await buildActions(
          tester,
          _playlist(id: 'pl-42', name: 'Road Trip'),
          onChanged: () => changedCount++,
        );
        final renameAction = actions.firstWhere(
          (a) => a.label == 'Rename Playlist',
        );

        unawaited(renameAction.onSelect());
        await tester.pumpAndSettle();

        expect(find.text('Rename Playlist'), findsOneWidget);
        final field = tester.widget<TextField>(find.byType(TextField));
        expect(field.controller?.text, 'Road Trip');

        await tester.enterText(find.byType(TextField), 'Weekend Mix');
        await tester.tap(find.text('Save'));
        await tester.pumpAndSettle();

        verify(() => itemsApi.renamePlaylist('pl-42', 'Weekend Mix')).called(1);
        expect(changedCount, 1);
      },
    );

    testWidgets('submitting unchanged name does not call renamePlaylist', (
      tester,
    ) async {
      signIn(admin: true);
      var changedCount = 0;
      final actions = await buildActions(
        tester,
        _playlist(id: 'pl-42', name: 'Road Trip'),
        onChanged: () => changedCount++,
      );
      final renameAction = actions.firstWhere(
        (a) => a.label == 'Rename Playlist',
      );

      unawaited(renameAction.onSelect());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      verifyNever(() => itemsApi.renamePlaylist(any(), any()));
      expect(changedCount, 0);
    });

    testWidgets('submitting whitespace-only does not call renamePlaylist', (
      tester,
    ) async {
      signIn(admin: true);
      var changedCount = 0;
      final actions = await buildActions(
        tester,
        _playlist(id: 'pl-42', name: 'Road Trip'),
        onChanged: () => changedCount++,
      );
      final renameAction = actions.firstWhere(
        (a) => a.label == 'Rename Playlist',
      );

      unawaited(renameAction.onSelect());
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), '   ');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      verifyNever(() => itemsApi.renamePlaylist(any(), any()));
      expect(changedCount, 0);
    });

    testWidgets('tapping Cancel does not call renamePlaylist', (tester) async {
      signIn(admin: true);
      var changedCount = 0;
      final actions = await buildActions(
        tester,
        _playlist(id: 'pl-42', name: 'Road Trip'),
        onChanged: () => changedCount++,
      );
      final renameAction = actions.firstWhere(
        (a) => a.label == 'Rename Playlist',
      );

      unawaited(renameAction.onSelect());
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'New Name');
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      verifyNever(() => itemsApi.renamePlaylist(any(), any()));
      expect(changedCount, 0);
    });

    testWidgets(
      'shows SnackBar and does not invoke onChanged when renamePlaylist throws',
      (tester) async {
        signIn(admin: true);
        when(() => itemsApi.renamePlaylist(any(), any())).thenThrow(
          Exception('boom'),
        );
        var changedCount = 0;
        final actions = await buildActions(
          tester,
          _playlist(id: 'pl-42', name: 'Road Trip'),
          onChanged: () => changedCount++,
        );
        final renameAction = actions.firstWhere(
          (a) => a.label == 'Rename Playlist',
        );

        unawaited(renameAction.onSelect());
        await tester.pumpAndSettle();

        await tester.enterText(find.byType(TextField), 'Weekend Mix');
        await tester.tap(find.text('Save'));
        await tester.pumpAndSettle();

        verify(() => itemsApi.renamePlaylist('pl-42', 'Weekend Mix')).called(1);
        expect(changedCount, 0);
        expect(find.byType(SnackBar), findsOneWidget);
      },
    );

    testWidgets('opens cleanly on iOS without Material ancestry crash', (
      tester,
    ) async {
      signIn(admin: true);
      final actions = await buildActions(
        tester,
        _playlist(id: 'pl-42', name: 'Road Trip'),
        platform: TargetPlatform.iOS,
      );
      final renameAction = actions.firstWhere(
        (a) => a.label == 'Rename Playlist',
      );

      unawaited(renameAction.onSelect());
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('Rename Playlist'), findsOneWidget);
      expect(find.byType(TextField), findsOneWidget);

      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
    });

    testWidgets('prefers onStructuralChange over onChanged on rename', (
      tester,
    ) async {
      signIn(admin: true);
      var changedCount = 0;
      var structuralCount = 0;
      final actions = await buildActions(
        tester,
        _playlist(id: 'pl-42', name: 'Road Trip'),
        onChanged: () => changedCount++,
        onStructuralChange: () => structuralCount++,
      );
      final renameAction = actions.firstWhere(
        (a) => a.label == 'Rename Playlist',
      );

      unawaited(renameAction.onSelect());
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField), 'Weekend Mix');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(structuralCount, 1);
      expect(changedCount, 0);
    });
  });

  group('Delete Playlist action', () {
    testWidgets(
      'opens confirmation dialog and does not delete when Cancel is tapped',
      (tester) async {
        signIn(admin: true);
        var changedCount = 0;
        final actions = await buildActions(
          tester,
          _playlist(id: 'pl-99', name: 'Old Mix'),
          onChanged: () => changedCount++,
        );
        final deleteAction = actions.firstWhere(
          (a) => a.label == 'Delete Playlist',
        );

        unawaited(deleteAction.onSelect());
        await tester.pumpAndSettle();

        expect(find.text('Delete Playlist'), findsOneWidget);
        expect(
          find.text('Delete this playlist from the server?'),
          findsOneWidget,
        );

        await tester.tap(find.text('Cancel'));
        await tester.pumpAndSettle();

        verifyNever(() => itemsApi.deletePlaylist(any()));
        expect(changedCount, 0);
      },
    );

    testWidgets('confirming calls deletePlaylist and invokes onChanged', (
      tester,
    ) async {
      signIn(admin: true);
      var changedCount = 0;
      final actions = await buildActions(
        tester,
        _playlist(id: 'pl-99', name: 'Old Mix'),
        onChanged: () => changedCount++,
      );
      final deleteAction = actions.firstWhere(
        (a) => a.label == 'Delete Playlist',
      );

      unawaited(deleteAction.onSelect());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();

      verify(() => itemsApi.deletePlaylist('pl-99')).called(1);
      expect(changedCount, 1);
    });

    testWidgets(
      'shows SnackBar and does not invoke onChanged when deletePlaylist throws',
      (tester) async {
        signIn(admin: true);
        when(() => itemsApi.deletePlaylist(any())).thenThrow(Exception('boom'));
        var changedCount = 0;
        final actions = await buildActions(
          tester,
          _playlist(id: 'pl-99', name: 'Old Mix'),
          onChanged: () => changedCount++,
        );
        final deleteAction = actions.firstWhere(
          (a) => a.label == 'Delete Playlist',
        );

        unawaited(deleteAction.onSelect());
        await tester.pumpAndSettle();

        await tester.tap(find.text('Delete'));
        await tester.pumpAndSettle();

        verify(() => itemsApi.deletePlaylist('pl-99')).called(1);
        expect(changedCount, 0);
        expect(find.byType(SnackBar), findsOneWidget);
      },
    );

    testWidgets('prefers onStructuralChange over onChanged on delete', (
      tester,
    ) async {
      signIn(admin: true);
      var changedCount = 0;
      var structuralCount = 0;
      final actions = await buildActions(
        tester,
        _playlist(id: 'pl-99', name: 'Old Mix'),
        onChanged: () => changedCount++,
        onStructuralChange: () => structuralCount++,
      );
      final deleteAction = actions.firstWhere(
        (a) => a.label == 'Delete Playlist',
      );

      unawaited(deleteAction.onSelect());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();

      verify(() => itemsApi.deletePlaylist('pl-99')).called(1);
      expect(structuralCount, 1);
      expect(changedCount, 0);
    });
  });
}
