import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get_it/get_it.dart';

import '../../../../data/models/aggregated_item.dart';
import '../../../../data/repositories/seerr_repository.dart';
import '../../../../data/services/plugin_sync_service.dart';
import '../../../../data/services/seerr/seerr_api_models.dart';
import '../../../../data/viewmodels/item_detail_view_model.dart';
import '../../../../preference/detail_section_layout.dart';
import '../../../../preference/user_preferences.dart';
import '../../../../util/platform_detection.dart';
import '../../../../util/seerr_credits.dart';
import '../../../widgets/fullscreen_backdrop_switcher.dart';
import '../../../widgets/navigation_layout.dart';
import '../detail_layout_metrics.dart';
import '../item_detail_screen.dart';
import 'chapters/nouveau_chapters_section.dart';
import 'collection/nouveau_collection_section.dart';
import 'details/nouveau_details_section.dart';
import 'discovery/nouveau_discovery_section.dart';
import 'episodes/nouveau_episodes_section.dart';
import 'extras/nouveau_extras_section.dart';
import 'books/nouveau_books_section.dart';
import 'hero/nouveau_hero.dart';
import 'hero/nouveau_track_summary.dart';
import 'nouveau_landscape_layout.dart';
import 'nouveau_portrait_layout.dart';
import 'people/nouveau_people_section.dart';
import 'person/nouveau_person_content.dart';
import 'person/nouveau_person_hero.dart';
import 'reviews/nouveau_reviews_section.dart';
import 'shared/nouveau_spacing.dart';

/// What the details section at the bottom of the page describes, when it is
/// not the page's own item.
typedef NouveauDetailsSource = ({
  ItemDetailViewModel viewModel,
  String? mediaSourceId,
});

/// The media sections [NouveauDetailContent] stacks under its hero. The
/// details section always comes last and is not part of the order.
enum NouveauSection {
  episodes,
  chapters,
  extras,
  collection,
  books,
  discovery,
  reviews,
  people;

  static const defaultOrder = [
    episodes,
    chapters,
    extras,
    collection,
    books,
    discovery,
    reviews,
    people,
  ];
}

class NouveauDetailContent extends StatefulWidget {
  final ItemDetailViewModel viewModel;
  final UserPreferences prefs;
  final ValueListenable<String?> backdropUrl;
  final String? selectedMediaSourceId;
  final ValueChanged<String?> onSelectedMediaSourceChanged;
  final ValueChanged<AggregatedItem>? onBackdropItemFocused;
  final FocusNode? initialFocusNode;
  final bool autoPlay;
  final void Function(Duration position)? onPlayFromChapter;
  final bool actionsExpanded;
  final ValueChanged<bool> onActionsExpandedChanged;

  /// The order the media sections stack in, top to bottom. Sections left
  /// out are not drawn. Defaults to [NouveauSection.defaultOrder].
  final List<NouveauSection> sectionOrder;

  /// Replaces the hero. It gets the key the page's focus chain reads, whose
  /// state must implement [NouveauHeaderFocus], and the callback that moves
  /// focus down into the first section.
  final Widget Function(GlobalKey key, bool Function() onNavigateDown)?
  headerBuilder;

  /// Points the details section at another item, like the one a header has
  /// picked. Null, or a null value, is the page's own item.
  final ValueListenable<NouveauDetailsSource?>? detailsFrom;

  /// How far down the landscape hero starts. Null keeps Nouveau's own inset.
  final double? heroTop;

  /// See [NouveauHero.showPlaybackProgress].
  final bool showPlaybackProgress;

  /// See [NouveauHero.trackSummary].
  final NouveauTrackSummaryPlace? trackSummary;

  /// See [NouveauHero.centeredOnPhone].
  final bool centeredOnPhone;

  /// See [NouveauHero.genresBelowLogo].
  final bool genresBelowLogo;

  /// See [NouveauHero.showEndTime].
  final bool showEndTime;

  const NouveauDetailContent({
    super.key,
    required this.viewModel,
    required this.prefs,
    required this.backdropUrl,
    required this.selectedMediaSourceId,
    required this.onSelectedMediaSourceChanged,
    this.onBackdropItemFocused,
    this.initialFocusNode,
    this.autoPlay = false,
    this.onPlayFromChapter,
    required this.actionsExpanded,
    required this.onActionsExpandedChanged,
    this.sectionOrder = NouveauSection.defaultOrder,
    this.headerBuilder,
    this.detailsFrom,
    this.heroTop,
    this.showPlaybackProgress = true,
    this.trackSummary,
    this.centeredOnPhone = false,
    this.genresBelowLogo = false,
    this.showEndTime = false,
  });

  @override
  State<NouveauDetailContent> createState() => NouveauDetailContentState();
}

class NouveauDetailContentState extends State<NouveauDetailContent> {
  late final ScrollController _scrollController = ScrollController();

  final GlobalKey<DetailActionButtonsState> _actionButtonsKey =
      GlobalKey<DetailActionButtonsState>();

  final GlobalKey _heroKey = GlobalKey();

  NouveauHeaderFocus? get _heroFocus =>
      _heroKey.currentState as NouveauHeaderFocus?;

  final GlobalKey<NouveauEpisodesSectionState> _episodesSectionKey =
      GlobalKey<NouveauEpisodesSectionState>();

  final GlobalKey<NouveauChaptersSectionState> _chaptersSectionKey =
      GlobalKey<NouveauChaptersSectionState>();

  final GlobalKey<NouveauCollectionSectionState> _collectionSectionKey =
      GlobalKey<NouveauCollectionSectionState>();

  final GlobalKey<NouveauBooksSectionState> _booksSectionKey =
      GlobalKey<NouveauBooksSectionState>();

  final GlobalKey<NouveauDiscoverySectionState> _discoverySectionKey =
      GlobalKey<NouveauDiscoverySectionState>();

