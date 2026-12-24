import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import '../../data/services/media_server_client_factory.dart';
import '../../util/platform_detection.dart';
import '../widgets/navigation_layout.dart';

extension NavigationX on BuildContext {
  void popOrHome() {
    final router = GoRouter.of(this);

    if (!mounted) return;

    if (router.canPop()) {
      try {
        router.pop();
        return;
      } catch (_) {}
    }
    router.go(Destinations.home);
  }

  void navigateTopLevel(String route) {
    final router = GoRouter.of(this);
    if (!mounted) return;

    if (PlatformDetection.isWeb) {
      router.go(route);
      return;
    }
    router.push(route);
  }

  /// Whether [route], query included, is the page this context is on. The
  /// same library on another server or with a filter is another page.
  bool isOnRoute(String route) {
    final Uri here;
    try {
      here = GoRouterState.of(this).uri;
    } catch (_) {
      return false;
    }
    final there = Uri.parse(route);
    return here.path == there.path &&
        mapEquals(
          {...here.queryParameters, 'serverId': pageServerId(here)},
          {...there.queryParameters, 'serverId': pageServerId(there)},
        );
  }

  /// Whether a library page that keeps the navbar is on the server
  /// [serverId]. Any other page counts as on it, so its navbar marks
  /// libraries by their id alone.
  bool isOnServer(String serverId) {
    if (!NavigationLayout.isKeptByLibrary(this)) return true;
    try {
      return pageServerId(GoRouterState.of(this).uri) == _serverIdOf(serverId);
    } catch (_) {
      return true;
    }
  }

  /// Whether opening [route] from the navbar would stack a second copy of
  /// the library page that keeps it.
  bool reopensKeptPage(String route) =>
      NavigationLayout.isKeptByLibrary(this) && isOnRoute(route);
}

/// The id of the server the page at [uri] loads from.
String pageServerId(Uri uri) => _serverIdOf(uri.queryParameters['serverId']);

/// [route] with the query of the library page at [here] when it opens a page
/// under that library on the same server, such as its Genres. The web then
/// keeps that library page, filter included, under it and after Back.
String withLibraryQuery(String route, Uri here) {
  final there = Uri.parse(route);
  final segments = here.pathSegments;
  if (segments.length < 2 || segments.first != 'library') return route;
  if (!there.path.startsWith('/library/${segments[1]}/') ||
      pageServerId(there) != pageServerId(here)) {
    return route;
  }
  final query = {...here.queryParameters, ...there.queryParameters};
  if (mapEquals(query, there.queryParameters)) return route;
  return there.replace(queryParameters: query).toString();
}

/// The id of the server a page given [serverId] loads from. Home names a
/// server by its address, and the navbar by its id or, on Plex, not at all.
String _serverIdOf(String? serverId) {
  final factory = GetIt.instance<MediaServerClientFactory>();
  return factory.serverIdOf(factory.clientForServerOrActive(serverId));
}

class Destinations {
  const Destinations._();

  // Auth
  static const startup = '/';
  static const serverSelect = '/server-select';
  static const embyConnect = '/emby-connect';
  static const plexSignIn = '/plex-sign-in';
  static const webDiagnostics = '/_diag';

  static String webDiagnosticsRoute({
    String? reason,
    String? targetUrl,
    String? detail,
  }) {
    final trimmedDetail = (detail ?? '').trim();
    final safeDetail = trimmedDetail.length > 220
        ? '${trimmedDetail.substring(0, 220)}...'
        : trimmedDetail;

    final params = <String, String>{
      if (reason != null && reason.isNotEmpty) 'reason': reason,
      if (targetUrl != null && targetUrl.isNotEmpty) 'url': targetUrl,
      if (safeDetail.isNotEmpty) 'detail': safeDetail,
    };
    if (params.isEmpty) {
      return webDiagnostics;
    }
    return Uri(path: webDiagnostics, queryParameters: params).toString();
  }

  static const server = '/server';
  static const login = '/login';

  /// First-run setup. Sits between login and home the first time a user lands
  /// on a server, and is reachable again from About afterwards.
  static const setup = '/setup';

  // General
  static const home = '/home';

  /// The Watch Parties screen, `?code=` joining a room as it opens. Party
  /// pushes and invite links land here.
  static const watchParty = '/watch-party';
  static const search = '/search';

