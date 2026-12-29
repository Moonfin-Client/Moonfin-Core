import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/repositories/item_mutation_repository.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/item_handoff.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/user_data_sync.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Client extends Mock implements MediaServerClient {}

class _ItemsApi extends Mock implements ItemsApi {}

class _PluginSyncService extends Mock implements PluginSyncService {}

// Pressing OK on a TV Home card should show the top of the item page filled at
// once: the page starts from the item Home already fetched for the focused
// card, and the extras list holds up the action buttons only when the item's
// own counts can't say whether there is a trailer.
void main() {
  late _Client client;
  late _ItemsApi itemsApi;
  late Completer<List<Map<String, dynamic>>> extras;

  setUp(() async {
    await GetIt.instance.reset();
    userDataSync.reset();
    itemHandoff.clear();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
    final pluginSync = _PluginSyncService();
    when(() => pluginSync.seerrAvailable).thenReturn(false);
    GetIt.instance.registerSingleton<PluginSyncService>(pluginSync);

    client = _Client();
    itemsApi = _ItemsApi();
    when(() => client.itemsApi).thenReturn(itemsApi);
    when(() => client.baseUrl).thenReturn('http://server');
    // A slow server: the extras list doesn't answer until a test says so.
    extras = Completer<List<Map<String, dynamic>>>();
    when(() => itemsApi.getSpecialFeatures('movie-1'))
        .thenAnswer((_) => extras.future);
  });

  tearDown(() async {
    itemHandoff.clear();
    userDataSync.reset();
    await GetIt.instance.reset();
  });

  void serverAnswers(Map<String, dynamic> data) {
    when(
      () => itemsApi.getItem(
        'movie-1',
        mediaSourceId: any(named: 'mediaSourceId'),
      ),
    ).thenAnswer((_) async => data);
  }

  Future<ItemDetailViewModel> openMovie() async {
    final tmdb = TmdbRepository(client);
    final vm = ItemDetailViewModel(
      itemId: 'movie-1',
      serverId: 'server-1',
      client: client,
      mutations: ItemMutationRepository(client),
      mdbListRepository: MdbListRepository(client, tmdb),
      tmdbRepository: tmdb,
    );
    addTearDown(vm.dispose);
    await vm.load();
    await pumpEventQueue();
    return vm;
  }

  // Counts as a local Jellyfin server reports them for these films.
  final noExtras = <String, dynamic>{
    'Id': 'movie-1',
    'Type': 'Movie',
    'Name': 'Metropolis',
    'SpecialFeatureCount': 0,
    'LocalTrailerCount': 0,
  };
  final oneExtraNoTrailer = <String, dynamic>{
    'Id': 'movie-1',
    'Type': 'Movie',
    'Name': 'Charade',
    'SpecialFeatureCount': 1,
    'LocalTrailerCount': 0,
  };
  final oneExtraAndTrailer = <String, dynamic>{
    ...oneExtraNoTrailer,
    'LocalTrailerCount': 1,
  };

  test('the page starts from the item Home fetched, without asking again',
      () async {
    when(() => itemsApi.getItem('movie-1')).thenAnswer((_) async => noExtras);
    await itemHandoff.fetch(client, serverId: 'server-1', itemId: 'movie-1');
    clearInteractions(itemsApi);

    final vm = await openMovie();

    expect(vm.item?.name, 'Metropolis');
    verifyNever(
      () => itemsApi.getItem(
        'movie-1',
        mediaSourceId: any(named: 'mediaSourceId'),
        fields: any(named: 'fields'),
      ),
    );
  });

  // Reloading follows something the page did, such as downloading a
  // subtitle, which a copy fetched before can't hold.
  test('a reload asks the server even when Home has a copy again', () async {
    serverAnswers(noExtras);
    final vm = await openMovie();
    when(() => itemsApi.getItem('movie-1')).thenAnswer((_) async => noExtras);
    await itemHandoff.fetch(client, serverId: 'server-1', itemId: 'movie-1');
    clearInteractions(itemsApi);

    await vm.load();

    verify(
      () => itemsApi.getItem(
        'movie-1',
        mediaSourceId: any(named: 'mediaSourceId'),
      ),
    ).called(1);
  });

  test('a film the server counts no extras for never asks for them', () async {
    serverAnswers(noExtras);

    final vm = await openMovie();

    expect(vm.actionsSettled, isTrue);
    verifyNever(() => itemsApi.getSpecialFeatures(any()));
  });

  test('a counted trailer lets the buttons show before the extras arrive',
      () async {
    serverAnswers(oneExtraAndTrailer);

    final vm = await openMovie();

    verify(() => itemsApi.getSpecialFeatures('movie-1')).called(1);
    expect(extras.isCompleted, isFalse);
    expect(vm.actionsSettled, isTrue);
  });

  test('extras with no counted trailer still hold the buttons until listed',
      () async {
    serverAnswers(oneExtraNoTrailer);

    final vm = await openMovie();
    expect(vm.actionsSettled, isFalse);

    extras.complete([
      {'Id': 'interview', 'Type': 'Video', 'Name': 'Interview'},
    ]);
    await pumpEventQueue();

    expect(vm.actionsSettled, isTrue);
  });

  test('a server that sends no counts is waited on as before', () async {
    serverAnswers({'Id': 'movie-1', 'Type': 'Movie', 'Name': 'Charade'});

    final vm = await openMovie();
    expect(vm.actionsSettled, isFalse);
    verify(() => itemsApi.getSpecialFeatures('movie-1')).called(1);

    extras.complete(const []);
    await pumpEventQueue();

    expect(vm.actionsSettled, isTrue);
  });
}
