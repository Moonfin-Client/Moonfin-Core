import 'dart:async';

import 'package:dio/dio.dart' show DioException;
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show AppLifecycleState, WidgetsBinding;
import 'package:get_it/get_it.dart';

import '../../preference/seerr_preferences.dart';
import '../../util/trace.dart';
import '../repositories/seerr_repository.dart';
import '../services/plugin_sync_service.dart';
import '../services/seerr/arr_queue.dart';
import '../services/seerr/seerr_api_models.dart';
import '../services/seerr/seerr_download_progress.dart';
import '../services/seerr/seerr_error.dart';

/// Reads one flag out of Seerr's public settings.
///
/// A server too old to know about a flag leaves it out of the payload rather
/// than sending false, so absence means no opinion and [fallback] stands. That
/// matters for the 4K flags: reading silence as switched off hid the 4K
/// request control from everyone on those builds.
@visibleForTesting
bool seerrPublicFlag(
  Map<String, dynamic> settings,
  String key, {
  required bool fallback,
}) => settings.containsKey(key) ? settings[key] == true : fallback;

/// A region setting in the order Seerr's own pages read it: the user's, then
/// the server's, then the US.
@visibleForTesting
String seerrRegion(String? user, String? server) {
  if (user != null && user.isNotEmpty) return user;
  if (server != null && server.isNotEmpty) return server;
  return 'US';
}

/// One quality track (HD or 4K) of a title: its media status, the requests
/// for that track, and the flags the UI reads. Seerr stores the two
/// qualities independently, as status vs status4k and SeerrRequest.is4k, so
/// each track carries its own request slot.
class SeerrQualityStatus {
  final bool is4k;
  final int status;
  final List<SeerrRequest> requests;
  final List<SeerrRequest> activeRequests;
  final SeerrDownloadSummary? download;
  final bool canManageRequests;
  final int? currentUserId;

  /// The arr's own queue for this track when Moonbase could read it. Only
  /// ever set on the HD track, since Moonbase reads the default non-4K arr.
  final ArrQueue? arrQueue;

  /// What Seerr reports per season, when it reports anything. Older servers and
  /// movie payloads leave this empty, which is why [seasonStatus] can fall back
  /// to the request list.
  final List<SeerrSeasonAvailability> seasonAvailability;

  const SeerrQualityStatus({
    required this.is4k,
    required this.status,
    required this.requests,
    required this.activeRequests,
    required this.download,
    required this.canManageRequests,
    required this.currentUserId,
    this.arrQueue,
    this.seasonAvailability = const [],
  });

  factory SeerrQualityStatus.of({
    required bool is4k,
    required SeerrMediaInfo? mediaInfo,
    required bool canManageRequests,
    required int? currentUserId,
    ArrQueue? arrQueue,
  }) {
    final queue = is4k ? null : arrQueue;
    final status = (is4k ? mediaInfo?.status4k : mediaInfo?.status) ?? 0;
    final requests = (mediaInfo?.requests ?? const <SeerrRequest>[])
        .where((r) => r.is4k == is4k)
        .toList();
    return SeerrQualityStatus(
      is4k: is4k,
      status: status,
      requests: requests,
      activeRequests: requests
          .where((r) =>
              r.status == SeerrRequest.statusPending ||
              r.status == SeerrRequest.statusApproved)
          .toList(),
      download: SeerrDownloadSummary.forMedia(
        status: status,
        items: is4k ? mediaInfo?.downloadStatus4k : mediaInfo?.downloadStatus,
        arrQueue: queue,
      ),
      canManageRequests: canManageRequests,
      currentUserId: currentUserId,
      arrQueue: queue,
      seasonAvailability:
          mediaInfo?.seasons ?? const <SeerrSeasonAvailability>[],
    );
  }

  bool get isFullyAvailable => status == 5;
  bool get isPartiallyAvailable => status == 4;
  bool get isAvailable => isFullyAvailable || isPartiallyAvailable;
  bool get isProcessing => status == 3;
  bool get isPending => status == 2;
  bool get isBlacklisted => status == 6;
  bool get isDeleted => status == 7;

  /// Whether Seerr reports anything at all for this track. A server with no
  /// 4K backend leaves status4k at unknown (1), so this stays false there.
  bool get hasAnyState => displayStatus > 1 || requests.isNotEmpty;

  /// A season may be the only indication that a title is on its way.
  /// Keep the badge, its color and the choice of visible tracks in sync.
  int get displayStatus {
    if (status > SeerrMediaStatus.unknown) return status;
    if (hasExistingRequest) return SeerrMediaStatus.processing;
    var result = status;
    for (final season in seasonAvailability) {
      final value = _seasonStatus(season);
      if (value == SeerrMediaStatus.processing) return SeerrMediaStatus.processing;
      if (value == SeerrMediaStatus.pending) result = SeerrMediaStatus.pending;
    }
    return result;
  }

  bool get hasExistingRequest => activeRequests.isNotEmpty;

  /// What the arr is waiting on for the approved requests with nothing
  /// grabbed yet, or null. Seerr calls all of it processing, so without the
  /// arr's queue it looks the same as a download on its way. A series stays
  /// partially available while a requested season airs, so that counts too.
  ArrWait? get arrWait {
    final queue = arrQueue;
    if (queue == null) return null;
    if (!isProcessing && !(isPartiallyAvailable && !queue.isRadarr)) {
      return null;
    }
    final approved = requests
        .where((r) => r.status == SeerrRequest.statusApproved)
        .toList();
    if (approved.isEmpty) return null;
    return queue.forSeasons([
      for (final r in approved) ...?r.seasons?.map((s) => s.seasonNumber),
    ]).wait;
  }

