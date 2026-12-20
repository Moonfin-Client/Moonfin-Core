import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../data/services/media_server_client_factory.dart';

/// Whether [itemType] can be queried via `/Items/{id}/PlaybackInfo` from a
/// detail screen. Container types (e.g. `Playlist`, `BoxSet`, `Series`,
/// `Season`, `Folder`, `CollectionFolder`, `MusicAlbum`) and readable `Book`
/// items (those without `mediaType == 'Audio'`) have no playable media sources
/// on the server and would fail with HTTP 500.
bool canFetchDetailPlaybackInfo(String? itemType, {String? mediaType}) =>
    !MediaStreamResolver.isNonPlayableContainerType(itemType) &&
    !(itemType == 'Book' && mediaType?.toLowerCase() != 'audio');

/// Asks the server how it would play [itemId] with the tracks the detail
/// screen currently has selected, which is what the direct play indicator
/// reads. Deciding when to call this, and what to do when it throws, is left
/// to the screen, because each one caches the answer differently.
///
/// [serverId] is the item's own server, so an item from a second server is
/// asked of that server. An empty id uses the active one.
Future<PlaybackInfoResult> fetchDetailPlaybackInfo({
  required String itemId,
  required String serverId,
  required String? mediaSourceId,
  required int? audioStreamIndex,
  required int? subtitleStreamIndex,
  String? itemType,
  String? mediaType,
  bool hasOtherVersions = false,
}) async {
  if (!canFetchDetailPlaybackInfo(itemType, mediaType: mediaType)) {
    return const PlaybackInfoResult(mediaSources: []);
  }
  final client = GetIt.instance<MediaServerClientFactory>()
      .clientForServerOrActive(serverId);
  final profile =
      GetIt.instance<PlaybackManager>().backend?.getDeviceProfile() ??
      <String, dynamic>{};

  Future<PlaybackInfoResult> fetch(String? sourceId) async {
    final request = PlaybackInfoRequest(
      itemId: itemId,
      mediaSourceId: sourceId,
      audioStreamIndex: audioStreamIndex,
      subtitleStreamIndex: subtitleStreamIndex,
      deviceProfile: profile,
      // Cast receiver profiles can carry this as a double, so read it as a
      // number rather than an int.
      maxStreamingBitrate: (profile['MaxStreamingBitrate'] as num?)?.toInt(),
      enableDirectPlay: true,
      enableDirectStream: true,
      enableTranscoding: true,
    );

    final raw = await client.playbackApi.getPlaybackInfo(
      itemId,
      requestBody: request.toJson(),
      userId: client.userId,
    );

    return PlaybackInfoResult.fromJson(raw);
  }

  final result = await fetch(mediaSourceId);
  if (mediaSourceId == null ||
      hasOtherVersions ||
      !result.mediaSources.every((s) => s.isUnprobedPlaceholder)) {
    return result;
  }

  // Asked for by id, a channel item's placeholder source comes back alone and
  // fit only for a transcode, while playback gets the source the server
  // probes. Report on that one, the same as the resolver plays it. With other
  // versions on the item the sources that come back would be those, so the
  // picked one is reported as it is.
  try {
    final retry = await fetch(null);
    final probed =
        retry.mediaSources.where((s) => s.mediaStreams.isNotEmpty).toList();
    if (probed.isEmpty) return result;
    return PlaybackInfoResult(
      mediaSources: probed,
      playSessionId: retry.playSessionId,
      errorCode: retry.errorCode,
    );
  } catch (_) {
    return result;
  }
}
