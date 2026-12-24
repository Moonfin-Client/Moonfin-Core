import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../auth/repositories/user_repository.dart';
import '../../data/models/aggregated_library.dart';
import '../../data/repositories/multi_server_repository.dart';
import '../../data/repositories/user_views_repository.dart';
import '../../data/services/library_scope_service.dart';
import '../../preference/preference_constants.dart';
import '../../preference/user_preferences.dart';
import '../../preview/preview_mode.dart';
import '../../util/platform_detection.dart';
import '../../util/overlay_color_palette.dart';
import 'bottom_nav/bottom_navbar.dart';
import 'download_progress_bar.dart';
import 'left_sidebar.dart';
import 'nav_styles/nav_button_style.dart';
import 'top_toolbar.dart';

import 'dart:async';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';
import '../navigation/destinations.dart';
import '../navigation/route_lifecycle_observer.dart';

class NavigationLayout extends StatefulWidget {
  final String? activeRoute;
  final Widget child;
  final bool showBackButton;
  final bool showNavigationChrome;

  /// Keep the top toolbar fixed instead of letting it translate away as the
  /// content scrolls. No effect off-TV, where the toolbar is already fixed.
  final bool pinTopToolbar;

  /// Whether a library page keeps this navbar, which the option for that
  /// adds.
  final bool keptByLibrary;

  /// Whether the navbar around [context] is one a library page keeps.
  static bool isKeptByLibrary(BuildContext context) =>
      context.findAncestorWidgetOfExactType<NavigationLayout>()?.keptByLibrary ??
      false;

  // The layout each route shows, so a transition can see both pages.
  static final _onRoute = Expando<_NavigationLayoutState>('NavigationLayout');

  /// Whether [route] and the page under it both show a navbar. A transition
  /// between them leaves the navbar standing and changes only the page.
  static bool navbarStays(Route<dynamic> route) {
    final below = routeLifecycleObserver.pageBelow(route);
    return below != null &&
        (_onRoute[route]?._showsNavbar ?? false) &&
        (_onRoute[below]?._showsNavbar ?? false);
  }

  // The navbar's libraries as last loaded, and whose they were.
  static (Object, List<AggregatedLibrary>)? _lastLibraries;

  /// Whose libraries a navbar loading them now gets: what is hidden from My
  /// Media, where they come from, the server and the user signed in to it,
  /// and the settings that change which ones there are.
  static Object librariesOwner() {
    final getIt = GetIt.instance;
    T? find<T extends Object>() => getIt.isRegistered<T>() ? getIt<T>() : null;
    try {
      final prefs = getIt<UserPreferences>();
      final multiServer = prefs.get(UserPreferences.enableMultiServerLibraries);
      final client = find<MediaServerClient>();
      // Its My Media exclusions apply to both lists. Null until read.
      final hidden = find<UserViewsRepository>()?.cachedMyMediaExcludes;
      return (
        hidden == null ? null : ([...hidden]..sort()).join('\n'),
        (
          prefs.effectiveMergeLibrariesByType,
          multiServer
              ? find<MultiServerRepository>()
              : find<UserViewsRepository>(),
          multiServer ? find<LibraryScopeService>() : null,
          client?.baseUrl,
          client?.userId,
          find<UserRepository>()?.currentUser?.id,
        ),
      );
    } catch (_) {
      // Matches nothing, so nothing carries over.
      return Object();
    }
  }

  /// The libraries last loaded for whoever is signed in now, so a new navbar
  /// has its buttons from the first frame. None after a switch of user or
  /// server.
  static List<AggregatedLibrary> lastLibraries() {
    final last = _lastLibraries;
    return last != null && last.$1 == librariesOwner() ? last.$2 : const [];
  }

