import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';

import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/focus/row_focus_coordinator.dart';
import '../../../util/platform_detection.dart';
import '../../widgets/book/book_navigation.dart';
import '../../widgets/bottom_nav/bottom_navbar.dart';
import '../../widgets/focus/can_claim_initial_focus.dart';
import '../../widgets/focus/locked_focus_row.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../../widgets/left_sidebar.dart';
import '../../widgets/nav_styles/nav_entry.dart';
import '../../widgets/navigation_layout.dart';
import '../../widgets/settings/settings_preview_scope.dart';
import '../../widgets/top_toolbar.dart';

/// The app's navbar around a library page, which the settings preview draws
/// itself.
Widget libraryNavigation(
  BuildContext context, {
  required String? activeRoute,
  required Widget child,
  bool showBackButton = true,
  bool pinTopToolbar = false,
  bool keptByLibrary = false,
}) => inSettingsPreview(context)
    ? child
    : NavigationLayout(
        activeRoute: activeRoute,
        showBackButton: showBackButton,
        pinTopToolbar: pinTopToolbar,
        keptByLibrary: keptByLibrary,
        child: child,
      );

/// Whether the library, favorites and genre pages keep the app's navbar
/// instead of hiding it, as the settings preview tries it.
bool keepsNavbarInLibraries(BuildContext context) =>
    previewValue(context, UserPreferences.keepNavbarInLibraries);

/// Whether a page that keeps the navbar has its Back in it, which the top bar
/// draws off TV. A bar on the left or bottom leaves Back to the page.
bool keptNavbarHasBack(BuildContext context) =>
    keepsNavbarInLibraries(context) &&
    !PlatformDetection.isTV &&
    NavigationLayout.sanitizeNavbarPosition(
          previewValue(context, UserPreferences.navbarPosition),
        ) ==
        NavbarPosition.top;

/// Whether a library page's header draws its Home or Back. A page that keeps
/// the navbar leaves Home to it on TV, and Back to the top bar elsewhere.
bool headerShowsHome(BuildContext context) =>
    !keepsNavbarInLibraries(context) ||
    (!PlatformDetection.isTV && !keptNavbarHasBack(context));

/// The room the navbar takes from the top or left of a page that keeps it.
/// The page's header already clears the status bar, and the bottom navbar
/// gives its room through [BottomNavInsetScope]. The top bar is pinned on
/// such a page, so it adds the music bar's room itself.
EdgeInsets keptNavbarInsets(BuildContext context) {
  final position = NavigationLayout.sanitizeNavbarPosition(
    previewValue(context, UserPreferences.navbarPosition),
  );
  switch (position) {
    case NavbarPosition.top:
      return EdgeInsets.only(top: TopToolbar.baseHeightFor(context));
    case NavbarPosition.left:
      // A collapsed rail, which Reel and Mosaic scale with the screen, or a
      // menu button in the corner where the sidebar draws as a drawer.
      final classic =
          previewValue(context, UserPreferences.sidebarStyle) ==
          SidebarStyle.classic;
      final rail = classic
          ? PlatformDetection.isTV ||
                PlatformDetection.isDesktop ||
                (PlatformDetection.isWeb && !PlatformDetection.useMobileUi)
          : !PlatformDetection.useMobileUi;
      if (!rail) {
        return const EdgeInsets.only(top: LeftSidebar.mobileMenuExtent);
      }
      final scale = classic
          ? 1.0
          : navStyleScale(MediaQuery.sizeOf(context), phone: false);
      return EdgeInsets.only(left: 72 * scale);
    case NavbarPosition.bottom:
      return EdgeInsets.zero;
  }
}

/// Whether D-pad focus is in the navbar a page keeps. Asked of the focus
/// itself, as the bar's flags can outlast a menu that closed with focus in it.
bool get navbarHasFocus {
  final context = FocusManager.instance.primaryFocus?.context;
  if (context == null || !context.mounted) return false;
  return context.findAncestorWidgetOfExactType<TopToolbar>() != null ||
      context.findAncestorWidgetOfExactType<LeftSidebar>() != null;
}

