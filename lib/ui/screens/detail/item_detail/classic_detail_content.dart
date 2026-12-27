part of '../item_detail_screen.dart';

/// Silo's requests have no people, so there the person's name is searched
/// instead.
void _openRequestsForPerson(BuildContext context, AggregatedItem item) {
  final client =
      GetIt.instance<MediaServerClientFactory>().getClientIfExists(
        item.serverId,
      ) ??
      GetIt.instance<MediaServerClient>();
  context.push(
    client.serverType == ServerType.silo
        ? Destinations.searchRequestsWith(item.name)
        : Destinations.seerrPerson(item.tmdbId!),
  );
}

/// A collection's titles as Classic shows them, in the rows of
/// [collectionGroups] but each by release date.
List<(String, String, List<AggregatedItem>)> _releaseOrderGroups(
  ItemDetailViewModel vm,
  UserPreferences prefs,
  AppLocalizations l10n,
) {
  // Parsed once for each title, as this runs on every tap while selecting.
  final released = Map<AggregatedItem, DateTime?>.identity();
  DateTime? releaseOf(AggregatedItem item) => released.putIfAbsent(
    item,
    () =>
        item.premiereDate ??
        (item.productionYear != null ? DateTime(item.productionYear!) : null),
  );
  int releaseSort(AggregatedItem a, AggregatedItem b) {
    final aDate = releaseOf(a);
    final bDate = releaseOf(b);
    if (aDate == null && bDate == null) {
      return a.name.toLowerCase().compareTo(b.name.toLowerCase());
    }
    if (aDate == null) return 1;
    if (bDate == null) return -1;
    final byDate = aDate.compareTo(bDate);
    if (byDate != 0) return byDate;
    return a.name.toLowerCase().compareTo(b.name.toLowerCase());
  }

  final showMissing = vm.showsMissingCollectionItems(prefs);
  List<AggregatedItem> row(String type) {
    final library = vm.collectionItems.where((i) => i.type == type).toList()
      ..sort(releaseSort);
    return showMissing
        ? mergeMissingByReleaseOrder(
            library,
            vm.missingCollectionItems.where((i) => i.type == type).toList(),
          )
        : library;
  }

  final movies = row('Movie');
  final series = row('Series');
  final other =
      vm.collectionItems
          .where((i) => i.type != 'Movie' && i.type != 'Series')
          .toList()
        ..sort(releaseSort);
  return [
    if (movies.isNotEmpty) ('Movies', l10n.movies, movies),
    if (series.isNotEmpty) ('Series', l10n.series, series),
    if (other.isNotEmpty) ('Other', l10n.other, other),
  ];
}

class _DetailContent extends StatefulWidget {
  final ItemDetailViewModel viewModel;
  final UserPreferences prefs;
  final ValueListenable<String?> backdropUrl;
  final String? selectedMediaSourceId;
  final ValueChanged<String?> onSelectedMediaSourceChanged;
  final ValueChanged<AggregatedItem>? onBackdropItemFocused;
  final FocusNode? initialFocusNode;
  final bool autoPlay;
  final ValueChanged<bool>? onToggleNavbar;

  const _DetailContent({
    required this.viewModel,
    required this.prefs,
    required this.backdropUrl,
    this.selectedMediaSourceId,
    required this.onSelectedMediaSourceChanged,
    this.onBackdropItemFocused,
    this.initialFocusNode,
    this.autoPlay = false,
    this.onToggleNavbar,
  });

  @override
  State<_DetailContent> createState() => _DetailContentState();
}