  /// Keeps [libraries], loaded for [owner], for the next navbar, unless
  /// whose they are changed since the load began.
  static void rememberLibraries(
    Object owner,
    List<AggregatedLibrary> libraries,
  ) {
    final now = librariesOwner();
    // A load that began before the hidden libraries were read has read them,
    // unless it still has one that is hidden now.
    final hidden = now is (String?, Object?) ? now.$1?.split('\n') : null;
    final readHidden =
        owner is (String?, Object?) &&
        owner.$1 == null &&
        now is (String?, Object?) &&
        owner.$2 == now.$2 &&
        !libraries.any((lib) => hidden?.contains(lib.id) ?? false);
    if (owner == now || readHidden) _lastLibraries = (now, libraries);
  }

  static bool get allowBottomNavbar =>
      PlatformDetection.useMobileUi &&
      (!PlatformDetection.isWeb || PreviewMode.active);

  static List<NavbarPosition> get availableNavbarPositions => <NavbarPosition>[
    NavbarPosition.top,
    NavbarPosition.left,
    if (allowBottomNavbar) NavbarPosition.bottom,
  ];

  static NavbarPosition sanitizeNavbarPosition(NavbarPosition position) {
    if (position == NavbarPosition.bottom && !allowBottomNavbar) {
      return NavbarPosition.top;
    }
    return position;
  }

  static bool get usesBottomNavbar =>
      sanitizeNavbarPosition(
        GetIt.instance<UserPreferences>().get(UserPreferences.navbarPosition),
      ) ==
      NavbarPosition.bottom;

  static final positionNotifier = ValueNotifier<NavbarPosition?>(
    sanitizeNavbarPosition(
      GetIt.instance<UserPreferences>().get(UserPreferences.navbarPosition),
    ),
  );

  /// Focus roots of the navigation chrome, registered by the sidebar and
  /// toolbar while mounted. The route focus observer refuses to land inside
  /// these, so a fresh route waits for content instead of starting the d-pad
  /// in the rail and popping it open before anything has loaded.
  static final Set<FocusNode> chromeFocusRoots = <FocusNode>{};

  static final focusNavbarNotifier = ValueNotifier<VoidCallback?>(null);
  static final focusNavbarAvatarNotifier = ValueNotifier<VoidCallback?>(null);
  static final focusContentFromNavbarNotifier = ValueNotifier<VoidCallback?>(
    null,
  );
  static final focusDetailsPlayButtonNotifier = ValueNotifier<FocusNode?>(null);

  /// Hands focus to the play button a details page registered, and says
  /// whether it took it so the caller can fall back to its own choice.
  static bool focusDetailsPlayButton() {
    final node = focusDetailsPlayButtonNotifier.value;
    if (node == null || node.context == null || !node.canRequestFocus) {
      return false;
    }
    node.requestFocus();
    return true;
  }

  /// True while a media bar trailer is playing. The toolbar and sidebar fade
  /// out on TV and desktop, and focusing them cancels the trailer, which
  /// fades them back in.
  static final trailerImmersiveNotifier = ValueNotifier<bool>(false);

  // Set for a few seconds after the mouse moves, so the chrome is there to
  // reach while a trailer plays on desktop.
  static final _trailerChromeWoken = ValueNotifier<bool>(false);
  static Timer? _trailerChromeWakeTimer;

  static final trailerChromeListenable = Listenable.merge([
    trailerImmersiveNotifier,
    _trailerChromeWoken,
  ]);

  /// Whether a playing trailer has the toolbar, sidebar and a peeking home
  /// row out of its way.
  static bool get trailerHidesChrome =>
      trailerImmersiveNotifier.value &&
      !PlatformDetection.useMobileUi &&
      !_trailerChromeWoken.value;

  static void _wakeTrailerChrome() {
    if (!trailerImmersiveNotifier.value) return;
    _trailerChromeWoken.value = true;
    _trailerChromeWakeTimer?.cancel();
    _trailerChromeWakeTimer = Timer(
      const Duration(seconds: 3),
      () => _trailerChromeWoken.value = false,
    );
  }

