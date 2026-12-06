import 'package:dio/dio.dart';
import 'package:server_core/server_core.dart';

import '../silo_kept_reads.dart';

/// Whether this viewer may sync subtitles to the audio, from
/// `GET /subtitles/sync/status`.
class SiloSubtitleSyncStatus {
  const SiloSubtitleSyncStatus({
    required this.state,
    required this.allowed,
    required this.external,
  });

  factory SiloSubtitleSyncStatus.fromJson(Map<String, dynamic> json) =>
      SiloSubtitleSyncStatus(
        state: json['state'] as String? ?? '',
        allowed: json['allowed'] == true,
        external: json['external'] == true,
      );

  /// Off: a Silo without sync, or one where it's turned off.
  static const off = SiloSubtitleSyncStatus(
    state: 'unsupported',
    allowed: false,
    external: false,
  );

  /// `available`, `disabled`, `not_configured` or `unsupported`.
  final String state;
  final bool allowed;

  /// Subtitle files next to the media can be synced too, not only the ones
  /// the server stores.
  final bool external;

  bool get canSync => allowed && state == 'available';

  /// Whether the subtitle with timing key [key] can be synced.
  bool canSyncKey(String key) =>
      canSync && (external || !key.startsWith('external-'));
}

/// A timing correction: original time `t` plays at `t * scale + offsetMs`.
class SiloSubtitleTiming {
  const SiloSubtitleTiming({required this.offsetMs, required this.scale});

  factory SiloSubtitleTiming.fromJson(Object? raw) {
    final json = asJsonMap(raw);
    return SiloSubtitleTiming(
      offsetMs: (json?['offset_ms'] as num?)?.round() ?? 0,
      scale: (json?['scale'] as num?)?.toDouble() ?? 1,
    );
  }

  static const original = SiloSubtitleTiming(offsetMs: 0, scale: 1);

  final int offsetMs;
  final double scale;

  bool get isOriginal => offsetMs == 0 && scale == 1;

  Map<String, dynamic> toJson() => {'offset_ms': offsetMs, 'scale': scale};
}

/// A subtitle's latest sync job (`SubtitleSyncJobState`).
class SiloSubtitleSyncJob {
  const SiloSubtitleSyncJob({
    required this.id,
    required this.status,
    this.phase,
    this.progress,
    this.failure,
    this.result,
  });

  factory SiloSubtitleSyncJob.fromJson(Map<String, dynamic> json) =>
      SiloSubtitleSyncJob(
        id: '${json['id'] ?? ''}',
        status: json['status'] as String? ?? '',
        phase: json['phase'] as String?,
        progress: (json['progress'] as num?)?.toDouble(),
        failure: json['failure'] as String?,
        result: json['result'] == null
            ? null
            : SiloSubtitleTiming.fromJson(json['result']),
      );

  final String id;

  /// `pending`, `running`, `synced`, `already_synced`, `no_match` or
  /// `failed`.
  final String status;

  /// While active: `queued`, `analyzing` or `matching`.
  final String? phase;

  /// While active, 0..1.
  final double? progress;

  /// When failed: `subtitle_changed`, `no_audio`, `unavailable` or `error`.
  final String? failure;

  /// The correction the job found.
  final SiloSubtitleTiming? result;

  bool get isActive => status == 'pending' || status == 'running';
}

/// One subtitle's timing and latest job (`SubtitleSyncState`), with the
/// validator that changing its timing takes.
class SiloSubtitleSyncState {
  const SiloSubtitleSyncState({
    required this.key,
    required this.timing,
    this.job,
    this.etag,
  });

  factory SiloSubtitleSyncState.fromJson(
    Map<String, dynamic> json, {
    String? etag,
  }) {
    final job = asJsonMap(json['sync']);
    return SiloSubtitleSyncState(
      key: json['key'] as String? ?? '',
      timing: SiloSubtitleTiming.fromJson(json['timing']),
      job: job == null ? null : SiloSubtitleSyncJob.fromJson(job),
      etag: etag,
    );
  }