class _DetailContentState extends State<_DetailContent>
    with CollectionPage<_DetailContent> {
  late ScrollController _scrollController;
  late FocusNode _contentFocusNode;
  final Map<String, FocusNode> _sectionFocusNodes = <String, FocusNode>{};

  /// The last target this screen put on the shared toolbar notifier, so it
  /// only releases one it still owns. A screen underneath may have reclaimed
  /// it while this one was covered.
  FocusNode? _publishedNavbarTarget;
  final Map<FocusNode, ScrollController> _sectionScrollControllers =
      <FocusNode, ScrollController>{};

  /// Where a row rests when focus enters or leaves it, for a row that doesn't
  /// start at its first item. An episode's season row starts on that episode.
  final Map<FocusNode, double> _sectionRestOffsets = <FocusNode, double>{};

  /// The episode whose season row has been scrolled to it, so that happens
  /// once per episode rather than on every rebuild.
  String? _episodesRowPlacedFor;
  final Set<FocusNode> _pendingSectionFocusRetries = <FocusNode>{};

  /// Whether a collection's page has shown its crew. That can leave with the
  /// titles taken out, and the focus point a page without crew opens on would
  /// then take the focus from wherever it is.
  bool _collectionHadCrew = false;
  final FocusNode _firstChapterFocusNode = FocusNode(
    debugLabel: 'detailFirstChapter',
  );
  final FocusNode _firstFeatureFocusNode = FocusNode(
    debugLabel: 'detailFirstFeature',
  );
  final FocusNode _albumPlayFocusNode = FocusNode(
    debugLabel: 'albumPlayButton',
  );
  final Map<String, FocusNode> _trackFocusNodes = <String, FocusNode>{};
  final Map<String, FocusNode> _featureFocusNodes = <String, FocusNode>{};

  FocusNode get _albumPlayButtonNode =>
      widget.initialFocusNode ?? _albumPlayFocusNode;

  FocusNode _featureFocusNodeFor(String categoryKey) {
    return _featureFocusNodes.putIfAbsent(
      categoryKey,
      () => FocusNode(debugLabel: 'detailFeatureRow_$categoryKey'),
    );
  }

  FocusNode _getTrackFocusNode(String trackId) {
    return _trackFocusNodes.putIfAbsent(
      trackId,
      () => FocusNode(debugLabel: 'track-$trackId'),
    );
  }

  final FocusNode _nextEpisodeFocusNode = FocusNode(
    debugLabel: 'detailNextEpisode',
  );
  final FocusNode _seriesNextUpFocusNode = FocusNode(
    debugLabel: 'detailSeriesNextUp',
  );
  LibrarySortBy _playlistSortBy = LibrarySortBy.playlistOrder;
  SortDirection _playlistSortDirection = SortDirection.ascending;
  PlayedStatusFilter _playlistPlayedFilter = PlayedStatusFilter.all;
  bool _playlistFavoriteFilter = false;
  String? _playlistMediaTypeFilter;
  int? _playlistRandomSeed;
  final FocusNode _playlistSortFocusNode = FocusNode(
    debugLabel: 'playlistSortPill',
  );
  final FocusNode _playlistFilterFocusNode = FocusNode(
    debugLabel: 'playlistFilterPill',
  );
  final FocusNode _playlistClearFiltersFocusNode = FocusNode(
    debugLabel: 'playlistClearFiltersButton',
  );
  String? _tvAlbumPlayFocusAppliedForItemId;
  ItemDetailViewModel get viewModel => widget.viewModel;
  UserPreferences get prefs => widget.prefs;
  String? get selectedMediaSourceId => widget.selectedMediaSourceId;
  ValueChanged<String?> get onSelectedMediaSourceChanged =>
      widget.onSelectedMediaSourceChanged;
  ValueChanged<AggregatedItem>? get onBackdropItemFocused =>
      widget.onBackdropItemFocused;
  FocusNode? get initialFocusNode => widget.initialFocusNode;

  @override
  ItemDetailViewModel get pageViewModel => widget.viewModel;

  @override
  ScrollController get pageScroll => _scrollController;

  /// Without a card left it's Play, which isn't the node the page opens on.
  @override
  bool focusLastCard() =>
      super.focusLastCard() ||
      _requestSectionFocus(_sectionFocusNode('detailBoxSetActionButtons')) ==
          KeyEventResult.handled;

  FocusNode _sectionFocusNode(String debugLabel) {
    return _sectionFocusNodes.putIfAbsent(
      debugLabel,
      () => FocusNode(debugLabel: debugLabel),
    );
  }

  ScrollController _trackSectionScrollController(
    FocusNode? focusNode,
    ScrollController controller,
  ) {
    if (focusNode != null) {
      _sectionScrollControllers[focusNode] = controller;
    }
    return controller;
  }

  /// Returns whether the row was there to move.
  bool _resetSectionHorizontalOffset(FocusNode? sectionFocusNode) {
    if (sectionFocusNode == null) {
      return false;
    }
    final controller = _sectionScrollControllers[sectionFocusNode];
    if (controller == null || !controller.hasClients) {
      return false;
    }
    forgetRowCard(sectionFocusNode);
    final position = controller.position;
    final restOffset =
        (position.minScrollExtent +
                (_sectionRestOffsets[sectionFocusNode] ?? 0))
            .clamp(position.minScrollExtent, position.maxScrollExtent);
    if (controller.offset != restOffset) {
      controller.jumpTo(restOffset);
    }
    return true;
  }

  bool _isLaidOutFocusNode(FocusNode target) {
    if (!target.canRequestFocus) {
      return false;
    }
    final context = target.context;
    if (context == null) {
      return false;
    }
    final renderObject = context.findRenderObject();
    return renderObject is RenderBox &&
        renderObject.attached &&
        renderObject.hasSize;
  }

  bool _shouldSkipSectionEnsureVisible(FocusNode target) {
    if (widget.viewModel.item?.type != 'Person') {
      return false;
    }
    final favoriteFocusNode =
        widget.initialFocusNode ?? _sectionFocusNodes['detailPersonFavorite'];
    final displayFocusNode = _sectionFocusNodes['detailPersonDisplayButton'];
    final seerrFocusNode = _sectionFocusNodes['detailPersonSeerrButton'];
    if (target == favoriteFocusNode ||
        target == displayFocusNode ||
        target == seerrFocusNode) {
      return true;
    }
    return target.context
            ?.findAncestorWidgetOfExactType<ExpandableBiography>() !=
        null;
  }

  bool _tryFocusNavbar() {
    // The selection bar takes its place, wherever the page is scrolled to.
    if (pageSelection?.focusBar() ?? false) return true;
    _scrollMainToTop();

    final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
    if (focusNavbar != null) {
      focusNavbar();
      return true;
    }
    return false;
  }

  bool _tryFocusSidebar() {
    if (selecting) return false;
    if (prefs.get(UserPreferences.navbarPosition) != NavbarPosition.left) {
      return false;
    }
    final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
    if (focusNavbar != null) {
      focusNavbar();
      return true;
    }
    return FocusScope.of(context).previousFocus();
  }

  FocusNode? _headerOverviewFocusNode(AggregatedItem item) {
    if (detailOverview(item, prefs, isSeerr: viewModel.isSeerrOnly) == null) {
      return null;
    }
    if (item.type == 'Person' ||
        item.type == 'MusicArtist' ||
        item.type == 'MusicAlbum' ||
        item.type == 'Playlist' ||
        _isReadableBookItem(item)) {
      return null;
    }
    return _sectionFocusNode('detailHeaderOverview');
  }

  Future<void> _ensureSectionVisible(
    BuildContext context, {
    double alignment = 0.2,
  }) {
    return Scrollable.ensureVisible(
      context,
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
      alignment: alignment,
      alignmentPolicy: ScrollPositionAlignmentPolicy.explicit,
    );
  }

  double _sectionFocusAlignment(FocusNode target) {
    final primaryContext = FocusManager.instance.primaryFocus?.context;
    final fromActionButtons =
        primaryContext?.findAncestorWidgetOfExactType<DetailActionButtons>() !=
        null;
    if (!fromActionButtons) {
      return 0.2;
    }

    final targetInHeader =
        target.debugLabel == 'detailHeaderOverview' ||
        target.context?.findAncestorWidgetOfExactType<_HeaderSection>() != null;
    return targetInHeader ? 0.2 : 0.42;
  }

  BuildContext? _sectionContainerContext(FocusNode target) {
    final controller = _sectionScrollControllers[target];
    if (controller == null || !controller.hasClients) {
      return null;
    }
    return controller.position.context.storageContext;
  }

  void _scrollMainToTop() {
    if (_scrollController.hasClients) {
      _animateScrollToTop(_scrollController.position);
    }
  }

  bool _isActionButtonTarget(FocusNode target) =>
      target == widget.initialFocusNode ||
      target.debugLabel == 'detailActionButtons' ||
      target.debugLabel == 'detailBoxSetActionButtons';

  void _focusSectionTarget(FocusNode target, {double alignment = 0.2}) {
    target.requestFocus();
    if (_isActionButtonTarget(target)) {
      _scrollMainToTop();
    } else {
      final context = target.context;
      if (context != null && !_shouldSkipSectionEnsureVisible(target)) {
        unawaited(_ensureSectionVisible(context, alignment: alignment));
      }
    }
  }

  void _scheduleSingleSectionFocusRetry(
    FocusNode target, {
    double alignment = 0.2,
  }) {
    if (!_pendingSectionFocusRetries.add(target)) {
      return;
    }

    if (_isActionButtonTarget(target)) {
      _scrollMainToTop();
    } else {
      final sectionContext = _sectionContainerContext(target);
      if (sectionContext != null && !_shouldSkipSectionEnsureVisible(target)) {
        unawaited(_ensureSectionVisible(sectionContext, alignment: alignment));
      }
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _pendingSectionFocusRetries.remove(target);
      if (!mounted || !_isLaidOutFocusNode(target)) {
        return;
      }
      _focusSectionTarget(target, alignment: alignment);
    });
  }

  KeyEventResult _requestSectionFocus(FocusNode? target) {
    if (target == null) {
      return KeyEventResult.ignored;
    }

    final card = entryFor(target);
    if (card != target) {
      card.requestFocus();
      // The row rather than the card, so it isn't pulled sideways.
      unawaited(
        _ensureSectionVisible(Scrollable.of(card.context!).context),
      );
      return KeyEventResult.handled;
    }

    final alignment = _sectionFocusAlignment(target);

    if (!target.canRequestFocus) {
      return KeyEventResult.ignored;
    }

    _resetSectionHorizontalOffset(target);

    if (_isLaidOutFocusNode(target)) {
      _focusSectionTarget(target, alignment: alignment);
      return KeyEventResult.handled;
    }

    _scheduleSingleSectionFocusRetry(target, alignment: alignment);
    // A row resting past its start can need a frame to build the card it was
    // just moved to. The press is spoken for meanwhile, so the default
    // traversal doesn't send focus somewhere else first.
    return _sectionRestOffsets.containsKey(target)
        ? KeyEventResult.handled
        : KeyEventResult.ignored;
  }

  KeyEventResult Function(int index, KeyEvent event)? _buildVerticalRowHandler({
    FocusNode? sourceFocusNode,
    FocusNode? upTarget,
    FocusNode? downTarget,
    FocusNode? leftTarget,
    int? itemCount,
    bool consumeDownWhenNoTarget = false,
  }) {
    final hasBoundaryGuards = itemCount != null && itemCount > 0;
    if (!PlatformDetection.isTV ||
        (upTarget == null &&
            downTarget == null &&
            leftTarget == null &&
            !hasBoundaryGuards)) {
      return null;
    }

    final favoriteFocusNode =
        widget.initialFocusNode ?? _sectionFocusNode('detailPersonFavorite');

    return (index, event) {
      if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
        return KeyEventResult.ignored;
      }
      if (hasBoundaryGuards &&
          event.logicalKey == LogicalKeyboardKey.arrowLeft &&
          index <= 0) {
        if (event is KeyDownEvent) {
          if (leftTarget != null) {
            _requestSectionFocus(leftTarget);
            return KeyEventResult.handled;
          }
          _tryFocusSidebar();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      }
      if (hasBoundaryGuards &&
          event.logicalKey == LogicalKeyboardKey.arrowRight &&
          index >= itemCount - 1) {
        return KeyEventResult.handled;
      }
      if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
        _resetSectionHorizontalOffset(sourceFocusNode);
        if (upTarget != null) {
          final displayFocusNode =
              _sectionFocusNodes['detailPersonDisplayButton'];
          final seerrFocusNode = _sectionFocusNodes['detailPersonSeerrButton'];
          if (upTarget == favoriteFocusNode ||
              upTarget == displayFocusNode ||
              upTarget == seerrFocusNode) {
            _scrollMainToTop();
          }
          _requestSectionFocus(upTarget);
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      }
      if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
        _resetSectionHorizontalOffset(sourceFocusNode);
        if (downTarget != null) {
          _requestSectionFocus(downTarget);
          return KeyEventResult.handled;
        }
        if (consumeDownWhenNoTarget) {
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      }
      return KeyEventResult.ignored;
    };
  }

  @override
  void initState() {
    super.initState();
    _scrollController = WheelScrollController();
    _contentFocusNode = FocusNode(
      debugLabel: 'detailContent',
      canRequestFocus: false,
      skipTraversal: true,
    );
    widget.prefs.addListener(_onPrefsChanged);
  }

  void _onPrefsChanged() {
    if (mounted) setState(() {});
  }

  @override
  void didUpdateWidget(covariant _DetailContent oldWidget) {
    super.didUpdateWidget(oldWidget);
    final newId = widget.viewModel.item?.id;
    final oldId = oldWidget.viewModel.item?.id;
    if (newId != oldId) {
      _tvAlbumPlayFocusAppliedForItemId = null;
      _sectionScrollControllers.clear();
      _pendingSectionFocusRetries.clear();
      _playlistSortBy = LibrarySortBy.playlistOrder;
      _playlistSortDirection = SortDirection.ascending;
      _playlistPlayedFilter = PlayedStatusFilter.all;
      _playlistFavoriteFilter = false;
      _playlistMediaTypeFilter = null;
      _playlistRandomSeed = null;
    }
  }

  void _ensureTvAlbumPlayFocus(AggregatedItem item) {
    if (PlatformDetection.useMobileUi) return;
    if (item.type != 'MusicAlbum' && item.type != 'Playlist') return;
    if (_tvAlbumPlayFocusAppliedForItemId == item.id) return;
    _tryRequestTvAlbumPlayFocus(item.id, 0);
  }

  void _tryRequestTvAlbumPlayFocus(String itemId, int attempt) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (!canClaimInitialFocus(context)) return;
      if (_tvAlbumPlayFocusAppliedForItemId == itemId) return;
      final node = _albumPlayButtonNode;
      if (node.context != null && node.canRequestFocus) {
        node.requestFocus();
        if (node.hasFocus) {
          _tvAlbumPlayFocusAppliedForItemId = itemId;
          return;
        }
      }
      if (attempt + 1 >= 60) return;
      Future<void>.delayed(const Duration(milliseconds: 50), () {
        if (!mounted) return;
        _tryRequestTvAlbumPlayFocus(itemId, attempt + 1);
      });
    });
  }

  @override
  void dispose() {
    widget.prefs.removeListener(_onPrefsChanged);
    _scrollController.dispose();
    _contentFocusNode.dispose();
    for (final node in _sectionFocusNodes.values) {
      node.dispose();
    }
    _sectionFocusNodes.clear();
    _sectionScrollControllers.clear();
    _pendingSectionFocusRetries.clear();
    _firstChapterFocusNode.dispose();
    _firstFeatureFocusNode.dispose();
    _albumPlayFocusNode.dispose();
    _playlistSortFocusNode.dispose();
    _playlistFilterFocusNode.dispose();
    _playlistClearFiltersFocusNode.dispose();
    for (final node in _trackFocusNodes.values) {
      node.dispose();
    }
    _trackFocusNodes.clear();
    for (final node in _featureFocusNodes.values) {
      node.dispose();
    }
    _featureFocusNodes.clear();
    _nextEpisodeFocusNode.dispose();
    _seriesNextUpFocusNode.dispose();
    if (NavigationLayout.focusDetailsPlayButtonNotifier.value ==
        _publishedNavbarTarget) {
      NavigationLayout.focusDetailsPlayButtonNotifier.value = null;
    }
    super.dispose();
  }

  /// Where a Down press on the top toolbar should land, which is the overview
  /// when there's one because that's what sits directly beneath the toolbar.
  FocusNode? _topNavbarFocusTarget(
    AggregatedItem item,
    FocusNode? overviewFocusNode,
  ) {
    if (overviewFocusNode != null) return overviewFocusNode;
    return switch (item.type) {
      'Person' =>
        widget.initialFocusNode ?? _sectionFocusNode('detailPersonFavorite'),
      'MusicAlbum' || 'Playlist' => _albumPlayButtonNode,
      'BoxSet' => _sectionFocusNode('detailBoxSetActionButtons'),
      _ => widget.initialFocusNode ?? _sectionFocusNode('detailActionButtons'),
    };
  }

  /// Hands the toolbar its target after the frame that laid the nodes out.
  ///
  /// Assigning during build would be a side effect on a notifier other
  /// widgets listen to, and the nodes it names have no context until the
  /// frame is done anyway.
  void _publishTopNavbarTarget(AggregatedItem item, FocusNode? overview) {
    if (PlatformDetection.useMobileUi) return;
    final target = _topNavbarFocusTarget(item, overview);
    _publishedNavbarTarget = target;
    if (NavigationLayout.focusDetailsPlayButtonNotifier.value == target) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      NavigationLayout.focusDetailsPlayButtonNotifier.value = target;
    });
  }

  Widget _buildStaticPersonProfilePanel(
    BuildContext context,
    AggregatedItem item,
  ) {
    final safeTop = MediaQuery.of(context).padding.top;
    final topOffset = safeTop + 80.0;

    String? imageUrl;
    if (item.primaryImageTag != null && !item.id.startsWith('tmdb:')) {
      imageUrl = viewModel.imageApi.getPrimaryImageUrl(
        item.id,
        maxHeight: 400,
        tag: item.primaryImageTag,
      );
    } else {
      final profilePath = item.rawData['ProfilePath'] as String?;
      if (profilePath != null && profilePath.isNotEmpty) {
        imageUrl = 'https://image.tmdb.org/t/p/w500$profilePath';
      }
    }

    final focusColor = Color(prefs.get(UserPreferences.focusColor).colorValue);

    const avatarRadius = 80.0;
    final avatar = Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: focusColor, width: 3.0),
      ),
      child: CircleAvatar(
        radius: avatarRadius,
        backgroundColor: Colors.white.withValues(alpha: 0.1),
        backgroundImage: imageUrl != null
            ? offlineAwareImageProvider(imageUrl)
            : null,
        child: imageUrl == null
            ? const AdaptiveIcon(Icons.person, color: Colors.white54, size: 64)
            : null,
      ),
    );

    final theme = Theme.of(context);

    return Container(
      width: 320,
      padding: EdgeInsets.fromLTRB(32, topOffset, 32, 32),
      decoration: BoxDecoration(
        color: AppColorScheme.background.withValues(alpha: 0.85),
        border: Border(
          right: BorderSide(
            color: AppColorScheme.edgeGlow
                ? AppColorScheme.accent
                : Colors.white.withValues(alpha: 0.1),
            width: 1,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          avatar,
          const SizedBox(height: 24),
          Text(
            item.name,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              shadows: _textShadows,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          PersonDatesVertical(item: item),
          if (item.productionLocations.isNotEmpty &&
              _visibility.shows(DetailSection.birthplace)) ...[
            const SizedBox(height: 6),
            Text(
              item.productionLocations.first,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.white.withValues(alpha: 0.6),
                shadows: _textShadows,
              ),
              textAlign: TextAlign.center,
            ),
          ],
          PersonLinksRow(
            item: item,
            accounts: viewModel.personAccounts,
            padding: const EdgeInsets.only(top: 24),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    _visibility = DetailSectionVisibility.of(widget.prefs);
    final item = widget.viewModel.item!;
    final headerOverviewFocusNode = _headerOverviewFocusNode(item);
    _ensureTvAlbumPlayFocus(item);
    _publishTopNavbarTarget(item, headerOverviewFocusNode);
    final isReadableBook = _isReadableBookItem(item);
    final selectedMediaSource = selectedMediaSourceForItem(
      item,
      widget.selectedMediaSourceId,
    );
    final blurAmount = detailBackdropAmount(widget.prefs);
    final backdropEnabled = widget.prefs.get(
      UserPreferences.detailsBackdropEnabled,
    );
    final useSplitLayout =
        item.type == 'Person' && _useDesktopDetailLayout(context);
    final isAlbumOrPlaylist =
        item.type == 'MusicAlbum' || item.type == 'Playlist';
    // The header gives its top to the selection bar, so what's under that
    // stays where it was.
    final cut = pageSelection?.barBottom(context) ?? 0;

    return QuickReturnWrapper(
      scrollController: _scrollController,
      topFocusNode: widget.initialFocusNode,
      hideNavbar: true,
      takesBack: !selecting,
      onToggleNavbar: widget.onToggleNavbar,
      child: Focus(
        focusNode: _contentFocusNode,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (isReadableBook)
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: ThemeRegistry.active.book.background,
                  ),
                ),
              ),
            if (backdropEnabled && !isReadableBook)
              ValueListenableBuilder<String?>(
                valueListenable: widget.backdropUrl,
                builder: (context, url, _) => DetailBackdropFit(
                  prefs: widget.prefs,
                  child: _Backdrop(url: url, blurAmount: blurAmount),
                ),
              ),
            if (isReadableBook)
              Positioned.fill(
                child: BakedGradient(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      ThemeRegistry.active.book.background.withValues(alpha: 0),
                      const Color(0x440A1324),
                    ],
                  ),
                ),
              )
            else
              const RepaintBoundary(child: _GradientScrim()),
            if (useSplitLayout)
              Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildStaticPersonProfilePanel(context, item),
                  Expanded(
                    child: CustomScrollView(
                      controller: _scrollController,
                      cacheExtent: 4000,
                      slivers: [
                        SliverPadding(
                          padding: EdgeInsets.fromLTRB(
                            48,
                            MediaQuery.of(context).padding.top + 80.0,
                            48,
                            48 * _desktopUiScale(),
                          ),
                          sliver: SliverList(
                            delegate: SliverChildListDelegate(
                              _buildContentForType(context, item),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              )
            else
              DetailHold(
                child: underSelectionBar(
                  topInset: cut,
                  page: (_) => CustomScrollView(
                    controller: _scrollController,
                    scrollCacheExtent: const ScrollCacheExtent.pixels(4000),
                    slivers: [
                      if (item.type != 'Person' &&
                          item.type != 'MusicArtist' &&
                          item.type != 'MusicAlbum' &&
                          item.type != 'Playlist' &&
                          !_isReadableBookItem(item))
                        SliverToBoxAdapter(
                          child: _HeaderSection(
                            viewModel: widget.viewModel,
                            prefs: widget.prefs,
                            selectedMediaSource: selectedMediaSource,
                            overviewFocusNode: headerOverviewFocusNode,
                            topCut: cut,
                            onArrowUp: _tryFocusNavbar,
                            onArrowDown: () {
                              final type = item.type;
                              final targetNode = switch (type) {
                                'BoxSet' => _sectionFocusNode(
                                  'detailBoxSetActionButtons',
                                ),
                                _ =>
                                  widget.initialFocusNode ??
                                      _sectionFocusNode('detailActionButtons'),
                              };
                              _requestSectionFocus(targetNode);
                            },
                            onArrowLeft: () => _tryFocusSidebar(),
                            onCollapseBiography: () => setState(() {}),
                          ),
                        ),
                      SliverPadding(
                        padding: isReadableBook
                            ? EdgeInsets.fromLTRB(
                                _isCompact(context) ? 16 : 48,
                                MediaQuery.of(context).padding.top +
                                    (_isCompact(context) ? 60 : 80),
                                _isCompact(context) ? 16 : 48,
                                0,
                              )
                            : EdgeInsets.fromLTRB(
                                _isCompact(context) ? 16 : 48,
                                0,
                                _isCompact(context) ? 16 : 48,
                                (bottomContentInset(context) + 48.0) *
                                    _desktopUiScale(),
                              ),
                        sliver: isAlbumOrPlaylist
                            ? SliverToBoxAdapter(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: _buildContentForType(context, item),
                                ),
                              )
                            : SliverList(
                                delegate: SliverChildListDelegate(
                                  _buildContentForType(context, item),
                                ),
                              ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildContentForType(BuildContext context, AggregatedItem item) {
    return switch (item.type) {
      'Series' => _buildSeriesContent(context, item),
      'Season' => _buildSeasonContent(context, item),
      'Episode' => _buildEpisodeContent(context, item),
      'Person' => _buildPersonContent(context, item),
      'MusicArtist' => _buildArtistContent(context, item),
      'MusicAlbum' || 'Playlist' => _buildAlbumContent(context, item),
      'BoxSet' => _buildBoxSetContent(context, item),
      'Photo' => _buildPhotoContent(item),
      'BookSeries' => _buildBookContent(context, item),
      _ =>
        _isReadableBookItem(item)
            ? _buildBookContent(context, item)
            : _buildMovieContent(context, item),
    };
  }

  List<Widget> _buildPhotoContent(AggregatedItem item) {
    final raw = item.rawData;
    final width = raw['Width'] as int?;
    final height = raw['Height'] as int?;
    final cameraMake = raw['CameraMake'] as String?;
    final cameraModel = raw['CameraModel'] as String?;
    final software = raw['Software'] as String?;
    final dateTaken = raw['DateCreated'] as String?;

    final exifEntries = <String>[
      if (width != null && height != null) '$width×$height',
      ?cameraMake,
      ?cameraModel,
      ?software,
      if (dateTaken != null) dateTaken.split('T').first,
    ];

    return [
      DetailActionButtons(
        viewModel: viewModel,
        itemId: viewModel.item?.id,
        selectedMediaSourceId: selectedMediaSourceId,
        onSelectedMediaSourceChanged: onSelectedMediaSourceChanged,
        tvPlayFocusNode:
            widget.initialFocusNode ?? _sectionFocusNode('detailActionButtons'),
        upTarget: _headerOverviewFocusNode(item),
        onRequestFocus: _requestSectionFocus,
        autoPlay: widget.autoPlay,
      ),
      if (exifEntries.isNotEmpty &&
          _visibility.shows(DetailSection.photoExif)) ...[
        const SizedBox(height: 24),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Wrap(
            spacing: 12,
            runSpacing: 8,
            children: exifEntries
                .map(
                  (e) => Chip(
                    label: Text(
                      e,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.white70,
                      ),
                    ),
                    backgroundColor: Colors.white.withValues(alpha: 0.08),
                    side: BorderSide.none,
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                  ),
                )
                .toList(),
          ),
        ),
      ],
      const SizedBox(height: 48),
    ];
  }

  String? _bookAuthorPersonId(AggregatedItem item) {
    for (final person in item.people) {
      final type = (person['Type'] as String?)?.toLowerCase();
      if (type != 'author' && type != 'writer') continue;

      final id = person['Id']?.toString().trim();
      if (id != null && id.isNotEmpty) {
        return id;
      }
    }
    return null;
  }

  void _openBookAuthorDetails(
    BuildContext context,
    AggregatedItem item,
    String authorName,
  ) {
    if (authorName.trim().isEmpty) {
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => _BookAuthorDetailScreen(
          authorName: authorName,
          authorPersonId: _bookAuthorPersonId(item),
          serverId: item.serverId,
        ),
      ),
    );
  }

  List<Widget> _buildBookContent(BuildContext context, AggregatedItem item) {
    final isSeries = item.type == 'BookSeries';
    final booksInSeries = isSeries
        ? viewModel.seriesBooks
        : const <AggregatedItem>[];
    item = viewModel.seriesFeaturedBook ?? item;
    final l10n = AppLocalizations.of(context);
    final bookTheme = ThemeRegistry.active.book;
    final author = bookAuthorName(item);
    final authorDisplay = author ?? l10n.unknownAuthor;
    final overview = detailOverview(item, prefs);
    final hasOverview = overview != null;
    final overviewFocusNode = hasOverview
        ? _sectionFocusNode('detailBookOverview')
        : null;
    final actionButtonsFocusNode =
        widget.initialFocusNode ?? _sectionFocusNode('detailActionButtons');
    final showSimilar =
        viewModel.similar.isNotEmpty &&
        _visibility.shows(DetailSection.moreLikeThis);
    final similarFocusNode = showSimilar
        ? _sectionFocusNode('detailBookSimilar')
        : null;
    final bookFocusNode = booksInSeries.isNotEmpty
        ? _sectionFocusNode('detailSeriesBook')
        : null;
    final coverTag = item.primaryImageTag;
    const coverWidth = 132.0;
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final coverUrl = coverTag == null
        ? null
        : viewModel.imageApi.getPrimaryImageUrl(
            item.id,
            maxHeight: artworkRequestWidth(
              coverWidth * 3 / 2,
              dpr,
              ArtworkShape.poster,
            ),
            tag: coverTag,
          );

    return [
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: coverWidth,
            child: AspectRatio(
              aspectRatio: 2 / 3,
              child: ClipRRect(
                borderRadius: AppRadius.circular(14),
                child: coverUrl == null
                    ? Container(
                        color: bookTheme.placeholder,
                        alignment: Alignment.center,
                        child: const AdaptiveIcon(
                          Icons.auto_stories_rounded,
                          color: Colors.white,
                          size: 30,
                        ),
                      )
                    : OfflineAwareImage(
                        imageUrl: coverUrl,
                        memCacheWidth: BoundedNetworkImage.cacheWidthFor(
                          coverWidth,
                          dpr,
                        ),
                        fit: BoxFit.cover,
                        errorWidget: (_, _, _) => Container(
                          color: bookTheme.placeholder,
                          alignment: Alignment.center,
                          child: const AdaptiveIcon(
                            Icons.auto_stories_rounded,
                            color: Colors.white,
                            size: 30,
                          ),
                        ),
                      ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 8),
                InkWell(
                  onTap: author != null
                      ? () => _openBookAuthorDetails(context, item, author)
                      : null,
                  borderRadius: AppRadius.circular(6),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Text(
                      authorDisplay,
                      style: TextStyle(
                        color: bookTheme.mutedText,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.underline,
                        decorationColor: bookTheme.mutedText,
                      ),
                    ),
                  ),
                ),
                if (item.productionYear != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    l10n.firstPublished(item.productionYear!),
                    style: const TextStyle(
                      color: Color(0xFFBDD8EE),
                      fontSize: 13,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
      const SizedBox(height: 20),
      DetailActionButtons(
        viewModel: viewModel,
        itemId: viewModel.item?.id,
        selectedMediaSourceId: selectedMediaSourceId,
        onSelectedMediaSourceChanged: onSelectedMediaSourceChanged,
        tvPlayFocusNode: actionButtonsFocusNode,
        downTarget: overviewFocusNode ?? bookFocusNode ?? similarFocusNode,
        onRequestFocus: _requestSectionFocus,
        autoPlay: widget.autoPlay,
      ),
      const SizedBox(height: 28),
      _SectionHeader(title: l10n.overview),
      const SizedBox(height: 8),
      if (hasOverview)
        _OverviewText(
          text: overview,
          focusNode: overviewFocusNode,
          onArrowUp: () => _requestSectionFocus(actionButtonsFocusNode),
          onArrowDown: bookFocusNode != null
              ? () => _requestSectionFocus(bookFocusNode)
              : similarFocusNode != null
                  ? () => _requestSectionFocus(similarFocusNode)
                  : null,
          onArrowLeft: () => _tryFocusSidebar(),
          onCollapse: () => setState(() {}),
          style: const TextStyle(
            color: Color(0xFFD7E8F6),
            fontSize: 14,
            height: 1.5,
          ),
        )
      else
        Text(
          l10n.noOverviewAvailable,
          style: const TextStyle(
            color: Color(0xFFD7E8F6),
            fontSize: 14,
            height: 1.5,
          ),
        ),
      if (booksInSeries.isNotEmpty) ...[
        const SizedBox(height: 32),
        HorizontalScrollSection(
          title: l10n.books,
          titleStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppColorScheme.accentTitles
            ? AppColorScheme.accentSecondary
            : Colors.white,
            fontWeight: FontWeight.w700,
          ),
          builder: (_, ctrl) => DetailSimilarRow(
            items: booksInSeries,
            imageApi: viewModel.imageApi,
            prefs: prefs,
            firstItemFocusNode: bookFocusNode,
            onItemLongPress: _showItemContextMenu,
            scrollController: ctrl,
            onItemKeyEvent: _buildVerticalRowHandler(
              sourceFocusNode: bookFocusNode,
              upTarget: overviewFocusNode ?? actionButtonsFocusNode,
              downTarget: similarFocusNode,
              itemCount: booksInSeries.length,
              consumeDownWhenNoTarget: true,
            ),
          )
        )
      ],
      if (item.genres.isNotEmpty &&
          _visibility.shows(DetailSection.bookGenres)) ...[
        const SizedBox(height: 20),
        _SectionHeader(title: l10n.genres),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: item.genres
              .take(24)
              .map(
                (genre) => Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: ThemeRegistry.active.borders.chipBackground,
                    borderRadius: AppRadius.circular(999),
                    border: Border.fromBorderSide(
                      ThemeRegistry.active.borders.chipBorder,
                    ),
                  ),
                  child: Text(
                    genre,
                    style: const TextStyle(
                      color: Color(0xFFD7E8F6),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ],
      if (showSimilar) ...[
        const SizedBox(height: 32),
        HorizontalScrollSection(
          title: l10n.moreLikeThis,
          titleStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppColorScheme.accentTitles
                ? AppColorScheme.accentSecondary
                : Colors.white,
            fontWeight: FontWeight.w700,
          ),
          builder: (_, ctrl) => DetailSimilarRow(
            items: viewModel.similar,
            imageApi: viewModel.imageApi,
            prefs: prefs,
            firstItemFocusNode: similarFocusNode,
            onItemLongPress: _showItemContextMenu,
            scrollController: ctrl,
            onItemKeyEvent: _buildVerticalRowHandler(
              sourceFocusNode: similarFocusNode,
              upTarget:
                  bookFocusNode ?? overviewFocusNode ?? actionButtonsFocusNode,
              itemCount: viewModel.similar.length,
              consumeDownWhenNoTarget: true,
            ),
          ),
        ),
      ],
      const SizedBox(height: 48),
    ];
  }

  /// Read once per build, so every section and focus link agrees on it.
  DetailSectionVisibility _visibility = DetailSectionVisibility.all;

  TextStyle? _rowTitleStyle(BuildContext context) =>
      Theme.of(context).textTheme.titleLarge?.copyWith(
        color: AppColorScheme.onSurface,
        fontWeight: FontWeight.w700,
      );

  /// The D-pad stops among [specs], top to bottom.
  List<FocusNode> _stopsOf(List<_SectionSpec> specs) => [
    for (final spec in specs) ?spec.focusNode,
  ];

  /// Lays [specs] out under the action buttons and chains their focus. Up from
  /// the first stop goes to [head], Down from the last one goes nowhere. A
  /// section with nothing to show, or switched off, is left out of [specs], so
  /// no neighbor can be pointed at it.
  List<Widget> _composeSections(
    List<_SectionSpec> specs, {
    required FocusNode? head,
  }) {
    final stops = _stopsOf(specs);
    _SectionLinks linksFor(FocusNode? node) {
      final index = node == null ? -1 : stops.indexOf(node);
      if (index < 0) return _SectionLinks.unwired;
      final down = index + 1 < stops.length ? stops[index + 1] : null;
      return _SectionLinks(
        up: index == 0 ? head : stops[index - 1],
        down: down,
        endsChain: down == null,
      );
    }

    return [
      for (final spec in specs) ...[
        SizedBox(height: spec.gap),
        spec.build(linksFor(spec.focusNode)),
      ],
    ];
  }

  KeyEventResult Function(int index, KeyEvent event)? _sectionRowHandler(
    FocusNode node,
    _SectionLinks links,
    int itemCount,
  ) => _buildVerticalRowHandler(
    sourceFocusNode: node,
    upTarget: links.up,
    downTarget: links.down,
    itemCount: itemCount,
    consumeDownWhenNoTarget: links.endsChain,
  );

  _SectionSpec? _metadataSpec(AggregatedItem item, String label) {
    if (!_hasMetadata(item)) return null;
    final node = _sectionFocusNode(label);
    return _SectionSpec(
      focusNode: node,
      gap: 24,
      build: (links) => DetailMetadataSection(
        viewModel: viewModel,
        showCrew: _visibility.shows(DetailSection.crew),
        showStudios: _visibility.shows(DetailSection.studios),
        firstItemFocusNode: node,
        upTarget: links.up,
        downTarget: links.down,
        onRequestFocus: _requestSectionFocus,
      ),
    );
  }

  _SectionSpec? _castSpec(BuildContext context, String label) {
    final people = viewModel.actors;
    if (people.isEmpty || !_visibility.shows(DetailSection.cast)) return null;
    final node = _sectionFocusNode(label);
    return _SectionSpec(
      focusNode: node,
      build: (links) => HorizontalScrollSection(
        title: AppLocalizations.of(context).castMembers,
        titleStyle: _rowTitleStyle(context),
        builder: (_, ctrl) => DetailCastRow(
          people: people,
          imageApi: viewModel.imageApi,
          serverId: viewModel.item?.serverId,
          scrollController: _trackSectionScrollController(node, ctrl),
          firstItemFocusNode: node,
          onItemKeyEvent: _sectionRowHandler(node, links, people.length),
        ),
      ),
    );
  }

  /// [collectionRow] is the row's place among those of the open collection's
  /// own titles, null for any other row.
  _SectionSpec _itemRowSpec({
    required String label,
    required String title,
    required List<AggregatedItem> items,
    TextStyle? titleStyle,
    double gap = 32,
    int? collectionRow,
  }) {
    final node = _sectionFocusNode(label);
    return _SectionSpec(
      focusNode: node,
      gap: gap,
      build: (links) {
        final keys = _sectionRowHandler(node, links, items.length);
        return HorizontalScrollSection(
          title: title,
          titleStyle: titleStyle,
          builder: (_, ctrl) => DetailSimilarRow(
            items: items,
            imageApi: viewModel.imageApi,
            prefs: prefs,
            onItemLongPress: collectionRow == null
                ? _showItemContextMenu
                : onCollectionCardMenu,
            scrollController: _trackSectionScrollController(node, ctrl),
            firstItemFocusNode: node,
            selection: collectionRow == null ? null : pageSelection?.selection,
            focusNodeFor: collectionRow == null
                ? null
                : cardNodesFor(label, row: collectionRow, entry: node),
            onItemKeyEvent: collectionRow == null
                ? keys
                : (index, event) {
                    if (cardKeyToBar(event, row: collectionRow)) {
                      return KeyEventResult.handled;
                    }
                    if (index >= items.length - 8) {
                      unawaited(viewModel.loadMoreCollectionItems());
                    }
                    if (keys == null) return KeyEventResult.ignored;
                    return _leaveRowInPlace(event, node, links)
                        ? KeyEventResult.handled
                        : keys(index, event);
                  },
          ),
        );
      },
    );
  }

  /// Up and Down from a collection's row while selecting. It stays scrolled to
  /// where it was, rather than going back to its start, for the way back.
  bool _leaveRowInPlace(KeyEvent event, FocusNode node, _SectionLinks links) {
    final up = event.logicalKey.isUpKey;
    if (!selecting ||
        !event.isActionable ||
        !up && !event.logicalKey.isDownKey) {
      return false;
    }
    rememberRowCard(node);
    _requestSectionFocus(up ? links.up : links.down);
    return true;
  }

  _SectionSpec? _similarSpec(BuildContext context, String label) {
    if (viewModel.similar.isEmpty ||
        !_visibility.shows(DetailSection.moreLikeThis)) {
      return null;
    }
    return _itemRowSpec(
      label: label,
      title: AppLocalizations.of(context).moreLikeThis,
      items: viewModel.similar,
      titleStyle: _rowTitleStyle(context),
    );
  }

  _SectionSpec? _reviewsSpec(BuildContext context, String label) {
    final reviews = viewModel.reviews;
    if (reviews.isEmpty || !_visibility.shows(DetailSection.reviews)) {
      return null;
    }
    final node = _sectionFocusNode(label);
    return _SectionSpec(
      focusNode: node,
      build: (links) => HorizontalScrollSection(
        title: AppLocalizations.of(context).reviews,
        titleStyle: _rowTitleStyle(context),
        builder: (_, ctrl) => DetailReviewsRow(
          reviews: reviews,
          scrollController: _trackSectionScrollController(node, ctrl),
          firstItemFocusNode: node,
          onItemKeyEvent: _sectionRowHandler(node, links, reviews.length),
        ),
      ),
    );
  }

  /// The Next Up card on a series and the Next Episode card on an episode.
  _SectionSpec? _nextUpSpec(
    BuildContext context, {
    required AggregatedItem? episode,
    required String title,
    required FocusNode node,
    bool replacePage = false,
  }) {
    if (episode == null || !_visibility.shows(DetailSection.upNext)) {
      return null;
    }
    return _SectionSpec(
      focusNode: node,
      build: (links) => HorizontalScrollSection(
        title: title,
        titleStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
          color: AppColorScheme.onSurface,
          fontWeight: FontWeight.bold,
          shadows: _textShadows,
          fontSize: _isCompact(context) ? 17 : null,
        ),
        showControls: false,
        builder: (_, _) => Padding(
          padding: const EdgeInsets.only(top: _kDetailRowTopInset),
          child: DetailNextUpCard(
            episode: episode,
            imageApi: viewModel.imageApi,
            contextSeasonId: viewModel.effectiveSeasonId,
            replacePage: replacePage,
            focusNode: node,
            onKeyEvent: (event) {
              if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
                return KeyEventResult.ignored;
              }
              if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
                if (event is KeyDownEvent) {
                  _tryFocusSidebar();
                  return KeyEventResult.handled;
                }
                return KeyEventResult.ignored;
              }
              if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
                return KeyEventResult.handled;
              }
              if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
                return _requestSectionFocus(links.up);
              }
              if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
                if (links.endsChain) return KeyEventResult.handled;
                return _requestSectionFocus(links.down);
              }
              return KeyEventResult.ignored;
            },
          ),
        ),
      ),
    );
  }

  List<Widget> _buildMovieContent(BuildContext context, AggregatedItem item) {
    final actionButtonsFocusNode =
        widget.initialFocusNode ?? _sectionFocusNode('detailActionButtons');
    final showMissing = viewModel.showsMissingCollectionItems(prefs);
    final collections = [
      if (_visibility.shows(DetailSection.collections))
        for (final collection in viewModel.parentCollections)
          collection,
    ];

    final specs = <_SectionSpec>[
      ?_metadataSpec(item, 'detailMovieMetadata'),
      ..._chapterAndExtraSpecs(context, item),
      ?_castSpec(context, 'detailMovieCast'),
      for (final collection in collections)
        _itemRowSpec(
          label: 'detailMovieCollection:${collection.id}',
          title: collection.name,
          items: [
            collection.boxSetItem,
            ...(showMissing ? collection.itemsWithMissing : collection.items),
          ],
        ),
      ?_similarSpec(context, 'detailMovieSimilar'),
      ?_reviewsSpec(context, 'detailMovieReviews'),
      ..._seerrSpecs(context),
    ];

    return [
      DetailActionButtons(
        viewModel: viewModel,
        itemId: viewModel.item?.id,
        selectedMediaSourceId: selectedMediaSourceId,
        onSelectedMediaSourceChanged: onSelectedMediaSourceChanged,
        tvPlayFocusNode: actionButtonsFocusNode,
        upTarget: _headerOverviewFocusNode(item),
        onRequestFocus: _requestSectionFocus,
        downTarget: _stopsOf(specs).firstOrNull,
        autoPlay: widget.autoPlay,
      ),
      ..._composeSections(specs, head: actionButtonsFocusNode),
      const SizedBox(height: 48),
    ];
  }

  void Function(int seasonNumber)? _seerrSeasonTap() {
    final seerr = viewModel.seerr;
    if (!viewModel.isSeerrOnly || seerr == null) return null;
    return (number) => showSeerrSeasonRequestDialog(context, seerr, number);
  }

  /// The Seerr side of a title, as rows under the library ones: what it is
  /// filed under, the facts behind it, and what it leads to.
  List<_SectionSpec> _seerrSpecs(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = seerrItemTabState(viewModel);
    final pieces = SeerrDetailPieces.resolve(state, _visibility, l10n);
    if (state == null || !pieces.hasAny) return const [];

    final titleStyle = _rowTitleStyle(context);
    final seerrLabel = GetIt.instance<SeerrPreferences>().labelOrDefault(
      l10n.seerr,
    );
    final chipsNode = _sectionFocusNode('detailSeerrChips');
    final bannerNode = _sectionFocusNode('detailSeerrCollection');

    _SectionSpec row(
      String title,
      List<SeerrDiscoverItem> items,
      FocusNode node,
    ) {
      return _SectionSpec(
        focusNode: node,
        build: (links) => HorizontalScrollSection(
          title: '$seerrLabel · $title',
          titleStyle: titleStyle,
          builder: (_, ctrl) => SeerrAppearancesRow(
            items: items,
            prefs: prefs,
            firstFocusNode: node,
            scrollController: ctrl,
            onItemKeyEvent: _sectionRowHandler(node, links, items.length),
          ),
        ),
      );
    }

    return [
      if (pieces.chips)
        _SectionSpec(
          focusNode: chipsNode,
          build: (links) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(seerrLabel, style: titleStyle),
              const SizedBox(height: 12),
              SeerrFacts(
                state: state,
                pieces: pieces,
                parts: const {SeerrFactsPart.tags},
                tagsFocusNode: chipsNode,
                onNavigateUp: links.up?.requestFocus,
                onNavigateDown: links.down?.requestFocus,
              ),
            ],
          ),
        ),
      if (pieces.stats || pieces.streaming)
        _SectionSpec(
          gap: 24,
          build: (_) => SeerrFacts(
            state: state,
            pieces: pieces,
            parts: const {SeerrFactsPart.facts, SeerrFactsPart.streaming},
            spacing: 24,
          ),
        ),
      if (pieces.recommendations)
        row(
          l10n.recommendations,
          state.recommendations,
          _sectionFocusNode('detailSeerrRecommendations'),
        ),
      if (pieces.similar)
        row(
          l10n.similar,
          pieces.similarItems,
          _sectionFocusNode('detailSeerrSimilar'),
        ),
      if (pieces.collection)
        _SectionSpec(
          focusNode: bannerNode,
          gap: 24,
          build: (links) => SeerrCollectionBanner(
            collection: state.movie!.collection!,
            focusNode: bannerNode,
            onNavigateUp: links.up?.requestFocus,
          ),
        ),
    ];
  }

  List<Widget> _buildSeriesContent(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    final actionButtonsFocusNode =
        widget.initialFocusNode ?? _sectionFocusNode('detailActionButtons');
    final seasonsFocusNode = _sectionFocusNode('detailSeriesSeasons');
    final showMissing = viewModel.showsMissingCollectionItems(prefs);
    final collections = [
      if (_visibility.shows(DetailSection.collections))
        for (final collection in viewModel.parentCollections)
          collection,
    ];

    final specs = <_SectionSpec>[
      ?_metadataSpec(item, 'detailSeriesMetadata'),
      ?_nextUpSpec(
        context,
        episode: viewModel.nextUp,
        title: l10n.nextUp,
        node: _seriesNextUpFocusNode,
      ),
      if (viewModel.seasons.isNotEmpty)
        _SectionSpec(
          focusNode: seasonsFocusNode,
          build: (links) => HorizontalScrollSection(
            title: l10n.seasons,
            titleStyle: _rowTitleStyle(context),
            builder: (_, ctrl) => DetailSeasonsRow(
              seasons: viewModel.seasons,
              seerrSeasonStatus: seerrItemSeasonStatus(viewModel),
              onSeasonTap: _seerrSeasonTap(),
              imageApi: viewModel.imageApi,
              prefs: prefs,
              onItemLongPress: _showItemContextMenu,
              scrollController: _trackSectionScrollController(
                seasonsFocusNode,
                ctrl,
              ),
              firstItemFocusNode: seasonsFocusNode,
              onItemKeyEvent: _sectionRowHandler(
                seasonsFocusNode,
                links,
                viewModel.seasons.length,
              ),
            ),
          ),
        ),
      ?_castSpec(context, 'detailSeriesCast'),
      for (final collection in collections)
        _itemRowSpec(
          label: 'detailSeriesCollection:${collection.id}',
          title: collection.name,
          items: [
            collection.boxSetItem,
            ...(showMissing ? collection.itemsWithMissing : collection.items),
          ],
        ),
      ?_similarSpec(context, 'detailSeriesSimilar'),
      ?_reviewsSpec(context, 'detailSeriesReviews'),
      ..._chapterAndExtraSpecs(context, item),
      ..._seerrSpecs(context),
    ];

    return [
      DetailActionButtons(
        viewModel: viewModel,
        itemId: viewModel.item?.id,
        selectedMediaSourceId: selectedMediaSourceId,
        onSelectedMediaSourceChanged: onSelectedMediaSourceChanged,
        tvPlayFocusNode: actionButtonsFocusNode,
        upTarget: _headerOverviewFocusNode(item),
        onRequestFocus: _requestSectionFocus,
        downTarget: _stopsOf(specs).firstOrNull,
        autoPlay: widget.autoPlay,
      ),
      ..._composeSections(specs, head: actionButtonsFocusNode),
      const SizedBox(height: 48),
    ];
  }

  List<Widget> _buildSeasonContent(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    return [
      DetailActionButtons(
        viewModel: viewModel,
        itemId: viewModel.item?.id,
        selectedMediaSourceId: selectedMediaSourceId,
        onSelectedMediaSourceChanged: onSelectedMediaSourceChanged,
        tvPlayFocusNode:
            widget.initialFocusNode ?? _sectionFocusNode('detailActionButtons'),
        upTarget: _headerOverviewFocusNode(item),
        onRequestFocus: _requestSectionFocus,
        autoPlay: widget.autoPlay,
      ),
      if (viewModel.episodes.isNotEmpty) ...[
        const SizedBox(height: 32),
        _SectionHeader(title: l10n.episodes),
        const SizedBox(height: 12),
        ...viewModel.episodes.map(
          (ep) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: DetailEpisodeCard(
              episode: ep,
              imageApi: viewModel.imageApi,
              onChanged: () => viewModel.load(),
              isActive: viewModel.nextUp?.id == ep.id,
              contextSeasonId: item.id,
            ),
          ),
        ),
      ],
      // The episode list above is a column of cards rather than one row, so
      // this page moves by the geometry of what is on screen instead of a
      // chain of sections.
      for (final spec in <_SectionSpec>[
        ?_metadataSpec(item, 'detailSeasonMetadata'),
        ..._chapterAndExtraSpecs(context, item),
        ?_castSpec(context, 'detailSeasonCast'),
        ?_similarSpec(context, 'detailSeasonSimilar'),
      ]) ...[
        SizedBox(height: spec.gap),
        spec.build(_SectionLinks.unwired),
      ],
      const SizedBox(height: 48),
    ];
  }

  List<Widget> _buildEpisodeContent(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    final actionButtonsFocusNode =
        widget.initialFocusNode ?? _sectionFocusNode('detailActionButtons');
    final episodesFocusNode = _sectionFocusNode('detailEpisodeSeasonEpisodes');
    final currentEpisodeIndex = viewModel.episodes.indexWhere(
      (ep) => ep.id == item.id,
    );
    final nextEpisode =
        (currentEpisodeIndex >= 0 &&
            currentEpisodeIndex < viewModel.episodes.length - 1)
        ? viewModel.episodes[currentEpisodeIndex + 1]
        : null;

    // The season row starts on this episode, both where it rests and where
    // focus lands coming down into it.
    final startIndex = currentEpisodeIndex < 0 ? 0 : currentEpisodeIndex;
    _sectionRestOffsets[episodesFocusNode] =
        startIndex * _EpisodesRow.strideFor(context);
    if (startIndex > 0 && _episodesRowPlacedFor != item.id) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        // Until the row is built there's nothing to move, so a later build
        // tries again.
        if (mounted && _resetSectionHorizontalOffset(episodesFocusNode)) {
          _episodesRowPlacedFor = item.id;
        }
      });
    }

    final specs = <_SectionSpec>[
      ?_metadataSpec(item, 'detailEpisodeMetadata'),
      ..._chapterAndExtraSpecs(context, item),
      ?_nextUpSpec(
        context,
        episode: nextEpisode,
        title: l10n.nextEpisode,
        node: _nextEpisodeFocusNode,
        replacePage: true,
      ),
      if (viewModel.episodes.isNotEmpty &&
          _visibility.shows(DetailSection.moreEpisodes))
        _SectionSpec(
          focusNode: episodesFocusNode,
          build: (links) => HorizontalScrollSection(
            title: l10n.moreFromThisSeason,
            titleStyle: _rowTitleStyle(context),
            builder: (_, ctrl) => _EpisodesRow(
              episodes: viewModel.episodes,
              currentEpisodeId: item.id,
              imageApi: viewModel.imageApi,
              onChanged: () => viewModel.load(),
              contextSeasonId: viewModel.effectiveSeasonId,
              scrollController: _trackSectionScrollController(
                episodesFocusNode,
                ctrl,
              ),
              firstItemFocusNode: episodesFocusNode,
              focusIndex: startIndex,
              onItemKeyEvent: _sectionRowHandler(
                episodesFocusNode,
                links,
                viewModel.episodes.length,
              ),
            ),
          ),
        ),
      ?_castSpec(context, 'detailEpisodeCast'),
      ?_similarSpec(context, 'detailEpisodeSimilar'),
    ];

    return [
      DetailActionButtons(
        viewModel: viewModel,
        itemId: viewModel.item?.id,
        selectedMediaSourceId: selectedMediaSourceId,
        onSelectedMediaSourceChanged: onSelectedMediaSourceChanged,
        tvPlayFocusNode: actionButtonsFocusNode,
        upTarget: _headerOverviewFocusNode(item),
        onRequestFocus: _requestSectionFocus,
        downTarget: _stopsOf(specs).firstOrNull,
        autoPlay: widget.autoPlay,
      ),
      ..._composeSections(specs, head: actionButtonsFocusNode),
      const SizedBox(height: 48),
    ];
  }

  List<_SectionSpec> _chapterAndExtraSpecs(
    BuildContext context,
    AggregatedItem item,
  ) {
    final l10n = AppLocalizations.of(context);
    final specs = <_SectionSpec>[];

    if (item.chapters.isNotEmpty && _visibility.shows(DetailSection.chapters)) {
      final node = _firstChapterFocusNode;
      specs.add(
        _SectionSpec(
          focusNode: node,
          build: (links) => HorizontalScrollSection(
            title: l10n.chapters,
            builder: (_, ctrl) => DetailChaptersRow(
              item: item,
              imageApi: viewModel.imageApi,
              onPlayFromChapter: (position) => unawaited(
                playDetailFromChapter(
                  context,
                  viewModel,
                  item,
                  position,
                  selectedMediaSourceId,
                ),
              ),
              scrollController: _trackSectionScrollController(node, ctrl),
              firstItemFocusNode: node,
              onItemKeyEvent: _sectionRowHandler(
                node,
                links,
                item.chapters.length,
              ),
            ),
          ),
        ),
      );
    }

    if (!_visibility.shows(DetailSection.extras)) return specs;

    viewModel.pickSeason(viewModel.nextUpSeason);
    for (final group in groupExtras(viewModel.extras, l10n)) {
      final items = group.items;
      final node = _featureFocusNodeFor(group.key);
      specs.add(
        _SectionSpec(
          focusNode: node,
          build: (links) => HorizontalScrollSection(
            title: group.label,
            builder: (_, ctrl) => DetailFeaturesRow(
              items: items,
              imageApi: viewModel.imageApi,
              prefs: prefs,
              onItemLongPress: _showItemContextMenu,
              scrollController: _trackSectionScrollController(node, ctrl),
              firstItemFocusNode: node,
              onItemKeyEvent: _sectionRowHandler(node, links, items.length),
            ),
          ),
        ),
      );
    }
    return specs;
  }

  List<Widget> _buildPersonContent(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    final sortOpt = widget.prefs.get(UserPreferences.personPageSortOption);

    List<AggregatedItem> sortJellyfinItems(List<AggregatedItem> list) =>
        sortJellyfinFilmography(list, sortOpt);

    final movies = sortJellyfinItems(viewModel.filmographyMovies);
    final series = sortJellyfinItems(viewModel.filmographySeries);
    final musicVideos = _visibility.shows(DetailSection.musicVideos)
        ? sortJellyfinItems(viewModel.filmographyMusicVideos)
        : const <AggregatedItem>[];
    final useSplit = _useDesktopDetailLayout(context);

    final canFavorite = viewModel.supportsPersonFavorites;
    final favoriteFocusNode =
        initialFocusNode ?? _sectionFocusNode('detailPersonFavorite');
    // With no heart, Display takes over its focus.
    final displayFocusNode = canFavorite
        ? _sectionFocusNode('detailPersonDisplayButton')
        : favoriteFocusNode;
    final bioFocusNode = _sectionFocusNode('detailPersonBio');
    final firstFocus = bioFocusNode;
    final biography = detailBiography(item, _visibility);
    final hasBio = biography != null;

    final hasSeerrButton = viewModel.canOpenSeerrPersonPage;
    final seerrFocusNode = hasSeerrButton
        ? _sectionFocusNode('detailPersonSeerrButton')
        : null;

    final guestAppearances = _visibility.shows(DetailSection.guestAppearances)
        ? sortJellyfinItems(
            viewModel.filmographyEpisodes.where((episode) {
              final sId = episode.seriesId;
              if (sId == null || sId.isEmpty) return true;
              final isMainCastOfSeries = series.any((s) => s.id == sId);
              return !isMainCastOfSeries;
            }).toList(),
          )
        : const <AggregatedItem>[];

    final rawCrew = _visibility.shows(DetailSection.seerrPersonCrew)
        ? viewModel.seerrCredits?.crew
        : null;
    final seerrCrewCredits = rawCrew != null
        ? arrangeSeerrCredits(rawCrew, widget.prefs, isCrew: true)
        : const <SeerrDiscoverItem>[];

    final rawAppearances =
        _visibility.shows(DetailSection.seerrPersonAppearances)
        ? viewModel.seerrCredits?.cast
        : null;
    final seerrAppearances = rawAppearances != null
        ? arrangeSeerrCredits(rawAppearances, widget.prefs, isCrew: false)
        : const <SeerrDiscoverItem>[];
    final seerrLabel = GetIt.instance<SeerrPreferences>().labelOrDefault(
      l10n.seerr,
    );

    _SectionSpec filmographyRow(
      String label,
      String title,
      List<AggregatedItem> items,
    ) {
      final node = _sectionFocusNode(label);
      return _SectionSpec(
        focusNode: node,
        build: (links) => HorizontalScrollSection(
          title: title,
          builder: (_, ctrl) => FilmographyRow(
            items: items,
            imageApi: viewModel.imageApi,
            prefs: prefs,
            onItemLongPress: _showItemContextMenu,
            scrollController: _trackSectionScrollController(node, ctrl),
            firstFocusNode: node,
            onItemKeyEvent: _sectionRowHandler(node, links, items.length),
          ),
        ),
      );
    }

    final seerrCrewCreditsFocusNode = _sectionFocusNode(
      'detailPersonSeerrCrewCredits',
    );
    final seerrAppearancesFocusNode = _sectionFocusNode(
      'detailPersonSeerrAppearances',
    );
    final specs = <_SectionSpec>[
      if (movies.isNotEmpty)
        filmographyRow('detailPersonMovies', l10n.movies, movies),
      if (series.isNotEmpty)
        filmographyRow('detailPersonSeries', l10n.series, series),
      if (guestAppearances.isNotEmpty)
        filmographyRow(
          'detailPersonGuestAppearances',
          l10n.guestAppearances,
          guestAppearances,
        ),
      if (musicVideos.isNotEmpty)
        filmographyRow(
          'detailPersonMusicVideos',
          l10n.musicVideos,
          musicVideos,
        ),
      if (seerrCrewCredits.isNotEmpty)
        _SectionSpec(
          focusNode: seerrCrewCreditsFocusNode,
          build: (links) => HorizontalScrollSection(
            title: seerrBrand(l10n.crewContributionsSeerr),
            builder: (_, ctrl) => SeerrCrewCreditsRow(
              items: seerrCrewCredits,
              prefs: prefs,
              scrollController: _trackSectionScrollController(
                seerrCrewCreditsFocusNode,
                ctrl,
              ),
              firstFocusNode: seerrCrewCreditsFocusNode,
              onItemKeyEvent: _sectionRowHandler(
                seerrCrewCreditsFocusNode,
                links,
                seerrCrewCredits.length,
              ),
            ),
          ),
        ),
      if (seerrAppearances.isNotEmpty)
        _SectionSpec(
          focusNode: seerrAppearancesFocusNode,
          build: (links) => HorizontalScrollSection(
            title: seerrBrand(l10n.appearancesSeerr),
            builder: (_, ctrl) => SeerrAppearancesRow(
              items: seerrAppearances,
              prefs: prefs,
              scrollController: _trackSectionScrollController(
                seerrAppearancesFocusNode,
                ctrl,
              ),
              firstFocusNode: seerrAppearancesFocusNode,
              onItemKeyEvent: _sectionRowHandler(
                seerrAppearancesFocusNode,
                links,
                seerrAppearances.length,
              ),
            ),
          ),
        ),
    ];
    final firstRowFocusNode = _stopsOf(specs).firstOrNull;
    void focusFirstRow() => _requestSectionFocus(firstRowFocusNode);

    return [
      if (!useSplit) ...[
        PersonHeader(
          item: item,
          imageApi: viewModel.imageApi,
          showBirthplace: _visibility.shows(DetailSection.birthplace),
        ),
        const SizedBox(height: 12),
      ],
      if (biography != null) ...[
        const SizedBox(height: 24),
        ExpandableBiography(
          text: biography,
          toggleFocusNode: firstFocus,
          upTarget: null,
          onArrowUp: _tryFocusNavbar,
          onArrowDown: () {
            _requestSectionFocus(favoriteFocusNode);
          },
          onArrowLeft: () {
            _tryFocusSidebar();
          },
          onCollapse: () => setState(() {}),
        ),
      ],
      const SizedBox(height: 24),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: useSplit
              ? MainAxisAlignment.start
              : MainAxisAlignment.center,
          children: [
            if (canFavorite) ...[
              _DetailActionButton(
                label: item.isFavorite ? l10n.favorited : l10n.favorite,
                icon: Icons.favorite,
                onPressed: viewModel.toggleFavorite,
                isActive: item.isFavorite,
                activeColor: const Color(0xFFFF4757),
                focusNode: favoriteFocusNode,
                suppressAutoScrollToTop: true,
                onArrowUp: () {
                  if (hasBio && firstFocus.canRequestFocus) {
                    _requestSectionFocus(firstFocus);
                  } else {
                    _tryFocusNavbar();
                  }
                },
                onArrowDown: focusFirstRow,
                onArrowRight: () {
                  _requestSectionFocus(displayFocusNode);
                },
                onArrowLeft: () {
                  _tryFocusSidebar();
                },
              ),
              const SizedBox(width: 16),
            ],
            _DetailActionButton(
              label: l10n.display,
              icon: Icons.tune,
              onPressed: () => _showDisplaySettingsDialog(context),
              isActive: false,
              focusNode: displayFocusNode,
              suppressAutoScrollToTop: true,
              onArrowUp: () {
                if (hasBio && firstFocus.canRequestFocus) {
                  _requestSectionFocus(firstFocus);
                } else {
                  _tryFocusNavbar();
                }
              },
              onArrowDown: focusFirstRow,
              onArrowLeft: () {
                if (canFavorite) {
                  _requestSectionFocus(favoriteFocusNode);
                } else {
                  _tryFocusSidebar();
                }
              },
              onArrowRight: hasSeerrButton
                  ? () {
                      _requestSectionFocus(seerrFocusNode);
                    }
                  : () {},
            ),
            if (hasSeerrButton) ...[
              const SizedBox(width: 16),
              _DetailActionButton(
                label: seerrLabel,
                iconBuilder: (size, color) =>
                    SeerrIcon(size: size, color: color),
                onPressed: () {
                  _openRequestsForPerson(context, item);
                },
                isActive: false,
                focusNode: seerrFocusNode,
                suppressAutoScrollToTop: true,
                onArrowUp: () {
                  if (hasBio && firstFocus.canRequestFocus) {
                    _requestSectionFocus(firstFocus);
                  } else {
                    _tryFocusNavbar();
                  }
                },
                onArrowDown: focusFirstRow,
                onArrowLeft: () {
                  _requestSectionFocus(displayFocusNode);
                },
                onArrowRight: () {},
              ),
            ],
          ],
        ),
      ),
      // The split layout keeps the links in its profile panel.
      if (!useSplit)
        PersonLinksRow(
          item: item,
          accounts: viewModel.personAccounts,
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
        ),
      ..._composeSections(specs, head: favoriteFocusNode),
      const SizedBox(height: 48),
    ];
  }

  void _showDisplaySettingsDialog(BuildContext context) {
    showFocusRestoringDialog(
      context: context,
      useRootNavigator: false,
      builder: (_) => _PersonDisplaySettingsDialog(prefs: widget.prefs),
    );
  }

  List<Widget> _buildArtistContent(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    final overview = detailOverview(item, prefs);
    final hasOverview = overview != null;
    final overviewFocusNode = hasOverview
        ? _sectionFocusNode('detailArtistOverview')
        : null;
    final albumsFocusNode = _sectionFocusNode('detailArtistAlbums');

    final specs = <_SectionSpec>[
      if (viewModel.albums.isNotEmpty)
        _SectionSpec(
          focusNode: albumsFocusNode,
          build: (links) => HorizontalScrollSection(
            title: areAudiobooks(viewModel.albums)
                ? l10n.audiobooks
                : l10n.discography,
            builder: (_, ctrl) => _AlbumsRow(
              albums: viewModel.albums,
              imageApi: viewModel.imageApi,
              prefs: prefs,
              onItemLongPress: _showItemContextMenu,
              scrollController: _trackSectionScrollController(
                albumsFocusNode,
                ctrl,
              ),
              firstItemFocusNode: albumsFocusNode,
              onItemKeyEvent: _sectionRowHandler(
                albumsFocusNode,
                links,
                viewModel.albums.length,
              ),
            ),
          ),
        ),
      if (viewModel.similar.isNotEmpty &&
          _visibility.shows(DetailSection.moreLikeThis))
        _itemRowSpec(
          label: 'detailArtistSimilar',
          title: areAudiobooks(viewModel.albums)
              ? l10n.moreLikeThis
              : l10n.similarArtists,
          items: viewModel.similar,
        ),
    ];
    final firstRowFocusNode = _stopsOf(specs).firstOrNull;

    return [
      _ArtistHeader(item: item, imageApi: viewModel.imageApi),
      const SizedBox(height: 16),
      _AlbumActions(
        item: item,
        tracks: viewModel.tracks,
        playFocusNode: widget.initialFocusNode,
        showAddToPlaylist: false,
        onPlayDown: () {
          _requestSectionFocus(overviewFocusNode ?? firstRowFocusNode);
        },
      ),
      if (hasOverview) ...[
        const SizedBox(height: 24),
        _OverviewText(
          text: overview,
          focusNode: overviewFocusNode,
          onArrowUp: () => _requestSectionFocus(widget.initialFocusNode),
          onArrowDown: firstRowFocusNode != null
              ? () => _requestSectionFocus(firstRowFocusNode)
              : null,
          onArrowLeft: () => _tryFocusSidebar(),
          onCollapse: () => setState(() {}),
        ),
      ],
      ..._composeSections(
        specs,
        head: overviewFocusNode ?? widget.initialFocusNode,
      ),
      const SizedBox(height: 48),
    ];
  }

  List<Widget> _buildAlbumContent(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    final isAudiobook = _isAudiobookCollectionItem(item);
    final isPlaylist = item.type == 'Playlist';
    final canManagePlaylistTracks =
        isPlaylist && viewModel.canManagePlaylistTracks;
    final canDeleteItem = item.canDelete;
    final canDeleteDownloaded =
        !PlatformDetection.isTV &&
        (item.type == 'MusicAlbum' || item.type == 'AudioBook');
    final availableMediaTypes = isPlaylist
        ? viewModel.tracks
            .map((t) => t.type)
            .whereType<String>()
            .toSet()
            .toList()
        : const <String>[];

    final displayedTracks = isPlaylist
        ? sortAndFilterPlaylistTracks(
            tracks: viewModel.tracks,
            sortBy: _playlistSortBy,
            sortDirection: _playlistSortDirection,
            playedFilter: _playlistPlayedFilter,
            favoriteOnly: _playlistFavoriteFilter,
            mediaTypeFilter: _playlistMediaTypeFilter,
            randomSeed: _playlistRandomSeed,
          )
        : viewModel.tracks;

    final canDownloadAll =
        userCanDownload() &&
        itemIsOnActiveServer(item.serverId) &&
        (item.type == 'MusicAlbum' ||
            item.type == 'AudioBook' ||
            (item.type == 'Playlist' &&
                displayedTracks.isNotEmpty &&
                displayedTracks.every(_isAudioItem)));

    final isDefaultPlaylistOrder =
        _playlistSortBy == LibrarySortBy.playlistOrder &&
        _playlistSortDirection == SortDirection.ascending &&
        _playlistPlayedFilter == PlayedStatusFilter.all &&
        !_playlistFavoriteFilter &&
        (_playlistMediaTypeFilter == null || _playlistMediaTypeFilter == 'all');

    return [
      _AlbumHeader(
        item: item,
        imageApi: viewModel.imageApi,
        isAudiobook: isAudiobook,
        onRenameRequested: isPlaylist
            ? () => _showRenamePlaylistDialog(context, item)
            : null,
      ),
      const SizedBox(height: 16),
      _AlbumActions(
        item: item,
        tracks: displayedTracks,
        playFocusNode: _albumPlayButtonNode,
        // Don't steal focus onto the media page when a settings panel is open
        // over the details and rebuilds it (detail style or theme change).
        autofocusPlay:
            !PlatformDetection.useMobileUi && !SettingsPanel.isOpenNotifier.value,
        onPlayDown: () {
          if (isPlaylist) {
            if (_playlistSortFocusNode.context?.mounted == true) {
              _playlistSortFocusNode.requestFocus();
              return;
            }
          }
          if (displayedTracks.isNotEmpty) {
            final first = displayedTracks.first;
            final rawId = first.rawData['PlaylistItemId']?.toString();
            final firstId = (rawId != null && rawId.isNotEmpty)
                ? rawId
                : first.id;
            final node = _getTrackFocusNode(firstId);
            if (node.context?.mounted == true) {
              node.requestFocus();
            }
          }
        },
        showAddToPlaylist: !isPlaylist,
        onDownloadAll: canDownloadAll
            ? () => _downloadTrackList(
                context,
                item.name,
                displayedTracks,
                itemLabel: isAudiobook ? 'chapters' : 'tracks',
              )
            : null,
        onDeleteDownloaded: canDeleteDownloaded
            ? () => _confirmDeleteDownloadedAlbum(context, item.name)
            : null,
        onDeletePlaylist: canDeleteItem
            ? () => _confirmDeleteServerItem(context, item)
            : null,
      ),
      if (viewModel.tracks.isNotEmpty) ...[
        const SizedBox(height: 24),
        _SectionHeader(
          title: isPlaylist
              ? l10n.playlist
              : (isAudiobook ? l10n.tableOfContents : l10n.tracklist),
        ),
        if (isPlaylist) ...[
          const SizedBox(height: 10),
          PlaylistSortFilterBar(
            sortBy: _playlistSortBy,
            sortDirection: _playlistSortDirection,
            onSortChanged: (pair) {
              setState(() {
                _playlistSortBy = pair.$1;
                _playlistSortDirection = pair.$2;
                if (pair.$1 == LibrarySortBy.random) {
                  _playlistRandomSeed = DateTime.now().millisecondsSinceEpoch;
                }
              });
            },
            playedFilter: _playlistPlayedFilter,
            favoriteOnly: _playlistFavoriteFilter,
            mediaTypeFilter: _playlistMediaTypeFilter,
            availableMediaTypes: availableMediaTypes,
            onFilterChanged: (played, fav, mediaType) {
              setState(() {
                _playlistPlayedFilter = played;
                _playlistFavoriteFilter = fav;
                _playlistMediaTypeFilter = mediaType;
              });
            },
            onReset: () {
              setState(() {
                _playlistSortBy = LibrarySortBy.playlistOrder;
                _playlistSortDirection = SortDirection.ascending;
                _playlistPlayedFilter = PlayedStatusFilter.all;
                _playlistFavoriteFilter = false;
                _playlistMediaTypeFilter = null;
                _playlistRandomSeed = null;
              });
            },
            totalCount: viewModel.tracks.length,
            filteredCount: displayedTracks.length,
            sortFocusNode: _playlistSortFocusNode,
            filterFocusNode: _playlistFilterFocusNode,
            onSortArrowUp: () {
              final targetNode = _albumPlayButtonNode;
              if (targetNode.canRequestFocus) targetNode.requestFocus();
            },
            onSortArrowDown: () {
              if (displayedTracks.isNotEmpty) {
                final first = displayedTracks.first;
                final rawId = first.rawData['PlaylistItemId']?.toString();
                final firstId = (rawId != null && rawId.isNotEmpty)
                    ? rawId
                    : first.id;
                final node = _getTrackFocusNode(firstId);
                if (node.context?.mounted == true) node.requestFocus();
              } else if (_playlistClearFiltersFocusNode.context?.mounted == true) {
                _playlistClearFiltersFocusNode.requestFocus();
              }
            },
            onSortArrowLeft: () {
              NavigationLayout.focusNavbarNotifier.value?.call();
            },
            onFilterArrowUp: () {
              final targetNode = _albumPlayButtonNode;
              if (targetNode.canRequestFocus) targetNode.requestFocus();
            },
            onFilterArrowDown: () {
              if (displayedTracks.isNotEmpty) {
                final first = displayedTracks.first;
                final rawId = first.rawData['PlaylistItemId']?.toString();
                final firstId = (rawId != null && rawId.isNotEmpty)
                    ? rawId
                    : first.id;
                final node = _getTrackFocusNode(firstId);
                if (node.context?.mounted == true) node.requestFocus();
              } else if (_playlistClearFiltersFocusNode.context?.mounted == true) {
                _playlistClearFiltersFocusNode.requestFocus();
              }
            },
          ),
        ],
        if (displayedTracks.isEmpty) ...[
          const SizedBox(height: 24),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.filter_list_off_rounded,
                  size: 40,
                  color: Colors.white38,
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.playlistNoMatchingTracks,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white54,
                      ),
                ),
                const SizedBox(height: 12),
                Focus(
                  onKeyEvent: (node, event) {
                    if (event is KeyDownEvent) {
                      if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
                        if (_playlistSortFocusNode.context?.mounted == true) {
                          _playlistSortFocusNode.requestFocus();
                          return KeyEventResult.handled;
                        }
                      }
                      if (isActivateKey(event)) {
                        setState(() {
                          _playlistPlayedFilter = PlayedStatusFilter.all;
                          _playlistFavoriteFilter = false;
                          _playlistMediaTypeFilter = null;
                        });
                        if (_playlistSortFocusNode.context?.mounted == true) {
                          _playlistSortFocusNode.requestFocus();
                        }
                        return KeyEventResult.handled;
                      }
                    }
                    return KeyEventResult.ignored;
                  },
                  child: AnimatedBuilder(
                    animation: _playlistClearFiltersFocusNode,
                    builder: (context, _) {
                      final isFocused = _playlistClearFiltersFocusNode.hasFocus;
                      return TextButton(
                        focusNode: _playlistClearFiltersFocusNode,
                        style: TextButton.styleFrom(
                          side: isFocused
                              ? BorderSide(color: AppColorScheme.accent, width: 2)
                              : null,
                          backgroundColor: isFocused
                              ? AppColorScheme.accent.withValues(alpha: 0.15)
                              : null,
                        ),
                        onPressed: () {
                          setState(() {
                            _playlistPlayedFilter = PlayedStatusFilter.all;
                            _playlistFavoriteFilter = false;
                            _playlistMediaTypeFilter = null;
                          });
                          if (_playlistSortFocusNode.context?.mounted == true) {
                            _playlistSortFocusNode.requestFocus();
                          }
                        },
                        child: Text(l10n.clearFilters),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ] else ...[
          const SizedBox(height: 12),
          DetailTrackList(
            tracks: displayedTracks,
            getFocusNode: _getTrackFocusNode,
            onFirstTrackUp: () {
              if (isPlaylist) {
                if (_playlistSortFocusNode.context?.mounted == true) {
                  _playlistSortFocusNode.requestFocus();
                  return;
                }
              }
              final targetNode = _albumPlayButtonNode;
              if (!targetNode.canRequestFocus) return;
              targetNode.requestFocus();
            },
            onTrackFocused: onBackdropItemFocused,
            isAudiobook: isAudiobook,
            groupByDisc: item.type == 'MusicAlbum',
            reorderable: canManagePlaylistTracks && isDefaultPlaylistOrder,
            isPlaylist: isPlaylist,
            imageApi: viewModel.imageApi,
            onPlayTrack: (index) =>
                unawaited(playDetailTracks(context, displayedTracks, index)),
            onPlayTrackFromStart: (index) => unawaited(
              playDetailTracks(
                context,
                displayedTracks,
                index,
                fromStart: true,
              ),
            ),
            onReorder: canManagePlaylistTracks && isDefaultPlaylistOrder
                ? (oldIndex, newIndex) {
                    var target = newIndex;
                    if (target > oldIndex) {
                      target -= 1;
                    }
                    viewModel.reorderPlaylistTrack(oldIndex, target);
                  }
                : null,
            onRemoveFromPlaylist: canManagePlaylistTracks
                ? (track) => viewModel.removeTrackFromPlaylist(track)
                : null,
            onMoveUp: canManagePlaylistTracks && isDefaultPlaylistOrder
                ? (index) => viewModel.reorderPlaylistTrack(index, index - 1)
                : null,
            onMoveDown: canManagePlaylistTracks && isDefaultPlaylistOrder
                ? (index) => viewModel.reorderPlaylistTrack(index, index + 1)
                : null,
          ),
        ],
        SizedBox(
          height: PlatformDetection.isTV
              ? MediaQuery.of(context).size.height * 0.2
              : 0,
        ),
      ],
      const SizedBox(height: 48),
    ];
  }

  bool _isAudioItem(AggregatedItem item) {
    final mediaType = item.rawData['MediaType'] as String?;
    return item.type == 'Audio' ||
        item.type == 'AudioBook' ||
        mediaType == 'Audio';
  }

  void _downloadTrackList(
    BuildContext context,
    String title,
    List<AggregatedItem> tracks, {
    String itemLabel = 'items',
  }) {
    final l10n = AppLocalizations.of(context);
    if (tracks.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.noItemsLoaded(itemLabel))));
      return;
    }

    GetIt.instance<DownloadService>().downloadItems(tracks);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.downloadingTitle(title, tracks.length)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _confirmDeleteDownloadedAlbum(
    BuildContext context,
    String title,
  ) async {
    final l10n = AppLocalizations.of(context);
    final tracks = viewModel.tracks.where(_isAudioItem).toList(growable: false);
    if (tracks.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.noTracksLoaded)));
      return;
    }

    final ok = await showFocusRestoringDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog.adaptive(
        backgroundColor: const Color(0xFF171717),
        title: Text(
          l10n.deleteDownloadedAlbum,
          style: const TextStyle(color: Colors.white),
        ),
        content: Text(
          l10n.deleteDownloadedTracksMessage(title),
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          adaptiveDialogAction(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(
              l10n.cancel,
              style: TextStyle(color: Colors.white.withValues(alpha: 0.8)),
            ),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFD32F2F),
            ),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;

    final success = await GetIt.instance<DownloadService>()
        .deleteDownloadedItems(tracks);
    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          success
              ? l10n.downloadedTracksDeleted
              : l10n.downloadedTracksDeleteFailed,
        ),
      ),
    );
  }

  Future<void> _confirmDeleteServerItem(
    BuildContext context,
    AggregatedItem item,
  ) async {
    final l10n = AppLocalizations.of(context);
    final isPlaylist = item.type == 'Playlist';
    final confirmed =
        await _confirmSharedRecordingDelete(context, item) ??
        (context.mounted
            ? await _showDeleteConfirmationDialog(
                context,
                title: isPlaylist ? l10n.deletePlaylist : l10n.deleteItem,
                message: isPlaylist
                    ? l10n.deletePlaylistMessage
                    : l10n.deleteItemMessage,
              )
            : false);
    if (!confirmed) return;

    appRouter.go(Destinations.home);
    _deleteItemInBackground(viewModel, isPlaylist: isPlaylist);
  }

  Future<void> _showRenamePlaylistDialog(
    BuildContext context,
    AggregatedItem item,
  ) async {
    final l10n = AppLocalizations.of(context);
    // The field keeps its own controller, since the rename rebuilds the page
    // while the dialog is still closing.
    var name = item.name;
    final newName = await showFocusRestoringDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog.adaptive(
        backgroundColor: const Color(0xFF171717),
        title: Text(
          l10n.renamePlaylist,
          style: const TextStyle(color: Colors.white),
        ),
        content: TextFormField(
          initialValue: item.name,
          autofocus: true,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(hintText: l10n.playlistName),
          onChanged: (value) => name = value,
          onFieldSubmitted: (_) => Navigator.pop(ctx, name.trim()),
        ),
        actions: [
          adaptiveDialogAction(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              l10n.cancel,
              style: TextStyle(color: Colors.white.withValues(alpha: 0.8)),
            ),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, name.trim()),
            child: Text(l10n.save),
          ),
        ],
      ),
    );
    if (newName == null || newName.isEmpty || newName == item.name) return;
    await viewModel.renamePlaylist(newName);
  }

  void _showItemContextMenu(AggregatedItem item) {
    unawaited(
      showContextMenu(
        context,
        item,
        onChanged: () {
          if (!mounted) return;
          setState(() {});
        },
      ),
    );
  }

  List<Widget> _buildBoxSetContent(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    final actionButtonsFocusNode = _sectionFocusNode(
      'detailBoxSetActionButtons',
    );
    final firstFocus = initialFocusNode ?? actionButtonsFocusNode;
    final metadataSpec = _metadataSpec(item, 'detailBoxSetMetadata');
    if (metadataSpec != null) _collectionHadCrew = true;

    final specs = <_SectionSpec>[
      ?metadataSpec,
      for (final (row, (id, title, items)) in _releaseOrderGroups(
        viewModel,
        prefs,
        l10n,
      ).indexed)
        _itemRowSpec(
          label: 'detailBoxSet$id',
          title: title,
          items: items,
          gap: row == 0 ? 8 : 32,
          collectionRow: row,
        ),
      ?_castSpec(context, 'detailBoxSetCast'),
    ];

    return [
      if (!_collectionHadCrew)
        _NavbarFocusPoint(focusNode: firstFocus, onArrowUp: _tryFocusNavbar),
      barEntry,
      DetailActionButtons(
        viewModel: viewModel,
        itemId: viewModel.item?.id,
        onSelectItems: pageSelection?.onSelectItems,
        selectingItems: selecting,
        selectedMediaSourceId: selectedMediaSourceId,
        onSelectedMediaSourceChanged: onSelectedMediaSourceChanged,
        tvPlayFocusNode: actionButtonsFocusNode,
        upTarget: selecting ? barEntryNode : _headerOverviewFocusNode(item),
        onRequestFocus: _requestSectionFocus,
        downTarget: _stopsOf(specs).firstOrNull,
        autoPlay: widget.autoPlay,
      ),
      ..._composeSections(specs, head: actionButtonsFocusNode),
      const SizedBox(height: 48),
    ];
  }

  /// Whether the directors, writers and studios section has anything left to
  /// show once the viewer's hidden sections are taken out.
  bool _hasMetadata(AggregatedItem item) {
    return (_visibility.shows(DetailSection.crew) &&
            (viewModel.directors.isNotEmpty || viewModel.writers.isNotEmpty)) ||
        (_visibility.shows(DetailSection.studios) && item.studios.isNotEmpty);
  }
}

