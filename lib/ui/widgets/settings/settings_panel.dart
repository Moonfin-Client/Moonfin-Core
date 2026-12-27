import 'dart:ui' show ImageFilter;

import 'package:custom_tv_text_field/custom_tv_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../l10n/app_localizations.dart';
import '../../../util/idiom/app_ui_idiom.dart';
import '../../../util/platform_detection.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/trace.dart';
import '../baked_gradient.dart';
import 'preference_tiles.dart';
import 'settings_preview_scope.dart';

/// Content that lays itself out across the whole window rather than in the
/// side panel, the way the settings live preview does.
mixin FullScreenSettingsContent on Widget {}

class SettingsPanel extends StatelessWidget {
  final Widget child;

  /// Stable key so the nested navigator survives theme changes: some themes
  /// (Glass, the pixel theme) wrap the panel in a different widget, which would
  /// otherwise rebuild the navigator and drop the user back to the root.
  final GlobalKey navigatorKey;

  /// A settings list reads fine in a narrow column, but a panel that browses
  /// media needs room for artwork, tabs and a metadata line. [wide] gives it
  /// that on desktop and TV. A phone is full width either way.
  final bool wide;

  static final isOpenNotifier = ValueNotifier<bool>(false);

  /// Content with a navigator of its own registers here to take Back before
  /// the panel pops its root. A handler returns true when it used the press.
  static final backHandlers = <bool Function()>[];

  static bool _hidesScreen = false;
  static final _staleBehind = <Element>{};

  /// Rebuilds the widget at [context] now, or once Settings closes when it
  /// hides the screen behind it, so flipping a switch doesn't rebuild what
  /// nobody can see.
  static void rebuildWhenVisible(BuildContext context) {
    final element = context as Element;
    if (_hidesScreen) {
      _staleBehind.add(element);
    } else {
      element.markNeedsBuild();
    }
  }

  /// Whether [content] fills the window with a solid color. A phone's doesn't.
  static bool _coversWindow(Widget content) =>
      content is FullScreenSettingsContent && !PlatformDetection.useMobileUi;

  const SettingsPanel({
    super.key,
    required this.child,
    required this.navigatorKey,
    this.wide = false,
  });

  static Future<void> open(
    BuildContext context,
    Widget content, {
    bool wide = false,
  }) {
    FocusManager.instance.primaryFocus?.unfocus();
    final l10n = AppLocalizations.of(context);
    isOpenNotifier.value = true;
    _hidesScreen = _coversWindow(content);
    final navigatorKey = GlobalKey();
    final future = showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: l10n.settings,
      barrierColor: AppColorScheme.scrim.withValues(alpha: wide ? 0.72 : 0.54),
      transitionDuration: const Duration(milliseconds: 190),
      pageBuilder: (_, anim, _) =>
          SettingsPanel(navigatorKey: navigatorKey, wide: wide, child: content),
      transitionBuilder: (context, anim, secondAnim, child) {
        final curved = CurvedAnimation(
          parent: anim,
          curve: Curves.easeOutCubic,
          reverseCurve: Curves.easeInCubic,
        );
        final slide = Tween<Offset>(
          begin: const Offset(0.08, 0.0),
          end: Offset.zero,
        ).animate(curved);
        return RepaintBoundary(
          child: SlideTransition(
            position: slide,
            child: FadeTransition(opacity: curved, child: child),
          ),
        );
      },
    );
    return future.whenComplete(() {
      _hidesScreen = false;
      _staleBehind
        ..where((element) => element.mounted).forEach(rebuildWhenVisible)
        ..clear();
      isOpenNotifier.value = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final appleTv = AppUiIdiomResolver.appleTvStyle;
    final isMobile = PlatformDetection.useMobileUi;
    final fullScreen = child is FullScreenSettingsContent;
    // A wide panel takes the whole window when there isn't enough of it to
    // leave a useful strip of the app showing behind.
    final fullWidth = isMobile || fullScreen || (wide && screenWidth < 720);
    final panelWidth = PlatformDetection.isAppleTV && !fullScreen
        ? (screenWidth * 0.42).clamp(560.0, screenWidth)
        : fullWidth
        ? screenWidth
        : wide
        ? (screenWidth - 48).clamp(480.0, 560.0)
        : (screenWidth - 16).clamp(320.0, 420.0);
    final panelCorner = fullWidth ? 0.0 : 16.0;
    final glass = AppColorScheme.isGlass;
    final covers = _coversWindow(child);
    final seeThrough = (glass || appleTv) && !covers;
    final surface = Theme.of(context).colorScheme.surface;
    final Widget body = SizedBox(
      width: panelWidth,
      height: double.infinity,
      child: SettingsListTypography(
        child: ScaffoldMessenger(
          child: _SettingsNavigator(key: navigatorKey, initial: child),
        ),
      ),
    );
    Widget content;
    if (glass && covers) {
      // Over a solid color the light along its top is all that shows of a glass
      // pane, and the rest costs a TV most of a frame. The package's panes
      // don't have that light.
      content = GlassSettings.usePackageRenderer
          ? body
          : Stack(
              children: [
                body,
                const Positioned.fill(
                  child: IgnorePointer(
                    child: BakedGradient(gradient: GlassRecipe.topHighlight),
                  ),
                ),
              ],
            );
    } else if (glass) {
      content = GlassSurface(
        cornerRadius: panelCorner,
        reinforced: true,
        fallbackColor: Colors.transparent,
        child: body,
      );
    } else if (seeThrough) {
      final sigma = GlassSettings.capSigma(14);
      final panel = DecoratedBox(
        decoration: BoxDecoration(
          // Without blur behind it the panel needs more opacity to read.
          color: surface.withValues(alpha: sigma > 0 ? 0.78 : 0.90),
          border: Border(
            left: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
          ),
        ),
        child: body,
      );
      content = sigma > 0
          ? RepaintBoundary(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
                child: panel,
              ),
            )
          : panel;
    } else {
      final navBorder = ThemeRegistry.active.borders.navBorder;
      if (navBorder != null) {
        content = DecoratedBox(
          position: DecorationPosition.foreground,
          decoration: BoxDecoration(
            border: Border(
              left: navBorder,
            ),
          ),
          child: body,
        );
      } else {
        content = body;
      }
    }
    return Align(
      alignment: Alignment.centerRight,
      child: Material(
        color: seeThrough ? Colors.transparent : surface,
        borderRadius: BorderRadius.horizontal(
          left: Radius.circular(panelCorner),
        ),
        clipBehavior: Clip.antiAlias,
        child: content,
      ),
    );
  }
}

