import 'dart:async';

import 'package:clock/clock.dart';
import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';
import 'package:server_core/server_core.dart';

import '../../auth/models/server.dart';
import '../../auth/repositories/session_repository.dart';
import '../../auth/models/user.dart';
import '../../auth/services/silo_household.dart';
import '../../auth/services/silo_token_storage.dart';
import '../../auth/store/authentication_store.dart';
import '../../auth/store/credential_store.dart';
import '../../preference/preference_constants.dart';
import '../../preference/user_preferences.dart';
import '../models/aggregated_item.dart';
import '../models/aggregated_library.dart';
import '../models/home_row.dart';
import '../services/media_server_client_factory.dart';
import '../utils/aggregated_item_sort.dart';
import '../utils/blocked_ratings.dart';
import '../utils/bounded_concurrency.dart';
import '../utils/genre_browse_utils.dart';
import '../utils/latest_media_row_normalizer.dart';
import '../utils/merged_copies.dart';
import '../utils/next_up_cutoff.dart';
import '../utils/next_up_enrichment.dart';
import '../utils/playlist_utils.dart';
import '../utils/studio_row_page.dart';
import 'search_repository.dart';
import 'user_views_repository.dart';
import '../../l10n/app_localizations.dart';
import '../../l10n/current_app_localizations.dart';

/// One server's library inside a merged library.
typedef MergedLibrarySource = ({ServerUserSession session, String libraryId});

/// A merged library's name, the server libraries it reads, and whether every
/// server answered.
typedef MergedLibrary = ({
  String name,
  List<MergedLibrarySource> sources,
  bool complete,
});

class ServerUserSession {
  final Server server;
  final String userId;
  final MediaServerClient client;

  const ServerUserSession({
    required this.server,
    required this.userId,
    required this.client,
  });
}

/// Each server's name by its id, empty unless several servers are signed in.
Map<String, String> serverNamesOf(List<ServerUserSession> sessions) =>
    sessions.length > 1
    ? {for (final s in sessions) s.server.id: s.server.name}
    : const {};

class MultiServerRepository {
  final AuthenticationStore _authStore;
  final CredentialStore _credentialStore;
  final MediaServerClientFactory _clientFactory;
  final SessionRepository _sessionRepo;
  final _logger = Logger();

  static const _sessionCacheDuration = Duration(seconds: 5);
  static const _serverTimeout = Duration(seconds: 8);
  static const _fields =
      'DateCreated,DateLastMediaAdded,Type,UserData,Overview,Genres,'
      'CommunityRating,CriticRating,'
      'OfficialRating,RunTimeTicks,ProductionYear,SeriesName,'
      'ParentIndexNumber,IndexNumber,Status,ImageTags,BackdropImageTags,'
      'ParentBackdropItemId,ParentBackdropImageTags,ParentThumbItemId,'
      'ParentThumbImageTag,SeriesId,SeriesPrimaryImageTag,'
      'ParentLogoItemId,ParentLogoImageTag,PrimaryImageTag,PrimaryImageAspectRatio,'
      'Path';
  // With the provider ids that match a title across servers.
  static const _latestFields = '$_fields,ProviderIds';

  // Cap image tags to one per type (server returns all by default)
  static const _imageTypes = 'Primary,Backdrop,Thumb,Banner,Logo';
  static const _imageTypeLimit = 1;
  static const _defaultLimit = 15;
  static const _maxItems = 100;
  static const _defaultSortBy = 'SortName';
  static const _defaultSortOrder = 'Ascending';
  static const _studioPageSize = 200;
  static const _genreArtworkConcurrency = 6;

  List<ServerUserSession>? _cachedSessions;
  int? _cachedSessionGeneration;
  DateTime _cacheExpiry = DateTime(0);
  final Set<String> _warnedFallbackServers = {};
  final Map<String, int> _rowOffsets = {};
  final Map<String, int> _rowTotals = {};
  // Playlists a server returned on the first page that didn't make the cut
  // for the merged row. Loading more adds them back.
  final Map<String, List<AggregatedItem>> _rowHeldBack = {};
  // Bumped when the offsets are cleared, so a load more still running from
  // before a refresh can't change the refreshed rows' paging.
  int _pagingGeneration = 0;

  void clearOffsets() {
    _pagingGeneration++;
    _rowOffsets.clear();
    _rowTotals.clear();
    _rowHeldBack.clear();
  }

  MultiServerRepository(
    this._authStore,
    this._credentialStore,
    this._clientFactory,
    this._sessionRepo,
  );

  AppLocalizations get _l10n => currentAppLocalizations();

  ImageApi getImageApiForServer(String serverId) {
    final client = _clientFactory.getClientIfExists(serverId);
    return client?.imageApi ?? _clientFactory.getActiveClient().imageApi;
  }

  Future<List<ServerUserSession>> getLoggedInServers() async {
    final generation = _sessionRepo.accountSelectionGeneration;
    if (generation == null) return const [];
    if (_cachedSessionGeneration == generation &&
        _cachedSessions != null &&
        DateTime.now().isBefore(_cacheExpiry)) {
      return _cachedSessions!;
    }

    final servers = _authStore.getServers();
    final activeServerId = _sessionRepo.activeServerId;
    final activeUserId = _sessionRepo.activeUserId;
    final activeUser = activeServerId == null || activeUserId == null
        ? null
        : _authStore.getUser(activeServerId, activeUserId);
    final activeName = activeUser?.name.toLowerCase();

    final sessions = <ServerUserSession>[];
    final siloTokens = SiloTokenStorage(_authStore);

    for (final server in servers) {
      try {
        final users = _authStore.getUsers(server.id);
        if (users.isEmpty) continue;

        String? accessToken;
        PrivateUser? chosenUser;

        final matchSecondaryUser =
            activeServerId != null &&
            server.id != activeServerId &&
            (server.serverType == ServerType.jellyfin ||
                server.serverType == ServerType.emby);
        if (server.id == activeServerId &&
            activeUser != null &&
            activeUser.accessToken.isNotEmpty) {
          accessToken = activeUser.accessToken;
          chosenUser = activeUser;
        } else if (matchSecondaryUser &&
            activeName != null &&
            activeName.isNotEmpty) {
          final match = users
              .where((user) => user.name.toLowerCase() == activeName)
              .singleOrNull;
          if (match != null && match.accessToken.isNotEmpty) {
            chosenUser = match;
            accessToken = match.accessToken;
          }
        }

        final useFallback = chosenUser == null;
        if (useFallback) {
          final token = await _credentialStore.getToken(server.id);
          // Another Silo server: its most recently used profile that needs
          // no PIN now, not whichever profile was stored first.
          final candidates = server.serverType == ServerType.silo
              ? [
                  ?SiloHousehold.profileForOtherServer(users, siloTokens),
                ]
              : users;
          for (final user in candidates) {
            final userToken = token ?? user.accessToken;
            if (userToken.isNotEmpty) {
              accessToken = userToken;
              chosenUser = user;
              break;
            }
          }
        }

        // Credentials are written on shared clients. A lookup that waited on
        // secure storage must never replace the new viewer's login.
        if (_sessionRepo.accountSelectionGeneration != generation) {
          return const [];
        }
        if (chosenUser == null || accessToken == null) {
          continue;
        }

        if (useFallback &&
            matchSecondaryUser &&
            _warnedFallbackServers.add(server.id)) {
          _logger.w(
            'MultiServer: No usable username match on ${server.name}. '
            'Using the default account selection.',
          );
        }
        final client = _clientFactory.getClient(
          serverId: server.id,
          serverType: server.serverType,
          baseUrl: server.address,
        );
        // A Silo profile restores its account's pair and profile. Setting the
        // stored access token would drop the active session's refresh token.
        siloTokens.putLogin(
          client: client,
          user: chosenUser,
          accessToken: accessToken,
        );
        client.userId = chosenUser.id;

        sessions.add(
          ServerUserSession(
            server: server,
            userId: chosenUser.id,
            client: client,
          ),
        );
      } catch (e) {
        _logger.w('MultiServer: Error checking server ${server.name}: $e');
      }
    }

    if (_sessionRepo.accountSelectionGeneration != generation) return const [];
    _cachedSessions = sessions;
    _cachedSessionGeneration = generation;
    _cacheExpiry = DateTime.now().add(_sessionCacheDuration);
    return sessions;
  }

