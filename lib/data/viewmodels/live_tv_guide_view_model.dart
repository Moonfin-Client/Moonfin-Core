import 'dart:async';
import 'dart:collection';
import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../preference/preference_constants.dart';
import '../../preference/user_preferences.dart';
import '../../util/settings_save_retry.dart';
import '../../util/trace.dart';
import '../repositories/item_mutation_repository.dart';
import '../services/guide_group_cache.dart';
import '../services/recording_owners_service.dart';
import '../services/user_data_sync.dart';
import '../models/live_tv_recording_state.dart';
import '../models/series_recording_episodes.dart';

class GuideChannel {
  final String id;
  final String name;
  final String? number;
  final String? imageTag;
  final bool isFavorite;
  final Map<String, dynamic> rawData;

  const GuideChannel({
    required this.id,
    required this.name,
    this.number,
    this.imageTag,
    this.isFavorite = false,
    required this.rawData,
  });

  GuideChannel withSyncedUserData() {
    final stateId = channelFavoriteKey(rawData) ?? id;
    final synced = userDataSync.favoriteFor(stateId);
    return synced == null || synced == isFavorite ? this : _withFavorite(synced);
  }

  GuideChannel _withFavorite(bool favorite) {
    final current = rawData['UserData'];
    return GuideChannel(
      id: id,
      name: name,
      number: number,
      imageTag: imageTag,
      isFavorite: favorite,
      rawData: {
        ...rawData,
        'UserData': {if (current is Map) ...current, 'IsFavorite': favorite},
      },
    );
  }

  /// [channels] with synced user data applied, or null when none changed.
  static List<GuideChannel>? withSyncedUserDataAll(
    List<GuideChannel> channels, {
    bool favoritesFirst = false,
  }) {
    final updated = [for (final c in channels) c.withSyncedUserData()];
    for (var i = 0; i < updated.length; i++) {
      if (!identical(updated[i], channels[i])) {
        if (favoritesFirst) {
          updated.sort(LiveTvGuideViewModel.comparatorFor(ChannelSortBy.favoritesFirst));
        }
        return updated;
      }
    }
    return null;
  }

  static bool sameStationOrder(List<GuideChannel> a, List<GuideChannel> b) {
    if (identical(a, b)) return true;
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (a[i].id != b[i].id) return false;
    }
    return true;
  }

  static bool sameStations(List<GuideChannel> a, List<GuideChannel> b) {
    if (identical(a, b)) return true;
    if (a.length != b.length) return false;
    return setEquals({for (final c in a) c.id}, {for (final c in b) c.id});
  }

  factory GuideChannel.fromRawItem(Map<String, dynamic> raw) => GuideChannel(
    id: raw['Id']?.toString() ?? '',
    name: raw['Name'] as String? ?? '',
    number: raw['ChannelNumber'] as String?,
    imageTag: (raw['ImageTags'] as Map?)?['Primary'] as String?,
    isFavorite: ((raw['UserData'] as Map?)?['IsFavorite'] == true),
    rawData: raw,
  );
}

/// Where a program's artwork lives: the item that carries it, the tag that
/// identifies the image, and whether that tag names the item's Thumb image
/// rather than its Primary one. The two are served by different endpoints.
typedef GuideArtworkSource = ({String itemId, String tag, bool isThumb});

class GuideProgram {
  final String id;
  final String channelId;
  final String name;
  final DateTime startDate;
  final DateTime endDate;
  final String? overview;
  final String? episodeTitle;
  final bool isMovie;
  final bool isSeries;
  final bool isSports;
  final bool isNews;
  final bool isKids;
  final bool isPremiere;
  final bool hasTimer;
  final bool hasSeriesTimer;
  final Map<String, dynamic> rawData;

  const GuideProgram({
    required this.id,
    required this.channelId,
    required this.name,
    required this.startDate,
    required this.endDate,
    this.overview,
    this.episodeTitle,
    this.isMovie = false,
    this.isSeries = false,
    this.isSports = false,
    this.isNews = false,
    this.isKids = false,
    this.isPremiere = false,
    this.hasTimer = false,
    this.hasSeriesTimer = false,
    required this.rawData,
  });

  Duration get duration => endDate.difference(startDate);

  /// The broadcast classification (`TV-G`, `TV-14`, ...) when the guide data
  /// carries one.
  String? get officialRating => rawData['OfficialRating'] as String?;

  /// Present only when the server matched this program to a recognised
  /// episode or movie. Rare in practice: a live TV program's own item
  /// usually carries no unique art of its own, even when recognised.
  String? get imageTag => (rawData['ImageTags'] as Map?)?['Primary'] as String?;

  String? get seriesId => rawData['SeriesId']?.toString();
  String? get seriesPrimaryImageTag => rawData['SeriesPrimaryImageTag'] as String?;
  String? get parentPrimaryImageItemId =>
      rawData['ParentPrimaryImageItemId']?.toString();
  String? get parentPrimaryImageTag => rawData['ParentPrimaryImageTag'] as String?;
  String? get parentThumbItemId => rawData['ParentThumbItemId']?.toString();
  String? get parentThumbImageTag => rawData['ParentThumbImageTag'] as String?;

  /// The item id and tag for this program's own artwork, preferring (in
  /// order) its own art, the matched series' poster, the parent item's
  /// primary image, and finally the parent's landscape thumb — the same
  /// fallback chain the home screen's "On Now" row already resolves
  /// successfully for this same data, since a live TV program's own item
  /// essentially never carries unique art of its own.
  ///
  /// Only the last branch sets `isThumb`. `ParentThumbImageTag` tags the
  /// parent's Thumb image, so asking for its Primary with that tag serves
  /// the parent's poster where it has one and 404s where it doesn't.
  GuideArtworkSource? get artworkSource {
    if (imageTag case final tag?) {
      return (itemId: id, tag: tag, isThumb: false);
    }
    if (seriesId case final sid?) {
      if (seriesPrimaryImageTag case final tag?) {
        return (itemId: sid, tag: tag, isThumb: false);
      }
    }
    if (parentPrimaryImageItemId case final pid?) {
      if (parentPrimaryImageTag case final tag?) {
        return (itemId: pid, tag: tag, isThumb: false);
      }
    }
    if (parentThumbItemId case final pid?) {
      if (parentThumbImageTag case final tag?) {
        return (itemId: pid, tag: tag, isThumb: true);
      }
    }
    return null;
  }

  double? get communityRating => (rawData['CommunityRating'] as num?)?.toDouble();

  bool get isRepeat => rawData['IsRepeat'] == true;

  /// Only Emby sends this flag.
  bool get isNew => rawData['IsNew'] == true;

  /// `S{season}:E{episode}`, matching the quick channel changer's format.
  String? get seasonEpisodeLabel {
    final season = rawData['ParentIndexNumber'];
    final episode = rawData['IndexNumber'];
    return season != null && episode != null ? 'S$season:E$episode' : null;
  }

  /// The episode title and its `(S1:E5)` numbering, with whichever of the two
  /// the program carries. Listings often name an episode without numbering it,
  /// and movies and news carry neither, so the two have to stand on their own.
  /// A title that only repeats the program name is left out. Empty when
  /// there's nothing to show.
  String get episodeLine {
    final title = episodeTitle?.trim() ?? '';
    final label = seasonEpisodeLabel;
    return [
      if (title.isNotEmpty && title != name.trim()) title,
      if (label != null) '($label)',
    ].join(' ');
  }

  /// The name with [episodeLine] after it, for labels that put both on one
  /// line.
  String get titleWithEpisode {
    final episode = episodeLine;
    return episode.isEmpty ? name : '$name \u00B7 $episode';
  }

  /// The program's categories in a fixed order, as the same [GuideFilter]
  /// values the guide's filter chips label, so callers localise them once.
  List<GuideFilter> get categoryTags => [
    if (isMovie) GuideFilter.movies,
    if (isSeries) GuideFilter.series,
    if (isSports) GuideFilter.sports,
    if (isNews) GuideFilter.news,
    if (isKids) GuideFilter.kids,
    if (isPremiere) GuideFilter.premiere,
  ];

  bool get isLive {
    final now = DateTime.now();
    return now.isAfter(startDate) && now.isBefore(endDate);
  }

  double progressAt(DateTime now) {
    if (now.isBefore(startDate)) return 0;
    if (now.isAfter(endDate)) return 1;
    return now.difference(startDate).inSeconds / duration.inSeconds;
  }
}

enum GuideFilter {
  all,
  movies,
  series,
  sports,
  news,
  kids,
  premiere,
  favorites;

  bool get isProgrammeCategory => this != all && this != favorites;
}

typedef GuideFilterChoice = (GuideFilter, String?);
typedef GuidePlaybackLineup = ({
  List<GuideChannel> channels,
  GuideFilterChoice filter,
});

extension GuidePlaybackLineupUpdates on GuidePlaybackLineup {
  /// Compares the filter and station membership regardless of row order.
  bool hasSameGroup(GuidePlaybackLineup other) =>
      filter == other.filter && GuideChannel.sameStations(channels, other.channels);

  GuidePlaybackLineup withSyncedUserData() => (
    channels: [for (final channel in channels) channel.withSyncedUserData()],
    filter: filter,
  );

  /// A different parent group replaces the active lineup and clears Retry.
  /// Refreshes of the same group keep both selections and merge newer data.
  ({GuidePlaybackLineup active, GuidePlaybackLineup? retry})? afterParentUpdate(
    GuidePlaybackLineup before,
    GuidePlaybackLineup after, {
    required GuidePlaybackLineup? retry,
    required bool favoritesFirst,
  }) {
    if (!before.hasSameGroup(after)) {
      return (active: after.withSyncedUserData(), retry: null);
    }
    if (identical(before.channels, after.channels)) return null;
    GuidePlaybackLineup merge(GuidePlaybackLineup lineup) =>
        lineup.afterPlayerUpdate(before, after, favoritesFirst: favoritesFirst);
    return (active: merge(this), retry: retry == null ? null : merge(retry));
  }

  /// Merge only parent records refreshed since selection. The guide may have
  /// newer data of its own, and may have selected a different group.
  GuidePlaybackLineup afterPlayerUpdate(
    GuidePlaybackLineup before,
    GuidePlaybackLineup after, {
    required bool favoritesFirst,
  }) {
    final previous = {for (final c in before.channels) c.id: c};
    final refreshed = <String, GuideChannel>{
      if (!identical(before.channels, after.channels))
        for (final c in after.channels)
          if (!identical(previous[c.id], c)) c.id: c,
    };
    var stations = channels;
    if (filter == after.filter &&
        !GuideChannel.sameStationOrder(before.channels, after.channels) &&
        GuideChannel.sameStations(channels, after.channels)) {
      final active = {for (final c in channels) c.id: c};
      stations = [for (final c in after.channels) active[c.id]!];
    }
    final updated = [for (final c in stations) (refreshed[c.id] ?? c).withSyncedUserData()];
    if (favoritesFirst) {
      updated.sort(LiveTvGuideViewModel.comparatorFor(ChannelSortBy.favoritesFirst));
    }
    return (channels: updated, filter: filter);
  }
}

enum GuideState { loading, ready, error }

/// Per-channel program fetch state, distinct from the guide-wide [GuideState].
enum GuideChannelLoadState { loaded, loading, failed }

enum _CategoryRead { page, lookup, refresh }

class LiveTvGuideViewModel extends ChangeNotifier {
  final MediaServerClient _client;
  bool _disposed = false;

  // The smallest responsive guide span. Wider landscape surfaces replace it
  // through setWindow after GuideLayoutProfile measures their available area.
  static const _defaultGuideWindow = Duration(minutes: 150);
  // OfficialRating, CommunityRating, IsPremiere and IsRepeat need no entry:
  // none of them are ItemFields values, so the server returns them
  // unconditionally.
  // Programs only need the synopsis here because the guide fetch runs with
  // images disabled, so the image-related fields come back empty anyway.
  static const _fields = 'Overview';

  // Programs are loaded lazily in batches of this many channels as the guide is
  // scrolled, instead of one giant all-channels request (issue #666 timeout).
  static const _programBatchSize = 50;

  Duration _guideWindow = _defaultGuideWindow;
  Duration _requestedGuideWindow = _defaultGuideWindow;
  Duration get guideWindow => _guideWindow;

  // How many of [_channels] (in order) have had their programs requested.
  int _programsHighWater = 0;

  // Every channel id whose programs have been fetched (ordered scroll batches
  // plus any ensured-loaded set like favorites), so rows can show a placeholder
  // until their programs arrive.
  final Set<String> _programsLoadedIds = <String>{};
  final Set<String> _failedProgramIds = <String>{};
  // Already-loaded rows keep their programs if a later refresh fails.
  final Set<String> _failedReplacementIds = <String>{};
  bool _retryRollingRange = false;
  ({bool Function() current, Future<void> task})? _gridRefresh;

  // Channel ids with a program request out, the generation it belongs to and
  // when it's done.
  final Map<String, ({int generation, bool Function() canJoin, Future<void> done})> _programsPending =
      {};

  ({(GuideFilter?, int) key, Completer<void> completed})? _loadingMorePage;
  ({int request, Completer<void> completed})? _runningCategoryRetry;
  int _pageGeneration = 0;
  int? _listingsStatePage;
  // If refreshes overlap, don't lose the rows already queued for loading.
  int _reloadDepth = 0;
  int get _requestedPageDepth => max(
    _reloadDepth,
    _filter.isProgrammeCategory ? _categoryHighWater : _programsHighWater,
  );

  // Category filters walk the lineup in larger server-filtered batches so a
  // sparse genre can surface channels beyond the first All-view page.
  static const _categoryBatchSize = 200;
  static const _categoryMinRowsPerPage = 24;
  static const _serverFilteredCategories = {
    GuideFilter.movies,
    GuideFilter.series,
    GuideFilter.sports,
    GuideFilter.news,
    GuideFilter.kids,
  };
  final Map<String, List<GuideProgram>> _categoryPrograms = {};
  int _categoryHighWater = 0;
  final Set<String> _categoryQueriedIds = <String>{};
  final _categoryResultOrder = <String, int>{};
  int _categoryReadOrder = 0;
  // A category may hide channels whose listings failed. Keep these retryable
  // without re-querying the rest of the category on selection.
  final Set<String> _categoryFailedIds = <String>{};
  GuideFilter? _categoryLoadedFor;

  /// Whether the current category has failed listings that need a Retry action.
  bool get hasFailedCategoryListings =>
      _filter.isProgrammeCategory &&
      _categoryLoadedFor == _filter &&
      _categoryFailedIds.isNotEmpty &&
      (_channelQuery.isEmpty || _pageChannels.any((c) => _categoryFailedIds.contains(c.id)));

  bool get retryingCategoryListings =>
      hasFailedCategoryListings && _categoryFetchInFlight;

  Future<void> retryFailedCategoryListings() => _retryCategoryFailures();
  int _windowRequest = 0;
  int _failedWindowMoveRevision = 0;

  /// Identifies the current time-window request, including cancellations.
  int get windowRequestRevision => _windowRequest;
  int get lineupRequestRevision => _lineupRequest;

  /// Increases only when all channel listings for a requested time failed,
  /// not when the move was cancelled or superseded.
  int get failedWindowMoveRevision => _failedWindowMoveRevision;

  ({
    DateTime start,
    bool paging,
    bool Function() current,
    Completer<bool> settled,
  })? _pendingWindow;
  Completer<bool>? _openingLineup;
  bool _initialMoonbaseLineup = false;
  int _categoryRequest = 0;
  bool _categoryFetchInFlight = false;

  // Bumped by every targeted replacement and by every cache reset, so a reply
  // whose window or channel set has since been superseded can be dropped.
  int _programGeneration = 0;
  int _loadGeneration = 0;
  bool _reloadOnEntry = false;

