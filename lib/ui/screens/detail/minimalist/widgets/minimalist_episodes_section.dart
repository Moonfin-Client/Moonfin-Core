import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:moonfin/util/season_queue_context.dart';

import '../../../../../data/models/aggregated_item.dart';
import '../../../../../data/viewmodels/item_detail_view_model.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../../../preference/user_preferences.dart';
import '../../../../../util/artwork_request_size.dart';
import '../../../../../util/overview_text.dart';
import '../../../../navigation/destinations.dart';
import '../../../../widgets/focus/context_menu_sheet.dart';
import '../../../../widgets/focus/hub_focus_memory.dart';
import '../../../../../util/focus/scroll_utils.dart';
import '../../../../widgets/focus/locked_focus_row.dart';
import '../../../../widgets/scroll_edge_arrows.dart';
import '../../../../widgets/seerr/seerr_image_urls.dart';
import '../../../../widgets/seerr/seerr_item_status.dart';
import '../../../../widgets/seerr/seerr_request_dialog.dart';
import '../../../../widgets/seerr/seerr_status_dot.dart';
import '../../../../widgets/sliding_pill_tabs.dart';
import '../../detail_episode_images.dart';
import '../../cinema/cinema_episode_row.dart';
import '../../detail_layout_metrics.dart';
import '../../open_season_page.dart';
import '../../play_item_on_screen.dart';
import 'minimalist_episode_card.dart';
import 'minimalist_rail_insets.dart';

/// The gap between the season tabs and the rail under them.
const double _kTabsToRail = 18;

/// Season tabs over a rail of episodes, and nothing else.
///
/// The flow is one way on purpose: a tab picks the season and the rail follows.
class MinimalistEpisodesSection extends StatefulWidget {
  final ItemDetailViewModel viewModel;
  final UserPreferences prefs;

  /// Which shape of rail to draw. The layout around it has already decided,
  /// so the section takes the answer rather than asking again.
  final bool landscape;

  /// The height the section is sized to, when whatever holds it has a fixed
  /// amount to give. The still is what shrinks to make room for the title,
  /// since the buttons above it aren't negotiable. The descriptions come on
  /// top of it unless [fixedHeight] says it's a ceiling.
  final double? maxHeight;

  /// Whether [maxHeight] is a hard ceiling. A page that scrolls lets the rail
  /// grow by the descriptions, while a fixed screen drops them when they
  /// don't fit.
  final bool fixedHeight;

  /// Whether the cards carry each episode's description, runtime and
  /// progress. Minimalist leaves them off unless the viewer turns them on,
  /// while the styles that borrow this rail always show them.
  final bool details;

  /// Whatever sits at the top of this section, which is the season tabs when
  /// there are seasons to choose between and the episode rail when there are
  /// not. Coming down from the play button aims at this, so it has to belong
  /// to a widget that's actually on screen.
  final FocusNode? episodesFocusNode;

  /// Up out of the section, usually back to the play button.
  final bool Function(bool isUp)? onVerticalNavigation;

  /// Left off the first tab or the first episode, for a layout that has
  /// something to its left.
  final VoidCallback? onLeftEdge;

  /// Right off the last tab or the last episode, for a layout that has
  /// something to its right.
  final VoidCallback? onRightEdge;

  const MinimalistEpisodesSection({
    super.key,
    required this.viewModel,
    required this.prefs,
    required this.landscape,
    this.maxHeight,
    this.fixedHeight = false,
    this.details = false,
    this.episodesFocusNode,
    this.onVerticalNavigation,
    this.onLeftEdge,
    this.onRightEdge,
  });

  @override
  State<MinimalistEpisodesSection> createState() =>
      _MinimalistEpisodesSectionState();
}

class _MinimalistEpisodesSectionState extends State<MinimalistEpisodesSection> {
  final _railKey = GlobalKey<LockedFocusRowState<AggregatedItem>>();
  final _railController = ScrollController();
  final _oneSeasonTabNode = FocusNode(debugLabel: 'minimalist-one-season-tab');
  int? _selectedSeason;
  bool _loadStarted = false;
  bool _startedOnEpisode = false;

