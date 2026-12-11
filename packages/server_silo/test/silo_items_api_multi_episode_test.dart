import 'package:test/test.dart';

import 'fixture_server.dart';
import 'silo_test_client.dart';

const _episode = 'episode-imdb-tt20859904-1-3';
const _season = 'season-imdb-tt20859904-1';

/// An episode's own detail: an E03-E04 file, with only the files' range.
Map<String, dynamic> _detail() => {
  'type': 'episode',
  'content_id': _episode,
  'series_id': 'series-imdb-tt20859904',
  'season_number': 1,
  'episode_number': 3,
  'title': 'Boxed In',
  'versions': [
    {'id': 'v1', 'multi_episode_start': 3, 'multi_episode_end': 4},
  ],
};

FixtureServer _server(List<Map<String, dynamic>> rows) => FixtureServer({
  '/api/v2/catalog/items/$_episode': siloJson(_detail()),
  '/api/v2/catalog/items/$_season/episodes': siloJson({'items': rows}),
});

void main() {
  test(
    'a folded episode takes its name and range from its season row',
    () async {
      final item = await siloTestClient(
        _server([
          {
            'type': 'episode',
            'content_id': _episode,
            'season_number': 1,
            'episode_number': 3,
            'episode_number_end': 4,
            'title': 'Boxed In',
            'overview': 'Trapped in a box.',
            'spanned_episodes': [
              {
                'content_id': 'episode-imdb-tt20859904-1-4',
                'episode_number': 4,
                'title': 'Beekeepers',
                'overview': 'Honey from a wasps nest.',
              },
            ],
          },
        ]),
      ).itemsApi.getItem(_episode, fields: 'Overview');

      expect(item['Name'], 'Boxed In / Beekeepers');
      expect(item['Overview'], 'Trapped in a box. / Honey from a wasps nest.');
      expect(item['IndexNumberEnd'], 4);
    },
  );

  test('a row the list keeps unfolded drops the range', () async {
    // E04 has a file of its own, so the list shows E3 and E4 apart. The list
    // folds E05-E06, so this server folds.
    final item = await siloTestClient(
      _server([
        {
          'type': 'episode',
          'content_id': _episode,
          'season_number': 1,
          'episode_number': 3,
          'title': 'Boxed In (list)',
          'overview': 'Listed.',
        },
        {
          'type': 'episode',
          'content_id': 'episode-imdb-tt20859904-1-5',
          'season_number': 1,
          'episode_number': 5,
          'episode_number_end': 6,
          'title': 'Roof',
          'spanned_episodes': [
            {'episode_number': 6, 'title': 'Six'},
          ],
        },
      ]),
    ).itemsApi.getItem(_episode, fields: 'Overview');

    expect(item['Name'], 'Boxed In');
    expect(item, isNot(contains('Overview')));
    expect(item, isNot(contains('IndexNumberEnd')));
  });

  test('a Silo that does not fold keeps the detail as it is', () async {
    // Before silo-server#5516 every episode is its own row and no row has a
    // range.
    final item = await siloTestClient(
      _server([
        {
          'type': 'episode',
          'content_id': _episode,
          'season_number': 1,
          'episode_number': 3,
          'title': 'Boxed In (list)',
          'overview': 'Listed.',
        },
        {
          'type': 'episode',
          'content_id': 'episode-imdb-tt20859904-1-4',
          'season_number': 1,
          'episode_number': 4,
          'title': 'Beekeepers',
        },
      ]),
    ).itemsApi.getItem(_episode, fields: 'Overview');

    expect(item['Name'], 'Boxed In');
    expect(item, isNot(contains('Overview')));
    expect(item['IndexNumberEnd'], 4);
  });

  test('an unreadable season list keeps the range of the files', () async {
    final server = FixtureServer({
      '/api/v2/catalog/items/$_episode': siloJson(_detail()),
    });
    final item = await siloTestClient(
      server,
    ).itemsApi.getItem(_episode, fields: 'Overview');

    expect(item['Name'], 'Boxed In');
    expect(item['IndexNumberEnd'], 4);
  });

  test('a summary read keeps the files range without the season list', () async {
    final server = _server(const []);
    final item = await siloTestClient(server).itemsApi.getItemSummary(_episode);

    expect(item['Name'], 'Boxed In');
    expect(item['IndexNumberEnd'], 4);
    expect(
      server.requests.where((r) => r.path.endsWith('/episodes')),
      isEmpty,
    );
  });
}
