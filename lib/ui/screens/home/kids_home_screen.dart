import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:server_core/server_core.dart';

import '../../../auth/repositories/user_repository.dart';
import '../../../data/models/aggregated_item.dart';
import '../../../data/models/home_row.dart';
import '../../../data/services/row_data_source.dart';
import '../../../data/utils/kids_shows.dart';
import '../../../l10n/app_localizations.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/app_exit.dart';
import '../../../util/item_watch_state.dart';
import '../../../util/platform_detection.dart';
import '../../navigation/app_router.dart';
import '../../navigation/destinations.dart';
import '../../navigation/route_lifecycle_observer.dart';
import '../../widgets/bottom_nav/bottom_navbar.dart';
import '../../widgets/exit_confirmation_dialog.dart';
import '../../widgets/focus/focusable_wrapper.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../../widgets/kids/kids_pieces.dart';
import '../../widgets/logo_view.dart';
import '../../widgets/navigation_layout.dart';
import '../../widgets/offline_aware_image.dart';

typedef _KidsHome = ({
  AggregatedItem? keep,
  List<AggregatedItem> fresh,
  List<AggregatedItem> shows,
  bool games,
});

/// Home in Kids Mode: a hello, big buttons for My Shows, My Movies and My
/// Games, one big card that picks up where the child left off, the newest
/// movies, and their most watched shows as round faces.
///
/// Sized from a 1280 by 720 layout scaled to fit, so a TV shows all of it
/// without scrolling. A phone held upright stacks it.
class KidsHomeScreen extends StatefulWidget {
  const KidsHomeScreen({super.key});

  @override
  State<KidsHomeScreen> createState() => _KidsHomeScreenState();
}

class _KidsHomeScreenState extends State<KidsHomeScreen> with RouteAware {
  static const _posterCount = 2;
  static const _faceCount = 6;

  final _client = GetIt.instance<MediaServerClient>();
  final _prefs = GetIt.instance<UserPreferences>();
  final _showsPill = FocusNode(debugLabel: 'kids-home-shows');
  final _card = FocusNode(debugLabel: 'kids-home-keep-watching');
  final _posters = List.generate(
    _posterCount,
    (i) => FocusNode(debugLabel: 'kids-home-new-$i'),
  );
  final _faces = List.generate(
    _faceCount,
    (i) => FocusNode(debugLabel: 'kids-home-face-$i'),
  );
  _KidsHome? _data;
  ModalRoute<dynamic>? _route;
  VoidCallback? _previousFocusContent;

