import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../data/models/aggregated_item.dart';
import '../../data/models/aggregated_library.dart';
import '../../data/repositories/user_views_repository.dart';
import '../../data/services/media_server_client_factory.dart';

/// The questions the shuffle can ask, in the order it asks them.
enum ShuffleStep { type, library, genre, time, seen, progress }

typedef ShuffleAnswers = Map<ShuffleStep, String>;

/// Answers that leave a question open, so relaxing them changes nothing.
const shuffleOpenValues = {'all', 'any', 'either'};

/// What to drop, in order, when nothing fits every answer.
const shuffleRelaxOrder = [
  ShuffleStep.seen,
  ShuffleStep.progress,
  ShuffleStep.time,
  ShuffleStep.genre,
  ShuffleStep.library,
];

const _kBatchLimit = 100;
const _kShortMinutes = 90;
const _kNormalMinutes = 140;
const _kViewsTimeout = Duration(seconds: 6);
const _kExcludeItemTypes = ['BoxSet', 'CollectionFolder'];
const _kPickFields =
    'Overview,Genres,RunTimeTicks,ProductionYear,OfficialRating,'
    'CommunityRating,ImageTags,BackdropImageTags,ParentBackdropItemId,'
    'ParentBackdropImageTags,RecursiveItemCount';

List<ShuffleStep> shuffleSteps(
  ShuffleAnswers answers, {
  required bool askLibrary,
}) => [
  ShuffleStep.type,
  if (askLibrary) ShuffleStep.library,
  ShuffleStep.genre,
  if (answers[ShuffleStep.type] == 'movie') ShuffleStep.time,
  answers[ShuffleStep.type] == 'show' ? ShuffleStep.progress : ShuffleStep.seen,
];

/// The question to show after [step] is answered, or null for the pick.
/// While [editing] an answer with every question done, it goes straight back
/// to the pick.
ShuffleStep? shuffleNextStep(
  List<ShuffleStep> steps,
  ShuffleAnswers answers,
  ShuffleStep step, {
  required bool editing,
}) {
  if (editing && steps.every(answers.containsKey)) return null;
  final index = steps.indexOf(step);
  if (index >= 0 && index + 1 < steps.length) return steps[index + 1];
  for (final s in steps) {
    if (!answers.containsKey(s)) return s;
  }
  return null;
}

/// The answers [step] changes: a new type clears everything after it.
ShuffleAnswers shuffleAnswer(
  ShuffleAnswers answers,
  ShuffleStep step,
  String value,
) {
  final next = Map<ShuffleStep, String>.of(answers);
  if (step == ShuffleStep.type && answers[ShuffleStep.type] != value) {
    next.clear();
  }
  next[step] = value;
  return next;
}

/// Fills every unanswered question with its open value.
ShuffleAnswers shuffleSurprise(
  ShuffleAnswers answers, {
  required bool askLibrary,
}) {
  final next = Map<ShuffleStep, String>.of(answers);
  next.putIfAbsent(ShuffleStep.type, () => 'either');
  for (final step in shuffleSteps(next, askLibrary: askLibrary)) {
    next.putIfAbsent(
      step,
      () => switch (step) {
        ShuffleStep.library => 'all',
        ShuffleStep.genre || ShuffleStep.time => 'any',
        _ => 'either',
      },
    );
  }
  return next;
}

List<String> shuffleItemTypes(String? type) => switch (type) {
  'movie' => const ['Movie'],
  'show' => const ['Series'],
  _ => const ['Movie', 'Series'],
};

/// The setting's Movies or Shows choice as a type answer.
String? shuffleTypeFromSetting(String contentType) =>
    switch (_normalizeShuffleContentType(contentType)) {
      'movies' => 'movie',
      'shows' => 'show',
      _ => null,
    };

bool shuffleSeriesStarted(AggregatedItem item) {
  if (item.isPlayed) return false;
  if ((item.playedPercentage ?? 0) > 0) return true;
  final unplayed = item.unplayedItemCount;
  final total = item.recursiveItemCount;
  return unplayed != null && total != null && unplayed < total;
}

bool _hasClientFilter(ShuffleAnswers answers, Set<ShuffleStep> skip) {
  final time = answers[ShuffleStep.time];
  final progress = answers[ShuffleStep.progress];
  return (!skip.contains(ShuffleStep.time) && time != null && time != 'any') ||
      (!skip.contains(ShuffleStep.progress) &&
          (progress == 'new' || progress == 'started'));
}

