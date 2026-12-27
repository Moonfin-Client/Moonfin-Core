import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/services/seerr/seerr_api_models.dart';

void main() {
  test('mixed Allseerr results retain TMDB IDs, order and paging', () {
    final page = SeerrDiscoverPage.fromSearchJson({
      'page': 1,
      'totalPages': 3,
      'totalResults': 43,
      'results': [
        {'id': 7, 'mediaType': 'movie', 'title': 'Test'},
        {'id': 'book-id', 'mediaType': 'book'},
        {'id': 12, 'mediaType': 'person', 'name': 'Person'},
        {'id': '123', 'mediaType': 'author'},
        {'id': 14, 'mediaType': 'tv'},
      ],
    });

    expect(page.results.map((item) => item.id), [7, 12, 14]);
    expect(page.results.first.title, 'Test');
    expect(page.page, 1);
    expect(page.totalPages, 3);
    expect(page.totalResults, 43);
  });

  test('ordinary Seerr results keep their media status', () {
    final page = SeerrDiscoverPage.fromSearchJson({
      'results': [
        {
          'id': 7,
          'mediaType': 'movie',
          'mediaInfo': {'status': SeerrMediaStatus.blocklisted},
        },
        {'id': 8, 'mediaType': 'collection'},
      ],
    });

    expect(page.results.first.isBlacklisted, isTrue);
    expect(page.results.last.id, 8);
  });

  test('an unsupported or empty page returns no titles', () {
    for (final rows in [
      [
        null,
        {},
        {'id': 'a'},
      ],
      [],
    ]) {
      final page = SeerrDiscoverPage.fromSearchJson({'results': rows});
      expect(page.results, isEmpty);
    }
  });
}
