import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/services/row_data_source.dart';
import 'package:server_core/server_core.dart';

class _MockClient extends Mock implements MediaServerClient {}

class _MockItemsApi extends Mock implements ItemsApi {}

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
  });
}