  /// Hands focus to the navbar and reports whether there was one to take it.
  /// Callers need the answer so they only report a key as handled when focus
  /// really moved.
  static bool focusNavbar() {
    final callback = focusNavbarNotifier.value;

    if (callback == null) {
      return false;
    }

    callback();

    return true;
  }

  const NavigationLayout({
    super.key,
    this.activeRoute,
    required this.child,
    this.showBackButton = false,
    this.showNavigationChrome = true,
    this.pinTopToolbar = false,
    this.keptByLibrary = false,
  });

  @override
  State<NavigationLayout> createState() => _NavigationLayoutState();
}

class _NavigationLayoutState extends State<NavigationLayout>
    with WidgetsBindingObserver, RouteAware {
  final _prefs = GetIt.instance<UserPreferences>();
  final _contentFocusNode = FocusNode(debugLabel: 'NavigationContent');
  final _contentKey = GlobalKey(debugLabel: 'navigationLayoutContent');
  final ValueNotifier<double> _toolbarScrollOffset = ValueNotifier<double>(0.0);
  // Where the TV toolbar stood when another page covered this one.
  double _coveredTranslate = 0;
  late NavbarPosition _position;
  late BottomNavbarStyle _bottomStyle;
  bool _keyboardVisible = false;

  // Split shrinks while the user scrolls down and comes back on the way up.
  // The flag only flips at the thresholds, so scrolling rebuilds nothing.
  final _bottomMinimized = ValueNotifier<bool>(false);
  bool _userScrolling = false;
  double _scrollTravel = 0;
  final _playbackManager = GetIt.instance<PlaybackManager>();
  StreamSubscription? _playSub;
  StreamSubscription? _queueSub;
  ModalRoute<dynamic>? _route;

  bool get _showsNavbar => mounted && widget.showNavigationChrome;

  void _onRouteChanged(ModalRoute<dynamic> route) {
    _leaveRoute();
    _route = route;
    NavigationLayout._onRoute[route] = this;
  }

  // Another layout may have taken the route over since.
  void _leaveRoute() {
    final route = _route;
    if (route != null && identical(NavigationLayout._onRoute[route], this)) {
      NavigationLayout._onRoute[route] = null;
    }
  }

  @override
  void initState() {
    super.initState();
    final storedPosition = _prefs.get(UserPreferences.navbarPosition);
    _position = NavigationLayout.sanitizeNavbarPosition(storedPosition);
    if (_position != storedPosition) {
      _prefs.set(UserPreferences.navbarPosition, _position);
    }
    _bottomStyle = _prefs.get(UserPreferences.bottomNavbarStyle);
    _prefs.addListener(_onPrefsChanged);
    WidgetsBinding.instance.addObserver(this);
    NavigationLayout.positionNotifier.addListener(_onPositionNotified);
    // The top toolbar grows to host the embedded music bar; rebuild so the
    // content inset tracks that height when playback starts or stops.
    _playSub = _playbackManager.state.playingStream.listen((_) {
      if (mounted) setState(() {});
    });
    _queueSub = _playbackManager.queueService.queueChangedStream.listen((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void didUpdateWidget(NavigationLayout oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.activeRoute != widget.activeRoute) _expandBottomBar();
  }

  // Home stays mounted under whatever it pushes, so coming back to it, or
  // leaving it, starts the bar out whole again.
  @override
  void didPushNext() => _expandBottomBar();

  @override
  void didPopNext() => _expandBottomBar();

  void _expandBottomBar() {
    _scrollTravel = 0;
    _bottomMinimized.value = false;
  }

  bool _onBottomScroll(ScrollNotification n) {
    if (_bottomStyle != BottomNavbarStyle.split) return false;
    // Rows of cards scroll sideways and a nested list isn't the page.
    if (n.metrics.axis != Axis.vertical || n.depth > 1) return false;

    // Only a finger moves the bar. A jump back to the top, a D-pad scroll or
    // a row snapping into view shouldn't. A drag starts at the top, so this
    // is noted before the top check below can return.
    if (n is UserScrollNotification) {
      _userScrolling = n.direction != ScrollDirection.idle;
      _scrollTravel = 0;
    }

    final metrics = n.metrics;
    if (metrics.pixels <= metrics.minScrollExtent + 8) {
      _expandBottomBar();
      return false;
    }
    if (n is ScrollUpdateNotification &&
        _userScrolling &&
        metrics.maxScrollExtent > 120) {
      final delta = n.scrollDelta ?? 0;
      if (delta.sign != _scrollTravel.sign) _scrollTravel = 0;
      _scrollTravel += delta;
      if (_scrollTravel > 24 && metrics.pixels > 56) {
        _bottomMinimized.value = true;
      } else if (_scrollTravel < -16) {
        _bottomMinimized.value = false;
      }
    }
    return false;
  }

  @override
  void dispose() {
    _leaveRoute();
    _bottomMinimized.dispose();
    _prefs.removeListener(_onPrefsChanged);
    NavigationLayout.positionNotifier.removeListener(_onPositionNotified);
    WidgetsBinding.instance.removeObserver(this);
    _playSub?.cancel();
    _queueSub?.cancel();
    _contentFocusNode.dispose();
    _toolbarScrollOffset.dispose();
    super.dispose();
  }

  void _onPositionNotified() {
    final pos = NavigationLayout.positionNotifier.value;
    if (pos != null && pos != _position && mounted) {
      final normalized = NavigationLayout.sanitizeNavbarPosition(pos);
      if (normalized != pos) {
        NavigationLayout.positionNotifier.value = normalized;
      }
      if (_prefs.get(UserPreferences.navbarPosition) != normalized) {
        _prefs.set(UserPreferences.navbarPosition, normalized);
      }
      if (normalized != _position) {
        setState(() => _position = normalized);
      }
    }
  }

  void _onPrefsChanged() {
    if (!mounted) return;
    // After a user switch the notifier can already hold the new user's
    // position, so setting it fires nothing. The bar follows the stored value
    // as well.
    _refreshPosition();
    // The bar's height, and with it the content inset, depends on the style.
    final style = _prefs.get(UserPreferences.bottomNavbarStyle);
    if (style == _bottomStyle) return;
    _expandBottomBar();
    setState(() => _bottomStyle = style);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _refreshPosition();
  }

  // MediaQuery can't be used for this: the Scaffold strips view insets from
  // the body the layout sits in.
  @override
  void didChangeMetrics() {
    if (!mounted) return;
    final view = View.maybeOf(context);
    if (view == null) return;
    final visible = view.viewInsets.bottom / view.devicePixelRatio > 0;
    if (visible != _keyboardVisible) setState(() => _keyboardVisible = visible);
  }

  void _refreshPosition() {
    final storedPosition = _prefs.get(UserPreferences.navbarPosition);
    final pos = NavigationLayout.sanitizeNavbarPosition(storedPosition);
    if (storedPosition != pos) {
      _prefs.set(UserPreferences.navbarPosition, pos);
    }
    NavigationLayout.positionNotifier.value = pos;
    if (pos != _position && mounted) setState(() => _position = pos);
  }

  @override
  Widget build(BuildContext context) {
    final layout = switch (_position) {
      NavbarPosition.left => _buildSidebar(),
      NavbarPosition.top => _buildToolbar(),
      NavbarPosition.bottom =>
        NavigationLayout.allowBottomNavbar ? _buildBottomBar() : _buildToolbar(),
    };
    // Grouping only pays off when the tier draws real backdrop blurs, the
    // sheen tier never does.
    return RouteListener(
      listener: this,
      onRoute: _onRouteChanged,
      child: Listener(
        behavior: HitTestBehavior.translucent,
        onPointerHover: (_) => NavigationLayout._wakeTrailerChrome(),
        child: AppColorScheme.isGlass && GlassSettings.blursBackdrop
            ? BackdropGroup(child: layout)
            : layout,
      ),
    );
  }

  /// Keyed so moving the navbar reparents the page that is already on screen
  /// instead of tearing it down and building it again. No page has a [Hero],
  /// and Flutter would go through every widget on it to find that out each
  /// time a screen opens or closes.
  Widget get _content => KeyedSubtree(
    key: _contentKey,
    child: HeroMode(
      enabled: false,
      child: Focus(
        focusNode: _contentFocusNode,
        skipTraversal: true,
        child: widget.child,
      ),
    ),
  );

  Widget _buildBottomBar() {
    final content = _content;
    return Stack(
      children: [
        Positioned.fill(
          child: BottomNavInsetScope(
            height: BottomNavbar.heightFor(context, style: _bottomStyle),
            child: NotificationListener<ScrollNotification>(
              onNotification: _onBottomScroll,
              child: content,
            ),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          // The keyboard covers the bar anyway, and a bar riding up on top of
          // it would hide the field that brought it up.
          child: IgnorePointer(
            ignoring: _keyboardVisible,
            child: AnimatedSlide(
              offset: _keyboardVisible ? const Offset(0, 1.2) : Offset.zero,
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutCubic,
              child: BottomNavbar(
                activeRoute: widget.activeRoute,
                chromeVisible: widget.showNavigationChrome,
                minimized: _bottomMinimized,
                onExpand: _expandBottomBar,
                // The download progress bar pads the system inset itself,
                // which it no longer touches once the bar sits under it.
                header: MediaQuery.removePadding(
                  context: context,
                  removeBottom: true,
                  child: const DownloadProgressBar(),
                ),
              ),
            ),
          ),
        ),
        if (widget.showBackButton)
          Positioned(
            top: 16,
            left: 16,
            child: SafeArea(
              child: _buildFloatingBackButton(),
            ),
          ),
      ],
    );
  }

  Widget _buildToolbar() {
    final translateWithScroll = PlatformDetection.isTV && !widget.pinTopToolbar;
    final content = _content;
    final toolbar = ListenableBuilder(
      listenable: NavigationLayout.trailerChromeListenable,
      builder: (context, child) {
        final show = widget.showNavigationChrome &&
            !NavigationLayout.trailerHidesChrome;
        return AnimatedOpacity(
          opacity: show ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 200),
          child: IgnorePointer(
            ignoring: !show,
            child: child,
          ),
        );
      },
      // A page that hides the chrome keeps it out of reach of the D-pad too.
      child: ExcludeFocus(
        excluding: !widget.showNavigationChrome,
        child: TopToolbar(
          activeRoute: widget.activeRoute,
          showBackButton: widget.showBackButton,
          contentFocusNode: _contentFocusNode,
        ),
      ),
    );
    final maxTranslate = TopToolbar.heightFor(context);
    final body = translateWithScroll
        ? NotificationListener<ScrollNotification>(
            onNotification: (n) {
              if (n.metrics.axis != Axis.vertical) return false;
              final px = n.metrics.pixels.clamp(0.0, double.infinity);
              if ((px - _toolbarScrollOffset.value).abs() > 0.5) {
                _toolbarScrollOffset.value = px;
              }
              return false;
            },
            child: content,
          )
        : content;
    final musicExtra = TopToolbar.musicBarExtraHeight();
    final insetBody = (widget.pinTopToolbar && musicExtra > 0)
        ? Padding(padding: EdgeInsets.only(top: musicExtra), child: body)
        : body;
    return Column(
      children: [
        Expanded(
          child: Stack(
            children: [
              Positioned.fill(child: insetBody),
              if (translateWithScroll)
                ValueListenableBuilder<bool>(
                  valueListenable: TopToolbar.isFocusedNotifier,
                  builder: (_, toolbarFocused, child) =>
                      ValueListenableBuilder<double>(
                    valueListenable: _toolbarScrollOffset,
                    builder: (_, offset, child) {
                      // A focused toolbar must be visible. Screens can hand
                      // focus to it while the content is scrolled down, which
                      // would leave focus in a toolbar translated off screen.
                      var translate = !widget.showNavigationChrome
                          ? maxTranslate
                          : toolbarFocused
                          ? 0.0
                          : offset.clamp(0.0, maxTranslate);
                      // A covered page's toolbar holds still, whatever
                      // focus and scrolling do under the page on top.
                      if (_route?.isCurrent ?? true) {
                        _coveredTranslate = translate;
                      } else {
                        translate = _coveredTranslate;
                      }
                      return Positioned(
                        left: 0,
                        right: 0,
                        top: -translate,
                        child: IgnorePointer(
                          ignoring: !widget.showNavigationChrome ||
                              translate >= maxTranslate,
                          child: child!,
                        ),
                      );
                    },
                    child: child,
                  ),
                  child: toolbar,
                )
              else
                Positioned(
                  left: 0,
                  right: 0,
                  top: 0,
                  child: toolbar,
                ),
              if (widget.showBackButton &&
                  !PlatformDetection.isTV &&
                  !widget.showNavigationChrome)
                Positioned(
                  top: 16,
                  left: 16,
                  child: SafeArea(child: _buildFloatingBackButton()),
                ),
            ],
          ),
        ),
        const DownloadProgressBar(),
      ],
    );
  }

  Widget _buildSidebar() {
    final content = _content;

    final sidebar = ListenableBuilder(
      listenable: NavigationLayout.trailerChromeListenable,
      builder: (context, child) {
        final show = widget.showNavigationChrome &&
            !NavigationLayout.trailerHidesChrome;
        return AnimatedOpacity(
          opacity: show ? 1.0 : 0.0,
          duration: const Duration(milliseconds: 200),
          child: IgnorePointer(
            ignoring: !show,
            child: child,
          ),
        );
      },
      child: ExcludeFocus(
        excluding: !widget.showNavigationChrome,
        child: LeftSidebar(
          activeRoute: widget.activeRoute,
          contentFocusNode: _contentFocusNode,
          showBackButton: widget.showBackButton,
        ),
      ),
    );

    if (PlatformDetection.isTV || (PlatformDetection.isDesktop || (PlatformDetection.isWeb && !PlatformDetection.useMobileUi))) {
      return Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                Positioned.fill(child: content),
                Positioned(
                  top: 0,
                  left: 0,
                  bottom: 0,
                  child: sidebar,
                ),
                if (widget.showBackButton && !PlatformDetection.isTV)
                  Positioned(
                    top: 16,
                    left: 88,
                    child: _buildFloatingBackButton(),
                  ),
              ],
            ),
          ),
          const DownloadProgressBar(),
        ],
      );
    }

    return Column(
      children: [
        Expanded(
          child: Stack(
            children: [
              Positioned.fill(child: content),
              Positioned.fill(
                child: sidebar,
              ),
            ],
          ),
        ),
        const DownloadProgressBar(),
      ],
    );
  }

  Widget _buildFloatingBackButton() {
    final overlayColor = OverlayColorPalette.resolveColor(
      _prefs.get(UserPreferences.navbarColor),
    );
    final opacity = _prefs.get(UserPreferences.navbarOpacity) / 100.0;
    final solid = overlayColor.withValues(alpha: opacity);

    final button = Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: AppColorScheme.navFill(solid),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: const Icon(Icons.arrow_back, size: 20, color: Colors.white),
    );

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => context.popOrHome(),
        child: AppColorScheme.navSurface == ThemeNavSurface.glass
            ? navGlassPane(radius: 20, fallback: solid, child: button)
            : button,
      ),
    );
  }
}