/// The checks the server can't do: movie length and whether a show was
/// started. A show in [nextUpSeries] counts as started too, since Silo sends
/// no progress for shows.
bool shuffleItemFits(
  AggregatedItem item,
  ShuffleAnswers answers, [
  Set<ShuffleStep> skip = const {},
  Set<String> nextUpSeries = const {},
]) {
  final time = answers[ShuffleStep.time];
  if (!skip.contains(ShuffleStep.time) &&
      time != null &&
      time != 'any' &&
      item.type == 'Movie') {
    final ticks = item.runTimeTicks;
    if (ticks == null || ticks <= 0) return false;
    final minutes = (ticks / 600000000).round();
    final fits = switch (time) {
      'short' => minutes <= _kShortMinutes,
      'normal' => minutes > _kShortMinutes && minutes <= _kNormalMinutes,
      'long' => minutes > _kNormalMinutes,
      _ => true,
    };
    if (!fits) return false;
  }
  final progress = answers[ShuffleStep.progress];
  if (!skip.contains(ShuffleStep.progress) &&
      (progress == 'new' || progress == 'started') &&
      item.type == 'Series') {
    if (item.isPlayed) return false;
    final started =
        shuffleSeriesStarted(item) || nextUpSeries.contains(item.id);
    if (started != (progress == 'started')) return false;
  }
  return true;
}

List<String>? _playedFilters(ShuffleAnswers answers, Set<ShuffleStep> skip) {
  final seen = skip.contains(ShuffleStep.seen)
      ? null
      : answers[ShuffleStep.seen];
  if (seen == 'new') return const ['IsUnplayed'];
  if (seen == 'rewatch') return const ['IsPlayed'];
  // Show progress is checked here instead, because Plex's unwatched filter
  // only counts a show's unwatched episodes and a started show reads as new.
  return null;
}

String _normalizeShuffleContentType(String contentType) {
  final normalized = contentType.trim().toLowerCase();
  return switch (normalized) {
    'movies' || 'movie' => 'movies',
    'shows' || 'show' || 'tvshows' || 'tvshow' || 'series' || 'tv' => 'shows',
    _ => 'both',
  };
}

bool supportsShuffleLibraryForContentType(
  AggregatedLibrary library,
  String contentType,
) {
  final normalizedContentType = _normalizeShuffleContentType(contentType);
  final collectionType = library.collectionType.trim().toLowerCase();
  final normalizedName = library.name.trim().toLowerCase();

  if ({'books', 'playlists', 'livetv', 'boxsets'}.contains(collectionType)) {
    return false;
  }

  if (normalizedName == 'folders' || normalizedName == 'recordings') {
    return false;
  }

  if ({'', 'mixed', 'unknown'}.contains(collectionType)) {
    return true;
  }

  final isMovieLibrary = collectionType == 'movies';
  final isSeriesLibrary = collectionType == 'tvshows';

  return switch (normalizedContentType) {
    'movies' => isMovieLibrary,
    'shows' => isSeriesLibrary,
    _ => isMovieLibrary || isSeriesLibrary,
  };
}

bool _isExcludedShuffleItemType(String? type) {
  final normalized = (type ?? '').trim().toLowerCase();
  return normalized == 'boxset' ||
      normalized == 'collectionfolder' ||
      normalized == 'collection';
}

MediaServerClient get _client => GetIt.instance<MediaServerClient>();

List<AggregatedItem> _parseItems(
  Map<String, dynamic> response,
  String serverId,
) {
  final items = <AggregatedItem>[];
  final seen = <String>{};
  for (final item
      in ((response['Items'] as List?) ?? const []).whereType<Map>()) {
    final id = item['Id']?.toString() ?? '';
    if (id.isEmpty || _isExcludedShuffleItemType(item['Type'] as String?)) {
      continue;
    }
    if (!seen.add(id)) continue;
    items.add(
      AggregatedItem(
        id: id,
        serverId: serverId,
        rawData: item.cast<String, dynamic>(),
      ),
    );
  }
  return items;
}

Future<int?> _countItems(
  MediaServerClient client,
  String? type, {
  String? parentId,
}) async {
  try {
    final response = await client.itemsApi.getItems(
      parentId: parentId,
      includeItemTypes: shuffleItemTypes(type),
      excludeItemTypes: _kExcludeItemTypes,
      recursive: true,
      limit: 1,
      enableTotalRecordCount: true,
      enableUserData: false,
    );
    return response['TotalRecordCount'] as int?;
  } catch (_) {
    return null;
  }
}