class _SettingsNavigator extends StatefulWidget {
  final Widget initial;

  const _SettingsNavigator({super.key, required this.initial});

  @override
  State<_SettingsNavigator> createState() => _SettingsNavigatorState();
}

class _SettingsNavigatorState extends State<_SettingsNavigator> {
  final _navKey = GlobalKey<NavigatorState>();
  final _trapScope = FocusScopeNode(
    debugLabel: 'SettingsPanelTrap',
    traversalEdgeBehavior: TraversalEdgeBehavior.stop,
  );
  bool _rootDismissInProgress = false;

  @override
  void dispose() {
    _trapScope.dispose();
    super.dispose();
  }

  void _handleBackDismiss() {
    // An open TV keyboard owns back, so close it instead of popping the panel
    // out from underneath it.
    if (CustomTVTextField.closeTopKeyboard()) return;
    for (final handler in SettingsPanel.backHandlers.reversed.toList()) {
      if (handler()) return;
    }
    final navigator = _navKey.currentState;
    if (navigator != null && navigator.canPop()) {
      navigator.pop();
      return;
    }
    if (_rootDismissInProgress || !mounted) {
      return;
    }
    _rootDismissInProgress = true;
    Navigator.of(context, rootNavigator: true).pop();
  }

  @override
  Widget build(BuildContext context) {
    return FocusScope(
      node: _trapScope,
      autofocus: true,
      child: Focus(
        onKeyEvent: (_, event) {
          if (!event.logicalKey.isContextMenuKey) {
            return KeyEventResult.ignored;
          }
          if (event is! KeyDownEvent) {
            return KeyEventResult.handled;
          }
          _handleBackDismiss();
          return KeyEventResult.handled;
        },
        child: PopScope(
          canPop: false,
          onPopInvokedWithResult: (didPop, _) {
            if (didPop) return;
            _handleBackDismiss();
          },
          child: Navigator(
            key: _navKey,
            onGenerateRoute: (_) =>
                MaterialPageRoute(builder: (_) => widget.initial),
          ),
        ),
      ),
    );
  }
}

extension SettingsPush on BuildContext {
  /// [previewPath] is the screen's place in Settings when it isn't the tile
  /// that opened it, as with a search result. Pass [autofocus] false for a
  /// screen that picks its own initial focus, so its first control (usually
  /// the back arrow) isn't focused under a mouse.
  Future<void> pushSettingsScreen(
    Widget screen, {
    FocusNode? returnFocus,
    List<String>? previewPath,
    bool autofocus = true,
  }) {
    final focusToRestore = returnFocus ?? FocusManager.instance.primaryFocus;
    final opener = SettingsPreviewScope.maybeOf(this)?.focused?.title ?? '';
    final path =
        previewPath ??
        [...SettingsPreviewPath.of(this), if (opener.isNotEmpty) opener];
    traceNextFrame('mf.settings.open');
    return Navigator.of(this)
        .push(
          PageRouteBuilder(
            pageBuilder: (_, _, _) => SettingsPreviewPath(
              path: path,
              child: autofocus ? _AutoFocusWrapper(child: screen) : screen,
            ),
            transitionDuration: const Duration(milliseconds: 160),
            reverseTransitionDuration: const Duration(milliseconds: 130),
            transitionsBuilder: (context, anim, _, child) {
              final slide =
                  Tween<Offset>(
                    begin: const Offset(1.0, 0.0),
                    end: Offset.zero,
                  ).animate(
                    CurvedAnimation(parent: anim, curve: Curves.easeOutCubic),
                  );
              return SlideTransition(position: slide, child: child);
            },
          ),
        )
        .then((_) {
          if (focusToRestore != null && focusToRestore.context != null) {
            focusToRestore.requestFocus();
          }
        });
  }
}

class _AutoFocusWrapper extends StatefulWidget {
  final Widget child;
  const _AutoFocusWrapper({required this.child});

  @override
  State<_AutoFocusWrapper> createState() => _AutoFocusWrapperState();
}

class _AutoFocusWrapperState extends State<_AutoFocusWrapper> {
  @override
  void initState() {
    super.initState();
    _scheduleInitialFocus();
  }

  void _scheduleInitialFocus({int attempt = 0}) {
    if (!mounted || attempt > 15) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final scope = FocusScope.of(context);
      if (scope.hasFocus) return;
      final didFocus = scope.focusInDirection(TraversalDirection.down);
      if (!didFocus && attempt < 15) {
        Future<void>.delayed(const Duration(milliseconds: 16), () {
          _scheduleInitialFocus(attempt: attempt + 1);
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
