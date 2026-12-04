import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/repositories/mdblist_repository.dart';
import '../../../data/repositories/seerr_repository.dart';
import '../../../data/services/seerr/seerr_api_models.dart';
import '../../../data/viewmodels/seerr_discover_view_model.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../ui/mixins/focus_state_mixin.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/focus/input_mode_tracker.dart';
import '../../../util/platform_detection.dart';
import '../../../util/tmdb_thumb.dart';
import '../../navigation/destinations.dart';
import '../../widgets/adaptive/adaptive_glass.dart';
import '../../widgets/bounded_network_image.dart';
import '../../widgets/media_card.dart';
import '../../widgets/modern_row.dart';
import '../../widgets/bottom_nav/bottom_navbar.dart';
import '../../widgets/carousel_panel.dart';
import '../../widgets/navigation_layout.dart';
import '../../widgets/fullscreen_backdrop_switcher.dart';
import '../../../l10n/app_localizations.dart';
import '../../util/error_message.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../../widgets/focus/locked_focus_row.dart';
import '../../widgets/focus/row_glide.dart';
import '../../widgets/seerr/seerr_shortcuts.dart';
import '../../util/home_row_title_localizer.dart';
import '../../widgets/home_row_spacing.dart';
import '../../widgets/horizontal_scroll_section.dart';
import '../../widgets/quick_return_wrapper.dart';
import '../../widgets/selector_builder.dart';
import '../../../util/seerr_genre_art.dart';
import '../../widgets/seerr/seerr_genre_label.dart';
import '../../widgets/seerr/seerr_image_urls.dart';
import '../../widgets/skeleton/skeleton_home_row.dart';
import '../../widgets/skeleton/skeleton_shimmer.dart';
import '../../widgets/offline_aware_image.dart';
import '../home/home_row_look.dart';

const _tmdbPosterBase = 'https://image.tmdb.org/t/p/w300';
const _tmdbBackdropBase = 'https://image.tmdb.org/t/p/w1280';

class SeerrDiscoverScreen extends StatefulWidget {
  const SeerrDiscoverScreen({super.key});

  @override
  State<SeerrDiscoverScreen> createState() =>
      _SeerrDiscoverScreenState();
}

class _SeerrDiscoverScreenState extends State<SeerrDiscoverScreen> {
  SeerrDiscoverViewModel? _viewModel;
  final _prefs = GetIt.instance<UserPreferences>();
  final _scrollController = ScrollController();

  SeerrDiscoverItem? _selectedItem;
  Timer? _selectionDebounce;
  Timer? _backdropDebounce;
  String? _backdropUrl;
  final _initialFocusNode = FocusNode(debugLabel: 'seerrDiscoverInitial');
  final _loadingHoldFocusNode =
      FocusNode(debugLabel: 'seerrDiscoverLoadingHold', skipTraversal: true);
  final _requestsEntryFocusNode = FocusNode(debugLabel: 'seerrRequestsEntry');
  final _searchEntryFocusNode = FocusNode(debugLabel: 'seerrSearchEntry');
  int _badgeCount = 0;
  bool _initialFocusResolved = false;
  bool _isFirstRowFocused = false;
  int _firstFocusableVisibleIndex = -1;
  final Map<int, GlobalKey<LockedFocusRowState>> _rowKeys = {};
  final Map<int, ScrollController> _rowScrollControllers = {};
  final Map<int, RowGlide> _rowGlides = {};
  final _modernExpansion = ModernCardExpansion();
  final _modernRatings = ValueNotifier<Map<String, Map<String, double>>>({});
  final Set<String> _modernRatingsRequested = {};
  final Map<int, ValueNotifier<int>> _carouselIndexes = {};

  // Discover's rows look like Home's All rows.
  HomeRowLook get _look => HomeRowLook.forAll(_prefs.homeRowsSettings);

  bool get _isModern => _look.modernSpacing;

  /// Carousel rows are Modern rows with a details panel under the cards.
  bool get _isCarousel => _look.details == HomeRowDetails.panelUnderRow;

  /// Modern rows show the details under the focused card.
  bool get _showsCardDetails => _look.details == HomeRowDetails.underCard;

  ValueNotifier<int> _carouselIndex(int rowIndex) =>
      _carouselIndexes.putIfAbsent(rowIndex, () => ValueNotifier(0));

  GlobalKey<LockedFocusRowState> _getRowKey(int index) {
    return _rowKeys.putIfAbsent(index, () => GlobalKey<LockedFocusRowState>());
  }

  ScrollController _getRowScroll(int index) {
    return _rowScrollControllers.putIfAbsent(index, () => ScrollController());
  }

  RowGlide _rowGlide(int index) =>
      _rowGlides.putIfAbsent(index, () => RowGlide(_prefs));

  // Touch UIs should not force focus onto items, so the initial-focus
  // machinery only runs where dpad or keyboard navigation is used.
  bool get _wantsInitialFocus => !PlatformDetection.useMobileUi;

  void _onRowLeftEdge() {
    final prefs = GetIt.instance<UserPreferences>();
    final navbarIsLeft = prefs.get(UserPreferences.navbarPosition) == NavbarPosition.left;
    if (!navbarIsLeft) return;
    final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
    if (focusNavbar != null) {
      focusNavbar();
    }
  }

  bool _onRowVerticalNavigation(int rowIndex, bool isUp) {
    final targetIndex = isUp ? rowIndex - 1 : rowIndex + 1;
    if (targetIndex >= 0 && targetIndex < _viewModel!.rows.length) {
      final targetKey = _getRowKey(targetIndex);
      final state = targetKey.currentState;
      if (state != null) {
        state.requestFocusAt(0);
        return true;
      }
    } else if (isUp && targetIndex == -1) {
      _restoreNavbarToNormalPosition();
      // The requests entry sits between the rows and the navbar.
      if (_requestsEntryFocusNode.context != null) {
        _requestsEntryFocusNode.requestFocus();
        return true;
      }
      final prefs = GetIt.instance<UserPreferences>();
      final navbarPosition = prefs.get(UserPreferences.navbarPosition);
      if (navbarPosition == NavbarPosition.top) {
        NavigationLayout.focusNavbarNotifier.value?.call();
      }
      return true;
    }
    return false;
  }

  static const _selectionDelay = Duration(milliseconds: 150);
  static const _backdropDelay = Duration(milliseconds: 200);

