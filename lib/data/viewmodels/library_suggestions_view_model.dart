import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

import '../models/aggregated_item.dart';
import '../services/row_data_source.dart';
import '../services/user_data_sync.dart';
import '../utils/blocked_ratings.dart';

/// What a suggestion row holds, which also picks what its See All opens.
enum LibrarySuggestionKind {
  recentlyAdded,
  becauseYouWatched,
  becauseYouEnjoyGenre,
  becauseYouEnjoyPerson,
  topRated,
  unwatched,
  collections,
  genre,
}

@immutable
class LibrarySuggestionRow {
  const LibrarySuggestionRow({
    required this.kind,
    required this.items,
    this.name,
    this.titleId,
  });

  final LibrarySuggestionKind kind;

  /// The genre, person or watched title the row is about.
  final String? name;

  /// The watched title's id, since a remake can share its name.
  final String? titleId;
  final List<AggregatedItem> items;

  String get id => switch (titleId ?? name) {
    null => kind.name,
    final about => '${kind.name}:$about',
  };

  LibrarySuggestionRow _with(List<AggregatedItem> items) =>
      LibrarySuggestionRow(
        kind: kind,
        items: items,
        name: name,
        titleId: titleId,
      );
}

/// Rows to find something in one movie or series library: what's new and well
/// rated, what goes with the titles, genre and people watched there, then its
/// genres a few at a time as they come near. What was started has its rows on
/// Home.
class LibrarySuggestionsViewModel extends ChangeNotifier {
  LibrarySuggestionsViewModel({
    required this.libraryId,
    required this.isSeries,
    required MediaServerClient client,
    required this.loadGenres,
    RowDataSource? dataSource,
  }) : _client = client,
       _rowSource = dataSource ?? RowDataSource(client) {
    userDataSync.addListener(_onUserDataChanged);
  }

  final String libraryId;
  final bool isSeries;
  final MediaServerClient _client;

  /// The genres the library holds, in the order their rows come.
  final Future<List<String>> Function() loadGenres;
  final RowDataSource _rowSource;

  static const _genresPerBatch = 4;
  static const _rowLimit = 20;

  /// Asks for more than a row takes, as blocked titles and those under way are
  /// only left out afterwards.
  static const _queryLimit = 60;

  /// How often a genre or person comes back in what was watched before it
  /// counts as liked.
  static const _likedFrom = 2;

  /// The rows over the genres, in order. Reasons are spread out, so with every
  /// row there two alike don't follow each other.
  static const _order = [
    'recentlyAdded',
    'watched0',
    'topRated',
    'genre',
    'watched1',
    'director',
    'unwatched',
    'actor',
    'watched2',
    'collections',
  ];

  final _head = <String, LibrarySuggestionRow>{};
  final _genreRows = <LibrarySuggestionRow>[];
  List<String>? _genres;
  int _nextGenre = 0;
  bool _loadingMore = false;
  bool _disposed = false;

  bool _loading = true;
  bool get isLoading => _loading;

  bool get hasMore => _genres == null || _nextGenre < _genres!.length;

  List<LibrarySuggestionRow> _rows = const [];
  List<LibrarySuggestionRow> get rows => _rows;

  Future<void> load() async {
    // It may ask an outside service, so the other rows don't wait for it.
    unawaited(_loadPersonal());
    await _loadPicks();
    if (_disposed) return;
    await loadMore();
    if (_disposed) return;
    _loading = false;
    _publish();
  }

  bool _userDataStale = false;

  /// Shows a watched mark right away. The rows keep their titles until
  /// [refreshIfStale], so none moves under the remote.
  void _onUserDataChanged() {
    if (_disposed) return;
    _userDataStale = true;
    if (_patchRows((items) => userDataSync.applyAll(items))) _publish();
  }

  /// Whether [change] gave any row another list.
  bool _patchRows(
    List<AggregatedItem> Function(List<AggregatedItem> items) change,
  ) {
    var changed = false;
    LibrarySuggestionRow patch(LibrarySuggestionRow row) {
      final items = change(row.items);
      if (identical(items, row.items)) return row;
      changed = true;
      return row._with(items);
    }

    _head.updateAll((_, row) => patch(row));
    for (final (index, row) in _genreRows.indexed) {
      _genreRows[index] = patch(row);
    }
    return changed;
  }

  /// Brings the rows up to date with what was watched since they loaded. Does
  /// nothing without a change, so coming back normally costs no request.
  Future<void> refreshIfStale() async {
    if (_disposed || _loading || !_userDataStale) return;
    _userDataStale = false;
    // In no order, so reading it again would shuffle it.
    if (_head['unwatched'] case final row?) {
      _head['unwatched'] = row._with([
        for (final item in row.items)
          if (!item.isPlayed && !isTitleStarted(item)) item,
      ]);
    }
    await Future.wait([_loadTopRated(), _loadPersonal()]);
    if (!_disposed) _publish();
  }

