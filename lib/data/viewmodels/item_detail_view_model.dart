import 'dart:async';
import 'dart:math';

import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';
import 'package:dio/dio.dart';
import 'package:server_silo/server_silo.dart';

import '../../auth/repositories/server_repository.dart';
import '../../auth/services/silo_token_storage.dart';
import '../../l10n/app_localizations.dart';
import '../../l10n/current_app_localizations.dart';
import '../../preference/detail_section_layout.dart';
import '../../preference/preference_constants.dart';
import '../../preference/user_preferences.dart';
import '../models/aggregated_item.dart';
import '../models/lyrics.dart';
import '../models/tmdb_item_ref.dart';
import '../offline/connectivity_aware_media_server_client.dart';
import '../services/blocked_content_gate.dart';
import '../services/media_server_client_factory.dart';
import '../services/row_data_source.dart';
import '../services/series_track_sync.dart';
import '../repositories/item_mutation_repository.dart';
import '../repositories/mdblist_repository.dart';
import '../repositories/tmdb_repository.dart';
import '../repositories/seerr_repository.dart';
import '../utils/blocked_ratings.dart';
import '../utils/episode_cast_utils.dart';
import '../utils/playlist_utils.dart';
import '../../preference/seerr_preferences.dart';
import '../../util/episode_playability.dart';
import '../../util/seerr_credits.dart';
import '../../util/trace.dart';
import '../services/item_membership_service.dart';
import '../services/plugin_sync_service.dart';
import '../services/user_data_sync.dart';
import '../services/seerr/seerr_api_models.dart';
import 'seerr_media_detail_view_model.dart';
import 'book_browse_view_model.dart';
import '../utils/split_audiobooks.dart';
import '../models/upcoming_episode_info.dart';
import '../services/upcoming_episode_service.dart';

enum CollectionSortOption {
  server,
  alphabetical,
  releaseAscending,
  releaseDescending,
  custom,
}

/// Lightweight metadata entry used to build and re-sort the flat playlist index
/// without holding full [AggregatedItem] objects in memory.
class _PlaylistItemIndexEntry {
  final String id;
  final String name;
  final DateTime? premiereDate;
  final int? productionYear;

  /// The show an episode is in the playlist for.
  final String? seriesId;

  /// Whether the collection holds the title itself, so an episode that isn't
  /// only there for its show.
  final bool isMember;

  const _PlaylistItemIndexEntry({
    required this.id,
    required this.name,
    this.premiereDate,
    this.productionYear,
    this.seriesId,
    this.isMember = true,
  });

  static int compareReleaseAscending(
    _PlaylistItemIndexEntry a,
    _PlaylistItemIndexEntry b,
  ) {
    final aDate =
        a.premiereDate ??
        (a.productionYear != null ? DateTime(a.productionYear!) : null);
    final bDate =
        b.premiereDate ??
        (b.productionYear != null ? DateTime(b.productionYear!) : null);
    if (aDate == null && bDate == null) {
      return a.name.toLowerCase().compareTo(b.name.toLowerCase());
    }
    if (aDate == null) return 1;
    if (bDate == null) return -1;
    final byDate = aDate.compareTo(bDate);
    if (byDate != 0) return byDate;
    return a.name.toLowerCase().compareTo(b.name.toLowerCase());
  }
}

enum ItemDetailState { loading, ready, blocked, error }

/// Why a delete request failed.
///
/// [detail] is a short status line safe to show the user. The raw response
/// body never travels here because it can leak server paths.
class DeleteItemFailure {
  final int? statusCode;
  final String? detail;

  const DeleteItemFailure({this.statusCode, this.detail});
}

class ParentCollection {
  final String id;
  final String name;

  /// The collection itself as an item, for a grid cell that opens it.
  final AggregatedItem boxSetItem;

  /// The collection's library members, in release order.
  final List<AggregatedItem> items;

  /// Titles TMDB files under this collection that the library lacks, from
  /// Seerr. Kept apart from [items] because the library lists feed user-data
  /// sync and the classic collection rows, and neither can take a Seerr id.
  final List<AggregatedItem> missingItems;

  ParentCollection({
    required this.id,
    required this.name,
    required this.boxSetItem,
    required this.items,
    this.missingItems = const [],
  });

  /// Library members with the missing titles slotted in by release date.
  List<AggregatedItem> get itemsWithMissing =>
      mergeMissingByReleaseOrder(items, missingItems);

  ParentCollection withMissingItems(List<AggregatedItem> missing) =>
      ParentCollection(
        id: id,
        name: name,
        boxSetItem: boxSetItem,
        items: items,
        missingItems: missing,
      );

  ParentCollection withItems(List<AggregatedItem> updated) =>
      ParentCollection(
        id: id,
        name: name,
        boxSetItem: boxSetItem,
        items: updated,
        missingItems: missingItems,
      );
}

/// Where the detail page's similar-titles list came from, so a section can be
/// named for the source that produced it.
enum SimilarSource { jellyfin, moonfin, tmdb }

// How many cards the More Like This row draws, so every source is asked for
// the same count.
const int _similarLimit = 20;

/// Slots [missing] into [library] by release date without reordering the
/// library entries, so a collection keeps whatever order the server gave it
/// and each absent title lands where it belongs in the run.
List<AggregatedItem> mergeMissingByReleaseOrder(
  List<AggregatedItem> library,
  List<AggregatedItem> missing,
) {
  if (missing.isEmpty) return library;
  DateTime? released(AggregatedItem item) {
    final date = item.premiereDate;
    if (date != null) return date;
    final year = item.productionYear;
    return year == null ? null : DateTime(year);
  }

  final merged = List<AggregatedItem>.of(library);
  for (final item in missing) {
    final key = released(item);
    var at = merged.length;
    if (key != null) {
      final later = merged.indexWhere((existing) {
        final date = released(existing);
        return date != null && key.isBefore(date);
      });
      if (later >= 0) at = later;
    }
    merged.insert(at, item);
  }
  return merged;
}

/// Whether a TMDB collection describes a box set with [overlap] of its parts
/// among [movieCount] movies. At least half the movies have to be parts, so a
/// big hand-made list that holds two films of a franchise doesn't adopt it.
@visibleForTesting
bool seerrCollectionFits({required int overlap, required int movieCount}) =>
    overlap > 0 &&
    (movieCount < 2 || overlap >= 2) &&
    overlap * 2 >= movieCount;

/// The parts of a TMDB collection the library lacks, as Seerr-backed items.
/// Ids are bare TMDB numbers carrying a `SeerrMediaType`, the shape every
/// other Seerr item in the app has, so the Seerr detail route resolves them.
/// Adult titles are dropped under the same rule the discover rows apply.
@visibleForTesting
List<AggregatedItem> seerrMissingCollectionItems({
  required Iterable<SeerrDiscoverItem> parts,
  required Set<String> libraryTmdbIds,
  required bool blockNsfw,
}) {
  final missing = <AggregatedItem>[];
  for (final part in parts) {
    final tmdbId = part.id.toString();
    if (libraryTmdbIds.contains(tmdbId)) continue;
    if (blockNsfw && part.isNsfw) continue;
    final releaseDate = part.releaseDate;
    missing.add(
      AggregatedItem(
        id: tmdbId,
        serverId: 'seerr',
        rawData: {
          'Id': tmdbId,
          'Name': part.title ?? part.name ?? '',
          'Type': 'Movie',
          'Overview': part.overview,
          'PosterPath': part.posterPath,
          'BackdropPath': part.backdropPath,
          'PremiereDate': releaseDate,
          'ProductionYear': releaseDate != null && releaseDate.length >= 4
              ? int.tryParse(releaseDate.substring(0, 4))
              : null,
          'SeerrMediaType': 'movie',
          'SeerrStatus': part.mediaInfo?.status,
          'ProviderIds': {'Tmdb': tmdbId},
        },
      ),
    );
  }
  return missing;
}

/// A collection that's only in Seerr as a box set item, so a details page
/// draws it the way it draws one from the library.
@visibleForTesting
AggregatedItem seerrCollectionItem(String itemId, SeerrCollection collection) =>
    AggregatedItem(
      id: itemId,
      serverId: 'seerr',
      rawData: {
        'Id': itemId,
        'Name': collection.name ?? '',
        'Type': 'BoxSet',
        'Overview': collection.overview,
        'PosterPath': collection.posterPath,
        'BackdropPath': collection.backdropPath,
        'ProviderIds': {'Tmdb': '${collection.id}'},
        'SeerrMediaType': 'collection',
        'UserData': const {'Played': false, 'IsFavorite': false},
        'MediaSources': const [],
        'MediaStreams': const [],
        'CanDelete': false,
      },
    );

/// A Seerr title's directors and writers in the shape a library item's people
/// take, each person once per role.
@visibleForTesting
List<Map<String, dynamic>> seerrCrewPeople(Iterable<SeerrCrewMember> crew) {
  final seen = <String>{};
  return [
    for (final c in crew)
      if (switch (c) {
            SeerrCrewMember(job: 'Director') => 'Director',
            SeerrCrewMember(department: 'Writing') => 'Writer',
            _ => null,
          }
          case final type?
          when seen.add('$type:${c.id}'))
        {
          'Id': '${c.id}',
          'Name': c.name,
          'Role': c.job,
          'Type': type,
          'ProfilePath': c.profilePath,
        },
  ];
}

/// Which engine fills a detail page's "More like this" row.
///
/// The setting's default, Moonfin Recommends, matches genres across the
/// library on the device. On Silo the server's own engine
/// (`/recommendations/similar`, embeddings blended with co-watching) is what
/// Silo's apps show and what the profile's access already shapes, so Moonfin
/// Recommends means Silo's engine there. TMDb Similarity stays TMDb, and kids
/// mode keeps the local algorithm and its parental-rating cap.
@visibleForTesting
RecommendationSystemSource similarItemsSource({
  required RecommendationSystemSource setting,
  required bool kidsMode,
  required ServerType serverType,
}) {
  if (kidsMode) return RecommendationSystemSource.local;
  if (serverType == ServerType.silo &&
      setting == RecommendationSystemSource.local) {
    return RecommendationSystemSource.server;
  }
  return setting;
}

/// Two lists of picks as one, [primary] first, with nothing in it twice and
/// no more than [limit] of them.
@visibleForTesting
List<AggregatedItem> mergeRecommendations(
  List<AggregatedItem> primary,
  List<AggregatedItem> secondary,
  int limit,
) {
  final seen = <String>{};
  return [
    for (final item in [...primary, ...secondary])
      if (seen.add(item.id)) item,
  ].take(limit).toList();
}

/// An author's page holds audiobooks where an artist's holds albums.
bool areAudiobooks(List<AggregatedItem> albums) =>
    albums.isNotEmpty && albums.every((a) => a.type == 'AudioBook');

/// "Audiobooks" for an author, "Albums" for an artist.
String artistAlbumsTitle(AppLocalizations l10n, List<AggregatedItem> albums) =>
    areAudiobooks(albums) ? l10n.audiobooks : l10n.albums;

/// "3 books" for an author, "3 albums" for an artist.
String artistAlbumsCount(AppLocalizations l10n, List<AggregatedItem> albums) =>
    areAudiobooks(albums)
    ? l10n.bookSeriesItemCount(albums.length)
    : l10n.spotlightAlbumsCount(albums.length);

class ItemDetailViewModel extends ChangeNotifier {
  static const _episodeOverviewFields = 'Overview,RunTimeTicks,UserData';

  final MediaServerClient _client;
  final ItemMutationRepository _mutations;
  final MdbListRepository _mdbListRepository;
  final TmdbRepository _tmdbRepository;

  final String itemId;

  /// The version the viewer picked in the version selector, or the one in
  /// progress that the page picked for them.
  String? pickedMediaSourceId;

  /// The version whose progress [item] shows, when it isn't the opened item's
  /// own. Only Jellyfin 12 and up has one.
  AggregatedItem? _progressVersion;

  /// The season the viewer was browsing when they opened this item. Only set
  /// when it differs from the item's own season, which happens for a special
  /// that DisplaySpecialsWithinSeasons lists inside a regular season.
  final String? contextSeasonId;

  /// The copy of this item the card that opened the page already held. It
  /// lets the page go up at once while the full item loads behind it.
  AggregatedItem? _cardItem;

  String? _resolvedEpisodesSeasonId;

  /// The season [episodes] was actually loaded from, so callers queue playback
  /// and build links against the list that is on screen.
  String? get effectiveSeasonId {
    final item = _item;
    if (item == null) return _resolvedEpisodesSeasonId ?? contextSeasonId;
    if (item.type == 'Season') return itemId;
    return _resolvedEpisodesSeasonId ?? contextSeasonId ?? item.seasonId;
  }

  ItemDetailState _state = ItemDetailState.loading;
  ItemDetailState get state => _state;

  /// Whether [item] is still the card's copy rather than the full item, so
  /// nothing should act on it yet.
  bool _isCardCopy = false;
  bool get isCardCopy => _isCardCopy;

  AggregatedItem? _item;
  AggregatedItem? get item => _item;

  List<AggregatedItem> _seriesBooks = const [];
  List<AggregatedItem> get seriesBooks => _seriesBooks;

  /// The book a series page shows and acts on: the one being read, else the
  /// first unread one, else the first.
  AggregatedItem? get seriesFeaturedBook {
    if (_item?.type != 'BookSeries') return null;
    return _seriesBooks
            .where((book) => (book.playedPercentage ?? 0) > 0 && !book.isPlayed)
            .firstOrNull ??
        _seriesBooks.where((book) => !book.isPlayed).firstOrNull ??
        _seriesBooks.firstOrNull;
  }

  /// A book series is put together from the library's books, so the server
  /// has nothing under its id.
  bool get _isBookSeries => itemId.startsWith('bookSeries:');

  /// What favorite, played and rating changes go to. A series page shows its
  /// featured book, and a Seerr person found in the library is saved under
  /// the library's id.
  String get _mutationId => seriesFeaturedBook?.id ?? _localPersonId ?? itemId;

  /// The library [book] is filed in, so its series page knows where to look.
  /// The route carries it when the book was opened from its library,
  /// otherwise the book's ancestors do.
  Future<String?> libraryIdOf(AggregatedItem book) async {
    if (_libraryId != null) return _libraryId;
    try {
      final ancestors = await _client.itemsApi.getAncestors(book.id);
      final library = ancestors
          .where((ancestor) => ancestor['Type'] == 'CollectionFolder')
          .firstOrNull;
      return library?['Id']?.toString() ?? book.parentId;
    } catch (_) {
      return book.parentId;
    }
  }

  String? _localPersonId;
  String? get localPersonId => _localPersonId;

  SeerrPersonCredits? _seerrCredits;

  /// What Seerr lists a person acting in and working on, null until it has
  /// answered or when Seerr isn't there to ask.
  SeerrPersonCredits? get seerrCredits => _seerrCredits;

  SeerrCollection? _seerrCollection;

  /// The collection a Seerr-only collection page stands for.
  SeerrCollection? get seerrCollection => _seerrCollection;

  SeerrUser? _seerrUser;

  /// Who is signed in to Seerr, which decides whether a Seerr-only
  /// collection offers its request.
  SeerrUser? get seerrUser => _seerrUser;

  int? _selectedAudioIndex;
  int? get selectedAudioIndex => _selectedAudioIndex;
  set selectedAudioIndex(int? value) {
    if (_selectedAudioIndex != value) {
      _selectedAudioIndex = value;
      GetIt.instance<UserPreferences>().setItemAudioStreamIndex(itemId, value);
      notifyListeners();
    }
  }

  int? _selectedSubtitleIndex;
  int? get selectedSubtitleIndex => _selectedSubtitleIndex;
  set selectedSubtitleIndex(int? value) {
    if (_selectedSubtitleIndex != value) {
      _selectedSubtitleIndex = value;
      GetIt.instance<UserPreferences>().setItemSubtitleStreamIndex(itemId, value);
      notifyListeners();
    }
  }

  List<AggregatedItem> _similar = const [];
  List<AggregatedItem> get similar => _similar;
  List<TmdbReview> _reviews = const [];
  List<TmdbReview> get reviews => _reviews;
  bool _similarInitialLoadComplete = false;
  bool get similarInitialLoadComplete => _similarInitialLoadComplete;

  SimilarSource _similarSource = SimilarSource.jellyfin;

  /// Where [similar] came from, for a label that matches the list.
  SimilarSource get similarSource => _similarSource;

  List<AggregatedItem> _filmography = const [];
  List<AggregatedItem> get filmography => _filmography;

  TmdbPersonAccounts? _personAccounts;
  TmdbPersonAccounts? get personAccounts => _personAccounts;

  List<AggregatedItem> _seasons = const [];
  List<AggregatedItem> get seasons => _seasons;

  bool _seasonsLoaded = false;

  /// Whether the seasons fetch has finished, however it went. An empty
  /// [seasons] says nothing on its own until this is true, so callers can tell
  /// a load still in flight from a series that really has none.
  bool get seasonsLoaded => _seasonsLoaded;

  List<AggregatedItem> _episodes = const [];
  List<AggregatedItem> get episodes => _episodes;

  bool _episodesLoaded = false;

  /// The [seasonsLoaded] contract, for [episodes].
  bool get episodesLoaded => _episodesLoaded;

  List<AggregatedItem> _seriesEpisodes = const [];
  bool _seriesEpisodesRequested = false;
  bool _seriesEpisodesLoaded = false;

  /// Whether [seriesEpisodes] has arrived. Unlike [seasonsLoaded] this only
  /// turns true on a fetch that worked, because a failed one is tried again.
  bool get seriesEpisodesLoaded => _seriesEpisodesLoaded;

  /// Whether the last [loadAllSeriesEpisodes] failed. It doesn't notify, so
  /// a caller that wants to show the failure awaits the load and reads this.
  bool get seriesEpisodesFailed => _seriesEpisodesFailed;
  bool _seriesEpisodesFailed = false;

  /// All episodes of a Series across every season, in the server's
  /// season/episode order. Empty until [loadAllSeriesEpisodes] completes.
  List<AggregatedItem> get seriesEpisodes => _seriesEpisodes;

