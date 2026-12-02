import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/services/media_server_client_factory.dart';
import '../../../l10n/app_localizations.dart';
import '../../navigation/destinations.dart';
import '../adaptive/sf_symbol.dart';
import '../overlay_sheet.dart';

/// The screens a music library's categories open.
enum MusicCategoryKind {
  artists,
  albums,
  songs,
  playlists,
  genres,
  favorites;

  static MusicCategoryKind? parse(String? name) {
    for (final kind in values) {
      if (kind.name == name) return kind;
    }
    return null;
  }
}

/// How a category screen drives a category bar or rail: the category
/// showing, where Overview goes and how picking another swaps it in.
class MusicCategoryNav {
  final MusicCategoryKind current;
  final VoidCallback onOverview;
  final ValueChanged<MusicCategoryKind> onSelect;

  /// Picking the category already showing, which goes into its content.
  final VoidCallback onCurrent;

  /// The focus node for an entry, `overview` or a category's name.
  final FocusNode Function(String id) focusNode;

  const MusicCategoryNav({
    required this.current,
    required this.onOverview,
    required this.onSelect,
    required this.onCurrent,
    required this.focusNode,
  });
}

/// A music library category, routing to its own screen.
class MusicCategory {
  final IconData icon;
  final String label;
  final String route;
  const MusicCategory(this.icon, this.label, this.route);
}

List<MusicCategory> musicCategories(BuildContext context, String libraryId) {
  final l10n = AppLocalizations.of(context);
  String route(MusicCategoryKind kind) =>
      Destinations.musicCategory(libraryId, kind.name);
  return [
    MusicCategory(Icons.person, l10n.artists, route(MusicCategoryKind.artists)),
    MusicCategory(Icons.album, l10n.albums, route(MusicCategoryKind.albums)),
    MusicCategory(Icons.music_note, l10n.songs, route(MusicCategoryKind.songs)),
    MusicCategory(
      Icons.queue_music,
      l10n.playlists,
      route(MusicCategoryKind.playlists),
    ),
    MusicCategory(Icons.category, l10n.genres, route(MusicCategoryKind.genres)),
    MusicCategory(
      Icons.favorite,
      l10n.favorites,
      route(MusicCategoryKind.favorites),
    ),
  ];
}

/// Where a music row's See All goes, or null for rows without one.
String? musicSeeAllRoute(String libraryId, String rowId) {
  String route(MusicCategoryKind kind, {String? show}) =>
      Destinations.musicCategory(libraryId, kind.name, show: show);
  if (rowId.startsWith('musicalbum_')) {
    return route(MusicCategoryKind.albums);
  } else if (rowId.startsWith('albumartist_')) {
    return route(MusicCategoryKind.artists);
  } else if (rowId.startsWith('musicartist_')) {
    return route(MusicCategoryKind.artists, show: 'all');
  } else if (rowId == 'playlists') {
    return route(MusicCategoryKind.playlists);
  } else if (rowId.startsWith('favorites_')) {
    // The row itself only holds albums, so open Favorites on its albums.
    return route(MusicCategoryKind.favorites, show: 'albums');
  }
  return null;
}

/// Plays a song from its album, and opens anything else on its details
/// screen, which starts it when [autoPlay] is set.
void openMusicItem(
  BuildContext context,
  AggregatedItem item, {
  bool autoPlay = false,
}) {
  if (item.type == 'Audio') {
    unawaited(playMusicTrack(context, item));
    return;
  }
  context.push(
    Destinations.item(item.id, serverId: item.serverId, autoPlay: autoPlay),
  );
}

// The page takes the player's place instead of stacking on it, so playing
// something from that page can't open a second player above the first.
void _replacePlayer(BuildContext context, AggregatedItem track, String id) =>
    context.pushReplacement(Destinations.item(id, serverId: track.serverId));

/// Opens the album [track] is on in place of the player.
void openTrackAlbum(BuildContext context, AggregatedItem track) {
  final albumId = track.albumLinkId;
  if (albumId != null) _replacePlayer(context, track, albumId);
}

/// Opens [track]'s artist in place of the player, asking which one when it
/// has several.
Future<void> openTrackArtist(BuildContext context, AggregatedItem track) async {
  final artists = track.artistLinks;
  if (artists.length == 1) {
    _replacePlayer(context, track, artists.single.id);
  } else if (artists.length > 1) {
    await showTrackLinksSheet(context, track, includeAlbum: false);
  }
}

