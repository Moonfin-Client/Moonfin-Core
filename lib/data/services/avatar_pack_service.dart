import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

import 'moonbase_endpoint.dart';
import 'plugin_sync_service.dart' show pluginRequestOptions;
import 'profile_picture_service.dart';

/// One picture of the pack. [label] describes what's drawn, for screen
/// readers only.
typedef AvatarPackEntry = ({String id, String group, String label});

/// The pictures Moonbase serves at `/Moonfin/Avatars`, with the addresses of
/// their files. The image routes are anonymous, so the URLs need no headers.
class AvatarPack {
  const AvatarPack({
    required this.base,
    required this.version,
    required this.avatars,
  });

  /// [base] is the Moonbase address the list came from.
  factory AvatarPack.fromJson(String base, Object? json) {
    final map = json is Map ? json : const {};
    final list = map['avatars'];
    return AvatarPack(
      base: base,
      version: '${map['version'] ?? ''}',
      avatars: [
        if (list is List)
          for (final item in list)
            if (item is Map && item['id'] is String && item['id'] != '')
              (
                id: item['id'] as String,
                group: '${item['group'] ?? ''}',
                label: '${item['label'] ?? ''}',
              ),
      ],
    );
  }

  final String base;
  final String version;
  final List<AvatarPackEntry> avatars;

  List<AvatarPackEntry> inGroup(String group) => [
    for (final a in avatars)
      if (a.group == group) a,
  ];

  /// The small PNG the grids show.
  String thumbUrl(String id) => _url(id, '/Thumb');

  /// The full WebP that gets uploaded.
  String imageUrl(String id) => _url(id, '');

  // The version lets a later pack change a picture under a long-cached URL.
  String _url(String id, String suffix) =>
      '$base/Moonfin/Avatars/${Uri.encodeComponent(id)}$suffix'
      '?v=${Uri.encodeQueryComponent(version)}';
}

/// Lists Moonbase's avatar pack and makes a picture of it the user's own,
/// through the same upload a picked photo takes. Moonbase only serves it when
/// its ping says `avatarsSupported`.
class AvatarPackService {
  AvatarPackService(this._client, {@visibleForTesting Dio? dio})
    : _dio = dio ?? _avatarDio;

  final MediaServerClient _client;
  final Dio _dio;

  Future<AvatarPack> load() async {
    final ep = await moonbaseEndpoint(_client, _dio);
    if (ep == null) throw StateError('Moonbase could not be reached.');
    final cached = _packs[ep.base];
    if (cached != null) return cached;
    final response = await _dio.get<Object?>(
      '${ep.base}/Moonfin/Avatars',
      options: Options(headers: ep.headers),
    );
    final pack = AvatarPack.fromJson(ep.base, response.data);
    if (pack.avatars.isEmpty) throw StateError('Moonbase sent no avatars.');
    return _packs[ep.base] = pack;
  }

  /// Downloads [id]'s full picture and uploads it as [pictures]' user's
  /// picture. Throws [ProfilePictureUnsupported] when the download isn't an
  /// image the server takes.
  Future<void> apply(
    AvatarPack pack,
    String id,
    ProfilePictureService pictures,
    UserImageUpload rules,
  ) async {
    final response = await _dio.get<List<int>>(
      pack.imageUrl(id),
      options: Options(responseType: ResponseType.bytes),
    );
    // Only a real image goes up. Jellyfin 10.10 drops the old picture before
    // it reads the body, and a bad body leaves the user stuck.
    final file = await prepareProfilePicture(
      Uint8List.fromList(response.data ?? const []),
      rules,
    );
    if (file == null) throw const ProfilePictureUnsupported();
    await pictures.upload(file);
  }
}

// The pack only changes with a Moonbase update, so it's read once a session
// per Moonbase.
final Map<String, AvatarPack> _packs = {};

final Dio _avatarDio = () {
  final dio = Dio(pluginRequestOptions());
  configureServerDio(dio);
  dio.interceptors.add(redirectInterceptor(dio));
  return dio;
}();