  /// Voice search, for when My Shows stands in for search in Kids Mode.
  static const searchVoice = '/search?typing=1&voice=1';

  // Browsing
  static const libraryBrowse = '/library/:libraryId';
  static const allGenres = '/genres';
  static const allFavorites = '/favorites';

  /// Opens the user's calendar style. The month grid sits under it.
  static const calendar = '/calendar';
  static const calendarMonth = '/calendar/month';

  /// The notification history. A quiet hours summary push opens it.
  static const notifications = '/notifications';
  static const kidsAsk = '/kids-ask/:id';

  static const kidsShows = '/kids/shows';
  static const kidsMovies = '/kids/movies';
  static const kidsGames = '/kids/games';

  static const folderBrowse = '/folder/:folderId';
  static const collectionBrowse = '/collection/:collectionId';
  static const libraryViewRoute = '/library-view/:libraryId';
  static const musicBrowse = '/music/:libraryId';
  static const musicCategoryBrowse = '/music/:libraryId/:category';
  static const bookBrowse = '/books/:libraryId';
  static const bookCategoryBrowse = '/books/:libraryId/:category';
  static const genreBrowse = '/genre/:genreName';
  static const studioBrowse = '/studio/:studioName';

  // Item details
  static const itemDetail = '/item/:itemId';

  // Games
  static const gameLibrary = '/games/:libraryId';
  static const gameSystem = '/games/:libraryId/system/:systemId';
  static const gameDetail = '/game/:libraryId/:gameId';
  static const gamePlayer = '/game-player/:libraryId/:gameId';
  static const rommAccount = '/romm-account';

  // Live TV
  static const liveTv = '/live-tv';
  static const liveTvGuide = '/live-tv/guide';
  static const liveTvSchedule = '/live-tv/schedule';
  static const liveTvRecordings = '/live-tv/recordings';
  static const liveTvSeriesRecordings = '/live-tv/series-recordings';
  static const liveTvPlayer = '/live-tv/player';

  // Playback
  static const videoPlayer = '/player/video';
  static const externalPlayer = '/player/external';
  static const audioPlayer = '/player/audio';
  static const bookReader = '/player/book/:itemId';
  static const photoPlayer = '/player/photo/:itemId';
  static const trailerPlayer = '/player/trailer';
  static const nextUp = '/player/next-up/:itemId';
  static const stillWatching = '/player/still-watching/:itemId';

  // Admin
  static const admin = '/admin';
  static const adminUsers = '/admin/users';
  static const adminUsersAdd = '/admin/users/add';
  static const adminUsersEdit = '/admin/users/:userId';
  static const adminLibraries = '/admin/libraries';
  static const adminLibrariesAdd = '/admin/libraries/add';
  static const adminLibrariesEdit = '/admin/libraries/:libraryId';
  static const adminSettings = '/admin/settings';
  static const adminSettingsDisplay = '/admin/settings/display';
  static const adminSettingsMetadata = '/admin/settings/metadata';
  static const adminSettingsNfo = '/admin/settings/nfo';
  static const adminSettingsPlayback = '/admin/settings/playback';
  static const adminSettingsResume = '/admin/settings/resume';
  static const adminSettingsStreaming = '/admin/settings/streaming';
  static const adminSettingsTrickplay = '/admin/settings/trickplay';
  static const adminSettingsNetworking = '/admin/settings/networking';
  static const adminSettingsBranding = '/admin/settings/branding';
  static const adminTasks = '/admin/tasks';
  static const adminTasksDetail = '/admin/tasks/:taskId';
  static const adminPlugins = '/admin/plugins';
  static const adminPluginsDetail = '/admin/plugins/:pluginId';
  static const adminRepositories = '/admin/repositories';
  static const adminActivity = '/admin/activity';
  static const adminDevices = '/admin/devices';
  static const adminKeys = '/admin/keys';
  static const adminBackups = '/admin/backups';
  static const adminLogs = '/admin/logs';
  static const adminLogsFile = '/admin/logs/:fileName';
  static const adminLiveTv = '/admin/live-tv';
  static const adminLiveTvChannels = '/admin/live-tv-channels';
  static const adminAnalytics = '/admin/analytics';
  static const adminAnalyticsItems = '/admin/analytics/items';
  static const adminMetadataEdit = '/admin/metadata/:itemId';
  static const adminPremiere = '/admin/premiere';
  static const adminDatabase = '/admin/database';
  static const adminCinemaIntros = '/admin/cinema-intros';
  static const adminDlna = '/admin/dlna';
  static const adminCameraUpload = '/admin/camera-upload';
  static const adminConversions = '/admin/conversions';
  static const adminGroup = '/admin/group/:groupId';