  /// [liveTvRecordingRevision] as of the last complete load, so re-entry can
  /// tell that a recording changed elsewhere since.
  int _loadedRecordingRevision = liveTvRecordingRevision.value;
  bool _atLivePosition = true;

  bool get atLivePosition => _atLivePosition;

  bool get showInitialMoonbaseLineup =>
      _initialMoonbaseLineup &&
      _lineupRequest == 1 &&
      _listingsStatePage == _pageGeneration &&
      !_filter.isProgrammeCategory;


  /// True while more channels remain to lazily load in scroll order.
  bool get hasMorePrograms => _filter.isProgrammeCategory
      ? _categoryHighWater < _pageChannels.length
      : _programsHighWater < _pageChannels.length;

  /// How many channels (in list order) have been requested so far.
  int get programsHighWater {
    if (!_filter.isProgrammeCategory) return _programsHighWater;
    if (_channelQuery.isEmpty) return _categoryPrograms.length;
    return _pageChannels.where((c) => _categoryPrograms.containsKey(c.id)).length;
  }

  bool get listingsAccessDenied =>
      _state == GuideState.error &&
      _listingsStatePage == _pageGeneration &&
      _accessDenied(_error);

  GuideChannelLoadState loadStateFor(String channelId) {
    if (hasProgramsFor(channelId)) return GuideChannelLoadState.loaded;
    if (listingsAccessDenied) return GuideChannelLoadState.failed;
    return _failedProgramIds.contains(channelId) && _gridRefresh?.current() != true
        ? GuideChannelLoadState.failed
        : GuideChannelLoadState.loading;
  }

  bool hasProgramsFor(String channelId) => _filter.isProgrammeCategory
      ? _categoryPrograms.containsKey(channelId)
      : _programsLoadedIds.contains(channelId);

  LiveTvGuideViewModel(
    this._client, {
    ChannelSortBy? initialSortBy,
    GuideFilterChoice initialFilter = (GuideFilter.all, null),
    this._initialGroupChannelIds = const [],
    GuideGroupCache? groupCache,
    DateTime Function()? now,
  }) : _groupCache = groupCache ?? GuideGroupCache.shared,
       _sortBy = initialSortBy ?? _savedSortBy(),
       _filter = initialFilter.$1,
       _selectedGroup = initialFilter.$2,
       _now = now ?? DateTime.now,
       _guideDate = (now ?? DateTime.now)(),
       _windowStart = (now ?? DateTime.now)(),
       _windowEnd = (now ?? DateTime.now)();

  /// Clock the boundary refresh reads, injectable so tests can advance it.
  final DateTime Function() _now;

  /// The guide's order depends on the active sort, so a caller that passes none
  /// still starts from the saved preference.
  static ChannelSortBy _savedSortBy() =>
      GetIt.instance.isRegistered<UserPreferences>()
      ? GetIt.instance<UserPreferences>().get(
          UserPreferences.liveTvChannelSortBy,
        )
      : ChannelSortBy.number;

  ChannelSortBy _sortBy;
  ChannelSortBy get sortBy => _sortBy;

  void setSortBy(ChannelSortBy value) {
    if (_sortBy == value) return;
    final recoveryDepth = _state == GuideState.loading && _listingsStatePage == _pageGeneration
        ? _reloadDepth
        : 0;
    _windowRequest++;
    _finishPendingWindow();
    _programGeneration++;
    _advancePage(keepListingsDenial: true);
    _sortBy = value;
    _channels = List<GuideChannel>.from(_channels)..sort(comparatorFor(value));
    _updatePageRows();
    // The lazy-load prefix follows list order, so walk it again from the top.
    // Already-fetched channels are skipped in _loadNextBatch.
    _programsHighWater = 0;
    if (recoveryDepth > 0) {
      _reloadDepth = recoveryDepth;
      unawaited(_reloadPrograms());
      return;
    }
    final categoryLoaded = _categoryLoadedFor == _filter;
    final sortingDuringSearch = _categoryFetchInFlight && _state == GuideState.loading;
    if (_filter.isProgrammeCategory && !listingsAccessDenied &&
        (!categoryLoaded || sortingDuringSearch)) {
      unawaited(_loadCategoryPrograms(keepListings: categoryLoaded));
      return;
    }
    _categoryHighWater = 0;
    _categoryRequest++;
    // Sorting invalidates any pending category retry. Its old finally block
    // cannot clear this flag once the request generation has changed.
    _categoryFetchInFlight = false;
    _notifyListeners();
    unawaited(loadMorePrograms());
  }

  /// Shared with the single-channel player loader so zapping order always
  /// matches the guide.
  static Comparator<GuideChannel> comparatorFor(ChannelSortBy sortBy) {
    switch (sortBy) {
      case ChannelSortBy.number:
        return _compareByNumber;
      case ChannelSortBy.name:
        return _compareByName;
      case ChannelSortBy.favoritesFirst:
        return (a, b) {
          if (a.isFavorite != b.isFavorite) return a.isFavorite ? -1 : 1;
          return _compareByNumber(a, b);
        };
    }
  }

  static int _compareByName(GuideChannel a, GuideChannel b) =>
      a.name.toLowerCase().compareTo(b.name.toLowerCase());

  // Channel numbers are dot-separated segments ('10.10' airs after '10.2'),
  // so compare segment-wise as ints, not as a double.
  static int _compareByNumber(GuideChannel a, GuideChannel b) {
    final segsA = _numberSegments(a.number);
    final segsB = _numberSegments(b.number);
    if (segsA == null || segsB == null) {
      if (segsA != null) return -1;
      if (segsB != null) return 1;
      return _compareByName(a, b);
    }
    final len = max(segsA.length, segsB.length);
    for (var i = 0; i < len; i++) {
      final va = i < segsA.length ? segsA[i] : 0;
      final vb = i < segsB.length ? segsB[i] : 0;
      if (va != vb) return va.compareTo(vb);
    }
    return _compareByName(a, b);
  }

  static List<int>? _numberSegments(String? number) {
    if (number == null || number.trim().isEmpty) return null;
    final parts = number.trim().split('.');
    final segments = <int>[];
    for (final part in parts) {
      final value = int.tryParse(part);
      if (value == null) return null;
      segments.add(value);
    }
    return segments;
  }

  ImageApi get imageApi => _client.imageApi;

  GuideState _state = GuideState.loading;
  GuideState get state => _state;

  Object? _error;
  Object? get error => _error;

  List<GuideChannel> _channels = const [];
  List<GuideChannel> get playbackChannels => _channels;
  bool _usesPlaybackLineup = false;

  /// Use the player's authorized channel list. Keep listings for channels
  /// that remain, and ignore late results for removed channels.
  void usePlaybackLineup(List<GuideChannel> channels) {
    if (_usesPlaybackLineup && identical(_channels, channels)) return;
    final sameStations = _usesPlaybackLineup && GuideChannel.sameStationOrder(_channels, channels);
    final keepDenial = listingsAccessDenied;
    _usesPlaybackLineup = true;
    if (!sameStations) _programGeneration++;
    _channels = channels;
    _updatePageRows();
    final ids = channels.map((channel) => channel.id).toSet();
    _programsByChannel.removeWhere((id, _) => !ids.contains(id));
    _programsLoadedIds.retainAll(ids);
    _failedProgramIds.retainAll(ids);
    _failedReplacementIds.retainAll(ids);
    if (_failedReplacementIds.isEmpty) _retryRollingRange = false;
    _resetPageCursor(advancePage: !sameStations && !keepDenial);
  }

  final Map<String, List<GuideProgram>> _programsByChannel = {};

  Map<String, Set<String>> _channelGroups = {};
  Set<String>? _programmeCategories;
  Iterable<GuideFilter> get availableProgrammeCategories => filters.where(
    (filter) =>
        filter.isProgrammeCategory &&
        (_programmeCategories?.contains(filter.name) ?? true),
  );
  bool get supportsGroupPicker => _client.liveTvApi is ChannelGroupApi;
  Map<String, int> _groupCounts = const {};
  int channelCountForGroup(String group) => _groupCounts[group] ?? 0;
  List<String> _availableGroups = const [];
  List<String> get availableGroups => _availableGroups;
  String? _selectedGroup;
  String? get selectedGroup => _selectedGroup;
  String _channelQuery = '';
  List<GuideChannel> _pageChannels = const [];
  int _lineupRequest = 0;
  final GuideGroupCache _groupCache;
  final Iterable<String> _initialGroupChannelIds;
  GuideGroupAccount? _groupAccount;

  List<String> groupsForChannel(String channelId) {
    final groups = _channelGroups[channelId] ?? const <String>{};
    final selected = _selectedGroup;
    final sorted = groups.where((group) => group != selected).toList()
      ..sort((a, b) {
        final order = a.toLowerCase().compareTo(b.toLowerCase());
        return order == 0 ? a.compareTo(b) : order;
      });
    if (selected != null && groups.contains(selected)) sorted.insert(0, selected);
    return sorted;
  }

  // Search the full channel list first, so a match appears even if its
  // guide data hasn't loaded.
  List<GuideChannel> _channelRows(String query) {
    Iterable<GuideChannel> rows = _channels;
    final group = _selectedGroup;
    if (group != null) {
      rows = rows.where(
        (channel) => _channelGroups[channel.id]?.contains(group) == true,
      );
    }
    if (_filter == GuideFilter.favorites) {
      rows = rows.where((channel) => channel.isFavorite);
    }
    if (query.isNotEmpty) {
      rows = rows.where(
        (channel) =>
            channel.name.toLowerCase().contains(query) ||
            (channel.number?.toLowerCase().contains(query) ?? false),
      );
    }
    return identical(rows, _channels) ? _channels : rows.toList();
  }

  void _updatePageRows() {
    _pageChannels = _channelRows(_channelQuery);
    _categoryHighWater = 0;
    _advanceCategoryCursor();
  }

  // If favorites change the order while loading, continue with the first
  // channel we haven't checked.
  void _advanceCategoryCursor() {
    while (_categoryHighWater < _pageChannels.length &&
        _categoryQueriedIds.contains(_pageChannels[_categoryHighWater].id)) {
      _categoryHighWater++;
    }
  }

  void setChannelQuery(String text) {
    final query = text.trim().toLowerCase();
    if (_channelQuery == query) return;
    final deniedRows = listingsAccessDenied ? _pageChannels : null;
    _channelQuery = query;
    _updatePageRows();
    if (deniedRows != null) {
      final usesOnlyCachedRows = !_filter.isProgrammeCategory &&
          _pageChannels.every((channel) => _programsLoadedIds.contains(channel.id));
      if (usesOnlyCachedRows || GuideChannel.sameStationOrder(deniedRows, _pageChannels)) {
        _notifyListeners();
        return;
      }
    }
    _windowRequest++;
    _finishPendingWindow();
    final openingCategory = _categoryFetchInFlight && _categoryLoadedFor != _filter;
    _resetPageCursor(advancePage: !openingCategory);
    if (openingCategory) {
      // The opening category request loads the playback lineup. It will
      // check the latest search once that first page is available.
      _notifyListeners();
      return;
    }
    if (_filter.isProgrammeCategory) {
      unawaited(_loadCategoryPrograms(keepListings: _categoryLoadedFor == _filter));
    } else {
      _resetCategory();
      _notifyListeners();
      if (_state == GuideState.ready) unawaited(loadMorePrograms());
    }
  }

  void _advancePage({bool keepListingsDenial = false}) {
    // A sort changes station order while the current access decision stays valid.
    if (_listingsStatePage == _pageGeneration) {
      if (keepListingsDenial && listingsAccessDenied) {
        _listingsStatePage = _pageGeneration + 1;
      } else {
        _state = GuideState.ready;
        _error = null;
        _listingsStatePage = null;
      }
    }
    _reloadDepth = 0;
    _pageGeneration++;
  }

  void _resetPageCursor({
    bool advancePage = true,
    bool keepListingsDenial = false,
  }) {
    if (advancePage) _advancePage(keepListingsDenial: keepListingsDenial);
    _programsHighWater = 0;
    _advanceProgramsCursor();
  }

  void _advanceProgramsCursor() {
    final rows = _pageChannels;
    while (_programsHighWater < rows.length &&
        _programsLoadedIds.contains(rows[_programsHighWater].id)) {
      _programsHighWater++;
    }
  }

  GuideFilter _filter;
  GuideFilter get filter => _filter;
  GuideFilterChoice get filterChoice => (_filter, _selectedGroup);

  /// The filters the guide offers
  /// ([FeatureDetector.supportsGuideCategoryFilters]).
  List<GuideFilter> get filters =>
      _client.features.supportsGuideCategoryFilters
      ? GuideFilter.values
      : const [
          GuideFilter.all,
          GuideFilter.movies,
          GuideFilter.series,
          GuideFilter.premiere,
          GuideFilter.favorites,
        ];

  // Seeded from the injected clock in the constructor, so the initial value
  // is testable rather than tied to the real wall clock.
  DateTime _guideDate;
  DateTime get guideDate => _guideDate;

  DateTime _windowStart;
  DateTime get windowStart => _windowStart;

  DateTime _windowEnd;
  DateTime get windowEnd => _windowEnd;

  /// The pending time, while its request still belongs to the current guide page.
  DateTime? get pendingWindowStart {
    final move = _pendingWindow;
    return move != null && move.current() ? move.start : null;
  }

  Future<bool>? get pendingWindowResult {
    final move = _pendingWindow;
    return move != null && move.current() ? move.settled.future : null;
  }

  List<GuideChannel> get filteredChannels => _categoryRows(_pageChannels);

  /// Search picks the starting station. Surfing follows the selected filter.
  List<GuideChannel> get surfingChannels =>
      _channelQuery.isEmpty ? filteredChannels : _categoryRows(_channelRows(''));

  List<GuideChannel> _categoryRows(List<GuideChannel> channels) {
    if (!_filter.isProgrammeCategory) return channels;
    if (_categoryLoadedFor != _filter) {
      return const [];
    }
    return channels
        .where((ch) => _categoryPrograms.containsKey(ch.id))
        .toList();
  }

  List<GuideProgram> programsForChannel(String channelId) {
    if (_filter.isProgrammeCategory) return _categoryPrograms[channelId] ?? const [];
    return _programsByChannel[channelId] ?? const [];
  }

  /// The raw cached programs for a channel, unfiltered, so a hole can be told
  /// apart as filtered rather than missing.
  List<GuideProgram> unfilteredProgramsForChannel(String channelId) =>
      _programsByChannel[channelId] ?? const [];

  GuideChannel? channelForId(String channelId) {
    for (final channel in _channels) {
      if (channel.id == channelId) return channel;
    }
    return null;
  }

  /// The currently-airing program and the next upcoming one for a channel,
  /// for the mobile Now/Next cards. Derived from the sorted program list.
  ({GuideProgram? now, GuideProgram? next}) nowNextForChannel(
    String channelId,
  ) {
    final programs = programsForChannel(channelId);
    final t = _now();
    GuideProgram? now;
    GuideProgram? next;
    for (final p in programs) {
      if (!t.isBefore(p.startDate) && t.isBefore(p.endDate)) {
        now = p;
      } else if (p.startDate.isAfter(t)) {
        next ??= p;
      }
    }
    return (now: now, next: next);
  }

  static bool _matches(GuideFilter filter, GuideProgram p) => switch (filter) {
    GuideFilter.all => true,
    GuideFilter.movies => p.isMovie,
    GuideFilter.series => p.isSeries,
    GuideFilter.sports => p.isSports,
    GuideFilter.news => p.isNews,
    GuideFilter.kids => p.isKids,
    GuideFilter.premiere => p.isPremiere,
    GuideFilter.favorites => true,
  };

  bool _publishingFetchedUserData = false;