  /// From here up, a season number stands in for one the server didn't give,
  /// so that season sorts last.
  static const unnumberedSeason = 1 << 30;

  /// Season numbers by season id, for episodes that come without their own.
  Map<String, int> get seasonNumbers => _seasonNumbers;
  final _seasonNumbers = <String, int>{};

  /// Season [id]'s number, or a stand-in it keeps, so a page stays on that
  /// season whether the seasons or the episodes arrive first.
  int _numberFor(String id) => _seasonNumbers.putIfAbsent(
    id,
    () => unnumberedSeason + 1 + _seasonNumbers.length,
  );

  /// Compares two items by [AggregatedItem.indexNumber], and finally
  /// [AggregatedItem.name] as a tie-breaker.
  static int compareByNumber(AggregatedItem a, AggregatedItem b) {
    final ea = a.indexNumber ?? 0;
    final eb = b.indexNumber ?? 0;
    if (ea != eb) return ea.compareTo(eb);
    return a.name.toLowerCase().compareTo(b.name.toLowerCase());
  }

  AggregatedItem? _nextUp;
  AggregatedItem? get nextUp => _nextUp;

  /// Counts Next Up requests, so an older answer that arrives late can't
  /// replace the one a refresh asked for after it.
  int _nextUpRequest = 0;

  Map<String, double> _ratings = const {};
  Map<String, double> get ratings => _ratings;

  List<AggregatedItem> _albums = const [];
  List<AggregatedItem> get albums => _albums;

  List<AggregatedItem> _tracks = const [];
  List<AggregatedItem> get tracks => _tracks;

  List<AggregatedItem> _collectionItems = const [];
  List<AggregatedItem> get collectionItems => _withoutLeaving(_collectionItems);

  /// Titles that are off the page while the server still has to answer for
  /// their removal. The lists only let go of them once it did, so there is
  /// nothing to put back when it refuses.
  final _leaving = <String>{};

  /// Whether one of them could still come back.
  bool get removingFromCollection => _leaving.isNotEmpty;

  List<AggregatedItem> _withoutLeaving(List<AggregatedItem> items) =>
      _leaving.isEmpty
      ? items
      : [
          for (final item in items)
            if (!_leaving.contains(item.id)) item,
        ];

  List<AggregatedItem> _missingCollectionItems = const [];
  List<AggregatedItem> get missingCollectionItems => _missingCollectionItems;

  /// The latest pass over the missing titles, while it runs.
  Object? _missingItemsLoad;

  // --- Collection grid pagination state ---
  static const _collectionPageSize = 50;

  /// Items fetched so far for the grid (startIndex).
  int _collectionFetchedCount = 0;
  int _collectionTotalCount = 0;
  bool _collectionHasMore = false;
  bool _collectionLoadingMore = false;
  bool _collectionPageStalled = false;
  int _collectionLoad = 0;

  /// The removals this page sent, and how many still run. The collection
  /// can't be read a page at a time next to one, as nobody knows whether the
  /// server counted with the title or without.
  int _removalsSent = 0;
  int _removalsRunning = 0;

  /// Every title that left the collection, in turn. A read of the playlist's
  /// index that began before one left takes it out again at the end.
  final _removed = <String>[];

  /// The page being read, done once it landed or failed.
  Future<void>? _collectionPage;

  /// How far [ItemMembershipService.collectionChanges] was when the
  /// collection was last read.
  int _collectionChangesSeen = 0;

  /// Whether part of the collection still has to load, also after a page
  /// failed, unlike [collectionPagesPending].
  bool get collectionHasMore => _collectionHasMore;
  bool get collectionLoadingMore => _collectionLoadingMore;
  int get collectionFetchedCount => _collectionFetchedCount;

  /// Whether the first page of the collection landed or failed. A slow server
  /// can take longer than [actionsSettled] waits.
  bool _collectionLoaded = false;
  bool get collectionLoaded => _collectionLoaded;

  // --- Playlist index ---

  /// How much of a collection the index scan will walk. Past this the playlist
  /// tab covers the head rather than the whole thing.
  static const _indexScanLimit = 2000;

  /// How many series are asked for their episodes at once during the scan.
  static const _indexScanBatchSize = 8;

  /// Member types that play on their own. A series is swapped for its episodes.
  static const _playableTypes = {'Movie', 'Audio', 'Video', 'MusicVideo', 'Episode'};

  /// True while the index is being built. The playlist area shows a spinner.
  bool _playlistIndexBuilding = false;
  bool get playlistIndexBuilding => _playlistIndexBuilding;

  /// Whether titles were added while the index was being built, which it may
  /// have read past.
  bool _playlistIndexOutdated = false;
  bool _playlistFallbackTriggered = false;
  bool _playlistSortRefreshing = false;
  bool get playlistSortRefreshing => _playlistSortRefreshing;

  /// The id and sort keys of every playable item in the order the server lists
  /// them, kept so the order can change without fetching anything again. Null
  /// until the collection is scanned.
  List<_PlaylistItemIndexEntry>? _playlistIndexEntries;

  /// Ids in the order the playlist currently shows, which pages are read from.
  List<String>? _flattenedIds;
  List<String>? get flattenedIds => _flattenedIds;

  /// Ids in the order the user arranged them, either dragged here or saved on
  /// the server. Kept apart from [_flattenedIds] so switching to another sort
  /// and back doesn't lose it.
  List<String>? _customOrderIds;

  // --- Playlist page loading ---
  static const _playlistPageSize = 50;
  int _playlistFetchedCount = 0;
  bool _playlistHasMore = false;
  bool _playlistLoadingMore = false;

  bool get playlistLoadingMore => _playlistLoadingMore;

  // Cached BoxSet cast/crew, rebuilt only when _collectionItems changes.
  List<AggregatedItem>? _boxSetPeopleSource;
  List<Map<String, dynamic>> _boxSetDirectors = const [];
  List<Map<String, dynamic>> _boxSetWriters = const [];
  List<Map<String, dynamic>> _boxSetActors = const [];

  void _ensureBoxSetPeople() {
    if (identical(_boxSetPeopleSource, _collectionItems)) return;
    _boxSetPeopleSource = _collectionItems;

    final directors = <Map<String, dynamic>>[];
    final writers = <Map<String, dynamic>>[];
    final actors = <Map<String, dynamic>>[];
    final dirNames = <String>{};
    final writNames = <String>{};
    final actorNames = <String>{};

    for (final child in _collectionItems) {
      final people = child.rawData['People'] as List?;
      if (people == null) continue;
      for (final person in people.cast<Map<String, dynamic>>()) {
        final name = person['Name'] as String?;
        if (name == null) continue;
        switch (person['Type']) {
          case 'Director':
            if (dirNames.add(name)) directors.add(person);
          case 'Writer':
            if (writNames.add(name)) writers.add(person);
          case 'Actor' || 'GuestStar':
            if (actorNames.add(name)) actors.add(person);
        }
      }
    }

    _boxSetDirectors = directors;
    _boxSetWriters = writers;
    _boxSetActors = actors;
  }

  List<AggregatedItem> _playlistItems = const [];
  List<AggregatedItem> get playlistItems => _withoutLeaving(_playlistItems);

  /// What the collection's Playlist tab shows. Until the playlist has items,
  /// that's the collection's own playable members.
  List<AggregatedItem> get collectionPlaylistItems => _playlistItems.isNotEmpty
      ? playlistItems
      : collectionItems.where((i) => _playableTypes.contains(i.type)).toList();

  CollectionSortOption _collectionSort = CollectionSortOption.server;
  CollectionSortOption get collectionSort => _collectionSort;

  List<ParentCollection> _parentCollections = const [];

  bool _parentCollectionsRequested = false;

  /// A reload invalidates both the membership scan and its Seerr follow-up.
  int _parentCollectionsLoad = 0;
  List<ParentCollection> get parentCollections => _parentCollections;

  List<AggregatedItem> _features = const [];
  List<AggregatedItem> get features => _features;

  /// What the extras rows show. On a show's page that's the show's own, then
  /// those of the season picked there, since a season folder can hold extras
  /// of its own.
  List<AggregatedItem> get extras => _pickedSeasonExtras.isEmpty
      ? _features
      : [..._features, ..._pickedSeasonExtras];

  int? _pickedSeason;
  List<AggregatedItem> _pickedSeasonExtras = const [];

  /// The extras of the season [pickSeason] last picked, without the show's.
  List<AggregatedItem> get pickedSeasonExtras => _pickedSeasonExtras;
  final _seasonExtras = <String, List<AggregatedItem>>{};

  LyricsData _lyrics = LyricsData.empty;
  LyricsData get lyrics => _lyrics;

  Object? _error;
  Object? get error => _error;

  ImageApi get imageApi => _client.imageApi;
  String get baseUrl => _client.baseUrl;
  bool get supportsNumericUserRatings =>
      _client.userLibraryApi.supportsNumericUserRatings;

  bool get supportsPersonalRating =>
      _client.features.supportsPersonalRatingFor(_item?.type);

  bool get supportsFractionalRatings =>
      _client.features.supportsFractionalRatings;

  /// Whether this person's heart can save: the server keeps favorites for
  /// people, and the person is on it rather than only in Seerr.
  bool get supportsPersonFavorites =>
      _client.features.supportsPersonFavorites &&
      TmdbItemRef.tryParse(item?.id ?? itemId) == null;

  /// Whether this person's Seerr page is somewhere else to go: they have a
  /// TMDB id, Seerr is set up, and this page didn't open from Seerr.
  bool get canOpenSeerrPersonPage =>
      (item?.tmdbId?.isNotEmpty ?? false) &&
      TmdbItemRef.tryParse(itemId) == null &&
      GetIt.instance<PluginSyncService>().seerrAvailable;

  /// Plex keeps no YouTube links, so a trailer it doesn't have is searched
  /// for on YouTube instead.
  bool get searchesYouTubeForTrailer =>
      !_client.features.supportsRemoteTrailers;

  /// Whether this collection's cards offer "Remove from collection". A
  /// server can limit editing to some collections (Silo: the profile's own
  /// manual ones), and a smart collection fills itself from its filters.
  /// Otherwise any collection page offers it.
  bool get canRemoveFromCollection {
    final collection = _item;
    if (collection == null || collection.type != 'BoxSet') return false;
    if (collection.rawData['IsSmart'] == true) return false;
    final api = _client.itemsApi;
    return api is! EditableCollectionsApi ||
        (api as EditableCollectionsApi).canEditCollection(collection.rawData);
  }

  bool _isRatingMutationInProgress = false;
  bool get isRatingMutationInProgress => _isRatingMutationInProgress;

  bool get canManagePlaylistTracks =>
      _item?.type == 'Playlist' &&
      _tracks.isNotEmpty &&
      _tracks.every(hasPlaylistEntryId);

  final String? _serverId;
  final String? _libraryId;
  bool _isDisposed = false;

  /// What the server probed in place of the item's placeholder source, kept so
  /// a reload of the item doesn't put the placeholder back.
  List<Map<String, dynamic>>? _probedMediaSources;

  /// The Seerr side of this title, when there is one. Null until the lookup
  /// lands, and null forever when Seerr is off or doesn't know the title.
  SeerrMediaDetailViewModel? _seerr;
  SeerrMediaDetailViewModel? get seerr => _seerr;

  /// Silo's issue reporting for this profile; null until it loads, and on
  /// other servers. On Silo it takes the place of Seerr's Report issue.
  SiloIssueStatus? _siloIssues;

  /// The issue target kind of this item on a Silo server that takes reports
  /// (`movie`, `series`, `season` or `episode`), else null.
  String? get siloIssueKind {
    if (_siloIssues?.canReport != true || _isSeerrOnly) return null;
    return switch (_item?.type) {
      'Movie' => 'movie',
      'Series' => 'series',
      'Season' => 'season',
      'Episode' => 'episode',
      _ => null,
    };
  }

  /// The categories this server's reports take, in its order.
  List<String> get siloIssueCategories => _siloIssues?.categories ?? const [];

  /// Whether a new report in [category] also goes to the admins' issue
  /// tracker.
  bool siloIssueGoesToTracker(String category) =>
      _siloIssues?.sharesWithTracker(category) ?? false;

  Future<void> _loadSiloIssueStatus() async {
    final silo = siloClientOf(_client);
    if (silo == null || _siloIssues != null || _isSeerrOnly) return;
    const reportable = {'Movie', 'Series', 'Season', 'Episode'};
    if (!reportable.contains(_item?.type)) return;
    try {
      final status = await silo.issuesApi.status();
      if (_isDisposed) return;
      _siloIssues = status;
      notifyListeners();
    } catch (_) {
      // No button is the right answer when the status can't be read.
    }
  }

  /// Reports an issue with this item to Silo. [submissionId] keeps a retry of
  /// the same report from making a second one. Throws
  /// [SiloIssueReportError] when Silo refuses it.
  Future<void> submitSiloIssue({
    required String submissionId,
    required String category,
    String? description,
  }) async {
    final silo = siloClientOf(_client);
    final kind = siloIssueKind;
    final item = _item;
    if (silo == null || kind == null || item == null) {
      throw const SiloIssueReportError(SiloIssueReportFailure.disabled);
    }
    try {
      await silo.issuesApi.create(
        submissionId: submissionId,
        kind: kind,
        contentId: item.id,
        category: category,
        description: description,
      );
    } on SiloIssueReportError catch (e) {
      // Turned off since the page loaded: drop the button.
      if (e.failure == SiloIssueReportFailure.disabled && !_isDisposed) {
        _siloIssues = SiloIssueStatus.off;
        notifyListeners();
      }
      rethrow;
    }
  }

  /// Longest the action row waits on its late inputs. Long enough for the
  /// server's own lookups, short enough that the row still feels instant. A
  /// slower Seerr answer adds its buttons when it lands.
  static const actionsWaitCap = Duration(milliseconds: 250);

  /// Whether everything that adds, removes or relabels an action button, or
  /// adds a line like the ratings to the page, has come back (or
  /// [actionsWaitCap] ran out), so the page can show complete rather than
  /// gaining a button or a line a moment later. Stays true for reloads of
  /// the same item, so switching version doesn't hide the row again.
  bool _actionsSettled = false;
  bool get actionsSettled => _actionsSettled;

  /// Whether this screen stands in for a title that is not in the library, in
  /// which case there is nothing to play, mark watched or download.
  bool _isSeerrOnly = false;
  bool get isSeerrOnly => _isSeerrOnly;

  /// The library id of a title asked for by TMDB id that turned out to be in
  /// the library after all. The screen swaps itself for the real item, which
  /// has playback and everything else a synthetic one cannot offer.
  String? _seerrResolvedLibraryId;
  String? get seerrResolvedLibraryId => _seerrResolvedLibraryId;

  UpcomingEpisodeInfo? _upcomingEpisode;
  UpcomingEpisodeInfo? get upcomingEpisode => _upcomingEpisode;

  /// Only used to resolve an IMDb-keyed id by searching for it.
  String? _seerrOnlyTitle;
  set seerrOnlyTitle(String? value) => _seerrOnlyTitle = value;

  /// Resolves the Seerr side of a library item, if there is one to resolve.
  /// A miss leaves the screen exactly as it was, so nothing here ever surfaces
  /// an error.
  Future<void> _loadSeerrOverlay() async {
    final item = _item;
    if (item == null) return;
    final isMedia = item.type == 'Movie' || item.type == 'Series';
    final isTvPart = item.type == 'Season' || item.type == 'Episode';
    if (!isMedia && !isTvPart) return;
    if (!GetIt.instance<PluginSyncService>().seerrAvailable) return;

    String? lookupId;
    String mediaType = 'movie';
    String title = item.name;

    if (item.type == 'Movie') {
      lookupId = (item.tmdbId != null && item.tmdbId!.isNotEmpty)
          ? item.tmdbId
          : item.imdbId;
      mediaType = 'movie';
      title = item.name;
    } else if (item.type == 'Series') {
      lookupId = (item.tmdbId != null && item.tmdbId!.isNotEmpty)
          ? item.tmdbId
          : item.imdbId;
      mediaType = 'tv';
      title = item.name;
    } else if (isTvPart) {
      final seriesId = item.seriesId;
      if (seriesId != null && seriesId.isNotEmpty) {
        try {
          final seriesData = await _client.itemsApi.getItem(seriesId);
          if (_isDisposed) return;
          final seriesItem = AggregatedItem(
            id: seriesId,
            serverId: _serverId ?? _client.baseUrl,
            rawData: seriesData,
          );
          lookupId =
              (seriesItem.tmdbId != null && seriesItem.tmdbId!.isNotEmpty)
                  ? seriesItem.tmdbId
                  : seriesItem.imdbId;
          mediaType = 'tv';
          title = seriesItem.name;
        } catch (_) {}
      }
    }

    if (lookupId == null || lookupId.isEmpty) return;

    try {
      final vm = await _ensureSeerr();
      if (_isDisposed) return;
      await vm.load(
        lookupId,
        mediaType,
        title: title,
      );
    } catch (_) {}
  }

  /// One child view model for the life of this one. [load] is re-entered when
  /// the viewer switches media source, and a second child would leak both a
  /// view model and its download poll timer.
  Future<SeerrMediaDetailViewModel> _ensureSeerr() async {
    final existing = _seerr;
    if (existing != null) return existing;
    final repo = await GetIt.instance.getAsync<SeerrRepository>();
    final created = SeerrMediaDetailViewModel(
      repo,
      GetIt.instance<SeerrPreferences>(),
    );
    // Disposal races the await above, so hand back a child nobody listens to
    // rather than wiring one into a dead view model.
    if (_isDisposed) return created;
    created.addListener(_onSeerrChanged);
    _seerr = created;
    return created;
  }

  // The open page keeps refreshing a request, so a title that lands in the
  // library while it's showing swaps the page out the same way it would on
  // load.
  void _onSeerrChanged() {
    final seerr = _seerr;
    if (_isSeerrOnly && _seerrResolvedLibraryId == null && seerr != null) {
      unawaited(_findInLibrary(seerr.state).then(_swapToLibrary));
      // Public settings can arrive after the title. Keep its rating in step
      // with the discovery country when that happens or details refresh.
      final item = _item;
      final rating = seerr.state.parentalRating;
      if (item != null && item.officialRating != rating) {
        _item = AggregatedItem(
          id: item.id,
          serverId: item.serverId,
          rawData: {...item.rawData, 'OfficialRating': rating},
        );
      }
    }
    notifyListeners();
  }