  // Share an in-flight aggregation only within the same account generation.
  ({int generation, Future<List<AggregatedLibrary>> result})? _inFlightLibraries;

  ({int generation, Map<String, List<AggregatedLibrary>> byServer})?
  _lastLibraries;

  _PlayedRead? _playedOnHome;

  Future<List<AggregatedLibrary>> getAggregatedLibraries() {
    final generation = _sessionRepo.accountSelectionGeneration;
    if (generation == null) return Future.value(const []);
    final pending = _inFlightLibraries;
    if (pending != null && pending.generation == generation) {
      return pending.result;
    }

    final result = _getAggregatedLibrariesNow(generation).whenComplete(() {
      if (_inFlightLibraries?.generation == generation) {
        _inFlightLibraries = null;
      }
    });
    _inFlightLibraries = (generation: generation, result: result);
    return result;
  }

  Future<List<AggregatedLibrary>> _getAggregatedLibrariesNow(
    int generation,
  ) async {
    final sessions = await getLoggedInServers();
    if (_sessionRepo.accountSelectionGeneration != generation) return const [];
    final hasMultiple = sessions.length > 1;

    if (_lastLibraries?.generation != generation) {
      _lastLibraries = (generation: generation, byServer: {});
    }
    final last = _lastLibraries!.byServer;

    // A server that's down keeps the libraries it last listed, so a reload
    // while it's unreachable doesn't take them off the navbar.
    final results = await _gatherPerServer(
      sessions,
      (session) => _librariesOf(session, withServerName: hasMultiple),
      label: 'libraries',
      fallback: (session) => last[session.server.id],
      onAnswer: (session, libraries) => last[session.server.id] = libraries,
    );

    if (_sessionRepo.accountSelectionGeneration != generation) return const [];
    final libraries = results.expand((e) => e).toList();
    if (!mergesLibraries) return libraries;
    return mergeLibrariesByType(libraries, nameOf: _mergedLibraryName);
  }

  Future<List<AggregatedLibrary>> _librariesOf(
    ServerUserSession session, {
    required bool withServerName,
  }) async {
    final response = await loadVisibleUserViews(session.client);
    final items = response['Items'] as List? ?? [];

    return items.map((item) {
      final data = item as Map<String, dynamic>;
      final name = data['Name'] as String? ?? '';
      return AggregatedLibrary(
        id: data['Id']?.toString() ?? '',
        name: withServerName
            ? _l10n.libraryNameWithServer(name, session.server.name)
            : name,
        collectionType: data['CollectionType'] as String? ?? '',
        serverId: session.server.id,
        primaryImageAspectRatio: (data['PrimaryImageAspectRatio'] as num?)
            ?.toDouble(),
        imageTags: data['ImageTags'] != null
            ? Map<String, dynamic>.from(data['ImageTags'] as Map)
            : null,
        backdropImageTags: (data['BackdropImageTags'] as List?)
            ?.map((e) => e.toString())
            .toList(),
      );
    }).toList();
  }

  /// Whether one library stands for each kind across every server, which is
  /// when a title's copies from several servers share one card.
  static bool get mergesLibraries =>
      GetIt.instance.isRegistered<UserPreferences>() &&
      GetIt.instance<UserPreferences>().effectiveMergeLibrariesByType;

  String _mergedLibraryName(String collectionType) =>
      collectionType == 'movies' ? _l10n.movies : _l10n.tvShows;

  /// The name of the merged library of [collectionType] and every server's
  /// library it reads, the active server's first so a tie in the sort shows
  /// that copy. A server that doesn't answer is left out.
  Future<MergedLibrary> mergedLibrary(String collectionType) async {
    final sessions = await getLoggedInServers();
    final activeServerId = _sessionRepo.activeServerId;
    final ordered = [
      ...sessions.where((session) => session.server.id == activeServerId),
      ...sessions.where((session) => session.server.id != activeServerId),
    ];
    var complete = true;
    Future<List<MergedLibrarySource>> sourcesOf(
      ServerUserSession session,
    ) async {
      try {
        final response = await _withTimeout(
          () => loadVisibleUserViews(session.client),
          label: 'merged libraries from ${session.server.name}',
        );
        return [
          for (final view in response['Items'] as List? ?? const [])
            if (view is Map && view['CollectionType'] == collectionType)
              (session: session, libraryId: view['Id'].toString()),
        ];
      } catch (_) {
        complete = false;
        return const [];
      }
    }

    final perServer = await Future.wait(ordered.map(sourcesOf));
    return (
      name: _mergedLibraryName(collectionType),
      sources: perServer.expand((sources) => sources).toList(),
      complete: complete,
    );
  }

  Future<HomeRow> getAggregatedResume({int limit = _defaultLimit}) async {
    final sessions = await getLoggedInServers();
    final perServer = (limit * 3).clamp(1, 100);

    final results = await _gatherPerServer(
      sessions,
      (session) async {
        final response = await session.client.itemsApi.getResumeItems(
          mediaTypes: 'Video',
          limit: perServer,
          fields: _fields,
          enableImageTypes: _imageTypes,
          imageTypeLimit: _imageTypeLimit,
        );
        return _parseItems(response, session.server.id);
      },
      label: 'resume',
    );

    final all = results.expand((e) => e).toList()..sort(_compareByLastPlayed);

    return HomeRow(
      id: 'resume',
      title: _l10n.continueWatching,
      items: all.take(limit).toList(),
      rowType: HomeRowType.resume,
    );
  }

  Future<HomeRow> getAggregatedResumeAudio({int limit = _defaultLimit}) async {
    final sessions = await getLoggedInServers();
    final perServer = (limit * 3).clamp(1, 100);

    final results = await Future.wait(
      sessions.map(
        (session) => _withTimeout(() async {
          final response = await session.client.itemsApi.getResumeItems(
            mediaTypes: 'Audio',
            limit: perServer,
            fields: _fields,
            enableImageTypes: _imageTypes,
            imageTypeLimit: _imageTypeLimit,
          );
          return _parseItems(response, session.server.id);
        }, label: 'resume audio from ${session.server.name}'),
      ),
    );

    final all = results.expand((e) => e).toList()..sort(_compareByLastPlayed);

    return HomeRow(
      id: 'resumeAudio',
      title: _l10n.continueListening,
      items: all.take(limit).toList(),
      rowType: HomeRowType.resumeAudio,
    );
  }

  Future<HomeRow> getAggregatedNextUp({int limit = _defaultLimit}) async {
    final sessions = await getLoggedInServers();
    final perServer = (limit * 3).clamp(1, 100);
    final prefs = GetIt.instance<UserPreferences>();
    final enableRewatching = prefs.get(UserPreferences.enableRewatchingNextUp);

    final results = await _gatherPerServer(
      sessions,
      (session) async {
        final request = session.client.itemsApi.getNextUp(
          limit: perServer,
          fields: _fields,
          enableImageTypes: _imageTypes,
          imageTypeLimit: _imageTypeLimit,
          enableResumable: false,
          nextUpDateCutoff: nextUpDateCutoff,
          enableRewatching: enableRewatching,
        );
        final recentlyPlayed = fetchSeriesLastPlayed(session.client);
        final response = await request;
        final parsed = _parseItems(response, session.server.id);
        return await _enrichNextUpItemsWithSeriesLastPlayed(
          parsed,
          session.client,
          recentlyPlayed,
        );
      },
      label: 'next up',
    );

    final all = results.expand((e) => e).toList()..sort(_compareByLastPlayed);

    return HomeRow(
      id: 'nextUp',
      title: _l10n.nextUp,
      items: all.take(limit).toList(),
      rowType: HomeRowType.nextUp,
    );
  }

