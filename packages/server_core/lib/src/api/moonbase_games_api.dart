import 'package:dio/dio.dart';

import 'games_api.dart';
import '../models/games_models.dart';
import '../models/server_type.dart';

/// Talks to Moonbase's retro games (EmulatorJS) routes under /Moonfin/Games and
/// /Moonfin/EmulatorJS. Jellyfin, Emby and Moonbase for Plex serve the same routes, so each
/// client builds this with its own Dio, base URL and token.
///
/// ROM, BIOS, save and player URLs carry the access token as a query parameter (ApiKey on
/// Jellyfin, api_key on Emby, X-Plex-Token on Plex), so the WebView's plain requests are
/// signed in.
class MoonbaseGamesApi implements GamesApi {
  final Dio _dio;
  final String Function() _baseUrlProvider;
  final String? Function() _tokenProvider;
  final ServerType _serverType;
  static final Object _defaultArtworkRequestOwner = Object();
  final Map<Object, Set<CancelToken>> _artworkRequestTokens =
      <Object, Set<CancelToken>>{};

  MoonbaseGamesApi(
    this._dio,
    this._baseUrlProvider,
    this._tokenProvider,
    this._serverType,
  );

  /// Whether this client plays RomM streams. The app sets it once at startup.
  /// The library calls then send `canStream=true`, and the server lists RomM's
  /// stream-only platforms, whose games have no core and only play as a
  /// stream. Without it the server leaves them out, so a client that can't
  /// stream never lists a game it can't start.
  static bool playsStreams = false;

  /// [query] plus `canStream` when this client plays streams, or null when
  /// that leaves nothing to send.
  static Map<String, dynamic>? _withStreamQuery([
    Map<String, dynamic> query = const {},
  ]) {
    final all = {...query, if (playsStreams) 'canStream': 'true'};
    return all.isEmpty ? null : all;
  }

  String get _base => _baseUrlProvider().replaceAll(RegExp(r'/+$'), '');

  String get _apiKeyQuery {
    final token = _tokenProvider();
    return token == null
        ? ''
        : '${_serverType.tokenQueryParam}=${Uri.encodeQueryComponent(token)}';
  }

  @override
  Future<List<GameLibrary>> getLibraries() async {
    final response = await _dio.get('/Moonfin/Games/Libraries');
    return _asList(
      response.data,
    ).map((m) => GameLibrary.fromJson(m)).toList(growable: false);
  }

  @override
  Future<List<GameSystem>> getSystems(String libraryId) async {
    final response = await _dio.get(
      '/Moonfin/Games/${Uri.encodeComponent(libraryId)}/Systems',
      queryParameters: _withStreamQuery(),
    );
    return _asList(
      response.data,
    ).map((m) => GameSystem.fromJson(m)).toList(growable: false);
  }

  @override
  Future<GameArtworkCapabilities?> getArtworkCapabilities() async {
    try {
      final response = await _dio.get('/Moonfin/Games/ArtworkCapabilities');
      final data = response.data;
      if (data is! Map) return null;
      return GameArtworkCapabilities.fromJson(data.cast<String, dynamic>());
    } on DioException catch (error) {
      if (error.response?.statusCode == 404) return null;
      rethrow;
    }
  }

  @override
  Future<GameArtworkManifest?> getArtworkManifest(
    String libraryId, {
    required String systemId,
    String? knownGeneration,
    Object? cancellationOwner,
  }) async {
    final owner = cancellationOwner ?? _defaultArtworkRequestOwner;
    final cancelToken = _beginArtworkRequest(owner);
    try {
      final response = await _dio.get(
        '/Moonfin/Games/${Uri.encodeComponent(libraryId)}/ArtworkManifest',
        queryParameters: {
          'system': systemId,
          if (knownGeneration != null && knownGeneration.isNotEmpty)
            'generation': knownGeneration,
        },
        cancelToken: cancelToken,
        options: Options(
          validateStatus: (status) => status == 200 || status == 304,
        ),
      );
      if (response.statusCode == 304 || response.data is! Map) return null;
      return GameArtworkManifest.fromJson(
        (response.data as Map).cast<String, dynamic>(),
      );
    } finally {
      _endArtworkRequest(owner, cancelToken);
    }
  }

