import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../data/models/aggregated_item.dart';
import '../data/services/media_server_client_factory.dart';
import '../util/audio_artwork_url.dart';
import 'car_artwork.dart';

/// Who the desktop's media controls name under [item]'s title: the series for
/// an episode, the directors or else the first studio for a movie, and the
/// artists for anything else.
List<String> mediaSessionArtists(AggregatedItem item) {
  if (item.type == 'Episode') {
    final series = item.seriesName;
    return (series != null && series.isNotEmpty) ? [series] : const [];
  }
  if (item.type == 'Movie') {
    final directors = item.people
        .where((p) => p['Type'] == 'Director')
        .map((p) => p['Name'] as String?)
        .whereType<String>()
        .toList();
    if (directors.isNotEmpty) return directors;
    final studios = item.studios
        .map((s) => s['Name'] as String?)
        .whereType<String>()
        .toList();
    return studios.isNotEmpty ? [studios.first] : const [];
  }
  if (item.artists.isNotEmpty) return item.artists;
  final albumArtist = item.albumArtist;
  return (albumArtist != null && albumArtist.isNotEmpty)
      ? [albumArtist]
      : const [];
}

/// [item]'s artwork for the desktop's media controls. The URL carries its own
/// token, since the desktop shell fetches the art in its own process with no
/// access to the app's auth header.
String? mediaSessionArtUrl(
  AggregatedItem item,
  MediaServerClientFactory clientFactory,
) => carAuthedImageUrl(
  clientFactory.getClientIfExists(item.serverId) ??
      GetIt.instance<MediaServerClient>(),
  audioArtUrl(item, clientFactory: clientFactory, maxHeight: 300),
);

/// The straight line the desktop's media controls read the position from
/// between updates. Steady playback stays on it, so only a real seek or track
/// change is worth reporting.
class PositionBaseline {
  PositionBaseline(this._manager);

  final PlaybackManager _manager;
  Duration? _position;
  DateTime? _at;

  void sync() {
    _position = _manager.state.position;
    _at = DateTime.now();
  }

  bool get jumped {
    final base = _position;
    final at = _at;
    final s = _manager.state;
    if (base == null || at == null || !s.isPlaying) return true;
    final elapsedMs = DateTime.now().difference(at).inMilliseconds;
    final expectedMs =
        base.inMilliseconds + (elapsedMs * s.playbackSpeed).round();
    return (s.position.inMilliseconds - expectedMs).abs() > 3000;
  }
}
