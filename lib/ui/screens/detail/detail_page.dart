import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/services/seerr/seerr_api_models.dart';
import '../../../data/viewmodels/item_detail_view_model.dart';
import '../../../l10n/app_localizations.dart';
import '../../../preference/detail_section_layout.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/seerr_preferences.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/original_title.dart';
import '../../../util/overview_text.dart';
import '../../../util/playback_time_label.dart';
import '../../../util/wheel_scroll_controller.dart';
import '../../widgets/focus/context_action.dart';
import '../../widgets/focus/context_menu_sheet.dart';
import '../../widgets/horizontal_scroll_section.dart';
import '../../widgets/logo_view.dart';
import '../../theme/cinema_typography.dart';
import '../../widgets/navigation_layout.dart';
import '../../widgets/seerr/seerr_image_urls.dart';
import '../../widgets/detail_reviews.dart';
import '../../widgets/focus/focusable_wrapper.dart';
import '../../widgets/seerr/seerr_collection_banner.dart';
import '../../widgets/seerr/seerr_facts.dart';
import '../../widgets/seerr/seerr_item_status.dart';
import '../../widgets/seerr/seerr_request_dialog.dart';
import '../../layout_tree/layout_scrim.dart';
import 'detail_backdrop.dart';
import 'detail_layout_metrics.dart';
import 'detail_logo.dart';
import 'item_detail_screen.dart';
import 'minimalist/widgets/minimalist_episodes_section.dart';
import 'stage/stage_track_chips.dart';

/// A collection's own titles split into its movies, shows and the rest, with
/// the ones the library lacks slotted in when Seerr may show them. Kids Mode
/// keeps to the library, since Seerr's titles have had no rating check.
/// Anything that isn't a collection has none.
List<(String, String, List<AggregatedItem>)> collectionGroups(
  ItemDetailViewModel vm,
  UserPreferences prefs,
  AppLocalizations l10n,
) {
  if (vm.item?.type != 'BoxSet') return const [];
  final showMissing =
      vm.showsMissingCollectionItems(prefs) &&
      !prefs.get(UserPreferences.kidsModeEnabled);
  final items = showMissing
      ? mergeMissingByReleaseOrder(vm.collectionItems, vm.missingCollectionItems)
      : vm.collectionItems;
  final movies = items.where((i) => i.type == 'Movie').toList();
  final series = items.where((i) => i.type == 'Series').toList();
  final other = items
      .where((i) => i.type != 'Movie' && i.type != 'Series')
      .toList();
  return [
    if (movies.isNotEmpty) ('movies', l10n.movies, movies),
    if (series.isNotEmpty) ('series', l10n.series, series),
    if (other.isNotEmpty) ('other', l10n.other, other),
  ];
}

/// What a collection's titles go by: its one kind when it holds only movies
/// or only shows, and Items otherwise.
String collectionLabel(
  List<(String, String, List<AggregatedItem>)> groups,
  AppLocalizations l10n,
) => switch (groups) {
  [('movies' || 'series', final title, _)] => title,
  _ => l10n.items,
};

/// One part of a detail page and the node D-pad focus enters it by, or none
/// when nothing in it takes focus.
class DetailPageSection {
  final FocusNode? node;
  final Widget child;

  const DetailPageSection({required this.node, required this.child});
}

