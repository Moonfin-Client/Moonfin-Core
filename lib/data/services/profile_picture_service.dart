import 'dart:io';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:file_picker/file_picker.dart';
import 'package:server_core/server_core.dart';

import '../../auth/repositories/user_repository.dart';
import '../../auth/store/authentication_store.dart';
import '../../util/image_mime.dart';

typedef ProfilePictureFile = ({Uint8List bytes, String contentType});

class ProfilePictureUnsupported implements Exception {
  const ProfilePictureUnsupported();
}

// Avatars are drawn at most 180 px tall, twice that on a dense screen, so
// this leaves plenty of room.
const _convertedMaxSide = 1024;

/// Returns [bytes] as is when the server takes their type and size. Anything
/// else, like an iPhone's HEIC photo or a file over the limit, is decoded
/// here, scaled down and sent as PNG. Null when the device can't read it.
Future<ProfilePictureFile?> prepareProfilePicture(
  Uint8List bytes,
  UserImageUpload rules,
) async {
  final type = imageContentTypeForBytes(bytes);
  if (type != null && rules.accepts(type, bytes.length)) {
    return (bytes: bytes, contentType: type);
  }
  if (!rules.contentTypes.contains('image/png')) return null;
  ui.Codec? codec;
  try {
    // The size is picked inside the decode because the web can't read an
    // encoded image's size up front.
    codec = await ui.instantiateImageCodecWithSize(
      await ui.ImmutableBuffer.fromUint8List(bytes),
      getTargetSize: (width, height) {
        final scale = math.min(
          1.0,
          _convertedMaxSide / math.max(width, height),
        );
        return ui.TargetImageSize(
          width: math.max(1, (width * scale).round()),
          height: math.max(1, (height * scale).round()),
        );
      },
    );
    final frame = await codec.getNextFrame();
    final data = await frame.image.toByteData(format: ui.ImageByteFormat.png);
    frame.image.dispose();
    if (data == null) return null;
    final png = data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
    if (!rules.accepts('image/png', png.length)) return null;
    return (bytes: png, contentType: 'image/png');
  } catch (_) {
    return null;
  } finally {
    codec?.dispose();
  }
}

/// Changes the signed-in user's picture and stores their new image tag. The
/// avatar URLs carry the tag, so a new one makes them load the new picture
/// instead of the cached one.
class ProfilePictureService {
  ProfilePictureService(
    this._client,
    this._store,
    this._users, {
    required this.serverId,
    required this.userId,
  });

  final MediaServerClient _client;
  final AuthenticationStore _store;
  final UserRepository _users;
  final String serverId;
  final String userId;

  Future<UserImageUpload?> rules() => _client.usersApi.userImageUpload(userId);

  /// Null when nothing was picked. Throws [ProfilePictureUnsupported] for a
  /// file that can't be used.
  Future<ProfilePictureFile?> pick(UserImageUpload rules) async {
    final result = await FilePicker.pickFiles(
      type: FileType.image,
      withData: true,
    );
    final file = result?.files.firstOrNull;
    if (file == null) return null;
    var bytes = file.bytes;
    if (bytes == null && file.path != null) {
      bytes = await File(file.path!).readAsBytes();
    }
    if (bytes == null) throw const ProfilePictureUnsupported();
    final prepared = await prepareProfilePicture(bytes, rules);
    if (prepared == null) throw const ProfilePictureUnsupported();
    return prepared;
  }

  /// Throws only when the server refuses the file. A failed tag refresh
  /// afterwards is only logged.
  Future<void> upload(ProfilePictureFile file) async {
    await _client.usersApi.uploadUserImage(
      userId,
      bytes: file.bytes,
      contentType: file.contentType,
    );
    await _refreshImageTag();
  }

  Future<void> remove() async {
    await _client.usersApi.deleteUserImage(userId);
    await _refreshImageTag();
  }

  Future<void> _refreshImageTag() async {
    try {
      // The client is shared by every user of the server, so the tag is only
      // stored when the server answered for this user.
      final serverUser = await _client.usersApi.getCurrentUser();
      if (serverUser.id != userId) return;
      final stored = _store.getUser(serverId, userId);
      if (stored == null) return;
      final tag = serverUser.primaryImageTag;
      final updated = stored.copyWith(
        imageTag: tag,
        clearImageTag: tag == null || tag.isEmpty,
      );
      await _store.putUser(updated);
      final current = _users.currentUser;
      if (current?.serverId == serverId && current?.id == userId) {
        _users.setCurrentUser(updated);
      }
    } catch (e) {
      ServerLog.network(
        "Profile picture changed, but its new tag couldn't be read",
        level: ServerLogLevel.warning,
        error: e,
      );
    }
  }
}
