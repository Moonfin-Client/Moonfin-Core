import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../data/models/aggregated_item.dart';
import '../../../../data/viewmodels/item_detail_view_model.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../preference/detail_section_layout.dart';
import '../../../../preference/user_preferences.dart';
import '../../../../util/overview_text.dart';
import '../../../layout_tree/layout_tree_view.dart';
import '../../../widgets/bidi_text.dart';
import '../../../widgets/bottom_nav/bottom_navbar.dart';
import '../../../widgets/live_tv/incomplete_recording.dart';
import '../../../widgets/navigation_layout.dart';
import '../../../widgets/quick_return_wrapper.dart';
import '../../../widgets/rating_display.dart';
import '../../../widgets/seerr/seerr_item_status.dart';
import '../detail_layout_metrics.dart';
import '../detail_page.dart';
import '../detail_selection.dart';
import '../item_detail_screen.dart';
import '../detail_hold.dart';

/// The poster-led detail screen. On a TV or desktop the poster stands on the
/// left with play and the other buttons under it, and the title, ratings,
/// tracks and episodes sit beside it. Extras and the rows of other titles run
/// full width underneath. A phone stacks the same parts down the page.
///
/// A title that is only in Seerr gets the same page with Request in place of
/// play, its seasons as request cards and Seerr's own rows underneath.
class StageDetailContent extends StatefulWidget {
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
  final VoidCallback? onCollapseBiography;
  final ValueChanged<Duration>? onPlayFromChapter;

  const StageDetailContent({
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
    this.onCollapseBiography,
    this.onPlayFromChapter,
  });

  @override
  State<StageDetailContent> createState() => _StageDetailContentState();
}

