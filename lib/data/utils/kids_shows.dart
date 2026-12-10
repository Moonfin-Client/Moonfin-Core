import 'dart:math' show min;

import 'package:server_core/server_core.dart';

import '../../util/accent_folding.dart';
import '../../util/game_library.dart';
import '../models/aggregated_item.dart';
import 'blocked_ratings.dart';

const _idsPerRequest = 100;

/// The item ids in a Kids Mode pick list, as the settings store them.
List<String> kidsPickedIds(String csv) =>
    csv.split(',').where((id) => id.isNotEmpty).toList();

/// The items of [type] an admin picked for a Kids Mode screen, or every one the
/// account can see when nobody picked any, with blocked ratings dropped. They
/// come in name order, or with [newestFirst] just the few added last.
Future<List<AggregatedItem>> _loadPicked(
  MediaServerClient client,
  List<String> pickedIds,
  String type, {
  bool newestFirst = false,
}) async {
  // The ids go in the URL, and a few hundred of them run past the longest
  // request line a server takes.
  final batches = pickedIds.isEmpty
      ? const <List<String>?>[null]
      : [
          for (var i = 0; i < pickedIds.length; i += _idsPerRequest)
            pickedIds.sublist(i, min(i + _idsPerRequest, pickedIds.length)),
        ];
  final responses = await Future.wait([
    for (final ids in batches)
      client.itemsApi.getItems(
        ids: ids,
        includeItemTypes: [type],
        recursive: true,
        sortBy: newestFirst ? 'DateCreated' : 'SortName',
        sortOrder: newestFirst ? 'Descending' : 'Ascending',
        fields: newestFirst ? 'DateCreated' : null,
        // With nothing picked, anything past 500 titles is left out.
        limit: newestFirst ? 24 : 500,
        enableImageTypes: 'Primary',
        imageTypeLimit: 1,
        enableUserData: true,
        enableTotalRecordCount: false,
      ),
  ]);
  final items = [
    for (final response in responses)
      for (final raw
          in (response['Items'] as List? ?? const [])
              .cast<Map<String, dynamic>>())
        AggregatedItem(
          id: raw['Id']?.toString() ?? '',
          serverId: client.baseUrl,
          rawData: raw,
        ),
  ];
  if (batches.length > 1) {
    items.sort(
      newestFirst
          ? (a, b) => _added(b).compareTo(_added(a))
          : (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
    );
  }
  return withoutBlockedItems(items);
}

/// The shows for Kids Mode's My Shows screen, the most watched first.
Future<List<AggregatedItem>> loadKidsShows(
  MediaServerClient client,
  List<String> pickedIds,
) async {
  final shows = await _loadPicked(client, pickedIds, 'Series');
  if (shows.length < 2) return shows;

  // A series has no play count of its own, so its recently played episodes
  // stand in for how much it gets watched.
  try {
    final played = await client.itemsApi.getItems(
      includeItemTypes: const ['Episode'],
      recursive: true,
      filters: const ['IsPlayed'],
      sortBy: 'DatePlayed',
      sortOrder: 'Descending',
      limit: 300,
      enableUserData: true,
      enableTotalRecordCount: false,
    );
    return mostWatchedFirst(
      shows,
      (played['Items'] as List? ?? const []).cast<Map<String, dynamic>>(),
    );
  } catch (_) {
    return shows;
  }
}

/// [shows] ordered by how often [playedEpisodes] were played, highest first.
List<AggregatedItem> mostWatchedFirst(
  List<AggregatedItem> shows,
  List<Map<String, dynamic>> playedEpisodes,
) {
  final plays = <String, int>{};
  for (final episode in playedEpisodes) {
    final seriesId = episode['SeriesId']?.toString();
    if (seriesId == null || seriesId.isEmpty) continue;
    final count = (episode['UserData'] as Map?)?['PlayCount'];
    plays[seriesId] =
        (plays[seriesId] ?? 0) + (count is int && count > 1 ? count : 1);
  }
  return _byPlays(shows, plays);
}

/// The movies for Kids Mode's My Movies screen, the most played first.
Future<List<AggregatedItem>> loadKidsMovies(
  MediaServerClient client,
  List<String> pickedIds,
) async => mostPlayedFirst(await _loadPicked(client, pickedIds, 'Movie'));

/// The newest movies for the New posters on Kids Home, out of the picked ones
/// when a grown-up picked any.
Future<List<AggregatedItem>> loadKidsNewMovies(
  MediaServerClient client,
  List<String> pickedIds, {
  required int count,
}) async => (await _loadPicked(
  client,
  pickedIds,
  'Movie',
  newestFirst: true,
)).take(count).toList();

String _added(AggregatedItem item) =>
    item.rawData['DateCreated'] as String? ?? '';

/// What the Keep watching card on Kids Home plays: of everything part way
/// through and each show's next episode, the one played last. A next episode
/// carries the date its show was last played.
AggregatedItem? kidsKeepWatching(
  List<AggregatedItem> resume,
  List<AggregatedItem> nextUp,
) {
  final seen = <String>{};
  final all = withoutBlockedItems([
    for (final item in [...resume, ...nextUp])
      if (seen.add(item.id)) item,
  ]);
  String played(AggregatedItem item) =>
      (item.rawData['UserData'] as Map?)?['LastPlayedDate'] as String? ?? '';
  return all.isEmpty
      ? null
      : all.reduce((a, b) => played(b).compareTo(played(a)) > 0 ? b : a);
}

/// [movies] ordered by their own play counts, highest first.
List<AggregatedItem> mostPlayedFirst(List<AggregatedItem> movies) => _byPlays(
  movies,
  {
    for (final movie in movies)
      if ((movie.rawData['UserData'] as Map?)?['PlayCount'] case final int count)
        movie.id: count,
  },
);

/// The [items] a child's [letters] from the Kids Mode letter pad could mean, in
/// their original order. Any word in a name can match, so B finds Clifford the
/// Big Red Dog too, and spaces don't count, so SPIDERMAN finds Spider-Man.
List<AggregatedItem> kidsSpellMatches(
  List<AggregatedItem> items,
  String letters,
) {
  final query = _spellKey(letters);
  if (query.isEmpty) return items;
  final joined = query.replaceAll(' ', '');
  return [
    for (final item in items)
      if (_spellKey(item.name) case final name
          when name.contains(' $query') ||
              name.replaceAll(' ', '').startsWith(joined))
        item,
  ];
}

final _apostrophes = RegExp("['’]");
final _nonWord = RegExp(r'[^\p{L}\p{N}]+', unicode: true);

// Blue's reads as blues and Spider-Man as spider man, so a child never has to
// find an apostrophe or a dash.
String _spellKey(String text) =>
    foldForSearch(text)
        .replaceAll(_apostrophes, '')
        .replaceAll(_nonWord, ' ')
        .trim();

/// [items] with the highest [plays] first. Items with no plays keep their
/// order after the rest.
List<AggregatedItem> _byPlays(
  List<AggregatedItem> items,
  Map<String, int> plays,
) {
  final ranked = items.indexed.toList()
    ..sort((a, b) {
      final byPlays = (plays[b.$2.id] ?? 0).compareTo(plays[a.$2.id] ?? 0);
      return byPlays != 0 ? byPlays : a.$1.compareTo(b.$1);
    });
  return [for (final entry in ranked) entry.$2];
}

/// A game on Kids Mode's My Games screen, the library it lives in and the
/// shape of its box art when the server knows it.
typedef KidsGame = ({
  String libraryId,
  GameSummary game,
  String title,
  double? boxartAspect,
});

/// The games for My Games: the ones an admin picked, or every game in the game
/// libraries the account can open when nobody picked any, by title.
Future<List<KidsGame>> loadKidsGames(
  GamesApi gamesApi,
  List<String> pickedIds,
) async {
  final picked = pickedIds.toSet();
  final libraries = await gamesApi.getLibraries();
  final perLibrary = await Future.wait([
    for (final library in libraries)
      gamesApi
          .getGames(library.id)
          .then(
            (games) => [
              for (final game in games)
                if (picked.isEmpty || picked.contains(game.id))
                  (library.id, game),
            ],
          )
          .catchError((Object _) => <(String, GameSummary)>[]),
  ]);
  final kept = [for (final games in perLibrary) ...games];
  final aspects = await _boxartAspects(gamesApi, kept);
  return [
    for (final (libraryId, game) in kept)
      (
        libraryId: libraryId,
        game: game,
        title: gameHeadlineTitle(game.title, game.fileName),
        boxartAspect: aspects[game.id],
      ),
  ]..sort((a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()));
}

/// Box art shapes by game id, from the artwork manifest of each system the
/// games come from. A server without one leaves the covers portrait.
Future<Map<String, double>> _boxartAspects(
  GamesApi gamesApi,
  List<(String, GameSummary)> games,
) async {
  final systems = {
    for (final (libraryId, game) in games)
      if (game.system.isNotEmpty) (libraryId, game.system),
  };
  final manifests = await Future.wait([
    for (final (libraryId, system) in systems)
      gamesApi
          .getArtworkManifest(libraryId, systemId: system)
          .catchError((Object _) => null),
  ]);
  return {
    for (final manifest in manifests)
      for (final entry in manifest?.entries ?? const [])
        entry.gameId: ?entry.artwork['boxart']?.aspectRatio,
  };
}
