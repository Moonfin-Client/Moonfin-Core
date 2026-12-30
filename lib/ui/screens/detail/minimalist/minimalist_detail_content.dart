import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';

import '../../../../data/models/aggregated_item.dart';
import '../../../../data/viewmodels/item_detail_view_model.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../preference/detail_section_layout.dart';
import '../../../../preference/user_preferences.dart';
import '../../../navigation/destinations.dart';
import '../../../navigation/playback_launcher.dart';
import '../../../widgets/bidi_text.dart';
import '../../../widgets/live_tv/incomplete_recording.dart';
import '../../../widgets/logo_view.dart';
import '../../../widgets/offline_aware_image.dart';
import '../../../widgets/rating_display.dart';
import '../detail_backdrop.dart';
import '../detail_extras.dart';
import '../detail_layout_metrics.dart';
import '../detail_logo.dart';
import '../detail_page.dart';
import '../item_detail_screen.dart';
import '../spotlight/widgets/spotlight_modal_grids.dart';
import '../spotlight/widgets/spotlight_section_modal.dart';
import 'minimalist_landscape_layout.dart';
import 'minimalist_portrait_layout.dart';
import 'widgets/minimalist_episodes_section.dart';
import '../../../../util/original_title.dart';
import '../../../../util/overview_text.dart';
import '../detail_hold.dart';

/// The smallest detail screen: artwork, the title, one play button and the
/// episodes. No cast, no chapters, no recommendations. Extras and collections
/// each sit behind a button, and so do a collection's own titles.
///
/// Kids Mode shows this one for everything but shows and movies, which get
/// their own page. Outside Kids Mode it's an ordinary style, for anyone who
/// wants the screen to get out of the way.
class MinimalistDetailContent extends StatefulWidget {
  final ItemDetailViewModel viewModel;
  final UserPreferences prefs;
  final ValueListenable<String?> backdropUrl;
  final String? selectedMediaSourceId;
  final ValueChanged<String?> onSelectedMediaSourceChanged;
  final FocusNode? initialFocusNode;
  final bool autoPlay;
  final bool actionsExpanded;
  final ValueChanged<bool> onActionsExpandedChanged;

  const MinimalistDetailContent({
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
  });

  @override
  State<MinimalistDetailContent> createState() =>
      _MinimalistDetailContentState();
}

class _MinimalistDetailContentState extends State<MinimalistDetailContent> {
  final _episodesFocusNode = FocusNode(debugLabel: 'MinimalistEpisodes');

  /// Keeps the buttons' state and focus as they move around the layout.
  final _actionsKey = GlobalKey(debugLabel: 'MinimalistActions');

  ItemDetailViewModel get _vm => widget.viewModel;

  @override
  void dispose() {
    _episodesFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final item = _vm.item;
    if (item == null) return const SizedBox.shrink();

    final landscape = detailUsesLandscapeLayout(context);
    final actions = _buildActions(landscape);
    final ratings = RatingsRow.forDetailScreen(
      item: item,
      extraRatings: _vm.ratings,
      ratingPages: _vm.ratingPages,
      prefs: widget.prefs,
    );

    return Stack(
      fit: StackFit.expand,
      children: [
        _buildBackdrop(landscape),
        if (landscape)
          DetailHold(
            child: MinimalistLandscapeLayout(
              branding: ({required narrow}) =>
                  _buildBranding(context, item, landscape, narrow: narrow),
              actions: actions,
              actionsFit: (width) => DetailActionButtonsState.modernRowFits(
                context,
                width,
                // Showing every button scrolls the row, so size for the default.
                maxVisible:
                    _maxVisibleActions(landscape) ??
                    _defaultVisibleActions(landscape),
                overflowAsMenu: _actionsOverflowAsMenu(landscape),
              ),
              ratings: ratings,
              episodes: _hasEpisodes(item)
                  ? (maxHeight) =>
                        _buildEpisodes(item, landscape, maxHeight: maxHeight)!
                  : null,
              aside: _buildEpisodeStill(context, item),
              asideWidth: _episodeStillWidth(context),
            ),
          )
        else
          MinimalistPortraitLayout(
            branding: _buildBranding(context, item, landscape),
            actions: actions,
            ratings: ratings,
            episodes: _buildEpisodes(item, landscape),
            compact: detailIsCompact(context),
          ),
      ],
    );
  }

