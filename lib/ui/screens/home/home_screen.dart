import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:collection/collection.dart';
import 'package:flutter/gestures.dart';

import 'package:flutter/foundation.dart'
    show kIsWeb, listEquals, visibleForTesting;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin/util/language_matching.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:moonfin_native_video/moonfin_native_video.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart' hide ImageType;
import 'package:window_manager/window_manager.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/models/aggregated_library.dart';
import '../../../data/models/home_row.dart';
import '../../../data/repositories/mdblist_repository.dart';
import '../../../data/repositories/seerr_repository.dart';
import '../../../data/repositories/tmdb_repository.dart';
import '../../../data/repositories/user_views_repository.dart';
import '../../widgets/seerr/seerr_shortcuts.dart';
import '../../widgets/modern_row.dart';
import '../../../data/services/theme_music_service.dart';
import '../../../data/services/media_server_client_factory.dart';
import '../../../data/services/plugin_sync_service.dart';
import '../../../data/services/row_data_source.dart';
import '../../../data/services/user_data_sync.dart';
import '../../../data/services/youtube_stream_resolver.dart';
import '../../../data/services/connectivity_service.dart';
import '../../../data/services/log_service.dart';
import '../../../data/utils/media_type_badges.dart';
import '../../../l10n/app_localizations.dart';
import '../../../playback/appletv_preview_player.dart';
import '../../../playback/inline_preview_engine.dart';
import '../../../playback/media3_player_backend.dart';
import '../../../playback/mpv_client_certificate.dart';
import '../../../playback/mpv_player_registry.dart';
import '../../../preference/home_rows.dart';
import '../../../preference/home_section_config.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../widgets/bidi_text.dart';
import '../../widgets/exit_confirmation_dialog.dart';
import '../../widgets/overlay_sheet.dart';
import '../../widgets/quick_return_wrapper.dart';
import '../../../util/app_exit.dart';
import '../../../util/global_shortcut_focus.dart';
import '../../widgets/focus/context_menu_sheet.dart';
import '../../widgets/focus/locked_focus_row.dart';
import '../../widgets/home_row_spacing.dart';
import '../../widgets/game/game_poster_card.dart';
import '../../widgets/game/retro_artwork_shape.dart';
import '../../widgets/focus/row_glide.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/focus/input_mode_tracker.dart';
import '../../../util/focus/scroll_utils.dart';
import '../../../util/artwork_request_size.dart';
import '../../../util/device_performance.dart';
import '../../../util/platform_detection.dart';
import '../../../util/server_url.dart';
import '../../../util/trace.dart';
import '../../../util/wheel_scroll_controller.dart';
import '../../navigation/app_router.dart';
import '../../navigation/destinations.dart';
import '../../../data/models/media_bar_state.dart';
import '../../../data/viewmodels/media_bar_view_model.dart';
import '../../widgets/grid_button_card.dart';
import '../../widgets/info_area.dart';
import '../../widgets/left_sidebar.dart';
import '../../widgets/library_card_art.dart';
import '../../widgets/library_row.dart';
import '../../widgets/media_bar.dart';
import '../../widgets/mediabar/aya_media_bar.dart';
import '../../widgets/mediabar/banner_media_bar.dart';
import '../../widgets/mediabar/makd_classic.dart';
import '../../widgets/mediabar/media_bar_layout.dart';
import '../../widgets/mediabar/mobile_chrome_insets.dart';
import '../../widgets/image_source.dart';
import '../../widgets/media_card.dart';
import '../../widgets/merged_copy_picker.dart';
import '../../widgets/carousel_panel.dart';
import '../../widgets/outside_title_details.dart';
import '../detail/item_detail_screen.dart' show technicalDetailsFor;
import '../../widgets/selector_builder.dart';
import '../../widgets/staggered_build.dart';
import '../../widgets/bottom_nav/bottom_navbar.dart';
import '../../widgets/navigation_layout.dart';
import '../../widgets/responsive_layout.dart';
import '../../widgets/seasonal/seasonal_effects.dart';
import '../../widgets/settings/settings_panel.dart';
import '../../widgets/top_toolbar.dart';
import '../../navigation/home_refresh_bus.dart';
import '../../widgets/bounded_network_image.dart';
import '../../navigation/route_lifecycle_observer.dart';
import '../../screensaver/screensaver_controller.dart';
import '../../util/home_row_title_localizer.dart';
import '../../../util/game_library.dart';
import '../../../util/overview_text.dart';
import '../../../util/tmdb_thumb.dart';
import 'home_backdrop.dart';
import 'home_row_card_image.dart';
import 'home_row_look.dart';
import 'home_row_prefetch.dart';
import 'home_row_shift.dart';
import 'home_row_selection.dart';
import 'home_row_source.dart';
import 'home_view_model.dart';
import '../../../watch_party/silo_watch_party_manager.dart';
import '../../../l10n/current_app_localizations.dart';
import '../../../watch_party/moonbase_watch_party_api.dart';
import '../../../watch_party/watch_party_rooms_service.dart';
import '../../widgets/watch_party/watch_party_home_card.dart';
import '../watch_party/silo_watch_party_screen.dart';
import '../watch_party/watch_together_route.dart';
import '../syncplay/syncplay_screen.dart';
import '../../widgets/seerr/seerr_genre_label.dart';
import '../../widgets/skeleton/skeleton_home_row.dart';
import '../../widgets/skeleton/skeleton_shimmer.dart';
import '../../../preference/seerr_preferences.dart';

Color get _homeBackground => AppColorScheme.background;

/// How far the rows have to scroll before the return is worth offering.
const _kHomeStartThreshold = 20.0;

/// Watching Now prints its titles on the artwork, so it only needs room for
/// the focus ring and a gap before the next row.
double _classicCardMetadataFor(HomeRow row) =>
    row.id == 'mdblist_watching_now' ? 24.0 : classicCardCaptionHeight;

/// How far a focused card grows. Home's cards grow down, so a row keeps this
/// room under its cards.
double _focusHeadroom(double imageHeight, bool cardExpansion) =>
    cardExpansion && !PlatformDetection.useMobileUi
    ? imageHeight * (MediaCard.focusScale - 1)
    : 0.0;

/// Clips Classic rows where they pass behind the pinned info area.
///
/// A focused row must be complete where it comes to rest: it is the user's
/// active navigation target, and clipping its artwork can leave only the card
/// metadata visible. While it slides there it is clipped at the info area or
/// at its resting top, whichever is higher. [isFocused] means the row holds
/// focus. A mouse scroll makes the row nearest the top the active one without
/// focusing it, so that row still passes behind the info area like the rest.
@visibleForTesting
double classicHomeRowOverlayClipTop({
  required bool isFocused,
  required double rowViewportTop,
  required double rowRestTop,
  required double rowExtent,
  required double overlayBottom,
}) {
  final clipEdge = isFocused
      ? math.min(overlayBottom, rowRestTop)
      : overlayBottom;
  return (clipEdge - rowViewportTop).clamp(0.0, rowExtent);
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @visibleForTesting
  static bool showsCalendarSeeAll(HomeRow row, UserPreferences prefs) =>
      HomeRowListState._showsCalendarSeeAll(row, prefs);

  @visibleForTesting
  static bool showsSeeAll(HomeRow row, UserPreferences prefs) =>
      HomeRowListState._showsSeeAll(row, prefs);

  @visibleForTesting
  static Future<String?> seeAllRoute(HomeRow row) =>
      HomeRowListState._seeAllRoute(row);

  @override
  Widget build(BuildContext context) {
    return const ResponsiveLayout(
      mobileBody: _HomeShell(),
      tvBody: _HomeShell(),
    );
  }
}

class _HomeShell extends StatefulWidget {
  const _HomeShell();