  @override
  Future<void> submitArtworkPriority(
    String libraryId,
    GameArtworkPriorityRequest request, {
    Object? cancellationOwner,
  }) async {
    final owner = cancellationOwner ?? _defaultArtworkRequestOwner;
    final cancelToken = _beginArtworkRequest(owner);
    try {
      await _dio.post(
        '/Moonfin/Games/${Uri.encodeComponent(libraryId)}/ArtworkPriority',
        data: request.toJson(),
        cancelToken: cancelToken,
      );
    } finally {
      _endArtworkRequest(owner, cancelToken);
    }
  }

  @override
  void cancelArtworkRequests({Object? cancellationOwner}) {
    final active = cancellationOwner == null
        ? <CancelToken>[
            for (final tokens in _artworkRequestTokens.values) ...tokens,
          ]
        : _artworkRequestTokens[cancellationOwner]?.toList(growable: false) ??
              const <CancelToken>[];
    if (cancellationOwner == null) {
      _artworkRequestTokens.clear();
    } else {
      _artworkRequestTokens.remove(cancellationOwner);
    }
    for (final token in active) {
      if (!token.isCancelled) {
        token.cancel('Retro artwork activity was blocked');
      }
    }
  }

  CancelToken _beginArtworkRequest(Object owner) {
    final cancelToken = CancelToken();
    (_artworkRequestTokens[owner] ??= <CancelToken>{}).add(cancelToken);
    return cancelToken;
  }

  void _endArtworkRequest(Object owner, CancelToken cancelToken) {
    final tokens = _artworkRequestTokens[owner];
    tokens?.remove(cancelToken);
    if (tokens?.isEmpty ?? false) _artworkRequestTokens.remove(owner);
  }

  @override
  String artworkUrl(String path) {
    if (path.isEmpty) return path;
    final uri = Uri.tryParse(path);
    final absolute = uri?.hasScheme == true
        ? path
        : path.startsWith('/')
        ? '$_base$path'
        : '$_base/$path';
    return _withApiKey(absolute);
  }

  @override
  Future<List<GameSummary>> getGames(String libraryId, {String? system}) async {
    final response = await _dio.get(
      '/Moonfin/Games/${Uri.encodeComponent(libraryId)}/Games',
      queryParameters: _withStreamQuery({
        if (system != null && system.isNotEmpty) 'system': system,
      }),
    );
    return _asList(
      response.data,
    ).map((m) => GameSummary.fromJson(m)).toList(growable: false);
  }

  @override
  Future<List<RecentGame>> getRecentGames(
    String libraryId, {
    bool released = false,
    int limit = 16,
  }) async {
    final response = await _dio.get(
      '/Moonfin/Games/${Uri.encodeComponent(libraryId)}/Recent',
      queryParameters: _withStreamQuery({
        'sort': released ? 'released' : 'added',
        'limit': limit,
      }),
    );
    return _asList(
      response.data,
    ).map((m) => RecentGame.fromJson(m)).toList(growable: false);
  }

  @override
  Future<GameDetail?> getGame(String libraryId, String gameId) async {
    final response = await _dio.get(
      '/Moonfin/Games/${Uri.encodeComponent(libraryId)}/Games/${Uri.encodeComponent(gameId)}',
      queryParameters: _withStreamQuery(),
    );
    final data = response.data;
    if (data is Map) {
      return GameDetail.fromJson(data.cast<String, dynamic>());
    }
    return null;
  }

  @override
  Future<GameDetail?> setGameCoreOverride(
    String libraryId,
    String gameId, {
    String? core,
  }) async {
    final response = await _dio.put(
      '/Moonfin/Games/${Uri.encodeComponent(libraryId)}/Games/${Uri.encodeComponent(gameId)}/Core',
      data: {'core': core},
    );
    final data = response.data;
    if (data is Map) {
      return GameDetail.fromJson(data.cast<String, dynamic>());
    }
    return null;
  }

  @override
  Future<GameDetail?> setGameBackendOverride(
    String libraryId,
    String gameId, {
    String? backend,
  }) async {
    final response = await _dio.put(
      '/Moonfin/Games/${Uri.encodeComponent(libraryId)}/Games/${Uri.encodeComponent(gameId)}/Backend',
      data: {'backend': backend},
    );
    final data = response.data;
    if (data is Map) {
      return GameDetail.fromJson(data.cast<String, dynamic>());
    }
    return null;
  }

