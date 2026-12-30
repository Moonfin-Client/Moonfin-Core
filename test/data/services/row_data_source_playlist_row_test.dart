import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/row_data_source.dart';
import 'package:server_core/server_core.dart';

class _MockClient extends Mock implements MediaServerClient {}

class _MockItemsApi extends Mock implements ItemsApi {}

class _MockPluginSync extends Mock implements PluginSyncService {}

Map<String, dynamic> _episode(String id, String seriesId, String seriesName) =>
    {
      'Id': id,
      'Name': 'Episode $id',
      'Type': 'Episode',
      'SeriesId': seriesId,
      'SeriesName': seriesName,
      'SeriesPrimaryImageTag': 'tag-from-episode',
      'Overview': 'What happens in episode $id.',
      'ProductionYear': 2025,
    };

const _severance = <String, dynamic>{
  'Id': 's1',
  'Name': 'Severance',
  'Type': 'Series',
  'Overview': 'Mark leads a team whose memories are split.',
  'ProductionYear': 2022,
  'Genres': ['Drama', 'Mystery'],
  'OfficialRating': 'TV-MA',
};

void main() {
  late _MockItemsApi api;
  late _MockClient client;
  late RowDataSource dataSource;

  setUp(() {
    api = _MockItemsApi();
    client = _MockClient();
    when(() => client.itemsApi).thenReturn(api);
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    when(() => client.baseUrl).thenReturn('https://jellyfin.test');
    when(() => client.userId).thenReturn('user1');
    dataSource = RowDataSource(client);
  });

  tearDown(GetIt.instance.reset);

  /// The read of the series behind the cards a row folded its episodes into.
  Future<Map<String, dynamic>> seriesRead(List<String> ids) => api.getItems(
        ids: ids,
        fields: any(named: 'fields'),
        enableImageTypes: any(named: 'enableImageTypes'),
        imageTypeLimit: any(named: 'imageTypeLimit'),
        enableTotalRecordCount: false,
      );

  void stubPlaylist(List<Map<String, dynamic>> items) {
    when(() => api.getPlaylistItems('pl-1', limit: any(named: 'limit')))
        .thenAnswer((_) async => {
              'Items': items,
              'TotalRecordCount': items.length,
            });
  }

  Future<List<AggregatedItem>> playlistRow() async => (await dataSource
          .loadPlaylistRow(
        'srv',
        playlistId: 'pl-1',
        title: 'Watch next',
        rowId: 'plugin_playlists_pl-1',
        usePlaylistOrder: true,
      ))
      .items;

  test('sorted playlist row asks for individual titles, not collections', () async {
    when(() => api.getItems(
          parentId: 'pl-1',
          sortBy: 'ProductionYear',
          sortOrder: 'Ascending',
          recursive: false,
          collapseBoxSetItems: false,
          limit: any(named: 'limit'),
          fields: any(named: 'fields'),
          enableImageTypes: any(named: 'enableImageTypes'),
          imageTypeLimit: any(named: 'imageTypeLimit'),
        )).thenAnswer((_) async => {
          'Items': [
            {
              'Id': 'm1',
              'Name': 'Indiana Jones and the Dial of Destiny',
              'Type': 'Movie',
            },
          ],
          'TotalRecordCount': 1,
        });

    final row = await dataSource.loadPlaylistRow(
      'srv',
      playlistId: 'pl-1',
      title: 'The Hux List',
      rowId: 'plugin_playlists_pl-1',
      sortBy: 'ProductionYear',
      sortOrder: 'Ascending',
      usePlaylistOrder: false,
    );

    expect(row.items.map((i) => i.name), ['Indiana Jones and the Dial of Destiny']);
    verify(() => api.getItems(
          parentId: 'pl-1',
          sortBy: 'ProductionYear',
          sortOrder: 'Ascending',
          recursive: false,
          collapseBoxSetItems: false,
          limit: any(named: 'limit'),
          fields: any(named: 'fields'),
          enableImageTypes: any(named: 'enableImageTypes'),
          imageTypeLimit: any(named: 'imageTypeLimit'),
        )).called(1);
    // Nothing was folded, so there is no series to read.
    verifyNever(() => api.getItems(
          ids: any(named: 'ids'),
          fields: any(named: 'fields'),
          enableImageTypes: any(named: 'enableImageTypes'),
          imageTypeLimit: any(named: 'imageTypeLimit'),
          enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        ));
  });

  test('a series card folded from episodes carries the series details', () async {
    stubPlaylist([
      {'Id': 'm1', 'Name': 'Heat', 'Type': 'Movie'},
      _episode('e1', 's1', 'Severance'),
      {'Id': 'm2', 'Name': 'Ronin', 'Type': 'Movie'},
      _episode('e2', 's1', 'Severance'),
    ]);
    when(() => seriesRead(['s1'])).thenAnswer((_) async => {
          'Items': [_severance],
        });

    final items = await playlistRow();

    expect(items.map((i) => i.id), ['m1', 's1', 'm2']);
    final series = items[1];
    expect(series.type, 'Series');
    expect(series.overview, 'Mark leads a team whose memories are split.');
    expect(series.productionYear, 2022);
    expect(series.genres, ['Drama', 'Mystery']);
    expect(series.officialRating, 'TV-MA');
    verify(() => seriesRead(['s1'])).called(1);
  });

  test('a folded series card stays as built when the series read fails', () async {
    stubPlaylist([
      {'Id': 'm1', 'Name': 'Heat', 'Type': 'Movie'},
      _episode('e1', 's1', 'Severance'),
    ]);
    when(() => seriesRead(['s1'])).thenThrow(Exception('offline'));

    final items = await playlistRow();

    expect(items.map((i) => i.id), ['m1', 's1']);
    expect(items[1].type, 'Series');
    expect(items[1].name, 'Severance');
    expect(items[1].overview, isNull);
    verify(() => seriesRead(['s1'])).called(1);
  });

  test('a folded series card stays as built when the series read never answers', () {
    fakeAsync((async) {
      stubPlaylist([
        {'Id': 'm1', 'Name': 'Heat', 'Type': 'Movie'},
        _episode('e1', 's1', 'Severance'),
      ]);
      when(() => seriesRead(['s1']))
          .thenAnswer((_) => Completer<Map<String, dynamic>>().future);

      List<AggregatedItem>? items;
      playlistRow().then((row) => items = row);
      async.elapse(const Duration(seconds: 6));

      expect(items, isNotNull, reason: 'the row is still waiting on the series');
      expect(items!.map((i) => i.id), ['m1', 's1']);
      expect(items![1].name, 'Severance');
      expect(items![1].overview, isNull);
    });
  });

  test('a series the read leaves out keeps the card built from its episode', () async {
    stubPlaylist([
      _episode('e1', 's1', 'Severance'),
      _episode('e9', 's2', 'Dark'),
    ]);
    // The answer a hidden or parentally blocked series is missing from.
    when(() => seriesRead(['s1', 's2'])).thenAnswer((_) async => {
          'Items': [_severance],
        });

    final items = await playlistRow();

    expect(items.map((i) => i.id), ['s1', 's2']);
    expect(items[0].productionYear, 2022);
    expect(items[1].name, 'Dark');
    expect(items[1].type, 'Series');
    expect(items[1].overview, isNull);
  });

  test('series are read a hundred at a time, and a failed batch keeps only its own cards', () async {
    stubPlaylist([
      for (var i = 0; i < 250; i++) _episode('e$i', 's$i', 'Show $i'),
    ]);
    final batches = <List<String>>[];
    when(() => api.getItems(
          ids: any(named: 'ids'),
          fields: any(named: 'fields'),
          enableImageTypes: any(named: 'enableImageTypes'),
          imageTypeLimit: any(named: 'imageTypeLimit'),
          enableTotalRecordCount: false,
        )).thenAnswer((invocation) async {
      final ids = invocation.namedArguments[#ids] as List<String>;
      batches.add(ids);
      if (ids.first == 's100') throw Exception('offline');
      return {
        // Out of order, as a server is free to answer.
        'Items': [
          for (final id in ids.reversed)
            {'Id': id, 'Name': 'Show', 'Type': 'Series', 'ProductionYear': 2022},
        ],
      };
    });

    final items = await playlistRow();

    expect(batches.map((b) => '${b.first}..${b.last}'), [
      's0..s99',
      's100..s199',
      's200..s249',
    ]);
    expect(items.map((i) => i.id), [for (var i = 0; i < 250; i++) 's$i']);
    expect(
      [
        for (var i = 0; i < 250; i++)
          if (items[i].productionYear == null) i,
      ],
      [for (var i = 100; i < 200; i++) i],
    );
  });

  test('a collection in its custom order folds episodes into series details', () async {
    final plugin = _MockPluginSync();
    GetIt.instance.registerSingleton<PluginSyncService>(plugin);
    when(() => plugin.fetchCustomCollectionOrder(
          client,
          'box-1',
          requireAvailable: false,
        )).thenAnswer((_) async => ['e1', 'm1']);
    when(() => api.getItems(
          parentId: 'box-1',
          recursive: true,
          startIndex: 0,
          limit: any(named: 'limit'),
          fields: any(named: 'fields'),
          enableImageTypes: any(named: 'enableImageTypes'),
          imageTypeLimit: any(named: 'imageTypeLimit'),
        )).thenAnswer((_) async => {
          'Items': [
            {'Id': 'm1', 'Name': 'Heat', 'Type': 'Movie'},
            _episode('e1', 's1', 'Severance'),
          ],
          'TotalRecordCount': 2,
        });
    when(() => seriesRead(['s1'])).thenAnswer((_) async => {
          'Items': [_severance],
        });

    final row = await dataSource.loadCollectionRow(
      'srv',
      collectionId: 'box-1',
      title: 'Favorites',
      rowId: 'plugin_collections_box-1',
      usePlaylistOrder: true,
    );

    expect(row.items.map((i) => i.id), ['s1', 'm1']);
    expect(row.items.first.overview, 'Mark leads a team whose memories are split.');
    expect(row.totalCount, 2);
  });
}
