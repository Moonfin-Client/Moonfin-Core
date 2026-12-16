import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../data/repositories/seerr_repository.dart';
import '../../../data/viewmodels/seerr_discover_view_model.dart';
import '../../../l10n/app_localizations.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../ui/mixins/focus_state_mixin.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/platform_detection.dart';
import '../../navigation/destinations.dart';
import '../../navigation/route_lifecycle_observer.dart';
import '../../util/error_message.dart';
import '../../widgets/adaptive/adaptive_glass.dart';
import '../../widgets/navigation_layout.dart';
import '../../widgets/quick_return_wrapper.dart';
import '../home/home_backdrop.dart';
import '../home/home_row_selection.dart';
import '../home/home_screen.dart';

/// Seerr's discover page: Home's rows, fed the rows picked in Seerr's
/// settings, under Search and Requests buttons.
class SeerrDiscoverScreen extends StatefulWidget {
  const SeerrDiscoverScreen({super.key});

  @override
  State<SeerrDiscoverScreen> createState() => _SeerrDiscoverScreenState();
}

class _SeerrDiscoverScreenState extends State<SeerrDiscoverScreen>
    with RouteAware {
  SeerrDiscoverViewModel? _viewModel;
  final _prefs = GetIt.instance<UserPreferences>();
  late final _selection = HomeRowSelection(
    isOnTop: () => ModalRoute.isCurrentOf(context) ?? true,
  );
  final _rowsKey = GlobalKey<HomeRowListState>();
  final _isScrolledToTop = ValueNotifier(true);

  /// Only the media bar reads this, and Discover has none.
  final _hoverPaused = ValueNotifier(false);
  final _requestsEntryFocusNode = FocusNode(debugLabel: 'seerrRequestsEntry');
  final _searchEntryFocusNode = FocusNode(debugLabel: 'seerrSearchEntry');
  int _badgeCount = 0;
  ModalRoute<dynamic>? _route;

  @override
  void initState() {
    super.initState();
    _prefs.addListener(_onPrefsChanged);
    _initViewModel();
  }

  Future<void> _initViewModel() async {
    final vm = await GetIt.instance.getAsync<SeerrDiscoverViewModel>();
    if (!mounted) return;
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

  void _focusRows() => _rowsKey.currentState?.focusRows();

  void _onPrefsChanged() {
    _viewModel?.applyRowConfig();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _route = ModalRoute.of(context);
    if (_route case final route?) routeLifecycleObserver.subscribe(this, route);
  }

  // Seerr's row picker saves without telling anyone, so look again whenever
  // Discover is back on top.
  @override
  void didPopNext() => _viewModel?.applyRowConfig();

  @override
  void dispose() {
    routeLifecycleObserver.unsubscribe(this);
    _prefs.removeListener(_onPrefsChanged);
    _selection.dispose();
    _isScrolledToTop.dispose();
    _hoverPaused.dispose();
    _requestsEntryFocusNode.dispose();
    _searchEntryFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final backdropStyle = _prefs.resolveHomeBackdropStyle();
    final vm = _viewModel;
    return Scaffold(
      backgroundColor: AppColorScheme.background,
      body: NavigationLayout(
        activeRoute: Destinations.seerrDiscover,
        showBackButton: true,
        child: QuickReturnWrapper(
          isAtStart: _isScrolledToTop,
          onReturn: () => _rowsKey.currentState?.returnToTop(),
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (backdropStyle != UserPreferences.homeBackdropOff)
                ValueListenableBuilder<String?>(
                  valueListenable: _selection.backdropUrl,
                  builder: (context, url, _) => HomeBackdrop(
                    url: url,
                    blurAmount: _prefs
                        .get(UserPreferences.browsingBackgroundBlurAmount)
                        .toDouble(),
                    style: PlatformDetection.useMobileUi
                        ? UserPreferences.homeBackdropFullScreen
                        : backdropStyle,
                  ),
                ),
              const HomeGradientScrim(),
              if (vm != null)
                Positioned.fill(
                  child: HomeRowList(
                    key: _rowsKey,
                    viewModel: vm,
                    mediaBarViewModel: null,
                    prefs: _prefs,
                    selectedItemNotifier: _selection.item,
                    onItemSelected: _selection.select,
                    isHoverPausedNotifier: _hoverPaused,
                    isScrolledToTopNotifier: _isScrolledToTop,
                    route: _route,
                    hostRoute: Destinations.seerrDiscover,
                    onUpFromTop: _requestsEntryFocusNode.requestFocus,
                    topBar: _buildEntryButtons(context),
                    topBarExtent:
                        44.0 * MediaQuery.textScalerOf(context).scale(1.0) + 8,
                    emptyBuilder: (context) => _buildEmpty(vm),
                    showRowSubtitles: false,
                    focusMemoryPrefix: 'seerr_discover_',
                    autofocusFirstRow: true,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEntryButtons(BuildContext context) {
    final navbarIsTop =
        _prefs.get(UserPreferences.navbarPosition) == NavbarPosition.top;
    final padding = MediaQuery.paddingOf(context);
    return Padding(
      padding: EdgeInsets.only(
        // Phones keep the back button in the other corner.
        left: PlatformDetection.useMobileUi
            ? (navbarIsTop ? 24 : 68) + padding.left
            : 0,
        // An opened folding phone on its side keeps the clock in this corner.
        right: 24 + padding.right,
      ),
      child: Align(
        alignment: Alignment.topRight,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.topRight,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // The app's own search, which lists library titles and ones to
              // request side by side.
              _RequestsEntryButton(
                focusNode: _searchEntryFocusNode,
                icon: Icons.search,
                label: AppLocalizations.of(context).search,
                onTap: () =>
                    context.navigateTopLevel(Destinations.searchRequests),
                onDown: _focusRows,
                onUp: _focusNavbarFromEntry,
              ),
              const SizedBox(width: 10),
              _RequestsEntryButton(
                focusNode: _requestsEntryFocusNode,
                badgeCount: _badgeCount,
                onTap: _openRequests,
                onDown: _focusRows,
                onUp: _focusNavbarFromEntry,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmpty(SeerrDiscoverViewModel vm) {
    final error = vm.error;
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            error == null ? l10n.noItems : describeError(error, l10n),
            style: TextStyle(
              color: AppColorScheme.onSurface.withValues(alpha: 0.7),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => vm.refresh(preserveExisting: false),
            child: Text(l10n.retry),
          ),
        ],
      ),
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
