import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:intl/intl.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../data/repositories/seerr_repository.dart';
import '../../../data/services/seerr/seerr_api_models.dart';
import '../../../data/services/seerr/arr_queue.dart';
import '../../../data/services/seerr/seerr_download_progress.dart';
import '../../../data/services/seerr/seerr_models.dart';
import '../../../data/viewmodels/seerr_issues_view_model.dart';
import '../../../data/viewmodels/seerr_requests_view_model.dart';
import '../../mixins/focus_state_mixin.dart';
import '../../navigation/destinations.dart';
import '../../navigation/route_lifecycle_observer.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/seerr_preferences.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/platform_detection.dart';
import '../../widgets/adaptive/adaptive_dialog.dart';
import '../../widgets/adaptive/adaptive_glass.dart';
import '../../widgets/navigation_layout.dart';
import '../../widgets/overlay_sheet.dart';
import '../../widgets/seerr_download_progress_bar.dart';
import '../../widgets/seerr/seerr_media_type_badge.dart';
import '../../widgets/seerr/seerr_image_urls.dart';
import '../../widgets/seerr/seerr_request_tile_caption.dart';
import '../../widgets/seerr/seerr_text_field.dart';
import '../../widgets/skeleton/skeleton_library_grid.dart';
import '../../widgets/status_pill.dart';
import '../../widgets/seerr/seerr_tv_controls.dart';
import '../../widgets/track_selector_dialog.dart';
import '../../../l10n/app_localizations.dart';
import '../../util/error_message.dart';
import '../../widgets/focus/focusable_wrapper.dart';
import '../../widgets/bottom_nav/bottom_navbar.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../../widgets/offline_aware_image.dart';

// w342, like the other Seerr screens. w200 is too soft once the grid
// enlarges it.
const _tmdbPosterBase = 'https://image.tmdb.org/t/p/w342';

/// Row height for the request card, the issue card and the skeleton. Shared
/// so a card does not jump when it loads. Fits the worst case: title, status
/// or progress bar, requester, date and actions.
const double _cardHeight = 175;

/// Poster width on the stacked card. Keeps a 1.59 ratio with [_cardHeight].
const double _cardPosterWidth = 110;

/// Inset a grid card spends inside its cell so the focus scale has room.
/// Both [_SeerrRequestsScreenState._tileGrid] and [_RequestCardState.build]
/// need the same number, one to reserve it and one to spend it.
const double _tileFocusInset = 12;

/// Behind the action buttons on a poster. Dark enough for the icon colours on
/// a bright poster.
const Color _posterActionBackdrop = Color(0xB3000000);

double _uiScale() => PlatformDetection.useDesktopUi
    ? GetIt.instance<UserPreferences>()
          .get(UserPreferences.desktopUiScale)
          .scaleFactor
    : 1.0;

/// Timestamps arrive as ISO strings. Parse them so intl can format for the
/// locale.
String _formatRequestDate(BuildContext context, String? iso) {
  if (iso == null || iso.isEmpty) return '';
  final parsed = DateTime.tryParse(iso);
  if (parsed == null) return '';
  final locale = Localizations.localeOf(context).toString();
  return DateFormat.yMMMd(locale).format(parsed.toLocal());
}

/// Poster grid on desktop and TV, stacked card on phone and tablet.
///
/// On TV both `useMobileUi` and `useDesktopUi` are false, so "not mobile" is
/// the check that covers desktop and TV together.
bool get _usesTileGrid => !PlatformDetection.useMobileUi;

/// Foreground that stays readable on a filled status-colored button.
Color _onStatusColor(Color background) =>
    ThemeData.estimateBrightnessForColor(background) == Brightness.light
    ? Colors.black87
    : Colors.white;

class SeerrRequestsScreen extends StatefulWidget {
  final int initialTab;

  const SeerrRequestsScreen({super.key, this.initialTab = 0});

  @override
  State<SeerrRequestsScreen> createState() => _SeerrRequestsScreenState();
}

