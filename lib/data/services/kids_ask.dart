import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../preference/user_preferences.dart';
import 'moonbase_endpoint.dart';
import 'plugin_sync_service.dart';

/// Pushes put this in front of an ask's id, so the Approve and Deny buttons
/// know they're answering a kids ask.
const _pushPrefix = 'kids:';

bool isKidsAskId(String? requestId) =>
    requestId != null && requestId.startsWith(_pushPrefix);

/// A child holding a device in Kids Mode could approve their own ask, so that
/// device never answers one.
bool deviceInKidsMode() =>
    GetIt.instance.isRegistered<UserPreferences>() &&
    GetIt.instance<UserPreferences>().get(UserPreferences.kidsModeEnabled);

List<String> kidsGrownUpTitles(String stored) {
  if (stored.isEmpty) return const [];
  try {
    final decoded = jsonDecode(stored);
    if (decoded is! List) return const [];
    return [
      for (final entry in decoded.whereType<Map>())
        if (entry['title'] case final String title when title.trim().isNotEmpty)
          title.trim(),
    ];
  } catch (_) {
    return const [];
  }
}

/// Where an ask stands. [status] is pending, approved or denied, and an ask
/// the server no longer has comes back as ended.
class KidsAskState {
  const KidsAskState({
    required this.id,
    required this.status,
    this.kidName = '',
    this.answeredBy,
  });

  static const ended = KidsAskState(id: '', status: 'ended');

  final String id;
  final String status;
  final String kidName;
  final String? answeredBy;

  bool get pending => status == 'pending';
  bool get approved => status == 'approved';
  bool get denied => status == 'denied';
  bool get hasEnded => status == ended.status;

  static KidsAskState fromJson(Object? data) {
    if (data is! Map) return ended;
    return KidsAskState(
      id: '${data['id'] ?? ''}',
      status: '${data['status'] ?? 'ended'}',
      kidName: '${data['kidName'] ?? ''}',
      answeredBy: data['answeredBy'] as String?,
    );
  }
}

/// Opens an ask to this account's grown-ups, or reads one back, or answers
/// one. A 404 means the ask ended or the caller isn't part of it.
class KidsAskApi {
  KidsAskApi(this._client, [Dio? dio])
    : _dio = dio ?? Dio(pluginRequestOptions());

  final MediaServerClient _client;
  final Dio _dio;

  Future<KidsAskState> open(String profile) =>
      _call('POST', '', {'profile': profile});

  Future<KidsAskState> get(String id) => _call('GET', '/${_strip(id)}');

  Future<KidsAskState> answer(String id, {required bool approve}) =>
      _call('POST', '/${_strip(id)}', {'approve': approve});

  static String _strip(String id) =>
      id.startsWith(_pushPrefix) ? id.substring(_pushPrefix.length) : id;

  Future<KidsAskState> _call(String method, String path, [Object? body]) async {
    final ep = await moonbaseEndpoint(_client, _dio);
    if (ep == null) throw StateError('This server has no Moonfin plugin');
    try {
      final response = await _dio.request<Object?>(
        '${ep.base}/Moonfin/Notifications/KidsAsk$path',
        data: body,
        options: Options(method: method, headers: ep.headers),
      );
      return KidsAskState.fromJson(response.data);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) return KidsAskState.ended;
      rethrow;
    }
  }
}
