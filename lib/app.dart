import 'dart:async';
import 'dart:ui' show AppExitResponse;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/gestures.dart'
    show kBackMouseButton, kForwardMouseButton;
import 'package:flutter/cupertino.dart' show CupertinoTheme, CupertinoThemeData;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_tvos/flutter_tvos.dart'
    show TvRemoteController, TvRemoteConfig, FlutterTvosPlatform;
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';
import 'package:go_router/go_router.dart';
import 'package:playback_core/playback_core.dart';
import 'package:window_manager/window_manager.dart';

import 'auth/repositories/session_repository.dart';
import 'data/models/achievement_models.dart';
import 'data/models/aggregated_item.dart';
import 'data/services/achievements_service.dart';
import 'data/services/cast/cast_service.dart';
import 'data/services/connectivity_service.dart';
import 'data/services/remove_watched_service.dart';
import 'data/services/download_service.dart';
import 'data/services/seerr_notification_service.dart';
import 'data/services/plugin_sync_service.dart';
import 'data/services/access_schedule_service.dart';
import 'data/services/server_messages_service.dart';
import 'data/services/retro_artwork/retro_artwork_data_source.dart';
import 'data/services/theme_music_service.dart';
import 'data/services/deep_link_service.dart';
import 'data/services/ios_widget_service.dart';
import 'data/services/topshelf_service.dart';
import 'data/services/watch_next_service.dart';
import 'di/providers.dart';
import 'l10n/app_localizations.dart';
import 'l10n/current_app_localizations.dart';
import 'preference/preference_constants.dart' show GlassSettledQuality;
import 'preference/user_preferences.dart';
import 'preview/preview_session.dart';
import 'syncplay/syncplay_manager.dart';
import 'ui/navigation/app_router.dart';
import 'ui/navigation/back_chain.dart';
import 'ui/navigation/deferred_route_pop.dart';
import 'ui/navigation/deep_link_navigator.dart';
import 'ui/navigation/destinations.dart';
import 'ui/navigation/home_refresh_bus.dart';
import 'ui/theme/app_theme.dart';
import 'ui/theme/app_theme_controller.dart';
import 'ui/widgets/app_update_banner.dart';
import 'ui/widgets/cast_mini_player.dart';
import 'ui/widgets/video_mini_player.dart';
import 'ui/screens/settings/achievements_screen.dart';
import 'ui/widgets/floating_notification.dart';
import 'ui/screens/watch_party/silo_watch_party_screen.dart';
import 'watch_party/moonbase_watch_party_api.dart';
import 'watch_party/watch_party_rooms_service.dart';
import 'ui/widgets/offline_banner.dart';
import 'ui/widgets/playback/playback_tab_title.dart';
import 'ui/widgets/times_up_gate.dart';
import 'ui/widgets/settings/settings_panel.dart';
import 'ui/widgets/server_messages_dialog.dart';
import 'ui/widgets/exit_confirmation_dialog.dart';
import 'ui/widgets/keyboard_shortcuts/keyboard_shortcut_reference.dart';
import 'ui/screensaver/screensaver_controller.dart';
import 'ui/screensaver/screensaver_host.dart';
import 'util/achievement_icons.dart';
import 'util/app_exit.dart';
import 'util/apple_tv_menu_handoff.dart';
import 'util/focus/dpad_keys.dart';
import 'util/focus/siri_remote_glide.dart';
import 'util/fullscreen_helper.dart';
import 'util/global_shortcut_focus.dart';
import 'util/focus/input_mode_tracker.dart';
import 'util/idiom/app_ui_idiom.dart';
import 'util/idiom/glass_capability.dart';
import 'util/platform_detection.dart';
import 'util/tv_ui_scale.dart';
import 'ui/widgets/navigation_layout.dart';
import 'ui/widgets/overlay_sheet.dart';
import 'ui/widgets/selector_builder.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'util/focus/key_event_utils.dart';
import 'util/focus/gamepad/gamepad_navigation_scope.dart';
import 'util/focus/gamepad/gamepad_key_synthesizer.dart';
import 'util/focus/open_popup.dart';
import 'package:custom_tv_text_field/custom_tv_text_field.dart';

class MoonfinApp extends StatefulWidget {
  const MoonfinApp({super.key});

  @override
  State<MoonfinApp> createState() => _MoonfinAppState();
}

class _MoonfinAppState extends State<MoonfinApp> {
  late final UserPreferences _prefs;
  late final AppThemeController _themeController;
  final DeepLinkService _deepLinks = DeepLinkService();
  Locale? _lastResolvedLocale;
  ({bool historyAllowed, String blockedRatings})? _widgetPrivacy;

  @override
  void initState() {
    super.initState();
    _prefs = GetIt.instance<UserPreferences>();
    CustomKeyboard.onStylePicked = (style) =>
        _prefs.set(UserPreferences.keyboardStyle, style);
    _themeController = AppThemeController.fromPreferences(_prefs);
    attachPreviewBridge(_themeController);
    _lastResolvedLocale = _resolveLocale();
    AppUiIdiomResolver.setOverride(_prefs.get(UserPreferences.interfaceStyle));
    GlassCapability.apply(_prefs.get(UserPreferences.glassQuality));
    _prefs.addListener(_syncThemeFromPrefs);
    ThemeRegistry.changes.addListener(_syncThemeFromPrefs);
    _prefs.addListener(_syncLocaleFromPrefs);
    _prefs.addListener(_syncIdiomFromPrefs);
    _prefs.addListener(_syncGlassFromPrefs);
    if (PlatformDetection.isIOS) {
      _syncWidgetPrivacy();
      _prefs.addListener(_syncWidgetPrivacy);
      _publishWidgetTheme();
      _themeController.addListener(_publishWidgetTheme);
    }
    if (PlatformDetection.isAppleTV) {
      TopShelfService().startDeepLinkListener(navigateWhenReady);
      if (!FlutterTvosPlatform.isTvos) {
        // The package gates init on Platform.operatingSystem being tvos and
        // this build reports ios, so init returns early and leaves the remote
        // unconfigured and never forwarding touches. Our own check is a build
        // time define and is the one to trust here, and flipping the test hook
        // is the only way past that guard.
        // ignore: invalid_use_of_visible_for_testing_member
        TvRemoteController.debugForceTvosForTesting = true;
      }
      TvRemoteController.instance.init();
      // Both engine swipe detectors are pushed out of reach so SiriRemoteGlide
      // can drive focus from the raw touch stream instead. Clicks stay native,
      // with the dead zone widened so an off-center click reads as select
      // rather than a direction.
      TvRemoteController.instance.config = const TvRemoteConfig(
        shortSwipeThreshold: 1000000,
        fastSwipeThreshold: 1000000,
        continuousSwipeMoveThreshold: 1000000,
        dpadDeadZone: 0.6,
        keyRepeatInitialDelay: Duration(milliseconds: 450),
        keyRepeatInterval: Duration(milliseconds: 180),
      );
      _syncSiriRemoteFromPrefs();
      _prefs.addListener(_syncSiriRemoteFromPrefs);
      SiriRemoteGlide.instance.attach();
    }
    if (PlatformDetection.isAndroid && PlatformDetection.isTV) {
      WatchNextService().startDeepLinkListener(navigateWhenReady);
    }
    // OS-registered moonfin:// links. The service no-ops on platforms without
    // an app_links backend.
    _deepLinks.startListener(navigateWhenReady);
    // A tab opened on a watch party address starts there, but the router
    // sends it to startup while the session loads, so it waits like a link.
    if (PlatformDetection.isWeb) {
      final start = WidgetsBinding.instance.platformDispatcher.defaultRouteName;
      if (Uri.tryParse(start)?.path == Destinations.watchParty) {
        navigateWhenReady(start);
      }
    }
  }

