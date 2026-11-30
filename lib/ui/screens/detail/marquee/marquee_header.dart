import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:go_router/go_router.dart';

import '../../../../data/models/aggregated_item.dart';
import '../../../../data/viewmodels/item_detail_view_model.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../preference/detail_section_layout.dart';
import '../../../../preference/user_preferences.dart';
import '../../../../util/item_watch_state.dart';
import '../../../../util/overview_text.dart';
import '../../../../util/platform_detection.dart';
import '../../../navigation/destinations.dart';
import '../../../navigation/route_lifecycle_observer.dart';
import '../../../widgets/focus/can_claim_initial_focus.dart';
import '../../../widgets/focus/context_menu_sheet.dart';
import '../../../widgets/focus/hub_focus_memory.dart';
import '../../../widgets/focus/locked_focus_row.dart';
import '../../../widgets/navigation_layout.dart';
import '../../../util/error_message.dart';
import '../../../widgets/scroll_edge_arrows.dart';
import '../../../widgets/top_toolbar.dart';
import '../detail_layout_metrics.dart';
import '../item_detail_screen.dart';
import '../nouveau/hero/nouveau_hero.dart';
import '../nouveau/hero/nouveau_track_summary.dart';
import '../nouveau/nouveau_detail_content.dart';
import '../nouveau/shared/nouveau_landscape_media_card.dart';
import '../nouveau/shared/nouveau_poster_card.dart';
import '../nouveau/shared/nouveau_segmented_selector.dart';
import '../nouveau/shared/nouveau_spacing.dart';
import 'marquee_bulbs.dart';
import 'marquee_episode_list.dart';

/// A screen too short for the full header: every TV, which lays out 540 or
/// 720 tall whatever its resolution, and a short window. The header packs
/// itself so the tabs, the whole episode row and the buttons fit at once.
bool marqueeIsDense(BuildContext context) {
  final size = MediaQuery.sizeOf(context);
  final phonePortrait = size.height > size.width && size.width < 600;
  return !phonePortrait && size.height < 720;
}

/// Where the header starts: the tabs sit just under the toolbar, closer than
/// Nouveau's hero, which leaves room above its logo.
double marqueeHeaderTop(BuildContext context, UserPreferences prefs) =>
    math.min(
  nouveauHeroTop(context, prefs: prefs),
  TopToolbar.heightFor(context) + (marqueeIsDense(context) ? 12 : 24),
);

/// Marquee stacks the people, the reviews and the similar titles straight
/// under its header. The header draws the episodes itself.
const marqueeSectionOrder = [
  NouveauSection.people,
  NouveauSection.reviews,
  NouveauSection.discovery,
  NouveauSection.chapters,
  NouveauSection.extras,
  NouveauSection.collection,
  NouveauSection.books,
];

/// Builds the view model for a season or an episode of the show, on the
/// show's own server. An episode built with [seasonEpisodes] skips what the
/// page already has.
typedef MarqueeViewModelFactory =
    ItemDetailViewModel Function(
      String itemId, {
      AggregatedItem? cardItem,
      String? contextSeasonId,
      List<AggregatedItem>? seasonEpisodes,
    });

bool _isLoaded(ItemDetailViewModel vm) =>
    vm.state == ItemDetailState.ready && !vm.isCardCopy && vm.item != null;

/// A load that ended without the item, and will not get it by waiting.
bool _isTerminal(ItemDetailViewModel vm) =>
    vm.state == ItemDetailState.error || vm.state == ItemDetailState.blocked;

/// One season tab's view models: the season's own, for its episode list, and
/// one per episode that has been picked or loaded ahead.
class _Season {
  _Season(this.id, this.vm);

  final String id;
  final ItemDetailViewModel vm;
  final episodes = <String, ItemDetailViewModel>{};

  /// The picked episode. Null shows the season, which only happens on a
  /// phone held upright or a season with no episodes. Each season keeps its
  /// own, so the one on screen keeps its pick while the next loads.
  String? pickedId;

  /// Keeps the row's state, and its scroll, through the hero rebuilding
  /// around it when the picked item changes.
  final rowKey = GlobalKey<LockedFocusRowState<AggregatedItem>>();
  int rowIndex = 0;
  ScrollController? scroll;

  bool owns(ItemDetailViewModel other) =>
      identical(other, vm) || episodes.values.any((e) => identical(e, other));

  List<AggregatedItem> get rowItems => vm.episodes;
}

/// The top of a series' Marquee page: a tab per season under a Series tab,
/// then the hero of whatever is picked. A season tab puts its episodes in a
/// row under the hero and opens on the one to watch next. The Series tab puts
/// the season posters under the hero, and a picked poster shows its season
/// there, so each tab's hero only ever holds one kind of item.
///
/// Nothing is swapped onto the screen half loaded. A new season, or a newly
/// picked episode, stays off screen until its full item is in, and what was
/// there stays until then, so the hero changes once rather than blinking
/// through a partial copy.
class MarqueeHeader extends StatefulWidget {
  final ItemDetailViewModel seriesViewModel;
  final MarqueeViewModelFactory createViewModel;
  final UserPreferences prefs;
  final DetailSectionVisibility visibility;
  final String? selectedMediaSourceId;
  final ValueChanged<String?> onSelectedMediaSourceChanged;
  final FocusNode? initialFocusNode;
  final bool autoPlay;
  final bool actionsExpanded;
  final ValueChanged<bool> onActionsExpandedChanged;
  final ValueChanged<AggregatedItem>? onBackdropItemFocused;
  final bool Function() onNavigateDown;
  final String? openSeasonId;
  final String? openEpisodeId;

  /// Where the header says which item the page's details section describes.
  final ValueNotifier<NouveauDetailsSource?>? detailsFrom;