  // Seerr hands back the media server's own id for a title it knows is there.
  // There can be one for each quality.
  static List<String> _libraryIdsFromSeerr(SeerrMediaDetailState state) => [
    for (final id in {
      state.mediaInfo?.jellyfinMediaId,
      state.mediaInfo?.jellyfinMediaId4k,
    })
      if (id != null && id.isNotEmpty) id,
  ];

  void _swapToLibrary(String? id) {
    if (id == null || _isDisposed || _seerrResolvedLibraryId != null) return;
    _seerrResolvedLibraryId = id;
    notifyListeners();
  }

  /// The first id Seerr names that the media server still has, if any. Seerr
  /// can keep the id of a title that was removed since, and swapping to it
  /// would trade a page the title can be requested from for a "Not Found".
  ///
  /// Asked once for as long as Seerr reports the same ids and status. A title
  /// that comes back can get its old id again, but its status moves too.
  Future<String?> _findInLibrary(SeerrMediaDetailState state) {
    final info = state.mediaInfo;
    final ids = _libraryIdsFromSeerr(state);
    final key = (ids.join(','), info?.status, info?.status4k);
    final asked = _libraryLookup;
    if (asked != null && _libraryLookupKey == key) return asked;
    _libraryLookupKey = key;
    return _libraryLookup = () async {
      for (final id in ids) {
        if (_isDisposed) break;
        if (await _isInLibrary(id)) return id;
      }
      return null;
    }();
  }

  (String, int?, int?)? _libraryLookupKey;
  Future<String?>? _libraryLookup;

  /// Only the server saying it has no such item counts as gone. The downloads
  /// catalog says the same of anything not downloaded, so it doesn't count.
  /// The item's own page is the one to report any other failure.
  Future<bool> _isInLibrary(String id) async {
    try {
      await _client.itemsApi.getItem(id, fields: '');
    } on DioException catch (e) {
      return e.response?.statusCode != 404 || shouldUseOfflineCatalog();
    } catch (_) {}
    return true;
  }

  ItemDetailViewModel({
    required this.itemId,
    String? serverId,
    this.contextSeasonId,
    required MediaServerClient client,
    required ItemMutationRepository mutations,
    required MdbListRepository mdbListRepository,
    required TmdbRepository tmdbRepository,
    String? libraryId,
    this._cardItem,
  }) : _serverId = serverId,
       _libraryId = libraryId,
       _client = client,
       _mutations = mutations,
       _mdbListRepository = mdbListRepository,
       _tmdbRepository = tmdbRepository {
    userDataSync.addListener(_onUserDataChanged);
  }

  /// Whether anything this page shows has been watched, favourited or rated
  /// since it was loaded. [syncUserDataIfStale] clears it, which is what
  /// catches the series' own state after an episode of it was played.
  bool _userDataStale = false;
  bool _syncingUserData = false;

  void _onUserDataChanged() {
    if (_isDisposed) return;
    var changed = false;

    _progressVersion = userDataSync.applyOrNull(_progressVersion);
    final item = _withVersionProgress(userDataSync.applyOrNull(_item));
    // With another version's progress laid over it, the item is a new copy
    // each time, even when it shows the same.
    if (!identical(item, _item) &&
        !mapEquals(
          item?.rawData['UserData'] as Map?,
          _item?.rawData['UserData'] as Map?,
        )) {
      _item = item;
      changed = true;
    }
    final nextUp = userDataSync.applyOrNull(_nextUp);
    if (!identical(nextUp, _nextUp)) {
      final justPlayed =
          _nextUp?.isPlayed == false && nextUp?.isPlayed == true;
      _nextUp = nextUp;
      changed = true;
      // A played mark only lands here once the server has it, so the next
      // episode can be fetched right away, even when marked from this page.
      if (justPlayed && !_syncingUserData && _item?.type == 'Series') {
        unawaited(_loadNextUp());
      }
    }

    List<AggregatedItem> patch(List<AggregatedItem> list) {
      final patched = userDataSync.applyAll(list);
      if (!identical(patched, list)) changed = true;
      return patched;
    }

    _episodes = patch(_episodes);
    _seriesEpisodes = patch(_seriesEpisodes);
    _seasons = patch(_seasons);
    _similar = patch(_similar);
    _filmography = patch(_filmography);
    _albums = patch(_albums);
    _tracks = patch(_tracks);
    _collectionItems = patch(_collectionItems);
    _playlistItems = patch(_playlistItems);
    _features = patch(_features);
    _seriesBooks = patch(_seriesBooks);
    final collections = [..._parentCollections];
    var collectionsChanged = false;
    for (var i = 0; i < collections.length; i++) {
      final items = patch(collections[i].items);
      if (identical(items, collections[i].items)) continue;
      collections[i] = collections[i].withItems(items);
      collectionsChanged = true;
    }
    if (collectionsChanged) _parentCollections = collections;

    if (changed) notifyListeners();
    if (!_syncingUserData) _userDataStale = true;
  }

  /// Does nothing until a change has actually been recorded, so coming back to
  /// the page normally costs no request.
  ///
  /// A change recorded while a pass is out may postdate what that pass read,
  /// so it gets a pass of its own once the current one ends, and the returned
  /// future waits for that one. A pass already out is waited for even when
  /// nothing is stale, since another caller may have just started it.
  Future<void> syncUserDataIfStale() {
    if (_isDisposed) return Future.value();
    final active = _userDataPass;
    if (active != null) {
      return active.then(
        (_) => syncUserDataIfStale(),
        onError: (Object _) => syncUserDataIfStale(),
      );
    }
    if (!_userDataStale) return Future.value();
    return _userDataPass = _syncUserData().whenComplete(
      () => _userDataPass = null,
    );
  }

  Future<void>? _userDataPass;

  Future<void> _syncUserData() async {
    // Cleared before reading, so a change marked during the read survives it.
    _userDataStale = false;
    final ids = <String>{
      if (!_isBookSeries) itemId,
      if (_nextUp != null) _nextUp!.id,
      for (final list in [
        _episodes,
        _seriesEpisodes,
        _seasons,
        _similar,
        _filmography,
        _albums,
        _tracks,
        _collectionItems,
        _playlistItems,
        _features,
        _seriesBooks,
      ])
        for (final item in list) item.id,
      for (final collection in _parentCollections)
        for (final item in collection.items) item.id,
    };
    _syncingUserData = true;
    try {
      await userDataSync.refreshFromServer(_client, ids);
    } finally {
      _syncingUserData = false;
    }
    // A change to an episode's watched state can move the series on, and
    // only the server knows which episode comes next.
    if (!_isDisposed && _item?.type == 'Series') await _loadNextUp();
  }

  /// Builds the screen for a title that is not in the library at all, out of
  /// what Seerr knows about it. The shape is the same, so the layouts, the
  /// button row and the Seerr tab all work unchanged.
  Future<void> _loadSeerrOnly(TmdbItemRef ref) async {
    _isSeerrOnly = true;
    final vm = await _ensureSeerr();
    await vm.load(ref.id, ref.seerrMediaType, title: _seerrOnlyTitle);

    final state = vm.state;
    if (state.error != null || state.tmdbId == 0) {
      _error = state.error ?? 'Media not found on Seerr';
      _state = ItemDetailState.error;
      notifyListeners();
      return;
    }

    // Nothing else is set for a title already in the library, so the screen
    // stays on its loading state until it has swapped itself out.
    _swapToLibrary(await _findInLibrary(state));
    if (_isDisposed || _seerrResolvedLibraryId != null) return;

    _item = AggregatedItem(
      id: itemId,
      // The convention the Seerr rows already use, which the detail screens
      // read to decide where a tap should land.
      serverId: 'seerr',
      rawData: _seerrRawData(state),
    );
    // Seerr owns the seasons here, so nothing goes looking for them on a server
    // that has never heard of this title.
    _seasons = _seerrSeasons(state);
    _seasonsLoaded = true;
    _state = ItemDetailState.ready;
    _actionsSettled = true;
    notifyListeners();

    // Everything else in _loadSecondary needs a library id, but ratings and
    // reviews are keyed by TMDB id, which this does have.
    unawaited(_loadRatings());
    unawaited(_loadReviews());
    if (state.isTv) {
      unawaited(_loadUpcomingEpisode());
    }
  }

  Map<String, dynamic> _seerrRawData(SeerrMediaDetailState s) {
    final date = s.releaseDate ?? s.firstAirDate;
    final year = date != null && date.length >= 4
        ? int.tryParse(date.substring(0, 4))
        : null;
    final runtimeMinutes = s.runtime;
    return {
      'Name': s.displayTitle,
      'Overview': s.overview,
      'Type': s.isTv ? 'Series' : 'Movie',
      'ProviderIds': {
        'Tmdb': '${s.tmdbId}',
        if (s.externalIds?.imdbId != null) 'Imdb': s.externalIds!.imdbId,
      },
      'PosterPath': s.posterPath,
      'BackdropPath': s.backdropPath,
      if (year != null) 'ProductionYear': year,
      'PremiereDate': s.releaseDate ?? s.firstAirDate,
      'CommunityRating': s.voteAverage,
      'OfficialRating': s.parentalRating,
      'Genres': [for (final g in s.genres) g.name],
      'Studios': [
        for (final n in s.networks) {'Name': n.name},
        for (final c in s.movie?.productionCompanies ?? const <SeerrStudio>[])
          {'Name': c.name},
      ],
      'Taglines': [?s.tagline],
      'People': [
        for (final c in s.credits?.cast ?? const [])
          {
            'Id': '${c.id}',
            'Name': c.name,
            'Role': c.character,
            'Type': 'Actor',
            'ProfilePath': c.profilePath,
          },
        ...seerrCrewPeople(s.credits?.crew ?? const []),
      ],
      if (runtimeMinutes != null && runtimeMinutes > 0)
        'RunTimeTicks': runtimeMinutes * 600000000,
      'Status': s.tvStatus,
      'ChildCount': s.numberOfSeasons,
      'SeerrMediaType': s.isTv ? 'tv' : 'movie',
      'SeerrStatus': s.mediaInfo?.status,
      'UserData': const {'Played': false, 'IsFavorite': false},
      'MediaSources': const [],
      'MediaStreams': const [],
      'CanDelete': false,
    };
  }

  List<AggregatedItem> _seerrSeasons(SeerrMediaDetailState s) => [
        for (final season in s.tv?.seasons ?? const [])
          if (season.seasonNumber > 0)
            AggregatedItem(
              id: '$itemId:s${season.seasonNumber}',
              serverId: 'seerr',
              rawData: {
                'Name': season.name ?? '',
                'Type': 'Season',
                'IndexNumber': season.seasonNumber,
                'ChildCount': season.episodeCount,
                'PosterPath': season.posterPath,
              },
            ),
      ];

  /// Builds a collection that's only in Seerr as a box set, with every part
  /// as a missing title, so the page draws it like any other collection.
  Future<void> _loadSeerrCollection(TmdbItemRef ref) async {
    final id = int.tryParse(ref.id);
    if (id == null) throw Exception('Invalid TMDB ID');
    _isSeerrOnly = true;
    final repo = await GetIt.instance.getAsync<SeerrRepository>();
    await repo.ensureInitialized();
    // The user decides whether Request Collection shows, so it loads with the
    // collection. A button that turns up later finds focus already moved down
    // the page and the title scrolled away.
    final user = _seerrUser == null
        ? repo.getCurrentUser().then<SeerrUser?>(
            (u) => u,
            onError: (Object _) => null,
          )
        : null;
    final collection = await repo.getCollectionDetails(id);
    if (_isDisposed) return;
    _seerrCollection = collection;
    _item = seerrCollectionItem(itemId, collection);
    _missingCollectionItems = _seerrOnlyCollectionParts(collection);
    _seerrUser ??= await user;
    if (_isDisposed) return;
    _state = ItemDetailState.ready;
    _actionsSettled = true;
    _collectionLoaded = true;
    notifyListeners();
  }

  /// Fetches a Seerr-only collection again, after a request, so its titles
  /// show where each one now stands.
  Future<void> reloadSeerrCollection() async {
    final ref = TmdbItemRef.tryParse(itemId);
    final id = int.tryParse(ref?.id ?? '');
    if (ref?.kind != TmdbItemKind.collection || id == null) return;
    try {
      final repo = await GetIt.instance.getAsync<SeerrRepository>();
      final collection = await repo.getCollectionDetails(id);
      if (_isDisposed) return;
      _seerrCollection = collection;
      _missingCollectionItems = _seerrOnlyCollectionParts(collection);
      notifyListeners();
    } catch (_) {}
  }

  /// A collection that's only in Seerr has nothing in the library, so every
  /// part of it is missing.
  List<AggregatedItem> _seerrOnlyCollectionParts(SeerrCollection collection) =>
      seerrMissingCollectionItems(
        parts: collection.parts.where(
          (p) => p.mediaInfo?.status != SeerrMediaStatus.blocklisted,
        ),
        libraryTmdbIds: const {},
        blockNsfw: GetIt.instance<SeerrPreferences>().blockNsfw,
      );

