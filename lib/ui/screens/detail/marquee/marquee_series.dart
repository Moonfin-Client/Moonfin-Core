import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';

import '../../../../data/models/aggregated_item.dart';
import '../../../../data/repositories/item_mutation_repository.dart';
import '../../../../data/repositories/mdblist_repository.dart';
import '../../../../data/repositories/tmdb_repository.dart';
import '../../../../data/viewmodels/item_detail_view_model.dart';
import '../../../../l10n/app_localizations.dart';
import 'marquee_loaders.dart';

/// The seasons that get a tab: every one the server lists, except those it
/// says have no episodes. A season with no count yet keeps its tab.
List<AggregatedItem> marqueeSeasonTabs(List<AggregatedItem> seasons) => [
  for (final s in seasons)
    if (s.childCount != 0) s,
];

/// [season]'s episodes out of every episode of the show, in their order.
/// Matched by season id, or by season number for an episode the server
/// filed without one (an empty id counts as none). An episode with neither
/// goes in no season, rather than in every unnumbered one.
List<AggregatedItem> marqueeSeasonEpisodes(
  List<AggregatedItem> all,
  AggregatedItem season,
) => [
  for (final e in all)
    if (_matchesSeason(e, season)) e,
];

bool _matchesSeason(AggregatedItem episode, AggregatedItem season) {
  final id = episode.seasonId;
  if (id != null && id.isNotEmpty) return id == season.id;
  final number = episode.parentIndexNumber;
  return number != null && number == season.indexNumber;
}

/// The episode a season tab opens on: the one stopped part way through,
/// else the first one not watched, else (all watched) the first, which
/// then reads "Replay".
AggregatedItem? marqueeDefaultPick(List<AggregatedItem> episodes) {
  if (episodes.isEmpty) return null;
  for (final e in episodes) {
    if (!e.isPlayed && (e.playbackPosition ?? Duration.zero) > Duration.zero) {
      return e;
    }
  }
  for (final e in episodes) {
    if (!e.isPlayed) return e;
  }
  return episodes.first;
}

/// "S2 · E3" ("S2 · E3-4" for a multi-episode file), or null when the
/// episode has no numbers.
String? marqueeEpisodeCode(AggregatedItem episode, AppLocalizations l10n) {
  final season = episode.parentIndexNumber;
  final number = episode.indexNumber;
  if (season == null || number == null) return null;
  final last = episode.indexNumberEnd;
  return last == null
      ? l10n.marqueeSeasonEpisode(season, number)
      : l10n.marqueeSeasonEpisodeRange(season, number, last);
}

/// Where a season or episode page sends the series page it redirects to:
/// the season to open and the episode to pick there. Kept in memory rather
/// than in the route, so the router stays as it is. The series page takes
/// it once, on its first build.
abstract final class MarqueeOpenOn {
  static ({String seriesId, String seasonId, String? episodeId})? _pending;

  static void set({
    required String seriesId,
    required String seasonId,
    String? episodeId,
  }) =>
      _pending = (seriesId: seriesId, seasonId: seasonId, episodeId: episodeId);

  /// The season and episode waiting for [seriesId], cleared once read.
  static ({String seasonId, String? episodeId})? take(String seriesId) {
    final pending = _pending;
    if (pending == null || pending.seriesId != seriesId) return null;
    _pending = null;
    return (seasonId: pending.seasonId, episodeId: pending.episodeId);
  }

  @visibleForTesting
  static void clear() => _pending = null;
}

/// One full view model per season or episode the hero has shown, so the
/// strip, the media line and Episode details describe it: its file, its
/// tracks and what its Play does. Built the way the details screen builds
/// its own.
class MarqueeItemModels {
  MarqueeItemModels({required this.serverId, required this.onChanged});

  final String? serverId;

  /// Told which model changed, so the page can skip the ones off screen.
  final void Function(ItemDetailViewModel vm) onChanged;
  final _models = <String, ItemDetailViewModel>{};
  final _listeners = <String, VoidCallback>{};

  /// The model for [id] when one was made, without making it.
  ItemDetailViewModel? peek(String? id) => _models[id];

  /// Whether [vm] has its full item, ready for the hero.
  static bool isReady(ItemDetailViewModel? vm) =>
      vm != null &&
      vm.state == ItemDetailState.ready &&
      !vm.isCardCopy &&
      vm.item != null;

  ItemDetailViewModel of(AggregatedItem episode) => _models.putIfAbsent(
    episode.id,
    () {
      final client = marqueeClientFor(serverId);
      final vm = ItemDetailViewModel(
        itemId: episode.id,
        serverId: serverId,
        contextSeasonId: episode.type == 'Episode' ? episode.seasonId : null,
        client: client,
        mutations: ItemMutationRepository(client),
        mdbListRepository: GetIt.instance<MdbListRepository>(),
        tmdbRepository: GetIt.instance<TmdbRepository>(),
        cardItem: episode,
      );
      void listener() => onChanged(vm);
      _listeners[episode.id] = listener;
      return vm
        ..addListener(listener)
        ..load();
    },
  );

  /// The model for [episode], asked again when its last load failed. Only
  /// for the viewer's own action (opening it, playing it, Retry), never from
  /// a build, so a server that is down isn't asked in a loop. A blocked one
  /// stays blocked.
  ItemDetailViewModel retried(AggregatedItem episode) {
    final vm = of(episode);
    if (vm.state == ItemDetailState.error) unawaited(vm.load());
    return vm;
  }

  /// Loads [id] again when its last load failed. Unlike [retried] it never
  /// makes a model, since on TV and desktop the build makes it.
  void retryFailed(String id) {
    final vm = _models[id];
    if (vm != null && vm.state == ItemDetailState.error) unawaited(vm.load());
  }

  void dispose() {
    for (final MapEntry(:key, value: vm) in _models.entries) {
      final listener = _listeners[key];
      if (listener != null) vm.removeListener(listener);
      vm.dispose();
    }
    _models.clear();
    _listeners.clear();
  }
}
