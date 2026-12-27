import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:playback_core/playback_core.dart';

import '../../../l10n/app_localizations.dart';
import '../../../preference/bottom_nav_tabs.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/global_shortcut_focus.dart';
import '../../navigation/destinations.dart';
import '../../navigation/route_lifecycle_observer.dart';
import '../nav_styles/nav_back_guard.dart';
import '../navigation_layout.dart';
import 'bottom_mini_player.dart';
import 'bottom_nav_controller.dart';
import 'bottom_nav_destinations.dart';
import 'bottom_nav_metrics.dart';
import 'bottom_nav_model.dart';
import 'bottom_nav_tab.dart';
import 'bottom_nav_theme.dart';
import 'bottom_navbar_hub_sheet.dart';
import 'dock_bar.dart';
import 'libraries_sheet.dart';
import 'split_bar.dart';
import 'strip_bar.dart';

/// How much of the bottom of the screen the bottom navbar covers, for content
/// that scrolls underneath it. Only present while the bottom navbar is.
class BottomNavInsetScope extends InheritedWidget {
  final double height;

  const BottomNavInsetScope({
    super.key,
    required this.height,
    required super.child,
  });

  static double? maybeOf(BuildContext context) => context
      .dependOnInheritedWidgetOfExactType<BottomNavInsetScope>()
      ?.height;

  @override
  bool updateShouldNotify(BottomNavInsetScope oldWidget) =>
      height != oldWidget.height;
}

/// How much of the bottom of the screen is covered. That's the bottom navbar
/// on screens that show it and the OS navigation buttons or home indicator
/// everywhere else. The bar's height already includes the system inset.
double bottomContentInset(BuildContext context) =>
    BottomNavInsetScope.maybeOf(context) ??
    MediaQuery.paddingOf(context).bottom;

/// Bottom padding for a scrollable that may run under the bottom navbar:
/// [fallback] where there is no bar, otherwise enough to clear it.
double bottomNavContentPadding(BuildContext context, double fallback) {
  final inset = BottomNavInsetScope.maybeOf(context);
  if (inset == null) return fallback;
  final clear = inset + 16;
  return clear > fallback ? clear : fallback;
}

/// Builds [builder] with [bottomNavContentPadding] read where the scrollable
/// actually sits. Screens often build their lists from their own context,
/// which is above the layout that provides the inset.
class BottomNavPadded extends StatelessWidget {
  final double fallback;
  final Widget Function(BuildContext context, double bottom) builder;

  const BottomNavPadded({
    super.key,
    required this.fallback,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) =>
      builder(context, bottomNavContentPadding(context, fallback));
}

class BottomNavbar extends StatefulWidget {
  /// True while controller or keyboard focus rests inside the bottom navbar,
  /// mirroring [TopToolbar.isFocusedNotifier] and [LeftSidebar.isFocusedNotifier].
  static final ValueNotifier<bool> isFocusedNotifier = ValueNotifier<bool>(
    false,
  );

  final String? activeRoute;

  /// False while the screen hides its navigation chrome. The tabs go and the
  /// mini player stays.
  final bool chromeVisible;

  /// Drawn above the bar, like the download progress strip.
  final Widget? header;

  /// Whether Split is shrunk down while the user scrolls. The other styles
  /// ignore it.
  final ValueListenable<bool>? minimized;

  /// Asks the layout to bring a minimised Split back.
  final VoidCallback? onExpand;

  /// Content focus wrapper owned by [NavigationLayout], used when returning
  /// focus from the bottom bar back into the page.
  final FocusNode? contentFocusNode;

  const BottomNavbar({
    super.key,
    this.activeRoute,
    this.chromeVisible = true,
    this.header,
    this.minimized,
    this.onExpand,
    this.contentFocusNode,
  });

  /// Room the bar takes along the bottom of the screen, system inset and mini
  /// player included.
  static double heightFor(
    BuildContext context, {
    BottomNavbarStyle? style,
    bool? miniPlayer,
  }) {
    return BottomNavMetrics.heightFor(
      style ??
          GetIt.instance<UserPreferences>().get(
            UserPreferences.bottomNavbarStyle,
          ),
      bottomInset: MediaQuery.paddingOf(context).bottom,
      miniPlayer: miniPlayer ?? bottomMiniPlayerHasTrack(),
    );
  }