  void _syncWidgetPrivacy() {
    final previous = _widgetPrivacy;
    final current = (
      historyAllowed: IosWidgetService.displaysHistory(_prefs),
      blockedRatings: _prefs.get(UserPreferences.blockedParentalRatings),
    );
    _widgetPrivacy = current;
    // The widgets were filtered with these settings when they were written,
    // so only a change while the app runs needs a clear.
    if (previous == null ||
        previous == current ||
        (current.historyAllowed &&
            current.blockedRatings == previous.blockedRatings)) {
      return;
    }
    unawaited(IosWidgetService.clear(retry: true).catchError((Object error) {
      if (_widgetPrivacy == current) _widgetPrivacy = previous;
      debugPrint('[iOS widgets] privacy clear failed: ${error.runtimeType}');
    }));
  }

  void _publishWidgetTheme() =>
      IosWidgetService.setPalette(_themeController.activeSpec.colors);

  void _syncThemeFromPrefs() {
    _themeController.refreshFromPreferences(_prefs);
  }

  void _syncIdiomFromPrefs() {
    final before = AppUiIdiomResolver.current;
    AppUiIdiomResolver.setOverride(_prefs.get(UserPreferences.interfaceStyle));
    if (AppUiIdiomResolver.current != before && mounted) {
      setState(() {});
    }
  }

  void _syncSiriRemoteFromPrefs() {
    SiriRemoteGlide.instance.sensitivity = _prefs.get(
      UserPreferences.siriRemoteSwipeSensitivity,
    );
  }

  void _syncGlassFromPrefs() {
    final beforeTier = GlassSettings.tier;
    final beforePackage = GlassSettings.usePackageRenderer;
    GlassCapability.apply(_prefs.get(UserPreferences.glassQuality));
    if ((GlassSettings.tier != beforeTier ||
            GlassSettings.usePackageRenderer != beforePackage) &&
        mounted) {
      setState(() {});
    }
  }

  /// The settled quality persisted by [_onGlassQualityChanged] last session,
  /// or null to run the warm-up benchmark on a first launch.
  GlassQuality? _settledGlassInitialQuality() {
    switch (_prefs.get(UserPreferences.glassSettledQuality)) {
      case GlassSettledQuality.minimal:
        return GlassQuality.minimal;
      case GlassSettledQuality.standard:
        return GlassQuality.standard;
      case GlassSettledQuality.premium:
        return GlassQuality.premium;
      case GlassSettledQuality.unset:
        return null;
    }
  }

  void _onGlassQualityChanged(GlassQuality from, GlassQuality to) {
    GlassCapability.onAdaptiveQualityChanged(from, to);
    unawaited(
      _prefs.set(UserPreferences.glassSettledQuality, switch (to) {
        GlassQuality.minimal => GlassSettledQuality.minimal,
        GlassQuality.standard => GlassSettledQuality.standard,
        GlassQuality.premium => GlassSettledQuality.premium,
      }),
    );
    // GlassBackdrop reads GlassSettings.cheapBackdrop in build, so a
    // throttle step needs a shell rebuild to collapse or restore the bloom.
    if (mounted) setState(() {});
  }

  void _syncLocaleFromPrefs() {
    final next = _resolveLocale();
    if (next != _lastResolvedLocale) {
      _lastResolvedLocale = next;
      if (mounted) {
        setState(() {});
      }
    }
  }

  Locale? _resolveLocale() {
    final override = _prefs.get(UserPreferences.languageOverride);
    if (override == 'system') {
      return null;
    }
    for (final locale in AppLocalizations.supportedLocales) {
      if (locale.toLanguageTag() == override || locale.toString() == override) {
        return locale;
      }
    }
    return null;
  }