  /// A flat knock-down over the artwork rather than a gradient.
  ///
  /// The other styles lay gradient scrims under their text and can fade the
  /// backdrop all the way out. Minimalist puts the title and buttons straight
  /// on the picture, so the darkening keeps a floor: at the bottom of the
  /// slider the screen is still readable rather than merely bright.
  Widget _buildBackdrop(bool landscape) {
    final item = _vm.item;
    final ownBackdrop = item != null && item.backdropImageTags.isNotEmpty
        ? _vm.imageApi.getBackdropImageUrl(
            item.id,
            maxWidth: 1920,
            tag: item.backdropImageTags.first,
          )
        : null;

    const minAlpha = 0.35;
    const maxAlpha = 0.85;
    final alpha =
        minAlpha +
        (detailBackdropAmount(widget.prefs) / 25.0) * (maxAlpha - minAlpha);

    return RepaintBoundary(
      child: ValueListenableBuilder<String?>(
        valueListenable: widget.backdropUrl,
        builder: (context, value, _) {
          final url = value ?? ownBackdrop;
          return Stack(
            fit: StackFit.expand,
            children: [
              ColoredBox(color: AppColorScheme.background),
              DetailBackdropImage(
                url: url,
                prefs: widget.prefs,
                alignment: landscape
                    ? Alignment.centerRight
                    : Alignment.topCenter,
              ),
              ColoredBox(
                color: AppColorScheme.scrim.withValues(alpha: alpha),
              ),
            ],
          );
        },
      ),
    );
  }

  /// The show's own logo where the title would go, falling back to text when
  /// the server has no logo to give or the viewer switched logos off.
  ///
  /// On an episode the logo names the show and the episode's own name sits
  /// under it, so the artwork still says what you're in while the line below
  /// says which part of it.
  Widget _buildBranding(
    BuildContext context,
    AggregatedItem item,
    bool landscape, {
    bool narrow = false,
  }) {
    final isEpisode = item.type == 'Episode';
    final isEpisodeOrSeason = isEpisode || item.type == 'Season';
    final sections = DetailSectionVisibility.of(widget.prefs);
    final tagline = detailTagline(item, sections);
    final taglineLine = tagline == null
        ? null
        : BidiText(
            tagline,
            // The landscape layouts have no room to spare above the rail.
            maxLines: landscape ? 1 : 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: AppColorScheme.onSurface.withValues(alpha: 0.78),
              fontSize: landscape ? 20 : 15,
              fontStyle: FontStyle.italic,
              height: 1.3,
              shadows: const [Shadow(blurRadius: 10, color: Color(0x99000000))],
            ),
          );
    final logo = detailLogoRef(item, sections);

    final maxWidth = landscape ? 340.0 : 220.0;
    // A share of the screen on a short canvas, where a flat 160 is nearly a
    // third of it and crowds out the rail below.
    final maxHeight = landscape
        ? math.min(160.0, MediaQuery.sizeOf(context).height * 0.21)
        : 110.0;

    final origSubtitle = detailOriginalTitleLine(
      widget.prefs,
      item,
      hasLogo: logo != null,
    );

    final Widget showMark;
    if (logo != null) {
      showMark = LogoView(
        imageUrl: _vm.imageApi.getLogoImageUrl(
          logo.id,
          maxWidth: 700,
          tag: logo.tag,
        ),
        maxWidth: maxWidth,
        maxHeight: maxHeight,
      );
    } else {
      showMark = Text(
        isEpisodeOrSeason
            ? (item.seriesName ?? item.name)
            : detailHeading(widget.prefs, item),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: _titleStyle(landscape),
      );
    }

