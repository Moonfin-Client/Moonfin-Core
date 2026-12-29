import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/scheduler.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';

import '../../../../data/models/aggregated_item.dart';
import '../../../../data/repositories/item_mutation_repository.dart';
import '../../../../data/services/seerr/seerr_api_models.dart';
import '../../../../data/viewmodels/seerr_media_detail_view_model.dart';
import '../../../../data/viewmodels/item_detail_view_model.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../preference/detail_metadata_layout.dart';
import '../../../../preference/detail_section_layout.dart';
import '../../../../preference/seerr_preferences.dart';
import '../../../../preference/user_preferences.dart';
import '../collection_sort_dialog.dart';
import '../../../../util/item_watch_state.dart';
import '../../../../util/overview_text.dart';
import '../../../navigation/destinations.dart';
import '../../../navigation/playback_launcher.dart';
import '../../../navigation/route_lifecycle_observer.dart';
import '../../../widgets/status_pill.dart';
import '../../../../util/platform_detection.dart';
import '../../../../util/playback_time_label.dart';
import '../../../widgets/bottom_nav/bottom_navbar.dart';
import '../../../widgets/settings/settings_panel.dart';
import '../../../widgets/skeleton/skeleton_shimmer.dart';
import '../../../widgets/focus/can_claim_initial_focus.dart';
import '../../../widgets/focus/hub_focus_memory.dart';
import '../../../widgets/navigation_layout.dart';
import '../../../widgets/quick_return_wrapper.dart';
import '../../../widgets/seerr/seerr_item_status.dart';
import '../../../widgets/seerr/seerr_request_dialog.dart';
import '../../../../util/seerr_credits.dart';
import '../../../widgets/add_to_playlist_dialog.dart';
import '../../../widgets/track_action_dialog.dart';
import '../../browse/library_selection_cards.dart';
import '../detail_episode_images.dart';
import '../detail_backdrop.dart';
import '../detail_layout_metrics.dart';
import '../detail_page.dart';
import '../detail_selection.dart';
import '../item_detail_screen.dart';
import '../upcoming_episode_badge.dart';
import '../minimalist/widgets/minimalist_episodes_section.dart';
import 'marquee_bulbs.dart';
import 'marquee_collection.dart';
import 'marquee_details_tab.dart';
import 'marquee_hero.dart';
import 'marquee_info_line.dart';
import 'marquee_layout.dart';
import 'marquee_lists.dart';
import 'marquee_loaders.dart';
import 'marquee_media_line.dart';
import 'marquee_music.dart';
import 'marquee_person.dart';
import 'marquee_people.dart';
import 'marquee_phone_episodes.dart';
import 'marquee_rows.dart';
import '../../../widgets/seerr/seerr_collection_banner.dart';
import 'marquee_series.dart';
import 'marquee_skeleton.dart';
import 'marquee_tabs.dart';
import 'marquee_theme.dart';
import 'marquee_ticket.dart';
import 'marquee_types.dart';
import '../detail_hold.dart';

/// The Marquee details page: every part of the page sits behind a tab ringed
/// with bulbs, over the title and a ticket-shaped Play button. It draws every
/// item type itself, at a TV, desktop and phone layout.
class MarqueeDetailContent extends StatefulWidget {
  final ItemDetailViewModel viewModel;
  final UserPreferences prefs;
  final ValueListenable<String?> backdropUrl;
  final String? selectedMediaSourceId;
  final ValueChanged<String?> onSelectedMediaSourceChanged;
  final FocusNode? initialFocusNode;
  final bool autoPlay;
  final bool actionsExpanded;
  final ValueChanged<bool> onActionsExpandedChanged;
  final ValueChanged<bool>? onToggleNavbar;

  /// Plays the item from a chapter's start.
  final ValueChanged<Duration>? onPlayFromChapter;

  const MarqueeDetailContent({
    super.key,
    required this.viewModel,
    required this.prefs,
    required this.backdropUrl,
    this.selectedMediaSourceId,
    required this.onSelectedMediaSourceChanged,
    this.initialFocusNode,
    this.autoPlay = false,
    required this.actionsExpanded,
    required this.onActionsExpandedChanged,
    this.onToggleNavbar,
    this.onPlayFromChapter,
  });

  @override
  State<MarqueeDetailContent> createState() => _MarqueeDetailContentState();
}

/// One block of a tab's content and the node D-pad focus enters it by.
typedef _Section = ({FocusNode? node, Widget child});