  void syncChannelUserData() {
    if (_publishingFetchedUserData) return;
    final updated = GuideChannel.withSyncedUserDataAll(_channels);
    if (updated == null) return;
    if (_sortReadsFavorite && !_usesPlaybackLineup) {
      updated.sort(comparatorFor(_sortBy));
    }
    _channels = updated;
    _updateFavoriteRows();
    _notifyListeners();
    if (_filter == GuideFilter.favorites) {
      unawaited(_loadSyncedFavoritePrograms());
    }
    if (!_usesPlaybackLineup &&
        _sortReadsFavorite &&
        _state == GuideState.ready) {
      unawaited(loadMorePrograms());
    }
  }

  Future<void> _loadSyncedFavoritePrograms() async {
    final move = pendingWindowResult;
    if (move != null) {
      await _runAfterWindow(move, _loadSyncedFavoritePrograms);
      return;
    }
    try {
      await ensureProgramsForChannels(_pageChannels.map((channel) => channel.id).toList());
    } catch (_) {
      // The next favorite change can ask again for the unloaded row.
    }
  }
  Future<void> toggleChannelFavorite(String channelId) async {
    final index = _channels.indexWhere((c) => c.id == channelId);
    if (index < 0) return;

    final current = _channels[index];
    final next = !current.isFavorite;
    final updated = current._withFavorite(next);
    _applyChannelUpdate(updated);
    try {
      await ItemMutationRepository(
        _client,
      ).setFavorite(channelId, isFavorite: next, isChannel: true);
    } catch (_) {
      if (identical(channelForId(channelId), updated)) _applyChannelUpdate(current);
      rethrow;
    }
  }

  /// Only the favorites-first comparator reads [GuideChannel.isFavorite], so a
  /// toggle under any other sort leaves the lineup where the viewer left it.
  bool get _sortReadsFavorite => _sortBy == ChannelSortBy.favoritesFirst;

  void _updateFavoriteRows() {
    _updatePageRows();
    if (_sortReadsFavorite || _filter == GuideFilter.favorites) {
      // A reorder can keep the rows a full recovery is already fetching.
      // The Favorites filter can change membership, so still reset that page.
      final recoveringSameRows = _state == GuideState.loading &&
          _reloadDepth > 0 &&
          _filter != GuideFilter.favorites;
      _resetPageCursor(
        advancePage: !_filter.isProgrammeCategory &&
            !recoveringSameRows &&
            !(_usesPlaybackLineup && listingsAccessDenied),
        keepListingsDenial: _filter != GuideFilter.favorites,
      );
    }
  }

  /// Replaces one channel by id and re-sorts when the active sort depends on
  /// what changed. Selection is resolved by id by the screen, so it survives.
  void _applyChannelUpdate(GuideChannel updated) {
    final channels = List<GuideChannel>.from(_channels);
    final at = channels.indexWhere((c) => c.id == updated.id);
    if (at < 0) return;
    channels[at] = updated;
    final resort = _sortReadsFavorite;
    if (resort) channels.sort(comparatorFor(_sortBy));
    _channels = channels;
    _updateFavoriteRows();
    _notifyListeners();
    if (resort || _filter == GuideFilter.favorites) {
      unawaited(loadMorePrograms());
    }
  }

  /// Records the program, or cancels its recording. Returns false, having
  /// changed nothing, when other users also own the timer and
  /// [sharedCancelConfirmed] is not set: the caller shows the program dialog
  /// or the shared warning instead, so one press never cancels other people's
  /// recording.
  Future<bool> toggleProgramRecording(
    GuideProgram program, {
    bool sharedCancelConfirmed = false,
  }) async {
    if (program.hasTimer) {
      final timerId = program.rawData['TimerId']?.toString();
      if (timerId == null || timerId.isEmpty) {
        throw StateError('TimerId missing for scheduled program ${program.id}');
      }
      if (!sharedCancelConfirmed &&
          (await freshOtherOwners(OwnedKind.timer, timerId)).isNotEmpty) {
        return false;
      }
      await _client.liveTvApi.cancelTimer(timerId);
    } else {
      await createTimerWithOwner(_client.liveTvApi, program.id);
    }
    await recordingChanged();
    return true;
  }

  LiveTvApi get liveTvApi => _client.liveTvApi;

  /// Re-reads the programs in the current window when a recording changed
  /// elsewhere since they loaded.
  Future<void> reloadIfRecordingsChanged() async {
    if (_loadedRecordingRevision == liveTvRecordingRevision.value) return;
    await _refreshRecordingState();
  }

  /// Tells the other Live TV surfaces a recording changed, then shows it here.
  Future<void> recordingChanged() {
    notifyLiveTvRecordingsChanged();
    return _refreshRecordingState();
  }

  /// Re-reads the loaded rows in place, without the guide-wide loading state
  /// that would rebuild the grid and drop the focused cell. A failed refresh
  /// reloads in full.
  Future<void> _refreshRecordingState() async {
    if (_listingsStatePage == _pageGeneration) {
      if (listingsAccessDenied) return;
      // A full reload here would cancel the move that is fetching the listings.
      final move = pendingWindowResult;
      if (move == null) {
        await _reloadPrograms();
      } else {
        await _runAfterWindow(move, reloadIfRecordingsChanged);
      }
      return;
    }
    final recordingRevision = liveTvRecordingRevision.value;
    final categoryRequest = _categoryRequest;
    final windowRequest = _windowRequest;
    final session = userDataSync.session;
    final scope = (filterChoice, _loadGeneration);
    bool sameRecording() =>
        !_disposed &&
        recordingRevision == liveTvRecordingRevision.value &&
        session == userDataSync.session;
    bool current() => sameRecording() && categoryRequest == _categoryRequest;
    bool canResume() => sameRecording() && scope == (filterChoice, _loadGeneration);
    try {
      final categoryResult = _filter.isProgrammeCategory
          ? await _refreshCategoryRows(recordingRevision, windowRequest: windowRequest)
          : true;
      if (categoryResult == null || windowRequest != _windowRequest || !current()) {
        return;
      }
      if (await _refreshLoadedChannels(_now(), includeAll: true) &&
          categoryResult &&
          current()) {
        _loadedRecordingRevision = recordingRevision;
      }
    } catch (error) {
      if (windowRequest == _windowRequest && current() && !_accessDenied(error)) {
        final move = pendingWindowResult;
        if (move != null) {
          unawaited(_runAfterWindow(move, () async {
            if (current()) await reloadIfRecordingsChanged();
          }));
        } else {
          await _reloadPrograms();
        }
      }
    } finally {
      if (windowRequest != _windowRequest && canResume()) {
        // A canceled time move or a search can leave cached rows visible.
        // Refresh those badges if the current listings haven't caught up.
        final move = pendingWindowResult;
        if (move == null) {
          await reloadIfRecordingsChanged();
        } else {
          unawaited(_runAfterWindow(move, () async {
            if (canResume()) await reloadIfRecordingsChanged();
          }));
        }
      }
    }
  }

  /// Refresh the category's loaded rows and failed listings in place.
  Future<bool?> _refreshCategoryRows(
    int recordingRevision, {
    required int windowRequest,
    bool manualRetry = false,
  }) async {
    final request = _categoryRequest;
    final session = userDataSync.session;
    final filter = _filter;
    final readOrder = ++_categoryReadOrder;
    final visible = manualRetry && _channelQuery.isNotEmpty
        ? _pageChannels.map((channel) => channel.id).toSet()
        : null;
    final channelIds = {
      if (!manualRetry) ..._categoryPrograms.keys,
      ..._categoryFailedIds,
    }
        .where((id) => (visible?.contains(id) ?? true) && channelForId(id) != null)
        .toList();
    // Collect everything before publishing, so an older request cannot
    // overwrite badges from a newer recording change halfway through.
    final succeeded = <String, List<GuideProgram>>{};
    final failed = <String>{};
    final size = _batchSizeFor(filter);
    var consecutiveTransportFailures = 0;
    bool current() =>
        !_disposed &&
        request == _categoryRequest &&
        windowRequest == _windowRequest &&
        filter == _filter &&
        session == userDataSync.session &&
        recordingRevision == liveTvRecordingRevision.value;
    for (var i = 0; i < channelIds.length; i += size) {
      final batch = channelIds.sublist(i, min(i + size, channelIds.length));
      var transportFailed = false;
      final fetched = await _fetchCategoryPrograms(batch, filter, readOrder, current)
          .onError<Object>(
        (error, _) {
          transportFailed = _temporaryListingsFailure(error);
          return (
            programs: <String, List<GuideProgram>>{},
            failedChannelIds: batch.toSet(),
          );
        },
        test: (error) => manualRetry &&
            (_temporaryListingsFailure(error) || _listingsDecodeError(error) != null),
      );
      if (fetched == null || !current()) return null;
      failed.addAll(fetched.failedChannelIds);
      for (final id in batch) {
        if (fetched.failedChannelIds.contains(id)) continue;
        succeeded[id] = fetched.programs[id] ?? const [];
      }
      consecutiveTransportFailures =
          transportFailed ? consecutiveTransportFailures + 1 : 0;
      if (consecutiveTransportFailures >= 2) break;
    }
    if (!current()) return null;
    final timedOut = consecutiveTransportFailures >= 2;
    for (final entry in succeeded.entries) {
      final applied = _applyCategoryResult(entry.key, readOrder, entry.value, _CategoryRead.refresh);
      if (manualRetry && applied != null) _categoryQueriedIds.add(entry.key);
    }
    for (final id in failed) {
      // Give untouched failed rows priority after the timeout cutoff.
      _applyCategoryResult(id, readOrder, null, _CategoryRead.refresh, requeueFailure: timedOut);
    }
    if (manualRetry) {
      _advanceCategoryCursor();
      // Scrolling may already own the next category page.
      if (!timedOut &&
          _loadingMorePage?.key != (filter, request) &&
          hasMorePrograms && programsHighWater < _categoryMinRowsPerPage) {
        await _walkCategory(recordingRevision: recordingRevision);
      }
    } else {
      while (current() && hasMorePrograms && filteredChannels.isEmpty) {
        final retry = _runningCategoryRetry;
        if (retry != null && retry.request == request) {
          await retry.completed.future;
          continue;
        }
        final page = _loadingMorePage;
        if (page != null && page.key == (filter, request)) {
          // A scroll may still own the slot with the previous recording revision.
          await page.completed.future;
        } else {
          await loadMorePrograms();
          break;
        }
      }
    }
    if (!current()) return null;
    _notifyListeners();
    return _categoryFailedIds.isEmpty && _state != GuideState.error;
  }

  /// A null [programs] means the request failed and the cached row stays.
  /// An empty list is a successful response with no category matches.
  /// Returns null for an ignored result, or whether applying it changed the row.
  bool? _applyCategoryResult(
    String id,
    int readOrder,
    List<GuideProgram>? programs,
    _CategoryRead source, {
    bool requeueFailure = false,
  }) {
    final previousOrder = _categoryResultOrder[id] ?? readOrder;
    if (previousOrder > readOrder) return null;
    if (source != _CategoryRead.refresh) {
      // A page or lookup failure cannot replace an already confirmed result.
      if (_categoryQueriedIds.contains(id) &&
          !_categoryFailedIds.contains(id) &&
          (programs == null || previousOrder == readOrder)) {
        return null;
      }
      _categoryQueriedIds.add(id);
    }
    _categoryResultOrder[id] = readOrder;
    if (programs == null) {
      if (source == _CategoryRead.page || requeueFailure) _categoryFailedIds.remove(id);
      return _categoryFailedIds.add(id);
    }
    final recovered = _categoryFailedIds.remove(id);
    if (programs.isEmpty) return _categoryPrograms.remove(id) != null || recovered;
    if (source != _CategoryRead.page) _categoryPrograms.remove(id);
    _categoryPrograms[id] = programs;
    return true;
  }

  /// Records the showings of this program's series that [episodes] picks, or
  /// drops the rule if one is already in place.
  Future<void> toggleSeriesRecording(
    GuideProgram program, {
    SeriesRecordingEpisodes? episodes,
  }) async {
    if (program.hasSeriesTimer) {
      final seriesTimerId = program.rawData['SeriesTimerId']?.toString();
      if (seriesTimerId == null || seriesTimerId.isEmpty) {
        throw StateError(
          'SeriesTimerId missing for scheduled series ${program.id}',
        );
      }
      await _client.liveTvApi.cancelSeriesTimer(seriesTimerId);
    } else {
      await createSeriesTimerWithOwner(
        _client.liveTvApi,
        program.id,
        settings: episodes?.settings,
      );
    }
    await recordingChanged();
  }

  Future<void> load({
    Duration? window,
    List<String>? initialChannelIds,
    DateTime? windowStart,
    bool livePosition = true,
  }) => traceAsync(
    'mf.guide.load',
    () => _load(
      window: window,
      initialChannelIds: initialChannelIds,
      windowStart: windowStart,
      livePosition: livePosition,
    ),
  );

  Future<void> _load({
    Duration? window,
    List<String>? initialChannelIds,
    DateTime? windowStart,
    required bool livePosition,
  }) async {
    final loadGeneration = ++_loadGeneration;
    _finishPendingWindow();
    final recordingRevision = liveTvRecordingRevision.value;
    final session = userDataSync.session;
    final lineupRequest = ++_lineupRequest;
    final opening = _usesPlaybackLineup ? null : Completer<bool>();
    _openingLineup?.complete(false);
    _openingLineup = opening;
    // Older listings must not publish under the new time while the lineup loads.
    _resetPrograms();
    if (window != null) _requestedGuideWindow = window;
    _guideWindow = _requestedGuideWindow;
    _windowStart =
        windowStart ??
        DateTime(
          _guideDate.year,
          _guideDate.month,
          _guideDate.day,
          _now().hour,
        );
    _windowEnd = _windowStart.add(_guideWindow);
    _atLivePosition = livePosition;
    _listingsStatePage = null;
    _error = null;
    _state = GuideState.loading;
    _notifyListeners();

    int? listingsPage;
    bool current() =>
        !_disposed &&
        loadGeneration == _loadGeneration &&
        (listingsPage == null
            ? lineupRequest == _lineupRequest
            : listingsPage == _pageGeneration);
    try {
      if ((!_usesPlaybackLineup && !await _fetchChannels(lineupRequest)) ||
          _disposed ||
          lineupRequest != _lineupRequest) {
        return;
      }
      _openingLineup = null;
      if (loadGeneration != _loadGeneration) {
        // The channel list is still valid, but the new date needs its own listings.
        await _reloadPrograms();
        return;
      }

      var move = _pendingWindow;
      if (opening != null && move != null && move.current()) {
        _resetPrograms();
        listingsPage = _pageGeneration;
        _listingsStatePage = listingsPage;
        opening.complete(true);
        // Follow replacements until a move commits or the original time is needed.
        do {
          if (await move!.settled.future) {
            if (loadGeneration == _loadGeneration && session == userDataSync.session) {
              _reloadOnEntry = false;
            }
            return;
          }
          if (!current()) return;
          if (session != userDataSync.session) {
            _discardChannelLineup();
            return;
          }
          move = _pendingWindow;
        } while (move != null && move.current());
      }

      final initial = loadInitialPrograms(channelIds: initialChannelIds);
      listingsPage = _pageGeneration;
      _listingsStatePage = listingsPage;
      if (showInitialMoonbaseLineup) _notifyListeners();
      try {
        await initial;
      } finally {
        if (session != userDataSync.session && current()) _discardChannelLineup();
      }
      if (!current()) return;
      _listingsStatePage = null;
      if (_filter.isProgrammeCategory) {
        await _loadCategoryPrograms();
      } else {
        _state = GuideState.ready;
      }
      if (loadGeneration == _loadGeneration &&
          session == userDataSync.session &&
          _state == GuideState.ready) {
        _reloadOnEntry = false;
        if (_failedProgramIds.isEmpty && !hasFailedCategoryListings) {
          _loadedRecordingRevision = recordingRevision;
        }
      }
    } catch (e) {
      if (!current()) return;
      _error = e;
      _state = GuideState.error;
    } finally {
      if (lineupRequest == 1) _initialMoonbaseLineup = false;
      if (opening != null && identical(_openingLineup, opening)) {
        _openingLineup = null;
        if (current() && session != userDataSync.session) _discardChannelLineup();
      }
      if (opening != null && !opening.isCompleted) {
        opening.complete(false);
      }
    }
    _notifyListeners();
  }