  Future<HomeRow> getAggregatedPlaylists({
    int limit = _defaultLimit,
    String sortBy = _defaultSortBy,
    String sortOrder = _defaultSortOrder,
    String? mediaType,
  }) async {
    final sessions = await getLoggedInServers();
    final isAudio = mediaType == 'Audio';
    final cacheKeyPrefix = isAudio ? 'audioPlaylists' : 'playlists';

    final results = await Future.wait(
      sessions.map(
        (session) => _withTimeout(() async {
          final response = await session.client.itemsApi.getItems(
            includeItemTypes: const ['Playlist'],
            sortBy: sortBy,
            sortOrder: sortOrder,
            recursive: true,
            limit: limit,
            fields: '$_fields,ChildCount,RecursiveItemCount',
            enableImageTypes: _imageTypes,
            imageTypeLimit: _imageTypeLimit,
          );
          final playlistsOnly = _parseItems(response, session.server.id)
              .where((item) => item.type == 'Playlist')
              .toList();
          final items = await filterBrowsablePlaylists(
            session.client,
            playlistsOnly,
            mediaType: mediaType,
          );
          _rowTotals['${cacheKeyPrefix}_${session.server.id}'] =
              response['TotalRecordCount'] as int? ?? items.length;
          return items;
        }, label: '$cacheKeyPrefix from ${session.server.name}'),
      ),
    );

    var all = results.expand((e) => e).toList();
    if (sortBy == 'SortName') {
      if (sortOrder == 'Ascending') {
        all.sort((a, b) => a.name.compareTo(b.name));
      } else {
        all.sort((a, b) => b.name.compareTo(a.name));
      }
    } else {
      all = sortAggregatedItems(all, sortBy: sortBy, sortOrder: sortOrder);
    }

    final takenItems = all.take(limit).toList();
    // The merged row keeps only [limit] of all the servers' first pages, so
    // hold the rest back for loading more, which starts past those pages.
    final taken = {
      for (final item in takenItems) '${item.serverId}_${item.id}',
    };
    for (var i = 0; i < sessions.length; i++) {
      final cacheKey = '${cacheKeyPrefix}_${sessions[i].server.id}';
      final heldBack = results[i]
          .where((item) => !taken.contains('${item.serverId}_${item.id}'))
          .toList();
      _rowOffsets[cacheKey] = limit;
      if (heldBack.isEmpty) {
        _rowHeldBack.remove(cacheKey);
      } else {
        _rowHeldBack[cacheKey] = heldBack;
      }
    }
    final totalCount = sessions.fold<int>(0, (sum, session) {
      return sum + (_rowTotals['${cacheKeyPrefix}_${session.server.id}'] ?? 0);
    });

    return HomeRow(
      id: cacheKeyPrefix,
      title: isAudio ? _l10n.audioPlaylists : _l10n.playlists,
      items: takenItems,
      rowType: isAudio ? HomeRowType.audioPlaylists : HomeRowType.playlists,
      totalCount: totalCount,
      isAudio: isAudio,
    );
  }

  Future<HomeRow> getAggregatedAudioArtists({
    int limit = _defaultLimit,
    String sortBy = _defaultSortBy,
    String sortOrder = _defaultSortOrder,
  }) async {
    final row = await _getAggregatedSortedItemsRow(
      id: 'audioArtists',
      title: _l10n.artists,
      rowType: HomeRowType.audioArtists,
      includeItemTypes: const ['MusicArtist'],
      limit: limit,
      logPrefix: 'audioArtists',
      sortBy: sortBy,
      sortOrder: sortOrder,
    );
    return row.copyWith(isAudio: true);
  }

  Future<HomeRow> getAggregatedAudioAlbums({
    int limit = _defaultLimit,
    String sortBy = _defaultSortBy,
    String sortOrder = _defaultSortOrder,
  }) async {
    final row = await _getAggregatedSortedItemsRow(
      id: 'audioAlbums',
      title: _l10n.albums,
      rowType: HomeRowType.audioAlbums,
      includeItemTypes: const ['MusicAlbum'],
      limit: limit,
      logPrefix: 'audioAlbums',
      sortBy: sortBy,
      sortOrder: sortOrder,
    );
    return row.copyWith(isAudio: true);
  }

  Future<HomeRow> getAggregatedAudioPlaylists({
    int limit = _defaultLimit,
    String sortBy = _defaultSortBy,
    String sortOrder = _defaultSortOrder,
  }) async {
    return getAggregatedPlaylists(
      limit: limit,
      sortBy: sortBy,
      sortOrder: sortOrder,
      mediaType: 'Audio',
    );
  }


  Future<HomeRow> getAggregatedFavorites({
    required String rowId,
    List<String>? includeItemTypes,
    int limit = _defaultLimit,
    String sortBy = _defaultSortBy,
    String sortOrder = _defaultSortOrder,
  }) async {
    return _getAggregatedSortedItemsRow(
      id: rowId,
      title: _l10n.favorites,
      rowType: HomeRowType.favorites,
      includeItemTypes: includeItemTypes,
      isFavorite: true,
      limit: limit,
      logPrefix: 'favorites',
      sortBy: sortBy,
      sortOrder: sortOrder,
    );
  }

  Future<HomeRow> getAggregatedCollections({
    int limit = _defaultLimit,
    String sortBy = _defaultSortBy,
    String sortOrder = _defaultSortOrder,
  }) async {
    return _getAggregatedSortedItemsRow(
      id: 'collections',
      title: _l10n.collections,
      rowType: HomeRowType.collections,
      includeItemTypes: const ['BoxSet'],
      limit: limit,
      logPrefix: 'collections',
      sortBy: sortBy,
      sortOrder: sortOrder,
    );
  }

  Future<HomeRow> getAggregatedGenres({
    int limit = _defaultLimit,
    String sortBy = _defaultSortBy,
    String sortOrder = _defaultSortOrder,
    List<String>? includeItemTypes,
  }) async {
    const cacheKeyPrefix = 'genres';
    const rowType = HomeRowType.genres;

    final browseItemTypes = normalizeBrowsableGenreItemTypes(includeItemTypes);
    final sessions = await getLoggedInServers();
    final perServer = (limit * 3).clamp(1, 100);

    final results = await _gatherPerServer(sessions, (session) async {
      final response = await session.client.itemsApi.getGenres(
        sortBy: sortBy,
        sortOrder: sortOrder,
        recursive: true,
        limit: perServer,
        fields: 'ItemCounts,PrimaryImageAspectRatio',
        includeItemTypes: browseItemTypes,
      );
      // No server can put more than [limit] genres into the row, and each one
      // costs a request for its artwork, so a big library would otherwise run
      // past the per-server timeout.
      final items = await _buildBrowsableGenresForSession(
        session,
        response,
        includeItemTypes: browseItemTypes,
        maxGenres: limit,
      );
      _rowTotals['${cacheKeyPrefix}_${session.server.id}'] =
          response['TotalRecordCount'] as int? ?? items.length;
      return items;
    }, label: cacheKeyPrefix);

    final all = sortAggregatedItems(
      results.expand((e) => e).toList(growable: false),
      sortBy: sortBy,
      sortOrder: sortOrder,
    );

    final takenItems = all.take(limit).toList();
    final totalCount = sessions.fold<int>(0, (sum, session) {
      return sum + (_rowTotals['${cacheKeyPrefix}_${session.server.id}'] ?? 0);
    });

    return HomeRow(
      id: cacheKeyPrefix,
      title: _l10n.genres,
      items: takenItems,
      rowType: rowType,
      totalCount: totalCount,
    );
  }

  Future<HomeRow> getAggregatedStudios({
    int limit = _defaultLimit,
    String sortBy = _defaultSortBy,
    String sortOrder = _defaultSortOrder,
    String selectedIds = '',
    String? title,
  }) async {
    const cacheKeyPrefix = 'studios';
    const rowType = HomeRowType.studios;

    final sessions = await getLoggedInServers();
    final perServer = (limit * 3).clamp(1, 100);

    final selectedSet = selectedIds
        .split(',')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toSet();
    if (selectedSet.isEmpty) {
      (sortBy, sortOrder) = unpickedStudioSort(sortBy, sortOrder);
    }

    final results = await Future.wait(
      sessions.map(
        (session) => _withTimeout(() async {
          // Pages are read by name and the row is sorted below.
          Future<Map<String, dynamic>> fetchPage(int startIndex, int limit) =>
              session.client.itemsApi.getStudios(
                userId: session.client.userId,
                sortBy: _defaultSortBy,
                sortOrder: _defaultSortOrder,
                recursive: true,
                startIndex: startIndex,
                limit: limit,
                fields:
                    'ItemCounts,PrimaryImageAspectRatio,DateCreated,SortName',
              );

          if (selectedSet.isEmpty) {
            final response = await fetchStudioRowPage(
              fetchPage,
              sortBy: sortBy,
              sortOrder: sortOrder,
              limit: perServer,
              pageSize: _studioPageSize,
            );
            return _parseItems(response, session.server.id);
          }
          return _collectStudios(selectedSet, session.server.id, fetchPage);
        }, label: '$cacheKeyPrefix from ${session.server.name}'),
      ),
    );

    final all = sortAggregatedItems(
      results.expand((e) => e).toList(growable: false),
      sortBy: sortBy,
      sortOrder: sortOrder,
    );

    // The row arrives complete either way, so the count has to match what it
    // holds or it will claim a next page that no one can serve.
    final items = selectedSet.isEmpty ? all.take(limit).toList() : all;

    return HomeRow(
      id: cacheKeyPrefix,
      title: title ?? _l10n.studios,
      items: items,
      rowType: rowType,
      totalCount: items.length,
    );
  }