  // Settings
  static const settings = '/settings';

  // Seerr
  static const seerrDiscover = '/seerr/discover';
  static const seerrRequests = '/seerr/requests';
  static const seerrBrowse = '/seerr/browse';
  static const seerrMediaDetail = '/seerr/media/:itemId';
  static const seerrPersonDetail = '/seerr/person/:personId';
  static const seerrCollectionDetail = '/seerr/collection/:collectionId';

  static String library(
    String libraryId, {
    List<String>? includeItemTypes,
    bool favorites = false,
    String? serverId,
  }) {
    final base = '/library/$libraryId';
    final params = <String>[];
    if (includeItemTypes != null && includeItemTypes.isNotEmpty) {
      final types = includeItemTypes.map(Uri.encodeComponent).join(',');
      params.add('types=$types');
    }
    if (favorites) params.add('favorites=1');
    if (serverId != null && serverId.isNotEmpty) {
      params.add('serverId=${Uri.encodeQueryComponent(serverId)}');
    }
    if (params.isEmpty) return base;
    return '$base?${params.join('&')}';
  }

  static String libraryView(String libraryId) => '/library-view/$libraryId';
  static String libraryGenresOf(String libraryId, {String? serverId}) {
    final base = '/library/$libraryId/genres';
    if (serverId == null || serverId.isEmpty) return base;
    return '$base?serverId=${Uri.encodeQueryComponent(serverId)}';
  }
  static String libraryLettersOf(String libraryId) =>
      '/library/$libraryId/letters';
  static String librarySuggestionsOf(String libraryId) =>
      '/library/$libraryId/suggestions';
  /// [seasonContext] names the season the viewer was browsing, which is not
  /// always the item's own season: a special inlined by
  /// DisplaySpecialsWithinSeasons is listed under a regular season while still
  /// living in Specials. Carrying it keeps the episode list and the play queue
  /// on the season that was on screen. [full] opens the full page where Quick
  /// Look would open its drawer. [fromStart] has [autoPlay] skip the resume
  /// point.
  static String item(
    String itemId, {
    String? serverId,
    bool autoPlay = false,
    bool fromStart = false,
    String? seasonContext,
    bool full = false,
    String? libraryId,
  }) {
    // A book series id carries its name, which can hold a slash or a question
    // mark.
    final base = '/${Uri(pathSegments: ['item', itemId]).path}';
    final params = <String>[
      if (serverId != null) 'serverId=$serverId',
      if (autoPlay) 'autoPlay=true',
      if (autoPlay && fromStart) 'fromStart=true',
      if (seasonContext != null && seasonContext.isNotEmpty)
        'seasonContext=${Uri.encodeQueryComponent(seasonContext)}',
      if (full) 'full=true',
      if (libraryId != null) 'libraryId=$libraryId',
    ];
    return params.isEmpty ? base : '$base?${params.join('&')}';
  }

  static String itemListOf(String itemId) => '/item/$itemId/list';

  // Games
  static String gamesLibrary(String libraryId) =>
      '/games/${Uri.encodeComponent(libraryId)}';
  static String gameSystemOf(
    String libraryId,
    String systemId, {
    String? systemName,
  }) {
    final base =
        '/games/${Uri.encodeComponent(libraryId)}/system/${Uri.encodeComponent(systemId)}';
    final params = <String>[
      if (systemName != null && systemName.isNotEmpty)
        'name=${Uri.encodeQueryComponent(systemName)}',
    ];
    return params.isEmpty ? base : '$base?${params.join('&')}';
  }

