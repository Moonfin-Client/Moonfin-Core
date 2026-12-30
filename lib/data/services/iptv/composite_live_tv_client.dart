import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import 'iptv_source_service.dart';

/// Live TV from the server and from the viewer's IPTV playlists, as one
/// lineup.
///
/// The server's Live TV can be switched off, and so can each of its tuners
/// when it can tell them apart. One source failing leaves the others.
class CompositeLiveTvApi implements LiveTvApi {
  CompositeLiveTvApi(this._server, this._iptv);

  final MediaServerClient _server;
  final IptvSourceService _iptv;

  LiveTvApi get _base {
    final api = _server.liveTvApi;
    if (api is LiveTvSourceProvider) {
      (api as LiveTvSourceProvider).setDisabledSourceIds(
        _iptv.disabledServerSources,
      );
    }
    return api;
  }

  bool get _serverEnabled =>
      _iptv.isServerSourceEnabled(IptvSourceService.serverSourceId);

  static List<Map<String, dynamic>> _items(Map<String, dynamic> response) => [
    for (final item in (response['Items'] as List?) ?? const [])
      if (item is Map) Map<String, dynamic>.from(item),
  ];

  static Map<String, dynamic> _result(
    List<Map<String, dynamic>> items, {
    int startIndex = 0,
    int? total,
  }) => {
    'Items': items,
    'TotalRecordCount': total ?? items.length,
    'StartIndex': startIndex,
  };

  @override
  Future<Map<String, dynamic>> getChannels({
    int? startIndex,
    int? limit,
    String? sortBy,
    String? sortOrder,
    String? fields,
    bool? enableTotalRecordCount,
    String? userId,
    bool? addCurrentProgram,
  }) async {
    Object? serverError;
    final serverChannels = <Map<String, dynamic>>[];
    final server = _serverEnabled
        ? _base
              .getChannels(
                sortBy: sortBy,
                sortOrder: sortOrder,
                fields: fields,
                enableTotalRecordCount: enableTotalRecordCount,
                userId: userId,
                addCurrentProgram: addCurrentProgram,
              )
              .then<void>(
                (response) => serverChannels.addAll(_items(response)),
                onError: (Object e) => serverError = e,
              )
        : Future<void>.value();
    final iptv = await _iptv.getChannels();
    await server;

    final productName = _server.serverType.productName;
    final merged = [
      for (final channel in serverChannels)
        {
          ...channel,
          'SourceId': channel['SourceId'] ?? IptvSourceService.serverSourceId,
          'SourceName': channel['SourceName'] ?? productName,
        },
      ...iptv,
    ];
    // Nothing from anywhere and a server that failed: say so rather than
    // show an empty guide.
    if (merged.isEmpty && serverError != null) throw serverError!;

    final start = (startIndex ?? 0).clamp(0, merged.length);
    final end = limit == null
        ? merged.length
        : (start + limit).clamp(start, merged.length);
    return _result(
      merged.sublist(start, end),
      startIndex: start,
      total: merged.length,
    );
  }

  @override
  Future<Map<String, dynamic>> getGuide({
    DateTime? startDate,
    DateTime? endDate,
    List<String>? channelIds,
    bool? isMovie,
    bool? isSeries,
    bool? isSports,
    bool? isNews,
    bool? isKids,
    String? fields,
    bool? enableTotalRecordCount,
    bool? enableImages,
    bool? enableUserData,
    String? userId,
  }) async {
    final iptvIds = [
      for (final id in channelIds ?? const <String>[])
        if (isIptvChannelId(id)) id,
    ];
    final serverIds = [
      for (final id in channelIds ?? const <String>[])
        if (!isIptvChannelId(id)) id,
    ];

    final results = await Future.wait([
      if (_serverEnabled && (channelIds == null || serverIds.isNotEmpty))
        _base
            .getGuide(
              startDate: startDate,
              endDate: endDate,
              channelIds: channelIds == null ? null : serverIds,
              isMovie: isMovie,
              isSeries: isSeries,
              isSports: isSports,
              isNews: isNews,
              isKids: isKids,
              fields: fields,
              enableTotalRecordCount: enableTotalRecordCount,
              enableImages: enableImages,
              enableUserData: enableUserData,
              userId: userId,
            )
            .then(_items),
      if (iptvIds.isNotEmpty)
        _iptv.getGuide(
          channelIds: iptvIds,
          startDate: startDate,
          endDate: endDate,
          isMovie: isMovie,
          isSeries: isSeries,
          isSports: isSports,
          isNews: isNews,
          isKids: isKids,
        ),
    ]);
    final merged = [for (final r in results) ...r]
      ..sort(
        (a, b) => '${a['StartDate']}'.compareTo('${b['StartDate']}'),
      );
    return _result(merged);
  }

