import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:server_core/server_core.dart' show MediaServerClient;

import '../../../../data/models/aggregated_item.dart';
import '../../../../data/utils/kids_shows.dart';
import '../../../../data/viewmodels/item_detail_view_model.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../preference/user_preferences.dart';
import '../../../../util/item_watch_state.dart';
import '../../../navigation/destinations.dart';
import '../../../widgets/bottom_nav/bottom_navbar.dart';
import '../../../widgets/focus/focusable_wrapper.dart';
import '../../../widgets/focus/hub_focus_memory.dart';
import '../../../widgets/focus/locked_focus_row.dart';
import '../../../widgets/kids/kids_pieces.dart';
import '../../../widgets/live_tv/recorded_by.dart';
import '../../../widgets/logo_view.dart';
import '../../../widgets/offline_aware_image.dart';
import '../../../widgets/scroll_edge_arrows.dart';
import '../item_detail_screen.dart';
import '../minimalist/widgets/minimalist_episodes_section.dart'
    show minimalistEpisodeImageUrl;

/// A show or movie page in Kids Mode, made for a child who can't read yet. A
/// show gets one big button for the episode up next, Surprise me and Favorite
/// beside it, and every episode as a big numbered picture that plays as soon
/// as it's picked. A movie gets the big button and Favorite, then the child's
/// other movies to hop to.
///
/// Sized from a 1280 by 720 layout scaled to fit, so a TV shows all of it
/// without scrolling.
class KidsDetailContent extends StatefulWidget {
  final ItemDetailViewModel viewModel;
  final UserPreferences prefs;
  final String? selectedMediaSourceId;
  final ValueChanged<String?> onSelectedMediaSourceChanged;
  final FocusNode initialFocusNode;
  final bool autoPlay;

  const KidsDetailContent({
    super.key,
    required this.viewModel,
    required this.prefs,
    this.selectedMediaSourceId,
    required this.onSelectedMediaSourceChanged,
    required this.initialFocusNode,
    this.autoPlay = false,
  });

  @override
  State<KidsDetailContent> createState() => _KidsDetailContentState();
}

class _KidsDetailContentState extends State<KidsDetailContent> {
  // The usual button row, kept off screen. Playing goes through it, so it
  // starts the same way its Play and Shuffle buttons do.
  final _actions = GlobalKey<DetailActionButtonsState>();
  final _rail = GlobalKey<LockedFocusRowState<AggregatedItem>>();
  final _railScroll = ScrollController();
  final _surpriseNode = FocusNode(debugLabel: 'kids-surprise');
  final _loveNode = FocusNode(debugLabel: 'kids-love');
  final _seasonNodes = <int, FocusNode>{};
  int? _season;
  String? _upNextShown;
  bool _railFocused = false;

  ItemDetailViewModel get _vm => widget.viewModel;
  bool get _isMovie => _vm.item?.type == 'Movie';
  late final Future<List<AggregatedItem>> _movies = loadKidsMovies(
    GetIt.instance<MediaServerClient>(),
    kidsPickedIds(widget.prefs.get(UserPreferences.kidsModeMovieIds)),
  );

  @override
  void dispose() {
    _railScroll.dispose();
    _surpriseNode.dispose();
    _loveNode.dispose();
    for (final node in _seasonNodes.values) {
      node.dispose();
    }
    super.dispose();
  }

  FocusNode _seasonNode(int season) => _seasonNodes.putIfAbsent(
    season,
    () => FocusNode(debugLabel: 'kids-season-$season'),
  );

  String _hubKey(int? season) => 'kids-episodes-${_vm.item?.id}-$season';

  List<AggregatedItem> _episodesOf(List<AggregatedItem> all, int? season) =>
      season == null
      ? all
      : all.where((e) => e.parentIndexNumber == season).toList();

  /// The episode Keep watching plays: the server's next up, or with nothing
  /// part way through, the first one not watched yet, else the very first.
  AggregatedItem? _upNext(List<AggregatedItem> all) {
    final next = _vm.nextUp;
    if (next != null) return next;
    final regular = all.where((e) => (e.parentIndexNumber ?? 0) > 0);
    return regular.where((e) => !e.isPlayed).firstOrNull ?? regular.firstOrNull;
  }

