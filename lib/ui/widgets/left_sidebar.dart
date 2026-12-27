import 'dart:async';

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../auth/repositories/user_repository.dart';
import '../../data/models/aggregated_library.dart';
import '../../data/repositories/multi_server_repository.dart';
import '../../data/repositories/user_views_repository.dart';
import '../../data/services/achievements_service.dart';
import '../../data/services/library_scope_service.dart';
import '../../data/services/plugin_sync_service.dart';
import '../../preference/media_bar_style.dart';
import '../../preference/preference_constants.dart';
import '../../preference/seerr_preferences.dart';
import '../../preference/user_preferences.dart';
import '../../l10n/app_localizations.dart';
import '../../util/audio_artwork_url.dart';
import '../../util/clock_format.dart';
import '../../util/focus/dpad_keys.dart';
import '../../util/focus/input_mode_tracker.dart';
import '../../util/game_library.dart';
import '../../util/live_tv_library.dart';
import '../../util/overlay_color_palette.dart';
import '../../util/platform_detection.dart';
import '../../util/user_image_url.dart';
import '../navigation/destinations.dart';
import '../navigation/home_refresh_bus.dart';
import '../navigation/route_lifecycle_observer.dart';
import 'navigation_layout.dart';
import 'settings/settings_panel.dart';
import '../screens/downloads/downloads_panel.dart';
import 'downloads_nav_slot.dart';
import 'friends_nav_slot.dart';
import '../screens/watch_party/watch_together_route.dart';
import '../screens/settings/settings_side_panel.dart';
import 'seerr_icons.dart';
import 'server_messages_dialog.dart';
import 'server_messages_nav_slot.dart';
import 'unread_badge.dart';
import 'focus/can_claim_initial_focus.dart';
import 'shuffle_overlay.dart';
import 'user_menu_dialog.dart';

import 'package:playback_core/playback_core.dart';
import '../../data/models/aggregated_item.dart';
import '../../data/services/media_server_client_factory.dart';
import '../navigation/app_router.dart';
import 'offline_aware_image.dart';
import 'adaptive/sf_symbol.dart';
import 'user_avatar_image.dart';
import 'media_bar.dart';
import 'mediabar/media_bar_layout.dart';
import 'nav_styles/mosaic_nav.dart';
import 'nav_styles/nav_back_guard.dart';
import 'nav_styles/nav_button_style.dart';
import 'nav_styles/nav_entry.dart';
import 'nav_styles/reel_nav.dart';
import '../../data/services/saved_media_presence.dart';
import '../../data/services/server_messages_service.dart';

const _kExpandedWidthDesktop = 240.0;
const _kExpandedWidthMobile = 260.0;
const _kExpandDuration = Duration(milliseconds: 200);
const _kExpandedWidthTV = 280.0;
const _kCollapsedWidthTV = 72.0;
const _kExpandedBackdropWidthTV = _kExpandedWidthTV - 16.0;
const _kBackdropEdgeBlendWidthTV =
    _kExpandedWidthTV - _kExpandedBackdropWidthTV;

class LeftSidebar extends StatefulWidget {
  /// The room the menu button takes in a phone's top left corner, its 40
  /// point circle and the 8 around it.
  static const double mobileMenuExtent = 56;

  final String? activeRoute;
  final FocusNode? contentFocusNode;
  final bool showBackButton;

  /// Notifier updated when the sidebar's focus state changes.
  /// Use this instead of walking the element tree to determine if the
  /// current focus is within the sidebar; it's resilient during teardown.
  static final ValueNotifier<bool> isFocusedNotifier = ValueNotifier<bool>(false);

  const LeftSidebar({
    super.key,
    this.activeRoute,
    this.contentFocusNode,
    this.showBackButton = false,
  });

  @override
  State<LeftSidebar> createState() => _LeftSidebarState();
}

class _LeftSidebarState extends State<LeftSidebar> with RouteAware {
  // How the desktop rail stood on the page in front, so the rail of the page
  // opening or coming back stands the same.
  static ({bool expanded, bool labels, bool libraries, State owner})?
  _sharedRail;
  // How far that rail was scrolled, which an open rail takes too.
  static ({double offset, State owner})? _sharedScroll;

  void _onRailScrolled() {
    if (!_desktopRail || !(_route?.isCurrent ?? true)) return;
    _sharedScroll = (offset: _scrollController.offset, owner: this);
  }

  // Scrolls an open rail to [offset], as far as it goes, and holds its place
  // for the next rail.
  void _takeScroll(double offset) {
    if (!mounted || !_scrollController.hasClients) return;
    if (_isExpanded) {
      final position = _scrollController.position;
      _scrollController.jumpTo(
        offset.clamp(position.minScrollExtent, position.maxScrollExtent),
      );
    }
    _sharedScroll = (offset: _scrollController.offset, owner: this);
  }

  ModalRoute<dynamic>? _route;
  bool _railHovered = false;
  // Bumped to take the other page's Libraries group at once, which
  // AnimatedSize can't do with a zero duration.
  int _railTaken = 0;

  bool get _desktopRail =>
      (PlatformDetection.isDesktop ||
          (PlatformDetection.isWeb && !PlatformDetection.useMobileUi)) &&
      !PlatformDetection.isTV &&
      _style == SidebarStyle.classic;

  bool get _routeMoving {
    final route = _route;
    return route != null &&
        ((route.animation?.isAnimating ?? false) ||
            (route.secondaryAnimation?.isAnimating ?? false));
  }

  // Coming back takes the rail as the page leaving has it. A page that has
  // come in folds a rail it started open once neither the pointer nor focus
  // is in it.
  void _onRouteMoved(AnimationStatus _) {
    if (!mounted || !_desktopRail) return;
    final route = _route!;
    final shared = _sharedRail;
    if (route.secondaryAnimation?.status == AnimationStatus.reverse) {
      if (shared != null &&
          (shared.expanded != _isExpanded ||
              shared.labels != _showLabels ||
              shared.libraries != _librariesExpanded)) {
        setState(() => _takeRail(shared));
      }
    } else if (!_routeMoving &&
        route.isCurrent &&
        !_railHovered &&
        !_sidebarFocus.hasFocus) {
      _collapse();
    }
  }

  // Takes the rail as [shared] has it, and the labels it has yet to show.
  void _takeRail(
    ({bool expanded, bool labels, bool libraries, State owner}) shared,
  ) {
    _isExpanded = shared.expanded;
    _showLabels = shared.labels;
    _librariesExpanded = shared.libraries;
    _railTaken++;
    if (_isExpanded && !_showLabels) _revealLabelsSoon();
  }

  final _userRepo = GetIt.instance<UserRepository>();
  final _prefs = GetIt.instance<UserPreferences>();
  final _viewsRepo = GetIt.instance<UserViewsRepository>();
  final _sidebarFocus = FocusScopeNode(debugLabel: 'LeftSidebar');
  final _homeFocusNode = FocusNode(debugLabel: 'LeftSidebarHome');
  final _settingsFocusNode = FocusNode(debugLabel: 'LeftSidebarSettings');
  final _serverMessagesFocusNode = FocusNode(
    debugLabel: 'LeftSidebarServerMessages',
  );
  final _friendsFocusNode = FocusNode(debugLabel: 'LeftSidebarFriends');
  final _profileFocusNode = FocusNode(debugLabel: 'LeftSidebarProfile');
  final _musicCardFocusNode = FocusNode(debugLabel: 'SidebarMusicCard');
  final _mosaicRestFocus = FocusNode(debugLabel: 'MosaicMenuButton');
  final Map<String, FocusNode> _tileFocus = {};
  // Where the Reel stands on its endless wheel. It's only wrapped onto the
  // entries when one is looked up, so each entry's widget glides as it turns.
  int _reelCenter = 0;
  List<NavEntry> _styleEntriesCache = const [];
  late final VoidCallback _focusNavbarCallback;
  late final VoidCallback _focusAvatarCallback;
  VoidCallback? _previousFocusNavbarCallback;
  VoidCallback? _previousFocusAvatarCallback;
  late final ScrollController _scrollController;

  List<AggregatedLibrary> _libraries = NavigationLayout.lastLibraries();
  bool _isExpanded = false;
  bool _showLabels = false;
  bool _librariesExpanded = false;
  bool _canExpandViaFocus = false;
  // Set when a rail item opens a screen.
  bool _openedRouteFromRail = false;
  // Armed on Back; the next focus change uses or clears it.
  bool _awaitingPopFocusRestore = false;
  // Tracked per instance instead of reading the shared isFocusedNotifier,
  // where a stale value from another route's sidebar would break focus-gain
  // detection and leave focus stuck in a collapsed rail.
  bool _sidebarHadFocus = false;
  bool _friendsAvailable = FriendsNavSlot.isAvailable();
  Timer? _clockTimer;
  Timer? _labelTimer;
  Timer? _focusExpandGateTimer;
  Timer? _focusHomeTimer;
  Timer? _librariesReloadDebounce;
  late final ValueNotifier<String> _currentTime;
  StreamSubscription? _userSub;
  String? _userImageUrl;
  FocusNode? _previousFocus;

  bool get _isMobile => PlatformDetection.useMobileUi;