  @override
  void initState() {
    super.initState();
    _prefs.addListener(_onPrefsChanged);
    _initialFocusNode.addListener(_onInitialFocusNodeChanged);
    _initViewModel();
    if (_wantsInitialFocus) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || _initialFocusResolved) return;
        if (_loadingHoldFocusNode.context == null) return;
        _loadingHoldFocusNode.requestFocus();
      });
    }
  }

  Future<void> _initViewModel() async {
    final vm = await GetIt.instance.getAsync<SeerrDiscoverViewModel>();
    if (!mounted) return;
    vm.addListener(_onChanged);
    setState(() => _viewModel = vm);
    vm.load();
    _loadBadgeCount();
  }

  Future<void> _loadBadgeCount({bool force = false}) async {
    try {
      final repo = await GetIt.instance.getAsync<SeerrRepository>();
      final count = await repo.getActionableBadgeCount(force: force);
      if (mounted && count != _badgeCount) {
        setState(() => _badgeCount = count);
      }
    } catch (_) {}
  }

  Future<void> _openRequests() async {
    await context.push(Destinations.seerrRequests);
    _loadBadgeCount(force: true);
  }

  // Focusing the navbar can miss on the first try, so retry a few times.
  void _focusNavbarFromEntry({int attempt = 0}) {
    if (!mounted) return;
    final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
    focusNavbar?.call();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_requestsEntryFocusNode.hasFocus) return;
      if (attempt < 3) {
        _focusNavbarFromEntry(attempt: attempt + 1);
      } else {
        FocusScope.of(context).focusInDirection(TraversalDirection.up);
      }
    });
  }

  @override
  void dispose() {
    _selectionDebounce?.cancel();
    _backdropDebounce?.cancel();
    _scrollController.dispose();
    for (final controller in _rowScrollControllers.values) {
      controller.dispose();
    }
    _viewModel?.removeListener(_onChanged);
    _prefs.removeListener(_onPrefsChanged);
    _initialFocusNode.removeListener(_onInitialFocusNodeChanged);
    _initialFocusNode.dispose();
    _loadingHoldFocusNode.dispose();
    _requestsEntryFocusNode.dispose();
    _searchEntryFocusNode.dispose();
    _modernExpansion.dispose();
    _modernRatings.dispose();
    for (final notifier in _carouselIndexes.values) {
      notifier.dispose();
    }
    for (final glide in _rowGlides.values) {
      glide.dispose();
    }
    super.dispose();
  }

  void _restoreNavbarToNormalPosition() {
    if (!_scrollController.hasClients || _scrollController.offset <= 0) return;
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 140),
      curve: Curves.easeOut,
    );
  }

  void _setFirstRowFocused(bool focused) {
    _isFirstRowFocused = focused;
  }

  void _onInitialFocusNodeChanged() {
    if (!_initialFocusNode.hasFocus) return;
    _initialFocusResolved = true;
    _initialFocusNode.removeListener(_onInitialFocusNodeChanged);
    final targetContext = _initialFocusNode.context;
    if (!mounted || targetContext == null) return;
    // The first focusable row is always the visual top (earlier empty rows
    // collapse), so keep the list at offset 0 rather than shifting the nav off.
    if (_firstFocusableVisibleIndex >= 0) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          0.0,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      }
    } else {
      Scrollable.ensureVisible(
        targetContext,
        alignment: 0.0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    }
  }

  KeyEventResult _onContentKeyEvent(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    if (!_initialFocusResolved && _loadingHoldFocusNode.hasFocus) {
      final key = event.logicalKey;
      if (key == LogicalKeyboardKey.arrowUp ||
          key == LogicalKeyboardKey.arrowDown ||
          key == LogicalKeyboardKey.arrowLeft ||
          key == LogicalKeyboardKey.arrowRight) {
        return KeyEventResult.handled;
      }
    }
    if (!event.logicalKey.isUpKey) return KeyEventResult.ignored;
    if (!_isFirstRowFocused) return KeyEventResult.ignored;

    // The requests entry sits between the rows and the navbar.
    if (_requestsEntryFocusNode.context != null) {
      _restoreNavbarToNormalPosition();
      _requestsEntryFocusNode.requestFocus();
      return KeyEventResult.handled;
    }

    _restoreNavbarToNormalPosition();
    NavigationLayout.focusNavbarNotifier.value?.call();
    return KeyEventResult.handled;
  }

  void _onPrefsChanged() {
    _viewModel?.applyRowConfig();
  }

  void _onChanged() {
    if (!mounted) return;
    setState(() {});
    if (_initialFocusResolved || !_wantsInitialFocus) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _initialFocusResolved || _initialFocusNode.hasFocus) {
        return;
      }
      final targetContext = _initialFocusNode.context;
      if (targetContext == null) return;
      FocusScope.of(targetContext).requestFocus(_initialFocusNode);
    });
  }

  bool _rowHasFocusableContent(SeerrDiscoverRow row) {
    if (row.isShortcutsRow) return true;
    if (row.isGenreRow) return row.genres.isNotEmpty;
    if (row.isNetworkRow) return row.networks.isNotEmpty;
    if (row.isStudioRow) return row.studios.isNotEmpty;
    return row.items.isNotEmpty;
  }

  void _onItemSelected(SeerrDiscoverItem item) {
    _selectionDebounce?.cancel();
    _selectionDebounce = Timer(_selectionDelay, () {
      if (!mounted) return;
      setState(() => _selectedItem = item);

      _backdropDebounce?.cancel();
      _backdropDebounce = Timer(_backdropDelay, () {
        if (!mounted) return;
        final backdrop = item.backdropPath;
        setState(() {
          _backdropUrl = backdrop != null
              ? seerrImageUrl(_tmdbBackdropBase, backdrop)
              : null;
        });
      });
    });
  }

  void _onItemTap(SeerrDiscoverItem item) {
    final mediaType = item.mediaType ?? 'movie';
    context.push(
      Destinations.seerrMedia(item.id.toString(), mediaType: mediaType),
    );
  }

  @override
  Widget build(BuildContext context) =>
      RequestInitialFocus(
        // On mobile the target is never attached (no row autofocuses it), so
        // RequestInitialFocus simply finds nothing to focus and gives up.
        targetNode: _initialFocusNode,
        child: _buildScreenContent(context),
      );

  Widget _buildScreenContent(BuildContext context) {
    final topPad = MediaQuery.of(context).padding.top;
    final prefs = GetIt.instance<UserPreferences>();
    final navbarPosition = prefs.get(UserPreferences.navbarPosition);
    final backdropEnabled = prefs.get(UserPreferences.homeBackdropEnabled);
    final navbarHeight = navbarPosition == NavbarPosition.top
        ? (PlatformDetection.isTV ? 95.0 : PlatformDetection.useMobileUi ? 60.0 : 80.0)
        : 0.0;
    final navbarIsLeft = navbarPosition == NavbarPosition.left;
    final tvTopNavbarInset =
        navbarPosition == NavbarPosition.top && PlatformDetection.isTV && !PlatformDetection.useMobileUi
        ? tvTopNavbarRowInset
        : 0.0;
    final rowLeftInset =
        ((navbarIsLeft && !PlatformDetection.useMobileUi)
            ? 56.0
            : tvTopNavbarInset) +
        (!PlatformDetection.useMobileUi ? 16.0 : 0.0);
    final infoPanelLeft =
        ((navbarIsLeft && !PlatformDetection.useMobileUi)
            ? 80.0
            : tvTopNavbarInset > 0
            ? tvTopNavbarInset
            : 48.0) +
        (!PlatformDetection.useMobileUi ? 16.0 : 0.0);
    final infoTopInset = topPad + (navbarHeight > 0 ? navbarHeight - 12.0 : 28.0);
    // On phones, align the entry buttons with the floating back button (or
    // just below the top navbar when pinned at the top).
    final requestsEntryTop = PlatformDetection.useMobileUi
        ? topPad + (navbarHeight > 0 ? navbarHeight + 8.0 : 16.0)
        : infoTopInset;
    return Scaffold(
      backgroundColor: AppColorScheme.background,
      body: NavigationLayout(
        activeRoute: Destinations.seerrDiscover,
        showBackButton: true,
        child: QuickReturnWrapper(
          scrollController: _scrollController,
          topFocusNode: _initialFocusNode,
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (backdropEnabled) _Backdrop(url: _backdropUrl),
              const _GradientScrim(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Modern cards show their details under the focused card,
                  // and mobile has no top info panel, so the rows only need
                  // to clear the requests entry.
                  if (_isModern || PlatformDetection.useMobileUi)
                    SizedBox(
                      height: requestsEntryTop +
                          44.0 * MediaQuery.textScalerOf(context).scale(1.0),
                    )
                  else
                    _InfoPanel(item: _selectedItem, topInset: infoTopInset, leftInset: infoPanelLeft),
                  Expanded(
                    child: Focus(
                      focusNode: _loadingHoldFocusNode,
                      canRequestFocus: !_initialFocusResolved,
                      skipTraversal: true,
                      onKeyEvent: _onContentKeyEvent,
                      child: _buildContent(rowLeftInset: rowLeftInset),
                    ),
                  ),
                ],
              ),
              Positioned(
                top: requestsEntryTop,
                left: PlatformDetection.useMobileUi
                    ? (navbarPosition == NavbarPosition.top ? 24 : 68) +
                        MediaQuery.paddingOf(context).left
                    : null,
                // An opened folding phone on its side keeps the clock in
                // this corner.
                right: 24 + MediaQuery.paddingOf(context).right,
                child: Align(
                  alignment: Alignment.centerRight,
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerRight,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // The app's own search, which lists library titles and
                        // ones to request side by side.
                        _RequestsEntryButton(
                          focusNode: _searchEntryFocusNode,
                          icon: Icons.search,
                          label: AppLocalizations.of(context).search,
                          onTap: () =>
                              context.navigateTopLevel(Destinations.searchRequests),
                          onDown: () => _initialFocusNode.requestFocus(),
                          onUp: _focusNavbarFromEntry,
                        ),
                        const SizedBox(width: 10),
                        _RequestsEntryButton(
                          focusNode: _requestsEntryFocusNode,
                          badgeCount: _badgeCount,
                          onTap: _openRequests,
                          onDown: () => _initialFocusNode.requestFocus(),
                          onUp: _focusNavbarFromEntry,
                        ),
                      ],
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

  Widget _buildSkeleton({double rowLeftInset = 0.0}) {
    final sizes = _posterSizes();
    final desktopScale = sizes.desktopScale;
    return SkeletonShimmer(
      child: ListView(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.only(left: rowLeftInset, top: 16, bottom: 32),
        children: [
          for (int i = 0; i < 4; i++) ...[
            Padding(
              padding: EdgeInsets.fromLTRB(20 * desktopScale, 16, 20 * desktopScale, 8),
              child: SkeletonBox(
                width: 140.0 + (i * 25),
                height: 18,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            SkeletonHomeRow(
              cardWidth: sizes.portraitWidth,
              imageHeight: sizes.imageHeight,
              leadingPadding: 20 * desktopScale,
              itemSpacing: 12 * desktopScale,
              isModern: _isModern,
            ),
            const SizedBox(height: 16),
          ],
        ],
      ),
    );
  }

  Widget _buildContent({double rowLeftInset = 0.0}) {
    final l10n = AppLocalizations.of(context);
    final vm = _viewModel;
    if (vm == null) {
      return _buildSkeleton(rowLeftInset: rowLeftInset);
    }

    if (vm.error != null && vm.rows.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              describeError(vm.error!, AppLocalizations.of(context)),
              style: TextStyle(
                color: AppColorScheme.onSurface.withValues(alpha: 0.7),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: vm.refresh,
              child: Text(l10n.retry),
            ),
          ],
        ),
      );
    }

    final rows = vm.rows;
    if (rows.isEmpty && vm.isLoading) {
      return _buildSkeleton(rowLeftInset: rowLeftInset);
    }

    _firstFocusableVisibleIndex = -1;
    for (var i = 0; i < rows.length; i++) {
      final row = rows[i];
      if (row.isLoading) {
        break;
      }
      if (_rowHasFocusableContent(row)) {
        _firstFocusableVisibleIndex = i;
        break;
      }
    }

    final expanded = expandedHomeRows(_prefs);
    return BottomNavPadded(
      fallback: 32,
      builder: (context, bottom) => LayoutBuilder(
        builder: (context, constraints) => ListView.builder(
          controller: _scrollController,
          padding: EdgeInsets.only(left: rowLeftInset, bottom: bottom),
          itemCount: rows.length,
          scrollCacheExtent: const ScrollCacheExtent.pixels(600.0),
          itemBuilder: (context, index) {
            final row = rows[index];
            if (!row.isLoading && !_rowHasFocusableContent(row)) {
              return const SizedBox.shrink();
            }
            final isFirstFocusableRow = index == _firstFocusableVisibleIndex;
            final autofocusRow = isFirstFocusableRow && _wantsInitialFocus;
            final firstNode = autofocusRow ? _initialFocusNode : null;
            Widget rowWidget;
            if (row.isShortcutsRow) {
              rowWidget = _buildShortcutsRow(
                row,
                index,
                autofocusFirst: autofocusRow,
                firstFocusNode: firstNode,
              );
            } else if (row.isGenreRow) {
              rowWidget = _buildGenreRow(
                row,
                index,
                isFirstVisibleRow: isFirstFocusableRow,
                autofocusFirst: autofocusRow,
                firstFocusNode: firstNode,
              );
            } else if (row.isNetworkRow) {
              rowWidget = _buildNetworkRow(
                row,
                index,
                isFirstVisibleRow: isFirstFocusableRow,
                autofocusFirst: autofocusRow,
                firstFocusNode: firstNode,
              );
            } else if (row.isStudioRow) {
              rowWidget = _buildStudioRow(
                row,
                index,
                isFirstVisibleRow: isFirstFocusableRow,
                autofocusFirst: autofocusRow,
                firstFocusNode: firstNode,
              );
            } else {
              rowWidget = _isModern
                  ? _buildModernMediaRow(
                      row,
                      index,
                      rowLeftInset: rowLeftInset,
                      autofocusFirst: autofocusRow,
                      firstFocusNode: firstNode,
                    )
                  : _buildMediaRow(
                      row,
                      index,
                      isFirstVisibleRow: isFirstFocusableRow,
                      autofocusFirst: autofocusRow,
                      firstFocusNode: firstNode,
                    );
            }
            return Builder(
              builder: (rowContext) => Focus(
                skipTraversal: true,
                onFocusChange: (hasFocus) {
                  if (hasFocus) {
                    if (index == _firstFocusableVisibleIndex) {
                      if (_scrollController.hasClients) {
                        _scrollController.animateTo(
                          0.0,
                          duration: const Duration(milliseconds: 240),
                          curve: Curves.easeInOut,
                        );
                      }
                    } else {
                      Scrollable.ensureVisible(
                        rowContext,
                        alignment: 0.0,
                        duration: const Duration(milliseconds: 240),
                        curve: Curves.easeInOut,
                      );
                    }
                  }
                },
                child: !expanded
                    ? rowWidget
                    // Expanded Rows gives each row the whole area, with the cards
                    // where Home puts them, near the top in Modern and centered in Classic.
                    : ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: constraints.maxHeight - bottom,
                        ),
                        child: Align(
                          alignment: _isModern
                              ? const Alignment(-1, -0.8)
                              : Alignment.centerLeft,
                          child: rowWidget,
                        ),
                      ),
              ),
            );
          },
        ),
      ),
    );
  }

  /// Rows are spaced the way Home spaces its own, by the Row Padding setting
  /// of the style the row draws in. Tile rows always take Classic's.
  Widget _buildRowContainer({
    required SeerrDiscoverRow row,
    required double rowHeight,
    required bool isLoading,
    required bool hasItems,
    required ScrollController scrollController,
    required Widget child,
    bool modernRow = false,
    bool carouselRow = false,
  }) {
    final l10n = AppLocalizations.of(context);
    final slider = row.slider;
    final title = slider != null
        ? slider.title
        : localizeSeerrRowTitle(row.type!, l10n);
    final desktopScale = GetIt.instance<UserPreferences>()
        .get(UserPreferences.desktopUiScale)
        .scaleFactor;
    final showControls = hasItems && PlatformDetection.useDesktopUi;
    final contentHeight = (rowHeight + 10) * desktopScale;
    // The Carousel panel fills the room under the cards, so the next row has
    // to start below it.
    final spacing = expandedHomeRows(_prefs)
        ? 0.0
        : carouselRow
            ? carouselRowPadding(_prefs, desktopScale)
            : (modernRow ? modernRowPadding(_prefs) : classicRowPadding(_prefs));
    final headerTop = homeRowHeaderTop(_isModern);
    final headerBottom = _isModern ? 1.0 : 8.0;

    // Home gives a row's title 20 points however tall the header draws, and
    // lets the rest run into the room under the row. At Modern's default
    // padding that room is negative, so a card's details can reach the next row.
    return SizedBox(
      height: headerTop + 20 * desktopScale + headerBottom + contentHeight + spacing,
      child: OverflowBox(
        alignment: Alignment.topLeft,
        minHeight: 0,
        maxHeight: double.infinity,
        child: HorizontalScrollSection(
          title: title,
          scrollController: scrollController,
          titleStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppColorScheme.onSurface,
            fontWeight: FontWeight.w700,
          ),
          headerPadding: EdgeInsets.fromLTRB(
            16 * desktopScale,
            headerTop,
            8 * desktopScale,
            headerBottom,
          ),
          contentSpacing: 0,
          showControls: showControls,
          builder: (context, controller) {
            return SizedBox(
              height: contentHeight,
              child: isLoading
                  ? const Center(
                      child: SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    )
                  : hasItems
                      ? child
                      : Center(
                          child: Text(
                            l10n.noItems,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurface
                                      .withAlpha(128),
                                ),
                          ),
                        ),
            );
          },
        ),
      ),
    );
  }

  bool Function(ScrollNotification) _loadMoreOnScroll(
    SeerrDiscoverRow row,
    int rowIndex,
  ) =>
      (notification) {
        if (notification is ScrollUpdateNotification &&
            notification.metrics.extentAfter < 300 &&
            row.hasMore &&
            !row.isLoading) {
          _viewModel?.loadMore(rowIndex);
        }
        return false;
      };

  Widget _buildMediaRow(
    SeerrDiscoverRow row,
    int rowIndex, {
    bool isFirstVisibleRow = false,
    bool autofocusFirst = false,
    FocusNode? firstFocusNode,
  }) {
    final suppressFocusGlow = ThemeRegistry.active.borders.focusGlow.isNotEmpty;
    final focusColor =
      Color(GetIt.instance<UserPreferences>().get(UserPreferences.focusColor).colorValue);
    final cardExpansion =
      GetIt.instance<UserPreferences>().get(UserPreferences.cardFocusExpansion);
    final sizes = _posterSizes();
    final desktopScale = sizes.desktopScale;
    final cardWidth = sizes.portraitWidth;

    final upwardGrowth = cardExpansion && !PlatformDetection.useMobileUi
        ? (sizes.imageHeight * (MediaCard.focusScale - 1.0))
        : 0.0;
    final itemSpacing = cardExpansion && !PlatformDetection.useMobileUi
        ? MediaCard.focusGap(cardWidth, minimum: 12.0 * desktopScale)
        : 12.0 * desktopScale;
    final rowHeight =
        sizes.imageHeight + (classicCardCaptionHeight * desktopScale) + upwardGrowth;
    final topPadding = (5.0 * desktopScale) + upwardGrowth;

    final focusKey = _getRowKey(rowIndex);
    final child = NotificationListener<ScrollNotification>(
      onNotification: _loadMoreOnScroll(row, rowIndex),
      child: LockedFocusRow<SeerrDiscoverItem>(
        key: focusKey,
        items: row.items,
        hubKey: 'seerr_discover_media_${rowIndex}_${row.key}',
        controller: _getRowScroll(rowIndex),
        itemExtent: cardWidth,
        itemSpacing: itemSpacing,
        height: rowHeight,
        clipBehavior: Clip.none,
        padding: EdgeInsets.fromLTRB(
          20 * desktopScale,
          topPadding,
          20 * desktopScale,
          5 * desktopScale,
        ),
        onLeftEdge: _onRowLeftEdge,
        onVerticalNavigation: (isUp) => _onRowVerticalNavigation(rowIndex, isUp),
        onTap: (index, item) => _onItemTap(item),
        onIndexChanged: (index, item) {
          _onItemSelected(item);
          if (rowIndex == 0) {
            _setFirstRowFocused(true);
            _restoreNavbarToNormalPosition();
          }
        },
        onFocusChange: (has) {
          if (rowIndex == 0) {
            _setFirstRowFocused(has);
          }
        },
        autofocus: autofocusFirst,
        focusNode: autofocusFirst ? firstFocusNode : null,
        itemBuilder: (context, item, index, isFocused) {
          return MediaCard(
            title: item.displayTitle,
            subtitle: _yearFromItem(item),
            imageUrl: _posterUrl(item),
            width: cardWidth,
            aspectRatio: 2 / 3,
            seerrMediaType: item.mediaType,
            seerrStatus: item.mediaInfo?.status,
            focusColor: focusColor,
            cardFocusExpansion: cardExpansion,
            suppressFocusGlow: suppressFocusGlow,
            externalIsFocused: isFocused,
            onTap: () => _onItemTap(item),
            onHoverStart: () => _onItemSelected(item),
          );
        },
      ),
    );

    return _buildRowContainer(
      row: row,
      rowHeight: rowHeight / desktopScale,
      isLoading: row.isLoading && row.items.isEmpty,
      hasItems: row.items.isNotEmpty,
      scrollController: _getRowScroll(rowIndex),
      child: child,
    );
  }

  /// Posters and tiles both follow the poster size, so a row of tiles stays in
  /// proportion with the posters around it. Tiles keep their 180 by 90 at
  /// Medium. Discover stops at Extra Large, since a Grandparents row no longer
  /// fits on a TV.
  ({
    double imageHeight,
    double portraitWidth,
    double focusedWidth,
    double tileWidth,
    double tileHeight,
    double desktopScale,
  })
      _posterSizes() {
    final desktopScale = _prefs.get(UserPreferences.desktopUiScale).scaleFactor;
    final platformScale =
        PlatformDetection.isTV ? 0.8 * desktopScale : desktopScale;
    final posterSize = _prefs.get(UserPreferences.posterSize).upToExtraLarge;
    final imageHeight = modernImageHeight(posterSize, platformScale);
    final tileScale = posterSize.portraitHeight /
        PosterSize.medium.portraitHeight *
        desktopScale;
    return (
      imageHeight: imageHeight,
      portraitWidth: imageHeight * 2 / 3,
      focusedWidth: imageHeight * 16 / 9,
      tileWidth: 180 * tileScale,
      tileHeight: 90 * tileScale,
      desktopScale: desktopScale,
    );
  }

  static String _modernKey(SeerrDiscoverItem item) =>
      '${item.mediaType}:${item.id}';

  /// The same title can sit in several rows, so a card's grow state is keyed
  /// by its row too. Ratings stay cached under [_modernKey].
  static String _expansionKey(int rowIndex, SeerrDiscoverItem item) =>
      '$rowIndex|${_modernKey(item)}';

  static String? _posterUrl(SeerrDiscoverItem item) =>
      item.posterPath != null
      ? seerrImageUrl(_tmdbPosterBase, item.posterPath!)
      : null;

  static String? _modernFocusedImageUrl(SeerrDiscoverItem item) {
    final thumb = seerrThumbUrl(type: item.mediaType, tmdbId: '${item.id}');
    if (thumb != null) return thumb;
    final backdrop = item.backdropPath;
    if (backdrop != null && backdrop.isNotEmpty) {
      return seerrImageUrl(_tmdbBackdropBase, backdrop);
    }
    return _posterUrl(item);
  }

  void _primeModernRatings(SeerrDiscoverItem item) {
    if (!_prefs.get(UserPreferences.enableAdditionalRatings)) return;
    final key = _modernKey(item);
    if (!_modernRatingsRequested.add(key)) return;
    unawaited(
      GetIt.instance<MdbListRepository>()
          .getRatings(
            tmdbId: '${item.id}',
            mediaType: item.mediaType == 'tv' ? 'Series' : 'Movie',
          )
          .then((ratings) {
            if (!mounted || ratings == null || ratings.isEmpty) return;
            _modernRatings.value = {..._modernRatings.value, key: ratings};
          }),
    );
  }

  Widget _buildModernMediaRow(
    SeerrDiscoverRow row,
    int rowIndex, {
    required double rowLeftInset,
    bool autofocusFirst = false,
    FocusNode? firstFocusNode,
  }) {
    final sizes = _posterSizes();
    final desktopScale = sizes.desktopScale;
    final suppressFocusGlow = ThemeRegistry.active.borders.focusGlow.isNotEmpty;
    final focusColor = Color(_prefs.get(UserPreferences.focusColor).colorValue);
    final cardExpansion = _prefs.get(UserPreferences.cardFocusExpansion);
    final sideInset = 20 * desktopScale;
    final itemSpacing = cardExpansion && !PlatformDetection.useMobileUi
        ? MediaCard.focusGap(sizes.portraitWidth, minimum: 12.0 * desktopScale)
        : 12.0 * desktopScale;
    final maxDetailsWidth = (MediaQuery.sizeOf(context).width -
            rowLeftInset -
            MediaQuery.paddingOf(context).right -
            2 * sideInset)
        .clamp(sizes.portraitWidth, double.infinity)
        .toDouble();
    // A phone caps a grown card at the row width.
    final focusedWidth = PlatformDetection.useMobileUi
        ? sizes.focusedWidth.clamp(sizes.portraitWidth, maxDetailsWidth).toDouble()
        : sizes.focusedWidth;
    // A tap grows a card on touch screens, so the glide is for remotes and
    // keyboards only.
    final glide = PlatformDetection.useMobileUi
        ? null
        : (_rowGlide(rowIndex)..growth = focusedWidth - sizes.portraitWidth);
    final isCarousel = _isCarousel;
    final rowPadding = 5.0 * desktopScale;
    // Carousel cards carry no label or details, since the panel under the
    // row shows them.
    final cardsHeight = sizes.imageHeight +
        (isCarousel
            ? 0.0
            : (_showsCardDetails
                      ? modernMetadataBudget(
                          _prefs,
                          UserPreferences.detailsRatings,
                        )
                      : modernLabelBudget) *
                  desktopScale) +
        2 * rowPadding;
    final panelExtent = isCarousel
        ? carouselPanelGap(desktopScale) + carouselPanelHeight(desktopScale)
        : 0.0;
    final rowHeight = cardsHeight + panelExtent;
    final scrollController = _getRowScroll(rowIndex);

    final child = NotificationListener<ScrollNotification>(
      onNotification: _loadMoreOnScroll(row, rowIndex),
      child: LockedFocusRow<SeerrDiscoverItem>(
        key: _getRowKey(rowIndex),
        items: row.items,
        hubKey: 'seerr_discover_media_${rowIndex}_${row.key}',
        controller: scrollController,
        itemExtent: sizes.portraitWidth,
        itemSpacing: itemSpacing,
        leadingPadding: sideInset,
        glide: glide,
        height: cardsHeight,
        clipBehavior: Clip.none,
        padding: EdgeInsets.fromLTRB(sideInset, rowPadding, sideInset, rowPadding),
        onLeftEdge: _onRowLeftEdge,
        onVerticalNavigation: (isUp) => _onRowVerticalNavigation(rowIndex, isUp),
        onTap: (index, item) => _onItemTap(item),
        onIndexChanged: (index, item) {
          _onItemSelected(item);
          if (isCarousel) _carouselIndex(rowIndex).value = index;
          _primeModernRatings(item);
          if (rowIndex == 0) {
            _setFirstRowFocused(true);
            _restoreNavbarToNormalPosition();
          }
        },
        onFocusChange: (has) {
          if (rowIndex == 0) {
            _setFirstRowFocused(has);
          }
        },
        autofocus: autofocusFirst,
        focusNode: autofocusFirst ? firstFocusNode : null,
        itemBuilder: (context, item, index, isFocused) {
          final key = _expansionKey(rowIndex, item);
          final isTouch = PlatformDetection.useMobileUi &&
              InputModeTracker.of(context) == InputMode.pointer;
          // How far the card has grown, from 0 to 1, and whether it shows as
          // focused. Without a glide a card is only ever all or nothing.
          Widget buildCard(double open, bool highlighted) {
            final expanded = open > 0;
            final width =
                sizes.portraitWidth * (1 - open) + focusedWidth * open;
            final posterUrl = _posterUrl(item);
            final imageUrl =
                expanded ? _modernFocusedImageUrl(item) : posterUrl;
            final posterOpacity = modernPosterOpacity(open);
            final card = MediaCard(
              title: isCarousel ? null : item.displayTitle,
              subtitle: isCarousel ? null : _yearFromItem(item),
              showLabel: !isCarousel,
              imageUrl: imageUrl,
              width: width,
              // A growing card keeps its height while it widens.
              aspectRatio: !expanded
                  ? 2 / 3
                  : (glide == null ? 16 / 9 : width / sizes.imageHeight),
              imageUnderlays: [
                if (posterUrl != null &&
                    posterUrl != imageUrl &&
                    posterOpacity > 0)
                  Positioned(
                    left: 0,
                    top: 0,
                    bottom: 0,
                    width: sizes.portraitWidth,
                    child: Opacity(
                      opacity: posterOpacity,
                      child: BoundedNetworkImage(
                        imageUrl: posterUrl,
                        fit: BoxFit.cover,
                        fadeInDuration: Duration.zero,
                        maxWidth: MediaCard.decodeMaxWidthFor(2 / 3),
                      ),
                    ),
                  ),
              ],
              imageSourceAspectRatio:
                  glide != null && expanded ? 16 / 9 : null,
              seerrMediaType: item.mediaType,
              seerrStatus: item.mediaInfo?.status,
              focusColor: focusColor,
              cardFocusExpansion: false,
              suppressFocusGlow: suppressFocusGlow,
              externalIsFocused: highlighted,
              onTap: () {
                if (isTouch) {
                  if (_modernExpansion.tapToOpen(key)) {
                    _onItemTap(item);
                  } else {
                    _onItemSelected(item);
                    _primeModernRatings(item);
                    if (isCarousel) _carouselIndex(rowIndex).value = index;
                  }
                  return;
                }
                _modernExpansion.clearPointer();
                _onItemTap(item);
              },
              onHoverStart: () {
                _onItemSelected(item);
                if (isCarousel) _carouselIndex(rowIndex).value = index;
                _modernExpansion.hoveredKey.value = key;
                _primeModernRatings(item);
              },
              onHoverEnd: () {
                if (_modernExpansion.hoveredKey.value == key) {
                  _modernExpansion.hoveredKey.value = null;
                }
              },
            );
            return ModernExpandingCard(
              card: card,
              prefs: _prefs,
              open: glide != null ? open : null,
              details: _showsCardDetails && open >= modernDetailsStart
                  ? ModernHoverBuilder(
                      expansion: _modernExpansion,
                      cardKey: key,
                      controller: scrollController,
                      builder: (context, hovered) =>
                          ValueListenableBuilder<Map<String, Map<String, double>>>(
                        valueListenable: _modernRatings,
                        builder: (context, ratings, _) => ModernCardDetails(
                          prefs: _prefs,
                          ratingSettings: UserPreferences.detailsRatings,
                          cardWidth: width,
                          detailsWidth: modernDetailsWidth(
                            controller: scrollController,
                            index: index,
                            itemCount: row.items.length,
                            itemExtent: sizes.portraitWidth,
                            itemSpacing: itemSpacing,
                            focusedWidth: focusedWidth,
                            maxWidth: maxDetailsWidth,
                            leadingInset: sideInset,
                            trailingInset: sideInset,
                            hovered: hovered,
                          ),
                          overview: item.overview,
                          communityRating: (item.voteAverage ?? 0) > 0
                              ? item.voteAverage
                              : null,
                          additionalRatings:
                              ratings[_modernKey(item)] ?? const {},
                        ),
                      ),
                    )
                  : null,
            );
          }

          if (glide != null) {
            return ModernGlideBuilder(
              glide: glide,
              expansion: _modernExpansion,
              cardKey: key,
              index: index,
              prefs: _prefs,
              builder: (context, open, hovered) =>
                  buildCard(open, isFocused || hovered),
            );
          }
          return SelectorBuilder<bool>(
            listenable: _modernExpansion.listenable,
            select: () => _modernExpansion.isExpanded(
              key,
              isFocused: isFocused,
              isTouch: isTouch,
            ),
            builder: (context, expanded) =>
                buildCard(expanded ? 1 : 0, expanded),
          );
        },
      ),
    );

    // The container adds back the 10 the row's own padding takes.
    return _buildRowContainer(
      row: row,
      rowHeight: (rowHeight - 2 * rowPadding) / desktopScale,
      isLoading: row.isLoading && row.items.isEmpty,
      hasItems: row.items.isNotEmpty,
      scrollController: scrollController,
      modernRow: true,
      carouselRow: isCarousel,
      child: !isCarousel
          ? child
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                child,
                SizedBox(height: carouselPanelGap(desktopScale)),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: sideInset),
                  child: SizedBox(
                    height: carouselPanelHeight(desktopScale),
                    child: _buildCarouselPanel(row, rowIndex, desktopScale),
                  ),
                ),
              ],
            ),
    );
  }

  /// Shows the row's focused or hovered title.
  Widget _buildCarouselPanel(
    SeerrDiscoverRow row,
    int rowIndex,
    double desktopScale,
  ) {
    final duration =
        _prefs.get(UserPreferences.modernCardTransitionSpeed).duration;
    return ValueListenableBuilder<int>(
      valueListenable: _carouselIndex(rowIndex),
      builder: (context, index, _) {
        if (row.items.isEmpty) return const SizedBox.shrink();
        final item = row.items[index.clamp(0, row.items.length - 1)];
        final key = _modernKey(item);
        _primeModernRatings(item);
        // Only this item's ratings, so other rows' fetches don't rebuild it.
        return SelectorBuilder<Map<String, double>?>(
          listenable: _modernRatings,
          select: () => _modernRatings.value[key],
          builder: (context, ratings) {
            final panelItem = _carouselPanelItem(item);
            final backdrop = item.backdropPath;
            return AnimatedSwitcher(
              duration: duration,
              layoutBuilder: (current, previous) => Stack(
                fit: StackFit.expand,
                children: [...previous, ?current],
              ),
              child: CarouselPanel(
                key: ValueKey(key),
                item: panelItem,
                desktopScale: desktopScale,
                backdropUrl: backdrop != null && backdrop.isNotEmpty
                    ? seerrImageUrl(_tmdbBackdropBase, backdrop)
                    : null,
                ratings: CarouselPanel.homeRatings(
                  panelItem,
                  _prefs,
                  additionalRatings: ratings ?? const {},
                  settings: UserPreferences.detailsRatings,
                ),
                showOverview:
                    !_prefs.get(UserPreferences.hideHomeMediaDescription),
              ),
            );
          },
        );
      },
    );
  }

  static AggregatedItem _carouselPanelItem(SeerrDiscoverItem item) {
    final rating = item.contentRating;
    return AggregatedItem(
      id: '${item.id}',
      serverId: 'seerr',
      rawData: {
        'Name': item.displayTitle,
        'Type': item.mediaType == 'tv' ? 'Series' : 'Movie',
        'Overview': item.overview ?? '',
        'ProductionYear': ?int.tryParse(_yearFromItem(item) ?? ''),
        if (rating != null && rating.isNotEmpty) 'OfficialRating': rating,
        if ((item.voteAverage ?? 0) > 0) 'CommunityRating': item.voteAverage,
      },
    );
  }

  Widget _buildShortcutsRow(
    SeerrDiscoverRow row,
    int rowIndex, {
    bool autofocusFirst = false,
    FocusNode? firstFocusNode,
  }) {
    final l10n = AppLocalizations.of(context);
    final sizes = _posterSizes();
    final desktopScale = sizes.desktopScale;
    final shortcuts = SeerrShortcut.withoutDiscover;
    final backdrops = pickShortcutBackdrops(
      shortcuts: shortcuts,
      movieBackdrops: _backdropPathsFor(row.items, 'movie'),
      tvBackdrops: _backdropPathsFor(row.items, 'tv'),
    );

    final focusKey = _getRowKey(rowIndex);
    final child = LockedFocusRow<SeerrShortcut>(
      key: focusKey,
      items: shortcuts,
      hubKey: 'seerr_discover_shortcuts_$rowIndex',
      controller: _getRowScroll(rowIndex),
      itemExtent: sizes.tileWidth,
      itemSpacing: 12 * desktopScale,
      height: sizes.tileHeight,
      clipBehavior: Clip.none,
      padding: EdgeInsets.fromLTRB(
        20 * desktopScale,
        5 * desktopScale,
        20 * desktopScale,
        5 * desktopScale,
      ),
      onLeftEdge: _onRowLeftEdge,
      onVerticalNavigation: (isUp) => _onRowVerticalNavigation(rowIndex, isUp),
      onTap: (index, shortcut) => shortcut.open(context),
      onIndexChanged: (index, shortcut) {
        if (rowIndex == 0) {
          _setFirstRowFocused(true);
          _restoreNavbarToNormalPosition();
        }
      },
      onFocusChange: (has) {
        if (rowIndex == 0) {
          _setFirstRowFocused(has);
        }
      },
      autofocus: autofocusFirst,
      focusNode: autofocusFirst ? firstFocusNode : null,
      itemBuilder: (context, shortcut, index, isFocused) {
        final backdrop = backdrops[shortcut];
        return _GenreCard(
          width: sizes.tileWidth,
          height: sizes.tileHeight,
          name: shortcut.label(l10n),
          imageUrl: backdrop == null
              ? null
              : seerrImageUrl(_tmdbBackdropBase, backdrop),
          icon: shortcut.icon,
          externalIsFocused: isFocused,
          onTap: () => shortcut.open(context),
        );
      },
    );

    return _buildRowContainer(
      row: row,
      rowHeight: sizes.tileHeight / desktopScale + 10,
      isLoading: false,
      hasItems: true,
      scrollController: _getRowScroll(rowIndex),
      child: child,
    );
  }

  List<String> _backdropPathsFor(
    List<SeerrDiscoverItem> items,
    String mediaType,
  ) => [
    for (final item in items)
      if (item.mediaType == mediaType && (item.backdropPath?.isNotEmpty ?? false))
        item.backdropPath!,
  ];

  Widget _buildGenreRow(
    SeerrDiscoverRow row,
    int rowIndex, {
    bool isFirstVisibleRow = false,
    bool autofocusFirst = false,
    FocusNode? firstFocusNode,
  }) {
    final mediaType = row.type == SeerrRowType.movieGenres ? 'movie' : 'tv';
    final sizes = _posterSizes();
    final desktopScale = sizes.desktopScale;

    final focusKey = _getRowKey(rowIndex);
    final child = LockedFocusRow<SeerrGenre>(
      key: focusKey,
      items: row.genres,
      hubKey: 'seerr_discover_genres_${rowIndex}_${row.key}',
      controller: _getRowScroll(rowIndex),
      itemExtent: sizes.tileWidth,
      itemSpacing: 12 * desktopScale,
      height: sizes.tileHeight,
      clipBehavior: Clip.none,
      padding: EdgeInsets.fromLTRB(
        20 * desktopScale,
        5 * desktopScale,
        20 * desktopScale,
        5 * desktopScale,
      ),
      onLeftEdge: _onRowLeftEdge,
      onVerticalNavigation: (isUp) => _onRowVerticalNavigation(rowIndex, isUp),
      onTap: (index, genre) {
        final uri = Uri(
          path: Destinations.seerrBrowse,
          queryParameters: {
            'filterId': genre.id.toString(),
            'filterName': genre.name,
            'mediaType': mediaType,
            'filterType': 'genre',
          },
        );
        context.push(uri.toString());
      },
      onIndexChanged: (index, genre) {
        if (rowIndex == 0) {
          _setFirstRowFocused(true);
          _restoreNavbarToNormalPosition();
        }
      },
      onFocusChange: (has) {
        if (rowIndex == 0) {
          _setFirstRowFocused(has);
        }
      },
      autofocus: autofocusFirst,
      focusNode: autofocusFirst ? firstFocusNode : null,
      itemBuilder: (context, genre, index, isFocused) {
        final backdrop = seerrGenreBackdropUrl(genre.id, genre.backdrops);
        return _GenreCard(
          width: sizes.tileWidth,
          height: sizes.tileHeight,
          name: genre.name,
          imageUrl: backdrop,
          externalIsFocused: isFocused,
          onTap: () {
            final uri = Uri(
              path: Destinations.seerrBrowse,
              queryParameters: {
                'filterId': genre.id.toString(),
                'filterName': genre.name,
                'mediaType': mediaType,
                'filterType': 'genre',
              },
            );
            context.push(uri.toString());
          },
        );
      },
    );

    return _buildRowContainer(
      row: row,
      rowHeight: sizes.tileHeight / desktopScale,
      isLoading: row.isLoading && row.genres.isEmpty,
      hasItems: row.genres.isNotEmpty,
      scrollController: _getRowScroll(rowIndex),
      child: child,
    );
  }

  Widget _buildNetworkRow(
    SeerrDiscoverRow row,
    int rowIndex, {
    bool isFirstVisibleRow = false,
    bool autofocusFirst = false,
    FocusNode? firstFocusNode,
  }) {
    final sizes = _posterSizes();
    final desktopScale = sizes.desktopScale;

    final focusKey = _getRowKey(rowIndex);
    final child = LockedFocusRow<SeerrNetwork>(
      key: focusKey,
      items: row.networks,
      hubKey: 'seerr_discover_networks_${rowIndex}_${row.key}',
      controller: _getRowScroll(rowIndex),
      itemExtent: sizes.tileWidth,
      itemSpacing: 12 * desktopScale,
      height: sizes.tileHeight,
      clipBehavior: Clip.none,
      padding: EdgeInsets.fromLTRB(
        20 * desktopScale,
        5 * desktopScale,
        20 * desktopScale,
        5 * desktopScale,
      ),
      onLeftEdge: _onRowLeftEdge,
      onVerticalNavigation: (isUp) => _onRowVerticalNavigation(rowIndex, isUp),
      onTap: (index, network) {
        final uri = Uri(
          path: Destinations.seerrBrowse,
          queryParameters: {
            'filterId': network.id.toString(),
            'filterName': network.name,
            'mediaType': 'tv',
            'filterType': 'network',
          },
        );
        context.push(uri.toString());
      },
      onIndexChanged: (index, network) {
        if (rowIndex == 0) {
          _setFirstRowFocused(true);
          _restoreNavbarToNormalPosition();
        }
      },
      onFocusChange: (has) {
        if (rowIndex == 0) {
          _setFirstRowFocused(has);
        }
      },
      autofocus: autofocusFirst,
      focusNode: autofocusFirst ? firstFocusNode : null,
      itemBuilder: (context, network, index, isFocused) {
        return _LogoCard(
          width: sizes.tileWidth,
          height: sizes.tileHeight,
          name: network.name,
          logoUrl: network.logoPath,
          externalIsFocused: isFocused,
          onTap: () {
            final uri = Uri(
              path: Destinations.seerrBrowse,
              queryParameters: {
                'filterId': network.id.toString(),
                'filterName': network.name,
                'mediaType': 'tv',
                'filterType': 'network',
              },
            );
            context.push(uri.toString());
          },
        );
      },
    );

    return _buildRowContainer(
      row: row,
      rowHeight: sizes.tileHeight / desktopScale,
      isLoading: row.isLoading && row.networks.isEmpty,
      hasItems: row.networks.isNotEmpty,
      scrollController: _getRowScroll(rowIndex),
      child: child,
    );
  }

  Widget _buildStudioRow(
    SeerrDiscoverRow row,
    int rowIndex, {
    bool isFirstVisibleRow = false,
    bool autofocusFirst = false,
    FocusNode? firstFocusNode,
  }) {
    final sizes = _posterSizes();
    final desktopScale = sizes.desktopScale;

    final focusKey = _getRowKey(rowIndex);
    final child = LockedFocusRow<SeerrStudio>(
      key: focusKey,
      items: row.studios,
      hubKey: 'seerr_discover_studios_${rowIndex}_${row.key}',
      controller: _getRowScroll(rowIndex),
      itemExtent: sizes.tileWidth,
      itemSpacing: 12 * desktopScale,
      height: sizes.tileHeight,
      clipBehavior: Clip.none,
      padding: EdgeInsets.fromLTRB(
        20 * desktopScale,
        5 * desktopScale,
        20 * desktopScale,
        5 * desktopScale,
      ),
      onLeftEdge: _onRowLeftEdge,
      onVerticalNavigation: (isUp) => _onRowVerticalNavigation(rowIndex, isUp),
      onTap: (index, studio) {
        final uri = Uri(
          path: Destinations.seerrBrowse,
          queryParameters: {
            'filterId': studio.id.toString(),
            'filterName': studio.name,
            'mediaType': 'movie',
            'filterType': 'studio',
          },
        );
        context.push(uri.toString());
      },
      onIndexChanged: (index, studio) {
        if (rowIndex == 0) {
          _setFirstRowFocused(true);
          _restoreNavbarToNormalPosition();
        }
      },
      onFocusChange: (has) {
        if (rowIndex == 0) {
          _setFirstRowFocused(has);
        }
      },
      autofocus: autofocusFirst,
      focusNode: autofocusFirst ? firstFocusNode : null,
      itemBuilder: (context, studio, index, isFocused) {
        return _LogoCard(
          width: sizes.tileWidth,
          height: sizes.tileHeight,
          name: studio.name,
          logoUrl: studio.logoPath,
          externalIsFocused: isFocused,
          onTap: () {
            final uri = Uri(
              path: Destinations.seerrBrowse,
              queryParameters: {
                'filterId': studio.id.toString(),
                'filterName': studio.name,
                'mediaType': 'movie',
                'filterType': 'studio',
              },
            );
            context.push(uri.toString());
          },
        );
      },
    );

    return _buildRowContainer(
      row: row,
      rowHeight: sizes.tileHeight / desktopScale,
      isLoading: row.isLoading && row.studios.isEmpty,
      hasItems: row.studios.isNotEmpty,
      scrollController: _getRowScroll(rowIndex),
      child: child,
    );
  }

  static String? _yearFromItem(SeerrDiscoverItem item) {
    final date = item.releaseDate ?? item.firstAirDate;
    if (date == null || date.length < 4) return null;
    return date.substring(0, 4);
  }
}
class _Backdrop extends StatelessWidget {
  final String? url;
  const _Backdrop({this.url});