  Future<void> _loadSeerrPersonCredits() async {
    final item = _item;
    final personId = int.tryParse(item?.tmdbId ?? '');
    if (item == null || personId == null) return;
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<PluginSyncService>() ||
        !getIt<PluginSyncService>().seerrAvailable) {
      return;
    }
    try {
      final repo = await getIt.getAsync<SeerrRepository>();
      await repo.ensureInitialized();
      final credits = await loadSeerrPersonCredits(repo, personId);
      if (_isDisposed || _item?.id != item.id) return;
      _seerrCredits = credits;
      notifyListeners();
    } catch (e) {
      debugPrint('[ItemDetailViewModel] Seerr person credits failed: $e');
    }
  }

  Future<void> load({String? mediaSourceId}) =>
      traceAsync('mf.detail.load', () => _load(mediaSourceId: mediaSourceId));

  Future<void> _load({String? mediaSourceId}) async {
    _similarInitialLoadComplete = false;
    _state = ItemDetailState.loading;
    _castLoadGeneration++;
    _parentActors = const [];
    _collectionItems = const [];
    _missingCollectionItems = const [];
    _missingItemsLoad = null;
    _parentCollectionsRequested = false;
    _parentCollectionsLoad++;
    _parentCollections = const [];
    _flattenedIds = null;
    _customOrderIds = null;
    _playlistIndexEntries = null;
    _collectionFetchedCount = 0;
    _collectionTotalCount = 0;
    _collectionHasMore = false;
    _collectionLoadingMore = false;
    _collectionLoad++;
    _collectionLoaded = false;
    _collectionPageStalled = false;
    _collectionChangesSeen =
        ItemMembershipService.instance.collectionChanges.value;
    _playlistIndexBuilding = false;
    _playlistIndexOutdated = false;
    _playlistFallbackTriggered = false;
    _playlistSortRefreshing = false;
    _playlistFetchedCount = 0;
    _playlistHasMore = false;
    _playlistLoadingMore = false;
    _playlistItems = const [];
    // Only the first load has a card behind it.
    final card = _cardItem?.id == itemId ? _cardItem : null;
    _cardItem = null;
    final gate = GetIt.instance.isRegistered<BlockedContentGate>()
        ? GetIt.instance<BlockedContentGate>()
        : null;
    // A person's page asks Seerr for their credits as soon as it's built, so a
    // card copy would ask twice.
    if (card != null &&
        gate != null &&
        card.type != 'Person' &&
        _cardCopyIsDecided(card) &&
        !gate.isBlockedNow(card)) {
      _item = card;
      _isCardCopy = true;
      _state = ItemDetailState.ready;
    }
    notifyListeners();

    try {
      final tmdbRef = TmdbItemRef.tryParse(itemId);
      if (tmdbRef?.kind == TmdbItemKind.collection) {
        await _loadSeerrCollection(tmdbRef!);
        return;
      }
      if (tmdbRef != null && tmdbRef.kind != TmdbItemKind.person) {
        await _loadSeerrOnly(tmdbRef);
        return;
      }
      if (tmdbRef != null) {
        final tmdbId = tmdbRef.id;
        final seerrRepo = await GetIt.instance.getAsync<SeerrRepository>();
        await seerrRepo.ensureInitialized();
        final tmdbIdInt = int.tryParse(tmdbId);
        if (tmdbIdInt == null) throw Exception('Invalid TMDB ID');
        final seerrPerson = await seerrRepo.getPersonDetails(tmdbIdInt);

        final rawData = {
          'Name': seerrPerson.name,
          'Overview': seerrPerson.biography,
          'ProviderIds': {'Tmdb': tmdbId},
          'Type': 'Person',
          'PrimaryImageTag': seerrPerson.profilePath,
          'ProfilePath': seerrPerson.profilePath,
          'PremiereDate': seerrPerson.birthday,
          'EndDate': seerrPerson.deathday,
          'ProductionLocations': [?seerrPerson.placeOfBirth],
        };

        _item = AggregatedItem(
          id: itemId,
          serverId: _serverId ?? _client.baseUrl,
          rawData: rawData,
        );

        try {
          final localPeople = await _client.itemsApi.getPersons(
            searchTerm: seerrPerson.name,
            limit: 20,
            fields: 'ProviderIds',
          );
          final itemsList = (localPeople['Items'] as List? ?? [])
              .map((e) => e is Map ? Map<String, dynamic>.from(e) : null)
              .whereType<Map<String, dynamic>>()
              .toList();
          for (final localItem in itemsList) {
            final localPIds = localItem['ProviderIds'] as Map?;
            if (localPIds?['Tmdb']?.toString() == tmdbId) {
              _localPersonId = localItem['Id']?.toString();
              break;
            }
          }
        } catch (_) {}

        if (_localPersonId != null) {
          try {
            final localData = await _client.itemsApi.getItem(_localPersonId!);
            final mergedData = Map<String, dynamic>.from(localData);
            if (mergedData['Overview'] == null ||
                (mergedData['Overview'] as String).isEmpty) {
              mergedData['Overview'] = seerrPerson.biography;
            }
            mergedData['ProfilePath'] = seerrPerson.profilePath;
            _item = AggregatedItem(
              id: _localPersonId!,
              serverId: _serverId ?? _client.baseUrl,
              rawData: mergedData,
            );
          } catch (_) {}
        }
      } else if (_isBookSeries && _libraryId != null) {
        final series = await BookBrowseViewModel(
          libraryId: _libraryId,
          dataSource: GetIt.instance<RowDataSource>(),
          client: _client,
        ).loadSeries(itemId.substring('bookSeries:'.length));
        if (series == null) {
          throw Exception(currentAppLocalizations().seriesNotFound);
        }
        _seriesBooks = series.books;
        _item = series.series;
      } else {
        // Starts the series lookup an unrated episode needs alongside the item
        // rather than after it. The check below then answers from its cache.
        if (card != null && gate != null) unawaited(gate.isBlocked(card));
        final data = await _client.itemsApi.getItem(itemId, mediaSourceId: mediaSourceId);
        await _loadProgressVersion(data);
        final candidate = _withVersionProgress(
          AggregatedItem(
            id: itemId,
            serverId: _serverId ?? _client.baseUrl,
            rawData: data,
          ),
        )!;
        // Checked before the item is published and before the secondary loads
        // fan out, so nothing downstream can read the title and nothing goes
        // off fetching episodes for a page that will never be shown. No gate
        // registered means a boot ordering this knows nothing about, and
        // refusing the screen outright would be worse than the gap.
        if (gate != null && await gate.isBlocked(candidate)) {
          _item = null;
          _state = ItemDetailState.blocked;
          notifyListeners();
          return;
        }
        gate?.observe(candidate);
        _item = candidate;
      }
      _lyrics = LyricsData.empty;
      final prefs = GetIt.instance<UserPreferences>();
      final savedSubIndex = prefs.getItemSubtitleStreamIndex(itemId);
      _selectedSubtitleIndex = savedSubIndex == -2 ? null : savedSubIndex;
      final savedAudioIndex = prefs.getItemAudioStreamIndex(itemId);
      _selectedAudioIndex = savedAudioIndex == -2 ? null : savedAudioIndex;
      _isCardCopy = false;
      _state = ItemDetailState.ready;
      notifyListeners();

      traceAsync('mf.detail.loadSecondary', _loadSecondary);
    } catch (e) {
      _error = e;
      // The card was only standing in for the item, so a failed load drops it.
      if (_isCardCopy) _item = null;
      _isCardCopy = false;
      _state = ItemDetailState.error;
      notifyListeners();
    }
  }

  Future<void> _loadProgressVersion(Map<String, dynamic> data) async {
    final picked = pickedMediaSourceId;
    final version = await _progressVersionOf(data);
    // Another version was picked meanwhile, and its own load sets the progress.
    if (pickedMediaSourceId != picked) return;
    _progressVersion = version;
    pickedMediaSourceId ??= version?.id;
  }

  /// The version of [data] to take the progress from, or null when that's the
  /// opened item itself. It's the picked version, or else the first one if
  /// it's in progress, since the server lists that one first.
  Future<AggregatedItem?> _progressVersionOf(Map<String, dynamic> data) async {
    final picked = pickedMediaSourceId;
    final sources = data['MediaSources'];
    if (sources is! List || sources.length < 2) return null;
    if (!_keepsProgressPerVersion) return null;
    final id = picked ?? (sources.first as Map)['Id']?.toString();
    if (id == null || id == itemId) return null;
    Map<String, dynamic> version;
    try {
      version = await _client.itemsApi.getItem(id);
    } catch (_) {
      // Without its progress a picked version starts over, rather than from
      // the opened one's position.
      version = const {};
    }
    final item = AggregatedItem(
      id: id,
      serverId: _serverId ?? _client.baseUrl,
      rawData: version,
    );
    return picked == null && (item.playbackPositionTicks ?? 0) <= 0
        ? null
        : item;
  }

  bool get _keepsProgressPerVersion {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<ServerRepository>() ||
        !getIt.isRegistered<MediaServerClientFactory>()) {
      return false;
    }
    final server = getIt<ServerRepository>().getServer(
      getIt<MediaServerClientFactory>().serverIdOf(_client),
    );
    return FeatureDetector(
      serverType: _client.serverType,
      serverVersion: server?.version ?? '',
    ).keepsProgressPerVersion;
  }

  /// [item] with the progress of [_progressVersion], and the length it's
  /// measured against. The rest, like the heart, stays the opened item's own.
  AggregatedItem? _withVersionProgress(AggregatedItem? item) {
    final version = _progressVersion;
    if (item == null || version == null) return item;
    final own = item.rawData['UserData'];
    final progress = version.rawData['UserData'];
    final merged = <String, dynamic>{
      if (own is Map) ...own.cast<String, dynamic>(),
      for (final key in const [
        'PlaybackPositionTicks',
        'PlayedPercentage',
        'LastPlayedDate',
      ])
        key: progress is Map ? progress[key] : null,
    };
    return AggregatedItem(
      id: item.id,
      serverId: item.serverId,
      rawData: {
        ...item.rawData,
        'RunTimeTicks': ?version.rawData['RunTimeTicks'],
        'UserData': merged,
      },
    );
  }

  // While any rating is blocked, only a card that carries its own rating is
  // drawn. An unrated one may be rated on the full item or judged by its
  // series, so it waits for that answer rather than flashing a title that's
  // about to go.
  static bool _cardCopyIsDecided(AggregatedItem card) {
    final own = card.officialRating?.trim();
    return !activeParentalFilter.isActive || (own != null && own.isNotEmpty);
  }

  static const _probedSourceTypes = {
    'Movie',
    'Episode',
    'Video',
    'MusicVideo',
    'Trailer',
  };

  bool _hasPlaceholderSource(Map<String, dynamic> data) {
    if (!_probedSourceTypes.contains(data['Type'])) return false;
    final sources = data['MediaSources'];
    if (sources is! List || sources.length != 1) return false;
    final first = sources.first;
    return first is Map &&
        MediaStreamResolver.isStreamlessStaticSource(
          data,
          first['Id']?.toString(),
        );
  }

  /// [data] with its placeholder source swapped for the probed ones, once
  /// they are known.
  Map<String, dynamic> _withProbedSources(Map<String, dynamic> data) {
    final probed = _probedMediaSources;
    if (probed == null || !_hasPlaceholderSource(data)) return data;
    return <String, dynamic>{...data, 'MediaSources': probed};
  }

  /// A channel item, like one from a plugin's virtual library, comes with a
  /// bare placeholder source: no streams, no size, a link for a file name.
  /// The server only probes the real file for PlaybackInfo, so the page asks
  /// for it and shows that source instead.
  Future<void> _loadProbedMediaSources() async {
    final item = _item;
    if (item == null || !_hasPlaceholderSource(item.rawData)) return;
    try {
      final info = await _client.playbackApi.getPlaybackInfo(
        itemId,
        requestBody: PlaybackInfoRequest(
          itemId: itemId,
          autoOpenLiveStream: false,
        ).toJson(),
        userId: _client.userId,
      );
      final probed = (info['MediaSources'] as List?)
              ?.whereType<Map>()
              .map((e) => e.cast<String, dynamic>())
              .where((s) => (s['MediaStreams'] as List?)?.isNotEmpty ?? false)
              .toList() ??
          const <Map<String, dynamic>>[];
      if (probed.isEmpty || _isDisposed) return;
      _probedMediaSources = probed;
      final current = _item;
      if (current == null || current.id != item.id) return;
      _item = AggregatedItem(
        id: current.id,
        serverId: current.serverId,
        rawData: _withProbedSources(current.rawData),
      );
      notifyListeners();
    } catch (_) {}
  }

  /// Copies the series' audio and subtitle choice that Silo keeps into this
  /// device's settings before anything plays.
  Future<void> _syncSeriesTrackChoices() async {
    final item = _item;
    if (item == null) return;
    final seriesId = item.type == 'Series' ? item.id : item.seriesId;
    if (seriesId == null || seriesId.isEmpty) return;
    final changed = await syncSeriesTrackChoices(
      _client,
      seriesId,
      GetIt.instance<UserPreferences>(),
    );
    if (changed && !_isDisposed) notifyListeners();
  }

  Future<void> _loadSecondary() async {
    final type = _item?.type;
    final futures = <Future>[];
    // The loads that change which action buttons show or what they say, or
    // add a line like the ratings to the page. Only quick ones belong here:
    // parent collections stay out, since finding them can mean scanning every
    // collection in the library.
    final actionInputs = <Future>[];
    Future<void> forActions(Future<void> load) {
      actionInputs.add(load);
      return load;
    }

    unawaited(forActions(_loadProbedMediaSources()));
    // Deliberately outside the Future.wait below, so a slow Seerr server never
    // holds up library content that is already here.
    unawaited(forActions(_loadSeerrOverlay()));
    unawaited(forActions(_loadSiloIssueStatus()));
    if (type == 'Person') {
      futures.add(_loadFilmography());
      futures.add(forActions(_loadPersonAccounts()));
      // Not awaited, so a slow Seerr server never holds the library's titles.
      unawaited(_loadSeerrPersonCredits());
    } else if (type == 'Series') {
      unawaited(_loadReviews());
      unawaited(_syncSeriesTrackChoices());
      futures.add(forActions(_loadRatings()));
      futures.add(forActions(_loadSeasons()));
      futures.add(forActions(_loadNextUp()));
      futures.add(_loadSimilar());
      futures.add(forActions(_loadFeatures()));
      unawaited(forActions(_loadUpcomingEpisode()));
    } else if (type == 'Season') {
      unawaited(_syncSeriesTrackChoices());
      futures.add(forActions(_loadRatings()));
      futures.add(forActions(_loadEpisodes()));
      futures.add(_loadSeasonCast());
      futures.add(_loadSimilar());
      futures.add(forActions(_loadFeatures()));
    } else if (type == 'Episode') {
      unawaited(_syncSeriesTrackChoices());
      futures.add(forActions(_loadRatings()));
      futures.add(_loadEpisodes());
      futures.add(_loadParentCast());
      futures.add(_loadSimilar());
      futures.add(forActions(_loadFeatures()));
    } else if (type == 'MusicArtist') {
      futures.add(forActions(_loadAlbums()));
      futures.add(forActions(_loadTracks(artistId: itemId)));
      futures.add(_loadSimilar());
    } else if (type == 'MusicAlbum' || type == 'Playlist') {
      futures.add(forActions(_loadTracks()));
    } else if (type == 'AudioBook') {
      futures.add(forActions(_loadRatings()));
      futures.add(_loadSimilar());
    } else if (type == 'Audio') {
      futures.add(_loadLyrics());
    } else if (type == 'BoxSet') {
      futures.add(forActions(_loadCollectionItems()));
      // Deliberately not awaited, so a slow Seerr server never holds the
      // collection's own members back.
      unawaited(_loadBoxSetSeerrItems());
      futures.add(_buildPlaylistIndex());  // playlist — Phase 1, runs concurrently
    } else if (type == 'MusicVideo' ||
        type == 'Movie' ||
        type == 'Trailer' ||
        type == 'Video') {
      futures.add(forActions(_loadRatings()));
      futures.add(_loadSimilar());
      futures.add(forActions(_loadFeatures()));
      if (type == 'Movie') unawaited(_loadReviews());
    } else {
      futures.add(forActions(_loadRatings()));
      futures.add(_loadSimilar());
    }
    unawaited(_settleActions(actionInputs));
    await Future.wait(futures);
  }

  Future<void> _settleActions(List<Future> inputs) async {
    if (!_actionsSettled) {
      // Each input swallows its own error: Future.wait gives up on the first
      // one, which would show the row before the slower inputs are back.
      try {
        await Future.wait(
          inputs.map((f) => f.catchError((_) {})),
        ).timeout(actionsWaitCap);
      } catch (_) {}
    }
    if (_isDisposed || _actionsSettled) return;
    _actionsSettled = true;
    notifyListeners();
  }

  Future<void> _loadSeasons() async {
    try {
      final data = await _client.itemsApi.getSeasons(
        itemId,
        fields: 'ChildCount,UserData,SpecialFeatureCount',
      );
      final items = (data['Items'] as List?) ?? [];
      _seasons = _mapItems(items, fallbackRating: _item?.officialRating);
      for (final season in _seasons) {
        _seasonNumbers[season.id] = season.indexNumber ?? _numberFor(season.id);
      }
    } catch (_) {
    } finally {
      _seasonsLoaded = true;
      notifyListeners();
    }
    // A season picked before the seasons arrived has its extras looked up now.
    if (_pickedSeason != null) unawaited(_loadPickedSeasonExtras());
  }

  /// The season a show's page with no season picker goes by: the one up
  /// next, else the first that isn't Specials.
  int? get nextUpSeason {
    final numbers = [for (final s in _seasons) ?s.indexNumber]..sort();
    if (numbers.isEmpty) return null;
    final next = _nextUp?.parentIndexNumber;
    if (numbers.contains(next)) return next;
    return firstRegularSeason(numbers);
  }

  /// The first of the sorted [numbers] that isn't Specials or a stand-in,
  /// else just the first.
  static int firstRegularSeason(List<int> numbers) => numbers.firstWhere(
    (n) => n > 0 && n < unnumberedSeason,
    orElse: () => numbers.first,
  );

  /// The season a show's page has picked, by number. Safe to call while
  /// building, since the lookup waits until the frame is done.
  void pickSeason(int? number) {
    if (_item?.type != 'Series' || number == _pickedSeason) return;
    _pickedSeason = number;
    // The last season's extras go now rather than when this one's land.
    final season = seasonItem(number);
    final shown = _pickedSeasonExtras;
    _pickedSeasonExtras = _seasonExtras[season?.id] ?? const [];
    if (!identical(shown, _pickedSeasonExtras)) {
      scheduleMicrotask(notifyListeners);
    }
    scheduleMicrotask(_loadPickedSeasonExtras);
  }

  /// Asks only for a season the server says has extras, and each one once.
  Future<void> _loadPickedSeasonExtras() async {
    final number = _pickedSeason;
    final season = seasonItem(number);
    var extras = const <AggregatedItem>[];
    if (season != null &&
        ((season.rawData['SpecialFeatureCount'] as num?) ?? 0) > 0) {
      extras = _seasonExtras[season.id] ?? const [];
      if (!_seasonExtras.containsKey(season.id)) {
        try {
          final items = await _client.itemsApi.getSpecialFeatures(season.id);
          extras = _mapItems(items)..sort(compareByNumber);
          _seasonExtras[season.id] = extras;
        } catch (_) {}
      }
    }
    if (number != _pickedSeason) return;
    if (extras.isEmpty && _pickedSeasonExtras.isEmpty) return;
    _pickedSeasonExtras = extras;
    notifyListeners();
  }

  Future<void> _loadEpisodes() async {
    final item = _item;
    if (item == null) return;
    final seriesId = item.seriesId ?? itemId;
    final ownSeasonId = item.type == 'Season' ? itemId : item.seasonId;
    final requestedSeasonId = item.type == 'Season'
        ? itemId
        : (contextSeasonId ?? item.seasonId);
    try {
      Future<List<AggregatedItem>> episodesOf(String? seasonId) async {
        final data = await _client.itemsApi.getEpisodes(
          seriesId,
          seasonId: seasonId,
          fields: _episodeOverviewFields,
        );
        return _mapItems(
          (data['Items'] as List?) ?? [],
          fallbackRating: _item?.officialRating,
        );
      }

      var seasonId = requestedSeasonId;
      var episodes = await episodesOf(seasonId);

      // The browsed season only holds this item while the server inlines
      // specials. A stale link, or an offline catalogue that files specials
      // strictly under season 0, leaves it out — fall back to its own season
      // rather than stranding the page on a list it does not appear in.
      // Without a season to fall back to there is nothing better to ask for:
      // a null season id would fetch every episode of the series.
      if (ownSeasonId != null &&
          seasonId != ownSeasonId &&
          !episodes.any((e) => e.id == itemId)) {
        seasonId = ownSeasonId;
        episodes = await episodesOf(ownSeasonId);
      }

      _resolvedEpisodesSeasonId = seasonId;
      _episodes = episodes;
    } catch (_) {
    } finally {
      _episodesLoaded = true;
      notifyListeners();
    }
  }

  /// Loads every episode of the current Series (all seasons) on demand. Used by
  /// the Modern and Nouveau detail layout's Episodes tab, accurate season counts,
  /// and the Spotlight More Episodes modal. No-op once already loaded.
  Future<void> loadAllSeriesEpisodes() async {
    final item = _item;
    // A show only in Seerr goes by its TMDB id, which the server doesn't know.
    if (item == null || _isSeerrOnly) return;
    final seriesId = item.type == 'Series' ? itemId : item.seriesId;
    if (seriesId == null || seriesId.isEmpty) return;
    if (_seriesEpisodesRequested) return;
    _seriesEpisodesRequested = true;
    _seriesEpisodesFailed = false;
    try {
      final data = await _client.itemsApi.getEpisodes(
        seriesId,
        fields: _episodeOverviewFields,
      );
      final items = (data['Items'] as List?) ?? [];
      _seriesEpisodes = _mapItems(
        items,
        fallbackRating: _item?.officialRating,
      );
      // An episode's page never loads the seasons, so learn the numbers here.
      // Stand-ins wait until every episode that has a number has been read.
      final filed = _seriesEpisodes.where(
        (e) => e.seasonId?.isNotEmpty ?? false,
      );
      for (final episode in filed) {
        if (episode.parentIndexNumber case final number?) {
          _seasonNumbers.putIfAbsent(episode.seasonId!, () => number);
        }
      }
      for (final episode in filed) {
        _numberFor(episode.seasonId!);
      }
      _seriesEpisodesLoaded = true;
      notifyListeners();
    } catch (_) {
      // Left unloaded and silent on purpose. The Modern layout calls this from
      // build, so the next rebuild gets another go, and notifying here would
      // turn that into a loop against a server that is down.
      _seriesEpisodesRequested = false;
      _seriesEpisodesFailed = true;
    }
  }

  Future<void> refreshSeriesEpisodes() {
    _seriesEpisodesRequested = false;
    _seriesEpisodesLoaded = false;
    return loadAllSeriesEpisodes();
  }

  int _castLoadGeneration = 0;
  List<Map<String, dynamic>> _parentActors = const [];
  List<Map<String, dynamic>> get parentActors => _parentActors;

  Future<void> _loadParentCast() async {
    final item = _item;
    if (item == null) return;
    final generation = ++_castLoadGeneration;
    final actors = await resolveParentCast(
      client: _client,
      seasonId: item.seasonId,
      seriesId: item.seriesId,
    );
    if (_isDisposed || generation != _castLoadGeneration || actors.isEmpty) return;
    _parentActors = actors;
    notifyListeners();
  }

  Future<void> _loadSeasonCast() async {
    final item = _item;
    if (item == null) return;
    final hasActors = item.people.any((p) {
      final t = p['Type'] as String?;
      return t == 'Actor' || t == 'GuestStar';
    });
    if (hasActors) return;
    final generation = ++_castLoadGeneration;
    final actors = await resolveParentCast(
      client: _client,
      seriesId: item.seriesId,
    );
    if (_isDisposed || generation != _castLoadGeneration || actors.isEmpty) return;
    _parentActors = actors;
    notifyListeners();
  }

  Future<void> _loadNextUp() async {
    final request = ++_nextUpRequest;
    AggregatedItem? nextUp;
    try {
      final data = await _client.itemsApi.getNextUp(
        seriesId: itemId,
        limit: 1,
        fields: _episodeOverviewFields,
      );
      final items = (data['Items'] as List?) ?? [];
      if (items.isNotEmpty) {
        final raw = items.first as Map<String, dynamic>;
        final candidate = AggregatedItem(
          id: raw['Id']?.toString() ?? '',
          serverId: _serverId ?? _client.baseUrl,
          rawData: raw,
        );
        if (isEligibleNextEpisodeCandidate(candidate)) {
          nextUp = candidate;
        }
      }
    } catch (_) {
      // A failed refresh keeps the Next Up already shown.
      return;
    }

    if (_isDisposed || request != _nextUpRequest) return;
    final previousId = _nextUp?.id;
    _nextUp = nextUp;
    if (previousId != _nextUp?.id) {
      notifyListeners();
    }
  }

  /// [fallbackRating] is the rating to judge an item by when it carries none of
  /// its own, which is the normal case for an episode under a rated series.
  /// Without it, blocking a rating hides the series everywhere and leaves its
  /// episodes listed and playable underneath.
  List<AggregatedItem> _mapItems(List items, {String? fallbackRating}) {
    final mapped = items
        .cast<Map<String, dynamic>>()
        .map(
          (raw) => AggregatedItem(
            id: raw['Id']?.toString() ?? '',
            serverId: _serverId ?? _client.baseUrl,
            rawData: raw,
          ),
        )
        .toList();
    return withoutBlockedItems(mapped, fallbackRating: fallbackRating);
  }

  Future<void> _loadAlbums() async {
    try {
      final data = await _client.itemsApi.getItems(
        artistIds: [itemId],
        // An author's audiobooks are filed under an artist too.
        includeItemTypes: ['MusicAlbum', 'AudioBook'],
        sortBy: 'ProductionYear,SortName',
        sortOrder: 'Descending',
        recursive: true,
        fields: 'PrimaryImageAspectRatio,BasicSyncInfo,Path',
      );
      final items = (data['Items'] as List?) ?? [];
      _albums = oneCardPerBook(_mapItems(items));
      notifyListeners();
    } catch (_) {}
  }

  Future<void> _loadTracks({String? artistId}) async {
    try {
      final data = _item?.type == 'Playlist'
          ? await _client.itemsApi.getPlaylistItems(itemId)
          : artistId != null
          ? await _client.itemsApi.getItems(
              artistIds: [artistId],
              includeItemTypes: ['Audio', 'AudioBook'],
              sortBy: 'Album,ParentIndexNumber,IndexNumber,SortName',
              recursive: true,
              fields: 'PrimaryImageAspectRatio,BasicSyncInfo',
            )
          : await _client.itemsApi.getItems(
              parentId: itemId,
              includeItemTypes: ['Audio'],
              sortBy: 'ParentIndexNumber,IndexNumber,SortName',
              fields: 'PrimaryImageAspectRatio,BasicSyncInfo',
            );
      final items = (data['Items'] as List?) ?? [];
      _tracks = _mapItems(items);
      notifyListeners();
    } catch (_) {}
  }

  Future<void> _loadLyrics() async {
    try {
      final data = await _client.itemsApi.getLyrics(itemId);
      _lyrics = LyricsData.fromJson(data);
      notifyListeners();
    } catch (_) {
      _lyrics = LyricsData.empty;
      notifyListeners();
    }
  }

  String? _playlistEntryId(AggregatedItem track) =>
      track.rawData['PlaylistItemId']?.toString();

  Future<void> removeTrackFromPlaylist(AggregatedItem track) async {
    if (_item?.type != 'Playlist') return;
    final entryId = _playlistEntryId(track);
    if (entryId == null) return;

    final previousTracks = List<AggregatedItem>.from(_tracks);
    _tracks = _tracks.where((t) {
      final sameId = t.id == track.id;
      final sameEntry = _playlistEntryId(t) == entryId;
      return !(sameId && sameEntry);
    }).toList();
    notifyListeners();

    try {
      await _client.itemsApi.removeFromPlaylist(itemId, [entryId]);
      await _loadTracks();
      await _reload();
    } catch (_) {
      _tracks = previousTracks;
      notifyListeners();
    }
  }

  Future<void> reorderPlaylistTrack(int oldIndex, int newIndex) async {
    if (_item?.type != 'Playlist') return;
    if (oldIndex < 0 || oldIndex >= _tracks.length) {
      return;
    }
    final targetIndex = newIndex;
    if (targetIndex < 0 || targetIndex >= _tracks.length) {
      return;
    }

    final moved = _tracks[oldIndex];
    final entryId = _playlistEntryId(moved);
    if (entryId == null) return;

    final previousTracks = List<AggregatedItem>.from(_tracks);
    final reordered = List<AggregatedItem>.from(_tracks);
    final item = reordered.removeAt(oldIndex);
    reordered.insert(targetIndex, item);
    _tracks = reordered;
    notifyListeners();

    try {
      await _client.itemsApi.movePlaylistItem(itemId, entryId, targetIndex);
      await _loadTracks();
    } catch (_) {
      _tracks = previousTracks;
      notifyListeners();
    }
  }

  Future<void> renamePlaylist(String name) async {
    final item = _item;
    if (item == null || item.type != 'Playlist') return;
    final trimmed = name.trim();
    if (trimmed.isEmpty || trimmed == item.name) return;

    final previous = item.name;
    final patched = Map<String, dynamic>.from(item.rawData)..['Name'] = trimmed;
    _item = AggregatedItem(
      id: item.id,
      serverId: item.serverId,
      rawData: patched,
    );
    notifyListeners();

    try {
      await _client.itemsApi.renamePlaylist(itemId, trimmed);
      await _reload();
    } catch (_) {
      final reverted = Map<String, dynamic>.from(item.rawData)
        ..['Name'] = previous;
      _item = AggregatedItem(
        id: item.id,
        serverId: item.serverId,
        rawData: reverted,
      );
      notifyListeners();
    }
  }

  /// Returns `null` when the item was deleted, otherwise why it failed.
  Future<DeleteItemFailure?> deleteItem() async {
    try {
      await _client.itemsApi.deleteItem(itemId);
      return null;
    } catch (e) {
      if (e is DioException) {
        // The body can be an HTML error page or JSON holding server paths, so
        // it gets logged instead of shown.
        debugPrint('[ItemDetailViewModel] Delete failed: ${e.response?.data}');
        return DeleteItemFailure(
          statusCode: e.response?.statusCode,
          detail: e.response?.statusMessage ?? e.message,
        );
      }
      debugPrint('[ItemDetailViewModel] Delete failed: $e');
      return const DeleteItemFailure();
    }
  }

  /// Reorders the whole index and starts the list again from the top.
  ///
  /// Only a slice of the collection is loaded, so re-sorting what is on screen
  /// would leave it holding one ordering while later pages arrive in another.
  Future<void> setCollectionSort(CollectionSortOption option) async {
    if (_collectionSort == option) return;
    _collectionSort = option;
    _playlistSortRefreshing = true;
    final removed = _removed.length;
    notifyListeners();
    try {
      // A saved order arrives ready to use, so the scan is only worth paying for
      // when the sort actually needs the keys.
      if (option != CollectionSortOption.custom) {
        await _ensurePlaylistIndexEntries();
        _dropRemovedSince(removed);
      }
      _rebuildFlattenedIds();
      _resetPlaylistPaging();
      notifyListeners();
      await loadMorePlaylistItems();
    } finally {
      _playlistSortRefreshing = false;
      notifyListeners();
    }
  }

  /// Points [_flattenedIds] at the active sort. Every option lands here, so the
  /// index and the pages fetched from it can never describe different orders.
  void _rebuildFlattenedIds() {
    if (_collectionSort == CollectionSortOption.custom) {
      final custom = _customOrderIds;
      // Copied, so a later drag can't edit the saved order underneath itself.
      if (custom != null) _flattenedIds = List<String>.from(custom);
      return;
    }
    final entries = _playlistIndexEntries;
    if (entries == null || entries.isEmpty) return;
    // Sorted as a copy, so the entries keep the order the server gave them.
    final sorted = [...entries];
    switch (_collectionSort) {
      case CollectionSortOption.alphabetical:
        sorted.sort(
          (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
        );
      case CollectionSortOption.releaseAscending:
        sorted.sort(_PlaylistItemIndexEntry.compareReleaseAscending);
      case CollectionSortOption.releaseDescending:
        sorted.sort(
          (a, b) => _PlaylistItemIndexEntry.compareReleaseAscending(b, a),
        );
      case CollectionSortOption.server || CollectionSortOption.custom:
        break;
    }
    final seenIds = <String>{};
    _flattenedIds = [
      for (final e in sorted)
        if (seenIds.add(e.id)) e.id,
    ];
  }

  /// Drops the loaded pages so the next fetch starts at the head of the index.
  void _resetPlaylistPaging() {
    _playlistItems = const [];
    _playlistFetchedCount = 0;
    _playlistHasMore = _flattenedIds?.isNotEmpty ?? false;
  }

  Future<void> reorderCollectionPlaylistItem(int oldIndex, int newIndex) async {
    final shown = playlistItems;
    if (oldIndex < 0 || oldIndex >= shown.length) return;
    if (newIndex < 0 || newIndex >= shown.length) return;

    final reordered = List<AggregatedItem>.from(shown);
    final item = reordered.removeAt(oldIndex);
    reordered.insert(newIndex, item);
    _playlistItems = reordered;
    _collectionSort = CollectionSortOption.custom;

    // The loaded items take the head of the index in their new order and the
    // rest keep theirs. Matching on id rather than position holds up even when
    // a page came back short because the server had dropped one of them.
    final ids = _flattenedIds;
    if (ids != null) {
      final loadedIds = reordered.map((i) => i.id).toList();
      final loaded = loadedIds.toSet();
      final merged = [...loadedIds, ...ids.where((id) => !loaded.contains(id))];
      _flattenedIds = merged;
      _customOrderIds = List<String>.from(merged);
    }

    notifyListeners();

    try {
      final syncService = GetIt.instance<PluginSyncService>();
      final order = _customOrderIds;
      if (syncService.collectionOrderSupported(_client) && order != null) {
        // The whole order goes up, otherwise the server forgets where the items
        // that haven't been paged in yet belong.
        await syncService.saveCustomCollectionOrder(_client, itemId, order);
      }
    } catch (_) {}
  }

  /// Pulls one item out of this collection and out of every list that carries
  /// it, so the grid, the playlist tab and the saved order all stop showing it
  /// without a page reload.
  ///
  /// The card disappears on the tap that confirmed it, ahead of the server
  /// call. A failure brings it back and rethrows, so the caller can say it
  /// didn't take.
  Future<void> removeFromCollection(AggregatedItem item) async {
    if (_item?.type != 'BoxSet') return;

    _leaving.add(item.id);
    _removalsSent++;
    _removalsRunning++;
    notifyListeners();
    try {
      await _client.itemsApi.removeFromCollection(itemId, [item.id]);
      _leaving.remove(item.id);
      _dropFromCollection({item.id});
    } catch (_) {
      _leaving.remove(item.id);
      notifyListeners();
      rethrow;
    } finally {
      _removalsRunning--;
    }
    _tellRemoved([item]);
    await _saveCollectionOrder();
  }

  /// Pulls [items] out of this collection and returns how many the server
  /// refused. Those stay in the lists, and the rest leave them as the server
  /// takes them, which [onProgress] counts along with the refused ones.
  ///
  /// Nothing more goes out once [goesOn] is false. What was removed by then
  /// still leaves the saved order, unless [sameAccount] is false as well.
  Future<int> removeManyFromCollection(
    List<AggregatedItem> items, {
    required bool Function() goesOn,
    required bool Function() sameAccount,
    required ValueChanged<int> onProgress,
  }) async {
    if (_item?.type != 'BoxSet') return 0;
    // A server that takes one title per request stops at the first it
    // refuses, without saying which, so there they go one by one. Elsewhere
    // an id per title makes a long collection too long for one request.
    final size = _client.features.removesCollectionItemsTogether
        ? _collectionPageSize
        : 1;
    final refused = <String>{};
    final before = _removed.length;
    var done = 0;
    _removalsSent++;
    _removalsRunning++;
    try {
      for (final batch in items.slices(size)) {
        if (!goesOn() || !sameAccount()) break;
        final ids = [for (final item in batch) item.id];
        try {
          await _client.itemsApi.removeFromCollection(itemId, ids);
          if (!sameAccount()) return refused.length;
          _dropFromCollection({...ids});
          _tellRemoved(batch);
        } catch (_) {
          refused.addAll(ids);
        }
        onProgress(done += batch.length);
      }
    } finally {
      _removalsRunning--;
    }
    if (!sameAccount()) return refused.length;
    // An answer that got lost, or a title already taken out elsewhere, fails
    // too, and only the server knows it's gone.
    if (refused.isNotEmpty && await _syncCollectionItems()) {
      final left = _removed.skip(before).toSet();
      final gone = [
        for (final item in items)
          if (refused.contains(item.id) && left.contains(item.id)) item,
      ];
      if (gone.isNotEmpty && sameAccount()) _tellRemoved(gone);
      refused.removeAll(left);
    }
    if (_removed.length > before && sameAccount()) await _saveCollectionOrder();
    // With few loaded titles left the page may not scroll far enough to ask
    // for more, and with none there is no row to load more from.
    if (_collectionItems.length < _collectionPageSize && sameAccount()) {
      final more = loadMoreCollectionItems();
      if (_collectionItems.isEmpty) await more;
    }
    return refused.length;
  }

  void _tellRemoved(List<AggregatedItem> items) {
    ItemMembershipService.instance.notifyItemsRemovedFromCollection(
      items.first.serverId,
      itemId,
      [for (final item in items) item.id],
    );
    // This page already shows it.
    _collectionChangesSeen =
        ItemMembershipService.instance.collectionChanges.value;
  }

  Future<void> _saveCollectionOrder() async {
    // The order is still being put together, and is saved after that.
    if (_playlistIndexBuilding) return;
    final syncService = GetIt.instance<PluginSyncService>();
    final order = _customOrderIds;
    if (order == null || !syncService.collectionOrderSupported(_client)) return;
    try {
      await syncService.saveCustomCollectionOrder(_client, itemId, order);
    } catch (_) {}
  }

  /// Takes the members [ids] out of every list that carries them.
  void _dropFromCollection(Set<String> ids) {
    _removed.addAll(ids);

    // Both lists count how far into the collection they have read, and they
    // page independently in orders of their own. A cursor only steps back for
    // a hole that opened behind it: stepping one that sits ahead of the hole
    // would re-read an id the list already shows and repeat a card on the next
    // page. Where the items sit decides that, so it's taken before the splices
    // erase it.
    _collectionFetchedCount -= _collectionItems
        .where((entry) => ids.contains(entry.id))
        .length;
    _collectionItems = [
      for (final entry in _collectionItems)
        if (!ids.contains(entry.id)) entry,
    ];
    // The membership shrank for every list, wherever the cards were showing.
    if (_collectionTotalCount > 0) {
      _collectionTotalCount = max(0, _collectionTotalCount - ids.length);
      _collectionHasMore = _collectionFetchedCount < _collectionTotalCount;
    }
    _dropFromPlaylist(ids);
    notifyListeners();
  }

  /// Takes what left since [removed], a length of [_removed], out of an index
  /// that was read meanwhile and may still have it.
  void _dropRemovedSince(int removed) {
    if (_removed.length > removed) {
      _dropFromPlaylist(_removed.skip(removed).toSet());
    }
  }

  /// Takes the members [ids] out of the playlist and its orders, a show's
  /// episodes along with it unless they are members of their own.
  void _dropFromPlaylist(Set<String> ids) {
    final gone = {
      ...ids,
      for (final entry
          in _playlistIndexEntries ?? const <_PlaylistItemIndexEntry>[])
        if (!entry.isMember && ids.contains(entry.seriesId)) entry.id,
    };
    _playlistFetchedCount -=
        _flattenedIds?.take(_playlistFetchedCount).where(gone.contains).length ??
        0;
    _playlistItems = [
      for (final entry in _playlistItems)
        if (!gone.contains(entry.id)) entry,
    ];
    List<String>? without(List<String>? list) =>
        list?.where((id) => !gone.contains(id)).toList();
    _flattenedIds = without(_flattenedIds);
    // The drag order is user data, so it drops the ids too and saving it
    // pushes the shorter list. Leaving them in would put the titles back on
    // the next open.
    _customOrderIds = without(_customOrderIds);
    _playlistIndexEntries = _playlistIndexEntries
        ?.where((entry) => !gone.contains(entry.id))
        .toList();

    final remainingIds = _flattenedIds;
    if (remainingIds != null) {
      // The paged read returns at its guard once the cursor reaches the end,
      // so it never clears this itself.
      _playlistHasMore = _playlistFetchedCount < remainingIds.length;
    }
    if (gone.contains(_nextUp?.id)) _resolveNextUp();
  }

  /// Waits until no removal runs. The [_removalsSent] it returns has gone up
  /// by the time a read ends when another one started next to it.
  Future<int> _removalsSettled() async {
    while (_removalsRunning > 0 && !_isDisposed) {
      await Future<void>.delayed(const Duration(milliseconds: 30));
    }
    return _removalsSent;
  }

  /// Reads the loaded part of the collection again after one was changed
  /// elsewhere, with the page, its scroll and its focus left as they are.
  Future<void> syncCollectionIfChanged() async {
    final changes = ItemMembershipService.instance.collectionChanges.value;
    if (_item?.type != 'BoxSet' ||
        _isSeerrOnly ||
        _isCardCopy ||
        _state != ItemDetailState.ready ||
        _collectionChangesSeen == changes) {
      return;
    }
    _collectionChangesSeen = changes;
    final load = _collectionLoad;
    // Tried again on the next visit when it failed.
    if (!await _syncCollectionItems() && load == _collectionLoad) {
      _collectionChangesSeen = -1;
    }
  }

  Future<bool> _syncCollectionItems() async {
    final load = _collectionLoad;
    bool stale() => _isDisposed || load != _collectionLoad;
    // A page already on its way counts from the old list.
    while (_collectionPage != null || _collectionLoadingMore) {
      await (_collectionPage ??
          Future<void>.delayed(const Duration(milliseconds: 30)));
      if (stale()) return false;
    }
    _collectionLoadingMore = true;
    try {
      while (true) {
        final removals = await _removalsSettled();
        if (stale()) return false;
        final loaded = _collectionFetchedCount;
        final knownTotal = _collectionTotalCount;
        final items = <AggregatedItem>[];
        final before = {for (final item in _collectionItems) item.id};
        // The playlist has read on in an order of its own, so it can show
        // members the grid hasn't come to. A show is in it as its episodes.
        final gone = {
          ...before,
          for (final entry
              in _playlistIndexEntries ?? const <_PlaylistItemIndexEntry>[])
            ?(entry.isMember ? entry.id : entry.seriesId),
        };
        var reach = max(loaded, _collectionPageSize);
        var read = 0;
        int? total;
        var more = true;
        while (more && read < reach) {
          final page = await _readCollectionPage(
            read,
            min(_collectionPageSize, reach - read),
          );
          if (stale()) return false;
          items.addAll(page.items);
          gone.removeAll(page.ids);
          read += page.read;
          total = page.total;
          more = page.read > 0 && page.hasMore;
          // Titles that were added can push the ones already shown back.
          if (total != null && knownTotal > 0) {
            reach = max(reach, loaded + total - knownTotal);
          }
        }
        if (gone.isNotEmpty && (total == null ? more : read < total)) {
          // One that only moved past the loaded part hasn't left, and has to
          // keep its place in the user's own order.
          final rest = await _readCollectionPage(read, _indexScanLimit);
          if (stale()) return false;
          gone.removeAll(rest.ids);
          if (rest.hasMore) gone.clear();
        }
        if (removals != _removalsSent) continue;

        if (gone.isNotEmpty) _dropFromCollection(gone);
        _collectionItems = items;
        _collectionFetchedCount = read;
        _collectionTotalCount = total ?? 0;
        _collectionHasMore = more;
        _collectionPageStalled = false;
        notifyListeners();
        if (items.any((item) => !before.contains(item.id))) {
          unawaited(_extendPlaylistIndex());
          // One of them can be a title that was shown as missing.
          if (_missingCollectionItems.isNotEmpty || _missingItemsLoad != null) {
            unawaited(_loadBoxSetSeerrItems());
          }
        }
        return true;
      }
    } catch (_) {
      return false;
    } finally {
      if (!stale()) {
        _collectionLoadingMore = false;
        notifyListeners();
      }
    }
  }

  /// Goes over the collection again for the playlist after titles were added,
  /// with its sort and how far it was read left as they are. While the playlist
  /// is still being put together it waits for that.
  Future<void> _extendPlaylistIndex() async {
    if (_playlistIndexBuilding) {
      _playlistIndexOutdated = true;
      return;
    }
    if (_flattenedIds == null) return;
    final load = _collectionLoad;
    final removed = _removed.length;
    bool stale() => _isDisposed || load != _collectionLoad;
    final entries = await _scanPlaylistIndexEntries();
    if (entries == null || stale()) return;
    // A page already on its way counts from the old order.
    while (_playlistLoadingMore) {
      await Future<void>.delayed(const Duration(milliseconds: 30));
      if (stale()) return;
    }
    _playlistLoadingMore = true;
    _playlistIndexEntries = entries;
    _dropRemovedSince(removed);
    final custom = _customOrderIds;
    if (custom != null) _customOrderIds = _withNewMembers(custom);
    _rebuildFlattenedIds();
    try {
      late List<String> order;
      late List<String> ids;
      late Map<String, AggregatedItem> byId;
      do {
        order = _flattenedIds!;
        ids = order.take(max(_playlistFetchedCount, _playlistPageSize)).toList();
        byId = await _refetchItemsById(ids, _playlistPageSize);
        if (stale()) return;
        // Sorting, dragging or removing meanwhile put another order in place.
      } while (!identical(order, _flattenedIds));
      _playlistItems = [for (final id in ids) ?byId[id]];
      _playlistFetchedCount = ids.length;
      _playlistHasMore = ids.length < order.length;
      _resolveNextUp();
    } catch (_) {
    } finally {
      if (load == _collectionLoad) {
        _playlistLoadingMore = false;
        notifyListeners();
      }
    }
  }

  /// Fetches the first page of grid items.
  Future<void> _loadCollectionItems() async {
    final load = _collectionLoad;
    try {
      await _fetchCollectionPage();
    } catch (_) {}
    if (_isDisposed || load != _collectionLoad) return;
    _collectionLoaded = true;
    notifyListeners();
  }

  /// Fetches the next page of BoxSet top-level items for the **grid**.
  ///
  /// Grid and playlist are now independent.  This method only updates
  /// [_collectionItems]; playlist content is managed by [_buildPlaylistIndex]
  /// and [_fetchPlaylistPage].
  ///
  /// Returns how many members it read.
  Future<int> _fetchCollectionPage() {
    final fetch = _appendCollectionPage();
    late final Future<void> page;
    page = fetch.then<void>((_) {}, onError: (_) {}).whenComplete(() {
      if (identical(_collectionPage, page)) _collectionPage = null;
    });
    _collectionPage = page;
    return fetch;
  }

  Future<int> _appendCollectionPage() async {
    final load = _collectionLoad;
    final removals = await _removalsSettled();
    if (_isDisposed || load != _collectionLoad) return 0;
    final page = await _readCollectionPage(
      _collectionFetchedCount,
      _collectionPageSize,
    );
    if (_isDisposed || load != _collectionLoad) return 0;
    if (removals != _removalsSent) return _appendCollectionPage();
    if (page.total != null) _collectionTotalCount = page.total!;
    _collectionFetchedCount += page.read;
    _collectionHasMore = page.total != null
        ? _collectionFetchedCount < _collectionTotalCount
        : page.hasMore;
    _collectionItems = [..._collectionItems, ...page.items];
    if ((_playlistIndexEntries == null || _playlistIndexEntries!.isEmpty) &&
        !_playlistIndexBuilding &&
        !_playlistFallbackTriggered) {
      _playlistFallbackTriggered = true;
      _buildPlaylistIndex();
    }
    notifyListeners();
    return page.read;
  }

  /// Reads up to [limit] of the collection's own members from [start] on.
  /// [read] and [ids] have the ones the viewer may not see as well, since the
  /// next page starts after them.
  Future<
    ({
      List<AggregatedItem> items,
      Set<String> ids,
      int read,
      int? total,
      bool hasMore,
    })
  >
  _readCollectionPage(int start, int limit) async {
    // Deliberately not recursive and not filtered by type. The server returns
    // exactly the collection's own members this way, episodes included, where
    // a recursive read either drags in every episode of a member series or,
    // filtered, drops episode members and leaves the grid blank.
    final data = await _client.itemsApi.getItems(
      parentId: itemId,
      startIndex: start,
      limit: limit,
      fields: 'PrimaryImageAspectRatio,BasicSyncInfo,People',
    );
    final raw = (data['Items'] as List?) ?? [];
    final total = data['TotalRecordCount'] as int?;
    return (
      items: _mapItems(raw),
      ids: {for (final item in raw) '${item['Id']}'},
      read: raw.length,
      total: total,
      // A server that leaves the total out would otherwise strand the grid on
      // its first page, so a full page is taken to mean there is more behind
      // it.
      hasMore: total != null
          ? start + raw.length < total
          : raw.length == limit,
    );
  }

  /// Whether a collection's page slots in the titles the library lacks. A
  /// collection that's only in Seerr is nothing but those, so it shows them
  /// whatever the setting says.
  bool showsMissingCollectionItems(UserPreferences prefs) =>
      _isSeerrOnly || prefs.get(UserPreferences.seerrShowMissingCollectionItems);

  bool get _showMissingCollectionItems =>
      GetIt.instance<UserPreferences>().get(
        UserPreferences.seerrShowMissingCollectionItems,
      ) &&
      GetIt.instance<PluginSyncService>().seerrAvailable;

  /// Fills [missingCollectionItems] with the titles TMDB files under this box
  /// set's collection that the library lacks. The grid is paged, so the diff
  /// runs against the whole membership. Every title past the first page would
  /// otherwise come back as missing.
  Future<void> _loadBoxSetSeerrItems() async {
    final item = _item;
    if (item == null || item.type != 'BoxSet') return;
    if (!_showMissingCollectionItems) return;
    final load = _missingItemsLoad = Object();
    try {
      final repo = await GetIt.instance.getAsync<SeerrRepository>();
      await repo.ensureInitialized();
      final data = await _client.itemsApi.getItems(
        parentId: itemId,
        fields: 'ProviderIds',
      );
      final members = _mapItems((data['Items'] as List?) ?? []);
      final collectionId = await _resolveSeerrCollectionId(
        repo,
        boxSetTmdbId: item.tmdbId,
        members: members,
      );
      if (collectionId == null) return;
      final missing = await _fetchMissingCollectionItems(
        repo,
        collectionId,
        members,
      );
      if (_isDisposed || !identical(load, _missingItemsLoad)) return;
      _missingCollectionItems = missing;
      notifyListeners();
    } catch (_) {
    } finally {
      if (identical(load, _missingItemsLoad)) _missingItemsLoad = null;
    }
  }

  /// Seerr's missing-title pass for the parent collections, run after they
  /// are on screen so a slow Seerr server never holds the library rows back.
  /// [load] is the publication this pass belongs to, and a reload in the
  /// meantime makes the result stale, so it's dropped.
  Future<void> _loadMissingParentCollectionItems(
    List<ParentCollection> collections,
    int load,
  ) async {
    if (collections.isEmpty || !_showMissingCollectionItems) return;
    try {
      final repo = await GetIt.instance.getAsync<SeerrRepository>();
      await repo.ensureInitialized();
      for (final collection in collections) {
        if (!_isParentCollectionsLoadCurrent(load)) return;
        final collectionId = await _resolveSeerrCollectionId(
          repo,
          boxSetTmdbId: collection.boxSetItem.tmdbId,
          members: collection.items,
        );
        if (!_isParentCollectionsLoadCurrent(load)) return;
        if (collectionId == null) continue;
        final missing = await _fetchMissingCollectionItems(
          repo,
          collectionId,
          collection.items,
        );
        if (missing.isEmpty) continue;
        if (!_isParentCollectionsLoadCurrent(load)) return;
        _parentCollections = [
          for (final current in _parentCollections)
            current.id == collection.id
                ? current.withMissingItems(missing)
                : current,
        ];
        notifyListeners();
      }
    } catch (_) {}
  }

  /// TMDB's collection id for a set of library members: the box set's own
  /// TMDB id when the server scraped one, else the first movie member TMDB
  /// files under a collection. Movie and TV ids share no namespace on TMDB,
  /// so only movies are probed. A series id would resolve to a stranger.
  Future<int?> _resolveSeerrCollectionId(
    SeerrRepository repo, {
    required String? boxSetTmdbId,
    required List<AggregatedItem> members,
  }) async {
    final own = int.tryParse(boxSetTmdbId ?? '');
    if (own != null && own > 0) return own;
    // Movies only, because a series id would resolve to an unrelated film.
    // Capped, because a large hand-made set carries no shared collection and
    // would otherwise cost one request per member every time it's opened.
    const maxProbes = 8;
    final candidates = <int>[
      for (final member in members)
        if (member.type == 'Movie')
          if (int.tryParse(member.tmdbId ?? '') case final id? when id > 0)
            id,
    ].take(maxProbes).toList();
    const maxConcurrent = 4;
    for (var i = 0; i < candidates.length; i += maxConcurrent) {
      final batch = candidates.skip(i).take(maxConcurrent);
      final found = await Future.wait(
        batch.map((id) async {
          try {
            return (await repo.getMovieDetails(id)).collection?.id;
          } catch (_) {
            return null;
          }
        }),
      );
      for (final id in found) {
        if (id != null) return id;
      }
    }
    return null;
  }

  /// The collection's parts the library lacks, or nothing when the collection
  /// doesn't actually describe these members. A hand-made box set of
  /// unrelated films would otherwise adopt whichever franchise its first
  /// member happens to belong to.
  Future<List<AggregatedItem>> _fetchMissingCollectionItems(
    SeerrRepository repo,
    int collectionId,
    List<AggregatedItem> members,
  ) async {
    final collection = await repo.getCollectionDetails(collectionId);
    final memberTmdbIds = <String>{
      for (final member in members)
        if (member.tmdbId case final id?) id,
    };
    final movieCount = members.where((m) => m.type == 'Movie').length;
    final overlap = collection.parts
        .where((part) => memberTmdbIds.contains(part.id.toString()))
        .length;
    if (!seerrCollectionFits(overlap: overlap, movieCount: movieCount)) {
      return const [];
    }
    return seerrMissingCollectionItems(
      parts: collection.parts,
      libraryTmdbIds: memberTmdbIds,
      blockNsfw: GetIt.instance<SeerrPreferences>().blockNsfw,
    );
  }

  /// Puts [_flattenedIds] in place, either from a saved order or by scanning
  /// the collection, then starts the first page.
  Future<void> _buildPlaylistIndex() async {
    _playlistIndexBuilding = true;
    final removed = _removed.length;
    notifyListeners();

    try {
      // A saved order still needs the scan to find members added since it was
      // saved. They go on the end in release order so they aren't lost.
      final syncService = GetIt.instance<PluginSyncService>();
      if (syncService.collectionOrderSupported(_client)) {
        try {
          final customOrder = await syncService.fetchCustomCollectionOrder(
            _client,
            itemId,
          );
          if (customOrder != null && customOrder.isNotEmpty) {
            _customOrderIds = customOrder;
            await _ensurePlaylistIndexEntries();
            _flattenedIds = _withNewMembers(customOrder);
            _customOrderIds = _flattenedIds;
            _collectionSort = CollectionSortOption.custom;
          }
        } catch (_) {}
      }

      if (_flattenedIds == null) {
        await _ensurePlaylistIndexEntries();
        _collectionSort = CollectionSortOption.server;
        _rebuildFlattenedIds();
      }

      _dropRemovedSince(removed);
      _resetPlaylistPaging();
    } catch (_) {}

    _playlistIndexBuilding = false;
    notifyListeners();
    if (_removed.length > removed) unawaited(_saveCollectionOrder());

    await loadMorePlaylistItems();
    if (_playlistIndexOutdated && !_playlistIndexBuilding) {
      _playlistIndexOutdated = false;
      await _extendPlaylistIndex();
    }
  }

  /// The saved [order] with the members it doesn't have yet on the end, in
  /// release order.
  List<String> _withNewMembers(List<String> order) {
    final ordered = order.toSet();
    final remaining = (_playlistIndexEntries ?? [])
        .where((e) => !ordered.contains(e.id))
        .toList()
      ..sort(_PlaylistItemIndexEntry.compareReleaseAscending);
    return {...order, for (final entry in remaining) entry.id}.toList();
  }

  /// Walks the collection once to build [_playlistIndexEntries], the id and
  /// sort key of every playable item in it. Does nothing if they already exist.
  ///
  /// Only the keys are kept. The items themselves are read a page at a time by
  /// [_fetchPlaylistPage], so a collection of any size settles at a few KB.
  Future<void> _ensurePlaylistIndexEntries() async {
    if (_playlistIndexEntries != null) return;
    _playlistIndexEntries = await _scanPlaylistIndexEntries();
    if (_playlistIndexEntries == null || _playlistIndexEntries!.isEmpty) {
      if (_collectionItems.isNotEmpty) {
        final seenIds = <String>{};
        _playlistIndexEntries = _collectionItems
            .where((i) => _playableTypes.contains(i.type) && seenIds.add(i.id))
            .map(
              (i) => _PlaylistItemIndexEntry(
                id: i.id,
                name: i.name,
                premiereDate: i.premiereDate,
                productionYear: i.productionYear,
              ),
            )
            .toList();
      }
    }
  }

  /// Null when the collection couldn't be read.
  Future<List<_PlaylistItemIndexEntry>?> _scanPlaylistIndexEntries() async {
    try {
      // Deliberately not recursive. The scan reads the collection's own members
      // and then asks each series for its episodes below, so walking the tree
      // here would spend the limit on episodes that arrive twice.
      final allData = await _client.itemsApi.getItems(
        parentId: itemId,
        limit: _indexScanLimit,
        fields: 'BasicSyncInfo',
      );
      final allTopLevel = _mapItems((allData['Items'] as List?) ?? []);

      final seriesItems = allTopLevel.where((i) => i.type == 'Series').toList();
      final episodesBySeries = <String, List<AggregatedItem>>{};

      // A batch at a time. One request per series all at once would open as
      // many sockets as the collection has shows.
      for (var i = 0; i < seriesItems.length; i += _indexScanBatchSize) {
        final end = i + _indexScanBatchSize;
        final batch = seriesItems.sublist(
          i,
          end < seriesItems.length ? end : seriesItems.length,
        );
        final episodeLists = await Future.wait(
          batch.map((series) async {
            try {
              final epData = await _client.itemsApi.getEpisodes(series.id);
              return _mapItems(
                (epData['Items'] as List?) ?? [],
                fallbackRating: _item?.officialRating,
              );
            } catch (_) {
              return const <AggregatedItem>[];
            }
          }),
        );
        for (var j = 0; j < batch.length; j++) {
          episodesBySeries[batch[j].id] = episodeLists[j];
        }
      }

      // Each series' episodes take its place, so the server's order holds.
      final flat = [
        for (final item in allTopLevel)
          if (item.type == 'Series')
            ...?episodesBySeries[item.id]
          else if (_playableTypes.contains(item.type))
            item,
      ];

      final members = {for (final item in allTopLevel) item.id};
      final seenIds = <String>{};
      final uniqueFlat = [
        for (final item in flat)
          if (seenIds.add(item.id)) item,
      ];

      return uniqueFlat
          .map(
            (i) => _PlaylistItemIndexEntry(
              id: i.id,
              name: i.name,
              premiereDate: i.premiereDate,
              productionYear: i.productionYear,
              seriesId: i.seriesId,
              isMember: members.contains(i.id),
            ),
          )
          .toList();
    } catch (_) {
      return null;
    }
  }

  /// Reads the next run of ids into [_playlistItems].
  ///
  /// Progress is counted in index positions rather than items returned, so an
  /// id the server no longer knows about can't stall the list.
  Future<void> _fetchPlaylistPage() async {
    final ids = _flattenedIds;
    if (ids == null || _playlistFetchedCount >= ids.length) return;

    final end = (_playlistFetchedCount + _playlistPageSize).clamp(
      0,
      ids.length,
    );
    final batch = ids.sublist(_playlistFetchedCount, end);

    final data = await _client.itemsApi.getItems(
      ids: batch,
      fields: 'PrimaryImageAspectRatio,BasicSyncInfo,People,Overview',
    );
    // Sorting, dragging or removing meanwhile put another order in place.
    if (!identical(ids, _flattenedIds)) return _fetchPlaylistPage();
    final items = _mapItems((data['Items'] as List?) ?? []);

    // The by-id endpoint answers in whatever order it likes.
    final orderMap = {for (var i = 0; i < batch.length; i++) batch[i]: i};
    items.sort(
      (a, b) => (orderMap[a.id] ?? batch.length)
          .compareTo(orderMap[b.id] ?? batch.length),
    );

    _playlistFetchedCount += batch.length;
    _playlistHasMore = _playlistFetchedCount < ids.length;

    _playlistItems = [..._playlistItems, ...items];

    _resolveNextUp();
    notifyListeners();
  }

  /// Picks the first unwatched item, or the first item once the whole
  /// collection has been watched.
  ///
  /// Only the loaded head is visible here, so a watched head with pages still
  /// to come is left alone. Wrapping to the start then would point at item one
  /// while the next unseen one is further down.
  void _resolveNextUp() {
    if (_playlistItems.isEmpty) {
      _nextUp = null;
      return;
    }
    final unwatched = _playlistItems
        .where((item) => item.rawData['UserData']?['Played'] != true)
        .firstOrNull;
    if (unwatched != null) {
      _nextUp = unwatched;
    } else if (!_playlistHasMore) {
      _nextUp = _playlistItems.first;
    }
  }

  /// Called by the UI scroll listener to load the next grid page.
  Future<void> loadMoreCollectionItems() async {
    if (_isDisposed || _collectionLoadingMore || !_collectionHasMore) return;
    final load = _collectionLoad;
    var read = 0;
    _collectionLoadingMore = true;
    notifyListeners();
    try {
      read = await _fetchCollectionPage();
    } catch (_) {}
    if (_isDisposed || load != _collectionLoad) return;
    _collectionPageStalled = read == 0;
    _collectionLoadingMore = false;
    notifyListeners();
  }

  /// A failed or empty page leaves the loaded cards available to browse.
  /// Only an explicit request for more can retry that page.
  bool get collectionPagesPending => _collectionHasMore && !_collectionPageStalled;

  Future<void> loadAllCollectionItems() async {
    final load = _collectionLoad;
    while (load == _collectionLoad &&
        collectionPagesPending &&
        !_collectionLoadingMore &&
        !_isDisposed) {
      await loadMoreCollectionItems();
    }
  }

  /// Called by the UI scroll listener to load the next playlist page.
  Future<void> loadMorePlaylistItems() async {
    if (_playlistLoadingMore || !_playlistHasMore || _playlistIndexBuilding) {
      return;
    }
    _playlistLoadingMore = true;
    notifyListeners();
    try {
      await _fetchPlaylistPage();
    } catch (_) {}
    _playlistLoadingMore = false;
    notifyListeners();
  }

  /// Refreshes the already loaded BoxSet collection cards without resetting
  /// pagination, scroll position, focus or the detail screen state.
  ///
  /// Used after an item mutation (watched/favorite/etc.). Only the items that
  /// are currently loaded are hydrated again from the server.
  Future<void> refreshCollectionItems() async {
    if (_collectionItems.isEmpty) {
      return;
    }

    final ids = _collectionItems
        .map((item) => item.id)
        .where((id) => id.isNotEmpty)
        .toList(growable: false);

    if (ids.isEmpty) {
      return;
    }

    try {
      final refreshedById = await _refetchItemsById(ids, _collectionPageSize);

      if (refreshedById.isEmpty) {
        return;
      }

      _collectionItems = _collectionItems
          .map((item) => refreshedById[item.id] ?? item)
          .toList(growable: false);

      notifyListeners();
    } catch (_) {}
  }

  /// Re-reads [ids] a page at a time. One request carrying every loaded id
  /// builds a query string long enough for the server to reject.
  Future<Map<String, AggregatedItem>> _refetchItemsById(
    List<String> ids,
    int pageSize,
  ) async {
    final refreshedById = <String, AggregatedItem>{};

    for (var start = 0; start < ids.length; start += pageSize) {
      final end = start + pageSize;
      final data = await _client.itemsApi.getItems(
        ids: ids.sublist(start, end > ids.length ? ids.length : end),
        fields: 'PrimaryImageAspectRatio,BasicSyncInfo,People,Overview',
      );

      for (final item in _mapItems((data['Items'] as List?) ?? const [])) {
        refreshedById[item.id] = item;
      }
    }

    return refreshedById;
  }

  /// Refreshes the already loaded BoxSet playlist cards without rebuilding the
  /// playlist index or resetting pagination.
  ///
  /// This keeps the active sort, loaded page count, focus and horizontal scroll
  /// completely intact while updating UserData such as watched/progress state.
  Future<void> refreshPlaylistItems() async {
    if (_playlistItems.isEmpty) {
      return;
    }

    final ids = _playlistItems
        .map((item) => item.id)
        .where((id) => id.isNotEmpty)
        .toList(growable: false);

    if (ids.isEmpty) {
      return;
    }

    try {
      final refreshedById = await _refetchItemsById(ids, _playlistPageSize);

      if (refreshedById.isEmpty) {
        return;
      }

      _playlistItems = _playlistItems
          .map((item) => refreshedById[item.id] ?? item)
          .toList(growable: false);

      _resolveNextUp();

      notifyListeners();
    } catch (_) {}
  }

  bool _isParentCollectionsLoadCurrent(int load) =>
      !_isDisposed && load == _parentCollectionsLoad;

  /// Loads membership only for a detail layout that draws the collections row.
  /// The scan can run to hundreds of requests, so it yields to the page's own.
  Future<void> loadParentCollections() =>
      runAsBackgroundRequests(_loadParentCollections);

  Future<void> _loadParentCollections() async {
    final item = _item;
    // Waits for the full item, so the card copy doesn't start a scan that
    // competes with getItem.
    if (_isDisposed ||
        _state != ItemDetailState.ready ||
        _isCardCopy ||
        _parentCollectionsRequested ||
        item == null ||
        isSeerrOnly ||
        !const {'Series', 'Movie', 'Trailer', 'Video'}.contains(item.type)) {
      return;
    }
    _parentCollectionsRequested = true;
    final load = _parentCollectionsLoad;

    try {
      final (linked, folders) = await (
        _findParentCollectionsOnServer(item.id).catchError(
          (_) => <String, ({String name, Map<String, dynamic> rawData})>{},
        ),
        _findParentCollectionsByAncestors(item.id, load),
      ).wait;
      if (!_isParentCollectionsLoadCurrent(load) || folders == null) return;
      final boxSetInfo = {
        ...folders,
        ...linked ??
            await _findParentCollectionsByScanningBoxSets(item.id, load),
      };
      if (!_isParentCollectionsLoadCurrent(load)) return;
      if (boxSetInfo.isEmpty) return;

      // Keep collections in a stable order so the rows don't shuffle around
      // between opens.
      final entries = boxSetInfo.entries.toList();
      final ordered = List<ParentCollection?>.filled(entries.length, null);
      final fetchFutures = <Future<void>>[];

      for (var i = 0; i < entries.length; i++) {
        final index = i;
        final boxSetId = entries[i].key;
        final info = entries[i].value;

        fetchFutures.add(() async {
          // Not recursive and not filtered, same as the collection grid, so a
          // collection made of episodes still shows its members here.
          final data = await _client.itemsApi.getItems(
            parentId: boxSetId,
            sortBy: 'PremiereDate,SortName',
            sortOrder: 'Ascending',
            fields: 'PrimaryImageAspectRatio,BasicSyncInfo,ProviderIds',
          );

          final items = (data['Items'] as List?) ?? [];
          ordered[index] = ParentCollection(
            id: boxSetId,
            name: info.name,
            boxSetItem: AggregatedItem(
              id: boxSetId,
              serverId: item.serverId,
              rawData: info.rawData,
            ),
            items: _sortCollectionByReleaseOrder(_mapItems(items)),
          );
        }());
      }
      await Future.wait(fetchFutures);
      if (!_isParentCollectionsLoadCurrent(load)) return;

      final collections = ordered.whereType<ParentCollection>().toList();

      _parentCollections = collections;

      notifyListeners();
      unawaited(_loadMissingParentCollectionItems(collections, load));
    } catch (_) {}
  }

  /// The item's collections from the server, or null where it can't list them.
  Future<Map<String, ({String name, Map<String, dynamic> rawData})>?>
  _findParentCollectionsOnServer(String itemId) async {
    final api = _client.itemsApi;
    if (api is! ItemCollectionsApi) return null;
    final serverId = _serverId;
    final server =
        serverId != null && GetIt.instance.isRegistered<ServerRepository>()
        ? GetIt.instance<ServerRepository>().getServer(serverId)
        : null;
    if (server != null &&
        !FeatureDetector(
          serverType: server.serverType,
          serverVersion: server.version,
        ).supportsItemCollections) {
      return null;
    }
    final collections = await (api as ItemCollectionsApi).getItemCollections(
      itemId,
      fields: 'BasicSyncInfo,PrimaryImageAspectRatio,ImageTags,ProviderIds',
    );
    if (collections == null) return null;
    return {
      for (final collection in collections)
        if (collection['IsSmart'] != true)
          if (collection['Id']?.toString() case final id? when id.isNotEmpty)
            id: (name: collection['Name']?.toString() ?? '', rawData: collection),
    };
  }

  /// Collections the item sits in as a folder, such as a `[boxset]` folder.
  Future<Map<String, ({String name, Map<String, dynamic> rawData})>?>
  _findParentCollectionsByAncestors(String itemId, int load) async {
    final Map<String, ({String name, Map<String, dynamic> rawData})> boxSetInfo = {};
    final ancestors = await _client.itemsApi.getAncestors(itemId);
    if (!_isParentCollectionsLoadCurrent(load)) return null;
    for (final ancestor in ancestors) {
      if (ancestor['Type'] == 'BoxSet' && ancestor['IsSmart'] != true) {
        final boxSetId = ancestor['Id']?.toString();
        final name = ancestor['Name']?.toString();
        if (boxSetId != null && boxSetId.isNotEmpty && name != null) {
          final isMember = await _boxSetContainsItem(boxSetId, itemId);
          if (!_isParentCollectionsLoadCurrent(load)) return null;
          if (isMember && !boxSetInfo.containsKey(boxSetId)) {
            boxSetInfo[boxSetId] = (
              name: name,
              rawData: Map<String, dynamic>.from(ancestor),
            );
          }
        }
      }
    }

    return boxSetInfo;
  }

  Future<bool> _boxSetContainsItem(String boxSetId, String itemId) async {
    try {
      // Membership is a direct-children question. Walking the tree would report
      // an episode as belonging to whatever collection holds its series, and
      // hand back every episode in the collection to answer it.
      final membership = await _client.itemsApi.getItems(
        parentId: boxSetId,
        fields: 'BasicSyncInfo',
      );
      final members = (membership['Items'] as List?) ?? const [];
      return members.whereType<Map>().any((entry) {
        final map = entry.cast<String, dynamic>();
        return map['Id'] == itemId;
      });
    } catch (_) {
      return false;
    }
  }

  Future<Map<String, ({String name, Map<String, dynamic> rawData})>>
  _findParentCollectionsByScanningBoxSets(String itemId, int load) async {
    final Map<String, ({String name, Map<String, dynamic> rawData})> result = {};
    try {
      const pageSize = 200;
      var startIndex = 0;

      while (_isParentCollectionsLoadCurrent(load)) {
        final data = await _client.itemsApi.getItems(
          includeItemTypes: ['BoxSet'],
          recursive: true,
          sortBy: 'SortName',
          fields: 'BasicSyncInfo,PrimaryImageAspectRatio,ImageTags,ProviderIds',
          startIndex: startIndex,
          limit: pageSize,
          enableTotalRecordCount: true,
        );
        if (!_isParentCollectionsLoadCurrent(load)) break;
        final boxSets = (data['Items'] as List?) ?? const [];
        if (boxSets.isEmpty) {
          break;
        }

        final candidates = <({String id, String name, Map<String, dynamic> rawData})>[];
        for (final raw in boxSets.whereType<Map>()) {
          final boxSet = raw.cast<String, dynamic>();
          if (boxSet['IsSmart'] == true) continue;
          final boxSetId = boxSet['Id']?.toString();
          final boxSetName = boxSet['Name']?.toString();
          if (boxSetId == null || boxSetId.isEmpty || boxSetName == null) {
            continue;
          }
          candidates.add((id: boxSetId, name: boxSetName, rawData: boxSet));
        }

        // Leave room in the request queue for the page's other data.
        const maxConcurrent = 3;
        for (var i = 0; i < candidates.length; i += maxConcurrent) {
          if (!_isParentCollectionsLoadCurrent(load)) break;
          final batch = candidates.skip(i).take(maxConcurrent);
          await Future.wait(batch.map((candidate) async {
            final membership = await _client.itemsApi.getItems(
              parentId: candidate.id,
              fields: 'BasicSyncInfo',
            );
            final members = (membership['Items'] as List?) ?? const [];
            final hasItem = members.whereType<Map>().any((entry) {
              final map = entry.cast<String, dynamic>();
              return map['Id'] == itemId;
            });
            if (hasItem) {
              result[candidate.id] = (
                name: candidate.name,
                rawData: candidate.rawData,
              );
            }
          }));
        }

        if (boxSets.length < pageSize) {
          break;
        }
        startIndex += boxSets.length;
      }
    } catch (_) {}

    return result;
  }

  List<AggregatedItem> _sortCollectionByReleaseOrder(
    List<AggregatedItem> items,
  ) {
    final sorted = List<AggregatedItem>.from(items);
    sorted.sort((a, b) {
      final aDate = a.premiereDate;
      final bDate = b.premiereDate;
      if (aDate != null && bDate != null) {
        final byDate = aDate.compareTo(bDate);
        if (byDate != 0) {
          return byDate;
        }
      } else if (aDate != null) {
        return -1;
      } else if (bDate != null) {
        return 1;
      }

      final aYear = a.productionYear;
      final bYear = b.productionYear;
      if (aYear != null && bYear != null) {
        final byYear = aYear.compareTo(bYear);
        if (byYear != 0) {
          return byYear;
        }
      } else if (aYear != null) {
        return -1;
      } else if (bYear != null) {
        return 1;
      }

      return a.name.toLowerCase().compareTo(b.name.toLowerCase());
    });
    return sorted;
  }

  Future<void> _loadFeatures() async {
    final parts = _loadAdditionalParts();
    try {
      final items = await _client.itemsApi.getSpecialFeatures(itemId);
      final mapped = _mapItems(items).where((item) => item.id != itemId).toList()
        ..sort(compareByNumber);
      _features = [
        ...await parts,
        ...mapped,
      ];
      notifyListeners();
    } catch (_) {
      _features = await parts;
      notifyListeners();
    }
  }

  // A movie split across files, like DVD1 and DVD2, lists the other files as
  // its parts. They're tagged so the extras rows give them their own heading.
  Future<List<AggregatedItem>> _loadAdditionalParts() async {
    if ((_item?.partCount ?? 1) < 2) return const [];
    try {
      final parts = await _client.itemsApi.getAdditionalParts(itemId);
      return _mapItems([
        for (final part in parts) {...part, '__moonfinAdditionalPart': true},
      ]);
    } catch (_) {
      return const [];
    }
  }

  Future<void> _loadFilmography() async {
    try {
      final localId = _localPersonId ?? (itemId.startsWith('tmdb:') ? null : itemId);
      if (localId == null) {
        _filmography = const [];
        notifyListeners();
        return;
      }
      final data = await _client.itemsApi.getItems(
        personIds: [localId],
        includeItemTypes: ['Movie', 'Series', 'MusicVideo', 'Episode'],
        sortBy: 'PremiereDate',
        sortOrder: 'Descending',
        recursive: true,
        limit: 100,
        // Overview for the guest episode cards, which have no hero to say it.
        fields: 'PrimaryImageAspectRatio,BasicSyncInfo,People,Overview',
        enableTotalRecordCount: false,
      );
      final items = (data['Items'] as List?) ?? [];
      // The cards don't know whose page they're on, so each title carries
      // the role for its subtitle and lets go of the rest of the cast.
      _filmography = [
        for (final item in _mapItems(items))
          AggregatedItem(
            id: item.id,
            serverId: item.serverId,
            rawData: {
              ...item.rawData,
              '__moonfinPersonRole': item.roleOf(localId),
            }..remove('People'),
          ),
      ];
      notifyListeners();
    } catch (_) {}
  }

  Future<void> _loadPersonAccounts() async {
    final tmdbId = _item?.tmdbId;
    if (tmdbId == null || tmdbId.isEmpty) return;
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<PluginSyncService>() ||
        !getIt<PluginSyncService>().tmdbPersonLinksAvailable ||
        !DetailSection.personLinks.isOffered ||
        !DetailSectionVisibility.of(
          getIt<UserPreferences>(),
        ).shows(DetailSection.personLinks)) {
      return;
    }
    final accounts = await _tmdbRepository.getPersonAccounts(tmdbId);
    if (accounts == null) return;
    _personAccounts = accounts;
    notifyListeners();
  }

  Future<void> _loadReviews() async {
    final item = _item;
    final tmdbId = item?.tmdbId;
    if (item == null || tmdbId == null || tmdbId.isEmpty) return;
    if (!DetailSection.reviews.isOffered ||
        !DetailSectionVisibility.of(
          GetIt.instance<UserPreferences>(),
        ).shows(DetailSection.reviews)) {
      return;
    }
    final reviews = await _tmdbRepository.getReviews(
      tmdbId: tmdbId,
      type: item.type == 'Series' ? 'tv' : 'movie',
      language: currentAppLocale().toLanguageTag(),
    );
    if (reviews == null || reviews.isEmpty || _item?.id != item.id) return;
    _reviews = reviews;
    notifyListeners();
  }

  Future<void> _loadSimilar() async {
    try {
      var item = _item;
      // A season has no likeness of its own, so it takes its show's.
      final seriesId = item?.type == 'Season' ? item?.seriesId : null;
      if (seriesId != null) {
        try {
          item = AggregatedItem(
            id: seriesId,
            serverId: _serverId ?? _client.baseUrl,
            rawData: await _client.itemsApi.getItem(seriesId),
          );
        } catch (_) {}
      }
      final similarId = seriesId ?? itemId;
      if (item != null && (item.type == 'Movie' || item.type == 'Series')) {
        try {
          final prefs = GetIt.instance<UserPreferences>();
          final sourceSetting = similarItemsSource(
            setting: prefs.get(UserPreferences.recommendationSystemSource),
            kidsMode: prefs.get(UserPreferences.kidsModeEnabled),
            serverType: _client.serverType,
          );

          if (sourceSetting == RecommendationSystemSource.server) {
            _similar = await _serverSimilar(similarId);
            _similarSource = SimilarSource.jellyfin;
            return;
          }

          if (sourceSetting == RecommendationSystemSource.hybrid) {
            final picks = await Future.wait([
              _serverSimilar(similarId).catchError((_) => <AggregatedItem>[]),
              _moonfinSimilar(item).catchError((_) => <AggregatedItem>[]),
            ]);
            final merged = mergeRecommendations(picks[0], picks[1], _similarLimit);
            if (merged.isNotEmpty) {
              _similar = merged;
              _similarSource = SimilarSource.moonfin;
              return;
            }
          } else if (sourceSetting == RecommendationSystemSource.local) {
            final recommended = await _moonfinSimilar(item);
            if (recommended.isNotEmpty) {
              _similar = recommended;
              _similarSource = SimilarSource.moonfin;
              return;
            }
          } else {
            final recommended = await GetIt.instance<RowDataSource>()
                .getRecommendations(
                  serverId: _serverId ?? _client.baseUrl,
                  baseItem: item,
                  isLocal: false,
                  limit: _similarLimit,
                  includeWatched: true,
                );
            // An empty list, such as the online source without Seerr set up,
            // falls through to the server's similar items below.
            if (recommended.isNotEmpty) {
              _similar = recommended;
              _similarSource = SimilarSource.tmdb;
              return;
            }
          }
        } catch (e) {
          debugPrint('[ItemDetailViewModel] Custom recommendation system failed: $e');
        }
      }

      try {
        final data = await _client.itemsApi.getSimilarItems(
          similarId,
          limit: _similarLimit,
        );
        final items = (data['Items'] as List?) ?? [];
        _similar = _mapItems(items);
        _similarSource = SimilarSource.jellyfin;
      } catch (_) {}
    } finally {
      _similarInitialLoadComplete = true;
      notifyListeners();
    }
  }

  /// The server's own similar items, without Moonfin's plugin standing in.
  Future<List<AggregatedItem>> _serverSimilar(String id) async {
    final data = await _client.itemsApi.getSimilarItems(
      id,
      limit: _similarLimit,
      bypass: 'moonfin',
    );
    return _mapItems((data['Items'] as List?) ?? []);
  }

  /// Moonfin Recommends: Moonbase scores the library when it says it can, and
  /// otherwise this device does.
  Future<List<AggregatedItem>> _moonfinSimilar(AggregatedItem item) async {
    if (GetIt.instance.isRegistered<PluginSyncService>()) {
      final pluginSync = GetIt.instance<PluginSyncService>();
      if (pluginSync.recommendationsSupported) {
        try {
          final data = await pluginSync.fetchSimilarItems(
            _client,
            item.id,
            limit: _similarLimit,
          );
          final items = (data?['Items'] as List?) ?? [];
          if (items.isNotEmpty) return _mapItems(items);
        } catch (e) {
          debugPrint('[ItemDetailViewModel] Moonbase server recommendation failed, falling back to local: $e');
        }
      }
    }
    return GetIt.instance<RowDataSource>().getRecommendations(
      serverId: _serverId ?? _client.baseUrl,
      baseItem: item,
      isLocal: true,
      limit: _similarLimit,
      includeWatched: true,
    );
  }

  Future<void> _loadRatings() async {
    final item = _item;
    if (item == null) return;

    if (item.type == 'Episode') {
      if (!GetIt.instance<UserPreferences>().canFetchEpisodeRatings) return;

      final seriesId = item.seriesId;
      final season = item.parentIndexNumber;
      final episode = item.indexNumber;

      if (seriesId != null && season != null && episode != null) {
        try {
          final seriesData = await _client.itemsApi.getItem(seriesId);
          final seriesTmdbId = (seriesData['ProviderIds'] as Map?)?['Tmdb']?.toString();
          if (seriesTmdbId != null && seriesTmdbId.isNotEmpty) {
            final rating = await _tmdbRepository.getEpisodeRating(
              tmdbId: seriesTmdbId,
              season: season,
              episode: episode,
            );
            if (rating != null && rating > 0) {
              _ratings = {'tmdb_episode': rating};
              notifyListeners();
            }
          }
        } catch (_) {}
      }
      return;
    }

    if (!GetIt.instance<UserPreferences>()
        .get(UserPreferences.enableAdditionalRatings)) {
      return;
    }

    final tmdbId = item.tmdbId;
    if (tmdbId == null) return;
    final mediaType = item.type ?? 'Movie';

    try {
      final result = await _mdbListRepository.getRatings(
        tmdbId: tmdbId,
        mediaType: mediaType,
      );
      if (result != null && result.isNotEmpty) {
        _ratings = result;
        notifyListeners();
      }
    } catch (_) {}
  }

  Future<void> _loadUpcomingEpisode() async {
    final item = _item;
    if (item == null || item.type != 'Series') return;
    try {
      if (!GetIt.instance.isRegistered<UpcomingEpisodeService>()) return;
      final service = GetIt.instance<UpcomingEpisodeService>();
      final cached = service.getCached(item.id);
      if (cached != null) {
        _upcomingEpisode = cached;
        notifyListeners();
        return;
      }
      final episode = await service.resolveUpcomingEpisode(
        seriesId: item.id,
        providerIds: item.providerIds,
      );
      if (_isDisposed) return;
      if (episode != null && !episode.hasAired) {
        _upcomingEpisode = episode;
        notifyListeners();
      }
    } catch (e) {
      debugPrint('[ItemDetailViewModel] Upcoming episode resolution failed: $e');
    }
  }

  Future<void> toggleFavorite() async {
    final item = seriesFeaturedBook ?? _item;
    if (item == null) return;
    final newState = !item.isFavorite;
    _applyOptimisticUpdate({'IsFavorite': newState});
    try {
      await _mutations.setFavorite(_mutationId, isFavorite: newState);
      await _reload();
    } catch (_) {
      _applyOptimisticUpdate({'IsFavorite': !newState});
    }
  }

  Future<void> togglePlayed() async {
    final item = seriesFeaturedBook ?? _item;
    if (item == null) return;
    final newState = !item.isPlayed;
    _applyOptimisticUpdate({'Played': newState});
    try {
      await _mutations.setPlayed(_mutationId, isPlayed: newState);
      await _reload();
      // The server marks every episode underneath too, but only this id was
      // published, so read the episodes and seasons back rather than wait
      // for the socket to report each of them.
      final type = _item?.type;
      if (type == 'Series' || type == 'Season') {
        _userDataStale = true;
        await syncUserDataIfStale();
      }
    } catch (_) {
      _applyOptimisticUpdate({'Played': !newState});
    }
  }

  Future<void> setThumbRating(bool likes) async {
    return _mutateRating(
      {'Likes': likes},
      () => _mutations.setRating(_mutationId, likes: likes),
    );
  }

  Future<void> setNumericRating(double rating) async {
    if (!rating.isFinite || rating < 0 || rating > 10) {
      throw ArgumentError.value(rating, 'rating', 'must be between 0 and 10');
    }
    return _mutateRating(
      {
        'Rating': rating,
        'Likes': rating >= AggregatedItem.likedRatingThreshold,
      },
      () => _mutations.setNumericRating(_mutationId, rating: rating),
    );
  }

  Future<void> clearRating() async {
    return _mutateRating(
      {'Rating': null, 'Likes': null},
      () => _mutations.clearRating(_mutationId),
    );
  }

  Future<void> _mutateRating(
    Map<String, dynamic> userDataPatch,
    Future<void> Function() mutation,
  ) async {
    if (_isRatingMutationInProgress) return;
    final previousUserData = _copyUserData();
    _isRatingMutationInProgress = true;
    try {
      _applyOptimisticUpdate(userDataPatch);
      await mutation();
      await _reload();
    } catch (_) {
      _restoreUserData(previousUserData);
      rethrow;
    } finally {
      _isRatingMutationInProgress = false;
      notifyListeners();
    }
  }

  Map<String, dynamic>? _copyUserData() {
    final userData = _item?.rawData['UserData'];
    return userData is Map ? Map<String, dynamic>.from(userData) : null;
  }

  void _restoreUserData(Map<String, dynamic>? userData) {
    final item = _item;
    if (item == null) return;
    final updatedRaw = Map<String, dynamic>.from(item.rawData);
    if (userData == null) {
      updatedRaw.remove('UserData');
    } else {
      updatedRaw['UserData'] = userData;
    }
    _item = AggregatedItem(
      id: item.id,
      serverId: item.serverId,
      rawData: updatedRaw,
    );
    notifyListeners();
  }

  void _applyOptimisticUpdate(Map<String, dynamic> userDataPatch) {
    final item = _item;
    if (item == null) return;
    final updatedRaw = Map<String, dynamic>.from(item.rawData);
    final userData = Map<String, dynamic>.from(
      (updatedRaw['UserData'] as Map?) ?? {},
    );
    userData.addAll(userDataPatch);
    updatedRaw['UserData'] = userData;
    _item = AggregatedItem(
      id: item.id,
      serverId: item.serverId,
      rawData: updatedRaw,
    );
    notifyListeners();
  }

  Future<void> _reload() async {
    if (_isBookSeries) return;
    try {
      final data = await _client.itemsApi.getItem(itemId);
      await _loadProgressVersion(data);
      _item = _withVersionProgress(
        AggregatedItem(
          id: itemId,
          serverId: _serverId ?? _client.baseUrl,
          rawData: _withProbedSources(data),
        ),
      );
      notifyListeners();
    } catch (_) {}
  }

  List<Map<String, dynamic>>? _cachedEpisodeDirectors;
  List<Map<String, dynamic>>? _cachedEpisodeWriters;
  AggregatedItem? _cachedEpisodeCrewItem;

  void _ensureEpisodeCrew() {
    if (identical(_cachedEpisodeCrewItem, _item)) return;
    _cachedEpisodeCrewItem = _item;
    final item = _item;
    if (item?.type != 'Episode') {
      _cachedEpisodeDirectors = null;
      _cachedEpisodeWriters = null;
      return;
    }
    final l10n = currentAppLocalizations();
    _cachedEpisodeDirectors = item!.people
        .where((p) => p['Type'] == 'Director')
        .map((p) => <String, dynamic>{
              ...p,
              'Role': formatEpisodeDirectorRole(l10n, p['Role']?.toString()),
            })
        .toList(growable: false);
    _cachedEpisodeWriters = item.people
        .where((p) => p['Type'] == 'Writer')
        .map((p) => <String, dynamic>{
              ...p,
              'Role': formatEpisodeWriterRole(l10n, p['Role']?.toString()),
            })
        .toList(growable: false);
  }

  List<Map<String, dynamic>> get directors {
    if (_item?.type == 'BoxSet') {
      _ensureBoxSetPeople();
      return _boxSetDirectors;
    }
    final list = _item?.people.where((p) => p['Type'] == 'Director').toList() ?? const [];
    if (_item?.type == 'Episode') {
      _ensureEpisodeCrew();
      return _cachedEpisodeDirectors ?? list;
    }
    return list;
  }

  List<Map<String, dynamic>> get writers {
    if (_item?.type == 'BoxSet') {
      _ensureBoxSetPeople();
      return _boxSetWriters;
    }
    final list = _item?.people.where((p) => p['Type'] == 'Writer').toList() ?? const [];
    if (_item?.type == 'Episode') {
      _ensureEpisodeCrew();
      return _cachedEpisodeWriters ?? list;
    }
    return list;
  }

  List<Map<String, dynamic>> get actors {
    if (_item?.type == 'BoxSet') {
      _ensureBoxSetPeople();
      return _boxSetActors;
    }
    final list = _item?.people ?? const [];
    // Someone who also directs or writes stays, since styles with no crew
    // row would lose them altogether.
    final rawActors = list.where((p) {
      final type = p['Type'] as String?;
      return type == 'Actor' || type == 'GuestStar';
    }).toList();

    if (_item?.type == 'Episode') {
      return mergeEpisodeCast(
        episodeActors: rawActors,
        parentActors: _parentActors,
      );
    }

    if (_item?.type == 'Season' && rawActors.isEmpty) {
      return _parentActors;
    }

    return rawActors;
  }

  List<AggregatedItem> get filmographyMovies =>
      _filmography.where((i) => i.type == 'Movie').toList();

  List<AggregatedItem> get filmographySeries =>
      _filmography.where((i) => i.type == 'Series').toList();

  List<AggregatedItem> get filmographyMusicVideos =>
      _filmography.where((i) => i.type == 'MusicVideo').toList();

  List<AggregatedItem> get filmographyEpisodes =>
      _filmography.where((i) => i.type == 'Episode').toList();

  /// Episodes from shows the person isn't credited on as a whole.
  List<AggregatedItem> get filmographyGuestEpisodes {
    final shows = {for (final s in filmographySeries) s.id};
    return [
      for (final e in filmographyEpisodes)
        if (!shows.contains(e.seriesId)) e,
    ];
  }

  @override
  void notifyListeners() {
    if (_isDisposed) return;
    super.notifyListeners();
  }

  @override
  void dispose() {
    _isDisposed = true;
    userDataSync.removeListener(_onUserDataChanged);
    // The child owns a download poll timer, so this is what stops it.
    _seerr?.removeListener(_onSeerrChanged);
    _seerr?.dispose();
    _seerr = null;
    super.dispose();
  }
}