  /// The stuck download an admin may swap for another release, or null.
  SeerrDownloadSummary? get replaceableDownload {
    final summary = download;
    if (summary == null || !summary.isStuck) return null;
    if (summary.stuckItemId == null) return null;
    return (arrQueue?.canRemove ?? false) ? summary : null;
  }

  /// Whether the title or one of its seasons is still on its way into the
  /// library on this track, waiting on approval, a download or the import.
  bool get isInFlight => download != null || _hasInFlightStatus;

  bool get _hasInFlightStatus =>
      isPending || isProcessing || seasonAvailability.any(_seasonInFlight);

  // Older Seerr servers can reset the title on cancellation but leave
  // seasons processing. Silo normalizes its explicit season request flags
  // before they reach us.
  int? _seasonStatus(SeerrSeasonAvailability season) {
    final value = is4k ? season.status4k : season.status;
    if (status == SeerrMediaStatus.unknown && !hasExistingRequest &&
        (value == SeerrMediaStatus.pending || value == SeerrMediaStatus.processing)) {
      return SeerrMediaStatus.unknown;
    }
    return value;
  }

  bool _seasonInFlight(SeerrSeasonAvailability season) {
    final value = _seasonStatus(season);
    return value == SeerrMediaStatus.pending || value == SeerrMediaStatus.processing;
  }

  /// Seerr's delete rule: a request manager may remove any open request, and
  /// everyone else only their own while it is still pending. Offering more
  /// than that gets a 401 back from the server instead of a cancel.
  List<SeerrRequest> get cancelableRequests {
    if (canManageRequests) return activeRequests;
    final userId = currentUserId;
    // Without a known user every request would match on a null owner id.
    if (userId == null) return const [];
    return activeRequests
        .where((r) =>
            r.status == SeerrRequest.statusPending &&
            r.requestedBy?.id == userId)
        .toList();
  }

  /// Seasons already in progress, even when Seerr omits the request itself.
  ///
  /// A completed request isn't one of them. It says the season arrived once,
  /// not that it is still there, so a season that has since been removed can
  /// be requested again.
  Set<int> get requestedSeasons {
    final seasons = <int>{
      for (final s in seasonAvailability)
        if (_seasonInFlight(s)) s.seasonNumber,
    };
    for (final r in requests) {
      if (r.status == SeerrRequest.statusDeclined ||
          r.status == SeerrRequest.statusFailed ||
          r.status == SeerrRequest.statusCompleted) {
        continue;
      }
      if (r.seasons != null) {
        for (final s in r.seasons!) {
          seasons.add(s.seasonNumber);
        }
      }
    }
    return seasons;
  }

  /// Seasons the library already holds for this track, fully or partially.
  Set<int> get availableSeasons => {
        for (final s in seasonAvailability)
          if (SeerrMediaStatus.isAvailable(is4k ? s.status4k : s.status))
            s.seasonNumber,
      };

  /// Seasons the request sheet may not offer: already in the library or
  /// already spoken for by an open request.
  Set<int> get unavailableOrRequestedSeasons =>
      {...requestedSeasons, ...availableSeasons};

  bool get hasRequestInProgress => hasExistingRequest || _hasInFlightStatus;

  /// Without a record or any season numbers, the title status alone can't
  /// tell which season is free. Don't treat every season as a new request.
  bool get hasUnscopedStatus =>
      (isProcessing || isPending) &&
      !hasExistingRequest &&
      requestedSeasons.isEmpty;

  List<int> requestableSeasons(Iterable<int> numbers) {
    if (hasUnscopedStatus) return const [];
    final taken = unavailableOrRequestedSeasons;
    return numbers.where((n) => n > 0 && !taken.contains(n)).toSet().toList()
      ..sort();
  }

  /// Season number to media status (2 pending, 3 processing, 4 partial,
  /// 5 available) for this quality track, so a series can show where it stands
  /// season by season rather than only as a whole.
  ///
  /// Deliberately separate from [unavailableOrRequestedSeasons], which answers
  /// the narrower "may this season still be requested" question the request
  /// sheet asks.
  Map<int, int> get seasonStatus {
    final byNumber = <int, int>{};

    // What the server says, wherever it says anything.
    for (final s in seasonAvailability) {
      final status = _seasonStatus(s) ?? 0;
      if (status > 1) byNumber[s.seasonNumber] = status;
    }

    // Anything the server didn't cover falls back to the request it came from.
    for (final r in requests) {
      if (r.status == SeerrRequest.statusDeclined ||
          r.status == SeerrRequest.statusFailed) {
        continue;
      }
      final derived = switch (r.status) {
        SeerrRequest.statusCompleted => 5,
        SeerrRequest.statusApproved => 3,
        _ => 2,
      };
      for (final s in r.seasons ?? const <SeerrSeasonRequest>[]) {
        byNumber.putIfAbsent(s.seasonNumber, () => derived);
      }
    }

    return byNumber;
  }
}

class SeerrMediaDetailState {
  final bool isLoading;
  final Object? error;
  final SeerrMovieDetails? movie;
  final SeerrTvDetails? tv;
  final List<SeerrDiscoverItem> similar;
  final List<SeerrDiscoverItem> recommendations;
  final SeerrUser? currentUser;
  final bool isRequesting;
  final String? requestError;
  final SeerrRequestErrorKind? requestErrorKind;
  final String? requestSuccess;
  final SeerrQuota? quota;
  final bool isTogglingWatchlist;
  final bool onUserWatchlist;
  final String? watchlistError;
  final String streamingRegion;
  final String discoverRegion;

