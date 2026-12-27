import 'dart:async';
import 'dart:collection';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../l10n/current_app_localizations.dart';
import '../../preference/preference_constants.dart';
import '../../preference/user_preferences.dart';
import '../../util/accent_folding.dart';
import '../../util/trace.dart';
import '../repositories/item_mutation_repository.dart';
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
    final synced = userDataSync.favoriteFor(id);
    if (synced == null || synced == isFavorite) return this;
    final current = rawData['UserData'];
    return GuideChannel(
      id: id,
      name: name,
      number: number,
      imageTag: imageTag,
      isFavorite: synced,
      rawData: {
        ...rawData,
        'UserData': {if (current is Map) ...current, 'IsFavorite': synced},
      },
    );
  }

  /// [channels] with synced user data applied, or null when none changed.
  static List<GuideChannel>? withSyncedUserDataAll(
    List<GuideChannel> channels,
  ) {
    final updated = [for (final c in channels) c.withSyncedUserData()];
    for (var i = 0; i < updated.length; i++) {
      if (!identical(updated[i], channels[i])) return updated;
    }
    return null;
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

  /// "S1:E3", or null without both numbers.
  String? get seasonEpisodeLabel =>
      switch ((rawData['ParentIndexNumber'], rawData['IndexNumber'])) {
        (final int season, final int episode) =>
          currentAppLocalizations().seasonEpisodeLabel(season, episode),
        _ => null,
      };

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
typedef GuidePlaybackResult = ({String channelId, GuideFilterChoice filter});

/// A tune request and the guide lineup it came from.
class GuidePlaybackSelection {
  final List<GuideChannel> channels;
  final int index;
  final GuideFilterChoice filter;

  const GuidePlaybackSelection({
    required this.channels,
    required this.index,
    required this.filter,
  });

  GuideChannel get channel => channels[index];
}

enum GuideState { loading, ready, error }

/// Per-channel program fetch state, distinct from the guide-wide [GuideState].
enum GuideChannelLoadState { loaded, loading, failed }

class LiveTvGuideViewModel extends ChangeNotifier {
  final MediaServerClient _client;
  final bool _includeChannelGroups;
  String? _previewChannelId;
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
  Duration get guideWindow => _guideWindow;

  // How many of [_channels] (in order) have had their programs requested.
  int _programsHighWater = 0;

  // Records the requested range even when a channel had no programs in it.
  final _programsLoadedWindows = <String, (DateTime, DateTime)>{};

  // Channel ids with a program request out, the generation it belongs to and
  // when it's done.
  final Map<String, ({int generation, Future<void> done})> _programsPending =
      {};

  bool _loadingMore = false;
  (int, int)? _queuedListingErrorScope;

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

  /// The window moved, and the category's rows still show the old one.
  bool _categoryStale = false;
  Future<void>? _categoryWindowRefresh;
  final Map<String, int> _categoryReadsByChannel = {};
  int _categoryRead = 0;
  GuideFilter? _categoryLoadedFor;
  int _categoryRequest = 0;
  int _categoryActivation = 0;
  bool _categoryFetchInFlight = false;
  // A filter change can replace a listings reload using the same lineup.
  int? _programReloadGeneration;

  // Bumped by every targeted replacement and by every cache reset, so a reply
  // whose window or channel set has since been superseded can be dropped.
  int _programGeneration = 0;
  int _listingRevision = 0;
  int _loadGeneration = 0;
  (int, int, int)? _favoritesRestoreScope;
  bool _reloadOnEntry = false;

  /// [liveTvRecordingRevision] as of the last complete load, so re-entry can
  /// tell that a recording changed elsewhere since.
  int _loadedRecordingRevision = liveTvRecordingRevision.value;
  bool _atLivePosition = true;

  bool get atLivePosition => _atLivePosition;

  /// True while more channels remain to lazily load in scroll order.
  bool get hasMorePrograms => _filter.isProgrammeCategory
      ? !_categoryStale && _categoryHighWater < _channels.length
      : _programsHighWater < _listingChannels.length;

  /// How many channels (in list order) have been requested so far.
  int get programsHighWater => _filter.isProgrammeCategory
      ? _categoryPrograms.length
      : _programsHighWater;

  /// Loaded rows stay usable while a failed page waits for Retry.
  GuideChannelLoadState loadStateFor(String channelId) {
    if (hasProgramsFor(channelId)) return GuideChannelLoadState.loaded;
    return hasFailedPage
        ? GuideChannelLoadState.failed
        : GuideChannelLoadState.loading;
  }

  bool hasProgramsFor(String channelId) => _filter.isProgrammeCategory
      ? _categoryPrograms.containsKey(channelId)
      : hasUnfilteredListingsFor(channelId);

  bool hasUnfilteredListingsFor(String channelId, {DateTime? at}) =>
      _hasLoadedPrograms(channelId, at);

  LiveTvGuideViewModel(
    this._client, {
    ChannelSortBy? initialSortBy,
    DateTime Function()? now,
    this._includeChannelGroups = false,
    this._previewChannelId,
    GuideFilterChoice initialFilter = (GuideFilter.all, null),
  }) : _filter = initialFilter.$1,
       _selectedGroup = initialFilter.$2,
       _sortBy = initialSortBy ?? _savedSortBy(),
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
    final restoreFavorites = _hasCurrentFavoritesRestore;
    _programGeneration++;
    _sortBy = value;
    _channels = List<GuideChannel>.from(_channels)..sort(comparatorFor(value));
    // The lazy-load prefix follows list order, so walk it again from the top.
    // Already-fetched channels are skipped in _loadNextBatch.
    _programsHighWater = 0;
    _categoryHighWater = 0;
    _categoryRequest++;
    _notifyListeners();
    if (restoreFavorites) {
      unawaited(_restoreFavoriteListings());
    } else if (_loadingCategory ||
        (_filter.isProgrammeCategory && _categoryStale)) {
      unawaited(_reloadPrograms());
    } else {
      unawaited(loadMorePrograms());
    }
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
  GuideState get state =>
      _state == GuideState.ready && _listingLoadError != null
      ? GuideState.error
      : _state;

  Object? _error;
  Object? _listingLoadError;
  List<String>? _failedWindowIds;

  bool get _canRetryPage =>
      (_filter != GuideFilter.favorites || _searchingFavorites) && programsHighWater > 0;

  bool get hasFailedWindow =>
      _state == GuideState.ready && _failedWindowIds != null;

  bool get hasFailedPage =>
      _state == GuideState.ready &&
      _listingLoadError != null &&
      _failedWindowIds == null &&
      _canRetryPage;

  Object? get error => _state == GuideState.ready ? _listingLoadError : _error;

  List<GuideChannel> _channels = const [];
  final _channelSearchKeys = <String, String>{};
  int? _lineupSession;

  Map<String, Set<String>> _channelGroups = const {};
  Map<String, int> _groupCounts = const {};
  bool _groupsComplete = false;
  List<String> _availableGroups = const [];
  Set<String>? _programmeCategories;
  String? _selectedGroup;
  String? _groupToRestore;
  (int, String?)? _groupViewer;
  String _channelQuery = '';

  (int, DateTime, DateTime) get _categoryWindowScope =>
      (_categoryRequest, _windowStart, _windowEnd);

  bool get supportsGroupPicker =>
      _includeChannelGroups && _client.liveTvApi is ChannelGroupApi;
  List<String> get availableGroups => _availableGroups;
  String? get selectedGroup => _selectedGroup;
  int channelCountForGroup(String group) => _groupCounts[group] ?? 0;
  Iterable<GuideFilter> get availableProgrammeCategories => filters.where(
    (filter) =>
        filter.isProgrammeCategory &&
        (_programmeCategories?.contains(filter.name) ?? true),
  );

  static int _compareGroups(String a, String b) {
    final order = a.toLowerCase().compareTo(b.toLowerCase());
    return order == 0 ? a.compareTo(b) : order;
  }

  List<String> groupsForChannel(String channelId) {
    final groups = _channelGroups[channelId] ?? const <String>{};
    final selected = _selectedGroup;
    final sorted = groups.where((group) => group != selected).toList()
      ..sort(_compareGroups);
    if (selected != null && groups.contains(selected)) {
      sorted.insert(0, selected);
    }
    return sorted;
  }

  String _channelSearchKey(String value) =>
      _channelSearchKeys.putIfAbsent(value, () => foldForSearch(value));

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
      rows = rows.where((channel) {
        final number = channel.number;
        return _channelSearchKey(channel.name).contains(query) ||
            (number != null && _channelSearchKey(number).contains(query));
      });
    }
    return identical(rows, _channels) ? _channels : rows.toList();
  }

  bool get _hasListingFilter =>
      _selectedGroup != null || _channelQuery.isNotEmpty;
  List<GuideChannel> get _listingChannels =>
      _hasListingFilter ? _channelRows(_channelQuery) : _channels;
  (int, int) get _listingScope => (_programGeneration, _listingRevision);

  bool get _searchingFavorites =>
      _filter == GuideFilter.favorites && _channelQuery.isNotEmpty;

  bool get _favoriteChangeReordersListings =>
      _filter == GuideFilter.favorites || (_sortReadsFavorite && _hasListingFilter);

  void _clearSelectionError() {
    _failedWindowIds = null;
    _listingLoadError = null;
    if (_state != GuideState.error ||
        !_hasListingFilter ||
        _lineupSession != userDataSync.session) {
      return;
    }
    _state = GuideState.ready;
  }

  void setChannelQuery(String text) {
    final query = foldForSearch(text.trim());
    if (_channelQuery == query) return;
    _channelQuery = query;
    // A programme category can't be searched, so typing moves to All Channels.
    if (_filter.isProgrammeCategory) {
      // Don't wait for a category page that is no longer needed.
      _loadingMore = false;
      setFilter(GuideFilter.all);
      return;
    }
    _clearSelectionError();
    _resetListingCursor();
    _notifyListeners();
    if (_state != GuideState.ready) return;
    if (_filter == GuideFilter.favorites && query.isEmpty) {
      unawaited(_restoreFavoriteListings());
    } else {
      unawaited(loadMorePrograms(reportListingError: true));
    }
  }

  // A refresh can retire a batch while its Favorites restore is still pending.
  bool get _hasCurrentFavoritesRestore =>
      _favoritesRestoreScope?.$2 == _listingRevision &&
      _favoritesRestoreScope?.$3 == _categoryRequest;

  Future<void> _ensureFavoriteListings(bool Function() isCurrent) async {
    List<String> missingFavorites() => [
      for (final channel in filteredChannels)
        if (!_programsLoadedWindows.containsKey(channel.id)) channel.id,
    ];
    // A shared request can finish without loading its channels.
    var missing = missingFavorites();
    for (var i = 0; i < 2 && missing.isNotEmpty; i++) {
      await ensureProgramsForChannels(missing, isCurrent: isCurrent);
      if (!isCurrent()) return;
      missing = missingFavorites();
    }
    if (missing.isNotEmpty) {
      throw StateError('Favorite listings did not finish loading');
    }
  }

  Future<void> _restoreFavoriteListings({bool reportError = true}) async {
    final load = _loadGeneration;
    final scope = (_programGeneration, _listingRevision, _categoryRequest);
    _favoritesRestoreScope = scope;
    bool sameSelection() =>
        !_disposed &&
        load == _loadGeneration &&
        scope.$2 == _listingRevision &&
        scope.$3 == _categoryRequest;
    bool ownsRestore() => sameSelection() && scope.$1 == _programGeneration;
    try {
      await _ensureFavoriteListings(ownsRestore);
      if (!ownsRestore()) return;
      if (_listingLoadError != null) {
        _listingLoadError = null;
        _notifyListeners();
      }
    } catch (error) {
      if (!ownsRestore() || !reportError) return;
      _listingLoadError = error;
      _notifyListeners();
    } finally {
      if (_favoritesRestoreScope == scope) {
        _favoritesRestoreScope = null;
        // Refreshes can retire a batch without replacing the Favorites selection.
        if (sameSelection() && scope.$1 != _programGeneration && _failedWindowIds == null) {
          unawaited(_restoreFavoriteListings(reportError: reportError));
        }
      }
    }
  }

  Future<void> _loadLatestFavoritesSearchMatches() async {
    final generation = _loadGeneration;
    bool current() =>
        !_disposed &&
        generation == _loadGeneration &&
        _filter == GuideFilter.favorites;
    while (current()) {
      final scope = _listingScope;
      await _ensureFavoriteListings(() => current() && scope == _listingScope);
      if (scope == _listingScope) return;
    }
  }

  void _resetListingCursor() {
    _listingRevision++;
    _programsHighWater = 0;
    if (_listingLoadError != null &&
        _searchingFavorites &&
        _listingChannels.isEmpty) {
      _listingLoadError = null;
    }
  }

  final Map<String, List<GuideProgram>> _programsByChannel = {};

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

  List<GuideChannel> get filteredChannels =>
      _categoryRows(_channelRows(_channelQuery));

  /// Search picks the starting station. Surfing follows the selected filter.
  List<GuideChannel> get surfingChannels => _categoryRows(_channelRows(''));

  List<GuideChannel> _categoryRows(List<GuideChannel> channels) {
    if (!_filter.isProgrammeCategory) return channels;
    if (_categoryLoadedFor != _filter) return const [];
    return channels
        .where((channel) => _categoryPrograms.containsKey(channel.id))
        .toList();
  }

  List<GuideProgram> programsForChannel(String channelId) =>
      _filter.isProgrammeCategory
      ? _categoryPrograms[channelId] ?? const []
      : _programsByChannel[channelId] ?? [];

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
    if (_sortReadsFavorite) updated.sort(comparatorFor(_sortBy));
    _channels = updated;
    if (_favoriteChangeReordersListings) {
      _resetListingCursor();
    } else if (_sortReadsFavorite) {
      _programsHighWater = 0;
    }
    final recoveringWindow = _recoverFailedFavoritesWindow();
    _notifyListeners();
    if (_filter == GuideFilter.favorites && !_searchingFavorites) {
      unawaited(_restoreFavoriteListings(reportError: recoveringWindow));
    }
    if ((_sortReadsFavorite || _searchingFavorites) &&
        _state == GuideState.ready) {
      unawaited(loadMorePrograms());
    }
  }

  Future<void> toggleChannelFavorite(String channelId) async {
    final index = _channels.indexWhere((c) => c.id == channelId);
    if (index < 0) return;

    final current = _channels[index];
    final next = !current.isFavorite;

    final optimisticRaw = Map<String, dynamic>.from(current.rawData);
    final userData = Map<String, dynamic>.from(
      (optimisticRaw['UserData'] as Map?) ?? const <String, dynamic>{},
    );
    userData['IsFavorite'] = next;
    optimisticRaw['UserData'] = userData;

    final updated = GuideChannel(
      id: current.id,
      name: current.name,
      number: current.number,
      imageTag: current.imageTag,
      isFavorite: next,
      rawData: optimisticRaw,
    );

    _applyChannelUpdate(updated);
    try {
      await ItemMutationRepository(_client)
          .setFavorite(channelId, isFavorite: next);
    } catch (_) {
      _applyChannelUpdate(current);
      rethrow;
    }
  }

  /// Only the favorites-first comparator reads [GuideChannel.isFavorite], so a
  /// toggle under any other sort leaves the lineup where the viewer left it.
  bool get _sortReadsFavorite => _sortBy == ChannelSortBy.favoritesFirst;

  /// Replaces one channel by id and re-sorts when the active sort depends on
  /// what changed. Selection is resolved by id by the screen, so it survives.
  void _applyChannelUpdate(GuideChannel updated) {
    final channels = List<GuideChannel>.from(_channels);
    final at = channels.indexWhere((c) => c.id == updated.id);
    if (at < 0) return;
    channels[at] = updated;
    final resort = _sortReadsFavorite;
    final restoreFavorites = _hasCurrentFavoritesRestore;
    if (resort) channels.sort(comparatorFor(_sortBy));
    _channels = channels;
    if (_favoriteChangeReordersListings) {
      _resetListingCursor();
    } else if (resort) {
      // The lazy-load prefix follows list order, so walk it again from the top.
      // Already-fetched channels are skipped in _loadNextBatch.
      _programsHighWater = 0;
    }
    final recoveringWindow = _recoverFailedFavoritesWindow();
    _notifyListeners();
    if (recoveringWindow && !_searchingFavorites) {
      unawaited(_restoreFavoriteListings());
      return;
    }
    if (restoreFavorites) unawaited(_restoreFavoriteListings());
    if (resort || (_searchingFavorites && _state == GuideState.ready)) {
      unawaited(loadMorePrograms());
    }
  }

  bool _recoverFailedFavoritesWindow() {
    if (_filter != GuideFilter.favorites || _failedWindowIds == null) return false;
    _clearSelectionError();
    return true;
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
    final recordingRevision = liveTvRecordingRevision.value;
    final scope = _categoryWindowScope;
    try {
      if (_filter.isProgrammeCategory) await _refreshCategoryRows();
      // The playing station can be outside the selected lineup.
      final previewChannelId = _previewChannelId;
      final refreshPreview = previewChannelId != null &&
          !_disposed &&
          scope == _categoryWindowScope &&
          nowNextForChannel(previewChannelId).now == null;
      final refreshed = await _refreshLoadedChannels(
        _now(),
        additionalChannelId: refreshPreview ? previewChannelId : null,
      );
      if (refreshed &&
          !_disposed &&
          scope == _categoryWindowScope &&
          previewChannelId == _previewChannelId) {
        _loadedRecordingRevision = recordingRevision;
      }
    } catch (_) {
      if (!_disposed && scope == _categoryWindowScope) {
        await _reloadPrograms(refreshPreview: true);
      }
    }
  }

  /// A category view keeps its own program lists. A recording change doesn't
  /// change which programs belong to the category, so the channels already
  /// shown are fetched again and their lists swapped. A new window can change
  /// them, so every channel checked so far is fetched.
  Future<void> _refreshCategoryRows() async {
    final scope = _categoryWindowScope;
    final filter = _filter;
    final checked = _categoryStale ? _categoryHighWater : 0;
    final channels = [
      for (final (index, channel) in _channels.indexed)
        if (index < checked || _categoryPrograms.containsKey(channel.id))
          channel,
    ];
    final size = _categoryRequestSize(filter);
    final read = ++_categoryRead;
    final fetched = <String, List<GuideProgram>>{};
    for (var i = 0; i < channels.length; i += size) {
      final batch = channels.sublist(i, min(i + size, channels.length));
      fetched.addAll(await _fetchPrograms(batch, category: filter));
      if (_disposed || scope != _categoryWindowScope) return;
    }
    _storeCategoryBatch(channels, fetched, read);
    _categoryStale = false;
    _notifyListeners();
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

  Future<void> retry({DateTime? windowStart}) async {
    if (_disposed || _state == GuideState.loading) return;
    final start = windowStart ?? _windowStart;
    final sameWindow = _state == GuideState.ready && start == _windowStart;
    final sameSession = _lineupSession == userDataSync.session;
    if (sameSession && _failedWindowIds != null) {
      await setWindowStart(start, livePosition: _atLivePosition);
      return;
    }
    final retryPage =
        sameWindow && (_channelQuery.isNotEmpty || hasFailedPage);
    if ((_selectedGroup == null && !retryPage) ||
        !sameSession ||
        state != GuideState.error) {
      await load(windowStart: start, livePosition: _atLivePosition);
      return;
    }
    if (sameWindow) {
      await loadMorePrograms();
      return;
    }
    _windowStart = start;
    _windowEnd = start.add(_guideWindow);
    _guideDate = start;
    await _reloadPrograms(retryPage: true);
  }

  Future<void> _load({
    Duration? window,
    List<String>? initialChannelIds,
    DateTime? windowStart,
    required bool livePosition,
  }) async {
    final loadGeneration = ++_loadGeneration;
    final recordingRevision = liveTvRecordingRevision.value;
    int? openingCategoryActivation;
    bool ownsLoad() =>
        !_disposed &&
        loadGeneration == _loadGeneration &&
        (openingCategoryActivation == null ||
            openingCategoryActivation == _categoryActivation ||
            !_filter.isProgrammeCategory);
    if (window != null) _guideWindow = window;
    _windowStart =
        windowStart ??
        DateTime(_guideDate.year, _guideDate.month, _guideDate.day, _now().hour);
    _windowEnd = _windowStart.add(_guideWindow);
    _atLivePosition = livePosition;
    _lineupSession = null;
    _state = GuideState.loading;
    // A retained category must not claim the new lineup's opening request.
    if (initialChannelIds != null) {
      _resetPrograms();
    } else if (_categoryLoadedFor != null) {
      _resetCategory();
    }
    _notifyListeners();

    try {
      if (!await _fetchChannels(loadGeneration)) return;

      // Let the Guide clear an unavailable category before requesting listings.
      if (_filter.isProgrammeCategory &&
          (_groupCounts.isNotEmpty || _programmeCategories != null)) {
        _notifyListeners();
        if (!ownsLoad()) return;
      }

      final openingFilter = _filter;
      if (initialChannelIds == null) {
        await loadInitialPrograms();
      } else {
        // A targeted open (the carousel) fetches only its neighbourhood. The
        // guide's default still walks the ordered batches.
        await ensureProgramsForChannels(
          initialChannelIds,
          isCurrent: ownsLoad,
          fromPlaybackLineup: true,
        );
      }
      if (_filter.isProgrammeCategory) {
        // The viewer may have started this category while All Channels loaded.
        if (_categoryLoadedFor == _filter) return;
        openingCategoryActivation = _categoryActivation;
        await _walkCategory();
      }
      while (ownsLoad()) {
        if (_filter == GuideFilter.favorites) {
          openingCategoryActivation ??= _categoryActivation;
          try {
            await _loadLatestFavoritesSearchMatches();
          } catch (_) {
            if (_filter == GuideFilter.favorites) rethrow;
          }
          if (!ownsLoad()) return;
        }
        // A viewer can switch from a filtered open to All Channels while its
        // listings are pending. Finish the selection that owns the open.
        if (initialChannelIds != null ||
            (openingFilter == GuideFilter.all &&
                openingCategoryActivation == null &&
                _selectedGroup == null) ||
            _filter != GuideFilter.all ||
            _programsHighWater != 0) {
          break;
        }
        await loadInitialPrograms();
        if (_filter != GuideFilter.favorites) break;
      }
      if (!ownsLoad()) return;
      _state = GuideState.ready;
      _reloadOnEntry = false;
      _loadedRecordingRevision = recordingRevision;
    } catch (e) {
      if (!ownsLoad()) return;
      _setGuideLoadError(e);
    }
    _notifyListeners();
  }

  void _setGuideLoadError(Object error) {
    if (_lineupSession == userDataSync.session && _hasListingFilter) {
      if (_searchingFavorites) {
        // Favorites can load several pages outside the paging loop before one fails.
        _programsHighWater = _listingChannels
            .takeWhile((channel) => _programsLoadedWindows.containsKey(channel.id))
            .length;
      }
      _listingLoadError = error;
      _state = GuideState.ready;
    } else {
      _error = error;
      _state = GuideState.error;
    }
  }

  void updatePlayback(String? channelId, {GuideFilterChoice? filter}) {
    _previewChannelId = channelId;
    if (filter == null) return;
    final (value, group) = filter;
    if (_lineupSession == null) {
      // Discovery will validate the new group when the lineup arrives.
      _groupToRestore = null;
      _filter = value;
      _selectedGroup = group;
    } else if (group != null && !_groupCounts.containsKey(group)) {
      setFilter(GuideFilter.all);
      if (!_groupsComplete) _groupToRestore = group;
    } else {
      setFilter(value, group: group);
    }
  }

  /// Search and programme categories are never combined, so picking a category
  /// always clears the query.
  void setFilter(GuideFilter value, {String? group, bool clearSearch = false}) {
    if (group != null && !_groupCounts.containsKey(group)) return;
    _groupToRestore = null;
    final queryChanged =
        (clearSearch || value.isProgrammeCategory) && _channelQuery.isNotEmpty;
    final filterChanged = _filter != value;
    final leavingCategory = _filter.isProgrammeCategory && !value.isProgrammeCategory;
    final groupChanged = _selectedGroup != group;
    if (!queryChanged && !filterChanged && !groupChanged) return;

    if (queryChanged) _channelQuery = '';
    final replaceOpeningCategory =
        _loadingCategory && !_categoryFetchInFlight && !value.isProgrammeCategory;
    if (filterChanged &&
        _categoryLoadedFor == _filter &&
        (_categoryHighWater == 0 || _state != GuideState.ready) &&
        _channels.isNotEmpty) {
      // The category was left before its first rows finished loading.
      _categoryLoadedFor = null;
    }
    if (filterChanged &&
        _state == GuideState.error &&
        _lineupSession == userDataSync.session) {
      // The channels loaded, only their listings failed.
      _state = GuideState.ready;
    }
    _selectedGroup = group;
    _filter = value;
    _clearSelectionError();
    if (groupChanged ||
        queryChanged ||
        (filterChanged && _channelQuery.isNotEmpty)) {
      _resetListingCursor();
    }
    if (filterChanged) {
      _categoryRequest++;
      if (replaceOpeningCategory) {
        // The lineup is already available. Retire the opening walk and let
        // ordinary paging own the new selection.
        _loadGeneration++;
        _reloadOnEntry = false;
      }
      if (_categoryFetchInFlight || replaceOpeningCategory) {
        _categoryFetchInFlight = false;
        _state = GuideState.ready;
      }
    }
    if ((filterChanged || groupChanged) &&
        _programReloadGeneration == _loadGeneration) {
      unawaited(_reloadPrograms());
      return;
    }
    if (value.isProgrammeCategory &&
        (_categoryLoadedFor != value || _categoryStale)) {
      unawaited(_loadCategoryPrograms());
      return;
    }
    _notifyListeners();
    if (_state != GuideState.ready) return;
    // Favorites can sit anywhere in the lineup, past the lazily-loaded prefix.
    if (value == GuideFilter.favorites &&
        group == null &&
        _channelQuery.isEmpty) {
      unawaited(_restoreFavoriteListings());
    } else if (!value.isProgrammeCategory &&
        (groupChanged || queryChanged || _channelQuery.isNotEmpty ||
            (leavingCategory && _programsHighWater == 0))) {
      unawaited(loadMorePrograms(reportListingError: true));
    }
  }

  /// Looks up a station beyond the category's currently loaded rows.
  Future<void> ensureCategoryChannel(String channelId) async {
    final channel = channelForId(channelId);
    final filter = _filter;
    if (channel == null ||
        !filter.isProgrammeCategory ||
        _categoryLoadedFor != filter ||
        _categoryReadsByChannel.containsKey(channelId)) {
      return;
    }
    final scope = _categoryWindowScope;
    bool current() => !_disposed && scope == _categoryWindowScope;

    try {
      // Keep the old rows together until the new window is ready.
      if (_categoryStale) {
        await _categoryWindowRefresh;
        if (!current() || _categoryStale || _categoryReadsByChannel.containsKey(channelId)) {
          return;
        }
      }
      while (current()) {
        final recordingRevision = liveTvRecordingRevision.value;
        final read = ++_categoryRead;
        final fetched = await _fetchPrograms([channel], category: filter);
        if (!current()) return;
        if (recordingRevision != liveTvRecordingRevision.value) continue;
        _storeCategoryBatch([channel], fetched, read);
        _notifyListeners();
        return;
      }
    } catch (error) {
      debugPrint('Live TV category lookup failed (${error.runtimeType})');
    }
  }

  Future<void> _loadCategoryPrograms() async {
    _categoryActivation++;
    _resetCategory();
    final request = _categoryRequest;
    _categoryFetchInFlight = true;
    _state = GuideState.loading;
    _notifyListeners();
    try {
      await _walkCategory();
      if (request != _categoryRequest) return;
      _state = GuideState.ready;
    } catch (e) {
      if (request != _categoryRequest) return;
      _setGuideLoadError(e);
    }
    _categoryFetchInFlight = false;
    _notifyListeners();
  }

  int _categoryRequestSize(GuideFilter filter) =>
      _serverFilteredCategories.contains(filter)
      ? _categoryBatchSize
      : _programBatchSize;

  Future<void> _walkCategory({int minHighWater = 0}) async {
    final scope = _categoryWindowScope;
    final filter = _filter;
    final size = _categoryRequestSize(filter);
    _categoryLoadedFor = filter;
    final startRows = _categoryPrograms.length;
    while (_categoryHighWater < _channels.length &&
        (_categoryPrograms.length - startRows < _categoryMinRowsPerPage ||
            _categoryHighWater < minHighWater)) {
      final end = min(_categoryHighWater + size, _channels.length);
      final batch = _channels
          .sublist(_categoryHighWater, end)
          .where((c) => !_categoryReadsByChannel.containsKey(c.id))
          .toList();
      final read = ++_categoryRead;
      final Map<String, List<GuideProgram>> fetched;
      try {
        fetched = await _fetchPrograms(batch, category: filter);
      } catch (_) {
        if (_disposed || scope != _categoryWindowScope) return;
        rethrow;
      }
      if (_disposed || scope != _categoryWindowScope) return;
      _categoryHighWater = end;
      _storeCategoryBatch(batch, fetched, read);
      if (fetched.isNotEmpty) _notifyListeners();
    }
  }

  // A page and a station lookup can both request the same station.
  void _storeCategoryBatch(
    List<GuideChannel> channels,
    Map<String, List<GuideProgram>> fetched,
    int read,
  ) {
    for (final channel in channels) {
      if ((_categoryReadsByChannel[channel.id] ?? 0) >= read) continue;
      _categoryReadsByChannel[channel.id] = read;
      final programs = fetched[channel.id];
      if (programs == null) {
        _categoryPrograms.remove(channel.id);
      } else {
        _categoryPrograms[channel.id] = programs;
      }
    }
  }

  bool get _loadingCategory =>
      _state == GuideState.loading &&
      _lineupSession == userDataSync.session &&
      _categoryLoadedFor == _filter;

  void _resetCategory() {
    _categoryPrograms.clear();
    _categoryReadsByChannel.clear();
    _categoryHighWater = 0;
    _categoryStale = false;
    _categoryLoadedFor = null;
    _categoryFetchInFlight = false;
    _categoryRequest++;
  }

  Future<void> setDate(DateTime date) async {
    _guideDate = date;
    _windowStart = DateTime(date.year, date.month, date.day, _windowStart.hour);
    _windowEnd = _windowStart.add(_guideWindow);
    _atLivePosition = false;
    await _reloadPrograms();
  }

  Future<void> shiftWindow(Duration amount) async {
    _windowStart = _windowStart.add(amount);
    _windowEnd = _windowStart.add(_guideWindow);
    _guideDate = _windowStart;
    _atLivePosition = false;
    await _reloadPrograms();
  }

  /// Moves the time window without entering the guide-wide loading state.
  /// Existing rows stay visible until every requested replacement is ready.
  Future<void> setWindowStart(
    DateTime start, {
    bool livePosition = false,
  }) async {
    if (_disposed) return;
    final retryingFailedWindow = start == _windowStart && _failedWindowIds != null;
    if (start == _windowStart && !retryingFailedWindow) {
      _atLivePosition = livePosition;
      return;
    }

    _windowStart = start;
    _windowEnd = start.add(_guideWindow);
    _guideDate = start;
    _atLivePosition = livePosition;
    // The full load will use this window after receiving the new lineup.
    if (_state == GuideState.loading && _lineupSession == null) return;
    if (_loadingCategory) {
      await _reloadPrograms();
      return;
    }
    // A return to the same timestamps must not revive an earlier category page.
    if (_filter.isProgrammeCategory) {
      _categoryRequest++;
      _listingLoadError = null;
    }
    _categoryReadsByChannel.clear();
    _categoryStale = true;
    final ids = retryingFailedWindow
        ? _failedWindowIds!
        : {...?_failedWindowIds, ..._programsLoadedWindows.keys}.toList();
    final selection = (_listingRevision, _categoryRequest);
    final end = _windowEnd;
    final restoreFavorites = _hasCurrentFavoritesRestore;
    final generation = ++_programGeneration;
    if (restoreFavorites) unawaited(_restoreFavoriteListings());
    _notifyListeners();
    if (_categoryLoadedFor == _filter && _state == GuideState.ready) {
      final scope = _categoryWindowScope;
      final refresh = _refreshCategoryRows();
      _categoryWindowRefresh = refresh;
      try {
        await refresh;
      } catch (_) {
        // Still stale, so the rows load again in full below.
      } finally {
        if (_categoryWindowRefresh == refresh) _categoryWindowRefresh = null;
      }
      if (!_disposed &&
          scope == _categoryWindowScope &&
          (_categoryStale || (_categoryPrograms.isEmpty && hasMorePrograms))) {
        await _reloadPrograms();
        return;
      }
    }
    if (_disposed || generation != _programGeneration) return;
    if (ids.isEmpty) return;

    final Map<String, List<GuideProgram>>? replacements;
    try {
      replacements = await _fetchProgramReplacements(
        ids,
        from: start,
        to: end,
        generation: generation,
        retryWindowFailure: !_filter.isProgrammeCategory && !retryingFailedWindow,
      );
    } catch (error) {
      if (_disposed || generation != _programGeneration) return;
      if (selection != (_listingRevision, _categoryRequest)) {
        // Only discard old rows. A new search may already have loaded others.
        for (final id in ids) {
          if (_programsLoadedWindows[id] == (start, end)) continue;
          _programsByChannel.remove(id);
          _programsLoadedWindows.remove(id);
        }
        if (_state != GuideState.ready || _filter.isProgrammeCategory) return;
        _resetListingCursor();
        if (_filter == GuideFilter.favorites && !_searchingFavorites) {
          await _restoreFavoriteListings();
        } else {
          await loadMorePrograms(reportListingError: true);
        }
        return;
      }
      if (_filter.isProgrammeCategory) rethrow;
      // Retire any page still in flight before exposing Retry for this window.
      _programGeneration++;
      // A concurrent Favorites restore may have already loaded the new window.
      _programsLoadedWindows.removeWhere((_, window) => window != (start, end));
      _programsByChannel.removeWhere((id, _) => !_programsLoadedWindows.containsKey(id));
      _programsHighWater = 0;
      final requiredIds = {
        ...ids,
        if (_filter == GuideFilter.favorites && !_searchingFavorites)
          for (final channel in filteredChannels) channel.id,
      };
      final missing = requiredIds.where((id) => !_programsLoadedWindows.containsKey(id)).toList();
      _failedWindowIds = missing.isEmpty ? null : missing;
      _listingLoadError = missing.isEmpty ? null : error;
      _notifyListeners();
      return;
    }
    if (replacements == null) return;
    if (_failedWindowIds != null) {
      _failedWindowIds = null;
      _listingLoadError = null;
    }
    for (final entry in replacements.entries) {
      // A failed window cleared the cache. Only a newer load can have filled
      // these rows during Retry. A normal return to a window must refresh it.
      if (retryingFailedWindow &&
          _programsLoadedWindows[entry.key] == (start, end)) {
        continue;
      }
      _programsByChannel[entry.key] = entry.value;
      _programsLoadedWindows[entry.key] = (start, end);
    }
    _processedBoundaries.clear();
    _notifyListeners();
  }

  Future<void> setWindow(Duration window) async {
    if (window == _guideWindow) return;
    _guideWindow = window;
    _windowEnd = _windowStart.add(_guideWindow);
    await _reloadPrograms();
  }

  Future<void> _reloadPrograms({bool retryPage = false, bool refreshPreview = false}) async {
    final loadGeneration = ++_loadGeneration;
    final recordingRevision = liveTvRecordingRevision.value;
    _programReloadGeneration = loadGeneration;
    _state = GuideState.loading;
    _notifyListeners();

    try {
      if (_disposed || loadGeneration != _loadGeneration) return;
      // Re-fetch as many channels as were already loaded (at least the first
      // batch) so the user keeps the rows they had scrolled to.
      final target = retryPage
          ? _programsHighWater + _programBatchSize
          : max(_programsHighWater, _programBatchSize);
      final categoryTarget = _categoryLoadedFor == _filter
          ? _categoryHighWater
          : 0;
      _resetPrograms();
      if (_filter.isProgrammeCategory) {
        await _walkCategory(minHighWater: categoryTarget);
      } else {
        while (_programsHighWater < target && hasMorePrograms) {
          await _loadNextBatch();
          if (_disposed || loadGeneration != _loadGeneration) return;
        }
        if (_filter == GuideFilter.favorites) {
          await _loadLatestFavoritesSearchMatches();
        }
      }
      if (_disposed || loadGeneration != _loadGeneration) return;
      final preview = _previewChannelId;
      final now = refreshPreview ? _now() : null;
      var refreshed = true;
      if (now != null &&
          preview != null &&
          !_hasLoadedPrograms(preview, now) &&
          nowNextForChannel(preview).now == null) {
        final (from, to) = _refreshBounds(now);
        refreshed = await _refreshPreviewListings(preview, from, to);
      }
      if (_disposed || loadGeneration != _loadGeneration) return;
      _state = GuideState.ready;
      if (refreshed && (!refreshPreview || preview == _previewChannelId)) {
        _loadedRecordingRevision = recordingRevision;
      }
    } catch (e) {
      if (_disposed || loadGeneration != _loadGeneration) return;
      _setGuideLoadError(e);
    } finally {
      if (_programReloadGeneration == loadGeneration) {
        _programReloadGeneration = null;
      }
    }
    _notifyListeners();
  }

  Future<void> goToNow({DateTime? windowStart}) async {
    _guideDate = _now();
    await load(
      window: _guideWindow,
      windowStart: windowStart,
      livePosition: true,
    );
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
    final now = _now();
    final nextStart =
        windowStart ?? DateTime(now.year, now.month, now.day, now.hour);
    if (_windowStart != nextStart) _reloadOnEntry = true;
    _guideDate = now;
    _windowStart = nextStart;
    _windowEnd = _windowStart.add(_guideWindow);
    _atLivePosition = true;
  }

  bool _hasCompleteGroups(ChannelGroupLineup? lineup) =>
      lineup != null && !lineup.partial && lineup.channelsComplete;

  Future<bool> _fetchChannels(int loadGeneration) async {
    final revision = userDataSync.revision;
    final session = userDataSync.session;
    final api = _client.liveTvApi;
    final userId = _client.userId;
    final groups = await _fetchChannelGroups(api, userId);
    if (_disposed ||
        loadGeneration != _loadGeneration ||
        session != userDataSync.session) {
      return false;
    }
    // Keep confirmed memberships even if we need the regular channel list.
    final groupedChannels =
        api is DirectChannelGroupApi || _hasCompleteGroups(groups)
        ? groups?.channels
        : null;
    final response = groupedChannels == null
        ? await api.getChannels(
            sortBy: 'SortName',
            sortOrder: 'Ascending',
            fields: 'ImageTags,UserData',
            enableTotalRecordCount: false,
            userId: userId,
            addCurrentProgram: false,
          )
        : null;
    // A user switch while this was out would publish the old user's favorites.
    if (_disposed ||
        loadGeneration != _loadGeneration ||
        session != userDataSync.session ||
        userId != _client.userId) {
      return false;
    }
    final items =
        groupedChannels ??
        (response?['Items'] as List?)?.cast<Map<String, dynamic>>() ??
        const <Map<String, dynamic>>[];
    final fresh = <String, Map<String, dynamic>>{};
    for (final item in items) {
      final id = item['Id']?.toString();
      final data = item['UserData'];
      if (id != null &&
          data is Map &&
          !userDataSync.favoriteChangePending(id) &&
          userDataSync.revisionFor(id) <= revision) {
        fresh[id] = Map<String, dynamic>.from(data);
      }
    }
    // The lineup below is rebuilt from this data. Syncing the old one first
    // would re-sort it and fetch programs for rows about to be replaced.
    _publishingFetchedUserData = true;
    try {
      userDataSync.publishAll(fresh, replace: true);
    } finally {
      _publishingFetchedUserData = false;
    }
    _channelSearchKeys.clear();
    _channels =
        items
            .map(GuideChannel.fromRawItem)
            .map((channel) => channel.withSyncedUserData())
            .toList()
          ..sort(comparatorFor(_sortBy));
    _applyChannelGroups(groups, (session, userId));
    _lineupSession = session;
    return true;
  }

  Future<ChannelGroupLineup?> _fetchChannelGroups(
    LiveTvApi api,
    String? userId,
  ) async {
    if (!_includeChannelGroups || api is! ChannelGroupApi) return null;
    final groupApi = api as ChannelGroupApi;
    if (groupApi is DirectChannelGroupApi) {
      return groupApi.getChannelGroups(userId: userId);
    }
    try {
      final lineup = await groupApi.getChannelGroups(userId: userId);
      return lineup.endpointAvailable ? lineup : null;
    } catch (error) {
      debugPrint('Live TV channel groups unavailable (${error.runtimeType})');
      return null;
    }
  }

  void _applyChannelGroups(ChannelGroupLineup? lineup, (int, String?) viewer) {
    _channelGroups = lineup?.groupsByChannelId ?? const {};
    _groupsComplete = _hasCompleteGroups(lineup);
    _programmeCategories = _groupsComplete ? lineup?.programmeCategories : null;
    final counts = <String, int>{};
    for (final channel in _channels) {
      for (final label in _channelGroups[channel.id] ?? const <String>{}) {
        counts.update(label, (count) => count + 1, ifAbsent: () => 1);
      }
    }
    _groupCounts = counts;
    _availableGroups = counts.keys.toList()..sort(_compareGroups);
    // Only show confirmed memberships, but retain intent across an outage.
    final sameViewer = _groupViewer == null || _groupViewer == viewer;
    final group = _selectedGroup ?? (sameViewer ? _groupToRestore : null);
    _selectedGroup = counts.containsKey(group) ? group : null;
    _groupToRestore = sameViewer && !_groupsComplete && _selectedGroup == null
        ? group
        : null;
    _groupViewer = viewer;
  }

  void _resetPrograms() {
    _failedWindowIds = null;
    _listingLoadError = null;
    _programGeneration++;
    _programsByChannel.clear();
    _programsLoadedWindows.clear();
    _programsHighWater = 0;
    _processedBoundaries.clear();
    _resetCategory();
  }

  /// Clears cached listings and starts the ordinary page when All Channels
  /// or a named group is selected. Categories and Favorites load their own rows.
  Future<void> loadInitialPrograms() async {
    _resetPrograms();
    final load = _loadGeneration;
    while (!_disposed &&
        load == _loadGeneration &&
        _filter == GuideFilter.all) {
      final revision = _listingRevision;
      final generation = _programGeneration;
      await _loadNextBatch();
      final filteredPageSuperseded =
          _hasListingFilter &&
          _programsHighWater == 0 &&
          generation != _programGeneration;
      if (revision == _listingRevision && !filteredPageSuperseded) return;
    }
  }

  /// Loads the next batch of channels (in list order) as the guide is scrolled
  /// toward the loaded edge. No-op once every channel has been requested.
  Future<void> loadMorePrograms({bool reportListingError = false}) async {
    if (_loadingMore) {
      if (reportListingError) _queuedListingErrorScope = _listingScope;
      return;
    }
    if (!hasMorePrograms || _failedWindowIds != null) return;
    final revision = _listingScope;
    final categoryRequest = _categoryRequest;
    final reportError = reportListingError ||
        _filter == GuideFilter.all ||
        _searchingFavorites ||
        _canRetryPage;
    _loadingMore = true;
    try {
      if (_filter.isProgrammeCategory) {
        if (_categoryStale && _categoryWindowRefresh != null) {
          await _categoryWindowRefresh;
          if (_disposed || categoryRequest != _categoryRequest || _categoryStale) return;
        }
        await _walkCategory();
        if (categoryRequest == _categoryRequest && revision == _listingScope) {
          _listingLoadError = null;
        }
      } else {
        await _loadNextBatch();
      }
    } catch (error) {
      if (!_disposed &&
          revision == _listingScope &&
          categoryRequest == _categoryRequest) {
        if (!reportError) rethrow;
        _listingLoadError = error;
      }
    } finally {
      _loadingMore = false;
      final queued = _queuedListingErrorScope == _listingScope;
      final reportReplacementError = reportListingError || queued;
      _queuedListingErrorScope = null;
      // A reload owns the first batch until the guide is ready.
      if (!_disposed &&
          _state == GuideState.ready &&
          (revision != _listingScope || (queued && categoryRequest != _categoryRequest)) &&
          hasMorePrograms) {
        unawaited(loadMorePrograms(reportListingError: reportReplacementError));
      }
    }
    _notifyListeners();
  }

  Future<void> _loadNextBatch() async {
    final channels = _listingChannels;
    if (_programsHighWater >= channels.length) return;
    final revision = _listingScope;
    final end = min(_programsHighWater + _programBatchSize, channels.length);
    // A re-sort can move already-fetched channels back into the unwalked
    // suffix. Fetching them again would append duplicate programs.
    final batch = channels
        .sublist(_programsHighWater, end)
        .map((channel) => channel.id)
        .where((id) => !_programsLoadedWindows.containsKey(id))
        .toList();
    bool ownsPage() => !_disposed && revision == _listingScope;
    bool pageLoaded() => batch.every(_programsLoadedWindows.containsKey);

    if (!await _loadProgramsBatch(batch) || !ownsPage()) return;
    // A shared request can finish without loading its channels.
    if (_hasListingFilter && !pageLoaded()) {
      if (!await _loadProgramsBatch(batch) || !ownsPage()) return;
      if (!pageLoaded()) {
        throw StateError('Guide listings did not finish loading');
      }
    }
    if (pageLoaded()) {
      _programsHighWater = end;
      // An ordinary page can finish alongside the Favorites restoration.
      if (_listingLoadError != null &&
          !_filter.isProgrammeCategory &&
          (_filter != GuideFilter.favorites ||
              _channelQuery.isNotEmpty ||
              filteredChannels.every(
                (c) => _programsLoadedWindows.containsKey(c.id),
              ))) {
        _listingLoadError = null;
      }
    }
  }

  /// Ensures the given channels' programs are fetched even if they sit past the
  /// scroll high-water mark (e.g. favorites). Loads only the missing ones.
  /// The player's lineup can include channels absent from the carousel cache.
  Future<void> ensureProgramsForChannels(
    List<String> channelIds, {
    bool Function()? isCurrent,
    bool fromPlaybackLineup = false,
  }) async {
    final now = fromPlaybackLineup ? _now() : null;
    final window = now == null
        ? null
        : !now.isBefore(_windowStart) && now.isBefore(_windowEnd)
        ? (_windowStart, _windowEnd)
        : (now.subtract(rollingRefreshLookback), now.add(rollingRefreshHorizon));
    final missing = channelIds
        .where((id) => !_hasLoadedPrograms(id, now))
        .toList();
    if (missing.isEmpty) return;
    for (var i = 0; i < missing.length; i += _programBatchSize) {
      if (_disposed || isCurrent?.call() == false) return;
      final ids = missing.sublist(i, min(i + _programBatchSize, missing.length));
      final chunk = fromPlaybackLineup
          ? ids
          : ids.where((id) => channelForId(id) != null).toList();
      final generation = _programGeneration;
      Future<bool> fetch() => _loadProgramsBatch(
        chunk,
        window: window,
        canCommit: fromPlaybackLineup ? isCurrent : null,
      );
      if (!await fetch()) return;
      // Favorites First can share a pending page from an expired window.
      if (now != null &&
          generation == _programGeneration &&
          chunk.any((id) => !_hasLoadedPrograms(id, now)) &&
          !await fetch()) return;
    }
    _notifyListeners();
  }

  bool _hasLoadedPrograms(String id, DateTime? at) {
    final window = _programsLoadedWindows[id];
    return window != null &&
        (at == null || (!at.isBefore(window.$1) && at.isBefore(window.$2)));
  }

  /// Replaces the cached programs for [channelIds] over an explicit [from]-[to]
  /// range. The range is decoupled from the guide viewport so a refresh can
  /// extend coverage past it, and no guide-wide loading state is entered, so
  /// every other row keeps rendering and selection (held by id) survives.
  /// Returns whether the replacement was applied.
  Future<bool> replacePrograms({
    required List<String> channelIds,
    required DateTime from,
    required DateTime to,
  }) async {
    if (channelIds.isEmpty) return false;
    final ids = List<String>.from(channelIds);
    final generation = ++_programGeneration;

    final response = await _fetchGuide(channelIds: ids, from: from, to: to);
    // A later replacement or any cache reset supersedes this reply.
    if (generation != _programGeneration) return false;

    final parsed = _parsePrograms(response);
    for (final id in ids) {
      _programsByChannel[id] = parsed[id] ?? <GuideProgram>[];
      _programsLoadedWindows[id] = (from, to);
    }
    _notifyListeners();
    return true;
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
    if (_disposed) return;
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
    if (due != null && !due.isAfter(now)) {
      _boundaryDueAt = null;
      unawaited(handleBoundaryElapsed());
      return;
    }
    _boundaryDueAt = null;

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
  /// A real boundary or retry timer already in flight remains authoritative.
  Future<void> refreshAtQuarterHour() async {
    if (_disposed || _boundaryDueAt != null || _boundaryRefreshInFlight) return;
    await handleBoundaryElapsed(forceRefresh: true);
  }

  /// Atomically refreshes loaded carousel channels around the current time.
  ///
  /// The bounded range is independent of the guide viewport. Concurrent calls
  /// coalesce, and a failed or stale response preserves the existing cache.
  Future<void> refreshCarouselPrograms() {
    if (_disposed) return Future<void>.value();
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
    _boundaryDueAt = dueAt;
    _boundaryTimer = Timer(delay, () => unawaited(handleBoundaryElapsed()));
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

    if (!forceRefresh && !_coverageLapsed(now)) {
      // The next program is already cached, so the cells promote in place.
      _boundaryRefreshInFlight = false;
      _notifyListeners();
      scheduleBoundaryRefresh();
      return;
    }

    final before = _coverageEnd();
    try {
      await _refreshLoadedChannels(now);
      if (_disposed) {
        _boundaryRefreshInFlight = false;
        return;
      }
    } catch (_) {
      // Keep the data we hold. A failed refresh must not blank the guide.
      _boundaryRefreshInFlight = false;
      _armRetry(failureBackoff);
      return;
    }

    final after = _coverageEnd();
    if (after == null || (before != null && !after.isAfter(before))) {
      _boundaryRefreshInFlight = false;
      _armRetry(noNewCoverageRetry);
      return;
    }
    _boundaryRefreshInFlight = false;
    scheduleBoundaryRefresh();
  }

  // Keep earlier groups cached, but only refresh the current playback lineup.
  Iterable<String>? _carouselIds;

  void setCarouselLineup(List<GuideChannel> channels) {
    _carouselIds = channels.map((channel) => channel.id);
  }

  List<String> _prepareRefreshIds() {
    final lineup = _carouselIds;
    if (lineup == null) return _programsLoadedWindows.keys.toList();
    final active = lineup.where(_programsByChannel.containsKey).toSet();
    // Keep old listings visible, but recheck stations that missed this refresh
    // the next time their group becomes active.
    _programsLoadedWindows.removeWhere((id, _) => !active.contains(id));
    return active.toList();
  }

  Iterable<List<GuideProgram>> get _refreshPrograms =>
      _carouselIds?.map((id) => _programsByChannel[id]).nonNulls ??
      _programsByChannel.values;

  Future<void> _refreshCarouselPrograms() async {
    final now = _now();
    final ids = _prepareRefreshIds();
    if (ids.isEmpty) {
      scheduleBoundaryRefresh();
      return;
    }

    final generation = ++_programGeneration;
    final from = now.subtract(rollingRefreshLookback);
    final to = now.add(rollingRefreshHorizon);

    Map<String, List<GuideProgram>>? replacements;
    try {
      replacements = await _fetchProgramReplacements(
        ids,
        from: from,
        to: to,
        generation: generation,
      );
      if (replacements == null) {
        _rearmBoundaryIfEnabled();
        return;
      }
    } catch (_) {
      // Preserve the existing cache when the rolling request fails.
      if (_boundarySchedulingEnabled) _armRetry(failureBackoff);
      return;
    }

    if (_disposed || generation != _programGeneration) {
      _rearmBoundaryIfEnabled();
      return;
    }
    for (final entry in replacements.entries) {
      _programsByChannel[entry.key] = entry.value;
      _programsLoadedWindows[entry.key] = (from, to);
    }
    _processedBoundaries.removeWhere((boundary) => !boundary.isAfter(now));
    _notifyListeners();
    _scheduleAfterRollingRefresh();
  }

  /// Refreshes loaded channels over a range that spans the guide viewport,
  /// in batches, so no surface's coverage can shrink to a rolling horizon.
  Future<bool> _refreshLoadedChannels(
    DateTime now, {
    String? additionalChannelId,
  }) async {
    final includesPreview = additionalChannelId != null &&
        !_programsLoadedWindows.containsKey(additionalChannelId);
    final ids = _prepareRefreshIds();
    final scope = _categoryWindowScope;
    final (from, to) = _refreshBounds(now);

    for (var i = 0; i < ids.length; i += _programBatchSize) {
      if (additionalChannelId != null &&
          (_disposed || scope != _categoryWindowScope)) {
        return false;
      }
      final chunk = ids.sublist(i, min(i + _programBatchSize, ids.length));
      final replaced = await replacePrograms(
        channelIds: chunk,
        from: from,
        to: to,
      );
      // An obsolete refresh must not supersede the newer one by fetching its preview.
      if (!replaced && additionalChannelId != null) return false;
    }
    if (!includesPreview) return true;
    if (_disposed || scope != _categoryWindowScope) return false;
    return _refreshPreviewListings(additionalChannelId, from, to);
  }

  (DateTime, DateTime) _refreshBounds(DateTime now) {
    final from = _windowStart.isBefore(now) ? _windowStart : now;
    final rolling = now.add(_guideWindow);
    return (from, rolling.isAfter(_windowEnd) ? rolling : _windowEnd);
  }

  Future<bool> _refreshPreviewListings(String channelId, DateTime from, DateTime to) async {
    try {
      return await replacePrograms(
        channelIds: [channelId],
        from: from,
        to: to,
      );
    } catch (_) {
      // Keep the refreshed rows and retry the preview on the next refresh.
      return false;
    }
  }

  void _scheduleAfterRollingRefresh() {
    if (!_boundarySchedulingEnabled) return;
    if (_nextBoundary(_now()) != null) {
      scheduleBoundaryRefresh();
    } else if (_boundaries().isNotEmpty) {
      _armRetry(noNewCoverageRetry);
    } else {
      scheduleBoundaryRefresh();
    }
  }

  void _rearmBoundaryIfEnabled() {
    if (_boundarySchedulingEnabled && !_disposed) scheduleBoundaryRefresh();
  }

  Future<Map<String, List<GuideProgram>>?> _fetchProgramReplacements(
    List<String> ids, {
    required DateTime from,
    required DateTime to,
    required int generation,
    bool retryWindowFailure = false,
  }) async {
    final replacements = <String, List<GuideProgram>>{};
    var canRetry = retryWindowFailure;
    for (var i = 0; i < ids.length; i += _programBatchSize) {
      final chunk = ids.sublist(i, min(i + _programBatchSize, ids.length));
      Map<String, dynamic> response;
      try {
        response = await _fetchGuide(channelIds: chunk, from: from, to: to);
      } catch (_) {
        if (_disposed || generation != _programGeneration) return null;
        if (!canRetry || _filter.isProgrammeCategory) rethrow;
        canRetry = false;
        response = await _fetchGuide(channelIds: chunk, from: from, to: to);
      }
      if (_disposed || generation != _programGeneration) return null;
      final parsed = _parsePrograms(response);
      for (final id in chunk) {
        replacements[id] = parsed[id] ?? <GuideProgram>[];
      }
    }
    return replacements;
  }

  Iterable<DateTime> _boundaries() => _refreshPrograms.expand(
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
    for (final programs in _refreshPrograms) {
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
  Future<Map<String, dynamic>> _fetchGuide({
    required List<String> channelIds,
    required DateTime from,
    required DateTime to,
    GuideFilter? category,
  }) => _client.liveTvApi.getGuide(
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

  Future<Map<String, List<GuideProgram>>> _fetchPrograms(
    List<GuideChannel> batch, {
    GuideFilter? category,
  }) async {
    if (batch.isEmpty) return {};
    final response = await _fetchGuide(
      channelIds: batch.map((c) => c.id).toList(),
      from: _windowStart,
      to: _windowEnd,
      category: category,
    );
    final byChannel = _parsePrograms(response);
    if (category != null) {
      byChannel.removeWhere((_, programs) {
        programs.removeWhere((p) => !_matches(category, p));
        return programs.isEmpty;
      });
    }
    return byChannel;
  }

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
  Future<GuideArtworkSource?> artworkSourceFor(GuideProgram program) {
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

  Future<GuideArtworkSource?> _fetchArtworkSource(GuideProgram program) async {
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
    List<String> batch, {
    (DateTime, DateTime)? window,
    bool Function()? canCommit,
  }) => traceAsync(
    'mf.guide.loadPrograms',
    () => _fetchProgramsBatch(batch, window, canCommit),
  );

  Future<bool> _fetchProgramsBatch(
    List<String> batch,
    (DateTime, DateTime)? window,
    bool Function()? canCommit,
  ) async {
    final generation = _programGeneration;
    final selection = (_listingRevision, _filter);
    bool current() =>
        !_disposed &&
        generation == _programGeneration &&
        canCommit?.call() != false;
    final at = window == null ? null : _now();
    final (from, to) = window ?? (_windowStart, _windowEnd);
    // Share overlapping requests for the same channel.
    final ids = <String>[];
    final inFlight = <Future<void>>[];
    for (final id in batch) {
      if (_hasLoadedPrograms(id, at)) continue;
      final pending = _programsPending[id];
      if (pending != null && pending.generation == generation) {
        inFlight.add(pending.done);
      } else {
        ids.add(id);
      }
    }
    if (ids.isNotEmpty) {
      final done = Completer<void>();
      for (final id in ids) {
        _programsPending[id] = (generation: generation, done: done.future);
      }
      try {
        final response = await _fetchGuide(channelIds: ids, from: from, to: to);
        if (!current()) return false;

        final parsed = _parsePrograms(response);
        for (final id in ids) {
          _programsByChannel[id] = parsed[id] ?? <GuideProgram>[];
          _programsLoadedWindows[id] = (from, to);
        }
      } catch (_) {
        if (!current() || selection != (_listingRevision, _filter)) {
          return false;
        }
        rethrow;
      } finally {
        for (final id in ids) {
          if (_programsPending[id]?.done == done.future) {
            _programsPending.remove(id);
          }
        }
        done.complete();
      }
    }
    await Future.wait(inFlight);
    return canCommit?.call() != false;
  }

  void _notifyListeners() {
    if (!_disposed) notifyListeners();
  }
}
