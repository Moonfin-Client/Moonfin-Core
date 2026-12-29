import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

import 'moonbase_endpoint.dart';
import 'plugin_sync_service.dart' show pluginRequestOptions;

/// Moonbase's one-file downloads on Jellyfin (`/Moonfin/Downloads`), for the
/// browser. Jellyfin's own download leaves out the subtitle files beside the
/// video, and its converter keeps one audio track and no subtitles. Moonbase
/// makes one Matroska file with every audio track and every subtitle instead,
/// a copy at Original size and a conversion for smaller sizes. Moonbase only
/// offers it when its ping says `preparedDownloadsSupported`.
///
/// The file takes the server a while to make, so the download is started,
/// read until it's ready, and saved through a link that carries the token,
/// since a browser download sends no headers. Moonbase sends the file with its
/// length, so the browser can pause and resume it.
class MoonbaseDownloadsApi implements BrowserDownloadsApi {
  MoonbaseDownloadsApi(
    this._client, {
    @visibleForTesting Dio? dio,
    @visibleForTesting this.pollInterval = const Duration(seconds: 5),
  }) : _dio = dio ?? _downloadsDio;

  final MediaServerClient _client;
  final Dio _dio;

  /// How often a file Moonbase is making is checked on. Each read also tells
  /// Moonbase the browser is still waiting: it stops a file nobody has read
  /// for five minutes.
  final Duration pollInterval;

  /// Null when Moonbase has nothing to make: the server's own download is
  /// already the whole file (Original size, no subtitle file beside it).
  @override
  Future<Uri?> browserDownloadUrl(
    ServerDownloadRequest request, {
    void Function(ServerDownloadPreparation preparation)? onPreparing,
    bool Function()? isCancelled,
  }) async {
    final ep = await moonbaseEndpoint(_client, _dio);
    if (ep == null) {
      throw const ServerDownloadRefused(
        'Moonbase could not be reached.',
        reason: 'unreachable',
      );
    }
    final options = Options(headers: ep.headers);
    final started = await _refusing(
      () => _dio.post<Object?>(
        '${ep.base}/Moonfin/Downloads',
        data: {
          'itemId': request.itemId,
          'mediaSourceId': ?request.mediaSourceId,
          'maxVideoBitrate': ?request.maxVideoBitrate,
          'maxWidth': ?request.maxWidth,
          'audioBitrate': ?request.audioBitrate,
        },
        options: options,
      ),
    );
    var job = _asMap(started.data);
    final id = job['id'];
    if (id is! String || id.isEmpty) return null;
    final path = '${ep.base}/Moonfin/Downloads/${Uri.encodeComponent(id)}';

    while (true) {
      switch (job['status']) {
        case 'ready':
          return _fileLink(ep.base, job['fileUrl']);
        case 'failed':
          throw const ServerDownloadRefused(
            "Moonbase couldn't make this file.",
            reason: 'failed',
          );
      }
      onPreparing?.call(
        ServerDownloadPreparation(
          progress: (job['progress'] as num?)?.toDouble(),
          remainingSeconds: (job['remainingSeconds'] as num?)?.toInt(),
          queuePosition: (job['queuePosition'] as num?)?.toInt(),
        ),
      );
      await Future<void>.delayed(pollInterval);
      if (isCancelled?.call() ?? false) {
        // Stops ffmpeg and deletes what it wrote. The download is over for
        // the person either way, so a failed stop only leaves the server's
        // own five-minute cleanup to do it.
        try {
          await _dio.delete<Object?>(path, options: options);
        } on DioException catch (e) {
          debugPrint('[Download] Moonbase could not stop $id: $e');
        }
        throw const ServerDownloadCancelled();
      }
      job = _asMap(
        (await _refusing(() => _dio.get<Object?>(path, options: options)))
            .data,
      );
    }
  }

  Uri _fileLink(String base, Object? fileUrl) {
    if (fileUrl is! String || fileUrl.isEmpty) {
      throw const ServerDownloadRefused(
        'Moonbase named no file to save.',
        reason: 'failed',
      );
    }
    final link = Uri.parse('$base$fileUrl');
    final token = _client.accessToken;
    if (token == null || token.isEmpty) return link;
    return link.replace(
      queryParameters: {
        ...link.queryParameters,
        _client.serverType.tokenQueryParam: token,
      },
    );
  }

  /// Moonbase answers a download it won't make with a status and a
  /// `reason` (`disabled`, `forbidden`, `busy`, `not_enough_space`…).
  static Future<Response<Object?>> _refusing(
    Future<Response<Object?>> Function() send,
  ) async {
    try {
      return await send();
    } on DioException catch (e) {
      final response = e.response;
      if (response == null) rethrow;
      final reason = _asMap(response.data)['reason'];
      throw ServerDownloadRefused(
        'Moonbase refused this download (${response.statusCode}).',
        reason: reason is String ? reason : null,
      );
    }
  }

  static Map<String, dynamic> _asMap(Object? data) =>
      data is Map ? Map<String, dynamic>.from(data) : const {};
}

final Dio _downloadsDio = () {
  final dio = Dio(pluginRequestOptions());
  configureServerDio(dio);
  dio.interceptors.add(redirectInterceptor(dio));
  return dio;
}();
