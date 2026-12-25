import 'dart:typed_data';

import 'package:dio/dio.dart';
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

    test('keeps the server name for sorting', () {
      final movie = <String, dynamic>{
        'Id': 'm',
        'Type': 'Movie',
        'Name': 'Le Parrain',
      };
      final sorted = <String, dynamic>{
        'Id': 'n',
        'Type': 'Movie',
        'Name': 'Les Affranchis',
        'SortName': 'affranchis',
      };
      applyTranslations([movie, sorted], {
        'm': (name: 'The Godfather', overview: null, tagline: null),
        'n': (name: 'Goodfellas', overview: null, tagline: null),
      });
      expect(movie['SortName'], 'Le Parrain');
      expect(sorted['SortName'], 'affranchis');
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

  group('withServerText', () {
    test('gives back what the server sent', () {
      final episode = <String, dynamic>{
        'Id': 'e',
        'Type': 'Episode',
        'Name': 'Épisode 1',
        'Overview': 'Résumé',
        'SeriesId': 's',
        'SeriesName': 'Projet Haute Couture',
      };
      final sent = {...episode};
      applyTranslations([episode], {
        'e': (name: 'Episode 1', overview: 'Summary', tagline: null),
        's': (name: 'Project Runway', overview: null, tagline: null),
      });
      expect(episode['Name'], 'Episode 1');
      expect(withServerText(episode), sent);
    });

    test('keeps the first server text when translated twice', () {
      final movie = <String, dynamic>{'Id': 'm', 'Type': 'Movie', 'Name': 'Le Parrain'};
      applyTranslations([movie], {'m': (name: 'The Godfather', overview: null, tagline: null)});
      applyTranslations([movie], {'m': (name: 'Der Pate', overview: null, tagline: null)});
      expect(withServerText(movie), {'Id': 'm', 'Type': 'Movie', 'Name': 'Le Parrain'});
    });

    test('leaves an untranslated item alone', () {
      final movie = <String, dynamic>{'Id': 'm', 'Name': 'Hibernatus'};
      applyTranslations([movie], {'m': null});
      expect(identical(withServerText(movie), movie), isTrue);
    });
  });

  group('resolveMetadataLanguage', () {
    test('keeps codes and empty', () {
      expect(resolveMetadataLanguage(' en '), 'en');
      expect(resolveMetadataLanguage(''), '');
    });

    test('app follows the interface language', () {
      expect(resolveMetadataLanguage('app', appLanguage: 'pt-BR'), 'pt-BR');
      expect(resolveMetadataLanguage('app', appLanguage: 'zh_Hant'), 'zh-Hant');
    });
  });

  group('interceptor', () {
    Future<List<Map<String, dynamic>>> extrasOf(
      Future<void> Function(Dio dio) send,
    ) async {
      final extras = <Map<String, dynamic>>[];
      final dio = Dio()..httpClientAdapter = _EmptyListAdapter();
      dio.interceptors
        ..add(
          MetadataLanguage.interceptor(
            'server',
            () => throw UnimplementedError('not asked'),
          ),
        )
        ..add(
          InterceptorsWrapper(
            onRequest: (options, handler) {
              extras.add(Map.of(options.extra));
              handler.next(options);
            },
          ),
        );
      await send(dio);
      return extras;
    }

    test('marks requests made inside serverText', () async {
      final extras = await extrasOf((dio) async {
        await dio.get<Object>('http://server/Items/1');
        await MetadataLanguage.serverText(
          () => dio.get<Object>('http://server/Items/1'),
        );
      });
      expect(extras, hasLength(2));
      expect(extras[0], isEmpty);
      expect(extras[1].values, contains(true));
    });
  });
}

class _EmptyListAdapter implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async => ResponseBody.fromString(
    '[]',
    200,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );

  @override
  void close({bool force = false}) {}
}