/// Stage's parts, built from the page's settings. Stage lays them out its
/// own way, and a theme's tree places them as blocks.
abstract class StagePageState<T extends StageDetailContent> extends State<T>
    with CollectionPage<T>, DetailPage<T> {
  @override
  ItemDetailViewModel get pageViewModel => widget.viewModel;

  @override
  UserPreferences get pagePrefs => widget.prefs;

  @override
  ValueChanged<bool>? get pageNavbarToggle => widget.onToggleNavbar;

  @override
  ValueChanged<Duration>? get pagePlayFromChapter => widget.onPlayFromChapter;

  /// Whether a stop that's already laid out scrolls into view as soon as
  /// focus lands on it, rather than a frame later.
  bool get scrollsAtOnce => false;

  Color get _muted => AppColorScheme.onBackground.withValues(alpha: 0.82);

  /// Focuses [section], or the card its row was left from, and brings it
  /// into view.
  void goTo(FocusNode? section) {
    if (section == null) return;
    final node = entryFor(section);
    if (node.context?.mounted != true) return;
    node.requestFocus();
    // The episodes bring their whole section into view as focus arrives.
    if (node == pageNode('episodes')) return;
    void scroll() {
      final ctx = node.context;
      if (!mounted || ctx == null || !ctx.mounted) return;
      final side = offScreen(ctx);
      if (side == 0) return;
      if (node == widget.initialFocusNode &&
          side < 0 &&
          pageScroll.offset < MediaQuery.sizeOf(context).height) {
        pageScroll.animateTo(
          0,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
        );
        return;
      }
      // A card back in the middle of its row brings the row into view, so
      // the row isn't pulled sideways.
      Scrollable.ensureVisible(
        node == section ? ctx : Scrollable.of(ctx).context,
        alignment: 0.3,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        alignmentPolicy: ScrollPositionAlignmentPolicy.explicit,
      );
    }

    final box = node.context?.findRenderObject();
    if (scrollsAtOnce && box is RenderBox && box.attached && box.hasSize) {
      scroll();
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) => scroll());
    }
  }

  /// Play and the other buttons, under the proxy every button sends Up to.
  /// [downOut] runs when Down has no button below it.
  Widget stageActions({
    required bool landscape,
    required bool fullWidthPrimary,
    required double? rowMaxWidth,
    required ValueChanged<bool> onUpProxyFocus,
    required VoidCallback downOut,
    VoidCallback? onArrowRightAtEnd,
    VoidCallback? onArrowLeftAtStart,
  }) {
    // On a desktop or TV the row fits as many circles as its width holds at
    // the current scale, up to the button limit. Phones and narrow windows
    // are capped at five.
    final kidsMode = widget.prefs.get(UserPreferences.kidsModeEnabled);
    final prefLimit = widget.prefs.get(UserPreferences.detailButtonsMaxVisible);
    final limit = prefLimit > 0 ? prefLimit + 1 : null;
    final measured = landscape && !detailIsCompact(context);
    final int? maxVisible = kidsMode
        ? 4
        : (measured ? limit : math.min(limit ?? 5, 5));
    // The row treats Play and the circles as one line, but here the circles
    // sit under Play, so Down tries the button below before leaving the row.
    final downProxy = pageNode('actions-down');
    final vm = widget.viewModel;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Focus(
          focusNode: actionsUpProxy,
          onFocusChange: onUpProxyFocus,
          child: const SizedBox.shrink(),
        ),
        DetailActionButtons(
          key: actionsKey,
          viewModel: vm,
          itemId: vm.item?.id,
          onSelectItems: pageSelection?.onSelectItems,
          selectingItems: selecting,
          selectedMediaSourceId: widget.selectedMediaSourceId,
          onSelectedMediaSourceChanged: widget.onSelectedMediaSourceChanged,
          tvPlayFocusNode: widget.initialFocusNode,
          upTarget: actionsUpProxy,
          downTarget: downProxy,
          onRequestFocus: (target) {
            if (target != downProxy) {
              goTo(target);
              return KeyEventResult.handled;
            }
            final from = FocusManager.instance.primaryFocus;
            final below = from == null
                ? null
                : actionNeighbor(from, down: true);
            if (below != null) {
              below.requestFocus();
            } else {
              downOut();
            }
            return KeyEventResult.handled;
          },
          onArrowRightAtEnd: onArrowRightAtEnd,
          onArrowLeftAtStart: onArrowLeftAtStart,
          autoPlay: widget.autoPlay,
          modernStyle: true,
          fullWidthPrimary: fullWidthPrimary,
          rowMaxWidth: rowMaxWidth,
          overflowAsMenu: !kidsMode,
          maxVisibleButtonsOverride: maxVisible,
          capsAll: true,
          actionsExpanded: widget.actionsExpanded,
          onActionsExpandedChanged: widget.onActionsExpandedChanged,
          omitTrackButtons: true,
          omitDownloads: true,
          labelsUnderCircles: landscape,
        ),
      ],
    );
  }

  /// The metadata line, ratings, tagline and Seerr's download bars, with
  /// [overview] under the tagline.
  List<Widget> stageInfo(
    AggregatedItem item,
    DetailSectionVisibility sections, {
    Widget? overview,
  }) {
    final vm = widget.viewModel;
    final ratings = RatingsRow.forDetailScreen(
      item: item,
      extraRatings: vm.ratings,
      prefs: widget.prefs,
    );
    final tagline = detailTagline(item, sections);
    final downloads = seerrItemDownloads(vm);
    return [
      DetailMetadataRow(
        item: item,
        selectedMediaSource: selectedMediaSourceForItem(
          item,
          widget.selectedMediaSourceId,
        ),
        episodes: vm.episodes,
        upcomingEpisode: vm.upcomingEpisode,
        seerrStatus: seerrItemStatus(vm),
      ),
      IncompleteRecordingDetailLine(itemId: item.id),
      if (ratings != null) ...[const SizedBox(height: 10), ratings],
      if (tagline != null) ...[
        const SizedBox(height: 12),
        BidiText(
          tagline,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: _muted,
            fontStyle: FontStyle.italic,
          ),
        ),
      ],
      if (overview != null) ...[const SizedBox(height: 12), overview],
      if (downloads != null) ...[
        const SizedBox(height: 12),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: SeerrItemDownloadBars(state: downloads),
        ),
      ],
    ];
  }

  /// The overview, which opens up on a TV or desktop once it runs long.
  Widget stageOverview(
    String overview, {
    required bool landscape,
    VoidCallback? onArrowLeft,
    VoidCallback? onArrowRight,
  }) {
    final node = pageNode('overview');
    final style = Theme.of(context).textTheme.bodyMedium?.copyWith(
      color: _muted,
      height: 1.5,
    );
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 860),
      child: landscape
          ? ExpandableBiography(
              text: overview,
              toggleFocusNode: node,
              onArrowUp: () => moveUp(node),
              onArrowDown: () => moveDown(node),
              onArrowLeft: onArrowLeft,
              onArrowRight: onArrowRight,
              onCollapse: widget.onCollapseBiography,
              style: style,
            )
          : Text(overview, style: style),
    );
  }

  /// The season tabs over the episode rail, brought into view whole as focus
  /// arrives. [clipLeft] keeps it from sliding over what sits to its left.
  DetailPageSection stageEpisodes(
    AggregatedItem item, {
    required bool landscape,
    VoidCallback? onLeftEdge,
    VoidCallback? onRightEdge,
    bool clipLeft = false,
  }) {
    final node = pageNode('episodes');
    final rail = episodesRail(
      item,
      node,
      landscape: landscape,
      // Held to a share of the screen's height rather than the width a full
      // screen rail would give the stills.
      maxHeight: landscape ? MediaQuery.sizeOf(context).height * 0.36 : null,
      onLeftEdge: onLeftEdge,
      onRightEdge: onRightEdge,
    );
    return DetailPageSection(
      node: node,
      child: Builder(
        builder: (section) => Focus(
          canRequestFocus: false,
          onFocusChange: (has) {
            if (has) reveal(section);
          },
          child: clipLeft
              ? ClipRect(clipper: _leftEdge, child: rail)
              : rail,
        ),
      ),
    );
  }
}

