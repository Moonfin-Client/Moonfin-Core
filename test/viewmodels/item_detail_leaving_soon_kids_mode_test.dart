import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/repositories/item_mutation_repository.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/leaving_soon.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Client extends Mock implements MediaServerClient {}

class _ItemsApi extends Mock implements ItemsApi {}

class _PluginSyncService extends Mock implements PluginSyncService {}

// Kids Mode never shows the Leaving Soon label or the Keep button, whether it
// was already on, comes on while the status is being read, or comes on while a
// status is already showing.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _Client client;
  late UserPreferences prefs;
  late Completer<LeavingSoonStatus?> statusRead;

  final status = LeavingSoonStatus(
    leaving: true,
    leavingAt: DateTime(2026, 12, 20),
    canKeep: true,
  );

  setUp(() async {
    await GetIt.instance.reset();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    GetIt.instance.registerSingleton<UserPreferences>(prefs);

    client = _Client();
    final itemsApi = _ItemsApi();
    when(() => client.itemsApi).thenReturn(itemsApi);
    when(() => client.baseUrl).thenReturn('http://server');
    when(
      () => itemsApi.getItem(
        'movie-1',
        mediaSourceId: any(named: 'mediaSourceId'),
      ),
    ).thenAnswer((_) async => {'Id': 'movie-1', 'Type': 'Movie'});
    when(
      () => itemsApi.getItem('movie-1'),
    ).thenAnswer((_) async => {'Id': 'movie-1', 'Type': 'Movie'});

    statusRead = Completer<LeavingSoonStatus?>();
    final pluginSync = _PluginSyncService();
    when(() => pluginSync.seerrAvailable).thenReturn(false);
    when(() => pluginSync.leavingSoonSupported).thenReturn(true);
    when(
      () => pluginSync.fetchLeavingSoonItem(client, 'movie-1'),
    ).thenAnswer((_) => statusRead.future);
    GetIt.instance.registerSingleton<PluginSyncService>(pluginSync);
  });

  tearDown(() => GetIt.instance.reset());

  ItemDetailViewModel createViewModel() {
    final tmdb = TmdbRepository(client);
    return ItemDetailViewModel(
      itemId: 'movie-1',
      client: client,
      mutations: ItemMutationRepository(client),
      mdbListRepository: MdbListRepository(client, tmdb),
      tmdbRepository: tmdb,
    );
  }

  test('a status read in flight is dropped when Kids Mode comes on', () async {
    final viewModel = createViewModel();
    await viewModel.load();
    await prefs.set(UserPreferences.kidsModeEnabled, true);

    statusRead.complete(status);
    await pumpEventQueue();

    expect(viewModel.leavingSoon, isNull);
    expect(await viewModel.keepLeavingSoon(), isNull);
  });

  test('a status already showing goes when Kids Mode comes on', () async {
    final viewModel = createViewModel();
    await viewModel.load();
    statusRead.complete(status);
    await pumpEventQueue();
    expect(viewModel.leavingSoon?.canKeep, isTrue);

    await prefs.set(UserPreferences.kidsModeEnabled, true);
    expect(viewModel.leavingSoon, isNull);
    expect(await viewModel.keepLeavingSoon(), isNull);

    await prefs.set(UserPreferences.kidsModeEnabled, false);
    expect(viewModel.leavingSoon?.canKeep, isTrue);
  });

  test('Kids Mode already on never asks for the status', () async {
    await prefs.set(UserPreferences.kidsModeEnabled, true);
    final viewModel = createViewModel();
    await viewModel.load();
    statusRead.complete(status);
    await pumpEventQueue();

    expect(viewModel.leavingSoon, isNull);
    verifyNever(
      () => GetIt.instance<PluginSyncService>().fetchLeavingSoonItem(
        client,
        'movie-1',
      ),
    );
  });
}