  /// Walks one server's studio list a page at a time until every id in
  /// [wanted] has turned up.
  ///
  /// The endpoint has no way to ask for particular studios and a library can
  /// report well over a thousand of them, so reading the lot to keep a handful
  /// is a heavy call to make on every home load, once per server. Stopping once
  /// the selection is accounted for usually means one page.
  Future<List<AggregatedItem>> _collectStudios(
    Set<String> wanted,
    String serverId,
    Future<Map<String, dynamic>> Function(int startIndex, int limit) fetchPage,
  ) async {
    final outstanding = wanted.toSet();
    final found = <AggregatedItem>[];
    var startIndex = 0;

    while (outstanding.isNotEmpty) {
      final response = await fetchPage(startIndex, _studioPageSize);
      // Paging walks the server's own count. A page that comes back short
      // because items were filtered out of it is still a full page as far as
      // the next offset is concerned.
      final rawCount = (response['Items'] as List?)?.length ?? 0;
      if (rawCount == 0) break;
      for (final studio in _parseItems(response, serverId)) {
        if (outstanding.remove(studio.id)) found.add(studio);
      }
      if (rawCount < _studioPageSize) break;
      startIndex += _studioPageSize;
    }

    return found;
  }

  Future<(List<AggregatedItem>, int)> loadMore({required HomeRow row}) async {
    if (!row.hasMore || row.items.length >= _maxItems) {
      return (row.items, row.items.length);
    }

    final generation = _pagingGeneration;
    final prefs = GetIt.instance.isRegistered<UserPreferences>()
        ? GetIt.instance<UserPreferences>()
        : null;
    final sessions = await getLoggedInServers();

    // Group existing items by serverId to know how many items we already have for each server
    final Map<String, List<AggregatedItem>> itemsByServer = {};
    for (final item in row.items) {
      itemsByServer.putIfAbsent(item.serverId, () => []).add(item);
    }

    final nextOffsets = <String, int>{};
    final results = await Future.wait(
      sessions.map(
        (session) => _withTimeout(() async {
          final serverId = session.server.id;
          final cacheKey = '${row.id}_$serverId';
          final existingCount = itemsByServer[serverId]?.length ?? 0;

          int startIndex = existingCount;
          final trackedOffset = _rowOffsets[cacheKey];
          if (trackedOffset != null && trackedOffset > existingCount) {
            startIndex = trackedOffset;
          }
          // A tracked offset is exactly where the server's playlists go on.
          // Without one, round up to a whole page, since filtering can leave
          // fewer of them in the row than the server returned.
          final playlistStartIndex = trackedOffset != null
              ? startIndex
              : (startIndex / _defaultLimit).ceil() * _defaultLimit;

          switch (row.rowType) {
            case HomeRowType.playlists:
              nextOffsets[cacheKey] = playlistStartIndex + _defaultLimit;
              final sortBy =
                  prefs?.get(UserPreferences.playlistsRowSortBy).apiValue ??
                  _defaultSortBy;
              final sortOrder =
                  prefs?.get(UserPreferences.playlistsRowSortOrder).apiValue ??
                  _defaultSortOrder;

              final response = await session.client.itemsApi.getItems(
                includeItemTypes: const ['Playlist'],
                sortBy: sortBy,
                sortOrder: sortOrder,
                recursive: true,
                startIndex: playlistStartIndex,
                limit: _defaultLimit,
                fields: _fields,
                enableImageTypes: _imageTypes,
                imageTypeLimit: _imageTypeLimit,
              );
              final items = await filterBrowsablePlaylists(
                session.client,
                _parseItems(response, serverId),
              );
              _rowTotals[cacheKey] =
                  response['TotalRecordCount'] as int? ?? items.length;
              return [...?_rowHeldBack[cacheKey], ...items];
            case HomeRowType.audioPlaylists:
              nextOffsets[cacheKey] = playlistStartIndex + _defaultLimit;
              final sortBy =
                  prefs?.get(UserPreferences.audioRowsSortBy).apiValue ??
                  _defaultSortBy;
              final sortOrder =
                  prefs?.get(UserPreferences.audioRowsSortOrder).apiValue ??
                  _defaultSortOrder;

              final response = await session.client.itemsApi.getItems(
                includeItemTypes: const ['Playlist'],
                sortBy: sortBy,
                sortOrder: sortOrder,
                recursive: true,
                startIndex: playlistStartIndex,
                limit: _defaultLimit,
                fields: _fields,
                enableImageTypes: _imageTypes,
                imageTypeLimit: _imageTypeLimit,
              );
              final items = await filterBrowsablePlaylists(
                session.client,
                _parseItems(response, serverId),
                mediaType: 'Audio',
              );
              _rowTotals[cacheKey] =
                  response['TotalRecordCount'] as int? ?? items.length;
              return [...?_rowHeldBack[cacheKey], ...items];
            case HomeRowType.audioArtists:
              nextOffsets[cacheKey] = startIndex + _defaultLimit;
              final sortBy =
                  prefs?.get(UserPreferences.audioRowsSortBy).apiValue ??
                  _defaultSortBy;
              final sortOrder =
                  prefs?.get(UserPreferences.audioRowsSortOrder).apiValue ??
                  _defaultSortOrder;

              final response = await session.client.itemsApi.getItems(
                includeItemTypes: const ['MusicArtist'],
                sortBy: sortBy,
                sortOrder: sortOrder,
                recursive: true,
                startIndex: startIndex,
                limit: _defaultLimit,
                fields: _fields,
                enableImageTypes: _imageTypes,
                imageTypeLimit: _imageTypeLimit,
              );
              final items = _parseItems(response, serverId);
              _rowTotals[cacheKey] =
                  response['TotalRecordCount'] as int? ?? items.length;
              return items;
            case HomeRowType.audioAlbums:
              nextOffsets[cacheKey] = startIndex + _defaultLimit;
              final sortBy =
                  prefs?.get(UserPreferences.audioRowsSortBy).apiValue ??
                  _defaultSortBy;
              final sortOrder =
                  prefs?.get(UserPreferences.audioRowsSortOrder).apiValue ??
                  _defaultSortOrder;

              final response = await session.client.itemsApi.getItems(
                includeItemTypes: const ['MusicAlbum'],
                sortBy: sortBy,
                sortOrder: sortOrder,
                recursive: true,
                startIndex: startIndex,
                limit: _defaultLimit,
                fields: _fields,
                enableImageTypes: _imageTypes,
                imageTypeLimit: _imageTypeLimit,
              );
              final items = _parseItems(response, serverId);
              _rowTotals[cacheKey] =
                  response['TotalRecordCount'] as int? ?? items.length;
              return items;
            case HomeRowType.favorites:
              final favoriteFilter = FavoriteTypeFilter.fromRowId(row.id);
              final sortBy =
                  prefs?.get(UserPreferences.favoritesRowSortBy).apiValue ??
                  _defaultSortBy;
              final sortOrder =
                  prefs?.get(UserPreferences.favoritesRowSortOrder).apiValue ??
                  _defaultSortOrder;
              nextOffsets[cacheKey] = startIndex + _defaultLimit;

              final response = await session.client.itemsApi.getItems(
                includeItemTypes: favoriteFilter.itemTypes,
                sortBy: sortBy,
                sortOrder: sortOrder,
                recursive: true,
                startIndex: startIndex,
                limit: _defaultLimit,
                isFavorite: true,
                fields: _fields,
                enableImageTypes: _imageTypes,
                imageTypeLimit: _imageTypeLimit,
              );
              final items = _parseItems(response, serverId);
              _rowTotals[cacheKey] =
                  response['TotalRecordCount'] as int? ?? items.length;
              return items;
            case HomeRowType.collections:
              final sortBy =
                  prefs?.get(UserPreferences.collectionsRowSortBy).apiValue ??
                  _defaultSortBy;
              final sortOrder =
                  prefs?.get(UserPreferences.collectionsRowSortOrder).apiValue ??
                  _defaultSortOrder;
              nextOffsets[cacheKey] = startIndex + _defaultLimit;

              final response = await session.client.itemsApi.getItems(
                includeItemTypes: const ['BoxSet'],
                sortBy: sortBy,
                sortOrder: sortOrder,
                recursive: true,
                startIndex: startIndex,
                limit: _defaultLimit,
                fields: _fields,
                enableImageTypes: _imageTypes,
                imageTypeLimit: _imageTypeLimit,
              );
              final items = _parseItems(response, serverId);
              _rowTotals[cacheKey] =
                  response['TotalRecordCount'] as int? ?? items.length;
              return items;
            case HomeRowType.genres:
              final sortBy =
                  prefs?.get(UserPreferences.genresRowSortBy).apiValue ??
                  _defaultSortBy;
              final sortOrder =
                  prefs?.get(UserPreferences.genresRowSortOrder).apiValue ??
                  _defaultSortOrder;
              final includeItemTypes = prefs
                  ?.get(UserPreferences.genresRowItemFilter)
                  .includeItemTypes;
              final browseItemTypes = normalizeBrowsableGenreItemTypes(
                includeItemTypes,
              );
              if (row.id == 'genres') {
                final pageCount = (startIndex / _defaultLimit).ceil();
                final targetStartIndex = pageCount * _defaultLimit;
                nextOffsets[cacheKey] = targetStartIndex + _defaultLimit;

                final response = await session.client.itemsApi.getGenres(
                  sortBy: sortBy,
                  sortOrder: sortOrder,
                  recursive: true,
                  startIndex: targetStartIndex,
                  limit: _defaultLimit,
                  fields: 'ItemCounts',
                  includeItemTypes: browseItemTypes,
                );
                final items = await _buildBrowsableGenresForSession(
                  session,
                  response,
                  includeItemTypes: browseItemTypes,
                );
                _rowTotals[cacheKey] =
                    response['TotalRecordCount'] as int? ?? items.length;
                return items;
              } else {
                nextOffsets[cacheKey] = startIndex + _defaultLimit;

                final response = await session.client.itemsApi.getItems(
                  genreIds: [row.id],
                  sortBy: sortBy,
                  sortOrder: sortOrder,
                  recursive: true,
                  startIndex: startIndex,
                  limit: _defaultLimit,
                  includeItemTypes: includeItemTypes,
                  excludeItemTypes: const ['Episode'],
                  fields: _fields,
                  enableImageTypes: _imageTypes,
                  imageTypeLimit: _imageTypeLimit,
                );
                final items = _parseItems(response, serverId);
                _rowTotals[cacheKey] =
                    response['TotalRecordCount'] as int? ?? items.length;
                return items;
              }
            case HomeRowType.latestMedia:
              if (row.id.startsWith('latest_')) {
                final parts = row.id.split('_');
                if (parts.length >= 3) {
                  final rowServerId = parts[1];
                  final parentId = parts[2];
                  if (serverId != rowServerId) return const <AggregatedItem>[];

                  nextOffsets[cacheKey] = startIndex + _defaultLimit;
                  final hideWatched =
                      prefs?.get(UserPreferences.hideWatchedInRecentRows) ??
                      false;
                  // Another server's titles watched here are only taken out
                  // once every server answered, so its row reads all it can
                  // at once rather than ending on a page they all fill.
                  final targetLimit =
                      hideWatched &&
                          sessions.length > 1 &&
                          serverId != _sessionRepo.activeServerId
                      ? _maxItems
                      : startIndex + _defaultLimit;
                  var fetchLimit = latestMediaFetchLimitForCollection(
                    null,
                    defaultLimit: targetLimit,
                    maxLimit: _maxItems,
                    hideWatched: hideWatched,
                  );

                  var response = await session.client.itemsApi.getLatestItems(
                    parentId: parentId,
                    limit: fetchLimit,
                    fields: _latestFields,
                    enableImageTypes: _imageTypes,
                    imageTypeLimit: _imageTypeLimit,
                  );
                  var rawItems = _parseItems(response, serverId);
                  var items = normalizeLatestMediaItems(
                    rawItems,
                    limit: targetLimit,
                    hideWatched: hideWatched,
                  );
                  if (hideWatched &&
                      items.length < targetLimit &&
                      rawItems.length >= fetchLimit &&
                      fetchLimit < _maxItems) {
                    fetchLimit = _maxItems;
                    response = await session.client.itemsApi.getLatestItems(
                      parentId: parentId,
                      limit: fetchLimit,
                      fields: _latestFields,
                      enableImageTypes: _imageTypes,
                      imageTypeLimit: _imageTypeLimit,
                    );
                    rawItems = _parseItems(response, serverId);
                    items = normalizeLatestMediaItems(
                      rawItems,
                      limit: targetLimit,
                      hideWatched: true,
                    );
                  }
                  if (items.length <= existingCount) {
                    _rowTotals[cacheKey] = items.length;
                  } else {
                    _rowTotals[cacheKey] =
                        response['TotalRecordCount'] as int? ?? _maxItems;
                  }
                  return items;
                }
              }
              return const <AggregatedItem>[];
            default:
              return const <AggregatedItem>[];
          }
        }, label: 'loadMore ${row.rowType} from ${session.server.name}'),
      ),
    );
    // Every server answered, so this page counts. Moving the offsets on and
    // dropping the held-back playlists only now means a failed load tries the
    // same pages again.
    if (generation == _pagingGeneration) {
      _rowOffsets.addAll(nextOffsets);
      for (final session in sessions) {
        _rowHeldBack.remove('${row.id}_${session.server.id}');
      }
    }

    final newItems = results.expand((e) => e).toList();
    if (newItems.isEmpty) return (row.items, row.totalCount);

    // Merge and sort
    final combined = [...row.items, ...newItems];

    // Deduplicate unique items
    final seen = <String>{};
    var uniqueCombined = combined
        .where((item) => seen.add('${item.serverId}_${item.id}'))
        .toList();
    // Looked up once the servers have answered, so a slow lookup can't push a
    // server past its time limit and lose its page.
    if (row.rowType == HomeRowType.latestMedia) {
      uniqueCombined = _withoutPlayedOnHome(
        await withSeriesDetails(uniqueCombined, _itemsApiAmong(sessions)),
        await _currentPlayedOnHome(
          prefs?.get(UserPreferences.hideWatchedInRecentRows) ?? false,
        ),
      );
      // The servers counted the titles watched here too. When none of the new
      // ones is left, the row ends, or it would keep asking for the same page.
      if (uniqueCombined.length <= row.items.length) {
        return (uniqueCombined, uniqueCombined.length);
      }
    }

    final List<AggregatedItem> sortedCombined;
    if (row.rowType == HomeRowType.playlists ||
        row.rowType == HomeRowType.audioPlaylists ||
        row.rowType == HomeRowType.latestMedia) {
      if (row.rowType == HomeRowType.playlists ||
          row.rowType == HomeRowType.audioPlaylists) {
        final sortBy = row.rowType == HomeRowType.audioPlaylists
            ? (prefs?.get(UserPreferences.audioRowsSortBy).apiValue ?? _defaultSortBy)
            : (prefs?.get(UserPreferences.playlistsRowSortBy).apiValue ?? _defaultSortBy);
        final sortOrder = row.rowType == HomeRowType.audioPlaylists
            ? (prefs?.get(UserPreferences.audioRowsSortOrder).apiValue ??
                  _defaultSortOrder)
            : (prefs?.get(UserPreferences.playlistsRowSortOrder).apiValue ??
                  _defaultSortOrder);
        if (sortBy == 'SortName') {
          final ascending = sortOrder == SortDirection.ascending.apiValue;
          uniqueCombined.sort(
            (a, b) => ascending
                ? a.name.compareTo(b.name)
                : b.name.compareTo(a.name),
          );
        } else {
          uniqueCombined = sortAggregatedItems(
            uniqueCombined,
            sortBy: sortBy,
            sortOrder: sortOrder,
          );
        }
      }
      sortedCombined = uniqueCombined;
    } else {
      final collectionsSort = prefs?.get(UserPreferences.collectionsRowSortBy);
      // For a specific pinned collection row using Playlist Order, preserve the
      // server-returned insertion order — don't re-sort on the client side.
      // The generic 'collections' all-BoxSets row (row.id == 'collections') has
      // no parentId, so playlistOrder is never active for it.
      final collectionsUsePlaylistOrder =
          row.rowType == HomeRowType.collections &&
          (collectionsSort?.usesDedicatedEndpoint ?? false) &&
          row.id != 'collections';
      if (collectionsUsePlaylistOrder) {
        sortedCombined = uniqueCombined;
      } else {
        final sortBy = switch (row.rowType) {
          HomeRowType.favorites =>
            prefs?.get(UserPreferences.favoritesRowSortBy).apiValue ??
                _defaultSortBy,
          HomeRowType.collections =>
            collectionsSort?.apiValue ?? _defaultSortBy,
          HomeRowType.genres =>
            prefs?.get(UserPreferences.genresRowSortBy).apiValue ??
                _defaultSortBy,
          HomeRowType.audioArtists ||
          HomeRowType.audioAlbums =>
            prefs?.get(UserPreferences.audioRowsSortBy).apiValue ??
                _defaultSortBy,
          _ => _defaultSortBy,
        };
        final sortOrder = switch (row.rowType) {
          HomeRowType.favorites =>
            prefs?.get(UserPreferences.favoritesRowSortOrder).apiValue ??
                _defaultSortOrder,
          HomeRowType.collections =>
            prefs?.get(UserPreferences.collectionsRowSortOrder).apiValue ??
                _defaultSortOrder,
          HomeRowType.genres =>
            prefs?.get(UserPreferences.genresRowSortOrder).apiValue ??
                _defaultSortOrder,
          HomeRowType.audioArtists ||
          HomeRowType.audioAlbums =>
            prefs?.get(UserPreferences.audioRowsSortOrder).apiValue ??
                _defaultSortOrder,
          _ => _defaultSortOrder,
        };

        sortedCombined = sortAggregatedItems(
          uniqueCombined,
          sortBy: sortBy,
          sortOrder: sortOrder,
        );
      }
    }

    final totalCount = sessions.fold<int>(0, (sum, session) {
      return sum + (_rowTotals['${row.id}_${session.server.id}'] ?? 0);
    });

    return (sortedCombined, totalCount);
  }

