import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../data/models/aggregated_item.dart';
import '../data/models/aggregated_library.dart';
import '../data/models/home_row.dart';
import '../ui/navigation/destinations.dart';

/// Shared helpers for recognizing and navigating to retro-game (ROM) libraries so every
/// entry point (home tiles, sidebar, top navbar, bottom nav) treats them consistently.
///
/// The Moonbase plugin decides which libraries are game libraries: an admin can select any
/// library, and the plugin exposes that list at /Moonfin/Games/Libraries. The client mirrors
/// it through [GameLibraryRegistry]. Until that list has loaded (offline, or a server without
/// the updated plugin) we fall back to the plugin's own auto-detect, which matches a Mixed
/// Content library by name.
final RegExp _gameLibraryName = RegExp('game|rom|emulat', caseSensitive: false);

/// Caches the game-library ids the Moonbase plugin reports, so routing can tell a game
/// library from a normal one synchronously. Read once and again when Home is refreshed.
class GameLibraryRegistry {
  final Set<String> _ids = <String>{};
  bool _loaded = false;
  bool _stale = false;
  // Counts invalidate() calls, so a read that started before one does not
  // clear the flag it set.
  int _invalidations = 0;
  // The server answered that it has no games list. Every screen's nav chrome
  // asks, so this keeps the question from going out again until Home
  // refreshes, while the name fallback keeps routing.
  bool _absent = false;
  Future<void>? _inFlightRefresh;

  bool get loaded => _loaded;
  bool contains(String id) => _ids.contains(id);

  /// Reads the list the first time and after [invalidate], so every screen's
  /// nav chrome can ask without a request each. Concurrent callers share a
  /// single request.
  Future<void> refresh() {
    if ((_loaded || _absent) && !_stale) return Future.value();
    final inFlight = _inFlightRefresh;
    if (inFlight != null) {
      // A read already in flight may answer with the list from before the
      // invalidation, so a stale caller asks again once it finishes.
      return _stale ? inFlight.then((_) => refresh()) : inFlight;
    }
    return _inFlightRefresh = _refreshNow().whenComplete(
      () => _inFlightRefresh = null,
    );
  }

  /// Has the next [refresh] read the list again. The current ids keep routing
  /// until it does.
  void invalidate() {
    _stale = true;
    _invalidations++;
  }

  /// Populates the registry directly. Tests have no [MediaServerClient] to
  /// refresh from, and both `_ids` and `_loaded` are private.
  @visibleForTesting
  void seed(Iterable<String> ids) {
    _ids
      ..clear()
      ..addAll(ids);
    _loaded = true;
  }

  Future<void> _refreshNow() async {
    if (!GetIt.instance.isRegistered<MediaServerClient>()) return;
    final gamesApi = GetIt.instance<MediaServerClient>().gamesApi;
    if (gamesApi == null) return;
    final askedAfter = _invalidations;
    try {
      final libraries = await gamesApi.getLibraries();
      _ids
        ..clear()
        ..addAll(libraries.map((l) => l.id));
      _loaded = true;
      _absent = false;
      if (askedAfter == _invalidations) _stale = false;
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        _absent = true;
        if (askedAfter == _invalidations) _stale = false;
      }
      // Keep the previous ids so routing stays stable. The name fallback covers
      // the case where the list never loads.
    } catch (_) {}
  }
}

bool isGameLibrary(String id, String? collectionType, String? name) {
  if (GetIt.instance.isRegistered<GameLibraryRegistry>()) {
    final registry = GetIt.instance<GameLibraryRegistry>();
    if (registry.loaded) return registry.contains(id);
  }
  if (name == null || name.isEmpty) return false;
  final ct = (collectionType ?? '').toLowerCase();
  // Mixed Content libraries report an empty/unknown/mixed collection type.
  if (ct.isNotEmpty && ct != 'mixed' && ct != 'unknown') return false;
  return _gameLibraryName.hasMatch(name);
}

/// The route a library tile should open, for every entry point: home tiles, the
/// sidebar, the top toolbar and the mobile bottom nav.
///
/// The game check runs **before** the collection-type switch on purpose. Moonbase
/// lets an admin mark any library as a game library, so one can carry a
/// `books`, `music` or `audiobooks` type and still be a games library. Switching
/// on the type first sent those to the book reader or the music browser and the
/// games browser became unreachable, even though [GameLibraryRegistry] listed
/// the library and the tile already drew a gamepad icon for it.
String libraryRoute(
  String id,
  String? collectionType,
  String name, {
  String? serverId,
}) {
  if (isGameLibrary(id, collectionType, name)) {
    return '${Destinations.gamesLibrary(id)}?title=${Uri.encodeQueryComponent(name)}';
  }
  switch ((collectionType ?? '').toLowerCase()) {
    case 'music':
      return Destinations.musicLibrary(id);
    case 'books':
    case 'audiobooks':
      return Destinations.bookLibrary(
        id,
        collectionType: (collectionType ?? '').toLowerCase(),
      );
    case 'livetv':
      return Destinations.liveTvGuide;
    default:
      return Destinations.library(id, serverId: serverId);
  }
}