  static String gameDetailOf(String libraryId, String gameId) =>
      '/game/${Uri.encodeComponent(libraryId)}/${Uri.encodeComponent(gameId)}';
  static String gamePlayerOf(
    String libraryId,
    String gameId, {
    required String core,
    String? romFileName,
    String? biosId,
    String? name,
    bool startFresh = false,
    bool forceEmulatorJs = false,
    bool hardwareRenderingEnabled = true,
  }) {
    final base =
        '/game-player/${Uri.encodeComponent(libraryId)}/${Uri.encodeComponent(gameId)}';
    final params = <String>[
      'core=${Uri.encodeQueryComponent(core)}',
      if (romFileName != null && romFileName.isNotEmpty)
        'romFile=${Uri.encodeQueryComponent(romFileName)}',
      if (biosId != null && biosId.isNotEmpty)
        'bios=${Uri.encodeQueryComponent(biosId)}',
      if (name != null && name.isNotEmpty)
        'name=${Uri.encodeQueryComponent(name)}',
      if (startFresh) 'fresh=1',
      if (forceEmulatorJs) 'backend=emulatorjs',
      if (!hardwareRenderingEnabled) 'hw=0',
    ];
    return '$base?${params.join('&')}';
  }

  static String genre(
    String genreName, {
    required String genreId,
    String? parentId,
    String? includeType,
    String? serverId,
  }) {
    final base = '/genre/${Uri.encodeComponent(genreName)}';
    final params = <String>['genreId=$genreId'];
    if (parentId != null) params.add('parentId=$parentId');
    if (includeType != null) params.add('includeType=$includeType');
    if (serverId != null && serverId.isNotEmpty) {
      params.add('serverId=${Uri.encodeComponent(serverId)}');
    }
    return '$base?${params.join('&')}';
  }

  static String studio(String studioName, {String? serverId}) {
    final base = '/studio/${Uri.encodeComponent(studioName)}';
    return serverId != null && serverId.isNotEmpty
        ? '$base?serverId=${Uri.encodeComponent(serverId)}'
        : base;
  }

  static String folder(String folderId, {String? serverId}) {
    final base = '/folder/$folderId';
    return serverId != null && serverId.isNotEmpty
        ? '$base?serverId=${Uri.encodeComponent(serverId)}'
        : base;
  }

  static String collection(String collectionId) => '/collection/$collectionId';
  static String musicLibrary(String libraryId) => '/music/$libraryId';

  /// One of a music library's category screens. [show] picks what it opens
  /// on, such as `all` for every artist or a favorites tab.
  static String musicCategory(
    String libraryId,
    String category, {
    String? show,
  }) {
    final base = '/music/$libraryId/$category';
    return show == null ? base : '$base?show=${Uri.encodeQueryComponent(show)}';
  }
  static String bookLibrary(String libraryId, {String? collectionType}) {
    final base = '/books/$libraryId';
    return collectionType != null && collectionType.isNotEmpty
        ? '$base?collectionType=${Uri.encodeComponent(collectionType)}'
        : base;
  }

  /// A book library's [category] screen. Titles take the format to show as
  /// [scope].
  static String bookCategory(
    String libraryId,
    String category, {
    String? scope,
  }) {
    final base = '/books/$libraryId/$category';
    return scope == null ? base : '$base?scope=${Uri.encodeQueryComponent(scope)}';
  }

  static String photo(String itemId) => '/player/photo/$itemId';
  static String trailer({String? videoId, String? url}) {
    final params = <String, String>{
      if (videoId != null && videoId.isNotEmpty) 'videoId': videoId,
      if (url != null && url.isNotEmpty) 'url': url,
    };
    return Uri(path: trailerPlayer, queryParameters: params).toString();
  }

  static String book(String itemId, {String? serverId}) {
    final base = '/player/book/$itemId';
    return serverId != null
        ? '$base?serverId=${Uri.encodeComponent(serverId)}'
        : base;
  }

  static bool isLiveTvChannelType(String? type) =>
      type == 'TvChannel' || type == 'LiveTvChannel';

  static bool isLiveTvProgramType(String? type) =>
      type == 'Program' || type == 'LiveTvProgram';

  static bool isFolderType(String? type) =>
      type == 'Folder' || type == 'CollectionFolder' || type == 'UserView';

  static String liveTvChannel(String channelId) =>
      '$liveTvPlayer?channelId=${Uri.encodeQueryComponent(channelId)}';