  Future<HomeRow> _getAggregatedSortedItemsRow({
    required String id,
    required String title,
    required HomeRowType rowType,
    required String logPrefix,
    List<String>? includeItemTypes,
    bool? isFavorite,
    int limit = _defaultLimit,
    String sortBy = _defaultSortBy,
    String sortOrder = _defaultSortOrder,
  }) async {
    final sessions = await getLoggedInServers();
    final perServer = (limit * 3).clamp(1, 100);

    final results = await Future.wait(
      sessions.map(
        (session) => _withTimeout(() async {
          final response = await session.client.itemsApi.getItems(
            includeItemTypes: includeItemTypes,
            sortBy: sortBy,
            sortOrder: sortOrder,
            recursive: true,
            limit: perServer,
            isFavorite: isFavorite,
            fields: _fields,
            enableImageTypes: _imageTypes,
            imageTypeLimit: _imageTypeLimit,
          );
          final items = _parseItems(response, session.server.id);
          _rowTotals['${id}_${session.server.id}'] =
              response['TotalRecordCount'] as int? ?? items.length;
          return items;
        }, label: '$logPrefix from ${session.server.name}'),
      ),
    );

    final all = sortAggregatedItems(
      results.expand((e) => e).toList(growable: false),
      sortBy: sortBy,
      sortOrder: sortOrder,
    );

    final takenItems = all.take(limit).toList();
    final totalCount = sessions.fold<int>(0, (sum, session) {
      return sum + (_rowTotals['${id}_${session.server.id}'] ?? 0);
    });

    return HomeRow(
      id: id,
      title: title,
      items: takenItems,
      rowType: rowType,
      totalCount: totalCount,
    );
  }