  void setGroup(String name) => setFilter(GuideFilter.all, group: name);

  void setFilter(GuideFilter value, {String? group, bool clearSearch = false}) {
    if (group != null && !_availableGroups.contains(group)) return;
    final queryChanged = clearSearch && _channelQuery.isNotEmpty;
    if (!queryChanged && _filter == value && _selectedGroup == group) {
      if (value.isProgrammeCategory && _categoryFailedIds.isNotEmpty) {
        unawaited(_retryCategoryFailures());
      }
      if (group != null &&
          _state == GuideState.ready &&
          _failedProgramIds.isNotEmpty &&
          _pageChannels.any((c) => loadStateFor(c.id) == GuideChannelLoadState.failed)) {
        _resetPageCursor();
        unawaited(loadMorePrograms());
      }
      return;
    }
    if (queryChanged) {
      _channelQuery = '';
      _categoryLoadedFor = null;
    }
    _windowRequest++;
    _finishPendingWindow();
    final scopeChanged =
        queryChanged ||
        _selectedGroup != group ||
        _filter == GuideFilter.favorites ||
        value == GuideFilter.favorites;
    _selectedGroup = group;
    _filter = value;
    if (scopeChanged) {
      _updatePageRows();
      _resetPageCursor();
    } else {
      // The channel order can stay the same, but pending requests and errors
      // shouldn't carry over between filters.
      _advancePage();
    }
    _categoryRequest++;
    if (_categoryFetchInFlight) {
      _categoryFetchInFlight = false;
      _state = GuideState.ready;
    }
    if (value.isProgrammeCategory && _categoryLoadedFor != value) {
      unawaited(_loadCategoryPrograms());
      return;
    }
    _notifyListeners();
    if (!value.isProgrammeCategory && (scopeChanged || _programsHighWater == 0)) {
      unawaited(loadMorePrograms());
    }
  }

  Future<void> _loadCategoryPrograms({bool keepListings = false}) async {
    if (keepListings) {
      // Searching and sorting can reuse listings for channels already checked.
      _categoryRequest++;
      _categoryQueriedIds.removeAll(_categoryFailedIds);
      _categoryHighWater = 0;
      _advanceCategoryCursor();
    } else {
      _resetCategory();
    }
    final request = _categoryRequest;
    final session = userDataSync.session;
    final window = _windowRequest;
    final generation = _programGeneration;
    bool current() => !_disposed &&
        request == _categoryRequest && session == userDataSync.session;
    _categoryFetchInFlight = true;
    _listingsStatePage = null;
    _error = null;
    _state = GuideState.loading;
    _notifyListeners();
    try {
      final initialLineup = keepListings ? null : _channelRows('');
      if (!await _walkCategory(initialLineup: initialLineup) || !current()) return;
      _categoryLoadedFor = _filter;
      // A pending or failed window move can interrupt a search. A successful
      // move replaces the rows and advances the program generation.
      bool needsSearch() =>
          (!keepListings || (window != _windowRequest && generation == _programGeneration)) &&
          _channelQuery.isNotEmpty &&
          hasMorePrograms && programsHighWater < _categoryMinRowsPerPage;
      var move = pendingWindowResult;
      while (move != null && needsSearch()) {
        await move;
        if (!current()) return;
        move = pendingWindowResult;
      }
      if (needsSearch()) {
        if (!await _walkCategory() || !current()) return;
      }
      _state = GuideState.ready;
    } catch (e) {
      if (!current()) return;
      _listingsStatePage = _pageGeneration;
      _error = e;
      _state = GuideState.error;
    } finally {
      // A replaced category owns its own loading state. Only clean up the
      // request that still owns this slot.
      if (!_disposed && request == _categoryRequest) {
        if (session != userDataSync.session) {
          _discardChannelLineup();
        } else {
          _categoryFetchInFlight = false;
          _notifyListeners();
        }
      }
    }
  }

  /// Look up one channel outside the loaded page of a program category.
  /// A missing match means the channel doesn't belong to this category now.
  Future<bool> ensureCategoryChannel(String channelId) async {
    final category = _filter;
    if (!category.isProgrammeCategory || _categoryLoadedFor != category) return false;
    if (_categoryPrograms.containsKey(channelId)) return true;
    if (_categoryQueriedIds.contains(channelId) && !_categoryFailedIds.contains(channelId)) return false;
    final channel = _pageChannels.where((c) => c.id == channelId).firstOrNull;
    if (channel == null) return false;

    final request = _categoryRequest;
    final readOrder = ++_categoryReadOrder;
    final session = userDataSync.session;
    final recordingRevision = liveTvRecordingRevision.value;
    bool current() =>
        !_disposed &&
        request == _categoryRequest &&
        session == userDataSync.session &&
        category == _filter &&
        recordingRevision == liveTvRecordingRevision.value &&
        _pageChannels.any((c) => c.id == channelId);
    final reply = await _fetchCategoryPrograms([channel.id], category, readOrder, current).onError<Object>(
      (_, _) => (programs: <String, List<GuideProgram>>{}, failedChannelIds: {channelId}),
      test: (error) => _temporaryListingsFailure(error) || _listingsDecodeError(error) != null,
    );
    if (!current()) return false;
    if (reply == null) return _categoryPrograms.containsKey(channelId);
    final changed = _applyCategoryResult(
      channelId,
      readOrder,
      reply.failedChannelIds.contains(channelId) ? null : reply.programs[channelId] ?? const [],
      _CategoryRead.lookup,
    );
    if (changed != null) _advanceCategoryCursor();
    if (changed == true) _notifyListeners();
    return _categoryPrograms.containsKey(channelId);
  }

  static int _batchSizeFor(GuideFilter? category) =>
      _serverFilteredCategories.contains(category)
      ? _categoryBatchSize
      : _programBatchSize;

  bool _temporaryListingsFailure(Object error) =>
      !_accessDenied(error) &&
      (error is TimeoutException || isTransientTransportFailure(error));

  Object? _listingsDecodeError(Object error) {
    // Dio can wrap the decoder exception before it reaches the guide.
    final cause = error is DioException && error.type == DioExceptionType.unknown
        ? error.error
        : error;
    return cause is FormatException || cause is TypeError ? cause : null;
  }

  Future<({
    Map<String, List<GuideProgram>> programs,
    Set<String> failedChannelIds,
  })?> _fetchCategoryPrograms(
    List<String> ids,
    GuideFilter filter,
    int readOrder,
    bool Function() current,
  ) {
    return _fetchPrograms(
      ids,
      category: filter,
      current: current,
      channelsForDenial: () => _categoryIdsForDenial(ids, readOrder),
    );
  }

  List<String> _categoryIdsForDenial(List<String> ids, int readOrder) => [
    for (final id in ids)
      if ((_categoryResultOrder[id] ?? readOrder) <= readOrder) id,
  ];

  Future<bool> _walkCategory({
    int? recordingRevision,
    List<GuideChannel>? initialLineup,
  }) async {
    final request = _categoryRequest;
    final windowRequest = _windowRequest;
    final filter = _filter;
    final session = userDataSync.session;
    bool current() =>
        !_disposed &&
        request == _categoryRequest &&
        filter == _filter &&
        session == userDataSync.session &&
        (recordingRevision == null || recordingRevision == liveTvRecordingRevision.value);
    final startRows = _categoryPrograms.length;
    var lineupOffset = 0;
    // Opening reads use the full lineup even if the viewer searches mid-page.
    bool canReadWindow() => initialLineup == null
        ? windowRequest == _windowRequest
        : pendingWindowResult == null;
    while (current() &&
        _categoryPrograms.length - startRows < _categoryMinRowsPerPage) {
      final rows = initialLineup ?? _pageChannels;
      final start = initialLineup == null ? _categoryHighWater : lineupOffset;
      if (start >= rows.length) break;
      if (!canReadWindow()) {
        final move = pendingWindowResult;
        if (initialLineup == null || move == null) break;
        // A canceled move leaves the opening page responsible for these rows.
        await move;
        continue;
      }
      final size = _batchSizeFor(filter);
      final end = min(start + size, rows.length);
      lineupOffset = end;
      final batch = rows
          .sublist(start, end)
          .map((channel) => channel.id)
          .where((id) => !_categoryQueriedIds.contains(id))
          .toList();
      final readOrder = ++_categoryReadOrder;

      final keepSearchListings = _categoryLoadedFor == filter &&
          _channelQuery.isNotEmpty && _categoryPrograms.isNotEmpty;
      var transportFailed = false;
      final fetched = await _fetchCategoryPrograms(batch, filter, readOrder, current).onError<Object>(
        (_, _) {
          transportFailed = true;
          return (
            programs: <String, List<GuideProgram>>{},
            failedChannelIds: batch.toSet(),
          );
        },
        test: (error) => !current() || _temporaryListingsFailure(error) ||
            (keepSearchListings && _listingsDecodeError(error) != null),
      );
      if (!current()) return false;
      if (fetched == null) {
        _categoryFailedIds.addAll(batch.where((id) => !_categoryQueriedIds.contains(id)));
        break;
      }
      var failed = fetched.failedChannelIds;
      if (failed.isNotEmpty && canReadWindow()) {
        try {
          final retry = await _fetchCategoryPrograms(
            batch.where(failed.contains).toList(), filter, readOrder, current,
          );
          if (!current()) return false;
          if (retry != null) {
            fetched.programs.addAll(retry.programs);
            failed = retry.failedChannelIds;
            transportFailed = false;
          }
        } catch (error) {
          if (!current()) return false;
          if (_temporaryListingsFailure(error)) {
            transportFailed = true;
          } else {
            final cause = _listingsDecodeError(error);
            final hasListings =
                keepSearchListings || fetched.programs.isNotEmpty || programsHighWater > 0;
            if (cause == null || !hasListings) rethrow;
            debugPrint('Malformed Live TV category retry (${cause.runtimeType})');
          }
        }
      }
      if (!current()) return false;
      final previousCount = _categoryPrograms.length;
      final requested = batch.toSet();
      var hasListings = false;
      // Apply in server order first, then account for successful empty rows.
      for (final id in {...fetched.programs.keys, ...failed, ...requested}) {
        if (!requested.contains(id)) continue;
        final programs = fetched.programs[id];
        final applied = _applyCategoryResult(
          id, readOrder, failed.contains(id) ? null : programs ?? const [], _CategoryRead.page,
        );
        if (applied != null && programs != null) hasListings = true;
      }
      _advanceCategoryCursor();
      // A transport failure on retry ends this walk; failed rows remain retryable.
      if (transportFailed) break;
      if (!hasListings && _categoryPrograms.length == previousCount) continue;
      _notifyListeners();
    }
    return current();
  }

  /// Refreshes the category's listings when some failed to load.
  /// Failed rows are absent from the category list, so the usual row Retry
  /// control cannot target them.
  Future<void> _retryCategoryFailures() async {
    final move = pendingWindowResult;
    if (move != null) {
      await _runAfterWindow(move, _retryCategoryFailures);
      return;
    }
    if (_disposed || _categoryFetchInFlight || _state != GuideState.ready ||
        _categoryFailedIds.isEmpty) {
      return;
    }
    final request = _categoryRequest;
    final activeRetry = (request: request, completed: Completer<void>());
    _runningCategoryRetry = activeRetry;
    _categoryFetchInFlight = true;
    _notifyListeners();
    try {
      final recordingRevision = liveTvRecordingRevision.value;
      // Give failures from the window move their first dedicated retry.
      // Later attempts can move on if two failed batches used the budget.
      if (filteredChannels.isEmpty && hasMorePrograms &&
          _categoryFailedIds.length >= 2 * _batchSizeFor(_filter) &&
          _categoryFailedIds.every(_categoryResultOrder.containsKey) &&
          _loadingMorePage?.key != (_filter, request)) {
        await _walkCategory(recordingRevision: recordingRevision);
      } else {
        await _refreshCategoryRows(
          recordingRevision,
          windowRequest: _windowRequest,
          manualRetry: true,
        );
      }
    } catch (_) {
      // Keep the failed IDs for the next explicit selection. An authorization
      // error is handled by _fetchGuide's existing guide-wide error path.
    } finally {
      if (_runningCategoryRetry == activeRetry) _runningCategoryRetry = null;
      activeRetry.completed.complete();
      if (!_disposed && request == _categoryRequest) {
        _categoryFetchInFlight = false;
        _notifyListeners();
      }
    }
  }

  void _resetCategory({bool keepListings = false}) {
    _categoryFetchInFlight = false;
    if (!keepListings) {
      _categoryPrograms.clear();
      _categoryLoadedFor = null;
    }
    _categoryQueriedIds.clear();
    _categoryResultOrder.clear();
    _categoryFailedIds.clear();
    _categoryHighWater = 0;
    _categoryRequest++;
  }

  Future<bool> setDate(DateTime date) => setWindowStart(
    DateTime(date.year, date.month, date.day, _windowStart.hour),
  );

  Future<bool> shiftWindow(Duration amount) =>
      setWindowStart(_windowStart.add(amount));

  /// Publishes the requested time and listings together. A superseded move
  /// returns false; a failed request leaves the displayed window available.
  Future<bool> setWindowStart(
    DateTime start, {
    bool livePosition = false,
    bool paging = false,
  }) async {
    if (_disposed || listingsAccessDenied) return false;
    final pending = _pendingWindow;
    if (paging &&
        pending != null &&
        pending.paging &&
        pending.current() &&
        start != _windowStart &&
        start.isBefore(_windowStart) != pending.start.isBefore(_windowStart)) {
      cancelPendingPage();
      return false;
    }
    if (start == _windowStart && _requestedGuideWindow == _guideWindow) {
      _windowRequest++;
      _finishPendingWindow();
      _atLivePosition = livePosition;
      return true;
    }
    final opening = _openingLineup;
    // Once the lineup is ready, paging can run alongside the opening listings.
    if (_state == GuideState.loading &&
        opening == null &&
        !_categoryFetchInFlight &&
        _listingsStatePage != _pageGeneration) {
      return false;
    }
    // Paging fetches listings and cannot recover a failed channel list.
    if (_state == GuideState.error && _listingsStatePage == null) return false;
    _finishPendingWindow();
    final request = ++_windowRequest;
    final load = _loadGeneration;
    final session = userDataSync.session;
    // A favorite can reorder rows during the move. _replaceProgramPages
    // retries those rows for the same target time.
    bool current() =>
        !_disposed &&
        request == _windowRequest &&
        load == _loadGeneration &&
        session == userDataSync.session;
    final move = (
      start: start,
      paging: paging,
      current: current,
      settled: Completer<bool>(),
    );
    var moved = false;
    _pendingWindow = move;
    try {
      if (opening != null && !await opening.future) return false;
      moved = await _replaceProgramPages(
        current,
        windowStart: start,
        livePosition: livePosition,
      );
      return moved;
    } finally {
      if (_pendingWindow == move) _finishPendingWindow(moved: moved);
    }
  }

  void cancelPendingPage() {
    if (_pendingWindow?.paging != true) return;
    _windowRequest++;
    _finishPendingWindow();
    if (_gridRefresh != null) _notifyListeners();
  }

  void _finishPendingWindow({bool moved = false}) {
    _pendingWindow?.settled.complete(moved);
    _pendingWindow = null;
  }