/// Whether a page keeps the navbar along its left edge, where Left from the
/// page's first column goes.
bool keptNavbarIsLeft(BuildContext context) =>
    keepsNavbarInLibraries(context) &&
    NavigationLayout.sanitizeNavbarPosition(
          previewValue(context, UserPreferences.navbarPosition),
        ) ==
        NavbarPosition.left;

/// Up or Left toward the navbar a page keeps, or null for any other key.
TraversalDirection? keptNavbarDirection(
  BuildContext context,
  LogicalKeyboardKey key,
) => switch (NavigationLayout.sanitizeNavbarPosition(
  previewValue(context, UserPreferences.navbarPosition),
)) {
  NavbarPosition.top when key.isUpKey => TraversalDirection.up,
  NavbarPosition.left when key.isLeftKey => TraversalDirection.left,
  _ => null,
};

/// Lets Up or Left that nothing on a kept page took go on to the navbar,
/// after the page's own nodes in that direction.
KeyEventResult toKeptNavbar(BuildContext context, KeyEvent event) {
  if (!event.isActionable) return KeyEventResult.ignored;
  final direction = keptNavbarDirection(context, event.logicalKey);
  if (direction == null) return KeyEventResult.ignored;
  final primary = FocusManager.instance.primaryFocus;
  // A text field keeps its arrows for the caret.
  if (primary?.context?.findAncestorWidgetOfExactType<EditableText>() !=
      null) {
    return KeyEventResult.ignored;
  }
  if (primary != null && primary.focusInDirection(direction)) {
    return KeyEventResult.handled;
  }
  return NavigationLayout.focusNavbar()
      ? KeyEventResult.handled
      : KeyEventResult.ignored;
}

/// What a page that keeps the app's navbar puts over its backdrop: the
/// navbar, and the page [builder] makes beside it, clear of the bar. Up or
/// Left that the page leaves goes on into the bar.
Widget keptNavbarLayer(
  BuildContext context, {
  required String? activeRoute,
  required WidgetBuilder builder,
}) => Positioned.fill(
  child: libraryNavigation(
    context,
    activeRoute: activeRoute,
    // Back sits in the top bar off TV, and in the page's header beside a
    // bar on the left or bottom. On TV the bar has Home.
    showBackButton: keptNavbarHasBack(context),
    // Holds the bar still on TV, as the header doesn't scroll away either,
    // and has it make room for the music bar.
    pinTopToolbar: true,
    keptByLibrary: true,
    // The insets are read under the navbar, which provides them.
    child: Builder(
      builder: (context) => Padding(
        padding: keptNavbarInsets(context),
        child: Focus(
          canRequestFocus: false,
          skipTraversal: true,
          onKeyEvent: (_, event) => toKeptNavbar(context, event),
          child: builder(context),
        ),
      ),
    ),
  ),
);