/// Cuts off what a row beside the poster scrolls past its left edge, so it
/// never slides over the poster and buttons.
const _leftEdge = LineCellClipper(leading: true, trailing: false);

class _StageDetailContentState extends StagePageState<StageDetailContent> {
  // The D-pad stops in page order. The beside column comes first, then the
  // full width rows under it. Rebuilt with the page, since which sections
  // exist depends on what loaded.
  List<FocusNode> _beside = const [];
  List<FocusNode> _below = const [];
  bool _landscape = true;

  ItemDetailViewModel get _vm => widget.viewModel;

  /// Up from a circle goes to the button above it. Up from Play goes to the
  /// toolbar when it runs along the top, and stays put beside a sidebar,
  /// which Left already opens. The selection bar sits above it either way.
  void _onUpProxyFocus(bool focused) {
    if (!focused) return;
    final play = widget.initialFocusNode;
    final from = lastActionFocus;
    if (from != null && from != play && from.context?.mounted == true) {
      (actionNeighbor(from, down: false) ?? play)?.requestFocus();
      return;
    }
    if (selecting ||
        navbarIsTop && NavigationLayout.focusNavbarNotifier.value != null) {
      toNavbar();
    } else {
      play?.requestFocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    final item = _vm.item;
    if (item == null) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context);
    final landscape = detailUsesLandscapeLayout(context);
    _landscape = landscape;
    final sections = DetailSectionVisibility.of(widget.prefs);

    // Built before anything is wired, so every section knows which stop sits
    // above and below it.
    final overview = overviewText(item);
    final beside = _besideSections(item, sections, l10n);
    final below = _belowSections(item, sections, l10n);
    _beside = [
      if (landscape && overview != null) pageNode('overview'),
      for (final s in beside) ?s.node,
    ];
    _below = [for (final s in below) ?s.node];

    final posterWidth = stagePosterWidth(
      MediaQuery.sizeOf(context),
      landscape: landscape,
    );
    final poster = posterFor(
      item,
      posterWidth,
      key: const ValueKey('stage-poster'),
    );
    final actions = _buildActions(landscape, posterWidth);
    final header = _buildHeader(item, landscape, sections, overview);
    final side = stageLeadingInset(
      context,
      landscape: landscape,
      prefs: widget.prefs,
    );

    final Widget Function(double top) page;
    if (landscape) {
      page = (top) => SingleChildScrollView(
        controller: pageScroll,
        padding: EdgeInsets.fromLTRB(
          side,
          top,
          48,
          bottomNavContentPadding(context, 48),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: posterWidth,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [poster, const SizedBox(height: 16), actions],
                  ),
                ),
                const SizedBox(width: 40),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      header,
                      for (final s in beside) ...[
                        const SizedBox(height: 18),
                        s.child,
                      ],
                    ],
                  ),
                ),
              ],
            ),
            for (final s in below) ...[
              SizedBox(height: detailRowGap(landscape: true)),
              s.child,
            ],
          ],
        ),
      );
    } else {
      page = (top) => SingleChildScrollView(
        controller: pageScroll,
        padding: EdgeInsets.fromLTRB(
          side,
          top,
          side,
          bottomNavContentPadding(context, 32),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: poster),
            const SizedBox(height: 20),
            header,
            const SizedBox(height: 20),
            actions,
            for (final s in [...beside, ...below]) ...[
              SizedBox(height: detailRowGap(landscape: false)),
              s.child,
            ],
          ],
        ),
      );
    }

    final content = underSelectionBar(
      topInset: stageTopInset(context),
      page: page,
    );
    final body = Stack(
      fit: StackFit.expand,
      children: [
        pageBackdrop(item, widget.backdropUrl, landscape: landscape),
        if (landscape) content else DetailHold(child: content),
      ],
    );

    return QuickReturnWrapper(
      scrollController: pageScroll,
      topFocusNode: widget.initialFocusNode,
      hideNavbar: true,
      takesBack: !selecting,
      child: body,
    );
  }

  void _toActions() {
    widget.initialFocusNode?.requestFocus();
    if (pageScroll.hasClients) {
      pageScroll.animateTo(
        0,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
      );
    }
  }

  /// The stops beside the poster that can take focus. The overview only has
  /// one once its text runs long enough to open up, and a row only while the
  /// card it's entered by is built.
  List<FocusNode> get _besideStops => [
    for (final node in _beside)
      if (entryFor(node).context?.mounted == true) node,
  ];

  /// The stop under [node], or null at the bottom of the page.
  FocusNode? _stopBelow(FocusNode node) {
    final beside = _besideStops;
    final b = beside.indexOf(node);
    if (b >= 0) {
      return b + 1 < beside.length ? beside[b + 1] : _below.firstOrNull;
    }
    final r = _below.indexOf(node);
    return r >= 0 && r + 1 < _below.length ? _below[r + 1] : null;
  }

  /// Up from [node]. The top of the beside column sits level with the poster,
  /// so on a TV with the toolbar along the top it goes up to the toolbar
  /// rather than back to the buttons.
  @override
  void moveUp(FocusNode node) {
    final beside = _besideStops;
    final b = beside.indexOf(node);
    if (b > 0) return goTo(beside[b - 1]);
    if (b == 0) return _landscape && navbarIsTop ? toNavbar() : _toActions();
    final r = _below.indexOf(node);
    if (r > 0) return goTo(_below[r - 1]);
    if (r == 0) {
      if (beside.isNotEmpty) return goTo(beside.last);
      _toActions();
    }
  }

  @override
  void moveDown(FocusNode node) => goTo(_stopBelow(node));

  Widget _buildActions(bool landscape, double columnWidth) {
    // Down from the buttons skips the column beside them on a TV, since that
    // column is reached by going right.
    FocusNode? down() => landscape
        ? (_below.firstOrNull ?? _besideStops.firstOrNull)
        : (_besideStops.firstOrNull ?? _below.firstOrNull);
    return stageActions(
      landscape: landscape,
      fullWidthPrimary: true,
      rowMaxWidth: landscape ? columnWidth : null,
      onUpProxyFocus: _onUpProxyFocus,
      downOut: () => goTo(down()),
      onArrowRightAtEnd: landscape && _beside.isNotEmpty
          ? () => goTo(_besideStops.firstOrNull)
          : null,
    );
  }

  Widget _buildHeader(
    AggregatedItem item,
    bool landscape,
    DetailSectionVisibility sections,
    String? overview,
  ) => Column(
    key: const ValueKey('stage-header'),
    crossAxisAlignment: CrossAxisAlignment.start,
    mainAxisSize: MainAxisSize.min,
    children: [
      brandingFor(item, landscape: landscape, sections: sections),
      const SizedBox(height: 10),
      ...stageInfo(
        item,
        sections,
        overview: overview == null
            ? null
            : stageOverview(
                overview,
                landscape: landscape,
                onArrowLeft: _toActions,
              ),
      ),
    ],
  );

  /// What sits beside the poster on a TV: the track pickers, the people and
  /// studios behind a film, and the seasons or episodes of a show.
  List<DetailPageSection> _besideSections(
    AggregatedItem item,
    DetailSectionVisibility sections,
    AppLocalizations l10n,
  ) {
    final isShow = const {'Series', 'Season', 'Episode'}.contains(item.type);
    final out = <DetailPageSection>[
      ?tracksSection(l10n, onLeftEdge: _landscape ? _toActions : null),
      if (!isShow) ?factsSection(item, sections),
    ];

    if (isShow && _vm.isSeerrOnly) {
      final node = pageNode('seasons');
      final row = seerrSeasonsRow(node, l10n);
      if (row != null) {
        out.add(
          DetailPageSection(
            node: node,
            child: ClipRect(clipper: _leftEdge, child: row),
          ),
        );
      }
    } else if (const {'Series', 'Season'}.contains(item.type)) {
      out.add(
        stageEpisodes(
          item,
          landscape: _landscape,
          onLeftEdge: _landscape ? _toActions : null,
          clipLeft: true,
        ),
      );
    }

    return out;
  }

  /// The full width rows under the poster: an episode's run of episodes, a
  /// collection's own titles, the cast, extras, chapters, the collections the
  /// title belongs to, more like it, its reviews and Seerr's rows.
  List<DetailPageSection> _belowSections(
    AggregatedItem item,
    DetailSectionVisibility sections,
    AppLocalizations l10n,
  ) {
    final out = <DetailPageSection>[];

    // An episode's still is short, so its show's episodes run full width
    // under it rather than squeezing in beside it.
    if (item.type == 'Episode' &&
        !_vm.isSeerrOnly &&
        sections.shows(DetailSection.moreEpisodes)) {
      out.add(stageEpisodes(item, landscape: _landscape, clipLeft: true));
    }

    out.addAll(collectionRows(l10n));

    final cast = castSection(item, sections, l10n);
    if (cast != null) out.add(cast);

    out.addAll(libraryRows(sections, l10n));
    final reviews = reviewsSection(sections, l10n);
    if (reviews != null) out.add(reviews);
    out.addAll(seerrSections(sections, l10n));
    return out;
  }
}