/// The scrolling page, its button row and the rows of other titles that
/// Stage and Premiere share. Each one lays them out its own way and decides
/// where Up and Down go.
mixin DetailPage<T extends StatefulWidget> on State<T> {
  ItemDetailViewModel get pageViewModel;
  UserPreferences get pagePrefs;

  /// Hides the toolbar once the page scrolls past the top, so it never sits
  /// over the rows the viewer moved down to.
  ValueChanged<bool>? get pageNavbarToggle;

  /// Starts the title at a chapter. A page without it draws no chapters.
  ValueChanged<Duration>? get pagePlayFromChapter => null;

  void moveUp(FocusNode node);
  void moveDown(FocusNode node);

  /// A row's title as this page shows it.
  String sectionTitle(String title) => title;
  TextStyle? get sectionTitleStyle => null;

  final pageScroll = WheelScrollController();
  final _nodes = <String, FocusNode>{};
  bool _navbarShown = true;

  final actionsKey = GlobalKey<DetailActionButtonsState>();

  // Every button in the row sends Up here. Where it should go depends on
  // which button it came from, which the row doesn't say, so the page keeps
  // track of the last one focused.
  final actionsUpProxy = FocusNode(
    debugLabel: 'detail-actions-up',
    skipTraversal: true,
  );
  FocusNode? lastActionFocus;

  FocusNode pageNode(String id) =>
      _nodes.putIfAbsent(id, () => FocusNode(debugLabel: 'detail-$id'));

  // The card each row was last left from, by the row's entry node, so coming
  // back lands where the row is still scrolled to. A row scrolled far enough
  // no longer builds its first card.
  final _rowLeftFrom = <FocusNode, FocusNode>{};

  /// Where focus goes on entering the section that [node] stands for: the
  /// card its row was left from while that's still built, else [node].
  FocusNode entryFor(FocusNode node) {
    final card = _rowLeftFrom[node];
    if (card == null) return node;
    if (card.context?.mounted == true) return card;
    _rowLeftFrom.remove(node);
    return node;
  }

  /// Remembers the focused card, so coming back into [node]'s row lands on it.
  void rememberRowCard(FocusNode node) {
    final card = FocusManager.instance.primaryFocus;
    if (card != null) _rowLeftFrom[node] = card;
  }

  @override
  void initState() {
    super.initState();
    pageScroll.addListener(_onScroll);
    FocusManager.instance.addListener(_trackActionFocus);
  }

  @override
  void dispose() {
    FocusManager.instance.removeListener(_trackActionFocus);
    actionsUpProxy.dispose();
    pageScroll.dispose();
    for (final node in _nodes.values) {
      node.dispose();
    }
    super.dispose();
  }

  bool get navbarIsTop =>
      pagePrefs.get(UserPreferences.navbarPosition) == NavbarPosition.top;

  void _onScroll() {
    final shown = pageScroll.offset < 24;
    if (shown == _navbarShown) return;
    _navbarShown = shown;
    pageNavbarToggle?.call(shown);
  }

  void _trackActionFocus() {
    final node = FocusManager.instance.primaryFocus;
    if (node == null || node == actionsUpProxy || !_focusIsInActions()) return;
    lastActionFocus = node;
  }

  bool _focusIsInActions() {
    final context = FocusManager.instance.primaryFocus?.context;
    if (context == null) return false;
    var inside = false;
    context.visitAncestorElements((element) {
      inside = identical(element.widget.key, actionsKey);
      return !inside;
    });
    return inside;
  }

  void toNavbar() {
    final hidden = !_navbarShown;
    if (pageScroll.hasClients) pageScroll.jumpTo(0);
    _focusNavbar(hidden);
  }

  /// Hands focus to a side navbar without moving the page.
  void toSidebar() {
    final hidden = !_navbarShown;
    if (hidden) {
      _navbarShown = true;
      pageNavbarToggle?.call(true);
    }
    _focusNavbar(hidden);
  }

  // Hidden chrome can't take focus, so it waits for the frame that shows it.
  void _focusNavbar(bool hidden) {
    if (!hidden) return NavigationLayout.focusNavbarNotifier.value?.call();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => NavigationLayout.focusNavbarNotifier.value?.call(),
    );
  }

  /// The button in the nearest row below or above [from]. Going down it's the
  /// first one in that row, the way a row is read. Going up it's the one most
  /// nearly over [from].
  FocusNode? actionNeighbor(FocusNode from, {required bool down}) {
    final root = actionsKey.currentContext;
    if (root == null || from.context?.mounted != true) return null;
    final nodes = <FocusNode>{};
    void visit(Element element) {
      final widget = element.widget;
      if (widget is Focus) {
        final node = widget.focusNode;
        if (node != null &&
            node.canRequestFocus &&
            !node.skipTraversal &&
            node.context?.mounted == true) {
          nodes.add(node);
        }
      }
      element.visitChildren(visit);
    }

    (root as Element).visitChildren(visit);
    final origin = from.rect;
    final candidates = [
      for (final node in nodes)
        if (node != from &&
            (down
                ? node.rect.top >= origin.bottom - 1
                : node.rect.bottom <= origin.top + 1))
          node,
    ];
    if (candidates.isEmpty) return null;
    double gap(FocusNode n) =>
        down ? n.rect.top - origin.bottom : origin.top - n.rect.bottom;
    final nearest = candidates.map(gap).reduce(math.min);
    final row = candidates.where((n) => gap(n) - nearest < 4).toList();
    row.sort(
      (a, b) => down
          ? a.rect.left.compareTo(b.rect.left)
          : (a.rect.center.dx - origin.center.dx).abs().compareTo(
              (b.rect.center.dx - origin.center.dx).abs(),
            ),
    );
    return row.first;
  }

  /// The title's backdrop behind the whole page, darkened so the page reads
  /// over it, with [backdropUrl] standing in for it when set.
  Widget pageBackdrop(
    AggregatedItem item,
    ValueListenable<String?> backdropUrl, {
    required bool landscape,
    LayoutScrim scrim = LayoutScrim.flat,
    AlignmentGeometry? alignment,
  }) {
    final own = ownBackdropUrl(item);
    // The page sits on the picture rather than beside it, so the darkening
    // keeps a floor even with the slider at the bottom.
    final alpha = 0.55 + (detailBackdropAmount(pagePrefs) / 25.0) * 0.3;

    return RepaintBoundary(
      child: ValueListenableBuilder<String?>(
        valueListenable: backdropUrl,
        builder: (context, value, _) {
          final url = value ?? own;
          return Stack(
            fit: StackFit.expand,
            children: [
              ColoredBox(color: AppColorScheme.background),
              DetailBackdropImage(
                url: url,
                prefs: pagePrefs,
                alignment:
                    alignment?.resolve(Directionality.of(context)) ??
                    (landscape ? Alignment.center : Alignment.topCenter),
                blur: true,
              ),
              scrimLayer(scrim, AppColorScheme.scrim.withValues(alpha: alpha)),
            ],
          );
        },
      ),
    );
  }

  /// An episode's still is wide, so it keeps its own shape instead of being
  /// cropped into a poster.
  Widget posterFor(AggregatedItem item, double width, {Key? key}) {
    // With series thumbnails on, an episode keeps its still out of sight and
    // shows its show's poster, with the episode's own progress on it.
    final seriesId = item.seriesId;
    final seriesTag = item.seriesPrimaryImageTag;
    final spoilerFree =
        item.type == 'Episode' &&
        pagePrefs.effectiveDetailUseSeriesThumbnails &&
        seriesId != null &&
        seriesTag != null;
    final shown = spoilerFree
        ? AggregatedItem(
            id: seriesId,
            serverId: item.serverId,
            rawData: {
              'Type': 'Series',
              'ImageTags': {'Primary': seriesTag},
              'UserData': item.rawData['UserData'],
            },
          )
        : item;
    final wide =
        !spoilerFree && (item.type == 'Episode' || item.type == 'Video');
    return DetailPosterImage(
      key: key,
      item: shown,
      imageApi: pageViewModel.imageApi,
      size: Size(width, wide ? width * 9 / 16 : width * 1.5),
    );
  }

  /// The logo where the title would go, or the name when there's no logo. A
  /// season or an episode names its show above its own title.
  Widget brandingFor(
    AggregatedItem item, {
    required bool landscape,
    required DetailSectionVisibility sections,
  }) {
    final partOfShow = item.type == 'Episode' || item.type == 'Season';
    final logo = detailLogoRef(item, sections);
    final size = MediaQuery.sizeOf(context);
    final baseTitleStyle = TextStyle(
      color: AppColorScheme.onBackground,
      fontWeight: FontWeight.w700,
      fontSize: landscape ? 38 : 28,
      height: 1.1,
    );

    final showName = partOfShow ? (item.seriesName ?? item.name) : item.name;
    final titleStyle = ThemeRegistry.cinemaPresentation
        ? cinemaTitleStyle(baseTitleStyle,
            detailHeading(pagePrefs, item, title: showName))!
        : baseTitleStyle;
    final origSubtitle = detailOriginalTitleLine(
      pagePrefs,
      item,
      title: showName,
      hasLogo: logo != null,
    );
    // The logo's box is sized ahead of it, so the text under it stays put
    // when it loads.
    final logoHeight = landscape ? math.min(110.0, size.height * 0.16) : 90.0;
    final Widget mark = logo != null
        ? SizedBox(
            height: logoHeight,
            child: Align(
              alignment: Alignment.bottomLeft,
              child: LogoView(
                imageUrl: pageViewModel.imageApi.getLogoImageUrl(
                  logo.id,
                  maxWidth: 700,
                  tag: logo.tag,
                ),
                maxWidth: landscape ? 360 : 240,
                maxHeight: logoHeight,
              ),
            ),
          )
        : Text(
            detailHeading(pagePrefs, item, title: showName),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: titleStyle,
          );

    if (!partOfShow) {
      if (origSubtitle == null) return mark;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          mark,
          const SizedBox(height: 4),
          OriginalTitleSubtitle(
            text: origSubtitle,
            fontSize: landscape ? 16 : 14,
          ),
        ],
      );
    }

    final number = item.type == 'Episode' ? episodeNumber(item) : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        mark,
        const SizedBox(height: 8),
        Text(
          [?number, item.name].join(' · '),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: titleStyle.copyWith(
            fontSize: landscape ? 26 : 22,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  /// The audio, subtitle and version pickers. The button row holds their
  /// state, so they show up a frame after it does.
  DetailPageSection? tracksSection(
    AppLocalizations l10n, {
    VoidCallback? onLeftEdge,
    bool shareRow = false,
  }) {
    final choices = actionsKey.currentState?.trackChoices(l10n);
    if (choices == null && !pageViewModel.isSeerrOnly) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && actionsKey.currentState != null) setState(() {});
      });
    }
    if (choices == null || choices.isEmpty) return null;
    final node = pageNode('tracks');
    return DetailPageSection(
      node: node,
      child: StageTrackChips(
        choices: choices,
        firstFocusNode: node,
        onOpen: (kind) => actionsKey.currentState?.openTrackPicker(kind),
        onNavigateUp: () => moveUp(node),
        onNavigateDown: () => moveDown(node),
        onLeftEdge: onLeftEdge,
        shareRow: shareRow,
      ),
    );
  }

  /// The people and studios behind the title.
  DetailPageSection? factsSection(
    AggregatedItem item,
    DetailSectionVisibility sections, {
    bool weighByText = false,
    VoidCallback? onLeftEdge,
    VoidCallback? onRightEdge,
  }) {
    final vm = pageViewModel;
    final hasCrew =
        sections.shows(DetailSection.crew) &&
        (vm.directors.isNotEmpty || vm.writers.isNotEmpty);
    final hasStudios =
        sections.shows(DetailSection.studios) && item.studios.isNotEmpty;
    if (!hasCrew && !hasStudios) return null;
    final node = pageNode('facts');
    // Stand-ins the section hands back through onRequestFocus, since the
    // stops around it aren't settled until every section is built.
    final up = pageNode('facts-up');
    final down = pageNode('facts-down');
    return DetailPageSection(
      node: node,
      child: DetailMetadataSection(
        viewModel: vm,
        showCrew: hasCrew,
        showStudios: hasStudios,
        weighByText: weighByText,
        firstItemFocusNode: node,
        upTarget: up,
        downTarget: down,
        onLeftEdge: onLeftEdge,
        onRightEdge: onRightEdge,
        onRequestFocus: (target) {
          if (target == up) moveUp(node);
          if (target == down) moveDown(node);
          return KeyEventResult.handled;
        },
      ),
    );
  }

  /// Which way [target] runs out of the page: -1 above it, 1 below it, and
  /// 0 when it's wholly on screen, in which case scrolling to it would only
  /// fight whatever it scrolls itself.
  int offScreen(BuildContext target) {
    if (!pageScroll.hasClients) return 0;
    final page = pageScroll.position.context.storageContext.findRenderObject();
    final box = target.findRenderObject();
    if (page is! RenderBox || box is! RenderBox) return 0;
    if (!page.attached || !box.attached) return 0;
    // In the page's own units. The app draws at its own scale inside the
    // window, so screen positions don't compare with the page's height.
    final y = box.localToGlobal(Offset.zero, ancestor: page).dy;
    if (y < 0) return -1;
    if (y + box.size.height > page.size.height) return 1;
    return 0;
  }

  /// Brings the whole of a section into view, scrolling only as far as it
  /// takes, so the titles under a row aren't left below the screen.
  void reveal(BuildContext section) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !section.mounted) return;
      final side = offScreen(section);
      if (side == 0) return;
      Scrollable.ensureVisible(
        section,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        alignmentPolicy: side < 0
            ? ScrollPositionAlignmentPolicy.keepVisibleAtStart
            : ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
      );
    });
  }

  KeyEventResult Function(int index, KeyEvent event) rowKeys(
    FocusNode node,
    int length,
  ) => (index, event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    rememberRowCard(node);
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.arrowUp) {
      moveUp(node);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowDown) {
      moveDown(node);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowRight && index == length - 1) {
      return rowEndRight(node);
    }
    return KeyEventResult.ignored;
  };

  /// Right off the last card of the row [node] enters. It stays put unless
  /// the page has somewhere to send it.
  KeyEventResult rowEndRight(FocusNode node) => KeyEventResult.handled;

  /// The card width the season, similar, collection and Seerr rows share.
  double get posterCardWidth => detailIsCompact(context)
      ? 120.0
      : 150.0 * detailDesktopScale(prefs: pagePrefs);

  /// The title's own backdrop, its show's for a season or an episode, or the
  /// TMDB one for a title that's only in Seerr.
  String? ownBackdropUrl(AggregatedItem item) {
    final api = pageViewModel.imageApi;
    if (item.serverId != 'seerr' && item.backdropImageTags.isNotEmpty) {
      return api.getBackdropImageUrl(
        item.id,
        maxWidth: 1920,
        tag: item.backdropImageTags.first,
      );
    }
    final parentId = item.parentBackdropItemId;
    if (parentId != null && item.parentBackdropImageTags.isNotEmpty) {
      return api.getBackdropImageUrl(
        parentId,
        maxWidth: 1920,
        tag: item.parentBackdropImageTags.first,
      );
    }
    final path = item.rawData['BackdropPath'] as String?;
    return path == null || path.isEmpty ? null : '$seerrBackdropBase$path';
  }

  /// The overview to show, or null when there's none or the viewer hid it.
  String? overviewText(AggregatedItem item) =>
      detailOverview(item, pagePrefs, isSeerr: pageViewModel.isSeerrOnly);

  /// How far into the title the viewer is, and the line beside the bar: the
  /// time left, after the episode for a show. Null when there's nowhere to
  /// resume.
  ({double fraction, String label})? resumeLine(
    AggregatedItem item,
    AppLocalizations l10n,
  ) {
    final show = item.type == 'Series';
    final target = show ? pageViewModel.nextUp : item;
    final runtime = target?.runtime;
    final position = target?.playbackPosition;
    if (target == null ||
        target.isPlayed ||
        runtime == null ||
        position == null ||
        position <= Duration.zero ||
        position >= runtime) {
      return null;
    }
    return (
      fraction: position.inMilliseconds / runtime.inMilliseconds,
      label: [
        if (show) ?episodeNumber(target),
        l10n.timeRemaining(formatRuntimeShort(runtime - position)),
      ].join(' · '),
    );
  }

  String? episodeNumber(AggregatedItem item) =>
      item.seasonEpisodeLabel(AppLocalizations.of(context));

  /// The season tabs over the episode rail.
  Widget episodesRail(
    AggregatedItem item,
    FocusNode node, {
    required bool landscape,
    double? maxHeight,
    VoidCallback? onLeftEdge,
    VoidCallback? onRightEdge,
  }) => MinimalistEpisodesSection(
    key: ValueKey('detail-episodes-${item.id}'),
    viewModel: pageViewModel,
    prefs: pagePrefs,
    landscape: landscape,
    maxHeight: maxHeight,
    details: true,
    episodesFocusNode: node,
    onVerticalNavigation: (isUp) {
      isUp ? moveUp(node) : moveDown(node);
      return true;
    },
    onLeftEdge: onLeftEdge,
    onRightEdge: onRightEdge,
  );

  /// A show that's only in Seerr, its seasons as cards that each open the
  /// request dialog.
  Widget? seerrSeasonsRow(FocusNode node, AppLocalizations l10n) {
    final seerr = pageViewModel.seerr;
    final seasons = pageViewModel.seasons;
    if (seasons.isEmpty || seerr == null) return null;
    return HorizontalScrollSection(
      title: sectionTitle(l10n.seasons),
      titleStyle: sectionTitleStyle,
      contentSpacing: detailRowHeadingGap,
      builder: (context, controller) => DetailSeasonsRow(
        seasons: seasons,
        imageApi: pageViewModel.imageApi,
        prefs: pagePrefs,
        scrollController: controller,
        firstItemFocusNode: node,
        seerrSeasonStatus: seerrItemSeasonStatus(pageViewModel),
        onSeasonTap: (number) =>
            showSeerrSeasonRequestDialog(context, seerr, number),
        onItemKeyEvent: rowKeys(node, seasons.length),
      ),
    );
  }

  DetailPageSection? castSection(
    AggregatedItem item,
    DetailSectionVisibility sections,
    AppLocalizations l10n,
  ) {
    final people = pageViewModel.actors;
    if (!sections.shows(DetailSection.cast) || people.isEmpty) return null;
    final node = pageNode('cast');
    return DetailPageSection(
      node: node,
      child: HorizontalScrollSection(
        title: sectionTitle(l10n.detailSectionCast),
        titleStyle: sectionTitleStyle,
        contentSpacing: detailRowHeadingGap,
        builder: (context, controller) => DetailCastRow(
          people: people,
          imageApi: pageViewModel.imageApi,
          serverId: item.serverId,
          scrollController: controller,
          firstItemFocusNode: node,
          onItemKeyEvent: rowKeys(node, people.length),
        ),
      ),
    );
  }

  /// The card menu, plus the entry that pulls a title out of this collection.
  void _showCollectionItemMenu(AggregatedItem entry) {
    final vm = pageViewModel;
    unawaited(
      showContextMenu(
        context,
        entry,
        collectionRemoval: vm.canRemoveFromCollection
            ? CollectionRemovalContext(
                collectionName: vm.item?.name ?? '',
                remove: vm.removeFromCollection,
              )
            : null,
        onChanged: () {
          if (mounted) setState(() {});
        },
      ),
    );
  }

  List<DetailPageSection> collectionRows(AppLocalizations l10n) {
    final vm = pageViewModel;
    final out = <DetailPageSection>[];
    for (final (id, title, items) in collectionGroups(vm, pagePrefs, l10n)) {
      final node = pageNode('collection-items-$id');
      final keys = rowKeys(node, items.length);
      out.add(
        DetailPageSection(
          node: node,
          child: HorizontalScrollSection(
            title: sectionTitle(title),
            titleStyle: sectionTitleStyle,
            contentSpacing: detailRowHeadingGap,
            builder: (context, controller) => DetailSimilarRow(
              items: items,
              imageApi: vm.imageApi,
              prefs: pagePrefs,
              scrollController: controller,
              firstItemFocusNode: node,
              onItemLongPress: _showCollectionItemMenu,
              onItemKeyEvent: (index, event) {
                // shortcut: only key presses load the next page, so touch
                // scrolling stops at the first 50 titles. Add a scroll
                // listener if that turns out to matter.
                if (index >= items.length - 8) {
                  unawaited(vm.loadMoreCollectionItems());
                }
                return keys(index, event);
              },
            ),
          ),
        ),
      );
    }
    return out;
  }

  /// Extras, chapters, the collections the title belongs to and more like it.
  List<DetailPageSection> libraryRows(
    DetailSectionVisibility sections,
    AppLocalizations l10n,
  ) => [
    ...extrasRows(sections, l10n),
    ?chaptersSection(sections, l10n),
    ...parentCollectionRows(sections),
    ...similarRows(sections, l10n),
  ];

  /// The title's chapters, each starting it from there.
  DetailPageSection? chaptersSection(
    DetailSectionVisibility sections,
    AppLocalizations l10n,
  ) {
    final item = pageViewModel.item;
    final play = pagePlayFromChapter;
    if (item == null ||
        play == null ||
        item.chapters.isEmpty ||
        !sections.shows(DetailSection.chapters)) {
      return null;
    }
    final node = pageNode('chapters');
    return DetailPageSection(
      node: node,
      child: HorizontalScrollSection(
        title: sectionTitle(l10n.chapters),
        titleStyle: sectionTitleStyle,
        contentSpacing: detailRowHeadingGap,
        builder: (context, controller) => DetailChaptersRow(
          item: item,
          imageApi: pageViewModel.imageApi,
          onPlayFromChapter: play,
          scrollController: controller,
          firstItemFocusNode: node,
          onItemKeyEvent: rowKeys(node, item.chapters.length),
        ),
      ),
    );
  }

  List<DetailPageSection> extrasRows(
    DetailSectionVisibility sections,
    AppLocalizations l10n,
  ) {
    final vm = pageViewModel;
    final out = <DetailPageSection>[];

    if (sections.shows(DetailSection.extras) && vm.extras.isNotEmpty) {
      final node = pageNode('extras');
      final items = vm.extras;
      out.add(
        DetailPageSection(
          node: node,
          child: HorizontalScrollSection(
            title: sectionTitle(l10n.extras),
            titleStyle: sectionTitleStyle,
            contentSpacing: detailRowHeadingGap,
            builder: (context, controller) => DetailFeaturesRow(
              items: items,
              imageApi: vm.imageApi,
              prefs: pagePrefs,
              scrollController: controller,
              firstItemFocusNode: node,
              onItemKeyEvent: rowKeys(node, items.length),
            ),
          ),
        ),
      );
    }
    return out;
  }

  List<DetailPageSection> parentCollectionRows(
    DetailSectionVisibility sections,
  ) {
    final vm = pageViewModel;
    final out = <DetailPageSection>[];

    if (sections.shows(DetailSection.collections)) {
      for (final collection in vm.parentCollections) {
        final items = [collection.boxSetItem, ...collection.items];
        final node = pageNode('collection-${collection.id}');
        out.add(
          DetailPageSection(
            node: node,
            child: HorizontalScrollSection(
              title: sectionTitle(collection.name),
              titleStyle: sectionTitleStyle,
              contentSpacing: detailRowHeadingGap,
              builder: (context, controller) => DetailSimilarRow(
                items: items,
                imageApi: vm.imageApi,
                prefs: pagePrefs,
                scrollController: controller,
                firstItemFocusNode: node,
                onItemKeyEvent: rowKeys(node, items.length),
              ),
            ),
          ),
        );
      }
    }
    return out;
  }

  List<DetailPageSection> similarRows(
    DetailSectionVisibility sections,
    AppLocalizations l10n,
  ) {
    final vm = pageViewModel;
    final out = <DetailPageSection>[];

    if (sections.shows(DetailSection.moreLikeThis) && vm.similar.isNotEmpty) {
      final node = pageNode('similar');
      final items = vm.similar;
      out.add(
        DetailPageSection(
          node: node,
          child: HorizontalScrollSection(
            title: sectionTitle(l10n.moreLikeThis),
            titleStyle: sectionTitleStyle,
            contentSpacing: detailRowHeadingGap,
            builder: (context, controller) => DetailSimilarRow(
              items: items,
              imageApi: vm.imageApi,
              prefs: pagePrefs,
              scrollController: controller,
              firstItemFocusNode: node,
              onItemKeyEvent: rowKeys(node, items.length),
            ),
          ),
        ),
      );
    }

    return out;
  }

  /// What Seerr knows that the library doesn't: the tags, the numbers behind
  /// the title, where it streams and what it leads to.
  List<DetailPageSection> seerrSections(
    DetailSectionVisibility sections,
    AppLocalizations l10n,
  ) {
    final state = seerrItemTabState(pageViewModel);
    final pieces = SeerrDetailPieces.resolve(state, sections, l10n);
    if (state == null || !pieces.hasAny) return const [];
    final label = GetIt.instance<SeerrPreferences>().labelOrDefault(l10n.seerr);
    final chipsNode = pageNode('seerr-chips');
    return [
      if (SeerrFacts.shown(pieces).isNotEmpty)
        DetailPageSection(
          node: pieces.chips ? chipsNode : null,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                sectionTitle(label),
                style:
                    sectionTitleStyle ??
                    Theme.of(context).textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600),
              ),
              SizedBox(height: pieces.chips ? 12 : 14),
              SeerrFacts(
                state: state,
                pieces: pieces,
                tagsFocusNode: chipsNode,
                onNavigateUp: () => moveUp(chipsNode),
                onNavigateDown: () => moveDown(chipsNode),
              ),
            ],
          ),
        ),
      ...seerrRowSections(sections, l10n),
    ];
  }

  /// Seerr's recommendations and similar titles.
  List<DetailPageSection> seerrRowSections(
    DetailSectionVisibility sections,
    AppLocalizations l10n,
  ) {
    final state = seerrItemTabState(pageViewModel);
    final pieces = SeerrDetailPieces.resolve(state, sections, l10n);
    if (state == null) return const [];
    final label = GetIt.instance<SeerrPreferences>().labelOrDefault(l10n.seerr);

    DetailPageSection row(
      String id,
      String title,
      List<SeerrDiscoverItem> items,
    ) {
      final node = pageNode(id);
      return DetailPageSection(
        node: node,
        child: HorizontalScrollSection(
          title: sectionTitle('$label · $title'),
          titleStyle: sectionTitleStyle,
          contentSpacing: detailRowHeadingGap,
          builder: (context, controller) => SeerrAppearancesRow(
            items: items,
            prefs: pagePrefs,
            scrollController: controller,
            firstFocusNode: node,
            onItemKeyEvent: rowKeys(node, items.length),
            customCardWidth: posterCardWidth,
          ),
        ),
      );
    }

    return [
      if (pieces.recommendations)
        row(
          'seerr-recommendations',
          l10n.recommendations,
          state.recommendations,
        ),
      if (pieces.similar) row('seerr-similar', l10n.similar, pieces.similarItems),
    ];
  }

  /// Seerr's [part] on its own, for a tree's block. The tags take focus on
  /// their chip. The facts and the streaming services have nothing to press,
  /// so each is a stop of its own that brings it into view.
  DetailPageSection? seerrPartSection(
    SeerrFactsPart part,
    DetailSectionVisibility sections,
    AppLocalizations l10n,
  ) {
    final state = seerrItemTabState(pageViewModel);
    final pieces = SeerrDetailPieces.resolve(state, sections, l10n);
    if (state == null || SeerrFacts.shown(pieces, {part}).isEmpty) return null;
    final node = pageNode('seerr-${part.name}');
    final facts = SeerrFacts(
      state: state,
      pieces: pieces,
      parts: {part},
      tagsFocusNode: node,
      onNavigateUp: () => moveUp(node),
      onNavigateDown: () => moveDown(node),
    );
    return DetailPageSection(
      node: node,
      child: part == SeerrFactsPart.tags
          ? facts
          : FocusableWrapper(
              focusNode: node,
              disableScale: true,
              borderRadius: 10,
              onNavigateUp: () => moveUp(node),
              onNavigateDown: () => moveDown(node),
              child: facts,
            ),
    );
  }

  /// The collection Seerr says the title belongs to, which opens it.
  DetailPageSection? seerrCollectionSection(
    DetailSectionVisibility sections,
    AppLocalizations l10n,
  ) {
    final state = seerrItemTabState(pageViewModel);
    final collection = state?.movie?.collection;
    final pieces = SeerrDetailPieces.resolve(state, sections, l10n);
    if (collection == null || !pieces.collection) return null;
    final node = pageNode('seerr-collection');
    return DetailPageSection(
      node: node,
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: SeerrCollectionBanner(
          collection: collection,
          focusNode: node,
          onNavigateUp: () => moveUp(node),
        ),
      ),
    );
  }

  /// The title's reviews, where the server's plugin serves them.
  DetailPageSection? reviewsSection(
    DetailSectionVisibility sections,
    AppLocalizations l10n,
  ) {
    final reviews = pageViewModel.reviews;
    if (reviews.isEmpty || !sections.shows(DetailSection.reviews)) return null;
    final node = pageNode('reviews');
    return DetailPageSection(
      node: node,
      child: HorizontalScrollSection(
        title: sectionTitle(l10n.reviews),
        titleStyle: sectionTitleStyle,
        contentSpacing: detailRowHeadingGap,
        builder: (context, controller) => DetailReviewsRow(
          reviews: reviews,
          scrollController: controller,
          firstItemFocusNode: node,
          onItemKeyEvent: rowKeys(node, reviews.length),
        ),
      ),
    );
  }
}
