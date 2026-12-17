import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/models/aggregated_library.dart';
import 'package:moonfin/ui/widgets/shuffle_options_dialog.dart';

AggregatedLibrary _library(String name, String collectionType) {
  return AggregatedLibrary(
    id: 'id-$name',
    name: name,
    collectionType: collectionType,
    serverId: 'server',
  );
}

void main() {
  test('every word the server may hold for TV shows is read', () {
    for (final word in ['tvshows', 'shows', 'tv']) {
      expect(shuffleTypeFromSetting(word), 'show', reason: word);
    }
    expect(shuffleTypeFromSetting('movies'), 'movie');
    expect(shuffleTypeFromSetting('both'), isNull);
  });

  group('supportsShuffleLibraryForContentType', () {
    // A mixed content library holds movies and shows together, and the server says so by
    // sending no collection type, so it has to survive every content type.
    test('offers a mixed library whatever the content type', () {
      for (final collectionType in ['', 'mixed', 'unknown']) {
        final library = _library('Japanese', collectionType);
        for (final contentType in ['both', 'movies', 'shows']) {
          expect(
            supportsShuffleLibraryForContentType(library, contentType),
            isTrue,
            reason: 'collectionType "$collectionType" with "$contentType"',
          );
        }
      }
    });

    test('keeps movie and show libraries on their own content type', () {
      final movies = _library('Movies', 'movies');
      final shows = _library('Shows', 'tvshows');

      expect(supportsShuffleLibraryForContentType(movies, 'movies'), isTrue);
      expect(supportsShuffleLibraryForContentType(movies, 'shows'), isFalse);
      expect(supportsShuffleLibraryForContentType(shows, 'shows'), isTrue);
      expect(supportsShuffleLibraryForContentType(shows, 'movies'), isFalse);
      expect(supportsShuffleLibraryForContentType(movies, 'both'), isTrue);
      expect(supportsShuffleLibraryForContentType(shows, 'both'), isTrue);
    });

    test('drops the collection types that hold nothing to shuffle', () {
      for (final collectionType in [
        'books',
        'playlists',
        'livetv',
        'boxsets',
      ]) {
        expect(
          supportsShuffleLibraryForContentType(
            _library(collectionType, collectionType),
            'both',
          ),
          isFalse,
        );
      }
    });

    // The name check has to run first, otherwise these two arrive with no collection type
    // and get waved through as mixed libraries.
    test('drops folders and recordings even without a collection type', () {
      expect(
        supportsShuffleLibraryForContentType(_library('Folders', ''), 'both'),
        isFalse,
      );
      expect(
        supportsShuffleLibraryForContentType(
          _library('Recordings', ''),
          'both',
        ),
        isFalse,
      );
    });
  });

  group('surprise me flow', () {
    const type = ShuffleStep.type;
    const library = ShuffleStep.library;
    const genre = ShuffleStep.genre;
    const time = ShuffleStep.time;
    const seen = ShuffleStep.seen;
    const progress = ShuffleStep.progress;

    test('asks runtime for movies only and progress for shows', () {
      expect(shuffleSteps({type: 'movie'}, askLibrary: true), [
        type,
        library,
        genre,
        time,
        seen,
      ]);
      expect(shuffleSteps({type: 'show'}, askLibrary: false), [
        type,
        genre,
        progress,
      ]);
      expect(shuffleSteps({type: 'either'}, askLibrary: true), [
        type,
        library,
        genre,
        seen,
      ]);
    });

    test('moves to the next question, or the pick after the last', () {
      final steps = shuffleSteps({type: 'movie'}, askLibrary: true);
      expect(
        shuffleNextStep(steps, {type: 'movie'}, type, editing: false),
        library,
      );
      final all = {
        type: 'movie',
        library: 'all',
        genre: 'any',
        time: 'any',
        seen: 'new',
      };
      expect(shuffleNextStep(steps, all, seen, editing: false), isNull);
    });

    test('an edit with every question answered goes straight to the pick', () {
      final steps = shuffleSteps({type: 'movie'}, askLibrary: true);
      final all = {
        type: 'movie',
        library: 'all',
        genre: 'Drama',
        time: 'any',
        seen: 'new',
      };
      expect(shuffleNextStep(steps, all, genre, editing: true), isNull);
      expect(shuffleNextStep(steps, all, genre, editing: false), time);
    });

    test('a new type clears the later answers', () {
      final answers = shuffleAnswer(
        {type: 'movie', genre: 'Drama', time: 'short'},
        type,
        'show',
      );
      expect(answers, {type: 'show'});
      expect(shuffleAnswer({type: 'show'}, type, 'show'), {type: 'show'});
    });

    test('surprise fills every open question', () {
      expect(shuffleSurprise({}, askLibrary: true), {
        type: 'either',
        library: 'all',
        genre: 'any',
        seen: 'either',
      });
      expect(
        shuffleSurprise({type: 'movie', genre: 'Drama'}, askLibrary: false),
        {type: 'movie', genre: 'Drama', time: 'any', seen: 'either'},
      );
    });

    test('reads the content type setting as a type answer', () {
      expect(shuffleTypeFromSetting('movies'), 'movie');
      expect(shuffleTypeFromSetting('tvshows'), 'show');
      expect(shuffleTypeFromSetting('both'), isNull);
    });

    AggregatedItem movie(int minutes) => AggregatedItem(
      id: 'm$minutes',
      serverId: 's',
      rawData: {'Type': 'Movie', 'RunTimeTicks': minutes * 600000000},
    );

    test('sorts movies into the runtime answers', () {
      expect(shuffleItemFits(movie(90), {time: 'short'}), isTrue);
      expect(shuffleItemFits(movie(91), {time: 'short'}), isFalse);
      expect(shuffleItemFits(movie(91), {time: 'normal'}), isTrue);
      expect(shuffleItemFits(movie(140), {time: 'normal'}), isTrue);
      expect(shuffleItemFits(movie(141), {time: 'long'}), isTrue);
      expect(shuffleItemFits(movie(141), {time: 'long'}, {time}), isTrue);
      expect(shuffleItemFits(movie(30), {time: 'long'}, {time}), isTrue);
      final unknown = AggregatedItem(
        id: 'x',
        serverId: 's',
        rawData: {'Type': 'Movie'},
      );
      expect(shuffleItemFits(unknown, {time: 'short'}), isFalse);
      expect(shuffleItemFits(unknown, {time: 'any'}), isTrue);
    });

    test('splits shows into new and started', () {
      AggregatedItem show(Map<String, dynamic> userData, {int? episodes}) =>
          AggregatedItem(
            id: 's',
            serverId: 's',
            rawData: {
              'Type': 'Series',
              'UserData': userData,
              'RecursiveItemCount': ?episodes,
            },
          );
      final fresh = show({'Played': false});
      final started = show({'Played': false, 'PlayedPercentage': 12.5});
      final plexStarted = show({
        'Played': false,
        'UnplayedItemCount': 3,
      }, episodes: 10);
      expect(shuffleItemFits(fresh, {progress: 'new'}), isTrue);
      expect(shuffleItemFits(fresh, {progress: 'started'}), isFalse);
      expect(shuffleItemFits(started, {progress: 'started'}), isTrue);
      expect(shuffleItemFits(started, {progress: 'new'}), isFalse);
      expect(shuffleItemFits(plexStarted, {progress: 'started'}), isTrue);
      final finished = show({'Played': true}, episodes: 10);
      expect(shuffleItemFits(finished, {progress: 'new'}), isFalse);
      expect(shuffleItemFits(finished, {progress: 'started'}), isFalse);
      expect(shuffleItemFits(finished, {progress: 'either'}), isTrue);
      // Silo sends no progress for shows, so Next Up says which are started.
      final silo = show({'Played': false});
      expect(shuffleItemFits(silo, {progress: 'started'}, {}, {'s'}), isTrue);
      expect(shuffleItemFits(silo, {progress: 'new'}, {}, {'s'}), isFalse);
    });

    test('gives each genre its own backdrop while there are enough', () {
      AggregatedItem item(String id, List<String> genres, {bool art = true}) =>
          AggregatedItem(
            id: id,
            serverId: 's',
            rawData: {
              'Genres': genres,
              'BackdropImageTags': [if (art) 'tag'],
            },
          );
      final genres = assignShuffleGenreArt(
        ['Action', 'Comedy', 'Drama', 'Horror'],
        [
          item('a', ['Action', 'Comedy']),
          item('b', ['Comedy']),
          item('c', ['Drama'], art: false),
        ],
      );
      expect([for (final g in genres) g.art?.id], ['a', 'b', null, null]);
      final reused = assignShuffleGenreArt(
        ['Action', 'Comedy'],
        [
          item('a', ['Action', 'Comedy']),
        ],
      );
      expect([for (final g in reused) g.art?.id], ['a', 'a']);
    });
  });
}
