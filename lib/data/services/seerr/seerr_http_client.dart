import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';

import '../log_service.dart';
import 'seerr_error.dart';
import 'seerr_models.dart';

class SeerrHttpClient {
  final MoonfinProxyConfig proxyConfig;

  late final Dio _dio;

  SeerrHttpClient({required this.proxyConfig}) {
    _dio = Dio(BaseOptions(
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      sendTimeout: const Duration(seconds: 30),
      followRedirects: true,
      validateStatus: (_) => true,
    ));

    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        _log?.network('-> ${options.method} ${options.uri}');
        handler.next(options);
      },
      onResponse: (response, handler) {
        _log?.network(
          '<- ${response.statusCode} ${response.requestOptions.method} '
          '${response.requestOptions.uri}',
        );
        handler.next(response);
      },
      onError: (error, handler) {
        _log?.network(
          'x ${error.requestOptions.method} ${error.requestOptions.uri} '
          '(${error.response?.statusCode ?? error.type.name})',
          level: LogLevel.error,
          error: error.message ?? error.toString(),
        );
        handler.next(error);
      },
    ));
    _dio.interceptors.add(_ProxyUnwrapInterceptor());
  }

  static LogService? get _log =>
      GetIt.instance.isRegistered<LogService>()
          ? GetIt.instance<LogService>()
          : null;

  static String _trimSlash(String path) =>
      path.startsWith('/') ? path.substring(1) : path;

  String _apiUrl(String path) {
    return '${proxyConfig.jellyfinBaseUrl}/Moonfin/Seerr/Api/${_trimSlash(path)}';
  }

  String _moonfinUrl(String path) {
    return '${proxyConfig.jellyfinBaseUrl}/Moonfin/Seerr/${_trimSlash(path)}';
  }

  Options _authOptions([Options? existing]) {
    final headers = <String, dynamic>{
      ...(proxyConfig.authHeaders ??
          {'Authorization': 'MediaBrowser Token="${proxyConfig.jellyfinToken}"'}),
    };
    if (existing != null) {
      return existing.copyWith(headers: {...?existing.headers, ...headers});
    }
    return Options(headers: headers);
  }

  Options _authJsonOptions([Options? existing]) {
    return _authOptions(existing).copyWith(
      contentType: Headers.jsonContentType,
    );
  }

  /// Turns the request mutation error codes Seerr uses, such as a 403 for a
  /// permission or quota refusal, into a typed exception the UI can localize.
  void _throwIfRequestError(Response response) {
    final requestError = SeerrRequestException.fromResponse(
      response.statusCode,
      response.data,
    );
    if (requestError != null) throw requestError;
  }

  void _requireSuccess(Response response, String context) {
    if (response.statusCode == null || response.statusCode! < 200 || response.statusCode! > 299) {
      throw DioException(
        requestOptions: response.requestOptions,
        response: response,
        message: '$context: HTTP ${response.statusCode}${_errorDetail(response)}',
      );
    }
  }

  /// Seerr and the Moonbase proxy send the reason in a JSON body. Include it
  /// so the screen shows more than a status code, and take nothing else. The
  /// message ends up in the diagnostic report, and a raw body from a proxy in
  /// front of the server is an error page that can carry paths or tokens the
  /// report's redaction wasn't written for.
  String _errorDetail(Response response) {
    final data = response.data;
    if (data is! Map) return '';
    final detail = (data['message'] ?? data['error'] ?? data['code'])
        ?.toString()
        .trim();
    if (detail == null || detail.isEmpty) return '';
    if (detail.length > 200) return ' - ${detail.substring(0, 200)}...';
    return ' - $detail';
  }

  /// Treats an empty or non-JSON success body as an empty page, so the list
  /// shows its empty state instead of an error.
  Map<String, dynamic> _pageBody(Response response, String context) {
    final data = response.data;
    if (data is Map<String, dynamic>) return data;
    if (data is Map) return Map<String, dynamic>.from(data);
    if (data == null) return const {};
    if (data is String) {
      final trimmed = data.trim();
      if (trimmed.isEmpty) return const {};
      try {
        final decoded = jsonDecode(trimmed);
        if (decoded is Map) return Map<String, dynamic>.from(decoded);
      } on FormatException catch (_) {}
    }
    throw DioException(
      requestOptions: response.requestOptions,
      response: response,
      message: '$context: unexpected response body',
    );
  }

  Future<Map<String, dynamic>> getCurrentUser() async {
    final response = await _dio.get(
      _apiUrl('auth/me'),
      options: _authOptions(),
    );
    _requireSuccess(response, 'getCurrentUser');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getRequests({
    String? filter,
    String? sort,
    int? requestedBy,
    int limit = 50,
    int offset = 0,
  }) async {
    final response = await _dio.get(
      _apiUrl('request'),
      queryParameters: {
        'skip': offset,
        'take': limit,
        'filter': ?filter,
        'sort': ?sort,
        'requestedBy': ?requestedBy,
      },
      options: _authOptions(),
    );
    _requireSuccess(response, 'getRequests');
    return _pageBody(response, 'getRequests');
  }

  Future<Map<String, dynamic>> getRequestCount() async {
    final response = await _dio.get(
      _apiUrl('request/count'),
      options: _authOptions(),
    );
    _requireSuccess(response, 'getRequestCount');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getUserQuota(int userId) async {
    final response = await _dio.get(
      _apiUrl('user/$userId/quota'),
      options: _authOptions(),
    );
    _requireSuccess(response, 'getUserQuota');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getCollectionDetails(int collectionId) async {
    final response = await _dio.get(
      _apiUrl('collection/$collectionId'),
      options: _authOptions(),
    );
    _requireSuccess(response, 'getCollectionDetails');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> createIssue({
    required int issueType,
    required String message,
    required int mediaId,
    int problemSeason = 0,
    int problemEpisode = 0,
  }) async {
    final response = await _dio.post(
      _apiUrl('issue'),
      data: {
        'issueType': issueType,
        'message': message,
        'mediaId': mediaId,
        'problemSeason': problemSeason,
        'problemEpisode': problemEpisode,
      },
      options: _authJsonOptions(),
    );
    _requireSuccess(response, 'createIssue');
    return response.data as Map<String, dynamic>;
  }

  /// No creator parameter. Seerr validates against a spec that declares only
  /// take, skip, sort, filter and requestedBy here, so anything else comes
  /// back a 400, and it already scopes a user who can't view all issues to
  /// their own.
  Future<Map<String, dynamic>> getIssues({
    String? filter,
    String? sort,
    int limit = 20,
    int offset = 0,
  }) async {
    final response = await _dio.get(
      _apiUrl('issue'),
      queryParameters: {
        'skip': offset,
        'take': limit,
        'filter': ?filter,
        'sort': ?sort,
      },
      options: _authOptions(),
    );
    _requireSuccess(response, 'getIssues');
    return _pageBody(response, 'getIssues');
  }

  Future<Map<String, dynamic>> getIssueCount() async {
    final response = await _dio.get(
      _apiUrl('issue/count'),
      options: _authOptions(),
    );
    _requireSuccess(response, 'getIssueCount');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getIssue(int issueId) async {
    final response = await _dio.get(
      _apiUrl('issue/$issueId'),
      options: _authOptions(),
    );
    _requireSuccess(response, 'getIssue');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> commentOnIssue(int issueId, String message) async {
    final response = await _dio.post(
      _apiUrl('issue/$issueId/comment'),
      data: {'message': message},
      options: _authJsonOptions(),
    );
    _requireSuccess(response, 'commentOnIssue');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> setIssueStatus(int issueId, String status) async {
    final response = await _dio.post(
      _apiUrl('issue/$issueId/$status'),
      options: _authJsonOptions(),
    );
    _requireSuccess(response, 'setIssueStatus');
    return response.data as Map<String, dynamic>;
  }

  Future<void> deleteIssue(int issueId) async {
    final response = await _dio.delete(
      _apiUrl('issue/$issueId'),
      options: _authOptions(),
    );
    _requireSuccess(response, 'deleteIssue');
  }

  Future<Map<String, dynamic>> getRequest(int requestId) async {
    final response = await _dio.get(
      _apiUrl('request/$requestId'),
      options: _authOptions(),
    );
    _requireSuccess(response, 'getRequest');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> createRequest({
    required int mediaId,
    required String mediaType,
    List<int>? seasons,
    bool allSeasons = false,
    bool is4k = false,
    int? profileId,
    String? rootFolder,
    int? serverId,
    int? tvdbId,
  }) async {
    final body = <String, dynamic>{
      'mediaId': mediaId,
      'mediaType': mediaType,
      'is4k': is4k,
      'profileId': ?profileId,
      'rootFolder': ?rootFolder,
      'serverId': ?serverId,
    };

    if (mediaType == 'tv') {
      if (allSeasons || seasons == null) {
        body['seasons'] = 'all';
      } else {
        body['seasons'] = seasons;
      }
      // Only set when TMDB has no TVDB id for the series and the viewer picked
      // Sonarr's match, the way Seerr's own request modal does.
      if (tvdbId != null) body['tvdbId'] = tvdbId;
    }

    final response = await _dio.post(
      _apiUrl('request'),
      data: body,
      options: _authJsonOptions(),
    );
    _throwIfRequestError(response);
    _requireSuccess(response, 'createRequest');
    return response.data as Map<String, dynamic>;
  }

  Future<void> deleteRequest(int requestId) async {
    final response = await _dio.delete(
      _apiUrl('request/$requestId'),
      options: _authOptions(),
    );
    _throwIfRequestError(response);
    _requireSuccess(response, 'deleteRequest');
  }

  /// Only Silo can delete a failed request.
  Future<void> removeFailedRequest(int requestId) async {
    throw UnsupportedError('removeFailedRequest');
  }

  Future<void> approveRequest(int requestId) async {
    await _postRequestAction(
      requestId,
      action: 'approve',
      opName: 'approveRequest',
    );
  }

  Future<void> declineRequest(int requestId) async {
    await _postRequestAction(
      requestId,
      action: 'decline',
      opName: 'declineRequest',
    );
  }

  Future<void> retryRequest(int requestId) async {
    await _postRequestAction(
      requestId,
      action: 'retry',
      opName: 'retryRequest',
    );
  }

  Future<void> _postRequestAction(
    int requestId, {
    required String action,
    required String opName,
  }) async {
    final endpoint = 'request/$requestId/$action';
    final response = await _dio.post(
      _apiUrl(endpoint),
      options: _authJsonOptions(),
    );
    _throwIfRequestError(response);
    _requireSuccess(response, opName);
  }

  Future<Map<String, dynamic>> getRecentlyAdded({int take = 20, int skip = 0}) async {
    final response = await _dio.get(
      _apiUrl('media'),
      queryParameters: {
        'filter': 'allavailable',
        'sort': 'mediaAdded',
        'take': take,
        'skip': skip,
      },
      options: _authOptions(),
    );
    _requireSuccess(response, 'getRecentlyAdded');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getTrending({int limit = 20, int offset = 0}) async {
    final page = (offset ~/ limit) + 1;
    final response = await _dio.get(
      _apiUrl('discover/trending'),
      queryParameters: {'page': page},
      options: _authOptions(),
    );
    _requireSuccess(response, 'getTrending');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getTrendingMovies({int limit = 20, int offset = 0}) async {
    final page = (offset ~/ limit) + 1;
    final response = await _dio.get(
      _apiUrl('discover/movies'),
      queryParameters: {'page': page},
      options: _authOptions(),
    );
    _requireSuccess(response, 'getTrendingMovies');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getTrendingTv({int limit = 20, int offset = 0}) async {
    final page = (offset ~/ limit) + 1;
    final response = await _dio.get(
      _apiUrl('discover/tv'),
      queryParameters: {'page': page},
      options: _authOptions(),
    );
    _requireSuccess(response, 'getTrendingTv');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getTopMovies({int limit = 20, int offset = 0}) async {
    final response = await _dio.get(
      _apiUrl('discover/movies/top'),
      queryParameters: {'limit': limit, 'offset': offset},
      options: _authOptions(),
    );
    _requireSuccess(response, 'getTopMovies');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getTopTv({int limit = 20, int offset = 0}) async {
    final response = await _dio.get(
      _apiUrl('discover/tv/top'),
      queryParameters: {'limit': limit, 'offset': offset},
      options: _authOptions(),
    );
    _requireSuccess(response, 'getTopTv');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getUpcomingMovies({int page = 1}) async {
    final response = await _dio.get(
      _apiUrl('discover/movies/upcoming'),
      queryParameters: {'page': page},
      options: _authOptions(),
    );
    _requireSuccess(response, 'getUpcomingMovies');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getUpcomingTv({int page = 1}) async {
    final response = await _dio.get(
      _apiUrl('discover/tv/upcoming'),
      queryParameters: {'page': page},
      options: _authOptions(),
    );
    _requireSuccess(response, 'getUpcomingTv');
    return response.data as Map<String, dynamic>;
  }

  Future<void> addToWatchlist({required int tmdbId, required String mediaType}) async {
    final response = await _dio.post(
      _apiUrl('watchlist'),
      data: {'tmdbId': tmdbId, 'mediaType': mediaType},
      options: _authJsonOptions(),
    );
    _requireSuccess(response, 'addToWatchlist');
  }

  Future<void> removeFromWatchlist({required int tmdbId, required String mediaType}) async {
    final response = await _dio.delete(
      _apiUrl('watchlist/$tmdbId'),
      queryParameters: {'mediaType': mediaType},
      options: _authOptions(),
    );
    _requireSuccess(response, 'removeFromWatchlist');
  }

  Future<Map<String, dynamic>> getWatchlist({int page = 1}) async {
    final response = await _dio.get(
      _apiUrl('discover/watchlist'),
      queryParameters: {'page': page},
      options: _authOptions(),
    );
    _requireSuccess(response, 'getWatchlist');
    final body = Map<String, dynamic>.from(response.data as Map<String, dynamic>);
    final results = (body['results'] as List? ?? []).map((raw) {
      final item = Map<String, dynamic>.from(raw as Map<String, dynamic>);
      if (item['tmdbId'] != null) item['id'] = item['tmdbId'];
      if (item.containsKey('media') && !item.containsKey('mediaInfo')) {
        item['mediaInfo'] = item['media'];
      }
      return item;
    }).toList();
    return {...body, 'results': results};
  }

  // Seerr hands the language parameter on both discover endpoints to TMDB as
  // the original language filter, so naming one hides every production made in
  // any other language. Leaving it off falls back to whatever language the
  // account is set to.
  Future<Map<String, dynamic>> discoverMovies({
    int page = 1,
    String sortBy = 'popularity.desc',
    String? genre,
    int? studio,
    int? keywords,
    String? language,
    double? voteAverageGte,
    int? voteCountGte,
    int? withRuntimeGte,
    int? withRuntimeLte,
    String? primaryReleaseDateGte,
    String? primaryReleaseDateLte,
  }) async {
    final response = await _dio.get(
      _apiUrl('discover/movies'),
      queryParameters: {
        'page': page,
        'sortBy': sortBy,
        'genre': ?genre,
        'studio': ?studio,
        'keywords': ?keywords,
        'language': ?language,
        'voteAverageGte': ?voteAverageGte?.toString(),
        'voteCountGte': ?voteCountGte?.toString(),
        'withRuntimeGte': ?withRuntimeGte?.toString(),
        'withRuntimeLte': ?withRuntimeLte?.toString(),
        'primaryReleaseDateGte': ?primaryReleaseDateGte,
        'primaryReleaseDateLte': ?primaryReleaseDateLte,
      },
      options: _authOptions(),
    );
    _requireSuccess(response, 'discoverMovies');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> discoverTv({
    int page = 1,
    String sortBy = 'popularity.desc',
    String? genre,
    int? network,
    int? keywords,
    String? language,
    String? status,
    double? voteAverageGte,
    int? voteCountGte,
    int? withRuntimeGte,
    int? withRuntimeLte,
    String? firstAirDateGte,
    String? firstAirDateLte,
  }) async {
    final response = await _dio.get(
      _apiUrl('discover/tv'),
      queryParameters: {
        'page': page,
        'sortBy': sortBy,
        'genre': ?genre,
        'network': ?network,
        'keywords': ?keywords,
        'language': ?language,
        'status': ?status,
        'voteAverageGte': ?voteAverageGte?.toString(),
        'voteCountGte': ?voteCountGte?.toString(),
        'withRuntimeGte': ?withRuntimeGte?.toString(),
        'withRuntimeLte': ?withRuntimeLte?.toString(),
        'firstAirDateGte': ?firstAirDateGte,
        'firstAirDateLte': ?firstAirDateLte,
      },
      options: _authOptions(),
    );
    _requireSuccess(response, 'discoverTv');
    return response.data as Map<String, dynamic>;
  }

  /// The languages TMDB knows, served by seerr so the filter list matches
  /// what the discover queries accept.
  Future<List<dynamic>> getLanguages() async {
    final response = await _dio.get(
      _apiUrl('languages'),
      options: _authOptions(),
    );
    _requireSuccess(response, 'getLanguages');
    return response.data as List<dynamic>;
  }

  /// The shortest query the search screen sends. Detail lookups by title
  /// search with any length.
  int get minSearchQueryLength => 1;

  Future<Map<String, dynamic>> search(
    String query, {
    String? mediaType,
    int limit = 20,
    int offset = 0,
  }) async {
    final page = (offset ~/ limit) + 1;
    var url = '${_apiUrl('search')}?query=${_encodeQueryValue(query)}&page=$page';
    if (mediaType != null) {
      url += '&type=${Uri.encodeComponent(mediaType)}';
    }

    final response = await _dio.get(
      url,
      options: _authOptions(),
    );
    _requireSuccess(response, 'search');
    return response.data as Map<String, dynamic>;
  }

  /// Percent-encodes with %20 for spaces and %27 for apostrophes. Dio's
  /// queryParameters use x-www-form-urlencoded (+ for spaces), which makes
  /// Seerr/TMDB search for a literal '+' and return 0 results.
  static String _encodeQueryValue(String value) => Uri.encodeComponent(value)
      .replaceAll("'", '%27')
      .replaceAll('!', '%21')
      .replaceAll('*', '%2A')
      .replaceAll('(', '%28')
      .replaceAll(')', '%29');

  /// The sliders on Seerr's discover page, in the order the admin set.
  Future<List<dynamic>> getDiscoverSliders() async {
    final response = await _dio.get(
      _apiUrl('settings/discover'),
      options: _authOptions(),
    );
    _requireSuccess(response, 'getDiscoverSliders');
    final data = response.data;
    return data is List ? data : const [];
  }

  /// One page of a discover slider's results. The query is built by hand for
  /// the same reason as [search], since a search slider carries free text.
  Future<Map<String, dynamic>> getSliderPage(
    String path,
    Map<String, String> params, {
    int page = 1,
  }) async {
    final query = [
      for (final entry in params.entries)
        '${entry.key}=${_encodeQueryValue(entry.value)}',
      'page=$page',
    ].join('&');
    final response = await _dio.get(
      '${_apiUrl(path)}?$query',
      options: _authOptions(),
    );
    _requireSuccess(response, 'getSliderPage');
    return _pageBody(response, 'getSliderPage');
  }

  Future<Map<String, dynamic>> getMovieDetails(int tmdbId) async {
    final response = await _dio.get(
      _apiUrl('movie/$tmdbId'),
      options: _authOptions(),
    );
    _requireSuccess(response, 'getMovieDetails');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getTvDetails(int tmdbId) async {
    final response = await _dio.get(
      _apiUrl('tv/$tmdbId'),
      options: _authOptions(),
    );
    _requireSuccess(response, 'getTvDetails');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getTvDetailsByTvdb(int tvdbId) async {
    final response = await _dio.get(
      _apiUrl('tv/tvdb/$tvdbId'),
      options: _authOptions(),
    );
    _requireSuccess(response, 'getTvDetailsByTvdb');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getSimilarMovies(int tmdbId, {int page = 1}) async {
    final response = await _dio.get(
      _apiUrl('movie/$tmdbId/similar'),
      queryParameters: {'page': page},
      options: _authOptions(),
    );
    _requireSuccess(response, 'getSimilarMovies');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getSimilarTv(int tmdbId, {int page = 1}) async {
    final response = await _dio.get(
      _apiUrl('tv/$tmdbId/similar'),
      queryParameters: {'page': page},
      options: _authOptions(),
    );
    _requireSuccess(response, 'getSimilarTv');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getMovieRecommendations(int tmdbId, {int page = 1}) async {
    final response = await _dio.get(
      _apiUrl('movie/$tmdbId/recommendations'),
      queryParameters: {'page': page},
      options: _authOptions(),
    );
    _requireSuccess(response, 'getMovieRecommendations');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getTvRecommendations(int tmdbId, {int page = 1}) async {
    final response = await _dio.get(
      _apiUrl('tv/$tmdbId/recommendations'),
      queryParameters: {'page': page},
      options: _authOptions(),
    );
    _requireSuccess(response, 'getTvRecommendations');
    return response.data as Map<String, dynamic>;
  }

  Future<List<dynamic>> getGenreSliderMovies() async {
    final response = await _dio.get(
      _apiUrl('discover/genreslider/movie'),
      options: _authOptions(),
    );
    _requireSuccess(response, 'getGenreSliderMovies');
    return response.data as List<dynamic>;
  }

  Future<List<dynamic>> getGenreSliderTv() async {
    final response = await _dio.get(
      _apiUrl('discover/genreslider/tv'),
      options: _authOptions(),
    );
    _requireSuccess(response, 'getGenreSliderTv');
    return response.data as List<dynamic>;
  }

  Future<Map<String, dynamic>> getPersonDetails(int personId) async {
    final response = await _dio.get(
      _apiUrl('person/$personId'),
      options: _authOptions(),
    );
    _requireSuccess(response, 'getPersonDetails');
    return response.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getPersonCombinedCredits(int personId) async {
    final response = await _dio.get(
      _apiUrl('person/$personId/combined_credits'),
      options: _authOptions(),
    );
    _requireSuccess(response, 'getPersonCombinedCredits');
    return response.data as Map<String, dynamic>;
  }

  Future<SeerrStatus> getStatus() async {
    final response = await _dio.get(
      _apiUrl('status'),
      options: _authOptions(),
    );
    _requireSuccess(response, 'getStatus');
    return SeerrStatus.fromJson(response.data as Map<String, dynamic>);
  }

  Future<Map<String, dynamic>> getPublicSettings() async {
    final response = await _dio.get(
      _apiUrl('settings/public'),
      options: _authOptions(),
    );
    _requireSuccess(response, 'getPublicSettings');
    return response.data as Map<String, dynamic>;
  }

  Future<bool> testConnection() async {
    try {
      final response = await _dio.get(
        _apiUrl('status'),
        options: _authOptions(),
      );
      return response.statusCode != null &&
          response.statusCode! >= 200 &&
          response.statusCode! < 300;
    } catch (_) {
      return false;
    }
  }

  Future<List<dynamic>> getRadarrServers() async {
    final response = await _dio.get(
      _apiUrl('service/radarr'),
      options: _authOptions(),
    );
    _requireSuccess(response, 'getRadarrServers');
    return response.data as List<dynamic>;
  }

  Future<Map<String, dynamic>> getRadarrServerDetails(int serverId) async {
    final response = await _dio.get(
      _apiUrl('service/radarr/$serverId'),
      options: _authOptions(),
    );
    _requireSuccess(response, 'getRadarrServerDetails');
    return response.data as Map<String, dynamic>;
  }

  Future<List<dynamic>> getSonarrServers() async {
    final response = await _dio.get(
      _apiUrl('service/sonarr'),
      options: _authOptions(),
    );
    _requireSuccess(response, 'getSonarrServers');
    return response.data as List<dynamic>;
  }

  Future<Map<String, dynamic>> getSonarrServerDetails(int serverId) async {
    final response = await _dio.get(
      _apiUrl('service/sonarr/$serverId'),
      options: _authOptions(),
    );
    _requireSuccess(response, 'getSonarrServerDetails');
    return response.data as Map<String, dynamic>;
  }

  /// The series Sonarr matches for a TMDB id, as Seerr's request modal lists
  /// them when TMDB has no TVDB id for the series.
  Future<List<dynamic>> lookupSonarrSeries(int tmdbId) async {
    final response = await _dio.get(
      _apiUrl('service/sonarr/lookup/$tmdbId'),
      options: _authOptions(),
    );
    _requireSuccess(response, 'lookupSonarrSeries');
    final data = response.data;
    return data is List ? data : const [];
  }

  Future<List<dynamic>> getRadarrSettings() async {
    final response = await _dio.get(
      _apiUrl('settings/radarr'),
      options: _authOptions(),
    );
    _requireSuccess(response, 'getRadarrSettings');
    return response.data as List<dynamic>;
  }

  Future<List<dynamic>> getSonarrSettings() async {
    final response = await _dio.get(
      _apiUrl('settings/sonarr'),
      options: _authOptions(),
    );
    _requireSuccess(response, 'getSonarrSettings');
    return response.data as List<dynamic>;
  }

  Future<List<dynamic>> getRadarrCalendar({String? start, String? end}) async {
    final response = await _dio.get(
      _moonfinUrl('Radarr/Calendar'),
      queryParameters: {
        'start': ?start,
        'end': ?end,
      },
      options: _authOptions(),
    );
    _requireSuccess(response, 'getRadarrCalendar');
    return response.data as List<dynamic>;
  }

  Future<List<dynamic>> getSonarrCalendar({String? start, String? end}) async {
    final response = await _dio.get(
      _moonfinUrl('Sonarr/Calendar'),
      queryParameters: {
        'start': ?start,
        'end': ?end,
      },
      options: _authOptions(),
    );
    _requireSuccess(response, 'getSonarrCalendar');
    return response.data as List<dynamic>;
  }

  /// What Radarr (for [tmdbId]) or Sonarr (for [tvdbId]) holds for a title,
  /// read by Moonbase. Null for any answer but a 200: no admin Seerr session,
  /// no arr set up, or an arr that didn't answer all mean Moonbase can't see
  /// it, which is not the same as an empty queue.
  Future<Map<String, dynamic>?> getArrQueue({int? tmdbId, int? tvdbId}) async {
    final response = await _dio.get(
      _moonfinUrl(tmdbId != null ? 'Radarr/Queue' : 'Sonarr/Queue'),
      queryParameters: tmdbId != null ? {'tmdbId': tmdbId} : {'tvdbId': tvdbId},
      options: _authOptions(),
    );
    final data = response.data;
    if (response.statusCode != 200 || data is! Map<String, dynamic>) {
      return null;
    }
    return data;
  }

  /// Removes a download from the client and blocklists its release, so the
  /// arr searches for another. Admins only. A 404 that says the download is
  /// no longer in the queue is the outcome asked for. Moonbase also answers
  /// 404 when it can't find the arr at all, and that one is a failure.
  Future<void> removeArrQueueItem({
    required bool radarr,
    required int queueId,
  }) async {
    final response = await _dio.delete(
      _moonfinUrl('${radarr ? 'Radarr' : 'Sonarr'}/Queue/$queueId'),
      options: _authOptions(),
    );
    if (response.statusCode == 404 && _isGoneFromQueue(response.data)) return;
    _requireSuccess(response, 'removeArrQueueItem');
  }

  /// Moonbase's answer for a queue id the arr no longer lists.
  static bool _isGoneFromQueue(Object? data) {
    if (data is! Map) return false;
    final error = data['error'];
    return error is String && error.toLowerCase().contains('no longer in the');
  }

  Future<MoonfinStatusResponse> getMoonfinStatus() async {
    final response = await _dio.get(
      _moonfinUrl('Status'),
      options: _authOptions(),
    );
    _requireSuccess(response, 'getMoonfinStatus');
    return MoonfinStatusResponse.fromJson(response.data as Map<String, dynamic>);
  }

  Future<MoonfinLoginResponse> moonfinLogin({
    required String username,
    required String password,
    String authType = 'jellyfin',
    String? authToken,
  }) async {
    final response = await _dio.post(
      _moonfinUrl('Login'),
      data: {
        ...MoonfinLoginRequest(
          username: username,
          password: password,
          authType: authType,
        ).toJson(),
        'authToken': ?authToken,
      },
      options: _authJsonOptions(),
    );
    _requireSuccess(response, 'moonfinLogin');
    final result = MoonfinLoginResponse.fromJson(response.data as Map<String, dynamic>);
    if (!result.success) {
      throw Exception(result.error ?? 'Moonfin login failed');
    }
    return result;
  }

  /// Attempts the password-less Quick Connect sign in. Never throws on a non
  /// success status so the caller can inspect the plugin's errorCode and tell
  /// an unsupported server apart from a transient failure.
  Future<MoonfinSsoResult> moonfinQuickConnectLogin({String? username}) =>
      _ssoLogin({
        if (username != null && username.isNotEmpty) 'username': username,
        'authType': 'quickconnect',
      });

  /// Signs in to Seerr with the Plex account's plex.tv token, through Moonbase
  /// for Plex. Never throws on a non success status, like Quick Connect.
  Future<MoonfinSsoResult> moonfinPlexLogin({required String authToken}) =>
      _ssoLogin({'authType': 'plex', 'authToken': authToken});

  Future<MoonfinSsoResult> _ssoLogin(Map<String, dynamic> body) async {
    final response = await _dio.post(
      _moonfinUrl('Login'),
      data: body,
      options: _authJsonOptions(),
    );

    final data = response.data;
    final map = data is Map<String, dynamic> ? data : const <String, dynamic>{};
    return MoonfinSsoResult(
      success: response.statusCode == 200 && map['success'] == true,
      errorCode: map['errorCode']?.toString(),
      seerrUserId: (map['seerrUserId'] as num?)?.toInt(),
      displayName: map['displayName']?.toString(),
    );
  }

  Future<void> moonfinLogout() async {
    final response = await _dio.delete(
      _moonfinUrl('Logout'),
      options: _authOptions(),
    );
    _requireSuccess(response, 'moonfinLogout');
  }

  Future<MoonfinValidateResponse> moonfinValidate() async {
    final response = await _dio.get(
      _moonfinUrl('Validate'),
      options: _authOptions(),
    );
    _requireSuccess(response, 'moonfinValidate');
    return MoonfinValidateResponse.fromJson(response.data as Map<String, dynamic>);
  }

  void close() {
    _dio.close();
  }
}

class _ProxyUnwrapInterceptor extends Interceptor {
  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    final path = response.requestOptions.path;
    if (!path.contains('/Moonfin/Seerr/Api/')) {
      return handler.next(response);
    }

    final data = response.data;
    if (data is! Map<String, dynamic>) {
      return handler.next(response);
    }

    final fileContents = data['FileContents'] as String?;
    if (fileContents == null) {
      return handler.next(response);
    }

    try {
      final decoded = utf8.decode(base64Decode(fileContents));
      final parsed = jsonDecode(decoded);
      response.data = parsed;
    } catch (e) {
      debugPrint('[Seerr] Failed to unwrap proxy envelope: $e');
    }

    handler.next(response);
  }
}
