import 'package:server_core/server_core.dart';

import '../auth/models/user.dart';

/// Jellyfin and Emby serve every picture of a user at the same URL, so the
/// tag is added to make a new picture load instead of the cached one. Silo's
/// URL already carries its version and may be signed, so it's left alone.
String taggedUserImageUrl(MediaServerClient client, User user) {
  final url = client.imageApi.getUserImageUrl(user.id);
  final tag = user.imageTag;
  if (tag == null ||
      tag.isEmpty ||
      !client.serverType.hasJellyfinUserImagePath) {
    return url;
  }
  final uri = Uri.parse(url);
  return uri
      .replace(
        queryParameters: {'quality': '90', ...uri.queryParameters, 'tag': tag},
      )
      .toString();
}