  @override
  Future<Map<String, dynamic>> getRecommendedPrograms({
    int? limit,
    bool? isAiring,
  }) async => _serverEnabled
      ? _base.getRecommendedPrograms(limit: limit, isAiring: isAiring)
      : _result(const []);

  @override
  Future<Map<String, dynamic>> getProgram(String programId, {String? userId}) {
    if (isIptvProgramId(programId)) {
      final program = _iptv.getCachedProgram(programId);
      return program == null
          ? Future.error(StateError('No program $programId'))
          : Future.value(program);
    }
    return _base.getProgram(programId, userId: userId);
  }

  static UnsupportedError _noRecording() =>
      UnsupportedError("An IPTV playlist's channels can't be recorded");

  @override
  Future<void> createTimer(String programId) => isIptvProgramId(programId)
      ? Future.error(_noRecording())
      : _base.createTimer(programId);

  @override
  Future<void> createSeriesTimer(
    String programId, {
    Map<String, dynamic>? settings,
  }) => isIptvProgramId(programId)
      ? Future.error(_noRecording())
      : _base.createSeriesTimer(programId, settings: settings);

  @override
  Future<Map<String, dynamic>> getRecordings({
    int? limit,
    String? fields,
    bool? enableImages,
    bool? isSeries,
    bool? isMovie,
    bool? isSports,
    bool? isKids,
    bool? isInProgress,
  }) => _base.getRecordings(
    limit: limit,
    fields: fields,
    enableImages: enableImages,
    isSeries: isSeries,
    isMovie: isMovie,
    isSports: isSports,
    isKids: isKids,
    isInProgress: isInProgress,
  );

  @override
  Future<Map<String, dynamic>> getTimers() => _base.getTimers();

  @override
  Future<Map<String, dynamic>> getSeriesTimers() => _base.getSeriesTimers();

  @override
  Future<Map<String, dynamic>> getSeriesTimer(String seriesTimerId) =>
      _base.getSeriesTimer(seriesTimerId);

  @override
  Future<void> updateSeriesTimer(
    String seriesTimerId,
    Map<String, dynamic> seriesTimer,
  ) => _base.updateSeriesTimer(seriesTimerId, seriesTimer);

  @override
  Future<void> cancelTimer(String timerId) => _base.cancelTimer(timerId);

  @override
  Future<void> cancelSeriesTimer(String seriesTimerId) =>
      _base.cancelSeriesTimer(seriesTimerId);
}

bool _isUrl(String? text) =>
    text != null && (text.startsWith('http://') || text.startsWith('https://'));

/// Artwork of a direct IPTV channel or showing is an address of its own,
/// carried as the image tag, so it is used as it is.
class IptvAwareImageApi implements ImageApi {
  IptvAwareImageApi(this._inner);

  final ImageApi _inner;

  @override
  String getPrimaryImageUrl(
    String itemId, {
    int? maxWidth,
    int? maxHeight,
    String? tag,
  }) => _isUrl(tag)
      ? tag!
      : _inner.getPrimaryImageUrl(
          itemId,
          maxWidth: maxWidth,
          maxHeight: maxHeight,
          tag: tag,
        );

  @override
  String getBackdropImageUrl(
    String itemId, {
    int? maxWidth,
    int? index,
    String? tag,
  }) => _isUrl(tag)
      ? tag!
      : _inner.getBackdropImageUrl(
          itemId,
          maxWidth: maxWidth,
          index: index,
          tag: tag,
        );

  @override
  String getLogoImageUrl(String itemId, {int? maxWidth, String? tag}) =>
      _isUrl(tag)
      ? tag!
      : _inner.getLogoImageUrl(itemId, maxWidth: maxWidth, tag: tag);

  @override
  String getBannerImageUrl(String itemId, {int? maxWidth, String? tag}) =>
      _isUrl(tag)
      ? tag!
      : _inner.getBannerImageUrl(itemId, maxWidth: maxWidth, tag: tag);

  @override
  String getThumbImageUrl(String itemId, {int? maxWidth, String? tag}) =>
      _isUrl(tag)
      ? tag!
      : _inner.getThumbImageUrl(itemId, maxWidth: maxWidth, tag: tag);

  @override
  String getChapterImageUrl(
    String itemId, {
    required int index,
    int? maxWidth,
    String? tag,
  }) => _inner.getChapterImageUrl(
    itemId,
    index: index,
    maxWidth: maxWidth,
    tag: tag,
  );

  @override
  String getUserImageUrl(String userId) => _inner.getUserImageUrl(userId);

