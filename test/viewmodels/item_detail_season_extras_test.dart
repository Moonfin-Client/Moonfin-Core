import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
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

void main() {
  late _ItemsApi itemsApi;
  late _Client client;
  late ItemDetailViewModel vm;
  late Completer<Map<String, dynamic>> seasons;

  ItemDetailViewModel showViewModel() {
    final tmdb = TmdbRepository(client);
    return ItemDetailViewModel(
      itemId: 'show',
      client: client,
      mutations: ItemMutationRepository(client),
      mdbListRepository: MdbListRepository(client, tmdb),
      tmdbRepository: tmdb,
    );
  }

  setUp(() async {
    await GetIt.instance.reset();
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
    when(
      () =>
          itemsApi.getItem('show', mediaSourceId: any(named: 'mediaSourceId')),
    ).thenAnswer((_) async => {'Id': 'show', 'Type': 'Series'});
    seasons = Completer();
    when(() => itemsApi.getSeasons('show', fields: any(named: 'fields')))
        .thenAnswer((_) => seasons.future);
    when(() => itemsApi.getSpecialFeatures('show')).thenAnswer(
      (_) async => [
        {'Id': 'trailer', 'Type': 'Video', 'ExtraType': 'Trailer'},
      ],
    );
    when(() => itemsApi.getSpecialFeatures('season-1')).thenAnswer(
      (_) async => [
        {'Id': 'gag-reel', 'Type': 'Video', 'ExtraType': 'BehindTheScenes'},
      ],
    );

    vm = showViewModel();
    unawaited(vm.load());
  });

  tearDown(() => GetIt.instance.reset());

  void sendSeasons() => seasons.complete({
    'Items': [
      {
        'Id': 'season-1',
        'Type': 'Season',
        'IndexNumber': 1,
        'SpecialFeatureCount': 1,
      },
      {
        'Id': 'season-2',
        'Type': 'Season',
        'IndexNumber': 2,
        'SpecialFeatureCount': 0,
      },
    ],
  });

  Future<void> settle() =>
      Future<void>.delayed(const Duration(milliseconds: 50));

  List<String> ids(List<AggregatedItem> items) => [for (final i in items) i.id];

  test('a picked season adds its extras after those of the show', () async {
    sendSeasons();
    await settle();

    vm.pickSeason(1);
    await settle();
    expect(ids(vm.extras), ['trailer', 'gag-reel']);
    expect(ids(vm.features), ['trailer']);

    vm.pickSeason(2);
    await settle();
    expect(ids(vm.extras), ['trailer']);
    verifyNever(() => itemsApi.getSpecialFeatures('season-2'));

    vm.pickSeason(1);
    await settle();
    expect(ids(vm.extras), ['trailer', 'gag-reel']);
    verify(() => itemsApi.getSpecialFeatures('season-1')).called(1);
  });

  test("a new pick drops the last season's extras at once", () async {
    sendSeasons();
    await settle();
    vm.pickSeason(1);
    await settle();

    vm.pickSeason(2);
    expect(ids(vm.extras), ['trailer']);
    // One already looked up comes straight back.
    vm.pickSeason(1);
    expect(ids(vm.extras), ['trailer', 'gag-reel']);
  });

  test('a page with no season picker goes by the season up next, else the '
      'first', () async {
    sendSeasons();
    await settle();
    expect(vm.nextUpSeason, 1);

    when(
      () => itemsApi.getNextUp(
        seriesId: 'show',
        limit: 1,
        fields: any(named: 'fields'),
      ),
    ).thenAnswer(
      (_) async => {
        'Items': [
          {'Id': 'ep', 'Type': 'Episode', 'ParentIndexNumber': 2},
        ],
      },
    );
    final upNext = showViewModel();
    await upNext.load();
    await settle();
    expect(upNext.nextUpSeason, 2);
  });

  test(
    'a season picked before the seasons arrive still gets its extras',
    () async {
      await settle();
      vm.pickSeason(1);
      await settle();
      expect(ids(vm.extras), ['trailer']);

      sendSeasons();
      await settle();
      expect(ids(vm.extras), ['trailer', 'gag-reel']);
    },
  );

  group('a season with no number', () {
    void sendUnnumbered() => seasons.complete({
      'Items': [
        {'Id': 'season-0', 'Type': 'Season', 'IndexNumber': 0},
        {'Id': 'lost', 'Type': 'Season', 'SpecialFeatureCount': 0},
        {'Id': 'web', 'Type': 'Season', 'SpecialFeatureCount': 1},
      ],
    });

    setUp(() {
      when(() => itemsApi.getSpecialFeatures('web')).thenAnswer(
        (_) async => [
          {'Id': 'outtakes', 'Type': 'Video', 'ExtraType': 'BehindTheScenes'},
        ],
      );
    });

    test('adds its own extras, and picking none drops them', () async {
      sendUnnumbered();
      await settle();
      final web = vm.seasons.last;
      vm.pickSeason(ItemDetailViewModel.seasonNumberIn(vm.seasons, web));
      await settle();
      expect(ids(vm.extras), ['trailer', 'outtakes']);

      vm.pickSeason(null);
      await settle();
      expect(ids(vm.extras), ['trailer']);
    });

    test("isn't the one a page goes by ahead of Specials", () async {
      sendUnnumbered();
      await settle();
      expect(vm.nextUpSeason, 0);
    });

    test('is the one a page goes by when the episode up next is in it',
        () async {
      sendUnnumbered();
      when(
        () => itemsApi.getNextUp(
          seriesId: 'show',
          limit: 1,
          fields: any(named: 'fields'),
        ),
      ).thenAnswer(
        (_) async => {
          'Items': [
            {'Id': 'ep', 'Type': 'Episode', 'SeasonId': 'web'},
          ],
        },
      );
      final upNext = showViewModel();
      await upNext.load();
      await settle();
      upNext.pickSeason(upNext.nextUpSeason);
      await settle();
      expect(ids(upNext.extras), ['trailer', 'outtakes']);
    });
  });

  group("a show's episodes", () {
    void sendEpisodes(int? number) => when(
      () => itemsApi.getEpisodes('show', fields: any(named: 'fields')),
    ).thenAnswer(
      (_) async => {
        'Items': [
          {
            'Id': 'ep',
            'Type': 'Episode',
            'SeasonId': 'season-1',
            'ParentIndexNumber': number,
          },
        ],
      },
    );

    test('wait for the seasons when one has no season number', () async {
      sendEpisodes(null);
      await settle();
      unawaited(vm.loadAllSeriesEpisodes());
      await settle();
      expect(vm.seriesEpisodesLoaded, isFalse);
      expect(vm.seriesEpisodes, isEmpty);

      sendSeasons();
      await settle();
      expect(ids(vm.seriesEpisodes), ['ep']);
      verify(() => itemsApi.getSeasons('show', fields: any(named: 'fields')))
          .called(1);
    });

    test('keep a watched mark made while they wait', () async {
      addTearDown(userDataSync.reset);
      sendEpisodes(null);
      await settle();
      unawaited(vm.loadAllSeriesEpisodes());
      await settle();
      userDataSync.publish('ep', {'Played': true});

      sendSeasons();
      await settle();
      expect(vm.seriesEpisodes.single.isPlayed, isTrue);
    });

    test('show anyway when the seasons fail', () async {
      sendEpisodes(null);
      await settle();
      unawaited(vm.loadAllSeriesEpisodes());
      seasons.completeError(Exception('down'));
      await settle();
      expect(ids(vm.seriesEpisodes), ['ep']);
    });

    test("don't wait for an episode that names no season either", () async {
      when(
        () => itemsApi.getEpisodes('show', fields: any(named: 'fields')),
      ).thenAnswer(
        (_) async => {
          'Items': [
            {'Id': 'ep', 'Type': 'Episode'},
          ],
        },
      );
      await settle();
      unawaited(vm.loadAllSeriesEpisodes());
      await settle();
      expect(ids(vm.seriesEpisodes), ['ep']);
    });

    test('are the latest asked for, whichever answer lands last', () async {
      final answers = [
        Completer<Map<String, dynamic>>(),
        Completer<Map<String, dynamic>>(),
      ];
      Map<String, dynamic> only(String id) => {
        'Items': [
          {'Id': id, 'Type': 'Episode', 'ParentIndexNumber': 1},
        ],
      };
      var asked = 0;
      when(
        () => itemsApi.getEpisodes('show', fields: any(named: 'fields')),
      ).thenAnswer((_) => answers[asked++].future);
      await settle();
      unawaited(vm.loadAllSeriesEpisodes());
      unawaited(vm.refreshSeriesEpisodes());
      await settle();

      answers[1].complete(only('new'));
      await settle();
      answers[0].complete(only('old'));
      await settle();
      expect(ids(vm.seriesEpisodes), ['new']);
    });

    test('stay loaded when an older request fails late', () async {
      final older = Completer<Map<String, dynamic>>();
      var asked = 0;
      when(
        () => itemsApi.getEpisodes('show', fields: any(named: 'fields')),
      ).thenAnswer(
        (_) => asked++ == 0 ? older.future : Future.value({'Items': []}),
      );
      await settle();
      unawaited(vm.loadAllSeriesEpisodes());
      await vm.refreshSeriesEpisodes();
      older.completeError(Exception('down'));
      await settle();
      expect(vm.seriesEpisodesFailed, isFalse);
      expect(vm.seriesEpisodesLoaded, isTrue);
    });

    test("don't wait when every one has its number", () async {
      sendEpisodes(1);
      await settle();
      await vm.loadAllSeriesEpisodes();
      expect(ids(vm.seriesEpisodes), ['ep']);
    });
  });
}