/// First focus on a page that keeps the navbar, where there is a D-pad.
/// RequestInitialFocus waits on [initialContentNode], which is never
/// attached, so focus stays out of the bar while the page loads, and
/// [landOnContent] puts it on the content once that shows.
mixin KeptNavbarFocus<T extends StatefulWidget> on State<T> {
  final initialContentNode = FocusNode(debugLabel: 'libraryInitialContent');

  /// Holds the page's cards, the first of which takes focus.
  final keptBodyNode = FocusNode(
    debugLabel: 'libraryBody',
    canRequestFocus: false,
    skipTraversal: true,
  );
  bool _landedOnContent = false;

  /// [body], the part of the page under its header, around the cards.
  Widget keptBody(Widget body) => keepsNavbarInLibraries(context)
      ? Focus(focusNode: keptBodyNode, child: body)
      : body;

  /// A phone hands it to the header's first control instead, as with the
  /// option off, unless the top bar has taken Back from the header.
  bool get landsFocusOnContent =>
      keepsNavbarInLibraries(context) &&
      (!PlatformDetection.useMobileUi || keptNavbarHasBack(context)) &&
      !inSettingsPreview(context);

  /// Focuses [target], or else the first control in [keptBodyNode], or else
  /// the first one on the page, or else the navbar, after the next frame. Call
  /// it once the page has loaded. Only the first landing counts, so coming
  /// back to the page keeps the focus it had.
  void landOnContent([FocusNode? Function()? target]) {
    if (_landedOnContent) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted ||
          _landedOnContent ||
          !landsFocusOnContent ||
          !canClaimInitialFocus(context)) {
        return;
      }
      bool usable(FocusNode node) =>
          node is! FocusScopeNode && node.context?.mounted == true;
      // The viewer went into the bar or picked something on the page, such
      // as the search field, before the content came, so it's theirs to
      // leave.
      if (navbarHasFocus || _viewerFocusedPage(usable)) {
        _landedOnContent = true;
        return;
      }
      final wanted = target?.call();
      final node =
          (wanted != null && usable(wanted) ? wanted : null) ??
          keptBodyNode.traversalDescendants.where(usable).firstOrNull ??
          FocusScope.of(context).traversalDescendants
              .where(
                (node) =>
                    usable(node) && !_inChrome(node) && !_opensKeyboard(node),
              )
              .firstOrNull;
      _landedOnContent = true;
      // A page with nothing to focus, such as no genres on TV, would leave
      // the D-pad dead, so the bar takes it.
      if (node == null) {
        NavigationLayout.focusNavbar();
      } else {
        node.requestFocus();
      }
    });
  }

  /// Whether focus is on a control of this page. On TV the route observer
  /// parks it on the page's first control while the page loads, which isn't
  /// the viewer's pick.
  bool _viewerFocusedPage(bool Function(FocusNode) usable) {
    final primary = FocusManager.instance.primaryFocus;
    final scope = FocusScope.of(context);
    if (primary == null ||
        !usable(primary) ||
        _inChrome(primary) ||
        !primary.ancestors.contains(scope)) {
      return false;
    }
    if (!PlatformDetection.isTV) return true;
    final parked = scope.traversalDescendants
        .where((node) => usable(node) && !_inChrome(node))
        .firstOrNull;
    return !identical(primary, parked);
  }

  /// Whether focusing [node] would open a phone's keyboard, which the page
  /// opening mustn't do.
  static bool _opensKeyboard(FocusNode node) =>
      PlatformDetection.useMobileUi &&
      node.context?.findAncestorWidgetOfExactType<EditableText>() != null;

  static bool _inChrome(FocusNode node) {
    for (FocusNode? n = node; n != null; n = n.parent) {
      if (NavigationLayout.chromeFocusRoots.contains(n)) return true;
    }
    return false;
  }

  @override
  void dispose() {
    initialContentNode.dispose();
    keptBodyNode.dispose();
    super.dispose();
  }
}

/// What every library page built from D-pad stops shares: the stops, the
/// sections they sit in and the app's chrome around them.
abstract class LibraryPageState<T extends StatefulWidget> extends State<T> {
  String get libraryId;

  /// Starts the debug label of every focus node the page makes.
  String get focusLabel;

  /// The route the navbar marks as the one showing.
  String get activeRoute;

  /// Shown in place of the page until it loads. Without one the content
  /// draws its own loading state.
  Widget? get loadingPlaceholder => null;

  bool get isLoading;

  final coordinator = RowFocusCoordinator();
  final scrollController = ScrollController();

  // Never attached. As the initial focus target it keeps RequestInitialFocus
  // from parking focus in the sidebar before the content loads, and
  // contentChanged lands focus on the content once it does.
  final initialFocusNode = FocusNode(debugLabel: 'libraryInitialContent');
  bool _landedOnContent = false;

  /// The coordinator index of the header. Focus first lands on the stop
  /// under it.
  int headerIndex = -1;

  final _nodes = <String, FocusNode>{};
  List<RowFocusEntry> _entries = [];
  List<Widget> _sections = [];
  final _rowKeys = <String, GlobalKey<LockedFocusRowState>>{};
  final _sectionKeys = <String, GlobalKey>{};
  StreamSubscription<void>? _queueSub;
  double _musicBarHeight = TopToolbar.musicBarExtraHeight();

  bool get wide => !PlatformDetection.useMobileUi;