/// Which season an episode is listed under. Picking episodes by their own
/// season number alone loses those the server left it off.
extension EpisodeSeasons on ItemDetailViewModel {
  /// [episode]'s season number, else that of the season it's filed in, else
  /// [ItemDetailViewModel.unnumberedSeason].
  int seasonOf(AggregatedItem episode) =>
      episode.parentIndexNumber ??
      (item?.type == 'Season'
          ? item?.indexNumber
          : seasonNumbers[episode.seasonId]) ??
      ItemDetailViewModel.unnumberedSeason;

  List<int> seasonsOf(Iterable<AggregatedItem> episodes) =>
      episodes.map(seasonOf).toSet().toList()..sort();

  /// The show's own item for season [number], when its seasons are loaded.
  AggregatedItem? seasonItem(int? number) => seasons
      .where((s) => (s.indexNumber ?? seasonNumbers[s.id]) == number)
      .firstOrNull;

  /// A season with no number goes by the server's name for it.
  String seasonLabel(AppLocalizations l10n, int number) {
    if (number == 0) return l10n.specials;
    if (number < ItemDetailViewModel.unnumberedSeason) {
      return l10n.seasonNumber(number);
    }
    final names = [
      seasonItem(number)?.name,
      for (final e in seriesEpisodes.isEmpty ? episodes : seriesEpisodes)
        if (seasonOf(e) == number) e.rawData['SeasonName'],
    ].whereType<String>().where((name) => name.isNotEmpty).toSet();
    // Episodes filed in no season at all can carry different names.
    final mixed =
        number == ItemDetailViewModel.unnumberedSeason && names.length > 1;
    return names.isEmpty || mixed ? l10n.other : names.first;
  }

  /// Compares two episodes by season ([seasonOf]), then by
  /// [ItemDetailViewModel.compareByNumber].
  int compareEpisodes(AggregatedItem a, AggregatedItem b) {
    final bySeason = seasonOf(a).compareTo(seasonOf(b));
    return bySeason != 0
        ? bySeason
        : ItemDetailViewModel.compareByNumber(a, b);
  }
}