  @override
  String getTrickplayTileImageUrl(
    String itemId, {
    required int width,
    required int index,
    String? mediaSourceId,
  }) => _inner.getTrickplayTileImageUrl(
    itemId,
    width: width,
    index: index,
    mediaSourceId: mediaSourceId,
  );
}

/// The active client with Live TV widened to include the IPTV playlists.
/// Everything else is the wrapped client's own.
class CompositeLiveTvMediaServerClient
    implements MediaServerClient, ProfileAwareClient {
  CompositeLiveTvMediaServerClient(this._base, IptvSourceService iptv)
    : _liveTv = CompositeLiveTvApi(_base, iptv),
      _images = IptvAwareImageApi(_base.imageApi);

  final MediaServerClient _base;
  final CompositeLiveTvApi _liveTv;
  final IptvAwareImageApi _images;

  @override
  LiveTvApi get liveTvApi => _liveTv;

  @override
  ImageApi get imageApi => _images;

  @override
  ServerType get serverType => _base.serverType;

  @override
  DeviceInfo get deviceInfo => _base.deviceInfo;

  @override
  String get baseUrl => _base.baseUrl;

  @override
  set baseUrl(String url) => _base.baseUrl = url;

  @override
  String? get accessToken => _base.accessToken;

  @override
  set accessToken(String? token) => _base.accessToken = token;

  @override
  String? get userId => _base.userId;

  @override
  set userId(String? id) => _base.userId = id;

  @override
  String? get profileId => clientProfileId(_base);

  @override
  set profileId(String? id) {
    final base = _base;
    if (base is ProfileAwareClient) {
      (base as ProfileAwareClient).profileId = id;
    }
  }

  @override
  String? get profileToken {
    final base = _base;
    return base is ProfileAwareClient
        ? (base as ProfileAwareClient).profileToken
        : null;
  }

  @override
  set profileToken(String? token) {
    final base = _base;
    if (base is ProfileAwareClient) {
      (base as ProfileAwareClient).profileToken = token;
    }
  }

  @override
  Map<String, String> authHeaders() => serverAuthHeaders(_base);

  @override
  AuthApi get authApi => _base.authApi;

  @override
  ItemsApi get itemsApi => _base.itemsApi;

  @override
  PlaybackApi get playbackApi => _base.playbackApi;

  @override
  TrickplayApi? get trickplayApi => _base.trickplayApi;

  @override
  SessionApi get sessionApi => _base.sessionApi;

  @override
  SystemApi get systemApi => _base.systemApi;

  @override
  UserLibraryApi get userLibraryApi => _base.userLibraryApi;

  @override
  UserViewsApi get userViewsApi => _base.userViewsApi;

  @override
  InstantMixApi get instantMixApi => _base.instantMixApi;

  @override
  DisplayPreferencesApi get displayPreferencesApi =>
      _base.displayPreferencesApi;

  @override
  UsersApi get usersApi => _base.usersApi;

  @override
  AdminSystemApi get adminSystemApi => _base.adminSystemApi;

  @override
  AdminUsersApi get adminUsersApi => _base.adminUsersApi;

  @override
  AdminLibraryApi get adminLibraryApi => _base.adminLibraryApi;

  @override
  AdminEnvironmentApi get adminEnvironmentApi => _base.adminEnvironmentApi;

  @override
  AdminTasksApi get adminTasksApi => _base.adminTasksApi;

  @override
  AdminPluginsApi get adminPluginsApi => _base.adminPluginsApi;

  @override
  AdminDevicesApi get adminDevicesApi => _base.adminDevicesApi;

  @override
  AdminApiKeysApi get adminApiKeysApi => _base.adminApiKeysApi;

  @override
  AdminBackupApi get adminBackupApi => _base.adminBackupApi;

  @override
  AdminLiveTvApi get adminLiveTvApi => _base.adminLiveTvApi;

  @override
  AdminItemsApi get adminItemsApi => _base.adminItemsApi;

  @override
  SyncPlayApi? get syncPlayApi => _base.syncPlayApi;

  @override
  EmbyAdminApi? get embyAdminApi => _base.embyAdminApi;

  @override
  ClientLogApi? get clientLogApi => _base.clientLogApi;

  @override
  GamesApi? get gamesApi => _base.gamesApi;

  @override
  void dispose() {}
}

/// [base], or [base] with the IPTV playlists in its Live TV when the app has
/// any. The Live TV screens read their client through this.
MediaServerClient resolveLiveTvClient(MediaServerClient base) {
  final getIt = GetIt.instance;
  if (!getIt.isRegistered<IptvSourceService>()) return base;
  if (base is CompositeLiveTvMediaServerClient) return base;
  return CompositeLiveTvMediaServerClient(base, getIt<IptvSourceService>());
}