  static String itemOrPhoto(
    String itemId, {
    String? serverId,
    String? type,
    String? channelId,
  }) {
    if (type == 'Photo') return photo(itemId);
    // Channels have no detail screen worth landing on, so go straight to
    // the live player, which resolves the lineup from the id.
    if (isLiveTvChannelType(type)) return liveTvChannel(itemId);
    // A program is only its channel's current airing. Its own id carries no
    // media sources, and asking the server for PlaybackInfo on one fails with
    // a 500, so tune the channel instead.
    if (isLiveTvProgramType(type) && channelId != null && channelId.isNotEmpty) {
      return liveTvChannel(channelId);
    }
    // Folders open their contents rather than a detail screen.
    if (isFolderType(type)) return folder(itemId, serverId: serverId);
    return item(itemId, serverId: serverId);
  }

  static String nextUpFor(String itemId) => '/player/next-up/$itemId';
  static String stillWatchingFor(String itemId) =>
      '/player/still-watching/$itemId';
  /// Search from the request screens, landing on the Requests tab.
  static const searchRequests = '/search?tab=requests';
  static String searchWith(String query) =>
      '/search?query=${Uri.encodeComponent(query)}';
  static String searchRequestsWith(String query) =>
      '$searchRequests&query=${Uri.encodeComponent(query)}';
  static String searchInLibrary(String libraryId, {String? query}) {
    final params = <String, String>{'libraryId': libraryId};
    if (query != null && query.trim().isNotEmpty) {
      params['query'] = query.trim();
    }
    return Uri(path: search, queryParameters: params).toString();
  }

  /// Everything the screen needs travels in the route, so a restored or shared
  /// link resolves the same way a fresh tap does.
  static String seerrMedia(String itemId, {String? mediaType, String? title}) {
    final base = '/seerr/media/$itemId';
    final params = <String, String>{};
    if (mediaType != null && mediaType.trim().isNotEmpty) {
      params['mediaType'] = mediaType;
    }
    if (title != null && title.trim().isNotEmpty) {
      params['title'] = title;
    }
    if (params.isEmpty) return base;
    return Uri(path: base, queryParameters: params).toString();
  }

  static String seerrPerson(String personId) => '/seerr/person/$personId';
  static String seerrCollection(String collectionId) =>
      '/seerr/collection/$collectionId';

  static String adminUser(String userId) => '/admin/users/$userId';
  static String adminLibrary(String libraryId) => '/admin/libraries/$libraryId';
  static String adminTask(String taskId) => '/admin/tasks/$taskId';
  static String adminPlugin(String pluginId) => '/admin/plugins/$pluginId';
  static String adminLogFile(String fileName) =>
      '/admin/logs/${Uri.encodeComponent(fileName)}';
  static String adminMetadata(String itemId) => '/admin/metadata/$itemId';
  static String adminGroupPath(String groupId) => '/admin/group/$groupId';

  /// Whether [path] is one of the full-screen player routes: video, audio,
  /// the reader and its overlays, live TV, or a game.
  static bool isPlayerRoute(String path) =>
      path.startsWith('/player/') ||
      path == liveTvPlayer ||
      path.startsWith('/game-player/');

  /// The video player turns Escape into leaving fullscreen and the game player
  /// turns it into its own overlay, so both need the global handlers to stand
  /// aside. Every other playback screen relies on being popped from there, so
  /// treating the whole group alike leaves Escape doing nothing in a book, a
  /// photo or a trailer.
  static bool routeReadsBackKey(String path) =>
      path == videoPlayer || path.startsWith('/game-player/');

  /// The player routes that play through the shared playback manager, so
  /// opening one replaces whatever it was playing. The trailer, photo, book
  /// and game screens bring their own players.
  static bool playsThroughPlaybackManager(String path) =>
      path == videoPlayer ||
      path == audioPlayer ||
      path == externalPlayer ||
      path == liveTvPlayer;

  /// Where signing out or switching user lands, with nobody signed in yet.
  static bool isSignedOutRoute(String path) =>
      path == startup ||
      path == serverSelect ||
      path == server ||
      path == login;

  static String seerrBrowseWith({
    required String filterId,
    required String filterName,
    required String mediaType,
    required String filterType,
  }) {
    return Uri(
      path: '/seerr/browse',
      queryParameters: {
        'filterId': filterId,
        'filterName': filterName,
        'mediaType': mediaType,
        'filterType': filterType,
      },
    ).toString();
  }
}