/// Lists [track]'s album and artists and opens the one picked in place of
/// the player.
Future<void> showTrackLinksSheet(
  BuildContext context,
  AggregatedItem track, {
  bool includeAlbum = true,
}) async {
  final l10n = AppLocalizations.of(context);
  final albumId = includeAlbum ? track.albumLinkId : null;
  final links = [
    if (albumId != null)
      (
        id: albumId,
        icon: Icons.album_rounded,
        title: track.album ?? l10n.album,
        subtitle: l10n.goToAlbum,
      ),
    for (final artist in track.artistLinks)
      (
        id: artist.id,
        icon: Icons.person_rounded,
        title: artist.name,
        subtitle: l10n.goToArtist,
      ),
  ];
  if (links.isEmpty) return;

  final picked = await showFocusRestoringModalBottomSheet<String>(
    context: context,
    backgroundColor: AppColorScheme.surface,
    builder: (sheetContext) => SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final (index, link) in links.indexed)
              ListTile(
                autofocus: index == 0,
                leading: AdaptiveIcon(
                  link.icon,
                  color: AppColorScheme.onSurface,
                ),
                title: Text(
                  link.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: AppColorScheme.onSurface),
                ),
                subtitle: Text(
                  link.subtitle,
                  style: TextStyle(
                    color: AppColorScheme.onSurface.withValues(alpha: 0.6),
                  ),
                ),
                onTap: () => Navigator.of(sheetContext).pop(link.id),
              ),
          ],
        ),
      ),
    ),
  );
  if (picked != null && context.mounted) _replacePlayer(context, track, picked);
}

Future<void> playMusicTrack(BuildContext context, AggregatedItem item) async {
  final navigator = Navigator.of(context, rootNavigator: true);
  final manager = GetIt.instance<PlaybackManager>();
  var loadingVisible = true;
  void dismissLoading() {
    if (loadingVisible) {
      loadingVisible = false;
      navigator.pop();
    }
  }

  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) => const Center(child: CircularProgressIndicator()),
  );

  final albumId =
      item.albumId?.isNotEmpty == true ? item.albumId : item.parentId;

  try {
    var tracks = <AggregatedItem>[item];
    var startIndex = 0;

    if (albumId != null && albumId.isNotEmpty) {
      final factory = GetIt.instance<MediaServerClientFactory>();
      final client = item.serverId.isNotEmpty
          ? factory.getClientIfExists(item.serverId) ??
                GetIt.instance<MediaServerClient>()
          : GetIt.instance<MediaServerClient>();

      final data = await client.itemsApi.getItems(
        parentId: albumId,
        includeItemTypes: const ['Audio'],
        sortBy: 'ParentIndexNumber,IndexNumber,SortName',
        fields: 'PrimaryImageAspectRatio,BasicSyncInfo',
      );

      final loadedTracks = (data['Items'] as List?)
              ?.whereType<Map>()
              .map((raw) => raw.cast<String, dynamic>())
              .where((raw) => raw['Id']?.toString().isNotEmpty == true)
              .map((raw) => AggregatedItem(
                    id: raw['Id'].toString(),
                    serverId: item.serverId,
                    rawData: raw,
                  ))
              .toList() ??
          const <AggregatedItem>[];

      if (loadedTracks.isNotEmpty) {
        tracks = loadedTracks;
        final idx = tracks.indexWhere((t) => t.id == item.id);
        if (idx >= 0) {
          startIndex = idx;
        }
      }
    }

    await manager.playItems(tracks, startIndex: startIndex);
    dismissLoading();
    if (context.mounted) {
      context.push(Destinations.audioPlayer);
    }
  } catch (_) {
    dismissLoading();
    await manager.playItems([item]);
    if (context.mounted) {
      context.push(Destinations.audioPlayer);
    }
  }
}

/// Plays [tracks] from [startIndex] and opens the player. Nothing happens
/// when there's nothing to play.
Future<void> playMusicTracks(
  BuildContext context,
  List<AggregatedItem> tracks, {
  QueueSource? source,
  int startIndex = 0,
}) async {
  if (tracks.isEmpty) return;
  await GetIt.instance<PlaybackManager>().playItems(
    tracks,
    source: source,
    startIndex: startIndex,
  );
  if (context.mounted) context.push(Destinations.audioPlayer);
}

/// Plays the songs under [parentId], an album or a whole library, in a
/// random order.
Future<void> shuffleMusic(
  BuildContext context, {
  required String parentId,
  String? serverId,
}) async {
  final client = GetIt.instance<MediaServerClientFactory>()
      .clientForServerOrActive(serverId);
  try {
    final response = await client.itemsApi.getItems(
      parentId: parentId,
      includeItemTypes: const ['Audio'],
      recursive: true,
      sortBy: 'Random',
      limit: 300,
      fields: 'PrimaryImageAspectRatio,BasicSyncInfo',
    );
    final tracks = ((response['Items'] as List?) ?? const [])
        .whereType<Map>()
        .map((raw) => AggregatedItem(
              id: raw['Id']?.toString() ?? '',
              serverId: client.baseUrl,
              rawData: raw.cast<String, dynamic>(),
            ))
        .where((track) => track.id.isNotEmpty)
        .toList();
    if (context.mounted) await playMusicTracks(context, tracks);
  } catch (e) {
    debugPrint('Failed to shuffle music: $e');
  }
}