  /// Where the page's own header starts, below the top navbar and the music
  /// pill under it while music plays.
  double get topReserve =>
      MediaQuery.paddingOf(context).top +
      (NavigationLayout.sanitizeNavbarPosition(
                GetIt.instance<UserPreferences>().get(
                  UserPreferences.navbarPosition,
                ),
              ) ==
              NavbarPosition.top
          ? TopToolbar.heightFor(context)
          : 56);

  @override
  void initState() {
    super.initState();
    _queueSub = GetIt.instance<PlaybackManager>()
        .queueService
        .queueChangedStream
        .listen((_) {
          final height = TopToolbar.musicBarExtraHeight();
          if (height != _musicBarHeight && mounted) {
            setState(() => _musicBarHeight = height);
          }
        });
  }

  @override
  void dispose() {
    _queueSub?.cancel();
    scrollController.dispose();
    initialFocusNode.dispose();
    for (final node in _nodes.values) {
      node.dispose();
    }
    super.dispose();
  }

  /// Rebuilds for new content, and lands focus on it once it first shows.
  void contentChanged() {
    if (!mounted) return;
    setState(() {});
    if (!wide || isLoading || inSettingsPreview(context)) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted ||
          isLoading ||
          !canClaimInitialFocus(context) ||
          LeftSidebar.isFocusedNotifier.value ||
          TopToolbar.isFocusedNotifier.value) {
        return;
      }
      // The first load lands under the header. After that, an update only
      // steps in when a rebuild took the focused stop away, never while the
      // viewer is somewhere on the page.
      if (_landedOnContent && !bookFocusIsLost) return;
      _landedOnContent = true;
      focusContent();
    });
  }

  /// Focuses the first stop under the header.
  void focusContent() {
    if (!coordinator.moveVertical(fromIndex: headerIndex, isUp: false)) {
      coordinator.focusFirst();
    }
  }

  FocusNode node(String id) =>
      _nodes.putIfAbsent(id, () => FocusNode(debugLabel: '$focusLabel:$id'));

  GlobalKey<LockedFocusRowState> rowKey(String id) =>
      _rowKeys.putIfAbsent(id, GlobalKey<LockedFocusRowState>.new);

  GlobalKey sectionKey(String id) => _sectionKeys.putIfAbsent(id, GlobalKey.new);

  bool move(int fromIndex, bool isUp) =>
      moveBookFocus(coordinator, fromIndex, isUp);

  /// The page in the app's chrome, behind [loadingPlaceholder] until its
  /// content arrives.
  Widget buildPage(Widget Function() content) => RequestInitialFocus(
    targetNode: initialFocusNode,
    child: Scaffold(
      backgroundColor: AppColorScheme.background,
      body: libraryNavigation(
        context,
        activeRoute: activeRoute,
        child: isLoading && loadingPlaceholder != null
            ? loadingPlaceholder!
            : content(),
      ),
    ),
  );

  /// The sections [addSections] adds, in a list that pulls to refresh. A
  /// [header] stays above the list, and adds its stops before the list's.
  /// [body] places the list beside anything else the page shows, which
  /// keeps [bottom] clear for the bottom navbar too.
  Widget buildSections(
    VoidCallback addSections, {
    required Future<void> Function() onRefresh,
    Widget Function()? header,
    Widget Function(Widget list, double bottom)? body,
  }) => BottomNavPadded(
    fallback: 120,
    builder: (_, bottom) {
      _entries = [];
      _sections = [];
      final top = header?.call();
      addSections();
      coordinator.entries = _entries;
      Widget list = RefreshIndicator(
        onRefresh: onRefresh,
        child: ListView(
          controller: scrollController,
          padding: EdgeInsets.only(bottom: bottom + 24),
          children: _sections,
        ),
      );
      if (body != null) list = body(list, bottom);
      if (top == null) return list;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [top, Expanded(child: list)],
      );
    },
  );

  /// Adds a D-pad stop to the page and returns its coordinator index.
  int addStop(RowFocusEntry entry) {
    _entries.add(entry);
    return _entries.length - 1;
  }

  void addSection(Widget section) => _sections.add(section);
}
