import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/util/rating_links.dart';

// Issue #2409: a rating on a title's page opens the page it comes from.

AggregatedItem _title(
  String type, {
  Map<String, String> ids = const {'Imdb': 'tt0073195', 'Tmdb': '578'},
  List<Map<String, String>>? serverLinks,
}) => AggregatedItem(
  id: 'item-1',
  serverId: 'server-1',
  rawData: {'Type': type, 'ProviderIds': ids, 'ExternalUrls': ?serverLinks},
);

void main() {
  test('the ids alone open IMDb, TMDB and Trakt', () {
    expect(ratingLinksFor(_title('Movie')), {
      'stars': 'https://www.imdb.com/title/tt0073195/',
      'imdb': 'https://www.imdb.com/title/tt0073195/',
      'tmdb': 'https://www.themoviedb.org/movie/578',
      'trakt': 'https://trakt.tv/movies/tt0073195',
    });
  });

  test('MDBList gives the pages of the other sites', () {
    // As it answers for Jaws, down to the number it has for IMDb.
    final links = ratingLinksFor(_title('Movie'), const {
      'imdb': '99',
      'metacritic': '/jaws',
      'tomatoes': '/m/jaws',
      'letterboxd': '/film/jaws/',
      'rogerebert': 'great-movie-jaws-1975',
    });

    expect(links['imdb'], 'https://www.imdb.com/title/tt0073195/');
    expect(links['metacritic'], 'https://www.metacritic.com/movie/jaws');
    expect(links['tomatoes'], 'https://www.rottentomatoes.com/m/jaws');
    expect(links['letterboxd'], 'https://letterboxd.com/film/jaws/');
    expect(
      links['rogerebert'],
      'https://www.rogerebert.com/reviews/great-movie-jaws-1975',
    );
    // It leaves these two empty, and both sites show them on the same page.
    expect(links['metacriticuser'], links['metacritic']);
    expect(links['tomatoes_audience'], links['tomatoes']);
  });

  test('either half of a shared page is enough', () {
    final links = ratingLinksFor(_title('Movie'), const {
      'tomatoes': '5000',
      'tomatoes_audience': '/m/jaws',
      'metacriticuser': '/jaws',
    });

    expect(links['tomatoes'], 'https://www.rottentomatoes.com/m/jaws');
    expect(links['metacritic'], 'https://www.metacritic.com/movie/jaws');
  });

  test('a show opens the show pages', () {
    final links = ratingLinksFor(
      _title(
        'Series',
        ids: {'Imdb': 'tt0903747', 'Tmdb': '1396'},
        serverLinks: [
          {'Name': 'IMDb', 'Url': 'https://www.imdb.com/title/tt0903747'},
          {'Name': 'MyAnimeList', 'Url': 'https://myanimelist.net/anime/1'},
        ],
      ),
      const {'metacritic': '/breaking-bad', 'tomatoes': '/tv/breaking_bad'},
    );

    expect(links['tmdb'], 'https://www.themoviedb.org/tv/1396');
    expect(links['trakt'], 'https://trakt.tv/shows/tt0903747');
    expect(links['myanimelist'], 'https://myanimelist.net/anime/1');
    expect(links['metacritic'], 'https://www.metacritic.com/tv/breaking-bad');
    expect(links['tomatoes'], 'https://www.rottentomatoes.com/tv/breaking_bad');
  });

  test('a page that already names its folder keeps it once', () {
    final links = ratingLinksFor(_title('Movie'), const {
      'metacritic': '/movie/jaws',
      'rogerebert': '/reviews/great-movie-jaws-1975',
    });

    expect(links['metacritic'], 'https://www.metacritic.com/movie/jaws');
    expect(
      links['rogerebert'],
      'https://www.rogerebert.com/reviews/great-movie-jaws-1975',
    );
  });

  test('without an IMDb id the server rating opens TMDB', () {
    final links = ratingLinksFor(_title('Movie', ids: {'Tmdb': '578'}));

    expect(links['stars'], 'https://www.themoviedb.org/movie/578');
    expect(links['imdb'], isNull);
    expect(links['trakt'], isNull);
  });

  test('an episode opens its own pages', () {
    // Its own TMDB id is an episode's, which TMDB has no address for.
    const ids = {'Tmdb': '62085'};
    const fromServer = 'https://www.themoviedb.org/tv/1396/season/1/episode/1';
    const pages = {'tmdb_episode': '/tv/1396/season/1/episode/2'};
    const fromRating = 'https://www.themoviedb.org/tv/1396/season/1/episode/2';

    // TMDB's score opens the page it was read from, whatever the server says.
    var links = ratingLinksFor(
      _title(
        'Episode',
        ids: ids,
        serverLinks: [
          {'Name': 'TMDB', 'Url': fromServer},
        ],
      ),
      pages,
    );
    expect(links['tmdb_episode'], fromRating);
    expect(links['stars'], fromServer);

    // Plex and Silo send no links.
    links = ratingLinksFor(_title('Episode', ids: ids), pages);
    expect(links['tmdb_episode'], fromRating);
    expect(links['stars'], fromRating);

    links = ratingLinksFor(
      _title('Episode', ids: {...ids, 'Imdb': 'tt0959621'}),
    );
    expect(links['stars'], 'https://www.imdb.com/title/tt0959621/');
    // Trakt goes by the show, and no source rates an episode there.
    expect(links['trakt'], isNull);
  });

  test('a collection does not open the movie that shares its number', () {
    expect(ratingLinksFor(_title('BoxSet', ids: {'Tmdb': '578'})), isEmpty);
    expect(ratingLinksFor(_title('Season', ids: {'Tmdb': '578'})), isEmpty);
  });

  test('drops anything it could not open safely', () {
    final links = ratingLinksFor(
      _title(
        'Movie',
        ids: {'Imdb': 'nm0000229', 'Tmdb': '578/../../login'},
        serverLinks: [
          {'Url': 'http://www.themoviedb.org/tv/1'},
          {'Url': 'https://www.themoviedb.org.example.com/tv/1'},
          {'Url': 'http://myanimelist.net/anime/1'},
          {'Url': 'https://myanimelist.net.example.com/anime/1'},
        ],
      ),
      const {
        'tomatoes': 'https://example.com/m/jaws',
        'metacritic': '5000',
        'letterboxd': '/',
        'rogerebert': '',
      },
    );

    expect(links, isEmpty);
  });

  test('a page never leaves the site of its rating', () {
    for (final page in ['//example.com/m', '@example.com', '/../x?y#z']) {
      final links = ratingLinksFor(_title('Movie'), {
        'tomatoes': page,
        'metacritic': page,
        'letterboxd': page,
        'rogerebert': page,
      });
      expect(
        [
          for (final source in [
            'tomatoes',
            'metacritic',
            'letterboxd',
            'rogerebert',
          ])
            Uri.parse(links[source]!).host,
        ],
        [
          'www.rottentomatoes.com',
          'www.metacritic.com',
          'letterboxd.com',
          'www.rogerebert.com',
        ],
        reason: page,
      );
    }
  });
}