/// How many movies and shows the user can reach, null where a count failed.
Future<({int? movies, int? shows})> fetchShuffleTypeCounts() async {
  final client = _client;
  final counts = await Future.wait([
    _countItems(client, 'movie'),
    _countItems(client, 'show'),
  ]);
  return (movies: counts[0], shows: counts[1]);
}

class ShuffleLibrary {
  final AggregatedLibrary library;

  /// Null when the count couldn't be read.
  final int? count;

  const ShuffleLibrary(this.library, this.count);
}

/// The libraries to offer for each type answer (`movie`, `show` and
/// `either`), with how many titles of that type they hold. A movie or show
/// library is only counted for its own type, and a mixed one is only offered
/// for a type it really has.
Future<Map<String, List<ShuffleLibrary>>> fetchShuffleLibraryChoices() async {
  final views = await GetIt.instance<UserViewsRepository>()
      .getUserViews()
      .timeout(_kViewsTimeout, onTimeout: () => const <AggregatedLibrary>[]);
  final candidates =
      views
          .where(
            (library) => supportsShuffleLibraryForContentType(library, 'both'),
          )
          .toList()
        ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
  final factory = GetIt.instance<MediaServerClientFactory>();
  Future<int?> count(AggregatedLibrary library, String type) {
    final collectionType = library.collectionType.trim().toLowerCase();
    final other = type == 'movie' ? 'tvshows' : 'movies';
    if (collectionType == other) return Future.value(0);
    return _countItems(
      factory.getClientIfExists(library.serverId) ?? _client,
      type,
      parentId: library.id,
    );
  }

  final movies = Future.wait([for (final l in candidates) count(l, 'movie')]);
  final shows = Future.wait([for (final l in candidates) count(l, 'show')]);
  final movieCounts = await movies;
  final showCounts = await shows;
  List<ShuffleLibrary> offer(int? Function(int index) countAt) => [
    for (var i = 0; i < candidates.length; i++)
      if (countAt(i) != 0) ShuffleLibrary(candidates[i], countAt(i)),
  ];
  return {
    'movie': offer((i) => movieCounts[i]),
    'show': offer((i) => showCounts[i]),
    'either': offer((i) {
      final m = movieCounts[i];
      final s = showCounts[i];
      return m == null || s == null ? null : m + s;
    }),
  };
}

class ShuffleGenre {
  final String name;

  /// A title from the genre whose backdrop fills the tile.
  final AggregatedItem? art;

  const ShuffleGenre(this.name, this.art);
}

/// Gives each genre a backdrop from [sample], using each title once while
/// there are enough of them.
List<ShuffleGenre> assignShuffleGenreArt(
  List<String> names,
  List<AggregatedItem> sample,
) {
  final withArt = sample.where((i) => i.backdropImageTags.isNotEmpty).toList();
  final used = <String>{};
  final genres = <ShuffleGenre>[];
  for (final name in names) {
    final inGenre = withArt.where((i) => i.genres.contains(name));
    final art =
        inGenre.where((i) => !used.contains(i.id)).firstOrNull ??
        inGenre.firstOrNull;
    if (art != null) used.add(art.id);
    genres.add(ShuffleGenre(name, art));
  }
  return genres;
}

/// Every genre holding [type] in the library, A to Z.
Future<List<String>> fetchShuffleGenres({
  required String? type,
  String? libraryId,
}) async {
  final client = _client;
  final response = await client.itemsApi.getGenres(
    userId: client.userId,
    parentId: libraryId == 'all' ? null : libraryId,
    sortBy: 'SortName',
    sortOrder: 'Ascending',
    recursive: true,
    includeItemTypes: shuffleItemTypes(type),
  );
  return ((response['Items'] as List?) ?? const <dynamic>[])
      .whereType<Map>()
      .map((genre) => genre['Name'] as String? ?? '')
      .where((name) => name.isNotEmpty)
      .toSet()
      .toList()
    ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));
}

/// Random titles to borrow genre backdrops from. Empty when the call fails,
/// since the tiles work without art.
Future<List<AggregatedItem>> fetchShuffleGenreSample({
  required String? type,
  String? libraryId,
}) async {
  final client = _client;
  try {
    final response = await client.itemsApi.getItems(
      parentId: libraryId == 'all' ? null : libraryId,
      includeItemTypes: shuffleItemTypes(type),
      excludeItemTypes: _kExcludeItemTypes,
      sortBy: 'Random',
      recursive: true,
      limit: _kBatchLimit,
      fields: 'Genres,BackdropImageTags',
      enableTotalRecordCount: false,
      enableUserData: false,
    );
    return _parseItems(response, client.baseUrl);
  } catch (_) {
    return const [];
  }
}