  @override
  State<_HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<_HomeShell>
    with WidgetsBindingObserver, RouteAware {
  final _userPrefs = GetIt.instance<UserPreferences>();
  final _themeMusicService = GetIt.instance<ThemeMusicService>();
  final _pluginSyncService = GetIt.instance<PluginSyncService>();
  final _connectivity = GetIt.instance.isRegistered<ConnectivityService>()
      ? GetIt.instance<ConnectivityService>()
      : null;
  bool _lastCanReachServer = true;
  late final HomeViewModel _viewModel;

  /// Counts returns to Home, so a quick second return can tell an earlier
  /// one's refresh from its own.
  int _returnRefreshes = 0;

  late final _selection = HomeRowSelection(
    isOnTop: () => _contentRowsKey.currentState?.isOnTop ?? true,
    onSelected: _onSelectionSettled,
  );
  final GlobalKey<HomeRowListState> _contentRowsKey =
      GlobalKey<HomeRowListState>();
  Timer? _hoverPauseTimer;
  final ValueNotifier<bool> _isHoverPausedNotifier = ValueNotifier(false);
  final ValueNotifier<bool> _isScrolledToTopNotifier = ValueNotifier(true);
  String _lastSectionsJson = '';
  bool _lastMultiServer = false;
  bool _lastMergeLibraries = false;
  bool _lastMergeContinueWatchingNextUp = false;
  String _lastHiddenCW = '{}';
  String _lastHiddenNU = '{}';
  String _lastBlockedParentalRatings = '';
  bool _lastSeerrAvailable = false;
  bool _lastPluginAvailable = false;
  bool _themeMusicRegistered = false;
  String? _lastObservedPath;

  bool _lastMergeRadarrSonarrCalendars = false;
  bool _lastRadarrCalendarShowCinema = false;
  bool _lastRadarrCalendarShowDigital = true;
  bool _lastRadarrCalendarShowPhysical = true;
  bool _lastRadarrCalendarShowDate = true;
  bool _lastSonarrCalendarShowEpisodeInfo = true;
  bool _lastSonarrCalendarShowDate = true;
  bool _lastRadarrCalendarHideDownloaded = true;
  bool _lastSonarrCalendarHideDownloaded = true;
  DateFormatSetting? _lastDateFormat;
  bool _lastKidsMode = false;

  // After a short time away only the resume, next up and On Now rows are
  // likely to have changed. A longer one can add items to every row.
  static const _fullRefreshAfterAway = Duration(minutes: 10);
  DateTime? _awaySince;

  @override
  void initState() {
    super.initState();
    _viewModel = GetIt.instance<HomeViewModel>();
    WidgetsBinding.instance.addObserver(this);
    appRouter.routerDelegate.addListener(_onRouteChanged);
    _lastObservedPath = appRouter.routerDelegate.currentConfiguration.uri.path;
    homeRefreshBus.addListener(_onHomeRefreshRequested);
    userDataSync.addListener(_onUserDataChanged);
    if (homeRefreshBus.consumePending()) {
      _viewModel.refresh(preserveExisting: true);
    }

    _lastSectionsJson = _userPrefs.get(UserPreferences.homeSectionsJson);
    _lastMultiServer = _userPrefs.get(
      UserPreferences.enableMultiServerLibraries,
    );
    _lastMergeLibraries = _userPrefs.effectiveMergeLibrariesByType;
    _lastMergeContinueWatchingNextUp = _userPrefs.get(
      UserPreferences.mergeContinueWatchingNextUp,
    );
    _lastHiddenCW = _userPrefs.get(UserPreferences.hiddenContinueWatchingItems);
    _lastHiddenNU = _userPrefs.get(UserPreferences.hiddenNextUpSeries);
    _lastBlockedParentalRatings = _userPrefs.get(
      UserPreferences.blockedParentalRatings,
    );
    _lastSeerrAvailable = _pluginSyncService.seerrAvailable;
    _lastPluginAvailable = _pluginSyncService.pluginAvailable;
    _lastMergeRadarrSonarrCalendars = _userPrefs.get(
      UserPreferences.mergeRadarrSonarrCalendars,
    );
    _lastRadarrCalendarShowCinema = _userPrefs.get(
      UserPreferences.radarrCalendarShowCinema,
    );
    _lastRadarrCalendarShowDigital = _userPrefs.get(
      UserPreferences.radarrCalendarShowDigital,
    );
    _lastRadarrCalendarShowPhysical = _userPrefs.get(
      UserPreferences.radarrCalendarShowPhysical,
    );
    _lastRadarrCalendarShowDate = _userPrefs.get(
      UserPreferences.radarrCalendarShowDate,
    );
    _lastSonarrCalendarShowEpisodeInfo = _userPrefs.get(
      UserPreferences.sonarrCalendarShowEpisodeInfo,
    );
    _lastSonarrCalendarShowDate = _userPrefs.get(
      UserPreferences.sonarrCalendarShowDate,
    );
    _lastRadarrCalendarHideDownloaded = _userPrefs.get(
      UserPreferences.radarrCalendarHideDownloaded,
    );
    _lastSonarrCalendarHideDownloaded = _userPrefs.get(
      UserPreferences.sonarrCalendarHideDownloaded,
    );
    _lastDateFormat = _userPrefs.get(UserPreferences.dateFormat);
    _lastKidsMode = _userPrefs.get(UserPreferences.kidsModeEnabled);

    _pluginSyncService.addListener(_onPluginSyncChanged);
    _userPrefs.addListener(_onPrefsChanged);
    _lastCanReachServer = _connectivity?.canReachServer ?? true;
    _connectivity?.addListener(_onServerReachabilityChanged);
    _maybeRegisterThemeMusic();
    _viewModel.load(preserveExisting: _viewModel.rows.isNotEmpty);
    _partyRooms?.addListener(_onPartyRoomsChanged);
    _onPartyRoomsChanged();
    _partyRooms?.setHomeVisible(_isHomeRouteActive());
  }

  final WatchPartyRoomsService? _partyRooms =
      GetIt.instance.isRegistered<WatchPartyRoomsService>()
      ? GetIt.instance<WatchPartyRoomsService>()
      : null;

  /// The Watch Parties row leads Home while there are rooms to join.
  void _onPartyRoomsChanged() {
    final rooms = _partyRooms;
    if (rooms == null || !rooms.hasRooms) {
      _viewModel.setWatchPartyRow(null);
      return;
    }
    _viewModel.setWatchPartyRow(
      HomeRow(
        id: 'watch_parties',
        title: currentAppLocalizations().watchParties,
        rowType: HomeRowType.watchParties,
        items: [
          for (final room in rooms.rooms)
            AggregatedItem(
              id: 'watch-party:${room.roomId}',
              serverId: '',
              rawData: {'Name': room.contentTitle ?? room.hostName},
            ),
          for (final group in rooms.groups)
            AggregatedItem(
              id: 'syncplay:${group.groupId}',
              serverId: '',
              rawData: {'Name': group.groupName ?? ''},
            ),
        ],
      ),
    );
  }

  /// The rows on screen were built before the watched state changed, so patch
  /// them rather than refetch.
  void _onUserDataChanged() {
    if (!mounted) return;
    _viewModel.applyUserDataChanges();
  }

  @override
  void dispose() {
    _partyRooms?.removeListener(_onPartyRoomsChanged);
    _partyRooms?.setHomeVisible(false);
    appRouter.routerDelegate.removeListener(_onRouteChanged);
    homeRefreshBus.removeListener(_onHomeRefreshRequested);
    userDataSync.removeListener(_onUserDataChanged);
    WidgetsBinding.instance.removeObserver(this);
    _hoverPauseTimer?.cancel();
    _selection.dispose();
    _isHoverPausedNotifier.dispose();
    _isScrolledToTopNotifier.dispose();
    _pluginSyncService.removeListener(_onPluginSyncChanged);
    _userPrefs.removeListener(_onPrefsChanged);
    _connectivity?.removeListener(_onServerReachabilityChanged);
    if (_themeMusicRegistered) {
      _themeMusicService.unregisterDetailScreen(this);
      _themeMusicRegistered = false;
    }
    super.dispose();
  }

  void _onPluginSyncChanged() {
    if (!mounted) return;
    final seerrAvailable = _pluginSyncService.seerrAvailable;
    final pluginAvailable = _pluginSyncService.pluginAvailable;
    if (seerrAvailable == _lastSeerrAvailable &&
        pluginAvailable == _lastPluginAvailable) {
      return;
    }
    _lastSeerrAvailable = seerrAvailable;
    _lastPluginAvailable = pluginAvailable;
    _viewModel.refresh(newSectionsOnly: true);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _partyRooms?.setForeground(true);
    } else if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden) {
      _partyRooms?.setForeground(false);
      _awaySince ??= DateTime.now();
    }
    if (state == AppLifecycleState.resumed) {
      final awaySince = _awaySince;
      _awaySince = null;
      if (awaySince != null &&
          DateTime.now().difference(awaySince) >= _fullRefreshAfterAway) {
        _viewModel.refresh(preserveExisting: true);
      } else {
        _viewModel.refreshResumeAndNextUp();
      }
    } else if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden ||
        (state == AppLifecycleState.inactive &&
            !PlatformDetection.isDesktop &&
            !PlatformDetection.isWeb)) {
      _themeMusicService.fadeOutAndStop();
    }
  }

  void _onHomeRefreshRequested() {
    if (!mounted) return;
    _viewModel.refresh(
      newMediaBar: homeRefreshBus.consumeNewMediaBar(),
      newSectionsOnly: homeRefreshBus.consumeNewSectionsOnly(),
    );
  }

  void _onServerReachabilityChanged() {
    final canReach = _connectivity?.canReachServer ?? true;
    final reloads = HomeViewModel.reloadsOnReachability(
      canReachServer: canReach,
      couldReachServer: _lastCanReachServer,
    );
    _lastCanReachServer = canReach;
    if (!reloads || !mounted) return;
    _viewModel.refresh(preserveExisting: true);
  }

  void _onPrefsChanged() {
    if (!mounted) return;
    final currentJson = _userPrefs.get(UserPreferences.homeSectionsJson);
    final currentMultiServer = _userPrefs.get(
      UserPreferences.enableMultiServerLibraries,
    );
    final currentMergeLibraries = _userPrefs.effectiveMergeLibrariesByType;
    final currentMergeContinueWatchingNextUp = _userPrefs.get(
      UserPreferences.mergeContinueWatchingNextUp,
    );
    final currentBlocked = _userPrefs.get(
      UserPreferences.blockedParentalRatings,
    );
    final currentHiddenCW = _userPrefs.get(
      UserPreferences.hiddenContinueWatchingItems,
    );
    final currentHiddenNU = _userPrefs.get(UserPreferences.hiddenNextUpSeries);
    final currentMerge = _userPrefs.get(
      UserPreferences.mergeRadarrSonarrCalendars,
    );
    final currentShowCinema = _userPrefs.get(
      UserPreferences.radarrCalendarShowCinema,
    );
    final currentShowDigital = _userPrefs.get(
      UserPreferences.radarrCalendarShowDigital,
    );
    final currentShowPhysical = _userPrefs.get(
      UserPreferences.radarrCalendarShowPhysical,
    );
    final currentShowDate = _userPrefs.get(
      UserPreferences.radarrCalendarShowDate,
    );
    final currentShowEpisodeInfo = _userPrefs.get(
      UserPreferences.sonarrCalendarShowEpisodeInfo,
    );
    final currentShowSonarrDate = _userPrefs.get(
      UserPreferences.sonarrCalendarShowDate,
    );
    final currentRadarrHideDownloaded = _userPrefs.get(
      UserPreferences.radarrCalendarHideDownloaded,
    );
    final currentSonarrHideDownloaded = _userPrefs.get(
      UserPreferences.sonarrCalendarHideDownloaded,
    );
    final currentDateFormat = _userPrefs.get(UserPreferences.dateFormat);
    final currentKidsMode = _userPrefs.get(UserPreferences.kidsModeEnabled);

    if (currentJson != _lastSectionsJson ||
        currentMultiServer != _lastMultiServer ||
        currentMergeLibraries != _lastMergeLibraries ||
        currentMergeContinueWatchingNextUp !=
            _lastMergeContinueWatchingNextUp ||
        currentBlocked != _lastBlockedParentalRatings ||
        currentHiddenCW != _lastHiddenCW ||
        currentHiddenNU != _lastHiddenNU ||
        currentMerge != _lastMergeRadarrSonarrCalendars ||
        currentShowCinema != _lastRadarrCalendarShowCinema ||
        currentShowDigital != _lastRadarrCalendarShowDigital ||
        currentShowPhysical != _lastRadarrCalendarShowPhysical ||
        currentShowDate != _lastRadarrCalendarShowDate ||
        currentShowEpisodeInfo != _lastSonarrCalendarShowEpisodeInfo ||
        currentShowSonarrDate != _lastSonarrCalendarShowDate ||
        currentRadarrHideDownloaded != _lastRadarrCalendarHideDownloaded ||
        currentSonarrHideDownloaded != _lastSonarrCalendarHideDownloaded ||
        currentDateFormat != _lastDateFormat ||
        currentKidsMode != _lastKidsMode) {
      _lastSectionsJson = currentJson;
      _lastMultiServer = currentMultiServer;
      _lastMergeLibraries = currentMergeLibraries;
      _lastMergeContinueWatchingNextUp = currentMergeContinueWatchingNextUp;
      _lastBlockedParentalRatings = currentBlocked;
      _lastHiddenCW = currentHiddenCW;
      _lastHiddenNU = currentHiddenNU;
      _lastMergeRadarrSonarrCalendars = currentMerge;
      _lastRadarrCalendarShowCinema = currentShowCinema;
      _lastRadarrCalendarShowDigital = currentShowDigital;
      _lastRadarrCalendarShowPhysical = currentShowPhysical;
      _lastRadarrCalendarShowDate = currentShowDate;
      _lastSonarrCalendarShowEpisodeInfo = currentShowEpisodeInfo;
      _lastSonarrCalendarShowDate = currentShowSonarrDate;
      _lastRadarrCalendarHideDownloaded = currentRadarrHideDownloaded;
      _lastSonarrCalendarHideDownloaded = currentSonarrHideDownloaded;
      _lastDateFormat = currentDateFormat;
      _lastKidsMode = currentKidsMode;

      _viewModel.refresh();
    }
    _maybeRegisterThemeMusic();
    SettingsPanel.rebuildWhenVisible(context);
  }

  void _onSelectionSettled(AggregatedItem? item) {
    if (!mounted) return;
    _isHoverPausedNotifier.value = true;
    _hoverPauseTimer?.cancel();
    _hoverPauseTimer = Timer(const Duration(seconds: 15), () {
      if (mounted) _isHoverPausedNotifier.value = false;
    });
    _maybePlayThemeMusic(item);
  }

  void _maybeRegisterThemeMusic() {
    final shouldRegister =
        !PlatformDetection.isMobile &&
        _userPrefs.get(UserPreferences.themeMusicEnabled) &&
        _userPrefs.get(UserPreferences.themeMusicOnHomeRows);
    if (shouldRegister && !_themeMusicRegistered) {
      _themeMusicService.registerDetailScreen(this);
      _themeMusicRegistered = true;
    } else if (!shouldRegister && _themeMusicRegistered) {
      _themeMusicService.unregisterDetailScreen(this);
      _themeMusicRegistered = false;
    }
  }

  void _maybePlayThemeMusic(AggregatedItem? item) {
    _maybeRegisterThemeMusic();
    if (!_isHomeRouteActive()) {
      _themeMusicService.fadeOutAndStop();
      return;
    }
    if (!_themeMusicRegistered) {
      _themeMusicService.fadeOutAndStop();
      return;
    }
    if (item == null) {
      _themeMusicService.fadeOutAndStop();
      return;
    }
    _themeMusicService.playForItem(item);
  }

  bool _isHomeRouteActive() {
    final path = appRouter.routerDelegate.currentConfiguration.uri.path;
    return path == Destinations.home ||
        path.startsWith('${Destinations.home}/');
  }

  void _onRouteChanged() {
    if (!mounted) return;
    final path = appRouter.routerDelegate.currentConfiguration.uri.path;
    if (path == _lastObservedPath) return;
    _lastObservedPath = path;

    final onHome = _isHomeRouteActive();
    _partyRooms?.setHomeVisible(onHome);
    if (!onHome) {
      if (_themeMusicRegistered) {
        _themeMusicService.unregisterDetailScreen(this);
        _themeMusicRegistered = false;
      }
      _themeMusicService.fadeOutAndStop();
      return;
    }

    _maybeRegisterThemeMusic();
    if (_selection.item.value != null) {
      _maybePlayThemeMusic(_selection.item.value);
    }
  }

  @override
  void didPushNext() {
    _partyRooms?.setHomeVisible(false);
    if (_themeMusicRegistered) {
      _themeMusicService.unregisterDetailScreen(this);
      _themeMusicRegistered = false;
    }
    _themeMusicService.fadeOutAndStop();
  }

  @override
  void didPopNext() {
    _partyRooms?.setHomeVisible(_isHomeRouteActive());
    if (!_isHomeRouteActive()) {
      _themeMusicService.fadeOutAndStop();
      return;
    }
    // Only the resume / next-up rows can change from viewing an item, and On
    // Now from the time spent away, so a lightweight in-place refresh keeps
    // every other row (its paginated items, scroll offset, and focus) intact.
    // A full refresh still runs on the Home button and pull-to-refresh. The
    // refresh can remove a row that refetched empty, so once it lands,
    // re-assert focus in case it held the focused row.
    final returnRefresh = ++_returnRefreshes;
    Future.delayed(const Duration(milliseconds: 300), () async {
      if (!mounted) return;
      if (GetIt.instance.isRegistered<PlaybackManager>()) {
        try {
          await GetIt.instance<PlaybackManager>().lastStopReport.timeout(
            const Duration(seconds: 2),
            onTimeout: () {},
          );
        } catch (_) {}
      }
      if (!mounted) return;
      await _viewModel.refreshResumeAndNextUp();
      if (!mounted) return;
      _contentRowsKey.currentState?.ensureFocusAfterReturnRefresh(
        retireAnchor: returnRefresh == _returnRefreshes,
      );
    });
    _maybeRegisterThemeMusic();
    if (_selection.item.value != null) {
      _maybePlayThemeMusic(_selection.item.value);
    }
  }

  @override
  Widget build(BuildContext context) {
    final backdropStyle = _userPrefs.resolveHomeBackdropStyle();
    final blurAmount = _userPrefs
        .get(UserPreferences.browsingBackgroundBlurAmount)
        .toDouble();
    final seasonalEffect = UserPreferences.normalizeSeasonalSurprise(
      _userPrefs.get(UserPreferences.seasonalSurprise),
    );
    final seasonalFollower = _userPrefs.get(UserPreferences.seasonalFollower);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        _showExitConfirmation(context);
      },
      child: Scaffold(
        backgroundColor: _homeBackground,
        body: SeasonalPointer(
          effect: seasonalEffect,
          enabled:
              seasonalFollower &&
              PlatformDetection.isDesktop &&
              !PlatformDetection.isTV,
          child: NavigationLayout(
            activeRoute: Destinations.home,
            child: QuickReturnWrapper(
              isAtStart: _isScrolledToTopNotifier,
              onReturn: () => _contentRowsKey.currentState?.returnToTop(),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  if (backdropStyle != UserPreferences.homeBackdropOff)
                    ValueListenableBuilder<String?>(
                      valueListenable: _selection.backdropUrl,
                      builder: (context, url, _) {
                        return HomeBackdrop(
                          url: url,
                          blurAmount: blurAmount,
                          style: PlatformDetection.useMobileUi
                              ? UserPreferences.homeBackdropFullScreen
                              : backdropStyle,
                        );
                      },
                    ),
                  const HomeGradientScrim(),
                  Positioned.fill(
                    child: RouteListener(
                      listener: this,
                      child: HomeRowList(
                        key: _contentRowsKey,
                        viewModel: _viewModel,
                        mediaBarViewModel: _viewModel.mediaBarViewModel,
                        prefs: _userPrefs,
                        selectedItemNotifier: _selection.item,
                        onItemSelected: _selection.select,
                        isHoverPausedNotifier: _isHoverPausedNotifier,
                        isScrolledToTopNotifier: _isScrolledToTopNotifier,
                      ),
                    ),
                  ),
                  if (seasonalEffect != UserPreferences.seasonalNone)
                    Positioned.fill(
                      child: ValueListenableBuilder<int>(
                        valueListenable: seasonalPreviewsRunning,
                        builder: (context, previews, child) =>
                            TickerMode(enabled: previews == 0, child: child!),
                        child: SeasonalEffectsHost(
                          followFocus:
                              PlatformDetection.isTV && seasonalFollower,
                          effect: seasonalEffect,
                          density: _userPrefs.get(
                            UserPreferences.seasonalDensity,
                          ),
                          reducedFrameRate:
                              _userPrefs.resolveDevicePerformanceTier() ==
                              DevicePerformanceTier.reduced,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _showExitConfirmation(BuildContext context) async {
    if (!_userPrefs.shouldConfirmExit) {
      await AppExit.closeApp();
      return;
    }
    final navContext = appRouter.routerDelegate.navigatorKey.currentContext;
    await showExitConfirmationDialog(navContext ?? context);
  }
}

/// Home's rows, with the media bar, info band, card previews and movement
/// Home gives them. Seerr Discover hosts it too, for its own rows.
class HomeRowList extends StatefulWidget {
  final HomeRowSource viewModel;

  /// Null leaves the media bar out.
  final MediaBarViewModel? mediaBarViewModel;
  final UserPreferences prefs;
  final ValueNotifier<AggregatedItem?> selectedItemNotifier;
  final void Function(AggregatedItem? item, {bool preserveBackground})
  onItemSelected;
  final ValueNotifier<bool> isHoverPausedNotifier;
  final ValueNotifier<bool> isScrolledToTopNotifier;

  /// The route the rows are on, which their previews, focus and keys only
  /// act on while it's showing.
  final String hostRoute;

  /// Up from the top row, in place of going to the navbar.
  final VoidCallback? onUpFromTop;

  /// The host's own controls, drawn over the rows where the info band would
  /// start. Everything below moves down [topBarExtent] to clear them.
  final Widget? topBar;
  final double topBarExtent;

  /// Shown when no row has anything, in place of Home's message.
  final WidgetBuilder? emptyBuilder;
  final bool showRowSubtitles;

  /// Keeps each row's remembered card apart from another host's row of the
  /// same id.
  final String focusMemoryPrefix;

  /// Focuses the first row on desktop too, where Home leaves focus alone.
  final bool autofocusFirstRow;

  const HomeRowList({
    super.key,
    required this.viewModel,
    required this.mediaBarViewModel,
    required this.prefs,
    required this.selectedItemNotifier,
    required this.onItemSelected,
    required this.isHoverPausedNotifier,
    required this.isScrolledToTopNotifier,
    this.hostRoute = Destinations.home,
    this.onUpFromTop,
    this.topBar,
    this.topBarExtent = 0,
    this.emptyBuilder,
    this.showRowSubtitles = true,
    this.focusMemoryPrefix = 'home_',
    this.autofocusFirstRow = false,
  });

  @override
  State<HomeRowList> createState() => HomeRowListState();
}

class HomeRowListState extends State<HomeRowList>
    with WidgetsBindingObserver, WindowListener, RouteAware
    implements AudioOwnable {
  static const double _kHomeRowLabelInset = 16.0;
  static const double _kHomeRowTrailingInset = 20.0;
  static const _kHomeRowPadding = EdgeInsetsDirectional.fromSTEB(
    _kHomeRowLabelInset,
    5,
    _kHomeRowTrailingInset,
    5,
  );
  static const double _focusedRowExtraSpacing = 20.0;
  static const Duration _focusedRowSpacingDuration = Duration(
    milliseconds: 200,
  );
  final _scrollController = WheelScrollController();
  final _mediaBarFocusNode = FocusNode(debugLabel: 'home_media_bar_focus');
  // Holds focus while Back scrolls up to a top row that isn't built yet.
  // Focusable only for that, so the scope's focus history never falls back to
  // it later.
  final _returnHoldFocusNode = FocusNode(
    debugLabel: 'home_return_hold_focus',
    skipTraversal: true,
    canRequestFocus: false,
  );
  int _returnHoldGeneration = 0;
  final _playbackManager = GetIt.instance<PlaybackManager>();
  final _audioArbiter = GetIt.instance<PlaybackArbiter>();
  // The playback module only registers a Media3 backend on some platforms, so
  // ask the container instead of repeating its platform list here.
  final Media3PlayerBackend? _media3PreviewBackend =
      GetIt.instance.isRegistered<Media3PlayerBackend>()
      ? GetIt.instance<Media3PlayerBackend>()
      : null;
  final _themeMusicService = GetIt.instance<ThemeMusicService>();
  // Row keys, scroll controllers, and their last offsets are keyed by row.id
  // so a row keeps its own state even when a refresh reorders or shrinks the
  // list. Index-keyed state would bind to the wrong row and dispose the
  // trailing row's state, killing focus if it lived there.
  final Map<String, GlobalKey> _rowKeys = {};
  final Map<String, GlobalKey> _rowContainerKeys = {};
  final Map<String, ScrollController> _rowHorizontalControllers = {};
  final Map<String, RowGlide> _rowGlides = {};
  final Map<String, double> _rowHorizontalOffsetsById = {};

  /// Each row's width and card count when the fill check last asked it for
  /// more cards.
  final Map<String, (double, int)> _fillCheckAsks = {};
  List<HomeRow>? _cachedExtentRows;
  PosterSize? _cachedExtentPosterSize;
  double? _cachedExtentDesktopScale;
  bool? _cachedExtentFullScreenRows;
  String? _cachedExtentHomeRows;
  bool? _cachedExtentShowInfoOverlay;
  NavbarPosition? _cachedExtentNavbarPosition;
  double? _cachedExtentViewportHeight;
  int _cachedExtentPrefsVersion = -1;
  List<double>? _cachedRowExtents;
  int _layoutPrefsVersion = 0;
  Type? _lastMediaBarStateRuntime;
  int _lastMediaBarItemCount = 0;
  bool _wasEmpty = false;
  // Cache for non-focused row image URLs (independent of focus state). Cleared
  // with the extent cache on data/pref/scale change, and size-capped.
  final Map<String, String?> _rowImageUrlCache = {};
  final Map<String, String> _dynamicBackdrops = {};
  final Set<String> _fetchingBackdrops = {};
  final Map<int, double> _staticRowHeightCache = {};
  final ValueNotifier<int?> _activeFocusedRowNotifier = ValueNotifier(null);
  // Id of the row that last held focus. Unlike _activeFocusedRowIndex (which is
  // nulled when focus leaves for a pushed route), this survives navigation so
  // focus can be restored to the same row+item on return.
  String? _lastFocusedRowId;
  bool _returnFocusToMediaBar = false;

  /// A dialog opened from the top navbar hands focus back to the button that
  /// opened it, so Home leaves focus alone when it closes.
  bool _returnFocusToNavbar = false;

  /// A page opened from the host's own controls gives focus back to them.
  bool _returnFocusToHost = false;
  // Row the viewport was anchored to when a details route covered home. An id
  // rather than an index, since the return refresh can delete a row above it.
  // Separate from _lastFocusedRowId because desktop never writes that one, as
  // its active row comes from the scroll offset instead of row focus. Cleared
  // as soon as the user navigates or scrolls so the delayed realign on return
  // can never drag them back.
  String? _returnScrollRowId;
  // How far the viewport sat from that row's top when home was left. The
  // return puts it back there, since the row's resting band isn't always
  // where a d-pad scroll left it.
  double? _returnScrollRowShift;
  int? get _activeFocusedRowIndex => _activeFocusedRowNotifier.value;
  set _activeFocusedRowIndex(int? value) {
    if (_activeFocusedRowNotifier.value != value) {
      _activeFocusedRowNotifier.value = value;
    }
  }

  Timer? _previewDelayTimer;
  Timer? _previewStopTimer;
  StreamSubscription<bool>? _mainPlaybackSub;
  Player? _previewPlayer;
  VideoController? _previewController;
  AppleTvPreviewPlayer? _appleTvPreviewPlayer;
  StreamSubscription<void>? _appleTvPreviewCompletedSub;
  StreamSubscription<bool>? _previewCompletedSub;
  String? _endedPreviewKey;
  MediaServerClient? _previewEncodingClient;
  String? _previewPlaySessionId;
  int _previewRequestId = 0;
  bool _mainPlaybackActive = false;
  bool _previewUsingMedia3 = false;
  bool _previewUsingAppleTv = false;
  final ValueNotifier<double> _scrollOffsetNotifier = ValueNotifier<double>(0);

  /// Everything [_buildShiftedRow] reads that changes with no row rebuilt.
  late final _rowShiftInputs = Listenable.merge([
    _scrollOffsetNotifier,
    _infoRevealedNotifier,
    _activeFocusedRowNotifier,
  ]);
  double _previewStartScrollOffset = 0;
  final ValueNotifier<bool> _isActivelyScrollingNotifier = ValueNotifier(false);
  bool get _isActivelyScrolling => _isActivelyScrollingNotifier.value;
  set _isActivelyScrolling(bool value) {
    if (_isActivelyScrollingNotifier.value != value) {
      _isActivelyScrollingNotifier.value = value;
    }
  }

  final ValueNotifier<bool> _infoRevealedNotifier = ValueNotifier(false);
  bool get _infoRevealed => _infoRevealedNotifier.value;
  set _infoRevealed(bool value) {
    if (_infoRevealedNotifier.value != value) {
      _infoRevealedNotifier.value = value;
      _updateOffsets();
      if (mounted) {
        super.setState(() {});
      }
    }
  }

  Timer? _scrollIdleTimer;
  double _lastActiveRowOffsetUpdate = 0;
  bool _initialFocusResolved = false;
  bool _hasEverFocusedHomeContent = false;
  String? _lastObservedPath;
  bool _forceRevealOnNextRowFocusFromMediaBar = false;
  DateTime? _lastScrollTime;
  DateTime? _lastMouseWheelTime;
  bool _verticalNavInFlight = false;
  // Each vertical step bumps this, and only the latest step clears
  // _verticalNavInFlight or finishes a media bar handoff. That way a press
  // during a scroll takes over instead of being dropped.
  int _verticalNavGeneration = 0;
  bool _windowHasFocus = true;
  bool _holdMediaBarWhileSidebarFocused = false;

  String? _pendingPreviewKey;

  final ValueNotifier<String?> _activePreviewKeyNotifier = ValueNotifier(null);
  String? get _activePreviewKey => _activePreviewKeyNotifier.value;
  set _activePreviewKey(String? value) {
    if (_activePreviewKeyNotifier.value != value) {
      _activePreviewKeyNotifier.value = value;
    }
  }

  final ValueNotifier<bool> _previewReadyNotifier = ValueNotifier(false);
  late final _previewShowing = Listenable.merge([
    _activePreviewKeyNotifier,
    _previewReadyNotifier,
  ]);
  bool get _previewReady => _previewReadyNotifier.value;
  set _previewReady(bool value) {
    if (_previewReadyNotifier.value != value) {
      _previewReadyNotifier.value = value;
      _screensaver.setHomePreviewActive(value);
    }
  }

  final ValueNotifier<bool> _mediaBarVisibleNotifier = ValueNotifier(true);
  bool get _mediaBarVisible => _mediaBarVisibleNotifier.value;
  set _mediaBarVisible(bool value) {
    if (_mediaBarVisibleNotifier.value != value) {
      _mediaBarVisibleNotifier.value = value;
    }
  }

  final ValueNotifier<bool> _chromeFocusActiveNotifier = ValueNotifier(false);
  bool get _chromeFocusActive => _chromeFocusActiveNotifier.value;
  set _chromeFocusActive(bool value) {
    if (_chromeFocusActiveNotifier.value != value) {
      _chromeFocusActiveNotifier.value = value;
    }
  }

  final ValueNotifier<bool> _chromeAudioActiveNotifier = ValueNotifier(false);
  set _chromeAudioActive(bool value) {
    if (_chromeAudioActiveNotifier.value != value) {
      _chromeAudioActiveNotifier.value = value;
    }
  }

  final _screensaver = GetIt.instance<ScreensaverController>();

  // The screensaver draws over Home instead of opening a route, so the media
  // bar has to pause for it here or it keeps paging behind it.
  late final _screensaverVisible = _screensaver.visible;
  late final _mediaBarPauseInputs = Listenable.merge([
    _chromeAudioActiveNotifier,
    _screensaverVisible,
    _mediaBarFocusNode,
    _activePreviewKeyNotifier,
  ]);

  double get _scrollOffset => _scrollOffsetNotifier.value;
  set _scrollOffset(double value) {
    if (_scrollOffsetNotifier.value != value) {
      _scrollOffsetNotifier.value = value;
      _scheduleRowPrefetch();
    }
  }

  bool get _isSidebarFocus => LeftSidebar.isFocusedNotifier.value;
  bool _wasSidebarFocused = false;
  VoidCallback? _previousFocusContentFromNavbarCallback;
  FocusNode? _lastGlobalPrimaryFocus;
  final _v2Expansion = ModernCardExpansion();

  /// The phone row holding the card a tap or the D-pad grew. Only that row
  /// keeps room for a grown card's details, so the rest sit as close as Row
  /// Padding asks.
  String? _grownV2RowId;

  final Set<String> _v2FocusPrefetchedUrls = <String>{};

  // Warming the next rows' posters. Debounced like the backdrop, because a
  // held D-pad passes rows the user never settles on. Capped in flight so the
  // low lane stays fed without a queue of dozens behind the visible batch.
  Timer? _rowPrefetchDebounce;
  final Set<String> _rowPrefetchedUrls = <String>{};
  int _rowPrefetchInFlight = 0;
  bool _isBackgrounded = false;
  static const _rowPrefetchDelay = Duration(milliseconds: 250);
  static const _rowPrefetchMaxInFlight = 8;
  static const _rowPrefetchCardSpacing = 16.0;
  final ValueNotifier<Map<String, Map<String, double>>>
  _v2AdditionalRatingsNotifier = ValueNotifier({});
  Map<String, Map<String, double>> get _v2AdditionalRatingsByKey =>
      _v2AdditionalRatingsNotifier.value;
  // The card each Carousel row's panel shows, kept after focus leaves the row.
  final Map<String, ValueNotifier<int>> _carouselIndexes = {};
  final ValueNotifier<Map<String, List<String>>> _carouselBadgesNotifier =
      ValueNotifier({});
  final Set<String> _carouselBadgeRequests = <String>{};
  late final Listenable _carouselPanelData = Listenable.merge([
    _v2AdditionalRatingsNotifier,
    _carouselBadgesNotifier,
  ]);
  final Map<String, Future<void>> _v2RatingsRequests = {};
  late bool _lastMedia3PreviewPreference;
  List<double> _rowTopOffsets = [];
  List<double> _rowExtents = [];
  double _infoOverlayPlaceholder = 0;
  // The game focused in a game row, by row id, for the Modern style's
  // description under the row.
  final _focusedGame = ValueNotifier<(String, AggregatedItem)?>(null);
  // How far the first row reaches up over the media bar, from the top of its
  // slot to the middle of its artwork, and the part of that its title and
  // cards cover. Both are 0 when the row doesn't peek.
  double _rowPeek = 0;
  double _rowPeekCover = 0;
  // The first row's title band as laid out, keyed by the row it was measured
  // on, since fonts and the desktop scroll buttons change it.
  String? _rowPeekHeaderRowId;
  double? _rowPeekHeader;
  List<double> _cachedRowTargetOffsets = [];
  double _cachedRowTargetMaxScrollExtent = -1.0;
  bool _cachedRowTargetFullScreenRows = false;
  double _cachedRowTargetFocusTop = -1.0;
  double _overlayBottom = 0;

  /// [_overlayBottom] for a row that doesn't show its details in the band.
  double _plainOverlayBottom = 0;
  // Row widgets from the last build by row id, kept while only the rows' own
  // data changes, so a page landing in one row rebuilds only that row, and a
  // screen opening or closing over the rows rebuilds none of them.
  final Map<String, ({HomeRow row, int index, Widget widget})> _builtRows = {};
  Object? _builtRowsInputs;
  bool _rowsStale = false;
  static const _previewScrollThreshold = 150.0;
  static const _previewOpenTimeout = Duration(seconds: 10);
  static const _pinTransitionDistance = 96.0;
  static const _previewStartDelay = Duration(milliseconds: 1200);
  static Duration get _focusHandoffDuration => navigationAnimationDuration;
  // Ease out so the scroll starts moving as soon as the key is pressed.
  static const _focusHandoffCurve = Curves.easeOutCubic;
  static const _mediaBarFadeDuration = Duration(milliseconds: 220);
  static const double _activeRowRecalcDistance = 48.0;
  static const double _rowsCacheExtent = 600.0;
  // Where the rows rested when the running d-pad moves began, and the cache
  // extent those moves have shrunk the rows to. See [_onScroll].
  double? _rowMoveAnchor;
  double? _rowMoveCacheExtent;
  RenderViewportBase? _rowsViewport;
  int _rowMoveSerial = 0;

  /// On TV the rows build one extra row ahead while they rest, and a d-pad
  /// move uses that up instead of building a row mid-scroll. The reduced tier
  /// keeps the plain extent, since its decode cache can't hold the extra row.
  double get _rowsRestingCacheExtent =>
      PlatformDetection.isTV &&
          widget.prefs.resolveDevicePerformanceTier() !=
              DevicePerformanceTier.reduced
      ? 1200.0
      : _rowsCacheExtent;

  void _markUserGesture() {
    if (!kIsWeb) return;
    if (!widget.prefs.get(UserPreferences.previewAudioEnabled)) return;
    final player = _previewPlayer;
    if (player == null || _activePreviewKey == null) return;
    unawaited(player.setVolume(_previewAudioLevel));
  }

  /// The top safe area, plus the host's top bar.
  double get _safeTop =>
      MediaQuery.paddingOf(context).top + widget.topBarExtent;

  double get _previewAudioLevel =>
      widget.prefs.get(UserPreferences.previewVolume).toDouble();

  /// Rebuilds every row. [super.setState] keeps the ones nothing has changed
  /// for, which is enough to show or hide the media bar or the info band.
  @override
  void setState(VoidCallback fn) {
    _rowsStale = true;
    super.setState(fn);
  }

  @override
  void didUpdateWidget(covariant HomeRowList oldWidget) {
    super.didUpdateWidget(oldWidget);
    final rowsChanged = !listEquals(
      oldWidget.viewModel.rows,
      widget.viewModel.rows,
    );
    if (rowsChanged ||
        oldWidget.prefs != widget.prefs ||
        oldWidget.topBarExtent != widget.topBarExtent) {
      _rowsStale = true;
      _invalidateStaticRowHeightCache();
    }
  }

  void _invalidateStaticRowHeightCache() {
    _staticRowHeightCache.clear();
  }

  void _invalidateRowTargetOffsetCache() {
    _cachedRowTargetOffsets = [];
    _cachedRowTargetMaxScrollExtent = -1.0;
    _cachedRowTargetFullScreenRows = false;
    _cachedRowTargetFocusTop = -1.0;
  }

  /// Where [rowIndex] comes to rest: under the top band when it shows its
  /// details there, else under the navbar. Without a row, the band decides.
  double _desktopRowFocusTargetTop([int? rowIndex]) {
    if (!_scrollController.hasClients) return 0.0;
    final viewportHeight = _scrollController.position.viewportDimension;
    if (viewportHeight <= 0.0) return 0.0;
    if (_rowShowsBand(rowIndex)) {
      return _overlayBottom.clamp(0.0, viewportHeight * 0.85);
    }
    final safeTop = _safeTop;
    final navbarIsTop =
        widget.prefs.get(UserPreferences.navbarPosition) == NavbarPosition.top;
    final navbarHeight = navbarIsTop
        ? (PlatformDetection.isTV
              ? 45.0
              : (PlatformDetection.useMobileUi ? 60.0 : 80.0))
        : 0.0;
    final desktopScale = _desktopUiScaleFactor();
    final topPeekSpacing = PlatformDetection.isTV ? (32.0 * desktopScale) : 8.0;
    return (safeTop + navbarHeight + topPeekSpacing).clamp(
      0.0,
      viewportHeight * 0.85,
    );
  }

  /// Height of the navbar the rows scroll behind, or zero when it is not
  /// along the bottom.
  double _bottomNavbarInset() => BottomNavInsetScope.maybeOf(context) ?? 0.0;

  List<double> _rowTargetOffsetsForScroll({required bool fullScreenRows}) {
    final maxScrollExtent = _scrollController.hasClients
        ? _scrollController.position.maxScrollExtent
        : double.infinity;
    final focusTargetTop = fullScreenRows ? 0.0 : _desktopRowFocusTargetTop();
    if (_cachedRowTargetOffsets.length == _rowTopOffsets.length &&
        _cachedRowTargetFullScreenRows == fullScreenRows &&
        _cachedRowTargetMaxScrollExtent == maxScrollExtent &&
        _cachedRowTargetFocusTop == focusTargetTop) {
      return _cachedRowTargetOffsets;
    }

    final targets = <double>[];
    for (var i = 0; i < _rowTopOffsets.length; i++) {
      targets.add(
        fullScreenRows
            ? (_rowTopOffsets[i] - _tvTargetTopForRow(i)).clamp(
                0.0,
                maxScrollExtent,
              )
            : (_rowTopOffsets[i] - _desktopRowFocusTargetTop(i)).clamp(
                0.0,
                maxScrollExtent,
              ),
      );
    }

    _cachedRowTargetOffsets = targets;
    _cachedRowTargetMaxScrollExtent = maxScrollExtent;
    _cachedRowTargetFullScreenRows = fullScreenRows;
    _cachedRowTargetFocusTop = focusTargetTop;
    return targets;
  }

  int? _focusedRowIndex(FocusNode? node) {
    if (OverlaySheetController.hasOpenSheet ||
        SettingsPanel.isOpenNotifier.value) {
      return _activeFocusedRowIndex;
    }
    if (node == null) return null;
    if (identical(node, _mediaBarFocusNode)) return null;
    return _activeFocusedRowIndex;
  }

  void _onGlobalFocusChanged() {
    if (!mounted) return;
    final isMobileUi = PlatformDetection.useMobileUi;
    final primary = FocusManager.instance.primaryFocus;
    final onMediaBar = identical(primary, _mediaBarFocusNode);
    final onSidebar = _isSidebarFocus;
    final wasOnSidebar = _wasSidebarFocused;
    if (onSidebar && !wasOnSidebar) {
      _holdMediaBarWhileSidebarFocused = identical(
        _lastGlobalPrimaryFocus,
        _mediaBarFocusNode,
      );
    } else if (!onSidebar) {
      _holdMediaBarWhileSidebarFocused = false;
    }
    final hasRowContext = _activeFocusedRowIndex != null || onSidebar;
    final desktopUnfocused = PlatformDetection.isDesktop && !_windowHasFocus;
    final onIdleFocus =
        primary == null ||
        primary is FocusScopeNode ||
        identical(primary, globalShortcutFocusNode) ||
        identical(primary, _returnHoldFocusNode);
    final onToolbar =
        TopToolbar.isFocusedNotifier.value ||
        BottomNavbar.isFocusedNotifier.value;
    final chromeFocusActive =
        SettingsPanel.isOpenNotifier.value ||
        (!onIdleFocus && !desktopUnfocused && !onMediaBar && !hasRowContext);
    // Ending a row preview and pausing the bar part company at the toolbar.
    // Focus rests there after launch and after a mouse scroll, so pausing for
    // it left the bar silent and still with no way back, while a preview the
    // user has just navigated away from should still end.
    final chromePreviewActive = chromeFocusActive || onSidebar;
    final chromeAudioActive = (chromeFocusActive && !onToolbar) || onSidebar;

    final nextMediaBarVisible = isMobileUi
        ? true
        : (_isMediaBarIncluded() && _isBannerMode()) ||
              onMediaBar ||
              _holdMediaBarWhileSidebarFocused ||
              (_verticalNavInFlight && _mediaBarVisible) ||
              (!onSidebar && _activeFocusedRowIndex == null);
    final chromeChanged =
        _chromeFocusActiveNotifier.value != chromeFocusActive ||
        _chromeAudioActiveNotifier.value != chromeAudioActive;

    if (_mediaBarVisibleNotifier.value != nextMediaBarVisible ||
        chromeChanged) {
      _mediaBarVisible = nextMediaBarVisible;
      _chromeFocusActive = chromeFocusActive;
      _chromeAudioActive = chromeAudioActive;
    }

    if (wasOnSidebar && !onSidebar && _activeFocusedRowIndex != null) {
      final rowIndex = _activeFocusedRowIndex!;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!_mayRestoreHomeFocus()) return;
        _requestRowFocusFromMemory(rowIndex);
      });
    }

    _wasSidebarFocused = onSidebar;
    _lastGlobalPrimaryFocus = primary;

    if (chromePreviewActive && (chromeChanged || _activePreviewKey != null)) {
      _finishSharedPreview(releaseResources: true);
    }

    if (_infoRevealed) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _collapsePinnedInfoIfMediaBarOwnsHero();
      });
    }
  }

  /// The pinned info band belongs to the rows, so collapse it once focus has
  /// left them and the media bar owns the hero again. Otherwise a row item
  /// revealed during start-up stays drawn over the bar's own slide.
  void _collapsePinnedInfoIfMediaBarOwnsHero() {
    if (!_infoRevealed) return;
    if (!_showHomeRowDetails()) return;
    if (!_isMediaBarIncluded() || _isBannerMode()) return;
    if (_activeFocusedRowIndex != null || _isSidebarFocus) return;
    if (_verticalNavInFlight) return;
    if (OverlaySheetController.hasOpenSheet ||
        SettingsPanel.isOpenNotifier.value) {
      return;
    }
    if (_scrollController.hasClients &&
        _scrollController.offset >= _pinnedInfoCollapseOffset()) {
      return;
    }
    _infoRevealed = false;
  }

  void _onSettingsPanelOpenChanged() {
    final isOpen = SettingsPanel.isOpenNotifier.value;
    _onGlobalFocusChanged();
    if (isOpen) return;
    if (!_isHomeRouteActive()) return;
    if (_activeFocusedRowIndex != null) return;
    if (!_initialFocusResolved) return;
    _initialFocusResolved = false;
    if (mounted) {
      setState(() {});
    }
  }

  bool _isMediaBarEnabledByMode() {
    if (widget.mediaBarViewModel == null) return false;
    final mode = widget.prefs.effectiveMediaBarMode;
    return UserPreferences.isMediaBarModeEnabled(mode);
  }

  bool _useMedia3InlinePreview() {
    return usesMedia3ForInlinePreview();
  }

  void _onPreviewPrefsChanged() {
    if (!mounted) return;

    _layoutPrefsVersion++;
    _invalidateStaticRowHeightCache();
    _invalidateRowTargetOffsetCache();

    final useMedia3 = _useMedia3InlinePreview();
    if (useMedia3 != _lastMedia3PreviewPreference) {
      _lastMedia3PreviewPreference = useMedia3;
      _finishSharedPreview(releaseResources: true);
      return;
    }

    if (_activePreviewKey == null) {
      return;
    }

    final previewAudioEnabled = widget.prefs.get(
      UserPreferences.previewAudioEnabled,
    );
    final previewVolume = kIsWeb
        ? 0.0
        : (previewAudioEnabled ? _previewAudioLevel : 0.0);

    if (_previewUsingMedia3) {
      unawaited(_media3PreviewBackend!.setVolume(previewVolume));
      return;
    }

    final player = _previewPlayer;
    if (player != null) {
      unawaited(player.setVolume(previewVolume));
    }
  }

  void _onMainPlaybackChanged(bool isPlaying) {
    if (isPlaying &&
        _previewUsingMedia3 &&
        _activePreviewKey != null &&
        _isHomeRouteActive()) {
      return;
    }
    if (_mainPlaybackActive == isPlaying) {
      return;
    }
    _mainPlaybackActive = isPlaying;
    if (isPlaying) {
      _finishSharedPreview(releaseResources: true);
    }
  }

  @override
  void initState() {
    super.initState();
    if (_route case final route?) {
      routeLifecycleObserver.subscribe(this, route);
    }
    HardwareKeyboard.instance.addHandler(_handleLateHardwareKey);
    FocusManager.instance.addEarlyKeyEventHandler(_handleEarlyKey);
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addObserver(this);
    if (PlatformDetection.isDesktop) {
      windowManager.addListener(this);
    }
    appRouter.routerDelegate.addListener(_onRouteChanged);
    _lastObservedPath = appRouter.routerDelegate.currentConfiguration.uri.path;
    FocusManager.instance.addListener(_onGlobalFocusChanged);
    SettingsPanel.isOpenNotifier.addListener(_onSettingsPanelOpenChanged);
    LeftSidebar.isFocusedNotifier.addListener(_onGlobalFocusChanged);
    TopToolbar.isFocusedNotifier.addListener(_onGlobalFocusChanged);
    BottomNavbar.isFocusedNotifier.addListener(_onGlobalFocusChanged);
    _lastMedia3PreviewPreference = _useMedia3InlinePreview();
    widget.prefs.addListener(_onPreviewPrefsChanged);
    // The top navbar only hands focus down to Home's rows.
    if (widget.hostRoute == Destinations.home) {
      _previousFocusContentFromNavbarCallback =
          NavigationLayout.focusContentFromNavbarNotifier.value;
      NavigationLayout.focusContentFromNavbarNotifier.value =
          _focusContentFromNavbar;
    }
    _mainPlaybackActive = _playbackManager.state.isPlaying;
    _mainPlaybackSub = _playbackManager.state.playingStream.listen(
      _onMainPlaybackChanged,
    );
    _audioArbiter.register(this);
    _activeFocusedRowNotifier.addListener(_updateOffsets);
    _activeFocusedRowNotifier.addListener(_updateIsScrolledToTop);
    _mediaBarFocusNode.addListener(_updateIsScrolledToTop);
    // Settle the initial reading once the rows have laid out.
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _updateIsScrolledToTop(),
    );
    widget.viewModel.addListener(_onViewModelChanged);
    final mediaBarState = widget.mediaBarViewModel?.state;
    widget.mediaBarViewModel?.addListener(_onMediaBarStateChanged);
    _lastMediaBarStateRuntime = mediaBarState?.runtimeType;
    _lastMediaBarItemCount = mediaBarState is MediaBarReady
        ? mediaBarState.items.length
        : 0;
    if (!_isMediaBarEnabledByMode()) {
      // Seed the revealed state directly. The setter recomputes offsets, which
      // reads MediaQuery, and that is not available yet during initState.
      _infoRevealedNotifier.value = true;
    }
  }

  /// The backdrop and theme music belong to the last focused item, and would
  /// stay up behind the empty message once every row is gone, as when the
  /// libraries they came from were deleted.
  void _clearSelectionOnceEmpty() {
    final empty =
        !widget.viewModel.isLoading &&
        widget.viewModel.rows.isEmpty &&
        !_isMediaBarIncluded();
    if (empty && !_wasEmpty) widget.onItemSelected(null);
    _wasEmpty = empty;
  }

  void _onViewModelChanged() {
    traceSync('mf.home.rowsChanged', () {
      _invalidateStaticRowHeightCache();
      _updateOffsets();
      _clearSelectionOnceEmpty();
      if (!mounted) return;
      super.setState(() {});
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _checkAllRowsFillViewport();
      _scheduleRowPrefetch();
    });
  }

  void _onMediaBarStateChanged() {
    if (!mounted) return;
    final state = widget.mediaBarViewModel!.state;
    final runtime = state.runtimeType;
    final itemCount = state is MediaBarReady ? state.items.length : 0;
    if (runtime == _lastMediaBarStateRuntime &&
        itemCount == _lastMediaBarItemCount) {
      return;
    }
    _lastMediaBarStateRuntime = runtime;
    _lastMediaBarItemCount = itemCount;
    // If the bar leaves the layout while holding focus, its node detaches
    // and focus dies with it, so move focus to content first.
    final barFocusDetaching =
        !_isMediaBarIncluded() && _mediaBarFocusNode.hasFocus;
    _updateOffsets();
    _clearSelectionOnceEmpty();
    setState(() {});
    if (barFocusDetaching) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || _homeContentHasRealFocus()) return;
        _focusFirstAvailableHomeTarget();
      });
    }
  }

  void _updateOffsets() {
    if (!mounted) return;
    final rows = widget.viewModel.rows;
    final prefs = widget.prefs;
    final posterSize = _homePosterSize();

    final includeMediaBar = _isMediaBarIncluded();
    final bannerMode = _isBannerMode();
    final showInfoOverlay = _showHomeRowDetails();
    // The space for the band sits above the first row only when that row
    // shows its details there.
    final firstRowBand = _rowShowsBand(0);
    final safeTop = _safeTop;
    final navbarIsTop =
        prefs.get(UserPreferences.navbarPosition) == NavbarPosition.top;
    final fullScreenRows = expandedHomeRows(prefs);

    final navbarHeight = PlatformDetection.isTV
        ? (fullScreenRows ? 95.0 : (navbarIsTop ? 45.0 : 15.0))
        : (navbarIsTop
              ? (PlatformDetection.useMobileUi ? 60.0 : 80.0)
              : (fullScreenRows ? 0.0 : 80.0));

    final listTopPadding = includeMediaBar || firstRowBand
        ? 0.0
        : _pageUsesModernLayout()
        ? (fullScreenRows
              ? (safeTop + navbarHeight + 8.0).clamp(56.0, double.infinity)
              : safeTop + navbarHeight + 8)
        : _classicRowsTop;

    final infoTopBasePadding =
        (!PlatformDetection.useMobileUi && navbarHeight == 0) ? 14.0 : 8.0;
    final infoTopPadding = safeTop + navbarHeight + infoTopBasePadding;
    final desktopScale = _desktopUiScaleFactor();
    final infoAreaHeight = InfoArea.fixedHeight(
      isMobile: PlatformDetection.useMobileUi,
      desktopScale: desktopScale,
    );
    final infoBottomPadding = includeMediaBar ? 20.0 : 8.0;

    final rowExtents = _computeRowExtents(rows, posterSize, prefs);
    _computeRowPeek(rows, rowExtents, posterSize);
    // A peeking row already sits well below the info area, so it needs no band
    // reserved for it.
    var infoOverlayPlaceholder = firstRowBand && _rowPeek == 0
        ? infoTopPadding + infoAreaHeight + infoBottomPadding
        : 0.0;

    final plainOverlayBottom = _pageUsesModernLayout()
        ? (fullScreenRows
              ? (navbarHeight > 48.0 ? navbarHeight : 48.0)
              : navbarHeight)
        : (fullScreenRows ? safeTop + 48.0 : 0.0);
    final overlayBottom = showInfoOverlay
        ? infoTopPadding + infoAreaHeight
        : plainOverlayBottom;

    // A later row with its details in the band still has to fit under the
    // band where Home can't scroll any higher.
    if (!firstRowBand && showInfoOverlay && !includeMediaBar) {
      final bandRow = rows.indexWhere(
        (row) => HomeRowLook.of(row, prefs).details == HomeRowDetails.topBand,
      );
      if (bandRow > 0) {
        final bandRowTop =
            listTopPadding +
            rowExtents.take(bandRow).fold(0.0, (a, b) => a + b);
        infoOverlayPlaceholder = math.max(
          0.0,
          overlayBottom + 8.0 - bandRowTop,
        );
      }
    }
    _infoOverlayPlaceholder = infoOverlayPlaceholder;

    final rowTopOffsets = <double>[];
    var currentTop =
        listTopPadding +
        (bannerMode
            ? (_infoRevealed ? infoOverlayPlaceholder : 0.0)
            : infoOverlayPlaceholder);
    if (includeMediaBar) {
      currentTop += _mediaBarExtent();
    }
    final focusedRowSpacing =
        PlatformDetection.isTV &&
            !fullScreenRows &&
            !_rowShowsBand(_activeFocusedRowIndex)
        ? _focusedRowExtraSpacing * 2
        : 0.0;

    for (var i = 0; i < rowExtents.length; i++) {
      rowTopOffsets.add(currentTop);
      currentTop += rowExtents[i];
      if (i == _activeFocusedRowIndex) {
        currentTop += focusedRowSpacing;
      }
    }

    _invalidateRowTargetOffsetCache();
    _rowTopOffsets = rowTopOffsets;
    // Equal extents keep their list, which the row reuse in _buildRows
    // compares by identity.
    if (!listEquals(rowExtents, _rowExtents)) _rowExtents = rowExtents;
    _overlayBottom = overlayBottom;
    _plainOverlayBottom = plainOverlayBottom;
  }

  @override
  AudioProducer get audioProducerId => AudioProducer.inlinePreview;

  @override
  Future<void> onAudioRevoked(RevokeReason reason) async {
    // Releases the Media3 preview only when it owned the player. The backend
    // is shared with main playback, which is what revokes the preview.
    _finishSharedPreview(releaseResources: true);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _rowsStale = true;
  }

  @override
  void didPushNext() {
    _noteLeavingHome();
    _finishSharedPreview(releaseResources: true);
  }

  @override
  void didPopNext() {
    // A screen above that hosted rows of its own took the preview over, and
    // gave it up when it closed.
    _audioArbiter.register(this);
    if (!_isHomeRouteActive()) return;
    _reassertNavigationCallbacks();
    // The screen above may have set the shared backdrop, and focus coming
    // back to the same card doesn't report it again.
    widget.onItemSelected(
      widget.selectedItemNotifier.value,
      preserveBackground: _isAyaMode(),
    );
    restoreReturnFocus();
  }

  @override
  void dispose() {
    routeLifecycleObserver.unsubscribe(this);
    _focusedGame.dispose();
    _screensaver.setHomePreviewActive(false);
    HardwareKeyboard.instance.removeHandler(_handleLateHardwareKey);
    FocusManager.instance.removeEarlyKeyEventHandler(_handleEarlyKey);
    _rowPrefetchDebounce?.cancel();
    _v2Expansion.dispose();
    _audioArbiter.unregister(this);
    appRouter.routerDelegate.removeListener(_onRouteChanged);
    _resizeCheckDebounce?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    if (PlatformDetection.isDesktop) {
      windowManager.removeListener(this);
    }
    FocusManager.instance.removeListener(_onGlobalFocusChanged);
    SettingsPanel.isOpenNotifier.removeListener(_onSettingsPanelOpenChanged);
    LeftSidebar.isFocusedNotifier.removeListener(_onGlobalFocusChanged);
    TopToolbar.isFocusedNotifier.removeListener(_onGlobalFocusChanged);
    BottomNavbar.isFocusedNotifier.removeListener(_onGlobalFocusChanged);
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _scrollOffsetNotifier.dispose();
    _activeFocusedRowNotifier.dispose();
    _v2AdditionalRatingsNotifier.dispose();
    for (final notifier in _carouselIndexes.values) {
      notifier.dispose();
    }
    _carouselBadgesNotifier.dispose();
    _mediaBarVisibleNotifier.dispose();
    _chromeFocusActiveNotifier.dispose();
    _chromeAudioActiveNotifier.dispose();
    _activePreviewKeyNotifier.dispose();
    _previewReadyNotifier.dispose();
    _isActivelyScrollingNotifier.dispose();
    _infoRevealedNotifier.dispose();
    if (identical(
      NavigationLayout.focusContentFromNavbarNotifier.value,
      _focusContentFromNavbar,
    )) {
      NavigationLayout.focusContentFromNavbarNotifier.value =
          _previousFocusContentFromNavbarCallback;
    }
    _scrollIdleTimer?.cancel();
    _activeFocusedRowNotifier.removeListener(_updateIsScrolledToTop);
    _mediaBarFocusNode.removeListener(_updateIsScrolledToTop);
    _mediaBarFocusNode.dispose();
    _returnHoldFocusNode.dispose();
    _activeFocusedRowNotifier.removeListener(_updateOffsets);
    widget.viewModel.removeListener(_onViewModelChanged);
    widget.mediaBarViewModel?.removeListener(_onMediaBarStateChanged);
    _mainPlaybackSub?.cancel();
    widget.prefs.removeListener(_onPreviewPrefsChanged);
    _rowKeys.clear();
    for (final controller in _rowHorizontalControllers.values) {
      controller.dispose();
    }
    _rowHorizontalControllers.clear();
    for (final glide in _rowGlides.values) {
      glide.dispose();
    }
    _rowGlides.clear();
    _disposeSharedPreview();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    final isBackground =
        state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden ||
        state == AppLifecycleState.detached ||
        (state == AppLifecycleState.inactive &&
            !PlatformDetection.isDesktop &&
            !PlatformDetection.isWeb);
    _isBackgrounded = isBackground;
    if (isBackground) {
      _rowPrefetchDebounce?.cancel();
      _finishSharedPreview(releaseResources: true);
    }
  }

  @override
  void onWindowBlur() {
    _windowHasFocus = false;
    _onGlobalFocusChanged();
  }

  @override
  void onWindowFocus() {
    _windowHasFocus = true;
    _onGlobalFocusChanged();
    _repairFocusAfterWindowReturn();
  }

  void _repairFocusAfterWindowReturn() {
    if (!_mayRestoreHomeFocus()) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_mayRestoreHomeFocus()) return;
      if (FocusManager.instance.primaryFocus != null) return;

      final rowIndex = _activeFocusedRowIndex;
      if (rowIndex != null) {
        final rowState = _rowStateOf(rowIndex);
        if (rowState != null) {
          rowState.requestFocusFromMemory();
          if (FocusManager.instance.primaryFocus != null) {
            return;
          }
        }
      }

      if (_isMediaBarIncluded()) {
        _mediaBarFocusNode.requestFocus();
        if (_mediaBarFocusNode.hasFocus) {
          return;
        }
      }

      _requestFocusToNavbar();
    });
  }

  void _onRouteChanged() {
    final path = appRouter.routerDelegate.currentConfiguration.uri.path;
    // Another host's list lives only as long as its route, so a route change
    // it sees is always a return to it, never a first visit.
    final wasOnHome =
        widget.hostRoute != Destinations.home ||
        (_lastObservedPath?.startsWith(widget.hostRoute) ?? false);
    _lastObservedPath = path;

    _mainPlaybackActive = _playbackManager.state.isPlaying;

    if (!_isHomeRouteActive()) {
      _finishSharedPreview(releaseResources: true);
      return;
    }

    // Only reset initial focus when entering home from a non-home route
    // (e.g. login, server select). Pop-back from /item should keep the
    // user's previous focus in place.
    if (!wasOnHome) {
      _mainPlaybackActive = _playbackManager.state.isPlaying;
      final shouldRebuild = _initialFocusResolved || _hasEverFocusedHomeContent;
      _initialFocusResolved = false;
      _hasEverFocusedHomeContent = false;
      if (mounted && shouldRebuild) {
        setState(() {});
      }
    }
  }

  bool _shouldRepairInitialFocusAfterMediaBarSync() {
    if (!_initialFocusResolved) return false;
    if (_hasEverFocusedHomeContent) return false;
    if (_isMediaBarIncluded()) return false;
    if (!_isHomeRouteActive()) return false;
    if (SettingsPanel.isOpenNotifier.value) return false;
    if (_activeFocusedRowIndex != null) return false;

    final primary = FocusManager.instance.primaryFocus;
    final primaryContext = primary?.context;
    if (primary == null || primaryContext == null) {
      return true;
    }

    final box = primaryContext.findRenderObject();
    if (box is! RenderBox) {
      return true;
    }

    final global = box.localToGlobal(Offset.zero);
    final navbarPosition = widget.prefs.get(UserPreferences.navbarPosition);
    final isTopNavbarFocus =
        navbarPosition == NavbarPosition.top && global.dy < 140;
    final isLeftSidebarFocus =
        navbarPosition == NavbarPosition.left && global.dx < 240;
    final isBottomNavbarFocus =
        navbarPosition == NavbarPosition.bottom &&
        BottomNavbar.isFocusedNotifier.value;
    return isTopNavbarFocus || isLeftSidebarFocus || isBottomNavbarFocus;
  }

  static bool _supportsPreview(AggregatedItem item, String mode) {
    // An outside title has nothing on the server, only its trailer, so it
    // plays that whichever kind of preview is on.
    if (item.serverId == 'seerr') {
      return !kIsWeb &&
          GetIt.instance<PluginSyncService>().tmdbDetailsAvailable &&
          outsideTitleOf(item) != null;
    }
    if (mode == UserPreferences.mediaPreviewTrailer) {
      return _trailerOwnerId(item) != null;
    }
    return item.type == 'Series' ||
        item.type == 'Movie' ||
        item.type == 'Episode' ||
        item.type == 'Video' ||
        item.type == 'MusicVideo';
  }

  /// Whose trailer a card plays. Episodes and seasons have none of their own,
  /// so they play their series'.
  static String? _trailerOwnerId(AggregatedItem item) {
    final id = switch (item.type) {
      'Movie' || 'Series' => item.id,
      'Episode' || 'Season' => item.rawData['SeriesId']?.toString(),
      _ => null,
    };
    return id == null || id.isEmpty ? null : id;
  }

  static String _previewKeyFor(AggregatedItem item, [int? rowIndex]) {
    // Two requests for one title are two cards, which mustn't grow together.
    final request = item.rawData['SeerrRequestId'];
    final id = request == null ? item.id : '${item.id}#$request';
    if (rowIndex != null) {
      return '${item.serverId}:$id:$rowIndex';
    }
    return '${item.serverId}:$id';
  }

  MediaServerClient? _clientForItem(AggregatedItem item) {
    final factory = GetIt.instance<MediaServerClientFactory>();
    final fromFactory = factory.getClientIfExists(item.serverId);
    if (fromFactory != null) {
      return fromFactory;
    }

    final active = GetIt.instance<MediaServerClient>();
    final normalizedActive = normalizeServerBaseUrl(active.baseUrl);
    final normalizedServerId = normalizeServerBaseUrl(item.serverId);
    if (normalizedActive.isNotEmpty &&
        normalizedServerId.isNotEmpty &&
        normalizedActive == normalizedServerId) {
      return active;
    }

    return null;
  }

  void _schedulePreview(
    AggregatedItem item, {
    required Duration delay,
    int? rowIndex,
  }) {
    final previewKey = _previewKeyFor(item, rowIndex);
    if (_activePreviewKey == previewKey ||
        _pendingPreviewKey == previewKey ||
        _endedPreviewKey == previewKey) {
      return;
    }
    _endedPreviewKey = null;

    _previewDelayTimer?.cancel();
    _previewDelayTimer = null;
    if (_activePreviewKey != null || _pendingPreviewKey != null) {
      _finishSharedPreview();
    }

    // Chrome focus is checked when the delay runs out, not here. A row reports
    // its new focus before the chrome state catches up, so the first card
    // entered from the toolbar would still see the toolbar's state.
    final previewMode = widget.prefs.resolveMediaPreviewMode();
    if (previewMode == UserPreferences.mediaPreviewOff ||
        !_supportsPreview(item, previewMode) ||
        _mainPlaybackActive) {
      return;
    }

    late final Timer thisTimer;
    thisTimer = Timer(delay, () async {
      if (!mounted || !_isHomeRouteActive()) {
        return;
      }
      if (!identical(_previewDelayTimer, thisTimer)) {
        return;
      }
      _previewStartScrollOffset = _scrollController.offset;
      _pendingPreviewKey = previewKey;
      await _startSharedPreview(item, previewKey);
    });
    _previewDelayTimer = thisTimer;
  }

  bool _isPreviewRequestActive(int requestId, String? previewKey) {
    return mounted &&
        requestId == _previewRequestId &&
        (previewKey == null ||
            _pendingPreviewKey == previewKey ||
            _activePreviewKey == previewKey) &&
        _isHomeRouteActive();
  }

  void _stopPreviewFor(AggregatedItem item, [int? rowIndex]) {
    final previewKey = _previewKeyFor(item, rowIndex);
    if (_endedPreviewKey == previewKey) _endedPreviewKey = null;
    _previewDelayTimer?.cancel();
    _previewDelayTimer = null;
    if ((_activePreviewKey == previewKey || _pendingPreviewKey == previewKey) &&
        mounted) {
      _finishSharedPreview();
    }
  }

  // A preview that ran its course leaves its card on the artwork. Swapping the
  // video out under a resting mouse reads as a fresh hover, so the card would
  // otherwise start it again.
  void _onPreviewCompleted() {
    _endedPreviewKey = _activePreviewKey;
    _finishSharedPreview();
  }

  void _finishSharedPreview({
    bool releaseResources = false,
    bool updateUi = true,
  }) {
    _previewDelayTimer?.cancel();
    _previewDelayTimer = null;
    _previewStopTimer?.cancel();
    _previewStopTimer = null;
    _previewRequestId++;
    if (!kIsWeb) {
      unawaited(_previewPlayer?.setVolume(0));
      _previewPlayer?.stop();
    }
    if (_previewUsingMedia3) {
      _previewUsingMedia3 = false;
      unawaited(_media3PreviewBackend!.release(previewOnly: true));
      _media3PreviewBackend.resetVolumeState();
    }
    Future<void>? appleTvReleased;
    if (_previewUsingAppleTv) {
      _previewUsingAppleTv = false;
      appleTvReleased = _releaseAppleTvPreviewPlayer();
    }
    if (releaseResources || kIsWeb) {
      _previewCompletedSub?.cancel();
      _previewCompletedSub = null;
      _disposePreviewPlayer();
      _previewController = null;
      unawaited(_releaseAppleTvPreviewPlayer());
    }

    if (_activePreviewKey != null ||
        _previewReady ||
        _pendingPreviewKey != null) {
      _activePreviewKey = null;
      _previewReady = false;
      _pendingPreviewKey = null;
    }
    _stopPreviewEncoding(after: appleTvReleased);
    _themeMusicService.setExternalAudioActive(false);
  }

  /// Disposes the player instead of stopping it. A stopped player keeps its
  /// stream loaded and rewinds to the start, and the requests that follow
  /// make the server start the transcode again right after it was told to stop.
  Future<void> _releaseAppleTvPreviewPlayer() {
    _appleTvPreviewCompletedSub?.cancel();
    _appleTvPreviewCompletedSub = null;
    final player = _appleTvPreviewPlayer;
    _appleTvPreviewPlayer = null;
    return player?.dispose() ?? Future<void>.value();
  }

  /// Tells the server to stop the preview's transcode. Scoped to the
  /// preview's own play session, so a running main playback transcode on the
  /// same device is left alone. Waits for [after], so a player that's still
  /// shutting down can't ask for the transcode again.
  void _stopPreviewEncoding({Future<void>? after}) {
    final client = _previewEncodingClient;
    final playSessionId = _previewPlaySessionId;
    _previewEncodingClient = null;
    _previewPlaySessionId = null;
    if (client == null || playSessionId == null) return;
    unawaited(
      (after ?? Future<void>.value())
          .then(
            (_) => client.playbackApi.stopActiveEncodings(
              deviceId: client.deviceInfo.id,
              playSessionId: playSessionId,
            ),
          )
          .catchError((_) {}),
    );
  }

  void _disposeSharedPreview() {
    _finishSharedPreview(releaseResources: true, updateUi: false);
  }

  Future<void> _startSharedPreview(
    AggregatedItem item,
    String previewKey,
  ) async {
    final mainPlaybackActive =
        _mainPlaybackActive || _playbackManager.state.isPlaying;
    if (_chromeFocusActive || mainPlaybackActive || !_isHomeRouteActive()) {
      _finishSharedPreview(releaseResources: true);
      return;
    }
    final requestId = ++_previewRequestId;

    _previewStopTimer?.cancel();
    if (kIsWeb) {
      _previewCompletedSub?.cancel();
      _previewCompletedSub = null;
      _disposePreviewPlayer();
      _previewController = null;
    } else {
      _previewPlayer?.stop();
    }
    if (_previewUsingMedia3) {
      await _media3PreviewBackend!.stop();
      _previewUsingMedia3 = false;
    }
    if (_previewUsingAppleTv) {
      await _releaseAppleTvPreviewPlayer();
      _previewUsingAppleTv = false;
    }
    _stopPreviewEncoding();
    _themeMusicService.setExternalAudioActive(true);

    try {
      final outsideTitle = outsideTitleOf(item);
      final client = outsideTitle == null ? _clientForItem(item) : null;
      if (outsideTitle == null && client == null) {
        _finishSharedPreview();
        return;
      }
      final playSessionId = '${DateTime.now().microsecondsSinceEpoch}';
      final source = outsideTitle != null
          ? await _resolveOutsideTrailer(outsideTitle)
          : widget.prefs.resolveMediaPreviewMode() ==
                UserPreferences.mediaPreviewTrailer
          ? await _resolvePreviewTrailer(client!, item, playSessionId)
          : await _resolvePreviewClip(client!, item, playSessionId);
      if (!_isPreviewRequestActive(requestId, null) || source == null) {
        return;
      }
      final previewUri = Uri.tryParse(source.url);
      if (previewUri == null ||
          !previewUri.hasScheme ||
          previewUri.host.isEmpty) {
        _finishSharedPreview();
        return;
      }
      final previewUrl = source.url;
      if (!source.youTube) {
        // Remembered so every finish path can tell the server to stop this
        // transcode instead of leaving the job to the idle reaper.
        _previewEncodingClient = client;
        _previewPlaySessionId = playSessionId;
      }

      final previewAudioEnabled = widget.prefs.get(
        UserPreferences.previewAudioEnabled,
      );
      final previewVolume = kIsWeb
          ? 0.0
          : (previewAudioEnabled ? _previewAudioLevel : 0.0);
      final useMedia3 = _useMedia3InlinePreview();
      final backend = useMedia3
          ? 'Media3'
          : PlatformDetection.useApplePreviewPlayer
          ? 'AVPlayer'
          : 'media_kit';
      _logPreview('${source.label} on $backend, $previewUrl');
      await _audioArbiter.acquire(AudioProducer.inlinePreview);

      if (!_isPreviewRequestActive(requestId, previewKey)) {
        return;
      }

      // Set the key to trigger the video widget once arbiter finishes aquire.
      _activePreviewKey = previewKey;
      _pendingPreviewKey = null;
      _previewReady = false;

      if (useMedia3) {
        _previewUsingMedia3 = true;
        await _media3PreviewBackend!.setVolume(previewVolume);
        if (!_isPreviewRequestActive(requestId, previewKey)) {
          return;
        }

        await _media3PreviewBackend
            .play(<String, dynamic>{
              'url': previewUrl,
              'mediaType': 'video',
              'preview': true,
              if (source.youTube)
                'headers': YouTubeStreamResolver.youtubeHeaders,
            })
            .timeout(_previewOpenTimeout);
        if (!_isPreviewRequestActive(requestId, previewKey)) {
          await _media3PreviewBackend.stop();
          return;
        }
      } else if (PlatformDetection.useApplePreviewPlayer) {
        _previewUsingMedia3 = false;
        _previewUsingAppleTv = true;
        final player = _ensureAppleTvSharedPreviewPlayer();
        await player
            .open(
              previewUrl,
              headers: source.youTube
                  ? YouTubeStreamResolver.youtubeHeaders
                  : null,
              volume: previewVolume,
              startPosition: source.start,
              audioLanguage: source.audioLanguage,
            )
            .timeout(_previewOpenTimeout);
        if (!_isPreviewRequestActive(requestId, previewKey)) {
          await player.stop();
          return;
        }
        await player.resume();
        if (!_isPreviewRequestActive(requestId, previewKey)) {
          await player.stop();
          return;
        }
      } else {
        _previewUsingMedia3 = false;
        final player = _ensureSharedPreviewPlayer();
        await player.setVolume(previewVolume);
        if (!_isPreviewRequestActive(requestId, previewKey)) {
          return;
        }

        // Cards are small, so a YouTube trailer gets a 720p variant.
        final media = await YouTubeStreamResolver.previewMedia(
          player,
          previewUrl,
          youTube: source.youTube,
          maxHeight: 720,
          audioLanguage: source.audioLanguage,
        );
        if (!_isPreviewRequestActive(requestId, previewKey)) {
          return;
        }
        await applyMpvClientCertificate(player, previewUrl);
        await player.open(media).timeout(_previewOpenTimeout);
        if (!_isPreviewRequestActive(requestId, previewKey)) {
          await player.stop();
          return;
        }

        if (previewAudioEnabled) {
          await player.setVolume(_previewAudioLevel);
          if (!_isPreviewRequestActive(requestId, previewKey)) {
            await player.stop();
            return;
          }
        }

        // A trailer plays once to its end, a clip loops until its time is up.
        await player.setPlaylistMode(
          source.trailer ? PlaylistMode.none : PlaylistMode.loop,
        );
        if (!_isPreviewRequestActive(requestId, previewKey)) {
          await player.stop();
          return;
        }

        // mpv reports a YouTube stream as playing a few seconds before any of
        // it arrives, so the card waits for it to move rather than go black.
        if (source.youTube) {
          final started = await player.stream.position
              .firstWhere((position) => position > Duration.zero)
              .timeout(_previewOpenTimeout)
              .then((_) => true, onError: (_) => false);
          if (!_isPreviewRequestActive(requestId, previewKey)) return;
          if (!started) {
            _logPreview('trailer never started');
            _finishSharedPreview();
            return;
          }
        }
      }
      if (!source.trailer) {
        _previewStopTimer = Timer(const Duration(seconds: 30), () {
          if (requestId == _previewRequestId &&
              _activePreviewKey == previewKey) {
            _logPreview('stopping at the 30 second limit');
            _onPreviewCompleted();
          }
        });
      }

      if (_isPreviewRequestActive(requestId, previewKey)) {
        _previewReady = true;
      }
    } catch (e) {
      if (_isPreviewRequestActive(requestId, previewKey)) {
        _logPreview('could not start', error: e);
        _finishSharedPreview();
      }
    }
  }

  void _logPreview(String message, {Object? error}) {
    if (!GetIt.instance.isRegistered<LogService>()) return;
    GetIt.instance<LogService>().playback(
      'Home preview: $message',
      error: error,
    );
  }

  AppleTvPreviewPlayer _ensureAppleTvSharedPreviewPlayer() {
    final existing = _appleTvPreviewPlayer;
    if (existing != null) {
      return existing;
    }
    final player = AppleTvPreviewPlayer();
    _appleTvPreviewPlayer = player;
    _appleTvPreviewCompletedSub = player.completedStream.listen((_) {
      if (_previewUsingAppleTv) {
        _onPreviewCompleted();
      }
    });
    return player;
  }

  void _disposePreviewPlayer() {
    final player = _previewPlayer;
    _previewPlayer = null;
    if (player != null) {
      unawaited(MpvPlayerRegistry.instance.dispose(player));
    }
  }

  Player _ensureSharedPreviewPlayer() {
    final existing = _previewPlayer;
    if (existing != null) {
      return existing;
    }

    final player = MpvPlayerRegistry.instance.create(
      configuration: const PlayerConfiguration(libass: false),
    );
    final platform = player.platform;
    if (platform is NativePlayer) {
      try {
        final dynamic native = platform;
        native.setProperty('network-timeout', '120');
      } catch (_) {}
    }
    _previewPlayer = player;
    // Clips loop, so only a trailer reaching its end gets here.
    _previewCompletedSub = player.stream.completed.listen((completed) {
      if (completed && _activePreviewKey != null) _onPreviewCompleted();
    });
    _previewController = VideoController(
      player,
      configuration: VideoControllerConfiguration(
        hwdec: _homePreviewHwdecSetting(),
      ),
    );
    return player;
  }

  String? _homePreviewHwdecSetting() {
    final hwDecodingEnabled = widget.prefs.get(
      UserPreferences.hardwareDecoding,
    );
    if (!hwDecodingEnabled) {
      return 'no';
    }
    if (PlatformDetection.isAndroid && PlatformDetection.isTV) {
      return 'auto';
    }
    if (PlatformDetection.isLinux) {
      return 'auto-safe';
    }
    return null;
  }

  /// The clip a card plays in media preview, from partway into the title.
  Future<_PreviewSource?> _resolvePreviewClip(
    MediaServerClient client,
    AggregatedItem item,
    String playSessionId,
  ) async {
    final target = await _resolvePreviewTargetItem(client, item);
    if (target == null) return null;
    final seekPosition = _previewSeekPosition(target);
    final protocol = target.mediaSources.firstOrNull?['Protocol'];
    return (
      url: _buildPreviewUrl(client, target, seekPosition, playSessionId),
      start: seekPosition,
      youTube: false,
      trailer: false,
      audioLanguage: null,
      label:
          'item ${target.id}, ${protocol ?? 'unknown'} source, start at '
          '${seekPosition.inSeconds}s',
    );
  }

  /// The trailer a card plays in trailer preview: a local one through the
  /// server's preview stream, otherwise the first YouTube one. The browser
  /// can't read YouTube's streams, so it only plays local trailers.
  Future<_PreviewSource?> _resolvePreviewTrailer(
    MediaServerClient client,
    AggregatedItem item,
    String playSessionId,
  ) async {
    final ownerId = _trailerOwnerId(item);
    if (ownerId == null) return null;

    try {
      final local = (await client.itemsApi.getLocalTrailers(ownerId))
          .firstOrNull;
      final localId = local?['Id']?.toString();
      if (local != null && localId != null && localId.isNotEmpty) {
        final trailer = AggregatedItem(
          id: localId,
          serverId: item.serverId,
          rawData: local,
        );
        return (
          url: _buildPreviewUrl(client, trailer, Duration.zero, playSessionId),
          start: Duration.zero,
          youTube: false,
          trailer: true,
          audioLanguage: null,
          label: 'local trailer $localId for $ownerId',
        );
      }
    } catch (_) {}
    if (kIsWeb) return null;

    var remote = ownerId == item.id ? item.rawData['RemoteTrailers'] : null;
    if (remote is! List || remote.isEmpty) {
      remote = (await client.itemsApi.getItem(ownerId))['RemoteTrailers'];
    }
    if (remote is! List) return null;
    for (final trailer in remote.whereType<Map>()) {
      final url = trailer['Url']?.toString();
      if (url == null) continue;
      final source = await _youTubeTrailerSource(url, ownerId);
      if (source != null) return source;
    }
    return null;
  }

  /// An outside title's trailer, as Moonbase finds it on TMDB.
  Future<_PreviewSource?> _resolveOutsideTrailer(
    ({String type, String? tmdbId, String? imdbId}) title,
  ) async {
    final details = await GetIt.instance<TmdbRepository>().titleDetails(
      type: title.type,
      tmdbId: title.tmdbId,
      imdbId: title.imdbId,
    );
    final url = details?['trailerUrl'] as String?;
    if (url == null) return null;
    return _youTubeTrailerSource(url, title.tmdbId ?? title.imdbId ?? '');
  }

  Future<_PreviewSource?> _youTubeTrailerSource(
    String url,
    String owner,
  ) async {
    if (YouTubeStreamResolver.extractVideoId(url) == null) return null;
    final stream = await YouTubeStreamResolver.resolveFromUrl(url);
    if (stream == null) return null;
    return (
      url: stream.url,
      start: Duration.zero,
      youTube: true,
      trailer: true,
      audioLanguage: stream.audioLanguage,
      label: 'YouTube trailer $url for $owner',
    );
  }

  Future<AggregatedItem?> _resolvePreviewTargetItem(
    MediaServerClient client,
    AggregatedItem item,
  ) async {
    try {
      String targetId = item.id;
      Map<String, dynamic> fallbackRawData = item.rawData;

      if (item.type == 'Series') {
        // try NextUp to respect user progress, and avoid empty folder search
        final nextUpData = await client.itemsApi.getNextUp(
          seriesId: item.id,
          limit: 1,
        );
        final nextUpItems = (nextUpData['Items'] as List?)
            ?.cast<Map<String, dynamic>>()
            .toList();

        if (nextUpItems != null && nextUpItems.isNotEmpty) {
          final nextUp = nextUpItems.first;
          // Skip specials (Season 0) if they appear in Next Up
          if ((nextUp['ParentIndexNumber'] as int?) != 0) {
            targetId = nextUp['Id']?.toString() ?? '';
            fallbackRawData = nextUp;
          }
        }

        // If we still only have the Series ID, we couldn't find a valid episode
        if (targetId == item.id) return null;
      }

      try {
        final itemData = await client.itemsApi.getItem(targetId);
        return AggregatedItem(
          id: targetId,
          serverId: item.serverId,
          rawData: itemData,
        );
      } catch (_) {
        return AggregatedItem(
          id: targetId,
          serverId: item.serverId,
          rawData: fallbackRawData,
        );
      }
    } catch (_) {
      return null;
    }
  }

  Duration _previewSeekPosition(AggregatedItem item) {
    final resume = _playbackPositionFromRaw(item);
    if (resume != null && resume > Duration.zero) {
      return resume;
    }

    final duration = item.runtime;
    if (duration != null && duration > Duration.zero) {
      // If the video is shorter than 15 minutes, start at 0 instead of 3 mins
      if (duration < const Duration(minutes: 15)) {
        return Duration.zero;
      }
    }

    return const Duration(minutes: 3);
  }

  Duration? _playbackPositionFromRaw(AggregatedItem item) {
    final userData = item.rawData['UserData'];
    if (userData is! Map) {
      return item.playbackPosition;
    }

    final rawTicks = userData['PlaybackPositionTicks'];
    if (rawTicks is num && rawTicks > 0) {
      return Duration(microseconds: rawTicks.toInt() ~/ 10);
    }

    return item.playbackPosition;
  }

  String _buildPreviewUrl(
    MediaServerClient client,
    AggregatedItem item,
    Duration startPosition,
    String playSessionId,
  ) {
    if (item.id.isEmpty) return '';

    final baseUri = Uri.tryParse(client.baseUrl.trim());
    if (baseUri == null || !baseUri.hasScheme || baseUri.host.isEmpty) {
      return '';
    }

    final firstSourceId = item.mediaSources.isNotEmpty
        ? item.mediaSources.first['Id']?.toString()
        : null;
    // A channel item's lone placeholder source can't be transcoded by id, so
    // it's left off and the server picks the file it probes.
    final mediaSourceId =
        MediaStreamResolver.isStreamlessStaticSource(
          item.rawData,
          firstSourceId,
        )
        ? null
        : firstSourceId;
    final audioIndex = _getPreferredAudioIndex(item);
    final startTicks = startPosition.inMicroseconds * 10;
    // AVPlayer never reaches readyToPlay on a growing progressive transcode,
    // so the preview stays blank until the open times out. HLS is the form
    // AVFoundation reads natively, so the Apple preview player asks for the
    // segmented version of the same request.
    final usesHlsPreview = !kIsWeb && PlatformDetection.useApplePreviewPlayer;
    final streamPath = kIsWeb
        ? 'stream.mp4'
        : usesHlsPreview
        ? 'master.m3u8'
        : 'stream';
    final params = <String, String>{
      'Static': 'false',
      // The transcode is registered against these two, and stopping it later
      // looks it up the same way.
      'PlaySessionId': playSessionId,
      if (client.deviceInfo.id.isNotEmpty) 'DeviceId': client.deviceInfo.id,
      'videoCodec': 'h264',
      'audioCodec': 'aac',
      'maxVideoBitDepth': '8',
      'videoBitRate': '4000000',
      'maxWidth': '1280',
      'maxHeight': '720',
      'audioBitRate': '96000',
      'audioChannels': '2',
      // No subtitle index is asked for, so leaving Drop off burns nothing in.
      if (client.serverType.supportsSubtitleDrop) 'subtitleMethod': 'Drop',
      if (kIsWeb) 'container': 'mp4',
      if (kIsWeb) 'TranscodingContainer': 'mp4',
      // The server copies this into the segment urls it writes and then refuses
      // its own segment for carrying it, so every segment fails. The Apple
      // player seeks to the same offset after it opens instead.
      if (startTicks > 0 && !usesHlsPreview) 'StartTimeTicks': '$startTicks',
      'MediaSourceId': ?mediaSourceId,
      'AudioStreamIndex': ?audioIndex?.toString(),
      if (client.accessToken != null)
        client.serverType.tokenQueryParam: client.accessToken!,
    };

    final normalizedBasePath = baseUri.path.endsWith('/')
        ? baseUri.path.substring(0, baseUri.path.length - 1)
        : baseUri.path;
    final fullPath = '$normalizedBasePath/Videos/${item.id}/$streamPath';

    return baseUri.replace(path: fullPath, queryParameters: params).toString();
  }

  int? _getPreferredAudioIndex(AggregatedItem item) {
    final allAudio = item.mediaStreams
        .where((s) => s['Type'] == 'Audio')
        .toList();
    if (allAudio.isEmpty) return null;

    final preferred = widget.prefs
        .get(UserPreferences.defaultAudioLanguage)
        .trim();
    List<Map<String, dynamic>> candidates = [];

    // find tracks matching the preferred language
    if (preferred.isNotEmpty) {
      final norm = normalizeLanguage(preferred);
      final iso3 = toIso3Language(norm);
      candidates = allAudio.where((s) {
        final lang = (s['Language'] as String?)?.trim();
        return languageMatchesPreferred(lang, norm, iso3);
      }).toList();
    }

    // if no language matches (or no preference set), use all audio tracks
    final finalPool = candidates.isNotEmpty ? candidates : allAudio;

    // return if only one option remains
    if (finalPool.length == 1) return finalPool.first['Index'] as int?;

    // Tie breaker selection
    // Prefer tracks not marked as Commentary or Audio Description
    // Prefer the track marked as Default
    // Prefer the lowest index
    final bestMatch = finalPool.firstWhere(
      (s) =>
          s['IsCommentary'] != true &&
          s['IsAudioDescription'] != true &&
          s['IsDefault'] == true,
      orElse: () => finalPool.firstWhere(
        (s) => s['IsCommentary'] != true && s['IsAudioDescription'] != true,
        orElse: () => finalPool.first,
      ),
    );

    return bestMatch['Index'] as int?;
  }

  bool _isMediaBarIncluded() {
    if (!_isMediaBarEnabledByMode()) {
      return false;
    }

    final mediaBarState = widget.mediaBarViewModel!.state;
    return mediaBarState is MediaBarLoading ||
        mediaBarState is MediaBarError ||
        (mediaBarState is MediaBarReady && mediaBarState.items.isNotEmpty);
  }

  late final _route = RouteListener.routeOf(context);

  bool get isOnTop => _route?.isCurrent ?? true;

  bool _isHomeRouteActive() {
    // Other hosts are pushed over Home, and a push leaves the router's
    // location on Home's path, so only their own route can tell.
    final hostIsHome = widget.hostRoute == Destinations.home;
    final path = appRouter.routerDelegate.currentConfiguration.uri.path;
    final onHomePath =
        path == widget.hostRoute || path.startsWith('${widget.hostRoute}/');
    if ((hostIsHome && !onHomePath) || !mounted) return false;
    return isOnTop;
  }

  bool _mayRestoreHomeFocus() {
    return _isHomeRouteActive() &&
        !SettingsPanel.isOpenNotifier.value &&
        !OverlaySheetController.hasOpenSheet;
  }

  /// Whether the page around the rows is laid out for Modern rows, as All
  /// rows' look decides. Each row lays itself out from its own [HomeRowLook].
  bool _pageUsesModernLayout() =>
      HomeRowLook.forAll(widget.prefs.homeRowsSettings).modernSpacing;

  bool _modernSpacing(HomeRow row) =>
      HomeRowLook.of(row, widget.prefs).modernSpacing;

  PosterSize _homePosterSize() => widget.prefs.get(UserPreferences.posterSize);

  /// Whether the page has the band at the top where Classic rows show the
  /// focused item's details: while any row shows them there. It only shows
  /// while such a row has focus.
  bool _showHomeRowDetails() {
    final rows = widget.viewModel.rows;
    if (rows.isEmpty) {
      return HomeRowLook.forAll(widget.prefs.homeRowsSettings).details ==
          HomeRowDetails.topBand;
    }
    return rows.any(
      (row) =>
          HomeRowLook.of(row, widget.prefs).details == HomeRowDetails.topBand,
    );
  }

  /// Whether [rowIndex] shows its focused item's details in the top band.
  /// With no rows yet, All rows decides.
  bool _rowShowsBand(int? rowIndex) {
    final rows = widget.viewModel.rows;
    if (rowIndex == null || rowIndex >= rows.length) {
      return _showHomeRowDetails();
    }
    return HomeRowLook.of(rows[rowIndex], widget.prefs).details ==
        HomeRowDetails.topBand;
  }

  void _prefetchV2FocusedImage(
    AggregatedItem item, {
    required double v2ImageHeight,
    required double v2FocusedWidth,
    required bool useSeriesThumbs,
    ImageFetchPriority priority = ImageFetchPriority.normal,
  }) {
    if (!mounted || PlatformDetection.useMobileUi) return;

    if (_v2FocusPrefetchedUrls.length > 800) {
      _v2FocusPrefetchedUrls.clear();
    }

    final requestScale = artworkDevicePixelRatio(
      MediaQuery.devicePixelRatioOf(context),
    );
    final imageApi = widget.viewModel.imageApiForServer(item.serverId);
    final url = _resolveV2FocusedImageUrl(
      item,
      imageApi,
      v2ImageHeight,
      useSeriesThumbs,
      requestScale,
      isPrefetch: true,
    );
    if (url == null || url.isEmpty) return;
    if (!_v2FocusPrefetchedUrls.add(url)) return;
    unawaited(
      BoundedNetworkImage.precache(
        context,
        url,
        layoutWidth: v2FocusedWidth,
        maxWidth: MediaCard.decodeMaxWidthFor(v2FocusedWidth / v2ImageHeight),
        priority: priority,
      ).catchError((_) {
        _v2FocusPrefetchedUrls.remove(url);
      }),
    );
  }

  void _prefetchV2FocusNeighbors({
    required HomeRow row,
    required int focusedIndex,
    required double v2ImageHeight,
    required double v2FocusedWidth,
    required bool useSeriesThumbs,
  }) {
    final items = row.items;
    for (final offset in const [1, -1]) {
      final i = focusedIndex + offset;
      if (i < 0 || i >= items.length) continue;
      _prefetchV2FocusedImage(
        items[i],
        v2ImageHeight: v2ImageHeight,
        v2FocusedWidth: v2FocusedWidth,
        useSeriesThumbs: useSeriesThumbs,
      );
    }
  }

  /// Rows this far from the focused one warm their lead image when built.
  /// Every row in the cache extent used to, which at a cold start put about
  /// fifteen landscape decodes in the same batch as the visible posters.
  static const _v2LeadPrefetchRowDistance = 2;

  void _prefetchV2RowLeadImage({
    required HomeRow row,
    required int rowIndex,
    required double v2ImageHeight,
    required double v2FocusedWidth,
    required bool useSeriesThumbs,
  }) {
    if (row.isAudio || row.items.isEmpty) return;
    final focusedRow = _activeFocusedRowIndex ?? 0;
    if ((rowIndex - focusedRow).abs() > _v2LeadPrefetchRowDistance) return;
    _prefetchV2FocusedImage(
      row.items.first,
      v2ImageHeight: v2ImageHeight,
      v2FocusedWidth: v2FocusedWidth,
      useSeriesThumbs: useSeriesThumbs,
      priority: ImageFetchPriority.low,
    );
  }

  void _primeV2FocusedRatings(AggregatedItem item) {
    if (!widget.prefs.get(UserPreferences.homeRowsEnableAdditionalRatings)) {
      return;
    }

    final itemKey = _previewKeyFor(item);
    if (_v2AdditionalRatingsByKey.containsKey(itemKey)) {
      return;
    }
    if (_v2RatingsRequests.containsKey(itemKey)) {
      return;
    }

    final request = _loadV2FocusedRatings(item, itemKey).whenComplete(() {
      _v2RatingsRequests.remove(itemKey);
    });
    _v2RatingsRequests[itemKey] = request;
  }

  Future<void> _loadV2FocusedRatings(
    AggregatedItem item,
    String itemKey,
  ) async {
    final clientFactory = GetIt.instance<MediaServerClientFactory>();
    final resolveClient =
        clientFactory.getClientIfExists(item.serverId) ??
        clientFactory.getActiveClient();

    final result = await GetIt.instance<MdbListRepository>().getRatingsForItem(
      item,
      resolveClient: resolveClient,
      episodeRatingsEnabled: widget.prefs.canFetchEpisodeRatingsFor(
        UserPreferences.homeRowsRatings,
      ),
    );
    if (!mounted || result == null || result.isEmpty) {
      return;
    }

    _v2AdditionalRatingsNotifier.value = {
      ..._v2AdditionalRatingsByKey,
      itemKey: result,
    };
  }

  double _mediaBarHeight() {
    final size = MediaQuery.sizeOf(context);
    final screenHeight = size.height;
    final screenWidth = size.width;

    if (activeMediaBarLayout(widget.prefs)?.height case final share?) {
      return screenHeight * share;
    }

    if (_isBannerMode()) {
      if (PlatformDetection.isTV) return 320.0;
      if (!PlatformDetection.useMobileUi) return 240.0;
      return 200.0;
    }

    if (_isAyaMode()) {
      return screenHeight * 0.65;
    }

    if (!PlatformDetection.useMobileUi) {
      return screenHeight;
    }

    final isLandscape = screenWidth > screenHeight;
    if (isLandscape) {
      return screenHeight;
    }

    final mediaBarMode = drawnMediaBarMode(widget.prefs, effective: true);
    if (mediaBarMode == UserPreferences.mediaBarModeMakd) {
      return screenHeight;
    }

    return screenHeight * 0.55;
  }

  /// The bar's slot with no row peeking: its height, plus the top bar Banner
  /// starts below or the room Aya keeps around its frame.
  double _mediaBarSlot() {
    final height = _mediaBarHeight();
    if (_isBannerMode()) return height + topBarInset(context, widget.prefs);
    if (_isAyaMode()) {
      return height +
          AyaMediaBar.insets(context, widget.prefs, height).vertical;
    }
    return height;
  }

  /// The media bar's slot in the list. A peeking first row starts higher up,
  /// over the bottom of the bar.
  double _mediaBarExtent() =>
      _rowPeek > 0 ? _peekedBarHeight() - _rowPeek : _mediaBarSlot();

  /// How tall the bar draws under a peeking row: the whole screen, or the
  /// slot a theme's tree gives it.
  double _peekedBarHeight() =>
      activeMediaBarLayout(widget.prefs)?.height == null
      ? MediaQuery.sizeOf(context).height
      : _mediaBarSlot();

  /// Places the middle of the first row's artwork on the bottom edge of the
  /// bar when Peek Home Rows is on. MakD off TV starts the rows at 65%
  /// instead, and phones only peek under MakD.
  void _computeRowPeek(
    List<HomeRow> rows,
    List<double> rowExtents,
    PosterSize posterSize,
  ) {
    _rowPeek = 0;
    _rowPeekCover = 0;
    final prefs = widget.prefs;
    final mode = drawnMediaBarMode(prefs, effective: true);
    final makd = mode == UserPreferences.mediaBarModeMakd;
    // Phones have no Peek Home Rows setting, and MakD's first row always peeks
    // there.
    final peeks = PlatformDetection.useMobileUi
        ? makd
        : prefs.get(UserPreferences.mediaBarRowPeek) &&
              UserPreferences.mediaBarModeAllowsRowPeek(mode);
    if (!peeks ||
        expandedHomeRows(prefs) ||
        !_isMediaBarIncluded() ||
        rows.isEmpty) {
      return;
    }
    if (!PlatformDetection.isTV && makd) {
      // A bottom navbar floats over the foot of the screen, so the row's
      // title starts above it.
      _rowPeek = _rowPeekCover = math.max(
        MakdMetrics(MediaQuery.sizeOf(context)).classicPeek,
        _bottomNavbarInset() + _rowHeaderHeight(rows.first),
      );
      return;
    }
    final row = rows.first;
    final metadataScale = _desktopUiScaleFactor();
    final imageHeight = _rowImageHeight(row, posterSize, prefs);
    final slack = (rowExtents.first - _rowContentHeight(row, posterSize, prefs))
        .clamp(0.0, double.infinity);
    final extraTopPadding = isHomeRowModern(row, prefs)
        ? slack * 0.1
        : slack / 2;
    final header = _rowPeekHeaderRowId == row.id && _rowPeekHeader != null
        ? _rowPeekHeader!
        : _rowHeaderHeight(row);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final measured = _measureFirstRowHeader();
      if (measured == null || (measured - header).abs() < 0.5) return;
      setState(() {
        _rowPeekHeaderRowId = row.id;
        _rowPeekHeader = measured;
      });
    });
    _rowPeekCover = header + (5.0 * metadataScale) + imageHeight / 2;
    _rowPeek = extraTopPadding + _rowPeekCover;
  }

  /// How far the first row's cards sit below the top of its title band, or
  /// null before both are laid out.
  double? _measureFirstRowHeader() {
    final container =
        _rowContainerKey(0).currentContext?.findRenderObject() as RenderBox?;
    final cards = _rowKey(0).currentContext?.findRenderObject() as RenderBox?;
    if (container == null ||
        cards == null ||
        !container.attached ||
        !cards.attached) {
      return null;
    }
    return cards.localToGlobal(Offset.zero, ancestor: container).dy;
  }

  /// Height of the title band _buildTitledRow puts above a row's cards, used
  /// until the real one is measured.
  double _rowHeaderHeight(HomeRow row) {
    final textTheme = Theme.of(context).textTheme;
    final textScaler = MediaQuery.textScalerOf(context);
    double lineHeight(TextStyle? style) {
      final painter = TextPainter(
        text: TextSpan(text: 'Hg', style: style),
        textDirection: TextDirection.ltr,
        textScaler: textScaler,
      )..layout();
      final height = painter.height;
      painter.dispose();
      return height;
    }

    final subtitle = _rowSubtitle(row, AppLocalizations.of(context));
    return (_modernSpacing(row) ? 7.0 : 24.0) +
        lineHeight(
          textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ) +
        (subtitle != null && subtitle.isNotEmpty
            ? (row.id == 'mdblist_watching_now' ? 14.0 : 2.0) +
                  lineHeight(textTheme.bodySmall)
            : 0.0);
  }

  /// The tallest artwork in a row, which sets the height of its cards.
  double _rowImageHeight(
    HomeRow row,
    PosterSize posterSize,
    UserPreferences prefs,
  ) {
    final platformScale = homeRowPlatformScale(_desktopUiScaleFactor());
    if (isHomeRowModern(row, prefs)) {
      return modernImageHeight(posterSize, platformScale);
    }
    final rowImageType = isSeerrFilterRow(row)
        ? ImageType.thumb
        : homeRowImageTypeForRow(row, prefs);
    var maxImageHeight = 0.0;
    for (final item in row.items) {
      final aspectRatio = aspectRatioForRowItem(item, row, rowImageType);
      final imageHeight =
          (aspectRatio > 1
              ? posterSize.landscapeHeight.toDouble()
              : posterSize.portraitHeight.toDouble()) *
          platformScale;
      if (imageHeight > maxImageHeight) maxImageHeight = imageHeight;
    }
    return maxImageHeight == 0.0
        ? posterSize.portraitHeight.toDouble() * platformScale
        : maxImageHeight;
  }

  bool _isBookshelfMode() {
    if (widget.mediaBarViewModel == null) return false;
    final mode = drawnMediaBarMode(widget.prefs, effective: true);
    return mode == UserPreferences.mediaBarModeBookshelf ||
        mode == UserPreferences.mediaBarModeGallery;
  }

  bool _isBannerMode() {
    if (widget.mediaBarViewModel == null) return false;
    final mode = drawnMediaBarMode(widget.prefs, effective: true);
    return mode == UserPreferences.mediaBarModeBanner;
  }

  bool _isAyaMode() {
    if (widget.mediaBarViewModel == null) return false;
    final mode = drawnMediaBarMode(widget.prefs, effective: true);
    return mode == UserPreferences.mediaBarModeAya;
  }

  double _pinnedInfoCollapseOffset() {
    return (_mediaBarExtent() - (_pinTransitionDistance / 2)).clamp(
      0.0,
      double.infinity,
    );
  }

  Future<void> _revealAndScrollToPinnedInfo({
    bool ignoreScrollCooldown = false,
    bool fromMouseHover = false,
  }) async {
    if (_infoRevealed) return;
    if (!_showHomeRowDetails()) return;

    final now = DateTime.now();
    if (!ignoreScrollCooldown &&
        _lastScrollTime != null &&
        now.difference(_lastScrollTime!).inMilliseconds < 350) {
      return;
    }

    // The hero belongs to the media bar until the user deliberately moves
    // down into the rows. A tile that takes focus on its own at startup must
    // not paint the info band over it.
    if ((fromMouseHover || !_verticalNavInFlight) &&
        _isMediaBarIncluded() &&
        !_isBannerMode() &&
        _scrollController.hasClients &&
        _scrollController.offset < _pinnedInfoCollapseOffset()) {
      return;
    }

    if (mounted) {
      _infoRevealed = true;
    }
  }

  void _navigateFromMediaBarToNavbar() {
    widget.onItemSelected(null, preserveBackground: _isAyaMode());
    if (_scrollController.hasClients && _scrollController.offset > 0) {
      unawaited(
        _scrollController.animateTo(
          0,
          duration: _focusHandoffDuration,
          curve: _focusHandoffCurve,
        ),
      );
    }
    final onUpFromTop = widget.onUpFromTop;
    if (onUpFromTop != null) {
      onUpFromTop();
      return;
    }
    _requestFocusToNavbar();
  }

  /// Focus back on the rows, on the row and card they last had.
  void focusRows() => _focusContentFromNavbar();

  void _focusContentFromNavbar() {
    if (!_mayRestoreHomeFocus()) return;

    if (_isMediaBarIncluded()) {
      if (mounted && !_mediaBarVisible) {
        super.setState(() => _mediaBarVisible = true);
      }
      if (_mediaBarFocusNode.context != null) {
        _mediaBarFocusNode.requestFocus();
      } else {
        _requestMediaBarFocus(force: true);
      }
      return;
    }

    final activeRow = _activeFocusedRowIndex;
    if (activeRow != null && _requestRowFocusFromMemory(activeRow)) {
      return;
    }

    final rows = widget.viewModel.rows;
    for (var rowIndex = 0; rowIndex < rows.length; rowIndex++) {
      if (!_rowHasFocusableItems(rows[rowIndex])) continue;
      if (_requestRowFocusFromMemory(rowIndex, preferredIndex: 0)) {
        return;
      }
    }

    _ensureInitialHomeFocus(rows);
  }

  void _requestFocusToNavbar({int attempt = 0}) {
    if (!mounted) return;
    final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
    if (focusNavbar != null) {
      focusNavbar();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final navbarPosition = widget.prefs.get(UserPreferences.navbarPosition);
        final primary = FocusManager.instance.primaryFocus;
        final ctx = primary?.context;
        if (primary != null && ctx != null) {
          final box = ctx.findRenderObject();
          if (box is RenderBox) {
            final global = box.localToGlobal(Offset.zero);
            final isTopNavbarFocus =
                navbarPosition == NavbarPosition.top && global.dy < 120;
            final isLeftSidebarFocus =
                navbarPosition == NavbarPosition.left && global.dx < 220;
            final isBottomNavbarFocus =
                navbarPosition == NavbarPosition.bottom &&
                BottomNavbar.isFocusedNotifier.value;
            if (isTopNavbarFocus || isLeftSidebarFocus || isBottomNavbarFocus) {
              return;
            }
          }
        }
        if (attempt < 4) {
          _requestFocusToNavbar(attempt: attempt + 1);
        } else {
          // The navbar callback never landed, likely stale or disposed
          // chrome. The content wrappers are all skipTraversal, so
          // directional traversal can't reach the navbar either. Put focus
          // back on content rather than letting it evaporate.
          _focusFirstAvailableHomeTarget(allowNavbarFallback: false);
        }
      });
      return;
    }
    if (attempt < 4) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _requestFocusToNavbar(attempt: attempt + 1);
      });
    } else {
      _focusFirstAvailableHomeTarget(allowNavbarFallback: false);
    }
  }

  Future<void> _moveFocusFromMediaBarToRows() async {
    if (!_mediaBarFocusNode.hasFocus) {
      return;
    }

    if (!_isMediaBarIncluded()) {
      FocusScope.of(context).nextFocus();
      return;
    }
    _finishSharedPreview(releaseResources: true);
    _forceRevealOnNextRowFocusFromMediaBar = true;
    if (mounted &&
        _mediaBarVisible &&
        !_isBannerMode() &&
        !_isAyaMode() &&
        !_isBookshelfMode()) {
      _mediaBarVisible = false;
    }
    // Focus moves right away and the row's own scroll clears the bar, so a
    // second Down during the scroll isn't lost.
    await _focusAdjacentRowItem(widget.viewModel.rows, -1, 1);
  }

  void _onHomeRowTileFocused(AggregatedItem? item) {
    final forceReveal = _forceRevealOnNextRowFocusFromMediaBar;
    _forceRevealOnNextRowFocusFromMediaBar = false;
    widget.onItemSelected(item);
    unawaited(_revealAndScrollToPinnedInfo(ignoreScrollCooldown: forceReveal));
    _finishSharedPreview();
  }

  Future<void> _moveFocusFromRowsToMediaBar() async {
    // This path scrolls to the top on its own, so drop the return anchor
    // rather than let the delayed realign pull back down.
    _returnScrollRowId = null;
    final generation = ++_verticalNavGeneration;
    _verticalNavInFlight = true;
    try {
      _finishSharedPreview(releaseResources: true);
      widget.onItemSelected(null, preserveBackground: _isAyaMode());
      if (mounted) {
        super.setState(() {
          _infoRevealedNotifier.value = false;
          _mediaBarVisible = true;
          _activeFocusedRowIndex = null;
          _updateOffsets();
        });
      }
      if (!_isMediaBarIncluded()) {
        _navigateFromMediaBarToNavbar();
        return;
      }

      // Focus the bar before scrolling, so a quick Down comes back to the
      // first row instead of skipping ahead from the row that still had focus.
      if (_mediaBarFocusNode.context != null) {
        _mediaBarFocusNode.requestFocus();
      }

      if (_scrollController.hasClients && _scrollController.offset > 0) {
        // Start after the frame this call scheduled, which rebuilds the media
        // bar. Started now, the scroll's first tick lands on that slow frame
        // and the move opens with a jump.
        await WidgetsBinding.instance.endOfFrame;
        if (!mounted ||
            generation != _verticalNavGeneration ||
            !_scrollController.hasClients) {
          return;
        }
        await _animateRowScroll(0);
      }

      if (!mounted ||
          generation != _verticalNavGeneration ||
          _mediaBarFocusNode.hasFocus) {
        return;
      }

      final navComplete = Completer<void>();
      late final VoidCallback focusListener;
      focusListener = () {
        if (_mediaBarFocusNode.hasFocus && !navComplete.isCompleted) {
          navComplete.complete();
        }
      };
      _mediaBarFocusNode.addListener(focusListener);

      _requestMediaBarFocus(force: true);

      if (_mediaBarFocusNode.hasFocus && !navComplete.isCompleted) {
        navComplete.complete();
      }

      await navComplete.future.timeout(
        const Duration(milliseconds: 450),
        onTimeout: () {},
      );
      _mediaBarFocusNode.removeListener(focusListener);

      if (mounted &&
          generation == _verticalNavGeneration &&
          !_mediaBarFocusNode.hasFocus) {
        if (!_mediaBarVisible) {
          super.setState(() => _mediaBarVisible = true);
        }
        _requestMediaBarFocus(force: true);
      }
    } finally {
      if (generation == _verticalNavGeneration) _verticalNavInFlight = false;
    }
  }

  void _requestMediaBarFocus({int attempt = 0, bool force = false}) {
    if (!mounted ||
        (!force && _initialFocusResolved) ||
        !_isMediaBarIncluded()) {
      return;
    }
    if (!_isHomeRouteActive()) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_isMediaBarIncluded()) return;
      if (!_isHomeRouteActive()) return;

      if (_mediaBarFocusNode.context == null) {
        if (attempt < 8) {
          Future<void>.delayed(const Duration(milliseconds: 50), () {
            if (!mounted) return;
            _requestMediaBarFocus(attempt: attempt + 1, force: force);
          });
        }
        return;
      }

      _mediaBarFocusNode.requestFocus();
      if (_mediaBarFocusNode.hasFocus) {
        _initialFocusResolved = true;
        return;
      }

      if (attempt < 8) {
        Future<void>.delayed(const Duration(milliseconds: 50), () {
          if (!mounted) return;
          _requestMediaBarFocus(attempt: attempt + 1, force: force);
        });
      }
    });
  }

  GlobalKey _rowKey(int rowIndex) {
    return _rowKeys.putIfAbsent(_rowIdForIndex(rowIndex), () => GlobalKey());
  }

  GlobalKey _rowContainerKey(int rowIndex) {
    return _rowContainerKeys.putIfAbsent(
      _rowIdForIndex(rowIndex),
      () => GlobalKey(),
    );
  }

  String _rowIdForIndex(int rowIndex) {
    final rows = widget.viewModel.rows;
    if (rowIndex >= 0 && rowIndex < rows.length) return rows[rowIndex].id;
    return '__row_$rowIndex';
  }

  ScrollController _rowHorizontalController(int rowIndex) {
    final rowId = _rowIdForIndex(rowIndex);
    return _rowHorizontalControllers.putIfAbsent(rowId, () {
      final controller = ScrollController(
        initialScrollOffset: _rowHorizontalOffsetsById[rowId] ?? 0.0,
      );
      controller.addListener(() => _onRowScrolled(rowId, controller));
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _maybeLoadMoreForRow(rowId, controller);
      });
      return controller;
    });
  }

  RowGlide _rowGlide(int rowIndex) => _rowGlides.putIfAbsent(
    _rowIdForIndex(rowIndex),
    () => RowGlide(widget.prefs),
  );

  static const double _loadMoreTriggerDistance = 600.0;

  Timer? _resizeCheckDebounce;

  @override
  void didChangeMetrics() {
    super.didChangeMetrics();
    _resizeCheckDebounce?.cancel();
    _resizeCheckDebounce = Timer(const Duration(milliseconds: 150), () {
      if (!mounted) return;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _checkAllRowsFillViewport();
      });
    });
  }

  void _onRowScrolled(String rowId, ScrollController controller) {
    if (!controller.hasClients) return;
    _rowHorizontalOffsetsById[rowId] = controller.offset;
    _maybeLoadMoreForRow(rowId, controller);
  }

  bool _maybeLoadMoreForRow(String rowId, ScrollController controller) {
    if (!controller.hasClients) return false;
    final rowIndex = widget.viewModel.rows.indexWhere((r) => r.id == rowId);
    if (rowIndex < 0) return false;
    if (!widget.viewModel.rows[rowIndex].hasMore) return false;
    final remaining = controller.position.maxScrollExtent - controller.offset;
    if (remaining > _loadMoreTriggerDistance) return false;
    widget.viewModel.loadMoreForRow(rowIndex);
    return true;
  }

  void _checkAllRowsFillViewport() {
    final rows = widget.viewModel.rows;
    for (final entry in _rowHorizontalControllers.entries) {
      final controller = entry.value;
      final count = rows
          .where((r) => r.id == entry.key)
          .firstOrNull
          ?.items
          .length;
      if (!controller.hasClients || count == null) continue;
      // A row kept out of sight isn't laid out again, so its width can still
      // be the one from before the page it asked for arrived. Asking again on
      // that width pages it without end.
      final extent = controller.position.maxScrollExtent;
      final asked = _fillCheckAsks[entry.key];
      if (asked != null && asked.$1 == extent && count > asked.$2) continue;
      if (_maybeLoadMoreForRow(entry.key, controller)) {
        _fillCheckAsks[entry.key] = (extent, count);
      }
    }
  }

  void _scrollHomeRowHorizontal(int rowIndex, double delta) {
    final controller = _rowHorizontalControllers[_rowIdForIndex(rowIndex)];
    if (controller == null || !controller.hasClients) return;

    final target = (controller.offset + delta).clamp(
      0.0,
      controller.position.maxScrollExtent,
    );
    controller.animateTo(
      target,
      duration: const Duration(milliseconds: 380),
      curve: Curves.easeInOut,
    );
  }

  LockedFocusRowState? _rowStateOf(int rowIndex) {
    return _rowKeys[_rowIdForIndex(rowIndex)]?.currentState
        as LockedFocusRowState?;
  }

  BuildContext? _rowContextOf(int rowIndex) {
    return _rowKeys[_rowIdForIndex(rowIndex)]?.currentContext;
  }

  double _staticRowHeight(int rowIndex) {
    final row = rowIndex < widget.viewModel.rows.length
        ? widget.viewModel.rows[rowIndex]
        : null;
    if (row == null) return 0.0;

    final cached = _staticRowHeightCache[rowIndex];
    if (cached != null) {
      return cached;
    }

    final prefs = widget.prefs;
    final posterSize = _homePosterSize();

    final desktopScale = _desktopUiScaleFactor();
    final metadataScale = desktopScale;
    final isRowsV2 = isHomeRowModern(row, prefs);
    final fullScreenRows = expandedHomeRows(prefs);
    final platformScale = homeRowPlatformScale(desktopScale);

    double childHeight = 0.0;
    if (row.isLoading) {
      if (row.rowType == HomeRowType.liveTv ||
          row.rowType == HomeRowType.watchParties ||
          row.rowType == HomeRowType.libraryTilesSmall) {
        final squarePosterSide = _squarePosterSide(posterSize);
        childHeight = squarePosterSide + (56 * metadataScale);
      } else if (isRowsV2) {
        final imageHeight = modernImageHeight(
          posterSize,
          platformScale,
        ).clamp(220.0 * desktopScale, double.infinity);
        final budget = _v2MetadataBudgetFor(row, prefs);
        childHeight =
            imageHeight + (budget * metadataScale) + (10 * metadataScale);
      } else {
        final baseImageHeight =
            (row.id == 'mdblist_watching_now'
                ? posterSize.landscapeHeight.toDouble()
                : posterSize.portraitHeight.toDouble()) *
            platformScale;
        // A loading row is LibraryRow's spinner at its 220 default height,
        // which can be taller than the posters.
        final imageHeight = baseImageHeight.clamp(
          220.0 * desktopScale,
          double.infinity,
        );
        final headroom = _focusHeadroom(
          imageHeight,
          prefs.get(UserPreferences.cardFocusExpansion),
        );
        childHeight =
            imageHeight +
            (_classicCardMetadataFor(row) * metadataScale) +
            (10 * metadataScale) +
            headroom;
      }
    } else if (isGameHomeRow(row)) {
      childHeight = _gameRowHeight(row, posterSize, prefs);
    } else if (row.rowType == HomeRowType.liveTv ||
        row.rowType == HomeRowType.watchParties ||
        row.rowType == HomeRowType.libraryTilesSmall) {
      final squarePosterSide = _squarePosterSide(posterSize);
      childHeight = squarePosterSide + (56 * metadataScale);
    } else {
      final isSeerrRowOverride = isSeerrFilterRow(row);
      final rowImageType = isSeerrRowOverride
          ? ImageType.thumb
          : (isRowsV2 ? ImageType.poster : homeRowImageTypeForRow(row, prefs));
      var maxCardHeight = 0.0;
      var maxImageHeight = 0.0;
      if (isRowsV2) {
        final imageHeight = modernImageHeight(posterSize, platformScale);
        maxImageHeight = imageHeight;
        final budget = _v2MetadataBudgetFor(row, prefs);
        maxCardHeight = imageHeight + (budget * metadataScale);
      } else {
        for (final item in row.items) {
          final aspectRatio = aspectRatioForRowItem(item, row, rowImageType);
          final imageHeight =
              (aspectRatio > 1
                  ? posterSize.landscapeHeight.toDouble()
                  : posterSize.portraitHeight.toDouble()) *
              platformScale;
          if (imageHeight > maxImageHeight) maxImageHeight = imageHeight;
          final cardHeight =
              imageHeight + (_classicCardMetadataFor(row) * metadataScale);
          if (cardHeight > maxCardHeight) {
            maxCardHeight = cardHeight;
          }
        }
        if (maxCardHeight == 0.0) {
          maxImageHeight = posterSize.portraitHeight.toDouble() * platformScale;
          maxCardHeight =
              maxImageHeight + (classicCardCaptionHeight * metadataScale);
        }
        maxCardHeight += _classicRowPadding(row, prefs);
      }
      final headroom = _modernSpacing(row)
          ? 0.0
          : _focusHeadroom(
              maxImageHeight,
              prefs.get(UserPreferences.cardFocusExpansion),
            );
      childHeight = maxCardHeight + (10 * metadataScale) + headroom;
    }

    final subtitle = _rowSubtitle(row, AppLocalizations.of(context));
    final hasSubtitle =
        subtitle != null &&
        (row.rowType != HomeRowType.liveTv &&
            row.rowType != HomeRowType.watchParties &&
            row.rowType != HomeRowType.libraryTilesSmall &&
            !isGameHomeRow(row));
    final headerPaddingTop = homeRowHeaderTop(isRowsV2);
    final headerPaddingBottom = (row.id == 'mdblist_watching_now')
        ? 12.0
        : (isRowsV2 ? 1.0 : 8.0);
    final titleHeight = 20.0 * metadataScale;
    final subtitleHeight = hasSubtitle
        ? ((row.id == 'mdblist_watching_now' ? 26.0 : 18.0) * metadataScale)
        : 0.0;
    final headerHeight =
        headerPaddingTop + headerPaddingBottom + titleHeight + subtitleHeight;

    var totalHeight = childHeight + headerHeight;
    if (!fullScreenRows) {
      if (isRowsV2) {
        if (!PlatformDetection.useMobileUi && _isLibraryRow(row)) {
          totalHeight += 100.0;
        }
        totalHeight += isHomeRowCarousel(row, prefs)
            ? carouselRowPadding(prefs, desktopScale)
            : HomeRowLook.of(row, prefs).labelsOnly
            ? modernLabelRowPadding(prefs)
            : modernRowPadding(prefs);
      } else if (_isLibraryRow(row)) {
        final classicPadding = prefs
            .get(UserPreferences.classicHomeRowsPadding)
            .toDouble();
        totalHeight += (classicPadding - 10.0).clamp(0.0, 120.0);
      }
    }
    _staticRowHeightCache[rowIndex] = totalHeight;
    return totalHeight;
  }

  double _tvTargetTopForRow(int rowIndex) {
    final defaultTop =
        (_rowShowsBand(rowIndex) ? _overlayBottom : _plainOverlayBottom) + 8.0;
    final row = rowIndex < widget.viewModel.rows.length
        ? widget.viewModel.rows[rowIndex]
        : null;
    if (row == null) return defaultTop;
    final isRowsV2 = isHomeRowModern(row, widget.prefs);

    final fullScreenRows = expandedHomeRows(widget.prefs);
    if (fullScreenRows) {
      final stackRender = context.findRenderObject();
      final viewportHeight = (stackRender is RenderBox && stackRender.hasSize)
          ? stackRender.size.height
          : MediaQuery.sizeOf(context).height;
      final desktopScale = widget.prefs
          .get(UserPreferences.desktopUiScale)
          .scaleFactor;
      final ratingsEnabled = widget.prefs.get(
        UserPreferences.homeRowsEnableAdditionalRatings,
      );
      final extraHeight = ratingsEnabled ? (32.0 * desktopScale) : 0.0;
      final rowHeight = _staticRowHeight(rowIndex) + extraHeight;

      if (isRowsV2) {
        final targetTop = (viewportHeight - rowHeight) / 2.0;
        return targetTop.clamp(defaultTop, double.infinity);
      }
      return defaultTop;
    }

    if (rowIndex == 0 && _rowTopOffsets.isNotEmpty) {
      if (_isMediaBarIncluded() && !_isBannerMode()) {
        return defaultTop;
      }
      if (!_isMediaBarIncluded() || !isRowsV2) {
        return _rowTopOffsets[0];
      }
    }

    return defaultTop;
  }

  Future<void> _scrollTvRowIntoOverlayBand(int rowIndex) async {
    if (!mounted) return;
    final targetOffset = _restingOffsetForRow(rowIndex);
    if (targetOffset == null) return;
    if ((targetOffset - _scrollController.offset).abs() <= 1.0) return;

    await _animateRowScroll(targetOffset);
  }

  /// Scrolls the rows for a d-pad move. A stock animateTo blocks pointers
  /// while it runs, and flipping that block rebuilds the semantics of every
  /// row when an accessibility service is on, which can push the move's first
  /// frame past its vsync. Without a touchscreen or a mouse in use there's
  /// nothing to block.
  Future<void> _animateRowScroll(double to) {
    final position = _scrollController.position;
    if (!PlatformDetection.isTV ||
        PlatformDetection.canUsePhoneLayout ||
        RendererBinding.instance.mouseTracker.mouseIsConnected ||
        position is! ScrollPositionWithSingleContext) {
      return _scrollController.animateTo(
        to,
        duration: _focusHandoffDuration,
        curve: _focusHandoffCurve,
      );
    }
    final tolerance = position.physics.toleranceFor(position).distance;
    if ((to - position.pixels).abs() < tolerance) {
      position.jumpTo(to);
      return Future<void>.value();
    }
    _rowMoveAnchor ??= position.pixels;
    _rowsViewport = _findRowsViewport(position);
    // An animation started after a frame gets no elapsed time on its first
    // tick, so this scroll would spend the frame after the focus frame standing
    // still. Start it one frame in, so that frame already moves.
    final duration = _focusHandoffDuration;
    final refreshRate = View.of(context).display.refreshRate;
    final skipped = refreshRate > 0
        ? Duration.microsecondsPerSecond / refreshRate / duration.inMicroseconds
        : 0.0;
    final from = position.pixels;
    final activity = _PointerFriendlyScrollActivity(
      position,
      from: from + (to - from) * _focusHandoffCurve.transform(skipped),
      to: to,
      duration: duration * (1 - skipped),
      curve: _CurveFrom(_focusHandoffCurve, skipped),
      vsync: position.context.vsync,
    );
    final trace = traceStart('mf.home.rowMove');
    position.beginActivity(activity);
    final move = ++_rowMoveSerial;
    activity.done.whenComplete(() {
      trace?.finish();
      // A newer move took over and keeps the anchor.
      if (move != _rowMoveSerial) return;
      // The move's last step is still being drawn, so the rows it held back
      // build in the frame after it.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || move != _rowMoveSerial) return;
        _rowMoveAnchor = null;
        _rowMoveCacheExtent = null;
        final viewport = _rowsViewport;
        if (viewport != null && viewport.attached) {
          // Marks where the rows held back during the move are let in.
          traceSync('mf.home.cacheRestore', () {
            viewport.scrollCacheExtent = ScrollCacheExtent.pixels(
              _rowsRestingCacheExtent,
            );
          });
        }
      });
    });
    return activity.done;
  }

  /// The rows' viewport. Its cache extent is set on it directly, because
  /// rebuilding the list with a new one would rebuild every built row.
  RenderViewportBase? _findRowsViewport(ScrollPosition position) {
    RenderViewportBase? found;
    void visit(RenderObject child) {
      if (found != null) return;
      if (child is RenderViewportBase) {
        found = child;
      } else {
        child.visitChildren(visit);
      }
    }

    position.context.notificationContext?.findRenderObject()?.visitChildren(
      visit,
    );
    return found;
  }

  /// The offset [rowIndex] comes to rest at. Picks its band the same way
  /// [_focusAdjacentRowItem] does, so landing here leaves a following d-pad
  /// press or idle snap with nothing to move.
  double? _restingOffsetForRow(int rowIndex) {
    if (!_scrollController.hasClients) return null;
    if (rowIndex < 0 || rowIndex >= _rowTopOffsets.length) return null;
    final useTvBand = expandedHomeRows(widget.prefs);
    final targetTop = useTvBand
        ? _tvTargetTopForRow(rowIndex)
        : _desktopRowFocusTargetTop(rowIndex);
    return (_rowTopOffsets[rowIndex] - targetTop).clamp(
      0.0,
      _scrollController.position.maxScrollExtent,
    );
  }

  /// Puts the viewport back on the row home was anchored to before a details
  /// route covered it. Restoring focus fires no scroll event, so nothing else
  /// corrects an offset the layout moved out from under: the focused row
  /// spacing drops and returns, banner mode collapses the info placeholder,
  /// the return refresh can delete a row, and the framework's own pop focus
  /// can park the list between the media bar and the first row.
  ///
  /// Always call this a frame late. The focus request only reaches
  /// [_onRowFocusTracked], and so [_updateOffsets], once the focus manager
  /// applies it, and waiting also puts this after the route observer's own
  /// post frame pass so it settles last.
  void _realignScrollAfterReturn() {
    if (!mounted || !_scrollController.hasClients) return;
    if (!_mayRestoreHomeFocus()) return;
    if (_verticalNavInFlight) return;
    if (_mediaBarFocusNode.hasFocus) return;
    // A recent wheel tick means the user has taken over. Deliberately not
    // _isActivelyScrolling, which the pop time scroll sets itself and which
    // would suppress the very correction being made here.
    if (_lastMouseWheelTime != null &&
        DateTime.now().difference(_lastMouseWheelTime!).inMilliseconds < 250) {
      return;
    }

    // By id first, since the return refresh can delete a row and leave any
    // remembered index naming the wrong one.
    final rows = widget.viewModel.rows;
    var rowIndex = _returnScrollRowId == null
        ? -1
        : rows.indexWhere((r) => r.id == _returnScrollRowId);
    final shift = rowIndex >= 0 ? _returnScrollRowShift : null;
    if (rowIndex < 0) rowIndex = _activeFocusedRowIndex ?? -1;
    if (rowIndex < 0) return;

    final target = shift != null && rowIndex < _rowTopOffsets.length
        ? (_rowTopOffsets[rowIndex] + shift).clamp(
            0.0,
            _scrollController.position.maxScrollExtent,
          )
        : _restingOffsetForRow(rowIndex);
    if (target == null) return;
    if ((target - _scrollController.offset).abs() <= 1.0) return;
    // Jumps rather than animates. These routes transition instantly, so an
    // animation would read as a stray slide, and animateTo would drive
    // _onScroll every tick and re-arm the idle snap.
    _scrollController.jumpTo(target);
  }

  /// Re-focuses the row+item the user was on before opening a details page.
  /// The lightweight return refresh leaves that row and item in place, so this
  /// lands on the exact item (by id, falling back to the remembered index).
  /// TV and leanback restore focus and scroll, desktop realigns scroll only.
  /// Retries while the row settles.
  void restoreReturnFocus({int attempt = 0}) {
    if (!mounted || PlatformDetection.useMobileUi) return;
    final isDesktop = !PlatformDetection.isTV && !PlatformDetection.useMobileUi;
    if (isDesktop) {
      // Desktop keeps its own focus across the pop, and forcing a request
      // here would paint a focus ring at a mouse user. Only the viewport
      // needs putting back.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _realignScrollAfterReturn();
      });
      return;
    }
    if (!_mayRestoreHomeFocus()) return;
    if (_returnFocusToNavbar) {
      _returnFocusToNavbar = false;
      return;
    }
    if (_returnFocusToHost) {
      _returnFocusToHost = false;
      return;
    }

    if (_returnFocusToMediaBar) {
      if (_isMediaBarIncluded()) {
        unawaited(_moveFocusFromRowsToMediaBar());
        return;
      }
      _returnFocusToMediaBar = false;
    }

    final rowId = _lastFocusedRowId;
    if (rowId == null) return;

    final rows = widget.viewModel.rows;
    final rowIndex = rows.indexWhere((r) => r.id == rowId);
    final ready =
        rowIndex >= 0 &&
        _rowHasFocusableItems(rows[rowIndex]) &&
        _rowStateOf(rowIndex) != null;

    if (ready) {
      final itemId = widget.selectedItemNotifier.value?.id;
      final itemIndex = itemId == null
          ? -1
          : rows[rowIndex].items.indexWhere((i) => i.id == itemId);
      _requestRowFocusFromMemory(
        rowIndex,
        preferredIndex: itemIndex >= 0 ? itemIndex : null,
      );
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _realignScrollAfterReturn();
      });
      return;
    }

    if (attempt < 12) {
      Future<void>.delayed(const Duration(milliseconds: 50), () {
        restoreReturnFocus(attempt: attempt + 1);
      });
    } else {
      // The remembered row is gone, likely removed by the return refresh.
      // Land somewhere focusable instead of leaving focus stranded.
      _focusFirstAvailableHomeTarget();
    }
  }

  /// Runs before the pushed route's focus change lands, so the outgoing focus
  /// still reads true here.
  void _noteLeavingHome() {
    final fromNavbar =
        TopToolbar.isFocusedNotifier.value ||
        BottomNavbar.isFocusedNotifier.value;
    _returnFocusToHost =
        widget.onUpFromTop != null &&
        !fromNavbar &&
        _activeFocusedRowIndex == null;
    _returnFocusToNavbar =
        fromNavbar && routeLifecycleObserver.lastPushed is PopupRoute;
    // Leaving from the top navbar for a page returns to the media bar, like
    // pressing down from it does, and so does leaving through the sidebar
    // after entering it from the bar.
    _returnFocusToMediaBar =
        !_returnFocusToNavbar &&
        (_mediaBarFocusNode.hasFocus ||
            fromNavbar ||
            _holdMediaBarWhileSidebarFocused);
    _returnScrollRowId = null;
    _returnScrollRowShift = null;
    // The media bar return path scrolls itself back to the top, and a navbar
    // dialog leaves the rows where they were.
    if (_returnFocusToMediaBar || _returnFocusToNavbar) return;
    final rowIndex = _activeFocusedRowIndex;
    final rows = widget.viewModel.rows;
    if (rowIndex == null || rowIndex < 0 || rowIndex >= rows.length) return;
    _returnScrollRowId = rows[rowIndex].id;
    // A scroll still running hasn't reached the row's resting place, so the
    // return falls back to that instead. A wheel glide already knows where it
    // will stop.
    final glideTarget = _scrollController.glideTarget;
    if (_scrollController.hasClients &&
        (glideTarget != null ||
            !_scrollController.position.isScrollingNotifier.value) &&
        rowIndex < _rowTopOffsets.length) {
      _returnScrollRowShift =
          (glideTarget ?? _scrollController.offset) - _rowTopOffsets[rowIndex];
    }
  }

  /// Points the navbar to content focus bridge back at this live instance,
  /// since an out of order route teardown can leave it targeting a torn-down
  /// home.
  void _reassertNavigationCallbacks() {
    if (widget.hostRoute != Destinations.home) return;
    NavigationLayout.focusContentFromNavbarNotifier.value =
        _focusContentFromNavbar;
  }

  /// Called after the post-return row refresh lands. The refresh can delete a
  /// row above the anchored one, moving every offset below it while the
  /// scroll position stays put, so re-seat the viewport first. That happens
  /// even when focus is intact, since it is the offset that drifted. If the
  /// refresh removed the row that held focus, focus is now dead and no key
  /// handler will ever run, so re-assert it on TV. Bails whenever anything
  /// real still has focus so it never steals.
  void ensureFocusAfterReturnRefresh({bool retireAnchor = true}) {
    if (!mounted || PlatformDetection.useMobileUi) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_mayRestoreHomeFocus()) return;
      if (TopToolbar.isFocusedNotifier.value ||
          LeftSidebar.isFocusedNotifier.value ||
          BottomNavbar.isFocusedNotifier.value) {
        return;
      }
      _realignScrollAfterReturn();
      // A later return still needs the anchor, so only the latest retires it.
      if (retireAnchor) _returnScrollRowId = null;
      if (!PlatformDetection.isTV) return;
      if (_homeContentHasRealFocus()) return;
      if (!_focusIsGenuinelyLost()) return;
      if (_returnFocusToMediaBar || _lastFocusedRowId != null) {
        restoreReturnFocus();
      } else {
        _focusFirstAvailableHomeTarget();
      }
    });
  }

  /// Focuses the first available home target: the first focusable row, else
  /// the media bar, else the navbar. [allowNavbarFallback] is false when
  /// called from [_requestFocusToNavbar]'s own fallback, which would
  /// otherwise recurse forever when neither navbar nor content is focusable.
  void _focusFirstAvailableHomeTarget({bool allowNavbarFallback = true}) {
    if (!_mayRestoreHomeFocus()) return;
    final rows = widget.viewModel.rows;
    if (rows.any(_rowHasFocusableItems)) {
      unawaited(_focusAdjacentRowItem(rows, -1, 1));
      return;
    }
    if (_isMediaBarIncluded()) {
      _requestMediaBarFocus(force: true);
      return;
    }
    if (allowNavbarFallback) {
      _requestFocusToNavbar();
    }
  }

  bool _requestRowFocusFromMemory(int rowIndex, {int? preferredIndex}) {
    if (!_mayRestoreHomeFocus()) return false;
    final state = _rowStateOf(rowIndex);
    if (state == null) return false;
    if (preferredIndex != null) {
      state.requestFocusAt(preferredIndex);
    } else {
      state.requestFocusFromMemory();
    }
    return true;
  }

  bool _rowHasFocusableItems(HomeRow row) {
    if (row.isLoading) {
      return false;
    }

    return switch (row.rowType) {
      HomeRowType.liveTv || HomeRowType.watchParties => true,
      _ => row.items.isNotEmpty,
    };
  }

  void _ensureInitialHomeFocus(List<HomeRow> rows, {int attempt = 0}) {
    if (!mounted) {
      return;
    }
    if (PlatformDetection.useMobileUi) {
      _initialFocusResolved = true;
      return;
    }
    final isDesktop = !PlatformDetection.isTV && !PlatformDetection.useMobileUi;
    if (isDesktop && !widget.autofocusFirstRow) {
      _initialFocusResolved = true;
      return;
    }
    if (_shouldRepairInitialFocusAfterMediaBarSync()) {
      _initialFocusResolved = false;
    }
    if (_initialFocusResolved) {
      return;
    }
    if (!_mayRestoreHomeFocus()) return;

    final mediaBarEnabled = _isMediaBarEnabledByMode();
    final mediaBarState = widget.mediaBarViewModel?.state;
    final firstRowIndex = rows.indexWhere(_rowHasFocusableItems);

    if (firstRowIndex > 0 && rows.take(firstRowIndex).any((r) => r.isLoading)) {
      return;
    }

    bool focusMediaBar = false;
    int? focusRowIndex;

    if (mediaBarEnabled) {
      if (mediaBarState is MediaBarReady) {
        if (mediaBarState.items.isNotEmpty) {
          focusMediaBar = true;
        } else if (firstRowIndex != -1) {
          focusRowIndex = firstRowIndex;
        }
      } else if (mediaBarState is MediaBarDisabled ||
          mediaBarState is MediaBarError) {
        if (firstRowIndex != -1) {
          focusRowIndex = firstRowIndex;
        }
      } else {
        return;
      }
    } else if (firstRowIndex != -1) {
      focusRowIndex = firstRowIndex;
    }

    if (!focusMediaBar && focusRowIndex == null) {
      return;
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _initialFocusResolved) {
        return;
      }
      if (!_mayRestoreHomeFocus()) return;

      if (focusMediaBar) {
        if (_scrollController.hasClients && _scrollController.offset > 0) {
          _scrollController.jumpTo(0);
        }
        // Taken now rather than next frame, since the route would focus a row
        // in between and a row selection pauses the bar for 15 seconds.
        if (_mediaBarFocusNode.context != null) {
          _mediaBarFocusNode.requestFocus();
        }
        _requestMediaBarFocus();
        return;
      }

      final rowIndex = focusRowIndex!;
      if (_isMediaBarIncluded() &&
          _scrollController.hasClients &&
          rowIndex >= 0 &&
          rowIndex < _rowTopOffsets.length) {
        final offsetAdjustment = _desktopRowFocusTargetTop(rowIndex);
        final targetOffset = (_rowTopOffsets[rowIndex] - offsetAdjustment)
            .clamp(0.0, _scrollController.position.maxScrollExtent);
        if ((_scrollController.offset - targetOffset).abs() > 10) {
          _scrollController.jumpTo(targetOffset);
        }
      }
      final didRequestFocus = _requestRowFocusFromMemory(rowIndex);
      if (!didRequestFocus) {
        if (attempt < 8) {
          Future<void>.delayed(const Duration(milliseconds: 50), () {
            if (!mounted || _initialFocusResolved || !_mayRestoreHomeFocus()) {
              return;
            }
            _ensureInitialHomeFocus(rows, attempt: attempt + 1);
          });
        }
        return;
      }
      _initialFocusResolved = true;
    });
  }

  String _hubKeyForRow(HomeRow row) => '${widget.focusMemoryPrefix}${row.id}';

  Future<void> _focusAdjacentRowItem(
    List<HomeRow> rows,
    int fromRowIndex,
    int direction,
  ) async {
    // The user is moving rows, so the delayed realign on return must not
    // drag them back to the row they arrived on.
    _returnScrollRowId = null;
    var target = fromRowIndex + direction;
    while (target >= 0 &&
        target < rows.length &&
        !_rowHasFocusableItems(rows[target])) {
      target += direction;
    }
    if (target < 0 || target >= rows.length) {
      if (direction < 0) {
        if (_isMediaBarIncluded()) {
          await _moveFocusFromRowsToMediaBar();
        } else {
          // Focus leaves the rows, so a scroll the last step still has queued
          // shouldn't pull the list back down.
          _verticalNavGeneration++;
          _verticalNavInFlight = false;
          _navigateFromMediaBarToNavbar();
        }
      }
      return;
    }
    // A row the list hasn't built yet can't take focus. Returning before a new
    // step starts leaves the last step's scroll running, and that scroll
    // builds the row for the next press.
    final targetState = _rowStateOf(target);
    if (targetState == null) return;

    final generation = ++_verticalNavGeneration;
    _verticalNavInFlight = true;
    try {
      targetState.requestFocusAt(0);

      final navComplete = Completer<void>();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || generation != _verticalNavGeneration) {
          if (!navComplete.isCompleted) navComplete.complete();
          return;
        }
        final rowCtx = _rowContextOf(target);
        if (rowCtx == null) {
          if (!navComplete.isCompleted) navComplete.complete();
          return;
        }

        final fullScreenRows =
            !PlatformDetection.useMobileUi &&
            widget.prefs.get(UserPreferences.fullScreenRows);
        if (fullScreenRows && _scrollController.hasClients) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted ||
                generation != _verticalNavGeneration ||
                !_scrollController.hasClients) {
              if (!navComplete.isCompleted) navComplete.complete();
              return;
            }
            final innerCtx = _rowContextOf(target);
            if (innerCtx == null) {
              if (!navComplete.isCompleted) navComplete.complete();
              return;
            }
            final renderObj = innerCtx.findRenderObject();
            if (renderObj is! RenderBox || !renderObj.hasSize) {
              if (!navComplete.isCompleted) navComplete.complete();
              return;
            }
            _scrollTvRowIntoOverlayBand(target).whenComplete(() {
              if (!navComplete.isCompleted) navComplete.complete();
            });
          });
          return;
        }

        if (_scrollController.hasClients) {
          final rowObj = _rowContainerKey(target).currentContext
              ?.findRenderObject();
          final viewportObj = context.findRenderObject();
          if (rowObj is RenderBox &&
              rowObj.attached &&
              viewportObj is RenderBox &&
              viewportObj.attached) {
            final rowTopInViewport = rowObj
                .localToGlobal(Offset.zero, ancestor: viewportObj)
                .dy;
            final targetOffset =
                (_scrollController.offset +
                        rowTopInViewport -
                        _desktopRowFocusTargetTop(target))
                    .clamp(0.0, _scrollController.position.maxScrollExtent);
            _animateRowScroll(targetOffset).whenComplete(() {
              if (!navComplete.isCompleted) navComplete.complete();
            });
            return;
          }
        }

        Scrollable.ensureVisible(
          rowCtx,
          alignment: 0.12,
          duration: _focusHandoffDuration,
          curve: _focusHandoffCurve,
        ).whenComplete(() {
          if (!navComplete.isCompleted) navComplete.complete();
        });
      });
      await navComplete.future.timeout(
        const Duration(milliseconds: 450),
        onTimeout: () {},
      );
    } finally {
      if (generation == _verticalNavGeneration) _verticalNavInFlight = false;
    }
  }

  bool _onRowVerticalNavigation({required int rowIndex, required bool isUp}) {
    _markUserGesture();
    if (isUp) {
      if (rowIndex == 0) {
        if (_isMediaBarIncluded()) {
          unawaited(_moveFocusFromRowsToMediaBar());
        } else {
          _navigateFromMediaBarToNavbar();
        }
      } else {
        unawaited(_focusAdjacentRowItem(widget.viewModel.rows, rowIndex, -1));
      }
    } else {
      final rows = widget.viewModel.rows;
      var hasRowBelow = false;
      for (var i = rowIndex + 1; i < rows.length; i++) {
        if (_rowHasFocusableItems(rows[i])) {
          hasRowBelow = true;
          break;
        }
      }
      if (!hasRowBelow &&
          widget.prefs.get(UserPreferences.navbarPosition) ==
              NavbarPosition.bottom) {
        _requestFocusToNavbar();
      } else {
        unawaited(_focusAdjacentRowItem(rows, rowIndex, 1));
      }
    }
    return true;
  }

  void _onRowLeftEdge() {
    final navbarIsLeft =
        widget.prefs.get(UserPreferences.navbarPosition) == NavbarPosition.left;
    if (!navbarIsLeft) return;
    final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
    if (focusNavbar != null) focusNavbar();
  }

  void _onRowFocusTracked(int rowIndex, bool focused) {
    if (!mounted) return;
    if (focused) {
      _hasEverFocusedHomeContent = true;
      if (_activeFocusedRowIndex != rowIndex && _activePreviewKey != null) {
        _finishSharedPreview();
      }
      _activeFocusedRowIndex = rowIndex;
      final rows = widget.viewModel.rows;
      if (rowIndex >= 0 && rowIndex < rows.length) {
        _lastFocusedRowId = rows[rowIndex].id;
      }
      _scheduleRowPrefetch();

      if (!PlatformDetection.useMobileUi &&
          _mediaBarVisible &&
          !_verticalNavInFlight &&
          !_isBannerMode() &&
          !_isAyaMode() &&
          !_isBookshelfMode()) {
        super.setState(() => _mediaBarVisible = false);
      }
    } else if (_activeFocusedRowIndex == rowIndex) {
      if (_isSidebarFocus) {
        return;
      }
      if (OverlaySheetController.hasOpenSheet ||
          SettingsPanel.isOpenNotifier.value) {
        return;
      }
      // A preview still waiting to start or still loading belongs to the card
      // focus just left, so it ends too.
      if (_activePreviewKey != null ||
          _pendingPreviewKey != null ||
          (_previewDelayTimer?.isActive ?? false)) {
        _finishSharedPreview();
      }
      _activeFocusedRowIndex = null;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _onGlobalFocusChanged();
      });
    }
  }

  KeyEventResult _handleRowsKeyEvent(KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    if (!event.logicalKey.isUpKey) return KeyEventResult.ignored;

    final current = FocusManager.instance.primaryFocus;
    if (current == null) return KeyEventResult.ignored;

    if (_isMediaBarIncluded()) {
      if (current == _mediaBarFocusNode) return KeyEventResult.ignored;
      unawaited(_moveFocusFromRowsToMediaBar());
      return KeyEventResult.handled;
    }

    if (_activeFocusedRowIndex == 0) {
      _navigateFromMediaBarToNavbar();
      return KeyEventResult.handled;
    }

    return KeyEventResult.ignored;
  }

  /// The rows are at the start when nothing has scrolled past and focus hasn't
  /// dropped below the top row. Both have to hold, or Back on TV would leave
  /// the screen while the user is still looking at row three.
  void _updateIsScrolledToTop() {
    if (!mounted) return;
    final scrolledPast =
        _scrollController.hasClients &&
        _scrollController.offset > _kHomeStartThreshold;
    final activeRow = _activeFocusedRowNotifier.value;
    final belowTopRow = _isMediaBarIncluded()
        ? !_mediaBarFocusNode.hasFocus && activeRow != null
        : activeRow != null && activeRow > 0;
    // A Back still scrolling up to an unbuilt top row hasn't arrived yet.
    final returning = _returnHoldFocusNode.canRequestFocus;
    final atStart = !scrolledPast && !belowTopRow && !returning;
    widget.isScrolledToTopNotifier.value = atStart;
  }

  void returnToTop() {
    _returnScrollRowId = null;
    // A row step still queued would start its own scroll and cut this one
    // short.
    _verticalNavGeneration++;
    _verticalNavInFlight = false;
    Future<void>? scroll;
    if (_scrollController.hasClients) {
      scroll = _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
      );
    }
    // Only carry focus back up if it was down in the rows to begin with. A
    // pointer user who clicked the button has none to carry. Back pressed
    // again while the list is still scrolling up carries on from the hold.
    final hadRowFocus =
        _homeContentHasRealFocus() || _returnHoldFocusNode.hasPrimaryFocus;
    _activeFocusedRowIndex = null;
    final focusTop = hadRowFocus ? _topOfRowsFocuser() : null;
    if (focusTop != null) {
      focusTop();
    } else if (hadRowFocus && scroll != null) {
      // The list only builds rows near the screen, so a top row scrolled far
      // out of view comes back during the scroll. Take focus off the row
      // being left now: once it's disposed its scope would hand focus back to
      // the card focused before it, out of sight under the info area. The
      // hold drops d-pad presses until the scroll lands, then the top row
      // takes focus.
      final generation = ++_returnHoldGeneration;
      _returnHoldFocusNode
        ..canRequestFocus = true
        ..requestFocus();
      unawaited(scroll.then((_) => _endReturnHold(generation)));
    }
    _updateIsScrolledToTop();
  }

  /// Hands focus from the hold to the top row once the return scroll ends,
  /// giving the row one more frame to build if it isn't there yet. A newer
  /// return takes over from an older one.
  void _endReturnHold(int generation, {bool retried = false}) {
    if (!mounted || generation != _returnHoldGeneration) return;
    if (!_returnHoldFocusNode.hasPrimaryFocus) {
      _returnHoldFocusNode.canRequestFocus = false;
      _updateIsScrolledToTop();
      return;
    }
    final focusTop = _topOfRowsFocuser();
    if (focusTop == null && !retried) {
      WidgetsBinding.instance
        ..addPostFrameCallback((_) => _endReturnHold(generation, retried: true))
        ..ensureVisualUpdate();
      return;
    }
    // Let go of the hold first. Its unfocus asks for focus as well, and the
    // last request made is the one that wins.
    _returnHoldFocusNode.canRequestFocus = false;
    if (focusTop != null) {
      focusTop();
    } else {
      _requestFocusToNavbar();
    }
    _updateIsScrolledToTop();
  }

  /// What focuses the media bar, or else the first row with something to
  /// focus. Null when it isn't built yet.
  VoidCallback? _topOfRowsFocuser() {
    if (_isMediaBarIncluded()) {
      return _mediaBarFocusNode.context?.mounted == true
          ? _mediaBarFocusNode.requestFocus
          : null;
    }
    for (var i = 0; i < widget.viewModel.rows.length; i++) {
      if (!_rowHasFocusableItems(widget.viewModel.rows[i])) continue;
      return _rowStateOf(i)?.requestFocusFromMemory;
    }
    return null;
  }

  void _onScroll() {
    _lastScrollTime = DateTime.now();
    final offset = _scrollController.offset;
    final anchor = _rowMoveAnchor;
    if (anchor != null) {
      // Shrink the cache as the move goes, so the edge the rows are built out
      // to stays put and a row coming into it waits for the scroll to end.
      // Building one mid-move takes 20 to 35 ms on a Shield and drops frames.
      final extent = math.max(
        _rowsCacheExtent,
        _rowsRestingCacheExtent - (offset - anchor).abs(),
      );
      _rowMoveCacheExtent = extent;
      _rowsViewport?.scrollCacheExtent = ScrollCacheExtent.pixels(extent);
    }
    final previousOffset = _scrollOffset;
    final scrollingUp = offset < previousOffset;
    _updateIsScrolledToTop();

    final isDesktop = !PlatformDetection.isTV && !PlatformDetection.useMobileUi;
    final fullScreenRows =
        !PlatformDetection.useMobileUi &&
        widget.prefs.get(UserPreferences.fullScreenRows);

    final shouldUpdateActiveRow =
        isDesktop &&
        _rowTopOffsets.isNotEmpty &&
        _scrollController.hasClients &&
        (_activeFocusedRowIndex == null ||
            (offset - _lastActiveRowOffsetUpdate).abs() >=
                _activeRowRecalcDistance ||
            offset <= 0);
    if (shouldUpdateActiveRow) {
      _lastActiveRowOffsetUpdate = offset;
      double minDiff = double.infinity;
      int? closestRowIndex;

      if (_isMediaBarIncluded()) {
        final mediaBarDiff = offset.abs();
        if (mediaBarDiff < minDiff) {
          minDiff = mediaBarDiff;
          closestRowIndex = null;
        }
      }

      final targets = _rowTargetOffsetsForScroll(
        fullScreenRows: fullScreenRows,
      );
      for (var i = 0; i < targets.length; i++) {
        final diff = (targets[i] - offset).abs();
        if (diff < minDiff) {
          minDiff = diff;
          closestRowIndex = i;
        }
      }

      if (closestRowIndex != _activeFocusedRowIndex) {
        _activeFocusedRowIndex = closestRowIndex;
        _onGlobalFocusChanged();
      }
    }

    final isMouseScroll =
        _lastMouseWheelTime != null &&
        DateTime.now().difference(_lastMouseWheelTime!).inMilliseconds < 100;

    if (isMouseScroll && isDesktop) {
      final primary = FocusManager.instance.primaryFocus;
      if (primary != null && primary != globalShortcutFocusNode) {
        globalShortcutFocusNode?.requestFocus();
      }
    }

    final shouldMarkScrolling = !_isActivelyScrolling;
    if (shouldMarkScrolling) {
      _isActivelyScrolling = true;
    }

    _scrollIdleTimer?.cancel();
    _scrollIdleTimer = Timer(
      Duration(
        milliseconds: isMouseScroll || _scrollController.glideTarget != null
            ? 1000
            : 250,
      ),
      () {
        if (!mounted) return;
        _isActivelyScrolling = false;
        _snapToNearestRow();
      },
    );
    if (_activePreviewKey != null) {
      final scrollDelta = (offset - _previewStartScrollOffset).abs();
      if (scrollDelta > _previewScrollThreshold) {
        _finishSharedPreview();
        return;
      }
    }

    if (_infoRevealed && _isMediaBarIncluded() && _showHomeRowDetails()) {
      final collapseOffset = _pinnedInfoCollapseOffset();
      if (scrollingUp && offset < collapseOffset) {
        if (_infoRevealed) {
          _infoRevealed = false;
          _scrollOffset = offset;
        }
        return;
      }
    }

    _scrollOffset = offset;
  }

  void _snapToNearestRow() {
    if (!mounted || !_scrollController.hasClients) return;
    final prefs = widget.prefs;
    final fullScreenRows =
        !PlatformDetection.useMobileUi &&
        prefs.get(UserPreferences.fullScreenRows);
    if (!fullScreenRows) return;

    if (_mediaBarFocusNode.hasFocus) return;

    final homeContentHadFocus = _homeContentHasRealFocus();

    if (_activeFocusedRowIndex == null) {
      if (_scrollController.hasClients && _scrollController.offset > 0.0) {
        _scrollController.animateTo(
          0.0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
        );
      }
      if (homeContentHadFocus && !_mediaBarFocusNode.hasFocus) {
        _mediaBarFocusNode.requestFocus();
      }
      return;
    }

    final currentOffset = _scrollController.offset;
    double minDiff = double.infinity;
    double bestOffset = currentOffset;
    int bestTargetIndex = 0;

    final List<double> targets = [];
    if (_isMediaBarIncluded()) {
      targets.add(0.0);
    }
    for (var i = 0; i < _rowTopOffsets.length; i++) {
      final targetTop = _tvTargetTopForRow(i);
      targets.add(
        (_rowTopOffsets[i] - targetTop).clamp(
          0.0,
          _scrollController.position.maxScrollExtent,
        ),
      );
    }

    for (var i = 0; i < targets.length; i++) {
      final target = targets[i];
      final diff = (target - currentOffset).abs();
      if (diff < minDiff) {
        minDiff = diff;
        bestOffset = target;
        bestTargetIndex = i;
      }
    }

    if ((bestOffset - currentOffset).abs() > 1.0) {
      _scrollController.animateTo(
        bestOffset,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutCubic,
      );
    }

    if (homeContentHadFocus) {
      final int? bestRowIndex;
      if (_isMediaBarIncluded()) {
        if (bestTargetIndex == 0) {
          bestRowIndex = null;
        } else {
          bestRowIndex = bestTargetIndex - 1;
        }
      } else {
        bestRowIndex = bestTargetIndex;
      }

      if (bestRowIndex == null) {
        if (!_mediaBarFocusNode.hasFocus) {
          _mediaBarFocusNode.requestFocus();
        }
      } else {
        _rowStateOf(bestRowIndex)?.requestFocusFromMemory();
      }
    }
  }

  bool _homeContentHasRealFocus() {
    final homeRowsHaveFocus = _rowKeys.values.any((key) {
      final state = key.currentState;
      return state is LockedFocusRowState && state.hasFocusedItem;
    });
    return homeRowsHaveFocus || _mediaBarFocusNode.hasFocus;
  }

  // True when nothing is focused, focus collapsed to a bare scope after a
  // node was disposed, the focused node is detached, or a wheel scroll
  // parked focus on the app's shortcut node above every route.
  bool _focusIsGenuinelyLost() {
    final primary = FocusManager.instance.primaryFocus;
    return primary == null ||
        primary is FocusScopeNode ||
        identical(primary, globalShortcutFocusNode) ||
        primary.context == null;
  }

  // A d-pad press with focus lost is caught before the focus tree sees it.
  // Otherwise traversal from the bare scope can land on a screen this one
  // covers, like Home's rows under Discover.
  KeyEventResult _handleEarlyKey(KeyEvent event) =>
      event.logicalKey.isDirectional && _handleGlobalHardwareKey(event)
      ? KeyEventResult.handled
      : KeyEventResult.ignored;

  bool _handleLateHardwareKey(KeyEvent event) =>
      !(event.logicalKey.isDirectional &&
          FocusManager.instance.primaryFocus != null) &&
      _handleGlobalHardwareKey(event);

  bool _handleGlobalHardwareKey(KeyEvent event) {
    if (event is! KeyDownEvent) return false;
    if (!_isHomeRouteActive()) return false;
    if (!_windowHasFocus) return false;
    if (SettingsPanel.isOpenNotifier.value ||
        OverlaySheetController.hasOpenSheet)
      return false;
    if (LeftSidebar.isFocusedNotifier.value) return false;
    // Let the focused top or bottom navbar handle its own d-pad keys.
    if (TopToolbar.isFocusedNotifier.value ||
        BottomNavbar.isFocusedNotifier.value) {
      return false;
    }

    if (_homeContentHasRealFocus()) return false;
    if (event.logicalKey.isBackKey) return false;

    // Never steal keys from a live node elsewhere.
    if (!_focusIsGenuinelyLost()) return false;

    final activeRow = _activeFocusedRowIndex;
    if (activeRow != null) {
      final rowState = _rowStateOf(activeRow);
      if (rowState != null) {
        rowState.requestFocusFromMemory();
        return true;
      }
    }
    if (_isMediaBarIncluded() && _mediaBarFocusNode.context != null) {
      _mediaBarFocusNode.requestFocus();
      return true;
    }
    final rows = widget.viewModel.rows;
    for (var i = 0; i < rows.length; i++) {
      if (!_rowHasFocusableItems(rows[i])) continue;
      final rowState = _rowStateOf(i);
      if (rowState != null) {
        rowState.requestFocusFromMemory();
        return true;
      }
    }
    _requestFocusToNavbar();
    return true;
  }

  double _libraryRowExtent(double rowHeight, {double metadataScale = 1.0}) =>
      rowHeight + (34 * metadataScale);

  double _desktopUiScaleFactor() {
    return widget.prefs.get(UserPreferences.desktopUiScale).scaleFactor;
  }

  double _squarePosterSide(PosterSize posterSize) {
    final scaleFactor = _desktopUiScaleFactor();
    final platformScale = PlatformDetection.isTV
        ? 0.8 * scaleFactor
        : scaleFactor;
    return posterSize.portraitHeight.toDouble() * platformScale;
  }

  /// Touch never leaves a card grown, so phones keep the tighter layout.
  double _rowItemSpacing(double itemExtent, bool cardExpansion) =>
      cardExpansion && !PlatformDetection.useMobileUi
      ? MediaCard.focusGap(itemExtent)
      : 12.0;

  double _rowContentHeight(
    HomeRow row,
    PosterSize posterSize,
    UserPreferences prefs,
  ) {
    final desktopScale = _desktopUiScaleFactor();
    final metadataScale = desktopScale;
    if (row.isLoading) {
      return _libraryRowExtent(
        220 * metadataScale,
        metadataScale: metadataScale,
      );
    } else if (isGameHomeRow(row)) {
      return _libraryRowExtent(
        _gameRowHeight(row, posterSize, prefs),
        metadataScale: metadataScale,
      );
    } else if (row.rowType == HomeRowType.liveTv ||
        row.rowType == HomeRowType.watchParties ||
        row.rowType == HomeRowType.libraryTilesSmall) {
      final squarePosterSide = _squarePosterSide(posterSize);
      final rowHeight = squarePosterSide + (56 * metadataScale);
      return _libraryRowExtent(rowHeight, metadataScale: metadataScale);
    } else {
      final maxImageHeight = _rowImageHeight(row, posterSize, prefs);
      final maxCardHeight = isHomeRowModern(row, prefs)
          ? maxImageHeight + (_v2MetadataBudgetFor(row, prefs) * metadataScale)
          : maxImageHeight +
                (_classicCardMetadataFor(row) * metadataScale) +
                _classicRowPadding(row, prefs);
      final headroom = _modernSpacing(row)
          ? 0.0
          : _focusHeadroom(
              maxImageHeight,
              prefs.get(UserPreferences.cardFocusExpansion),
            );
      final subtitle = _rowSubtitle(row, AppLocalizations.of(context));
      final hasSubtitle = subtitle != null && subtitle.isNotEmpty;
      final subtitleHeight = hasSubtitle
          ? (row.id == 'mdblist_watching_now' ? 26.0 : 18.0) * metadataScale
          : 0.0;
      return _libraryRowExtent(
            maxCardHeight + headroom,
            metadataScale: metadataScale,
          ) +
          subtitleHeight;
    }
  }

  double _estimatedRowExtent(
    int rowIndex,
    HomeRow row,
    PosterSize posterSize,
    UserPreferences prefs,
  ) {
    var extent = _staticRowHeight(rowIndex);

    final fullScreenRows =
        !PlatformDetection.useMobileUi &&
        prefs.get(UserPreferences.fullScreenRows);
    if (fullScreenRows) {
      final desktopScale = _desktopUiScaleFactor();
      final viewportHeight = MediaQuery.sizeOf(context).height;
      final safeTop = _safeTop;
      final isRowsV2 = isHomeRowModern(row, prefs);

      final navbarIsTop =
          prefs.get(UserPreferences.navbarPosition) == NavbarPosition.top;
      final navbarHeight = PlatformDetection.isTV
          ? 95.0
          : (navbarIsTop ? (PlatformDetection.useMobileUi ? 60.0 : 80.0) : 0.0);

      double topOffset;
      if (isRowsV2) {
        topOffset = (safeTop + navbarHeight + 8.0).clamp(56.0, double.infinity);
      } else {
        // Wide artwork and game rows keep still Classic cards in a Modern
        // or Carousel row, and kept the old overlay switch's room there, so
        // updating doesn't resize them.
        final stillInModern =
            homeRowsSettingsFor(
              row,
              prefs.homeRowsSettings,
            ).kindFor(homeRowSection(row, prefs)) !=
            HomeRowKind.classic;
        if (_rowShowsBand(rowIndex) ||
            (stillInModern && prefs.get(UserPreferences.homeRowInfoOverlay))) {
          final infoTopBasePadding = (navbarHeight == 0) ? 14.0 : 8.0;
          final infoTopPadding = safeTop + navbarHeight + infoTopBasePadding;
          final infoAreaHeight = InfoArea.fixedHeight(
            isMobile: false,
            desktopScale: desktopScale,
          );
          topOffset = infoTopPadding + infoAreaHeight + 8.0;
        } else {
          topOffset = _classicRowsTop;
        }
      }

      final targetExtent = viewportHeight - topOffset;
      if (extent < targetExtent) {
        extent = targetExtent;
      }
    }

    return extent;
  }

  List<double> _computeRowExtents(
    List<HomeRow> rows,
    PosterSize posterSize,
    UserPreferences prefs,
  ) {
    final desktopScale = _desktopUiScaleFactor();
    final fullScreenRows =
        !PlatformDetection.useMobileUi &&
        prefs.get(UserPreferences.fullScreenRows);
    final homeRows = prefs.get(UserPreferences.homeRows);
    final showInfoOverlay = _showHomeRowDetails();
    final navbarPosition = prefs.get(UserPreferences.navbarPosition);
    final viewportHeight = MediaQuery.sizeOf(context).height;

    if (_cachedRowExtents != null &&
        listEquals(_cachedExtentRows, rows) &&
        _cachedExtentPosterSize == posterSize &&
        _cachedExtentDesktopScale == desktopScale &&
        _cachedExtentFullScreenRows == fullScreenRows &&
        _cachedExtentHomeRows == homeRows &&
        _cachedExtentShowInfoOverlay == showInfoOverlay &&
        _cachedExtentNavbarPosition == navbarPosition &&
        _cachedExtentViewportHeight == viewportHeight &&
        _cachedExtentPrefsVersion == _layoutPrefsVersion) {
      return _cachedRowExtents!;
    }

    _invalidateStaticRowHeightCache();

    final extents = <double>[];
    for (var i = 0; i < rows.length; i++) {
      extents.add(_estimatedRowExtent(i, rows[i], posterSize, prefs));
    }
    _rowImageUrlCache.clear();
    _cachedExtentRows = rows;
    _cachedExtentPosterSize = posterSize;
    _cachedExtentDesktopScale = desktopScale;
    _cachedExtentFullScreenRows = fullScreenRows;
    _cachedExtentHomeRows = homeRows;
    _cachedExtentShowInfoOverlay = showInfoOverlay;
    _cachedExtentNavbarPosition = navbarPosition;
    _cachedExtentViewportHeight = viewportHeight;
    _cachedExtentPrefsVersion = _layoutPrefsVersion;
    _cachedRowExtents = extents;
    return extents;
  }

  String? _cachedRowImageUrl(
    AggregatedItem item,
    ImageApi imageApi,
    double height,
    ImageType imageType,
    bool useSeriesThumbs,
    double requestScale, {
    bool isMyMediaRow = false,
  }) {
    // MediaType belongs in the key: a Seerr genre card takes the TMDB genre id
    // as its item id, and a genre in both the movie row and the series row has
    // the same id in each, so the second row would reuse the first row's image.
    final key =
        '${item.serverId}|${item.id}|${item.rawData['MediaType']}'
        '|${imageType.index}|${height.round()}'
        '|$useSeriesThumbs|${requestScale.toStringAsFixed(2)}|$isMyMediaRow';
    final cached = _rowImageUrlCache[key];
    if (cached != null || _rowImageUrlCache.containsKey(key)) {
      return cached;
    }
    if (_rowImageUrlCache.length > 600) {
      _rowImageUrlCache.clear();
    }
    final url = resolveRowImageUrl(
      item,
      imageApi,
      height,
      imageType,
      useSeriesThumbs,
      requestScale,
      isMyMediaRow: isMyMediaRow,
    );
    _rowImageUrlCache[key] = url;
    return url;
  }

  /// Library tiles carry a name and nothing else, so they need far less room
  /// under the artwork than a media card.
  static const _libraryTilesMetadataBudget = 38.0;

  bool _isLibraryRow(HomeRow row) =>
      row.rowType == HomeRowType.libraryTilesSmall ||
      row.rowType == HomeRowType.libraryTiles;

  void _setGrownV2Row(String? rowId) {
    if (rowId == _grownV2RowId) return;
    _grownV2RowId = rowId;
    _layoutPrefsVersion++;
    _invalidateStaticRowHeightCache();
    _updateOffsets();
    setState(() {});
  }

  double _v2MetadataBudgetFor(HomeRow row, UserPreferences prefs) {
    if (row.rowType == HomeRowType.libraryTiles) {
      return _libraryTilesMetadataBudget;
    }
    if (isHomeRowCarousel(row, prefs)) {
      // Callers multiply the budget by the UI scale, which the panel's size
      // already includes.
      final scale = _desktopUiScaleFactor();
      return _carouselPanelExtent(scale) / scale;
    }
    if (HomeRowLook.of(row, prefs).details == HomeRowDetails.off ||
        (PlatformDetection.useMobileUi && row.id != _grownV2RowId)) {
      return modernLabelBudget;
    }
    return modernMetadataBudget(prefs, UserPreferences.homeRowsRatings);
  }

  double _carouselPanelExtent(double desktopScale) =>
      carouselPanelGap(desktopScale) + carouselPanelHeight(desktopScale);

  ValueNotifier<int> _carouselIndex(String rowId) =>
      _carouselIndexes.putIfAbsent(rowId, () => ValueNotifier(0));

  Widget _withCarouselPanel({
    required HomeRow row,
    required bool isCarousel,
    required Widget focusRow,
  }) {
    if (!isCarousel) return focusRow;
    final scale = _desktopUiScaleFactor();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        focusRow,
        SizedBox(height: carouselPanelGap(scale)),
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(
            _kHomeRowLabelInset,
            0,
            _kHomeRowTrailingInset,
            0,
          ),
          child: SizedBox(
            height: carouselPanelHeight(scale),
            child: StaggeredBuild(
              builder: (_) => _buildCarouselPanel(row, scale),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCarouselPanel(HomeRow row, double desktopScale) {
    final duration = widget.prefs
        .get(UserPreferences.modernCardTransitionSpeed)
        .duration;
    return ValueListenableBuilder<int>(
      valueListenable: _carouselIndex(row.id),
      builder: (context, index, _) {
        if (row.items.isEmpty) return const SizedBox.shrink();
        final item = row.items[index.clamp(0, row.items.length - 1)];
        final itemKey = _previewKeyFor(item);
        _primeV2FocusedRatings(item);
        _primeCarouselMediaBadges(item, itemKey);
        // Only this item's ratings and pills, so other rows' fetches don't
        // rebuild this panel.
        return SelectorBuilder<(Map<String, double>?, List<String>?)>(
          listenable: _carouselPanelData,
          select: () => (
            _v2AdditionalRatingsNotifier.value[itemKey],
            _carouselBadgesNotifier.value[itemKey],
          ),
          builder: (context, data) => AnimatedSwitcher(
            duration: duration,
            layoutBuilder: (current, previous) =>
                Stack(fit: StackFit.expand, children: [...previous, ?current]),
            child: OutsideTitleDetails(
              key: ValueKey(itemKey),
              item: item,
              builder: (context, item, _) => CarouselPanel(
                item: item,
                desktopScale: desktopScale,
                backdropUrl: _carouselBackdropUrl(item),
                ratings: CarouselPanel.homeRatings(
                  item,
                  widget.prefs,
                  additionalRatings: data.$1 ?? const {},
                ),
                showOverview: !widget.prefs.get(
                  UserPreferences.hideHomeMediaDescription,
                ),
                mediaBadges: data.$2 ?? const [],
              ),
            ),
          ),
        );
      },
    );
  }

  String? _carouselBackdropUrl(AggregatedItem item) {
    if (item.serverId == 'seerr') {
      _fetchBackdropIfNeeded(item);
      final path =
          _dynamicBackdrops[item.id] ?? item.rawData['BackdropPath'] as String?;
      return _hasSeerrBackdrop(path) ? seerrTmdbImageUrl(path, 1280) : null;
    }
    return carouselBackdropUrl(
      item,
      widget.viewModel.imageApiForServer(item.serverId),
    );
  }

  static const _carouselMediaTypes = {
    'Movie',
    'Episode',
    'Video',
    'MusicVideo',
  };

  /// Home rows don't ask for media streams, so the panel fetches them for the
  /// item it shows.
  void _primeCarouselMediaBadges(AggregatedItem item, String itemKey) {
    if (item.serverId == 'seerr' ||
        !_carouselMediaTypes.contains(item.type) ||
        !_carouselBadgeRequests.add(itemKey)) {
      return;
    }
    unawaited(_loadCarouselMediaBadges(item, itemKey));
  }

  Future<void> _loadCarouselMediaBadges(
    AggregatedItem item,
    String itemKey,
  ) async {
    final factory = GetIt.instance<MediaServerClientFactory>();
    final client =
        factory.getClientIfExists(item.serverId) ?? factory.getActiveClient();
    try {
      final raw = await client.itemsApi.getItem(
        item.id,
        fields: 'MediaSources,MediaStreams',
      );
      final badges = technicalDetailsFor(
        AggregatedItem(id: item.id, serverId: item.serverId, rawData: raw),
        null,
      ).badges;
      if (!mounted || badges.isEmpty) return;
      _carouselBadgesNotifier.value = {
        ..._carouselBadgesNotifier.value,
        itemKey: badges,
      };
    } catch (e) {
      debugPrint('[Moonfin] Carousel media info fetch failed: $e');
    }
  }

  /// Extra room the classic rows setting asks for. Library rows are left out,
  /// since their grid sizes itself and padding there overlaps the next row.
  double _classicRowPadding(HomeRow row, UserPreferences prefs) {
    if (expandedHomeRows(prefs) || _isLibraryRow(row)) return 0.0;
    // Tile rows keep Classic cards on a Modern page but sit as close to the
    // rows around them as Modern rows do.
    if (HomeRowLook.of(row, prefs).modernSpacing) {
      return modernLabelRowPadding(prefs);
    }
    return classicRowPadding(prefs);
  }

  /// Where row [rowIndex]'s top settles in the viewport once scrolled to.
  double _classicRowRestTop(int rowIndex, List<double> rowTopOffsets) {
    // The first build runs before the list has laid out, and the scroll
    // extent the resting offset clamps to doesn't exist yet.
    final restingOffset =
        _scrollController.hasClients &&
            _scrollController.position.hasContentDimensions
        ? _restingOffsetForRow(rowIndex)
        : null;
    return rowTopOffsets[rowIndex] - (restingOffset ?? 0.0);
  }

  Widget _buildShiftedRow({
    required Widget child,
    required int rowIndex,
    required List<double> rowTopOffsets,
    required List<double> rowExtents,
    required bool showInfoOverlay,
    required double overlayBottom,
  }) {
    final fullScreenRows =
        !PlatformDetection.useMobileUi &&
        widget.prefs.get(UserPreferences.fullScreenRows);
    final pageModern = _pageUsesModernLayout();
    final focusedRowIndex =
        _focusedRowIndex(FocusManager.instance.primaryFocus) ?? 0;
    final overlayActive =
        showInfoOverlay && _infoRevealed && _rowShowsBand(focusedRowIndex);
    final fullScreenV2 = pageModern && fullScreenRows;
    final rowExtent = rowExtents[rowIndex];

    var shift = HomeRowShift.none;
    if (overlayActive || fullScreenV2) {
      final rowViewportTop = rowTopOffsets[rowIndex] - _scrollOffset;
      final isFocusedRow = focusedRowIndex == rowIndex;
      shift = homeRowShiftFor(
        overlayActive: overlayActive,
        fullScreenV2: fullScreenV2,
        // The band clips the rows under it; only Expanded Rows hides
        // neighbours.
        classicMode: !fullScreenRows,
        isFocusedRow: isFocusedRow,
        rowDistance: (rowIndex - focusedRowIndex).abs(),
        rowViewportTop: rowViewportTop,
        rowExtent: rowExtent,
        viewportHeight: _scrollController.position.viewportDimension,
        overlayBottom: overlayBottom,
        classicClipTop: classicHomeRowOverlayClipTop(
          isFocused: _rowStateOf(rowIndex)?.hasFocusedItem ?? false,
          rowViewportTop: rowViewportTop,
          rowRestTop: _classicRowRestTop(rowIndex, rowTopOffsets),
          rowExtent: rowExtent,
          overlayBottom: overlayBottom,
        ),
      );
    }

    // One tree for every case, so a row moving between cases keeps its
    // elements. Each wrapper is inert at its resting value: an Opacity at
    // exactly 1 or 0 makes no layer, a ClipRect with Clip.none doesn't clip,
    // and a FractionalTranslation is a paint offset rather than a layer.
    return IgnorePointer(
      ignoring: shift.ignorePointer,
      child: ClipRect(
        clipBehavior: shift.needsClip ? Clip.hardEdge : Clip.none,
        clipper: shift.clipTop > 0 ? _OverlayTopClipper(shift.clipTop) : null,
        child: FractionalTranslation(
          translation: Offset(
            0,
            rowExtent > 0 && shift.shift > 0 ? -shift.shift / rowExtent : 0,
          ),
          child: Opacity(
            opacity: shift.opacity,
            child: Offstage(
              offstage: shift.hidden,
              child: TickerMode(enabled: !shift.hidden, child: child),
            ),
          ),
        ),
      ),
    );
  }

  String _localizedRowTitle(HomeRow row, AppLocalizations l10n) {
    final merge = widget.prefs.effectiveMergeContinueWatchingNextUp;
    return localizeHomeRowTitle(
      row: row,
      l10n: l10n,
      mergeContinueWatchingAndNextUp: merge,
    );
  }

  String? _rowSubtitle(HomeRow row, AppLocalizations l10n) {
    if (!widget.showRowSubtitles) return null;
    if (row.subtitle != null && row.subtitle!.isNotEmpty) {
      return row.subtitle;
    }
    if (row.id == 'merged_calendar') return l10n.arrCalendarsRowSubtitle;
    if (row.id == 'radarr_calendar') return l10n.radarrCalendarRowSubtitle;
    if (row.id == 'sonarr_calendar') return l10n.sonarrCalendarRowSubtitle;
    if (row.id.startsWith('seerr_')) return seerrBrand(l10n.seerrDiscoveryRows);
    final chart = externalCharts[HomeSectionType.fromSerialized(row.id)];
    if (chart != null) return chart.label;
    if (row.id.startsWith('tmdb_')) return 'TMDB Lists';
    if (row.id.startsWith('imdb_')) return 'IMDb List';
    if (row.id == 'seasonal') return l10n.seasonalRowSubtitle;

    final config = widget.prefs.homeSectionsConfig.firstWhereOrNull(
      (c) => c.stableId == row.id,
    );
    if (config != null &&
        config.pluginSource == HomeSectionPluginSource.seerr) {
      return seerrBrand(l10n.seerrDiscoveryRows);
    }
    if (config != null &&
        config.pluginSource == HomeSectionPluginSource.custom) {
      Map<String, dynamic> rowConfig = {};
      try {
        rowConfig = jsonDecode(
          config.pluginAdditionalData ?? '{}',
        ) as Map<String, dynamic>;
      } catch (_) {}
      final source = rowConfig['source'] as String? ?? 'imdb';
      final type = rowConfig['type'] as String? ?? 'user_list';
      final sourceLabel = switch (source) {
        'imdb' => 'IMDb',
        'tmdb' => 'TMDB',
        'letterboxd' => 'Letterboxd',
        'mdblist' => 'MDBList',
        _ => source.toUpperCase(),
      };
      final typeLabel = switch (type) {
        'user_list' =>
          source == 'tmdb'
              ? 'List'
              : (source == 'mdblist' ? '' : 'List from URL'),
        'user_diary' => 'Diary',
        'watchlist' => 'Watchlist',
        'films' => 'Complete Films',
        'awards_events' => 'Awards/Events',
        'movie_collection' => 'Collection',
        _ => type,
      };
      return '$sourceLabel $typeLabel'.trim();
    }
    return null;
  }

  Widget _buildHomeInitialLoadingSkeleton({
    required BuildContext context,
    required UserPreferences prefs,
    required PosterSize posterSize,
  }) {
    final safeTop = _safeTop;
    final pageModern = _pageUsesModernLayout();
    final navbarIsTop =
        prefs.get(UserPreferences.navbarPosition) == NavbarPosition.top;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    // A right to left row starts at the right edge and ends at a left sidebar.
    final endsAtSidebar = rtl && !navbarIsTop && !PlatformDetection.useMobileUi;
    final leadingInset =
        (navbarIsTop || rtl
            ? 16.0 +
                  (PlatformDetection.isTV && !PlatformDetection.useMobileUi
                      ? tvTopNavbarRowInset
                      : 0.0)
            : 56.0) +
        (pageModern ? _kHomeRowLabelInset : 0);
    final platformScale = homeRowPlatformScale(_desktopUiScaleFactor());
    final v2ImageHeight = modernImageHeight(posterSize, platformScale);
    final v2PortraitWidth = v2ImageHeight * (2 / 3);
    final cardWidth = pageModern
        ? v2PortraitWidth
        : (posterSize.portraitHeight.toDouble() * platformScale * (2 / 3));
    final imageHeight = pageModern
        ? v2ImageHeight
        : (posterSize.portraitHeight.toDouble() * platformScale);

    return SkeletonShimmer(
      child: ListView(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.only(
          left: endsAtSidebar ? 56.0 : 0,
          top: safeTop + (navbarIsTop ? 70.0 : 24.0),
          bottom: 48.0,
        ),
        children: [
          for (int i = 0; i < 4; i++) ...[
            Padding(
              padding: EdgeInsetsDirectional.only(
                start: leadingInset,
                bottom: 8.0,
                top: i == 0 ? 0 : 24.0,
              ),
              child: SkeletonBox(
                width: 140.0 + (i * 24),
                height: 18,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            SkeletonHomeRow(
              cardWidth: cardWidth,
              imageHeight: imageHeight,
              leadingPadding: leadingInset,
              itemSpacing: 14.0,
              isModern: pageModern,
              count: 8,
            ),
          ],
        ],
      ),
    );
  }

  // Phones pull Home down to refresh it, the same as tapping Home.
  Widget _pullToRefresh(Widget list) {
    if (!PlatformDetection.useMobileUi) return list;
    return RefreshIndicator(
      edgeOffset: MediaQuery.paddingOf(context).top,
      onRefresh: () => widget.viewModel.refresh(newMediaBar: true),
      child: list,
    );
  }

  @override
  Widget build(BuildContext context) {
    final list = _buildRows(context);
    final topBar = widget.topBar;
    if (topBar == null) return list;
    return Stack(
      children: [
        // Rows that scroll past the top go out of sight under the host's bar.
        Positioned.fill(
          child: ClipRect(
            clipper: _OverlayTopClipper(_infoTopPadding()),
            child: list,
          ),
        ),
        Positioned(
          top: _infoTopPadding() - widget.topBarExtent,
          left: 0,
          right: 0,
          height: widget.topBarExtent,
          child: topBar,
        ),
      ],
    );
  }

  /// The room the navbar takes above the info band and the first row.
  double _rowsNavbarHeight() {
    final fullScreenRows =
        !PlatformDetection.useMobileUi &&
        widget.prefs.get(UserPreferences.fullScreenRows);
    final navbarIsTop =
        widget.prefs.get(UserPreferences.navbarPosition) == NavbarPosition.top;
    return PlatformDetection.isTV
        ? (fullScreenRows ? 95.0 : (navbarIsTop ? 45.0 : 15.0))
        : (navbarIsTop
              ? (PlatformDetection.useMobileUi ? 60.0 : 80.0)
              : (fullScreenRows ? 0.0 : 80.0));
  }

  double _infoTopPadding() {
    final navbarHeight = _rowsNavbarHeight();
    final infoTopBasePadding =
        (!PlatformDetection.useMobileUi && navbarHeight == 0) ? 14.0 : 8.0;
    return _safeTop + navbarHeight + infoTopBasePadding;
  }

  /// Where Classic rows start with no band above them. A host's top bar hangs
  /// below the navbar, so there they start under it.
  double get _classicRowsTop => widget.topBar == null
      ? _safeTop + 56
      : math.max(_safeTop + 56, _infoTopPadding());

  Widget _buildRows(BuildContext context) {
    final rowsStale = _rowsStale;
    _rowsStale = false;
    if (rowsStale) _builtRows.clear();
    final rows = widget.viewModel.rows;
    // Guard against a stale focused-row index pointing past the end of the
    // (potentially shorter) new row list
    if (_activeFocusedRowIndex != null &&
        _activeFocusedRowIndex! >= rows.length) {
      _activeFocusedRowIndex = null;
    }
    final prefs = widget.prefs;
    final posterSize = _homePosterSize();
    final watchedBehavior = prefs.get(UserPreferences.watchedIndicatorBehavior);
    final focusColor = Color(prefs.get(UserPreferences.focusColor).colorValue);
    final cardExpansion = prefs.get(UserPreferences.cardFocusExpansion);
    final useSeriesThumbs = prefs.get(UserPreferences.seriesThumbnailsEnabled);

    if (widget.viewModel.isLoading && rows.isEmpty) {
      return _buildHomeInitialLoadingSkeleton(
        context: context,
        prefs: prefs,
        posterSize: posterSize,
      );
    }

    _updateOffsets();
    final includeMediaBar = _isMediaBarIncluded();
    final bannerMode = _isBannerMode();
    final mediaBarExtent = _mediaBarExtent();
    final mediaBarMode = drawnMediaBarMode(prefs, effective: true);
    // Moonfin and MakD keep their backdrop full height under a peeking row and
    // move their content above it. The other styles shrink to what is left.
    final mediaBarUnderRows =
        mediaBarMode == UserPreferences.mediaBarModeMoonfin ||
        mediaBarMode == UserPreferences.mediaBarModeMakd;
    final mediaBarHeight = _rowPeek == 0
        ? _mediaBarHeight()
        : mediaBarUnderRows
        ? _peekedBarHeight()
        : _peekedBarHeight() - _rowPeekCover;
    final mediaBarRowPeek = mediaBarUnderRows ? _rowPeekCover : 0.0;
    // The peeking row steps aside with the navbar while a trailer fills the
    // screen.
    final rowsFadeForTrailer = mediaBarRowPeek > 0;
    final showInfoOverlay = _showHomeRowDetails();
    final safeTop = _safeTop;
    final fullScreenRows =
        !PlatformDetection.useMobileUi &&
        prefs.get(UserPreferences.fullScreenRows);
    final navbarIsLeft =
        widget.prefs.get(UserPreferences.navbarPosition) == NavbarPosition.left;
    final navbarHeight = _rowsNavbarHeight();
    final firstRowBand = _rowShowsBand(0);
    final listTopPadding = includeMediaBar || firstRowBand
        ? 0.0
        : _pageUsesModernLayout()
        ? (fullScreenRows
              ? (safeTop + navbarHeight + 8.0).clamp(56.0, double.infinity)
              : safeTop + navbarHeight + 8)
        : _classicRowsTop;
    final sidebarOnLeft = navbarIsLeft && !PlatformDetection.useMobileUi;
    // The room a row keeps from a screen edge with no sidebar on it.
    final edgeInset = PlatformDetection.useMobileUi
        ? 0.0
        : (PlatformDetection.isTV ? tvTopNavbarRowInset : 0.0) + 16.0;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    // A right to left row ends at the left sidebar, and a row that doesn't
    // clip itself would draw its last card whole across the sidebar's icons.
    final clipAtSidebar = rtl && sidebarOnLeft;
    final rowInsets = EdgeInsets.only(
      left: sidebarOnLeft ? 56.0 + 16.0 : (rtl ? 0 : edgeInset),
      right: rtl ? edgeInset : 0,
    );
    Widget insetRow(Widget child) => Padding(
      padding: rowInsets,
      child: clipAtSidebar
          ? ClipRect(clipper: const _SidebarEdgeClipper(), child: child)
          : child,
    );
    final infoTopPadding = _infoTopPadding();
    // Reserve the info band height up-front so revealing/hiding the InfoArea
    // overlay (a Stack child) does not shift row positions in the ListView.
    // _updateOffsets works it out.
    final infoOverlayPlaceholder = _infoOverlayPlaceholder;

    final infoPlaceholderHeightBuilder = bannerMode
        ? ValueListenableBuilder<bool>(
            valueListenable: _infoRevealedNotifier,
            builder: (context, revealed, _) =>
                SizedBox(height: revealed ? infoOverlayPlaceholder : 0.0),
          )
        : SizedBox(height: infoOverlayPlaceholder);

    final overlayBottom = _overlayBottom;
    final rowTopOffsets = _rowTopOffsets;
    final rowExtents = _rowExtents;
    final headerCount = (includeMediaBar ? 1 : 0) + 1;
    // The tops past the first follow from the extents, apart from the focused
    // row's spacing, and rows only read their tops where there is none.
    final rowsInputs = (
      _layoutPrefsVersion,
      ThemeRegistry.active,
      Localizations.localeOf(context),
      rowTopOffsets.firstOrNull,
      rowExtents,
      overlayBottom,
      showInfoOverlay,
      rowsFadeForTrailer,
      rowInsets,
      headerCount,
    );
    final reuseRows = !rowsStale && rowsInputs == _builtRowsInputs;
    if (!reuseRows) _builtRows.clear();
    _builtRowsInputs = rowsInputs;
    Widget keepRow(HomeRow row, int index, Widget built) {
      _builtRows[row.id] = (row: row, index: index, widget: built);
      return built;
    }

    final minBottomPadding = _pageUsesModernLayout() ? 24.0 : 32.0;
    final double neededBottomPadding;
    if (PlatformDetection.useMobileUi) {
      // Touch moves the list rather than a row at a time, so the room kept
      // below for that reads as blank space here. It only needs to clear the
      // navbar the rows scroll behind.
      neededBottomPadding = minBottomPadding + _bottomNavbarInset();
    } else {
      // Ensure the last row can be scrolled so its top sits just below the
      // info overlay, otherwise scroll targets clamp to maxScrollExtent and
      // rows drift higher in the viewport as the user navigates downward.
      final viewportHeight = MediaQuery.of(context).size.height;
      final lastRowExtent = rowExtents.isEmpty ? 0.0 : rowExtents.last;
      // The last row rests under the band only when it shows its details there.
      final lastRowOverlayBottom =
          rowExtents.isEmpty || _rowShowsBand(rowExtents.length - 1)
          ? overlayBottom
          : _plainOverlayBottom;
      neededBottomPadding =
          (viewportHeight -
                  (lastRowOverlayBottom +
                      (_pageUsesModernLayout() ? 4.0 : 8.0)) -
                  lastRowExtent)
              .clamp(minBottomPadding, double.infinity);
    }

    _ensureInitialHomeFocus(rows);

    if (!widget.viewModel.isLoading && rows.isEmpty && !includeMediaBar) {
      final emptyBuilder = widget.emptyBuilder;
      if (emptyBuilder != null) return emptyBuilder(context);
      final l10n = AppLocalizations.of(context);
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              l10n.noHomeRowsLoaded,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(
              l10n.noHomeRowsHint,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurface.withAlpha(160),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () =>
                  widget.viewModel.refresh(preserveExisting: false),
              child: Text(l10n.retryHomeRows),
            ),
          ],
        ),
      );
    }

    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (_) => _markUserGesture(),
      onPointerSignal: (pointerSignal) {
        if (pointerSignal is PointerScrollEvent) {
          _lastMouseWheelTime = DateTime.now();
          // A wheel tick is the user taking over, so the delayed realign on
          // return must not fight it.
          _returnScrollRowId = null;
        }
      },
      child: Stack(
        children: [
          // Back's return to the top focuses this, and it drops d-pad presses
          // until the scroll lands.
          Positioned(
            left: 0,
            top: 0,
            child: Focus(
              focusNode: _returnHoldFocusNode,
              onKeyEvent: (_, event) {
                final key = event.logicalKey;
                return event.isActionable &&
                        (key.isDirectional || key.isSelectKey)
                    ? KeyEventResult.handled
                    : KeyEventResult.ignored;
              },
              child: const SizedBox.shrink(),
            ),
          ),
          Positioned.fill(
            child: Focus(
              canRequestFocus: false,
              skipTraversal: true,
              onKeyEvent: (_, event) => _handleRowsKeyEvent(event),
              child: _pullToRefresh(
                ListView.builder(
                  controller: _scrollController,
                  // A Home too short to scroll still has to take the pull.
                  physics: PlatformDetection.useMobileUi
                      ? const AlwaysScrollableScrollPhysics()
                      : null,
                  padding: EdgeInsets.only(
                    top: listTopPadding,
                    bottom: neededBottomPadding,
                  ),
                  itemCount: rows.length + headerCount,
                  // A rebuild mid-move keeps the extent the move set.
                  scrollCacheExtent: ScrollCacheExtent.pixels(
                    _rowMoveCacheExtent ?? _rowsRestingCacheExtent,
                  ),
                  itemBuilder: (context, index) {
                    if (includeMediaBar && index == 0) {
                      return ValueListenableBuilder<bool>(
                        valueListenable: _mediaBarVisibleNotifier,
                        builder: (context, mediaBarVisible, _) {
                          return AnimatedOpacity(
                            duration: _mediaBarFadeDuration,
                            curve: Curves.easeInOutCubic,
                            opacity: mediaBarVisible ? 1.0 : 0.0,
                            child: IgnorePointer(
                              ignoring: !mediaBarVisible,
                              child: ValueListenableBuilder<bool>(
                                valueListenable: widget.isHoverPausedNotifier,
                                builder: (context, isHoverPaused, _) {
                                  return ValueListenableBuilder<bool>(
                                    valueListenable:
                                        widget.isScrolledToTopNotifier,
                                    builder: (context, isScrolledToTop, _) {
                                      return ListenableBuilder(
                                        listenable: _mediaBarPauseInputs,
                                        builder: (context, _) {
                                          final chromeAudioActive =
                                              _chromeAudioActiveNotifier.value;
                                          // Mobile leaves _isActivelyScrolling out. Nothing listens
                                          // for its idle reset, so a stale true would pin the bar
                                          // paused after scrolling back to the top, and
                                          // isScrolledToTop already covers pausing during a scroll.
                                          final barPaused =
                                              isHoverPaused ||
                                              !isScrolledToTop ||
                                              (!PlatformDetection.isMobile &&
                                                  _isActivelyScrolling) ||
                                              chromeAudioActive ||
                                              _screensaverVisible.value;

                                          final bar = RepaintBoundary(
                                            child:
                                                bannerMode &&
                                                    activeMediaBarLayout(
                                                          prefs,
                                                        ) ==
                                                        null
                                                ? BannerMediaBar(
                                                    viewModel: widget
                                                        .mediaBarViewModel!,
                                                    prefs: prefs,
                                                    height: mediaBarHeight,
                                                    externallyPaused:
                                                        barPaused ||
                                                        !mediaBarVisible ||
                                                        _activePreviewKey !=
                                                            null,
                                                    focusNode:
                                                        _mediaBarFocusNode,
                                                    onNavigateDown:
                                                        _moveFocusFromMediaBarToRows,
                                                    onNavigateUp:
                                                        _navigateFromMediaBarToNavbar,
                                                    onNavigateLeft: navbarIsLeft
                                                        ? _navigateFromMediaBarToNavbar
                                                        : null,
                                                    onOpen: (item) =>
                                                        context.push(
                                                          MediaBar.destinationFor(
                                                            item,
                                                          ),
                                                        ),
                                                    onPlay: (item) =>
                                                        context.push(
                                                          MediaBar.destinationFor(
                                                            item,
                                                            autoPlay: true,
                                                          ),
                                                        ),
                                                  )
                                                : MediaBar(
                                                    viewModel: widget
                                                        .mediaBarViewModel!,
                                                    prefs: prefs,
                                                    externallyPaused:
                                                        barPaused ||
                                                        !mediaBarVisible ||
                                                        _activePreviewKey !=
                                                            null,
                                                    // A TV trailer hides the navbar,
                                                    // so it only plays while the bar
                                                    // itself has focus.
                                                    trailerPaused:
                                                        PlatformDetection
                                                            .isTV &&
                                                        !_mediaBarFocusNode
                                                            .hasFocus,
                                                    height: mediaBarHeight,
                                                    rowPeek: mediaBarRowPeek,
                                                    onNavigateDown:
                                                        _moveFocusFromMediaBarToRows,
                                                    onNavigateUp:
                                                        _navigateFromMediaBarToNavbar,
                                                    onNavigateLeft: navbarIsLeft
                                                        ? _navigateFromMediaBarToNavbar
                                                        : null,
                                                    focusNode:
                                                        _mediaBarFocusNode,
                                                  ),
                                          );
                                          if (_rowPeek == 0) return bar;
                                          // The slot ends where the first row
                                          // starts, and the bar draws on under it.
                                          return SizedBox(
                                            height: mediaBarExtent,
                                            child: OverflowBox(
                                              alignment: Alignment.topCenter,
                                              minHeight: mediaBarHeight,
                                              maxHeight: mediaBarHeight,
                                              child: bar,
                                            ),
                                          );
                                        },
                                      );
                                    },
                                  );
                                },
                              ),
                            ),
                          );
                        },
                      );
                    }
                    final infoIndex = includeMediaBar ? 1 : 0;
                    if (index == infoIndex) {
                      return infoPlaceholderHeightBuilder;
                    }
                    final row = rows[index - headerCount];
                    final rowIndex = index - headerCount;
                    final kept = _builtRows[row.id];
                    if (reuseRows &&
                        kept != null &&
                        identical(kept.row, row) &&
                        kept.index == rowIndex) {
                      return kept.widget;
                    }
                    final l10n = AppLocalizations.of(context);
                    late final Widget rowChild;
                    if (row.isLoading) {
                      rowChild = LibraryRow(
                        title: _localizedRowTitle(row, l10n),
                        isLoading: true,
                        children: const [],
                      );
                    } else if (row.rowType == HomeRowType.watchParties) {
                      rowChild = _buildWatchPartiesRow(
                        row,
                        focusColor,
                        posterSize: posterSize,
                        rowIndex: rowIndex,
                      );
                    } else if (isGameHomeRow(row)) {
                      rowChild = _buildGamesRow(
                        row,
                        focusColor,
                        cardExpansion,
                        posterSize: posterSize,
                        rowIndex: rowIndex,
                      );
                    } else if (row.rowType == HomeRowType.liveTv) {
                      rowChild = _buildLiveTvRow(
                        row,
                        focusColor,
                        cardExpansion,
                        posterSize: posterSize,
                        rowIndex: rowIndex,
                      );
                    } else if (row.rowType == HomeRowType.libraryTilesSmall) {
                      rowChild = _buildLibraryButtonsRow(
                        row,
                        focusColor,
                        cardExpansion,
                        posterSize: posterSize,
                        rowIndex: rowIndex,
                      );
                    } else {
                      rowChild = _buildMediaRow(
                        row: row,
                        rowIndex: rowIndex,
                        prefs: prefs,
                        posterSize: posterSize,
                        watchedBehavior: watchedBehavior,
                        focusColor: focusColor,
                        cardExpansion: cardExpansion,
                        useSeriesThumbs: useSeriesThumbs,
                        l10n: l10n,
                      );
                    }

                    final contentHeight = _rowContentHeight(
                      row,
                      posterSize,
                      prefs,
                    );
                    final targetExtent = rowExtents[rowIndex];
                    final isRowsV2 = isHomeRowModern(row, prefs);
                    final extraTopPadding = isRowsV2
                        ? ((targetExtent - contentHeight) * 0.1).clamp(
                            0.0,
                            double.infinity,
                          )
                        : ((targetExtent - contentHeight) / 2.0).clamp(
                            0.0,
                            double.infinity,
                          );

                    final paddedRowChild = extraTopPadding > 0.0
                        ? Padding(
                            padding: EdgeInsets.only(top: extraTopPadding),
                            child: rowChild,
                          )
                        : rowChild;
                    final shownRowChild = rowsFadeForTrailer
                        ? ListenableBuilder(
                            listenable:
                                NavigationLayout.trailerChromeListenable,
                            builder: (context, child) => AnimatedOpacity(
                              opacity: NavigationLayout.trailerHidesChrome
                                  ? 0.0
                                  : 1.0,
                              duration: const Duration(milliseconds: 200),
                              child: child,
                            ),
                            child: paddedRowChild,
                          )
                        : paddedRowChild;

                    // Padding only bites if rows honour the extent worked out
                    // above, so all of them are pinned to it apart from mobile
                    // full screen rows, which size themselves.
                    final bool lockRowHeight =
                        !PlatformDetection.useMobileUi || !fullScreenRows;

                    if (row.isLoading) {
                      final itemWidget = insetRow(
                        ListenableBuilder(
                          listenable: _rowShiftInputs,
                          builder: (context, _) {
                            return _buildShiftedRow(
                              child: shownRowChild,
                              rowIndex: rowIndex,
                              rowTopOffsets: rowTopOffsets,
                              rowExtents: rowExtents,
                              showInfoOverlay: showInfoOverlay,
                              overlayBottom: overlayBottom,
                            );
                          },
                        ),
                      );
                      if (lockRowHeight) {
                        return SizedBox(
                          height: rowExtents[rowIndex],
                          child: itemWidget,
                        );
                      }
                      return itemWidget;
                    }

                    final fullScreenV2Row =
                        _pageUsesModernLayout() && fullScreenRows;
                    final needsShiftListener =
                        showInfoOverlay || fullScreenV2Row;
                    final shiftedRow = needsShiftListener
                        ? ListenableBuilder(
                            listenable: _rowShiftInputs,
                            builder: (context, _) {
                              return _buildShiftedRow(
                                child: shownRowChild,
                                rowIndex: rowIndex,
                                rowTopOffsets: rowTopOffsets,
                                rowExtents: rowExtents,
                                showInfoOverlay: showInfoOverlay,
                                overlayBottom: overlayBottom,
                              );
                            },
                          )
                        : shownRowChild;
                    final itemWidget = insetRow(
                      ValueListenableBuilder<int?>(
                        valueListenable: _activeFocusedRowNotifier,
                        builder: (context, activeRowIndex, _) {
                          return AnimatedPadding(
                            duration: _focusedRowSpacingDuration,
                            curve: Curves.easeOutCubic,
                            padding: EdgeInsets.symmetric(
                              vertical:
                                  (PlatformDetection.isTV &&
                                      !fullScreenRows &&
                                      !_rowShowsBand(rowIndex) &&
                                      rowIndex == activeRowIndex)
                                  ? _focusedRowExtraSpacing
                                  : 0,
                            ),
                            // The focused row's spacing goes around its
                            // pinned height, so the rows below move away as
                            // the row offsets expect instead of its content
                            // sliding into the next row.
                            child:
                                lockRowHeight && !PlatformDetection.useMobileUi
                                ? SizedBox(
                                    height: rowExtents[rowIndex],
                                    child: shiftedRow,
                                  )
                                : shiftedRow,
                          );
                        },
                      ),
                    );
                    if (lockRowHeight && PlatformDetection.useMobileUi) {
                      // The rows below slide with a card a tap grows.
                      return keepRow(
                        row,
                        rowIndex,
                        AnimatedContainer(
                          duration: prefs
                              .get(UserPreferences.modernCardTransitionSpeed)
                              .duration,
                          curve: Curves.easeInOutCubic,
                          height: rowExtents[rowIndex],
                          child: itemWidget,
                        ),
                      );
                    }
                    return keepRow(row, rowIndex, itemWidget);
                  },
                ),
              ),
            ),
          ),
          ValueListenableBuilder<bool>(
            valueListenable: _infoRevealedNotifier,
            builder: (context, infoRevealed, _) {
              if (infoRevealed && showInfoOverlay) {
                return Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: IgnorePointer(
                    child: Padding(
                      padding:
                          rowInsets +
                          EdgeInsets.fromLTRB(
                            _kHomeRowLabelInset,
                            infoTopPadding,
                            16,
                            8,
                          ),
                      child: ValueListenableBuilder<AggregatedItem?>(
                        valueListenable: widget.selectedItemNotifier,
                        builder: (context, selectedItem, _) {
                          // Only a row that shows its details here fills the
                          // band. Others show them under themselves, or not.
                          if (!_rowShowsBand(
                            _focusedRowIndex(
                              FocusManager.instance.primaryFocus,
                            ),
                          )) {
                            return const SizedBox.shrink();
                          }
                          return InfoArea(item: selectedItem);
                        },
                      ),
                    ),
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildLiveTvRow(
    HomeRow row,
    Color focusColor,
    bool cardExpansion, {
    required PosterSize posterSize,
    required int rowIndex,
  }) {
    final l10n = AppLocalizations.of(context);
    final metadataScale = _desktopUiScaleFactor();
    final squarePosterSide = _squarePosterSide(posterSize);
    final rowHeight = squarePosterSide + (56 * metadataScale);
    final actions = <_LiveTvAction>[
      _LiveTvAction(Icons.tv_rounded, l10n.guide, Destinations.liveTvGuide),
      _LiveTvAction(
        Icons.fiber_manual_record_rounded,
        l10n.recordings,
        Destinations.liveTvRecordings,
      ),
      _LiveTvAction(
        Icons.schedule_rounded,
        l10n.schedule,
        Destinations.liveTvSchedule,
      ),
      _LiveTvAction(
        Icons.movie_creation,
        l10n.series,
        Destinations.liveTvSeriesRecordings,
      ),
    ];
    return _buildTitledRow(
      key: _rowContainerKey(rowIndex),
      title: _localizedRowTitle(row, l10n),
      rowIndex: rowIndex,
      hasItems: actions.isNotEmpty,
      height: rowHeight,
      child: LockedFocusRow<_LiveTvAction>(
        key: _rowKey(rowIndex),
        items: actions,
        hubKey: _hubKeyForRow(row),
        controller: _rowHorizontalController(rowIndex),
        height: rowHeight,
        itemExtent: squarePosterSide,
        itemSpacing: _rowItemSpacing(squarePosterSide, cardExpansion),
        focusOutset: MediaCard.focusGap(squarePosterSide, minimum: 0) + 2.0,
        clipBehavior: cardExpansion ? Clip.none : Clip.hardEdge,
        padding: _kHomeRowPadding,
        onIndexChanged: (_, _) {
          _onHomeRowTileFocused(null);
        },
        onFocusChange: (has) => _onRowFocusTracked(rowIndex, has),
        onVerticalNavigation: (isUp) =>
            _onRowVerticalNavigation(rowIndex: rowIndex, isUp: isUp),
        onLeftEdge: _onRowLeftEdge,
        onTap: (_, action) => context.push(action.destination),
        itemBuilder: (ctx, action, idx, isFocused) {
          return Align(
            alignment: Alignment.topCenter,
            child: SizedBox.square(
              dimension: squarePosterSide,
              child: GridButtonCard(
                icon: action.icon,
                label: action.label,
                width: squarePosterSide,
                height: squarePosterSide,
                focusColor: focusColor,
                cardFocusExpansion: cardExpansion,
                externalIsFocused: isFocused,
                onTap: () => context.push(action.destination),
              ),
            ),
          );
        },
      ),
    );
  }

  /// A Modern or Carousel game row has no top band, so it keeps room under
  /// its cards for the focused game's description. Touch never focuses a
  /// card.
  bool _showsGameDescription(HomeRow row) =>
      _modernSpacing(row) && !PlatformDetection.useMobileUi;

  static const double _kGameDescriptionLineHeight = 1.4;

  TextStyle _gameDescriptionStyle() =>
      (Theme.of(context).textTheme.bodyMedium ?? const TextStyle(fontSize: 14))
          .copyWith(
            color: AppColorScheme.onSurface.withValues(alpha: 0.85),
            height: _kGameDescriptionLineHeight,
          );

  /// Three lines of the description, then a gap before the next row.
  double _gameDescriptionHeight() {
    final fontSize = _gameDescriptionStyle().fontSize ?? 14;
    final line =
        MediaQuery.textScalerOf(context).scale(fontSize) *
        _kGameDescriptionLineHeight;
    return 4 + line * 3 + 24 * _desktopUiScaleFactor();
  }

  /// The cards with their titles, plus room under them for a focused card to
  /// grow into.
  double _gameCardsHeight(PosterSize posterSize, bool cardExpansion) {
    final artHeight = _squarePosterSide(posterSize);
    return artHeight +
        (56 * _desktopUiScaleFactor()) +
        _focusHeadroom(artHeight, cardExpansion);
  }

  double _gameRowHeight(
    HomeRow row,
    PosterSize posterSize,
    UserPreferences prefs,
  ) =>
      _gameCardsHeight(
        posterSize,
        prefs.get(UserPreferences.cardFocusExpansion),
      ) +
      (_showsGameDescription(row) ? _gameDescriptionHeight() : 0);

  /// A game library's recent games, each card shaped like its box art the way
  /// the game screens draw it.
  Widget _buildGamesRow(
    HomeRow row,
    Color focusColor,
    bool cardExpansion, {
    required PosterSize posterSize,
    required int rowIndex,
  }) {
    final metadataScale = _desktopUiScaleFactor();
    final artHeight = _squarePosterSide(posterSize);
    final headroom = _focusHeadroom(artHeight, cardExpansion);
    final cardWidth = artHeight / RetroArtworkShape.portraitHeightRatio;
    final cells = [
      for (final item in row.items)
        RetroArtworkShape.cellFor(gameItemBoxartAspect(item)),
    ];
    final gamesApi = GetIt.instance<MediaServerClient>().gamesApi;
    final showDescription = _showsGameDescription(row);

    void open(AggregatedItem item) => context.push(
      Destinations.gameDetailOf(gameItemLibraryId(item), item.id),
    );

    final cards = LockedFocusRow<AggregatedItem>(
      key: _rowKey(rowIndex),
      items: row.items,
      hubKey: _hubKeyForRow(row),
      controller: _rowHorizontalController(rowIndex),
      height: _gameCardsHeight(posterSize, cardExpansion),
      itemExtent: cardWidth,
      itemExtentOf: (index) => cardWidth * cells[index].width,
      itemSpacing: _rowItemSpacing(cardWidth, cardExpansion),
      focusOutset: MediaCard.focusGap(cardWidth, minimum: 0) + 2.0,
      clipBehavior: cardExpansion ? Clip.none : Clip.hardEdge,
      padding: _kHomeRowPadding.copyWith(bottom: 5 + headroom),
      onIndexChanged: (_, item) {
        _focusedGame.value = (row.id, item);
        _onHomeRowTileFocused(item);
      },
      onFocusChange: (has) {
        if (!has && _focusedGame.value?.$1 == row.id) _focusedGame.value = null;
        _onRowFocusTracked(rowIndex, has);
      },
      onVerticalNavigation: (isUp) =>
          _onRowVerticalNavigation(rowIndex: rowIndex, isUp: isUp),
      onLeftEdge: _onRowLeftEdge,
      onTap: (_, item) => open(item),
      itemBuilder: (ctx, item, index, isFocused) => GamePosterCard(
        imageUrl: gamesApi?.thumbUrl(
          libraryId: gameItemLibraryId(item),
          gameId: item.id,
        ),
        title: item.name,
        fileName: gameItemFileName(item),
        seed: item.id,
        width: cardWidth * cells[index].width,
        imageHeight: cardWidth * cells[index].height,
        artworkSlotHeight: artHeight,
        externalIsFocused: isFocused,
        focusColor: focusColor,
        cardFocusExpansion: cardExpansion,
        focusGrowsDown: true,
        onTap: () => open(item),
      ),
    );

    return _buildTitledRow(
      key: _rowContainerKey(rowIndex),
      title: _localizedRowTitle(row, AppLocalizations.of(context)),
      rowIndex: rowIndex,
      hasItems: true,
      height: _gameRowHeight(row, posterSize, widget.prefs),
      child: !showDescription
          ? cards
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                cards,
                SizedBox(
                  height: _gameDescriptionHeight(),
                  child: Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(
                      _kHomeRowLabelInset,
                      4,
                      _kHomeRowTrailingInset,
                      0,
                    ),
                    child: ValueListenableBuilder<(String, AggregatedItem)?>(
                      valueListenable: _focusedGame,
                      builder: (context, focused, _) => Container(
                        alignment: AlignmentDirectional.topStart,
                        constraints: BoxConstraints(
                          maxWidth: 1200 * metadataScale,
                        ),
                        child: BidiText(
                          focused?.$1 == row.id
                              ? cleanOverview(focused!.$2.overview)
                                    .replaceAll(RegExp(r'\s+'), ' ')
                              : '',
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: _gameDescriptionStyle(),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  /// Rooms to join, newest first, then SyncPlay's groups on Jellyfin, then
  /// a card to start one.
  Widget _buildWatchPartiesRow(
    HomeRow row,
    Color focusColor, {
    required PosterSize posterSize,
    required int rowIndex,
  }) {
    final l10n = AppLocalizations.of(context);
    final metadataScale = _desktopUiScaleFactor();
    final side = _squarePosterSide(posterSize);
    final rowHeight = side + (56 * metadataScale);
    final width = side * 1.6;
    final service = GetIt.instance<WatchPartyRoomsService>();
    final client = GetIt.instance<MediaServerClient>();
    final labels = client.features.supportsSyncPlay;
    final cards = <Object?>[...service.rooms, ...service.groups, null];

    void open(Object? card) {
      if (card is MoonbaseRoomSummary) {
        unawaited(joinListedRoom(context, card));
      } else if (card is SyncPlayGroupInfo) {
        unawaited(joinSyncPlayGroup(context, card));
      } else if (startsSyncPlay()) {
        unawaited(
          Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const SyncPlayScreen()),
          ),
        );
      } else {
        final navigator = Navigator.of(context);
        unawaited(
          GetIt.instance<SiloWatchPartyManager>().create().then((_) {
            if (!navigator.mounted) return;
            navigator.push(
              MaterialPageRoute<void>(
                builder: (_) => const SiloWatchPartyScreen(),
              ),
            );
          }),
        );
      }
    }

    return _buildTitledRow(
      key: _rowContainerKey(rowIndex),
      title: l10n.watchParties,
      rowIndex: rowIndex,
      hasItems: true,
      height: rowHeight,
      child: LockedFocusRow<Object?>(
        key: _rowKey(rowIndex),
        items: cards,
        hubKey: _hubKeyForRow(row),
        controller: _rowHorizontalController(rowIndex),
        height: rowHeight,
        itemExtent: width,
        itemSpacing: _rowItemSpacing(side, false),
        focusOutset: MediaCard.focusGap(width, minimum: 0) + 2.0,
        clipBehavior: Clip.hardEdge,
        padding: _kHomeRowPadding,
        onIndexChanged: (_, _) => _onHomeRowTileFocused(null),
        onFocusChange: (has) => _onRowFocusTracked(rowIndex, has),
        onVerticalNavigation: (isUp) =>
            _onRowVerticalNavigation(rowIndex: rowIndex, isUp: isUp),
        onLeftEdge: _onRowLeftEdge,
        onTap: (_, card) => open(card),
        itemBuilder: (ctx, card, idx, isFocused) {
          final Widget body;
          if (card is MoonbaseRoomSummary) {
            final contentId = card.selectedContentId;
            body = WatchPartyHomeCard(
              width: width,
              height: side,
              focused: isFocused,
              focusColor: focusColor,
              chips: [
                if (labels)
                  WatchPartyChip(label: l10n.watchParty, accent: true),
                if (card.hasPin)
                  WatchPartyChip(
                    label: l10n.siloPinHint,
                    icon: Icons.lock_outline_rounded,
                  ),
              ],
              imageUrl: contentId == null
                  ? null
                  : card.contentType == 'Episode'
                  ? client.imageApi.getPrimaryImageUrl(contentId, maxWidth: 480)
                  : client.imageApi.getBackdropImageUrl(
                      contentId,
                      maxWidth: 480,
                    ),
              title: watchPartyRoomTitle(l10n, card),
              line: watchPartyRoomLine(l10n, card),
              onTap: () => open(card),
            );
          } else if (card is SyncPlayGroupInfo) {
            body = WatchPartyHomeCard(
              width: width,
              height: side,
              focused: isFocused,
              focusColor: focusColor,
              chips: [WatchPartyChip(label: l10n.syncPlay)],
              title: card.groupName ?? l10n.syncPlayGroupFallbackName,
              line: l10n.watchPartyWatchingCount(card.participants.length),
              onTap: () => open(card),
            );
          } else {
            body = WatchPartyHomeCard(
              width: width,
              height: side,
              focused: isFocused,
              focusColor: focusColor,
              icon: Icons.add_rounded,
              title: l10n.watchPartyStart,
              onTap: () => open(card),
            );
          }
          return Align(alignment: Alignment.topCenter, child: body);
        },
      ),
    );
  }

  Widget _buildLibraryButtonsRow(
    HomeRow row,
    Color focusColor,
    bool cardExpansion, {
    required PosterSize posterSize,
    required int rowIndex,
  }) {
    final l10n = AppLocalizations.of(context);
    final metadataScale = _desktopUiScaleFactor();
    final squarePosterSide = _squarePosterSide(posterSize);
    final rowHeight = squarePosterSide + (56 * metadataScale);
    return _buildTitledRow(
      key: _rowContainerKey(rowIndex),
      title: _localizedRowTitle(row, l10n),
      rowIndex: rowIndex,
      hasItems: row.items.isNotEmpty,
      height: rowHeight,
      child: LockedFocusRow<AggregatedItem>(
        key: _rowKey(rowIndex),
        items: row.items,
        itemKey: _rowItemIdentity,
        hubKey: _hubKeyForRow(row),
        controller: _rowHorizontalController(rowIndex),
        height: rowHeight,
        itemExtent: squarePosterSide,
        itemSpacing: _rowItemSpacing(squarePosterSide, cardExpansion),
        focusOutset: MediaCard.focusGap(squarePosterSide, minimum: 0) + 2.0,
        clipBehavior: cardExpansion ? Clip.none : Clip.hardEdge,
        padding: _kHomeRowPadding,
        onIndexChanged: (_, item) {
          _onHomeRowTileFocused(item);
        },
        onFocusChange: (has) => _onRowFocusTracked(rowIndex, has),
        onVerticalNavigation: (isUp) =>
            _onRowVerticalNavigation(rowIndex: rowIndex, isUp: isUp),
        onLeftEdge: _onRowLeftEdge,
        onTap: (_, item) => _navigateToLibrary(context, item),
        onLongPress: (_, item) =>
            showContextMenu(context, item, onChanged: () => setState(() {})),
        itemBuilder: (ctx, item, idx, isFocused) {
          final collectionType =
              (item.rawData['CollectionType'] as String? ?? '').toLowerCase();
          final icon = isGameLibrary(item.id, collectionType, item.name)
              ? gameLibraryIcon
              : _iconForCollectionType(collectionType);
          return Align(
            alignment: Alignment.topCenter,
            child: SizedBox.square(
              dimension: squarePosterSide,
              child: GridButtonCard(
                icon: icon,
                label: item.name,
                width: squarePosterSide,
                height: squarePosterSide,
                focusColor: focusColor,
                cardFocusExpansion: cardExpansion,
                externalIsFocused: isFocused,
                onTap: () => _navigateToLibrary(context, item),
                onLongPress: () => showContextMenu(
                  context,
                  item,
                  onChanged: () => setState(() {}),
                ),
                onSecondaryTap: () => showContextMenu(
                  context,
                  item,
                  onChanged: () => setState(() {}),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildMediaRow({
    required HomeRow row,
    required int rowIndex,
    required UserPreferences prefs,
    required PosterSize posterSize,
    required WatchedIndicatorBehavior watchedBehavior,
    required Color focusColor,
    required bool cardExpansion,
    required bool useSeriesThumbs,
    required AppLocalizations l10n,
  }) {
    final hideWatchProgress = prefs.get(UserPreferences.hideHomeWatchProgress);
    final hideUnwatchedCount = prefs.get(
      UserPreferences.hideHomeUnwatchedCount,
    );
    final showMediaTypeBadges = showsMediaTypeBadges(
      prefs.get(UserPreferences.mediaTypeBadgeBehavior),
      row.items,
    );
    final isSeerrRowOverride = isSeerrFilterRow(row);
    final look = HomeRowLook.of(row, prefs);
    final isRowsV2 = look.cards != HomeRowCards.classic;
    final isCarousel = look.details == HomeRowDetails.panelUnderRow;
    final isModernMyMediaStatic = look.cards == HomeRowCards.modernStill;
    final showsCardDetails = look.details == HomeRowDetails.underCard;
    final phoneKeyboard =
        PlatformDetection.useMobileUi &&
        isRowsV2 &&
        InputModeTracker.of(context) == InputMode.keyboard;
    final rowImageType = isSeerrRowOverride
        ? ImageType.thumb
        : (isRowsV2
              ? (isModernMyMediaStatic ? ImageType.thumb : ImageType.poster)
              : homeRowImageTypeForRow(row, prefs));
    final desktopScale = _desktopUiScaleFactor();
    final metadataScale = desktopScale;
    final platformScale = homeRowPlatformScale(desktopScale);
    final v2ImageHeight = modernImageHeight(posterSize, platformScale);
    final v2MetadataHeightBudget = _v2MetadataBudgetFor(row, prefs);
    final v2PortraitAspect = row.isAudio ? 1.0 : 2 / 3;
    final v2FocusedAspect = row.isAudio ? 1.0 : 16 / 9;
    final v2PortraitWidth = v2ImageHeight * v2PortraitAspect;
    final v2FocusedWidth = v2ImageHeight * v2FocusedAspect;
    final navbarIsTopV2 =
        widget.prefs.get(UserPreferences.navbarPosition) == NavbarPosition.top;
    final rowLeftInsetV2 =
        (navbarIsTopV2
            ? (PlatformDetection.isTV && !PlatformDetection.useMobileUi
                  ? tvTopNavbarRowInset
                  : 0.0)
            : (!PlatformDetection.useMobileUi ? 56.0 : 0.0)) +
        (!PlatformDetection.useMobileUi ? 16.0 : 0.0);
    final v2ExtendedWidth = isRowsV2
        ? (MediaQuery.of(context).size.width -
                  rowLeftInsetV2 -
                  16.0 -
                  MediaQuery.paddingOf(context).right -
                  16.0)
              .clamp(v2PortraitWidth, double.infinity)
              .toDouble()
        : v2PortraitWidth;
    // A phone caps a focused card at the row width, so the static My Media
    // card has to use the capped number or it ends up wider than any focused
    // card ever gets.
    final v2FocusedWidthForCurrentViewport =
        isRowsV2 && PlatformDetection.useMobileUi
        ? v2FocusedWidth.clamp(v2PortraitWidth, v2ExtendedWidth).toDouble()
        : v2FocusedWidth;

    double maxCardHeight = 0;
    double maxImageHeight = 0;
    double firstCardWidth = 0;
    if (isRowsV2) {
      maxImageHeight = v2ImageHeight;
      maxCardHeight = v2ImageHeight + (v2MetadataHeightBudget * metadataScale);
      firstCardWidth = isModernMyMediaStatic
          ? v2FocusedWidthForCurrentViewport
          : v2PortraitWidth;
      if (!isModernMyMediaStatic) {
        _prefetchV2RowLeadImage(
          row: row,
          rowIndex: rowIndex,
          v2ImageHeight: v2ImageHeight,
          v2FocusedWidth: v2FocusedWidth,
          useSeriesThumbs: useSeriesThumbs,
        );
      }
    } else {
      for (final item in row.items) {
        final ar = aspectRatioForRowItem(item, row, rowImageType);
        final height =
            (ar > 1
                ? posterSize.landscapeHeight.toDouble()
                : posterSize.portraitHeight.toDouble()) *
            platformScale;
        if (height > maxImageHeight) maxImageHeight = height;
        final cardHeight =
            height + (_classicCardMetadataFor(row) * metadataScale);
        if (cardHeight > maxCardHeight) maxCardHeight = cardHeight;
        if (firstCardWidth == 0) firstCardWidth = height * ar;
      }
      maxCardHeight += _classicRowPadding(row, prefs);
    }

    if (firstCardWidth == 0) {
      final defaultAspect = row.isAudio ? 1.0 : 2 / 3;
      firstCardWidth =
          posterSize.portraitHeight.toDouble() * platformScale * defaultAspect;
    }
    if (maxCardHeight == 0) {
      maxImageHeight = posterSize.portraitHeight.toDouble() * platformScale;
      maxCardHeight =
          maxImageHeight + (classicCardCaptionHeight * metadataScale);
    }

    final rowPadding = 5.0 * metadataScale;
    final headroom = look.modernSpacing
        ? 0.0
        : _focusHeadroom(maxImageHeight, cardExpansion);
    final lockedRowHeight = maxCardHeight + headroom + 2 * rowPadding;

    final subtitle = _rowSubtitle(row, l10n);
    final hasSubtitle = subtitle != null && subtitle.isNotEmpty;
    final rowTotalHeight =
        lockedRowHeight +
        (hasSubtitle ? (row.id == 'mdblist_watching_now' ? 26.0 : 18.0) : 0.0);

    if (row.isLoading && row.items.isEmpty) {
      return _buildTitledRow(
        key: _rowContainerKey(rowIndex),
        title: _localizedRowTitle(row, l10n),
        subtitle: subtitle,
        isWatchingNow: row.id == 'mdblist_watching_now',
        rowIndex: rowIndex,
        hasItems: false,
        height: rowTotalHeight,
        child: SkeletonHomeRow(
          cardWidth: firstCardWidth,
          imageHeight: isRowsV2
              ? v2ImageHeight
              : (posterSize.portraitHeight.toDouble() * platformScale),
          itemSpacing: _rowItemSpacing(firstCardWidth, cardExpansion),
          leadingPadding: isRowsV2 ? _kHomeRowLabelInset : 0,
          isModern: isRowsV2,
        ),
      );
    }

    final itemSpacing = _rowItemSpacing(firstCardWidth, cardExpansion);
    // A tap grows a card on touch screens, so the glide is for remotes and
    // keyboards only.
    final glide =
        isRowsV2 &&
            !row.isAudio &&
            !isModernMyMediaStatic &&
            !PlatformDetection.useMobileUi
        ? (_rowGlide(rowIndex)..growth = v2FocusedWidth - v2PortraitWidth)
        : null;

    final rowItems = _showsSeeAll(row, prefs)
        ? [...row.items, _seeAllItem]
        : row.items;

    return _buildTitledRow(
      key: _rowContainerKey(rowIndex),
      title: _localizedRowTitle(row, l10n),
      subtitle: subtitle,
      isWatchingNow: row.id == 'mdblist_watching_now',
      rowIndex: rowIndex,
      hasItems: row.items.isNotEmpty,
      height: rowTotalHeight,
      child: _withCarouselPanel(
        row: row,
        isCarousel: isCarousel,
        focusRow: LockedFocusRow<AggregatedItem>(
          key: _rowKey(rowIndex),
          items: rowItems,
          itemKey: _rowItemIdentity,
          hubKey: _hubKeyForRow(row),
          controller: _rowHorizontalController(rowIndex),
          height: isCarousel
              ? lockedRowHeight - _carouselPanelExtent(desktopScale)
              : lockedRowHeight,
          itemExtent: firstCardWidth,
          itemSpacing: itemSpacing,
          focusOutset: isRowsV2
              ? 4.0
              : MediaCard.focusGap(firstCardWidth, minimum: 0) + 2.0,
          glide: glide,
          clipBehavior: (isRowsV2 || cardExpansion) ? Clip.none : Clip.hardEdge,
          padding: EdgeInsetsDirectional.fromSTEB(
            _kHomeRowLabelInset,
            rowPadding,
            _kHomeRowTrailingInset,
            rowPadding + headroom,
          ),
          onFocusChange: (has) => _onRowFocusTracked(rowIndex, has),
          onVerticalNavigation: (isUp) =>
              _onRowVerticalNavigation(rowIndex: rowIndex, isUp: isUp),
          onLeftEdge: _onRowLeftEdge,
          onIndexChanged: (index, item) {
            if (identical(item, _seeAllItem)) {
              _finishSharedPreview();
              return;
            }
            final forceReveal = _forceRevealOnNextRowFocusFromMediaBar;
            _forceRevealOnNextRowFocusFromMediaBar = false;
            widget.onItemSelected(item);
            if (isCarousel) _carouselIndex(row.id).value = index;
            if (phoneKeyboard) _setGrownV2Row(row.id);
            if (isRowsV2 && !row.isAudio && !isModernMyMediaStatic) {
              _primeV2FocusedRatings(item);
              _prefetchV2FocusNeighbors(
                row: row,
                focusedIndex: index,
                v2ImageHeight: v2ImageHeight,
                v2FocusedWidth: v2FocusedWidth,
                useSeriesThumbs: useSeriesThumbs,
              );
            }
            unawaited(
              _revealAndScrollToPinnedInfo(ignoreScrollCooldown: forceReveal),
            );
            final canPreview = _supportsPreview(
              item,
              widget.prefs.resolveMediaPreviewMode(),
            );
            if (!PlatformDetection.useMobileUi && canPreview) {
              _schedulePreview(
                item,
                delay: _previewStartDelay,
                rowIndex: rowIndex,
              );
            } else {
              _finishSharedPreview();
            }
            if (index >= row.items.length - 8) {
              widget.viewModel.loadMoreForRow(rowIndex);
            }
          },
          onLongPress: (_, item) {
            if (identical(item, _seeAllItem)) return;
            showContextMenu(
              context,
              item,
              onChanged: () => setState(() {}),
              isContinueWatchingOrNextUp: _isContinueWatchingOrNextUp(row),
            );
          },
          onTap: (_, item) {
            _finishSharedPreview(releaseResources: true);
            if (identical(item, _seeAllItem)) {
              unawaited(_openSeeAll(row));
              return;
            }
            if (_playedOnSelect(row, item)) return;
            if (row.rowType == HomeRowType.libraryTiles) {
              _navigateToLibrary(context, item);
            } else if (row.rowType == HomeRowType.genres &&
                row.id == 'genres') {
              context.push(
                Destinations.genre(
                  item.name,
                  genreId: item.id,
                  serverId: item.serverId,
                ),
              );
            } else if (row.rowType == HomeRowType.studios &&
                row.id == 'studios') {
              context.push(
                Destinations.studio(item.name, serverId: item.serverId),
              );
            } else if (item.serverId == 'seerr') {
              _navigateToSeerrItem(context, item);
            } else {
              _openItem(item);
            }
          },
          itemBuilder: (ctx, item, idx, isFocused) {
            if (identical(item, _seeAllItem)) {
              return _buildSeeAllCard(
                row: row,
                l10n: l10n,
                width: firstCardWidth,
                aspectRatio: isRowsV2
                    ? v2PortraitAspect
                    : aspectRatioForRowItem(row.items.first, row, rowImageType),
                isFocused: isFocused,
                isRowsV2: isRowsV2,
                focusColor: focusColor,
                cardExpansion: cardExpansion && !look.modernSpacing,
              );
            }
            final requestScale = artworkDevicePixelRatio(
              MediaQuery.devicePixelRatioOf(context),
            );
            final imageApi = widget.viewModel.imageApiForServer(item.serverId);
            final previewKey = _previewKeyFor(item, rowIndex);
            final isV2MobileTouch =
                isRowsV2 &&
                PlatformDetection.useMobileUi &&
                InputModeTracker.of(ctx) == InputMode.pointer;
            // How far the card has grown, from 0 to 1, and whether it shows as
            // focused. Without a glide a card is only ever all or nothing.
            Widget buildCard(
              BuildContext ctx,
              double v2Open,
              bool v2Highlighted,
            ) {
              final effectiveV2Focused = v2Open >= 0.5;
              late final double ar;
              late final double width;
              late final String? imageUrl;
              String? v2PosterUrl;
              final canUseExpandedV2Card =
                  isRowsV2 &&
                  v2Open > 0 &&
                  !row.isAudio &&
                  !isModernMyMediaStatic;

              if (isRowsV2) {
                if (isModernMyMediaStatic) {
                  ar = v2FocusedAspect;
                  width = v2FocusedWidthForCurrentViewport;
                  imageUrl = _cachedRowImageUrl(
                    item,
                    imageApi,
                    v2ImageHeight,
                    ImageType.thumb,
                    false,
                    requestScale,
                    isMyMediaRow: true,
                  );
                } else {
                  width = canUseExpandedV2Card
                      ? v2PortraitWidth * (1 - v2Open) +
                            v2FocusedWidthForCurrentViewport * v2Open
                      : v2PortraitWidth;
                  // A growing card keeps its height while it widens.
                  ar = !canUseExpandedV2Card
                      ? v2PortraitAspect
                      : (glide == null
                            ? v2FocusedAspect
                            : width / v2ImageHeight);
                  final posterUrl = v2PosterUrl = _cachedRowImageUrl(
                    item,
                    imageApi,
                    v2ImageHeight,
                    ImageType.poster,
                    item.type == 'Episode' ? true : useSeriesThumbs,
                    requestScale,
                    isMyMediaRow: row.rowType == HomeRowType.libraryTiles,
                  );
                  imageUrl = canUseExpandedV2Card
                      ? (_resolveV2FocusedImageUrl(
                              item,
                              imageApi,
                              v2ImageHeight,
                              useSeriesThumbs,
                              requestScale,
                            ) ??
                            posterUrl)
                      : posterUrl;
                }
              } else {
                final image = _unfocusedCardImage(
                  row,
                  item,
                  prefs: prefs,
                  posterSize: posterSize,
                  useSeriesThumbs: useSeriesThumbs,
                  requestScale: requestScale,
                );
                ar = image.aspectRatio;
                width = image.width;
                imageUrl = image.url;
              }
              // A My Media card with no poster of its own shows the library's
              // wide art.
              final libraryArt =
                  row.rowType == HomeRowType.libraryTiles &&
                      (isRowsV2 && !isModernMyMediaStatic
                              ? v2PosterUrl
                              : imageUrl) ==
                          null
                  ? LibraryCardArt(
                      item: item,
                      imageUrl:
                          resolvePrimaryImageUrl(
                            item,
                            imageApi,
                            maxWidth: artworkRequestWidth(
                              width / ar * 16 / 9,
                              requestScale,
                              ArtworkShape.landscape,
                            ),
                          ) ??
                          _resolveV2FocusedImageUrl(
                            item,
                            imageApi,
                            width / ar,
                            false,
                            requestScale,
                          ),
                    )
                  : null;

              final canPreview = _supportsPreview(
                item,
                widget.prefs.resolveMediaPreviewMode(),
              );

              Widget cardShowing(BuildContext context, bool showPreviewVideo) {
                void navigateToItem() {
                  if (_playedOnSelect(row, item)) return;
                  if (row.rowType == HomeRowType.libraryTiles) {
                    _navigateToLibrary(context, item);
                  } else if (row.rowType == HomeRowType.genres &&
                      row.id == 'genres') {
                    context.push(
                      Destinations.genre(
                        item.name,
                        genreId: item.id,
                        serverId: item.serverId,
                      ),
                    );
                  } else if (row.rowType == HomeRowType.studios &&
                      row.id == 'studios') {
                    context.push(
                      Destinations.studio(item.name, serverId: item.serverId),
                    );
                  } else if (item.serverId == 'seerr') {
                    _navigateToSeerrItem(context, item);
                  } else {
                    _openItem(item);
                  }
                }

                final String cardTitle;
                final String? cardSubtitle;
                final Widget? cardSubtitleWidget;

                if (item.type == 'Episode') {
                  final episodeInfo = item.seasonEpisodeLabel(l10n);
                  cardTitle = item.seriesName ?? item.name;
                  if (isRowsV2 && effectiveV2Focused) {
                    cardSubtitle = null;
                    final row2Text = episodeInfo != null
                        ? '$episodeInfo - ${item.name}'
                        : item.name;
                    final row3Text = homeRowModernMetadataLine(item);
                    final glow = ThemeRegistry.active.textGlow.isNotEmpty;
                    final baseTextStyle =
                        Theme.of(context).textTheme.bodySmall ??
                        const TextStyle(fontSize: 12);
                    final subtitleColor = AppColorScheme.accentTitles
                        ? AppColorScheme.accentSecondary
                        : Theme.of(context).colorScheme.onSurface
                              .withAlpha(180);
                    final subtitleStyle = baseTextStyle.copyWith(
                      color: subtitleColor,
                      fontWeight: glow ? FontWeight.w600 : null,
                      shadows: glow
                          ? const [
                              Shadow(blurRadius: 4, color: Colors.black),
                              Shadow(blurRadius: 6, color: Colors.black87),
                            ]
                          : const [
                              Shadow(blurRadius: 4, color: Colors.black54),
                            ],
                    );

                    cardSubtitleWidget = Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          row2Text,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: subtitleStyle,
                        ),
                        if (look.details != HomeRowDetails.off) ...[
                          const SizedBox(height: 2),
                          Text(
                            row3Text,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: subtitleStyle,
                          ),
                        ],
                      ],
                    );
                  } else if (isRowsV2) {
                    cardSubtitle = episodeInfo ?? item.name;
                    cardSubtitleWidget = null;
                  } else {
                    // Classic cards never expand, so their one subtitle line carries
                    // the episode name alongside the numbers.
                    cardSubtitle = episodeInfo != null
                        ? '$episodeInfo - ${item.name}'
                        : item.name;
                    cardSubtitleWidget = null;
                  }
                } else if (isRowsV2 && item.type == 'Season') {
                  cardTitle = item.seriesName ?? item.name;
                  cardSubtitle = item.name;
                  cardSubtitleWidget = null;
                } else {
                  cardTitle = item.name;
                  final showUserRatings =
                      item.rawData['ShowUserRatings'] == true;
                  final userRating =
                      item.rawData['UserRating'] as String? ?? '';
                  if (showUserRatings && userRating.isNotEmpty) {
                    cardSubtitle = userRating;
                  } else {
                    cardSubtitle =
                        (canUseExpandedV2Card &&
                            effectiveV2Focused &&
                            row.id != 'radarr_calendar' &&
                            row.id != 'sonarr_calendar' &&
                            row.id != 'merged_calendar')
                        ? homeRowModernMetadataLine(item)
                        : item.subtitle;
                  }
                  cardSubtitleWidget = null;
                }

                // Seerr genre cards print their name across the artwork,
                // the way the Jellyfin genre row does.
                final isSeerrGenreCard =
                    isSeerrFilterRow(row) && item.type == 'Genre';
                final isWatchingNow = row.id == 'mdblist_watching_now';
                final card = MediaCard(
                  animeMarkerItemId: (isSeerrGenreCard || isWatchingNow)
                      ? null
                      : item.id,
                  posterBadgeItemId:
                      isSeerrGenreCard ||
                          isWatchingNow ||
                          item.serverId == 'seerr'
                      ? null
                      : item.id,
                  recordingItemId: (isSeerrGenreCard || isWatchingNow)
                      ? null
                      : item.id,
                  // Carousel cards carry no name, not even over missing art,
                  // since the panel under the row shows it. Genre, studio and
                  // network tiles keep it, since their art is the name.
                  title: isWatchingNow
                      ? item.name
                      : (isCarousel &&
                                row.rowType != HomeRowType.genres &&
                                item.type != 'Network' &&
                                item.type != 'Studio'
                            ? null
                            : cardTitle),
                  showLabel: !isWatchingNow && !isCarousel,
                  imageOverlays: isWatchingNow
                      ? _buildWatchingNowOverlays(item, l10n)
                      : (isSeerrGenreCard
                            ? [
                                Positioned.fill(
                                  child: SeerrGenreLabel(name: item.name),
                                ),
                              ]
                            : mergedServerCountOverlays(context, item)),
                  imageUnderlays: [
                    if (glide != null &&
                        canUseExpandedV2Card &&
                        v2PosterUrl != null &&
                        v2PosterUrl != imageUrl &&
                        modernPosterOpacity(v2Open) > 0)
                      Positioned(
                        left: 0,
                        top: 0,
                        bottom: 0,
                        width: v2PortraitWidth,
                        child: Opacity(
                          opacity: modernPosterOpacity(v2Open),
                          child: BoundedNetworkImage(
                            imageUrl: v2PosterUrl,
                            fit: BoxFit.cover,
                            fadeInDuration: Duration.zero,
                            maxWidth: MediaCard.decodeMaxWidthFor(
                              v2PortraitAspect,
                            ),
                          ),
                        ),
                      ),
                  ],
                  imageSourceAspectRatio: glide != null && canUseExpandedV2Card
                      ? v2FocusedAspect
                      : null,
                  subtitle: cardSubtitle,
                  subtitleWidget: cardSubtitleWidget,
                  imageUrl: imageUrl,
                  art: libraryArt,
                  width: width,
                  aspectRatio: ar,
                  // Safe to compare doubles here, since ar is assigned
                  // this same constant and audio and Seerr filter rows
                  // already get a different ratio.
                  isBanner: ar == kBannerAspectRatio,
                  classicHomeLabel: !isRowsV2,
                  focusGrowsDown: true,
                  isFavorite: item.isFavorite,
                  isPlayed: item.isPlayed,
                  unplayedCount: hideUnwatchedCount
                      ? null
                      : item.unplayedItemCount,
                  playedPercentage: hideWatchProgress
                      ? null
                      : item.playedPercentage,
                  watchedBehavior: watchedBehavior,
                  itemType: item.type,
                  seerrMediaType: showMediaTypeBadges
                      ? item.seerrMediaType
                      : null,
                  seerrStatus: item.seerrStatus,
                  fitImage: hasWideProgramImage(item),
                  isGenreFallback:
                      (row.rowType == HomeRowType.genres &&
                          row.id == 'genres') &&
                      (() {
                        final primaryAr =
                            item.rawData['PrimaryImageAspectRatio'] as num?;
                        return primaryAr == null || primaryAr >= 1.0;
                      })(),
                  focusColor:
                      (row.rowType == HomeRowType.genres && row.id == 'genres')
                      ? ThemeRegistry.active.borders.focusBorder.color
                      : focusColor,
                  cardFocusExpansion: _modernSpacing(row)
                      ? false
                      : cardExpansion && !showPreviewVideo,
                  externalIsFocused: v2Highlighted,
                  suppressImageFocusBorder: showPreviewVideo,
                  onHoverStart: () {
                    unawaited(
                      _revealAndScrollToPinnedInfo(fromMouseHover: true),
                    );
                    widget.onItemSelected(item);
                    if (isCarousel) _carouselIndex(row.id).value = idx;
                    if (isRowsV2) {
                      _v2Expansion.hoveredKey.value = previewKey;
                      if (!row.isAudio) {
                        _primeV2FocusedRatings(item);
                      }
                    }
                    if (!PlatformDetection.useMobileUi && canPreview) {
                      _schedulePreview(
                        item,
                        delay: _previewStartDelay,
                        rowIndex: rowIndex,
                      );
                    } else {
                      _finishSharedPreview();
                    }
                  },
                  onHoverEnd: () {
                    if (isRowsV2) {
                      if (_v2Expansion.hoveredKey.value == previewKey) {
                        _v2Expansion.hoveredKey.value = null;
                      }
                      _finishSharedPreview();
                    } else {
                      _stopPreviewFor(item, rowIndex);
                    }
                  },
                  onLongPress: () => showContextMenu(
                    context,
                    item,
                    onChanged: () => setState(() {}),
                    isContinueWatchingOrNextUp: _isContinueWatchingOrNextUp(
                      row,
                    ),
                  ),
                  onTap: () {
                    if (isV2MobileTouch) {
                      final opens = _v2Expansion.tapToOpen(previewKey);
                      _setGrownV2Row(opens ? null : row.id);
                      if (opens) {
                        _finishSharedPreview(releaseResources: true);
                        navigateToItem();
                      } else {
                        widget.onItemSelected(item);
                        _primeV2FocusedRatings(item);
                        if (isCarousel) _carouselIndex(row.id).value = idx;
                      }
                      return;
                    }

                    if (isRowsV2) _v2Expansion.clearPointer();
                    _finishSharedPreview(releaseResources: true);
                    navigateToItem();
                  },
                );

                final previewWrappedCard = !canPreview
                    ? card
                    : _PreviewCardShell(
                        card: card,
                        width: width,
                        aspectRatio: ar,
                        showVideo: showPreviewVideo,
                        useMedia3: showPreviewVideo && _previewUsingMedia3,
                        controller: _previewController,
                        appleTvTextureId:
                            showPreviewVideo && _previewUsingAppleTv
                            ? _appleTvPreviewPlayer?.textureId
                            : null,
                        isFocused: isFocused,
                        focusColor: focusColor,
                      );

                if (isRowsV2) {
                  final rowController = _rowHorizontalController(rowIndex);
                  return ModernExpandingCard(
                    card: previewWrappedCard,
                    prefs: prefs,
                    open: glide != null ? v2Open : null,
                    details: showsCardDetails && v2Open >= modernDetailsStart
                        ? ModernHoverBuilder(
                            expansion: _v2Expansion,
                            cardKey: previewKey,
                            controller: rowController,
                            builder: (context, hovered) =>
                                _buildV2ExtendedSection(
                                  item,
                                  // Ratings are cached under the global item key,
                                  // so look them up without the row index.
                                  _previewKeyFor(item),
                                  cardWidth: width,
                                  detailsWidth: modernDetailsWidth(
                                    controller: rowController,
                                    index: idx,
                                    itemCount: row.items.length,
                                    itemExtent: firstCardWidth,
                                    itemSpacing: itemSpacing,
                                    // A gliding card is still growing here, so
                                    // the details are sized for the full card.
                                    focusedWidth: glide != null
                                        ? v2FocusedWidthForCurrentViewport
                                        : width,
                                    maxWidth: v2ExtendedWidth,
                                    leadingInset: _kHomeRowLabelInset,
                                    trailingInset: _kHomeRowTrailingInset,
                                    hovered: hovered,
                                  ),
                                  isAudioRow: row.isAudio,
                                ),
                          )
                        : null,
                  );
                }

                return previewWrappedCard;
              }

              // A row holds a lot of cards, so only those that can play a preview
              // watch for one.
              if (!canPreview) return cardShowing(ctx, false);
              return SelectorBuilder<bool>(
                listenable: _previewShowing,
                select: () =>
                    _activePreviewKeyNotifier.value == previewKey &&
                    _previewReadyNotifier.value,
                builder: cardShowing,
              );
            }

            if (glide != null) {
              return ModernGlideBuilder(
                glide: glide,
                expansion: _v2Expansion,
                cardKey: previewKey,
                index: idx,
                isFocused: isFocused,
                prefs: prefs,
                builder: buildCard,
              );
            }
            final pointerLive = isRowsV2 && InputModeTracker.pointerIsLive(ctx);
            return SelectorBuilder<bool>(
              listenable: _v2Expansion.listenable,
              select: () => isRowsV2
                  ? _v2Expansion.isExpanded(
                      previewKey,
                      isFocused: isFocused,
                      isTouch: isV2MobileTouch,
                      pointerLive: pointerLive,
                    )
                  : isFocused,
              builder: (ctx, effectiveV2Focused) => buildCard(
                ctx,
                effectiveV2Focused ? 1 : 0,
                effectiveV2Focused,
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildV2ExtendedSection(
    AggregatedItem item,
    String itemKey, {
    required double cardWidth,
    required double detailsWidth,
    required bool isAudioRow,
  }) {
    return ValueListenableBuilder<Map<String, Map<String, double>>>(
      valueListenable: _v2AdditionalRatingsNotifier,
      builder: (context, ratingsByKey, _) => ModernCardDetails(
        prefs: widget.prefs,
        ratingSettings: UserPreferences.homeRowsRatings,
        cardWidth: cardWidth,
        detailsWidth: detailsWidth,
        overview: isAudioRow ? null : item.overview,
        communityRating: item.communityRating,
        criticRating: item.criticRating,
        personalRating: item.personalRating,
        additionalRatings: ratingsByKey[itemKey] ?? const {},
      ),
    );
  }

  List<Widget> _buildWatchingNowOverlays(
    AggregatedItem item,
    AppLocalizations l10n,
  ) {
    final rank =
        (item.rawData['Rank'] ?? item.rawData['WatchingNowRank'])?.toString() ??
        '';
    final mediaType =
        (item.rawData['MediaType'] ?? item.rawData['WatchingNowType'])
            as String? ??
        'movie';
    final watchers =
        (item.rawData['Watchers'] ?? item.rawData['WatchingNowWatchers'])
            as int? ??
        0;
    final logoUrl =
        (item.rawData['LogoUrl'] ?? item.rawData['LogoPath']) as String?;

    return [
      Positioned.fill(
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withValues(alpha: 0.25),
                Colors.transparent,
                Colors.black.withValues(alpha: 0.85),
              ],
              stops: const [0.0, 0.4, 1.0],
            ),
          ),
        ),
      ),
      if (rank.isNotEmpty)
        Positioned(
          top: 10,
          left: 12,
          child: Text(
            rank,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w900,
              shadows: [
                Shadow(blurRadius: 6, color: Colors.black),
                Shadow(blurRadius: 12, color: Colors.black87),
              ],
            ),
          ),
        ),
      Positioned(
        top: 10,
        right: 12,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.65),
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: Colors.white24, width: 0.5),
          ),
          child: Text(
            mediaType.toUpperCase(),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.8,
            ),
          ),
        ),
      ),
      Positioned(
        left: 14,
        right: 14,
        bottom: 26,
        height: 44,
        child: (logoUrl != null && logoUrl.isNotEmpty)
            ? Align(
                alignment: Alignment.bottomCenter,
                child: Semantics(
                  label: item.name,
                  child: BoundedNetworkImage(
                    imageUrl: logoUrl,
                    fit: BoxFit.contain,
                    maxWidth: 300,
                    errorBuilder: (_, _, _) => Align(
                      alignment: Alignment.bottomCenter,
                      child: Text(
                        item.name,
                        maxLines: 2,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          shadows: [Shadow(blurRadius: 6, color: Colors.black)],
                        ),
                      ),
                    ),
                  ),
                ),
              )
            : Align(
                alignment: Alignment.bottomCenter,
                child: Text(
                  item.name,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    shadows: [Shadow(blurRadius: 6, color: Colors.black)],
                  ),
                ),
              ),
      ),
      Positioned(
        left: 12,
        bottom: 8,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 7,
              height: 7,
              decoration: const BoxDecoration(
                color: Color(0xFF22C55E),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Color(0x8822C55E),
                    blurRadius: 4,
                    spreadRadius: 1,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 6),
            Text(
              l10n.watchingNowWatchersCount(watchers),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w600,
                shadows: [Shadow(blurRadius: 4, color: Colors.black)],
              ),
            ),
          ],
        ),
      ),
    ];
  }

  Widget _buildWatchingNowSubtitle(BuildContext context, String subtitle) {
    return Text(
      subtitle,
      style: TextStyle(
        fontSize: 13.0,
        fontWeight: FontWeight.w700,
        color: AppColorScheme.onSurface.withValues(alpha: 0.95),
      ),
    );
  }

  Widget _buildTitledRow({
    Key? key,
    required String title,
    String? subtitle,
    bool isWatchingNow = false,
    required int rowIndex,
    required bool hasItems,
    required double height,
    required Widget child,
  }) {
    final rows = widget.viewModel.rows;
    final isRowsV2 = rowIndex < rows.length
        ? _modernSpacing(rows[rowIndex])
        : _pageUsesModernLayout();
    final showHeaderControls =
        hasItems && PlatformDetection.useDesktopUi && !PlatformDetection.isTV;
    return RepaintBoundary(
      child: SingleChildScrollView(
        physics: const NeverScrollableScrollPhysics(),
        clipBehavior: Clip.none,
        child: Column(
          key: key,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(
                _kHomeRowLabelInset,
                homeRowHeaderTop(isRowsV2),
                8,
                isWatchingNow ? 12.0 : (isRowsV2 ? 1 : 8),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (isWatchingNow) ...[
                              Icon(
                                Icons.public,
                                size: 18,
                                color: AppColorScheme.onSurface,
                              ),
                              const SizedBox(width: 6),
                            ],
                            Flexible(
                              child: Text(
                                title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: Theme.of(context).textTheme.titleMedium
                                    ?.copyWith(
                                      color: AppColorScheme.onSurface,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ),
                          ],
                        ),
                        if (subtitle != null && subtitle.isNotEmpty) ...[
                          const SizedBox(height: 2),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (isWatchingNow) ...[
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF22C55E),
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Color(0xAA22C55E),
                                        blurRadius: 5,
                                        spreadRadius: 1.5,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 6),
                              ],
                              Flexible(
                                child: isWatchingNow
                                    ? _buildWatchingNowSubtitle(
                                        context,
                                        subtitle,
                                      )
                                    : Text(
                                        subtitle,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(
                                              color: AppColorScheme.onSurface
                                                  .withValues(alpha: 0.95),
                                              fontWeight: FontWeight.w600,
                                              shadows: const [
                                                Shadow(
                                                  blurRadius: 4,
                                                  color: Colors.black54,
                                                ),
                                              ],
                                            ),
                                      ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (showHeaderControls) ...[
                    Focus(
                      canRequestFocus: false,
                      skipTraversal: true,
                      descendantsAreFocusable: false,
                      child: IconButton(
                        icon: const Icon(Icons.chevron_left),
                        onPressed: () =>
                            _scrollHomeRowHorizontal(rowIndex, -480),
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                    Focus(
                      canRequestFocus: false,
                      skipTraversal: true,
                      descendantsAreFocusable: false,
                      child: IconButton(
                        icon: const Icon(Icons.chevron_right),
                        onPressed: () =>
                            _scrollHomeRowHorizontal(rowIndex, 480),
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            child,
          ],
        ),
      ),
    );
  }

  static IconData _iconForCollectionType(String collectionType) {
    return switch (collectionType) {
      'movies' => Icons.movie,
      'tvshows' => Icons.tv,
      'music' => Icons.music_note,
      'books' => Icons.book,
      'photos' => Icons.photo,
      'homevideos' => Icons.videocam,
      'livetv' => Icons.live_tv,
      'playlists' => Icons.playlist_play,
      'boxsets' => Icons.collections_bookmark,
      _ => Icons.folder_rounded,
    };
  }

  static const _calendarRowIds = {
    'radarr_calendar',
    'sonarr_calendar',
    'merged_calendar',
  };

  /// The last card of an Upcoming row, a library's Latest row or a pinned
  /// collection, which opens everything the row only shows the start of.
  static const _seeAllItem = AggregatedItem(
    id: 'see_all',
    serverId: 'see_all',
    rawData: {},
  );

  static bool _showsCalendarSeeAll(HomeRow row, UserPreferences prefs) =>
      row.items.isNotEmpty &&
      _calendarRowIds.contains(row.id) &&
      prefs.get(UserPreferences.calendarRowSeeAll) &&
      GetIt.instance.isRegistered<PluginSyncService>() &&
      GetIt.instance<PluginSyncService>().calendarAvailable;

  static bool _showsSeeAll(HomeRow row, UserPreferences prefs) =>
      _showsCalendarSeeAll(row, prefs) ||
      (row.items.isNotEmpty && homeRowSeeAllTarget(row) != null);

  Future<void> _openSeeAll(HomeRow row) async {
    final route = await _seeAllRoute(row);
    if (route != null && mounted) context.push(route);
  }

  static Future<String?> _seeAllRoute(HomeRow row) async {
    if (_calendarRowIds.contains(row.id)) return Destinations.calendarMonth;
    final target = homeRowSeeAllTarget(row);
    if (target == null) return null;
    final serverId = row.items.first.serverId;
    if (target.isCollection) {
      return Destinations.item(target.id, serverId: serverId);
    }
    // Games, music and books each open their own screen, so the library's
    // type decides the route.
    final views = await GetIt.instance<UserViewsRepository>()
        .getAllViewsIncludingHidden()
        .catchError((_) => const <AggregatedLibrary>[]);
    final library = views.where((view) => view.id == target.id).firstOrNull;
    return library == null
        ? Destinations.library(target.id, serverId: serverId)
        : libraryRoute(
            library.id,
            library.collectionType,
            library.name,
            serverId: library.serverId,
          );
  }

  Widget _buildSeeAllCard({
    required HomeRow row,
    required AppLocalizations l10n,
    required double width,
    required double aspectRatio,
    required bool isFocused,
    required bool isRowsV2,
    required Color focusColor,
    required bool cardExpansion,
  }) {
    return MediaCard(
      title: l10n.seeAll,
      showLabel: false,
      width: width,
      aspectRatio: aspectRatio,
      classicHomeLabel: !isRowsV2,
      focusGrowsDown: true,
      focusColor: focusColor,
      cardFocusExpansion: cardExpansion,
      externalIsFocused: isFocused,
      imageOverlays: [
        // MediaCard centers the title as placeholder text, so the icon sits
        // a fixed distance above the middle to stay clear of it on short cards.
        Positioned.fill(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 64),
            child: Center(
              child: Icon(
                _calendarRowIds.contains(row.id)
                    ? Icons.calendar_month
                    : Icons.grid_view_rounded,
                size: 32,
                color: Theme.of(context).colorScheme.onSurface
                    .withValues(alpha: 0.6),
              ),
            ),
          ),
        ),
      ],
      onTap: () {
        _finishSharedPreview(releaseResources: true);
        unawaited(_openSeeAll(row));
      },
    );
  }

  static void _navigateToSeerrItem(BuildContext context, AggregatedItem item) {
    final shortcut = SeerrShortcut.fromName(
      item.rawData['SeerrShortcut'] as String?,
    );
    if (shortcut != null) {
      shortcut.open(context);
      return;
    }
    final filterType = item.rawData['FilterType'] as String?;
    if (filterType != null) {
      final mediaType = item.rawData['MediaType'] as String? ?? 'movie';
      final filterName = item.rawData['FilterName'] as String? ?? item.name;
      final uri = Uri(
        path: Destinations.seerrBrowse,
        queryParameters: {
          'filterId': item.id,
          'filterName': filterName,
          'mediaType': mediaType,
          'filterType': filterType,
        },
      );
      context.push(uri.toString());
    } else {
      // The plugin names the copy this user can open. Seerr's own record can
      // point at one that's gone or in a library they don't have.
      final libraryId = item.rawData['LibraryItemId'] as String?;
      if (libraryId != null) {
        context.push(Destinations.item(libraryId));
        return;
      }
      final mediaType = item.type == 'Series' || item.type == 'tv'
          ? 'tv'
          : 'movie';
      // External rows key their items by IMDb id where they have one, which
      // Seerr can only resolve by searching, and a search can land on the
      // wrong title. The TMDB id these items also carry names exactly one.
      final tmdbId = item.tmdbId;
      context.push(
        Destinations.seerrMedia(
          tmdbId != null && tmdbId.isNotEmpty ? tmdbId : item.id,
          mediaType: mediaType,
          title: item.name,
        ),
      );
    }
  }

  static bool _isContinueWatchingOrNextUp(HomeRow row) =>
      row.rowType == HomeRowType.resume || row.rowType == HomeRowType.nextUp;

  /// Plays a Continue Watching or Next Up card when the user set those rows
  /// to play on select, and says whether it did.
  bool _playedOnSelect(HomeRow row, AggregatedItem item) {
    if (!_isContinueWatchingOrNextUp(row) ||
        widget.prefs.get(UserPreferences.continueWatchingDefaultAction) !=
            ContinueWatchingDefaultAction.play) {
      return false;
    }
    context.push(
      Destinations.item(item.id, serverId: item.serverId, autoPlay: true),
    );
    return true;
  }

  /// Opens [item]'s details, first asking which server when several hold it.
  void _openItem(AggregatedItem item) => openPickedCopy(
    context,
    item,
    (copy) => context.push(
      Destinations.itemOrPhoto(
        copy.id,
        serverId: copy.serverId,
        type: copy.type,
        channelId: copy.channelId,
      ),
      extra: copy,
    ),
  );

  static void _navigateToLibrary(BuildContext context, AggregatedItem item) {
    // Game libraries route to the EmulatorJS browser, everything else by its
    // collection type. Shared with the sidebar, toolbar and bottom nav.
    context.push(
      libraryRoute(
        item.id,
        item.rawData['CollectionType'] as String?,
        item.name,
        serverId: item.serverId,
      ),
    );
  }

  /// Whether a stored path already points at artwork. External rows hold either
  /// a TMDB path or a full URL, and both mean there is nothing to look up.
  static bool _hasSeerrBackdrop(String? path) =>
      path != null && (path.startsWith('/') || path.startsWith('http'));

  void _fetchBackdropIfNeeded(AggregatedItem item) async {
    if (item.serverId != 'seerr') return;
    if (_hasSeerrBackdrop(item.rawData['BackdropPath'] as String?)) return;
    if (_dynamicBackdrops.containsKey(item.id)) return;
    if (!_fetchingBackdrops.add(item.id)) return;

    try {
      final repo = await GetIt.instance.getAsync<SeerrRepository>();
      await repo.ensureInitialized();

      final title = item.rawData['Name'] as String?;
      final searchPage = await repo.search(
        title != null && title.isNotEmpty ? title : item.id,
      );
      if (searchPage.results.isNotEmpty) {
        final year = item.rawData['ProductionYear'] as int?;
        var matchedItem = searchPage.results.first;
        if (year != null) {
          for (final result in searchPage.results) {
            final resultYearStr = result.releaseDate ?? result.firstAirDate;
            if (resultYearStr != null && resultYearStr.length >= 4) {
              final resultYear = int.tryParse(resultYearStr.substring(0, 4));
              if (resultYear == year) {
                matchedItem = result;
                break;
              }
            }
          }
        }
        if (matchedItem.backdropPath != null &&
            matchedItem.backdropPath!.isNotEmpty) {
          if (mounted) {
            setState(() {
              _dynamicBackdrops[item.id] = matchedItem.backdropPath!;
            });
          }
        }
      }
    } catch (e) {
      debugPrint('[HomeScreen] Failed to fetch backdrop for ${item.id}: $e');
    } finally {
      _fetchingBackdrops.remove(item.id);
    }
  }

  String? _resolveV2FocusedImageUrl(
    AggregatedItem item,
    ImageApi imageApi,
    double height,
    bool useSeriesThumbs,
    double requestScale, {
    bool isPrefetch = false,
  }) {
    if (item.type == 'Genre' || item.type == 'MusicGenre') {
      final parentBackdropItemId = item.parentBackdropItemId;
      final parentBackdropTags = item.parentBackdropImageTags;
      final maxW = artworkRequestWidth(
        height * 16 / 9,
        requestScale,
        ArtworkShape.landscape,
      );
      if (parentBackdropItemId != null && parentBackdropTags.isNotEmpty) {
        return imageApi.getBackdropImageUrl(
          parentBackdropItemId,
          maxWidth: maxW,
          tag: parentBackdropTags.first,
        );
      }
    }

    if (item.serverId == 'seerr') {
      final thumb = seerrItemThumbUrl(item);
      if (thumb != null) return thumb;
      if (!isPrefetch) {
        _fetchBackdropIfNeeded(item);
      }
      final dynamicBackdrop = _dynamicBackdrops[item.id];
      if (dynamicBackdrop != null) {
        return seerrTmdbImageUrl(dynamicBackdrop, 1280);
      }
      final backdrop = item.rawData['BackdropPath'] as String?;
      if (_hasSeerrBackdrop(backdrop)) {
        return seerrTmdbImageUrl(backdrop, 1280);
      }
      return seerrTmdbImageUrl(item.rawData['PosterPath'] as String?, 300);
    }
    final maxW = artworkRequestWidth(
      height * 16 / 9,
      requestScale,
      ArtworkShape.landscape,
    );
    final maxH = artworkRequestWidth(height, requestScale, ArtworkShape.poster);
    if (!useSeriesThumbs) {
      if (item.type == 'Episode') {
        final episodePrimary = resolvePrimaryImageUrl(
          item,
          imageApi,
          maxHeight: maxH,
          maxWidth: maxW,
        );
        if (episodePrimary != null) {
          return episodePrimary;
        }
      }
    }
    final itemThumbTag = tagForType(item, 'Thumb');
    if (itemThumbTag != null) {
      return imageApi.getThumbImageUrl(
        item.id,
        maxWidth: maxW,
        tag: itemThumbTag,
      );
    }

    final parentThumbItemId = item.rawData['ParentThumbItemId']?.toString();
    final parentThumbTag = item.rawData['ParentThumbImageTag'] as String?;
    if (parentThumbItemId != null && parentThumbTag != null) {
      return imageApi.getThumbImageUrl(
        parentThumbItemId,
        maxWidth: maxW,
        tag: parentThumbTag,
      );
    }

    if (item.backdropImageTags.isNotEmpty) {
      return imageApi.getBackdropImageUrl(
        item.id,
        maxWidth: maxW,
        tag: item.backdropImageTags.first,
      );
    }

    final parentBackdropItemId = item.parentBackdropItemId;
    final parentBackdropTags = item.parentBackdropImageTags;
    if (parentBackdropItemId != null && parentBackdropTags.isNotEmpty) {
      return imageApi.getBackdropImageUrl(
        parentBackdropItemId,
        maxWidth: maxW,
        tag: parentBackdropTags.first,
      );
    }

    return resolvePrimaryImageUrl(
      item,
      imageApi,
      maxHeight: maxH,
      maxWidth: maxW,
    );
  }

  /// The image an unfocused card in [row] paints for [item], with the width
  /// it paints it at. The item builder and the row prefetch both read this,
  /// so the prefetch always warms the entry the card looks up.
  HomeRowCardImage _unfocusedCardImage(
    HomeRow row,
    AggregatedItem item, {
    required UserPreferences prefs,
    required PosterSize posterSize,
    required bool useSeriesThumbs,
    required double requestScale,
  }) => homeRowCardImage(
    row,
    item,
    prefs: prefs,
    posterSize: posterSize,
    useSeriesThumbs: useSeriesThumbs,
    requestScale: requestScale,
    platformScale: homeRowPlatformScale(_desktopUiScaleFactor()),
    imageApi: widget.viewModel.imageApiForServer(item.serverId),
    resolveUrl: _cachedRowImageUrl,
  );

  void _scheduleRowPrefetch() {
    if (!mounted || _isBackgrounded) return;
    _loadSectionsNearViewport();
    _rowPrefetchDebounce?.cancel();
    _rowPrefetchDebounce = Timer(_rowPrefetchDelay, _runRowPrefetch);
  }

  /// Loads the deferred sections of the rows from a screen above the viewport
  /// to two screens below it. Not debounced, so a held key or a fling keeps
  /// loading ahead instead of waiting for the list to stop.
  void _loadSectionsNearViewport() {
    final viewModel = widget.viewModel;
    if (!viewModel.hasDeferredSections || !_scrollController.hasClients) {
      return;
    }
    final position = _scrollController.position;
    final from = position.pixels - position.viewportDimension;
    final to = position.pixels + 2 * position.viewportDimension;
    final rows = viewModel.rows;
    final tops = _rowTopOffsets;
    final extents = _rowExtents;
    viewModel.loadSectionsNear([
      for (var i = 0; i < rows.length && i < tops.length; i++)
        if (tops[i] < to && tops[i] + extents[i] > from) rows[i],
    ]);
  }

  void _runRowPrefetch() {
    _rowPrefetchDebounce = null;
    if (!mounted) return;
    final prefs = widget.prefs;
    final connectivity = GetIt.instance.isRegistered<ConnectivityService>()
        ? GetIt.instance<ConnectivityService>()
        : null;
    final budget = rowPrefetchBudget(
      tier: prefs.resolveDevicePerformanceTier(),
      canReachServer: connectivity?.canReachServer ?? true,
      isBackgrounded: _isBackgrounded,
      cellularOnly: connectivity?.isCellularOnly ?? false,
    );
    if (budget == null) return;

    final rows = widget.viewModel.rows;
    if (rows.isEmpty) return;
    final posterSize = _homePosterSize();
    final useSeriesThumbs = prefs.get(UserPreferences.seriesThumbnailsEnabled);
    final requestScale = artworkDevicePixelRatio(
      MediaQuery.devicePixelRatioOf(context),
    );
    final viewportWidth = MediaQuery.sizeOf(context).width;

    bool isMediaRow(HomeRow row) =>
        !row.isLoading &&
        row.items.isNotEmpty &&
        row.rowType != HomeRowType.liveTv &&
        row.rowType != HomeRowType.watchParties &&
        row.rowType != HomeRowType.libraryTilesSmall &&
        !isGameHomeRow(row);

    ({String? url, double width, double aspectRatio}) imageOf(
      HomeRow row,
      AggregatedItem item,
    ) => _unfocusedCardImage(
      row,
      item,
      prefs: prefs,
      posterSize: posterSize,
      useSeriesThumbs: useSeriesThumbs,
      requestScale: requestScale,
    );

    final targets = homeRowPrefetchTargets(
      rowCount: rows.length,
      fromRow: _activeFocusedRowIndex ?? 0,
      rowsAhead: budget.rowsAhead,
      visibleCards: (index) => visibleCardsFor(
        viewportWidth: viewportWidth,
        cardWidth: imageOf(rows[index], rows[index].items.first).width,
        spacing: _rowPrefetchCardSpacing,
      ),
      extraCards: budget.extraCards,
      isRowReady: (index) => isMediaRow(rows[index]),
      itemCount: (index) => rows[index].items.length,
    );
    if (_rowPrefetchedUrls.length > 800) _rowPrefetchedUrls.clear();

    for (final target in targets) {
      final row = rows[target.row];
      for (final item in row.items.take(target.count)) {
        final image = imageOf(row, item);
        final url = image.url;
        if (url == null || !_rowPrefetchedUrls.add(url)) continue;
        if (_rowPrefetchInFlight >= _rowPrefetchMaxInFlight) return;
        _rowPrefetchInFlight++;
        unawaited(
          ArtworkDecode.precache(
            context,
            url,
            layoutWidth: image.width,
            maxWidth: MediaCard.decodeMaxWidthFor(image.aspectRatio),
            priority: ImageFetchPriority.low,
          ).whenComplete(() => _rowPrefetchInFlight--).catchError((_) {
            _rowPrefetchedUrls.remove(url);
          }),
        );
      }
    }
  }

  /// What keeps a card's element across a page append. Server and id
  /// together, since a multi-server home can list the same id twice.
  static Object _rowItemIdentity(AggregatedItem item, int index) =>
      '${item.serverId}|${item.id}';
}

class _LiveTvAction {
  final IconData icon;
  final String label;
  final String destination;

  const _LiveTvAction(this.icon, this.label, this.destination);
}

class _OverlayTopClipper extends CustomClipper<Rect> {
  const _OverlayTopClipper(this.top);

  final double top;

  // Only the top is cut, so a focused card can still grow past the row's sides.
  @override
  Rect getClip(Size size) => Rect.fromLTRB(
    -size.width,
    top.clamp(0.0, size.height),
    size.width * 2,
    size.height,
  );

  @override
  bool shouldReclip(_OverlayTopClipper oldClipper) => oldClipper.top != top;
}

class _SidebarEdgeClipper extends CustomClipper<Rect> {
  const _SidebarEdgeClipper();

  @override
  Rect getClip(Size size) => Rect.fromLTRB(
    0,
    Rect.largest.top,
    Rect.largest.right,
    Rect.largest.bottom,
  );

  @override
  bool shouldReclip(_SidebarEdgeClipper oldClipper) => false;
}

class _PreviewCardShell extends StatelessWidget {
  final Widget card;
  final double width;
  final double aspectRatio;
  final bool showVideo;
  final bool useMedia3;
  final VideoController? controller;
  final int? appleTvTextureId;
  final bool isFocused;
  final Color focusColor;

  const _PreviewCardShell({
    required this.card,
    required this.width,
    required this.aspectRatio,
    required this.showVideo,
    required this.useMedia3,
    required this.controller,
    this.appleTvTextureId,
    required this.isFocused,
    required this.focusColor,
  });

  @override
  Widget build(BuildContext context) {
    if (!showVideo) {
      return card;
    }

    final Widget? previewSurface;
    if (useMedia3) {
      previewSurface = const Media3VideoView(
        fill: Colors.black,
        role: 'preview',
      );
    } else if (appleTvTextureId != null) {
      previewSurface = FittedBox(
        fit: BoxFit.cover,
        clipBehavior: Clip.hardEdge,
        child: SizedBox(
          width: 1920,
          height: 1080,
          child: Texture(textureId: appleTvTextureId!),
        ),
      );
    } else if (controller != null) {
      previewSurface = Video(
        controller: controller!,
        wakelock: false,
        controls: NoVideoControls,
        fit: BoxFit.cover,
        pauseUponEnteringBackgroundMode: false,
        fill: Colors.black,
      );
    } else {
      previewSurface = null;
    }

    if (previewSurface == null) {
      return card;
    }

    return SizedBox(
      width: width,
      child: Stack(
        children: [
          card,
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            child: SizedBox(
              height: width / aspectRatio,
              child: IgnorePointer(
                child: ClipRRect(
                  borderRadius: AppRadius.circular(8),
                  child: ColoredBox(
                    color: AppColorScheme.background,
                    child: previewSurface,
                  ),
                ),
              ),
            ),
          ),
          if (isFocused)
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              child: IgnorePointer(
                child: Container(
                  height: width / aspectRatio,
                  decoration: BoxDecoration(
                    borderRadius: AppRadius.circular(8),
                    border: Border.fromBorderSide(
                      ThemeRegistry.active.borders.focusBorder.copyWith(
                        color: focusColor,
                        width: 2,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Where a card's preview comes from. A YouTube trailer isn't a server
/// transcode, so it has no encoding to stop and needs YouTube's headers, and a
/// trailer of either kind plays to its end where a clip stops at 30 seconds.
typedef _PreviewSource = ({
  String url,
  Duration start,
  bool youTube,
  bool trailer,
  String? audioLanguage,
  String label,
});

/// The rest of [curve] after [start], scaled to run from 0 to 1.
class _CurveFrom extends Curve {
  const _CurveFrom(this.curve, this.start);

  final Curve curve;
  final double start;

  @override
  double transformInternal(double t) {
    final begin = curve.transform(start);
    return (curve.transform(start + (1 - start) * t) - begin) / (1 - begin);
  }
}

/// An animated scroll that leaves pointers enabled. See
/// [HomeRowListState._animateRowScroll].
class _PointerFriendlyScrollActivity extends DrivenScrollActivity {
  _PointerFriendlyScrollActivity(
    super.delegate, {
    required super.from,
    required super.to,
    required super.duration,
    required super.curve,
    required super.vsync,
  });

  @override
  bool get shouldIgnorePointer => false;
}
