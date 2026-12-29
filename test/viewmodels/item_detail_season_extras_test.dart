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
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/l10n/app_localizations_en.dart';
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

  test('an episode with no season number is listed in the season it is filed '
      'in', () async {
    AggregatedItem episode(String? seasonId, [int? number]) => AggregatedItem(
      id: 'in-$seasonId',
      serverId: 'http://server',
      rawData: {'SeasonId': seasonId, 'ParentIndexNumber': number},
    );
    when(
      () => itemsApi.getEpisodes('show', fields: any(named: 'fields')),
    ).thenAnswer(
      (_) async => {
        'Items': [
          for (final (id, number, name) in [
            ('season-1', null, 'Season 1'),
            ('season-1', 1, 'Season 1'),
            ('', 2, 'Season 2'),
            ('web', null, null),
            ('web', null, 'Shorts'),
            ('pilots', null, 'Pilots'),
          ])
            {...episode(id, number).rawData, 'SeasonName': name},
        ],
      },
    );
    const unnumbered = ItemDetailViewModel.unnumberedSeason;
    await settle();
    await vm.loadAllSeriesEpisodes();
    expect(vm.seasonOf(episode('season-1')), 1);
    expect(vm.seasonOf(episode('lost')), unnumbered);
    expect(vm.seasonOf(episode('')), unnumbered);
    final web = vm.seasonOf(episode('web'));
    final pilots = vm.seasonOf(episode('pilots'));
    final l10n = AppLocalizationsEn();
    expect(vm.seasonLabel(l10n, web), 'Shorts');
    expect(vm.seasonLabel(l10n, pilots), 'Pilots');
    expect(vm.seasonLabel(l10n, unnumbered), 'Other');

    seasons.complete({
      'Items': [
        {'Id': 'lost', 'Type': 'Season'},
        {
          'Id': 'web',
          'Name': 'Web Shorts',
          'Type': 'Season',
          'SpecialFeatureCount': 1,
        },
        {'Id': 'pilots', 'Type': 'Season'},
        {'Id': 'specials', 'Type': 'Season', 'IndexNumber': 0},
      ],
    });
    when(() => itemsApi.getSpecialFeatures('web')).thenAnswer(
      (_) async => [
        {'Id': 'outtakes', 'Type': 'Video', 'ExtraType': 'BehindTheScenes'},
      ],
    );
    await settle();
    final lost = vm.seasonOf(episode('lost'));
    expect(vm.seasonOf(episode('web')), web);
    expect(vm.seasonLabel(l10n, web), 'Web Shorts');
    expect(
      vm.seasonsOf([
        for (final id in [
          'lost',
          'pilots',
          'web',
          null,
          'specials',
          'season-1',
        ])
          episode(id),
      ]),
      [0, 1, unnumbered, web, pilots, lost],
    );
    expect(vm.seasonItem(web)?.id, 'web');
    vm.pickSeason(web);
    await settle();
    expect(ids(vm.extras), ['trailer', 'outtakes']);
    expect(ItemDetailViewModel.firstRegularSeason([0, lost]), 0);
  });
}
