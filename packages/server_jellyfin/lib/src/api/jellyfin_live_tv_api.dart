import 'package:dio/dio.dart';
import 'package:server_core/server_core.dart';

class JellyfinLiveTvApi implements LiveTvApi, ChannelGroupApi {
  final Dio _dio;
  final DateTime Function() _now;
  final _missingGroupEndpoints = <(String, String?), DateTime>{};
  final _latestGroupRequests = <(String, String?), Future<ChannelGroupLineup>>{};
  static const _missingEndpointTtl = Duration(minutes: 5);
  static const _postChannelIdsThreshold = 1800;

  JellyfinLiveTvApi(this._dio, {DateTime Function()? now}) : _now = now ?? DateTime.now;

  @override
  Future<ChannelGroupLineup> getChannelGroups({String? userId}) async {
    final account = (_dio.options.baseUrl, userId);
    final now = _now();
    _missingGroupEndpoints.removeWhere((_, expiry) => !expiry.isAfter(now));
    if (_missingGroupEndpoints.containsKey(account)) {
      return ChannelGroupLineup.unavailable;
    }
    final request = _fetchChannelGroups();
    _latestGroupRequests[account] = request;
    try {
      return await request;
    } on DioException catch (error) {
      if (error.response?.statusCode != 404) rethrow;
      // A redirect target's 404 does not establish that Moonbase is missing.
      if (!hasFollowedRedirect(error.requestOptions) &&
          identical(_latestGroupRequests[account], request)) {
        _missingGroupEndpoints[account] = _now().add(_missingEndpointTtl);
      }
      return ChannelGroupLineup.unavailable;
    } finally {
      if (identical(_latestGroupRequests[account], request)) {
        _latestGroupRequests.remove(account);
      }
    }
  }

  Future<ChannelGroupLineup> _fetchChannelGroups() async {
    const web = bool.fromEnvironment('dart.library.js_interop');
    try {
      final response = await _dio.get(
        '/Moonfin/LiveTv/ChannelGroups',
        options: Options(
          // Dio adds the connect and receive timeouts together on web.
          connectTimeout: web ? Duration.zero : null,
          receiveTimeout: const Duration(seconds: 10),
          followRedirects: false,
          extra: {if (!web) sameOriginRedirectsOnly: true},
        ),
      );
      // The browser follows redirects without exposing the destination to Dio.
      if (web && response.isRedirect) return ChannelGroupLineup.unavailable;
      final data = response.data;
      if (data is! Map ||
          data['supported'] is! bool ||
          data['channels'] is! List) {
        throw const FormatException('Invalid channel group response');
      }
      final channels = <Map<String, dynamic>>[];
      final memberships = <String, Set<String>>{};
      for (final row in data['channels'] as List) {
        final channel = ChannelGroupLineup.parseChannel(row);
        if (channel == null || channel['groups'] is! List) {
          throw const FormatException('Invalid guide channel');
        }
        channels.add(channel);
        final groups = ChannelGroupLineup.groupLabels(channel['groups'] as List);
        if (groups.isNotEmpty) memberships[channel['Id'] as String] = groups;
      }
      Set<String>? optionalStringSet(Object? value) =>
          value is List && value.every((item) => item is String)
          ? value.cast<String>().toSet()
          : null;
      return ChannelGroupLineup(
        memberships,
        channels: channels,
        partial: data['partial'] == true,
        programmeCategories: optionalStringSet(data['programmeCategories']),
        unresolvedChannelIds: optionalStringSet(data['unresolvedChannelIds']),
      );
    } on DioException catch (error) {
      final status = error.response?.statusCode;
      if ((web && error.response?.isRedirect == true) ||
          (status != null && status >= 300 && status < 400)) {
        return ChannelGroupLineup.unavailable;
      }
      rethrow;
    }
  }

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
    final response = await _dio.get('/LiveTv/Channels', queryParameters: {
      'StartIndex': ?startIndex,
      'Limit': ?limit,
      'SortBy': ?sortBy,
      'SortOrder': ?sortOrder,
      'Fields': ?fields,
      'EnableTotalRecordCount': ?enableTotalRecordCount,
      'UserId': ?userId,
      'AddCurrentProgram': ?addCurrentProgram,
    });
    return response.data as Map<String, dynamic>;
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
    final ids =
        (channelIds != null && channelIds.isNotEmpty) ? channelIds : null;
    final joined = ids?.join(',');
    final usePost = joined != null && joined.length > _postChannelIdsThreshold;