  /// Opens the row on the episode up next, in its own season, and again each
  /// time that moves on, unless the child is in the row right then.
  void _followUpNext(List<AggregatedItem> all, AggregatedItem? upNext) {
    if (upNext == null || upNext.id == _upNextShown) return;
    final season = upNext.parentIndexNumber;
    final at = _episodesOf(all, season).indexWhere((e) => e.id == upNext.id);
    if (at < 0) return;
    _upNextShown = upNext.id;
    if (_railFocused) return;
    _season = season;
    HubFocusMemory.set(_hubKey(season), at);
    _showRail();
  }

  /// Puts the row on its remembered episode and brings the season's pill
  /// into view, once both are laid out.
  void _showRail() => WidgetsBinding.instance.addPostFrameCallback((_) {
    if (!mounted) return;
    _rail.currentState?.showFromMemory();
    final pill = _seasonNodes[_season]?.context;
    if (pill != null && pill.mounted) {
      unawaited(
        Scrollable.ensureVisible(
          pill,
          alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
        ),
      );
    }
  });

  void _pickSeason(int season) {
    if (season == _season) return;
    setState(() => _season = season);
    _showRail();
  }

  void _keepWatching() {
    final item = _vm.item;
    if (item == null) return;
    final ws = watchStateOf(item);
    unawaited(
      _actions.currentState?.playItem(
        context,
        item,
        resume: _isMovie
            ? hasResumePosition(item)
            : ws.hasProgress || ws.isFullyWatched,
      ),
    );
  }

  void _playEpisode(AggregatedItem episode) => unawaited(
    _actions.currentState?.playItem(
      context,
      episode,
      resume: hasResumePosition(episode),
    ),
  );

  void _surprise() {
    final series = _vm.item;
    if (series != null) _actions.currentState?.shuffleItem(context, series);
  }