  Future<void> _runAfterWindow(
    Future<bool> move,
    Future<void> Function() action,
  ) async {
    final load = _loadGeneration;
    final session = userDataSync.session;
    final scope = (_filter, _selectedGroup, _channelQuery);
    await move;
    if (_disposed ||
        load != _loadGeneration ||
        session != userDataSync.session ||
        scope != (_filter, _selectedGroup, _channelQuery)) {
      return;
    }
    await action();
  }

  Future<void> setWindow(Duration window) async {
    _requestedGuideWindow = window;
    // Retry if another request superseded the resize, not if loading failed.
    while (!_disposed &&
        _requestedGuideWindow == window &&
        _guideWindow != window) {
      final pending = pendingWindowResult;
      if (pending != null) {
        await pending;
        continue;
      }
      if (_state != GuideState.ready && !_categoryFetchInFlight) return;
      final request = _windowRequest;
      final moved = await setWindowStart(
        _windowStart,
        livePosition: _atLivePosition,
      );
      if (moved || _windowRequest == request + 1) return;
    }
  }

  Future<void> _reloadPrograms() async {
    final loadGeneration = ++_loadGeneration;
    final session = userDataSync.session;
    _finishPendingWindow();
    final depth = _requestedPageDepth;
    final retryTargets = _categoryFailedIds.toSet();
    // Recovery also refetches category stations loaded outside the scroll page.
    _resetPrograms(keepCategoryListings: _filter.isProgrammeCategory);
    _categoryFailedIds.addAll(retryTargets);
    _reloadDepth = depth;
    final page = _pageGeneration;
    _listingsStatePage = page;
    _error = null;
    _state = GuideState.loading;
    _notifyListeners();

    bool ownsReload() =>
        !_disposed &&
        loadGeneration == _loadGeneration &&
        page == _pageGeneration;
    bool current() => ownsReload() && session == userDataSync.session;
    try {
      await _replaceProgramPages(current);
    } catch (e) {
      if (!current()) return;
      _error = e;
      _state = GuideState.error;
      _notifyListeners();
    } finally {
      if (ownsReload() && session != userDataSync.session) {
        _discardChannelLineup();
      }
    }
  }

  Future<void> goToNow({Duration? window, DateTime? windowStart}) async {
    _guideDate = _now();
    await load(window: window, windowStart: windowStart, livePosition: true);
  }

  /// Call when the guide becomes visible. A window left open past 30 minutes
  /// stale forces a full reload. This is the one re-entry path where that is
  /// still correct, since background refresh elsewhere avoids it.
  Future<void> reloadIfStale({Duration? window, DateTime? windowStart}) async {
    if (_reloadOnEntry ||
        _windowStart.add(const Duration(minutes: 30)).isBefore(_now())) {
      _guideDate = _now();
      await load(window: window, windowStart: windowStart, livePosition: true);
      return;
    }
    // A recording changed elsewhere (in the player, say) only needs the rows
    // read again. A full reload would tear the grid down and lose the row
    // the viewer is coming back to.
    await reloadIfRecordingsChanged();
  }

  /// Call when the guide is left after paging the window ahead or to another
  /// date, so the next entry starts live instead of wherever it wandered to.
  void resetWindowOnExit({DateTime? windowStart}) {
    _windowRequest++;
    _requestedGuideWindow = _guideWindow;
    _finishPendingWindow();
    final now = _now();
    final nextStart =
        windowStart ?? DateTime(now.year, now.month, now.day, now.hour);
    if (_windowStart != nextStart) _reloadOnEntry = true;
    _guideDate = now;
    _windowStart = nextStart;
    _windowEnd = _windowStart.add(_guideWindow);
    _atLivePosition = true;
  }

  Future<bool> _fetchChannels(int lineupRequest) {
    late final prefix = serverChannelKeyFor(_client, '');
    return userDataSync.withChannelFavoriteRead(
      (revision) => _readLineup(lineupRequest, revision),
      includes: (key) =>
          !_disposed && lineupRequest == _lineupRequest && key.startsWith(prefix),
    );
  }

  Future<bool> _readLineup(int lineupRequest, int revision) async {
    final session = userDataSync.session;
    final api = _client.liveTvApi;
    final account = api is ChannelGroupApi
        ? (_client.baseUrl, _client.userId)
        : null;
    final initialGroup = _groupAccount == null ? _selectedGroup : null;
    if (account != _groupAccount) {
      // Keep the launching guide's group on the first load. A later account
      // change must discard it along with that account's group membership.
      final keepSelection = _groupAccount == null;
      _groupAccount = account;
      _clearGroupMetadata(keepSelection: keepSelection);
    }
    bool current() {
      if (_disposed ||
          lineupRequest != _lineupRequest ||
          session != userDataSync.session) {
        return false;
      }
      if (account != null && account != (_client.baseUrl, _client.userId)) {
        unawaited(load());
        return false;
      }
      return true;
    }

    final cacheAccount = api is DirectChannelGroupApi ? null : account;
    // Keep the disk read bounded when a fallback or partial reply needs labels.
    final cached = cacheAccount == null
        ? null
        : _groupCache.read(cacheAccount).timeout(
            const Duration(milliseconds: 500),
            onTimeout: () => const {},
          );
    ChannelGroupLineup? lineup;
    if (api is DirectChannelGroupApi) {
      // Emby already reads the authoritative channel list, even without tags.
      try {
        lineup = await (api as DirectChannelGroupApi).getChannelGroups(
          userId: _client.userId,
        );
      } on DioException catch (error) {
        if (_accessDenied(error) && current()) _discardChannelLineup(error);
        rethrow;
      }
    } else if (api is ChannelGroupApi) {
      // Moonbase supplies the full channel lineup with its groups.
      lineup = await _optionalGroups(api as ChannelGroupApi);
    }
    if (!current()) return false;
    if (lineupRequest == 1) {
      _initialMoonbaseLineup = cacheAccount != null && lineup?.channels != null;
    }
    final saved = lineup == null || lineup.partial ? cached : null;
    var items = lineup?.channels;
    if (items == null) {
      final response = await _readChannels(lineupRequest);
      if (!current() || response == null) return false;
      items = (response['Items'] as List?)?.cast<Map<String, dynamic>>() ?? [];
    }
    if (saved != null) {
      final groups = await saved;
      if (!current()) return false;
      if (groups.isNotEmpty) {
        _channelGroups = {...groups, ..._channelGroups};
      }
    }
    _publishChannels(items, revision);
    if (saved != null &&
        initialGroup != null &&
        initialGroup == _selectedGroup &&
        _initialGroupChannelIds.isNotEmpty) {
      // Restore the player's known group for stations the viewer can see
      // when Moonbase could not supply all of their memberships.
      _channelGroups = {
        ..._channelGroups,
        for (final id in _initialGroupChannelIds) id: {...?_channelGroups[id], initialGroup},
      };
    }
    if (lineup != null) {
      _updateGroups(lineup, cacheAccount, revision);
    } else if (account != null) {
      // Never leave a cold guide filtered to a group with no known members.
      _programmeCategories = null;
      _applyChannelGroupLineup(ChannelGroupLineup(_channelGroups));
    } else {
      _updatePageRows();
    }
    return true;
  }

  Future<ChannelGroupLineup?> _optionalGroups(ChannelGroupApi api) async {
    try {
      return await api.getChannelGroups(userId: _client.userId);
    } catch (error) {
      debugPrint('Live TV channel groups unavailable (${error.runtimeType})');
      return _accessDenied(error) ? ChannelGroupLineup.unavailable : null;
    }
  }

  void _updateGroups(ChannelGroupLineup lineup, GuideGroupAccount? account, int revision) {
    _programmeCategories = lineup.programmeCategories;
    _applyChannelGroupLineup(lineup);
    if (account != null) {
      unawaited(_groupCache.write(account, _channelGroups, revision: revision));
    }
  }

  Future<Map<String, dynamic>?> _readChannels(int request) async {
    final session = userDataSync.session;
    final account = _groupAccount;
    try {
      return await _client.liveTvApi.getChannels(
        sortBy: 'SortName',
        sortOrder: 'Ascending',
        fields: 'ImageTags,UserData',
        enableTotalRecordCount: false,
        userId: _client.userId,
      );
    } on DioException catch (error) {
      if (!_accessDenied(error)) rethrow;
      if (!_disposed &&
          request == _lineupRequest &&
          session == userDataSync.session &&
          (account == null || account == (_client.baseUrl, _client.userId))) {
        _discardChannelLineup(error);
      }
      return null;
    }
  }

  void _discardChannelLineup([DioException? error]) {
    _loadGeneration++;
    cancelBoundaryRefresh();
    _channels = const [];
    _filter = GuideFilter.all;
    _clearGroupMetadata();
    _resetPrograms();
    _error = error;
    _state = error == null ? GuideState.ready : GuideState.error;
    _reloadOnEntry = true;
    _notifyListeners();
  }

  void _publishChannels(List<Map<String, dynamic>> items, int revision) {
    final channels = [
      for (final item in items)
        if (item['Id']?.toString().isNotEmpty == true)
          withServerChannelKey(_client, item),
    ];
    final fresh = <String, Map<String, dynamic>>{};
    for (final item in channels) {
      final id = channelFavoriteKey(item);
      final data = item['UserData'];
      if (id != null && data is Map && data['IsFavorite'] is bool) {
        fresh[id] = Map<String, dynamic>.from(data);
      }
    }
    // The lineup below is rebuilt from this data. Syncing the old one first
    // would re-sort it and fetch programs for rows about to be replaced.
    _publishingFetchedUserData = true;
    try {
      userDataSync.publishAll(fresh, replace: true, channelReadRevision: revision);
    } finally {
      _publishingFetchedUserData = false;
    }
    _channels =
        channels
            .map(GuideChannel.fromRawItem)
            .map((channel) => channel.withSyncedUserData())
            .toList()
          ..sort(comparatorFor(_sortBy));
  }

  void _clearGroupMetadata({bool keepSelection = false}) {
    _programmeCategories = null;
    _channelGroups = {};
    _availableGroups = const [];
    _groupCounts = const {};
    if (!keepSelection) _selectedGroup = null;
    _updatePageRows();
  }

  void _rebuildGroupChoices({required bool complete}) {
    final counts = <String, int>{};
    for (final channel in _channels) {
      for (final group in _channelGroups[channel.id] ?? const <String>{}) {
        counts[group] = (counts[group] ?? 0) + 1;
      }
    }
    final selected = _selectedGroup;
    if (selected != null && !counts.containsKey(selected)) {
      if (complete) {
        _selectedGroup = null;
      } else {
        // The selected group might be missing from a partial tuner response.
        counts[selected] = 0;
      }
    }
    _groupCounts = counts;
    _availableGroups = counts.keys.toList()..sort();
    _updatePageRows();
  }

  /// Reload the pages the viewer had already reached.
  Future<bool> _replaceProgramPages(
    bool Function() current, {
    DateTime? windowStart,
    bool livePosition = false,
  }) async {
    while (current()) {
      final page = _pageGeneration;
      final generation = _programGeneration;
      final windowRequest = _windowRequest;
      final recordingRevision = liveTvRecordingRevision.value;
      final from = windowStart ?? _windowStart;
      final span = windowStart == null ? _guideWindow : _requestedGuideWindow;
      final to = from.add(span);
      bool samePage() =>
          current() &&
          page == _pageGeneration &&
          generation == _programGeneration &&
          recordingRevision == liveTvRecordingRevision.value &&
          (windowStart == null || span == _requestedGuideWindow);
      final category = _filter.isProgrammeCategory ? _filter : null;
      final categorySearch = category != null && _channelQuery.isNotEmpty;
      final readOrder = category != null && windowStart == null ? ++_categoryReadOrder : null;
      // Carry over rows already loaded or requested within the active filter.
      final requestedRows = windowStart != null && category == null
          ? _pageChannels.where((channel) {
              return _programsLoadedIds.contains(channel.id) ||
                  _failedProgramIds.contains(channel.id) ||
                  _programsPending[channel.id]?.generation == generation;
            }).toList()
          : const <GuideChannel>[];
      final rows = requestedRows.isEmpty ? _pageChannels : requestedRows;
      final keepCategoryRows = category != null;
      final initialCategoryRows = keepCategoryRows ? surfingChannels : const <GuideChannel>[];
      final size = _batchSizeFor(category);
      final fetched = <String, List<GuideProgram>>{};
      final failed = <String>{};
      var consecutiveTransportFailures = 0;
      var supersededRead = false;
      bool canFetchMore() =>
          (windowStart == null || windowRequest == _windowRequest) &&
          !supersededRead &&
          consecutiveTransportFailures < 2;
      Future<void> fetchBatch(List<GuideChannel> batch) async {
        final channelIds = batch.map((channel) => channel.id).toList();
        try {
          final reply = await _fetchPrograms(
            channelIds,
            category: category,
            current: samePage,
            from: from,
            to: to,
            channelsForDenial: readOrder == null
                ? null
                : () => _categoryIdsForDenial(channelIds, readOrder),
            forWindowMove: windowStart != null,
          );
          if (reply == null) {
            supersededRead = true;
            failed.addAll(channelIds);
            return;
          }
          fetched.addAll(reply.programs);
          failed.addAll(reply.failedChannelIds);
          consecutiveTransportFailures = 0;
        } catch (error) {
          if (!samePage()) return;
          if (!_temporaryListingsFailure(error) &&
              (windowStart == null || _listingsDecodeError(error) == null)) {
            rethrow;
          }
          failed.addAll(channelIds);
          consecutiveTransportFailures++;
        }
      }
      var end = 0;
      final ids = <String>{};
      final requestedIds = <String>{};
      try {
        while (end < rows.length && canFetchMore()) {
          final start = end;
          end = min(start + size, rows.length);
          await fetchBatch(rows.sublist(start, end));
          if (!samePage()) break;
          if (requestedRows.isEmpty &&
              end >= _requestedPageDepth &&
              (category == null || fetched.length >= _categoryMinRowsPerPage)) {
            break;
          }
        }
        // Previously requested rows beyond the cutoff remain available for Retry.
        final reached = windowStart == null ? rows.take(_requestedPageDepth) : requestedRows;
        failed.addAll(reached.skip(end).map((channel) => channel.id));
        ids.addAll(rows.take(end).map((channel) => channel.id));
        requestedIds.addAll(ids);
        if (windowStart != null && categorySearch) {
          // Search limits the displayed stations. Surfing uses the category
          // lineup for the new time, including stations outside the search.
          final lineup = _channelRows('');
          var matches = 0;
          for (var i = 0; i < lineup.length && samePage() && canFetchMore(); i += size) {
            final chunk = lineup.sublist(i, min(i + size, lineup.length));
            final unread = chunk.where((channel) => requestedIds.add(channel.id)).toList();
            if (unread.isNotEmpty) await fetchBatch(unread);
            matches += chunk.where((channel) => fetched.containsKey(channel.id)).length;
            if (matches >= _categoryMinRowsPerPage) break;
          }
        }
        // A focus restore can find a station beyond the scroll prefix while
        // any batch is in flight. Fetch its new listings before committing.
        while (keepCategoryRows && samePage()) {
          final extraRows = [
            for (final channel in initialCategoryRows.followedBy(surfingChannels))
              if (requestedIds.add(channel.id)) channel,
          ];
          if (extraRows.isEmpty) break;
          for (var i = 0; i < extraRows.length; i += size) {
            if (!canFetchMore()) {
              failed.addAll(extraRows.skip(i).map((channel) => channel.id));
              break;
            }
            await fetchBatch(
              extraRows.sublist(i, min(i + size, extraRows.length)),
            );
            if (!samePage()) break;
          }
          // Only the scroll prefix advances _categoryQueriedIds. These
          // independently loaded rows must not change category pagination.
        }
      } catch (error) {
        // Access was denied, so the old listings have already been discarded.
        if (samePage() || (current() && identical(error, _error))) rethrow;
      }
      if (!samePage()) continue;
      var reachedDepth = _requestedPageDepth;
      if (category == null && windowStart != null) {
        // The move can pick up rows an old scroll has requested but not filled.
        final lastRequested = _pageChannels.lastIndexWhere(
          (channel) => requestedIds.contains(channel.id),
        );
        reachedDepth = max(reachedDepth, lastRequested + 1);
      }
      // Background surfing results cannot replace failed search listings.
      final moveIds = categorySearch && ids.isNotEmpty ? ids : requestedIds;
      if (windowStart != null &&
          moveIds.isNotEmpty &&
          moveIds.every(failed.contains)) {
        _failedWindowMoveRevision++;
        return false;
      }
      if (category != null) {
        // Stations outside this search still need Retry until a request checks them.
        failed.addAll(_categoryFailedIds.difference(requestedIds));
      }
      if (windowStart != null) {
        // Invalidate old-window reads and commit without an intermediate notification.
        _resetPrograms();
        _guideWindow = span;
        _windowStart = windowStart;
        _windowEnd = to;
        _guideDate = windowStart;
        _atLivePosition = livePosition;
      }
      if (category == null) {
        _failedProgramIds.removeAll(ids);
        _failedProgramIds.addAll(failed);
        for (final id in ids) {
          if (failed.contains(id)) {
            _programsByChannel.remove(id);
            _programsLoadedIds.remove(id);
          } else {
            _programsByChannel[id] = fetched[id] ?? const [];
            _programsLoadedIds.add(id);
          }
        }
        _advanceProgramsCursor();
      } else {
        // Same-window recovery can overlap a newer lookup for one station.
        final newerRows = {
          if (readOrder != null)
            for (final result in _categoryResultOrder.entries)
              if (result.value > readOrder) result.key,
        };
        failed
          ..removeAll(newerRows)
          ..addAll(_categoryFailedIds.intersection(newerRows));
        fetched.removeWhere((id, _) => failed.contains(id) || newerRows.contains(id));
        _categoryPrograms
          ..removeWhere((id, _) => !failed.contains(id) && !newerRows.contains(id))
          ..addAll(fetched);
        if (readOrder != null) {
          for (final id in requestedIds.difference(newerRows)) {
            _categoryResultOrder[id] = readOrder;
          }
        }
        _categoryFetchInFlight = false;
        _categoryFailedIds
          ..clear()
          ..addAll(failed);
        _categoryQueriedIds.addAll(ids);
        _advanceCategoryCursor();
        _categoryLoadedFor = category;
      }
      // A failed middle batch can leave the cursor behind rows already reached.
      _reloadDepth = category == null && _programsHighWater < reachedDepth ? reachedDepth : 0;
      if (failed.isEmpty && recordingRevision == liveTvRecordingRevision.value) {
        _loadedRecordingRevision = recordingRevision;
      }
      _listingsStatePage = null;
      _state = GuideState.ready;
      _error = null;
      _notifyListeners();
      return true;
    }
    return false;
  }