  @override
  void initState() {
    super.initState();
    _currentTime = ValueNotifier<String>('');
    _focusNavbarCallback = () {
      if (!mounted) return;
      if (_style == SidebarStyle.mosaic) {
        if (_isExpanded) {
          _focusMosaicTile();
        } else {
          _expand();
        }
        return;
      }
      if (_homeFocusNode.context == null) return;
      // Expand the rail directly instead of relying on the focus listener,
      // whose expansion can be blocked right after this sidebar mounts.
      if (!_isMobile && !_isExpanded) {
        _expand();
      }
      _homeFocusNode.requestFocus();
    };
    _focusAvatarCallback = () {
      if (!mounted) return;
      if (_profileFocusNode.context != null) {
        _profileFocusNode.requestFocus();
      } else {
        _expand();
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          if (_profileFocusNode.context != null) {
            _profileFocusNode.requestFocus();
          } else {
            _homeFocusNode.requestFocus();
          }
        });
      }
    };
    _previousFocusNavbarCallback = NavigationLayout.focusNavbarNotifier.value;
    _previousFocusAvatarCallback =
        NavigationLayout.focusNavbarAvatarNotifier.value;
    NavigationLayout.focusNavbarNotifier.value = _focusNavbarCallback;
    NavigationLayout.focusNavbarAvatarNotifier.value = _focusAvatarCallback;
    NavigationLayout.chromeFocusRoots.add(_sidebarFocus);
    _updateClock();
    _clockTimer = Timer.periodic(
      const Duration(seconds: 30),
      (_) => _updateClock(),
    );
    _loadUserImage();
    _userSub = _userRepo.currentUserStream.listen((_) => _loadUserImage());
    _prefs.addListener(_onPrefsChanged);
    _viewsRepo.addListener(_onUserViewsChanged);
    GetIt.instance<PluginSyncService>().addListener(_onPrefsChanged);
    if (GetIt.instance.isRegistered<AchievementsService>()) {
      GetIt.instance<AchievementsService>().addListener(_onAchievementsChanged);
    }
    _loadLibraries();
    FocusManager.instance.addListener(_trackPreviousFocus);
    if (PlatformDetection.isTV || (PlatformDetection.isDesktop || (PlatformDetection.isWeb && !PlatformDetection.useMobileUi))) {
      _armTvFocusGate();
      _sidebarFocus.addListener(_onSidebarFocusNodeChanged);
    }
    _profileFocusNode.addListener(() {
      if (mounted) setState(() {});
    });
    _route = RouteListener.routeOf(context);
    _route?.animation?.addStatusListener(_onRouteMoved);
    _route?.secondaryAnimation?.addStatusListener(_onRouteMoved);
    final shared = _sharedRail;
    if (_desktopRail && shared != null) _takeRail(shared);
    // Holds the rail's place for the next rail after the page this one took
    // it from is gone, as a go() takes that page away.
    final scroll = _desktopRail ? _sharedScroll : null;
    if (scroll != null) _sharedScroll = (offset: scroll.offset, owner: this);
    final offset = _isExpanded ? scroll?.offset ?? 0.0 : 0.0;
    _scrollController = ScrollController(initialScrollOffset: offset)
      ..addListener(_onRailScrolled);
    // The first layout doesn't keep the offset in range.
    if (offset > 0) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _takeScroll(offset));
    }
  }

  @override
  void didPopNext() {
    // Holds the rail for the next page once the one leaving is gone, as this
    // page may not build again.
    final rail = _sharedRail;
    if (_desktopRail && rail != null) {
      _sharedRail = (
        expanded: rail.expanded,
        labels: rail.labels,
        libraries: rail.libraries,
        owner: this,
      );
    }
    final scroll = _sharedScroll;
    if (_desktopRail && scroll != null) {
      _takeScroll(scroll.offset);
      // Again once the rail it takes on the way back is laid out.
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => _takeScroll(scroll.offset),
      );
    }
    // Our route is current again. An out of order route teardown can leave
    // the focus bridge pointing at a torn-down chrome instance, so re-assert
    // that it targets this live one.
    NavigationLayout.focusNavbarNotifier.value = _focusNavbarCallback;
    NavigationLayout.focusNavbarAvatarNotifier.value = _focusAvatarCallback;
    _awaitingPopFocusRestore = _openedRouteFromRail;
    _openedRouteFromRail = false;
  }

  @override
  void dispose() {
    _route?.animation?.removeStatusListener(_onRouteMoved);
    _route?.secondaryAnimation?.removeStatusListener(_onRouteMoved);
    if (identical(_sharedRail?.owner, this)) _sharedRail = null;
    if (identical(_sharedScroll?.owner, this)) _sharedScroll = null;
    if (identical(
      NavigationLayout.focusNavbarNotifier.value,
      _focusNavbarCallback,
    )) {
      NavigationLayout.focusNavbarNotifier.value = _previousFocusNavbarCallback;
    }
    if (identical(
      NavigationLayout.focusNavbarAvatarNotifier.value,
      _focusAvatarCallback,
    )) {
      NavigationLayout.focusNavbarAvatarNotifier.value =
          _previousFocusAvatarCallback;
    }
    NavigationLayout.chromeFocusRoots.remove(_sidebarFocus);
    FocusManager.instance.removeListener(_trackPreviousFocus);
    if (PlatformDetection.isTV || (PlatformDetection.isDesktop || (PlatformDetection.isWeb && !PlatformDetection.useMobileUi))) {
      _sidebarFocus.removeListener(_onSidebarFocusNodeChanged);
    }
    _clockTimer?.cancel();
    _labelTimer?.cancel();
    _focusExpandGateTimer?.cancel();
    _focusHomeTimer?.cancel();
    _librariesReloadDebounce?.cancel();
    _homeFocusNode.dispose();
    _settingsFocusNode.dispose();
    _serverMessagesFocusNode.dispose();
    _friendsFocusNode.dispose();
    _profileFocusNode.dispose();
    _musicCardFocusNode.dispose();
    _mosaicRestFocus.dispose();
    for (final node in _tileFocus.values) {
      node.dispose();
    }
    _sidebarFocus.dispose();
    _scrollController.dispose();
    _userSub?.cancel();
    try {
      _viewsRepo.removeListener(_onUserViewsChanged);
    } catch (_) {}
    try {
      GetIt.instance<PluginSyncService>().removeListener(_onPrefsChanged);
    } catch (_) {}
    try {
      GetIt.instance<AchievementsService>().removeListener(
        _onAchievementsChanged,
      );
    } catch (_) {}
    _prefs.removeListener(_onPrefsChanged);
    _currentTime.dispose();
    // Only clear the shared flag if this instance held focus, so a torn-down
    // route's sidebar can't wipe the state of the one the user is on.
    if (_sidebarHadFocus) {
      LeftSidebar.isFocusedNotifier.value = false;
    }
    super.dispose();
  }

  void _onPrefsChanged() {
    if (!mounted) return;
    _updateClock();
    _scheduleLibrariesReload();
    SettingsPanel.rebuildWhenVisible(context);
  }

  void _onUserViewsChanged() {
    if (!mounted) return;
    _scheduleLibrariesReload();
  }

  /// The service also notifies on every badge refresh, which the slot redraws
  /// by itself, so the sidebar only rebuilds when the row comes or goes.
  void _onAchievementsChanged() {
    final available = FriendsNavSlot.isAvailable();
    if (!mounted || available == _friendsAvailable) return;
    setState(() => _friendsAvailable = available);
  }

  // Collapses a burst of change notifications, like the settings sync
  // applying a whole profile, into a single library reload.
  void _scheduleLibrariesReload() {
    _librariesReloadDebounce?.cancel();
    _librariesReloadDebounce = Timer(const Duration(milliseconds: 300), () {
      if (mounted) _loadLibraries();
    });
  }

  void _updateClock() {
    final newTime = formatClockTime(
      DateTime.now(),
      use24Hour: _prefs.get(UserPreferences.use24HourClock),
    );
    if (mounted && _currentTime.value != newTime) {
      _currentTime.value = newTime;
    }
  }

  void _loadUserImage() {
    final user = _userRepo.currentUser;
    if (user == null) {
      setState(() => _userImageUrl = null);
      return;
    }
    try {
      final client = GetIt.instance<MediaServerClient>();
      setState(() => _userImageUrl = taggedUserImageUrl(client, user));
    } catch (_) {
      setState(() => _userImageUrl = null);
    }
  }

  Future<void> _loadLibraries() async {
    final owner = NavigationLayout.librariesOwner();
    try {
      final useMultiServer = _prefs.get(
        UserPreferences.enableMultiServerLibraries,
      );
      final libs = useMultiServer
          ? await GetIt.instance<MultiServerRepository>()
                .getAggregatedLibraries()
          : await _viewsRepo.getUserViews();

      unawaited(GetIt.instance<GameLibraryRegistry>().refresh());

      final filtered = useMultiServer
          ? await GetIt.instance<LibraryScopeService>().withoutHiddenLibraries(
              libs,
            )
          : libs;

      if (mounted && !sameLibraries(_libraries, filtered)) {
        setState(() => _libraries = filtered);
      }
      NavigationLayout.rememberLibraries(
        owner,
        mounted ? _libraries : filtered,
      );
    } catch (_) {}
  }

  // Kids Mode sends /live-tv back to home, so the guide button would only be a
  // dead end.
  bool get _showLiveTvButton =>
      !_kidsMode &&
      _prefs.get(UserPreferences.showLiveTvButton) &&
      _libraries.any(isLiveTvLibrary);

  List<AggregatedLibrary> get _navLibraries =>
      librariesForNav(_libraries, _showLiveTvButton, hideLiveTv: _kidsMode);

  bool get _kidsMode => _prefs.get(UserPreferences.kidsModeEnabled);

  Color _overlayColor() {
    return OverlayColorPalette.resolveColor(
      _prefs.get(UserPreferences.navbarColor),
    );
  }

  double _overlayOpacity() {
    return _prefs.get(UserPreferences.navbarOpacity) / 100.0;
  }

  Border? _railEdge() {
    if (AppColorScheme.edgeGlow) {
      return Border(
        right: ThemeRegistry.active.borders.chipBorder.copyWith(
          color: AppColorScheme.accent,
          width: 1.2,
        ),
      );
    }
    final navBorder = navBorderUnlessPixel();
    return navBorder == null ? null : Border(right: navBorder);
  }

  void _expand() {
    if (_isExpanded) return;
    final style = _style;
    if (style == SidebarStyle.reel) {
      _reelCenter = currentNavEntryIndex(_styleEntriesCache);
    }
    setState(() => _isExpanded = true);
    if (style == SidebarStyle.mosaic && !_isMobile) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _focusMosaicTile());
    }
    _revealLabelsSoon();
  }

  void _revealLabelsSoon() {
    _labelTimer?.cancel();
    final delay = PlatformDetection.isTV
        ? const Duration(milliseconds: 150)
        : const Duration(milliseconds: 100);
    // The rail starts widening on the next frame. Counting from that frame
    // keeps a late frame from showing the labels in a rail still 72 wide.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_isExpanded) return;
      _labelTimer?.cancel();
      _labelTimer = Timer(delay, () {
        if (mounted) setState(() => _showLabels = true);
      });
    });
  }

  void _collapse() {
    // A page moving keeps its rail as it stood.
    if (!_isExpanded || (_desktopRail && _routeMoving)) return;
    _labelTimer?.cancel();
    setState(() {
      _isExpanded = false;
      _showLabels = false;
      _librariesExpanded = false;
    });
  }

  void _toggle() {
    if (_isExpanded) {
      _collapse();
    } else {
      _expand();
    }
  }

  void _onSidebarFocusNodeChanged() {
    final hasFocus = _sidebarFocus.hasFocus;
    if (hasFocus && !_sidebarHadFocus) {
      if (_awaitingPopFocusRestore) {
        _awaitingPopFocusRestore = false;
        _focusHomeTimer?.cancel();
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          _exitSidebarToContent();
        });
      } else if (_canExpandViaFocus) {
        _expand();
        _focusHomeTimer?.cancel();
        _focusHomeTimer = Timer(Duration.zero, () {
          if (!mounted) return;
          // Only jump to the home item when nothing specific was focused.
          // A handoff can target a specific item like the avatar, and
          // re-requesting home here would stomp it.
          final primary = FocusManager.instance.primaryFocus;
          final hasSpecificChild = primary != null &&
              !identical(primary, _sidebarFocus) &&
              _isDescendantOf(primary, _sidebarFocus);
          if (!hasSpecificChild) {
            _homeFocusNode.requestFocus();
          }
        });
      }
    } else if (!hasFocus && _sidebarHadFocus && _canExpandViaFocus) {
      _collapse();
    }
    _sidebarHadFocus = hasFocus;
    LeftSidebar.isFocusedNotifier.value = hasFocus;
  }

  void _openLibrary(AggregatedLibrary lib) {
    final route = libraryRoute(
      lib.id,
      lib.collectionType,
      lib.name,
      serverId: lib.serverId,
    );
    // The library page already open goes on as it is.
    if (context.reopensKeptPage(route)) {
      _exitSidebarToContent();
      return;
    }
    _onNavigate();
    _markNavigationAwayFromSidebar();
    context.navigateTopLevel(route);
  }

  void _markNavigationAwayFromSidebar() {
    if (PlatformDetection.isTV || (PlatformDetection.isDesktop || (PlatformDetection.isWeb && !PlatformDetection.useMobileUi))) {
      _openedRouteFromRail = true;
    }
  }

  void _onSidebarFocusChange(bool hasFocus) {
    if (PlatformDetection.isTV || (PlatformDetection.isDesktop || (PlatformDetection.isWeb && !PlatformDetection.useMobileUi))) {
      return;
    }
    // On mobile, keep sidebar opening explicit (menu tap) to avoid
    // route-to-route focus restoration repeatedly reopening it.
  }

  void _armTvFocusGate() {
    setState(() => _canExpandViaFocus = false);
    _focusExpandGateTimer?.cancel();
    _focusExpandGateTimer = Timer(const Duration(milliseconds: 600), () {
      if (!mounted) return;
      setState(() => _canExpandViaFocus = true);
      // A focus handoff can land while the gate is closed, which leaves a
      // focused item inside a collapsed rail. Heal that now.
      if (_sidebarFocus.hasFocus && !_isExpanded) {
        _expand();
      }
    });
  }

  KeyEventResult _onKeyEvent(FocusNode node, KeyEvent event) {
    if (event is KeyDownEvent) {
      final primary = FocusManager.instance.primaryFocus;
      final insideMusicCard = primary != null && _isDescendantOf(primary, _musicCardFocusNode);

      if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
        if (insideMusicCard) {
          final success = primary.focusInDirection(TraversalDirection.right);
          if (success) {
            return KeyEventResult.handled;
          }
        }
        _collapse();
        _restoreFocusOutsideSidebar();
        return KeyEventResult.handled;
      }
      if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
        if (insideMusicCard) {
          final success = primary.focusInDirection(TraversalDirection.left);
          if (success) {
            return KeyEventResult.handled;
          }
          if (PlatformDetection.isTV) {
            return KeyEventResult.handled;
          }
        } else {
          if (PlatformDetection.isTV) {
            return KeyEventResult.handled;
          }
        }
      }
      if (event.logicalKey == LogicalKeyboardKey.arrowUp &&
          _homeFocusNode.hasFocus) {
        if (_profileFocusNode.context != null) {
          _profileFocusNode.requestFocus();
        }
        return KeyEventResult.handled;
      }
    }
    // A browser maps Up and Down to scrolling, not focus traversal, so move
    // focus here to keep the menu usable from a keyboard.
    if (!PlatformDetection.isTV && event.isActionable) {
      final primary = FocusManager.instance.primaryFocus;
      if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
        primary?.focusInDirection(TraversalDirection.up);
        return KeyEventResult.handled;
      }
      if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
        primary?.focusInDirection(TraversalDirection.down);
        return KeyEventResult.handled;
      }
    }
    return KeyEventResult.ignored;
  }

  bool _isDescendantOf(FocusNode? child, FocusNode parent) {
    FocusNode? current = child;
    while (current != null) {
      if (identical(current, parent)) return true;
      current = current.parent;
    }
    return false;
  }

  void _trackPreviousFocus() {
    // Runs after the rail's listener, so a restore into it is already handled.
    _awaitingPopFocusRestore = false;
    final primary = FocusManager.instance.primaryFocus;
    if (primary == null || _sidebarFocus.hasFocus) return;
    // A page opened over a kept library page isn't where focus comes back to.
    if (NavigationLayout.isKeptByLibrary(context) &&
        !canClaimInitialFocus(context)) {
      return;
    }
    _previousFocus = primary;
  }

  void _restoreFocusOutsideSidebar() {
    if (NavigationLayout.focusDetailsPlayButton()) return;
    final previous = _previousFocus;
    if (previous != null && _isLaidOutFocusNode(previous)) {
      previous.requestFocus();
      return;
    }
    final fallback = widget.contentFocusNode;
    if (fallback != null && _isLaidOutFocusNode(fallback)) {
      final firstContent = _firstFocusableDescendant(fallback);
      if (firstContent != null) {
        firstContent.requestFocus();
      } else {
        fallback.requestFocus();
      }
      return;
    }
    if (mounted) FocusScope.of(context).nextFocus();
  }

  static bool _isLaidOutFocusNode(FocusNode node) {
    if (!node.canRequestFocus) {
      return false;
    }
    final context = node.context;
    if (context == null || !context.mounted) {
      return false;
    }
    final renderObject = context.findRenderObject();
    return renderObject is RenderBox &&
        renderObject.attached &&
        renderObject.hasSize;
  }

  static FocusNode? _firstFocusableDescendant(FocusNode node) {
    for (final child in node.children) {
      if (!child.skipTraversal && _isLaidOutFocusNode(child)) {
        return child;
      }
      final found = _firstFocusableDescendant(child);
      if (found != null) return found;
    }
    return null;
  }

  String _normalizedPath(String path) {
    if (path.isEmpty) return path;
    return (path.endsWith('/') && path.length > 1)
        ? path.substring(0, path.length - 1)
        : path;
  }

  String _currentPath() {
    if (widget.activeRoute != null && widget.activeRoute!.isNotEmpty) {
      return _normalizedPath(widget.activeRoute!);
    }
    try {
      return _normalizedPath(GoRouterState.of(context).uri.path);
    } catch (_) {
      return '';
    }
  }

  bool _isActive(String route) {
    return _currentPath() == _normalizedPath(route);
  }

  @override
  Widget build(BuildContext context) {
    final style = _style;
    if (_desktopRail && !_routeMoving && (_route?.isCurrent ?? true)) {
      _sharedRail = (
        expanded: _isExpanded,
        labels: _showLabels,
        libraries: _librariesExpanded,
        owner: this,
      );
      // Folding moves the rail without telling its listeners.
      if (_scrollController.hasClients) _onRailScrolled();
    }
    return RouteListener(
      listener: this,
      child: style == SidebarStyle.classic
          ? _buildDrawerLayout()
          : _buildStyledLayout(style),
    );
  }

  SidebarStyle get _style => _prefs.get(UserPreferences.sidebarStyle);

  FocusNode _tileFocusFor(String id) =>
      _tileFocus.putIfAbsent(id, () => FocusNode(debugLabel: 'MosaicTile $id'));

  void _focusMosaicTile() {
    if (!mounted || !_isExpanded) return;
    FocusNode node = _homeFocusNode;
    for (final e in _styleEntriesCache) {
      if (e.current && e.kind != NavEntryKind.home) {
        node = _tileFocusFor(e.id);
        break;
      }
    }
    if (node.context != null) {
      node.requestFocus();
    } else if (_homeFocusNode.context != null) {
      _homeFocusNode.requestFocus();
    }
  }

  void _closeStyled() {
    _collapse();
    if (!_isMobile) _restoreFocusOutsideSidebar();
  }

  void _turnReel(int delta) {
    if (_styleEntriesCache.isEmpty) return;
    setState(() => _reelCenter += delta);
  }

  void _selectReel() {
    final entries = _styleEntriesCache;
    if (entries.isEmpty) return;
    entries[_reelCenter % entries.length].onSelect();
  }

  Widget _avatar(double size) {
    final user = _userRepo.currentUser;
    final initial = (user?.name.isNotEmpty == true)
        ? user!.name[0].toUpperCase()
        : '?';
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF00A4DC), Color(0xFF0077B6)],
        ),
      ),
      child: ClipOval(
        // Decoded at the painted size, SVG presets drawn as vectors.
        child: UserAvatarImage(
          url: _userImageUrl,
          size: size,
          fallback: Center(
            child: Text(
              initial,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: size * 0.45,
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// The destinations of the Reel and Mosaic sidebars, under the same rules as
  /// the classic list, except that libraries always show one by one since
  /// both styles are built around them.
  List<NavEntry> _styleEntries(
    AppLocalizations l10n, {
    required bool withProfile,
  }) {
    final kidsMode = _kidsMode;
    final sync = GetIt.instance<PluginSyncService>();
    final seerrPrefs = GetIt.instance<SeerrPreferences>();
    final showLibraries =
        !kidsMode && _prefs.get(UserPreferences.showLibrariesInToolbar);
    final showSyncPlay =
        !kidsMode &&
        _prefs.get(UserPreferences.syncPlayEnabled) &&
        _prefs.get(UserPreferences.showSyncPlayButton);
    final getIt = GetIt.instance;
    final messages = getIt.isRegistered<ServerMessagesService>()
        ? getIt<ServerMessagesService>()
        : null;
    final achievements = getIt.isRegistered<AchievementsService>()
        ? getIt<AchievementsService>()
        : null;
    final user = _userRepo.currentUser;

    void goTop(String route) {
      if (_isActive(route)) {
        _exitSidebarToContent();
        return;
      }
      _collapse();
      _markNavigationAwayFromSidebar();
      context.navigateTopLevel(route);
    }

    // Dialogs hand focus back to whatever held it, which a closed sidebar no
    // longer draws, so it goes back to the content instead.
    Future<void> openOver(Future<dynamic> Function() open) async {
      _collapse();
      await open();
      if (mounted && !_isMobile) _restoreFocusOutsideSidebar();
    }

    Widget asset(String path, double size, Color color) => Image.asset(
      path,
      width: size,
      height: size,
      color: color,
      fit: BoxFit.contain,
    );

    return [
      if (withProfile && user != null)
        NavEntry(
          id: 'profile',
          kind: NavEntryKind.profile,
          label: user.name,
          iconBuilder: (size, _) => _avatar(size),
          onSelect: () {
            _collapse();
            showUserMenu(context);
          },
        ),
      NavEntry(
        id: 'home',
        kind: NavEntryKind.home,
        label: l10n.home,
        icon: Icons.home_rounded,
        current: _isActive(Destinations.home),
        onSelect: () {
          if (_isActive(Destinations.home)) {
            homeRefreshBus.request(newMediaBar: true);
            _exitSidebarToContent();
            return;
          }
          _collapse();
          homeRefreshBus.requestAfterNavigation();
          _markNavigationAwayFromSidebar();
          context.go(Destinations.home);
        },
      ),
      NavEntry(
        id: 'search',
        label: l10n.search,
        icon: Icons.search_rounded,
        current: _isActive(Destinations.search),
        onSelect: () => goTop(Destinations.search),
      ),
      if (_prefs.get(UserPreferences.showShuffleButton))
        NavEntry(
          id: 'shuffle',
          label: l10n.shufflePickSurprise,
          icon: Symbols.featured_seasonal_and_gifts_rounded,
          onSelect: () => openOver(() => showShuffleOverlay(context)),
        ),
      if (_prefs.get(UserPreferences.showGenresButton))
        NavEntry(
          id: 'genres',
          label: l10n.genres,
          iconBuilder: (size, color) =>
              asset('assets/icons/genres.png', size, color),
          current: _isActive(Destinations.allGenres),
          onSelect: () => goTop(Destinations.allGenres),
        ),
      if (_prefs.get(UserPreferences.showFavoritesButton))
        NavEntry(
          id: 'favorites',
          label: l10n.favorites,
          icon: Icons.favorite_rounded,
          current: _isActive(Destinations.allFavorites),
          onSelect: () => goTop(Destinations.allFavorites),
        ),
      if (_showLiveTvButton)
        NavEntry(
          id: 'livetv',
          kind: NavEntryKind.liveTv,
          label: l10n.liveTv,
          icon: Icons.live_tv_rounded,
          current: _isActive(Destinations.liveTvGuide),
          onSelect: () => goTop(Destinations.liveTvGuide),
        ),
      if (showSyncPlay)
        NavEntry(
          id: 'syncplay',
          label: l10n.watchParties,
          icon: Icons.groups_rounded,
          onSelect: () {
            _collapse();
            _markNavigationAwayFromSidebar();
            Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => watchTogetherScreen()),
            );
          },
        ),
      if (!kidsMode &&
          _prefs.get(UserPreferences.showSeerrButton) &&
          sync.seerrEntryAvailable)
        NavEntry(
          id: 'seerr',
          kind: NavEntryKind.seerr,
          label: seerrPrefs.labelOrDefault(l10n.seerr),
          iconBuilder: (size, color) => SeerrIcon(size: size, color: color),
          current: _isActive(Destinations.seerrDiscover),
          onSelect: () => goTop(Destinations.seerrDiscover),
        ),
      if (!kidsMode &&
          _prefs.get(UserPreferences.showCalendarButton) &&
          sync.calendarAvailable)
        NavEntry(
          id: 'calendar',
          label: l10n.calendar,
          icon: Icons.calendar_month_rounded,
          current: _isActive(Destinations.calendar),
          onSelect: () => goTop(Destinations.calendar),
        ),
      if (showLibraries)
        for (final lib in _navLibraries)
          NavEntry(
            id: 'lib:${lib.serverId}:${lib.id}',
            kind: NavEntryKind.library,
            label: lib.name,
            icon: libraryIcon(lib),
            library: lib,
            current:
                _isActive(
                  Uri.parse(
                    libraryRoute(
                      lib.id,
                      lib.collectionType,
                      lib.name,
                      serverId: lib.serverId,
                    ),
                  ).path,
                ) &&
                context.isOnServer(lib.serverId),
            onSelect: () {
              _collapse();
              _openLibrary(lib);
            },
          ),
      if (DownloadsNavSlot.isOffered() && DownloadsNavSlot.hasSavedMedia())
        NavEntry(
          id: 'downloads',
          label: l10n.savedMedia,
          icon: Icons.download_for_offline,
          onSelect: () => openOver(() => showDownloadsDialog(context)),
        ),
      if (FriendsNavSlot.isOffered() && FriendsNavSlot.isAvailable())
        NavEntry(
          id: 'friends',
          label: l10n.friends,
          icon: Icons.people_alt_rounded,
          badge: achievements?.socialBadgeCount ?? 0,
          onSelect: () => openOver(() => FriendsNavSlot.open(context)),
        ),
      if (_prefs.get(UserPreferences.showServerMessagesButton) &&
          (messages?.hasAnything ?? false))
        NavEntry(
          id: 'messages',
          label: l10n.serverMessages,
          icon: Icons.info_outline_rounded,
          badge: messages!.badgeCount,
          onSelect: () => openOver(() => showServerMessagesDialog(context)),
        ),
      NavEntry(
        id: 'settings',
        label: l10n.settings,
        icon: Icons.settings_rounded,
        onSelect: () => openOver(
          () => SettingsPanel.open(context, const SettingsSidePanel()),
        ),
      ),
    ];
  }

  Widget _buildStyledLayout(SidebarStyle style) {
    final l10n = AppLocalizations.of(context);
    final getIt = GetIt.instance;
    final listenable = Listenable.merge([
      if (getIt.isRegistered<SavedMediaPresence>()) getIt<SavedMediaPresence>(),
      if (getIt.isRegistered<ServerMessagesService>())
        getIt<ServerMessagesService>(),
      if (getIt.isRegistered<AchievementsService>()) getIt<AchievementsService>(),
      if (style == SidebarStyle.mosaic) MediaBar.featuredSlide,
    ]);
    return ListenableBuilder(
      listenable: listenable,
      builder: (context, _) {
        final entries = _styleEntries(
          l10n,
          withProfile: style == SidebarStyle.reel,
        );
        _styleEntriesCache = entries;
        final nav = style == SidebarStyle.reel
            ? _buildReel(entries, l10n)
            : _buildMosaic(entries, l10n);
        return NavBackGuard(
          open: _isExpanded,
          onClose: _closeStyled,
          child: FocusScope(
            node: _sidebarFocus,
            onKeyEvent: style == SidebarStyle.reel ? _onReelKey : _onMosaicKey,
            child: nav,
          ),
        );
      },
    );
  }

  Widget _buildReel(List<NavEntry> entries, AppLocalizations l10n) {
    final reel = ReelNav(
      entries: entries,
      center: _reelCenter,
      open: _isExpanded,
      phone: _isMobile,
      openLabel: l10n.navOpenMenu,
      hint: l10n.navReelSwipeHint,
      onOpen: () {
        _expand();
        if (!_isMobile) _homeFocusNode.requestFocus();
      },
      onClose: _closeStyled,
      onTurn: _turnReel,
      onSelect: _selectReel,
      onBack: _isMobile && widget.showBackButton
          ? () => context.popOrHome()
          : null,
    );
    if (_isMobile) return reel;
    // One node serves both states. The wheel keeps focus in its window and
    // the keys turn it, so nothing inside it takes focus of its own.
    return Focus(focusNode: _homeFocusNode, child: reel);
  }

  Widget _buildMosaic(List<NavEntry> entries, AppLocalizations l10n) {
    final style = drawnMediaBarStyle(_prefs, effective: true);
    // Only the slideshow publishes a slide, so with the bar off or a banner
    // the one kept from before would be stale.
    final featured =
        style == MediaBarStyle.off || style == MediaBarStyle.banner
        ? null
        : MediaBar.featuredSlide.value;
    final clockBehavior = _prefs.get(UserPreferences.clockBehavior);
    final showClock =
        !_isMobile &&
        (clockBehavior == ClockBehavior.always ||
            clockBehavior == ClockBehavior.inMenus);
    return MosaicNav(
      entries: entries,
      open: _isExpanded,
      phone: _isMobile,
      onOpen: _expand,
      onClose: _closeStyled,
      restFocus: _mosaicRestFocus,
      homeFocus: _homeFocusNode,
      profileFocus: _profileFocusNode,
      focusFor: _tileFocusFor,
      onProfile: () {
        _collapse();
        showUserMenu(context);
      },
      avatarBuilder: _avatar,
      userName: _userRepo.currentUser?.name ?? '',
      openLabel: l10n.navOpenMenu,
      liveLabel: l10n.liveBadge,
      featuredLabel: featured == null ? null : l10n.navFeatured(featured.title),
      featuredImageUrl: featured?.backdropUrl,
      onBack: _isMobile && widget.showBackButton
          ? () => context.popOrHome()
          : null,
      clock: showClock
          ? ValueListenableBuilder<String>(
              valueListenable: _currentTime,
              builder: (context, time, _) => Text(
                time,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.55),
                  fontSize: 14,
                ),
              ),
            )
          : null,
    );
  }

  KeyEventResult _onReelKey(FocusNode node, KeyEvent event) {
    if (!event.isActionable) return KeyEventResult.ignored;
    final key = event.logicalKey;
    if (key.isUpKey || key.isDownKey) {
      if (_isExpanded) {
        _turnReel(key.isUpKey ? -1 : 1);
      } else {
        _expand();
      }
      return KeyEventResult.handled;
    }
    if (isActivateKey(event)) {
      if (_isExpanded) {
        _selectReel();
      } else {
        _expand();
      }
      return KeyEventResult.handled;
    }
    if (key.isRightKey || (key.isBackKey && _isExpanded)) {
      if (event is KeyDownEvent) _closeStyled();
      return KeyEventResult.handled;
    }
    if (key.isLeftKey) return KeyEventResult.handled;
    return KeyEventResult.ignored;
  }

  KeyEventResult _onMosaicKey(FocusNode node, KeyEvent event) {
    if (!event.isActionable) return KeyEventResult.ignored;
    final key = event.logicalKey;
    if (!_isExpanded) {
      if (key.isRightKey) {
        if (event is KeyDownEvent) _restoreFocusOutsideSidebar();
        return KeyEventResult.handled;
      }
      if (key.isUpKey || key.isDownKey || key.isLeftKey) {
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }
    if (key.isBackKey) {
      if (event is KeyDownEvent) _closeStyled();
      return KeyEventResult.handled;
    }
    final direction = key.isUpKey
        ? TraversalDirection.up
        : key.isDownKey
        ? TraversalDirection.down
        : key.isLeftKey
        ? TraversalDirection.left
        : key.isRightKey
        ? TraversalDirection.right
        : null;
    if (direction == null) return KeyEventResult.ignored;
    final primary = FocusManager.instance.primaryFocus;
    final moved = primary != null && primary.focusInDirection(direction);
    if (!moved && direction == TraversalDirection.right) _closeStyled();
    return KeyEventResult.handled;
  }

  Widget _buildDrawerLayout() {
    if (PlatformDetection.isTV || (PlatformDetection.isDesktop || (PlatformDetection.isWeb && !PlatformDetection.useMobileUi))) {
      return _buildTvLayout();
    }
    final expandedWidth = _isMobile
        ? _kExpandedWidthMobile
        : _kExpandedWidthDesktop;
    final edgeGlow = AppColorScheme.edgeGlow;
    final solid = _overlayColor().withValues(alpha: _overlayOpacity());
    final backing = AppColorScheme.navFill(solid, keepsBacking: true);
    return Stack(
      children: [
        if (_isExpanded)
          Positioned.fill(
            child: GestureDetector(
              onTap: _collapse,
              child: Container(color: Colors.black.withValues(alpha: 0.5)),
            ),
          ),
        AnimatedPositioned(
          duration: _kExpandDuration,
          curve: Curves.easeInOut,
          left: _isExpanded ? 0 : -expandedWidth,
          top: 0,
          bottom: 0,
          width: expandedWidth,
          child: FocusScope(
            node: _sidebarFocus,
            onFocusChange: _onSidebarFocusChange,
            onKeyEvent: _onKeyEvent,
            child: AppColorScheme.isGlass
                ? GlassSurface(
                    cornerRadius: 18,
                    reinforced: _isMobile,
                    fallbackColor: Colors.transparent,
                    child: _isMobile
                        ? SafeArea(right: false, child: _buildContent())
                        : _buildContent(),
                  )
                : onNavGlass(
                    radius: 18,
                    fallback: solid,
                    reinforced: _isMobile,
                    child: Container(
              decoration: BoxDecoration(
                gradient: _isMobile
                    ? null
                    : LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          backing,
                          backing.withValues(alpha: backing.a * 0.75),
                          Colors.transparent,
                        ],
                        stops: [0.0, 0.7, 1.0],
                      ),
                color: _isMobile ? backing : null,
                border: _railEdge(),
                boxShadow: _isExpanded
                    ? [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.6),
                          blurRadius: 20,
                          offset: const Offset(4, 0),
                        ),
                        if (edgeGlow)
                          BoxShadow(
                            color: AppColorScheme.accent.withAlpha(0x66),
                            blurRadius: 12,
                            offset: const Offset(2, 0),
                          ),
                        if (edgeGlow)
                          BoxShadow(
                            color: AppColorScheme.accentSecondary
                                .withAlpha(0x55),
                            blurRadius: 10,
                            offset: const Offset(1, 0),
                          ),
                      ]
                    : null,
              ),
              child: _isMobile
                  ? SafeArea(right: false, child: _buildContent())
                  : _buildContent(),
            ),
                  ),
          ),
        ),
        if (!_isExpanded)
          Positioned(
            top: 0,
            left: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    GestureDetector(
                      onTap: _toggle,
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.4),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.menu,
                          size: 22,
                          color: Colors.white.withValues(alpha: 0.8),
                        ),
                      ),
                    ),
                    if (widget.showBackButton) ...[
                      const SizedBox(width: 6),
                      MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => context.popOrHome(),
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.4),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.arrow_back,
                              size: 20,
                              color: Colors.white.withValues(alpha: 0.9),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildTvLayout() {
    final solid = _overlayColor().withValues(alpha: _overlayOpacity());
    final backdropColor = AppColorScheme.navFill(solid, keepsBacking: true);
    final navGlass =
        !AppColorScheme.isGlass &&
        AppColorScheme.navSurface == ThemeNavSurface.glass;
    final desktopHoverRail =
        (PlatformDetection.isDesktop || (PlatformDetection.isWeb && !PlatformDetection.useMobileUi)) && !PlatformDetection.isTV;
    final railWidth = _isExpanded ? _kExpandedWidthTV : _kCollapsedWidthTV;

    // Taking the other page's rail happens at once.
    final expandDuration = _routeMoving ? Duration.zero : _kExpandDuration;
    final rail = AnimatedContainer(
      duration: expandDuration,
      curve: Curves.easeInOut,
      width: railWidth,
      child: ClipRect(
        child: FocusScope(
          node: _sidebarFocus,
          onFocusChange: _onSidebarFocusChange,
          onKeyEvent: _onKeyEvent,
          child: Stack(
            children: [
              if (_isExpanded)
                Align(
                  alignment: Alignment.centerLeft,
                  child: SizedBox(
                    width: _kExpandedWidthTV,
                    child: Stack(
                      // The sidebar stays on the left in a right to left
                      // language, so its backdrop can't follow the text.
                      alignment: Alignment.topLeft,
                      children: [
                        if (AppColorScheme.isGlass)
                          SizedBox(
                            width: _kExpandedBackdropWidthTV,
                            child: const GlassSurface(
                              cornerRadius: 18,
                              fallbackColor: Colors.transparent,
                            ),
                          )
                        else if (navGlass)
                          SizedBox(
                            width: _kExpandedBackdropWidthTV,
                            child: navGlassPane(radius: 18, fallback: solid),
                          )
                        else
                          Container(
                            width: _kExpandedBackdropWidthTV,
                            decoration: BoxDecoration(
                              color: backdropColor,
                              border: _railEdge(),
                            ),
                          ),
                        if (!AppColorScheme.isGlass && !navGlass)
                          Positioned(
                            left: _kExpandedBackdropWidthTV,
                            top: 0,
                            bottom: 0,
                            child: Container(
                              width: _kBackdropEdgeBlendWidthTV,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                  colors: [backdropColor, Colors.transparent],
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              Align(
                alignment: Alignment.centerLeft,
                child: AnimatedContainer(
                  duration: expandDuration,
                  curve: Curves.easeInOut,
                  width: _isExpanded ? _kExpandedBackdropWidthTV : _kCollapsedWidthTV,
                  child: _buildContent(),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    if (!desktopHoverRail) return rail;

    return MouseRegion(
      onEnter: (_) {
        _railHovered = true;
        _expand();
      },
      onExit: (_) {
        _railHovered = false;
        _collapse();
      },
      child: rail,
    );
  }

  /// The downloads row, or nothing while there is nothing saved. The nav
  /// colour is passed in so the caller decides which palette slot it takes.
  Widget _downloadsSidebarItem({
    required Color? navColor,
    required String label,
  }) {
    return DownloadsNavSlot(
      builder: (context) => _SidebarItem(
        key: const ValueKey('sidebar-downloads'),
        icon: Icons.download_for_offline,
        label: label,
        baseColor: navColor,
        showLabel: _showLabels,
        onPressed: () {
          _onNavigate();
          showDownloadsDialog(context);
        },
      ),
    );
  }

  /// The messages row, or nothing when there is nothing to show. The nav colour
  /// is passed in so the caller decides which palette slot it takes.
  Widget _serverMessagesSidebarItem({
    required Color? navColor,
    required String label,
  }) {
    return ServerMessagesNavSlot(
      builder: (context, unread) => _SidebarItem(
        key: const ValueKey('sidebar-server-messages'),
        icon: Icons.info_outline_rounded,
        label: label,
        baseColor: navColor,
        badgeCount: unread,
        focusNode: _serverMessagesFocusNode,
        showLabel: _showLabels,
        onPressed: () async {
          _onNavigate();
          await showServerMessagesDialog(context);
          if (!mounted) return;
          _serverMessagesFocusNode.requestFocus();
        },
      ),
    );
  }

  /// The friends row, or nothing when the server has no friends feature.
  Widget _friendsSidebarItem({
    required Color? navColor,
    required String label,
  }) {
    return FriendsNavSlot(
      builder: (context, badge) => _SidebarItem(
        key: const ValueKey('sidebar-friends'),
        icon: Icons.people_alt_rounded,
        label: label,
        baseColor: navColor,
        badgeCount: badge,
        focusNode: _friendsFocusNode,
        showLabel: _showLabels,
        onPressed: () async {
          _onNavigate();
          await FriendsNavSlot.open(context);
          if (!mounted) return;
          _friendsFocusNode.requestFocus();
        },
      ),
    );
  }

  Widget _buildContent() {
    final l10n = AppLocalizations.of(context);
    final showShuffle = _prefs.get(UserPreferences.showShuffleButton);
    final showGenres = _prefs.get(UserPreferences.showGenresButton);
    final showFavorites = _prefs.get(UserPreferences.showFavoritesButton);
    // Checked alongside the show* preferences, never written into them, since
    // those sync and would follow the account to the parent's other devices.
    final kidsMode = _kidsMode;
    final showLiveTv = _showLiveTvButton;
    final navLibraries = _navLibraries;
    final showLibraries =
        !kidsMode && _prefs.get(UserPreferences.showLibrariesInToolbar);
    final showLibrariesIndividually =
        _prefs.get(UserPreferences.showLibrariesIndividually);
    final showSyncPlay =
        !kidsMode &&
        _prefs.get(UserPreferences.syncPlayEnabled) &&
        _prefs.get(UserPreferences.showSyncPlayButton);
    final seerrPrefs = GetIt.instance<SeerrPreferences>();
    final seerrNavLabel = seerrPrefs.labelOrDefault(l10n.seerr);
    final clockBehavior = _prefs.get(UserPreferences.clockBehavior);
    final showClock =
        clockBehavior == ClockBehavior.always ||
        clockBehavior == ClockBehavior.inMenus;
    return Column(
      children: [
        Visibility(
          visible: _isExpanded,
          maintainSize: true,
          maintainAnimation: true,
          maintainState: true,
          child: _buildUserSection(),
        ),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              var mainSlot = 0;
              Color? nextMainSidebarColor() {
                final c = AppColorScheme.navColorForSlot(mainSlot);
                if (c != null) mainSlot += 1;
                return c;
              }

              var librarySlot = 0;
              Color? nextLibrarySidebarColor() {
                final c = AppColorScheme.navColorForSlot(librarySlot);
                if (c != null) librarySlot += 1;
                return c;
              }

              final items = <Widget>[
                _SidebarItem(
                  key: const ValueKey('sidebar-home'),
                  icon: Icons.home_rounded,
                  label: l10n.home,
                  baseColor: nextMainSidebarColor(),
                  focusNode: _homeFocusNode,
                  showLabel: _showLabels,
                  onPressed: () {
                    _onNavigate();
                    if (_isActive(Destinations.home)) {
                      homeRefreshBus.request(newMediaBar: true);
                      _exitSidebarToContent();
                      return;
                    }
                    homeRefreshBus.requestAfterNavigation();
                    _markNavigationAwayFromSidebar();
                    context.go(Destinations.home);
                  },
                ),
                _SidebarItem(
                  key: const ValueKey('sidebar-search'),
                  icon: Icons.search_rounded,
                  label: l10n.search,
                  baseColor: nextMainSidebarColor(),
                  showLabel: _showLabels,
                  onPressed: () {
                    _onNavigate();
                    if (_isActive(Destinations.search)) {
                      _exitSidebarToContent();
                      return;
                    }
                    _markNavigationAwayFromSidebar();
                    context.navigateTopLevel(Destinations.search);
                  },
                ),
                if (showShuffle)
                  _SidebarItem(
                    key: const ValueKey('sidebar-shuffle'),
                    icon: Symbols.featured_seasonal_and_gifts_rounded,
                    label: l10n.shufflePickSurprise,
                    baseColor: nextMainSidebarColor(),
                    showLabel: _showLabels,
                    onPressed: () {
                      _onNavigate();
                      showShuffleOverlay(context);
                    },
                  ),
                if (showGenres)
                  _SidebarItem(
                    key: const ValueKey('sidebar-genres'),
                    baseColor: nextMainSidebarColor(),
                    iconBuilder: (size, color) => Image.asset(
                      'assets/icons/genres.png',
                      width: size,
                      height: size,
                      color: color,
                    ),
                    label: l10n.genres,
                    showLabel: _showLabels,
                    onPressed: () {
                      _onNavigate();
                      if (_isActive(Destinations.allGenres)) {
                        _exitSidebarToContent();
                        return;
                      }
                      _markNavigationAwayFromSidebar();
                      context.navigateTopLevel(Destinations.allGenres);
                    },
                  ),
                if (showFavorites)
                  _SidebarItem(
                    key: const ValueKey('sidebar-favorites'),
                    icon: Icons.favorite_rounded,
                    label: l10n.favorites,
                    baseColor: nextMainSidebarColor(),
                    showLabel: _showLabels,
                    onPressed: () {
                      _onNavigate();
                      if (_isActive(Destinations.allFavorites)) {
                        _exitSidebarToContent();
                        return;
                      }
                      _markNavigationAwayFromSidebar();
                      context.navigateTopLevel(Destinations.allFavorites);
                    },
                  ),
                if (showLiveTv)
                  _SidebarItem(
                    key: const ValueKey('sidebar-livetv'),
                    icon: Icons.live_tv_rounded,
                    label: l10n.liveTv,
                    baseColor: nextMainSidebarColor(),
                    showLabel: _showLabels,
                    onPressed: () {
                      _onNavigate();
                      if (_isActive(Destinations.liveTvGuide)) {
                        _exitSidebarToContent();
                        return;
                      }
                      _markNavigationAwayFromSidebar();
                      context.navigateTopLevel(Destinations.liveTvGuide);
                    },
                  ),
                if (showSyncPlay)
                  _SidebarItem(
                    key: const ValueKey('sidebar-syncplay'),
                    icon: Icons.groups_rounded,
                    label: l10n.watchParties,
                    baseColor: nextMainSidebarColor(),
                    showLabel: _showLabels,
                    onPressed: () {
                      _onNavigate();
                      _markNavigationAwayFromSidebar();
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => watchTogetherScreen(),
                        ),
                      );
                    },
                  ),
                if (!kidsMode &&
                    _prefs.get(UserPreferences.showSeerrButton) &&
                    GetIt.instance<PluginSyncService>().seerrEntryAvailable)
                  _SidebarItem(
                    key: const ValueKey('sidebar-seerr'),
                    baseColor: nextMainSidebarColor(),
                    iconBuilder: (size, color) => seerrPrefs.isSeerrVariant
                        ? SeerrIcon(size: size, color: color)
                        : SeerrIcon(size: size, color: color),
                    label: seerrNavLabel,
                    showLabel: _showLabels,
                    onPressed: () {
                      _onNavigate();
                      if (_isActive(Destinations.seerrDiscover)) {
                        _exitSidebarToContent();
                        return;
                      }
                      _markNavigationAwayFromSidebar();
                      context.navigateTopLevel(Destinations.seerrDiscover);
                    },
                  ),
                if (!kidsMode &&
                    _prefs.get(UserPreferences.showCalendarButton) &&
                    GetIt.instance<PluginSyncService>().calendarAvailable)
                  _SidebarItem(
                    key: const ValueKey('sidebar-calendar'),
                    baseColor: nextMainSidebarColor(),
                    icon: Icons.calendar_month_rounded,
                    label: l10n.calendar,
                    showLabel: _showLabels,
                    onPressed: () {
                      _onNavigate();
                      if (_isActive(Destinations.calendar)) {
                        _exitSidebarToContent();
                        return;
                      }
                      _markNavigationAwayFromSidebar();
                      context.navigateTopLevel(Destinations.calendar);
                    },
                  ),
                if (showLibraries && showLibrariesIndividually)
                  for (final lib in navLibraries)
                    _SidebarItem(
                      // Two servers can share a library id, so the key is the
                      // library itself.
                      key: ObjectKey(lib),
                      icon: libraryIcon(lib),
                      label: lib.name,
                      baseColor: nextMainSidebarColor(),
                      showLabel: _showLabels,
                      onPressed: () => _openLibrary(lib),
                    )
                else if (showLibraries && navLibraries.isNotEmpty) ...[
                  _SidebarItem(
                    key: const ValueKey('sidebar-libraries'),
                    baseColor: nextMainSidebarColor(),
                    iconBuilder: (size, color) => Image.asset(
                      'assets/icons/clapperboard.png',
                      width: size,
                      height: size,
                      color: color,
                      fit: BoxFit.contain,
                    ),
                    label: l10n.libraries,
                    showLabel: _showLabels,
                    trailing: _showLabels
                        ? AnimatedRotation(
                            turns: _librariesExpanded ? 0.5 : 0,
                            duration: _kExpandDuration,
                            child: Icon(
                              Icons.expand_more,
                              size:
                                  ((PlatformDetection.isDesktop || (PlatformDetection.isWeb && !PlatformDetection.useMobileUi)) &&
                                      !PlatformDetection.isTV)
                                  ? 18
                                  : 16,
                              color: Colors.white.withValues(alpha: 0.5),
                            ),
                          )
                        : null,
                    onPressed: () => setState(
                      () => _librariesExpanded = !_librariesExpanded,
                    ),
                  ),
                  AnimatedSize(
                    key: ValueKey('sidebar-libraries-children-$_railTaken'),
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeInOut,
                    child: _librariesExpanded
                        ? Column(
                            children: navLibraries
                                .map(
                                  (lib) => _SidebarLibraryItem(
                                    key: ObjectKey(lib.id),
                                    label: lib.name,
                                    baseColor: nextLibrarySidebarColor(),
                                    showLabel: _showLabels,
                                    onPressed: () => _openLibrary(lib),
                                  ),
                                )
                                .toList(),
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
                // The slot is taken here rather than inside the builder, so
                // the rows below keep their colour whether or not anything is
                // saved right now.
                if (DownloadsNavSlot.isOffered())
                  _downloadsSidebarItem(
                    navColor: nextMainSidebarColor(),
                    label: l10n.savedMedia,
                  ),
                // Only taken where the plugin has friends on, so on every
                // other server the rows after it keep their color.
                if (FriendsNavSlot.isOffered() && _friendsAvailable)
                  _friendsSidebarItem(
                    navColor: nextMainSidebarColor(),
                    label: l10n.friends,
                  ),
                // The slot is taken here rather than inside the builder, so the
                // settings row keeps its colour whether or not there are any
                // messages to show.
                if (_prefs.get(UserPreferences.showServerMessagesButton))
                  _serverMessagesSidebarItem(
                    navColor: nextMainSidebarColor(),
                    label: l10n.serverMessages,
                  ),
                _SidebarItem(
                  key: const ValueKey('sidebar-settings'),
                  icon: Icons.settings_rounded,
                  label: l10n.settings,
                  baseColor: nextMainSidebarColor(),
                  focusNode: _settingsFocusNode,
                  showLabel: _showLabels,
                  onPressed: () async {
                    _onNavigate();
                    await SettingsPanel.open(
                      context,
                      const SettingsSidePanel(),
                    );
                    if (!mounted) return;
                    _settingsFocusNode.requestFocus();
                  },
                ),
              ];

              return SingleChildScrollView(
                controller: _scrollController,
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: math.max(0, constraints.maxHeight - 8),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: items,
                  ),
                ),
              );
            },
          ),
        ),
        SidebarMusicCard(
          isExpanded: _showLabels,
          focusNode: _musicCardFocusNode,
        ),
        if (showClock)
          Visibility(
            visible: _showLabels,
            maintainSize: true,
            maintainAnimation: true,
            maintainState: true,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: ValueListenableBuilder<String>(
                    valueListenable: _currentTime,
                    builder: (context, time, _) {
                      return Text(
                        time,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.5),
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          )
        else
          const SizedBox(height: 16),
      ],
    );
  }

  void _onNavigate() {
    if (_isMobile) _collapse();
  }

  void _exitSidebarToContent() {
    _collapse();
    if (PlatformDetection.isTV || (PlatformDetection.isDesktop || (PlatformDetection.isWeb && !PlatformDetection.useMobileUi))) {
      _restoreFocusOutsideSidebar();
    }
  }

  Widget _buildUserSection() {
    final user = _userRepo.currentUser;
    final tvCompact = PlatformDetection.isTV && !_showLabels;
    final innerPad = tvCompact ? 0.0 : 6.0;
    final isFocused = InputModeTracker.showFocusVisuals(
      context,
      _profileFocusNode.hasFocus,
    );
    final tvFocused = PlatformDetection.isTV && isFocused;
    final focusColor = Color(_prefs.get(UserPreferences.focusColor).colorValue);

    final avatar = _avatar(40);

    final content = AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      padding: EdgeInsets.all(innerPad),
      decoration: BoxDecoration(
        color: (tvFocused && _showLabels)
            ? Colors.white
            : (isFocused && !tvFocused)
            ? focusColor.withValues(alpha: 0.12)
            : Colors.transparent,
        borderRadius: AppRadius.circular(24),
      ),
      child: Row(
        children: [
          avatar,
          if (_showLabels) ...[
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                user?.name ?? '',
                style: TextStyle(
                  color: tvFocused
                      ? Colors.black
                      : isFocused
                      ? focusColor
                      : Colors.white.withValues(alpha: 0.9),
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ],
      ),
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 16, 8, 8),
      child: Focus(
        focusNode: _profileFocusNode,
        onKeyEvent: (_, event) {
          if (event is KeyDownEvent) {
            if (isActivateKey(event)) {
              _onNavigate();
              showUserMenu(context);
              return KeyEventResult.handled;
            }
            if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
              _homeFocusNode.requestFocus();
              return KeyEventResult.handled;
            }
          }
          return KeyEventResult.ignored;
        },
        child: GestureDetector(
          onTap: () {
            _onNavigate();
            showUserMenu(context);
          },
          child: content,
        ),
      ),
    );
  }
}

class _SidebarItem extends StatefulWidget {
  final IconData? icon;
  final Widget Function(double size, Color color)? iconBuilder;
  final String label;
  final bool showLabel;
  final VoidCallback onPressed;
  final Widget? trailing;
  final FocusNode? focusNode;
  final Color? baseColor;

  /// Unread count drawn as a small red circle on the icon. Zero draws nothing.
  final int badgeCount;

  const _SidebarItem({
    super.key,
    this.icon,
    this.iconBuilder,
    required this.label,
    required this.showLabel,
    required this.onPressed,
    this.trailing,
    this.focusNode,
    this.baseColor,
    this.badgeCount = 0,
  });

  @override
  State<_SidebarItem> createState() => _SidebarItemState();
}

class _SidebarItemState extends State<_SidebarItem> {
  final _prefs = GetIt.instance<UserPreferences>();
  FocusNode? _internalNode;
  late final VoidCallback _focusListener;
  bool _isFocused = false;
  bool _isHovered = false;

  FocusNode get _focusNode =>
      widget.focusNode ?? (_internalNode ??= FocusNode());

  bool get _tvCompact => PlatformDetection.isTV && !widget.showLabel;

  @override
  void initState() {
    super.initState();
    _focusListener = () {
      if (!mounted) return;
      setState(() => _isFocused = _focusNode.hasFocus);
    };
    _focusNode.addListener(_focusListener);
    _isFocused = _focusNode.hasFocus;
  }

  @override
  void didUpdateWidget(_SidebarItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode != widget.focusNode) {
      (oldWidget.focusNode ?? _internalNode)?.removeListener(_focusListener);
      _focusNode.addListener(_focusListener);
      _isFocused = _focusNode.hasFocus;
    }
  }

  @override
  void dispose() {
    (widget.focusNode ?? _internalNode)?.removeListener(_focusListener);
    _internalNode?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final desktopSidebar =
        (PlatformDetection.isDesktop || (PlatformDetection.isWeb && !PlatformDetection.useMobileUi)) && !PlatformDetection.isTV;
    final useBaseForFocus = widget.baseColor != null;
    final highlighted =
        (desktopSidebar && _isHovered) ||
        InputModeTracker.showFocusVisuals(context, _isFocused);
    final focusColor = Color(_prefs.get(UserPreferences.focusColor).colorValue);
    final tvFocused = PlatformDetection.isTV && _isFocused;
    final baseColor = widget.baseColor ?? Colors.white.withValues(alpha: 0.6);
    final fgColor = tvFocused
        ? Colors.black
        : highlighted
        ? (useBaseForFocus ? baseColor : focusColor)
        : baseColor;
    final iconSize = desktopSidebar ? 28.0 : 24.0;
    final iconSlotWidth = desktopSidebar ? 36.0 : 32.0;
    final labelFontSize = desktopSidebar ? 16.0 : 14.0;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1),
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: Focus(
          focusNode: _focusNode,
          onKeyEvent: (node, event) {
            if (isActivateKey(event)) {
              widget.onPressed();
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
          child: GestureDetector(
            onTap: widget.onPressed,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              height: desktopSidebar ? 44 : 40,
              padding: EdgeInsets.only(
                left: _tvCompact ? 12 : 18,
                right: _tvCompact ? 12 : 18,
              ),
              decoration: BoxDecoration(
                color: tvFocused
                    ? Colors.white
                    : highlighted
                    ? (useBaseForFocus
                          ? baseColor.withValues(alpha: 0.12)
                          : focusColor.withValues(alpha: 0.12))
                    : Colors.transparent,
                borderRadius: PlatformDetection.isTV
                    ? AppRadius.circular(24)
                    : BorderRadius.zero,
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: iconSlotWidth,
                    child: UnreadBadge(
                      count: widget.badgeCount,
                      child:
                          widget.iconBuilder?.call(iconSize, fgColor) ??
                          (widget.icon != null
                              ? AdaptiveIcon(
                                  widget.icon!,
                                  size: iconSize,
                                  color: fgColor,
                                )
                              : const SizedBox.shrink()),
                    ),
                  ),
                  if (widget.showLabel) ...[
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        widget.label,
                        style: TextStyle(
                          color: fgColor,
                          fontSize: labelFontSize,
                          fontWeight: FontWeight.w500,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (widget.trailing != null) widget.trailing!,
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SidebarLibraryItem extends StatefulWidget {
  final String label;
  final bool showLabel;
  final VoidCallback onPressed;
  final Color? baseColor;

  const _SidebarLibraryItem({
    super.key,
    required this.label,
    required this.showLabel,
    required this.onPressed,
    this.baseColor,
  });

  @override
  State<_SidebarLibraryItem> createState() => _SidebarLibraryItemState();
}

class _SidebarLibraryItemState extends State<_SidebarLibraryItem> {
  final _prefs = GetIt.instance<UserPreferences>();
  final _focusNode = FocusNode();
  bool _isHovered = false;
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      if (mounted) setState(() => _isFocused = _focusNode.hasFocus);
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final desktopSidebar =
        (PlatformDetection.isDesktop || (PlatformDetection.isWeb && !PlatformDetection.useMobileUi)) && !PlatformDetection.isTV;
    final focusColor = Color(_prefs.get(UserPreferences.focusColor).colorValue);
    final baseColor = widget.baseColor ?? Colors.white.withValues(alpha: 0.5);
    final useBaseForFocus = widget.baseColor != null;
    final highlighted =
        (desktopSidebar && _isHovered) ||
        InputModeTracker.showFocusVisuals(context, _isFocused);
    final tvFocused = PlatformDetection.isTV && _isFocused;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1),
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: Focus(
          focusNode: _focusNode,
          onKeyEvent: (_, event) {
            if (isActivateKey(event)) {
              widget.onPressed();
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
          child: GestureDetector(
            onTap: widget.onPressed,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              height: desktopSidebar ? 40 : 36,
              padding: EdgeInsets.only(
                left: desktopSidebar ? 64 : 58,
                right: 18,
              ),
              decoration: BoxDecoration(
                color: tvFocused
                    ? Colors.white
                    : highlighted
                    ? (useBaseForFocus
                          ? baseColor.withValues(alpha: 0.12)
                          : focusColor.withValues(alpha: 0.1))
                    : Colors.transparent,
                borderRadius: PlatformDetection.isTV
                    ? AppRadius.circular(24)
                    : BorderRadius.zero,
              ),
              alignment: Alignment.centerLeft,
              child: widget.showLabel
                  ? Text(
                      widget.label,
                      style: TextStyle(
                        color: tvFocused
                            ? Colors.black
                            : highlighted
                            ? (useBaseForFocus ? baseColor : focusColor)
                            : baseColor,
                        fontSize: desktopSidebar ? 15 : 13,
                        fontWeight: FontWeight.w500,
                      ),
                      overflow: TextOverflow.ellipsis,
                    )
                  : const SizedBox.shrink(),
            ),
          ),
        ),
      ),
    );
  }
}

class SidebarMusicCard extends StatefulWidget {
  final bool isExpanded;
  final FocusNode? focusNode;
  const SidebarMusicCard({
    super.key,
    required this.isExpanded,
    this.focusNode,
  });

  @override
  State<SidebarMusicCard> createState() => _SidebarMusicCardState();
}

class _SidebarMusicCardState extends State<SidebarMusicCard> {
  final _manager = GetIt.instance<PlaybackManager>();
  final _clientFactory = GetIt.instance<MediaServerClientFactory>();
  StreamSubscription? _playSub;
  StreamSubscription? _queueSub;

  @override
  void initState() {
    super.initState();
    _playSub = _manager.state.playingStream.listen((_) {
      if (mounted) setState(() {});
    });
    _queueSub = _manager.queueService.queueChangedStream.listen((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _playSub?.cancel();
    _queueSub?.cancel();
    super.dispose();
  }

  AggregatedItem? get _currentItem {
    final raw = _manager.queueService.currentItem;
    return raw is AggregatedItem ? raw : null;
  }

  String? _artUrl(AggregatedItem item) => audioArtUrl(
        item,
        clientFactory: _clientFactory,
        maxHeight: 120,
      );

  Widget _buildCardButton({
    required IconData icon,
    required VoidCallback onPressed,
    bool large = false,
  }) {
    return Focus(
      onKeyEvent: (node, event) {
        if (isActivateKey(event)) {
          onPressed();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: Builder(
        builder: (context) {
          final focused = Focus.of(context).hasFocus;
          final diameter = large ? 38.0 : 32.0;
          return GestureDetector(
            onTap: onPressed,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 90),
              width: diameter,
              height: diameter,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: focused
                    ? AppColorScheme.onSurface
                    : AppColorScheme.onSurface.withValues(alpha: 0.10),
              ),
              child: Icon(
                icon,
                size: large ? 22 : 18,
                color: focused ? AppColorScheme.surface : AppColorScheme.onSurface,
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final item = _currentItem;
    if (item == null || !item.isAudioLike) {
      return const SizedBox.shrink();
    }

    final isPlaying = _manager.state.isPlaying;
    final artUrl = _artUrl(item);

    if (!widget.isExpanded) {
      // Collapsed layout: show a single focusable circular avatar with the album art
      return Focus(
        onKeyEvent: (node, event) {
          if (isActivateKey(event)) {
            appRouter.push(Destinations.audioPlayer);
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: Builder(
          builder: (context) {
            final focused = Focus.of(context).hasFocus;
            return GestureDetector(
              onTap: () => appRouter.push(Destinations.audioPlayer),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Center(
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: focused ? AppColorScheme.accent : Colors.transparent,
                        width: 2,
                      ),
                      boxShadow: focused
                          ? [
                              BoxShadow(
                                color: AppColorScheme.accent.withValues(alpha: 0.4),
                                blurRadius: 8,
                                spreadRadius: 1,
                              )
                            ]
                          : null,
                    ),
                    child: ClipOval(
                      child: artUrl != null
                          ? OfflineAwareImage(
                              imageUrl: artUrl,
                              fit: BoxFit.cover,
                            )
                          : Container(
                              color: AppColorScheme.onSurface.withValues(alpha: 0.1),
                              child: Icon(
                                Icons.music_note,
                                color: AppColorScheme.onSurface.withValues(alpha: 0.6),
                              ),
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

    // Expanded layout: beautiful square card inside the sidebar
    final artist = item.artists.isNotEmpty
        ? item.artists.join(', ')
        : item.albumArtist ?? '';

    final edgeGlow = AppColorScheme.edgeGlow;
    final border = edgeGlow
        ? Border.all(
            color: AppColorScheme.accentSecondary,
            width: 1.5,
          )
        : Border.all(
            color: AppColorScheme.onSurface.withValues(alpha: 0.15),
            width: 1.0,
          );
    final boxShadow = edgeGlow
        ? [
            BoxShadow(
              color: AppColorScheme.accentSecondary.withAlpha(0x33),
              blurRadius: 8,
              spreadRadius: 1,
            )
          ]
        : null;

    final cardContent = GlassSurface(
      cornerRadius: 16,
      reinforced: true,
      fallbackColor: AppColorScheme.surfaceVariant.withValues(alpha: 0.3),
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // The rail opens as it takes focus, so this row is the D-pad's way
          // into the full player.
          Focus(
            onKeyEvent: (node, event) {
              if (isActivateKey(event)) {
                appRouter.push(Destinations.audioPlayer);
                return KeyEventResult.handled;
              }
              return KeyEventResult.ignored;
            },
            child: Builder(
              builder: (context) {
                final focused = Focus.of(context).hasFocus;
                return GestureDetector(
                  onTap: () => appRouter.push(Destinations.audioPlayer),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 90),
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      borderRadius: AppRadius.circular(10),
                      color: focused
                          ? AppColorScheme.onSurface.withValues(alpha: 0.15)
                          : Colors.transparent,
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: AppRadius.circular(8),
                          child: SizedBox(
                            width: 48,
                            height: 48,
                            child: artUrl != null
                                ? OfflineAwareImage(
                                    imageUrl: artUrl,
                                    fit: BoxFit.cover,
                                  )
                                : Container(
                                    color: AppColorScheme.onSurface.withValues(alpha: 0.1),
                                    child: Icon(
                                      Icons.music_note,
                                      color: AppColorScheme.onSurface.withValues(alpha: 0.6),
                                    ),
                                  ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.name,
                                style: TextStyle(
                                  color: AppColorScheme.onSurface,
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              if (artist.isNotEmpty) ...[
                                const SizedBox(height: 2),
                                Text(
                                  artist,
                                  style: TextStyle(
                                    color: AppColorScheme.onSurface.withValues(alpha: 0.6),
                                    fontSize: 11,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildCardButton(
                icon: Icons.skip_previous,
                onPressed: _manager.previous,
              ),
              _buildCardButton(
                icon: isPlaying ? Icons.pause : Icons.play_arrow,
                onPressed: isPlaying ? _manager.pause : _manager.resume,
                large: true,
              ),
              _buildCardButton(
                icon: Icons.skip_next,
                onPressed: _manager.next,
              ),
              _buildCardButton(
                icon: Icons.stop,
                onPressed: () => unawaited(_manager.stop(userInitiated: true)),
              ),
            ],
          ),
        ],
      ),
    );

    return Focus(
      focusNode: widget.focusNode,
      canRequestFocus: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: FocusTraversalGroup(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: AppRadius.circular(16),
              border: border,
              boxShadow: boxShadow,
            ),
            child: cardContent,
          ),
        ),
      ),
    );
  }
}