  /// The season the rail opened on its start episode in. Kept, so a next up
  /// that moves on (an episode marked watched) doesn't switch the season
  /// under the viewer.
  int? _openedIn;

  /// One card and the gap after it, from the last layout.
  double _railStride = 0;

  ItemDetailViewModel get _vm => widget.viewModel;
  bool get _isSeries => _vm.item?.type == 'Series';
  bool get _isSeason => _vm.item?.type == 'Season';
  bool get _isEpisode => _vm.item?.type == 'Episode';

  /// A show only in Seerr has no episodes, only seasons to request.
  bool get _isSeerrShow => _isSeries && _vm.isSeerrOnly;

  /// The episode the rail opens on: the page's own, or on a series the one
  /// up next.
  AggregatedItem? get _startEpisode => _isEpisode ? _vm.item : _vm.nextUp;

  @override
  void initState() {
    super.initState();
    _beginEpisodesLoad();
  }

  @override
  void dispose() {
    _railController.dispose();
    _oneSeasonTabNode.dispose();
    super.dispose();
  }

  /// A Season already carries its own episodes. A Series, or one episode of
  /// one, has to ask for every season's worth, once, so the tabs can filter a
  /// list that's already here.
  void _beginEpisodesLoad() {
    if (_loadStarted || !(_isSeries || _isEpisode) || _isSeerrShow) return;
    _loadStarted = true;
    final viewModel = _vm;
    if (viewModel.seriesEpisodes.isNotEmpty) return;
    unawaited(
      viewModel.loadAllSeriesEpisodes().whenComplete(() {
        if (!mounted || !identical(_vm, viewModel)) return;
        setState(() {});
      }),
    );
  }

  List<AggregatedItem> get _allEpisodes =>
      _isSeason ? _vm.episodes : _vm.seriesEpisodes;

  /// Each season's rail remembers its own place.
  String _hubKey(int? season) =>
      'minimalist-episodes-${_vm.item?.id ?? ''}-$season';

  void _selectSeason(int number) {
    if (_selectedSeason == number) return;
    setState(() => _selectedSeason = number);
    // The rail shows where Down from the tabs will land, its start unless the
    // viewer left that season's rail somewhere else, but the tabs keep focus.
    // Left and right change the season as you pass over it, so pulling focus
    // down here would strand you on the first season you touched.
    _showRememberedEpisode(number);
  }