  /// The HD track's Radarr/Sonarr queue from Moonbase, or null when the plugin
  /// can't read it or the title isn't on its way.
  final ArrQueue? arrQueue;

  const SeerrMediaDetailState({
    this.isLoading = false,
    this.error,
    this.movie,
    this.tv,
    this.similar = const [],
    this.recommendations = const [],
    this.currentUser,
    this.isRequesting = false,
    this.requestError,
    this.requestErrorKind,
    this.requestSuccess,
    this.quota,
    this.isTogglingWatchlist = false,
    this.onUserWatchlist = false,
    this.watchlistError,
    this.streamingRegion = 'US',
    this.discoverRegion = 'US',
    this.arrQueue,
  });

  bool get isMovie => movie != null;
  bool get isTv => tv != null;
  bool get isAnime {
    if (tv != null) {
      return tv!.keywords.any((keyword) => keyword.id == 210024);
    }
    return false;
  }

  String get displayTitle {
    if (movie != null) return movie!.title;
    if (tv != null) return tv!.displayTitle;
    return '';
  }

  String? get tagline => movie?.tagline ?? tv?.tagline;

  /// Matches Seerr's details page: use the discovery country, not the country
  /// selected for streaming providers, and skip releases without a rating.
  String? get parentalRating {
    final releases = movie?.releases?.results ?? const <SeerrReleaseRegion>[];
    for (final entry in releases) {
      if (entry.region != discoverRegion) continue;
      for (final release in entry.releaseDates) {
        final rating = release.certification?.trim();
        if (rating != null && rating.isNotEmpty) return rating;
      }
    }
    final ratings = tv?.contentRatings?.results ?? const <SeerrContentRating>[];
    for (final entry in ratings) {
      if (entry.region != discoverRegion) continue;
      final rating = entry.rating?.trim();
      if (rating != null && rating.isNotEmpty) return rating;
    }
    // Silo supplies a single rating instead of Seerr's regional objects.
    final rating = (movie?.contentRating ?? tv?.contentRating)?.trim();
    return rating == null || rating.isEmpty ? null : rating;
  }

  String? get overview => movie?.overview ?? tv?.overview;
  String? get posterPath => movie?.posterPath ?? tv?.posterPath;
  String? get backdropPath => movie?.backdropPath ?? tv?.backdropPath;
  double? get voteAverage => movie?.voteAverage ?? tv?.voteAverage;
  List<SeerrGenre> get genres => movie?.genres ?? tv?.genres ?? [];
  SeerrCredits? get credits => movie?.credits ?? tv?.credits;
  SeerrMediaInfo? get mediaInfo => movie?.mediaInfo ?? tv?.mediaInfo;
  SeerrExternalIds? get externalIds => movie?.externalIds ?? tv?.externalIds;
  int get tmdbId => movie?.id ?? tv?.id ?? 0;

  int? get runtime => movie?.runtime;
  int? get budget => movie?.budget;
  int? get revenue => movie?.revenue;
  String? get releaseDate => movie?.releaseDate;

  String? get firstAirDate => tv?.firstAirDate;
  int? get numberOfSeasons => tv?.numberOfSeasons;
  int? get numberOfEpisodes => tv?.numberOfEpisodes;
  String? get tvStatus => tv?.status;
  List<SeerrNetwork> get networks => tv?.networks ?? [];
  List<SeerrKeyword> get keywords =>
      movie?.keywords ?? tv?.keywords ?? [];
  List<SeerrVideo> get relatedVideos =>
      movie?.relatedVideos ?? tv?.relatedVideos ?? const [];

  List<SeerrWatchProvider> get streamingProviders {
    final regions = movie?.watchProviders ?? tv?.watchProviders ?? const [];
    for (final entry in regions) {
      if (entry.region == streamingRegion) return entry.flatrate;
    }
    return const [];
  }

  SeerrVideo? get bestTrailer {
    final videos = relatedVideos;
    if (videos.isEmpty) return null;
    SeerrVideo? youtubeTrailer;
    SeerrVideo? anyTrailer;
    SeerrVideo? anyYoutube;
    for (final v in videos) {
      final isYouTube = (v.site ?? '').toLowerCase() == 'youtube';
      final isTrailer = (v.type ?? '').toLowerCase() == 'trailer';
      if (isYouTube && isTrailer) {
        youtubeTrailer ??= v;
      } else if (isTrailer) {
        anyTrailer ??= v;
      } else if (isYouTube) {
        anyYoutube ??= v;
      }
    }
    return youtubeTrailer ?? anyTrailer ?? anyYoutube ?? videos.first;
  }

  SeerrQualityStatus quality({required bool is4k}) => SeerrQualityStatus.of(
        is4k: is4k,
        mediaInfo: mediaInfo,
        canManageRequests: canManageRequests,
        currentUserId: currentUser?.id,
        arrQueue: arrQueue,
      );

  SeerrQualityStatus get hd => quality(is4k: false);
  SeerrQualityStatus get uhd => quality(is4k: true);

  bool get isAvailableAnyQuality => hd.isAvailable || uhd.isAvailable;

  SeerrDownloadSummary? get hdDownload => hd.download;
  SeerrDownloadSummary? get download4k => uhd.download;

  bool get canManageRequests =>
      currentUser?.hasPermission(SeerrPermission.manageRequests) ?? false;