  bool _accessDenied(Object? error) =>
      error is DioException &&
      (error.response?.statusCode == 401 || error.response?.statusCode == 403);

  void _applyChannelGroupLineup(ChannelGroupLineup lineup) {
    final unresolved = lineup.unresolvedChannelIds;
    final partial = lineup.partial;
    final updated = <String, Set<String>>{};
    var hasUnresolvedChannels = false;
    for (final channel in _channels) {
      final id = channel.id;
      final unknown = partial && (unresolved?.contains(id) ?? true);
      if (unknown) hasUnresolvedChannels = true;
      final known = lineup.groupsByChannelId[id];
      final previous = _channelGroups[id];
      final groups = unknown && previous != null
          ? {...previous, ...?known}
          : known;
      if (groups != null) updated[id] = groups;
    }
    _channelGroups = updated;
    // An unresolved channel in this user's lineup may still belong to the
    // selected group, even when the playback guide has no cached membership.
    _rebuildGroupChoices(complete: lineup.channelsComplete && !hasUnresolvedChannels);
  }

  void _resetPrograms({bool keepCategoryListings = false}) {
    _advancePage();
    _programGeneration++;
    _programsByChannel.clear();
    _programsLoadedIds.clear();
    _failedProgramIds.clear();
    _failedReplacementIds.clear();
    _retryRollingRange = false;
    _programsHighWater = 0;
    _processedBoundaries.clear();
    _resetCategory(keepListings: keepCategoryListings);
  }

  Future<void> loadInitialPrograms({List<String>? channelIds}) {
    _resetPrograms();
    return channelIds == null
        ? _loadNextBatch()
        : ensureProgramsForChannels(channelIds);
  }

  /// Loads the next batch of channels (in list order) as the guide is scrolled
  /// toward the loaded edge. No-op once every channel has been requested.
  Future<void> loadMorePrograms() async {
    final generation = _programGeneration;
    final pageGeneration = _pageGeneration;
    final page = _filter.isProgrammeCategory
        ? (_filter, _categoryRequest)
        : (null, pageGeneration);
    if (listingsAccessDenied ||
        _loadingMorePage?.key == page ||
        _categoryFetchInFlight ||
        (_state == GuideState.loading &&
            _listingsStatePage == pageGeneration) ||
        !hasMorePrograms) {
      return;
    }
    final session = userDataSync.session;
    bool current() =>
        !_disposed &&
        generation == _programGeneration &&
        pageGeneration == _pageGeneration &&
        session == userDataSync.session;
    final requestedEnd = min(
      _programsHighWater + _programBatchSize,
      _pageChannels.length,
    );
    final activePage = (key: page, completed: Completer<void>());
    _loadingMorePage = activePage;
    try {
      // Fetch the scroll batch for whichever window actually stays on screen.
      var move = _pendingWindow;
      while (move != null && move.current()) {
        await move.settled.future;
        if (!current()) return;
        move = _pendingWindow;
      }
      if (_filter.isProgrammeCategory) {
        if (!await _walkCategory(recordingRevision: liveTvRecordingRevision.value)) return;
      } else {
        await _loadNextBatch();
      }
      if (current() &&
          _listingsStatePage == pageGeneration &&
          _state == GuideState.error) {
        if (_filter.isProgrammeCategory) _categoryLoadedFor = _filter;
        _listingsStatePage = null;
        _error = null;
        _state = GuideState.ready;
      }
    } catch (error) {
      if (current()) {
        // Let the next scroll retry. Notifying now would request the failed page
        // again on every rebuild.
        if (_state == GuideState.ready &&
            _pageChannels.any((channel) => hasProgramsFor(channel.id))) {
          return;
        }
        _listingsStatePage = pageGeneration;
        _error = error;
        _state = GuideState.error;
      }
    } finally {
      final ownsPage = _loadingMorePage == activePage;
      if (ownsPage) _loadingMorePage = null;
      activePage.completed.complete();
      if (ownsPage) {
        // If a reload interrupted this batch, continue once the guide is ready.
        if (!_disposed &&
            _state == GuideState.ready &&
            (generation != _programGeneration ||
                pageGeneration != _pageGeneration) &&
            hasMorePrograms &&
            (_filter.isProgrammeCategory || _programsHighWater < requestedEnd)) {
          await loadMorePrograms();
        }
      }
    }
    _notifyListeners();
  }

  Future<void> _loadNextBatch() async {
    final rows = _pageChannels;
    final pageGeneration = _pageGeneration;
    if (_programsHighWater >= rows.length) return;
    final end = min(_programsHighWater + _programBatchSize, rows.length);
    // A re-sort can move already-fetched channels back into the unwalked
    // suffix. Fetching them again would append duplicate programs.
    final batch = rows
        .sublist(_programsHighWater, end)
        .where((c) => !_programsLoadedIds.contains(c.id))
        .toList();
    final hasLoadedListings =
        rows.any((channel) => _programsLoadedIds.contains(channel.id));
    // Failed rows remain retryable without blocking later channel batches.
    if (await _loadProgramsBatch(batch, allowDecodeRetry: hasLoadedListings) &&
        pageGeneration == _pageGeneration &&
        batch.every((c) =>
            _programsLoadedIds.contains(c.id) ||
            _failedProgramIds.contains(c.id))) {
      _programsHighWater = end;
      _advanceProgramsCursor();
    }
  }

  /// Ensures the given channels' programs are fetched even if they sit past the
  /// scroll high-water mark (e.g. favorites). Loads only the missing ones.
  Future<void> ensureProgramsForChannels(List<String> channelIds) async {
    final session = userDataSync.session;
    final load = _loadGeneration;
    final favoritesPage = _filter == GuideFilter.favorites ? _pageGeneration : null;
    var move = pendingWindowResult;
    while (move != null) {
      await move;
      if (_disposed || load != _loadGeneration || session != userDataSync.session) {
        return;
      }
      move = pendingWindowResult;
    }
    if (_disposed || listingsAccessDenied) return;
    final windowRequest = _windowRequest;
    final missing = channelIds
        .where((id) => !_programsLoadedIds.contains(id))
        .toList();
    if (missing.isEmpty) return;
    for (var i = 0; i < missing.length; i += _programBatchSize) {
      if (session != userDataSync.session ||
          windowRequest != _windowRequest ||
          (favoritesPage != null && favoritesPage != _pageGeneration)) {
        return;
      }
      final chunkIds = missing.sublist(
        i,
        min(i + _programBatchSize, missing.length),
      );
      List<GuideChannel> currentChunk() => chunkIds
          .map(channelForId)
          .whereType<GuideChannel>()
          .toList();
      if (!await _loadProgramsBatch(currentChunk())) {
        // A card refresh can interrupt its first listing request.
        // Retry once while the same player is still open.
        if (!_usesPlaybackLineup ||
            _disposed ||
            _state != GuideState.ready ||
            load != _loadGeneration ||
            windowRequest != _windowRequest ||
            session != userDataSync.session) {
          return;
        }
        if (!await _loadProgramsBatch(currentChunk())) return;
      }
    }
    _notifyListeners();
  }

  /// Refreshes the listings for the rows already reached in the current grid.
  Future<void> retryFailedPrograms() {
    final move = pendingWindowResult;
    if (move != null) {
      return _runAfterWindow(move, retryFailedPrograms);
    }
    final active = _gridRefresh;
    if (active != null && active.current()) return active.task;
    if (_disposed || _state != GuideState.ready || _filter.isProgrammeCategory) {
      return Future<void>.value();
    }
    final reached = _pageChannels
        .map((channel) => channel.id)
        .where((id) =>
            _programsLoadedIds.contains(id) || _failedProgramIds.contains(id))
        .toSet();
    if (!reached.any(_failedProgramIds.contains)) return Future<void>.value();

    final page = _pageGeneration;
    final window = _windowRequest;
    final session = userDataSync.session;
    final refresh = replacePrograms(
      channelIds: {
        ..._failedReplacementIds.where(reached.contains),
        ...reached,
      }.toList(),
      from: _windowStart,
      to: _windowEnd,
      gridPage: page,
    );
    final generation = _programGeneration;
    bool current() =>
        !_disposed &&
        page == _pageGeneration &&
        generation == _programGeneration &&
        window == _windowRequest &&
        session == userDataSync.session;
    late final Future<void> task;
    Future<void> finishRefresh() async {
      try {
        await refresh;
      } catch (_) {
        // Failed rows can be retried again. The loader handles access denial.
      } finally {
        if (identical(_gridRefresh?.task, task)) {
          _gridRefresh = null;
          _notifyListeners();
        }
      }
    }
    task = finishRefresh();
    _gridRefresh = (current: current, task: task);
    _notifyListeners();
    return task;
  }

  /// Replaces the cached programs for [channelIds] over an explicit [from]-[to]
  /// range. The range is decoupled from the guide viewport so a refresh can
  /// extend coverage past it, and no guide-wide loading state is entered, so
  /// every other row keeps rendering and selection (held by id) survives.
  Future<bool> replacePrograms({
    required List<String> channelIds,
    required DateTime from,
    required DateTime to,
    int? gridPage,
  }) async {
    if (channelIds.isEmpty) return true;
    final generation = ++_programGeneration;
    final session = userDataSync.session;
    final window = _windowRequest;
    final replacements = await _fetchProgramReplacements(
      List.of(channelIds),
      from: from,
      to: to,
      generation: generation,
      gridPage: gridPage,
    );
    if (replacements == null ||
        _disposed ||
        generation != _programGeneration ||
        (gridPage != null &&
            (gridPage != _pageGeneration || window != _windowRequest)) ||
        session != userDataSync.session) {
      return false;
    }
    _programsByChannel.addAll(replacements.programs);
    _programsLoadedIds.addAll(replacements.programs.keys);
    _failedProgramIds.removeAll(replacements.programs.keys);
    _failedReplacementIds.removeAll(channelIds);
    _failedReplacementIds.addAll(replacements.failedChannelIds);
    if (_failedReplacementIds.isEmpty) _retryRollingRange = false;
    if (gridPage != null) _advanceProgramsCursor();
    _notifyListeners();
    if (replacements.failedChannelIds.isNotEmpty &&
        _boundarySchedulingEnabled) {
      _armRetry(failureBackoff);
    }
    return replacements.failedChannelIds.isEmpty;
  }

  // --- Next-future-boundary refresh -----------------------------------------

  /// Delay before retrying when the server returned nothing beyond the coverage
  /// already held. Without it that case retries immediately and spins.
  @visibleForTesting
  static const noNewCoverageRetry = Duration(minutes: 5);

  /// Backoff after a failed refresh request.
  @visibleForTesting
  static const failureBackoff = Duration(minutes: 1);

  /// Keeps the current program visible when a rolling request starts late.
  @visibleForTesting
  static const rollingRefreshLookback = Duration(minutes: 15);

  /// Default amount of future guide data retained by a rolling refresh.
  @visibleForTesting
  static const rollingRefreshHorizon = _defaultGuideWindow;

  Timer? _boundaryTimer;
  DateTime? _boundaryDueAt;
  Future<void>? _carouselRefreshInFlight;
  bool _boundaryRefreshInFlight = false;
  bool _boundarySchedulingEnabled = false;

  // Boundaries already handled, so one can never be selected twice.
  final Set<DateTime> _processedBoundaries = <DateTime>{};

  /// When the armed refresh will run, or null when nothing is scheduled.
  @visibleForTesting
  DateTime? get boundaryDueAt => _boundaryDueAt;

  /// The earliest cached program start or end that is after now and
  /// unprocessed.
  @visibleForTesting
  DateTime? get nextBoundaryAt => _nextBoundary(_now());

  /// Arms a one-shot refresh on the next unprocessed future program boundary.
  ///
  /// Boundary fetches preserve the guide viewport. Carousel prewarming uses
  /// [refreshCarouselPrograms] for a bounded rolling window instead.
  ///
  /// This view model isn't a lifecycle observer: the surface that owns it must
  /// call this again on app resume, because timers don't fire while suspended.
  void scheduleBoundaryRefresh() {
    if (_disposed || listingsAccessDenied) return;
    _boundarySchedulingEnabled = true;
    _boundaryTimer?.cancel();
    _boundaryTimer = null;
    final now = _now();
    _processedBoundaries.removeWhere(
      (b) => b.isBefore(now.subtract(const Duration(hours: 1))),
    );

    // The armed boundary has passed without firing (suspension, or data that
    // was already expired): refresh once now rather than scheduling in the past.
    final due = _boundaryDueAt;
    _boundaryDueAt = null;
    if (due != null && !due.isAfter(now)) {
      unawaited(handleBoundaryElapsed());
      return;
    }
    if (_failedReplacementIds.isNotEmpty) {
      // Keep the earlier failure retry instead of scheduling a later refresh.
      final retryAt = due ?? now.add(failureBackoff);
      _arm(retryAt.difference(now), retryAt);
      return;
    }

    final next = _nextBoundary(now);
    if (next == null) {
      // A non-empty schedule with no future boundary is already stale. An
      // actually empty schedule has nothing to refresh and falls back to the
      // surface's quarter-hour tick.
      if (_boundaries().isNotEmpty) unawaited(handleBoundaryElapsed());
      return;
    }
    _arm(next.difference(now), next);
  }