  @override
  State<BottomNavbar> createState() => _BottomNavbarState();
}

class _BottomNavbarState extends State<BottomNavbar> with RouteAware {
  static const _kSplitSearchId = '__split_search__';

  // Every screen builds its own bar, so a tab's screen opens with a bar that
  // has never seen the previous tab. Starting its indicator where the last
  // bar left it lets it spring across instead of just appearing.
  static String? _lastActiveId;
  bool _settled = false;

  final _controller = BottomNavController();
  final _prefs = GetIt.instance<UserPreferences>();
  final _subs = <StreamSubscription>[];
  bool _hasTrack = false;

  final _barScopeNode = FocusNode(
    debugLabel: 'BottomNavbarScope',
    canRequestFocus: false,
    skipTraversal: true,
  );
  final _collapsedFocusNode = FocusNode(debugLabel: 'BottomNavbarCollapsed');
  final Map<String, FocusNode> _itemFocusNodes = {};
  FocusNode? _previousFocus;
  bool _barHadFocus = false;

  late final VoidCallback _focusNavbarCallback;
  late final VoidCallback _focusAvatarCallback;
  late final bool Function(int delta) _stepBottomTabCallback;
  late final bool Function() _returnFromNavbarCallback;
  VoidCallback? _previousFocusNavbarCallback;
  VoidCallback? _previousFocusAvatarCallback;
  bool Function(int delta)? _previousStepBottomTabCallback;
  bool Function()? _previousReturnFromNavbarCallback;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onChanged);
    _hasTrack = bottomMiniPlayerHasTrack();
    final playback = GetIt.instance<PlaybackManager>();
    _subs.addAll([
      playback.state.playingStream.listen((_) => _onPlaybackChanged()),
      playback.queueService.queueChangedStream.listen(
        (_) => _onPlaybackChanged(),
      ),
    ]);

    _focusNavbarCallback = _focusActiveOrFirstTab;
    _focusAvatarCallback = () => _focusTabById('you');
    _stepBottomTabCallback = _stepTab;
    _returnFromNavbarCallback = _returnFocusToContent;

    _previousFocusNavbarCallback = NavigationLayout.focusNavbarNotifier.value;
    _previousFocusAvatarCallback =
        NavigationLayout.focusNavbarAvatarNotifier.value;
    _previousStepBottomTabCallback =
        NavigationLayout.stepBottomTabNotifier.value;
    _previousReturnFromNavbarCallback =
        NavigationLayout.returnFromNavbarNotifier.value;