    // EnableImages/EnableUserData are off for the guide to keep the per-program
    // payload small (issue #666). Channel logos come from /LiveTv/Channels, not
    // this response, so they are unaffected.
    final common = <String, dynamic>{
      if (startDate != null) 'MinEndDate': startDate.toUtc().toIso8601String(),
      if (endDate != null) 'MaxStartDate': endDate.toUtc().toIso8601String(),
      'IsMovie': ?isMovie,
      'IsSeries': ?isSeries,
      'IsSports': ?isSports,
      'IsNews': ?isNews,
      'IsKids': ?isKids,
      'Fields': ?fields,
      'EnableTotalRecordCount': ?enableTotalRecordCount,
      'EnableImages': ?enableImages,
      'EnableUserData': ?enableUserData,
      'UserId': ?userId,
    };

    // POST needs ChannelIds as a JSON array (Jellyfin GetProgramsDto and remux
    // GetProgramsBody both type it as a GUID list); a comma string is rejected
    // by strict servers. GET uses the conventional comma form.
    final Response response;
    if (usePost) {
      response = await _dio.post('/LiveTv/Programs', data: {
        ...common,
        'ChannelIds': ids,
      });
    } else {
      response = await _dio.get('/LiveTv/Programs', queryParameters: {
        ...common,
        'ChannelIds': ?joined,
      });
    }
    return response.data as Map<String, dynamic>;
  }

  @override
  Future<Map<String, dynamic>> getRecommendedPrograms({
    int? limit,
    bool? isAiring,
  }) async {
    final response = await _dio.get(
      '/LiveTv/Programs/Recommended',
      queryParameters: {
        'Limit': ?limit,
        'IsAiring': ?isAiring,
        'Fields': 'PrimaryImageAspectRatio',
      },
    );
    return response.data as Map<String, dynamic>;
  }

  @override
  Future<Map<String, dynamic>> getProgram(
    String programId, {
    String? userId,
  }) async {
    final response = await _dio.get(
      '/LiveTv/Programs/${Uri.encodeComponent(programId)}',
      queryParameters: {'UserId': ?userId},
    );
    return response.data as Map<String, dynamic>;
  }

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
  }) async {
    final response = await _dio.get('/LiveTv/Recordings', queryParameters: {
      'Limit': ?limit,
      'Fields': ?fields,
      'EnableImages': ?enableImages,
      'IsSeries': ?isSeries,
      'IsMovie': ?isMovie,
      'IsSports': ?isSports,
      'IsKids': ?isKids,
      'IsInProgress': ?isInProgress,
    });
    return response.data as Map<String, dynamic>;
  }

  @override
  Future<Map<String, dynamic>> getTimers() async {
    final response = await _dio.get('/LiveTv/Timers');
    return response.data as Map<String, dynamic>;
  }

  @override
  Future<Map<String, dynamic>> getSeriesTimers() async {
    final response = await _dio.get('/LiveTv/SeriesTimers');
    return response.data as Map<String, dynamic>;
  }

  @override
  Future<void> createTimer(String programId) async {
    await _dio.post('/LiveTv/Timers', data: await _timerDefaults(programId));
  }

  @override
  Future<void> createSeriesTimer(
    String programId, {
    Map<String, dynamic>? settings,
  }) async {
    await _dio.post(
      '/LiveTv/SeriesTimers',
      data: {...await _timerDefaults(programId), ...?settings},
    );
  }

  @override
  Future<Map<String, dynamic>> getSeriesTimer(String seriesTimerId) async {
    final response = await _dio.get('/LiveTv/SeriesTimers/$seriesTimerId');
    return response.data as Map<String, dynamic>;
  }

  @override
  Future<void> updateSeriesTimer(
    String seriesTimerId,
    Map<String, dynamic> seriesTimer,
  ) async {
    await _dio.post('/LiveTv/SeriesTimers/$seriesTimerId', data: seriesTimer);
  }

  /// The server's own defaults for a program, which both kinds of timer post
  /// straight back. A server that wont hand them over still takes a bare
  /// program id.
  Future<Map<String, dynamic>> _timerDefaults(String programId) async {
    try {
      final defaults = await _dio.get(
        '/LiveTv/Timers/Defaults',
        queryParameters: {'ProgramId': programId},
      );
      final payload = Map<String, dynamic>.from(
        (defaults.data as Map?)?.cast<String, dynamic>() ??
            <String, dynamic>{},
      );
      return payload..putIfAbsent('ProgramId', () => programId);
    } catch (_) {
      return {'ProgramId': programId};
    }
  }

  @override
  Future<void> cancelTimer(String timerId) async {
    await _dio.delete('/LiveTv/Timers/$timerId');
  }

  @override
  Future<void> cancelSeriesTimer(String seriesTimerId) async {
    await _dio.delete('/LiveTv/SeriesTimers/$seriesTimerId');
  }
}