  /// Gives an empty or exhausted schedule its quarter-hour fallback refresh.
  /// A failed-row retry normally owns its timer, but it leaves empty rows out.
  Future<void> refreshAtQuarterHour() async {
    if (_disposed || listingsAccessDenied || _boundaryRefreshInFlight) return;
    if (_boundaryDueAt != null &&
        (_failedReplacementIds.isEmpty ||
            !_programsLoadedIds.any((id) => _programsByChannel[id]?.isNotEmpty != true))) {
      return;
    }
    await handleBoundaryElapsed(forceRefresh: true);
  }

  /// Atomically refreshes loaded carousel channels around the current time.
  ///
  /// The bounded range is independent of the guide viewport. Concurrent calls
  /// coalesce, and a failed or stale response preserves the existing cache.
  Future<void> refreshCarouselPrograms() {
    if (_disposed || listingsAccessDenied) return Future<void>.value();
    _boundarySchedulingEnabled = true;
    final inFlight = _carouselRefreshInFlight;
    if (inFlight != null) return inFlight;

    late Future<void> tracked;
    tracked = _refreshCarouselPrograms().whenComplete(() {
      if (identical(_carouselRefreshInFlight, tracked)) {
        _carouselRefreshInFlight = null;
      }
    });
    _carouselRefreshInFlight = tracked;
    return tracked;
  }

  /// Stops the boundary refresh. Call when the surface is torn down.
  void cancelBoundaryRefresh() {
    _boundarySchedulingEnabled = false;
    _boundaryTimer?.cancel();
    _boundaryTimer = null;
    _boundaryDueAt = null;
  }

  @override
  void dispose() {
    _disposed = true;
    _finishPendingWindow();
    _openingLineup?.complete(false);
    _openingLineup = null;

    _programGeneration++;
    _loadGeneration++;
    cancelBoundaryRefresh();
    _artworkNotifyCoalesce?.cancel();
    _artworkPrefetchQueue.clear();
    _artworkQueued.clear();
    _artworkInFlight.clear();
    _artworkCache.clear();
    _artworkByContentKey.clear();
    super.dispose();
  }

  void _arm(Duration delay, DateTime dueAt) {
    if (_disposed) return;
    _boundaryTimer?.cancel();
    _boundaryDueAt = dueAt;
    _boundaryTimer = Timer(delay, () {
      // An in-flight refresh checks the deadline before scheduling its next retry.
      _boundaryTimer = null;
      _boundaryDueAt = null;
      unawaited(handleBoundaryElapsed());
    });
  }

  void _armRetry(Duration delay) => _arm(delay, _now().add(delay));

  /// Runs the boundary refresh: promote from cache where the schedule already
  /// covers the new time, request only where coverage must be extended.
  @visibleForTesting
  Future<void> handleBoundaryElapsed({bool forceRefresh = false}) async {
    if (_disposed || _boundaryRefreshInFlight) return;
    _boundaryRefreshInFlight = true;
    _boundaryTimer?.cancel();
    _boundaryTimer = null;
    _boundaryDueAt = null;

    final now = _now();
    for (final boundary in _boundaries()) {
      if (!boundary.isAfter(now)) _processedBoundaries.add(boundary);
    }

    if (!forceRefresh &&
        _failedReplacementIds.isEmpty &&
        !_coverageLapsed(now)) {
      // The next program is already cached, so the cells promote in place.
      _boundaryRefreshInFlight = false;
      _notifyListeners();
      _rearmBoundaryIfEnabled();
      return;
    }

    final before = _coverageEnd();
    try {
      if (!await _refreshLoadedChannels(now, includeEmpty: forceRefresh) || _disposed) {
        _boundaryRefreshInFlight = false;
        _scheduleAfterIncompleteRefresh();
        return;
      }
    } catch (_) {
      _boundaryRefreshInFlight = false;
      _scheduleAfterIncompleteRefresh(backOff: true);
      return;
    }

    _boundaryRefreshInFlight = false;
    if (!_boundarySchedulingEnabled) return;
    final after = _coverageEnd();
    if (after == null || (before != null && !after.isAfter(before))) {
      _armRetry(noNewCoverageRetry);
      return;
    }
    scheduleBoundaryRefresh();
  }

  Future<void> _refreshCarouselPrograms() async {
    final now = _now();
    final ids = _programsLoadedIds.toList();
    if (ids.isEmpty) {
      scheduleBoundaryRefresh();
      return;
    }

    final timerAtStart = _boundaryTimer;
    final generation = ++_programGeneration;
    final session = userDataSync.session;
    final from = now.subtract(rollingRefreshLookback);
    final to = now.add(rollingRefreshHorizon);

    ({
      Map<String, List<GuideProgram>> programs,
      Set<String> failedChannelIds,
    })? replacements;
    try {
      replacements = await _fetchProgramReplacements(
        ids,
        from: from,
        to: to,
        generation: generation,
      );
    } catch (_) {
      _scheduleAfterIncompleteRefresh(timerAtStart: timerAtStart, backOff: true);
      return;
    }

    if (replacements == null || _disposed ||
        generation != _programGeneration ||
        session != userDataSync.session) {
      _scheduleAfterIncompleteRefresh(timerAtStart: timerAtStart);
      return;
    }
    _programsByChannel.addAll(replacements.programs);
    _failedReplacementIds.removeAll(ids);
    _failedReplacementIds.addAll(replacements.failedChannelIds);
    _retryRollingRange = replacements.failedChannelIds.isNotEmpty;
    _processedBoundaries.removeWhere((boundary) => !boundary.isAfter(now));
    _notifyListeners();
    if (_failedReplacementIds.isNotEmpty) {
      if (_boundarySchedulingEnabled) _armRetry(failureBackoff);
    } else {
      _scheduleAfterRollingRefresh();
    }
  }

  /// Guide refreshes span the viewport. Carousel refreshes stay close to now
  /// even when the player has been open for hours.
  Future<bool> _refreshLoadedChannels(
    DateTime now, {
    bool includeAll = false,
    bool includeEmpty = false,
  }) {
    final ids = <String>{
      ..._failedReplacementIds,
      if (includeAll) ..._failedProgramIds,
      for (final id in _programsLoadedIds)
        if (includeAll ||
            _failedReplacementIds.isEmpty ||
            ((includeEmpty || _programsByChannel[id]?.isNotEmpty == true) &&
                (_programsByChannel[id]?.every((p) => !p.endDate.isAfter(now)) ?? true)))
          id,
    }.toList();
    if (_usesPlaybackLineup ||
        (_retryRollingRange && !includeAll && _failedReplacementIds.isNotEmpty)) {
      return replacePrograms(
        channelIds: ids,
        from: now.subtract(rollingRefreshLookback),
        to: now.add(rollingRefreshHorizon),
      );
    }
    final from = _windowStart.isBefore(now) ? _windowStart : now;
    final rolling = now.add(_guideWindow);
    final to = rolling.isAfter(_windowEnd) ? rolling : _windowEnd;

    return replacePrograms(channelIds: ids, from: from, to: to);
  }

  void _scheduleAfterRollingRefresh() {
    if (!_boundarySchedulingEnabled) return;
    if (_nextBoundary(_now()) == null && _boundaries().isNotEmpty) {
      _armRetry(noNewCoverageRetry);
    } else {
      scheduleBoundaryRefresh();
    }
  }

  void _scheduleAfterIncompleteRefresh({Timer? timerAtStart, bool backOff = false}) {
    if (!_boundarySchedulingEnabled || listingsAccessDenied) return;
    // Preserve a timer that other work installed while this refresh was running.
    if (_boundaryTimer != null && !identical(_boundaryTimer, timerAtStart)) return;
    final now = _now();
    final due = _boundaryDueAt;
    if (backOff || pendingWindowResult != null ||
        (due != null && !due.isAfter(now)) ||
        (_nextBoundary(now) == null && _boundaries().isNotEmpty)) {
      final retryAt = now.add(failureBackoff);
      if (due == null || !due.isAfter(now) || retryAt.isBefore(due)) {
        _arm(failureBackoff, retryAt);
      }
    } else {
      scheduleBoundaryRefresh();
    }
  }

  void _rearmBoundaryIfEnabled() {
    if (_boundarySchedulingEnabled && !_disposed) scheduleBoundaryRefresh();
  }

  Future<({
    Map<String, List<GuideProgram>> programs,
    Set<String> failedChannelIds,
  })?> _fetchProgramReplacements(
    List<String> ids, {
    required DateTime from,
    required DateTime to,
    required int generation,
    int? gridPage,
  }) async {
    final session = userDataSync.session;
    final windowRequest = _windowRequest;
    bool current() =>
        !_disposed &&
        generation == _programGeneration &&
        (gridPage == null || gridPage == _pageGeneration) &&
        session == userDataSync.session &&
        windowRequest == _windowRequest;
    final replacements = <String, List<GuideProgram>>{};
    final failed = <String>{};
    var consecutiveTransportFailures = 0;
    for (var i = 0; i < ids.length; i += _programBatchSize) {
      if (!current()) return null;
      final chunk = ids.sublist(i, min(i + _programBatchSize, ids.length));
      try {
        final reply = await _fetchPrograms(chunk, from: from, to: to, current: current);
        if (reply == null || !current()) return null;
        final failedInBatch = reply.failedChannelIds;
        consecutiveTransportFailures = 0;
        failed.addAll(failedInBatch);
        for (final id in chunk) {
          if (!failedInBatch.contains(id)) {
            replacements[id] = reply.programs[id] ?? <GuideProgram>[];
          }
        }
      } catch (error) {
        if (session != userDataSync.session ||
            windowRequest != _windowRequest ||
            (!_accessDenied(error) && !current())) {
          return null;
        }
        if (_temporaryListingsFailure(error)) {
          failed.addAll(chunk);
          if (++consecutiveTransportFailures >= 2) {
            // Let untouched stations go first on the next retry.
            return (programs: replacements, failedChannelIds: {...ids.skip(i + chunk.length), ...failed});
          }
          continue;
        }
        if (_accessDenied(error) ||
            (gridPage == null && _listingsDecodeError(error) == null)) {
          rethrow;
        }
        failed.addAll(chunk);
        consecutiveTransportFailures = 0;
      }
    }
    return (programs: replacements, failedChannelIds: failed);
  }

  Iterable<DateTime> _boundaries() => _programsByChannel.values.expand(
    (programs) => programs.expand((p) => [p.startDate, p.endDate]),
  );

  DateTime? _nextBoundary(DateTime now) {
    DateTime? next;
    for (final boundary in _boundaries()) {
      if (!boundary.isAfter(now)) continue;
      if (_processedBoundaries.contains(boundary)) continue;
      if (next == null || boundary.isBefore(next)) next = boundary;
    }
    return next;
  }

  /// The latest program end held for any channel.
  DateTime? _coverageEnd() {
    DateTime? end;
    for (final boundary in _boundaries()) {
      if (end == null || boundary.isAfter(end)) end = boundary;
    }
    return end;
  }

  /// True when some channel with cached programs has run out of them, which is
  /// the only case a local promotion can't cover.
  bool _coverageLapsed(DateTime now) {
    for (final programs in _programsByChannel.values) {
      if (programs.isEmpty) continue;
      final end = programs
          .map((p) => p.endDate)
          .reduce((a, b) => a.isAfter(b) ? a : b);
      if (!end.isAfter(now)) return true;
    }
    return false;
  }

  /// Requests the guide for one set of channels over one range, with
  /// images/user-data disabled to keep the payload small.
  ///
  /// A read of the displayed window can still fill its rows while a move waits.
  /// Returns null for a denial that no longer belongs to the active request.
  /// [channelsForDenial] keeps rows superseded by newer category replies out of a denial.
  Future<Map<String, dynamic>?> _fetchGuide({
    required List<String> channelIds,
    required DateTime from,
    required DateTime to,
    GuideFilter? category,
    bool Function()? current,
    List<String> Function()? channelsForDenial,
    bool forWindowMove = false,
  }) async {
    final generation = _programGeneration;
    final lineup = _lineupRequest;
    final page = _pageGeneration;
    final window = _windowRequest;
    final session = userDataSync.session;
    final ownsWindow = forWindowMove || pendingWindowResult == null;
    try {
      return await _client.liveTvApi.getGuide(
        startDate: from,
        endDate: to,
        channelIds: channelIds,
        isMovie: category == GuideFilter.movies ? true : null,
        isSeries: category == GuideFilter.series ? true : null,
        isSports: category == GuideFilter.sports ? true : null,
        isNews: category == GuideFilter.news ? true : null,
        isKids: category == GuideFilter.kids ? true : null,
        fields: _fields,
        enableTotalRecordCount: false,
        enableImages: false,
        enableUserData: false,
        userId: _client.userId,
      );
    } on DioException catch (error) {
      if (!_accessDenied(error)) rethrow;
      if (!ownsWindow || window != _windowRequest) return null;
      final deniedIds = channelsForDenial?.call() ?? channelIds;
      if (deniedIds.isEmpty) return null;
      if (!_disposed &&
          generation == _programGeneration &&
          lineup == _lineupRequest &&
          (current?.call() ?? true) &&
          page == _pageGeneration &&
          session == userDataSync.session &&
          (_groupAccount == null ||
              _groupAccount == (_client.baseUrl, _client.userId))) {
        _discardDeniedListings(deniedIds, error);
      }
      rethrow;
    }
  }

  void _discardDeniedListings(List<String> ids, DioException error) {
    _loadGeneration++;
    _programGeneration++;
    _categoryRequest++;
    _categoryFetchInFlight = false;
    _categoryLoadedFor = null;
    for (final id in ids) {
      _programsByChannel.remove(id);
      _programsLoadedIds.remove(id);
      _categoryPrograms.remove(id);
      _categoryQueriedIds.remove(id);
    }
    _programsHighWater = 0;
    _categoryHighWater = 0;
    cancelBoundaryRefresh();
    _listingsStatePage = _pageGeneration;
    _reloadOnEntry = true;
    _error = error;
    _state = GuideState.error;
    _notifyListeners();
  }

  Future<({
    Map<String, List<GuideProgram>> programs,
    Set<String> failedChannelIds,
  })?> _fetchPrograms(
    List<String> channelIds, {
    GuideFilter? category,
    DateTime? from,
    DateTime? to,
    bool Function()? current,
    List<String> Function()? channelsForDenial,
    bool forWindowMove = false,
  }) async {
    if (channelIds.isEmpty) {
      return (
        programs: <String, List<GuideProgram>>{},
        failedChannelIds: <String>{},
      );
    }
    final response = await _fetchGuide(
      channelIds: channelIds,
      from: from ?? _windowStart,
      to: to ?? _windowEnd,
      category: category,
      current: current,
      channelsForDenial: channelsForDenial,
      forWindowMove: forWindowMove,
    );
    if (response == null) return null;
    final byChannel = _parsePrograms(response);
    final failed = _failedGuideIds(response);
    byChannel.removeWhere((id, _) => failed.contains(id));
    if (category != null) {
      byChannel.removeWhere((_, programs) {
        programs.removeWhere((p) => !_matches(category, p));
        return programs.isEmpty;
      });
    }
    return (programs: byChannel, failedChannelIds: failed);
  }