  @override
  void dispose() {
    _prefs.removeListener(_syncThemeFromPrefs);
    ThemeRegistry.changes.removeListener(_syncThemeFromPrefs);
    _prefs.removeListener(_syncLocaleFromPrefs);
    _prefs.removeListener(_syncIdiomFromPrefs);
    _prefs.removeListener(_syncGlassFromPrefs);
    _prefs.removeListener(_syncWidgetPrivacy);
    _prefs.removeListener(_syncSiriRemoteFromPrefs);
    _deepLinks.dispose();
    _themeController.removeListener(_publishWidgetTheme);
    _themeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      child: AppThemeScope(
        controller: _themeController,
        child: AnimatedBuilder(
          animation: _themeController,
          builder: (context, _) {
            return MaterialApp.router(
              onGenerateTitle: (context) =>
                  AppLocalizations.of(context).appTitle,
              theme: AppTheme.buildTheme(_themeController.activeSpec),
              routerConfig: appRouter,
              debugShowCheckedModeBanner: false,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              locale: _lastResolvedLocale,
              localeResolutionCallback: (locale, _) =>
                  resolveAppUiLocale(locale),
              builder: (context, child) {
                final l10n = AppLocalizations.of(context);
                CustomKeyboard.strings = KeyboardStrings(
                  space: l10n.keyboardSpace,
                  delete: l10n.delete,
                  search: l10n.search,
                  done: l10n.done,
                  holdForAccents: l10n.keyboardHoldForAccents,
                  close: l10n.keyboardClose,
                  nativeStyle: l10n.keyboardStyleNative,
                  classicStyle: l10n.keyboardStyleClassic,
                  glassStyle: l10n.keyboardStyleGlass,
                  dockedStyle: l10n.keyboardStyleDocked,
                );

                var path =
                    appRouter.routerDelegate.currentConfiguration.uri.path;
                try {
                  path = GoRouterState.of(context).uri.path;
                } catch (_) {}

                final hidePlayer =
                    path.startsWith('/player/') ||
                    path == '/live-tv/player' ||
                    Destinations.isSignedOutRoute(path);

                final overlay = Overlay(
                  initialEntries: [
                    OverlayEntry(
                      builder: (context) {
                        final Widget shell = Column(
                          children: [
                            Expanded(
                              child: Stack(
                                children: [
                                  _ConnectivityListener(
                                    child: child ?? const SizedBox.shrink(),
                                  ),
                                  const Align(
                                    alignment: Alignment.topCenter,
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        OfflineBanner(),
                                        AppUpdateBanner(),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (!hidePlayer)
                              const RepaintBoundary(child: CastMiniPlayer()),
                            if (!hidePlayer) const VideoMiniPlayer(),
                          ],
                        );
                        final glass = AppColorScheme.isGlass;
                        // The backdrop slot stays in the tree even when empty so
                        // toggling the glass theme only swaps this one child and
                        // never restructures the shell below it. Restructuring
                        // would tear down the navigator subtree and drop the
                        // screen the user is on (e.g. an open settings page).
                        Widget content = Stack(
                          fit: StackFit.expand,
                          children: [
                            Positioned.fill(
                              child: VideoMiniPlayerHoleClip(
                                child: glass
                                    ? GlassBackdrop(
                                        animated:
                                            GlassSettings.animatedBackdrop,
                                      )
                                    : const SizedBox.shrink(),
                              ),
                            ),
                            TimesUpFocusGuard(child: shell),
                            // Above the app, so nothing can be reached
                            // through it while the schedule is closed.
                            const TimesUpGate(),
                            // Above the Time's up screen too, which can stay up
                            // for hours on a TV that is kept awake.
                            if (PlatformDetection.isTV) const ScreensaverHost(),
                          ],
                        );
                        if (GlassSettings.usePackageRenderer) {
                          // Governs every package-rendered glass pane below.
                          // Benchmarks the device, throttles quality under
                          // GPU and thermal pressure, and recovers when it
                          // cools. The persisted settled quality skips the
                          // warm-up on repeat launches.
                          // ignore: experimental_member_use
                          content = GlassAdaptiveScope(
                            maxQuality: GlassCapability.adaptiveMaxQuality,
                            initialQuality: _settledGlassInitialQuality(),
                            onQualityChanged: _onGlassQualityChanged,
                            child: content,
                          );
                          // The package reads Increase Contrast as Reduce
                          // Transparency and swaps every pane for a whitened
                          // frost, which washes out light text on Moonfin's
                          // dark surfaces.
                          content = GlassAccessibilityScope(
                            reduceTransparency: false,
                            child: content,
                          );
                        }
                        // Has to sit inside MaterialApp for ScrollIntent to
                        // resolve, above the router so every route is covered,
                        // and inside the Overlay so dialogs and sheets share
                        // the same focus subtree.
                        return GamepadNavigationScope(
                          child: InputModeTracker(
                            child: _GlobalShortcutScope(
                              child: Material(
                                type: MaterialType.transparency,
                                child: CupertinoTheme(
                                  data: CupertinoThemeData(
                                    brightness: Brightness.dark,
                                    primaryColor: AppColorScheme.accent,
                                    scaffoldBackgroundColor:
                                        AppColorScheme.background,
                                  ),
                                  child: content,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                );

                final app = SelectorBuilder<(double, bool, double)>(
                  listenable: _prefs,
                  select: () => (
                    _prefs.get(UserPreferences.desktopUiScale).scaleFactor,
                    PlatformDetection.isTV,
                    ThemeRegistry.active.textScale,
                  ),
                  builder: (context, values) {
                    final (scale, isTv, pixelScale) = values;
                    final mainChild = isTv ? TvUiScale(child: overlay) : overlay;
                    final systemScale = MediaQuery.textScalerOf(
                      context,
                    ).scale(1.0);
                    return MediaQuery(
                      data: MediaQuery.of(context).copyWith(
                        textScaler: TextScaler.linear(
                          scale * systemScale * pixelScale,
                        ),
                      ),
                      child: mainChild,
                    );
                  },
                );
                return kIsWeb ? PlaybackTabTitle(child: app) : app;
              },
            );
          },
        ),
      ),
    );
  }
}

class _GlobalShortcutScope extends StatefulWidget {
  final Widget child;

  const _GlobalShortcutScope({required this.child});

  @override
  State<_GlobalShortcutScope> createState() => _GlobalShortcutScopeState();
}

class _GlobalShortcutScopeState extends State<_GlobalShortcutScope>
    with WindowListener, WidgetsBindingObserver {
  static const _maxRouteHistoryEntries = 200;
  static const _mouseThumbNavDebounce = Duration(milliseconds: 180);

  final FocusNode _focusNode = FocusNode(debugLabel: 'GlobalShortcutScope');
  final ScreensaverController _screensaverController =
      GetIt.instance<ScreensaverController>();
  // Not on web. The browser maps the thumb buttons to its own history, which
  // pops the router too, so handling them here as well moves back twice for a
  // single click.
  final bool _trackMouseThumbHistory = PlatformDetection.isDesktop;
  final List<String> _routeHistory = [];
  late final KeyEventCallback _hardwareKeyHandler;
  Timer? _geometrySaveTimer;
  // Windows answers isMaximized() from an uninitialized WINDOWPLACEMENT and
  // returns whatever was on the stack, so the state is tracked from the window
  // events instead, seeded with the state the window was restored into.
  bool _isMaximized = false;
  int _routeHistoryIndex = -1;
  DateTime? _lastMouseThumbNavAt;
  String? _pendingRouteHistoryLocation;
  bool _exitDialogShowing = false;
  bool _checkingLiveTvShortcut = false;

  /// Whether Home can take a Live TV shortcut now. Nothing focused (focus
  /// back at the root after a pop, or parked on this scope by a desktop mouse
  /// scroll) counts as Home. Focus in a dialog, popup or overlay sheet doesn't.
  bool _canTakeLiveTvShortcut() {
    if (!_isHomeRoute()) return false;
    // A sheet takes focus a couple of frames after it opens.
    if (OverlaySheetController.hasOpenSheet) return false;
    final focus = FocusManager.instance.primaryFocus;
    if (focus == null ||
        focus == FocusManager.instance.rootScope ||
        focus == _focusNode) {
      return true;
    }
    final focusContext = focus.context;
    final focusRoute = focusContext == null || !focusContext.mounted
        ? null
        : ModalRoute.of(focusContext);
    return focusRoute is PageRoute && focusRoute.isCurrent;
  }

  Future<void> _openLiveTvShortcut(LogicalKeyboardKey key) async {
    if (_checkingLiveTvShortcut) return;
    _checkingLiveTvShortcut = true;
    try {
      final client = GetIt.instance<MediaServerClient>();
      final response = await client.liveTvApi.getChannels(
        limit: 1,
        enableTotalRecordCount: true,
      );
      final items = response['Items'] as List?;
      final hasChannels =
          (response['TotalRecordCount'] as int? ?? 0) > 0 ||
          (items?.isNotEmpty ?? false);
      if (!mounted || !hasChannels || !_canTakeLiveTvShortcut()) return;
      appRouter.push(
        key == LogicalKeyboardKey.guide
            ? Destinations.liveTvGuide
            : Destinations.liveTvRecordings,
      );
    } catch (_) {
      // An unavailable or unauthorized Live TV service has no shortcut.
    } finally {
      _checkingLiveTvShortcut = false;
    }
  }

  @override
  void initState() {
    super.initState();
    globalShortcutFocusNode = _focusNode;
    _hardwareKeyHandler = _onHardwareKeyEvent;
    HardwareKeyboard.instance.addHandler(_hardwareKeyHandler);
    _screensaverController.visible.addListener(_onScreensaverVisibleChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _screensaverController.refreshWakeLock();
    });
    if (_trackMouseThumbHistory) {
      appRouter.routerDelegate.addListener(_onRouterStateChanged);
      _onRouterStateChanged();
    }
    WidgetsBinding.instance.addObserver(this);
    if (PlatformDetection.isAppleTV) AppleTvMenuHandoff.install(_menuLeavesApp);
    if (_restoresWindowFocus) FocusManager.instance.addListener(_rememberFocus);
    if (PlatformDetection.isDesktop) {
      final prefs = GetIt.instance<UserPreferences>();
      _isMaximized =
          prefs.get(UserPreferences.windowMaximized) &&
          !prefs.get(UserPreferences.windowFullscreen);
      windowManager.addListener(this);
      unawaited(windowManager.setPreventClose(true));
    }
  }

  String _currentRouteLocation() {
    return appRouter.routerDelegate.currentConfiguration.uri.toString();
  }

  void _onRouterStateChanged() {
    final location = _currentRouteLocation();
    if (_pendingRouteHistoryLocation != null) {
      final expected = _pendingRouteHistoryLocation!;
      _pendingRouteHistoryLocation = null;
      if (location == expected) {
        return;
      }
    }

    if (_routeHistoryIndex >= 0 &&
        _routeHistoryIndex < _routeHistory.length &&
        _routeHistory[_routeHistoryIndex] == location) {
      return;
    }

    if (_routeHistory.isEmpty) {
      _routeHistory.add(location);
      _routeHistoryIndex = 0;
      return;
    }

    final previousIndex = _routeHistoryIndex - 1;
    if (previousIndex >= 0 && _routeHistory[previousIndex] == location) {
      _routeHistoryIndex = previousIndex;
      return;
    }

    final nextIndex = _routeHistoryIndex + 1;
    if (nextIndex < _routeHistory.length &&
        _routeHistory[nextIndex] == location) {
      _routeHistoryIndex = nextIndex;
      return;
    }

    if (_routeHistoryIndex < _routeHistory.length - 1) {
      _routeHistory.removeRange(_routeHistoryIndex + 1, _routeHistory.length);
    }

    _routeHistory.add(location);
    _routeHistoryIndex = _routeHistory.length - 1;
    if (_routeHistory.length > _maxRouteHistoryEntries) {
      final overflow = _routeHistory.length - _maxRouteHistoryEntries;
      _routeHistory.removeRange(0, overflow);
      _routeHistoryIndex -= overflow;
    }
  }

  bool _canRouteHistoryForward() {
    return _routeHistoryIndex >= 0 &&
        _routeHistoryIndex < _routeHistory.length - 1;
  }

  void _navigateRouteHistory(int delta) {
    final next = _routeHistoryIndex + delta;
    if (next < 0 || next >= _routeHistory.length) {
      return;
    }
    _routeHistoryIndex = next;
    final target = _routeHistory[next];
    _pendingRouteHistoryLocation = target;
    appRouter.go(target);
  }

  bool _hasPagelessRouteOnTop(NavigatorState navigatorState) {
    var hasPagelessRouteOnTop = false;
    navigatorState.popUntil((route) {
      hasPagelessRouteOnTop = route.settings is! Page;
      return true;
    });
    return hasPagelessRouteOnTop;
  }

  bool _handleMouseBackNavigation() {
    if (TimesUpGate.isShowing()) return true;
    if (_isPlayerRoute()) {
      return false;
    }

    if (OverlaySheetController.closeTopSheet()) {
      return true;
    }

    final navigatorState = appRouter.routerDelegate.navigatorKey.currentState;
    if (navigatorState != null && _hasPagelessRouteOnTop(navigatorState)) {
      unawaited(navigatorState.maybePop());
      return true;
    }

    if (appRouter.canPop()) {
      appRouter.pop();
      return true;
    }

    if (_leaveStacklessPage()) return true;

    if (!_exitDialogShowing) {
      _exitDialogShowing = true;
      unawaited(_showExitConfirmation());
      return true;
    }

    return false;
  }

  /// The admin area's group tabs, a kids ask and a page a link opened replace
  /// the router's stack, so they have nothing under them. Back there goes home
  /// instead of offering to close the app.
  bool _isStacklessPage() {
    final path = appRouter.routerDelegate.currentConfiguration.uri.path;
    return path.startsWith(Destinations.admin) ||
        path.startsWith('/kids-ask/') ||
        path == linkedStacklessPath;
  }

  bool _leaveStacklessPage() {
    if (!_isStacklessPage()) return false;
    appRouter.go(Destinations.home);
    return true;
  }

  bool _handleMouseForwardNavigation() {
    if (_isPlayerRoute()) {
      return false;
    }

    if (_canRouteHistoryForward()) {
      _navigateRouteHistory(1);
      return true;
    }

    return false;
  }

  bool _canHandleMouseThumbNavigation() {
    if (_pendingRouteHistoryLocation != null) {
      return false;
    }

    final now = DateTime.now();
    if (_lastMouseThumbNavAt != null &&
        now.difference(_lastMouseThumbNavAt!) < _mouseThumbNavDebounce) {
      return false;
    }

    _lastMouseThumbNavAt = now;
    return true;
  }

  void _onPointerDown(PointerDownEvent event) {
    if (PlatformDetection.isTV) {
      _screensaverController.notifyInteraction();
    }
    if (!_trackMouseThumbHistory) {
      return;
    }

    final isBackPressed = (event.buttons & kBackMouseButton) != 0;
    final isForwardPressed = (event.buttons & kForwardMouseButton) != 0;
    if (isBackPressed == isForwardPressed) {
      return;
    }
    if (!_canHandleMouseThumbNavigation()) {
      return;
    }

    if (isBackPressed) {
      _handleMouseBackNavigation();
      return;
    }
    if (isForwardPressed) {
      _handleMouseForwardNavigation();
      return;
    }
  }

  /// Whether Back would leave the app, whether Menu arrives as popRoute or as
  /// a key. A pending [DialogBackSuppressor] mark doesn't count.
  bool _menuLeavesApp() {
    const popRoute = BackPress.popRoute();
    const menuKey = BackPress.key();
    return nextBackStep(_backState(popRoute, countSuppressor: false), popRoute) ==
            BackStep.leaveApp &&
        nextBackStep(_backState(menuKey), menuKey) == BackStep.leaveApp;
  }

  BackState _backState(BackPress press, {bool countSuppressor = true}) {
    final navigatorState = appRouter.routerDelegate.navigatorKey.currentState;
    final focus = FocusManager.instance.primaryFocus;
    final popup =
        press.isKey ? openPopupFor(focus: focus, root: navigatorState) : null;
    final editingText = press.isKey && _isEditingText();
    return BackState(
      isTV: PlatformDetection.isTV,
      screensaverVisible: _screensaverController.visible.value,
      timesUp: TimesUpGate.isShowing(),
      suppressorPending: countSuppressor && DialogBackSuppressor.hasPending,
      editingText: editingText,
      keyboardOpen: CustomTVTextField.hasOpenKeyboard,
      phoneKeyboardInset: press.fromRemote &&
          editingText &&
          View.of(context).viewInsets.bottom > 0,
      sheetOpen: OverlaySheetController.hasOpenSheet,
      hasInterceptors: InlineBackInterceptor.wouldHandleBack,
      playerRoute: _isPlayerRoute(),
      routeReadsBackKey: _routeReadsBackKey(),
      hasNavigator: navigatorState != null,
      pagelessOnTop: !press.isKey &&
          navigatorState != null &&
          _hasPagelessRouteOnTop(navigatorState),
      popupOpen: popup != null,
      focusInsidePopup: popup != null && focusIsInside(focus, popup.route),
      canPop: appRouter.canPop(),
      stackless: _isStacklessPage(),
      exitDialogShowing: _exitDialogShowing,
    );
  }

  /// What Back does next from here. Most steps close something in place
  /// rather than pop a route.
  BackStep _nextRoutePopAction(BackPress press) =>
      nextBackStep(_backState(press), press);

  /// Takes [step] and returns whether it consumed Back.
  bool _runRoutePopAction(BackStep step, BackPress press) {
    switch (step) {
      case BackStep.dismissScreensaver:
        _screensaverController.dismissIfVisible();
        return true;
      case BackStep.swallow:
        return true;
      case BackStep.consumeSuppressedPop:
        DialogBackSuppressor.consume();
        return true;
      case BackStep.passThrough:
        return false;
      case BackStep.closeKeyboard:
        CustomTVTextField.closeTopKeyboard();
        if (press.androidGoBack) DialogBackSuppressor.markDismissed();
        return true;
      case BackStep.unfocusPhoneKeyboard:
        FocusManager.instance.primaryFocus?.unfocus();
        return true;
      case BackStep.closeSheet:
        OverlaySheetController.closeTopSheet();
        return true;
      case BackStep.runInterceptors:
        if (InlineBackInterceptor.handleBack()) {
          if (press.androidGoBack) DialogBackSuppressor.markDismissed();
          return true;
        }
        final next =
            nextBackStep(_backState(press), press, skipInterceptors: true);
        return _runRoutePopAction(next, press);
      case BackStep.popPageless:
        final navigatorState =
            appRouter.routerDelegate.navigatorKey.currentState;
        if (navigatorState != null) unawaited(navigatorState.maybePop());
        return true;
      case BackStep.popPopup:
        final popup = openPopupFor(
          focus: FocusManager.instance.primaryFocus,
          root: appRouter.routerDelegate.navigatorKey.currentState,
        );
        if (popup != null) unawaited(popup.navigator.maybePop());
        if (press.androidGoBack) DialogBackSuppressor.markDismissed();
        return true;
      case BackStep.schedulePop:
        scheduleRoutePop(appRouter, isMounted: () => mounted);
        return true;
      case BackStep.leaveStacklessPage:
        appRouter.go(Destinations.home);
        return true;
      case BackStep.leaveApp:
        // A Menu press that beat the handoff to tvOS; the next one leaves.
        if (PlatformDetection.isAppleTV &&
            AppleTvMenuHandoff.available &&
            _menuLeavesApp()) {
          return true;
        }
        _exitDialogShowing = true;
        unawaited(_showExitConfirmation());
        return true;
    }
  }

  @override
  Future<bool> didPopRoute() async {
    const press = BackPress.popRoute();
    return _runRoutePopAction(_nextRoutePopAction(press), press);
  }

  /// A player is pushed over whichever tab launched it, so the router's uri
  /// stays on that tab. Only the match list names what is actually on screen.
  String _currentRoutePath() {
    final matches = appRouter.routerDelegate.currentConfiguration.matches;
    if (matches.isEmpty) return '';
    return matches.last.matchedLocation;
  }

  bool _isPlayerRoute() => Destinations.isPlayerRoute(_currentRoutePath());

  bool _routeReadsBackKey() =>
      Destinations.routeReadsBackKey(_currentRoutePath());

  bool _isHomeRoute() => _currentRoutePath() == Destinations.home;

  bool _shortcutsDialogOpen = false;

  /// The shortcut list for wherever the user is. Pressing the key again
  /// closes it rather than stacking another. The book reader sits under the
  /// player path, so it is checked first.
  void _showKeyboardShortcuts() {
    final navContext = appRouter.routerDelegate.navigatorKey.currentContext;
    if (navContext == null || !navContext.mounted) return;
    if (_shortcutsDialogOpen) {
      Navigator.of(navContext, rootNavigator: true).pop();
      return;
    }
    final KeyboardShortcutContext shownIn;
    if (_currentRoutePath().startsWith('/player/book/')) {
      shownIn = KeyboardShortcutContext.reader;
    } else if (_isPlayerRoute()) {
      shownIn = KeyboardShortcutContext.player;
    } else {
      shownIn = KeyboardShortcutContext.browse;
    }
    _shortcutsDialogOpen = true;
    unawaited(
      showKeyboardShortcutsDialog(
        navContext,
        shownIn: shownIn,
      ).whenComplete(() => _shortcutsDialogOpen = false),
    );
  }

  bool _isEditingText() {
    final focusContext = FocusManager.instance.primaryFocus?.context;
    if (focusContext == null) return false;
    if (focusContext.findAncestorWidgetOfExactType<EditableText>() != null) {
      return true;
    }
    if (CustomTVTextField.isKeyboardVisibleNotifier.value) {
      return true;
    }
    return false;
  }

  bool _canTakeNavbarControllerShortcut() {
    if (_isPlayerRoute()) return false;
    if (TimesUpGate.isShowing() || _exitDialogShowing) return false;
    if (SettingsPanel.isOpenNotifier.value) return false;
    if (OverlaySheetController.hasOpenSheet) return false;
    if (CustomTVTextField.hasOpenKeyboard) return false;
    final navigatorState = appRouter.routerDelegate.navigatorKey.currentState;
    final popup = openPopupFor(
      focus: FocusManager.instance.primaryFocus,
      root: navigatorState,
    );
    if (popup != null) return false;
    return true;
  }

  bool _onHardwareKeyEvent(KeyEvent event) {
    // This runs before anything can mark the press, so it only clears a mark
    // an earlier press left behind.
    if (event is KeyDownEvent && event.logicalKey.isBackKey) {
      DialogBackSuppressor.newBackPress();
    }
    if (PlatformDetection.isTV &&
        _screensaverController.handleKeyEvent(event)) {
      return true;
    }
    if (event is! KeyDownEvent) {
      return false;
    }

    final key = event.logicalKey;
    if (_canTakeNavbarControllerShortcut()) {
      if (key.isLeftBumper && NavigationLayout.stepBottomTab(-1)) {
        return true;
      }
      if (key.isRightBumper && NavigationLayout.stepBottomTab(1)) {
        return true;
      }
      if ((key.isSelectButton || key.isStartButton) &&
          NavigationLayout.toggleNavbarFocus()) {
        return true;
      }
    }
    if ((key == LogicalKeyboardKey.guide || key.isRecordingsKey) &&
        _canTakeLiveTvShortcut()) {
      unawaited(_openLiveTvShortcut(key));
      return true;
    }
    final keys = HardwareKeyboard.instance.logicalKeysPressed;
    final ctrlPressed =
        keys.contains(LogicalKeyboardKey.controlLeft) ||
        keys.contains(LogicalKeyboardKey.controlRight);

    if (key.isBackKey) {
      final press = BackPress.key(
        isBackspace: key == LogicalKeyboardKey.backspace,
        fromRemote: GamepadKeySynthesizer.isRemote(event.physicalKey),
        androidGoBack:
            PlatformDetection.isAndroid && key == LogicalKeyboardKey.goBack,
      );
      return _runRoutePopAction(_nextRoutePopAction(press), press);
    }

    // ? and F1 list the keyboard shortcuts on every screen, trimmed to the
    // ones that work where the user is. ? is a character, so a text field
    // keeps it. F1 isn't, so it still opens the list there.
    if (!PlatformDetection.isTV &&
        isShowShortcutsKey(key) &&
        (key == LogicalKeyboardKey.f1 || !_isEditingText())) {
      _showKeyboardShortcuts();
      return true;
    }

    final altPressed = keys.contains(LogicalKeyboardKey.altLeft) ||
        keys.contains(LogicalKeyboardKey.altRight);

    if (PlatformDetection.useDesktopUi &&
        (key == LogicalKeyboardKey.f11 || (key == LogicalKeyboardKey.enter && altPressed))) {
      unawaited(FullscreenHelper.toggle());
      return true;
    }

    if (PlatformDetection.isDesktop &&
        ctrlPressed &&
        key == LogicalKeyboardKey.keyQ) {
      unawaited(windowManager.close());
      return true;
    }

    return false;
  }

  Future<void> _showExitConfirmation() async {
    try {
      final shouldConfirm =
          GetIt.instance<UserPreferences>().shouldConfirmExit;
      if (!shouldConfirm) {
        await AppExit.closeApp();
        return;
      }
      final navContext = appRouter.routerDelegate.navigatorKey.currentContext;
      if (navContext == null || !navContext.mounted) {
        return;
      }
      await showExitConfirmationDialog(navContext);
    } catch (_) {
    } finally {
      _exitDialogShowing = false;
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _screensaverController.activityPaused =
        ScreensaverController.pausesActivity(state);
    _maybePausePlaybackForBackground(state);
    if (_restoresWindowFocus) _carryFocusAcrossWindowSwitch(state);
  }

  // The view can park focus on the root as the window loses it, before the app
  // turns inactive, and then Flutter has nothing to hand back. A half-typed
  // field stops taking keys and Backspace acts as Back.
  static final bool _restoresWindowFocus =
      PlatformDetection.isWeb || PlatformDetection.isDesktop;
  FocusNode? _lastFocus;
  FocusNode? _focusBeforeSwitch;

  void _rememberFocus() {
    final primary = FocusManager.instance.primaryFocus;
    if (primary != null && primary is! FocusScopeNode) _lastFocus = primary;
  }

  void _carryFocusAcrossWindowSwitch(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) {
      _focusBeforeSwitch ??= _lastFocus;
      return;
    }
    final node = _focusBeforeSwitch;
    _focusBeforeSwitch = null;
    if (node == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (FocusManager.instance.primaryFocus is! FocusScopeNode) return;
      if (node.context?.mounted == true && node.canRequestFocus) {
        node.requestFocus();
      }
    });
  }

  void _maybePausePlaybackForBackground(AppLifecycleState state) {
    if (!PlatformDetection.isTV) return;
    final isBackground =
        state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden ||
        state == AppLifecycleState.detached;
    if (!isBackground) return;

    if (GetIt.instance.isRegistered<PlaybackManager>()) {
      final manager = GetIt.instance<PlaybackManager>();
      final item = manager.queueService.currentItem;
      bool isAudio = false;
      if (item is AggregatedItem) {
        isAudio = item.isAudioLike;
      } else if (item is String) {
        try {
          final meta = manager.currentOfflineMetadata;
          if (meta != null) {
            final type = meta['Type']?.toString();
            final mediaType = meta['MediaType']?.toString();
            isAudio =
                type == 'Audio' || type == 'AudioBook' || mediaType == 'Audio';
          }
        } catch (_) {}
      }
      if (isAudio) return;
    }

    if (!GetIt.instance.isRegistered<PlaybackArbiter>()) return;
    final arbiter = GetIt.instance<PlaybackArbiter>();
    if (arbiter.pipActive) return;
    if (GetIt.instance.isRegistered<CastService>() &&
        GetIt.instance<CastService>().activeKind != null) {
      return;
    }
    unawaited(arbiter.pauseForBackground());
  }

  @override
  void dispose() {
    _geometrySaveTimer?.cancel();
    if (PlatformDetection.isDesktop) {
      windowManager.removeListener(this);
    }
    if (_trackMouseThumbHistory) {
      appRouter.routerDelegate.removeListener(_onRouterStateChanged);
    }
    WidgetsBinding.instance.removeObserver(this);
    FocusManager.instance.removeListener(_rememberFocus);
    HardwareKeyboard.instance.removeHandler(_hardwareKeyHandler);
    _screensaverController.visible.removeListener(_onScreensaverVisibleChanged);
    _focusNode.dispose();
    super.dispose();
  }

  // When the screensaver comes up, silence the theme song playing under it.
  void _onScreensaverVisibleChanged() {
    if (_screensaverController.visible.value) {
      GetIt.instance<ThemeMusicService>().forceStop();
    }
  }

  Future<void> _saveWindowGeometry() async {
    try {
      final prefs = GetIt.instance<UserPreferences>();
      final isFullScreen = await windowManager.isFullScreen();
      await prefs.set(UserPreferences.windowFullscreen, isFullScreen);
      await prefs.set(UserPreferences.windowMaximized, _isMaximized);
      // Keep the last windowed bounds. Neither state reports the size the
      // window would return to, so saving either would lose the real one.
      if (isFullScreen || _isMaximized) return;
      final size = await windowManager.getSize();
      final pos = await windowManager.getPosition();
      await prefs.set(UserPreferences.windowWidth, size.width);
      await prefs.set(UserPreferences.windowHeight, size.height);
      await prefs.set(UserPreferences.windowX, pos.dx);
      await prefs.set(UserPreferences.windowY, pos.dy);
    } catch (_) {}
  }

  void _scheduleSaveGeometry() {
    _geometrySaveTimer?.cancel();
    _geometrySaveTimer = Timer(const Duration(milliseconds: 500), () {
      _saveWindowGeometry();
    });
  }

  @override
  void onWindowEvent(String eventName) {
    _isMaximized = FullscreenHelper.maximizedAfterWindowEvent(
      eventName,
      _isMaximized,
    );
    if (eventName == 'move' ||
        eventName == 'resize' ||
        eventName == 'moved' ||
        eventName == 'resized' ||
        eventName == 'maximize' ||
        eventName == 'unmaximize' ||
        eventName == 'enter-full-screen' ||
        eventName == 'leave-full-screen') {
      _scheduleSaveGeometry();
    }
  }

  @override
  void onWindowClose() {
    unawaited(_handleWindowClose());
  }

  Future<void> _handleWindowClose() async {
    _geometrySaveTimer?.cancel();
    // Read the window bounds before hiding so the saved geometry stays correct
    // on platforms where a hidden window reports stale size or position.
    await _saveWindowGeometry();
    // Hide right away so the window disappears instantly while the slower
    // database and preference teardown finishes.
    try {
      await windowManager.hide();
    } catch (_) {}
    // A stuck teardown shouldn't keep the hidden window and its process alive.
    try {
      await AppExit.prepareForExit().timeout(const Duration(seconds: 5));
    } catch (_) {}
    await windowManager.destroy();
  }

  // Cmd+Q on macOS quits without closing the window, so it never reaches
  // onWindowClose and needs the same teardown here.
  @override
  Future<AppExitResponse> didRequestAppExit() async {
    if (PlatformDetection.isDesktop) {
      try {
        await AppExit.prepareForExit().timeout(const Duration(seconds: 5));
      } catch (_) {}
    }
    return AppExitResponse.exit;
  }

  @override
  void onWindowFocus() {
    if (_isPlayerRoute()) return;
    if (_isHomeRoute()) return;
    if (FocusManager.instance.primaryFocus == null && !_focusNode.hasFocus) {
      _focusNode.requestFocus();
    }
  }

  KeyEventResult _onKeyEvent(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }

    final key = event.logicalKey;
    final keys = HardwareKeyboard.instance.logicalKeysPressed;
    final altPressed = keys.contains(LogicalKeyboardKey.altLeft) ||
        keys.contains(LogicalKeyboardKey.altRight);

    if ((key == LogicalKeyboardKey.enter ||
            key == LogicalKeyboardKey.select ||
            key == LogicalKeyboardKey.gameButtonA) &&
        !altPressed) {
      return activateFocusedTarget(context);
    }

    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: _onPointerDown,
      child: Focus(
        autofocus: !kIsWeb,
        focusNode: _focusNode,
        onKeyEvent: _onKeyEvent,
        child: widget.child,
      ),
    );
  }
}

class _ConnectivityListener extends ConsumerStatefulWidget {
  final Widget child;
  const _ConnectivityListener({required this.child});

  @override
  ConsumerState<_ConnectivityListener> createState() =>
      _ConnectivityListenerState();
}

class _ConnectivityListenerState extends ConsumerState<_ConnectivityListener>
    with WidgetsBindingObserver {
  bool? _wasOnline;
  bool? _wasServerReachable;
  bool _wasHidden = false;
  bool _serverMessagesCheckScheduled = false;
  bool _serverMessagesPopupOpen = false;
  StreamSubscription<SyncPlayUiEvent>? _syncPlayEventsSub;
  StreamSubscription<String>? _downloadErrorSub;
  StreamSubscription<ChatThread>? _chatMessageSub;
  StreamSubscription<AchievementUnlocks>? _unlockSub;
  StreamSubscription<SeerrNotificationEvent>? _seerrNotificationSub;
  StreamSubscription<MoonbaseRoomSummary>? _partyAlertSub;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    if (GetIt.instance.isRegistered<WatchPartyRoomsService>()) {
      _partyAlertSub = GetIt.instance<WatchPartyRoomsService>().alerts.listen(
        _handlePartyAlert,
      );
    }
    ref.read(syncPlayRuntimeCoordinatorProvider);
    final manager = ref.read(syncPlayManagerProvider);
    _syncPlayEventsSub = manager.uiEvents.listen(_handleSyncPlayEvent);
    if (GetIt.instance.isRegistered<PluginSyncService>() &&
        GetIt.instance.isRegistered<SeerrNotificationService>()) {
      final notificationService = GetIt.instance<SeerrNotificationService>();
      _seerrNotificationSub = GetIt.instance<PluginSyncService>()
          .seerrNotifications
          .listen(
            (event) => notificationService.show(
              event.title,
              event.body,
              event.route,
              requestId: event.requestId,
              isRequest: event.isRequest,
              category: event.category,
            ),
          );
    }
    if (GetIt.instance.isRegistered<ServerMessagesService>()) {
      GetIt.instance<ServerMessagesService>().addListener(
        _handleServerMessagesChanged,
      );
      // Messages that arrive before home is showing wait for it.
      appRouter.routerDelegate.addListener(_handleServerMessagesChanged);
      // And those that arrive while the time's up screen covers the app wait
      // for access to come back.
      if (GetIt.instance.isRegistered<AccessScheduleService>()) {
        GetIt.instance<AccessScheduleService>().addListener(
          _handleServerMessagesChanged,
        );
      }
    }
    if (GetIt.instance.isRegistered<DownloadService>()) {
      _downloadErrorSub = GetIt.instance<DownloadService>().errors.listen(
        _handleDownloadError,
      );
    }
    if (GetIt.instance.isRegistered<AchievementsService>()) {
      final achievements = GetIt.instance<AchievementsService>();
      _chatMessageSub = achievements.incomingMessages.listen(
        _handleIncomingChat,
      );
      _unlockSub = achievements.unlocks.listen(_handleUnlocks);
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _syncPlayEventsSub?.cancel();
    _downloadErrorSub?.cancel();
    _chatMessageSub?.cancel();
    _unlockSub?.cancel();
    _seerrNotificationSub?.cancel();
    _partyAlertSub?.cancel();
    if (GetIt.instance.isRegistered<ServerMessagesService>()) {
      GetIt.instance<ServerMessagesService>().removeListener(
        _handleServerMessagesChanged,
      );
      appRouter.routerDelegate.removeListener(_handleServerMessagesChanged);
      if (GetIt.instance.isRegistered<AccessScheduleService>()) {
        GetIt.instance<AccessScheduleService>().removeListener(
          _handleServerMessagesChanged,
        );
      }
    }
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final coordinator = ref.read(syncPlayRuntimeCoordinatorProvider);
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      _wasHidden = true;
      coordinator.appDidEnterBackground();
      _backgroundAwareSession?.onAppBackgrounded();
    } else if (state == AppLifecycleState.resumed) {
      coordinator.appDidBecomeActive();
      RetroArtworkDataSourceFactory.notifyAppResumed();
      _backgroundAwareSession?.onAppResumed();
      if (GetIt.instance.isRegistered<ConnectivityService>()) {
        GetIt.instance<ConnectivityService>().onAppResumed();
      }
      if (GetIt.instance.isRegistered<RemoveWatchedService>()) {
        unawaited(
          GetIt.instance<RemoveWatchedService>().runForSignedInServer(),
        );
      }
      // Desktop also resumes whenever its window gets focus back.
      if (_wasHidden) {
        _wasHidden = false;
        _pullLatestSettings();
      }
    }
  }

  void _pullLatestSettings() {
    final getIt = GetIt.instance;
    if (!getIt.isRegistered<PluginSyncService>() ||
        !getIt.isRegistered<MediaServerClient>()) {
      return;
    }
    unawaited(
      getIt<PluginSyncService>().pullLatestSettings(getIt<MediaServerClient>()),
    );
  }

  /// The session that drops its server websocket while backgrounded and idle.
  /// Mobile only, because desktop and TV stay foreground-like and need to keep
  /// answering remote control commands.
  SessionRepository? get _backgroundAwareSession {
    if (!PlatformDetection.isMobile) return null;
    if (!GetIt.instance.isRegistered<SessionRepository>()) return null;
    return GetIt.instance<SessionRepository>();
  }

  void _handleSyncPlayEvent(SyncPlayUiEvent event) {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    switch (event) {
      case SyncPlayUserJoinedEvent(:final userName):
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.syncPlayUserJoinedGroup(userName)),
            duration: const Duration(seconds: 3),
          ),
        );
      case SyncPlayUserLeftEvent(:final userName):
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.syncPlayUserLeftGroup(userName)),
            duration: const Duration(seconds: 3),
          ),
        );
      case SyncPlayLibraryAccessDeniedEvent():
        final navContext =
            appRouter.routerDelegate.navigatorKey.currentContext ?? context;
        showDialog<void>(
          context: navContext,
          builder: (ctx) => AlertDialog(
            icon: const Icon(Icons.lock_outline_rounded),
            title: Text(l10n.syncPlayAccessDeniedTitle),
            content: Text(l10n.syncPlayAccessDeniedMessage),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: Text(l10n.ok),
              ),
            ],
          ),
        );
    }
  }

  void _handleDownloadError(String message) {
    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    messenger.showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 5),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  bool _onPlayerRoute() {
    final matches = appRouter.routerDelegate.currentConfiguration.matches;
    final path = matches.isEmpty ? '' : matches.last.matchedLocation;
    return Destinations.isPlayerRoute(path);
  }

  /// Party alerts: a TV banner that never takes focus and stays 8 seconds,
  /// with the room first in the Home row, a toast with Join and Not now on
  /// desktop, and a banner to tap on a phone.
  void _handlePartyAlert(MoonbaseRoomSummary room) {
    final navContext = _navigatorContext();
    if (navContext == null) return;
    final l10n = AppLocalizations.of(navContext);
    final title = l10n.watchPartyStartedBy(room.hostName);
    final body = room.isPlaying
        ? '${watchPartyRoomTitle(l10n, room)} · '
              '${l10n.watchPartyWatchingCount(room.memberCount)}'
        : l10n.watchPartyInLobbyCount(
            watchPartyRoomTitle(l10n, room),
            room.memberCount,
          );
    void join() {
      final context = _navigatorContext();
      if (context != null) unawaited(joinListedRoom(context, room));
    }

    if (PlatformDetection.useLeanbackUi) {
      FloatingNotification.show(
        navContext,
        title,
        '$body\n${l10n.watchPartyFirstOnHome}',
        null,
        icon: Icons.groups_rounded,
        duration: const Duration(seconds: 8),
      );
    } else if (PlatformDetection.isDesktop) {
      FloatingNotification.show(
        navContext,
        title,
        body,
        null,
        icon: Icons.groups_rounded,
        actions: [(l10n.notNow, () {}), (l10n.syncPlayJoin, join)],
      );
    } else {
      FloatingNotification.show(
        navContext,
        title,
        body,
        join,
        icon: Icons.groups_rounded,
      );
    }
  }

  /// A banner for a chat message from a friend. Tapping it opens the chat.
  void _handleIncomingChat(ChatThread thread) {
    if (GetIt.instance<UserPreferences>().get(
          UserPreferences.muteChatBannersDuringPlayback,
        ) &&
        _onPlayerRoute()) {
      return;
    }
    final navContext = _navigatorContext();
    if (navContext == null) return;
    final l10n = AppLocalizations.of(navContext);
    FloatingNotification.show(
      navContext,
      l10n.chatNewMessageFrom(thread.name),
      thread.lastIsPhoto ? l10n.chatPhoto : thread.lastMessage,
      () => SettingsPanel.open(navContext, FriendChatScreen.forThread(thread)),
    );
  }

  /// Banners for badges the user just unlocked. The plugin's grouping setting
  /// decides between one banner for the lot and one each, shown in turn so
  /// they don't stack. Tapping one opens the achievements.
  void _handleUnlocks(AchievementUnlocks unlocks) {
    if (unlocks.muteDuringPlayback && _onPlayerRoute()) return;
    final navContext = _navigatorContext();
    if (navContext == null) return;
    final l10n = AppLocalizations.of(navContext);
    final badges = unlocks.badges;

    void show(String title, String body, IconData icon) {
      final context = _navigatorContext();
      if (context == null) return;
      FloatingNotification.show(
        context,
        title,
        body,
        () => SettingsPanel.open(context, const AchievementsScreen()),
        icon: icon,
      );
    }

    if (unlocks.grouped && badges.length > 1) {
      final top = badges.reduce((a, b) => b.score > a.score ? b : a);
      final names = badges.take(3).map((b) => b.title).join(', ');
      show(
        l10n.achievementsUnlockedCount(badges.length),
        badges.length > 3
            ? '$names ${l10n.achievementsUnlockedMore(badges.length - 3)}'
            : names,
        achievementIcon(top.icon),
      );
      return;
    }
    for (var i = 0; i < badges.length; i++) {
      final badge = badges[i];
      Future<void>.delayed(
        FloatingNotification.displayDuration * i,
        () => show(
          l10n.achievementsUnlockedNotification,
          badge.title,
          achievementIcon(badge.icon),
        ),
      );
    }
  }

  BuildContext? _navigatorContext() {
    if (!mounted) return null;
    final navContext =
        appRouter.routerDelegate.navigatorKey.currentContext ?? context;
    return navContext.mounted ? navContext : null;
  }

  /// Opens the messages window for messages the admin marked as "open the
  /// window". Nothing else opens on its own.
  ///
  /// Runs when the messages change, when the route changes and when access
  /// comes back after the time's up screen. The messages count as read only
  /// once the user closes the window. When the page under it is replaced
  /// instead, as on the way home from sign-in or when a link opens another
  /// page, the window goes with it unread and opens again on the new page.
  ///
  /// It also waits while the startup, login or setup screen is up, since those
  /// are replaced on the way home anyway, and it doesn't open over playback or
  /// under the time's up screen, where nobody would see it.
  void _handleServerMessagesChanged() {
    if (_serverMessagesCheckScheduled) return;
    _serverMessagesCheckScheduled = true;
    // After the next frame, so a route change has finished building first.
    // Opened in the middle of one, the window would sit on the outgoing page.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _serverMessagesCheckScheduled = false;
      _openPendingServerMessages();
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  void _openPendingServerMessages() {
    if (_serverMessagesPopupOpen || !mounted) return;
    final service = GetIt.instance<ServerMessagesService>();
    if (service.pendingPopups.isEmpty) return;

    // The match list, not the uri, which stays on the page underneath while
    // the player is pushed over it.
    final matches = appRouter.routerDelegate.currentConfiguration.matches;
    final path = matches.isEmpty ? '' : matches.last.matchedLocation;
    if (path.isEmpty ||
        Destinations.isSignedOutRoute(path) ||
        path == Destinations.setup ||
        path == Destinations.embyConnect ||
        path == Destinations.plexSignIn ||
        path == Destinations.webDiagnostics ||
        Destinations.isPlayerRoute(path) ||
        TimesUpGate.isShowing()) {
      return;
    }

    // Opened from the messages button, the window already lists them.
    if (isServerMessagesDialogOpen) {
      service.markPopupsRead();
      return;
    }

    final navContext = _navigatorContext();
    if (navContext == null) return;

    _serverMessagesPopupOpen = true;
    showServerMessagesDialog(
      navContext,
      onClosed: service.markPopupsRead,
    ).whenComplete(() {
      _serverMessagesPopupOpen = false;
      // Closed by the user, nothing is left to open. Gone with its page, the
      // messages are still unread and open again over the page now showing.
      if (mounted) _handleServerMessagesChanged();
    });
  }

  /// Fires whenever server reachability flips (either way) so home swaps
  /// between live rows and offline downloaded-only rows automatically.
  void _handleServerReachabilityChanged() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      homeRefreshBus.requestNowOrAfterNavigation();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isOnline = ref.watch(isOnlineProvider);
    final serverReachable = ref.watch(activeServerReachableProvider);

    if (_wasServerReachable != null && _wasServerReachable != serverReachable) {
      _handleServerReachabilityChanged();
    }
    _wasServerReachable = serverReachable;

    if (_wasOnline != null && _wasOnline != isOnline) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              isOnline
                  ? 'Back online. Syncing progress...'
                  : 'You are offline.',
            ),
            duration: const Duration(seconds: 3),
          ),
        );
      });
    }
    _wasOnline = isOnline;

    return widget.child;
  }
}
