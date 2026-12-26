import '../data/models/aggregated_item.dart';

final _imdbTitle = RegExp(r'^tt\d+$');
final _digits = RegExp(r'^\d+$');

/// The page behind each of [item]'s ratings, by source. A source without one
/// to open is left out.
///
/// IMDb, TMDB and Trakt open from the server's ids. The others need [pages],
/// the end of each address as it came with the ratings.
Map<String, String> ratingLinksFor(
  AggregatedItem item, [
  Map<String, String> pages = const {},
]) {
  final isSeries = item.type == 'Series';
  final isTitle = isSeries || item.type == 'Movie';
  final kind = isSeries ? 'tv' : 'movie';

  final imdbId = item.imdbId;
  final hasImdb = imdbId != null && _imdbTitle.hasMatch(imdbId);
  final imdb = hasImdb ? 'https://www.imdb.com/title/$imdbId/' : null;

  // Collections, seasons and episodes carry TMDB ids of their own kind, so
  // they open from the server's own link or the page their rating came from.
  final tmdbId = isTitle ? item.tmdbId : null;
  final tmdb = tmdbId != null && _digits.hasMatch(tmdbId)
      ? 'https://www.themoviedb.org/$kind/$tmdbId'
      : _serverLink(item, 'www.themoviedb.org') ??
            _page('www.themoviedb.org', pages['tmdb_episode']);

  // Critics and users share a page, which MDBList may send for just one.
  String? onTomatoes(String source) =>
      _page('www.rottentomatoes.com', pages[source]);
  final tomatoes = onTomatoes('tomatoes') ?? onTomatoes('tomatoes_audience');
  String? onMetacritic(String source) =>
      _page('www.metacritic.com', pages[source], folder: '$kind/');
  final metacritic =
      onMetacritic('metacritic') ?? onMetacritic('metacriticuser');

  return {
    // The server doesn't say whose score its own rating is.
    'stars': ?(imdb ?? tmdb),
    'imdb': ?imdb,
    'tmdb': ?tmdb,
    'tmdb_episode': ?tmdb,
    if (hasImdb && isTitle)
      'trakt': 'https://trakt.tv/${isSeries ? 'shows' : 'movies'}/$imdbId',
    'tomatoes': ?tomatoes,
    'tomatoes_audience': ?tomatoes,
    'metacritic': ?metacritic,
    'metacriticuser': ?metacritic,
    'letterboxd': ?_page('letterboxd.com', pages['letterboxd']),
    'rogerebert': ?_page(
      'www.rogerebert.com',
      pages['rogerebert'],
      folder: 'reviews/',
    ),
    'myanimelist': ?_serverLink(item, 'myanimelist.net'),
  };
}

/// [path] on [host], inside [folder] when MDBList left that part out. The host
/// is always ours, so nothing in [path] can lead to another site.
String? _page(String host, String? path, {String folder = ''}) {
  // Some sources come with a number here instead of a path.
  if (path == null || path.contains(':') || _digits.hasMatch(path)) return null;
  final slug = path.startsWith('/') ? path.substring(1) : path;
  if (slug.isEmpty) return null;
  return Uri.https(
    host,
    slug.startsWith(folder) ? slug : '$folder$slug',
  ).toString();
}

/// The link to [host] among those the server gives for [item], the ones its
/// own web client shows.
String? _serverLink(AggregatedItem item, String host) {
  final links = item.rawData['ExternalUrls'];
  if (links is! List) return null;
  for (final link in links.whereType<Map>()) {
    final uri = Uri.tryParse('${link['Url']}');
    if (uri != null && uri.isScheme('https') && uri.host == host) {
      return uri.toString();
    }
  }
  return null;
}
