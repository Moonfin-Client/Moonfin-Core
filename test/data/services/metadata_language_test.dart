import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/services/metadata_language.dart';

void main() {
  group('itemMapsIn', () {
    test('finds items in a query result, a list and a single item', () {
      final movie = {'Id': 'm', 'Type': 'Movie', 'Name': 'Le Parrain'};
      final person = {'Id': 'p', 'Type': 'Person', 'Name': 'Al Pacino'};
      expect(itemMapsIn({'Items': [movie, person], 'TotalRecordCount': 2}), [movie]);
      expect(itemMapsIn([movie, person]), [movie]);
      expect(itemMapsIn(movie), [movie]);
      expect(itemMapsIn(person), isEmpty);
      expect(itemMapsIn({'SearchHints': []}), isEmpty);
      expect(itemMapsIn('text'), isEmpty);
    });
  });

  test('idsToTranslate takes series and seasons along', () {
    final ids = idsToTranslate([
      {'Id': 'e1', 'Type': 'Episode', 'SeriesId': 's', 'SeasonId': 'z'},
      {'Id': 'e2', 'Type': 'Episode', 'SeriesId': 's', 'SeasonId': ''},
    ]);
    expect(ids, {'e1', 'e2', 's', 'z'});
  });

  test('parseTranslations keeps only text', () {
    final parsed = parseTranslations({
      'success': true,
      'items': {
        'a': {'name': 'The Godfather', 'overview': '  ', 'tagline': 'An offer'},
        'b': 'junk',
      },
    });
    expect(parsed.keys, ['a']);
    expect(parsed['a']!.name, 'The Godfather');
    expect(parsed['a']!.overview, isNull);
    expect(parsed['a']!.tagline, 'An offer');
  });

  group('applyTranslations', () {
    test('replaces name, overview, series and season names', () {
      final episode = <String, dynamic>{
        'Id': 'e',
        'Type': 'Episode',
        'Name': 'Épisode 1',
        'Overview': 'Résumé',
        'SeriesId': 's',
        'SeriesName': 'Projet Haute Couture',
        'SeasonId': 'z',
        'SeasonName': 'Saison 1',
      };
      applyTranslations([episode], {
        'e': (name: 'Episode 1', overview: 'Summary', tagline: null),
        's': (name: 'Project Runway', overview: null, tagline: null),
        'z': (name: 'Season 1', overview: null, tagline: null),
      });
      expect(episode['Name'], 'Episode 1');
      expect(episode['Overview'], 'Summary');
      expect(episode['SeriesName'], 'Project Runway');
      expect(episode['SeasonName'], 'Season 1');
    });

    test('keeps the server text where there is no translation', () {
      final movie = <String, dynamic>{'Id': 'm', 'Type': 'Movie', 'Name': 'Hibernatus'};
      applyTranslations([movie], {'m': null});
      expect(movie['Name'], 'Hibernatus');
    });

    test('does not add an overview the answer did not ask for', () {
      final movie = <String, dynamic>{'Id': 'm', 'Type': 'Movie', 'Name': 'Le Parrain'};
      applyTranslations([movie], {'m': (name: 'The Godfather', overview: 'A story', tagline: 'An offer')});
      expect(movie.containsKey('Overview'), isFalse);
      expect(movie.containsKey('Taglines'), isFalse);
    });

    test('replaces a tagline the item shows', () {
      final movie = <String, dynamic>{
        'Id': 'm',
        'Type': 'Movie',
        'Name': 'Arrietty, le petit monde des chapardeurs',
        'Taglines': ['Un petit monde caché…'],
      };
      applyTranslations([movie], {'m': (name: 'Arrietty', overview: null, tagline: 'A tiny secret')});
      expect(movie['Taglines'], ['A tiny secret']);
    });
  });

  group('resolveMetadataLanguage', () {
    test('keeps codes and empty', () {
      expect(resolveMetadataLanguage(' en '), 'en');
      expect(resolveMetadataLanguage(''), '');
    });

    test('app follows the interface language', () {
      expect(resolveMetadataLanguage('app', appLanguage: 'pt-BR'), 'pt');
      expect(resolveMetadataLanguage('app', appLanguage: 'zh_Hant'), 'zh');
    });
  });
}