  @override
  Widget build(BuildContext context) {
    final item = _vm.item;
    if (item == null) return const SizedBox.shrink();
    final movie = _isMovie;
    // Only asks once. A failed load asks again on the next rebuild.
    if (!movie && !_vm.seriesEpisodesLoaded) {
      unawaited(_vm.loadAllSeriesEpisodes());
    }

    final l10n = AppLocalizations.of(context);
    final all = movie
        ? <AggregatedItem>[]
        : ([..._vm.seriesEpisodes]..sort(ItemDetailViewModel.compareEpisodes));
    final upNext = movie ? null : _upNext(all);
    _followUpNext(all, upNext);
    final seasons =
        all.map((e) => e.parentIndexNumber).whereType<int>().toSet().toList()
          ..sort();
    final season = seasons.contains(_season)
        ? _season
        : seasons.where((n) => n > 0).firstOrNull ?? seasons.firstOrNull;
    final episodes = _episodesOf(all, season);
    final pills = seasons.length > 1;
    Color colorOf(int? n) =>
        KidsColors.rings[n == null
            ? 0
            : math.max(0, seasons.indexOf(n)) % KidsColors.rings.length];

    void toEpisodes() => pills && season != null
        ? _seasonNode(season).requestFocus()
        : _rail.currentState?.requestFocusFromMemory();

    final room = kidsNavRoom(context, widget.prefs);
    final bottom = bottomContentInset(context);

    return ColoredBox(
      color: KidsColors.background,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child: SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final w = constraints.maxWidth - room.left;
                  final h = constraints.maxHeight;
                  final wide = w > h;
                  final k = math.max(
                    0.45,
                    wide
                        ? math.min(w / 1280, (h - room.top - bottom) / 688)
                        : w / 720,
                  );
                  final side = wide
                      ? math.max(56 * k, (w - 1168 * k) / 2)
                      : 24 * k;
                  final fresh = movie
                      ? !hasResumePosition(item)
                      : watchStateOf(item).isFullyUnwatched;
                  final label = fresh
                      ? l10n.play
                      : l10n.shufflePickKeepWatching;
                  final loved = item.isFavorite;

                  final keep = _keepWatchingTile(
                    item,
                    upNext,
                    colorOf(upNext?.parentIndexNumber),
                    label,
                    k,
                    wide ? toEpisodes : null,
                  );
                  final surprise = movie
                      ? null
                      : _bigButton(
                          node: _surpriseNode,
                          onSelect: _surprise,
                          onDown: wide ? null : toEpisodes,
                          color: KidsColors.pink,
                          fg: KidsColors.onAccent,
                          iconBg: KidsColors.background,
                          icon: Symbols.featured_seasonal_and_gifts_rounded,
                          iconColor: KidsColors.text,
                          label: l10n.shufflePickSurprise,
                          k: k,
                        );
                  final love = Semantics(
                    toggled: loved,
                    child: _bigButton(
                      node: _loveNode,
                      onSelect: () => unawaited(_vm.toggleFavorite()),
                      onDown: toEpisodes,
                      color: KidsColors.panel,
                      fg: KidsColors.text,
                      iconBg: KidsColors.key,
                      icon: loved
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      iconColor: loved ? KidsColors.pink : KidsColors.text,
                      label: l10n.favorite,
                      k: k,
                    ),
                  );

                  return SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(
                      room.left + side,
                      room.top,
                      side,
                      32 * k + bottom,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _header(item, k, wide, l10n),
                        SizedBox(height: 24 * k),
                        if (wide)
                          SizedBox(
                            height: 250 * k,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              spacing: 24 * k,
                              children: [
                                Expanded(flex: 820, child: keep),
                                Expanded(
                                  flex: 324,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    spacing: 24 * k,
                                    children: [
                                      if (surprise != null)
                                        Expanded(child: surprise),
                                      Expanded(child: love),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          )
                        else ...[
                          SizedBox(height: 250 * k, child: keep),
                          SizedBox(height: 16 * k),
                          SizedBox(
                            height: 104 * k,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              spacing: 16 * k,
                              children: [
                                if (surprise != null) Expanded(child: surprise),
                                Expanded(child: love),
                              ],
                            ),
                          ),
                        ],
                        SizedBox(height: 24 * k),
                        if (movie) _movieRail(item, k, l10n),
                        if (pills) ...[
                          _seasonPills(seasons, season, colorOf, k, l10n),
                          SizedBox(height: 12 * k),
                        ],
                        if (!movie)
                          SizedBox(
                            height: 190 * k,
                            child: episodes.isEmpty
                                ? null
                                : _episodeRail(
                                    episodes,
                                    season,
                                    colorOf(season),
                                    pills,
                                    k,
                                    l10n,
                                  ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
          Offstage(
            child: ExcludeFocus(
              child: DetailActionButtons(
                key: _actions,
                viewModel: _vm,
                itemId: item.id,
                selectedMediaSourceId: widget.selectedMediaSourceId,
                onSelectedMediaSourceChanged:
                    widget.onSelectedMediaSourceChanged,
                autoPlay: widget.autoPlay,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Home and My Shows or My Movies as big pills, so the way back is always
  /// on screen, then the logo.
  Widget _header(
    AggregatedItem item,
    double k,
    bool wide,
    AppLocalizations l10n,
  ) {
    final movie = _isMovie;
    final home = KidsPill(
      k: k,
      label: l10n.home,
      onSelect: () => context.go(Destinations.home),
      onDown: widget.initialFocusNode.requestFocus,
      leading: Icon(
        Icons.chevron_left_rounded,
        size: 36 * k,
        color: KidsColors.text,
      ),
    );
    final mine = KidsPill(
      k: k,
      label: movie ? l10n.kidsMoviesTitle : l10n.kidsShowsTitle,
      onSelect: () =>
          context.go(movie ? Destinations.kidsMovies : Destinations.kidsShows),
      onDown: widget.initialFocusNode.requestFocus,
      leading: _pickedFaces(item, k),
    );
    final tag = item.logoImageTag;
    final mark = tag == null
        ? Text(
            item.name,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: kidsBold(34 * k, KidsColors.text),
          )
        : LogoView(
            imageUrl: _vm.imageApi.getLogoImageUrl(
              item.id,
              maxWidth: 700,
              tag: tag,
            ),
            maxHeight: (wide ? 64 : 90) * k,
            maxWidth: 420 * k,
          );
    if (!wide) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 16 * k,
        children: [
          Row(spacing: 16 * k, children: [home, mine]),
          mark,
        ],
      );
    }
    return SizedBox(
      height: 80 * k,
      child: Row(
        spacing: 20 * k,
        children: [
          home,
          mine,
          Expanded(
            child: Align(alignment: Alignment.centerLeft, child: mark),
          ),
        ],
      ),
    );
  }

  /// The first three shows or movies a grown-up picked, overlapping, or this
  /// one alone when nobody picked any.
  Widget _pickedFaces(AggregatedItem item, double k) {
    final picked = kidsPickedIds(
      widget.prefs.get(
        _isMovie
            ? UserPreferences.kidsModeMovieIds
            : UserPreferences.kidsModeShowIds,
      ),
    ).take(3).toList();
    final ids = picked.isEmpty ? [item.id] : picked;
    final size = 44 * k;
    final step = 30 * k;
    return SizedBox(
      width: size + step * (ids.length - 1),
      height: size,
      child: Stack(
        children: [
          for (final (i, id) in ids.indexed)
            Positioned(
              left: step * i,
              child: kidsRoundPicture(
                _vm.imageApi.getPrimaryImageUrl(
                  id,
                  maxHeight: 96,
                  tag: id == item.id ? item.primaryImageTag : null,
                ),
                size,
                KidsColors.rings[i],
                3 * k,
              ),
            ),
        ],
      ),
    );
  }

  Widget _keepWatchingTile(
    AggregatedItem item,
    AggregatedItem? upNext,
    Color ring,
    String label,
    double k,
    VoidCallback? onDown,
  ) {
    final number = upNext?.indexNumber;
    final progress = _isMovie ? item : upNext;
    final backdrops = item.backdropImageTags;
    final still = upNext != null
        ? minimalistEpisodeImageUrl(
            upNext,
            _vm,
            prefs: widget.prefs,
            cardWidth: 444 * k,
            devicePixelRatio: MediaQuery.devicePixelRatioOf(context),
          )
        : backdrops.isEmpty
        ? null
        : _vm.imageApi.getBackdropImageUrl(
            item.id,
            maxWidth: 960,
            tag: backdrops.first,
          );
    return FocusableWrapper(
      focusNode: widget.initialFocusNode,
      onSelect: _keepWatching,
      onNavigateRight: onDown == null
          ? null
          : (_isMovie ? _loveNode : _surpriseNode).requestFocus,
      onNavigateDown: onDown,
      borderRadius: 36 * k,
      disableScale: true,
      focusColor: Colors.white,
      autoScroll: true,
      semanticLabel: label,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(36 * k),
        child: ColoredBox(
          color: KidsColors.play,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: 376,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 32 * k,
                    vertical: 20 * k,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 18 * k,
                    children: [
                      kidsCircle(
                        112 * k,
                        KidsColors.accent,
                        Icon(
                          Icons.play_arrow_rounded,
                          size: 68 * k,
                          color: KidsColors.onAccent,
                        ),
                      ),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          label,
                          style: kidsBold(38 * k, KidsColors.text),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 444,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (still != null)
                      OfflineAwareImage(imageUrl: still, fit: BoxFit.cover),
                    if (number != null)
                      Positioned(
                        left: 18 * k,
                        top: 18 * k,
                        child: _numberBadge(number, 76 * k, ring, 40 * k, k),
                      ),
                    if (progress != null && hasResumePosition(progress))
                      Positioned(
                        left: 18 * k,
                        right: 18 * k,
                        bottom: 18 * k,
                        child: kidsProgressBar(progress, 18 * k),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bigButton({
    required FocusNode node,
    required VoidCallback onSelect,
    required VoidCallback? onDown,
    required Color color,
    required Color fg,
    required Color iconBg,
    required IconData icon,
    required Color iconColor,
    required String label,
    required double k,
  }) {
    return FocusableWrapper(
      focusNode: node,
      onSelect: onSelect,
      onNavigateDown: onDown,
      borderRadius: 28 * k,
      disableScale: true,
      focusColor: Colors.white,
      autoScroll: true,
      semanticLabel: label,
      child: Container(
        padding: EdgeInsets.only(left: 22 * k, right: 24 * k),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(28 * k),
        ),
        child: Row(
          spacing: 16 * k,
          children: [
            kidsCircle(
              64 * k,
              iconBg,
              Icon(icon, size: 36 * k, color: iconColor),
            ),
            Expanded(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Text(label, style: kidsBold(28 * k, fg)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Each season as a round picture and a big digit in its own color, which
  /// its episodes wear too.
  Widget _seasonPills(
    List<int> seasons,
    int? selected,
    Color Function(int?) colorOf,
    double k,
    AppLocalizations l10n,
  ) {
    final series = _vm.item!;
    final rightmost = Directionality.of(context) == TextDirection.rtl
        ? seasons.first
        : seasons.last;
    Widget pill(int n) {
      final on = n == selected;
      final color = colorOf(n);
      final fg = on ? KidsColors.onAccent : KidsColors.text;
      final art = _vm.seasons
          .where((s) => s.indexNumber == n && s.primaryImageTag != null)
          .firstOrNull;
      return Semantics(
        selected: on,
        child: FocusableWrapper(
          focusNode: _seasonNode(n),
          onSelect: () => _pickSeason(n),
          onNavigateDown: () => _rail.currentState?.requestFocusFromMemory(),
          // The rightmost pill keeps Right, or it would hop up to Favorite.
          onNavigateRight: n == rightmost ? () {} : null,
          borderRadius: 36 * k,
          disableScale: true,
          focusColor: Colors.white,
          autoScroll: true,
          semanticLabel: n == 0 ? l10n.specials : l10n.seasonNumber(n),
          child: Container(
            padding: EdgeInsets.only(left: 8 * k, right: 30 * k),
            decoration: BoxDecoration(
              color: on ? color : KidsColors.panel,
              borderRadius: BorderRadius.circular(36 * k),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 14 * k,
              children: [
                kidsRoundPicture(
                  _vm.imageApi.getPrimaryImageUrl(
                    art?.id ?? series.id,
                    maxHeight: 128,
                    tag: art?.primaryImageTag ?? series.primaryImageTag,
                  ),
                  56 * k,
                  on ? KidsColors.background : color,
                  3 * k,
                ),
                if (n == 0)
                  Icon(Icons.star_rounded, size: 40 * k, color: fg)
                else
                  Text('$n', style: kidsBold(38 * k, fg)),
              ],
            ),
          ),
        ),
      );
    }

    // A plain row rather than a lazy list, so the picked season's pill is
    // always built and can be scrolled to.
    return SizedBox(
      height: 72 * k,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        child: Row(
          spacing: 16 * k,
          children: [for (final n in seasons) pill(n)],
        ),
      ),
    );
  }

  /// The child's other movies as round faces under My Movies. Picking one
  /// opens its page.
  Widget _movieRail(AggregatedItem movie, double k, AppLocalizations l10n) {
    void open(AggregatedItem other) =>
        context.push(Destinations.item(other.id, serverId: other.serverId));
    return FutureBuilder<List<AggregatedItem>>(
      future: _movies,
      builder: (context, snapshot) {
        final others = [
          for (final other in snapshot.data ?? const <AggregatedItem>[])
            if (other.id != movie.id) other,
        ];
        if (others.isEmpty) return const SizedBox.shrink();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12 * k,
          children: [
            Text(
              l10n.kidsMoviesTitle,
              style: kidsBold(28 * k, KidsColors.text),
            ),
            SizedBox(
              height: 190 * k,
              child: ScrollEdgeArrows(
                controller: _railScroll,
                child: LockedFocusRow<AggregatedItem>(
                  key: _rail,
                  items: others,
                  itemKey: (other, _) => other.id,
                  hubKey: 'kids-movies-${movie.id}',
                  itemExtent: 160 * k,
                  itemSpacing: 20 * k,
                  height: 190 * k,
                  padding: EdgeInsets.symmetric(vertical: 10 * k),
                  controller: _railScroll,
                  clipBehavior: Clip.none,
                  onTap: (_, other) => open(other),
                  // Down stays put for the same reason as the episode row.
                  onVerticalNavigation: (isUp) {
                    if (isUp) widget.initialFocusNode.requestFocus();
                    return true;
                  },
                  itemBuilder: (context, other, i, focused) => Semantics(
                    button: true,
                    label: other.name,
                    child: GestureDetector(
                      onTap: () => open(other),
                      child: SizedBox(
                        width: 160 * k,
                        child: Column(
                          spacing: 8 * k,
                          children: [
                            AnimatedScale(
                              scale: focused ? 1.1 : 1,
                              duration: const Duration(milliseconds: 150),
                              child: kidsFacePicture(
                                other,
                                _vm.imageApi,
                                128 * k,
                                focused
                                    ? Colors.white
                                    : KidsColors.rings[i %
                                          KidsColors.rings.length],
                                (focused ? 7 : 5) * k,
                                Icons.movie_rounded,
                              ),
                            ),
                            Text(
                              other.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: kidsBold(19 * k, KidsColors.text),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _episodeRail(
    List<AggregatedItem> episodes,
    int? season,
    Color ring,
    bool pills,
    double k,
    AppLocalizations l10n,
  ) {
    final dpr = MediaQuery.devicePixelRatioOf(context);
    return ScrollEdgeArrows(
      controller: _railScroll,
      child: LockedFocusRow<AggregatedItem>(
        key: _rail,
        items: episodes,
        itemKey: (episode, _) => episode.id,
        hubKey: _hubKey(season),
        itemExtent: 238 * k,
        itemSpacing: 20 * k,
        height: 190 * k,
        padding: EdgeInsets.symmetric(vertical: 10 * k),
        controller: _railScroll,
        clipBehavior: Clip.none,
        onFocusChange: (has) => _railFocused = has,
        onTap: (_, episode) => _playEpisode(episode),
        onVerticalNavigation: (isUp) {
          // Nothing sits below the rail. Passing Down on would let the
          // default traversal replay its history and jump back up the page.
          if (!isUp) return true;
          (pills && season != null
                  ? _seasonNode(season)
                  : widget.initialFocusNode)
              .requestFocus();
          return true;
        },
        itemBuilder: (context, episode, _, focused) {
          final n = episode.indexNumber;
          return Semantics(
            button: true,
            label: n == null ? episode.name : l10n.episodeNumber(n),
            child: GestureDetector(
              onTap: () => _playEpisode(episode),
              child: AnimatedScale(
                scale: focused ? 1.06 : 1,
                duration: const Duration(milliseconds: 150),
                child: Container(
                  width: 238 * k,
                  decoration: BoxDecoration(
                    color: KidsColors.panel,
                    borderRadius: BorderRadius.circular(26 * k),
                    border: Border.all(
                      color: focused ? Colors.white : ring,
                      width: (focused ? 7 : 5) * k,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20 * k),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        if (minimalistEpisodeImageUrl(
                              episode,
                              _vm,
                              prefs: widget.prefs,
                              cardWidth: 238 * k,
                              devicePixelRatio: dpr,
                            )
                            case final url?)
                          OfflineAwareImage(imageUrl: url, fit: BoxFit.cover),
                        if (n != null)
                          Positioned(
                            left: 10 * k,
                            top: 10 * k,
                            child: _numberBadge(n, 68 * k, ring, 36 * k, k),
                          ),
                        if (episode.isPlayed)
                          Positioned(
                            right: 10 * k,
                            top: 10 * k,
                            child: kidsCircle(
                              44 * k,
                              KidsColors.accent,
                              Icon(
                                Icons.check_rounded,
                                size: 30 * k,
                                color: KidsColors.onAccent,
                              ),
                            ),
                          ),
                        if (hasResumePosition(episode))
                          Positioned(
                            left: 12 * k,
                            right: 12 * k,
                            bottom: 12 * k,
                            child: kidsProgressBar(episode, 14 * k),
                          ),
                        Positioned(
                          right: 10 * k,
                          bottom: (hasResumePosition(episode) ? 32 : 10) * k,
                          child: RecordedByBadge(
                            item: episode,
                            cardWidth: 238 * k,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

Widget _numberBadge(
  int number,
  double size,
  Color ring,
  double fontSize,
  double k,
) => Container(
  width: size,
  height: size,
  alignment: Alignment.center,
  decoration: BoxDecoration(
    color: KidsColors.background,
    shape: BoxShape.circle,
    border: Border.all(color: ring, width: 4 * k),
  ),
  child: FittedBox(
    fit: BoxFit.scaleDown,
    child: Text('$number', style: kidsBold(fontSize, KidsColors.text)),
  ),
);