/// One section of a Classic details page: what it draws and, when it can take
/// focus, the node a neighbor moves to.
class _SectionSpec {
  const _SectionSpec({this.focusNode, this.gap = 32, required this.build});

  /// Null for a section a remote passes over, like the Seerr stats card.
  final FocusNode? focusNode;

  /// The space above it.
  final double gap;
  final Widget Function(_SectionLinks links) build;
}

/// Where Up and Down go from a section.
class _SectionLinks {
  const _SectionLinks({this.up, this.down, this.endsChain = false});

  /// For a page that leaves its sections to geometric traversal.
  static const unwired = _SectionLinks();

  final FocusNode? up;
  final FocusNode? down;

  /// The last section on a chained page, where Down stops on purpose.
  final bool endsChain;
}

class _NavbarFocusPoint extends StatelessWidget {
  final FocusNode focusNode;
  final VoidCallback onArrowUp;

  const _NavbarFocusPoint({required this.focusNode, required this.onArrowUp});

  @override
  Widget build(BuildContext context) {
    return Focus(
      focusNode: focusNode,
      onFocusChange: (focused) {
        // As for the buttons under it, in DetailActionButtonsState.build.
        final selection = DetailSelectionScope.maybeOf(context);
        if (!focused || (selection?.active ?? false)) return;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final scrollable = Scrollable.maybeOf(context);
          if (scrollable == null) return;
          final position = scrollable.position;
          if (position.pixels <= position.minScrollExtent) return;
          position.animateTo(
            position.minScrollExtent,
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
          );
        });
      },
      onKeyEvent: (_, event) {
        if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
          return KeyEventResult.ignored;
        }
        if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
          onArrowUp();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: const SizedBox(height: 1, width: double.infinity),
    );
  }
}