  Set<String> _failedGuideIds(Map<String, dynamic> response) => {
    for (final id in response['FailedChannelIds'] as List? ?? const [])
      if (id is String) id,
  };

  /// Parses a guide response into start-ordered programs keyed by channel id.
  Map<String, List<GuideProgram>> _parsePrograms(
    Map<String, dynamic> response,
  ) {
    final items = (response['Items'] as List?) ?? [];
    final byChannel = <String, List<GuideProgram>>{};
    for (final raw in items.cast<Map<String, dynamic>>()) {
      final program = _programFromRaw(raw);
      if (program == null) continue;
      (byChannel[program.channelId] ??= <GuideProgram>[]).add(program);
    }

    for (final programs in byChannel.values) {
      programs.sort((a, b) => a.startDate.compareTo(b.startDate));
    }
    return byChannel;
  }

  /// Shared by the batch guide parser and the single-program artwork lookup.
  /// Returns null when the raw item is missing what a [GuideProgram] needs.
  GuideProgram? _programFromRaw(Map<String, dynamic> raw) {
    final channelId = raw['ChannelId']?.toString();
    if (channelId == null) return null;

    final start = parseServerDate(raw['StartDate']);
    final end = parseServerDate(raw['EndDate']);
    if (start == null || end == null) return null;

    return GuideProgram(
      id: raw['Id']?.toString() ?? '',
      channelId: channelId,
      name: raw['Name'] as String? ?? '',
      startDate: start.toLocal(),
      endDate: end.toLocal(),
      overview: raw['Overview'] as String?,
      // Some guide sources deliver EpisodeTitle with literal backslash-escaped
      // quotes (`\"Raygun\"`) even though the same program's Overview does
      // not, so this field alone needs unescaping.
      episodeTitle: (raw['EpisodeTitle'] as String?)?.replaceAll(r'\"', '"'),
      isMovie: raw['IsMovie'] == true,
      isSeries: raw['IsSeries'] == true,
      isSports: raw['IsSports'] == true,
      isNews: raw['IsNews'] == true,
      isKids: raw['IsKids'] == true,
      isPremiere: raw['IsPremiere'] == true,
      hasTimer: raw['TimerId'] != null,
      hasSeriesTimer: raw['SeriesTimerId'] != null,
      rawData: raw,
    );
  }

  /// Per-program artwork, keyed by program id. `null` means "looked up and
  /// confirmed there is none" (see [artworkSourceFor]) — a genuine negative
  /// result is cached like a positive one, so a channel the user scrolls
  /// back and forth across never re-issues the same request. A failed
  /// lookup (network/server error) is NOT cached here; see
  /// [_fetchArtworkSource].
  ///
  /// A plain map literal is a [LinkedHashMap], so insertion order survives:
  /// past the cap, [_insertWithCap] drops the oldest entry rather than the
  /// whole cache, so one channel's worth of scrolling never costs every other
  /// channel's already-resolved artwork.
  final Map<String, GuideArtworkSource?> _artworkCache = {};

  /// Well above what one submission can hold, since callers only queue the
  /// rows around the viewport. That headroom is what keeps an eviction from
  /// being re-queued, re-fetched, and evicting something else in turn.
  static const _artworkCacheCap = 2000;

  @visibleForTesting
  static int get artworkCacheCap => _artworkCacheCap;

  /// Secondary cache keyed by content (name + episode title) rather than
  /// program id, so a repeat airing of an already-resolved episode is a cache
  /// hit instead of a fetch. Same cap and eviction as [_artworkCache].
  final Map<String, GuideArtworkSource?> _artworkByContentKey = {};

  /// The key [_artworkByContentKey] is keyed on. `\u0000` separates the two
  /// fields since it cannot appear in either.
  String _contentKeyFor(GuideProgram program) {
    final episode = program.episodeTitle?.trim() ?? '';
    // Without an episode title the name alone would be the whole key, and
    // generic names recur across unrelated channels.
    return episode.isEmpty
        ? '${program.name}\u0000CH\u0000${program.channelId}'
        : '${program.name}\u0000$episode';
  }

  /// Inserts [value] under [key] in [cache], evicting the oldest entry first
  /// once [_artworkCacheCap] is reached.
  void _insertWithCap(
    Map<String, GuideArtworkSource?> cache,
    String key,
    GuideArtworkSource? value,
  ) {
    // Without this, re-inserting a key already present evicts an unrelated
    // entry to make room the map never needed.
    cache.remove(key);
    if (cache.length >= _artworkCacheCap) {
      cache.remove(cache.keys.first);
    }
    cache[key] = value;
  }

  /// In-flight artwork fetches keyed by program id, so concurrent callers for
  /// the same program share one request instead of issuing duplicates.
  final Map<String, Future<GuideArtworkSource?>> _artworkInFlight = {};

  bool hasArtworkResult(String programId) => _artworkCache.containsKey(programId);

  GuideArtworkSource? cachedArtworkFor(String programId) =>
      _artworkCache[programId];

  /// [getGuide] disables images for its whole batch to keep the payload small
  /// (issue #666), so a program's own `ImageTags` never comes back from the
  /// bulk fetch even when the server has one on file — confirmed on a live
  /// server: the same program id carries `ImageTags.Primary` through
  /// `/LiveTv/Programs/Recommended` but not through `/LiveTv/Programs`. This
  /// re-fetches one program, images enabled, to get what the bulk fetch
  /// can't. Safe to call for anything — [queueArtworkPrefetch] and a call
  /// site's own debounced on-focus lookup can both land here for the same
  /// program, and concurrent callers for the same id share a single
  /// in-flight request.
  Future<GuideArtworkSource?> artworkSourceFor(
    GuideProgram program,
  ) {
    // A program that already carries its art needs no lookup. The prefetch
    // path skips these too, so this only catches the on-focus caller.
    if (program.artworkSource case final source?) {
      return Future.value(source);
    }
    if (_artworkCache.containsKey(program.id)) {
      return Future.value(_artworkCache[program.id]);
    }
    final contentKey = _contentKeyFor(program);
    if (_artworkByContentKey.containsKey(contentKey)) {
      final result = _artworkByContentKey[contentKey];
      _insertWithCap(_artworkCache, program.id, result);
      return Future.value(result);
    }
    if (_artworkLookupsDisabled) return Future.value(null);
    final inFlight = _artworkInFlight[program.id];
    if (inFlight != null) return inFlight;

    final future = _fetchArtworkSource(program);
    _artworkInFlight[program.id] = future;
    return future.whenComplete(() => _artworkInFlight.remove(program.id));
  }

  /// Trips after [_artworkFailureLimit] lookups fail in a row and stays
  /// tripped for the life of the view model.
  ///
  /// Failures aren't cached per program, so a server that can't answer
  /// `/LiveTv/Programs/{id}` at all would otherwise be asked again for every
  /// program in the lineup every time the queue is resubmitted. A run that
  /// long is enough to conclude the route isn't going to start working, and
  /// the guide falls back to channel logos.
  bool _artworkLookupsDisabled = false;
  int _artworkConsecutiveFailures = 0;
  static const _artworkFailureLimit = 8;

  @visibleForTesting
  bool get artworkLookupsDisabled => _artworkLookupsDisabled;

  Future<GuideArtworkSource?> _fetchArtworkSource(
    GuideProgram program,
  ) async {
    final GuideArtworkSource? result;
    try {
      final raw = await _client.liveTvApi.getProgram(
        program.id,
        userId: _client.userId,
      );
      result = _programFromRaw(raw)?.artworkSource;
    } catch (_) {
      // A transient network/server failure is not proof there is no
      // artwork. Leave both caches untouched so a later call retries,
      // instead of permanently suppressing this program and every other
      // program sharing its content key. A sustained run is a different
      // thing, and [_artworkLookupsDisabled] catches that.
      _artworkConsecutiveFailures++;
      if (_artworkConsecutiveFailures >= _artworkFailureLimit) {
        _artworkLookupsDisabled = true;
        _artworkPrefetchQueue.clear();
        _artworkQueued.clear();
      }
      return null;
    }
    _artworkConsecutiveFailures = 0;
    _insertWithCap(_artworkCache, program.id, result);
    _insertWithCap(_artworkByContentKey, _contentKeyFor(program), result);
    _scheduleArtworkNotify();
    return result;
  }

  /// Background prefetch, throttled to [_artworkPrefetchConcurrency]
  /// concurrent requests so a big lazily-loaded channel batch can't turn into
  /// exactly the kind of all-at-once load issue #666 was about, just spread
  /// across many small requests instead of one huge one. Cheap to call
  /// often — already-cached or already-queued programs are skipped for the
  /// cost of a couple of lookups. Bounded to [_artworkPrefetchHorizon] ahead
  /// of now; a program beyond that still resolves on demand through
  /// [artworkSourceFor] when the user actually focuses it.
  final Queue<GuideProgram> _artworkPrefetchQueue = Queue<GuideProgram>();
  final Set<String> _artworkQueued = {};
  int _artworkPrefetchActive = 0;
  static const _artworkPrefetchConcurrency = 3;

  /// How far ahead of now the speculative prefetch reaches.
  static const _artworkPrefetchHorizon = Duration(hours: 6);

  /// Queues [programs] for background artwork prefetch. When [replace] is
  /// true, the pending queue is dropped first, so a caller re-submitting for
  /// a new viewport doesn't leave stale, now-off-screen programs queued
  /// ahead of it — only entries not yet dequeued are affected; a fetch
  /// already in flight runs to completion either way and is never
  /// cancelled or double-counted.
  void queueArtworkPrefetch(
    Iterable<GuideProgram> programs, {
    bool replace = false,
  }) {
    if (replace) {
      // Safe to clear both wholesale: _pumpArtworkPrefetch removes an id
      // from _artworkQueued the moment it dequeues it, before the fetch
      // starts, so nothing in-flight is ever tracked in _artworkQueued.
      _artworkPrefetchQueue.clear();
      _artworkQueued.clear();
    }
    if (_artworkLookupsDisabled) return;
    final horizon = _now().add(_artworkPrefetchHorizon);
    for (final program in programs) {
      if (program.startDate.isAfter(horizon)) continue;
      if (program.artworkSource != null) continue;
      if (_artworkCache.containsKey(program.id)) continue;
      if (!_artworkQueued.add(program.id)) continue;
      _artworkPrefetchQueue.add(program);
    }
    _pumpArtworkPrefetch();
  }

  void _pumpArtworkPrefetch() {
    while (!_disposed &&
        _artworkPrefetchActive < _artworkPrefetchConcurrency &&
        _artworkPrefetchQueue.isNotEmpty) {
      final program = _artworkPrefetchQueue.removeFirst();
      _artworkQueued.remove(program.id);
      if (_artworkCache.containsKey(program.id)) continue;
      _artworkPrefetchActive++;
      unawaited(
        artworkSourceFor(program).whenComplete(() {
          _artworkPrefetchActive--;
          if (!_disposed) _pumpArtworkPrefetch();
        }),
      );
    }
  }

  /// A prefetch backlog can resolve dozens of items a second; coalescing
  /// keeps that from rebuilding the whole guide once per item.
  Timer? _artworkNotifyCoalesce;

  void _scheduleArtworkNotify() {
    _artworkNotifyCoalesce ??= Timer(const Duration(milliseconds: 200), () {
      _artworkNotifyCoalesce = null;
      if (!_disposed) _notifyListeners();
    });
  }

  /// Fetches programs for one batch of channels over the current window and
  /// merges them into the cache.
  Future<bool> _loadProgramsBatch(
    List<GuideChannel> batch, {
    bool allowDecodeRetry = false,
  }) => traceAsync(
    'mf.guide.loadPrograms',
    () => _fetchProgramsBatch(batch, allowDecodeRetry: allowDecodeRetry),
  );

  Future<bool> _fetchProgramsBatch(
    List<GuideChannel> batch, {
    required bool allowDecodeRetry,
  }) async {
    final generation = _programGeneration;
    final session = userDataSync.session;
    final page = _pageGeneration;
    final windowRequest = _windowRequest;
    bool current() =>
        !_disposed &&
        generation == _programGeneration &&
        session == userDataSync.session;
    bool canJoin() =>
        page == _pageGeneration && windowRequest == _windowRequest && current();
    // Two requests out for one channel would append its programs twice, so a
    // channel already asked for waits on that request instead.
    final ids = <String>[];
    final inFlight = <Future<void>>[];
    for (final c in batch) {
      if (_programsLoadedIds.contains(c.id)) continue;
      final pending = _programsPending[c.id];
      if (pending != null && pending.canJoin()) {
        inFlight.add(pending.done);
      } else {
        ids.add(c.id);
      }
    }
    if (ids.isNotEmpty) {
      final done = Completer<void>();
      for (final id in ids) {
        _programsPending[id] = (generation: generation, canJoin: canJoin, done: done.future);
      }
      bool ownsRead(String id) => _programsPending[id]?.done == done.future;
      var savedListings = false;
      try {
        // A channel can keep playing after its original guide window has passed.
        final now = _usesPlaybackLineup && _state == GuideState.ready
            ? _now()
            : null;
        Future<Map<String, dynamic>?> read() async {
          if (!current() || windowRequest != _windowRequest) return null;
          return _fetchGuide(
            channelIds: ids,
            from: now?.subtract(rollingRefreshLookback) ?? _windowStart,
            to: now?.add(rollingRefreshHorizon) ?? _windowEnd,
            // A retry starts a new HTTP call but still belongs to this page.
            current: canJoin,
          );
        }

        // Share the retry between cards waiting for the same listings.
        final response = _usesPlaybackLineup
            ? await retryOnTransientFailure(
                read,
                backoff: const [Duration(milliseconds: 250)],
              )
            : await read();
        if (!current()) return false;
        if (response == null) {
          if (!_usesPlaybackLineup && page == _pageGeneration) {
            _failedProgramIds.addAll(
              ids.where((id) => ownsRead(id) && !_programsLoadedIds.contains(id)),
            );
          }
          return false;
        }

        final parsed = _parsePrograms(response);
        final failed = _failedGuideIds(response);
        for (final id in ids) {
          // A newer request can replace this read and finish before it.
          if (!ownsRead(id)) continue;
          // A newer page can finish with a retryable failure before this read.
          if (page != _pageGeneration && _failedProgramIds.contains(id)) continue;
          if (failed.contains(id)) {
            if (page == _pageGeneration) _failedProgramIds.add(id);
            continue;
          }
          _failedProgramIds.remove(id);
          // Don't overwrite newer listings if a page refresh finished first.
          if (_programsLoadedIds.add(id)) {
            _programsByChannel[id] = parsed[id] ?? <GuideProgram>[];
            savedListings = true;
          }
        }
      } catch (error) {
        final transientFailure = _temporaryListingsFailure(error) &&
            (error is! DioException || error.type != DioExceptionType.cancel);
        final carouselFailure = _usesPlaybackLineup &&
            error is DioException &&
            !_accessDenied(error) &&
            error.type != DioExceptionType.cancel;
        final decodeFailure = allowDecodeRetry &&
            !_accessDenied(error) &&
            _listingsDecodeError(error) != null;
        if (!transientFailure && !carouselFailure && !decodeFailure) rethrow;
        if (!current() || page != _pageGeneration) return false;
        _failedProgramIds.addAll(ids.where(ownsRead));
      } finally {
        for (final id in ids) {
          if (ownsRead(id)) {
            _programsPending.remove(id);
          }
        }
        done.complete();
        // A reorder can supersede the opening page while its listings are
        // still valid. Its caller no longer publishes a page notification.
        if (savedListings && page != _pageGeneration &&
            windowRequest == _windowRequest && current()) {
          _notifyListeners();
        }
      }
    }
    await Future.wait(inFlight);
    return generation == _programGeneration;
  }

  void _notifyListeners() {
    if (!_disposed) notifyListeners();
  }
}
