import 'package:get_it/get_it.dart';

import '../data/models/aggregated_item.dart';
import '../data/repositories/tmdb_repository.dart';
import '../data/services/plugin_sync_service.dart';

/// The titled TMDB thumb the plugin picks for a movie or show from Seerr or an
/// outside list. Null when the plugin can't, so the caller keeps the plain
/// backdrop. [imdbId] only counts when there is no [tmdbId].
String? seerrThumbUrl({
  required String? type,
  String? tmdbId,
  String? imdbId,
}) {
  if (type != 'movie' && type != 'tv') return null;
  if (!GetIt.instance<PluginSyncService>().tmdbThumbsAvailable) return null;
  return GetIt.instance<TmdbRepository>().thumbUrl(
    type: type!,
    tmdbId: tmdbId,
    imdbId: imdbId,
  );
}

/// What an outside card's TMDB details and trailer are looked up by. Null for
/// library items and for cards that aren't one movie or show, like genre
/// tiles and shortcuts. Radarr and Sonarr calendar titles only count with
/// [calendar], since they play no trailer.
({String type, String? tmdbId, String? imdbId})? outsideTitleOf(
  AggregatedItem item, {
  bool calendar = false,
}) {
  if (item.serverId != 'seerr') return null;
  final raw = item.rawData;
  if (raw.containsKey('SeerrShortcut') ||
      raw.containsKey('FilterType') ||
      (!calendar && raw.containsKey('CalendarDate'))) {
    return null;
  }
  final type = switch (item.type) {
    'Movie' => 'movie',
    'Series' => 'tv',
    _ => null,
  };
  final tmdbId = item.tmdbId ?? (int.tryParse(item.id) != null ? item.id : null);
  final imdbId = item.imdbId;
  if (type == null || (tmdbId == null && imdbId == null)) return null;
  return (type: type, tmdbId: tmdbId, imdbId: imdbId);
}