  Future<void> _loadPersonal() async {
    final List<AggregatedItem> history;
    try {
      history = await _rowSource.loadLibraryHistory(
        libraryId,
        _client.baseUrl,
        isSeries: isSeries,
      );
    } catch (_) {
      return;
    }
    if (_disposed || history.isEmpty) return;
    await Future.wait([
      _loadBecauseYouWatched(history.take(3).toList()),
      _loadFavorite(
        'genre',
        LibrarySuggestionKind.becauseYouEnjoyGenre,
        _favorites([
          for (final item in history)
            {for (final genre in item.genres) genre: genre},
        ]),
        (genre) => _bestUnwatched(genres: [genre]),
      ),
      // Plex only finds the titles someone acts in.
      if (_client.serverType != ServerType.plex)
        _loadFavorite(
          'director',
          LibrarySuggestionKind.becauseYouEnjoyPerson,
          _favorites([for (final item in history) _peopleOf(item, 'Director')]),
          (id) => _bestUnwatched(personIds: [id]),
        ),
      // Only the leads, since nobody follows the extras.
      _loadFavorite(
        'actor',
        LibrarySuggestionKind.becauseYouEnjoyPerson,
        _favorites([
          for (final item in history) _peopleOf(item, 'Actor', limit: 5),
        ]),
        (id) => _bestUnwatched(personIds: [id]),
      ),
    ]);
    // Someone who directs and stars has one row.
    if (_head['actor']?.name == _head['director']?.name) _head.remove('actor');
    if (!_disposed && !_loading) _publish();
  }

  /// One row for each of [titles], where a pick shows under the first only.
  Future<void> _loadBecauseYouWatched(List<AggregatedItem> titles) async {
    final found = await Future.wait(
      titles.map((title) async {
        try {
          return await _rowSource.loadLibraryRecommendations(
            libraryId,
            _client.baseUrl,
            isSeries: isSeries,
            base: title,
          );
        } catch (_) {
          return const <AggregatedItem>[];
        }
      }),
    );
    final seen = <String>{};
    for (final (index, title) in titles.indexed) {
      _head['watched$index'] = LibrarySuggestionRow(
        kind: LibrarySuggestionKind.becauseYouWatched,
        name: title.name,
        titleId: title.id,
        items: [
          for (final item in found[index])
            // Moonfin's own picks are kept for a while, so one watched since
            // can still come back as unwatched.
            if (userDataSync.apply(item) case final current
                when (item.isPlayed || !current.isPlayed) &&
                    !isTitleStarted(current) &&
                    seen.add(item.id))
              current,
        ],
      );
    }
  }

  /// A row for the first of [favorites] with anything left to watch.
  Future<void> _loadFavorite(
    String slot,
    LibrarySuggestionKind kind,
    List<MapEntry<String, String>> favorites,
    Future<List<AggregatedItem>> Function(String id) read,
  ) async {
    for (final MapEntry(key: id, value: name) in favorites) {
      await _loadHead(slot, kind, () => read(id), name: name);
      if (_disposed || (_head[slot]?.items.isNotEmpty ?? false)) return;
    }
  }

  static Map<String, String> _peopleOf(
    AggregatedItem item,
    String type, {
    int? limit,
  }) {
    final people = item.people.where((person) => person['Type'] == type);
    return {
      for (final person in limit == null ? people : people.take(limit))
        if ((person['Id'], person['Name']) case (final Object id, final Object name))
          '$id': '$name',
    };
  }

  /// What comes back most across [titles], each giving names by id. The one
  /// watched last goes first in a tie.
  static List<MapEntry<String, String>> _favorites(
    List<Map<String, String>> titles,
  ) {
    final counts = <String, int>{};
    final names = <String, String>{};
    for (final title in titles) {
      for (final MapEntry(key: id, value: name) in title.entries) {
        counts[id] = (counts[id] ?? 0) + 1;
        names[id] = name;
      }
    }
    final order = {for (final (index, id) in counts.keys.indexed) id: index};
    final liked = [
      for (final MapEntry(key: id, value: count) in counts.entries)
        if (count >= _likedFrom) id,
    ]..sort((a, b) {
        final byCount = counts[b]!.compareTo(counts[a]!);
        return byCount != 0 ? byCount : order[a]!.compareTo(order[b]!);
      });
    return [for (final id in liked.take(3)) MapEntry(id, names[id]!)];
  }

