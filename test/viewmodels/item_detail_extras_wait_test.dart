import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/repositories/item_mutation_repository.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/user_data_sync.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Client extends Mock implements MediaServerClient {}

class _ItemsApi extends Mock implements ItemsApi {}

class _PluginSyncService extends Mock implements PluginSyncService {}

// The action buttons wait for the extras list, since extras add buttons of
// their own, such as Trailer, or Extras in the Minimalist style. Most films have
// no extras and the server counts them, so a count of 0 lets the buttons show
// without that round trip. Any other count, or none, still waits, or a button
// can appear late and push the others over.
void main() {
  late _Client client;
  late _ItemsApi itemsApi;
  late Completer<List<Map<String, dynamic>>> extras;

  setUp(() async {
    await GetIt.instance.reset();
    userDataSync.reset();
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
  final oneExtraAndTrailer = <String, dynamic>{
    'Id': 'movie-1',
    'Type': 'Movie',
    'Name': 'Charade',
    'SpecialFeatureCount': 1,
    'LocalTrailerCount': 1,
  };

  test('a film the server counts no extras for never asks for them', () async {
    serverAnswers(noExtras);

    final vm = await openMovie();

    expect(vm.actionsSettled, isTrue);
    verifyNever(() => itemsApi.getSpecialFeatures(any()));
  });

  test('a film with a trailer and extras holds the buttons until listed',
      () async {
    serverAnswers(oneExtraAndTrailer);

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
