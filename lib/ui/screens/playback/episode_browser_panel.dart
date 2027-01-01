import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../l10n/app_localizations.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/overview_text.dart';
import '../../widgets/sliding_pill_tabs.dart';
import 'episode_browser.dart';
import 'player_media_row.dart';

/// The player's episode browser: season tabs over the open season's
/// episodes, opening on the one that's playing.
class EpisodeBrowserPanel extends StatefulWidget {
  const EpisodeBrowserPanel({
    super.key,
    required this.controller,
    required this.imageApi,
    required this.onSelect,
    this.fillHeight = false,
  });

  final EpisodeBrowserController controller;
  final ImageApi imageApi;
  final ValueChanged<AggregatedItem> onSelect;

  /// Fills the height it's given instead of most of the screen.
  final bool fillHeight;

  @override
  State<EpisodeBrowserPanel> createState() => _EpisodeBrowserPanelState();
}

class _EpisodeBrowserPanelState extends State<EpisodeBrowserPanel> {
  final _prefs = GetIt.instance<UserPreferences>();
  final _tabsFocus = FocusNode(debugLabel: 'EpisodeBrowserTabs');
  final _placeholderFocus = FocusNode(debugLabel: 'EpisodeBrowserPlaceholder');
  final _rowFocus = <String, FocusNode>{};
  ScrollController? _scroll;
  String? _scrollSeasonId;
  bool _focusedRow = false;

  EpisodeBrowserController get _browser => widget.controller;

  @override
  void initState() {
    super.initState();
    _browser.addListener(_onChanged);
    _focusPlayingOnce();
  }

  @override
  void dispose() {
    _browser.removeListener(_onChanged);
    _tabsFocus.dispose();
    _placeholderFocus.dispose();
    for (final node in _rowFocus.values) {
      node.dispose();
    }
    _scroll?.dispose();
    super.dispose();
  }

  void _onChanged() {
    if (!mounted) return;
    setState(() {});
    _focusPlayingOnce();
  }

  FocusNode _nodeFor(String episodeId) => _rowFocus.putIfAbsent(
    episodeId,
    () => FocusNode(debugLabel: 'Episode $episodeId'),
  );

  /// The remote goes to the playing episode once the first list is drawn,
  /// unless the viewer has already moved up to the tabs.
  void _focusPlayingOnce() {
    final episodes = _browser.episodes;
    if (_focusedRow || episodes == null || episodes.isEmpty) return;
    _focusedRow = true;
    if (_tabsFocus.hasFocus) return;
    final playingId = _browser.playing.id;
    final target = episodes.any((episode) => episode.id == playingId)
        ? playingId
        : episodes.first.id;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _nodeFor(target).requestFocus();
    });
  }

  /// One per season, opened scrolled to the playing episode with the one
  /// before it still in view.
  ScrollController _scrollFor(String? seasonId, List<AggregatedItem> episodes) {
    final current = _scroll;
    if (current != null && _scrollSeasonId == seasonId) return current;
    // The list it belonged to is still attached until this frame swaps it out.
    WidgetsBinding.instance.addPostFrameCallback((_) => current?.dispose());
    final playingIndex = episodes.indexWhere(
      (episode) => episode.id == _browser.playing.id,
    );
    _scrollSeasonId = seasonId;
    return _scroll = ScrollController(
      initialScrollOffset: math.max(0, playingIndex - 1) * playerMediaRowExtent,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final seasons = _browser.seasons;
    final episodes = _browser.episodes;

    return SizedBox(
      height: widget.fillHeight
          ? double.infinity
          : MediaQuery.sizeOf(context).height * 0.7,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (seasons != null && seasons.length > 1)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
              child: SlidingPillTabs(
                labels: [
                  for (final season in seasons)
                    episodeBrowserSeasonLabel(l10n, season),
                ],
                selectedIndex: math.max(
                  0,
                  seasons.indexWhere(
                    (season) => season.id == _browser.selectedSeasonId,
                  ),
                ),
                onChanged: (index) => _browser.selectSeason(seasons[index].id),
                focusNode: _tabsFocus,
              ),
            ),
          Expanded(
            child: episodes == null || episodes.isEmpty
                ? _placeholder(l10n, episodes)
                : ListenableBuilder(
                    listenable: _prefs,
                    builder: (_, _) => _list(episodes),
                  ),
          ),
        ],
      ),
    );
  }

  /// Holds the remote while there's nothing to pick, so Back still closes.
  Widget _placeholder(AppLocalizations l10n, List<AggregatedItem>? episodes) {
    const style = TextStyle(color: Colors.white70, fontSize: 15);
    final Widget content;
    if (_browser.failed) {
      content = Text(l10n.errorLoadingEpisodes, style: style);
    } else if (episodes == null) {
      content = const CircularProgressIndicator();
    } else {
      content = Text(l10n.noEpisodesLoaded, style: style);
    }
    return Focus(
      focusNode: _placeholderFocus,
      autofocus: true,
      child: Center(child: content),
    );
  }

  Widget _list(List<AggregatedItem> episodes) {
    final seasonId = _browser.selectedSeasonId;
    final hideOverview = _prefs.effectiveHideDetailsMediaDescription;
    final seriesArt = _prefs.effectiveDetailUseSeriesThumbnails;
    return ListView.builder(
      key: ValueKey(seasonId),
      controller: _scrollFor(seasonId, episodes),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemExtent: playerMediaRowExtent,
      itemCount: episodes.length,
      itemBuilder: (context, index) {
        final episode = episodes[index];
        return PlayerMediaRow(
          item: episode,
          imageUrl: episodeBrowserImageUrl(
            widget.imageApi,
            episode,
            maxWidth: 360,
            useSeriesThumbnails: seriesArt,
          ),
          isPlaying: episode.id == _browser.playing.id,
          showOverview: !hidesMediaDescription(
            itemType: episode.type,
            hideMediaDescription: hideOverview,
          ),
          focusNode: _nodeFor(episode.id),
          onSelect: () => widget.onSelect(episode),
        );
      },
    );
  }
}