/// A game as a Home row item, so a game library's recent rows can sit with
/// the others and survive the row cache.
AggregatedItem gameHomeItem(RecentGame game, String libraryId, String serverId) =>
    AggregatedItem(
      id: game.id,
      serverId: serverId,
      rawData: {
        'Type': 'Game',
        'Name': gameHeadlineTitle(game.title, game.fileName),
        'ProductionYear': ?game.year,
        'Overview': ?game.overview,
        // The info line's text slot, so it reads "1985 • NES".
        'Genres': [if (game.system.isNotEmpty) game.system],
        'GameLibraryId': libraryId,
        'GameFileName': game.fileName,
        'GameBoxartAspect': ?game.boxart?.aspectRatio,
      },
    );

bool isGameHomeItem(AggregatedItem item) => item.type == 'Game';

bool isGameHomeRow(HomeRow row) =>
    row.items.isNotEmpty && isGameHomeItem(row.items.first);

String gameItemLibraryId(AggregatedItem item) =>
    item.rawData['GameLibraryId'] as String? ?? '';

String gameItemFileName(AggregatedItem item) =>
    item.rawData['GameFileName'] as String? ?? '';

double? gameItemBoxartAspect(AggregatedItem item) =>
    (item.rawData['GameBoxartAspect'] as num?)?.toDouble();

const IconData gameLibraryIcon = Icons.sports_esports;

/// The icon for a library's type, shared by Library Order and the nav buttons.
IconData libraryIcon(AggregatedLibrary library) =>
    isGameLibrary(library.id, library.collectionType, library.name)
    ? gameLibraryIcon
    : libraryTypeIcon(library.collectionType);

IconData libraryTypeIcon(String collectionType) {
  return switch (collectionType.toLowerCase()) {
    'movies' => Icons.movie_rounded,
    'tvshows' => Icons.tv_rounded,
    'music' => Icons.music_note_rounded,
    'books' || 'audiobooks' => Icons.menu_book_rounded,
    'livetv' => Icons.live_tv_rounded,
    'homevideos' || 'photos' => Icons.photo_library_rounded,
    'boxsets' => Icons.collections_bookmark_rounded,
    'playlists' => Icons.playlist_play_rounded,
    _ => Icons.video_library_rounded,
  };
}

/// A game's art, served by the Moonbase plugin. Null on a server without the games API.
///
/// The plugin fetches the art from libretro and caches it rather than the client going there
/// itself: libretro sends no CORS headers, which a browser will not accept, and one download
/// on the server then serves every client. [kind] is `boxart`, `snap` or `title`. A URL comes
/// back even when the game has no art, so callers still need their error fallback.
String? gameThumbUrl(String libraryId, String gameId, {String kind = 'boxart'}) {
  final api = GetIt.instance<MediaServerClient>().gamesApi;
  return api?.thumbUrl(libraryId: libraryId, gameId: gameId, kind: kind);
}

String _fileStem(String fileName) {
  final dot = fileName.lastIndexOf('.');
  return dot > 0 ? fileName.substring(0, dot) : fileName;
}

/// A safe display title for a game. A name copied through a Mac or Samba share gets its
/// characters back, and ones the app font can't draw or control bytes are dropped. When
/// nothing legible is left, it falls back to the file name without its extension.
String gameDisplayTitle(String title, String fileName) {
  final cleaned = title
      .replaceAllMapped(
        RegExp('[\uF020-\uF029]'),
        (m) => _macSmbCharacters[m[0]!.codeUnitAt(0) - 0xF020],
      )
      .replaceAll('�', '')
      .replaceAll(RegExp(r'[\x00-\x1F\x7F]'), '')
      .trim();
  return cleaned.isEmpty ? _fileStem(fileName) : cleaned;
}

// A name copied through a Mac or Samba share stores the characters Windows
// refuses as private use code points from U+F020, a trailing dot as U+F029.
const _macSmbCharacters = ['"', '*', ':', '<', '>', '?', r'\', '|', ' ', '.'];

/// The display title without trailing No-Intro tags such as "(USA)" or "(Rev 1)".
String gameHeadlineTitle(String title, String fileName) {
  final display = gameDisplayTitle(title, fileName);
  final stripped = display
      .replaceFirst(RegExp(r'(\s*[(\[][^()\[\]]*[)\]])+$'), '')
      .trim();
  return stripped.isEmpty ? display : stripped;
}

/// A stable, pleasant fallback color for poster/backdrop placeholders when no thumbnail
/// resolves. Derived from [seed] so a given game keeps the same color across sessions.
Color gameFallbackColor(String seed) {
  var hash = 0;
  for (final unit in seed.codeUnits) {
    hash = (hash * 31 + unit) & 0x7fffffff;
  }
  final hue = (hash % 360).toDouble();
  return HSLColor.fromAHSL(1, hue, 0.45, 0.32).toColor();
}
