import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/services/seerr/seerr_api_models.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';

void main() {
  group('seerrCollectionItem', () {
    test('opens a Seerr collection as a BoxSet with nothing to play', () {
      final item = seerrCollectionItem(
        'tmdb:collection:10',
        const SeerrCollection(
          id: 10,
          name: 'Star Wars Collection',
          overview: 'A galaxy far away.',
          posterPath: '/poster.jpg',
          backdropPath: '/backdrop.jpg',
        ),
      );

      expect(item.id, 'tmdb:collection:10');
      expect(item.serverId, 'seerr');
      expect(item.type, 'BoxSet');
      expect(item.name, 'Star Wars Collection');
      expect(item.overview, 'A galaxy far away.');
      expect(item.tmdbId, '10');
      expect(item.rawData['PosterPath'], '/poster.jpg');
      expect(item.rawData['BackdropPath'], '/backdrop.jpg');
      expect(item.rawData['MediaSources'], isEmpty);
    });

    test('a collection with no name still opens', () {
      final item = seerrCollectionItem(
        'tmdb:collection:3',
        const SeerrCollection(id: 3),
      );
      expect(item.name, '');
    });
  });

  group('seerrCrewPeople', () {
    test('maps directors and writers to library people', () {
      final people = seerrCrewPeople(const [
        SeerrCrewMember(
          id: 1,
          name: 'Ann',
          department: 'Directing',
          job: 'Director',
          profilePath: '/ann.jpg',
        ),
        SeerrCrewMember(
          id: 2,
          name: 'Bo',
          department: 'Writing',
          job: 'Screenplay',
        ),
        SeerrCrewMember(
          id: 3,
          name: 'Cy',
          department: 'Sound',
          job: 'Composer',
        ),
      ]);

      expect(people, [
        {
          'Id': '1',
          'Name': 'Ann',
          'Role': 'Director',
          'Type': 'Director',
          'ProfilePath': '/ann.jpg',
        },
        {
          'Id': '2',
          'Name': 'Bo',
          'Role': 'Screenplay',
          'Type': 'Writer',
          'ProfilePath': null,
        },
      ]);
    });

    test('lists a person once per role', () {
      final people = seerrCrewPeople(const [
        SeerrCrewMember(id: 2, name: 'Bo', department: 'Writing', job: 'Story'),
        SeerrCrewMember(
          id: 2,
          name: 'Bo',
          department: 'Writing',
          job: 'Screenplay',
        ),
        SeerrCrewMember(
          id: 2,
          name: 'Bo',
          department: 'Directing',
          job: 'Director',
        ),
      ]);

      expect(people.map((p) => p['Type']), ['Writer', 'Director']);
    });
  });
}
