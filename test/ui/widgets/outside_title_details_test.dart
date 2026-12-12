import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/ui/widgets/outside_title_details.dart';
import 'package:moonfin/util/tmdb_thumb.dart';

AggregatedItem _seerr(Map<String, dynamic> raw, {String id = '603'}) =>
    AggregatedItem(id: id, serverId: 'seerr', rawData: raw);

void main() {
  group('outsideTitleOf', () {
    test('a Seerr movie is looked up by its TMDB id', () {
      final title = outsideTitleOf(_seerr({'Type': 'Movie'}));
      expect(title?.type, 'movie');
      expect(title?.tmdbId, '603');
    });

    test('library items, shortcuts and genre tiles have none', () {
      expect(
        outsideTitleOf(
          const AggregatedItem(id: '603', serverId: 's', rawData: {'Type': 'Movie'}),
        ),
        isNull,
      );
      expect(
        outsideTitleOf(_seerr({'Type': 'Movie', 'SeerrShortcut': 'movies'})),
        isNull,
      );
      expect(outsideTitleOf(_seerr({'Type': 'Genre'})), isNull);
    });

    test('calendar titles only count for details', () {
      final calendar = _seerr({'Type': 'Series', 'CalendarDate': '2026-12-12'});
      expect(outsideTitleOf(calendar), isNull);
      expect(outsideTitleOf(calendar, calendar: true)?.type, 'tv');
    });
  });

  group('withOutsideDetails', () {
    const details = {
      'genres': ['Action', 'Science Fiction'],
      'runTimeTicks': 136 * 60 * 10000000,
      'overview': 'From TMDB',
    };

    test('fills genres, runtime and a missing overview', () {
      final item = withOutsideDetails(
        _seerr({'Type': 'Movie', 'Name': 'The Matrix', 'Overview': ''}),
        details,
      );
      expect(item.genres, ['Action', 'Science Fiction']);
      expect(item.runtime, const Duration(minutes: 136));
      expect(item.overview, 'From TMDB');
      expect(item.name, 'The Matrix');
    });

    test('keeps what the card already has', () {
      final item = withOutsideDetails(
        _seerr({
          'Type': 'Movie',
          'Overview': 'From Seerr',
          'Genres': ['Drama'],
        }),
        details,
      );
      expect(item.overview, 'From Seerr');
      expect(item.genres, ['Drama']);
    });
  });

  test('outsideLogoUrl is a w500 TMDB image', () {
    expect(
      outsideLogoUrl({'logoPath': '/logo.png'}),
      'https://image.tmdb.org/t/p/w500/logo.png',
    );
    expect(outsideLogoUrl({'logoPath': ''}), isNull);
    expect(outsideLogoUrl(null), isNull);
  });
}