  /// Pending or approved requests across both qualities, for the requester
  /// rows and for checking whether anything is still open on the title.
  List<SeerrRequest> get allActiveRequests {
    final requests = mediaInfo?.requests;
    if (requests == null) return [];
    return requests
        .where((r) =>
            r.status == SeerrRequest.statusPending ||
            r.status == SeerrRequest.statusApproved)
        .toList();
  }

  SeerrMediaDetailState copyWith({
    bool? isLoading,
    Object? error,
    SeerrMovieDetails? movie,
    SeerrTvDetails? tv,
    List<SeerrDiscoverItem>? similar,
    List<SeerrDiscoverItem>? recommendations,
    SeerrUser? currentUser,
    bool? isRequesting,
    String? requestError,
    SeerrRequestErrorKind? requestErrorKind,
    String? requestSuccess,
    SeerrQuota? quota,
    bool? isTogglingWatchlist,
    bool? onUserWatchlist,
    String? watchlistError,
    String? streamingRegion,
    String? discoverRegion,
    ArrQueue? arrQueue,
    bool clearArrQueue = false,
  }) =>
      SeerrMediaDetailState(
        isLoading: isLoading ?? this.isLoading,
        error: error,
        movie: movie ?? this.movie,
        tv: tv ?? this.tv,
        similar: similar ?? this.similar,
        recommendations: recommendations ?? this.recommendations,
        currentUser: currentUser ?? this.currentUser,
        isRequesting: isRequesting ?? this.isRequesting,
        requestError: requestError,
        requestErrorKind: requestErrorKind,
        requestSuccess: requestSuccess,
        quota: quota ?? this.quota,
        isTogglingWatchlist: isTogglingWatchlist ?? this.isTogglingWatchlist,
        onUserWatchlist: onUserWatchlist ?? this.onUserWatchlist,
        watchlistError: watchlistError,
        streamingRegion: streamingRegion ?? this.streamingRegion,
        discoverRegion: discoverRegion ?? this.discoverRegion,
        arrQueue: clearArrQueue ? null : (arrQueue ?? this.arrQueue),
      );
}

class SeerrMediaDetailViewModel extends ChangeNotifier {
  final SeerrRepository _repo;
  final SeerrPreferences _prefs;

  SeerrMediaDetailState _state = const SeerrMediaDetailState();
  SeerrMediaDetailState get state => _state;

  bool _relatedLoadComplete = false;
  bool get relatedLoadComplete => _relatedLoadComplete;

  // Whether the server has a default 4K Radarr or Sonarr. These start true so
  // that until the fetch lands, or if it fails, 4K stays gated on permission
  // alone rather than disappearing.
  bool _movie4kEnabled = true;
  bool _series4kEnabled = true;
  String? _serverStreamingRegion;
  String? _serverDiscoverRegion;

  static const _downloadPollInterval = Duration(seconds: 15);
  static const _waitingPollInterval = Duration(seconds: 30);

  Timer? _statusPollTimer;
  Duration? _statusPollInterval;
  int _statusGeneration = 0;
  bool _pollingStatus = false;
  bool _isDisposed = false;

  /// Bumped by every queue read, a removal and a new load, so an answer that
  /// set off before any of them is thrown away when it lands.
  int _arrQueueGeneration = 0;

  SeerrMediaDetailViewModel(this._repo, this._prefs);

  @override
  void notifyListeners() {
    if (_isDisposed) {
      return;
    }

    super.notifyListeners();
  }

  @override
  void dispose() {
    _isDisposed = true;
    _statusPollTimer?.cancel();
    super.dispose();
  }

  /// How often the open page refetches the title, or null once nothing is on
  /// its way. A download moves every few seconds, while a request waiting on
  /// approval or on the library scan changes far less often.
  static Duration? _statusPollIntervalFor(SeerrMediaDetailState state) {
    final hd = state.hd;
    final uhd = state.uhd;
    if (hd.download != null || uhd.download != null) {
      return _downloadPollInterval;
    }
    if (hd.isInFlight || uhd.isInFlight) return _waitingPollInterval;
    return null;
  }

  /// Keeps the refresh running from the request until the title lands, so the
  /// progress and the Play button show up without leaving the page.
  void _syncStatusPolling() {
    // A fetch that lands after the page closed must not start a new timer.
    if (_isDisposed) return;
    final interval = _statusPollIntervalFor(_state);
    if (interval == _statusPollInterval) return;
    _statusPollTimer?.cancel();
    _statusPollInterval = interval;
    _statusPollTimer = interval == null
        ? null
        : Timer.periodic(interval, (_) => _pollStatus());
  }

  /// Quiet details refetch that only swaps the media payload. It never touches
  /// isRequesting or requestSuccess, so no snackbar fires, and failures are
  /// ignored so a flaky tick never surfaces error UI.
  Future<void> _pollStatus() async {
    // Let a slow poll finish. Only a new load or mutation supersedes it.
    if (_pollingStatus || _isDisposed) return;
    if (_state.isLoading || _state.isRequesting || _state.tmdbId == 0) return;
    // Nobody is looking at the page while the app is in the background.
    if (WidgetsBinding.instance.lifecycleState
        case AppLifecycleState.paused ||
            AppLifecycleState.hidden ||
            AppLifecycleState.detached) {
      return;
    }
    _pollingStatus = true;
    final generation = _statusGeneration;
    bool stale() =>
        _isDisposed || generation != _statusGeneration || _state.isRequesting;
    try {
      if (_state.isTv) {
        final details = await _repo.getTvDetails(_state.tmdbId);
        if (stale()) return;
        _state = _state.copyWith(tv: details);
      } else if (_state.isMovie) {
        final details = await _repo.getMovieDetails(_state.tmdbId);
        if (stale()) return;
        _state = _state.copyWith(movie: details);
      } else {
        return;
      }
    } catch (_) {
      return;
    } finally {
      _pollingStatus = false;
    }
    // Queue refreshes have their own generation guard. A slow queue must
    // not block the next details read.
    await _refreshArrQueue();
    if (stale()) return;
    notifyListeners();
    _syncStatusPolling();
  }