    NavigationLayout.focusNavbarNotifier.value = _focusNavbarCallback;
    NavigationLayout.focusNavbarAvatarNotifier.value = _focusAvatarCallback;
    NavigationLayout.stepBottomTabNotifier.value = _stepBottomTabCallback;
    NavigationLayout.returnFromNavbarNotifier.value =
        _returnFromNavbarCallback;
    NavigationLayout.chromeFocusRoots.add(_barScopeNode);
    FocusManager.instance.addListener(_trackPreviousFocus);
  }

  @override
  void didPopNext() {
    // Re-assert focus bridges when this route becomes current again.
    NavigationLayout.focusNavbarNotifier.value = _focusNavbarCallback;
    NavigationLayout.focusNavbarAvatarNotifier.value = _focusAvatarCallback;
    NavigationLayout.stepBottomTabNotifier.value = _stepBottomTabCallback;
    NavigationLayout.returnFromNavbarNotifier.value =
        _returnFromNavbarCallback;
  }

  void _onChanged() {
    if (mounted) setState(() {});
  }

  void _onPlaybackChanged() {
    final hasTrack = bottomMiniPlayerHasTrack();
    if (hasTrack != _hasTrack && mounted) setState(() => _hasTrack = hasTrack);
  }

  FocusNode _focusNodeFor(String id) => _itemFocusNodes.putIfAbsent(
    id,
    () => FocusNode(debugLabel: 'BottomNavTab:$id'),
  );

  bool _isDescendantOfBar(FocusNode? node) {
    FocusNode? current = node;
    while (current != null) {
      if (identical(current, _barScopeNode)) return true;
      current = current.parent;
    }
    return false;
  }

  void _trackPreviousFocus() {
    final primary = FocusManager.instance.primaryFocus;
    if (primary == null ||
        primary is FocusScopeNode ||
        identical(primary, globalShortcutFocusNode) ||
        _isDescendantOfBar(primary)) {
      return;
    }
    _previousFocus = primary;
  }

  void _onBarFocusChange(bool hasFocus) {
    if (_barHadFocus == hasFocus) return;
    _barHadFocus = hasFocus;
    BottomNavbar.isFocusedNotifier.value = hasFocus;
    if (mounted) setState(() {});
  }

  List<String> _navStopIds(List<BottomNavBarItem> items) => [
    for (final item in items) item.id,
    if (_style == BottomNavbarStyle.split) _kSplitSearchId,
  ];

  void _focusTabById(String id) {
    if (!mounted || !widget.chromeVisible) return;
    final wasMinimized =
        _style == BottomNavbarStyle.split &&
        (widget.minimized?.value ?? false);
    if (wasMinimized) {
      widget.onExpand?.call();
    }
    void request() {
      if (!mounted || !widget.chromeVisible) return;
      final node = _focusNodeFor(id);
      if (node.context != null && node.canRequestFocus) {
        node.requestFocus();
      }
    }

    if (!wasMinimized) {
      final node = _focusNodeFor(id);
      if (node.context != null && node.canRequestFocus) {
        node.requestFocus();
        return;
      }
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => request());
  }

  void _focusActiveOrFirstTab() {
    if (!mounted || !widget.chromeVisible) return;
    final items = _controller.barItems();
    if (items.isEmpty) return;
    final isSplitSearch =
        _style == BottomNavbarStyle.split &&
        !_controller.hubOpen &&
        widget.activeRoute == Destinations.search;
    if (isSplitSearch) {
      _focusTabById(_kSplitSearchId);
      return;
    }
    final active = activeBarIndex(
      items,
      widget.activeRoute,
      hubOpen: _controller.hubOpen,
    );
    final targetId = active != null ? items[active].id : items.first.id;
    _focusTabById(targetId);
  }

  bool _stepTab(int delta) {
    if (!mounted || !widget.chromeVisible) return false;
    final items = _controller.barItems();
    final stops = _navStopIds(items);
    if (stops.isEmpty) return false;

    int? focusedIdx;
    for (var i = 0; i < stops.length; i++) {
      if (_itemFocusNodes[stops[i]]?.hasFocus ?? false) {
        focusedIdx = i;
        break;
      }
    }

    int baseIdx;
    if (focusedIdx != null) {
      baseIdx = focusedIdx;
    } else if (_style == BottomNavbarStyle.split &&
        !_controller.hubOpen &&
        widget.activeRoute == Destinations.search) {
      baseIdx = stops.length - 1;
    } else {
      baseIdx =
          activeBarIndex(
            items,
            widget.activeRoute,
            hubOpen: _controller.hubOpen,
          ) ??
          0;
    }

    final nextIdx = ((baseIdx + delta) % stops.length + stops.length) % stops.length;
    _focusTabById(stops[nextIdx]);
    return true;
  }

  bool _returnFocusToContent() {
    if (!mounted) return false;

    final previous = _previousFocus;
    if (previous != null &&
        previous.context?.mounted == true &&
        previous.canRequestFocus &&
        !_isDescendantOfBar(previous)) {
      previous.requestFocus();
      return true;
    }

    if (widget.activeRoute == Destinations.home) {
      final focusHome = NavigationLayout.focusContentFromNavbarNotifier.value;
      if (focusHome != null) {
        focusHome();
        return true;
      }
    }

    final contentNode = widget.contentFocusNode;
    if (contentNode != null && contentNode.context?.mounted == true) {
      for (final node in contentNode.traversalDescendants) {
        if (node is FocusScopeNode) continue;
        if (node.context?.mounted != true) continue;
        if (!node.canRequestFocus || node.skipTraversal) continue;
        node.requestFocus();
        return true;
      }
    }

    final scope = FocusScope.of(context);
    if (scope.focusInDirection(TraversalDirection.up)) {
      return true;
    }
    return false;
  }

  KeyEventResult _handleStopKey({
    required String stopId,
    required List<BottomNavBarItem> items,
    required BottomNavTheme theme,
    required KeyEvent event,
  }) {
    if (!event.isActionable) return KeyEventResult.ignored;
    final key = event.logicalKey;

    if (key.isLeftKey || key.isLeftBumper) {
      _stepTab(-1);
      return KeyEventResult.handled;
    }
    if (key.isRightKey || key.isRightBumper) {
      _stepTab(1);
      return KeyEventResult.handled;
    }
    if (key.isUpKey) {
      _returnFocusToContent();
      return KeyEventResult.handled;
    }
    if (key.isDownKey) {
      return KeyEventResult.handled;
    }
    if (event is KeyDownEvent && key.isSelectKey) {
      if (stopId == _kSplitSearchId) {
        _onSearchTap();
      } else {
        final idx = items.indexWhere((i) => i.id == stopId);
        if (idx >= 0) _onTap(items[idx], theme);
      }
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  KeyEventResult _handleCollapsedKey(FocusNode node, KeyEvent event) {
    if (!event.isActionable) return KeyEventResult.ignored;
    final key = event.logicalKey;
    if (key.isUpKey) {
      _returnFocusToContent();
      return KeyEventResult.handled;
    }
    if (key.isLeftKey || key.isRightKey || (event is KeyDownEvent && key.isSelectKey)) {
      _focusActiveOrFirstTab();
      return KeyEventResult.handled;
    }
    if (key.isDownKey) {
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  void dispose() {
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
    if (identical(
      NavigationLayout.stepBottomTabNotifier.value,
      _stepBottomTabCallback,
    )) {
      NavigationLayout.stepBottomTabNotifier.value =
          _previousStepBottomTabCallback;
    }
    if (identical(
      NavigationLayout.returnFromNavbarNotifier.value,
      _returnFromNavbarCallback,
    )) {
      NavigationLayout.returnFromNavbarNotifier.value =
          _previousReturnFromNavbarCallback;
    }
    if (_barHadFocus) {
      if (SchedulerBinding.instance.schedulerPhase ==
          SchedulerPhase.persistentCallbacks) {
        SchedulerBinding.instance.addPostFrameCallback(
          (_) => BottomNavbar.isFocusedNotifier.value = false,
        );
      } else {
        BottomNavbar.isFocusedNotifier.value = false;
      }
    }
    NavigationLayout.chromeFocusRoots.remove(_barScopeNode);
    FocusManager.instance.removeListener(_trackPreviousFocus);
    _barScopeNode.dispose();
    _collapsedFocusNode.dispose();
    for (final node in _itemFocusNodes.values) {
      node.dispose();
    }
    for (final sub in _subs) {
      sub.cancel();
    }
    _controller.removeListener(_onChanged);
    _controller.dispose();
    super.dispose();
  }

  BottomNavbarStyle get _style => _controller.style;

  Color get _focusColor =>
      Color(_prefs.get(UserPreferences.focusColor).colorValue);

  void _onSearchTap() {
    HapticFeedback.selectionClick();
    if (widget.activeRoute != Destinations.search) {
      openBottomNavTab(context, BottomNavTab.search);
    } else {
      _returnFocusToContent();
    }
  }

  void _onTap(BottomNavBarItem item, BottomNavTheme theme) {
    final route = widget.activeRoute ?? '';
    final barHeight = BottomNavbar.heightFor(context, style: _style);
    HapticFeedback.selectionClick();
    switch (item.kind) {
      case BottomNavItemKind.home:
        final alreadyHome = route == Destinations.home;
        openBottomNavHome(context, alreadyHome: alreadyHome);
        if (alreadyHome) {
          _returnFocusToContent();
        }
      case BottomNavItemKind.tab:
        final tab = item.tab!;
        if (tab == BottomNavTab.libraries) {
          showBottomNavLibrariesSheet(
            context: context,
            controller: _controller,
            theme: theme,
            style: _style,
            barHeight: barHeight,
          );
        } else if (!bottomNavTabMatchesRoute(tab, route)) {
          openBottomNavTab(context, tab);
        } else {
          _returnFocusToContent();
        }
      case BottomNavItemKind.you:
        showBottomNavbarHub(
          context: context,
          controller: _controller,
          theme: theme,
          style: _style,
          barHeight: barHeight,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = BottomNavTheme.resolve(context);
    final focusColor = _focusColor;
    final items = _controller.barItems();
    final views = [
      for (final item in items)
        bottomNavItemView(
          item,
          l10n,
          badge: _controller.hubBadge,
          avatar: (active, size, color) => BottomNavAvatar(
            imageUrl: _controller.userImageUrl,
            name: _controller.userName,
            size: BottomNavMetrics.avatarSize,
            ring: active ? color : theme.onBar.withValues(alpha: 0.18),
            fallbackColor: theme.onBar,
          ),
        ),
    ];
    final current = activeBarIndex(
      items,
      widget.activeRoute,
      hubOpen: _controller.hubOpen,
    );
    var active = current;
    if (!_settled) {
      final from = items.indexWhere((i) => i.id == _lastActiveId);
      if (current != null && from >= 0 && from != current) {
        active = from;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) setState(() => _settled = true);
        });
      } else {
        _settled = true;
      }
    }
    if (current != null) _lastActiveId = items[current].id;
    final padding = MediaQuery.paddingOf(context);
    final horizontalInset =
        padding.left > padding.right ? padding.left : padding.right;
    final style = _style;

    FocusNode itemFocusNode(int i) => _focusNodeFor(items[i].id);
    FocusOnKeyEventCallback itemOnKeyEvent(int i) =>
        (node, event) => _handleStopKey(
          stopId: items[i].id,
          items: items,
          theme: theme,
          event: event,
        );

    Widget? player(BottomMiniPlayerVariant variant) => _hasTrack
        ? BottomMiniPlayer(variant: variant, theme: theme)
        : null;

    Widget split(bool minimized) => SplitBarView(
          items: views,
          activeIndex: active,
          theme: theme,
          bottomInset: padding.bottom,
          horizontalInset: horizontalInset,
          tabsVisible: widget.chromeVisible,
          minimized: minimized,
          onExpand: widget.onExpand,
          onTap: (i) => _onTap(items[i], theme),
          itemFocusNode: itemFocusNode,
          itemOnKeyEvent: itemOnKeyEvent,
          collapsedFocusNode: _collapsedFocusNode,
          collapsedOnKeyEvent: _handleCollapsedKey,
          focusColor: focusColor,
          searchLabel: l10n.search,
          searchActive: !_controller.hubOpen &&
              widget.activeRoute == Destinations.search,
          onSearch: _onSearchTap,
          searchFocusNode: _focusNodeFor(_kSplitSearchId),
          searchOnKeyEvent: (node, event) => _handleStopKey(
            stopId: _kSplitSearchId,
            items: items,
            theme: theme,
            event: event,
          ),
          miniPlayer: player(BottomMiniPlayerVariant.capsule),
          inlinePlayer: player(BottomMiniPlayerVariant.inline),
        );

    final Widget bar = switch (style) {
      BottomNavbarStyle.dock => DockBarView(
          items: views,
          activeIndex: active,
          theme: theme,
          bottomInset: padding.bottom,
          horizontalInset: horizontalInset,
          tabsVisible: widget.chromeVisible,
          onTap: (i) => _onTap(items[i], theme),
          itemFocusNode: itemFocusNode,
          itemOnKeyEvent: itemOnKeyEvent,
          focusColor: focusColor,
          miniPlayer: player(BottomMiniPlayerVariant.capsule),
        ),
      BottomNavbarStyle.strip => StripBarView(
          items: views,
          activeIndex: active,
          theme: theme,
          bottomInset: padding.bottom,
          horizontalInset: horizontalInset,
          tabsVisible: widget.chromeVisible,
          onTap: (i) => _onTap(items[i], theme),
          itemFocusNode: itemFocusNode,
          itemOnKeyEvent: itemOnKeyEvent,
          focusColor: focusColor,
          miniPlayer: player(BottomMiniPlayerVariant.row),
        ),
      BottomNavbarStyle.split => widget.minimized == null
          ? split(false)
          : ValueListenableBuilder<bool>(
              valueListenable: widget.minimized!,
              builder: (_, minimized, _) => split(minimized),
            ),
    };

    return RouteListener(
      listener: this,
      child: NavBackGuard(
        open: _barHadFocus,
        onClose: _returnFocusToContent,
        child: Focus(
          focusNode: _barScopeNode,
          canRequestFocus: false,
          skipTraversal: true,
          onFocusChange: _onBarFocusChange,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [?widget.header, bar],
          ),
        ),
      ),
    );
  }
}
