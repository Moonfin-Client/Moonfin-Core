import 'live_tv_api.dart';

/// For a server without Live TV, guides or recordings. Reads answer with
/// empty results so shared rows render nothing, and writes are unsupported.
/// The UI hides Live TV entry points through `FeatureDetector.supportsLiveTv`.
class NoLiveTvApi implements LiveTvApi {
  const NoLiveTvApi();

  static Map<String, dynamic> get _empty => {
    'Items': <Map<String, dynamic>>[],
    'TotalRecordCount': 0,
    'StartIndex': 0,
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
  }) async => _empty;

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
  }) async => _empty;

  @override
  Future<Map<String, dynamic>> getRecommendedPrograms({
    int? limit,
    bool? isAiring,
  }) async => _empty;

  @override
  Future<Map<String, dynamic>> getProgram(String programId, {String? userId}) =>
      _unsupported();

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
    int? startIndex,
  }) async => _empty;

  @override
  Future<Map<String, dynamic>> getTimers() async => _empty;

  @override
  Future<Map<String, dynamic>> getSeriesTimers() async => _empty;

  @override
  Future<void> createTimer(String programId) => _unsupported();

  @override
  Future<void> createSeriesTimer(
    String programId, {
    Map<String, dynamic>? settings,
  }) => _unsupported();

  @override
  Future<Map<String, dynamic>> getSeriesTimer(String seriesTimerId) =>
      _unsupported();

  @override
  Future<void> updateSeriesTimer(
    String seriesTimerId,
    Map<String, dynamic> seriesTimer,
  ) => _unsupported();

  @override
  Future<void> cancelTimer(String timerId) => _unsupported();

  @override
  Future<void> cancelSeriesTimer(String seriesTimerId) => _unsupported();

  static Future<T> _unsupported<T>() =>
      Future.error(UnsupportedError("This server doesn't support Live TV"));
}