  final String key;
  final SiloSubtitleTiming timing;
  final SiloSubtitleSyncJob? job;
  final String? etag;
}

/// Silo's subtitle sync: the server lines a subtitle up with the file's
/// audio and every delivery path applies the correction it stores, so a
/// client only reloads the track afterwards. Works on the subtitles a
/// playback plan gives a `sync_key` (stored ones and sidecars). Not a
/// Moonfin interface: Jellyfin, Emby and Plex have none.
class SiloSubtitleSyncApi {
  SiloSubtitleSyncApi(this._dio, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  final Dio _dio;
  final DateTime Function() _clock;

  /// How long a status answer is reused. Profile changes forget it.
  static const statusLifetime = Duration(minutes: 1);

  late final _status = SiloKeptReads<String, SiloSubtitleSyncStatus>(
    lifetime: statusLifetime,
    clock: _clock,
  );

  /// The sync capability for the signed-in profile, read at most once a
  /// minute (concurrent callers share one read) so the track picker doesn't
  /// ask each time it opens. [SiloSubtitleSyncStatus.off] on a Silo without
  /// the route, or one that has sync turned off (503).
  Future<SiloSubtitleSyncStatus> status() =>
      _status.get('status', _readStatus);

  /// Forgets the status, for a change of profile.
  void forgetStatus() => _status.forget();

  Future<SiloSubtitleSyncStatus> _readStatus() async {
    try {
      final response = await _dio.get<dynamic>(
        '/api/v2/subtitles/sync/status',
      );
      final json = asJsonMap(response.data);
      return json == null
          ? SiloSubtitleSyncStatus.off
          : SiloSubtitleSyncStatus.fromJson(json);
    } on DioException catch (e) {
      final code = e.response?.statusCode;
      if (code != 404 && code != 503) rethrow;
      return SiloSubtitleSyncStatus.off;
    }
  }

  /// The subtitle [key] of file [fileId], with its validator.
  Future<SiloSubtitleSyncState> get(String fileId, String key) async {
    final response = await _dio.get<dynamic>(_path(fileId, key));
    return _stateOf(response);
  }

  /// Starts a sync, or joins the one running. The returned state carries
  /// the job; follow it with [get].
  Future<SiloSubtitleSyncState> start(String fileId, String key) async {
    final response = await _dio.post<dynamic>(_path(fileId, key));
    return _stateOf(response);
  }

  /// Puts back the subtitle's original timing. [etag] is the validator
  /// from the state shown; when it's missing or stale the subtitle is read
  /// again and the reset sent once more.
  Future<SiloSubtitleSyncState> reset(
    String fileId,
    String key, {
    String? etag,
  }) async {
    var validator = etag ?? (await get(fileId, key)).etag;
    for (var attempt = 0; ; attempt++) {
      try {
        final response = await _dio.put<dynamic>(
          '${_path(fileId, key)}/timing',
          data: SiloSubtitleTiming.original.toJson(),
          options: Options(headers: {'If-Match': ?validator}),
        );
        return _stateOf(response);
      } on DioException catch (e) {
        final code = e.response?.statusCode;
        if (attempt > 0 || (code != 412 && code != 428)) rethrow;
        validator = (await get(fileId, key)).etag;
      }
    }
  }

  static String _path(String fileId, String key) =>
      '/api/v2/subtitles/${Uri.encodeComponent(fileId)}'
      '/sync/${Uri.encodeComponent(key)}';

  static SiloSubtitleSyncState _stateOf(Response<dynamic> response) {
    final subtitle = asJsonMap(asJsonMap(response.data)?['subtitle']);
    if (subtitle == null) {
      throw const FormatException('Silo sent no subtitle sync state');
    }
    return SiloSubtitleSyncState.fromJson(
      subtitle,
      etag: response.headers.value('etag'),
    );
  }
}