class _MarqueeDetailContentState extends State<MarqueeDetailContent>
    with
        CollectionPage<MarqueeDetailContent>,
        DetailPage<MarqueeDetailContent>,
        RouteAware {
  MarqueeTab _tab = MarqueeTab.main;
  final _seen = <MarqueeTab>{};

  /// The season tab on screen, by id; null for the fixed tabs.
  String? _seasonId;

  /// The episode the hero shows on a season tab, on TV and desktop. Null
  /// until one is picked, which leaves the season's default.
  String? _pickedId;

  /// The book picked in a book's series row, on TV and desktop. Null, or
  /// the page's own book, leaves the page's book in the hero. The other tabs
  /// follow it, and it stays as tabs change.
  String? _bookId;

  /// The book the hero shows, which the chapters and the other tabs follow:
  /// the page's item, or the picked book. Set as the page builds.
  late AggregatedItem _tabItem;
  late ItemDetailViewModel _tabVm;

  /// The season poster picked on the Series tab, on TV and desktop. The
  /// hero shows that season; null shows the show.
  String? _posterId;

  /// The season or episode the hero shows right now, once its model is in.
  String? _shownId;

  /// The last pick whose model was ready. It keeps the hero while the next
  /// pick loads, so nothing flashes and the page keeps its height.
  String? _heldId;
  Timer? _pickTimer;
  MarqueeItemModels? _models;
  final _rowKeys = <String, GlobalKey<DetailActionButtonsState>>{};

  /// The version picked for [id], or the one its Resume belongs to.
  String? _sourceOf(String id) => _models?.peek(id)?.pickedMediaSourceId;

  /// The strip's item last frame, to put focus back on Play when the strip
  /// changes under it.
  String? _stripFor;
  bool _openTaken = false;
  bool _redirecting = false;

  /// The tab node focus goes back to, for the tab on screen.
  FocusNode? _currentTabNode;

  /// The stops below the strip on the tab on screen, top to bottom.
  List<FocusNode> _stops = const [];

  ItemDetailViewModel get _vm => widget.viewModel;

  @override
  ItemDetailViewModel get pageViewModel => widget.viewModel;

  @override
  UserPreferences get pagePrefs => widget.prefs;

  @override
  ValueChanged<bool>? get pageNavbarToggle => null;

  /// Only the first tab has the collection's titles.
  @override
  String? get openGroup => _tab == MarqueeTab.main ? null : '';

  /// The row keeps its titles until all have loaded, and Shift+click counts by
  /// what is in it.
  @override
  List<AggregatedItem> inShownOrder(List<AggregatedItem> titles) {
    final rest = {for (final f in titles) f.id: f};
    return [for (final f in _shownFilms) ?rest.remove(f.id), ...rest.values];
  }

  @override
  void openTitles() => _openTab(MarqueeTab.main);

  /// The cards go straight to the bar, so the tabs over them come after that.
  @override
  void leaveBarUp() => _toTabs();

  /// The row has the focus itself, and knows the card.
  @override
  bool focusLastCard() {
    final row = pageNode('row-films');
    if (row.context?.mounted != true) return false;
    _focus(row);
    return true;
  }

  FocusNode _tabNode(MarqueeTab tab) => pageNode('tab-${tab.name}');

  FocusNode _seasonNode(AggregatedItem season) =>
      pageNode('season-${season.id}');

  @override
  void dispose() {
    _pickTimer?.cancel();
    _models?.dispose();
    super.dispose();
  }

  /// The stop that had focus when the player, or another page, went on top.
  /// Back here focus goes back to it, so an episode played from its row has
  /// focus again. Left to TV's route observer, a page that lost track of its
  /// focus meanwhile hands it to the first tab.
  FocusNode? _coveredFrom;

  @override
  void didPushNext() {
    _coveredFrom = _stops.where((s) => s.hasFocus).firstOrNull;
    // A season's More menu still waiting for its buttons would open over
    // the page on top.
    _menuWhenShown = null;
  }

  @override
  void didPopNext() {
    final stop = _coveredFrom;
    _coveredFrom = null;
    if (stop != null && !stop.hasFocus) _focus(stop);
  }

  /// What the page last drew of each model on screen.
  final _drawn = <String, Object>{};

  /// A picked card's or season's model changed. Only one on screen counts
  /// (the pick, or the last one held while it loads), and only when what the
  /// page draws of it changed: its state, item and ratings. The strip, media
  /// line and Episode details follow their model on their own. Of the rest
  /// of its loading only the cast and extras a picked episode shows rebuild
  /// the page.
  void _onModelChanged(ItemDetailViewModel vm) {
    if (!mounted) return;
    final id = vm.itemId;
    if (id != _targetId &&
        id != _heldId &&
        id != _nextFilmId &&
        id != _offstageId) {
      return;
    }
    // Settled actions too: a season's More menu waits for them.
    final look = (
      vm.state,
      vm.item,
      vm.isCardCopy,
      vm.ratings,
      vm.actionsSettled,
      // The actors getter builds a new list on each call, so this compares
      // the stored list it merges in.
      vm.parentActors,
      vm.features,
    );
    // Another tab shows the picked book's similar titles and details, which
    // come after its item.
    final tabFollows =
        _bookId != null && id == _targetId && _tab != MarqueeTab.main;
    if (_drawn[id] == look && !tabFollows) return;
    // A load reports back at once when it starts, which can be mid build.
    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _onModelChanged(vm));
      return;
    }
    _drawn[id] = look;
    setState(() {});
  }

  /// The card or season the hero is after, as of the last build.
  String? _targetId;

  /// The film a collection's Play starts, whose file the media line shows.
  String? _nextFilmId;

  MarqueeItemModels get _itemModels => _models ??= MarqueeItemModels(
    serverId: _vm.item?.serverId,
    onChanged: _onModelChanged,
  );

  /// Loads the cards either side of [index] ahead, so moving along the row
  /// finds them ready, as v1 did.
  void _preloadAround(List<AggregatedItem> items, int index) {
    for (var i = index - 1; i <= index + 1; i++) {
      if (i >= 0 && i < items.length) _itemModels.of(items[i]);
    }
  }

  bool _playClaimed = false;

  /// The page opened on this episode: on TV its card takes the first
  /// focus, rather than Play.
  bool _claimEpisode = false;

  /// Play takes focus once the page is up, on TV and desktop. The shared row
  /// leaves that to Marquee, whose rows come and go as picks change. Opened
  /// on an episode, TV focuses its card instead, once its row is in.
  void _claimPlay([int attempt = 0]) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !canClaimInitialFocus(context)) return;
      if (SettingsPanel.isOpenNotifier.value) return;
      final row = pageNode('episodes');
      final target = !_claimEpisode
          ? widget.initialFocusNode
          : row.context?.mounted == true
          ? entryFor(row)
          : null;
      if (target != null &&
          target.context?.mounted == true &&
          target.canRequestFocus) {
        target.requestFocus();
      }
      // Focus lands a microtask later. Checking then, not on the next try,
      // keeps an arrow pressed in between from being undone.
      scheduleMicrotask(() {
        if (!mounted || target?.hasFocus == true) return;
        if (!PlatformDetection.isTV) return;
        var next = attempt + 1;
        if (next >= 60) {
          // The row never came: Play after all.
          if (!_claimEpisode) return;
          _claimEpisode = false;
          next = 0;
        }
        Future<void>.delayed(const Duration(milliseconds: 50), () {
          if (mounted) _claimPlay(next);
        });
      });
    });
  }

  FocusNode get _downProxy => pageNode('actions-down');

  FocusNode get _synopsisNode => pageNode('synopsis');

  /// The synopsis takes focus only while it is on screen and cut short.
  bool get _synopsisFocusable => _synopsisNode.context?.mounted == true;

  /// Scrolls the page a step when focus has nowhere further to go, so a tab
  /// with little to focus still shows what is below.
  void _scrollPage({required bool down}) {
    if (!pageScroll.hasClients) return;
    final position = pageScroll.position;
    pageScroll.animateTo(
      (position.pixels + (down ? 300 : -300)).clamp(
        0.0,
        position.maxScrollExtent,
      ),
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
    );
  }

  // ---- Focus ---------------------------------------------------------------

  void _focus(FocusNode node, {double alignment = 0.35}) {
    final target = entryFor(node);
    if (target.context?.mounted != true) return;
    target.requestFocus();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final ctx = node.context;
      if (!mounted || ctx == null || !ctx.mounted || offScreen(ctx) == 0) {
        return;
      }
      Scrollable.ensureVisible(
        ctx,
        alignment: alignment,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
      );
    });
  }

  void _toStrip() {
    final last = lastActionFocus;
    final node = last != null && last.context?.mounted == true
        ? last
        : widget.initialFocusNode;
    node?.requestFocus();
    if (pageScroll.hasClients) {
      pageScroll.animateTo(
        0,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
      );
    }
  }

  void _toTabs() {
    final node = _currentTabNode ?? _tabNode(_tab);
    if (node.context?.mounted == true) node.requestFocus();
  }

  /// Down from the strip: the first stop, or a page further down when the
  /// tab has nothing to focus.
  void _belowStrip() {
    // Up from the titles goes past the sort control then.
    if (selecting && _sortNode.context?.mounted == true) {
      return _focus(_sortNode);
    }
    final first = _stops.firstOrNull;
    if (first != null) return _focus(first);
    _scrollPage(down: true);
  }

  /// Up from the strip: the synopsis when it takes focus, else the tabs. The
  /// selection bar comes before either.
  void _aboveStrip() {
    if (selecting) {
      toNavbar();
    } else if (_synopsisFocusable) {
      _synopsisNode.requestFocus();
    } else {
      _toTabs();
    }
  }

  /// The Series tab is on screen (not a season, not another tab).
  bool _onSeriesTab = false;

  @override
  void moveUp(FocusNode node) {
    final i = _stops.indexOf(node);
    // On TV, back up to the season posters shows the whole hero again, so
    // the picked season's synopsis is in view with them.
    if (i == 1 &&
        _onSeriesTab &&
        PlatformDetection.isTV &&
        _stops.first == pageNode('row-seasons')) {
      final target = entryFor(_stops.first);
      if (target.context?.mounted == true) {
        target.requestFocus();
        if (pageScroll.hasClients) {
          pageScroll.animateTo(
            0,
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
          );
        }
        return;
      }
    }
    if (i > 0) return _focus(_stops[i - 1]);
    _toStrip();
  }

  @override
  void moveDown(FocusNode node) {
    final i = _stops.indexOf(node);
    if (i >= 0 && i + 1 < _stops.length) return _focus(_stops[i + 1]);
    // The last stop: the rest of the tab, a review for instance, may still
    // be further down.
    _scrollPage(down: true);
  }

  bool Function(bool isUp) _vertical(FocusNode node) => (isUp) {
    rememberRowCard(node);
    isUp ? moveUp(node) : moveDown(node);
    return true;
  };

  void _select(
    List<MarqueeTab> tabs,
    List<AggregatedItem> seasons,
    int index,
    MarqueeMetrics m,
  ) {
    // On TV the remote goes on to the episode the season opens on.
    if (index >= tabs.length) {
      return _openSeason(seasons[index - tabs.length], focusRow: m.isTv);
    }
    _openTab(tabs[index]);
  }

  void _openTab(MarqueeTab tab) {
    if (tab == _tab && _seasonId == null) return;
    setState(() {
      _tab = tab;
      _seasonId = null;
      _posterId = null;
    });
    if (pageScroll.hasClients) pageScroll.jumpTo(0);
    if (selecting) pageSelection!.selection.listChanged();
  }

  void _openSeason(AggregatedItem season, {bool focusRow = false}) {
    if (season.id != _seasonId) {
      setState(() {
        _seasonId = season.id;
        _pickedId = null;
        _posterId = null;
      });
      // The hero goes back to the season's default episode, so does the
      // row's focus, rather than to the card it last had.
      HubFocusMemory.clear(_episodesHub(season.id));
      if (pageScroll.hasClients) pageScroll.jumpTo(0);
    }
    if (!focusRow) return;
    // Focus goes to its episodes, or to its tab while they load and then
    // on to them.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final row = pageNode('episodes');
      if (row.context?.mounted == true) return _focus(row);
      final tab = _seasonNode(season);
      if (tab.context?.mounted == true) tab.requestFocus();
      _rowWhenIn = season.id;
    });
  }

  /// The season whose episodes take focus once in, unless focus has left
  /// its tab by then.
  String? _rowWhenIn;

  /// A card focused along the episode or seasons row puts it in the hero
  /// once focus settles on it, so passing over cards loads nothing.
  void _settle(String id, VoidCallback pick) {
    _pickTimer?.cancel();
    _pickTimer = Timer(const Duration(milliseconds: 150), () {
      if (mounted && _shownId != id) setState(pick);
    });
  }

  void _pick(AggregatedItem episode) =>
      _settle(episode.id, () => _pickedId = episode.id);

  void _pickBook(AggregatedItem book) =>
      _settle(book.id, () => _bookId = book.id);

  /// A book in the series row: a click or Select puts it in the hero, the
  /// next one reads or plays it, as an episode card does.
  void _onBook(AggregatedItem book, AggregatedItem home) {
    if ((_shownId ?? home.id) != book.id) {
      _pickTimer?.cancel();
      _models?.retryFailed(book.id);
      setState(() => _bookId = book.id);
      return;
    }
    final isHome = book.id == home.id;
    final row = isHome
        ? actionsKey.currentState
        : _rowKeys[book.id]?.currentState;
    final ready = isHome ? home : _models?.peek(book.id)?.item;
    if (row == null || ready == null) return;
    unawaited(row.playItem(context, ready, resume: hasResumePosition(ready)));
  }

  void _pickPoster(AggregatedItem season) =>
      _settle(season.id, () => _posterId = season.id);

  /// The season whose strip opens its More menu once it's in the hero.
  String? _menuWhenShown;

  /// A long press on a season poster: the season goes in the hero and its
  /// More menu opens, as the ⋮ button does.
  void _posterMenu(AggregatedItem season) {
    _pickTimer?.cancel();
    _models?.retryFailed(season.id);
    setState(() {
      _posterId = season.id;
      _menuWhenShown = season.id;
    });
  }

  /// A season poster on the Series tab: the first click or Select shows the
  /// season in the hero, the next one opens its tab. The phone opens it at
  /// once, its hero being off screen.
  void _onPoster(AggregatedItem season, int index, MarqueeMetrics m) {
    if (m.isPhone || _posterId == season.id) {
      return _openSeason(season, focusRow: !m.isPhone);
    }
    _pickTimer?.cancel();
    _models?.retryFailed(season.id);
    setState(() => _posterId = season.id);
  }

  /// The episode a card's play button asked for, played as soon as its own
  /// strip is up.
  String? _playWhenShown;

  /// Plays [episode] from its card's button, without picking it first: it
  /// goes in the hero and plays through its own strip, so its version and
  /// tracks apply. The phone's hero never changes: there the episode plays
  /// through a strip kept off screen ([_offstageId]).
  void _playEpisode(AggregatedItem episode, MarqueeMetrics m) {
    _pickTimer?.cancel();
    if (m.isPhone) {
      _itemModels.retried(episode);
      setState(() => _offstageId = _playWhenReady = episode.id);
      return;
    }
    _models?.retryFailed(episode.id);
    setState(() {
      _pickedId = episode.id;
      _playWhenShown = episode.id;
    });
  }

  /// The phone's off-screen strip: the episode last played from the list,
  /// kept up so its launch can finish.
  String? _offstageId;
  String? _playWhenReady;

  /// The phone's off-screen strip, once its episode is in, playing it the
  /// first time.
  Widget? _offstageStrip(MarqueeMetrics m) {
    final id = _offstageId;
    final vm = id == null ? null : _models?.peek(id);
    if (id == null || vm == null || !MarqueeItemModels.isReady(vm)) {
      return null;
    }
    final item = vm.item!;
    final key = _rowKeys.putIfAbsent(id, GlobalKey.new);
    if (_playWhenReady == id) {
      _playWhenReady = null;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final row = key.currentState;
        if (!mounted || row == null) return;
        unawaited(row.playItem(context, item, resume: hasResumePosition(item)));
      });
    }
    // Hidden, so out of reach of Tab too; its key still plays it.
    return Offstage(
      child: ExcludeFocus(
        child: _strip(
          item,
          m,
          vm: vm,
          key: key,
          sourceId: _sourceOf(id),
          detached: true,
        ),
      ),
    );
  }

  /// The phone's season picker: every season in a sheet, a tap opens it.
  void _openSeasonSheet(
    List<AggregatedItem> seasons,
    AggregatedItem? current,
    MarqueeMetrics m,
  ) {
    unawaited(
      showMarqueeSheet(
        context,
        builder: (sheetContext) => MarqueeSeasonSheet(
          seasons: seasons,
          currentId: current?.id,
          metrics: m,
          posterOf: (s) => s.primaryImageTag == null
              ? null
              : _vm.imageApi.getPrimaryImageUrl(
                  s.id,
                  maxWidth: 150,
                  tag: s.primaryImageTag,
                ),
          onPick: (s) {
            Navigator.of(sheetContext).pop();
            _openSeason(s);
          },
        ),
      ),
    );
  }

  /// The phone's tabs that don't fit on the bar ([more], the end of
  /// [tabs]), in a sheet: a tap opens one.
  void _openTabSheet(
    List<MarqueeTab> tabs,
    List<MarqueeTab> more,
    String? type,
    MarqueeMetrics m,
  ) {
    final l10n = AppLocalizations.of(context);
    unawaited(
      showMarqueeSheet(
        context,
        builder: (sheetContext) => MarqueeTabSheet(
          labels: [for (final t in more) marqueeTabLabel(t, type, l10n)],
          current: more.contains(_tab) ? more.indexOf(_tab) : null,
          metrics: m,
          onPick: (i) {
            Navigator.of(sheetContext).pop();
            _select(tabs, const [], tabs.indexOf(more[i]), m);
          },
        ),
      ),
    );
  }

  /// The phone's episode sheet: the episode's own strip, media line and
  /// details over the page, whose hero stays as it is.
  void _openEpisodeSheet(AggregatedItem episode, MarqueeMetrics m) {
    final vm = _itemModels.retried(episode);
    final sections = DetailSectionVisibility.of(widget.prefs);
    final l10n = AppLocalizations.of(context);
    final key = GlobalKey<DetailActionButtonsState>();
    unawaited(
      showMarqueeSheet(
        context,
        builder: (_) => MarqueeEpisodeSheet(
          episode: episode,
          vm: vm,
          metrics: m,
          onRetry: () => _itemModels.retried(episode),
          overviewOf: overviewText,
          strip: (item) => _strip(
            item,
            m,
            vm: vm,
            key: key,
            sourceId: _sourceOf(item.id),
            onSource: (source) => unawaited(vm.load(mediaSourceId: source)),
            detached: true,
          ),
          mediaLine: (item) => MarqueeMediaLine(
            item: item,
            vm: vm,
            selectedMediaSourceId: _sourceOf(item.id),
            metrics: m,
            showResolution: sections.shows(DetailSection.versionBadge),
          ),
          details: (item) {
            final rows = [
              for (final row in _episodeRows(item, vm, sections, l10n, m))
                row.child,
              ?_details(
                item,
                vm,
                sections,
                SeerrDetailPieces.none,
                m,
                title: l10n.marqueeEpisodeDetails,
                fileOnly: true,
                sourceId: _sourceOf(item.id),
              )?.child,
            ];
            return rows.isEmpty
                ? null
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    spacing: m.gap * 2,
                    children: rows,
                  );
          },
        ),
      ),
    );
  }

  /// Select on the episode in the hero plays it, through its own strip so
  /// its version and tracks apply. Select on another one, or a click, puts
  /// it in the hero first. The phone lists its episodes instead.
  void _onEpisode(AggregatedItem episode, int index, MarqueeMetrics m) {
    final row = _rowKeys[episode.id]?.currentState;
    final ready = _models?.peek(episode.id)?.item;
    if (_shownId == episode.id && row != null && ready != null) {
      unawaited(row.playItem(context, ready, resume: hasResumePosition(ready)));
      return;
    }
    _pickTimer?.cancel();
    _models?.retryFailed(episode.id);
    setState(() => _pickedId = episode.id);
  }

  /// A season or an episode opens as its show's page, on its season with
  /// it picked. Not when it was opened to play, nor for a title only in
  /// Seerr. A card's copy goes at once when it names its show and season
  /// (a Continue Watching card does), so the full item isn't waited for.
  bool _redirect(AggregatedItem item) {
    if (_redirecting) return true;
    // A season's parent is its show, for a server that leaves out SeriesId.
    final seriesId =
        item.seriesId ?? (item.type == 'Season' ? item.parentId : null);
    final seasonId = item.type == 'Season' ? item.id : item.seasonId;
    if ((item.type != 'Season' && item.type != 'Episode') ||
        widget.autoPlay ||
        _vm.isSeerrOnly ||
        seriesId == null ||
        seriesId.isEmpty ||
        seasonId == null ||
        seasonId.isEmpty) {
      return false;
    }
    // Only from the page on top. A page already replaced by its show's page
    // still rebuilds when the full item lands, and mustn't open a second one.
    // A covered page rebuilds once it's back on top, and redirects then.
    if (ModalRoute.isCurrentOf(context) == false) return true;
    _redirecting = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      MarqueeOpenOn.set(
        seriesId: seriesId,
        seasonId: seasonId,
        episodeId: item.type == 'Episode' ? item.id : null,
      );
      context.pushReplacement(
        Destinations.item(seriesId, serverId: item.serverId),
      );
    });
    return true;
  }

  // ---- Build ---------------------------------------------------------------

  @override
  Widget build(BuildContext context) =>
      RouteListener(listener: this, child: _buildPage(context));

  Widget _buildPage(BuildContext context) {
    final item = _vm.item;
    if (item == null) return const SizedBox.shrink();
    if (_redirect(item)) return ColoredBox(color: MarqueeTheme.background);
    if (item.type == 'Book' || item.type == 'AudioBook') _loadOwn(item);
    if (item.type == 'MusicAlbum') _loadArtist(item);
    final l10n = AppLocalizations.of(context);
    final m = MarqueeMetrics.of(context, prefs: widget.prefs);
    final sections = DetailSectionVisibility.of(widget.prefs);

    // A show: its seasons get tabs after the fixed ones, fed by every
    // episode of the show in one load.
    final isSeries = item.type == 'Series' && !_vm.isSeerrOnly;
    if (isSeries) {
      if (!_openTaken) {
        _openTaken = true;
        if (MarqueeOpenOn.take(item.id) case final open?) {
          _seasonId = open.seasonId;
          _pickedId = open.episodeId;
          _claimEpisode = open.episodeId != null && m.isTv;
          HubFocusMemory.clear(_episodesHub(open.seasonId));
        }
      }
      // ponytail: one load for every episode of the show; per-season loads
      // if a long show makes that slow.
      _loadEpisodes();
    }
    final seasons = isSeries
        ? marqueeSeasonTabs(_vm.seasons)
        : const <AggregatedItem>[];
    final season = seasons.where((s) => s.id == _seasonId).firstOrNull;
    if (isSeries) _vm.pickSeason(_vm.seasonNumbers[season?.id]);
    // Opened for a season (an episode from Continue Watching): the skeleton
    // stays until the seasons are in, rather than the Series tab showing
    // first. A season that isn't among them falls back to the Series tab.
    if (isSeries &&
        _seasonId != null &&
        season == null &&
        !_vm.seasonsLoaded) {
      return Stack(
        fit: StackFit.expand,
        children: [
          ColoredBox(color: MarqueeTheme.background),
          const SkeletonShimmer(child: MarqueeSkeleton()),
        ],
      );
    }
    final episodes = season == null
        ? const <AggregatedItem>[]
        : marqueeSeasonEpisodes(_vm.seriesEpisodes, season);
    // A book's series row: the book picked there takes the hero, as an
    // episode does, on TV and desktop.
    final bookPage = switch (item.type) {
      'Book' || 'AudioBook' || 'BookSeries' => true,
      _ => false,
    };
    final seriesRow = bookPage && !m.isPhone
        ? (item.type == 'BookSeries' ? _vm.seriesBooks : _seriesBooks) ??
              const <AggregatedItem>[]
        : const <AggregatedItem>[];
    final homeBook = _vm.seriesFeaturedBook ?? item;
    final pickedBook = seriesRow
        .where((b) => b.id == _bookId && b.id != homeBook.id)
        .firstOrNull;
    // TV and desktop: the hero follows the picked episode. The phone keeps
    // the show in the hero.
    final picked = season == null || m.isPhone
        ? pickedBook
        : (episodes.where((e) => e.id == _pickedId).firstOrNull ??
              marqueeDefaultPick(episodes));
    _onSeriesTab = season == null && isSeries && _tab == MarqueeTab.main;
    // The Series tab: a picked season poster takes the hero.
    final poster = _onSeriesTab
        ? seasons.where((s) => s.id == _posterId).firstOrNull
        : null;
    final target = picked ?? poster;
    _targetId = target?.id;
    final models = target == null ? null : _itemModels;
    final targetVm = models?.of(target!);
    // Its neighbours load once the pick has settled, not while focus passes
    // over the cards.
    if (target != null) {
      final row = season != null
          ? episodes
          : (pickedBook != null ? seriesRow : seasons);
      final at = row.indexOf(target);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _preloadAround(row, at);
      });
    }
    if (MarqueeItemModels.isReady(targetVm)) _heldId = target!.id;
    // Until the new pick is in, the last ready pick of the same row stays.
    // No pick shows the page's own item.
    final held =
        target != null &&
        (season != null ? episodes : (bookPage ? seriesRow : seasons)).any(
          (c) => c.id == _heldId,
        );
    final ItemDetailViewModel? candidateVm = MarqueeItemModels.isReady(targetVm)
        ? targetVm
        : (held ? models?.peek(_heldId) : null);
    final shownVm = MarqueeItemModels.isReady(candidateVm) ? candidateVm : null;
    final shown = shownVm?.item;
    _shownId = shown?.id;
    // A picked season keeps the show in the hero, as in v1, with the
    // season's name and synopsis; its strip is the season's.
    final shownSeason = shown != null && shown.type == 'Season' ? shown : null;
    // A picked episode's text comes from its card at once, as home's info
    // area does: number, name, runtime and synopsis are in the season's
    // list. Its date, ratings, strip and file follow when its model is in;
    // until then the last ready episode's strip, media line and details stay,
    // dimmed and out of reach.
    final cardFirst = picked != null && !MarqueeItemModels.isReady(targetVm);
    final heroItem = shownSeason != null
        ? item
        : cardFirst
        ? picked
        // A book series page shows the book it acts on.
        : shown ?? picked ?? _vm.seriesFeaturedBook ?? item;
    final heroVm = shownSeason != null
        ? _vm
        : cardFirst
        ? targetVm!
        : shownVm ?? (picked != null ? targetVm! : _vm);
    // The other tabs: the picked book once its model is in, its card until.
    _tabItem = pickedBook == null ? item : (targetVm?.item ?? pickedBook);
    _tabVm = pickedBook == null ? _vm : targetVm!;
    // Chapters come from the full item: a card may lack its markers.
    if (_tabItem.type == 'AudioBook' && MarqueeItemModels.isReady(_tabVm)) {
      _chaptersOf(_tabItem);
    }
    if (!_playClaimed && !PlatformDetection.useMobileUi) {
      _playClaimed = true;
      _claimPlay();
    }

    final seerrState = seerrItemTabState(_vm);
    // A collection: its titles in Play's order, the one Play starts, and the
    // ticket's stub ("2 of 3" while resuming, else how many films).
    final films = item.type == 'BoxSet'
        ? _collectionFilms(sections)
        : const <AggregatedItem>[];
    final owned = [
      for (final f in films)
        if (f.serverId != 'seerr') f,
    ];
    final nextFilm = marqueeCollectionNext(owned);
    _boxSetStub = owned.isEmpty
        ? null
        : marqueeCollectionResumes(owned) && nextFilm != null
        ? l10n.marqueeFilmOf(owned.indexOf(nextFilm) + 1, owned.length)
        : l10n.marqueeFilmCount(owned.length);
    _nextFilmId = nextFilm?.id;
    final nextFilmVm = nextFilm == null ? null : _itemModels.of(nextFilm);
    final pieces = SeerrDetailPieces.resolve(seerrState, sections, l10n);
    final tabs = marqueeVisibleTabs(
      marqueeTabsFor(item.type, seerrOnly: _vm.isSeerrOnly),
      _parts(_tabItem, sections, pieces),
      _seen,
    );
    if (!tabs.contains(_tab)) {
      _tab = tabs.first;
      // As a tab picked by hand does.
      if (selecting) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) pageSelection?.selection.listChanged();
        });
      }
    }
    // The fixed tabs other than the first shrink the hero; season tabs keep
    // it whole.
    final compact = season == null && _tab != tabs.first;
    _currentTabNode = season != null ? _seasonNode(season) : _tabNode(_tab);

    final List<_Section> content;
    if (season != null) {
      content = _seasonContent(
        season,
        episodes,
        picked,
        shownVm,
        sections,
        l10n,
        m,
        waiting: cardFirst && shown != null,
        last: season.id == seasons.lastOrNull?.id,
      );
    } else if (isSeries && _tab == MarqueeTab.main) {
      content = _seriesContent(
        item,
        seasons,
        sections,
        pieces,
        seerrState,
        l10n,
        m,
      );
    } else {
      content = _content(
        item,
        sections,
        pieces,
        seerrState,
        l10n,
        m,
        films: films,
        nextFilm: nextFilm,
      );
    }
    _stops = [for (final s in content) ?s.node];
    // The seasons lead a show's page, so the sections wait for them instead
    // of sliding down when they land.
    final sectionsHeld =
        content.isNotEmpty && _onSeriesTab && !_vm.seasonsLoaded;

    // The strip is the shown pick's, the show's until one is in. Focus on
    // Play stays on Play when it changes.
    // The last ready episode's pieces stand in while a new pick loads.
    final waiting = cardFirst && shown != null;
    final Widget strip;
    if (shown != null) {
      final id = shown.id;
      // It follows its model on its own; the page only rebuilds for what
      // the hero shows.
      strip = _waitingFor(
        waiting,
        strip: true,
        ListenableBuilder(
          listenable: shownVm!,
          builder: (context, _) => _strip(
            shownVm.item ?? shown,
            m,
            vm: shownVm,
            key: _rowKeys.putIfAbsent(id, GlobalKey.new),
            sourceId: _sourceOf(id),
            onSource: (source) =>
                unawaited(shownVm.load(mediaSourceId: source)),
          ),
        ),
      );
    } else {
      // Dimmed too while a first pick loads, so it can't act for the card.
      strip = _waitingFor(cardFirst, _strip(item, m), strip: true);
    }
    final stripFor = shown?.id ?? item.id;
    if (_stripFor != null && _stripFor != stripFor) {
      final play = widget.initialFocusNode;
      final focused = FocusManager.instance.primaryFocus;
      // Focus on Play scrolls the page to the top, so not once the viewer
      // has scrolled down, with the mouse say.
      final atTop = !pageScroll.hasClients || pageScroll.offset <= 0;
      if (atTop && (focused == play || focused == null)) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted && play?.context?.mounted == true) play!.requestFocus();
        });
      }
    }
    _stripFor = stripFor;
    if (_menuWhenShown != _posterId) _menuWhenShown = null;
    // Once its buttons are settled, so the menu lists them all (Shuffle
    // waits for the season's episodes).
    if (shown != null &&
        _menuWhenShown == shown.id &&
        shownVm!.actionsSettled) {
      _menuWhenShown = null;
      final id = shown.id;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _rowKeys[id]?.currentState?.openOverflowMenu();
      });
    }
    // Another pick, or another season, drops a play still waiting: a later
    // plain click on that episode must only show it.
    if (_playWhenShown != _pickedId) _playWhenShown = null;
    if (shown != null && _playWhenShown == shown.id) {
      _playWhenShown = null;
      final id = shown.id;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final row = _rowKeys[id]?.currentState;
        if (!mounted || row == null) return;
        unawaited(
          row.playItem(context, shown, resume: hasResumePosition(shown)),
        );
      });
    }

    final hero = MarqueeHero(
      item: heroItem,
      vm: heroVm,
      selectedMediaSourceId: shown != null
          ? _sourceOf(shown.id)
          : widget.selectedMediaSourceId,
      prefs: widget.prefs,
      metrics: m,
      sections: sections,
      compact: compact,
      strip: strip,
      // A collection has no file of its own: the line is the film Play
      // starts, once it is in.
      // A title not in the library: its pills, then when it was asked for.
      // With the Seerr pill turned off, the line says it in words instead.
      mediaLine: _vm.isSeerrOnly
          ? _seerrLine(heroItem, m, l10n)
          : item.type == 'Playlist'
          ? MarqueeTextLine(
              parts: marqueePlaylistKinds(_vm.tracks, l10n),
              metrics: m,
            )
          : item.type == 'BoxSet'
          ? (MarqueeItemModels.isReady(nextFilmVm)
                ? MarqueeMediaLine(
                    item: nextFilmVm!.item!,
                    vm: nextFilmVm,
                    selectedMediaSourceId: null,
                    metrics: m,
                    showResolution: sections.shows(DetailSection.versionBadge),
                  )
                : const SizedBox.shrink())
          : _waitingFor(
              waiting,
              ListenableBuilder(
                listenable: waiting ? shownVm! : heroVm,
                builder: (context, _) => MarqueeMediaLine(
                  // A card has no file: the last one's stands in.
                  item: waiting ? shown : heroItem,
                  vm: waiting ? shownVm! : heroVm,
                  selectedMediaSourceId: shown != null
                      ? _sourceOf(shown.id)
                      : widget.selectedMediaSourceId,
                  metrics: m,
                  showResolution: sections.shows(DetailSection.versionBadge),
                ),
              ),
            ),
      kickerNote: switch (item.type) {
        'BoxSet' when films.isNotEmpty => l10n.marqueeFilmCount(films.length),
        'MusicArtist' when _vm.albums.isNotEmpty => artistAlbumsCount(
          l10n,
          _vm.albums,
        ),
        'Playlist' when _vm.tracks.isNotEmpty => l10n.marqueeItemCount(
          _vm.tracks.length,
        ),
        'Person' when _personTitleCount(sections) > 0 => l10n.marqueeInTitles(
          _personTitleCount(sections),
        ),
        _ => null,
      },
      // A person's biography has its own switch.
      overview:
          heroItem.type == 'Person' &&
              !sections.shows(DetailSection.biography)
          ? null
          : overviewText(shownSeason ?? heroItem),
      steady: (isSeries || bookPage) && !m.isPhone,
      // The Series tab's Seasons title carries the show's pills.
      pillsElsewhere: !m.isPhone && _onSeriesTab && seasons.isNotEmpty,
      synopsisNode: _synopsisNode,
      onSynopsisUp: _toTabs,
      onSynopsisDown: _toStrip,
    );

    // A phone with more seasons than fit on one line keeps Specials and
    // puts the rest behind one picker tab, which names the current season
    // and opens the list of them all.
    final picker =
        m.isPhone && isSeries && tabs.length + seasons.length > m.tabsPerLine;
    final pinned = picker
        ? [?seasons.where((s) => s.indexNumber == 0).firstOrNull]
        : seasons;
    final inPicker = season != null && !pinned.contains(season);
    // A season behind the picker has no tab on the bar: the picker stands
    // for it.
    if (inPicker) _currentTabNode = pageNode('season-picker');
    // The phone keeps its tabs on one line: past what fits, the last tab
    // opens the others in a sheet, named after the open one when it's there.
    final onBar = m.isPhone && !picker
        ? tabs.take(marqueePhoneTabs(tabs.length, m.tabsPerLine)).toList()
        : tabs;
    final more = tabs.skip(onBar.length).toList();
    final inMore = more.contains(_tab);
    // Up from the page goes to the tab that stands for the open one.
    if (season == null && inMore) _currentTabNode = pageNode('tab-picker');
    final tabBar = MarqueeTabs(
      labels: [
        for (final t in onBar)
          t == MarqueeTab.main && areAudiobooks(_vm.albums)
              ? l10n.author
              : marqueeTabLabel(t, item.type, l10n),
        for (final s in pinned) s.name,
        if (picker) inPicker ? season.name : l10n.seasons,
        if (more.isNotEmpty)
          inMore ? marqueeTabLabel(_tab, item.type, l10n) : l10n.more,
      ],
      selected: season == null
          ? (inMore ? onBar.length : tabs.indexOf(_tab))
          : tabs.length +
                (inPicker ? pinned.length : pinned.indexOf(season)),
      menuIndex: picker
          ? tabs.length + pinned.length
          : (more.isNotEmpty ? onBar.length : null),
      // A season's bulbs chase until its episodes are in.
      loading: season != null && !_vm.seriesEpisodesLoaded && !_episodesFailed,
      metrics: m,
      nodes: [
        for (final t in onBar) _tabNode(t),
        for (final s in pinned) _seasonNode(s),
        if (picker) pageNode('season-picker'),
        if (more.isNotEmpty) pageNode('tab-picker'),
      ],
      onSelect: (i) {
        if (more.isNotEmpty && i == onBar.length) {
          return _openTabSheet(tabs, more, item.type, m);
        }
        if (!picker || i < tabs.length) return _select(tabs, seasons, i, m);
        if (i < tabs.length + pinned.length) {
          return _openSeason(pinned[i - tabs.length]);
        }
        _openSeasonSheet(seasons, season, m);
      },
      onUp: () {
        if (selecting || navbarIsTop) toNavbar();
      },
      onDown: () =>
          _synopsisFocusable ? _synopsisNode.requestFocus() : _toStrip(),
      onLeftEdge: navbarIsTop || selecting
          ? null
          : () => NavigationLayout.focusNavbarNotifier.value?.call(),
    );

    final phone = m.isPhone;
    // The selection bar can reach a little past where the tabs start. The space
    // under them gives that back, so the rest of the page stays put.
    final covered = pageSelection?.barBottom(context) ?? 0;
    final past = math.max(0.0, covered - m.top);
    final column = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _contentBox(m, tabBar),
        // On the phone every tab leaves a window onto the art between the
        // tabs and the title, except a book's or an audiobook's: its cover
        // already stands there.
        SizedBox(
          height: math.max(
            0,
            (phone && !marqueeHasCoverHero(item.type)
                    ? MediaQuery.sizeOf(context).height * 0.2
                    : m.gap * 1.6) -
                past,
          ),
        ),
        _contentBox(m, hero),
        // The compact header ends on a line of bulbs, so the tab's own
        // content reads apart from the strip above it.
        if (compact) ...[
          SizedBox(height: m.gap * 1.6),
          Padding(
            padding: EdgeInsets.only(right: m.side),
            child: const MarqueeBulbRule(),
          ),
        ],
        for (final (i, s) in content.indexed) ...[
          SizedBox(
            height: i == 0
                ? m.gap * 2
                : detailRowGap(landscape: !m.isPhone) * m.scale,
          ),
          ExcludeFocus(
            excluding: sectionsHeld,
            child: AnimatedOpacity(
              opacity: sectionsHeld ? 0 : 1,
              duration: const Duration(milliseconds: 200),
              child: s.child,
            ),
          ),
        ],
      ],
    );

    final bottom = bottomNavContentPadding(context, 48);
    final Widget page;
    if (phone) {
      // On the phone the art is part of the page, as on Premiere: sharp at
      // the top, faded into the background at its foot, and gone once the
      // page scrolls, so the rest reads on a plain background.
      final artHeight = (MediaQuery.sizeOf(context).height * 0.62).clamp(
        360.0,
        640.0,
      );
      page = underSelectionBar(
        topInset: m.top,
        topPicture: SizedBox(height: artHeight, child: _art(item, m)),
        page: (topInset) => SingleChildScrollView(
          controller: pageScroll,
          padding: EdgeInsets.only(bottom: bottom),
          child: Stack(
            children: [
              Positioned(
                top: -covered,
                left: 0,
                right: 0,
                height: artHeight,
                child: _art(item, m),
              ),
              Padding(
                padding: EdgeInsets.only(left: m.side, top: topInset),
                child: DetailHold(child: column),
              ),
            ],
          ),
        ),
      );
    } else {
      page = underSelectionBar(
        topInset: m.top,
        page: (topInset) => SingleChildScrollView(
          controller: pageScroll,
          padding: EdgeInsets.only(left: m.side, top: topInset, bottom: bottom),
          child: DetailHold(child: column),
        ),
      );
    }

    final body = Stack(
      fit: StackFit.expand,
      children: [
        if (phone)
          ColoredBox(color: MarqueeTheme.background)
        else
          _art(item, m),
        page,
        if (phone) ?_offstageStrip(m),
      ],
    );

    return QuickReturnWrapper(
      scrollController: pageScroll,
      topFocusNode: widget.initialFocusNode,
      hideNavbar: true,
      takesBack: !selecting,
      onToggleNavbar: widget.onToggleNavbar,
      child: body,
    );
  }

  /// The line beside the strip on a title not in the library: its pills
  /// ("Requested", "Continuing", next episode) and the request's date.
  Widget _seerrLine(
    AggregatedItem item,
    MarqueeMetrics m,
    AppLocalizations l10n,
  ) {
    // With its Metadata Row entry off, the title says nothing of Seerr.
    final state =
        detailMetadataLayout
            .hidden(widget.prefs)
            .contains(DetailMetadataItem.seerrAvailability.id)
        ? null
        : _vm.seerr?.state;
    // The words give way only to a Seerr pill that will really show: request
    // status on and a title Seerr knows.
    final seerrPill =
        state != null &&
        state.tmdbId != 0 &&
        GetIt.instance<SeerrPreferences>().showRequestStatus;
    return Wrap(
      alignment: m.isPhone ? WrapAlignment.center : WrapAlignment.start,
      crossAxisAlignment: WrapCrossAlignment.center,
      runSpacing: 6,
      children: [
        // The status and next episode pills show either way; the Seerr one
        // drops out on its own with request status off.
        MarqueeInfoLine(
          item: item,
          vm: _vm,
          metrics: m,
          parts: MarqueeInfoParts.pills,
          endGap: 12 * m.scale,
        ),
        MarqueeTextLine(
          parts: state == null
              ? const []
              : marqueeSeerrStatusParts(
                  state,
                  l10n,
                  locale: Localizations.localeOf(context).toString(),
                  pills: seerrPill,
                ),
          metrics: m,
        ),
      ],
    );
  }

  /// A stand-in while a new pick loads: the last episode's strip, file or
  /// details, dimmed and out of reach, so nothing plays or shows as the new
  /// one. Always wrapped, so the strip keeps its state when it stops waiting.
  Widget _waitingFor(bool waiting, Widget child, {bool strip = false}) {
    final inStrip =
        FocusManager.instance.primaryFocus?.context
            ?.findAncestorWidgetOfExactType<DetailActionButtons>() !=
        null;
    // Focus already in the strip stays there.
    child = ExcludeFocus(excluding: waiting && !inStrip, child: child);
    // That focus must not press anything: Select would play the last pick
    // while the hero already names the new one. The buttons ignore it until
    // the new strip is in.
    if (strip) child = MarqueeHold(holding: waiting, child: child);
    return AnimatedOpacity(
      opacity: waiting ? 0.45 : 1,
      duration: const Duration(milliseconds: 150),
      child: IgnorePointer(ignoring: waiting, child: child),
    );
  }

  /// Play and the other buttons, from the shared row in Marquee's skin.
  Widget _strip(
    AggregatedItem item,
    MarqueeMetrics m, {
    ItemDetailViewModel? vm,
    GlobalKey<DetailActionButtonsState>? key,
    String? sourceId,
    ValueChanged<String?>? onSource,
    bool detached = false,
  }) {
    final rowVm = vm ?? _vm;
    final prefLimit = widget.prefs.get(UserPreferences.detailButtonsMaxVisible);
    // The ticket, the icons that fit and the last slot for More.
    final cap = m.isPhone
        ? 1 +
              ((m.contentWidth - m.ticketWidth) / (m.iconCell + m.stripGap))
                  .floor()
        : 6;
    final buttons = DetailActionButtons(
      key: key ?? actionsKey,
      viewModel: rowVm,
      itemId: item.id,
      onSelectItems: pageSelection?.onSelectItems,
      selectingItems: selecting,
      selectedMediaSourceId: vm == null
          ? widget.selectedMediaSourceId
          : sourceId,
      onSelectedMediaSourceChanged:
          onSource ?? widget.onSelectedMediaSourceChanged,
      // A detached strip (the phone's sheet, or off screen) is a second one:
      // the page's focus nodes stay with the page's own.
      tvPlayFocusNode: detached ? null : widget.initialFocusNode,
      upTarget: detached ? null : actionsUpProxy,
      downTarget: detached ? null : _downProxy,
      onRequestFocus: detached
          ? null
          : (target) {
              if (target == _downProxy) {
                _belowStrip();
              } else {
                target?.requestFocus();
              }
              return KeyEventResult.handled;
            },
      onArrowRightAtEnd: () {},
      // Only the page's own row autoplays; an episode's row is for picking.
      autoPlay: vm == null && widget.autoPlay,
      modernStyle: true,
      marqueeStyle: true,
      marqueeStub: switch (item.type) {
        'BoxSet' => _boxSetStub,
        'AudioBook' when _chapterStub(item) != null => _chapterStub(item),
        'BookSeries' => marqueeStub(
          rowVm.seriesFeaturedBook ?? item,
          AppLocalizations.of(context),
        ),
        _ when rowVm.isSeerrOnly =>
          marqueeSeerrStub(rowVm.seerr?.state, AppLocalizations.of(context)) ??
              marqueeStub(item, AppLocalizations.of(context)),
        'MusicAlbum' || 'MusicArtist' || 'Playlist' => marqueeMusicStub(
          item,
          AppLocalizations.of(context),
          tracks: rowVm.tracks,
          albums: rowVm.albums,
        ),
        _ => marqueeStub(
          item,
          AppLocalizations.of(context),
          next: rowVm.nextUp,
        ),
      },
      overflowAsMenu: true,
      // A compact screen's row shows one button more for the same count.
      maxVisibleButtonsOverride:
          (prefLimit > 0 ? math.min(prefLimit + 1, cap) : cap) -
          (detailIsCompact(context) ? 1 : 0),
      actionsExpanded: detached ? null : widget.actionsExpanded,
      onActionsExpandedChanged: detached
          ? null
          : widget.onActionsExpandedChanged,
      omitDownloads: true,
    );
    final strip = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (!detached)
          Focus(
            focusNode: actionsUpProxy,
            onFocusChange: (focused) {
              if (focused) _aboveStrip();
            },
            child: const SizedBox.shrink(),
          ),
        // Every button on one line scrolls sideways, which needs a width.
        // ponytail: a fixed cap; measure the row if that reads wrong.
        if (prefLimit == -1 && !m.isPhone)
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: m.ticketWidth + 8 * (m.iconCell + m.stripGap),
            ),
            child: buttons,
          )
        else
          buttons,
      ],
    );
    // A watched episode's Play reads "Replay"; a person has no ticket.
    if (item.type == 'Person') return MarqueeIconsOnly(child: strip);
    return item.type == 'Episode' && item.isPlayed
        ? MarqueeReplay(child: strip)
        : strip;
  }

  /// The art, never blurred: the details background setting dims it
  /// instead, and it fades into the background toward the text. Behind the
  /// whole page on TV and desktop, at the top of the page on the phone.
  Widget _art(AggregatedItem item, MarqueeMetrics m) {
    final own = ownBackdropUrl(item);
    final amount = detailBackdropAmount(widget.prefs);
    final showImage = widget.prefs.get(UserPreferences.detailsBackdropEnabled);
    final base = MarqueeTheme.background;
    // The phone's art is the top of the page and stays bright, except
    // behind a cover (audiobook, album, artist, playlist), whose title and
    // lines sit over the art with no logo to carry them. Behind a whole page
    // it needs a floor of darkening for the text over it.
    final floor = !m.isPhone
        ? 0.25
        : (marqueeHasCoverHero(item.type) ? 0.55 : 0.05);
    final dim = floor + (amount / 25.0) * 0.35;

    return RepaintBoundary(
      child: ValueListenableBuilder<String?>(
        valueListenable: widget.backdropUrl,
        builder: (context, value, _) {
          final url = value ?? own;
          return Stack(
            fit: StackFit.expand,
            children: [
              ColoredBox(color: base),
              if (showImage && url != null && url.isNotEmpty) ...[
                // The phone's art has its own box at the top of the page, so
                // the fit-to-width backdrop setting doesn't apply.
                DetailBackdropImage(
                  url: url,
                  prefs: widget.prefs,
                  alignment: m.isPhone
                      ? Alignment.topCenter
                      : Alignment.topRight,
                  fit: !m.isPhone,
                ),
                ColoredBox(color: AppColorScheme.scrim.withValues(alpha: dim)),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: m.isPhone
                        ? LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              base.withValues(alpha: 0),
                              base.withValues(alpha: 0.3),
                              base.withValues(alpha: 0.85),
                              base,
                            ],
                            stops: const [0, 0.45, 0.8, 0.96],
                          )
                        : LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                              base,
                              base.withValues(alpha: 0.85),
                              base.withValues(alpha: 0.2),
                            ],
                            stops: const [0, 0.4, 0.8],
                          ),
                  ),
                ),
                if (!m.isPhone)
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [base, base.withValues(alpha: 0)],
                        stops: const [0, 0.5],
                      ),
                    ),
                  ),
              ],
            ],
          );
        },
      ),
    );
  }

  // ---- Tabs ----------------------------------------------------------------

  Map<MarqueeTab, List<MarqueeTabPart>> _parts(
    AggregatedItem item,
    DetailSectionVisibility sections,
    SeerrDetailPieces pieces,
  ) {
    bool on(DetailSection s) => sections.shows(s);
    final vm = _tabVm;
    return {
      MarqueeTab.extras: [
        (on: on(DetailSection.extras), has: vm.extras.isNotEmpty),
      ],
      MarqueeTab.artist: [
        (on: true, has: _artistAlbums.isNotEmpty || _artist != null),
      ],
      MarqueeTab.movies: [
        (on: true, has: vm.filmographyMovies.isNotEmpty),
        (
          on: on(DetailSection.seerrPersonAppearances),
          has: _seerrMovies.isNotEmpty,
        ),
      ],
      MarqueeTab.shows: [
        (on: true, has: vm.filmographySeries.isNotEmpty),
        (
          on: on(DetailSection.guestAppearances),
          has: marqueeGuestEpisodes(vm.filmography).isNotEmpty,
        ),
        (
          on: on(DetailSection.seerrPersonAppearances),
          has: _seerrShows.isNotEmpty,
        ),
      ],
      MarqueeTab.crew: [
        (on: on(DetailSection.seerrPersonCrew), has: _seerrCrew.isNotEmpty),
      ],
      MarqueeTab.musicVideos: [
        (
          on: on(DetailSection.musicVideos),
          has: vm.filmographyMusicVideos.isNotEmpty,
        ),
      ],
      MarqueeTab.similar: [
        (
          on: on(DetailSection.collections),
          has: vm.parentCollections.any((c) => c.items.isNotEmpty),
        ),
        // A title only in Seerr: the collection Seerr says it's part of.
        (
          on: on(DetailSection.seerrCollection),
          has: vm.isSeerrOnly && pieces.collection,
        ),
        (on: on(DetailSection.moreLikeThis), has: vm.similar.isNotEmpty),
        (
          on: on(DetailSection.seerrRecommendations),
          has: pieces.recommendations,
        ),
        (
          on: on(DetailSection.seerrSimilar),
          has: pieces.similarItems.isNotEmpty,
        ),
      ],
      MarqueeTab.people: [
        (on: on(DetailSection.cast), has: vm.actors.isNotEmpty),
        (
          on: on(DetailSection.crew),
          has: vm.directors.isNotEmpty || vm.writers.isNotEmpty,
        ),
      ],
      MarqueeTab.details: [
        (on: on(DetailSection.mediaInfo), has: item.mediaSources.isNotEmpty),
        (on: on(DetailSection.studios), has: item.studios.isNotEmpty),
        (on: on(DetailSection.reviews), has: vm.reviews.isNotEmpty),
        (on: on(DetailSection.seerrGenresTags), has: pieces.chips),
        (on: on(DetailSection.seerrStats), has: pieces.stats),
        (on: on(DetailSection.seerrStreaming), has: pieces.streaming),
        // A person's Details: the whole biography. Their links sit under
        // the buttons on every tab.
        if (item.type == 'Person')
          (
            on: on(DetailSection.biography),
            has: detailBiography(item, sections) != null,
          ),
      ],
    };
  }

  List<_Section> _content(
    AggregatedItem item,
    DetailSectionVisibility sections,
    SeerrDetailPieces pieces,
    SeerrMediaDetailState? seerrState,
    AppLocalizations l10n,
    MarqueeMetrics m, {
    List<AggregatedItem> films = const [],
    AggregatedItem? nextFilm,
  }) {
    switch (_tab) {
      case MarqueeTab.main when item.type == 'BoxSet':
        return [?_filmsRow(item, films, nextFilm, sections, l10n, m)];
      // A book or an audiobook: the other books of its series, then an
      // audiobook's chapters, the hero's. Nothing while the series loads; the
      // page's best other row when there is neither.
      case MarqueeTab.main
          when item.type == 'Book' ||
              item.type == 'BookSeries' ||
              item.type == 'AudioBook':
        final books = item.type == 'BookSeries' ? _vm.seriesBooks : _seriesBooks;
        if (books == null) return const [];
        final book = _vm.seriesFeaturedBook ?? item;
        final series = _seriesBooksRow(book, books, m);
        final chapters = _heroChapters(sections, l10n, m);
        if (series == null && chapters == null) {
          return [?_mainFallback(item, sections, l10n, m)];
        }
        return [?series, ?chapters];
      case MarqueeTab.main when item.type == 'MusicAlbum':
        return [?_trackList(item, l10n, m)];
      case MarqueeTab.main when item.type == 'Playlist':
        return [?_playlistList(l10n, m)];
      case MarqueeTab.main when item.type == 'MusicArtist':
        return [?_artistAlbumsRow(l10n, m)];
      case MarqueeTab.artist:
        return [?_albumArtistRow(item, m)];
      case MarqueeTab.main when item.type == 'Person':
        return [?_filmographyRow(sections, l10n, m)];
      case MarqueeTab.movies:
        return [
          ?_titlesRow('movies', l10n.movies, _vm.filmographyMovies, m),
          if (sections.shows(DetailSection.seerrPersonAppearances))
            ?_creditsRow(
              'seerr-movies',
              seerrBrand(l10n.appearancesSeerr),
              _seerrMovies,
              m,
            ),
        ];
      case MarqueeTab.shows:
        return [
          ?_titlesRow('shows', l10n.series, _vm.filmographySeries, m),
          if (sections.shows(DetailSection.guestAppearances))
            ?_titlesRow(
              'guest',
              l10n.guestAppearances,
              marqueeGuestEpisodes(_vm.filmography),
              m,
              overview: true,
            ),
          if (sections.shows(DetailSection.seerrPersonAppearances))
            ?_creditsRow(
              'seerr-shows',
              seerrBrand(l10n.appearancesSeerr),
              _seerrShows,
              m,
            ),
        ];
      case MarqueeTab.crew:
        return [
          if (sections.shows(DetailSection.seerrPersonCrew))
            ?_creditsRow(
              'seerr-crew',
              seerrBrand(l10n.crewContributionsSeerr),
              _seerrCrew,
              m,
            ),
        ];
      case MarqueeTab.musicVideos:
        return [
          if (sections.shows(DetailSection.musicVideos))
            ?_titlesRow(
              'music-videos',
              l10n.musicVideos,
              _vm.filmographyMusicVideos,
              m,
            ),
        ];
      case MarqueeTab.details when item.type == 'Person':
        return [?_personDetails(item, sections, l10n, m)];
      case MarqueeTab.people:
        return _people(item, sections, l10n, m);
      case MarqueeTab.main:
        final seasons = _seerrSeasons(item, l10n, m);
        final chapters = _chapters(item, sections, l10n, m);
        // The people live on the first tab, under the chapters.
        final people = _people(item, sections, l10n, m);
        if (seasons == null && chapters == null && people.isEmpty) {
          return [?_mainFallback(item, sections, l10n, m)];
        }
        return [?seasons, ?chapters, ...people];
      case MarqueeTab.extras:
        return [
          if (sections.shows(DetailSection.extras))
            ?_row('extras', l10n.extras, [
              for (final e in _vm.extras)
                MarqueeCard.item(context, e, _vm.imageApi),
            ], m),
        ];
      case MarqueeTab.similar:
        return _similar(_tabItem, sections, pieces, seerrState, l10n, m);
      case MarqueeTab.details:
        return [?_details(_tabItem, _tabVm, sections, pieces, m)];
    }
  }

  /// The Series tab: the seasons, then the people, the extras, the titles
  /// like it and the show's details, down one scrolling page.
  List<_Section> _seriesContent(
    AggregatedItem item,
    List<AggregatedItem> seasons,
    DetailSectionVisibility sections,
    SeerrDetailPieces pieces,
    SeerrMediaDetailState? seerrState,
    AppLocalizations l10n,
    MarqueeMetrics m,
  ) {
    return [
      ?_row(
        'seasons',
        // "4 Seasons", then the show's pills. The phone keeps them in the
        // info line.
        l10n.seasonCount(seasons.length),
        [
          for (final (i, season) in seasons.indexed)
            MarqueeCard.item(
              context,
              season,
              _vm.imageApi,
              subtitle: season.childCount == null
                  ? null
                  : l10n.episodeCount(season.childCount!),
              onTap: () => _onPoster(season, i, m),
              onLongPress: m.isPhone ? null : () => _posterMenu(season),
              onHover: m.isPhone ? null : () => _itemModels.of(season),
              selected: !m.isPhone && season.id == _posterId,
              // The mouse opens a season straight away.
              action: m.layout == MarqueeLayout.desktop
                  ? (
                      icon: Icons.arrow_forward_rounded,
                      tooltip: l10n.marqueeOpenSeason,
                      onTap: () => _openSeason(season),
                    )
                  : null,
            ),
        ],
        m,
        count: false,
        titleAfter: m.isPhone
            ? null
            : MarqueeInfoLine(
                item: item,
                vm: _vm,
                metrics: m,
                parts: MarqueeInfoParts.pills,
              ),
        // TV keeps the season posters smaller than other posters, so the
        // row fits under the hero and Down doesn't scroll the page.
        cardWidth: m.isTv ? 90 : null,
        onFocusIndex: m.isPhone
            ? null
            : (i) => _pickPoster(seasons[i]),
      ),
      ..._people(item, sections, l10n, m),
      if (sections.shows(DetailSection.extras))
        ?_row('extras', l10n.extras, [
          for (final e in _vm.features)
            MarqueeCard.item(context, e, _vm.imageApi),
        ], m),
      ..._similar(item, sections, pieces, seerrState, l10n, m),
      ?_details(item, _vm, sections, pieces, m, title: l10n.details),
    ];
  }

  /// A show only in Seerr: its seasons, each card asking Seerr for its own.
  _Section? _seerrSeasons(
    AggregatedItem item,
    AppLocalizations l10n,
    MarqueeMetrics m,
  ) {
    final seerr = _vm.seerr;
    if (!_vm.isSeerrOnly || item.type != 'Series' || seerr == null) {
      return null;
    }
    final status = seerrItemSeasonStatus(_vm);
    return _row(
      'seerr-seasons',
      l10n.seasons,
      [
        for (final season in _vm.seasons)
          MarqueeCard.item(
            context,
            season,
            _vm.imageApi,
            subtitle: season.childCount == null
                ? null
                : l10n.episodeCount(season.childCount!),
            seerrStatus: status[season.indexNumber],
            onTap: () => showSeerrSeasonRequestDialog(
              context,
              seerr,
              season.indexNumber ?? 0,
            ),
          ),
      ],
      m,
      cardWidth: m.isTv ? 90 : null,
    );
  }

  String _episodesHub(String seasonId) => 'marquee-episodes-$seasonId';

  /// The show's episodes didn't load: its season tabs offer Retry.
  bool get _episodesFailed => _vm.seriesEpisodesFailed;

  /// Asks for the show's episodes until they're in or the load fails; the
  /// model drops a call while one is on its way.
  void _loadEpisodes() {
    if (_vm.seriesEpisodesLoaded || _episodesFailed) return;
    unawaited(_episodesLoaded(_vm.loadAllSeriesEpisodes()));
  }

  /// A failed load doesn't notify, so the page looks once [load] is done.
  Future<void> _episodesLoaded(Future<void> load) => load.then((_) {
    if (mounted && _vm.seriesEpisodesFailed) setState(() {});
  });

  /// Loads again. Focus on Retry, which goes, moves to the season tab, and
  /// on to the episodes once they're in.
  void _retryEpisodes(AggregatedItem season) {
    // A second press before the rebuild would start a second load.
    if (!_episodesFailed) return;
    final tab = _currentTabNode;
    if (tab != null &&
        tab.context?.mounted == true &&
        FocusManager.instance.primaryFocus == pageNode('episodes-retry')) {
      tab.requestFocus();
      _rowWhenIn = season.id;
    }
    unawaited(_episodesLoaded(_vm.refreshSeriesEpisodes()));
    setState(() {});
  }

  /// "Next: Dec 25 (S2:E1)" when the show has one and its Metadata Row entry
  /// is on.
  Widget? _nextPill(MarqueeMetrics m) {
    final upcoming = _vm.upcomingEpisode;
    if (upcoming == null ||
        detailMetadataLayout
            .hidden(widget.prefs)
            .contains(DetailMetadataItem.upcomingEpisodeDate.id)) {
      return null;
    }
    return UpcomingEpisodeBadge(
      text: upcoming.format(context),
      fontSize: StatusPill.size * m.scale,
    );
  }

  /// The phone keeps the page's parts in the content width, centered; TV and
  /// desktop run them to the page margin.
  Widget _contentBox(MarqueeMetrics m, Widget child) => Padding(
    padding: EdgeInsets.only(right: m.side),
    child: m.isPhone
        ? Center(child: SizedBox(width: m.contentWidth, child: child))
        : child,
  );

  /// A season tab: its episodes, then the shown episode's file and streams
  /// on TV and desktop.
  List<_Section> _seasonContent(
    AggregatedItem season,
    List<AggregatedItem> episodes,
    AggregatedItem? picked,
    ItemDetailViewModel? shownVm,
    DetailSectionVisibility sections,
    AppLocalizations l10n,
    MarqueeMetrics m, {
    bool waiting = false,
    bool last = false,
  }) {
    if (episodes.isEmpty && _episodesFailed) {
      final node = pageNode('episodes-retry');
      return [
        (
          node: node,
          child: _contentBox(
            m,
            MarqueeTabError(
              title: season.name,
              metrics: m,
              node: node,
              onRetry: () => _retryEpisodes(season),
              onUp: () => moveUp(node),
              onDown: () => moveDown(node),
            ),
          ),
        ),
      ];
    }
    if (episodes.isEmpty && !_vm.seriesEpisodesLoaded) {
      final count = season.childCount;
      final title = count == null
          ? season.name
          : '${season.name} · ${l10n.episodeCount(count)}';
      return [
        (
          node: null,
          child: m.isPhone
              ? _contentBox(m, MarqueeLoadingList(title: title, metrics: m))
              : MarqueeLoadingRow(title: title, metrics: m),
        ),
      ];
    }
    if (episodes.isEmpty) {
      return [
        (
          node: null,
          child: Text(
            l10n.noEpisodesLoaded,
            style: TextStyle(
              fontSize: m.infoFont + 1,
              color: MarqueeTheme.muted,
            ),
          ),
        ),
      ];
    }
    final title = '${season.name} · ${l10n.episodeCount(episodes.length)}';
    // The show's next episode pill, after the last season's title. The
    // phone's hero already shows it.
    final next = last && !m.isPhone ? _nextPill(m) : null;
    // The season folder's own extras. The show's sit on the Series tab.
    final extras = sections.shows(DetailSection.extras)
        ? _row('extras-${season.id}', l10n.extras, [
            for (final e in _vm.pickedSeasonExtras)
              MarqueeCard.item(context, e, _vm.imageApi),
          ], m)
        : null;
    if (m.isPhone) {
      // The phone lists them: the still plays, the row opens the sheet. The
      // list is a stop for a keyboard too, handing focus to its first row.
      final list = pageNode('episodes');
      return [
        (
          node: list,
          child: _contentBox(
            m,
            Focus(
              focusNode: list,
              skipTraversal: true,
              onFocusChange: (focused) {
                if (!focused || !list.hasPrimaryFocus) return;
                list.traversalDescendants.firstOrNull?.requestFocus();
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  MarqueeRowTitle(title: title, metrics: m),
                  const SizedBox(height: 14),
                  MarqueeEpisodeList(
                    episodes: episodes,
                    imageUrlOf: (e) => _episodeImage(e, m),
                    overviewOf: overviewText,
                    onPlay: (e) => _playEpisode(e, m),
                    onOpen: (e) => _openEpisodeSheet(e, m),
                  ),
                ],
              ),
            ),
          ),
        ),
        ?extras,
      ];
    }
    final node = pageNode('episodes');
    if (_rowWhenIn == season.id) {
      _rowWhenIn = null;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && (_currentTabNode?.hasPrimaryFocus ?? false)) {
          _focus(node);
        }
      });
    }
    final start = picked ?? marqueeDefaultPick(episodes);
    final shown = shownVm?.item;
    return [
      (
        node: node,
        child: MarqueeCardRow(
          title: title,
          titleAfter: next,
          cards: [
            for (final (i, e) in episodes.indexed)
              _episodeCard(e, i, m, l10n, selected: e.id == picked?.id),
          ],
          metrics: m,
          node: node,
          hubKey: _episodesHub(season.id),
          onVertical: _vertical(node),
          startIndex: start == null ? null : episodes.indexOf(start),
          onFocusIndex: m.isPhone
              ? null
              : (i) => _pick(episodes[i]),
        ),
      ),
      if (!m.isPhone && shownVm != null && shown != null) ...[
        for (final row in _episodeRows(
          shownVm.item ?? shown,
          shownVm,
          sections,
          l10n,
          m,
        ))
          (node: row.node, child: _waitingFor(waiting, row.child)),
        (
          node: null,
          // Follows its model on its own, like the strip.
          child: _waitingFor(
            waiting,
            ListenableBuilder(
              listenable: shownVm,
              builder: (context, _) =>
                  _details(
                    shownVm.item ?? shown,
                    shownVm,
                    sections,
                    SeerrDetailPieces.none,
                    m,
                    title: l10n.marqueeEpisodeDetails,
                    fileOnly: true,
                    sourceId: _sourceOf(shown.id),
                  )?.child ??
                  const SizedBox.shrink(),
            ),
          ),
        ),
      ],
      ?extras,
    ];
  }

  /// The picked episode's own chapters, cast and extras.
  List<_Section> _episodeRows(
    AggregatedItem episode,
    ItemDetailViewModel vm,
    DetailSectionVisibility sections,
    AppLocalizations l10n,
    MarqueeMetrics m,
  ) => [
    ?_chapters(
      episode,
      sections,
      l10n,
      m,
      id: 'chapters-${episode.id}',
      onPlay: (start) => unawaited(
        playDetailFromChapter(
          context,
          vm,
          episode,
          start,
          _sourceOf(episode.id),
        ),
      ),
    ),
    ..._people(episode, sections, l10n, m, vm: vm),
    if (sections.shows(DetailSection.extras))
      ?_row('extras-${episode.id}', l10n.extras, [
        for (final e in vm.features) MarqueeCard.item(context, e, vm.imageApi),
      ], m),
  ];

  String? _episodeImage(AggregatedItem episode, MarqueeMetrics m) =>
      minimalistEpisodeImageUrl(
        episode,
        _vm,
        prefs: widget.prefs,
        cardWidth: m.wideCard,
        devicePixelRatio: MediaQuery.devicePixelRatioOf(context),
      );

  /// An episode card: "E3 · Name", its runtime and the time left.
  MarqueeCard _episodeCard(
    AggregatedItem episode,
    int index,
    MarqueeMetrics m,
    AppLocalizations l10n, {
    bool selected = false,
  }) {
    final runtime = episode.runtime;
    final position = episode.playbackPosition;
    final left =
        runtime != null &&
            position != null &&
            !episode.isPlayed &&
            position > Duration.zero &&
            position < runtime
        ? l10n.timeRemaining(formatRuntimeShort(runtime - position))
        : null;
    return MarqueeCard(
      title: marqueeEpisodeTitle(episode, l10n),
      subtitle: [
        if (runtime != null && runtime > Duration.zero)
          formatRuntimeShort(runtime),
        ?left,
      ].join(' · '),
      imageUrl: _episodeImage(episode, m),
      aspectRatio: 16 / 9,
      onTap: () => _onEpisode(episode, index, m),
      onHover: m.isPhone ? null : () => _itemModels.of(episode),
      selected: selected,
      // The mouse plays an episode straight away.
      action: m.layout == MarqueeLayout.desktop
          ? (
              icon: Icons.play_arrow_rounded,
              tooltip: l10n.play,
              onTap: () => _playEpisode(episode, m),
            )
          : null,
      isPlayed: episode.isPlayed,
      playedPercentage: episode.playedPercentage,
      isFavorite: episode.isFavorite,
      itemType: 'Episode',
      badgeItemId: episode.id,
    );
  }

  /// The details block: the file and its streams, then (unless [fileOnly])
  /// the studios, Seerr's chips, numbers and where to watch, and reviews.
  /// Null when none of it has anything to show.
  _Section? _details(
    AggregatedItem item,
    ItemDetailViewModel vm,
    DetailSectionVisibility sections,
    SeerrDetailPieces pieces,
    MarqueeMetrics m, {
    String? title,
    bool fileOnly = false,
    String? sourceId,
  }) {
    final hasFile =
        sections.shows(DetailSection.mediaInfo) && item.mediaSources.isNotEmpty;
    final hasRest =
        !fileOnly &&
        ((sections.shows(DetailSection.studios) && item.studios.isNotEmpty) ||
            (sections.shows(DetailSection.reviews) && vm.reviews.isNotEmpty) ||
            pieces.chips ||
            pieces.stats ||
            pieces.streaming);
    if (!hasFile && !hasRest) return null;
    final chips = pageNode('seerr-chips');
    final block = MarqueeDetailsTab(
      item: item,
      vm: vm,
      prefs: widget.prefs,
      selectedMediaSourceId: fileOnly ? sourceId : widget.selectedMediaSourceId,
      sections: sections,
      metrics: m,
      chipsNode: chips,
      onUp: () => moveUp(chips),
      onDown: () => moveDown(chips),
      fileOnly: fileOnly,
    );
    return (
      node: !fileOnly && pieces.chips ? chips : null,
      child: title == null
          ? block
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                MarqueeRowTitle(title: title, metrics: m),
                SizedBox(height: 14 * m.scale),
                block,
              ],
            ),
    );
  }

  _Section? _row(
    String id,
    String title,
    List<MarqueeCard> cards,
    MarqueeMetrics m, {
    bool count = true,
    void Function(int index)? onFocusIndex,
    double? cardWidth,
    int? startIndex,
    Widget? trailing,
    Widget? titleAfter,
  }) {
    if (cards.isEmpty) return null;
    final node = pageNode('row-$id');
    return (
      node: node,
      child: MarqueeCardRow(
        title: title,
        count: count ? cards.length : null,
        cards: cards,
        metrics: m,
        node: node,
        hubKey: 'marquee-$id-${_vm.item?.id}',
        onVertical: _vertical(node),
        onFocusIndex: onFocusIndex,
        cardWidth: cardWidth,
        startIndex: startIndex,
        trailing: trailing,
        titleAfter: titleAfter,
      ),
    );
  }

  // ---- Books and audiobooks --------------------------------------------------

  /// What Marquee loads itself for the page's item: a book's series. Null
  /// until in.
  String? _loadedFor;
  List<AggregatedItem>? _seriesBooks;

  void _loadOwn(AggregatedItem item) {
    if (_loadedFor == item.id) return;
    _loadedFor = item.id;
    _seriesBooks = null;
    final client = marqueeClientFor(item.serverId);
    unawaited(
      loadMarqueeSeriesBooks(_vm, client, item).then((books) {
        if (mounted && _loadedFor == item.id) {
          setState(() => _seriesBooks = books);
        }
      }),
    );
  }

  /// Audiobook chapters by book id, for the page's book and the ones picked
  /// in its series row. Missing until in.
  final _chapterLists = <String, List<MarqueeChapter>>{};
  final _chaptersAsked = <String>{};

  /// The audiobook whose chapters the first tab last showed.
  AggregatedItem? _chaptersBook;

  /// The hero's chapters. While a picked audiobook's load, the last ones
  /// shown stay, dimmed, so the page keeps its height.
  _Section? _heroChapters(
    DetailSectionVisibility sections,
    AppLocalizations l10n,
    MarqueeMetrics m,
  ) {
    if (!sections.shows(DetailSection.chapters)) return null;
    final hero = _tabItem;
    if (hero.type == 'AudioBook' && _chapterLists[hero.id] != null) {
      _chaptersBook = hero;
    }
    final book = _chaptersBook;
    if (book == null || hero.type != 'AudioBook') return null;
    return _chapterSection(
      book,
      _chapterLists[book.id]!,
      l10n,
      m,
      waiting: book.id != hero.id,
    );
  }

  /// Loads [book]'s chapters once; the page rebuilds when they are in.
  void _chaptersOf(AggregatedItem book) {
    if (!_chaptersAsked.add(book.id)) return;
    unawaited(
      loadMarqueeChapters(marqueeClientFor(book.serverId), book).then((c) {
        if (mounted) setState(() => _chapterLists[book.id] = c);
      }),
    );
  }

  /// A book page's row of its series, the book itself first in line for
  /// focus. A book series page has its books from the view model.
  _Section? _seriesBooksRow(
    AggregatedItem book,
    List<AggregatedItem> books,
    MarqueeMetrics m,
  ) {
    if (books.length < 2) return null;
    final at = books.indexWhere((b) => b.id == book.id);
    // The phone opens a book's own page; TV and desktop put it in the hero.
    final picks = !m.isPhone;
    final lit = books.any((b) => b.id == _bookId) ? _bookId : book.id;
    return _row(
      'series-books',
      book.seriesName ?? _vm.item?.name ?? '',
      [
        for (final b in books)
          MarqueeCard.item(
            context,
            b,
            _vm.imageApi,
            subtitle: b.productionYear?.toString(),
            // Audiobook covers are square.
            aspectRatio: b.type == 'AudioBook' ? 1 : null,
            onTap: picks ? () => _onBook(b, book) : null,
            onHover: picks && b.id != book.id
                ? () => _itemModels.of(b)
                : null,
            selected: picks && b.id == lit,
          ),
      ],
      m,
      startIndex: at >= 0 ? at : null,
      onFocusIndex: picks ? (i) => _pickBook(books[i]) : null,
    );
  }

  /// The chapter list, the one being listened to marked.
  /// The chapters as a sideways row of tiles, opening on the one being
  /// listened to, with where the listener is at the end of its title.
  /// [waiting]: another book's chapters stand in while the hero's load,
  /// dimmed and out of reach.
  _Section? _chapterSection(
    AggregatedItem book,
    List<MarqueeChapter> chapters,
    AppLocalizations l10n,
    MarqueeMetrics m, {
    bool waiting = false,
  }) {
    if (chapters.isEmpty) return null;
    final current = marqueeCurrentChapter(chapters);
    final left = marqueeBookLeft(chapters);
    final summary = current == null
        ? null
        : [
            l10n.marqueeChapterOf(current + 1, chapters.length),
            if (left > Duration.zero)
              l10n.bookTimeLeft(formatRuntimeShort(left)),
          ].join(' · ');
    final row = _row(
      'chapters-${book.id}',
      l10n.chapters,
      [
        for (final (i, c) in chapters.indexed)
          MarqueeCard(
            title: c.name,
            subtitle: i == current && c.left != null
                ? l10n.timeRemaining(formatPlaybackDuration(c.left!))
                : (c.length == null ? null : formatPlaybackDuration(c.length!)),
            aspectRatio: 16 / 9,
            art: MarqueeChapterTile(
              done: c.played,
              progress: c.progress,
              metrics: m,
            ),
            onTap: () => unawaited(_playChapter(book, chapters, i)),
          ),
      ],
      m,
      cardWidth: m.isPhone ? 150 : (m.isTv ? 130 : 176 * m.scale),
      startIndex: current,
      trailing: summary == null
          ? null
          : Text(
              summary,
              style: TextStyle(
                fontSize: m.isTv ? 11.0 : 13 * m.scale,
                fontWeight: FontWeight.w500,
                color: MarqueeTheme.muted,
              ),
            ),
    );
    if (row == null || !waiting) return row;
    return (node: row.node, child: _waitingFor(true, row.child));
  }

  /// Plays from a chapter: its file and the ones after it, or the book from
  /// the chapter's start. A picked chapter starts at its top.
  Future<void> _playChapter(
    AggregatedItem book,
    List<MarqueeChapter> chapters,
    int index,
  ) async {
    final manager = GetIt.instance<PlaybackManager>();
    final chapter = chapters[index];
    // Through the shared start, as the track lists play, so a start that
    // fails says so.
    await launchPlayerWhilePreparing(
      context,
      manager: manager,
      destination: Destinations.audioPlayer,
      startPlayback: (session) async {
        await runPlaybackStart(
          session,
          () => chapter.item != null
              ? manager.playItems([
                  for (final c in chapters) ?c.item,
                ], startIndex: index)
              : manager.playItems([book], startPosition: chapter.start),
        );
        return true;
      },
    );
  }

  /// A first tab with nothing of its own (no chapters, no people) borrows
  /// the best row the page has: the films of the movie's collection, more
  /// like it, or its extras.
  _Section? _mainFallback(
    AggregatedItem item,
    DetailSectionVisibility sections,
    AppLocalizations l10n,
    MarqueeMetrics m,
  ) {
    if (sections.shows(DetailSection.collections)) {
      for (final c in _vm.parentCollections) {
        final films = [
          for (final f in c.items)
            if (f.id != item.id) MarqueeCard.item(context, f, _vm.imageApi),
        ];
        if (_row('main-collection', c.name, films, m) case final row?) {
          return row;
        }
      }
    }
    if (sections.shows(DetailSection.moreLikeThis)) {
      final similar = [
        for (final s in _vm.similar) MarqueeCard.item(context, s, _vm.imageApi),
      ];
      if (_row('main-similar', l10n.moreLikeThis, similar, m, count: false)
          case final row?) {
        return row;
      }
    }
    if (sections.shows(DetailSection.extras)) {
      final extras = [
        for (final e in _vm.extras) MarqueeCard.item(context, e, _vm.imageApi),
      ];
      if (_row('main-extras', l10n.extras, extras, m) case final row?) {
        return row;
      }
    }
    return null;
  }

  _Section? _chapters(
    AggregatedItem item,
    DetailSectionVisibility sections,
    AppLocalizations l10n,
    MarqueeMetrics m, {
    String id = 'chapters',
    ValueChanged<Duration>? onPlay,
  }) {
    final play = onPlay ?? widget.onPlayFromChapter;
    final chapters = item.chapters;
    if (!sections.shows(DetailSection.chapters) || chapters.isEmpty) {
      return null;
    }
    final width = m.wideCard;
    final maxWidth = (width * 2).round();
    // Series thumbnails hide chapter frames too, so they give nothing away.
    final seriesArt = widget.prefs.effectiveDetailUseSeriesThumbnails
        ? resolveSeriesLandscapeThumbnailUrl(
            item,
            _vm.imageApi,
            maxWidth: maxWidth,
          )
        : null;
    return _row(id, l10n.chapters, [
      for (final (i, chapter) in chapters.indexed)
        () {
          final ticks = chapter['StartPositionTicks'];
          final start = ticks is num
              ? Duration(microseconds: ticks.toInt() ~/ 10)
              : Duration.zero;
          final name = (chapter['Name'] as String?)?.trim();
          final tag = chapter['ImageTag'] as String?;
          return MarqueeCard(
            title:
                '${i + 1} · ${name == null || name.isEmpty ? l10n.chapterNumber(i + 1) : name}',
            subtitle: formatPlaybackDuration(start),
            imageUrl:
                seriesArt ??
                (tag == null || tag.isEmpty
                    ? null
                    : _vm.imageApi.getChapterImageUrl(
                        item.id,
                        index: i,
                        maxWidth: maxWidth,
                        tag: tag,
                      )),
            onTap: () => play?.call(start),
          );
        }(),
    ], m);
  }

  // ---- Music and playlists -------------------------------------------------

  /// An album's artist and that artist's albums, loaded by Marquee for the
  /// album's Artist tab.
  String? _artistFor;
  AggregatedItem? _artist;
  List<AggregatedItem> _artistAlbums = const [];

  void _loadArtist(AggregatedItem album) {
    if (_artistFor == album.id) return;
    _artistFor = album.id;
    unawaited(
      loadMarqueeArtistAlbums(marqueeClientFor(album.serverId), album).then((
        found,
      ) {
        if (!mounted || _artistFor != album.id) return;
        setState(() {
          _artist = found.artist;
          _artistAlbums = found.albums;
        });
      }),
    );
  }

  /// An album's tracks, in two columns on TV and desktop, the one Play
  /// resumes on marked.
  _Section? _trackList(
    AggregatedItem album,
    AppLocalizations l10n,
    MarqueeMetrics m,
  ) {
    final tracks = _vm.tracks;
    if (tracks.isEmpty) return null;
    return _list(
      'tracks',
      l10n.tracklist,
      tracks,
      [
        for (final t in tracks)
          MarqueeListEntry(
            title: t.name,
            trailing: marqueeTrackLength(t, formatPlaybackDuration),
          ),
      ],
      m,
      columns: 2,
      current: watchStateOf(album).hasProgress
          ? marqueeAlbumResumeIndex(tracks)
          : null,
    );
  }

  /// A playlist's entries in its own order, each with its thumbnail.
  _Section? _playlistList(AppLocalizations l10n, MarqueeMetrics m) {
    final items = _vm.tracks;
    if (items.isEmpty) return null;
    return _list(
      'playlist',
      l10n.items,
      items,
      [
        for (final i in items)
          MarqueeListEntry(
            title: i.name,
            line: marqueeEntryLine(i, l10n),
            // A track reads as a clock, a film or an episode as a runtime.
            trailing: i.type == 'Audio'
                ? marqueeTrackLength(i, formatPlaybackDuration)
                : marqueeTrackLength(i, formatRuntimeShort),
            imageUrl: _thumbOf(i),
            aspectRatio: switch (i.type) {
              'Movie' || 'Series' || 'BoxSet' => 2 / 3,
              'Episode' || 'Video' || 'MusicVideo' || 'TvChannel' => 16 / 9,
              _ => 1,
            },
          ),
      ],
      m,
      thumbnails: true,
    );
  }

  /// An entry's own image, a track's album cover when it has none.
  String? _thumbOf(AggregatedItem item) {
    if (item.primaryImageTag case final tag?) {
      return _vm.imageApi.getPrimaryImageUrl(item.id, maxHeight: 160, tag: tag);
    }
    final albumId = item.rawData['AlbumId']?.toString();
    final albumTag = item.rawData['AlbumPrimaryImageTag'] as String?;
    if (albumId == null || albumTag == null) return null;
    return _vm.imageApi.getPrimaryImageUrl(
      albumId,
      maxHeight: 160,
      tag: albumTag,
    );
  }

  _Section? _list(
    String id,
    String title,
    List<AggregatedItem> items,
    List<MarqueeListEntry> entries,
    MarqueeMetrics m, {
    int columns = 1,
    bool thumbnails = false,
    int? current,
  }) {
    final node = pageNode('list-$id');
    return (
      node: m.isPhone ? null : node,
      child: MarqueeNumberedList(
        key: ValueKey('marquee-list-$id-${_vm.item?.id}'),
        title: title,
        entries: entries,
        metrics: m,
        node: node,
        columns: columns,
        thumbnails: thumbnails,
        current: current,
        onPlay: (i) => unawaited(playDetailTracks(context, items, i)),
        onMenu: (i) => _entryMenu(items, i),
        onLeave: (isUp) => isUp ? moveUp(node) : moveDown(node),
      ),
    );
  }

  /// The shared track menu for one entry: play from it, next, queue, add to
  /// a playlist, details, favorite.
  void _entryMenu(List<AggregatedItem> items, int index) {
    final item = items[index];
    final manager = GetIt.instance<PlaybackManager>();
    unawaited(
      TrackActionDialog.show(
        context,
        track: item,
        onPlay: () => unawaited(playDetailTracks(context, items, index)),
        onPlayFromStart: () =>
            unawaited(playDetailTracks(context, items, index, fromStart: true)),
        onPlayNext: () => manager.queueService.insertNext(item),
        onAddToQueue: () => manager.queueService.addToQueue(item),
        onAddToPlaylist: () => AddToPlaylistDialog.show(
          context,
          itemIds: [item.id],
          serverId: item.serverId,
        ),
        onViewDetails: () => openMarqueeItem(context, item),
        // On the entry's own server, which a playlist across servers mixes.
        onToggleFavorite: () =>
            ItemMutationRepository(marqueeClientFor(item.serverId))
                .setFavorite(item.id, isFavorite: !item.isFavorite),
      ),
    );
  }

  /// An artist's albums, oldest first, on the artist's first tab.
  _Section? _artistAlbumsRow(AppLocalizations l10n, MarqueeMetrics m) {
    final albums = [..._vm.albums]
      ..sort((a, b) => (a.productionYear ?? 0).compareTo(b.productionYear ?? 0));
    return _row('albums', artistAlbumsTitle(l10n, _vm.albums), [
      for (final a in albums)
        MarqueeCard.item(
          context,
          a,
          _vm.imageApi,
          subtitle: a.productionYear?.toString(),
          aspectRatio: 1,
        ),
    ], m);
  }

  /// An album's Artist tab: the artist, then the artist's albums, this one
  /// first in line for focus.
  _Section? _albumArtistRow(AggregatedItem album, MarqueeMetrics m) {
    final artist = _artist;
    final at = _artistAlbums.indexWhere((a) => a.id == album.id);
    return _row(
      'artist-albums',
      artist?.name ?? marqueeAlbumArtist(album)?.name ?? '',
      [
        if (artist != null)
          MarqueeCard.item(context, artist, _vm.imageApi, aspectRatio: 1),
        for (final a in _artistAlbums)
          MarqueeCard.item(
            context,
            a,
            _vm.imageApi,
            subtitle: a.productionYear?.toString(),
            aspectRatio: 1,
          ),
      ],
      m,
      count: false,
      startIndex: at < 0 ? null : at + (artist != null ? 1 : 0),
    );
  }

  // ---- People ---------------------------------------------------------------

  /// A person's Seerr credits: the titles the library may lack. Empty until
  /// they load, and when Seerr isn't set up.
  List<SeerrDiscoverItem> get _seerrCast =>
      _vm.seerrCredits?.cast ?? const [];
  List<SeerrDiscoverItem> get _seerrCrewRaw =>
      _vm.seerrCredits?.crew ?? const [];

  /// Sorted as read, so a change of the sort setting reaches it as it does
  /// the cast.
  List<SeerrDiscoverItem> get _seerrCrew =>
      _sortedCredits(_seerrCrewRaw, crew: true);

  List<SeerrDiscoverItem> get _seerrMovies =>
      _sortedCredits(marqueeSeerrCredits(_seerrCast, mediaType: 'movie'));
  List<SeerrDiscoverItem> get _seerrShows =>
      _sortedCredits(marqueeSeerrCredits(_seerrCast, mediaType: 'tv'));

  List<SeerrDiscoverItem> _sortedCredits(
    List<SeerrDiscoverItem> credits, {
    bool crew = false,
  }) => arrangeSeerrCredits(credits, widget.prefs, isCrew: crew);

  List<AggregatedItem> _sortedTitles(List<AggregatedItem> items) =>
      sortJellyfinFilmography(
        items,
        widget.prefs.get(UserPreferences.personPageSortOption),
      );

  /// A row of a person's library titles, each with their role and its year
  /// ("Walter White · 2008").
  _Section? _titlesRow(
    String id,
    String title,
    List<AggregatedItem> items,
    MarqueeMetrics m, {
    bool overview = false,
  }) => _row(id, title, [
    for (final i in _sortedTitles(items))
      MarqueeCard.item(
        context,
        i,
        _vm.imageApi,
        subtitle: marqueeRoleLine(i),
        overview: overview ? overviewText(i) : null,
      ),
  ], m);

  /// A person's first tab: every title of theirs in the library but their
  /// guest episodes, which have the Series tab.
  _Section? _filmographyRow(
    DetailSectionVisibility sections,
    AppLocalizations l10n,
    MarqueeMetrics m,
  ) => _titlesRow(
    'filmography',
    l10n.spotlightFilmography,
    _personTitles(sections),
    m,
  );

  /// A person's first tab: their titles but guest episodes, music videos
  /// only when that section is on.
  List<AggregatedItem> _personTitles(DetailSectionVisibility sections) => [
    for (final i in _vm.filmography)
      if (i.type != 'Episode' &&
          (i.type != 'MusicVideo' || sections.shows(DetailSection.musicVideos)))
        i,
  ];

  /// The kicker's "In N titles": the first tab's titles, and each show the
  /// person only guests on, once.
  int _personTitleCount(DetailSectionVisibility sections) =>
      _personTitles(sections).length +
      (sections.shows(DetailSection.guestAppearances)
          ? {
              for (final e in marqueeGuestEpisodes(_vm.filmography))
                e.seriesId ?? e.id,
            }.length
          : 0);

  /// Seerr's titles, null when there are none.
  _Section? _creditsRow(
    String id,
    String title,
    List<SeerrDiscoverItem> credits,
    MarqueeMetrics m,
  ) => credits.isEmpty ? null : _seerrRow(id, title, credits, m);

  /// A person's Details tab: the whole biography.
  _Section? _personDetails(
    AggregatedItem person,
    DetailSectionVisibility sections,
    AppLocalizations l10n,
    MarqueeMetrics m,
  ) {
    final biography = detailBiography(person, sections);
    if (biography == null) return null;
    return (
      node: null,
      child: Padding(
        padding: EdgeInsets.only(right: m.side),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 760 * m.scale),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              MarqueeRowTitle(title: l10n.biography, metrics: m),
              SizedBox(height: m.gap),
              Text(
                biography,
                textAlign: TextAlign.justify,
                style: TextStyle(
                  fontSize: m.infoFont + 2,
                  height: 1.5,
                  color: MarqueeTheme.muted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// The stub of a collection's ticket, set as the page builds.
  String? _boxSetStub;

  /// An audiobook being listened to: its chapter and how many ("4 / 32").
  String? _chapterStub(AggregatedItem book) {
    final chapters = _chapterLists[book.id];
    if (chapters == null || chapters.isEmpty) return null;
    final current = marqueeCurrentChapter(chapters);
    return current == null ? null : '${current + 1} / ${chapters.length}';
  }

  /// The titles the Films row last drew, in order.
  List<AggregatedItem> _shownFilms = const [];

  /// A collection's titles in Play's order, with the ones the library lacks
  /// when Seerr may show them. A first load waits for what the order needs,
  /// but a row already on screen keeps its titles, since taking it away drops
  /// the focus on it.
  List<AggregatedItem> _collectionFilms(DetailSectionVisibility sections) {
    final awaitsPages = marqueeFilmsAwaitPages(_vm, widget.prefs);
    if (awaitsPages) {
      final vm = _vm;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && vm == _vm) unawaited(vm.loadAllCollectionItems());
      });
    }
    if (awaitsPages ||
        (sections.shows(DetailSection.playlistOrder) &&
            _vm.playlistIndexBuilding)) {
      final owned = {for (final f in _vm.collectionItems) f.id: f};
      return [
        for (final f in _shownFilms)
          if (f.serverId == 'seerr') f else ?owned[f.id],
      ];
    }
    final l10n = AppLocalizations.of(context);
    return _shownFilms = marqueeCollectionGroup(
      _vm,
      widget.prefs,
      l10n,
    ).single.$3;
  }

  FocusNode get _sortNode => pageNode('collection-sort');

  /// The Films row: the collection's titles in Play's order, the one Play
  /// starts first in line for focus. With the play order on, the sort
  /// control ends its title line, and Up from the row stops on it. While
  /// titles are selected Up goes to the bar.
  _Section? _filmsRow(
    AggregatedItem item,
    List<AggregatedItem> films,
    AggregatedItem? next,
    DetailSectionVisibility sections,
    AppLocalizations l10n,
    MarqueeMetrics m,
  ) {
    if (films.isEmpty) return null;
    final node = pageNode('row-films');
    // A Seerr-only collection has no library titles for the sort to order.
    final sortable =
        sections.shows(DetailSection.playlistOrder) && !_vm.isSeerrOnly;
    final vertical = _vertical(node);
    final selection = pageSelection?.selection;
    String subtitle(AggregatedItem f) {
      final runtime = f.runtime;
      return [
        if (f.productionYear != null) '${f.productionYear}',
        if (f.serverId != 'seerr' && runtime != null && runtime > Duration.zero)
          formatRuntimeShort(runtime),
      ].join(' · ');
    }

    return (
      node: node,
      child: MarqueeCardRow(
        title: collectionLabel(collectionGroups(_vm, widget.prefs, l10n), l10n),
        count: films.length,
        cards: [
          for (final (i, f) in films.indexed)
            MarqueeCard.item(
              context,
              f,
              _vm.imageApi,
              subtitle: subtitle(f),
              onTap: () {
                if (selection?.tapSelects(f, i) ?? false) return;
                openMarqueeItem(context, f);
              },
              onLongPress: f.isSeerrOnly ? null : () => onCollectionCardMenu(f),
              onTouchLongPress: selection?.onCardTouchLongPress(f, i),
              selectionMark: selection?.cardMark(f),
            ),
        ],
        metrics: m,
        node: node,
        hubKey: 'marquee-films-${item.id}-${_vm.collectionSort.name}',
        startIndex: next == null ? null : films.indexOf(next),
        // shortcut: only focus loads the next page, so touch scrolling stops
        // at the first 50 titles. Add a scroll listener if that matters.
        onFocusIndex: (index) {
          if (index >= films.length - 8) {
            unawaited(_vm.loadMoreCollectionItems());
          }
        },
        onVertical: (isUp) {
          if (isUp && selecting) {
            rememberRowCard(node);
            toNavbar();
            return true;
          }
          if (isUp && sortable && _sortNode.context?.mounted == true) {
            _sortNode.requestFocus();
            return true;
          }
          return vertical(isUp);
        },
        trailing: sortable
            ? MarqueeSortButton(
                node: _sortNode,
                label: getCollectionSortLabel(_vm.collectionSort, l10n),
                metrics: m,
                onPressed: () =>
                    unawaited(showCollectionSortDialog(context, vm: _vm)),
                onUp: () => moveUp(node),
                onDown: () => _focus(node),
              )
            : null,
      ),
    );
  }

  List<_Section> _people(
    AggregatedItem item,
    DetailSectionVisibility sections,
    AppLocalizations l10n,
    MarqueeMetrics m, {
    ItemDetailViewModel? vm,
  }) {
    final source = vm ?? _vm;
    _Section? group(
      String id,
      String title,
      List<Map<String, dynamic>> people, {
      bool count = false,
    }) {
      if (people.isEmpty) return null;
      final node = pageNode('people-$id');
      return (
        node: m.isPhone ? null : node,
        child: MarqueePeopleGroup(
          title: title,
          count: count ? people.length : null,
          people: people,
          imageApi: _vm.imageApi,
          serverId: item.serverId,
          metrics: m,
          node: node,
          hubKey: 'marquee-people-$id-${item.id}',
          onVertical: _vertical(node),
        ),
      );
    }

    return [
      if (sections.shows(DetailSection.cast))
        ?group('cast', l10n.castMembers, source.actors, count: true),
      if (sections.shows(DetailSection.crew))
        ?group('crew', l10n.marqueeDirectorsWriters, [
          ...source.directors,
          ...source.writers,
        ]),
    ];
  }

  List<_Section> _similar(
    AggregatedItem item,
    DetailSectionVisibility sections,
    SeerrDetailPieces pieces,
    SeerrMediaDetailState? seerrState,
    AppLocalizations l10n,
    MarqueeMetrics m,
  ) {
    final vm = _tabVm;
    final out = <_Section>[];
    // A title only in Seerr has no library collection: Seerr's stands in,
    // first, as "Part of" does for a library title.
    final seerrCollection = seerrState?.movie?.collection;
    if (vm.isSeerrOnly && pieces.collection && seerrCollection != null) {
      final node = pageNode('seerr-part-of');
      out.add((
        node: node,
        child: Padding(
          padding: EdgeInsets.only(right: m.side),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              MarqueeRowTitle(title: l10n.marqueePartOf, metrics: m),
              SizedBox(height: detailRowHeadingGap * m.scale),
              // The banner ends Seerr's block elsewhere, so it leaves Down
              // alone: here the page's next stop takes it.
              Focus(
                canRequestFocus: false,
                skipTraversal: true,
                onKeyEvent: (_, event) {
                  if (event is! KeyDownEvent ||
                      event.logicalKey != LogicalKeyboardKey.arrowDown) {
                    return KeyEventResult.ignored;
                  }
                  moveDown(node);
                  return KeyEventResult.handled;
                },
                child: SeerrCollectionBanner(
                  collection: seerrCollection,
                  focusNode: node,
                  onNavigateUp: () => moveUp(node),
                ),
              ),
            ],
          ),
        ),
      ));
    }
    if (sections.shows(DetailSection.collections)) {
      final partOf = [
        for (final c in vm.parentCollections)
          if (c.items.isNotEmpty)
            MarqueeCard.item(context, c.boxSetItem, _vm.imageApi),
      ];
      if (_row('part-of', l10n.marqueePartOf, partOf, m, count: false)
          case final row?) {
        out.add(row);
      }
    }
    if (sections.shows(DetailSection.moreLikeThis)) {
      final similar = [
        for (final s in vm.similar) MarqueeCard.item(context, s, _vm.imageApi),
      ];
      if (_row('similar', l10n.moreLikeThis, similar, m, count: false)
          case final row?) {
        out.add(row);
      }
    }
    if (seerrState != null) {
      final label = GetIt.instance<SeerrPreferences>().labelOrDefault(
        l10n.seerr,
      );
      if (pieces.recommendations) {
        out.add(
          _seerrRow(
            'seerr-recommendations',
            '$label · ${l10n.recommendations}',
            seerrState.recommendations,
            m,
          ),
        );
      }
      if (pieces.similarItems.isNotEmpty) {
        out.add(
          _seerrRow(
            'seerr-similar',
            '$label · ${l10n.similar}',
            pieces.similarItems,
            m,
          ),
        );
      }
    }
    return out;
  }

  /// Seerr's own titles, in the shared Seerr row, whose cards open Seerr.
  _Section _seerrRow(
    String id,
    String title,
    List<SeerrDiscoverItem> items,
    MarqueeMetrics m,
  ) {
    final node = pageNode(id);
    return (
      node: node,
      child: MarqueeScrollHost(
        builder: (context, scroll) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.only(right: m.side),
              child: MarqueeRowTitle(
                title: title,
                metrics: m,
                controller: scroll,
              ),
            ),
            // The shared row leaves its own ring room over the posters.
            SizedBox(height: detailRowHeadingGap * m.scale),
            SeerrAppearancesRow(
              items: items,
              prefs: widget.prefs,
              scrollController: scroll,
              firstFocusNode: node,
              onItemKeyEvent: rowKeys(node, items.length),
              customCardWidth: m.posterCard,
            ),
          ],
        ),
      ),
    );
  }
}