  Future<void> _loadPicks() => Future.wait([
    _loadHead(
      'recentlyAdded',
      LibrarySuggestionKind.recentlyAdded,
      () async => (await _query(
        sortBy: 'DateCreated',
        sortOrder: 'Descending',
      )).take(_rowLimit).toList(),
    ),
    _loadTopRated(),
    _loadHead(
      'unwatched',
      LibrarySuggestionKind.unwatched,
      () => _unwatched(sortBy: 'Random'),
    ),
    _loadHead(
      'collections',
      LibrarySuggestionKind.collections,
      () async =>
          (await _rowSource.loadLibraryCollections(libraryId, _client.baseUrl))
              .items,
    ),
  ]);

  Future<void> _loadTopRated() => _loadHead(
    'topRated',
    LibrarySuggestionKind.topRated,
    () async => [
      for (final item in await _bestUnwatched())
        if (item.communityRating != null) item,
    ],
  );

  /// A row that fails is left out, and the rest still show.
  Future<void> _loadHead(
    String slot,
    LibrarySuggestionKind kind,
    Future<List<AggregatedItem>> Function() read, {
    String? name,
  }) async {
    try {
      _head[slot] = LibrarySuggestionRow(
        kind: kind,
        name: name,
        items: await read(),
      );
    } catch (_) {}
  }

  /// Adds the next few genres under the rows already there.
  Future<void> loadMore() async {
    if (_loadingMore || !hasMore) return;
    _loadingMore = true;
    try {
      final genres = _genres ??= await loadGenres();
      // Genres with nothing to show don't end the page, as nothing would ask
      // for the next ones.
      var added = false;
      while (!added && hasMore) {
        final batch = genres.skip(_nextGenre).take(_genresPerBatch).toList();
        _nextGenre += batch.length;
        final loaded = await Future.wait(batch.map(_loadGenre));
        if (_disposed) return;
        _genreRows.addAll(loaded.nonNulls);
        added = loaded.nonNulls.isNotEmpty;
      }
    } catch (_) {
      _genres ??= const [];
    } finally {
      _loadingMore = false;
    }
    if (!_disposed) _publish();
  }

  Future<LibrarySuggestionRow?> _loadGenre(String genre) async {
    try {
      final items = (await _query(
        sortBy: 'Random',
        genres: [genre],
      )).take(_rowLimit).toList();
      if (items.isEmpty) return null;
      return LibrarySuggestionRow(
        kind: LibrarySuggestionKind.genre,
        name: genre,
        items: items,
      );
    } catch (_) {
      return null;
    }
  }

  void _publish() {
    _rows = [
      for (final slot in _order)
        if (_head[slot] case final row? when row.items.isNotEmpty) row,
      ..._genreRows,
    ];
    notifyListeners();
  }

  Future<List<AggregatedItem>> _bestUnwatched({
    List<String>? genres,
    List<String>? personIds,
  }) => _unwatched(
    sortBy: 'CommunityRating',
    sortOrder: 'Descending',
    genres: genres,
    personIds: personIds,
  );

  /// Something to start, so a title under way is left out too.
  Future<List<AggregatedItem>> _unwatched({
    required String sortBy,
    String sortOrder = 'Ascending',
    List<String>? genres,
    List<String>? personIds,
  }) async {
    final items = await _query(
      sortBy: sortBy,
      sortOrder: sortOrder,
      filters: const ['IsUnplayed'],
      genres: genres,
      personIds: personIds,
    );
    return [
      for (final item in items)
        if (!isTitleStarted(item)) item,
    ].take(_rowLimit).toList();
  }

  Future<List<AggregatedItem>> _query({
    required String sortBy,
    String sortOrder = 'Ascending',
    List<String>? filters,
    List<String>? genres,
    List<String>? personIds,
  }) async {
    final response = await _client.itemsApi.getItems(
      parentId: libraryId,
      includeItemTypes: [isSeries ? 'Series' : 'Movie'],
      recursive: true,
      sortBy: sortBy,
      sortOrder: sortOrder,
      filters: filters,
      genres: genres,
      personIds: personIds,
      limit: _queryLimit,
      enableTotalRecordCount: false,
      fields:
          'Type,UserData,Overview,Genres,CommunityRating,CriticRating,'
          'OfficialRating,RunTimeTicks,ProductionYear,Status,OriginalTitle,'
          'RecursiveItemCount',
    );
    return withoutBlockedItems([
      for (final raw in (response['Items'] as List? ?? const []))
        if (raw is Map && (raw['Id']?.toString() ?? '').isNotEmpty)
          AggregatedItem(
            id: raw['Id'].toString(),
            serverId: _client.baseUrl,
            rawData: raw.cast<String, dynamic>(),
          ),
    ]);
  }

  @override
  void dispose() {
    _disposed = true;
    userDataSync.removeListener(_onUserDataChanged);
    super.dispose();
  }
}