  const MarqueeHeader({
    super.key,
    required this.seriesViewModel,
    required this.createViewModel,
    required this.prefs,
    required this.visibility,
    required this.selectedMediaSourceId,
    required this.onSelectedMediaSourceChanged,
    required this.initialFocusNode,
    required this.autoPlay,
    required this.actionsExpanded,
    required this.onActionsExpandedChanged,
    required this.onNavigateDown,
    this.onBackdropItemFocused,
    this.openSeasonId,
    this.openEpisodeId,
    this.detailsFrom,
  });

  @override
  State<MarqueeHeader> createState() => MarqueeHeaderState();
}

class MarqueeHeaderState extends State<MarqueeHeader>
    with RouteAware
    implements NouveauHeaderFocus {
  static const _seriesTab = '';
  static const _pickSettle = Duration(milliseconds: 150);

  final _heroKey = GlobalKey<NouveauHeroState>();
  final _tabsKey = GlobalKey<NouveauSegmentedSelectorState<String>>();
  final _actionKeys = <String, GlobalKey<DetailActionButtonsState>>{};
  final _sourceIds = <String, String?>{};

  final _scopeNode = FocusNode(
    debugLabel: 'marqueeHeader',
    canRequestFocus: false,
    skipTraversal: true,
  );
  final _ownTabsEntryNode = FocusNode(
    debugLabel: 'marqueeTabs',
    skipTraversal: true,
  );
  final _rowNode = FocusNode(debugLabel: 'marqueeRow');
  final _retryNode = FocusNode(debugLabel: 'marqueeRetry');
  final _playNode = FocusNode(debugLabel: 'marqueePlay');
  final _seasonsRowNode = FocusNode(debugLabel: 'marqueeSeasons');

  /// The season tab that is selected. Null is the Series tab.
  _Season? _target;

  /// The season on screen. It trails [_target] until that one is loaded.
  _Season? _shown;

  /// The season poster picked on the Series tab, null for the series itself,
  /// and the view models of the posters picked or loaded ahead.
  String? _posterPick;
  final _posterVms = <String, ItemDetailViewModel>{};
  final _seasonsRowKey = GlobalKey<LockedFocusRowState<AggregatedItem>>();
  final _seasonsRevealKey = GlobalKey();

  /// What the hero shows. Only ever a loaded view model.
  late ItemDetailViewModel _hero = widget.seriesViewModel;

  String? _autoPlayItemId;
  Timer? _pickTimer;
  ModalRoute<dynamic>? _observedRoute;

  ItemDetailViewModel get _seriesVm => widget.seriesViewModel;

  bool get _isSeriesTab => _target == null;

  /// The screen's initial node is where Down from the navbar lands, and
  /// where focus comes back to when it is lost: the tabs, the top of the page,
  /// so the remote walks down through every level from there.
  FocusNode get _tabsEntryNode => widget.initialFocusNode ?? _ownTabsEntryNode;

  /// Opened on a season, nothing shows under the tabs until it is loaded,
  /// rather than the series flashing up first.
  bool get _awaitingFirstSeason => _target != null && _shown == null;

  /// The selected season cannot show: it failed to load, its episodes did,
  /// or parental controls block it. It shows why instead of the page.
  bool get _seasonFailed {
    if (!_awaitingFirstSeason) return false;
    final vm = _target!.vm;
    return _isTerminal(vm) || (_isLoaded(vm) && vm.episodesFailed);
  }

  /// A phone held upright gets the episode list. Not a TV, even a narrow
  /// one: the list is for touch, and a remote needs the row.
  bool _isPhonePortrait(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return !PlatformDetection.isTV &&
        size.height > size.width &&
        size.width < 600;
  }

  @override
  void initState() {
    super.initState();
    final openSeason = widget.openSeasonId;
    if (openSeason == null) {
      _autoPlayItemId = _seriesVm.itemId;
      return;
    }
    final pick = widget.openEpisodeId;
    _autoPlayItemId = pick ?? openSeason;
    final season = _Season(openSeason, _createVm(openSeason));
    _target = season;
    season.pickedId = pick;
    _landOnRow = PlatformDetection.isTV;
    if (pick != null) {
      season.episodes[pick] = _createVm(pick, contextSeasonId: openSeason);
      // Focus lands on the episode once the row is built.
      HubFocusMemory.clear(_hubKeyOf(season));
    }
  }

  /// Play from a menu opens the page with autoplay. Marquee starts it once
  /// what it plays is in the hero: the show, or the episode a season opens on.
  void _maybeAutoPlay() {
    if (!widget.autoPlay || _autoPlayStarted) return;
    final hero = _hero;
    final item = hero.item;
    if (item == null || !_isLoaded(hero) || hero.itemId != _autoPlayItemId) {
      return;
    }
    _autoPlayStarted = true;
    _onRow(hero, (row) {
      // This page without autoplay, so back from the player does not play
      // again. Not the episode's own page: its redirect to here would land
      // on top of the player.
      context.replace(
        Destinations.item(
          _seriesVm.itemId,
          serverId: _seriesVm.item?.serverId,
          openSeason: _target?.id,
          openEpisode: _target?.pickedId,
        ),
      );
      return row.playItem(
        context,
        item,
        resume: watchStateOf(item).hasProgress,
      );
    });
  }

  bool _autoPlayStarted = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // The show may be in the hero already, with nothing left to load.
    if (!_autoPlayStarted) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _maybeAutoPlay();
      });
    }
    final route = ModalRoute.of(context);
    if (route == null || route == _observedRoute) return;
    if (_observedRoute != null) routeLifecycleObserver.unsubscribe(this);
    _observedRoute = route;
    routeLifecycleObserver.subscribe(this, route);
  }

  /// Back from the player, the season's progress has moved on too, not only
  /// the series'. The screen puts the series' backdrop back on its way in, so
  /// the season's goes back over it a frame later.
  @override
  void didPopNext() {
    final poster = _posterVms[_posterPick];
    if (poster != null) unawaited(poster.syncUserDataIfStale());
    final season = _shown;
    if (season == null) return;
    unawaited(season.vm.syncUserDataIfStale());
    for (final vm in season.episodes.values) {
      unawaited(vm.syncUserDataIfStale());
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && identical(_shown, season)) _publishBackdrop(season);
    });
  }

  @override
  void dispose() {
    routeLifecycleObserver.unsubscribe(this);
    _pickTimer?.cancel();
    final target = _target;
    final shown = _shown;
    if (target != null) _retire(target);
    if (shown != null && !identical(shown, target)) _retire(shown);
    _retirePosters();
    _scopeNode.dispose();
    _ownTabsEntryNode.dispose();
    _rowNode.dispose();
    _retryNode.dispose();
    _playNode.dispose();
    _seasonsRowNode.dispose();
    super.dispose();
  }

  // ---------------------------------------------------------------------------
  // View models

  ItemDetailViewModel _createVm(
    String id, {
    AggregatedItem? card,
    String? contextSeasonId,
    List<AggregatedItem>? seasonEpisodes,
  }) {
    return widget.createViewModel(
        id,
        cardItem: card,
        contextSeasonId: contextSeasonId,
        seasonEpisodes: seasonEpisodes,
      )
      ..addListener(_onVmChanged)
      ..load();
  }

  void _disposeVm(ItemDetailViewModel vm) {
    vm.removeListener(_onVmChanged);
    vm.dispose();
    _actionKeys.remove(vm.itemId);
  }

  void _retire(_Season season) {
    _disposeVm(season.vm);
    for (final vm in season.episodes.values) {
      _disposeVm(vm);
    }
    season.episodes.clear();
    final scroll = season.scroll;
    if (scroll != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => scroll.dispose());
    }
  }

  void _retirePosters() {
    for (final vm in _posterVms.values) {
      _disposeVm(vm);
    }
    _posterVms.clear();
  }

  ItemDetailViewModel _posterVm(AggregatedItem season) => _posterVms
      .putIfAbsent(season.id, () => _createVm(season.id, card: season));

  ItemDetailViewModel _episodeVm(_Season season, AggregatedItem episode) {
    return season.episodes.putIfAbsent(
      episode.id,
      () => _createVm(
        episode.id,
        card: episode,
        contextSeasonId: season.id,
        seasonEpisodes: season.vm.episodes,
      ),
    );
  }

  /// Loads the cards either side of [index] ahead of a pick, so moving along
  /// the row finds them ready.
  void _loadAround(_Season season, int index) {
    final items = season.rowItems;
    for (var i = index - 1; i <= index + 1; i++) {
      if (i < 0 || i >= items.length) continue;
      _episodeVm(season, items[i]);
    }
  }

  void _onVmChanged() {
    if (!mounted) return;
    // A load reports back at once when it starts, which can be mid build.
    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _onVmChanged());
      return;
    }
    final retired = _promoteTarget();
    _syncHero();
    if (retired != null) _retire(retired);
    setState(() {});
    _runPending();
    _maybeAutoPlay();
  }

  /// Puts the selected season on screen once it, and the episode it opens on,
  /// are loaded. Returns the season it replaced, to be let go of once the hero
  /// no longer shows it.
  _Season? _promoteTarget() {
    final target = _target;
    if (target == null || identical(target, _shown)) return null;
    if (!_isLoaded(target.vm) ||
        !target.vm.episodesLoaded ||
        target.vm.episodesFailed) {
      return null;
    }
    // Without a link to an episode, the season opens on the one to watch
    // next. A phone held upright lists the episodes and picks none.
    if (target.pickedId == null && !_isPhonePortrait(context)) {
      final next = _resumeEpisode(target.vm.episodes);
      if (next != null) {
        target.pickedId = next.id;
        _episodeVm(target, next);
        // Play on a season, from its menu, plays the episode it opens on.
        if (_autoPlayItemId == target.id) _autoPlayItemId = next.id;
      }
    }
    // An episode that fails to load, or is blocked, leaves the season in
    // the hero.
    if (target.episodes[target.pickedId] case final vm? when _isTerminal(vm)) {
      target.pickedId = null;
    }
    final pick = target.pickedId;
    // A pick whose view model is not stored yet is still on its way: its
    // load reports back before it lands in the map.
    final pickVm = pick == null ? null : target.episodes[pick];
    if (pick != null && (pickVm == null || !_isLoaded(pickVm))) return null;

    final previous = _shown;
    _shown = target;
    _publishBackdrop(target);
    final items = target.rowItems;
    final pickIndex = pick == null
        ? 0
        : items.indexWhere((item) => item.id == pick);
    target.rowIndex = pickIndex < 0 ? 0 : pickIndex;
    if (pick != null) HubFocusMemory.set(_hubKeyOf(target), target.rowIndex);
    _loadAround(target, target.rowIndex);
    if (_focusRowOnShow || _landOnRow) {
      final landing = _landOnRow;
      _focusRowOnShow = false;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        // Play holds back until here, so it does not take focus first.
        _landOnRow = false;
        if (!identical(_shown, target)) return;
        // Only while the remote is still up here, not if it moved on. Coming
        // in, focus may be anywhere yet.
        if (landing ? !canClaimInitialFocus(context) : !hasFocusWithin) {
          return;
        }
        if (target.rowItems.isEmpty) {
          _focusTabs();
        } else {
          target.rowKey.currentState?.requestFocusAt(target.rowIndex);
        }
      });
    }
    return previous;
  }

  ItemDetailViewModel _resolveHero() {
    final season = _shown;
    if (season == null) {
      if (_posterPick == null) return _seriesVm;
      final poster = _posterVms[_posterPick];
      if (poster != null && _isLoaded(poster)) return poster;
      // The poster before it keeps the hero until this one is in, even while
      // its view model is not stored yet: its load reports back before that.
      return _posterVms.containsValue(_hero) ? _hero : _seriesVm;
    }
    // A season on its way in: the one on screen keeps the hero until then.
    if (!identical(season, _target)) return _hero;
    final pick = season.pickedId;
    if (pick == null) return season.vm;
    final picked = season.episodes[pick];
    if (picked != null && _isLoaded(picked)) return picked;
    return season.owns(_hero) ? _hero : season.vm;
  }

  void _syncHero() {
    final next = _resolveHero();
    if (identical(next, _hero)) return;
    _hero = next;
    _publishDetails();
    _runPending();
    if (_shown == null && _target == null) {
      _publishBackdropOf(identical(next, _seriesVm) ? null : next.item);
    }
  }

  void _publishDetails() {
    final hero = _hero;
    widget.detailsFrom?.value = identical(hero, _seriesVm)
        ? null
        : (viewModel: hero, mediaSourceId: _sourceIds[hero.itemId]);
  }

  // ---------------------------------------------------------------------------
  // Tabs and picks

  AggregatedItem? _seasonItemOf(String id) {
    for (final season in _seriesVm.seasons) {
      if (season.id == id) return season;
    }
    return null;
  }

  void _publishBackdrop(_Season? season) =>
      _publishBackdropOf(season?.vm.item);

  void _publishBackdropOf(AggregatedItem? item) {
    final target = item != null && item.backdropImageTags.isNotEmpty
        ? item
        : _seriesVm.item;
    if (target != null) widget.onBackdropItemFocused?.call(target);
  }

  void _activateTab(String value) {
    _pickTimer?.cancel();
    if (value == (_target?.id ?? _seriesTab)) {
      if (_seasonFailed && _target!.vm.state != ItemDetailState.blocked) {
        unawaited(_target!.vm.load());
      }
      // The Series tab again puts the series back in the hero.
      if (_isSeriesTab && _posterPick != null) {
        _posterPick = null;
        _syncHero();
        setState(() {});
      }
      return;
    }
    _autoPlayItemId = null;
    _playFor = null;
    // Back to the top, which the season posters may have scrolled away.
    _scrollPage((_) => 0);
    final leaving = _target;
    _focusRowOnShow =
        value != _seriesTab && PlatformDetection.isTV && hasFocusWithin;

    if (value == _seriesTab) {
      final shown = _shown;
      _target = null;
      _shown = null;
      _syncHero();
      if (leaving != null) _retire(leaving);
      if (shown != null && !identical(shown, leaving)) _retire(shown);
      _publishBackdrop(null);
      setState(() {});
      return;
    }

    // A poster picked on the Series tab has its season loaded already.
    _posterPick = null;
    final season = _Season(
      value,
      _posterVms.remove(value) ??
          _createVm(value, card: _seasonItemOf(value)),
    );
    // A season opens on its next episode, wherever its row was left.
    HubFocusMemory.clear(_hubKeyOf(season));
    _target = season;
    // A season that was on its way in and never made it on screen goes.
    if (leaving != null && !identical(leaving, _shown)) _retire(leaving);
    _onVmChanged();
    _retirePosters();
  }

  void _pick(AggregatedItem episode) {
    _pickTimer?.cancel();
    final season = _shown;
    if (season == null || !identical(season, _target)) return;
    if (episode.id != _menuFor) _menuFor = null;
    if (episode.id != _playFor) _playFor = null;
    if (episode.id == season.pickedId) return;
    _autoPlayItemId = null;
    season.pickedId = episode.id;
    _loadAround(season, season.rowIndex);
    _episodeVm(season, episode);
    _syncHero();
    setState(() {});
  }

  void _schedulePick(int index, AggregatedItem item) {
    _shown?.rowIndex = index;
    _pickTimer?.cancel();
    _pickTimer = Timer(_pickSettle, () {
      if (mounted) _pick(item);
    });
  }

  void _pickWithPointer(int index, AggregatedItem item) {
    final season = _shown;
    if (season == null) return;
    season.rowIndex = index;
    season.rowKey.currentState?.syncIndex(index);
    _pick(item);
  }

  String _hubKeyOf(_Season season) =>
      'marquee|${_seriesVm.itemId}|${season.id}';

  void _pickPoster(AggregatedItem season) {
    _pickTimer?.cancel();
    if (!_isSeriesTab || season.id == _posterPick) return;
    _autoPlayItemId = null;
    _posterPick = season.id;
    _posterVm(season);
    _syncHero();
    setState(() {});
  }

  void _schedulePosterPick(int index, AggregatedItem season) {
    _pickTimer?.cancel();
    _pickTimer = Timer(_pickSettle, () {
      if (mounted) _pickPoster(season);
    });
  }

  /// A click picks a poster, and a click on the picked one opens its season.
  void _tapPoster(int index, AggregatedItem season) {
    _seasonsRowKey.currentState?.syncIndex(index);
    if (season.id == _posterPick) {
      _openSeasonFromPoster(season);
    } else {
      _pickPoster(season);
    }
  }

  /// The posters go with the Series tab, so focus moves up to the season's
  /// tab rather than being left on nothing. On TV it goes on to the season's
  /// episode, like the tab itself.
  void _openSeasonFromPoster(AggregatedItem season) {
    final hadFocus = hasFocusWithin;
    _activateTab(season.id);
    if (!hadFocus) return;
    if (PlatformDetection.isTV) {
      // Now, before the posters go and focus drops to the cast below.
      _focusTabs();
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _focusTabs();
    });
  }

  // ---------------------------------------------------------------------------
  // Actions

  GlobalKey<DetailActionButtonsState> _actionKeyFor(ItemDetailViewModel vm) =>
      _actionKeys.putIfAbsent(
        vm.itemId,
        GlobalKey<DetailActionButtonsState>.new,
      );

  List<AggregatedItem> get _episodes => _shown?.vm.episodes ?? const [];

  /// Where a season was left: an episode part way through, else the first one
  /// not watched, else the first.
  AggregatedItem? _resumeEpisode(List<AggregatedItem> episodes) {
    for (final episode in episodes) {
      if (!episode.isPlayed && watchStateOf(episode).hasProgress) {
        return episode;
      }
    }
    for (final episode in episodes) {
      if (!episode.isPlayed) return episode;
    }
    return episodes.isEmpty ? null : episodes.first;
  }

  /// The episode waiting to play until its own action row is up.
  String? _playFor;

  /// Plays an episode through its own action row, so the version and tracks
  /// picked for it apply, not those of the episode in the hero. A wide screen
  /// picks it first, a phone builds its row off screen.
  void _play(AggregatedItem episode) {
    final season = _shown;
    if (season == null) return;
    _playFor = episode.id;
    _retryIfFailed(season, episode);
    if (_hero.itemId != episode.id) {
      if (_isPhonePortrait(context)) {
        setState(() => _menuVm = _episodeVm(season, episode));
      } else {
        final index = season.rowItems.indexWhere((e) => e.id == episode.id);
        if (index >= 0) _pickWithPointer(index, episode);
      }
    }
    _runPending();
  }

  /// A season picked with the remote takes focus to its episode once it is
  /// on screen.
  bool _focusRowOnShow = false;

  /// Opened on a season on TV, from an episode on Home say, focus starts on
  /// that episode's card rather than on Play.
  bool _landOnRow = false;

  /// The episode waiting for its menu until it is in the hero.
  String? _menuFor;

  /// An episode card's menu is the action row's, every action of it, so the
  /// two never differ. Picking the episode puts the row on it, and the menu
  /// opens once its hero is up.
  void _showEpisodeActions(int index, AggregatedItem episode) {
    _menuFor = episode.id;
    if (_shown case final season?) _retryIfFailed(season, episode);
    _pickWithPointer(index, episode);
    _runPending();
  }

  /// A phone keeps the season in the hero, so an episode's menu comes from an
  /// action row built off screen for it.
  ItemDetailViewModel? _menuVm;

  void _showPhoneEpisodeActions(AggregatedItem episode) {
    final season = _shown;
    if (season == null) return;
    _menuFor = episode.id;
    _retryIfFailed(season, episode);
    // The hero's own row serves the episode it shows.
    if (_hero.itemId != episode.id) {
      setState(() => _menuVm = _episodeVm(season, episode));
    }
    _runPending();
  }

  /// The loaded view model whose action row is built for [id], if any: the
  /// hero's, or the phone's off screen one.
  ItemDetailViewModel? _rowReadyFor(String id) {
    final menuVm = _menuVm;
    final vm = menuVm != null && menuVm.itemId == id ? menuVm : _hero;
    return vm.itemId == id && _isLoaded(vm) ? vm : null;
  }

  /// Runs [action] on [vm]'s action row once it is built.
  void _onRow(
    ItemDetailViewModel vm,
    Future<void> Function(DetailActionButtonsState row) action,
  ) {
    final key = _actionKeyFor(vm);
    WidgetsBinding.instance
      ..addPostFrameCallback((_) {
        final row = key.currentState;
        if (mounted && row != null) unawaited(action(row));
      })
      // A card that is already picked changes nothing on screen, so without
      // this the action waits for whatever draws the next frame.
      ..ensureVisualUpdate();
  }

  /// Episodes loaded again because Play or More asked for them.
  final _retrying = <String>{};

  /// An episode that failed to load ahead is loaded again when asked for.
  void _retryIfFailed(_Season season, AggregatedItem episode) {
    final vm = season.episodes[episode.id];
    if (vm == null || vm.state != ItemDetailState.error) return;
    _retrying.add(episode.id);
    unawaited(vm.load());
  }

  /// Opens the menu or starts the play that waits on an episode's row.
  void _runPending() {
    // A second failure gives up and says so, rather than waiting forever.
    for (final id in [?_menuFor, ?_playFor]) {
      if (!_retrying.contains(id)) continue;
      final vm = _shown?.episodes[id];
      if (vm == null || vm.state == ItemDetailState.loading) continue;
      _retrying.remove(id);
      if (vm.state != ItemDetailState.error) continue;
      if (_menuFor == id) _menuFor = null;
      if (_playFor == id) _playFor = null;
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.maybeOf(context)?.showSnackBar(
        SnackBar(content: Text(l10n.failedToLoad)),
      );
    }
    if (_menuFor case final id?) {
      if (_rowReadyFor(id) case final vm?) {
        _menuFor = null;
        _onRow(vm, (row) => row.showAllActions());
      }
    }
    if (_playFor case final id?) {
      if (_rowReadyFor(id) case final vm?) {
        _playFor = null;
        final item = vm.item!;
        _onRow(
          vm,
          (row) => row.playItem(
            context,
            item,
            resume: watchStateOf(item).hasProgress,
          ),
        );
      }
    }
  }

  /// In the middle of the screen, like the action row's own menu.
  void _showMenu(AggregatedItem item) =>
      showContextMenu(context, item, centered: true);

  // ---------------------------------------------------------------------------
  // Focus chain

  @override
  bool get hasFocusWithin => _scopeNode.hasFocus;

  bool get _hasSeasonsRow =>
      _isSeriesTab &&
      _seriesVm.seasons.isNotEmpty &&
      _seasonsRowNode.context != null;

  @override
  bool get canFocusBottom =>
      _hasSeasonsRow || (_heroKey.currentState?.canFocusBottom ?? false);

  @override
  bool focusBottom() {
    if (_hasSeasonsRow) {
      _seasonsRowNode.requestFocus();
      return true;
    }
    return _heroKey.currentState?.focusBottom() ?? false;
  }

  bool _focusTabs() {
    final tabs = _tabsKey.currentState;
    if (tabs == null) return false;
    tabs.requestFocusAt(_target?.id ?? _seriesTab);
    return true;
  }

  bool _focusRetry() {
    if (_retryNode.context?.mounted != true) return false;
    _retryNode.requestFocus();
    return true;
  }

  bool _focusRow() {
    if (_shown == null || _rowNode.context == null) return false;
    _rowNode.requestFocus();
    return true;
  }

  bool _belowTabs() =>
      (_seasonFailed && _focusRetry()) ||
      (_heroKey.currentState?.focusOverview() ?? false) ||
      _focusRow() ||
      (_heroKey.currentState?.focusBottom() ?? false);

  bool _aboveRow() =>
      (_heroKey.currentState?.focusOverview() ?? false) || _focusTabs();

  bool _belowActions() {
    if (_hasSeasonsRow) {
      _seasonsRowNode.requestFocus();
      return true;
    }
    return widget.onNavigateDown();
  }

  /// Puts the posters' bottom edge near the screen's, whether focus came
  /// down from the buttons or up from further down the page, so the posters
  /// show whole with the synopsis still above them.
  void _revealSeasons() => _scrollPage((pixels) {
    final box = _seasonsRevealKey.currentContext?.findRenderObject();
    final viewport = box == null ? null : RenderAbstractViewport.maybeOf(box);
    if (viewport == null) return pixels;
    // A little room under them for the focused poster's shadow.
    return viewport.getOffsetToReveal(box!, 1).offset + 24;
  });

  /// After the frame, so it wins over the page's own reveal of the header.
  void _scrollPage(double Function(double pixels) to) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final position = Scrollable.maybeOf(
        context,
        axis: Axis.vertical,
      )?.position;
      if (position == null) return;
      final target = to(
        position.pixels,
      ).clamp(position.minScrollExtent, position.maxScrollExtent);

      if (target == position.pixels) return;
      unawaited(
        position.animateTo(
          target,
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
        ),
      );
    });
  }

  // ---------------------------------------------------------------------------
  // Build

  @override
  Widget build(BuildContext context) {
    final phonePortrait = _isPhonePortrait(context);
    final dense = marqueeIsDense(context);
    final season = _shown;
    final heroVm = _hero;
    final isSeries = identical(heroVm, _seriesVm);
    // A poster picked on the Series tab keeps the series in the hero, with
    // the season's name in the status pill's place and its synopsis. The
    // buttons go to the season.
    final poster = season == null && !isSeries ? heroVm.item : null;
    final heroItem = poster != null
        ? _seriesVm.item!
        : heroVm.item ?? _seriesVm.item!;
    final posterOverview = cleanOverview(poster?.overview?.trim());
    final showRow = season != null && !phonePortrait;
    final sourceKey = heroVm.itemId;
    final awaiting = _awaitingFirstSeason;

    final hero = NouveauHero(
      key: _heroKey,
      item: heroItem,
      viewModel: poster != null ? _seriesVm : heroVm,
      actionsViewModel: poster != null ? heroVm : null,
      badgeLabel: poster?.name,
      overviewText: posterOverview.isEmpty ? null : posterOverview,
      prefs: widget.prefs,
      visibility: widget.visibility,
      selectedMediaSourceId: isSeries
          ? widget.selectedMediaSourceId
          : _sourceIds[sourceKey],
      onSelectedMediaSourceChanged: isSeries
          ? widget.onSelectedMediaSourceChanged
          : (id) {
              setState(() => _sourceIds[sourceKey] = id);
              _publishDetails();
              heroVm.load(mediaSourceId: id);
            },
      initialFocusNode: _playNode,
      // Marquee starts it itself, see [_maybeAutoPlay].
      autoPlay: false,
      actionsExpanded: widget.actionsExpanded,
      onActionsExpandedChanged: widget.onActionsExpandedChanged,
      actionButtonsKey: _actionKeyFor(heroVm),
      onNavigateDown: _belowActions,
      aboveActions: showRow ? _buildRow(context, season) : null,
      aboveActionsFocusNode: showRow ? _rowNode : null,
      upFocusNode: _tabsEntryNode,
      titleBelowLogo: heroItem.type == 'Episode' || heroItem.type == 'Season'
          ? heroItem.name
          : null,
      centeredOnPhone: true,
      genresBelowLogo: true,
      steadyHeight: !phonePortrait,
      showEndTime: true,
      showPlaybackProgress: false,
      dense: dense,
      // Picking a card swaps the action row, and focus stays on the card.
      claimActionsFocus: !_landOnRow && !_scopeNode.hasFocus,
      // The genres and the availability are the show's, on the Series tab.
      showGenresAndStatus: season == null,
      showTechnicalDetails: false,
      trackSummary: NouveauTrackSummaryPlace.afterActions,
      overviewToActionsGap: dense ? 18 : 24,
    );

    return Focus(
      focusNode: _scopeNode,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTabs(context),
          SizedBox(
            height: phonePortrait
                ? 20
                : dense
                ? nouveauDenseHeroGap
                : 32,
          ),
          if (_seasonFailed)
            _buildSeasonError(context, _target!)
          else
            ExcludeFocus(
              excluding: awaiting,
              child: IgnorePointer(
                ignoring: awaiting,
                child: AnimatedOpacity(
                  opacity: awaiting ? 0 : 1,
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOut,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // A phone has no row to hold steady, so its hero takes
                      // just the room it needs.
                      if (phonePortrait)
                        hero
                      else
                        _NoShrink(
                          key: ValueKey(_target?.id ?? _seriesTab),
                          child: hero,
                        ),
                      if (_isSeriesTab && _seriesVm.seasons.isNotEmpty) ...[
                        // Closer than a section, since the posters go with
                        // the hero above them. The buttons already leave room
                        // under them for their focus shadow.
                        SizedBox(height: dense ? 10 : 12),
                        _buildSeasonsRow(context, phonePortrait),
                        // The page puts less under the header than between
                        // its sections, and Cast is one of them.
                        if (phonePortrait)
                          const SizedBox(
                            height:
                                NouveauSpacing.mobileSectionGap -
                                NouveauSpacing.mobileHeroToSection,
                          ),
                      ],
                      if (season != null && phonePortrait) ...[
                        const SizedBox(height: NouveauSpacing.mobileSectionGap),
                        MarqueeEpisodeList(
                          episodes: _episodes,
                          loading: !season.vm.episodesLoaded,
                          imageUrlOf: _episodeImageUrl,
                          onPlay: _play,
                          onMore: _showPhoneEpisodeActions,
                        ),
                        // Never the hero's, whose row has the same key.
                        if (_menuVm case final vm?
                            when season.owns(vm) &&
                                _isLoaded(vm) &&
                                !identical(vm, heroVm))
                          Offstage(
                            child: DetailActionButtons(
                              key: _actionKeyFor(vm),
                              viewModel: vm,
                              itemId: vm.itemId,
                              selectedMediaSourceId: _sourceIds[vm.itemId],
                              onSelectedMediaSourceChanged: (id) {
                                setState(() => _sourceIds[vm.itemId] = id);
                                vm.load(mediaSourceId: id);
                              },
                              modernStyle: true,
                              nouveauStyle: true,
                              claimFocus: false,
                            ),
                          ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  /// The detail page's own error or lock, for the one season that cannot
  /// show. Only an error can be retried.
  Widget _buildSeasonError(BuildContext context, _Season season) {
    final l10n = AppLocalizations.of(context);
    final vm = season.vm;
    final blocked = vm.state == ItemDetailState.blocked;
    final error = vm.error;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            blocked
                ? l10n.itemBlockedByParentalControls
                : error == null
                ? l10n.failedToLoad
                : describeError(error, l10n),
            style: const TextStyle(color: Colors.white54),
          ),
          if (!blocked) ...[
            const SizedBox(height: 16),
            FilledButton(
              focusNode: _retryNode,
              onPressed: () => unawaited(vm.load()),
              child: Text(l10n.retry),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildTabs(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final seasons = _seriesVm.seasons;
    final values = [_seriesTab, for (final season in seasons) season.id];

    String label(String value) {
      if (value == _seriesTab) return l10n.marqueeSeriesTab;
      final season = _seasonItemOf(value);
      final name = season?.name.trim() ?? '';
      if (name.isNotEmpty) return name;
      final number = season?.indexNumber;
      return number == null ? '' : l10n.seasonNumber(number);
    }

    return Focus(
      focusNode: _tabsEntryNode,
      onFocusChange: (hasFocus) {
        if (hasFocus && _tabsEntryNode.hasPrimaryFocus) _focusTabs();
      },
      // As wide as the hero's text, so a long show scrolls its tabs there
      // instead of running across the backdrop.
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: nouveauHeroMaxWidth(MediaQuery.sizeOf(context)),
        ),
        child: NouveauSegmentedSelector<String>(
        key: _tabsKey,
        values: values,
        selectedValue: _target?.id ?? _seriesTab,
        labelBuilder: label,
        onValueActivated: _activateTab,
        activateSelected: true,
        // A new key per tab, so the bulbs chase round each time one is
        // picked, and on while its season loads.
        selectedOverlay: MarqueeBulbs(
          key: ValueKey(_target?.id ?? _seriesTab),
          chasing:
              _target != null && !identical(_target, _shown) && !_seasonFailed,
        ),
        onNavigateUp: NavigationLayout.focusNavbar,
        onNavigateDown: _belowTabs,
        height: _isPhonePortrait(context) ? 44 : 40,
      ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Season row: the season's card, then its episodes

  String? _episodeImageUrl(AggregatedItem item) {
    final tag = item.primaryImageTag;
    if (tag == null) return null;
    return _seriesVm.imageApi.getPrimaryImageUrl(
      item.id,
      maxHeight: 360,
      tag: tag,
    );
  }

  Widget _buildRow(BuildContext context, _Season season) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : MediaQuery.sizeOf(context).width;
        final compact =
            !PlatformDetection.isTV &&
            MediaQuery.sizeOf(context).shortestSide < 600;
        final gap = PlatformDetection.isTV
            ? NouveauSpacing.tvRailItemGap
            : compact
            ? NouveauSpacing.compactWideRailItemGap
            : NouveauSpacing.railItemGap;
        // One more card across on a short screen, so the row is shorter.
        final visible =
            (PlatformDetection.isTV
                ? NouveauSpacing.tvEpisodeVisibleItemCount
                : compact
                ? 2.4
                : NouveauSpacing.episodeVisibleItemCount) +
            (marqueeIsDense(context) ? 1 : 0);
        final cardWidth = (width - visible.floor() * gap) / visible;
        final imageHeight = cardWidth * 9 / 16;
        // Room for the focused card to grow and cast its shadow.
        final railHeight = imageHeight + 16;
        final itemExtent = cardWidth + gap;

        final items = season.rowItems;
        final scroll = season.scroll ??= ScrollController(
          initialScrollOffset: season.rowIndex * itemExtent,
        );
        final nextUp = _nextUpId();
        final pointer = !PlatformDetection.isTV;

        return SizedBox(
          width: double.infinity,
          height: railHeight,
          child: ScrollEdgeArrows(
            controller: scroll,
            child: LockedFocusRow<AggregatedItem>(
              key: season.rowKey,
              items: items,
              itemKey: (item, _) => '${item.serverId}|${item.id}',
              hubKey: _hubKeyOf(season),
              focusNode: _rowNode,
              controller: scroll,
              height: railHeight,
              itemExtent: itemExtent,
              clipBehavior: Clip.none,
              onTap: (_, item) => _play(item),
              onLongPress: _showEpisodeActions,
              onIndexChanged: _schedulePick,
              onVerticalNavigation: (isUp) => isUp
                  ? _aboveRow()
                  : (_heroKey.currentState?.focusBottom() ?? false),
              itemBuilder: (context, item, index, isFocused) {
                final picked = season.pickedId == item.id;
                Widget card = NouveauLandscapeMediaCard(
                  item: item,
                  imageUrl: _episodeImageUrl(item),
                  width: cardWidth,
                  imageHeight: imageHeight,
                  compactLayout: compact,
                  hideDetails: true,
                  isNextUp: item.id == nextUp,
                  isFocused: isFocused,
                  suppressArtworkFocus: false,
                  isSelected: picked,
                  onArtworkSelect: pointer
                      ? () => _pickWithPointer(index, item)
                      : () => _play(item),
                  onPlay: pointer ? () => _play(item) : null,
                  // On TV it only marks the card, as small as the watched tick.
                  playButtonSize: PlatformDetection.isTV ? 26 : null,
                  onMore: pointer
                      ? () => _showEpisodeActions(index, item)
                      : null,
                  alwaysShowControls: pointer && compact,
                  onContextAction: () => _showEpisodeActions(index, item),
                );
                if (pointer) {
                  // The mouse on its way to a card loads it ahead of the
                  // click.
                  card = MouseRegion(
                    onEnter: (_) => _episodeVm(season, item),
                    child: card,
                  );
                }
                return Padding(
                  padding: EdgeInsets.only(
                    right: index < items.length - 1 ? gap : 0,
                  ),
                  child: card,
                );
              },
            ),
          ),
        );
      },
    );
  }

  String? _nextUpId() {
    for (final episode in _episodes) {
      if (!episode.isPlayed) return episode.id;
    }
    return null;
  }

  // ---------------------------------------------------------------------------
  // Series tab: one poster per season

  Widget _buildSeasonsRow(BuildContext context, bool phonePortrait) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final seasons = _seriesVm.seasons;

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : MediaQuery.sizeOf(context).width;
        // Sized like the Similar rail's posters, title on the artwork.
        final gap = phonePortrait
            ? NouveauSpacing.compactNarrowRailItemGap
            : NouveauSpacing.railItemGap;
        final visible = phonePortrait
            ? 2.6
            : NouveauSpacing.discoveryVisibleItemCount;
        final posterWidth = (width - visible.floor() * gap) / visible;
        final posterHeight = posterWidth * 3 / 2;
        final rowHeight = posterHeight;

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.seasonCount(seasons.length),
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(
              height: phonePortrait
                  ? NouveauSpacing.mobileTitleToContent
                  : NouveauSpacing.titleToContent,
            ),
            SizedBox(
              key: _seasonsRevealKey,
              width: double.infinity,
              height: rowHeight,
              child: LockedFocusRow<AggregatedItem>(
                key: _seasonsRowKey,
                items: seasons,
                itemKey: (item, _) => item.id,
                hubKey: 'marquee|${_seriesVm.itemId}|seasons',
                focusNode: _seasonsRowNode,
                height: rowHeight,
                itemExtent: posterWidth + gap,
                clipBehavior: Clip.none,
                onTap: (_, season) => _openSeasonFromPoster(season),
                onLongPress: (_, season) => _showMenu(season),
                onIndexChanged: _schedulePosterPick,
                onFocusChange: (has) {
                  if (has) _revealSeasons();
                },
                onVerticalNavigation: (isUp) {
                  if (!isUp) return widget.onNavigateDown();
                  _scrollPage((_) => 0);
                  return _heroKey.currentState?.focusBottom() ?? false;
                },
                itemBuilder: (context, season, index, isFocused) {
                  final tag = season.primaryImageTag;
                  final pointer = !PlatformDetection.isTV;
                  Widget poster = NouveauPosterCard(
                    imageUrl: tag == null
                        ? null
                        : _seriesVm.imageApi.getPrimaryImageUrl(
                            season.id,
                            maxHeight: 540,
                            tag: tag,
                          ),
                    title: season.name,
                    width: posterWidth,
                    height: posterHeight,
                    isFocused: isFocused,
                    isSelected: season.id == _posterPick,
                    isFavorite: season.isFavorite,
                    isPlayed: season.isPlayed,
                    placeholderIcon: Icons.video_library_outlined,
                    // A phone opens the season at once: its synopsis is in
                    // the season's own page, right there.
                    onTap: pointer && !phonePortrait
                        ? () => _tapPoster(index, season)
                        : () => _openSeasonFromPoster(season),
                    onLongPress: () => _showMenu(season),
                  );
                  if (pointer) {
                    // The mouse on its way to a poster loads it ahead of the
                    // click.
                    poster = MouseRegion(
                      onEnter: (_) => _posterVm(season),
                      child: poster,
                    );
                  }
                  return Padding(
                    padding: EdgeInsets.only(
                      right: index < seasons.length - 1 ? gap : 0,
                    ),
                    child: poster,
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Never gets shorter than the tallest child it has held, with that child on
/// its bottom edge, so picking a shorter item never pulls what sits under it
/// up. A new key, or a new width, starts it over.
class _NoShrink extends SingleChildRenderObjectWidget {
  const _NoShrink({super.key, super.child});

  @override
  RenderObject createRenderObject(BuildContext context) => _RenderNoShrink();
}

class _RenderNoShrink extends RenderShiftedBox {
  _RenderNoShrink() : super(null);

  double _height = 0;
  double? _width;

  @override
  void performLayout() {
    final child = this.child;
    if (child == null) {
      size = constraints.smallest;
      return;
    }
    if (_width != constraints.maxWidth) _height = 0;
    _width = constraints.maxWidth;
    child.layout(constraints, parentUsesSize: true);
    _height = math.max(_height, child.size.height);
    size = constraints.constrain(Size(child.size.width, _height));
    (child.parentData! as BoxParentData).offset = Offset(
      0,
      size.height - child.size.height,
    );
  }
}