  /// Reads the HD track's queue from the arr through Moonbase, while the
  /// title is on its way. Anything but a clean answer drops it, which leaves
  /// the page showing what Seerr reports, as before Moonbase could do this.
  Future<void> _refreshArrQueue() async {
    final generation = ++_arrQueueGeneration;
    final tmdbId = _state.tmdbId;
    final queue = await _fetchArrQueue(_state);
    // A reply for a title the page has since moved off belongs to that one.
    if (_isDisposed ||
        generation != _arrQueueGeneration ||
        tmdbId != _state.tmdbId) {
      return;
    }
    // copyWith clears the feedback fields it isn't handed, so pass them on.
    _state = _state.copyWith(
      arrQueue: queue,
      clearArrQueue: queue == null,
      error: _state.error,
      requestError: _state.requestError,
      requestErrorKind: _state.requestErrorKind,
      requestSuccess: _state.requestSuccess,
      watchlistError: _state.watchlistError,
    );
  }

  Future<ArrQueue?> _fetchArrQueue(SeerrMediaDetailState state) async {
    if (!GetIt.instance.isRegistered<PluginSyncService>() ||
        !GetIt.instance<PluginSyncService>().arrQueueAvailable) {
      return null;
    }
    final status = state.mediaInfo?.status;
    if (status != SeerrMediaStatus.processing &&
        status != SeerrMediaStatus.partiallyAvailable) {
      return null;
    }
    final tmdbId = state.movie?.id;
    final tvdbId = state.mediaInfo?.tvdbId ?? state.externalIds?.tvdbId;
    try {
      if (state.isMovie && tmdbId != null) {
        return await _repo.getArrQueue(tmdbId: tmdbId);
      }
      if (state.isTv && tvdbId != null) {
        return await _repo.getArrQueue(tvdbId: tvdbId);
      }
    } catch (e) {
      debugPrint('[SeerrDetail] Arr queue failed: $e');
    }
    return null;
  }

  /// Removes the HD track's stuck download and blocklists its release, so the
  /// arr searches for another, then refreshes the page. Admins only, which
  /// Moonbase checks too. False when the arr didn't take it.
  ///
  /// [queueId] is the download the viewer confirmed. If a refresh has since
  /// picked a different stuck download, or none, nothing is removed.
  Future<bool> getDifferentRelease({required int queueId}) async {
    final queue = _state.arrQueue;
    if (queue == null ||
        _state.hd.replaceableDownload?.stuckItemId != queueId ||
        _state.isRequesting) {
      return false;
    }

    _state = _state.copyWith(
      isRequesting: true,
      requestError: null,
      requestSuccess: null,
    );
    _arrQueueGeneration++;
    notifyListeners();
    try {
      await _repo.removeArrQueueItem(
        radarr: queue.isRadarr,
        queueId: queueId,
      );
    } catch (e) {
      debugPrint('[SeerrDetail] Removing queue item $queueId failed: $e');
      _setRequestFailure(e);
      notifyListeners();
      return false;
    }
    await _refreshArrQueue();
    await _reloadDetails('Different release requested');
    notifyListeners();
    return true;
  }

  void clearFeedback() {
    _state = _state.copyWith(
      requestSuccess: null,
      requestError: null,
      watchlistError: null,
    );
  }

  /// Seerr only offers 4K requests when the server has a default 4K backend,
  /// which it reports as movie4kEnabled and series4kEnabled.
  Future<void> _loadPublicSettings() async {
    try {
      final settings = await _repo.getPublicSettings();
      _movie4kEnabled = seerrPublicFlag(
        settings,
        'movie4kEnabled',
        fallback: _movie4kEnabled,
      );
      _series4kEnabled = seerrPublicFlag(
        settings,
        'series4kEnabled',
        fallback: _series4kEnabled,
      );
      final region = settings['streamingRegion'];
      _serverStreamingRegion = region is String ? region : null;
      final discover = settings['discoverRegion'];
      _serverDiscoverRegion = discover is String ? discover : null;
      final streamingRegion = _streamingRegionFor(_state.currentUser);
      final discoverRegion = _discoverRegionFor(_state.currentUser);
      if (streamingRegion != _state.streamingRegion ||
          discoverRegion != _state.discoverRegion) {
        // copyWith clears the error fields it isn't handed, so pass them on.
        _state = _state.copyWith(
          streamingRegion: streamingRegion,
          discoverRegion: discoverRegion,
          error: _state.error,
          requestError: _state.requestError,
          requestErrorKind: _state.requestErrorKind,
          requestSuccess: _state.requestSuccess,
          watchlistError: _state.watchlistError,
        );
      }
      notifyListeners();
    } catch (_) {
      // Keep the permissive defaults.
    }
  }

  String _streamingRegionFor(SeerrUser? user) =>
      seerrRegion(user?.streamingRegion, _serverStreamingRegion);