  Future<HomeRow> getAggregatedLibraryTiles({
    HomeRowType rowType = HomeRowType.libraryTiles,
  }) async {
    final libraries = await getAggregatedLibraries();
    final items = libraries
        .map(
          (lib) => AggregatedItem(
            id: lib.id,
            serverId: lib.serverId,
            rawData: {
              'Id': lib.id,
              'Name': lib.name,
              'CollectionType': lib.collectionType,
              'Type': 'CollectionFolder',
              if (lib.primaryImageAspectRatio != null)
                'PrimaryImageAspectRatio': lib.primaryImageAspectRatio,
              // A merged library has no artwork of its own, so the card falls
              // back to its first library's through the parent image fields.
              if (lib.imageItemId case final imageId?) ...{
                'PrimaryImageItemId': imageId,
                'PrimaryImageTag': lib.imageTags?['Primary'],
                'ParentThumbItemId': imageId,
                'ParentThumbImageTag': lib.imageTags?['Thumb'],
                'ParentBackdropItemId': imageId,
                'ParentBackdropImageTags': lib.backdropImageTags,
              } else ...{
                if (lib.imageTags != null) 'ImageTags': lib.imageTags,
                if (lib.backdropImageTags != null)
                  'BackdropImageTags': lib.backdropImageTags,
              },
            },
          ),
        )
        .toList();

    return HomeRow(
      id: rowType == HomeRowType.libraryTilesSmall
          ? 'libraryTilesSmall'
          : 'libraryTiles',
      title: _l10n.myMedia,
      items: items,
      rowType: rowType,
    );
  }

  static const _playedPageSize = 1000;

  /// Past this many played titles the rest aren't read, so a huge watch
  /// history can't hold the home screen up.
  static const _playedTitlesRead = 10000;

  /// How long the latest rows wait for the watch history, from when its read
  /// starts. Past that they leave out what was read so far, and the rest is
  /// read on for later pages and the next load.
  static const _playedWait = Duration(seconds: 5);

  /// The title keys of every movie played on the signed-in server, for the
  /// other servers' recent rows to leave out. Null when there is no other
  /// server or the list can't be read, so nothing is left out.
  ///
  /// Shows aren't read: a show played there only covers the episodes it
  /// holds, and nothing tells whether another server's copy has the same.
  ///
  /// Each page's keys go into [keys] as they come.
  Future<Set<String>?> _readPlayedOnHome(
    List<ServerUserSession> sessions,
    int generation,
    Set<String> keys,
  ) async {
    final homeId = _sessionRepo.activeServerId;
    final home = sessions.where((s) => s.server.id == homeId).firstOrNull;
    if (home == null || sessions.length < 2) return null;
    var start = 0;
    try {
      while (start < _playedTitlesRead) {
        final response = await _withTimeout(
          () => home.client.itemsApi.getItems(
            recursive: true,
            includeItemTypes: const ['Movie'],
            filters: const ['IsPlayed'],
            fields: 'ProviderIds',
            sortBy: 'SortName',
            startIndex: start,
            limit: _playedPageSize,
            enableUserData: true,
            enableImageTypes: '',
            imageTypeLimit: 0,
            enableTotalRecordCount: true,
          ),
          label: 'played titles from ${home.server.name}',
        );
        final items = response['Items'] as List? ?? const [];
        for (final raw in items) {
          // Checked as well as asked for, so a server that ignored the filter
          // can't hide every title it holds.
          if (raw is! Map ||
              raw['Type'] != 'Movie' ||
              !isRawItemWatchedForRecentRow(raw.cast())) {
            continue;
          }
          keys.addAll(
            titleMatchKeys(
              AggregatedItem(
                id: raw['Id']?.toString() ?? '',
                serverId: home.server.id,
                rawData: raw.cast<String, dynamic>(),
              ),
            ),
          );
        }
        start += items.length;
        // The total decides when there is one, since a server may send fewer
        // titles a page than asked for. Without it, a short page is the last.
        final total = response['TotalRecordCount'] as int?;
        if (items.isEmpty ||
            (total == null ? items.length < _playedPageSize : start >= total)) {
          break;
        }
      }
      if (_sessionRepo.accountSelectionGeneration != generation) return null;
      return keys;
    } catch (e) {
      _logger.w('MultiServer: Failed to read played titles: $e');
      // The pages read before the failure still stand.
      if (start == 0 ||
          _sessionRepo.accountSelectionGeneration != generation) {
        return null;
      }
      return keys;
    }
  }