class _SeerrRequestsScreenState extends State<SeerrRequestsScreen>
    with RouteAware {
  SeerrRequestsViewModel? _requestsVm;
  SeerrIssuesViewModel? _issuesVm;
  bool _initializing = true;
  int _tab = 0;
  bool _issuesLoaded = false;

  /// Silo with requests off but issues on: the Issues tab alone.
  bool _issuesOnly = false;
  final _requestsScroll = ScrollController();
  final _issuesScroll = ScrollController();
  // Never attached. As the initial focus target it keeps RequestInitialFocus
  // from parking focus in the sidebar before the items load. Once items load
  // the selected tab header automatically grabs focus at that time
  final _initialFocusNode = FocusNode(debugLabel: 'seerrInitialContent');
  final _animatedRequestIds = <int>{};
  final _animatedIssueIds = <int>{};

  /// The card that takes focus after a removal, so the remote doesn't lose it.
  int? _refocusRequestId;
  int _refocusTick = 0;
  bool _removeConfirmOpen = false;

  @override
  void initState() {
    super.initState();
    _tab = widget.initialTab;
    _issuesLoaded = _tab == 1;
    _requestsScroll.addListener(_onRequestsScroll);
    _issuesScroll.addListener(_onIssuesScroll);
    _init();
  }

  Future<void> _init() async {
    final repo = await GetIt.instance.getAsync<SeerrRepository>();
    await repo.ensureInitialized();
    final prefs = GetIt.instance<SeerrPreferences>();
    final requestsVm = SeerrRequestsViewModel(repo, prefs);
    final issuesVm = SeerrIssuesViewModel(repo);
    requestsVm.addListener(_onChanged);
    issuesVm.addListener(_onChanged);

    if (!mounted) {
      requestsVm.dispose();
      issuesVm.dispose();
      return;
    }

    setState(() {
      _requestsVm = requestsVm;
      _issuesVm = issuesVm;
      _initializing = false;
      _issuesOnly = repo.siloIssuesOnly;
      if (_issuesOnly) {
        _tab = 1;
        _issuesLoaded = true;
      }
    });

    if (!_issuesOnly) requestsVm.load();
    if (_issuesLoaded) {
      issuesVm.load();
    } else {
      issuesVm.loadCounts();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route != null) {
      routeLifecycleObserver.unsubscribe(this);
      routeLifecycleObserver.subscribe(this, route);
    }
  }

  @override
  void didPopNext() {
    // A reload when the Remove confirm closes would race the removal.
    if (_removeConfirmOpen) {
      _removeConfirmOpen = false;
      return;
    }
    // Coming back from a detail screen where a request may have changed.
    if (_tab == 0) {
      _requestsVm?.refresh();
    } else {
      _issuesVm?.refresh();
    }
  }

  @override
  void dispose() {
    routeLifecycleObserver.unsubscribe(this);
    _requestsScroll.dispose();
    _issuesScroll.dispose();
    _requestsVm?.removeListener(_onChanged);
    _requestsVm?.dispose();
    _issuesVm?.removeListener(_onChanged);
    _issuesVm?.dispose();
    _initialFocusNode.dispose();
    super.dispose();
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  void _onRequestsScroll() {
    if (_requestsScroll.position.extentAfter < 400) {
      _requestsVm?.loadMore();
    }
  }

  void _onIssuesScroll() {
    if (_issuesScroll.position.extentAfter < 400) {
      _issuesVm?.loadMore();
    }
  }

  void _selectTab(int tab) {
    if (tab == _tab) return;
    setState(() => _tab = tab);
    if (tab == 1 && !_issuesLoaded) {
      _issuesLoaded = true;
      _issuesVm?.load();
    }
  }

  @override
  Widget build(BuildContext context) =>
      RequestInitialFocus(
        targetNode: _initialFocusNode,
        child: _buildContent(context),
      );

  Widget _buildContent(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColorScheme.background,
      body: NavigationLayout(
        // Reached from the Seerr entry, which then stays lit.
        activeRoute: _issuesOnly ? Destinations.seerrDiscover : null,
        showBackButton: true,
        child: _buildBody(),
      ),
    );
  }

  double get _leftInset {
    final prefs = GetIt.instance<UserPreferences>();
    final navbarPosition = prefs.get(UserPreferences.navbarPosition);
    final navbarIsLeft = navbarPosition == NavbarPosition.left;
    return (navbarIsLeft && !PlatformDetection.useMobileUi) ? 72.0 : 16.0;
  }

  Widget _buildBody() {
    final l10n = AppLocalizations.of(context);
    if (_initializing || _requestsVm == null || _issuesVm == null) {
      return const SkeletonLibraryGrid(aspectRatio: 16 / 9);
    }

    final prefs = GetIt.instance<UserPreferences>();
    final navbarIsTop =
        prefs.get(UserPreferences.navbarPosition) == NavbarPosition.top;
    final navbarHeight = navbarIsTop
        ? (PlatformDetection.isTV
              ? 95.0
              : PlatformDetection.useMobileUi
              ? 60.0
              : 80.0)
        : 0.0;
    final topInset = MediaQuery.of(context).padding.top + navbarHeight;
    // Without a top navbar the floating back button shares the tab row, so
    // the tabs shift right to clear it.
    final tabsLeft = navbarIsTop ? _leftInset : _leftInset + 56;

    final openIssues = _issuesVm!.state.counts?.open;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          // The TV navbar reservation already clears the toolbar, so it
          // needs less room above the tabs.
          padding: EdgeInsets.fromLTRB(
            tabsLeft,
            topInset + (PlatformDetection.isTV ? 4 : 16),
            16,
            0,
          ),
          child: Row(
            children: [
              if (!_issuesOnly) ...[
                _HubTab(
                  label: l10n.seerrRequestsTitle,
                  count: _tab == 0 ? null : _requestsVm!.state.counts?.pending,
                  selected: _tab == 0,
                  onTap: () => _selectTab(0),
                ),
                const SizedBox(width: 20),
              ],
              _HubTab(
                label: l10n.seerrIssuesTitle,
                count: openIssues != null && openIssues > 0 ? openIssues : null,
                selected: _tab == 1,
                onTap: () => _selectTab(1),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: IndexedStack(
            index: _tab,
            children: [
              _buildRequestsTab(),
              _buildIssuesTab(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRequestsTab() {
    final l10n = AppLocalizations.of(context);
    final vm = _requestsVm!;
    final s = vm.state;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildRequestFilters(vm),
        Expanded(child: _buildRequestsList(vm, s, l10n)),
      ],
    );
  }

  Widget _buildRequestFilters(SeerrRequestsViewModel vm) {
    final l10n = AppLocalizations.of(context);
    final s = vm.state;
    final counts = s.counts;

    String filterLabel(SeerrRequestFilter f) => switch (f) {
      SeerrRequestFilter.all => l10n.all,
      SeerrRequestFilter.pending => l10n.pendingStatus,
      SeerrRequestFilter.approved => l10n.approvedStatus,
      SeerrRequestFilter.processing => l10n.processingStatus,
      SeerrRequestFilter.available => l10n.seerrAvailableStatus,
      SeerrRequestFilter.failed => l10n.failedStatus,
    };

    final pendingCount = s.canManageRequests ? counts?.pending : null;

    return Padding(
      padding: EdgeInsets.fromLTRB(_leftInset, 4, 16, 8),
      // Its own group, so the chips are one target reached by pressing up
      // from the grid.
      child: FocusTraversalGroup(
        policy: ReadingOrderTraversalPolicy(),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final f in SeerrRequestFilter.values) ...[
                _HubChip(
                  label: filterLabel(f),
                  count: f == SeerrRequestFilter.pending ? pendingCount : null,
                  selected: s.filter == f,
                  onTap: () => vm.setFilter(f),
                ),
                const SizedBox(width: 8),
              ],
              const SizedBox(width: 8),
              _HubChip(
                label: s.sort == 'added'
                    ? '${l10n.sortBy}: ${l10n.sortNewest}'
                    : '${l10n.sortBy}: ${l10n.sortLastModified}',
                selected: false,
                onTap: () =>
                    vm.setSort(s.sort == 'added' ? 'modified' : 'added'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Geometry from the last tile-grid layout, so a focus move can snap to a
  /// whole row instead of stopping wherever ensureVisible left it.
  ({int perLine, double lineExtent, double lineSpacing, double leadingPad})?
  _tileGeometry;

  /// Whether the tiles put the requester under its label, from the last
  /// tile-grid layout.
  bool _splitRequester = false;

  /// Slide the grid so the focused tile's row starts at the top. Runs after
  /// the frame so it settles after the focus system has scrolled.
  void _snapToTileRow(int index) {
    if (!_usesTileGrid) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final g = _tileGeometry;
      if (g == null || !mounted || !_requestsScroll.hasClients) return;
      final line = index ~/ g.perLine;
      final target =
          (g.leadingPad + line * (g.lineExtent + g.lineSpacing)).clamp(
            0.0,
            _requestsScroll.position.maxScrollExtent,
          );
      if ((_requestsScroll.position.pixels - target).abs() < 1) return;
      _requestsScroll.animateTo(
        target,
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
      );
    });
  }

  Widget _buildRequestsList(
    SeerrRequestsViewModel vm,
    SeerrRequestsState s,
    AppLocalizations l10n,
  ) {
    if (s.isLoading) {
      return _buildSkeletonList();
    }

    if (s.error != null) {
      return _buildError(s.error!, vm.load);
    }

    if (s.requests.isEmpty) {
      return Center(
        child: Text(
          l10n.noRequests,
          style: TextStyle(
            color: AppColorScheme.onSurface.withValues(alpha: 0.54),
          ),
        ),
      );
    }

    final disableAnimations = MediaQuery.of(context).disableAnimations;
    final scale = _uiScale();

    Widget entry(int index) {
      final req = s.requests[index];
      final animate =
          !disableAnimations && !_animatedRequestIds.contains(req.id);
      if (animate) _animatedRequestIds.add(req.id);
      return _Entrance(
        key: ValueKey('req-${req.id}'),
        animate: animate,
        slot: index.clamp(0, 8),
        child: _RequestCard(
          request: req,
          summary: s.summaryFor(req),
          download: s.downloadFor(req),
          wait: s.waitFor(req),
          canManage: s.canManageRequests,
          isActioning: s.actioningRequestId == req.id,
          onTap: () => _onRequestTap(req),
          onApprove: () => vm.approveRequest(req.id),
          onDecline: () => vm.declineRequest(req.id),
          onRetry: () => vm.retryRequest(req.id),
          onRemove: () => _confirmRemove(vm, req),
          focusToken: _refocusRequestId == req.id ? _refocusTick : 0,
          onFocusGained: () => _snapToTileRow(index),
          splitRequester: _splitRequester,
        ),
      );
    }

    if (_usesTileGrid) {
      return RefreshIndicator(
        onRefresh: vm.refresh,
        // Its own traversal group, so an arrow press finds the next poster
        // before it leaves for the filter chips.
        child: FocusTraversalGroup(
          policy: ReadingOrderTraversalPolicy(),
          child: LayoutBuilder(
            builder: (context, constraints) => GridView.builder(
              controller: _requestsScroll,
              // Top inset leaves room for the focus scale on the first row.
              padding: EdgeInsets.fromLTRB(
                _leftInset,
                12,
                16,
                bottomNavContentPadding(context, 80),
              ),
              gridDelegate: _tileGrid(
                scale,
                constraints.maxWidth - _leftInset - 16,
                12,
                viewportHeight: constraints.maxHeight,
                requesterLines: [
                  for (final r in s.requests)
                    l10n.requestedByName(
                      r.requestedBy?.bestName ?? l10n.unknown,
                    ),
                ],
              ),
              itemCount: s.requests.length + (s.hasMore ? 1 : 0),
              itemBuilder: (context, index) => index >= s.requests.length
                  ? const _LoaderRow()
                  : entry(index),
            ),
          ),
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: vm.refresh,
      child: BottomNavPadded(
        fallback: 80,
        builder: (context, bottom) => ListView.builder(
          controller: _requestsScroll,
          padding: EdgeInsets.fromLTRB(_leftInset, 8, 16, bottom),
          itemCount: s.requests.length + (s.hasMore ? 1 : 0),
          itemBuilder: (context, index) {
            if (index >= s.requests.length) {
              return const _LoaderRow();
            }
            final req = s.requests[index];
            final animate =
                !disableAnimations && !_animatedRequestIds.contains(req.id);
            if (animate) _animatedRequestIds.add(req.id);
            return _Entrance(
              key: ValueKey('req-${req.id}'),
              animate: animate,
              slot: index.clamp(0, 8),
              child: _RequestCard(
                request: req,
                summary: s.summaryFor(req),
                download: s.downloadFor(req),
                wait: s.waitFor(req),
                canManage: s.canManageRequests,
                isActioning: s.actioningRequestId == req.id,
                onTap: () => _onRequestTap(req),
                onApprove: () => vm.approveRequest(req.id),
                onDecline: () => vm.declineRequest(req.id),
                onRetry: () => vm.retryRequest(req.id),
                onRemove: () => _confirmRemove(vm, req),
                focusToken: _refocusRequestId == req.id ? _refocusTick : 0,
              ),
            );
          },
        ),
      ),
    );
  }

  /// With a remote, focus goes to the card that takes the removed one's place,
  /// or back to the card when the removal didn't happen.
  Future<void> _confirmRemove(
    SeerrRequestsViewModel vm,
    SeerrRequest request,
  ) async {
    final l10n = AppLocalizations.of(context);
    final media = request.media;
    final title =
        media?.title ??
        media?.name ??
        vm.state.summaryFor(request)?.title ??
        l10n.unknown;
    final me = vm.state.currentUser?.id;
    final requester = request.requestedBy;
    // An admin can remove anyone's, so say whose it is when it isn't theirs.
    final message = requester != null && me != null && requester.id != me
        ? l10n.removeOthersFailedRequestForTitle(title, requester.bestName)
        : l10n.removeFailedRequestForTitle(title);
    _removeConfirmOpen = true;
    final confirmed = await showFocusRestoringDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog.adaptive(
        backgroundColor: const Color(0xFF1A1A2E),
        title: Text(
          l10n.removeRequest,
          style: const TextStyle(color: Colors.white),
        ),
        content: Text(message, style: const TextStyle(color: Colors.white70)),
        actions: [
          adaptiveDialogAction(
            onPressed: () => Navigator.pop(ctx, false),
            autofocus: true,
            focusRingColor: AppColorScheme.accent,
            child: Text(l10n.keep),
          ),
          adaptiveDialogAction(
            onPressed: () => Navigator.pop(ctx, true),
            isDestructive: true,
            backgroundColor: const Color(0xFFB71C1C),
            focusedBackgroundColor: const Color(0xFFD32F2F),
            child: Text(
              l10n.removeRequest,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
    _removeConfirmOpen = false;
    if (confirmed != true || !mounted) return;
    final messenger = ScaffoldMessenger.maybeOf(context);
    final remote =
        FocusManager.instance.highlightMode == FocusHighlightMode.traditional;
    final before = vm.state.requests;
    final at = before.indexWhere((r) => r.id == request.id);
    final result = await vm.removeFailedRequest(request.id);
    if (!mounted) return;
    switch (result) {
      case SeerrRemoveResult.removed:
        if (remote && at >= 0 && before.length > 1) {
          _refocus(before[at + 1 < before.length ? at + 1 : at - 1].id);
        }
      case SeerrRemoveResult.refused:
        if (remote) _refocus(request.id);
        messenger?.showSnackBar(
          SnackBar(content: Text(l10n.removeFailedRequestRefused)),
        );
      case SeerrRemoveResult.failed:
        if (remote) _refocus(request.id);
        messenger?.showSnackBar(
          SnackBar(content: Text(l10n.removeFailedRequestError)),
        );
    }
  }

  /// The tick lets the same card take focus a second time.
  void _refocus(int requestId) {
    setState(() {
      _refocusRequestId = requestId;
      _refocusTick++;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _refocusRequestId = null;
    });
  }

  void _onRequestTap(SeerrRequest request) {
    final media = request.media;
    if (media == null) return;
    final tmdbId = media.tmdbId;
    if (tmdbId == null) return;
    context.push(
      Destinations.seerrMedia(tmdbId.toString(), mediaType: request.type),
    );
  }

  Widget _buildIssuesTab() {
    final l10n = AppLocalizations.of(context);
    final vm = _issuesVm!;
    final s = vm.state;

    // The IndexedStack builds this before the tab is first opened.
    if (!_issuesLoaded) {
      return const SizedBox.shrink();
    }

    String filterLabel(SeerrIssueFilter f) => switch (f) {
      SeerrIssueFilter.open => l10n.openStatus,
      SeerrIssueFilter.resolved => l10n.resolvedStatus,
      SeerrIssueFilter.all => l10n.all,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(_leftInset, 4, 16, 8),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (final f in SeerrIssueFilter.values) ...[
                  _HubChip(
                    label: filterLabel(f),
                    count: f == SeerrIssueFilter.open ? s.counts?.open : null,
                    selected: s.filter == f,
                    onTap: () => vm.setFilter(f),
                  ),
                  const SizedBox(width: 8),
                ],
              ],
            ),
          ),
        ),
        Expanded(child: _buildIssuesList(vm, s, l10n)),
      ],
    );
  }

  Widget _buildIssuesList(
    SeerrIssuesViewModel vm,
    SeerrIssuesState s,
    AppLocalizations l10n,
  ) {
    if (s.isLoading) {
      return _buildSkeletonList();
    }

    if (s.error != null) {
      return _buildError(s.error!, vm.load);
    }

    if (s.issues.isEmpty) {
      return Center(
        child: Text(
          l10n.noIssues,
          style: TextStyle(
            color: AppColorScheme.onSurface.withValues(alpha: 0.54),
          ),
        ),
      );
    }

    final disableAnimations = MediaQuery.of(context).disableAnimations;
    return RefreshIndicator(
      onRefresh: vm.refresh,
      child: BottomNavPadded(
        fallback: 80,
        builder: (context, bottom) => ListView.builder(
          controller: _issuesScroll,
          padding: EdgeInsets.fromLTRB(_leftInset, 8, 16, bottom),
          itemCount: s.issues.length + (s.hasMore ? 1 : 0),
          itemBuilder: (context, index) {
            if (index >= s.issues.length) {
              return const _LoaderRow();
            }
            final issue = s.issues[index];
            final animate =
                !disableAnimations && !_animatedIssueIds.contains(issue.id);
            if (animate) _animatedIssueIds.add(issue.id);
            return _Entrance(
              key: ValueKey('issue-${issue.id}'),
              animate: animate,
              slot: index.clamp(0, 8),
              child: _IssueCard(
                issue: issue,
                summary: s.summaryFor(issue),
                canResolve: vm.canResolve(issue),
                isActioning: s.actioningIssueId == issue.id,
                onTap: () => _showIssueDialog(issue),
                onResolve: () => _reportIssueAction(
                  context,
                  issue.isOpen
                      ? vm.resolveIssue(issue.id)
                      : vm.reopenIssue(issue.id),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  /// Grid sized so a tile holds a whole 2:3 poster plus the caption. Records
  /// the geometry it works out so the row snap uses the same numbers. Shared
  /// by the grid and its skeleton, so the loading state has the same shape as
  /// what replaces it.
  ///
  /// The ratio comes from the real tile width: the poster scales with width
  /// but the caption is a fixed height, so no single ratio works everywhere.
  ///
  /// A row taller than [viewportHeight] never shows its bottom, which is what
  /// a 1080p TV at 2x did. Columns are added until a whole row fits.
  SliverGridDelegate _tileGrid(
    double scale,
    double available,
    double topPad, {
    required double viewportHeight,
    List<String> requesterLines = const [],
  }) {
    final extent = (PlatformDetection.isTV ? 150.0 : 220.0) * scale;
    final spacing = 16 * scale;
    final rowSpacing = 24 * scale;
    final textScaler = MediaQuery.textScalerOf(context);
    final borders = ThemeRegistry.active.borders;
    // The focus border can be the wider one, and it narrows the caption.
    final border = math.max(borders.cardBorder.width, borders.focusBorder.width);
    double widthFor(int columns) =>
        (available - spacing * (columns - 1)) / columns;
    // Any name too long for one line puts every tile's requester under its
    // label. Decided here once and handed to the tiles, so the reservation
    // and what the captions draw can never disagree.
    bool splitFor(int columns) => requesterLines.any(
      (line) => !SeerrRequestTileCaption.requesterFitsTile(
        context,
        line,
        widthFor(columns),
        scale,
        border,
      ),
    );
    double heightFor(int columns) {
      final width = widthFor(columns);
      final split = splitFor(columns);
      return width * 1.5 +
          SeerrRequestTileCaption.heightFor(
            scale,
            textScaler,
            splitRequester: split,
          ) +
          _tileFocusInset * 2;
    }
    var columns = math.max(
      1,
      ((available + spacing) / (extent + spacing)).ceil(),
    );
    // ponytail: stops at 110 wide, about what the two compact action buttons
    // need. A shorter screen than that still cuts the row.
    while (heightFor(columns) > viewportHeight - topPad &&
        widthFor(columns + 1) >= 110 * scale) {
      columns++;
    }
    final tileWidth = widthFor(columns);
    final tileHeight = heightFor(columns);
    // Written during build on purpose. The row snap reads them after the
    // frame and the tiles while the grid lays them out, after this runs.
    _splitRequester = splitFor(columns);
    _tileGeometry = (
      perLine: columns,
      lineExtent: tileHeight,
      lineSpacing: rowSpacing,
      leadingPad: topPad,
    );
    return SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: columns,
      childAspectRatio: tileWidth / tileHeight,
      crossAxisSpacing: spacing,
      mainAxisSpacing: rowSpacing,
    );
  }

  Widget _buildSkeletonList() {
    if (_usesTileGrid) {
      return LayoutBuilder(
        builder: (context, constraints) => GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(_leftInset, 12, 16, 80),
          gridDelegate: _tileGrid(
            _uiScale(),
            constraints.maxWidth - _leftInset - 16,
            12,
            viewportHeight: constraints.maxHeight,
          ),
          itemCount: 12,
          itemBuilder: (_, _) => const _SkeletonCard(tile: true),
        ),
      );
    }
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(_leftInset, 8, 16, 80),
      children: const [
        _SkeletonCard(),
        _SkeletonCard(),
        _SkeletonCard(),
        _SkeletonCard(),
        _SkeletonCard(),
      ],
    );
  }

  Widget _buildError(Object error, Future<void> Function() onRetry) {
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            describeError(error, l10n),
            style: TextStyle(
              color: AppColorScheme.onSurface.withValues(alpha: 0.7),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(onPressed: onRetry, child: Text(l10n.retry)),
        ],
      ),
    );
  }

  void _showIssueDialog(SeerrIssue issue) {
    final vm = _issuesVm!;
    vm.loadIssueDetails(issue.id);
    final l10n = AppLocalizations.of(context);
    final media = issue.media;
    final title = media?.title ??
        media?.name ??
        vm.state.summaryFor(issue)?.title ??
        l10n.seerrIssuesTitle;
    showStyledPlayerDialog<void>(
      context,
      title: title,
      builder: (ctx) => _IssueThreadDialog(vm: vm, issueId: issue.id),
    );
  }
}

String _issueTypeLabel(AppLocalizations l10n, SeerrIssue issue) =>
    switch (issue.category) {
      'metadata' => l10n.issueTypeMetadata,
      'version' => l10n.issueTypeVersion,
      _ => switch (issue.issueType) {
        SeerrIssue.typeVideo => l10n.issueTypeVideo,
        SeerrIssue.typeAudio => l10n.issueTypeAudio,
        SeerrIssue.typeSubtitles => l10n.subtitles,
        _ => l10n.other,
      },
    };

/// Who reported it. A Silo admin issue gathers several people's reports;
/// its list leaves the reporters out until the thread is opened.
String _issueReporterLabel(AppLocalizations l10n, SeerrIssue issue) {
  final name = issue.createdBy?.bestName;
  if (name == null) {
    return issue.reportCount > 0
        ? l10n.issueReportCount(issue.reportCount)
        : l10n.reportedByName(l10n.unknown);
  }
  return issue.reportCount > 1
      ? l10n.reportedByNameAndOthers(name, issue.reportCount - 1)
      : l10n.reportedByName(name);
}

String _issueScopeLabel(AppLocalizations l10n, SeerrIssue issue) {
  // Specials are season 0, so the episode is checked first.
  if (issue.problemEpisode > 0) {
    return l10n.seasonEpisodeLabel(issue.problemSeason, issue.problemEpisode);
  }
  if (issue.problemSeason > 0) return l10n.seasonNumber(issue.problemSeason);
  return '';
}

/// One-shot fade and slide entrance, staggered by [slot].
class _Entrance extends StatefulWidget {
  final bool animate;
  final int slot;
  final Widget child;

  const _Entrance({
    super.key,
    required this.animate,
    required this.slot,
    required this.child,
  });

  @override
  State<_Entrance> createState() => _EntranceState();
}

class _EntranceState extends State<_Entrance>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 200),
  );

  @override
  void initState() {
    super.initState();
    if (!widget.animate) {
      _controller.value = 1;
    } else {
      Future.delayed(Duration(milliseconds: 30 * widget.slot), () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = Curves.easeOut.transform(_controller.value);
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, 12 * (1 - t)),
            child: child,
          ),
        );
      },
      child: widget.child,
    );
  }
}

class _LoaderRow extends StatelessWidget {
  const _LoaderRow();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 16),
      child: Center(
        child: SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      ),
    );
  }
}

/// Pulsing placeholder card shown while a tab loads.
class _SkeletonCard extends StatefulWidget {
  /// Poster-shaped, matching the desktop grid, rather than the stacked row.
  final bool tile;

  const _SkeletonCard({this.tile = false});

  @override
  State<_SkeletonCard> createState() => _SkeletonCardState();
}

class _SkeletonCardState extends State<_SkeletonCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scale = _uiScale();
    final radius = ThemeRegistry.active.borders.cardRadius;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final alpha = 0.05 + 0.08 * _controller.value;
        final fill = AppColorScheme.onSurface.withValues(alpha: alpha);
        Widget bar(double width, double height) => Container(
          width: width * scale,
          height: height * scale,
          decoration: BoxDecoration(
            color: fill,
            borderRadius: AppRadius.circular(4),
          ),
        );
        if (widget.tile) {
          // Same slack as the real tile, so the poster is the same size.
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AspectRatio(
                  aspectRatio: 2 / 3,
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: fill,
                      borderRadius: radius,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    10 * scale,
                    8 * scale,
                    10 * scale,
                    10 * scale,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      bar(120, 13),
                      SizedBox(height: 4 * scale),
                      bar(70, 18),
                      SizedBox(height: 4 * scale),
                      bar(100, 11),
                      SizedBox(height: 4 * scale),
                      bar(80, 11),
                    ],
                  ),
                ),
              ],
            ),
          );
        }

        return Container(
          height: _cardHeight * scale,
          margin: EdgeInsets.only(bottom: 12 * scale),
          decoration: BoxDecoration(
            color: AppColorScheme.onSurface.withValues(alpha: 0.04),
            borderRadius: radius,
          ),
          child: Row(
            children: [
              Container(
                width: _cardPosterWidth * scale,
                decoration: BoxDecoration(
                  color: fill,
                  borderRadius: BorderRadius.only(
                    topLeft: radius.topLeft,
                    bottomLeft: radius.bottomLeft,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(12 * scale),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    bar(180, 14),
                    SizedBox(height: 10 * scale),
                    bar(70, 10),
                    const Spacer(),
                    bar(120, 10),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _HubTab extends StatefulWidget {
  final String label;
  final int? count;
  final bool selected;
  final VoidCallback onTap;

  const _HubTab({
    required this.label,
    this.count,
    required this.selected,
    required this.onTap,
  });

  @override
  State<_HubTab> createState() => _HubTabState();
}

class _HubTabState extends State<_HubTab> with FocusStateMixin {
  @override
  Widget build(BuildContext context) {
    final scale = _uiScale();
    return Focus(
      onFocusChange: setFocused,
      autofocus: widget.selected && !PlatformDetection.useMobileUi,
      onKeyEvent: (node, event) {
        if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
          return KeyEventResult.ignored;
        }
        if (event.logicalKey == LogicalKeyboardKey.select ||
            event.logicalKey == LogicalKeyboardKey.enter ||
            event.logicalKey == LogicalKeyboardKey.gameButtonA) {
          widget.onTap();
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
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: showFocusBorder
                      ? focusColor
                      : widget.selected
                      ? AppColorScheme.accent
                      : Colors.transparent,
                  width: 2,
                ),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.label,
                  style: TextStyle(
                    color: widget.selected || showFocusBorder
                        ? AppColorScheme.onSurface
                        : AppColorScheme.onSurface.withValues(alpha: 0.54),
                    fontSize: 17 * scale,
                    fontWeight: widget.selected
                        ? FontWeight.w600
                        : FontWeight.w400,
                  ),
                ),
                if (widget.count != null && widget.count! > 0) ...[
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 1,
                    ),
                    decoration: BoxDecoration(
                      color: AppColorScheme.accent.withValues(alpha: 0.2),
                      borderRadius: AppRadius.circular(10),
                    ),
                    child: Text(
                      '${widget.count}',
                      style: TextStyle(
                        color: AppColorScheme.accent,
                        fontSize: 12 * scale,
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
    );
  }
}

class _HubChip extends StatefulWidget {
  final String label;
  final int? count;
  final bool selected;
  final VoidCallback onTap;

  const _HubChip({
    required this.label,
    this.count,
    required this.selected,
    required this.onTap,
  });

  @override
  State<_HubChip> createState() => _HubChipState();
}

class _HubChipState extends State<_HubChip> with FocusStateMixin {
  @override
  Widget build(BuildContext context) {
    final scale = _uiScale();
    final label = widget.count != null && widget.count! > 0
        ? '${widget.label} (${widget.count})'
        : widget.label;
    return Focus(
      onFocusChange: setFocused,
      onKeyEvent: (node, event) {
        if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
          return KeyEventResult.ignored;
        }
        if (event.logicalKey == LogicalKeyboardKey.select ||
            event.logicalKey == LogicalKeyboardKey.enter ||
            event.logicalKey == LogicalKeyboardKey.gameButtonA) {
          widget.onTap();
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
            child: Container(
              // The border grows 1 -> 2 on focus and adds to the container
              // size, so take that pixel back out of the padding to keep the
              // box steady.
              padding: EdgeInsets.symmetric(
                horizontal: 12 * scale - (showFocusBorder ? 1 : 0),
                vertical: 6 * scale - (showFocusBorder ? 1 : 0),
              ),
              decoration: BoxDecoration(
                color: widget.selected
                    ? AppColorScheme.accent.withValues(alpha: 0.18)
                    : ThemeRegistry.active.borders.chipBackground,
                borderRadius: ThemeRegistry.active.borders.chipRadius,
                border: Border.fromBorderSide(
                  ThemeRegistry.active.borders.chipBorder.copyWith(
                    color: showFocusBorder
                        ? focusColor
                        : widget.selected
                        ? AppColorScheme.accent.withValues(alpha: 0.6)
                        : ThemeRegistry.active.borders.chipBorder.color,
                    width: showFocusBorder ? 2 : 1,
                  ),
                ),
              ),
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 13 * scale,
                  color: widget.selected
                      ? AppColorScheme.onSurface
                      : AppColorScheme.onSurface.withValues(alpha: 0.7),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CardActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final FocusNode? focusNode;
  final VoidCallback? onPressed;

  /// Round icon over the poster, label in a tooltip. Two labelled buttons
  /// want about 190px and a TV tile is about 130 wide.
  final bool compact;

  const _CardActionButton({
    required this.label,
    required this.icon,
    required this.color,
    this.focusNode,
    this.onPressed,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final scale = _uiScale();
    final glyph = Icon(icon, size: (compact ? 22 : 16) * scale, color: color);
    Widget button = TextButton(
      onPressed: onPressed,
      focusNode: focusNode,
      style:
          TextButton.styleFrom(
            backgroundColor: compact
                ? _posterActionBackdrop
                : color.withValues(alpha: 0.12),
            padding: compact
                ? EdgeInsets.zero
                : EdgeInsets.symmetric(
                    horizontal: 10 * scale,
                    vertical: 6 * scale,
                  ),
            minimumSize: compact
                ? Size.square(36 * scale)
                : Size(0, 32 * scale),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            shape: compact
                ? const CircleBorder()
                : RoundedRectangleBorder(borderRadius: AppRadius.circular(8)),
          ).copyWith(
            // Hover too, so the mouse gets the same coloured ring the remote
            // gets on focus.
            side: WidgetStateProperty.resolveWith(
              (states) =>
                  states.contains(WidgetState.focused) ||
                      states.contains(WidgetState.hovered)
                  ? BorderSide(color: color, width: 2)
                  : BorderSide.none,
            ),
          ),
      child: compact
          ? glyph
          : Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                glyph,
                SizedBox(width: 8 * scale),
                Text(
                  label,
                  style: TextStyle(color: color, fontSize: 12.5 * scale),
                ),
              ],
            ),
    );

    if (compact) {
      button = Tooltip(message: label, child: button);
    }

    final node = focusNode;
    if (node == null) return button;
    return ListenableBuilder(
      listenable: node,
      builder: (context, child) => AnimatedScale(
        scale: node.hasFocus ? 1.05 : 1.0,
        duration: const Duration(milliseconds: 120),
        child: child,
      ),
      child: button,
    );
  }
}

/// Routes left and right presses between a card and its inline action
/// buttons. Directional traversal skips the buttons because they sit inside
/// the focused card's own bounds.
class _CardActionFocus extends StatelessWidget {
  final FocusNode cardFocus;
  final List<FocusNode> actionFocuses;
  final Widget child;

  const _CardActionFocus({
    required this.cardFocus,
    required this.actionFocuses,
    required this.child,
  });

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    // A node keeps its context after its button is gone, so check mounted.
    final actions = actionFocuses
        .where((n) => n.context?.mounted ?? false)
        .toList();
    if (actions.isEmpty) return KeyEventResult.ignored;
    final actionIndex = actions.indexWhere((n) => n.hasFocus);

    if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
      if (actionIndex == -1 && cardFocus.hasFocus) {
        actions.first.requestFocus();
        return KeyEventResult.handled;
      }
      if (actionIndex >= 0 && actionIndex < actions.length - 1) {
        actions[actionIndex + 1].requestFocus();
        return KeyEventResult.handled;
      }
      if (actionIndex == actions.length - 1) {
        // Leave the tile the way the tile itself would, from its own bounds,
        // so right moves on to the next request instead of dying on the last
        // button. At the end of a row there is nothing there and focus stays.
        cardFocus.focusInDirection(TraversalDirection.right);
        return KeyEventResult.handled;
      }
    }

    if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
      if (actionIndex > 0) {
        actions[actionIndex - 1].requestFocus();
        return KeyEventResult.handled;
      }
      if (actionIndex == 0) {
        cardFocus.requestFocus();
        return KeyEventResult.handled;
      }
    }

    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      skipTraversal: true,
      canRequestFocus: false,
      onKeyEvent: _onKey,
      child: child,
    );
  }
}

/// Glass-aware card shell with themed border, focus glow, and hover/focus
/// scale shared by request and issue cards.
class _HubCardShell extends StatelessWidget {
  final bool highlighted;
  final Color highlightColor;
  final bool expandOnFocus;

  /// Gap under the card, for the stacked list. The grid uses mainAxisSpacing
  /// instead, where this margin would eat into every cell.
  final bool spacedBelow;

  final Widget child;

  const _HubCardShell({
    required this.highlighted,
    required this.highlightColor,
    required this.expandOnFocus,
    this.spacedBelow = true,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final borders = ThemeRegistry.active.borders;
    final radius = borders.cardRadius;
    final scale = _uiScale();
    return AnimatedScale(
      scale: highlighted && expandOnFocus ? 1.02 : 1.0,
      duration: const Duration(milliseconds: 120),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        margin: spacedBelow
            ? EdgeInsets.only(bottom: 12 * scale)
            : EdgeInsets.zero,
        decoration: BoxDecoration(
          borderRadius: radius,
          border: Border.fromBorderSide(
            highlighted
                ? borders.focusBorder.copyWith(color: highlightColor)
                : borders.cardBorder,
          ),
          boxShadow: highlighted ? borders.focusGlow : null,
        ),
        child: ClipRRect(
          borderRadius: radius,
          child: adaptiveGlass(
            context: context,
            fallbackColor: AppColorScheme.surface.withValues(alpha: 0.85),
            cornerRadius: radius.topLeft.x,
            child: Material(
              type: MaterialType.transparency,
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

class _RequestCard extends StatefulWidget {
  final SeerrRequest request;
  final SeerrMediaSummary? summary;

  /// The download bar's summary, from the arr's queue when Moonbase could
  /// read it, or null when nothing is downloading.
  final SeerrDownloadSummary? download;

  /// What the arr is waiting on for an approved request with nothing
  /// grabbed yet, or null.
  final ArrWait? wait;
  final bool canManage;
  final bool isActioning;
  final VoidCallback? onTap;
  final VoidCallback? onApprove;
  final VoidCallback? onDecline;
  final VoidCallback? onRetry;
  final VoidCallback? onRemove;

  /// The card takes focus whenever this changes to a value other than zero.
  final int focusToken;

  /// Fired when this card takes focus, so the grid can slide its row to a
  /// whole-row offset instead of leaving the next one half cut.
  final VoidCallback? onFocusGained;

  /// The grid's call for every tile: requester under its label or beside it.
  final bool splitRequester;

  const _RequestCard({
    required this.request,
    this.summary,
    this.download,
    this.wait,
    required this.canManage,
    required this.isActioning,
    this.onTap,
    this.onApprove,
    this.onDecline,
    this.onRetry,
    this.onRemove,
    this.focusToken = 0,
    this.onFocusGained,
    this.splitRequester = false,
  });

  @override
  State<_RequestCard> createState() => _RequestCardState();
}

class _RequestCardState extends State<_RequestCard> with FocusStateMixin {
  final _cardFocus = FocusNode(debugLabel: 'request-card');
  final _approveFocus = FocusNode(debugLabel: 'request-approve');
  final _declineFocus = FocusNode(debugLabel: 'request-decline');
  final _retryFocus = FocusNode(debugLabel: 'request-retry');
  final _removeFocus = FocusNode(debugLabel: 'request-remove');

  SeerrRequest get request => widget.request;

  // A card shifted up by a removal can be built anew, so this runs from
  // initState as well as didUpdateWidget.
  void _takeFocus(int previousToken) {
    if (widget.focusToken == 0 || widget.focusToken == previousToken) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _cardFocus.requestFocus();
    });
  }

  @override
  void initState() {
    super.initState();
    _takeFocus(0);
  }

  @override
  void didUpdateWidget(_RequestCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    _takeFocus(oldWidget.focusToken);
  }

  @override
  void dispose() {
    _cardFocus.dispose();
    _approveFocus.dispose();
    _declineFocus.dispose();
    _retryFocus.dispose();
    _removeFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final media = request.media;
    final posterPath = media?.posterPath ?? widget.summary?.posterPath;
    final title =
        media?.title ?? media?.name ?? widget.summary?.title ?? l10n.unknown;
    final requester = request.requestedBy?.bestName ?? l10n.unknown;
    final date = _formatRequestDate(context, request.createdAt);

    return _CardActionFocus(
      cardFocus: _cardFocus,
      actionFocuses: [_approveFocus, _declineFocus, _retryFocus, _removeFocus],
      child: MouseRegion(
        onEnter: (_) => setHovered(true),
        onExit: (_) => setHovered(false),
        // Room inside the cell for the focus scale. The scale is a transform
        // so it never widens the layout box, and ensureVisible parks a focused
        // cell flush against the viewport edge. A 344px tile at 1.02 needs
        // 3.4px a side, and the rest covers the border, a theme glow and
        // rounding.
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: _usesTileGrid ? _tileFocusInset : 0,
          ),
          child: _HubCardShell(
            highlighted: showFocusBorder,
            highlightColor: focusColor,
            expandOnFocus: cardFocusExpansion,
            spacedBelow: !_usesTileGrid,
            child: _buildCard(l10n, posterPath, title, requester, date),
          ),
        ),
      ),
    );
  }

  Widget _buildCard(
    AppLocalizations l10n,
    String? posterPath,
    String title,
    String requester,
    String date,
  ) {
    return InkWell(
      onTap: widget.onTap,
      mouseCursor: SystemMouseCursors.click,
      focusNode: _cardFocus,
      onFocusChange: (value) {
        setFocused(value);
        if (value) widget.onFocusGained?.call();
      },
      child: _usesTileGrid
          ? _posterTile(l10n, posterPath, title, requester, date)
          : _compactRow(l10n, posterPath, title, requester, date),
    );
  }

  /// Poster tile for the desktop and TV grid. The poster is what you scan and
  /// the stripe under it carries the status. Phone and tablet keep the card.
  Widget _posterTile(
    AppLocalizations l10n,
    String? posterPath,
    String title,
    String requester,
    String date,
  ) {
    final scale = _uiScale();
    final onSurface = AppColorScheme.onSurface;
    final downloadSummary = widget.download;
    final (statusLabel, statusColor) = _StatusChip.infoFor(request, l10n);
    final actions = _actions(l10n);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // A true 2:3. As Expanded it took whatever the caption left over and
        // BoxFit.cover cropped it.
        AspectRatio(
          aspectRatio: 2 / 3,
          child: ClipRRect(
            borderRadius: AppRadius.circular(8),
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (posterPath != null)
                  OfflineAwareImage(
                    imageUrl: '$_tmdbPosterBase$posterPath',
                    fit: BoxFit.cover,
                    placeholder: (_, _) =>
                        ColoredBox(color: AppColorScheme.surfaceVariant),
                  )
                else
                  Container(
                    color: AppColorScheme.surfaceVariant,
                    child: Icon(
                      Icons.movie,
                      color: onSurface.withValues(alpha: 0.24),
                      size: 40 * scale,
                    ),
                  ),
                Positioned(
                  top: 8 * scale,
                  left: 8 * scale,
                  child: SeerrMediaTypeBadge(
                    mediaType: request.type,
                    suffix: request.is4k ? '4K' : null,
                    scale: scale,
                  ),
                ),
                // Status colour only. Progress is the bar under the title.
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: _StatusStripe(color: statusColor, scale: scale),
                ),
                // On the poster rather than in the caption, so every tile
                // keeps the same height and a row has no dead space under
                // the tiles without actions. Approve left, decline right.
                if (actions.isNotEmpty)
                  Positioned(
                    left: 8 * scale,
                    right: 8 * scale,
                    bottom: 13 * scale,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: actions,
                    ),
                  ),
              ],
            ),
          ),
        ),
        SeerrRequestTileCaption(
          title: title,
          requestedByLine: l10n.requestedByName(requester),
          requestedByLabel: l10n.requestedByLabel,
          requester: requester,
          splitRequester: widget.splitRequester,
          date: date,
          scale: scale,
          marqueeTitle: showFocusBorder,
          note: downloadSummary?.reason,
          status: downloadSummary != null
              ? SeerrDownloadProgressBar(
                  summary: downloadSummary,
                  // The tile's own scale, so the bar stays in proportion
                  // with the caption around it.
                  scale: scale,
                  // The caption shows the reason in the requester's place.
                  reasonMaxLines: 0,
                )
              : widget.wait != null
              ? _WaitPill(
                  wait: widget.wait!,
                  color: statusColor,
                  showLastSearch: false,
                )
              : _StatusPill(label: statusLabel, color: statusColor),
        ),
      ],
    );
  }

  Widget _compactRow(
    AppLocalizations l10n,
    String? posterPath,
    String title,
    String requester,
    String date,
  ) {
    final scale = _uiScale();
    final onSurface = AppColorScheme.onSurface;
    final downloadSummary = widget.download;
    return SizedBox(
      // Fixed on purpose. The list gives children an unbounded height, so
      // sizing to content here (stretch, IntrinsicHeight) throws.
      height: _cardHeight * scale,
      child: Row(
        children: [
          SizedBox(
            width: _cardPosterWidth * scale,
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (posterPath != null)
                  OfflineAwareImage(
                    imageUrl: '$_tmdbPosterBase$posterPath',
                    fit: BoxFit.cover,
                    height: double.infinity,
                    placeholder: (_, _) =>
                        ColoredBox(color: AppColorScheme.surfaceVariant),
                  )
                else
                  Container(
                    color: AppColorScheme.surfaceVariant,
                    child: Icon(
                      Icons.movie,
                      color: onSurface.withValues(alpha: 0.24),
                      size: 40 * scale,
                    ),
                  ),
                // On the artwork like the poster tiles, so the title keeps
                // the full line.
                Positioned(
                  top: 6 * scale,
                  left: 6 * scale,
                  child: SeerrMediaTypeBadge(
                    mediaType: request.type,
                    suffix: request.is4k ? '4K' : null,
                    scale: scale,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.all(12 * scale),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // The type badge is on the poster, so the title has the
                  // full width.
                  Text(
                    title,
                    style: TextStyle(
                      color: onSurface,
                      fontSize: 15 * scale,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 6 * scale),
                  // One state line, like the grid. The bar says more than the
                  // chip, and the two together contradict each other.
                  if (downloadSummary != null)
                    SeerrDownloadProgressBar(summary: downloadSummary)
                  else if (widget.wait != null)
                    _WaitPill(
                      wait: widget.wait!,
                      color: _StatusChip.infoFor(request, l10n).$2,
                    )
                  else
                    _StatusChip(request: request),
                  // Pins the provenance to the foot so it lines up across the
                  // list. The card height is fixed, so the slack is real.
                  const Spacer(),
                  // Who asked, then when, in one line. The editor is usually
                  // the requester, so it is not shown.
                  Text(
                    [
                      l10n.requestedByName(requester),
                      if (date.isNotEmpty) date,
                    ].join(' · '),
                    style: TextStyle(
                      color: onSurface.withValues(alpha: 0.54),
                      fontSize: 12 * scale,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  // A row of their own, full width and labelled: sharing the
                  // line with the provenance cut both the names and the date
                  // on a phone.
                  ..._phoneActions(l10n, scale, onSurface),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// The phone card's action row: approve and decline side by side, each half
  /// the width with its label, or retry and remove the same way, or the
  /// spinner. Empty when there is nothing to do, so those cards keep the
  /// provenance at the foot.
  List<Widget> _phoneActions(
    AppLocalizations l10n,
    double scale,
    Color onSurface,
  ) {
    final Widget row;
    if (widget.isActioning) {
      row = Center(
        child: SizedBox(
          width: 18 * scale,
          height: 18 * scale,
          child: CircularProgressIndicator(strokeWidth: 2, color: onSurface),
        ),
      );
    } else if (widget.canManage &&
        request.status == SeerrRequest.statusPending) {
      row = Row(
        children: [
          Expanded(
            child: _CardActionButton(
              label: l10n.approve,
              icon: Icons.check_circle_outline,
              color: AppColorScheme.statusAvailable,
              focusNode: _approveFocus,
              onPressed: widget.onApprove,
            ),
          ),
          SizedBox(width: 8 * scale),
          Expanded(
            child: _CardActionButton(
              label: l10n.declineAction,
              icon: Icons.cancel_outlined,
              color: AppColorScheme.statusError,
              focusNode: _declineFocus,
              onPressed: widget.onDecline,
            ),
          ),
        ],
      );
    } else if (request.status == SeerrRequest.statusFailed &&
        (widget.canManage || request.canRemove)) {
      final retry = widget.canManage
          ? _CardActionButton(
              label: l10n.retry,
              icon: Icons.refresh,
              color: AppColorScheme.statusPending,
              focusNode: _retryFocus,
              onPressed: widget.onRetry,
            )
          : null;
      final remove = request.canRemove
          ? _CardActionButton(
              label: l10n.remove,
              icon: Icons.delete_outline,
              color: AppColorScheme.statusError,
              focusNode: _removeFocus,
              onPressed: widget.onRemove,
            )
          : null;
      row = retry != null && remove != null
          ? Row(
              children: [
                Expanded(child: retry),
                SizedBox(width: 8 * scale),
                Expanded(child: remove),
              ],
            )
          : (retry ?? remove)!;
    } else {
      return const [];
    }
    // The spinner takes the buttons' height, so the card does not jump when
    // a tap starts the action.
    return [
      SizedBox(height: 10 * scale),
      SizedBox(height: 36 * scale, child: row),
    ];
  }

  /// The buttons over the poster's foot: approve and decline, retry and
  /// remove, or the spinner. Icon only, since a TV tile is too narrow for two
  /// labeled buttons. The stacked card builds its own labeled pair inline.
  List<Widget> _actions(AppLocalizations l10n) {
    if (widget.isActioning) {
      final scale = _uiScale();
      return [
        Container(
          width: 36 * scale,
          height: 36 * scale,
          padding: EdgeInsets.all(9 * scale),
          decoration: BoxDecoration(
            color: _posterActionBackdrop,
            shape: BoxShape.circle,
          ),
          child: const CircularProgressIndicator(
            strokeWidth: 2,
            color: Colors.white,
          ),
        ),
      ];
    }
    if (widget.canManage && request.status == SeerrRequest.statusPending) {
      return [
        _CardActionButton(
          label: l10n.approve,
          icon: Icons.check_circle_outline,
          color: AppColorScheme.statusAvailable,
          focusNode: _approveFocus,
          onPressed: widget.onApprove,
          compact: true,
        ),
        _CardActionButton(
          label: l10n.declineAction,
          icon: Icons.cancel_outlined,
          color: AppColorScheme.statusError,
          focusNode: _declineFocus,
          onPressed: widget.onDecline,
          compact: true,
        ),
      ];
    }
    if (request.status == SeerrRequest.statusFailed) {
      return [
        if (widget.canManage)
          _CardActionButton(
            label: l10n.retry,
            icon: Icons.refresh,
            color: AppColorScheme.statusPending,
            focusNode: _retryFocus,
            onPressed: widget.onRetry,
            compact: true,
          ),
        if (request.canRemove)
          _CardActionButton(
            label: l10n.removeRequest,
            icon: Icons.delete_outline,
            color: AppColorScheme.statusError,
            focusNode: _removeFocus,
            onPressed: widget.onRemove,
            compact: true,
          ),
      ];
    }
    return const [];
  }
}

/// The band at the foot of a poster tile. Status colour only, so a wall of
/// tiles is easy to scan. Not a progress bar: the app already has one.
class _StatusStripe extends StatelessWidget {
  final Color color;
  final double scale;

  const _StatusStripe({required this.color, required this.scale});

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 5 * scale,
    child: ColoredBox(color: color),
  );
}

class _StatusPill extends StatelessWidget {
  final String label;
  final Color color;
  final IconData? icon;

  const _StatusPill({required this.label, required this.color, this.icon});

  @override
  Widget build(BuildContext context) => StatusPill(
    label: label,
    color: color,
    icon: icon,
    fontSize: StatusPill.size * _uiScale(),
  );
}

/// What Radarr or Sonarr is waiting on, as a pill in the request's colour,
/// where the status pill would be.
class _WaitPill extends StatelessWidget {
  final ArrWait wait;
  final Color color;
  final bool showLastSearch;

  const _WaitPill({
    required this.wait,
    required this.color,
    this.showLastSearch = true,
  });

  @override
  Widget build(BuildContext context) {
    final (icon, label) = arrWaitLine(
      context,
      wait,
      showLastSearch: showLastSearch,
    );
    return _StatusPill(label: label, color: color, icon: icon);
  }
}

class _StatusChip extends StatelessWidget {
  final SeerrRequest request;

  const _StatusChip({required this.request});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final (label, color) = _statusInfo(l10n);
    return _StatusPill(label: label, color: color);
  }

  /// Label and colour for a request, shared by the pill and the tile stripe.
  static (String, Color) infoFor(SeerrRequest request, AppLocalizations l10n) =>
      _StatusChip(request: request)._statusInfo(l10n);

  /// Mirrors the seerr web UI: the request's own status wins only for
  /// declined, cancelled and failed, everything else reflects the media status.
  (String, Color) _statusInfo(AppLocalizations l10n) {
    if (request.status == SeerrRequest.statusDeclined) {
      return (l10n.declinedStatus, AppColorScheme.statusError);
    }
    if (request.status == SeerrRequest.statusCancelled) {
      return (l10n.cancelledStatus, Colors.grey);
    }
    if (request.status == SeerrRequest.statusFailed) {
      return (l10n.failedStatus, AppColorScheme.statusError);
    }
    // Media status wins, not the request status. A completed request whose
    // media was later deleted is media status 7. Seerr's own RequestCard reads
    // media.status too.
    final mediaStatus = request.is4k
        ? request.media?.status4k
        : request.media?.status;
    // Seerr shows one media status as two words. Its StatusBadge reads
    // "Processing" when downloadStatus is not empty and "Requested" when it is
    // empty. Waiting on Radarr and downloading are the same code but not the
    // same state, so mirror that.
    final queue = request.is4k
        ? request.media?.downloadStatus4k
        : request.media?.downloadStatus;
    final inProgress = queue != null && queue.isNotEmpty;
    return switch (mediaStatus) {
      2 => (l10n.pendingStatus, AppColorScheme.statusPending),
      3 =>
        inProgress
            ? (l10n.processingStatus, AppColorScheme.statusRequested)
            : (l10n.seerrRequestedStatus, AppColorScheme.statusRequested),
      4 =>
        inProgress
            ? (l10n.processingStatus, AppColorScheme.statusRequested)
            : (l10n.partiallyAvailable, AppColorScheme.statusAvailable),
      5 => (l10n.seerrAvailableStatus, AppColorScheme.statusAvailable),
      6 => (l10n.blocklistedStatus, AppColorScheme.statusError),
      7 => (l10n.deletedStatus, AppColorScheme.statusError),
      // Only when the media status is unknown does the request status
      // decide.
      _ => switch (request.status) {
        SeerrRequest.statusPending => (
          l10n.pendingStatus,
          AppColorScheme.statusPending,
        ),
        SeerrRequest.statusCompleted => (
          l10n.seerrAvailableStatus,
          AppColorScheme.statusAvailable,
        ),
        _ => (l10n.approvedStatus, AppColorScheme.accent),
      },
    };
  }
}

class _IssueCard extends StatefulWidget {
  final SeerrIssue issue;
  final SeerrMediaSummary? summary;
  final bool canResolve;
  final bool isActioning;
  final VoidCallback? onTap;
  final VoidCallback? onResolve;

  const _IssueCard({
    required this.issue,
    this.summary,
    required this.canResolve,
    required this.isActioning,
    this.onTap,
    this.onResolve,
  });

  @override
  State<_IssueCard> createState() => _IssueCardState();
}

class _IssueCardState extends State<_IssueCard> with FocusStateMixin {
  final _cardFocus = FocusNode(debugLabel: 'issue-card');
  final _resolveFocus = FocusNode(debugLabel: 'issue-resolve');

  SeerrIssue get issue => widget.issue;

  @override
  void dispose() {
    _cardFocus.dispose();
    _resolveFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final media = issue.media;
    final posterPath = media?.posterPath ?? widget.summary?.posterPath;
    final title =
        media?.title ?? media?.name ?? widget.summary?.title ?? l10n.unknown;
    final reporter = _issueReporterLabel(l10n, issue);
    final date = _formatRequestDate(context, issue.createdAt);
    final scope = _issueScopeLabel(l10n, issue);
    final typeLine = scope.isEmpty
        ? _issueTypeLabel(l10n, issue).toUpperCase()
        : '${_issueTypeLabel(l10n, issue).toUpperCase()} · $scope';
    // Silo's threads hold every reporter's words, so they aren't counted.
    final replyCount = issue.siloScope == null ? issue.comments.length - 1 : 0;

    return _CardActionFocus(
      cardFocus: _cardFocus,
      actionFocuses: [_resolveFocus],
      child: MouseRegion(
        onEnter: (_) => setHovered(true),
        onExit: (_) => setHovered(false),
        child: _HubCardShell(
          highlighted: showFocusBorder,
          highlightColor: focusColor,
          expandOnFocus: cardFocusExpansion,
          child: _buildCard(
            l10n,
            posterPath,
            title,
            typeLine,
            reporter,
            date,
            replyCount,
          ),
        ),
      ),
    );
  }

  Widget _buildCard(
    AppLocalizations l10n,
    String? posterPath,
    String title,
    String typeLine,
    String reporter,
    String date,
    int replyCount,
  ) {
    final scale = _uiScale();
    final onSurface = AppColorScheme.onSurface;

    return InkWell(
      onTap: widget.onTap,
      mouseCursor: SystemMouseCursors.click,
      focusNode: _cardFocus,
      onFocusChange: setFocused,
      child: SizedBox(
        height: _cardHeight * scale,
        child: Row(
          children: [
            SizedBox(
              width: _cardPosterWidth * scale,
              child: posterPath != null
                  ? OfflineAwareImage(
                      // Silo's posters come as whole URLs.
                      imageUrl: seerrImageUrl(_tmdbPosterBase, posterPath),
                      fit: BoxFit.cover,
                      height: double.infinity,
                      placeholder: (_, _) =>
                          ColoredBox(color: AppColorScheme.surfaceVariant),
                    )
                  : Container(
                      color: AppColorScheme.surfaceVariant,
                      child: Icon(
                        Icons.report_problem_outlined,
                        color: onSurface.withValues(alpha: 0.24),
                        size: 40 * scale,
                      ),
                    ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(12 * scale),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: onSurface,
                        fontSize: 15 * scale,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 4 * scale),
                    Text(
                      typeLine,
                      style: TextStyle(
                        color: onSurface.withValues(alpha: 0.54),
                        fontSize: 11 * scale,
                      ),
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        _IssueStatusChip(issue: issue),
                        if (replyCount > 0) ...[
                          const SizedBox(width: 8),
                          Text(
                            l10n.commentsCount(replyCount),
                            style: TextStyle(
                              color: onSurface.withValues(alpha: 0.38),
                              fontSize: 11 * scale,
                            ),
                          ),
                        ],
                        const Spacer(),
                        if (date.isNotEmpty)
                          Text(
                            date,
                            style: TextStyle(
                              color: onSurface.withValues(alpha: 0.38),
                              fontSize: 11 * scale,
                            ),
                          ),
                      ],
                    ),
                    SizedBox(height: 4 * scale),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            reporter,
                            style: TextStyle(
                              color: onSurface.withValues(alpha: 0.54),
                              fontSize: 12 * scale,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (widget.isActioning)
                          SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: onSurface,
                            ),
                          )
                        else if (widget.canResolve)
                          _CardActionButton(
                            label: issue.isOpen
                                ? l10n.resolveAction
                                : l10n.reopenAction,
                            icon: issue.isOpen
                                ? Icons.check_circle_outline
                                : Icons.refresh,
                            color: issue.isOpen
                                ? AppColorScheme.statusAvailable
                                : AppColorScheme.statusPending,
                            focusNode: _resolveFocus,
                            onPressed: widget.onResolve,
                          ),
                      ],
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
}

class _IssueStatusChip extends StatelessWidget {
  final SeerrIssue issue;

  const _IssueStatusChip({required this.issue});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isOpen = issue.isOpen;
    return _StatusPill(
      label: isOpen
          ? l10n.openStatus
          : issue.dismissed
          ? l10n.issueStatusDismissed
          : l10n.resolvedStatus,
      color: isOpen
          ? AppColorScheme.statusPending
          : issue.dismissed
          // Closed without a fix, which isn't a success.
          ? AppColorScheme.onSurface.withValues(alpha: 0.54)
          : AppColorScheme.statusAvailable,
    );
  }
}

class _IssueThreadDialog extends StatefulWidget {
  final SeerrIssuesViewModel vm;
  final int issueId;

  const _IssueThreadDialog({required this.vm, required this.issueId});

  @override
  State<_IssueThreadDialog> createState() => _IssueThreadDialogState();
}

class _IssueThreadDialogState extends State<_IssueThreadDialog> {
  final _commentController = TextEditingController();
  bool _sending = false;

  SeerrIssue? get _issue =>
      widget.vm.state.issues.where((i) => i.id == widget.issueId).firstOrNull;

  @override
  void initState() {
    super.initState();
    widget.vm.addListener(_onChanged);
  }

  @override
  void dispose() {
    widget.vm.removeListener(_onChanged);
    _commentController.dispose();
    super.dispose();
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  Future<void> _sendComment() async {
    final message = _commentController.text.trim();
    if (message.isEmpty || _sending) return;
    setState(() => _sending = true);
    await widget.vm.addComment(widget.issueId, message);
    if (mounted) {
      _commentController.clear();
      setState(() => _sending = false);
    }
  }

  void _confirmDelete(SeerrIssue issue) {
    final l10n = AppLocalizations.of(context);
    final onSurface = AppColorScheme.onSurface;
    final withdraw = issue.siloScope == 'report';
    final action = withdraw ? l10n.withdrawIssueAction : l10n.delete;
    showFocusRestoringDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog.adaptive(
        backgroundColor: AppColorScheme.surface,
        title: Text(
          action,
          style: TextStyle(color: onSurface),
        ),
        content: Text(
          switch (issue.siloScope) {
            'report' => l10n.withdrawIssueConfirm,
            'issue' => l10n.deleteSiloIssueConfirm,
            _ => l10n.deleteIssueConfirm,
          },
          style: TextStyle(color: onSurface.withValues(alpha: 0.7)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              final deleted = widget.vm.deleteIssue(widget.issueId);
              _reportIssueAction(context, deleted);
              Navigator.pop(context);
            },
            style: TextButton.styleFrom(
              foregroundColor: AppColorScheme.statusError,
            ),
            child: Text(action),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final issue = _issue;
    if (issue == null) {
      return const SizedBox(
        height: 120,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    final vm = widget.vm;
    final onSurface = AppColorScheme.onSurface;
    final scope = _issueScopeLabel(l10n, issue);
    final isActioning = vm.state.actioningIssueId == issue.id;
    final resolveColor = issue.isOpen
        ? AppColorScheme.statusAvailable
        : AppColorScheme.statusPending;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _IssueStatusChip(issue: issue),
              const SizedBox(width: 8),
              Text(
                scope.isEmpty
                    ? _issueTypeLabel(l10n, issue)
                    : '${_issueTypeLabel(l10n, issue)} · $scope',
                style: TextStyle(
                  color: onSurface.withValues(alpha: 0.7),
                  fontSize: 13,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 260),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final (index, comment) in issue.comments.indexed)
                    _CommentBubble(
                      // The first comment is the description, written by
                      // whoever reported the issue. Silo names its authors,
                      // so one without a name is its tracker or the server.
                      author: comment.user?.bestName ??
                          (index == 0 && issue.siloScope == null
                              ? issue.createdBy?.bestName
                              : null) ??
                          l10n.unknown,
                      message: comment.message ?? '',
                    ),
                ],
              ),
            ),
          ),
          if (vm.canComment(issue)) ...[
            const SizedBox(height: 4),
            Row(
              children: [
                Expanded(
                  child: SeerrTextField(
                    controller: _commentController,
                    hint: l10n.addComment,
                    onSubmitted: (_) => _sendComment(),
                  ),
                ),
                const SizedBox(width: 8),
                FocusableWrapper(
                  onSelect: _sending ? null : _sendComment,
                  borderRadius: 8,
                  disableScale: true,
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: _sending
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Icon(
                            Icons.send,
                            color: onSurface.withValues(alpha: 0.7),
                          ),
                  ),
                ),
              ],
            ),
            if (issue.commentsSharedWithTracker) ...[
              const SizedBox(height: 6),
              Text(
                l10n.issueCommentSharedWithTracker,
                style: TextStyle(
                  color: onSurface.withValues(alpha: 0.54),
                  fontSize: 12,
                ),
              ),
            ],
          ],
          const SizedBox(height: 16),
          Row(
            children: [
              if (vm.canResolve(issue))
                Expanded(
                  child: SeerrDialogButton(
                    primary: true,
                    primaryColor: resolveColor,
                    foreground: _onStatusColor(resolveColor),
                    icon: issue.isOpen ? Icons.check : Icons.refresh,
                    label: issue.isOpen ? l10n.resolveAction : l10n.reopenAction,
                    onPressed: isActioning
                        ? null
                        : () => _reportIssueAction(
                            context,
                            issue.isOpen
                                ? vm.resolveIssue(issue.id)
                                : vm.reopenIssue(issue.id),
                          ),
                  ),
                ),
              if (vm.canDelete(issue)) ...[
                const SizedBox(width: 8),
                Expanded(
                  child: SeerrDialogButton(
                    label: issue.siloScope == 'report'
                        ? l10n.withdrawIssueAction
                        : l10n.delete,
                    foreground: AppColorScheme.statusError,
                    onPressed: isActioning ? null : () => _confirmDelete(issue),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

/// Focusable so long threads can be scrolled with the D-pad.
class _CommentBubble extends StatefulWidget {
  final String author;
  final String message;

  const _CommentBubble({required this.author, required this.message});

  @override
  State<_CommentBubble> createState() => _CommentBubbleState();
}

class _CommentBubbleState extends State<_CommentBubble> with FocusStateMixin {
  @override
  Widget build(BuildContext context) {
    final onSurface = AppColorScheme.onSurface;
    return Focus(
      onFocusChange: (focused) {
        setFocused(focused);
        if (focused) {
          Scrollable.ensureVisible(
            context,
            alignment: 0.5,
            duration: const Duration(milliseconds: 150),
          );
        }
      },
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: onSurface.withValues(alpha: showFocusBorder ? 0.12 : 0.06),
          borderRadius: AppRadius.circular(8),
          border: Border.fromBorderSide(
            ThemeRegistry.active.borders.chipBorder.copyWith(
              color: showFocusBorder ? focusColor : Colors.transparent,
            ),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.author,
              style: TextStyle(
                color: onSurface,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              widget.message,
              style: TextStyle(
                color: onSurface.withValues(alpha: 0.7),
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Says so when resolving, reopening or deleting an issue failed. The
/// messenger is taken now, since the dialog may close before the answer.
Future<void> _reportIssueAction(BuildContext context, Future<bool> action) async {
  final messenger = ScaffoldMessenger.maybeOf(context);
  final message = AppLocalizations.of(context).issueActionFailed;
  if (await action) return;
  messenger?.showSnackBar(SnackBar(content: Text(message)));
}
