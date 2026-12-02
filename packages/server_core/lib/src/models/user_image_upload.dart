import '../network/json_body.dart';

class UserImageUpload {
  const UserImageUpload({
    required this.contentTypes,
    required this.maxBytes,
    this.removable = true,
  });

  // Jellyfin and Emby store any file, but these are the types every Moonfin
  // client can draw.
  static const jellyfinAndEmby = UserImageUpload(
    contentTypes: {
      'image/jpeg',
      'image/png',
      'image/gif',
      'image/webp',
      'image/bmp',
    },
    maxBytes: 10 * 1024 * 1024,
  );

  /// Jellyfin and Emby let a user change their own picture unless their
  /// policy turns off preference access. Admins always can. [userJson] is the
  /// user from `GET /Users/{id}`.
  static UserImageUpload? forJellyfinUser(Object? userJson) {
    final policy = asJsonMap(asJsonMap(userJson)?['Policy']) ?? const {};
    return policy['IsAdministrator'] == true ||
            policy['EnableUserPreferenceAccess'] != false
        ? jellyfinAndEmby
        : null;
  }

  /// Lowercase MIME types, `image/jpeg` rather than `image/jpg`.
  final Set<String> contentTypes;

  final int maxBytes;

  /// Silo can only remove an uploaded picture, not a preset.
  final bool removable;

  bool accepts(String contentType, int length) =>
      contentTypes.contains(contentType.toLowerCase()) && length <= maxBytes;
}