  String _discoverRegionFor(SeerrUser? user) =>
      seerrRegion(user?.discoverRegion, _serverDiscoverRegion);

  /// The search hit of the kind that was asked for.
  ///
  /// Seerr ranks a search by popularity across every kind of media, so the
  /// first hit for a film can easily be a series of the same name.
  @visibleForTesting
  static SeerrDiscoverItem bestSearchMatch(
    List<SeerrDiscoverItem> results,
    String mediaType,
  ) {
    for (final result in results) {
      if (result.mediaType == mediaType) return result;
    }
    return results.first;
  }

  Future<void> load(String itemId, String mediaType, {String? title}) =>
      traceAsync(
        'mf.seerr.detail',
        () => _load(itemId, mediaType, title: title),
      );

  Future<void> _load(String itemId, String mediaType, {String? title}) async {
    _relatedLoadComplete = false;
    _statusGeneration++;
    // Drops a queue fetch still on its way for the previous title.
    _arrQueueGeneration++;

    _state = const SeerrMediaDetailState(isLoading: true);
    notifyListeners();

    try {
      await _repo.ensureInitialized();
      unawaited(_loadPublicSettings());

      SeerrUser? user;
      try {
        user = await _repo.getCurrentUser();
      } catch (_) {}

      int tmdbId;
      String resolvedMediaType = mediaType;

      if (itemId.startsWith('tt')) {
        // The IMDb id names exactly one title, so it is asked first. A title
        // search is a guess and only stands in when the id turns up nothing.
        SeerrDiscoverPage? searchPage;
        try {
          searchPage = await _repo.search(itemId);
        } catch (e) {
          debugPrint('[SeerrDetail] Search by IMDb ID failed: $e');
        }
        if ((searchPage == null || searchPage.results.isEmpty) &&
            title != null &&
            title.isNotEmpty) {
          try {
            searchPage = await _repo.search(title);
          } catch (e) {
            debugPrint('[SeerrDetail] Search by title failed: $e');
          }
        }
        if (searchPage == null || searchPage.results.isEmpty) {
          throw Exception('Media not found on Seerr');
        }
        final match = bestSearchMatch(searchPage.results, mediaType);
        tmdbId = match.id;
        resolvedMediaType = match.mediaType ?? mediaType;
      } else {
        // Only the media kinds. A person id reaching here is a routing
        // mistake, and stripping it would quietly load an unrelated title.
        final cleanId = itemId.replaceAll(RegExp(r'^tmdb:(?:movie:|tv:)?'), '');
        final parsed = int.tryParse(cleanId);
        if (parsed == null) {
          throw Exception('Invalid media ID');
        }
        tmdbId = parsed;
      }

      if (resolvedMediaType == 'tv') {
        try {
          final (details, onWatchlist) = await _repo.getTvDetailsWithWatchlist(tmdbId);
          _state = SeerrMediaDetailState(
            tv: details,
            currentUser: user,
            onUserWatchlist: onWatchlist,
            streamingRegion: _streamingRegionFor(user),
            discoverRegion: _discoverRegionFor(user),
          );
          notifyListeners();
          _loadRelated(tmdbId, 'tv');
        } catch (e) {
          debugPrint('[SeerrDetail] getTvDetails failed: $e. Attempting fallback to search...');
          final fallbackDetails = await _trySearchFallbackTv(tmdbId, title);
          if (fallbackDetails != null) {
            _state = SeerrMediaDetailState(
              tv: fallbackDetails,
              currentUser: user,
              streamingRegion: _streamingRegionFor(user),
              discoverRegion: _discoverRegionFor(user),
            );
            notifyListeners();
          } else {
            rethrow;
          }
        }
      } else {
        try {
          final (details, onWatchlist) = await _repo.getMovieDetailsWithWatchlist(tmdbId);
          _state = SeerrMediaDetailState(
            movie: details,
            currentUser: user,
            onUserWatchlist: onWatchlist,
            streamingRegion: _streamingRegionFor(user),
            discoverRegion: _discoverRegionFor(user),
          );
          notifyListeners();
          _loadRelated(tmdbId, 'movie');
        } catch (e) {
          debugPrint('[SeerrDetail] getMovieDetails failed: $e. Attempting fallback to search...');
          final fallbackDetails = await _trySearchFallbackMovie(tmdbId, title);
          if (fallbackDetails != null) {
            _state = SeerrMediaDetailState(
              movie: fallbackDetails,
              currentUser: user,
              streamingRegion: _streamingRegionFor(user),
              discoverRegion: _discoverRegionFor(user),
            );
            notifyListeners();
          } else {
            rethrow;
          }
        }
      }
    } catch (e) {
      _state = SeerrMediaDetailState(error: e);
    }
    notifyListeners();
    if (_state.error == null) {
      await _refreshArrQueue();
      notifyListeners();
    }
    _syncStatusPolling();
  }

  Future<void> _loadRelated(int tmdbId, String mediaType) async {
    try {
      final futures = await Future.wait([
        mediaType == 'movie'
            ? _repo.getSimilarMovies(tmdbId)
            : _repo.getSimilarTv(tmdbId),
        mediaType == 'movie'
            ? _repo.getMovieRecommendations(tmdbId)
            : _repo.getTvRecommendations(tmdbId),
      ]);

      _state = _state.copyWith(
        similar: futures[0].results.where((i) => !i.isBlacklisted).toList(),
        recommendations:
            futures[1].results.where((i) => !i.isBlacklisted).toList(),
      );
    } catch (_) {
    } finally {
      _relatedLoadComplete = true;
      notifyListeners();
    }
  }