  @override
  void initState() {
    super.initState();
    _previousFocusContent =
        NavigationLayout.focusContentFromNavbarNotifier.value;
    NavigationLayout.focusContentFromNavbarNotifier.value = _focusContent;
    unawaited(_load());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route != null && route != _route) {
      if (_route != null) routeLifecycleObserver.unsubscribe(this);
      _route = route;
      routeLifecycleObserver.subscribe(this, route);
    }
  }

  @override
  void dispose() {
    routeLifecycleObserver.unsubscribe(this);
    if (identical(
      NavigationLayout.focusContentFromNavbarNotifier.value,
      _focusContent,
    )) {
      NavigationLayout.focusContentFromNavbarNotifier.value =
          _previousFocusContent;
    }
    _showsPill.dispose();
    _card.dispose();
    for (final node in [..._posters, ..._faces]) {
      node.dispose();
    }
    super.dispose();
  }

  /// Back from the player or a page, so Keep watching moves on. The rest only
  /// changes with the library, and ranking every show again is slow.
  @override
  void didPopNext() {
    NavigationLayout.focusContentFromNavbarNotifier.value = _focusContent;
    unawaited(_reloadKeepWatching());
  }

  Future<AggregatedItem?> _keepWatching() async {
    final rows = GetIt.instance<RowDataSource>();
    final serverId = _client.baseUrl;
    Future<List<AggregatedItem>> items(Future<HomeRow> Function() load) =>
        load().then((row) => row.items, onError: (_) => <AggregatedItem>[]);
    final resume = items(() => rows.loadResume(serverId));
    final nextUp = items(() => rows.loadNextUp(serverId));
    return kidsKeepWatching(await resume, await nextUp);
  }

  Future<void> _load() async {
    Future<List<AggregatedItem>> orNone(Future<List<AggregatedItem>> f) =>
        f.catchError((Object _) => <AggregatedItem>[]);

    final keep = _keepWatching();
    final fresh = orNone(
      loadKidsNewMovies(
        _client,
        kidsPickedIds(_prefs.get(UserPreferences.kidsModeMovieIds)),
        count: _posterCount,
      ),
    );
    final shows = orNone(
      loadKidsShows(
        _client,
        kidsPickedIds(_prefs.get(UserPreferences.kidsModeShowIds)),
      ),
    );
    final games = (_client.gamesApi?.getLibraries() ?? Future.value(const []))
        .then((libraries) => libraries.isNotEmpty, onError: (_) => false);

    final data = (
      keep: await keep,
      fresh: await fresh,
      shows: (await shows).take(_faceCount).toList(),
      games: await games,
    );
    if (mounted) setState(() => _data = data);
  }

  Future<void> _reloadKeepWatching() async {
    final keep = await _keepWatching();
    final data = _data;
    if (!mounted || data == null) return;
    setState(
      () => _data = (
        keep: keep,
        fresh: data.fresh,
        shows: data.shows,
        games: data.games,
      ),
    );
  }

  /// The first thing under the header, where Down from the header and the
  /// toolbar lands.
  FocusNode? get _firstContent {
    final data = _data;
    if (data == null) return null;
    if (data.keep != null) return _card;
    if (data.fresh.isNotEmpty) return _posters.first;
    if (data.shows.isNotEmpty) return _faces.first;
    return null;
  }

  void _focusContent() => (_firstContent ?? _showsPill).requestFocus();

  void _focusBelowHeader() => _firstContent?.requestFocus();

  Future<void> _confirmExit() async {
    if (!_prefs.shouldConfirmExit) {
      await AppExit.closeApp();
      return;
    }
    if (!mounted) return;
    final navContext = appRouter.routerDelegate.navigatorKey.currentContext;
    await showExitConfirmationDialog(navContext ?? context);
  }

  @override
  Widget build(BuildContext context) {
    final data = _data;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) unawaited(_confirmExit());
      },
      child: Scaffold(
        backgroundColor: KidsColors.background,
        body: NavigationLayout(
          activeRoute: Destinations.home,
          child: data == null
              ? const Center(child: CircularProgressIndicator())
              : _withInitialFocus(
                  SafeArea(
                    child: LayoutBuilder(
                      builder: (context, constraints) =>
                          _board(context, data, constraints),
                    ),
                  ),
                ),
        ),
      ),
    );
  }

  // A phone has no remote, and a ring on the card there would look picked.
  Widget _withInitialFocus(Widget child) => PlatformDetection.useMobileUi
      ? child
      : RequestInitialFocus(
          targetNode: _firstContent ?? _showsPill,
          child: child,
        );

  Widget _board(
    BuildContext context,
    _KidsHome data,
    BoxConstraints constraints,
  ) {
    final l10n = AppLocalizations.of(context);
    final room = kidsNavRoom(context, _prefs);
    final bottom = bottomContentInset(context);
    final w = constraints.maxWidth - room.left;
    final h = constraints.maxHeight;
    final wide = w > h;
    final k = wide
        ? math.max(0.45, math.min(w / 1280, (h - room.top - bottom) / 600))
        : (w / 480).clamp(0.6, 1.3);
    final side = wide
        ? math.max(56 * k, (w - 1168 * k) / 2)
        : math.max(20 * k, (w - 440 * k) / 2);

    final keep = data.keep;
    final fresh = data.fresh;
    final shows = data.shows;
    final faceDown = shows.isEmpty ? null : _faces.first.requestFocus;

    final pills = [
      KidsPill(
        k: k,
        focusNode: _showsPill,
        label: l10n.kidsShowsTitle,
        leading: _pillIcon(Icons.tv_rounded, k),
        onSelect: () => context.push(Destinations.kidsShows),
        onDown: _focusBelowHeader,
      ),
      KidsPill(
        k: k,
        label: l10n.kidsMoviesTitle,
        leading: _pillIcon(Icons.movie_rounded, k),
        onSelect: () => context.push(Destinations.kidsMovies),
        onDown: _focusBelowHeader,
      ),
      if (data.games)
        KidsPill(
          k: k,
          label: l10n.kidsGamesTitle,
          leading: _pillIcon(Icons.sports_esports_rounded, k),
          onSelect: () => context.push(Destinations.kidsGames),
          onDown: _focusBelowHeader,
        ),
    ];

    final card = keep == null
        ? null
        : _keepWatchingCard(
            keep,
            k,
            l10n,
            onDown: wide
                ? faceDown
                : fresh.isNotEmpty
                ? _posters.first.requestFocus
                : faceDown,
          );
    final posters = [
      for (final (i, movie) in fresh.indexed)
        _poster(movie, _posters[i], k, l10n),
    ];

    final children = <Widget>[];
    if (wide) {
      children.add(
        SizedBox(
          height: 64 * k,
          child: Row(
            spacing: 24 * k,
            children: [
              Expanded(child: _greeting(k, l10n)),
              Row(spacing: 14 * k, children: pills),
            ],
          ),
        ),
      );
      if (card != null || posters.isNotEmpty) {
        children.addAll([
          SizedBox(height: 24 * k),
          SizedBox(
            height: 240 * k,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 24 * k,
              children: [
                if (card != null) Expanded(child: card),
                for (final poster in posters)
                  SizedBox(width: 180 * k, child: poster),
              ],
            ),
          ),
        ]);
      }
    } else {
      children.addAll([
        _greeting(k, l10n),
        SizedBox(height: 18 * k),
        Wrap(spacing: 12 * k, runSpacing: 12 * k, children: pills),
      ]);
      if (card != null) {
        children.addAll([
          SizedBox(height: 22 * k),
          SizedBox(height: 210 * k, child: card),
        ]);
      }
      if (posters.isNotEmpty) {
        children.addAll([
          SizedBox(height: 18 * k),
          Row(
            spacing: 18 * k,
            children: [
              for (var i = 0; i < _posterCount; i++)
                Expanded(
                  child: i < posters.length
                      ? AspectRatio(aspectRatio: 3 / 4, child: posters[i])
                      : const SizedBox.shrink(),
                ),
            ],
          ),
        ]);
      }
    }

    if (shows.isNotEmpty) {
      children.addAll([
        SizedBox(height: 24 * k),
        Text(l10n.kidsShowsTitle, style: kidsBold(28 * k, KidsColors.text)),
        SizedBox(height: 14 * k),
        _faceGrid(shows, wide ? _faceCount : 3, k),
      ]);
    }

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        room.left + side,
        room.top,
        side,
        32 * k + bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }

  /// "Hi, name!". The toolbar, sidebar or bottom bar already shows the
  /// profile's picture, so it isn't repeated here.
  Widget _greeting(double k, AppLocalizations l10n) {
    final name = GetIt.instance<UserRepository>().currentUser?.name ?? '';
    if (name.isEmpty) return const SizedBox.shrink();
    return Text(
      l10n.kidsHomeGreeting(name),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: kidsBold(36 * k, KidsColors.text),
    );
  }

  Widget _pillIcon(IconData icon, double k) => kidsCircle(
    44 * k,
    KidsColors.key,
    Icon(icon, size: 26 * k, color: KidsColors.text),
  );

  /// Picking it plays straight away, from where the child left off.
  Widget _keepWatchingCard(
    AggregatedItem item,
    double k,
    AppLocalizations l10n, {
    required VoidCallback? onDown,
  }) {
    final api = _client.imageApi;
    final episode = item.type == 'Episode';
    final logoId = episode ? item.parentLogoItemId ?? item.seriesId : item.id;
    final logoTag = episode ? item.seriesLogoImageTag : item.logoImageTag;
    final title = episode ? item.seriesName ?? item.name : item.name;
    final picture = _cardPicture(item);
    return FocusableWrapper(
      focusNode: _card,
      playItem: item,
      onSelect: () => context.push(
        Destinations.item(item.id, serverId: item.serverId, autoPlay: true),
      ),
      onNavigateUp: _showsPill.requestFocus,
      // Down is kept even with nothing below, or the default traversal could
      // replay its history and jump somewhere else.
      onNavigateDown: onDown ?? () {},
      borderRadius: 32 * k,
      disableScale: true,
      focusColor: Colors.white,
      autoScroll: true,
      semanticLabel: '${l10n.shufflePickKeepWatching}, $title',
      child: ClipRRect(
        borderRadius: BorderRadius.circular(32 * k),
        child: ColoredBox(
          color: KidsColors.play,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: 320,
                child: Padding(
                  padding: EdgeInsets.all(24 * k),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 12 * k,
                    children: [
                      Text(
                        l10n.shufflePickKeepWatching,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: kidsBold(18 * k, KidsColors.text),
                      ),
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        // The card's own label already has the title.
                        child: ExcludeSemantics(
                          child: LogoView(
                            imageUrl: logoId != null && logoTag != null
                                ? api.getLogoImageUrl(
                                    logoId,
                                    maxWidth: 500,
                                    tag: logoTag,
                                  )
                                : null,
                            maxHeight: 56 * k,
                            maxWidth: 264 * k,
                            title: Text(
                              title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: kidsBold(26 * k, KidsColors.text),
                            ),
                          ),
                        ),
                      ),
                      if (episode)
                        Text(
                          item.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: kidsBold(20 * k, KidsColors.text),
                        ),
                      if (hasResumePosition(item))
                        kidsProgressBar(item, 14 * k),
                    ],
                  ),
                ),
              ),
              Expanded(
                flex: 440,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (picture != null)
                      OfflineAwareImage(imageUrl: picture, fit: BoxFit.cover),
                    PositionedDirectional(
                      end: 20 * k,
                      bottom: 20 * k,
                      child: kidsCircle(
                        80 * k,
                        KidsColors.accent,
                        Icon(
                          Icons.play_arrow_rounded,
                          size: 52 * k,
                          color: KidsColors.onAccent,
                        ),
                      ),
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

  /// The episode's own picture, else a backdrop of it or its show, else its
  /// poster.
  String? _cardPicture(AggregatedItem item) {
    final api = _client.imageApi;
    final primary = item.primaryImageTag;
    if (item.type == 'Episode' && primary != null) {
      return api.getPrimaryImageUrl(item.id, maxWidth: 960, tag: primary);
    }
    final backdrops = item.backdropImageTags;
    if (backdrops.isNotEmpty) {
      return api.getBackdropImageUrl(
        item.id,
        maxWidth: 960,
        tag: backdrops.first,
      );
    }
    final parent = item.parentBackdropItemId;
    final parentBackdrops = item.parentBackdropImageTags;
    if (parent != null && parentBackdrops.isNotEmpty) {
      return api.getBackdropImageUrl(
        parent,
        maxWidth: 960,
        tag: parentBackdrops.first,
      );
    }
    return primary == null
        ? null
        : api.getPrimaryImageUrl(item.id, maxHeight: 540, tag: primary);
  }

  Widget _poster(
    AggregatedItem movie,
    FocusNode node,
    double k,
    AppLocalizations l10n,
  ) {
    final tag = movie.primaryImageTag;
    return FocusableWrapper(
      focusNode: node,
      playItem: movie,
      onSelect: () =>
          context.push(Destinations.item(movie.id, serverId: movie.serverId)),
      onNavigateUp: _showsPill.requestFocus,
      borderRadius: 28 * k,
      disableScale: true,
      focusColor: Colors.white,
      autoScroll: true,
      semanticLabel: '${l10n.mediaBarNewMovie}, ${movie.name}',
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28 * k),
        child: ColoredBox(
          color: KidsColors.panel,
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (tag != null)
                OfflineAwareImage(
                  imageUrl: _client.imageApi.getPrimaryImageUrl(
                    movie.id,
                    maxHeight: 480,
                    tag: tag,
                  ),
                  fit: BoxFit.cover,
                )
              else
                Icon(
                  Icons.movie_rounded,
                  size: 64 * k,
                  color: KidsColors.muted,
                ),
              PositionedDirectional(
                start: 14 * k,
                top: 14 * k,
                end: 14 * k,
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 12 * k,
                      vertical: 4 * k,
                    ),
                    decoration: BoxDecoration(
                      color: KidsColors.background,
                      borderRadius: BorderRadius.circular(99),
                    ),
                    child: Text(
                      l10n.mediaBarNewMovie,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: kidsBold(15 * k, KidsColors.text),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// The shows as round faces, [columns] to a row. Down on the last row and
  /// Right on the rightmost face stay put rather than wander off the page.
  Widget _faceGrid(List<AggregatedItem> shows, int columns, double k) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final lastRowStart = (shows.length - 1) ~/ columns * columns;
    Widget face(int i) => KidsFace(
      show: shows[i],
      imageApi: _client.imageApi,
      size: 104 * k,
      ring: KidsColors.rings[i % KidsColors.rings.length],
      placeholder: Icons.tv_rounded,
      focusNode: _faces[i],
      fontSize: 19 * k,
      onNavigateDown: i >= lastRowStart ? () {} : null,
      onNavigateRight: i == (rtl ? 0 : shows.length - 1) ? () {} : null,
    );
    return Column(
      spacing: 20 * k,
      children: [
        for (var row = 0; row < shows.length; row += columns)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 24 * k,
            children: [
              for (var i = row; i < row + columns; i++)
                Expanded(
                  child: i < shows.length ? face(i) : const SizedBox.shrink(),
                ),
            ],
          ),
      ],
    );
  }
}
