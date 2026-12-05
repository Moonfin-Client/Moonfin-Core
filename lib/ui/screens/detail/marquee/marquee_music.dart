import '../../../../data/models/aggregated_item.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../util/playback_time_label.dart';
import '../../../../util/item_watch_state.dart';
import 'marquee_series.dart';

/// The track an album's Play resumes on, the way the shared Play picks it:
/// the first one not finished but started. Null when none is.
int? marqueeAlbumResumeIndex(List<AggregatedItem> tracks) {
  final index = tracks.indexWhere(
    (t) =>
        !t.isPlayed &&
        ((t.playbackPosition?.inMilliseconds ?? 0) > 0 ||
            (t.playedPercentage ?? 0) > 0),
  );
  return index < 0 ? null : index;
}

/// The ticket's stub on a music or playlist page: the track an album
/// resumes on ("Track 5") or how many tracks, an artist's albums, a
/// playlist's items. Null until there is something to count.
String? marqueeMusicStub(
  AggregatedItem item,
  AppLocalizations l10n, {
  required List<AggregatedItem> tracks,
  required List<AggregatedItem> albums,
}) {
  switch (item.type) {
    case 'MusicAlbum':
      if (tracks.isEmpty) return null;
      // Only when Play says Resume: a track started on an album Play would
      // start over reads wrong.
      final resume = watchStateOf(item).hasProgress
          ? marqueeAlbumResumeIndex(tracks)
          : null;
      return resume != null
          ? l10n.trackNumber(resume + 1)
          : l10n.trackCount(tracks.length);
    case 'MusicArtist':
      return albums.isEmpty ? null : l10n.spotlightAlbumsCount(albums.length);
    case 'Playlist':
      return tracks.isEmpty ? null : l10n.marqueeItemCount(tracks.length);
    default:
      return null;
  }
}

/// How long [items] last together; zero when none says.
Duration marqueeTotalRuntime(Iterable<AggregatedItem> items) => items.fold(
  Duration.zero,
  (sum, i) => sum + (i.runtime ?? Duration.zero),
);

/// What a playlist holds, by kind: "1 film", "2 episodes", "3 tracks", in
/// that order. Other kinds are left out.
List<String> marqueePlaylistKinds(
  List<AggregatedItem> items,
  AppLocalizations l10n,
) {
  int count(bool Function(AggregatedItem) test) => items.where(test).length;
  final films = count((i) => i.type == 'Movie');
  final episodes = count((i) => i.type == 'Episode');
  final tracks = count((i) => i.type == 'Audio');
  return [
    if (films > 0) l10n.marqueeFilmCount(films),
    if (episodes > 0) l10n.episodeCount(episodes),
    if (tracks > 0) l10n.trackCount(tracks),
  ];
}

/// The line under a playlist entry's title: a film's year, an episode's
/// show and number, a track's artist and album.
String? marqueeEntryLine(AggregatedItem item, AppLocalizations l10n) {
  final parts = switch (item.type) {
    'Movie' => [l10n.movie, if (item.productionYear case final y?) '$y'],
    'Episode' => [
      ?item.seriesName,
      ?(marqueeEpisodeCode(item, l10n) ??
          switch (item.indexNumber) {
            final e? => l10n.marqueeEpisodeNumber(e),
            null => null,
          }),
    ],
    'Audio' => [?marqueeAlbumArtist(item)?.name, ?item.album],
    _ => [if (item.productionYear case final y?) '$y'],
  };
  return parts.isEmpty ? null : parts.join(' · ');
}

/// An album's (or a track's) artist: its first album artist, else its first
/// artist. Null with neither.
({String? id, String name})? marqueeAlbumArtist(AggregatedItem item) {
  for (final key in const ['AlbumArtists', 'ArtistItems']) {
    for (final raw in (item.rawData[key] as List?) ?? const []) {
      if (raw is! Map) continue;
      final name = (raw['Name'] as String?)?.trim();
      if (name == null || name.isEmpty) continue;
      return (id: raw['Id']?.toString(), name: name);
    }
  }
  final named = (item.rawData['AlbumArtist'] as String?)?.trim();
  if (named != null && named.isNotEmpty) return (id: null, name: named);
  final first = item.artists.firstOrNull;
  return first == null ? null : (id: null, name: first);
}

/// The line under an artist's name: where from, and the years active
/// ("Paris, France · 1993–2021"). Null with neither.
String? marqueeArtistLine(AggregatedItem artist) {
  final start = artist.premiereDate?.year ?? artist.productionYear;
  final end = artist.endDate?.year;
  final years = start == null
      ? null
      : (end == null || end == start ? '$start' : '$start–$end');
  final parts = [?artist.productionLocations.firstOrNull, ?years];
  return parts.isEmpty ? null : parts.join(' · ');
}

/// A track's length as a clock reads it ("4:34"), or null.
String? marqueeTrackLength(AggregatedItem track, String Function(Duration) at) {
  final runtime = track.runtime;
  return runtime == null || runtime <= Duration.zero ? null : at(runtime);
}

/// The total of [items] in short form ("1h 14m"), or null when unknown.
String? marqueeTotalLabel(Iterable<AggregatedItem> items) {
  final total = marqueeTotalRuntime(items);
  return total > Duration.zero ? formatRuntimeShort(total) : null;
}
