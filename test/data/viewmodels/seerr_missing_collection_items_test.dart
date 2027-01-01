// The Spotlight collection cards fill in titles the library lacks from
// Seerr. Those items must look like every other Seerr item in the app so the
// Seerr detail route resolves them, must honour the adult-content filter, and
// must land in release order among the library's own members.
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/services/seerr/seerr_api_models.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';

AggregatedItem _library(String id, {String? tmdbId, String? premiere, int? year}) =>
    AggregatedItem(
      id: id,
      serverId: 'server-1',
      rawData: {
        'Id': id,
        'Name': id,
        'Type': 'Movie',
        if (tmdbId != null) 'ProviderIds': {'Tmdb': tmdbId},
        if (premiere != null) 'PremiereDate': premiere,
        if (year != null) 'ProductionYear': year,
      },
    );

void main() {
  group('seerrMissingCollectionItems', () {
    test('skips parts the library holds and shapes the rest as Seerr items', () {
      final missing = seerrMissingCollectionItems(
        parts: const [
          SeerrDiscoverItem(id: 603, title: 'In Library'),
          SeerrDiscoverItem(
            id: 604,
            title: 'Missing Sequel',
            posterPath: '/p.jpg',
            releaseDate: '2003-05-15',
            mediaInfo: SeerrMediaInfo(status: 3),
          ),
        ],
        libraryTmdbIds: {'603'},
        blockNsfw: true,
      );

      final item = missing.single;
      // A bare TMDB id plus the media type, never a pre-prefixed id: the
      // router adds the prefix itself and would otherwise double it.
      expect(item.id, '604');
      expect(item.serverId, 'seerr');
      expect(item.seerrMediaType, 'movie');
      expect(item.seerrStatus, 3);
      expect(item.tmdbId, '604');
      expect(item.name, 'Missing Sequel');
      expect(item.productionYear, 2003);
      expect(item.rawData['PosterPath'], '/p.jpg');
    });

    test('carry the original title and Seerr score, and no score before '
        'anyone has voted', () {
      final missing = seerrMissingCollectionItems(
        parts: const [
          SeerrDiscoverItem(
            id: 604,
            title: 'Missing Sequel',
            originalTitle: 'Suite manquante',
            voteAverage: 7.2,
          ),
          SeerrDiscoverItem(id: 605, title: 'Not Out Yet', voteAverage: 0),
        ],
        libraryTmdbIds: const {},
        blockNsfw: true,
      );

      expect(missing.first.originalTitle, 'Suite manquante');
      expect(missing.first.communityRating, 7.2);
      expect(missing.last.communityRating, isNull);
    });

    test('drops adult titles only while the NSFW filter is on', () {
      const parts = [
        SeerrDiscoverItem(id: 1, title: 'Fine'),
        SeerrDiscoverItem(id: 2, title: 'Adult', adult: true),
      ];

      expect(
        seerrMissingCollectionItems(
          parts: parts,
          libraryTmdbIds: const {},
          blockNsfw: true,
        ).map((i) => i.id),
        ['1'],
      );
      expect(
        seerrMissingCollectionItems(
          parts: parts,
          libraryTmdbIds: const {},
          blockNsfw: false,
        ).map((i) => i.id),
        ['1', '2'],
      );
    });
  });

  group('seerrCollectionFits', () {
    test('a franchise box set takes its collection', () {
      expect(seerrCollectionFits(overlap: 1, movieCount: 1), isTrue);
      expect(seerrCollectionFits(overlap: 2, movieCount: 2), isTrue);
      expect(seerrCollectionFits(overlap: 2, movieCount: 3), isTrue);
      expect(seerrCollectionFits(overlap: 3, movieCount: 6), isTrue);
    });

    test('a hand-made list doesn\'t adopt a franchise it barely holds', () {
      expect(seerrCollectionFits(overlap: 2, movieCount: 247), isFalse);
      expect(seerrCollectionFits(overlap: 2, movieCount: 5), isFalse);
      expect(seerrCollectionFits(overlap: 1, movieCount: 2), isFalse);
      expect(seerrCollectionFits(overlap: 0, movieCount: 0), isFalse);
    });
  });

  group('mergeMissingByReleaseOrder', () {
    test('slots missing titles by date without reordering the library', () {
      final library = [
        _library('a', premiere: '2010-01-01'),
        _library('b', premiere: '2013-01-01'),
      ];
      final missing = [
        _library('x', premiere: '2012-06-01'),
        _library('y', year: 2024),
      ];

      expect(
        mergeMissingByReleaseOrder(library, missing).map((i) => i.id),
        ['a', 'x', 'b', 'y'],
      );
    });

    test('an undated missing title goes last', () {
      final library = [_library('a', premiere: '2010-01-01')];
      expect(
        mergeMissingByReleaseOrder(library, [_library('z')]).map((i) => i.id),
        ['a', 'z'],
      );
    });

    test('nothing missing hands the library list back as is', () {
      final library = [_library('a')];
      expect(identical(mergeMissingByReleaseOrder(library, const []), library), isTrue);
    });
  });
}