  /// Whether a series request first needs the viewer to pick Sonarr's match.
  /// Sonarr can't add a series without a TVDB id, and when TMDB has none for
  /// it Seerr drops the request once it tries to send it on. Seerr's own
  /// request modal asks for the match in that case, so this does too. A series
  /// already on Seerr with a TVDB id from an earlier request has one to use.
  bool get needsSeriesMatch =>
      _state.isTv &&
      _state.externalIds?.tvdbId == null &&
      _state.mediaInfo?.tvdbId == null;

  /// The series Sonarr offers for this title, empty when it has none.
  ///
  /// Null when there is no Sonarr to ask: a Seerr with none set up answers
  /// 404, and Silo has none at all. Seerr only drops a series without a TVDB
  /// id when it has a Sonarr to send it to, so the request can still go out
  /// then. Any other failure is thrown, since Sonarr is there and would drop
  /// a request sent without the match.
  Future<List<SeerrSonarrSeries>?> lookupSeriesMatches() async {
    try {
      return await _repo.lookupSonarrSeries(_state.tmdbId);
    } on UnsupportedError {
      return null;
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return null;
      rethrow;
    }
  }

  Future<void> submitRequest({
    bool is4k = false,
    List<int>? seasons,
    bool allSeasons = false,
    int? profileId,
    String? rootFolder,
    int? serverId,
    int? tvdbId,
  }) async {
    if (_state.isRequesting) {
      return;
    }

    _state = _state.copyWith(isRequesting: true, requestError: null, requestSuccess: null);
    notifyListeners();

    try {
      final mediaType = _state.isTv ? 'tv' : 'movie';
      await _repo.createRequest(
        mediaId: _state.tmdbId,
        mediaType: mediaType,
        seasons: seasons,
        allSeasons: allSeasons,
        is4k: is4k,
        profileId: profileId,
        rootFolder: rootFolder,
        serverId: serverId,
        tvdbId: tvdbId,
      );

      await _reloadDetails('Request submitted');
    } catch (e) {
      _setRequestFailure(e);
    }
    notifyListeners();
  }

  Future<void> loadQuota() async {
    final user = _state.currentUser;
    if (user == null || _state.quota != null) return;
    try {
      final quota = await _repo.getUserQuota(user.id);
      _state = _state.copyWith(quota: quota);
      notifyListeners();
    } catch (_) {}
  }

  Future<bool> submitIssue({
    required int issueType,
    required String message,
    int problemSeason = 0,
    int problemEpisode = 0,
  }) async {
    final mediaId = _state.mediaInfo?.id;
    if (mediaId == null || _state.isRequesting) return false;

    _state = _state.copyWith(
      isRequesting: true,
      requestError: null,
      requestSuccess: null,
    );
    notifyListeners();

    try {
      await _repo.createIssue(
        issueType: issueType,
        message: message,
        mediaId: mediaId,
        problemSeason: problemSeason,
        problemEpisode: problemEpisode,
      );
      _state = _state.copyWith(
        isRequesting: false,
        requestSuccess: 'Issue reported',
      );
      notifyListeners();
      return true;
    } catch (e) {
      _state = _state.copyWith(
        isRequesting: false,
        requestError: e.toString(),
      );
      notifyListeners();
      return false;
    }
  }

  Future<void> cancelRequests(List<int> requestIds) async {
    if (_state.isRequesting) {
      return;
    }

    _state = _state.copyWith(isRequesting: true, requestError: null, requestSuccess: null);
    notifyListeners();

    try {
      for (final id in requestIds) {
        await _repo.deleteRequest(id);
      }
      await _reloadDetails('Request cancelled');
    } catch (e) {
      _setRequestFailure(e);
    }
    notifyListeners();
  }

  Future<void> approveRequest(int requestId) async {
    await _runRequestMutation(
      () => _repo.approveRequest(requestId),
      'Request approved',
    );
  }

  Future<void> declineRequest(int requestId) async {
    await _runRequestMutation(
      () => _repo.declineRequest(requestId),
      'Request declined',
    );
  }

  Future<void> _runRequestMutation(
    Future<void> Function() mutation,
    String successMessage,
  ) async {
    if (_state.isRequesting) {
      return;
    }

    _state = _state.copyWith(isRequesting: true, requestError: null, requestSuccess: null);
    notifyListeners();

    try {
      await mutation();
      await _reloadDetails(successMessage);
    } catch (e) {
      _setRequestFailure(e);
    }

    notifyListeners();
  }

  /// Keeps the typed kind when Seerr refused the mutation so the UI can show a
  /// translated reason instead of a raw exception.
  void _setRequestFailure(Object error) {
    _state = error is SeerrRequestException
        ? _state.copyWith(
            isRequesting: false,
            requestError: error.serverMessage ?? error.kind.name,
            requestErrorKind: error.kind,
          )
        : _state.copyWith(isRequesting: false, requestError: error.toString());
  }

  Future<void> _reloadDetails(String successMessage) async {
    // A poll started before the mutation must not undo the fresh result.
    _statusGeneration++;
    try {
      if (_state.isTv) {
        final details = await _repo.getTvDetails(_state.tmdbId);
        _state = _state.copyWith(
          tv: details,
          isRequesting: false,
          requestSuccess: successMessage,
        );
      } else {
        final details = await _repo.getMovieDetails(_state.tmdbId);
        _state = _state.copyWith(
          movie: details,
          isRequesting: false,
          requestSuccess: successMessage,
        );
      }
    } catch (_) {
      _state = _state.copyWith(
        isRequesting: false,
        requestSuccess: successMessage,
      );
    }
    _syncStatusPolling();
  }