  @override
  String thumbUrl({
    required String libraryId,
    required String gameId,
    String kind = 'boxart',
  }) {
    final lib = Uri.encodeComponent(libraryId);
    final id = Uri.encodeComponent(gameId);
    // The image loader requests this without Dio, so the token rides in the query the
    // same way it does for ROMs.
    // artVersion=2 is a client-side cache-buster for CachedNetworkImage; the server ignores
    // it. It was added after the Phase 2 TryGetCached thumbnail-resolution change so
    // previously-cached (pre-change) art gets invalidated. Do not remove as dead/unused.
    return _withApiKey(
      '$_base/Moonfin/Games/$lib/Thumb/$id?type=${Uri.encodeQueryComponent(kind)}&artVersion=2',
    );
  }

  String _romUrl(String libraryId, String gameId, {String? fileName}) {
    final lib = Uri.encodeComponent(libraryId);
    final id = Uri.encodeComponent(gameId);
    final suffix = fileName == null || fileName.isEmpty
        ? ''
        : '/${Uri.encodeComponent(fileName)}';
    return _withApiKey('$_base/Moonfin/Games/$lib/Rom/$id$suffix');
  }

  String _biosUrl(String libraryId, String biosId) {
    final lib = Uri.encodeComponent(libraryId);
    final id = Uri.encodeComponent(biosId);
    return _withApiKey('$_base/Moonfin/Games/$lib/Bios/$id');
  }

  @override
  Future<void> downloadRom(
    String libraryId,
    String gameId,
    String destPath, {
    void Function(int received, int total)? onProgress,
  }) async {
    final lib = Uri.encodeComponent(libraryId);
    final id = Uri.encodeComponent(gameId);
    await _dio.download(
      '/Moonfin/Games/$lib/Rom/$id',
      destPath,
      onReceiveProgress: onProgress,
    );
  }

  @override
  Future<void> downloadBios(
    String libraryId,
    String biosId,
    String destPath,
  ) async {
    final lib = Uri.encodeComponent(libraryId);
    final id = Uri.encodeComponent(biosId);
    await _dio.download('/Moonfin/Games/$lib/Bios/$id', destPath);
  }

  @override
  String playerUrl({
    required String libraryId,
    required String gameId,
    required String core,
    String? romFileName,
    String? biosId,
    String? gameName,
    bool includeSaveUrl = false,
    String? saveId,
    bool includeSramUrl = false,
  }) {
    final params = <String, String>{
      'core': core,
      // Arcade cores identify a set by its ZIP filename, and the PlayStation
      // core only opens a .pbp whose name ends in .pbp. Other systems retain
      // the legacy token-only route so their request behavior does not change.
      'rom': _romUrl(
        libraryId,
        gameId,
        fileName: core == 'mame' || core == 'arcade' || core == 'psx'
            ? romFileName
            : null,
      ),
    };
    if (biosId != null && biosId.isNotEmpty) {
      params['bios'] = _biosUrl(libraryId, biosId);
    }
    if (gameName != null && gameName.isNotEmpty) {
      params['name'] = gameName;
    }
    if (includeSaveUrl) {
      params['save'] = _withApiKey(
        '$_base/Moonfin/Games/Saves/${Uri.encodeComponent(saveId ?? gameId)}?kind=state',
      );
    }
    if (includeSramUrl && !includeSaveUrl) {
      params['sram'] = _withApiKey(
        '$_base/Moonfin/Games/Saves/${Uri.encodeComponent(gameId)}?kind=sram',
      );
    }
    final query = params.entries
        .map((e) => '${e.key}=${Uri.encodeQueryComponent(e.value)}')
        .join('&');
    return '$_base/Moonfin/EmulatorJS/player.html?$query';
  }

  @override
  Future<List<int>?> getSave(String gameId, {String kind = 'state'}) async {
    try {
      final response = await _dio.get<List<int>>(
        '/Moonfin/Games/Saves/${Uri.encodeComponent(gameId)}',
        queryParameters: {'kind': kind},
        options: Options(responseType: ResponseType.bytes),
      );
      return response.data;
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return null;
      rethrow;
    }
  }