class ShufflePicks {
  final List<AggregatedItem> matches;

  /// How many titles match in all, when that's known exactly.
  final int? total;

  /// The answers that were dropped to find anything.
  final List<ShuffleStep> relaxed;

  /// Shows the server lists as started outside their own progress fields.
  final Set<String> startedSeries;

  const ShufflePicks(
    this.matches,
    this.total,
    this.relaxed, [
    this.startedSeries = const {},
  ]);
}

Future<ShufflePicks> _fetchMatches(
  ShuffleAnswers answers,
  Set<ShuffleStep> skip,
) async {
  final client = _client;
  final library = skip.contains(ShuffleStep.library)
      ? null
      : answers[ShuffleStep.library];
  final genre = skip.contains(ShuffleStep.genre)
      ? null
      : answers[ShuffleStep.genre];
  final progress = skip.contains(ShuffleStep.progress)
      ? null
      : answers[ShuffleStep.progress];
  final started = progress == 'started';
  final parentId = library == null || library == 'all' ? null : library;
  final nextUp = progress == 'new' || progress == 'started'
      ? _nextUpSeries(client, parentId)
      : Future.value(const <String>{});
  final response = await client.itemsApi.getItems(
    parentId: parentId,
    includeItemTypes: shuffleItemTypes(answers[ShuffleStep.type]),
    excludeItemTypes: _kExcludeItemTypes,
    collapseBoxSetItems: false,
    genres: genre == null || genre == 'any' ? null : [genre],
    filters: _playedFilters(answers, skip),
    // Started shows are rare in a random batch, so they come most recently
    // watched first and get shuffled below. Plex only reads DatePlayed.
    sortBy: started ? 'DatePlayed,SeriesDatePlayed' : 'Random',
    sortOrder: started ? 'Descending' : null,
    recursive: true,
    limit: _kBatchLimit,
    fields: _kPickFields,
    enableTotalRecordCount: true,
    enableUserData: true,
  );
  final items = _parseItems(response, client.baseUrl);
  final nextUpSeries = await nextUp;
  final matches = items
      .where((item) => shuffleItemFits(item, answers, skip, nextUpSeries))
      .toList();
  if (started) matches.shuffle();
  final total = response['TotalRecordCount'] as int?;
  final exact = !_hasClientFilter(answers, skip)
      ? total
      : (total != null && total <= items.length ? matches.length : null);
  return ShufflePicks(matches, exact, const [], nextUpSeries);
}

/// The shows with an episode in Next Up or part watched. Empty when the
/// server can't say.
Future<Set<String>> _nextUpSeries(
  MediaServerClient client,
  String? parentId,
) async {
  Future<Map<String, dynamic>> safe(Future<Map<String, dynamic>> call) =>
      call.catchError((Object _) => <String, dynamic>{});
  final lists = await Future.wait([
    safe(
      client.itemsApi.getNextUp(
        parentId: parentId,
        limit: _kBatchLimit,
        enableResumable: true,
      ),
    ),
    safe(
      client.itemsApi.getResumeItems(
        parentId: parentId,
        includeItemTypes: const ['Episode'],
        limit: _kBatchLimit,
      ),
    ),
  ]);
  return {
    for (final list in lists)
      for (final episode in (list['Items'] as List? ?? const []))
        if (episode is Map && episode['SeriesId'] != null)
          '${episode['SeriesId']}',
  };
}

/// Random titles fitting [answers]. When none do, answers are dropped in
/// [shuffleRelaxOrder] until something fits, and the result says which.
Future<ShufflePicks> fetchShufflePicks(ShuffleAnswers answers) async {
  final skip = <ShuffleStep>{};
  var picks = await _fetchMatches(answers, skip);
  for (final step in shuffleRelaxOrder) {
    if (picks.matches.isNotEmpty) break;
    final value = answers[step];
    if (value == null || shuffleOpenValues.contains(value)) continue;
    skip.add(step);
    picks = await _fetchMatches(answers, skip);
  }
  return ShufflePicks(picks.matches, picks.total, [
    for (final step in shuffleRelaxOrder)
      if (skip.contains(step)) step,
  ], picks.startedSeries);
}