    if (!isEpisode) {
      return Column(
        key: const ValueKey('minimalist-branding'),
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          showMark,
          if (origSubtitle != null) ...[
            const SizedBox(height: 6),
            OriginalTitleSubtitle(
              text: origSubtitle,
              color: AppColorScheme.onSurface.withValues(alpha: 0.78),
              fontSize: landscape ? 18 : 14,
              shadows: const [Shadow(blurRadius: 10, color: Color(0x99000000))],
            ),
          ],
          if (taglineLine != null) ...[
            SizedBox(height: landscape ? 12 : 8),
            taglineLine,
          ],
          IncompleteRecordingDetailLine(itemId: item.id),
        ],
      );
    }

    return Column(
      key: const ValueKey('minimalist-branding'),
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        showMark,
        SizedBox(height: landscape ? 14 : 10),
        Text(
          item.name,
          key: const ValueKey('minimalist-episode-name'),
          maxLines: narrow ? 3 : 2,
          overflow: TextOverflow.ellipsis,
          style: _titleStyle(landscape).copyWith(
            fontSize: landscape ? 34 : 24,
            fontWeight: FontWeight.w600,
          ),
        ),
        if (taglineLine != null) ...[
          SizedBox(height: landscape ? 10 : 6),
          taglineLine,
        ],
        IncompleteRecordingDetailLine(itemId: item.id),
      ],
    );
  }

  TextStyle _titleStyle(bool landscape) => TextStyle(
    color: AppColorScheme.onSurface,
    fontWeight: FontWeight.w700,
    fontSize: landscape ? 56 : 38,
    height: 1.05,
    shadows: const [Shadow(blurRadius: 14, color: Color(0x99000000))],
  );


  double _episodeStillWidth(BuildContext context) =>
      (MediaQuery.sizeOf(context).width * 0.30).clamp(240.0, 440.0);

  /// The episode's own still, opposite the title.
  ///
  /// Only ever the episode's own picture. Falling back to the show's artwork
  /// here would put a second copy of the backdrop on screen, and the series
  /// thumbnail preference exists precisely to keep stills out of sight, so
  /// with it on there's nothing to show.
  Widget? _buildEpisodeStill(BuildContext context, AggregatedItem item) {
    if (item.type != 'Episode') return null;
    if (widget.prefs.effectiveDetailUseSeriesThumbnails) return null;

    final tag = item.primaryImageTag;
    if (tag == null || tag.isEmpty) return null;

    final width = _episodeStillWidth(context);

    return SizedBox(
      key: const ValueKey('minimalist-episode-still'),
      width: width,
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: ClipRRect(
          borderRadius: AppRadius.circular(18),
          child: OfflineAwareImage(
            imageUrl: _vm.imageApi.getPrimaryImageUrl(
              item.id,
              maxWidth: (width * 2).round(),
              tag: tag,
            ),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  /// How many buttons show before the rest go in the overflow menu, or null
  /// when the viewer wants them all.
  int? _maxVisibleActions(bool landscape) {
    // Kids Mode offers Play and three others, and they always fit, so there's
    // nothing for an overflow menu to hold. Passing no limit at all would read
    // the user's own cap, which is one of the settings the mode turns off.
    if (widget.prefs.get(UserPreferences.kidsModeEnabled)) return 4;

    final prefLimit = widget.prefs.get(UserPreferences.detailButtonsMaxVisible);
    if (prefLimit == -1) return null;
    if (prefLimit > 0) return prefLimit + 1;
    return _defaultVisibleActions(landscape);
  }

  int _defaultVisibleActions(bool landscape) => landscape ? 5 : 4;

  bool _actionsOverflowAsMenu(bool landscape) =>
      _maxVisibleActions(landscape) != null &&
      !widget.prefs.get(UserPreferences.kidsModeEnabled);

  Widget _buildActions(bool landscape) => _actionButtons(
    landscape,
    maxVisible: _maxVisibleActions(landscape),
    overflowAsMenu: _actionsOverflowAsMenu(landscape),
  );

  Widget _actionButtons(
    bool landscape, {
    required int? maxVisible,
    required bool overflowAsMenu,
  }) {
    final item = _vm.item;
    final hasEpisodes = item != null && _hasEpisodes(item);
    // Kids Mode keeps to its own fixed set of buttons.
    final kidsMode = widget.prefs.get(UserPreferences.kidsModeEnabled);
    final sections = DetailSectionVisibility.of(widget.prefs);
    final showExtras =
        !kidsMode &&
        sections.shows(DetailSection.extras) &&
        _vm.extras.isNotEmpty;
    final l10n = AppLocalizations.of(context);
    // A collection's own titles are what it's for, so Kids Mode keeps them.
    final ownTitles = collectionGroups(_vm, widget.prefs, l10n);
    final showCollections = item?.type == 'BoxSet'
        ? ownTitles.isNotEmpty
        : !kidsMode &&
              sections.shows(DetailSection.collections) &&
              _vm.parentCollections.isNotEmpty;

    final buttons = DetailActionButtons(
      key: const ValueKey('minimalist-actions'),
      viewModel: _vm,
      itemId: _vm.item?.id,
      selectedMediaSourceId: widget.selectedMediaSourceId,
      onSelectedMediaSourceChanged: widget.onSelectedMediaSourceChanged,
      tvPlayFocusNode: widget.initialFocusNode,
      downTarget: hasEpisodes ? _episodesFocusNode : null,
      autoPlay: widget.autoPlay,
      modernStyle: true,
      fullWidthPrimary: !landscape,
      overflowAsMenu: overflowAsMenu,
      maxVisibleButtonsOverride: maxVisible,
      actionsExpanded: widget.actionsExpanded,
      onActionsExpandedChanged: widget.onActionsExpandedChanged,
      onExtrasPressed: showExtras ? _openExtrasModal : null,
      onCollectionsPressed: showCollections ? _openCollectionsModal : null,
      collectionsLabel: ownTitles.isEmpty
          ? null
          : collectionLabel(ownTitles, l10n),
    );
    return KeyedSubtree(key: _actionsKey, child: buttons);
  }

  Future<void> _openExtrasModal() async {
    final l10n = AppLocalizations.of(context);
    final item = _vm.item;
    if (item == null) return;

    SpotlightModalContent buildContent() {
      return (
        title: l10n.detailSectionExtras,
        icon: Icons.video_library_outlined,
        sections: [
          for (final group in groupExtras(_vm.extras, l10n))
            SpotlightModalSection(
              id: 'extras_${group.key}',
              title: group.label,
              count: group.items.length,
              builder: (context, firstFocusNode) => SpotlightMediaGridSection(
                items: group.items,
                imageApi: _vm.imageApi,
                prefs: widget.prefs,
                aspectRatio: 16 / 9,
                landscapeCells: true,
                firstFocusNode: firstFocusNode,
                onItemTap: (extra) {
                  Navigator.of(context).pop(
                    () => _playExtra(extra),
                  );
                },
              ),
            ),
        ],
      );
    }

    await _openSectionModal(buildContent);
  }

  Future<void> _openCollectionsModal() {
    final l10n = AppLocalizations.of(context);
    final item = _vm.item;
    if (item != null && item.type == 'BoxSet') {
      return _openSectionModal(
        () => (
          title: item.name,
          icon: Icons.collections_bookmark_outlined,
          sections: [
            for (final (id, title, items) in collectionGroups(
              _vm,
              widget.prefs,
              l10n,
            ))
              SpotlightModalSection(
                id: 'collection_items_$id',
                title: title,
                count: items.length,
                builder: (context, firstFocusNode) => SpotlightMediaGridSection(
                  items: items,
                  imageApi: _vm.imageApi,
                  prefs: widget.prefs,
                  firstFocusNode: firstFocusNode,
                  onItemTap: (entry) => Navigator.of(
                    context,
                  ).pop(() => _openCollectionItem(entry)),
                ),
              ),
          ],
        ),
        onNearEnd: () => unawaited(_vm.loadMoreCollectionItems()),
      );
    }
    final showMissing = _vm.showsMissingCollectionItems(widget.prefs);

    SpotlightModalSection section(ParentCollection collection) {
      final items = [
        collection.boxSetItem,
        ...(showMissing ? collection.itemsWithMissing : collection.items),
      ];
      return SpotlightModalSection(
        id: 'collection_${collection.id}',
        title: collection.name,
        count: items.length,
        builder: (context, firstFocusNode) => SpotlightMediaGridSection(
          items: items,
          imageApi: _vm.imageApi,
          prefs: widget.prefs,
          firstFocusNode: firstFocusNode,
          onItemTap: (entry) =>
              Navigator.of(context).pop(() => _openCollectionItem(entry)),
        ),
      );
    }

    return _openSectionModal(
      () => (
        title: l10n.detailSectionCollections,
        icon: Icons.collections_bookmark_outlined,
        sections: [
          for (final collection in _vm.parentCollections) section(collection),
        ],
      ),
    );
  }

  // Titles the library lacks come from Seerr and open its request page.
  void _openCollectionItem(AggregatedItem entry) => context.push(
    entry.serverId == 'seerr'
        ? Destinations.seerrMedia(
            entry.id,
            mediaType: entry.seerrMediaType,
            title: entry.name,
          )
        : Destinations.item(entry.id, serverId: entry.serverId),
  );

  Future<void> _openSectionModal(
    SpotlightModalContent Function() buildContent, {
    VoidCallback? onNearEnd,
  }) async {
    final initialContent = buildContent();
    if (initialContent.sections.isEmpty) return;

    final focusedNode = FocusManager.instance.primaryFocus;
    final action = await SpotlightSectionModal.show<VoidCallback>(
      context,
      title: initialContent.title,
      icon: initialContent.icon,
      sections: initialContent.sections,
      returnFocus: focusedNode,
      refreshOn: _vm,
      refresh: buildContent,
      onNearEnd: onNearEnd,
    );
    if (mounted && action != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          action();
        }
      });
    }
  }

  Future<void> _playExtra(AggregatedItem extra) async {
    final manager = GetIt.instance<PlaybackManager>();
    await launchPlayerWhilePreparing(
      context,
      manager: manager,
      destination: Destinations.videoPlayer,
      startPlayback: (launchSession) async {
        await runPlaybackStart(
          launchSession,
          () => manager.playItems([extra], startIndex: 0),
        );
        return true;
      },
    );
  }

  /// An episode carries the pickers as well, so arriving on one still leaves
  /// the rest of the show a press away. A show only in Seerr has its seasons
  /// there instead, when Seerr lists any.
  bool _hasEpisodes(AggregatedItem item) =>
      const {'Series', 'Season', 'Episode'}.contains(item.type) &&
      (!_vm.isSeerrOnly || _vm.seasons.isNotEmpty) &&
      (item.type != 'Episode' ||
          DetailSectionVisibility.of(
            widget.prefs,
          ).shows(DetailSection.moreEpisodes));

  Widget? _buildEpisodes(
    AggregatedItem item,
    bool landscape, {
    double? maxHeight,
  }) {
    if (!_hasEpisodes(item)) return null;
    return MinimalistEpisodesSection(
      viewModel: _vm,
      prefs: widget.prefs,
      landscape: landscape,
      maxHeight: maxHeight,
      fixedHeight: true,
      details: widget.prefs.get(UserPreferences.minimalistEpisodeDetails),
      episodesFocusNode: _episodesFocusNode,
      onVerticalNavigation: (isUp) {
        if (isUp) {
          widget.initialFocusNode?.requestFocus();
          return true;
        }
        return false;
      },
    );
  }
}
