import 'package:dio/dio.dart';
import 'package:server_core/server_core.dart';

class EmbyPlaybackApi implements PlaybackApi {
  final Dio _dio;
  final String Function() _getBaseUrl;
  final String? _deviceId;

  /// Plays opened here under a made-up session id, so their stop doesn't
  /// open them a second time.
  final _openMadeUpSessions = <String>{};

  EmbyPlaybackApi(this._dio, this._getBaseUrl, [this._deviceId]);

  @override
  Future<void> reportPlaybackStart(Map<String, dynamic> info) async {
    final report = _withPlaySession(info);
    await _dio.post('/Sessions/Playing', data: report);
    if (!identical(report, info)) {
      _openMadeUpSessions.add(report['PlaySessionId'] as String);
    }
  }

  @override
  Future<void> reportPlaybackProgress(Map<String, dynamic> info) async {
    await _dio.post('/Sessions/Playing/Progress', data: _withPlaySession(info));
  }

  @override
  Future<void> reportPlaybackStopped(Map<String, dynamic> info) async {
    final report = _withPlaySession(info);
    // Emby keeps nothing from a stop it never saw start, which is how
    // progress from an offline play arrives on reconnect.
    if (!identical(report, info) &&
        !_openMadeUpSessions.remove(report['PlaySessionId'])) {
      await _dio.post('/Sessions/Playing', data: report);
    }
    await _dio.post('/Sessions/Playing/Stopped', data: report);
  }

  /// Emby turns down a play report with no PlaySessionId, and a downloaded
  /// file plays without one.
  Map<String, dynamic> _withPlaySession(Map<String, dynamic> info) {
    final id = info['PlaySessionId'];
    if (id is String && id.isNotEmpty) return info;
    return {...info, 'PlaySessionId': 'moonfin-${info['ItemId']}'};
  }

  @override
  Future<void> closeLiveStream(String liveStreamId) async {
    await _dio.post(
      '/LiveStreams/Close',
      queryParameters: {'LiveStreamId': liveStreamId},
    );
  }

  @override
  Future<void> stopActiveEncodings({
    required String deviceId,
    String? playSessionId,
  }) async {
    await _dio.delete(
      '/Videos/ActiveEncodings',
      queryParameters: {
        'deviceId': deviceId,
        if (playSessionId != null && playSessionId.isNotEmpty)
          'playSessionId': playSessionId,
      },
    );
  }

  @override
  Future<Map<String, dynamic>> getPlaybackInfo(
    String itemId, {
    Map<String, dynamic>? requestBody,
    String? userId,
    int? startTimeTicks,
    // Ignored: the Emby client already reads for three minutes on every call.
    bool waitForMediaProbe = false,
  }) async {
    final body = <String, dynamic>{
      'UserId': ?userId,
      ...?requestBody,
    };

    final audioStreamIndex = requestBody?['AudioStreamIndex'] ?? requestBody?['audioStreamIndex'];
    final subtitleStreamIndex = requestBody?['SubtitleStreamIndex'] ?? requestBody?['subtitleStreamIndex'];
    final mediaSourceId = requestBody?['MediaSourceId'] ?? requestBody?['mediaSourceId'];
    final maxStreamingBitrate = requestBody?['MaxStreamingBitrate'] ?? requestBody?['maxStreamingBitrate'];

    final query = <String, dynamic>{
      'userId': ?userId,
      'startTimeTicks': ?startTimeTicks,
      'audioStreamIndex': ?audioStreamIndex?.toString(),
      'subtitleStreamIndex': ?subtitleStreamIndex?.toString(),
      'mediaSourceId': ?mediaSourceId,
      'maxStreamingBitrate': ?maxStreamingBitrate?.toString(),
    };

    try {
      final response = await _dio.post(
        '/Items/$itemId/PlaybackInfo',
        data: body,
        queryParameters: query,
      );
      return response.data as Map<String, dynamic>;
    } on DioException catch (e) {
      // Strict servers (e.g. remux) reject our full DeviceProfile with 400/422;
      // real Jellyfin/Emby return 200 and never reach here. Retry without the
      // profile, then with a bare body, before giving up.
      final status = e.response?.statusCode;
      final isBodyRejection = status == 400 || status == 422 || status == 500;
      if (!isBodyRejection) rethrow;

      final withoutProfile = Map<String, dynamic>.from(body)
        ..remove('DeviceProfile');
      try {
        final retry = await _dio.post(
          '/Items/$itemId/PlaybackInfo',
          data: withoutProfile,
          queryParameters: query,
        );
        return retry.data as Map<String, dynamic>;
      } on DioException catch (_) {
        try {
          final minimal = await _dio.post(
            '/Items/$itemId/PlaybackInfo',
            data: <String, dynamic>{
              'UserId': ?userId,
              'AutoOpenLiveStream': true,
            },
            queryParameters: query,
          );
          return minimal.data as Map<String, dynamic>;
        } on DioException catch (e2) {
          throw Exception(
            'PlaybackInfo failed for item $itemId: '
            'HTTP ${e2.response?.statusCode} ${e2.response?.data}',
          );
        }
      }
    }
  }

  @override
  String getStreamUrl(
    String itemId, {
    String? mediaSourceId,
    String? audioStreamIndex,
    String? subtitleStreamIndex,
    String? liveStreamId,
  }) {
    final params = <String, String>{
      'MediaSourceId': ?mediaSourceId,
      'AudioStreamIndex': ?audioStreamIndex,
      'SubtitleStreamIndex': ?subtitleStreamIndex,
      'LiveStreamId': ?liveStreamId,
      // Some gateways in front of Emby refuse a stream request without it.
      'DeviceId': ?_deviceId,
      'Static': 'true',
    };
    final uri = Uri.parse('${_getBaseUrl()}/Videos/$itemId/stream')
        .replace(queryParameters: params);
    return uri.toString();
  }
}