  Future<void> toggleWatchlist() async {
    final s = _state;
    if (s.isTogglingWatchlist) return;
    final tmdbId = s.tmdbId;
    if (tmdbId == 0) return;
    final mediaType = s.isMovie ? 'movie' : 'tv';
    final wasOnWatchlist = s.onUserWatchlist;

    _state = _state.copyWith(
      isTogglingWatchlist: true,
      onUserWatchlist: !wasOnWatchlist,
    );
    notifyListeners();

    var onWatchlist = !wasOnWatchlist;
    String? error;
    try {
      if (wasOnWatchlist) {
        await _repo.removeFromWatchlist(tmdbId: tmdbId, mediaType: mediaType);
      } else {
        await _repo.addToWatchlist(tmdbId: tmdbId, mediaType: mediaType);
      }
    } catch (e) {
      onWatchlist = wasOnWatchlist;
      error = e.toString();
    }

    _state = _state.copyWith(
      isTogglingWatchlist: false,
      onUserWatchlist: onWatchlist,
      watchlistError: error,
    );
    notifyListeners();
  }

  bool get canManageRequests => _state.canManageRequests;

  bool get canRequest {
    final user = _state.currentUser;
    if (user == null) return false;
    return user.hasPermission(SeerrPermission.request) ||
        user.hasPermission(SeerrPermission.requestMovie) ||
        user.hasPermission(SeerrPermission.requestTv);
  }

  bool get canRequest4k {
    final user = _state.currentUser;
    if (user == null) return false;
    // Seerr checks the permission per media type, and only exposes 4K when a
    // default 4K backend exists for that type.
    if (_state.isTv) {
      return user.canRequest4kTv && _series4kEnabled;
    }
    return user.canRequest4kMovies && _movie4kEnabled;
  }

  bool get canRequestAdvanced {
    final user = _state.currentUser;
    if (user == null) return false;
    return user.hasAdvancedRequestPermission;
  }

  bool get canReportIssue {
    final user = _state.currentUser;
    if (user == null || !user.canCreateIssues) return false;
    // Issues need the seerr media id, so the media has to exist on the server.
    if (_state.mediaInfo?.id == null) return false;
    return _state.isAvailableAnyQuality;
  }

  String? get savedProfileId {
    if (_state.isTv) return _prefs.hdTvProfileId;
    return _prefs.hdMovieProfileId;
  }

  String? get savedRootFolderId {
    if (_state.isTv) return _prefs.hdTvRootFolderId;
    return _prefs.hdMovieRootFolderId;
  }

  String? get savedServerId {
    if (_state.isTv) return _prefs.hdTvServerId;
    return _prefs.hdMovieServerId;
  }

  String? get saved4kProfileId {
    if (_state.isTv) return _prefs.fourKTvProfileId;
    return _prefs.fourKMovieProfileId;
  }

  String? get saved4kRootFolderId {
    if (_state.isTv) return _prefs.fourKTvRootFolderId;
    return _prefs.fourKMovieRootFolderId;
  }

  String? get saved4kServerId {
    if (_state.isTv) return _prefs.fourKTvServerId;
    return _prefs.fourKMovieServerId;
  }

  Future<SeerrTvDetails?> _trySearchFallbackTv(int tmdbId, String? title) async {
    try {
      SeerrDiscoverPage? searchPage;
      if (title != null && title.isNotEmpty) {
        searchPage = await _repo.search(title);
      }
      if (searchPage == null || searchPage.results.isEmpty) {
        searchPage = await _repo.search(tmdbId.toString());
      }
      if (searchPage.results.isNotEmpty) {
        final match = searchPage.results.firstWhere(
          (item) => item.id == tmdbId,
          orElse: () => searchPage!.results.first,
        );
        return SeerrTvDetails(
          id: match.id,
          mediaType: match.mediaType ?? 'tv',
          name: match.name ?? match.title,
          title: match.title ?? match.name,
          posterPath: match.posterPath,
          backdropPath: match.backdropPath,
          overview: match.overview,
          voteAverage: match.voteAverage,
          voteCount: match.voteCount,
          mediaInfo: match.mediaInfo,
        );
      }
    } catch (e) {
      debugPrint('[SeerrDetail] TV search fallback error: $e');
    }
    return null;
  }

  Future<SeerrMovieDetails?> _trySearchFallbackMovie(int tmdbId, String? title) async {
    try {
      SeerrDiscoverPage? searchPage;
      if (title != null && title.isNotEmpty) {
        searchPage = await _repo.search(title);
      }
      if (searchPage == null || searchPage.results.isEmpty) {
        searchPage = await _repo.search(tmdbId.toString());
      }
      if (searchPage.results.isNotEmpty) {
        final match = searchPage.results.firstWhere(
          (item) => item.id == tmdbId,
          orElse: () => searchPage!.results.first,
        );
        return SeerrMovieDetails(
          id: match.id,
          mediaType: match.mediaType ?? 'movie',
          title: match.title ?? match.name ?? '',
          posterPath: match.posterPath,
          backdropPath: match.backdropPath,
          overview: match.overview,
          voteAverage: match.voteAverage,
          voteCount: match.voteCount,
          mediaInfo: match.mediaInfo,
        );
      }
    } catch (e) {
      debugPrint('[SeerrDetail] Movie search fallback error: $e');
    }
    return null;
  }
}