  /// Scrolls the rail, once it's laid out, to the episode [season]'s rail
  /// will focus.
  void _showRememberedEpisode(int? season) {
    final index = HubFocusMemory.peek(_hubKey(season)) ?? 0;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      scrollListToIndex(
        _railController,
        index,
        itemExtent: _railStride,
        animate: false,
      );
    });
  }

  /// On an episode, or a series with one up next, the rail opens on it
  /// rather than on the season's first, both where it's scrolled to and
  /// where focus lands coming down into it. Once only, and not over a place
  /// the viewer already left the rail at.
  void _startOnEpisode(List<AggregatedItem> episodes, int? season) {
    final start = _startEpisode;
    if (_startedOnEpisode || start == null) return;
    // Next up can arrive after the viewer has picked a season of their own.
    if (!_isEpisode && _selectedSeason != null) return;
    final current = episodes.indexWhere((e) => e.id == start.id);
    // Not in this list yet, while the series' episodes are still arriving.
    if (current < 0) return;
    _startedOnEpisode = true;
    _openedIn = season;
    final hubKey = _hubKey(season);
    if (current > 0 && HubFocusMemory.peek(hubKey) == null) {
      HubFocusMemory.set(hubKey, current);
    }
    // A rail built before next up arrived still holds the first episode.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _railKey.currentState?.showFromMemory();
    });
  }

  void _showEpisodeMenu(BuildContext context, AggregatedItem episode) {
    showContextMenu(context, episode, onChanged: () => setState(() {}));
  }

  // From an episode the one picked takes its page, so Back leaves the run of
  // episodes in one press.
  void _openEpisode(BuildContext context, AggregatedItem episode) {
    if (episode.id == _vm.item?.id) {
      playItemOnScreen(context);
      return;
    }
    final location = Destinations.item(
      episode.id,
      serverId: episode.serverId,
      seasonContext: seasonContextParam(
        contextSeasonId: _isSeason ? _vm.item?.id : null,
        episodeSeasonId: episode.seasonId,
      ),
    );
    _isEpisode ? context.pushReplacement(location) : context.push(location);
  }

  /// Whether the cards want their descriptions, before any ceiling has a say.
  bool get _wantsDescriptions =>
      widget.details &&
      !_isSeerrShow &&
      !hidesMediaDescription(
        itemType: 'Episode',
        prefs: widget.prefs,
        isSeerr: _vm.isSeerrOnly,
      );

  /// Whether the cards carry their descriptions at [cardWidth]. Asked of the
  /// settings and the room alone, so the rail keeps its height while the
  /// episodes are still on their way.
  bool _showDescriptions(
    BuildContext context,
    double cardWidth,
    bool showTabs,
  ) {
    if (!_wantsDescriptions) return false;
    final budget = widget.maxHeight;
    if (!widget.fixedHeight || budget == null || !budget.isFinite) return true;
    final chrome = showTabs ? SlidingPillTabs.height + _kTabsToRail : 0.0;
    return chrome + _railHeight(context, cardWidth, description: true) <=
        budget;
  }

  /// The room under the still. Measured rather than guessed, or a larger user
  /// scale clips the second line of the title.
  double _textBlockHeight(
    BuildContext context,
    double cardWidth, {
    required bool description,
  }) => MinimalistEpisodeCard.textHeight(
    MediaQuery.textScalerOf(context),
    cardWidth,
    description: description,
  );

  double _railHeight(
    BuildContext context,
    double cardWidth, {
    required bool description,
  }) =>
      ThemeRegistry.cinemaPresentation && !_isSeerrShow
          ? CinemaEpisodeRow.height(context, cardWidth)
          : cardWidth * 9 / 16 +
              _textBlockHeight(context, cardWidth, description: description);

  /// How tall the still may be, once the tabs and the text have taken their
  /// share of whatever the layout allowed.
  ///
  /// The text is reserved at the larger of the two faces, since the width it
  /// will be drawn at is the thing this is working out. Reserving the smaller
  /// one would leave the second line nowhere to go on any card wide enough to
  /// step up. With [description] the descriptions are reserved as well.
  double? _stillBudget(
    BuildContext context,
    bool showTabs, {
    required bool description,
  }) {
    final budget = widget.maxHeight;
    if (budget == null || !budget.isFinite) return null;
    final chrome = showTabs ? SlidingPillTabs.height + _kTabsToRail : 0.0;
    return budget -
        chrome -
        _textBlockHeight(context, double.infinity, description: description);
  }

  /// A rail that may grow sizes its stills from the title alone, so the
  /// descriptions add to it. A fixed one has nowhere to grow, so its stills
  /// shrink to make room for them, unless even that can't fit them.
  double _cardWidth(
    BuildContext context,
    BoxConstraints constraints,
    bool showTabs,
  ) {
    if (ThemeRegistry.cinemaPresentation && !_isSeerrShow) {
      return math.min(
        620.0,
        math.max(240.0,
            constraints.maxWidth - MinimalistRailInsets.of(context).horizontal),
      );
    }
    double width({required bool description}) => minimalistEpisodeCardWidth(
      math.max(
        0,
        constraints.maxWidth - MinimalistRailInsets.of(context).horizontal,
      ),
      landscape: widget.landscape,
      maxStillHeight: _stillBudget(
        context,
        showTabs,
        description: description,
      ),
      prefs: widget.prefs,
      descriptions: _wantsDescriptions,
    );
    if (widget.fixedHeight && _wantsDescriptions) {
      final described = width(description: true);
      if (_showDescriptions(context, described, showTabs)) return described;
    }
    return width(description: false);
  }

  /// The show's seasons in the episodes' place, each card asking Seerr for
  /// its own season.
  Widget _buildSeerrSeasons(BuildContext context) {
    final seerr = _vm.seerr;
    final seasons = _vm.seasons;
    if (seerr == null || seasons.isEmpty) return const SizedBox.shrink();
    final status = seerrItemSeasonStatus(_vm);
    void request(AggregatedItem season) =>
        showSeerrSeasonRequestDialog(context, seerr, season.indexNumber ?? 0);
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = _cardWidth(context, constraints, false);
        final railHeight = _railHeight(context, cardWidth, description: false);
        return _RailBox(
          key: const ValueKey('minimalist-seerr-seasons'),
          height: railHeight,
          child: ScrollEdgeArrows(
            controller: _railController,
            child: LockedFocusRow<AggregatedItem>(
              key: _railKey,
              items: seasons,
              itemKey: (item, _) => item.id,
              hubKey: _hubKey(null),
              itemExtent: cardWidth,
              itemSpacing: minimalistEpisodeRailGap(
                landscape: widget.landscape,
              ),
              height: railHeight,
              padding: MinimalistRailInsets.of(context),
              controller: _railController,
              focusNode: widget.episodesFocusNode,
              onLeftEdge: widget.onLeftEdge,
              onRightEdge: widget.onRightEdge,
              clipBehavior: Clip.none,
              onTap: (_, season) => request(season),
              onVerticalNavigation: (isUp) =>
                  widget.onVerticalNavigation?.call(isUp) ?? false,
              itemBuilder: (context, season, index, isFocused) {
                final poster = season.rawData['PosterPath'] as String?;
                final seasonStatus = status[season.indexNumber];
                return MinimalistEpisodeCard(
                  episode: season,
                  width: cardWidth,
                  isFocused: isFocused,
                  imageUrl: poster == null || poster.isEmpty
                      ? null
                      : seerrImageUrl(seerrPosterBase, poster),
                  badge: SeerrMediaStatus.hasDot(seasonStatus)
                      ? SeerrStatusDot(status: seasonStatus, size: 22)
                      : null,
                  onTap: () => request(season),
                );
              },
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isSeerrShow) return _buildSeerrSeasons(context);
    final l10n = AppLocalizations.of(context);
    final all = _allEpisodes;
    if (all.isEmpty) {
      // The card's copy may already have started the load, so the model, not
      // this widget's own call, says whether it's done.
      if (!_loadStarted ||
          _vm.seriesEpisodesLoaded ||
          _vm.seriesEpisodesFailed) {
        return const SizedBox.shrink();
      }
      // Holds the rail's room while a show's episodes are on their way, so
      // the title and buttons above it don't jump up when they land.
      // Until the seasons are in, the show's season count says whether
      // there'll be tabs.
      final seasonCount = _vm.seasonsLoaded
          ? _vm.seasons.length
          : (_vm.item?.childCount ?? 0);
      final showTabs = seasonCount > (_isSeason ? 1 : 0);
      return LayoutBuilder(
        builder: (context, constraints) {
          final cardWidth = _cardWidth(context, constraints, showTabs);
          return SizedBox(
            height:
                (showTabs ? SlidingPillTabs.height + _kTabsToRail : 0) +
                _railHeight(
                  context,
                  cardWidth,
                  description: _showDescriptions(context, cardWidth, showTabs),
                ),
          );
        },
      );
    }

    final seasons = _vm.seasonsOf(all);
    // Landing on an episode opens its own season rather than the first one,
    // and a series opens the season of the episode up next.
    final start = _startEpisode;
    final arrivedIn = _openedIn ?? (start == null ? null : _vm.seasonOf(start));
    final fallback = arrivedIn != null && seasons.contains(arrivedIn)
        ? arrivedIn
        : (seasons.isEmpty ? null : seasons.first);
    final selected = _selectedSeason != null && seasons.contains(_selectedSeason)
        ? _selectedSeason!
        : fallback;
    _vm.pickSeason(selected);

    // The server lists specials where they aired among the seasons, so the
    // Specials tab would come out of number order without this.
    final episodes = selected == null
        ? all
        : (all.where((e) => _vm.seasonOf(e) == selected).toList()
            ..sort(_vm.compareEpisodes));
    final hubKey = _hubKey(selected);

    // OK on a show's tab opens that season's page, so a show with one season
    // still gets its tab. A season page's tab would only lead back to itself.
    final showTabs = seasons.length > (_isSeason ? 1 : 0);
    // One tab is no choice at all, so the rail stays the way in and Up from
    // it reaches the tab.
    final tabsLead = seasons.length > 1;
    final tabsNode = tabsLead ? widget.episodesFocusNode : _oneSeasonTabNode;

    // Sized from the width the rail actually has, after whatever insets the
    // layout put either side of it, rather than the width of the screen.
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = _cardWidth(context, constraints, showTabs);
        final descriptions = _showDescriptions(context, cardWidth, showTabs);
        final railHeight = _railHeight(
          context,
          cardWidth,
          description: descriptions,
        );
        _railStride =
            cardWidth + minimalistEpisodeRailGap(landscape: widget.landscape);
        _startOnEpisode(episodes, selected);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (showTabs) ...[
              Padding(
                padding: MinimalistRailInsets.of(context),
                child: SlidingPillTabs(
                  key: const ValueKey('minimalist-season-tabs'),
                  labels: [for (final n in seasons) _vm.seasonLabel(l10n, n)],
                  selectedIndex: selected == null ? 0 : seasons.indexOf(selected),
                  onChanged: (index) => _selectSeason(seasons[index]),
                  onSelectCurrent: () => openSeasonPage(context, _vm, selected),
                  focusNode: tabsNode,
                  onExitLeft: widget.onLeftEdge,
                  onExitRight: widget.onRightEdge,
                  onVerticalNavigation: (isUp) {
                    if (!isUp) {
                      _railKey.currentState?.requestFocusFromMemory();
                      return true;
                    }
                    return widget.onVerticalNavigation?.call(true) ?? false;
                  },
                ),
              ),
              const SizedBox(height: _kTabsToRail),
            ],
            _RailBox(
              key: const ValueKey('minimalist-episode-rail'),
              height: railHeight,
              child: ScrollEdgeArrows(
                controller: _railController,
                child: LockedFocusRow<AggregatedItem>(
                  key: _railKey,
                  items: episodes,
                  itemKey: (item, _) => '${item.serverId}|${item.id}',
                  hubKey: hubKey,
                  itemExtent: cardWidth,
                  itemSpacing: minimalistEpisodeRailGap(
                    landscape: widget.landscape,
                  ),
                  height: railHeight,
                  padding: MinimalistRailInsets.of(context),
                  controller: _railController,
                  focusNode: tabsLead ? null : widget.episodesFocusNode,
                  // Once the viewer is in the rail, a late next up leaves it
                  // alone.
                  onFocusChange: (has) {
                    if (!has || _startedOnEpisode) return;
                    _startedOnEpisode = true;
                    _openedIn = selected;
                  },
                  onLeftEdge: widget.onLeftEdge,
                  onRightEdge: widget.onRightEdge,
                  clipBehavior: Clip.none,
                  // The row handles the remote's select and hold. The card
                  // below handles the pointer, so both have to agree.
                  onTap: (_, episode) => _openEpisode(context, episode),
                  onLongPress: (_, episode) =>
                      _showEpisodeMenu(context, episode),
                  onVerticalNavigation: (isUp) {
                    if (isUp && showTabs) {
                      tabsNode?.requestFocus();
                      return true;
                    }
                    return widget.onVerticalNavigation?.call(isUp) ?? false;
                  },
                  itemBuilder: (context, episode, index, isFocused) {
                    if (ThemeRegistry.cinemaPresentation) {
                      return CinemaEpisodeRow(
                        episode: episode,
                        current: _isEpisode && episode.id == _vm.item?.id,
                        externalIsFocused: isFocused,
                        description: descriptions
                            ? detailOverview(episode, widget.prefs,
                                isSeerr: _vm.isSeerrOnly)
                            : null,
                        imageUrl: minimalistEpisodeImageUrl(
                          episode, _vm, prefs: widget.prefs,
                          cardWidth: cardWidth,
                          devicePixelRatio: MediaQuery.devicePixelRatioOf(context),
                        ),
                        onTap: () => _openEpisode(context, episode),
                        onLongPress: () => _showEpisodeMenu(context, episode),
                      );
                    }
                    return MinimalistEpisodeCard(
                      episode: episode,
                      width: cardWidth,
                      isFocused: isFocused,
                      isCurrent: _isEpisode && episode.id == _vm.item?.id,
                      description: descriptions
                          ? detailOverview(
                              episode,
                              widget.prefs,
                              isSeerr: _vm.isSeerrOnly,
                            )
                          : null,
                      showDetails: widget.details,
                      imageUrl: minimalistEpisodeImageUrl(
                        episode,
                        _vm,
                        prefs: widget.prefs,
                        cardWidth: cardWidth,
                        devicePixelRatio: MediaQuery.devicePixelRatioOf(
                          context,
                        ),
                      ),
                      onTap: () => _openEpisode(context, episode),
                      onLongPress: () => _showEpisodeMenu(context, episode),
                    );
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// The picture for one episode card.
///
/// Specials are the case worth knowing about: an episode outside a numbered
/// season often has no still of its own, so the series thumb is all there is.
String? minimalistEpisodeImageUrl(
  AggregatedItem episode,
  ItemDetailViewModel viewModel, {
  required UserPreferences prefs,
  required double cardWidth,
  required double devicePixelRatio,
}) {
  final imageApi = viewModel.imageApi;
  // Stepped rather than doubled. The card width is a share of the screen, so
  // a bare multiple would mint a fresh server encode and cache file for every
  // window size the rail is ever drawn at.
  final maxWidth = artworkRequestWidth(
    cardWidth,
    devicePixelRatio,
    ArtworkShape.landscape,
  );

  if (prefs.effectiveDetailUseSeriesThumbnails) {
    final series = resolveSeriesLandscapeThumbnailUrl(
      episode,
      imageApi,
      maxWidth: maxWidth,
    );
    if (series != null) return series;
  }

  final ownTag = episode.primaryImageTag;
  if (ownTag != null && ownTag.isNotEmpty) {
    return imageApi.getPrimaryImageUrl(
      episode.id,
      maxWidth: maxWidth,
      tag: ownTag,
    );
  }

  return resolveSeriesLandscapeThumbnailUrl(
    episode,
    imageApi,
    maxWidth: maxWidth,
  );
}

/// The rail's box. A rail that spans the page clips at its sides only, so a
/// focused card can still grow past its top and bottom while a card scrolled
/// past the page's edge draws nothing.
class _RailBox extends StatelessWidget {
  const _RailBox({super.key, required this.height, required this.child});

  final double height;
  final Widget child;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: height,
    child: ClipRect(
      clipper: const _HorizontalClip(),
      clipBehavior: MinimalistRailInsets.of(context).horizontal > 0
          ? Clip.hardEdge
          : Clip.none,
      child: child,
    ),
  );
}

class _HorizontalClip extends CustomClipper<Rect> {
  const _HorizontalClip();

  @override
  Rect getClip(Size size) =>
      Rect.fromLTRB(0, -size.height, size.width, size.height * 2);

  @override
  bool shouldReclip(_HorizontalClip oldClipper) => false;
}