  @override
  Future<void> putSave(
    String gameId,
    List<int> data, {
    String kind = 'state',
  }) async {
    await _dio.put(
      '/Moonfin/Games/Saves/${Uri.encodeComponent(gameId)}',
      queryParameters: {'kind': kind},
      data: Stream.fromIterable([data]),
      options: Options(
        contentType: 'application/octet-stream',
        headers: {Headers.contentLengthHeader: data.length},
      ),
    );
  }

  @override
  Future<RommAccount> getRommAccount() =>
      _rommAccount(() => _dio.get('/Moonfin/Games/Romm/Account'));

  @override
  Future<RommAccount> startRommLink() =>
      _rommAccount(() => _dio.post('/Moonfin/Games/Romm/Account'));

  @override
  Future<RommAccount> unlinkRomm() =>
      _rommAccount(() => _dio.delete('/Moonfin/Games/Romm/Account'));

  /// A plugin older than RomM accounts answers 404.
  Future<RommAccount> _rommAccount(Future<Response> Function() send) async {
    try {
      final data = (await send()).data;
      return data is Map
          ? RommAccount.fromJson(data.cast<String, dynamic>())
          : RommAccount.unavailable;
    } on DioException catch (error) {
      if (error.response?.statusCode == 404) return RommAccount.unavailable;
      rethrow;
    }
  }

  @override
  Future<GameStreamSession> startStream(String libraryId, String gameId) =>
      _streamCall(
        () => _dio.post(_streamPath(libraryId, gameId)),
        (json) {
          final session = GameStreamSession.fromJson(json);
          // Without an id the session can't be polled or ended: refuse it
          // rather than hold a container nothing can release.
          if (session.sessionId.isEmpty) {
            throw const GameStreamException('unavailable');
          }
          return session;
        },
      );

  @override
  Future<GameStreamState> streamState(
    String libraryId,
    String gameId,
    String sessionId,
  ) => _streamCall(
    () => _dio.get(_streamPath(libraryId, gameId, sessionId)),
    GameStreamState.fromJson,
  );

  @override
  Future<GameStreamState> heartbeatStream(
    String libraryId,
    String gameId,
    String sessionId,
  ) => _streamCall(
    () => _dio.post('${_streamPath(libraryId, gameId, sessionId)}/Heartbeat'),
    GameStreamState.fromJson,
  );

  @override
  Future<void> endStream(String libraryId, String gameId, String sessionId) =>
      _streamCall(
        () => _dio.delete(_streamPath(libraryId, gameId, sessionId)),
        (_) {},
      );

  String _streamPath(String libraryId, String gameId, [String? sessionId]) =>
      '/Moonfin/Games/${Uri.encodeComponent(libraryId)}/Games/${Uri.encodeComponent(gameId)}/Stream'
      '${sessionId == null ? '' : '/${Uri.encodeComponent(sessionId)}'}';

  /// Turns the plugin's `{error, romName}` answers into [GameStreamException].
  /// A plugin without streaming answers 404 with no body.
  Future<T> _streamCall<T>(
    Future<Response> Function() send,
    T Function(Map<String, dynamic>) parse,
  ) async {
    try {
      final data = (await send()).data;
      return parse(data is Map ? data.cast<String, dynamic>() : const {});
    } on DioException catch (error) {
      final body = error.response?.data;
      if (body is Map && body['error'] is String) {
        throw GameStreamException(
          body['error'] as String,
          romName: body['romName'] as String?,
        );
      }
      // A request the caller cancelled isn't a failure to report.
      if (error.type == DioExceptionType.cancel) rethrow;
      final status = error.response?.statusCode;
      // No answer, or one the server or a proxy couldn't give right now:
      // worth asking again. Anything else is a refusal that stands.
      if (status == null || status == 429 || status >= 500) {
        throw const GameStreamException('unreachable');
      }
      throw const GameStreamException('unavailable');
    }
  }

  String _withApiKey(String url) {
    final q = _apiKeyQuery;
    if (q.isEmpty) return url;
    return url.contains('?') ? '$url&$q' : '$url?$q';
  }

  List<Map<String, dynamic>> _asList(dynamic data) {
    if (data is List) {
      return data
          .whereType<Map>()
          .map((m) => m.cast<String, dynamic>())
          .toList(growable: false);
    }
    return const [];
  }
}