  final GlobalKey<NouveauReviewsSectionState> _reviewsSectionKey =
      GlobalKey<NouveauReviewsSectionState>();

  final GlobalKey<NouveauPeopleSectionState> _peopleSectionKey =
      GlobalKey<NouveauPeopleSectionState>();

  final GlobalKey<NouveauExtrasSectionState> _extrasSectionKey =
      GlobalKey<NouveauExtrasSectionState>();

  final GlobalKey<NouveauDetailsSectionState> _detailsSectionKey =
      GlobalKey<NouveauDetailsSectionState>();

  final GlobalKey<NouveauPersonHeroState> _personHeroKey =
      GlobalKey<NouveauPersonHeroState>();

  final GlobalKey<NouveauPersonContentState> _personContentKey =
      GlobalKey<NouveauPersonContentState>();

  final GlobalKey _detailsRevealKey = GlobalKey();

  List<SeerrDiscoverItem>? _seerrAppearances;
  List<SeerrDiscoverItem>? _seerrCrewCredits;

  String? _seerrLoadedForItemId;
  String? _seerrLoadingForItemId;

  int _outerRevealRequest = 0;

  bool _personHeroParentFocusInProgress = false;

  // Read once per build, so the focus chain walks what was last drawn.
  late DetailSectionVisibility _visibility = DetailSectionVisibility.of(
    widget.prefs,
  );

  ItemDetailViewModel get _vm => widget.viewModel;

  bool _usePortraitLayout(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return size.height > size.width;
  }

  bool _isPhonePortrait(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return size.height > size.width && size.width < 600;
  }

  List<Map<String, dynamic>> get _visibleActors =>
      _visibility.shows(DetailSection.cast) ? _vm.actors : const [];

  List<Map<String, dynamic>> get _visibleDirectors =>
      _visibility.shows(DetailSection.crew) ? _vm.directors : const [];

  List<Map<String, dynamic>> get _visibleWriters =>
      _visibility.shows(DetailSection.crew) ? _vm.writers : const [];

  /// Whether a media section has anything left to draw once the hidden
  /// sections are taken out. Both the page and the focus chain ask this, so a
  /// hidden section can never be a Down target.
  bool _sectionVisible(GlobalKey key, AggregatedItem item) {
    return switch (key) {
      _ when key == _episodesSectionKey =>
        item.type == 'Series' || item.type == 'Season',
      _ when key == _booksSectionKey =>
        item.type == 'BookSeries',
      _ when key == _collectionSectionKey =>
        NouveauCollectionSection.shouldInclude(_vm, _visibility),
      _ when key == _chaptersSectionKey =>
        _visibility.shows(DetailSection.chapters) && item.chapters.isNotEmpty,
      _ when key == _extrasSectionKey =>
        _visibility.shows(DetailSection.extras) && _vm.extras.isNotEmpty,
      _ when key == _discoverySectionKey =>
        NouveauDiscoverySection.shouldInclude(_vm, _visibility),
      _ when key == _reviewsSectionKey =>
        _visibility.shows(DetailSection.reviews) && _vm.reviews.isNotEmpty,
      _ when key == _peopleSectionKey =>
        _visibleActors.isNotEmpty ||
            _visibleDirectors.isNotEmpty ||
            _visibleWriters.isNotEmpty,
      _ => false,
    };
  }

  List<GlobalKey> _focusableVerticalSections() {
    final sections = <GlobalKey>[];

    final heroState = _heroFocus;

    if (heroState != null &&
        (heroState.canFocusBottom || heroState.hasFocusWithin)) {
      sections.add(_heroKey);
    }

    final item = _vm.item;

    if (item == null) {
      return sections;
    }

    for (final key in _orderedMediaSectionKeys(item)) {
      if (_sectionCanFocus(key)) {
        sections.add(key);
      }
    }

    if (_detailsSectionKey.currentState?.canFocusTop ?? false) {
      sections.add(_detailsSectionKey);
    }

    return sections;
  }

  bool _sectionCanFocus(GlobalKey key) {
    return switch (key) {
      _ when key == _episodesSectionKey =>
        _episodesSectionKey.currentState?.canFocusTop ?? false,
      _ when key == _chaptersSectionKey =>
        _chaptersSectionKey.currentState?.canFocusTop ?? false,
      _ when key == _collectionSectionKey =>
        _collectionSectionKey.currentState?.canFocusTop ?? false,
      _ when key == _booksSectionKey =>
        _booksSectionKey.currentState?.canFocusTop ?? false,
      _ when key == _extrasSectionKey =>
        _extrasSectionKey.currentState?.canFocusTop ?? false,
      _ when key == _discoverySectionKey =>
        _discoverySectionKey.currentState?.canFocusTop ?? false,
      _ when key == _reviewsSectionKey =>
        _reviewsSectionKey.currentState?.canFocusTop ?? false,
      _ when key == _peopleSectionKey =>
        _peopleSectionKey.currentState?.canFocusTop ?? false,
      _ => false,
    };
  }

  bool _focusHeroBottom() {
    final hero = _heroFocus;

    if (hero == null || !hero.canFocusBottom) {
      return false;
    }

    final previousFocus = FocusManager.instance.primaryFocus;

    final moved = hero.focusBottom();

    if (!moved) {
      return false;
    }

    _scheduleOuterReveal(_heroKey);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }

      final currentHero = _heroFocus;

      if (currentHero == null || currentHero.hasFocusWithin) {
        return;
      }

      final currentFocus = FocusManager.instance.primaryFocus;

      if (currentFocus != null && !identical(currentFocus, previousFocus)) {
        return;
      }