  /// What [read], by default the latest rows' last read of the signed-in
  /// server's watch history, holds while it still belongs to this account
  /// and [hideWatched] is on.
  ///
  /// Waits for the read until [_playedWait] after it started, then takes
  /// what it has read so far, so neither the rows nor their later pages wait
  /// long on a slow server, and both go by the same rule.
  Future<Set<String>?> _currentPlayedOnHome(
    bool hideWatched, [
    _PlayedRead? read,
  ]) async {
    read ??= _playedOnHome;
    if (!hideWatched ||
        read == null ||
        read.generation != _sessionRepo.accountSelectionGeneration) {
      return null;
    }
    final waited = clock.now().difference(read.started);
    final partial = read.partial;
    return read.keys.timeout(
      waited < _playedWait ? _playedWait - waited : Duration.zero,
      onTimeout: () => partial,
    );
  }

  /// [widen] keeps room for the cards folding or the watch history takes out.
  Future<List<AggregatedItem>> _recentCards(
    List<AggregatedItem> items, {
    required String collectionType,
    required bool hideWatched,
    required ItemsApi? Function(String serverId) itemsApiFor,
    required bool widen,
  }) => withSeriesDetails(
    normalizeLatestMediaItems(
      items,
      collectionType: collectionType,
      limit: widen ? _maxItems : _defaultLimit,
      hideWatched: hideWatched,
    ),
    itemsApiFor,
  );

  /// [items] without other servers' copies of titles played on the signed-in
  /// server, which only the signed-in server knows were watched.
  List<AggregatedItem> _withoutPlayedOnHome(
    List<AggregatedItem> items,
    Set<String>? played,
  ) {
    if (played == null || played.isEmpty) return items;
    final homeId = _sessionRepo.activeServerId;
    return [
      for (final item in items)
        if (item.serverId == homeId ||
            !titleMatchKeys(item).any(played.contains))
          item,
    ];
  }

  Future<List<HomeRow>> getAggregatedLatestMediaRows() async {
    final sessions = await getLoggedInServers();
    final hasMultiple = sessions.length > 1;
    final rows = <HomeRow>[];

    final prefs = GetIt.instance.isRegistered<UserPreferences>()
        ? GetIt.instance<UserPreferences>()
        : null;
    final mergeByType =
        prefs?.get(UserPreferences.mergeRecentRowsByType) ?? false;
    final hideWatched =
        prefs?.get(UserPreferences.hideWatchedInRecentRows) ?? false;
    final foldsCopies = mergeByType && mergesLibraries;
    // A title watched on the signed-in server is left out of the other
    // servers' rows too, matched by its provider ids. Read while the rows
    // load, and kept for their later pages.
    final generation = _sessionRepo.accountSelectionGeneration;
    final filtersPlayed = hideWatched && hasMultiple && generation != null;
    // Kept for this load too, so a newer load replacing the shared one can't
    // change what these rows leave out.
    _PlayedRead? playedRead;
    if (filtersPlayed) {
      final partial = <String>{};
      playedRead = _playedOnHome = (
        generation: generation,
        keys: _readPlayedOnHome(sessions, generation, partial),
        partial: partial,
        started: clock.now(),
      );
    }
    final homeId = _sessionRepo.activeServerId;
    final groupedItems = <String, List<List<AggregatedItem>>>{};
    // The rows are finished once every server has answered, so none of them
    // waits on the watch history while the others are still loading.
    final perServer =
        <
          ({
            ServerUserSession session,
            String libraryId,
            String name,
            String collectionType,
            List<AggregatedItem> cards,
          })
        >[];

    for (final session in sessions) {
      try {
        final views = await _withTimeout(
          () => loadUserViews(session.client, includeHidden: true),
          label: 'views from ${session.server.name}',
        );

        Set<String> latestExcludes = const {};
        try {
          final config = await session.client.usersApi.getUserConfiguration();
          latestExcludes = config.latestItemsExcludes.toSet();
        } catch (_) {}

        for (final view in views) {
          final id = view.id;
          final collectionType = view.collectionType.toLowerCase();
          if (collectionType == 'playlists' ||
              collectionType == 'boxsets' ||
              collectionType == 'livetv') {
            continue;
          }
          if (latestExcludes.contains(id)) continue;

          final name = view.name;
          // The watch history isn't read yet, so another server's row can't
          // tell how many of its titles it takes out: it asks for them all.
          var fetchLimit = filtersPlayed && session.server.id != homeId
              ? _maxItems
              : latestMediaFetchLimitForCollection(
                  collectionType,
                  defaultLimit: _defaultLimit,
                  maxLimit: _maxItems,
                  hideWatched: hideWatched,
                );

          try {
            var latestResponse = await _withTimeout(
              () => session.client.itemsApi.getLatestItems(
                parentId: id,
                limit: fetchLimit,
                fields: _latestFields,
                enableImageTypes: _imageTypes,
                imageTypeLimit: _imageTypeLimit,
              ),
              label: 'latest $name from ${session.server.name}',
            );

            var parsed = _parseItems(latestResponse, session.server.id);
            if (parsed.isEmpty) continue;

            if (hideWatched &&
                parsed.length >= fetchLimit &&
                fetchLimit < _maxItems) {
              final unwatchedItems = normalizeLatestMediaItems(
                parsed,
                collectionType: collectionType,
                limit: _defaultLimit,
                hideWatched: true,
              );
              if (unwatchedItems.length < _defaultLimit) {
                fetchLimit = _maxItems;
                latestResponse = await _withTimeout(
                  () => session.client.itemsApi.getLatestItems(
                    parentId: id,
                    limit: fetchLimit,
                    fields: _latestFields,
                    enableImageTypes: _imageTypes,
                    imageTypeLimit: _imageTypeLimit,
                  ),
                  label: 'latest $name from ${session.server.name}',
                );
                parsed = _parseItems(latestResponse, session.server.id);
                if (parsed.isEmpty) continue;
              }
            }

            // Merged rows are built once every server has answered, so the
            // items are only collected here.
            if (mergeByType) {
              groupedItems.putIfAbsent(collectionType, () => []).add(parsed);
              continue;
            }

            final cards = await _recentCards(
              parsed,
              collectionType: collectionType,
              hideWatched: hideWatched,
              itemsApiFor: (_) => session.client.itemsApi,
              widen: filtersPlayed && session.server.id != homeId,
            );
            if (cards.isEmpty) continue;
            perServer.add((
              session: session,
              libraryId: id,
              name: name,
              collectionType: collectionType,
              cards: cards,
            ));
          } catch (e) {
            _logger.w('MultiServer: Failed to load latest for $name: $e');
          }
        }
      } catch (e) {
        _logger.w(
          'MultiServer: Failed to load views from ${session.server.name}: $e',
        );
      }
    }

    final played = await _currentPlayedOnHome(filtersPlayed, playedRead);
    for (final row in perServer) {
      final server = row.session.server;
      final items = _withoutPlayedOnHome(
        row.cards,
        played,
      ).take(_defaultLimit).toList();
      if (items.isEmpty) continue;

      final displayName = hasMultiple
          ? '${row.name} (${server.name})'
          : row.name;
      final totalCount = items.length < _defaultLimit
          ? items.length
          : _maxItems;
      _rowTotals['latest_${server.id}_${row.libraryId}_${server.id}'] =
          totalCount;
      rows.add(
        HomeRow(
          id: 'latest_${server.id}_${row.libraryId}',
          title: _l10n.latestLibraryName(displayName),
          items: items,
          rowType: HomeRowType.latestMedia,
          totalCount: totalCount,
          isAudio: row.collectionType == 'music',
        ),
      );
    }

    if (!mergeByType) return rows;

    for (final entry in groupedItems.entries) {
      final collectionType = entry.key;

      // A title in two libraries of a server is kept once. Keyed by server
      // too, since two servers can give different titles the same id.
      final seenIds = <String>{};
      final allItems = [
        for (final item in mergeNewestFirst(entry.value, latestAddedDate))
          if (seenIds.add('${item.serverId}_${item.id}')) item,
      ];
      if (allItems.isEmpty) continue;

      // Looked up before folding: a show one episode was added to comes as
      // that episode, and its card only gets the show's ids from the lookup.
      // Watched movies go first, so they don't take the room older ones need.
      final detailed = await _recentCards(
        _withoutPlayedOnHome(allItems, played),
        collectionType: collectionType,
        hideWatched: hideWatched,
        itemsApiFor: _itemsApiAmong(sessions),
        widen: foldsCopies,
      );
      // A title several servers hold shows once, carrying the rest as copies.
      final items = (foldsCopies ? foldCopies(detailed) : detailed)
          .take(_defaultLimit)
          .toList();
      if (items.isEmpty) continue;

      final rowId = '${mergedTypeRowIdPrefix}latest_$collectionType';
      _rowTotals[rowId] = items.length;
      rows.add(
        HomeRow(
          id: rowId,
          title: _l10n.latestLibraryName(
            genericDescriptorForCollectionType(_l10n, collectionType),
          ),
          items: items,
          rowType: HomeRowType.latestMedia,
          // Everything the row will ever hold is already here.
          totalCount: items.length,
          isAudio: collectionType == 'music',
        ),
      );
    }

    return rows;
  }