  @override
  Widget build(BuildContext context) {
    return FullscreenBackdropSwitcher(
      imageUrl: url,
      duration: const Duration(milliseconds: 600),
      fadeInDuration: Duration.zero,
    );
  }
}

class _GradientScrim extends StatelessWidget {
  const _GradientScrim();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColorScheme.scrim.withValues(alpha: 0.8),
            AppColorScheme.scrim.withValues(alpha: 0.33),
            AppColorScheme.scrim.withValues(alpha: 0.87),
          ],
          stops: [0.0, 0.25, 0.6],
        ),
      ),
      child: const SizedBox.expand(),
    );
  }
}

class _InfoPanel extends StatelessWidget {
  final SeerrDiscoverItem? item;
  final double topInset;
  final double leftInset;
  const _InfoPanel({this.item, required this.topInset, this.leftInset = 48.0});

  @override
  Widget build(BuildContext context) {
    if (item == null) return const SizedBox(height: 120);

    final theme = Theme.of(context);
    final glow = ThemeRegistry.active.textGlow.isNotEmpty;
    final accentTitles = AppColorScheme.accentTitles;
    final shadows = [
      Shadow(
        blurRadius: 4,
        color: glow
            ? Colors.black
            : AppColorScheme.scrim.withValues(alpha: 0.54),
      ),
      if (glow)
        const Shadow(
          blurRadius: 10,
          color: Colors.black,
        ),
    ];
    final year = _SeerrDiscoverScreenState._yearFromItem(item!);
    final rating = item!.voteAverage;
    final l10n = AppLocalizations.of(context);
    final mediaType = item!.mediaType == 'tv' ? l10n.series : l10n.movie;

    final secondaryColor = accentTitles
        ? AppColorScheme.accentSecondary
        : AppColorScheme.onSurface.withValues(alpha: 0.7);
    final tertiaryColor = accentTitles
        ? AppColorScheme.accentSecondary
        : AppColorScheme.onSurface.withValues(alpha: 0.54);
    final overviewColor = accentTitles
        ? AppColorScheme.accentSecondary
        : AppColorScheme.onSurface.withValues(alpha: 0.8);

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      child: Padding(
        key: ValueKey(item!.id),
        padding: EdgeInsets.fromLTRB(leftInset, topInset, 48, 2),
        child: SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                item!.displayTitle,
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: AppColorScheme.onSurface,
                  fontWeight: FontWeight.bold,
                  shadows: shadows,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Row(
                children: [
                  if (year != null)
                    Text(year,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: secondaryColor,
                          shadows: shadows,
                        )),
                  if (year != null && rating != null)
                    const SizedBox(width: 12),
                  if (rating != null)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.star, size: 16, color: AppColors.orange500),
                        const SizedBox(width: 4),
                        Text(
                          rating.toStringAsFixed(1),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: secondaryColor,
                            shadows: shadows,
                          ),
                        ),
                      ],
                    ),
                  const SizedBox(width: 12),
                  Text(mediaType,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: tertiaryColor,
                        shadows: shadows,
                      )),
                ],
              ),
              const SizedBox(height: 4),
              SizedBox(
                height: (theme.textTheme.bodySmall?.fontSize ?? 12) * 1.4 * 3 + 8.0,
                child: item!.overview != null && item!.overview!.isNotEmpty
                    ? Text(
                        item!.overview!,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: overviewColor,
                          shadows: shadows,
                          height: 1.4,
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      )
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GenreCard extends StatefulWidget {
  final double width;
  final double height;
  final String name;
  final String? imageUrl;
  final IconData? icon;
  final VoidCallback? onTap;
  final bool? externalIsFocused;

  const _GenreCard({
    required this.width,
    required this.height,
    required this.name,
    this.imageUrl,
    this.icon,
    this.onTap,
    this.externalIsFocused,
  });

  @override
  State<_GenreCard> createState() => _GenreCardState();
}

class _GenreCardState extends State<_GenreCard> with FocusStateMixin {

  @override
  Widget build(BuildContext context) {
    final focusColor =
        Color(GetIt.instance<UserPreferences>().get(UserPreferences.focusColor).colorValue);
    final externallyDriven = widget.externalIsFocused != null;
    // The row drives focus and knows nothing about the mouse, so hovering has
    // to count too. Same rule as MediaCard.
    final effectiveFocused = externallyDriven
        ? (widget.externalIsFocused! || hovered)
        : (focused || hovered);

    final inner = GestureDetector(
      onTap: widget.onTap,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setHovered(true),
        onExit: (_) => setHovered(false),
        child: AnimatedScale(
          scale: effectiveFocused ? 1.05 : 1.0,
          duration: const Duration(milliseconds: 150),
          child: SizedBox(
            width: widget.width,
            height: widget.height,
            child: ClipRRect(
              borderRadius: AppRadius.circular(8),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (widget.imageUrl != null)
                    OfflineAwareImage(
                      imageUrl: widget.imageUrl!,
                      fit: BoxFit.cover,
                      errorWidget: (_, _, _) => Container(
                        color: AppColorScheme.surfaceVariant,
                      ),
                    )
                  else
                    Container(color: AppColorScheme.surfaceVariant),
                  // A genre card carries its name across the middle. A
                  // shortcut keeps the bottom gradient its lower-left label
                  // needs, with the icon positioned inline with the text.
                  if (widget.icon != null)
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            AppColorScheme.scrim.withValues(alpha: 0),
                            AppColorScheme.scrim.withValues(alpha: 0.73),
                          ],
                        ),
                      ),
                    ),
                  if (widget.icon == null)
                    SeerrGenreLabel(name: widget.name)
                  else
                    Positioned(
                      bottom: 8,
                      left: 8,
                      right: 8,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(
                            widget.icon,
                            size: 16,
                            color: AppColorScheme.onSurface,
                            shadows: [
                              Shadow(
                                blurRadius: 4,
                                color: AppColorScheme.scrim,
                              ),
                            ],
                          ),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              widget.name,
                              style: TextStyle(
                                color: AppColorScheme.onSurface,
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                                shadows: [
                                  Shadow(
                                    blurRadius: 4,
                                    color: AppColorScheme.scrim,
                                  ),
                                ],
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (effectiveFocused)
                    Container(
                      decoration: BoxDecoration(
                        border: Border.fromBorderSide(
                          ThemeRegistry.active.borders.focusBorder.copyWith(
                            color: focusColor,
                            width: 2,
                          ),
                        ),
                        borderRadius: AppRadius.circular(8),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    if (externallyDriven) return inner;

    return Focus(
      onKeyEvent: (_, event) {
        if (!event.logicalKey.isSelectKey) return KeyEventResult.ignored;
        if (event is KeyDownEvent) {
          widget.onTap?.call();
        }
        return KeyEventResult.handled;
      },
      onFocusChange: setFocused,
      child: inner,
    );
  }
}

class _LogoCard extends StatefulWidget {
  final double width;
  final double height;
  final String name;
  final String? logoUrl;
  final VoidCallback? onTap;
  final bool? externalIsFocused;

  const _LogoCard({
    required this.width,
    required this.height,
    required this.name,
    this.logoUrl,
    this.onTap,
    this.externalIsFocused,
  });

  @override
  State<_LogoCard> createState() => _LogoCardState();
}

class _LogoCardState extends State<_LogoCard> with FocusStateMixin {

  @override
  Widget build(BuildContext context) {
    final focusColor =
        Color(GetIt.instance<UserPreferences>().get(UserPreferences.focusColor).colorValue);
    final externallyDriven = widget.externalIsFocused != null;
    // The row drives focus and knows nothing about the mouse, so hovering has
    // to count too. Same rule as MediaCard.
    final effectiveFocused = externallyDriven
        ? (widget.externalIsFocused! || hovered)
        : (focused || hovered);

    final inner = GestureDetector(
      onTap: widget.onTap,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setHovered(true),
        onExit: (_) => setHovered(false),
        child: AnimatedScale(
          scale: effectiveFocused ? 1.05 : 1.0,
          duration: const Duration(milliseconds: 150),
          child: SizedBox(
            width: widget.width,
            height: widget.height,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: AppColorScheme.surface,
                borderRadius: AppRadius.circular(8),
                border: effectiveFocused
                    ? Border.fromBorderSide(
                        ThemeRegistry.active.borders.focusBorder.copyWith(
                          color: focusColor,
                          width: 2,
                        ),
                      )
                    : null,
              ),
              child: widget.logoUrl != null
                  ? Padding(
                      padding: const EdgeInsets.all(16),
                      child: OfflineAwareImage(
                        imageUrl: widget.logoUrl!,
                        fit: BoxFit.contain,
                        errorWidget: (_, _, _) => Center(
                          child: Text(
                            widget.name,
                            style: TextStyle(
                              color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                              fontSize: 13,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    )
                  : Center(
                      child: Text(
                        widget.name,
                        style: TextStyle(
                          color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                          fontSize: 13,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );

    if (externallyDriven) return inner;

    return Focus(
      onKeyEvent: (_, event) {
        if (!event.logicalKey.isSelectKey) return KeyEventResult.ignored;
        if (event is KeyDownEvent) {
          widget.onTap?.call();
        }
        return KeyEventResult.handled;
      },
      onFocusChange: setFocused,
      child: inner,
    );
  }
}

class _RequestsEntryButton extends StatefulWidget {
  final FocusNode focusNode;
  final int badgeCount;
  final VoidCallback onTap;
  final VoidCallback onDown;
  final VoidCallback onUp;

  /// The requests list's icon and title unless given.
  final IconData icon;
  final String? label;

  const _RequestsEntryButton({
    required this.focusNode,
    this.badgeCount = 0,
    required this.onTap,
    required this.onDown,
    required this.onUp,
    this.icon = Icons.move_to_inbox_outlined,
    this.label,
  });

  @override
  State<_RequestsEntryButton> createState() => _RequestsEntryButtonState();
}

class _RequestsEntryButtonState extends State<_RequestsEntryButton>
    with FocusStateMixin {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Focus(
      focusNode: widget.focusNode,
      onFocusChange: setFocused,
      onKeyEvent: (node, event) {
        if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
          return KeyEventResult.ignored;
        }
        final key = event.logicalKey;
        if (key.isSelectKey) {
          widget.onTap();
          return KeyEventResult.handled;
        }
        if (key.isDownKey) {
          widget.onDown();
          return KeyEventResult.handled;
        }
        if (key.isUpKey) {
          widget.onUp();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setHovered(true),
        onExit: (_) => setHovered(false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedScale(
            scale: showFocusBorder ? 1.05 : 1.0,
            duration: const Duration(milliseconds: 120),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 120),
              decoration: BoxDecoration(
                borderRadius: AppRadius.circular(999),
                border: Border.fromBorderSide(
                  ThemeRegistry.active.borders.chipBorder.copyWith(
                    color: showFocusBorder
                        ? focusColor
                        : AppColorScheme.onSurface.withValues(alpha: 0.24),
                    width: showFocusBorder ? 2 : 1,
                  ),
                ),
                boxShadow: showFocusBorder
                    ? ThemeRegistry.active.borders.focusGlow
                    : null,
              ),
              child: ClipRRect(
                borderRadius: AppRadius.circular(999),
                child: adaptiveGlass(
                  context: context,
                  fallbackColor: AppColorScheme.surface.withValues(alpha: 0.8),
                  cornerRadius: 999,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          widget.icon,
                          color: AppColorScheme.onSurface.withValues(
                            alpha: 0.7,
                          ),
                          size: 18,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          widget.label ?? l10n.seerrRequestsTitle,
                          style: TextStyle(
                            color: AppColorScheme.onSurface,
                            fontSize: 13.5,
                          ),
                        ),
                        if (widget.badgeCount > 0) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 1,
                            ),
                            decoration: BoxDecoration(
                              color: AppColorScheme.accent,
                              borderRadius: AppRadius.circular(10),
                            ),
                            child: Text(
                              '${widget.badgeCount}',
                              style: TextStyle(
                                color: AppColorScheme.onAccent,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