      currentHero.focusBottom();
    });

    return true;
  }

  bool _focusCollectionTop() {
    final state = _collectionSectionKey.currentState;

    if (state == null) {
      return false;
    }

    final moved = state.focusTop();

    if (!moved) {
      return false;
    }

    final revealKey = state.topRevealKey;

    if (revealKey != null) {
      _scheduleOuterReveal(revealKey);
    }

    return true;
  }

  bool _focusCollectionBottom() {
    final state = _collectionSectionKey.currentState;

    if (state == null) {
      return false;
    }

    final moved = state.focusBottom();

    if (!moved) {
      return false;
    }

    final revealKey = state.bottomRevealKey;

    if (revealKey != null) {
      _scheduleOuterReveal(revealKey);
    }

    return true;
  }

  bool _focusDiscoveryTop() {
    final state = _discoverySectionKey.currentState;

    if (state == null) {
      return false;
    }

    final moved = state.focusTop();

    if (!moved) {
      return false;
    }

    final revealKey = state.topRevealKey;

    if (revealKey != null) {
      _scheduleOuterReveal(revealKey);
    }

    return true;
  }

  bool _focusDiscoveryBottom() {
    final state = _discoverySectionKey.currentState;

    if (state == null) {
      return false;
    }

    final moved = state.focusBottom();

    if (!moved) {
      return false;
    }

    final revealKey = state.bottomRevealKey;

    if (revealKey != null) {
      _scheduleOuterReveal(revealKey);
    }

    return true;
  }

  bool _focusDetailsTop() {
    final state = _detailsSectionKey.currentState;

    if (state == null) {
      return false;
    }

    final moved = state.focusTop();

    if (!moved) {
      return false;
    }

    _scheduleOuterReveal(_detailsRevealKey);

    return true;
  }

  bool _focusDetailsBottom() {
    final state = _detailsSectionKey.currentState;

    if (state == null) {
      return false;
    }

    final moved = state.focusBottom();

    if (!moved) {
      return false;
    }

    final revealKey = state.bottomRevealKey;

    if (revealKey != null) {
      _scheduleOuterReveal(revealKey);
    }

    return true;
  }

  bool _moveUp(GlobalKey current) {
    final sections = _focusableVerticalSections();

    final index = sections.indexOf(current);

    if (index < 0) {
      return false;
    }

    // Nothing above the first section, so hand off to the navbar. The hero is
    // not always focusable, which leaves a rail sitting at the top with no
    // other way back out of the page.
    if (index == 0) {
      return NavigationLayout.focusNavbar();
    }

    final target = sections[index - 1];

    if (target == _heroKey) {
      return _focusHeroBottom();
    }

    if (target == _discoverySectionKey) {
      return _focusDiscoveryBottom();
    }

    if (target == _collectionSectionKey) {
      return _focusCollectionBottom();
    }

    if (target == _booksSectionKey) {
      return _focusAndReveal(
        _booksSectionKey,
        () => _booksSectionKey.currentState?.focusTop() ?? false,
      );
    }

    if (target == _extrasSectionKey) {
      return _focusAndReveal(
        _extrasSectionKey,
        () => _extrasSectionKey.currentState?.focusTop() ?? false,
      );
    }

    if (target == _reviewsSectionKey) {
      return _focusAndReveal(
        _reviewsSectionKey,
        () => _reviewsSectionKey.currentState?.focusBottom() ?? false,
      );
    }

    if (target == _peopleSectionKey) {
      return _focusAndReveal(
        _peopleSectionKey,
        () => _peopleSectionKey.currentState?.focusTop() ?? false,
      );
    }

    if (target == _detailsSectionKey) {
      return _focusDetailsBottom();
    }

    if (target == _episodesSectionKey) {
      return _focusAndReveal(
        _episodesSectionKey,
        () => _episodesSectionKey.currentState?.focusBottom() ?? false,
      );
    }

    if (target == _chaptersSectionKey) {
      return _focusAndReveal(
        _chaptersSectionKey,
        () => _chaptersSectionKey.currentState?.focusTop() ?? false,
      );
    }

    return false;
  }

  bool _moveDown(GlobalKey current) {
    final sections = _focusableVerticalSections();

    final index = sections.indexOf(current);

    if (index == -1) {
      return false;
    }

    if (index >= sections.length - 1) {
      return true;
    }

    final target = sections[index + 1];

    if (target == _collectionSectionKey) {
      return _focusCollectionTop();
    }

    if (target == _booksSectionKey) {
      return _focusAndReveal(
        _booksSectionKey,
        () => _booksSectionKey.currentState?.focusTop() ?? false,
      );
    }

    if (target == _episodesSectionKey) {
      return _focusAndReveal(
        _episodesSectionKey,
        () => _episodesSectionKey.currentState?.focusTop() ?? false,
      );
    }

    if (target == _chaptersSectionKey) {
      return _focusAndReveal(
        _chaptersSectionKey,
        () => _chaptersSectionKey.currentState?.focusTop() ?? false,
      );
    }

    if (target == _reviewsSectionKey) {
      return _focusAndReveal(
        _reviewsSectionKey,
        () => _reviewsSectionKey.currentState?.focusTop() ?? false,
      );
    }

    if (target == _peopleSectionKey) {
      return _focusAndReveal(
        _peopleSectionKey,
        () => _peopleSectionKey.currentState?.focusTop() ?? false,
      );
    }

    if (target == _extrasSectionKey) {
      return _focusAndReveal(
        _extrasSectionKey,
        () => _extrasSectionKey.currentState?.focusTop() ?? false,
      );
    }

    if (target == _detailsSectionKey) {
      return _focusDetailsTop();
    }

    if (target == _discoverySectionKey) {
      return _focusDiscoveryTop();
    }

    return false;
  }

  bool _focusAndReveal(GlobalKey target, bool Function() focus) {
    final moved = focus();

    if (!moved) {
      return false;
    }

    _scheduleOuterReveal(target);

    return true;
  }

  bool _handleDetailsNavigateDown() {
    if (!_scrollController.hasClients) {
      return true;
    }

    final viewport = _scrollController.position.context.storageContext
        .findRenderObject();

    if (viewport is! RenderBox) {
      return true;
    }

    final position = _scrollController.position;

    final target = (position.pixels + viewport.size.height * 0.4).clamp(
      position.minScrollExtent,
      position.maxScrollExtent,
    );

    _outerRevealRequest++;

    _scrollController.animateTo(
      target,
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOut,
    );

    return true;
  }

  bool _handleDetailsNavigateUp() {
    if (!_scrollController.hasClients) {
      return _moveUp(_detailsSectionKey);
    }

    final position = _scrollController.position;

    final viewportObject = position.context.storageContext.findRenderObject();

    final anchor = _detailsRevealKey.currentContext?.findRenderObject();

    if (viewportObject is! RenderBox || anchor == null || !anchor.attached) {
      return _moveUp(_detailsSectionKey);
    }

    final viewport = RenderAbstractViewport.maybeOf(anchor);

    if (viewport == null) {
      return _moveUp(_detailsSectionKey);
    }

    final detailsEntry = viewport
        .getOffsetToReveal(anchor, 0)
        .offset
        .clamp(position.minScrollExtent, position.maxScrollExtent);

    if (position.pixels <= detailsEntry) {
      return _moveUp(_detailsSectionKey);
    }

    final target = (position.pixels - viewportObject.size.height * 0.4).clamp(
      position.minScrollExtent,
      detailsEntry,
    );

    _outerRevealRequest++;

    _scrollController.animateTo(
      target,
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOut,
    );

    return true;
  }

  void _scheduleOuterReveal(GlobalKey target) {
    final request = ++_outerRevealRequest;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || request != _outerRevealRequest) {
        return;
      }

      if (!_scrollController.hasClients) {
        return;
      }

      final position = _scrollController.position;

      final revealTarget = target == _episodesSectionKey
          ? _episodesSectionKey.currentState?.artworkRailAnchorKey ?? target
          : target;

      final destination = _outerRevealOffset(revealTarget, position);

      if (destination == null) {
        return;
      }

      _scrollController.animateTo(
        destination,
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
      );
    });
  }

  double? _outerRevealOffset(GlobalKey target, ScrollPosition position) {
    if (target == _heroKey) {
      return position.minScrollExtent;
    }

    final targetObject = target.currentContext?.findRenderObject();

    if (targetObject == null || !targetObject.attached) {
      return null;
    }

    final viewport = RenderAbstractViewport.maybeOf(targetObject);

    if (viewport == null) {
      return null;
    }

    final alignment = target == _detailsRevealKey ? 0.0 : 0.5;

    final revealed = viewport.getOffsetToReveal(targetObject, alignment);

    return revealed.offset.clamp(
      position.minScrollExtent,
      position.maxScrollExtent,
    );
  }

  bool restoreBackdropAfterResume() {
    if (_vm.item?.type != 'Series') {
      return false;
    }

    return _episodesSectionKey.currentState?.restoreSelectedSeasonBackdrop() ??
        false;
  }

  @override
  void initState() {
    super.initState();

    _vm.addListener(_onViewModelChanged);

    NavigationLayout.focusDetailsPlayButtonNotifier.value =
        widget.initialFocusNode;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }

      _ensureSeerrPersonCreditsLoaded();
    });
  }

  void _onViewModelChanged() {
    if (!mounted) {
      return;
    }

    _ensureSeerrPersonCreditsLoaded();

    setState(() {});
  }

  bool _focusPersonTabs() {
    final content = _personContentKey.currentState;

    final moved = content?.focusTop() ?? false;

    final target = content?.tabsRevealKey;

    if (moved && target != null) {
      _scheduleOuterReveal(target);
    }

    return moved;
  }

  bool _focusPersonRail() {
    final content = _personContentKey.currentState;

    final moved = content?.focusBottom() ?? false;

    final target = content?.activeRailRevealKey;

    if (moved && target != null) {
      _scheduleOuterReveal(target);
    }

    return moved;
  }

  bool _focusPersonHero() {
    final hero = _personHeroKey.currentState;

    if (hero == null || !hero.canFocusBottom) {
      return false;
    }

    _personHeroParentFocusInProgress = true;

    final moved = hero.focusBottom();

    _personHeroParentFocusInProgress = false;

    if (moved) {
      _scheduleOuterReveal(_personHeroKey);
    }

    return moved;
  }

  void _handleExternalPersonHeroFocusEntry() {
    if (_personHeroParentFocusInProgress) {
      return;
    }

    _scheduleOuterReveal(_personHeroKey);
  }

  EdgeInsets _nouveauLandscapeContentInsets() {
    final safePadding = MediaQuery.paddingOf(context);

    final size = MediaQuery.sizeOf(context);

    final scale = nouveauHeroScale(size);

    final heroTop =
        widget.heroTop ?? nouveauHeroTop(context, prefs: widget.prefs);

    final horizontalInset = nouveauHorizontalInset(size);

    final horizontalSafePadding = PlatformDetection.isTV
        ? EdgeInsets.zero
        : safePadding;

    return EdgeInsets.fromLTRB(
      horizontalInset + horizontalSafePadding.left,
      heroTop + safePadding.top,
      horizontalInset + horizontalSafePadding.right,
      (40.0 * scale).clamp(36.0, 44.0) + safePadding.bottom,
    );
  }

  EdgeInsets _nouveauPortraitHeroInsets() {
    final safePadding = MediaQuery.paddingOf(context);
    final size = MediaQuery.sizeOf(context);

    if (_isPhonePortrait(context)) {
      return EdgeInsets.fromLTRB(
        NouveauSpacing.mobileHorizontalInset + safePadding.left,
        safePadding.top + 80,
        NouveauSpacing.mobileHorizontalInset + safePadding.right,
        8,
      );
    }

    final horizontalInset = (size.width * 0.055).clamp(20.0, 28.0);

    return EdgeInsets.fromLTRB(
      horizontalInset + safePadding.left,
      safePadding.top + 20,
      horizontalInset + safePadding.right,
      24,
    );
  }

  EdgeInsets _nouveauSectionInsets() {
    final safePadding = MediaQuery.paddingOf(context);

    final size = MediaQuery.sizeOf(context);

    if (_usePortraitLayout(context)) {
      final horizontalInset = _isPhonePortrait(context)
          ? NouveauSpacing.mobileHorizontalInset
          : (size.width * 0.055).clamp(20.0, 28.0);

      return EdgeInsets.fromLTRB(
        horizontalInset + safePadding.left,
        0,
        horizontalInset + safePadding.right,
        0,
      );
    }

    return _nouveauLandscapeContentInsets();
  }

  Future<void> _ensureSeerrPersonCreditsLoaded() async {
    final item = _vm.item;

    if (item == null || item.type != 'Person') {
      return;
    }

    final itemId = item.id;

    if (_seerrLoadedForItemId == itemId || _seerrLoadingForItemId == itemId) {
      return;
    }

    final tmdbId = item.tmdbId;

    if (tmdbId == null || tmdbId.isEmpty) {
      _seerrLoadedForItemId = itemId;
      return;
    }

    if (!GetIt.instance<PluginSyncService>().seerrAvailable) {
      _seerrLoadedForItemId = itemId;
      return;
    }

    final personId = int.tryParse(tmdbId);

    if (personId == null) {
      _seerrLoadedForItemId = itemId;
      return;
    }

    _seerrLoadingForItemId = itemId;

    if (mounted) {
      setState(() {
        _seerrAppearances = null;
        _seerrCrewCredits = null;
      });
    }

    try {
      final repository = await GetIt.instance.getAsync<SeerrRepository>();

      await repository.ensureInitialized();

      final credits = await loadSeerrPersonCredits(repository, personId);

      if (!mounted || _vm.item?.id != itemId) {
        return;
      }

      setState(() {
        _seerrAppearances = credits.cast;
        _seerrCrewCredits = credits.crew;
        _seerrLoadedForItemId = itemId;
      });
    } catch (error) {
      debugPrint('Error loading nouveau Seerr person credits: $error');

      if (!mounted || _vm.item?.id != itemId) {
        return;
      }

      setState(() {
        _seerrAppearances = const [];
        _seerrCrewCredits = const [];
        _seerrLoadedForItemId = itemId;
      });
    } finally {
      if (_seerrLoadingForItemId == itemId) {
        _seerrLoadingForItemId = null;
      }
    }
  }

  @override
  void didUpdateWidget(covariant NouveauDetailContent oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (!identical(oldWidget.viewModel, widget.viewModel)) {
      oldWidget.viewModel.removeListener(_onViewModelChanged);

      widget.viewModel.addListener(_onViewModelChanged);
    }

    if (widget.initialFocusNode != oldWidget.initialFocusNode) {
      NavigationLayout.focusDetailsPlayButtonNotifier.value =
          widget.initialFocusNode;
    }

    final oldId = oldWidget.viewModel.item?.id;
    final newId = widget.viewModel.item?.id;

    if (oldId != newId) {
      _seerrAppearances = null;
      _seerrCrewCredits = null;

      _seerrLoadedForItemId = null;
      _seerrLoadingForItemId = null;

      _outerRevealRequest++;

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }

        if (_scrollController.hasClients) {
          _scrollController.jumpTo(_scrollController.position.minScrollExtent);
        }

        _ensureSeerrPersonCreditsLoaded();
      });
    }
  }

  @override
  void dispose() {
    if (NavigationLayout.focusDetailsPlayButtonNotifier.value ==
        widget.initialFocusNode) {
      NavigationLayout.focusDetailsPlayButtonNotifier.value = null;
    }

    _vm.removeListener(_onViewModelChanged);
    _scrollController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final item = _vm.item;

    if (item == null) {
      return const SizedBox.shrink();
    }

    _visibility = DetailSectionVisibility.of(widget.prefs);

    final size = MediaQuery.sizeOf(context);

    final usePortraitLayout = _usePortraitLayout(context);
    final isPhonePortrait = _isPhonePortrait(context);
    final isPerson = item.type == 'Person';

    final landscapeContentInsets = _nouveauLandscapeContentInsets();
    final portraitHeroInsets = _nouveauPortraitHeroInsets();
    final sectionInsets = _nouveauSectionInsets();

    final backdrop = RepaintBoundary(
      child: ValueListenableBuilder<String?>(
        valueListenable: widget.backdropUrl,
        builder: (context, backdropUrl, _) {
          return _buildBackdrop(context, backdropUrl, item);
        },
      ),
    );

    final hero = RepaintBoundary(
      child: isPerson
          ? NouveauPersonHero(
              key: _personHeroKey,
              item: item,
              viewModel: _vm,
              imageApi: _vm.imageApi,
              prefs: widget.prefs,
              visibility: _visibility,
              initialFocusNode: widget.initialFocusNode,
              onNavigateDown: _focusPersonTabs,
              onExternalFocusEntry: _handleExternalPersonHeroFocusEntry,
            )
          : widget.headerBuilder?.call(_heroKey, () => _moveDown(_heroKey)) ??
                NouveauHero(
              key: _heroKey,
              item: item,
              viewModel: _vm,
              actionButtonsKey: _actionButtonsKey,
              selectedMediaSourceId: widget.selectedMediaSourceId,
              onSelectedMediaSourceChanged: widget.onSelectedMediaSourceChanged,
              initialFocusNode: widget.initialFocusNode,
              autoPlay: widget.autoPlay,
              actionsExpanded: widget.actionsExpanded,
              onActionsExpandedChanged: widget.onActionsExpandedChanged,
              onNavigateDown: () => _moveDown(_heroKey),
              prefs: widget.prefs,
              visibility: _visibility,
              showPlaybackProgress: widget.showPlaybackProgress,
              trackSummary: widget.trackSummary,
              centeredOnPhone: widget.centeredOnPhone,
              genresBelowLogo: widget.genresBelowLogo,
              showEndTime: widget.showEndTime,
            ),
    );

    final sections = isPerson
        ? _buildPersonSections()
        : _buildMediaSections(context, item, sectionInsets);

    if (usePortraitLayout) {
      final heroMinHeight = nouveauHeroMinHeight(size);

      return NouveauPortraitLayout(
        backdrop: backdrop,
        hero: hero,
        sections: sections,
        scrollController: _scrollController,
        heroPadding: portraitHeroInsets,
        firstSectionPadding: isPerson
            ? EdgeInsets.fromLTRB(sectionInsets.left, 0, sectionInsets.right, 0)
            : EdgeInsets.zero,
        remainingSectionsPadding: isPerson
            ? EdgeInsets.fromLTRB(sectionInsets.left, 0, sectionInsets.right, 0)
            : EdgeInsets.zero,
        heroMinHeight: heroMinHeight,
        heroToSectionSpacing: isPhonePortrait
            ? NouveauSpacing.mobileHeroToSection
            : 48,
      );
    }

    final heroLayoutScale = nouveauHeroScale(size);

    return NouveauLandscapeLayout(
      backdrop: backdrop,
      hero: hero,
      sections: sections,
      scrollController: _scrollController,
      heroPadding: landscapeContentInsets,
      compactFirstFold: isPerson,
      compactHeroHeight: isPerson
          ? (380.0 * heroLayoutScale).clamp(340.0, 410.0)
          : (395.0 * heroLayoutScale).clamp(355.0, 425.0),
      compactHeroToSectionSpacing: isPerson ? 0 : NouveauSpacing.sectionGap,
      firstSectionPadding: isPerson
          ? EdgeInsets.fromLTRB(
              landscapeContentInsets.left,
              0,
              landscapeContentInsets.right,
              0,
            )
          : EdgeInsets.zero,
      remainingSectionsPadding: isPerson
          ? EdgeInsets.fromLTRB(
              landscapeContentInsets.left,
              0,
              landscapeContentInsets.right,
              0,
            )
          : EdgeInsets.zero,
    );
  }

  List<Widget> _buildPersonSections() {
    final seerrCrewCredits = _processedSeerrItems(
      _seerrCrewCredits,
      isCrew: true,
    );

    final seerrAppearances = _processedSeerrItems(
      _seerrAppearances,
      isCrew: false,
    );

    return [
      _NouveauSectionEntrance(
        delay: Duration.zero,
        child: NouveauPersonContent(
          key: _personContentKey,
          viewModel: _vm,
          prefs: widget.prefs,
          visibility: _visibility,
          seerrCrewCredits: seerrCrewCredits,
          seerrAppearances: seerrAppearances,
          onBackdropItemFocused: widget.onBackdropItemFocused,
          onNavigateUp: _focusPersonHero,
          onNavigateDown: _focusPersonRail,
          onRailNavigateUp: _focusPersonTabs,
        ),
      ),
    ];
  }

  List<Widget> _buildMediaSections(
    BuildContext context,
    AggregatedItem item,
    EdgeInsets contentInsets,
  ) {
    final sections = <Widget>[];

    final isPhonePortrait = _isPhonePortrait(context);

    final sectionGap = isPhonePortrait
        ? NouveauSpacing.mobileSectionGap
        : NouveauSpacing.sectionGap;

    final detailsSectionGap = isPhonePortrait
        ? NouveauSpacing.mobileDetailsSectionGap
        : NouveauSpacing.detailsSectionGap;

    void addSection(String name, Widget child) {
      final index = sections.length;

      sections.add(
        KeyedSubtree(
          key: ValueKey<String>('nouveau-section-$name'),
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              contentInsets.left,
              index == 0 ? 0 : sectionGap,
              contentInsets.right,
              0,
            ),
            child: _NouveauSectionEntrance(
              delay: Duration(milliseconds: index * 40),
              child: child,
            ),
          ),
        ),
      );
    }

    final sectionWidgets = <GlobalKey, Widget>{};

    if (_sectionVisible(_episodesSectionKey, item)) {
      sectionWidgets[_episodesSectionKey] = SizedBox(
        width: double.infinity,
        child: NouveauEpisodesSection(
          key: _episodesSectionKey,
          viewModel: _vm,
          prefs: widget.prefs,
          actionButtonsKey: _actionButtonsKey,
          onBackdropItemFocused: widget.onBackdropItemFocused,
          onNavigateUp: () => _moveUp(_episodesSectionKey),
          onNavigateDown: () => _moveDown(_episodesSectionKey),
        ),
      );
    }

    if (_sectionVisible(_collectionSectionKey, item)) {
      sectionWidgets[_collectionSectionKey] = _buildCollectionSection();
    }

    if (_sectionVisible(_booksSectionKey, item)) {
      sectionWidgets[_booksSectionKey] = _buildBooksSection();
    }

    if (_sectionVisible(_chaptersSectionKey, item)) {
      sectionWidgets[_chaptersSectionKey] = _buildChaptersSection(item);
    }

    if (_sectionVisible(_extrasSectionKey, item)) {
      sectionWidgets[_extrasSectionKey] = _buildExtrasSection();
    }

    if (_sectionVisible(_discoverySectionKey, item)) {
      sectionWidgets[_discoverySectionKey] = _buildDiscoverySection();
    }

    if (_sectionVisible(_reviewsSectionKey, item)) {
      sectionWidgets[_reviewsSectionKey] = _buildReviewsSection();
    }

    if (_sectionVisible(_peopleSectionKey, item)) {
      sectionWidgets[_peopleSectionKey] = _buildCastCrewSection(item);
    }

    for (final key in _orderedMediaSectionKeys(item)) {
      final child = sectionWidgets[key];

      if (child != null) {
        addSection(_sectionName(key), child);
      }
    }

    final detailsIndex = sections.length;

    sections.add(
      KeyedSubtree(
        key: const ValueKey<String>('nouveau-section-details'),
        child: Padding(
          padding: EdgeInsets.only(
            top: sections.isEmpty ? 0 : detailsSectionGap,
          ),
          child: _NouveauSectionEntrance(
            delay: Duration(milliseconds: detailsIndex * 40),
            child: KeyedSubtree(
              key: _detailsRevealKey,
              child: _buildDetailsSection(item, contentInsets),
            ),
          ),
        ),
      ),
    );

    return sections;
  }

  List<GlobalKey> _orderedMediaSectionKeys(AggregatedItem item) {
    return <GlobalKey>[
      for (final section in widget.sectionOrder)
        switch (section) {
          NouveauSection.episodes => _episodesSectionKey,
          NouveauSection.chapters => _chaptersSectionKey,
          NouveauSection.extras => _extrasSectionKey,
          NouveauSection.collection => _collectionSectionKey,
          NouveauSection.books => _booksSectionKey,
          NouveauSection.discovery => _discoverySectionKey,
          NouveauSection.reviews => _reviewsSectionKey,
          NouveauSection.people => _peopleSectionKey,
        },
    ].where((key) => _sectionVisible(key, item)).toList();
  }

  String _sectionName(GlobalKey key) {
    if (key == _episodesSectionKey) {
      return 'episodes';
    }

    if (key == _collectionSectionKey) {
      return 'collection';
    }

    if (key == _booksSectionKey) {
      return 'books';
    }

    if (key == _chaptersSectionKey) {
      return 'chapters';
    }

    if (key == _extrasSectionKey) {
      return 'extras';
    }

    if (key == _discoverySectionKey) {
      return 'discovery';
    }

    if (key == _reviewsSectionKey) {
      return 'reviews';
    }

    return 'people';
  }

  List<SeerrDiscoverItem> _processedSeerrItems(
    List<SeerrDiscoverItem>? items, {
    required bool isCrew,
  }) {
    if (items == null || items.isEmpty) {
      return const [];
    }

    final grouped = _groupSeerrItems(items, isCrew: isCrew);

    return _sortSeerrItems(grouped);
  }

  List<SeerrDiscoverItem> _groupSeerrItems(
    List<SeerrDiscoverItem> items, {
    required bool isCrew,
  }) {
    if (!widget.prefs.get(UserPreferences.personPageGroupItems)) {
      return List<SeerrDiscoverItem>.from(items);
    }

    return groupSeerrCredits(items, isCrew: isCrew);
  }

  List<SeerrDiscoverItem> _sortSeerrItems(List<SeerrDiscoverItem> items) =>
      sortSeerrCredits(
        items,
        widget.prefs.get(UserPreferences.personPageSortOption),
      );

  Widget _buildBackdrop(
    BuildContext context,
    String? backdropUrl,
    AggregatedItem item,
  ) {
    final base = Theme.of(context).scaffoldBackgroundColor;

    final portrait = _usePortraitLayout(context);

    final backgroundAmount = widget.prefs
        .get(UserPreferences.detailsBackgroundBlurAmount)
        .toDouble()
        .clamp(0.0, 25.0)
        .toDouble();

    final opacityFactor = backgroundAmount / 25.0;

    final maxAlpha = item.type == 'Person' ? 0.40 : 0.80;

    final overlayAlpha = opacityFactor * maxAlpha;

    final gradientScale = 0.3 + 0.7 * opacityFactor;

    double scaledAlpha(double alpha) {
      return (alpha * gradientScale).clamp(0.0, 1.0).toDouble();
    }

    return Stack(
      fit: StackFit.expand,
      children: [
        ColoredBox(color: base),

        DetailBackdropFit(
          prefs: widget.prefs,
          child: FullscreenBackdropSwitcher(
            imageUrl: backdropUrl != null && backdropUrl.isNotEmpty
                ? backdropUrl
                : null,
            duration: const Duration(milliseconds: 350),
            alignment: portrait ? Alignment.topCenter : Alignment.centerRight,
            fadeInDuration: Duration.zero,
          ),
        ),

        ColoredBox(color: Colors.black.withValues(alpha: overlayAlpha)),

        if (!portrait)
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  base.withValues(alpha: scaledAlpha(0.96)),
                  base.withValues(alpha: scaledAlpha(0.86)),
                  base.withValues(alpha: scaledAlpha(0.58)),
                  base.withValues(alpha: scaledAlpha(0.22)),
                  Colors.transparent,
                ],
                stops: const [0.0, 0.18, 0.38, 0.60, 0.82],
              ),
            ),
          ),

        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: portrait
                  ? [
                      base.withValues(alpha: scaledAlpha(1.0)),
                      base.withValues(alpha: scaledAlpha(0.96)),
                      base.withValues(alpha: scaledAlpha(0.76)),
                      base.withValues(alpha: scaledAlpha(0.30)),
                      Colors.transparent,
                    ]
                  : [
                      base.withValues(alpha: scaledAlpha(1.0)),
                      base.withValues(alpha: scaledAlpha(0.96)),
                      base.withValues(alpha: scaledAlpha(0.78)),
                      base.withValues(alpha: scaledAlpha(0.48)),
                      base.withValues(alpha: scaledAlpha(0.18)),
                      Colors.transparent,
                    ],
              stops: portrait
                  ? const [0.00, 0.20, 0.43, 0.68, 0.88]
                  : const [0.00, 0.18, 0.38, 0.58, 0.76, 0.94],
            ),
          ),
        ),

        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withValues(
                  alpha: scaledAlpha(portrait ? 0.20 : 0.28),
                ),
                Colors.black.withValues(
                  alpha: scaledAlpha(portrait ? 0.04 : 0.08),
                ),
                Colors.transparent,
              ],
              stops: const [0.0, 0.18, 0.42],
            ),
          ),
        ),

        if (!portrait)
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0.30, -0.10),
                radius: 1.15,
                colors: [
                  Colors.transparent,
                  Colors.transparent,
                  Colors.black.withValues(alpha: scaledAlpha(0.12)),
                  Colors.black.withValues(alpha: scaledAlpha(0.30)),
                ],
                stops: const [0.00, 0.58, 0.82, 1.00],
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildCollectionSection() {
    return NouveauCollectionSection(
      key: _collectionSectionKey,
      viewModel: _vm,
      prefs: widget.prefs,
      visibility: _visibility,
      actionButtonsKey: _actionButtonsKey,
      onNavigateUp: () => _moveUp(_collectionSectionKey),
      onNavigateDown: () => _moveDown(_collectionSectionKey),
      onRevealRequested: _scheduleOuterReveal,
    );
  }

  Widget _buildBooksSection() {
    return NouveauBooksSection(
      key: _booksSectionKey,
      items: _vm.seriesBooks,
      imageApi: _vm.imageApi,
      prefs: widget.prefs,
      onNavigateUp: () => _moveUp(_booksSectionKey),
      onNavigateDown: () => _moveDown(_booksSectionKey),
    );
  }

  Widget _buildExtrasSection() {
    return NouveauExtrasSection(
      key: _extrasSectionKey,
      items: _vm.extras,
      imageApi: _vm.imageApi,
      prefs: widget.prefs,
      onNavigateUp: () => _moveUp(_extrasSectionKey),
      onNavigateDown: () => _moveDown(_extrasSectionKey),
    );
  }

  Widget _buildChaptersSection(AggregatedItem item) {
    return NouveauChaptersSection(
      key: _chaptersSectionKey,
      item: item,
      imageApi: _vm.imageApi,
      onPlayFromChapter: widget.onPlayFromChapter ?? (_) {},
      onNavigateUp: () => _moveUp(_chaptersSectionKey),
      onNavigateDown: () => _moveDown(_chaptersSectionKey),
    );
  }

  Widget _buildDiscoverySection() {
    return NouveauDiscoverySection(
      key: _discoverySectionKey,
      viewModel: _vm,
      prefs: widget.prefs,
      visibility: _visibility,
      onNavigateUp: () => _moveUp(_discoverySectionKey),
      onNavigateDown: () => _moveDown(_discoverySectionKey),
      onRevealRequested: _scheduleOuterReveal,
    );
  }

  Widget _buildReviewsSection() {
    return NouveauReviewsSection(
      key: _reviewsSectionKey,
      reviews: _vm.reviews,
      prefs: widget.prefs,
      onNavigateUp: () => _moveUp(_reviewsSectionKey),
      onNavigateDown: () => _moveDown(_reviewsSectionKey),
    );
  }

  Widget _buildCastCrewSection(AggregatedItem item) {
    return NouveauPeopleSection(
      key: _peopleSectionKey,
      actors: _visibleActors,
      directors: _visibleDirectors,
      writers: _visibleWriters,
      imageApi: _vm.imageApi,
      serverId: item.serverId,
      onNavigateUp: () => _moveUp(_peopleSectionKey),
      onNavigateDown: () => _moveDown(_peopleSectionKey),
    );
  }

  Widget _buildDetailsSection(AggregatedItem item, EdgeInsets contentInsets) {
    final detailsFrom = widget.detailsFrom;

    if (detailsFrom == null) {
      return _detailsSectionFor(
        _vm,
        item,
        widget.selectedMediaSourceId,
        contentInsets,
      );
    }

    return ValueListenableBuilder<NouveauDetailsSource?>(
      valueListenable: detailsFrom,
      builder: (context, source, _) {
        final vm = source?.viewModel ?? _vm;

        return ListenableBuilder(
          listenable: vm,
          builder: (context, _) => _detailsSectionFor(
            vm,
            vm.item ?? item,
            source == null
                ? widget.selectedMediaSourceId
                : source.mediaSourceId,
            contentInsets,
          ),
        );
      },
    );
  }

  Widget _detailsSectionFor(
    ItemDetailViewModel vm,
    AggregatedItem item,
    String? mediaSourceId,
    EdgeInsets contentInsets,
  ) {
    return NouveauDetailsSection(
      key: _detailsSectionKey,
      item: item,
      viewModel: vm,
      visibility: _visibility,
      contentInsets: contentInsets,
      selectedMediaSource: selectedMediaSourceForItem(item, mediaSourceId),
      onNavigateUp: _handleDetailsNavigateUp,
      onNavigateDown: _handleDetailsNavigateDown,
    );
  }
}

class _NouveauSectionEntrance extends StatefulWidget {
  final Widget child;
  final Duration delay;

  const _NouveauSectionEntrance({required this.child, required this.delay});

  @override
  State<_NouveauSectionEntrance> createState() =>
      _NouveauSectionEntranceState();
}

class _NouveauSectionEntranceState extends State<_NouveauSectionEntrance>
    with SingleTickerProviderStateMixin {
  static const Duration _duration = Duration(milliseconds: 240);

  late final AnimationController _controller;

  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;

  Timer? _delayTimer;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: _duration);

    final animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );

    _opacity = animation;

    _slide = Tween<Offset>(
      begin: const Offset(0, 0.025),
      end: Offset.zero,
    ).animate(animation);

    if (widget.delay == Duration.zero) {
      _controller.forward();
    } else {
      _delayTimer = Timer(widget.delay, () {
        if (!mounted) {
          return;
        }

        _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}