  static ItemsApi? Function(String serverId) _itemsApiAmong(
    List<ServerUserSession> sessions,
  ) => (serverId) => sessions
      .where((s) => s.server.id == serverId)
      .firstOrNull
      ?.client
      .itemsApi;

  Future<T> _withTimeout<T>(
    Future<T> Function() fn, {
    required String label,
  }) async {
    try {
      return await fn().timeout(_serverTimeout);
    } on TimeoutException {
      _logger.w('MultiServer: Timeout $label');
      rethrow;
    }
  }

  /// Runs [task] for every session and tolerates individual server failures,
  /// substituting an empty list for any server that timed out or errored. Throws
  /// only when every session fails, so callers can tell a real all-servers
  /// outage apart from a legitimately empty result and keep the previous row.
  ///
  /// [fallback] stands in for a server that failed, when it has something.
  /// [onAnswer] gets each answer that came in time, and none that came late.
  Future<List<List<T>>> _gatherPerServer<T>(
    List<ServerUserSession> sessions,
    Future<List<T>> Function(ServerUserSession session) task, {
    required String label,
    List<T>? Function(ServerUserSession session)? fallback,
    void Function(ServerUserSession session, List<T> answer)? onAnswer,
  }) async {
    var failures = 0;
    final results = await Future.wait(
      sessions.map(
        (session) => _withTimeout(
          () => task(session),
          label: '$label from ${session.server.name}',
        ).then((answer) {
          onAnswer?.call(session, answer);
          return answer;
        }).catchError((_) {
          // Counted even when something stands in, so a complete outage
          // still throws rather than showing only what was kept.
          failures++;
          return fallback?.call(session) ?? <T>[];
        }),
      ),
    );
    if (sessions.isNotEmpty && failures == sessions.length) {
      throw StateError('MultiServer: all servers failed to load $label');
    }
    return results;
  }

  /// Runs [search] against every signed-in server through that server's own
  /// client, and tags each result with the server it came from so its artwork
  /// and details load from there. Servers in [exceptServerIds] are left out.
  Future<List<List<AggregatedItem>>> searchEachServer(
    Future<List<AggregatedItem>> Function(SearchRepository repository) search, {
    required String label,
    Set<String> exceptServerIds = const {},
  }) async {
    final sessions = await getLoggedInServers();
    return _gatherPerServer(
      [
        for (final session in sessions)
          if (!exceptServerIds.contains(session.server.id)) session,
      ],
      (session) async => [
        for (final item in await search(SearchRepository(session.client)))
          AggregatedItem(
            id: item.id,
            serverId: session.server.id,
            rawData: item.rawData,
          ),
      ],
      label: label,
    );
  }

  /// [item] and the other servers' copies of it, found by its name and
  /// matched on its provider ids. Servers in [exceptServerIds] aren't asked.
  /// Only [item] when no other server answered with one.
  Future<List<AggregatedItem>> findCopiesOf(
    AggregatedItem item, {
    Set<String> exceptServerIds = const {},
  }) async {
    final keys = titleMatchKeys(item);
    final type = item.type;
    if (keys.isEmpty || (type != 'Movie' && type != 'Series')) return [item];
    final generation = _sessionRepo.accountSelectionGeneration;
    try {
      final found = await searchEachServer(
        (repository) =>
            repository.search(item.name, includeItemTypes: [type!], limit: 20),
        label: 'copies of ${item.name}',
        exceptServerIds: {item.serverId, ...exceptServerIds},
      );
      if (_sessionRepo.accountSelectionGeneration != generation) return [item];
      return [
        item,
        for (final copy in found.expand((items) => items))
          if (titleMatchKeys(copy).any(keys.contains)) copy,
      ];
    } catch (_) {
      return [item];
    }
  }

  Future<List<AggregatedItem>> _buildBrowsableGenresForSession(
    ServerUserSession session,
    Map<String, dynamic> response, {
    required List<String> includeItemTypes,
    int? maxGenres,
  }) async {
    final rawItems = response['Items'] as List? ?? const [];
    final browsable = rawItems
        .whereType<Map>()
        .map((item) => item.cast<String, dynamic>())
        .where(
          (genre) => mayHaveBrowsableItems(
            genre,
            normalizedItemTypes: includeItemTypes,
          ),
        );
    final genres = (maxGenres == null ? browsable : browsable.take(maxGenres))
        .toList(growable: false);

    if (genres.isEmpty) {
      return const [];
    }

    final resolved = await mapBounded(
      genres,
      _genreArtworkConcurrency,
      (genre) => _enrichSingleGenreForBrowse(
        session,
        genre,
        includeItemTypes: includeItemTypes,
      ),
    );

    return resolved.whereType<AggregatedItem>().toList();
  }

  Future<AggregatedItem?> _enrichSingleGenreForBrowse(
    ServerUserSession session,
    Map<String, dynamic> genreData, {
    required List<String> includeItemTypes,
  }) async {
    final genreId = genreData['Id']?.toString();
    if (genreId == null || genreId.isEmpty) {
      return null;
    }

    try {
      final response = await session.client.itemsApi.getItems(
        genreIds: [genreId],
        includeItemTypes: includeItemTypes,
        excludeItemTypes: const ['Episode'],
        sortBy: 'Random',
        sortOrder: 'Ascending',
        recursive: true,
        limit: 10,
        fields: _fields,
        enableImageTypes: _imageTypes,
        imageTypeLimit: _imageTypeLimit,
      );

      final items = (response['Items'] as List?) ?? const [];
      final maps = List<Map<String, dynamic>>.from(
        items.whereType<Map>().map((item) => item.cast<String, dynamic>()),
      );
      if (maps.isEmpty) {
        return null;
      }

      maps.shuffle();
      final representative = maps[0];
      final backdropRepresentative = maps.length > 1 ? maps[1] : null;

      final rawTotalCount = response['TotalRecordCount'];
      final totalCount = rawTotalCount is num
          ? rawTotalCount.toInt()
          : browsableGenreCount(
              genreData,
              normalizedItemTypes: includeItemTypes,
            );
      if (totalCount <= 0) {
        return null;
      }

      final merged = mergeGenreWithRepresentativeItem(
        genreData: genreData,
        representativeItem: representative,
        itemCount: totalCount,
        backdropRepresentativeItem: backdropRepresentative,
      );
      return AggregatedItem(
        id: merged['Id']?.toString() ?? '',
        serverId: session.server.id,
        rawData: merged,
      );
    } catch (_) {
      return null;
    }
  }

  List<AggregatedItem> _parseItems(
    Map<String, dynamic> response,
    String serverId,
  ) {
    final rawItems = response['Items'] as List? ?? [];
    final items = rawItems.map((item) {
      final data = item as Map<String, dynamic>;
      return AggregatedItem(
        id: data['Id']?.toString() ?? '',
        serverId: serverId,
        rawData: data,
      );
    }).toList();
    return withoutBlockedItems(items);
  }

  static int _compareByLastPlayed(AggregatedItem a, AggregatedItem b) {
    final aDate = a.rawData['UserData']?['LastPlayedDate'] as String? ?? '';
    final bDate = b.rawData['UserData']?['LastPlayedDate'] as String? ?? '';
    return bDate.compareTo(aDate);
  }

  Future<List<AggregatedItem>> _enrichNextUpItemsWithSeriesLastPlayed(
    List<AggregatedItem> items,
    MediaServerClient client,
    Future<Map<String, String>?> recentlyPlayed,
  ) => enrichNextUpItemsWithSeriesLastPlayed(items, client, recentlyPlayed);
}

/// A read of the signed-in server's watch history: [keys] once all of it is
/// read, [partial] filling up while it is.
typedef _PlayedRead = ({
  int generation,
  Future<Set<String>?> keys,
  Set<String> partial,
  DateTime started,
});
