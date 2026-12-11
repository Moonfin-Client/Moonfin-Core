import 'dart:async';

import '../../theme/focus_foreground.dart';
import '../../widgets/baked_gradient.dart';
import '../../widgets/bounded_network_image.dart';
import '../../widgets/offline_aware_image.dart';
import '../../widgets/anime_marker_badge.dart';
import '../../widgets/poster_badges.dart';
import '../../../data/repositories/anime_marker_repository.dart';
import '../../widgets/identify_dialog.dart';
import '../../widgets/media_badge.dart';
import '../admin/admin_nav.dart' show adminServerSupported;
import 'detail_admin_actions.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/repositories/item_mutation_repository.dart';
import '../../../data/repositories/mdblist_repository.dart';
import '../../../data/repositories/multi_server_repository.dart';
import '../../../data/repositories/tmdb_repository.dart';
import '../../../data/services/background_service.dart';
import '../../../data/services/auto_download_service.dart';
import '../../../data/services/download_service.dart';
import '../../../data/utils/video_range_label.dart';
import '../../../data/utils/merged_copies.dart';
import '../../widgets/merged_copy_picker.dart';
import '../../../data/models/download_quality.dart';
import '../../../data/database/offline_database.dart';
import '../../../data/models/lyrics.dart';
import '../../../data/repositories/offline_repository.dart';
import '../../../data/services/media_server_client_factory.dart';
import '../../../data/services/book_reader_service.dart';
import '../../../data/services/theme_music_service.dart';
import '../../../data/services/youtube_stream_resolver.dart';
import '../../../data/viewmodels/item_detail_view_model.dart';
import '../../../data/viewmodels/seerr_media_detail_view_model.dart';
import '../../../data/services/incomplete_recordings_service.dart';
import '../../../data/services/plugin_sync_service.dart';
import '../../navigation/route_lifecycle_observer.dart';
import '../../navigation/home_refresh_bus.dart';
import '../../navigation/app_router.dart';
import '../../navigation/playback_launcher.dart';
import 'detail_buttons.dart';
import '../../../data/models/upcoming_episode_info.dart';
import '../../../preference/detail_metadata_layout.dart';
import '../../../preference/detail_section_layout.dart';
import 'upcoming_episode_badge.dart';
import 'detail_episode_images.dart';
import 'kids/kids_detail_content.dart';
import 'minimalist/minimalist_detail_content.dart';
import 'nouveau/nouveau_detail_content.dart';
import 'nouveau/hero/nouveau_action_buttons.dart';
import 'modern/modern_detail_content.dart';
import 'spotlight/spotlight_detail_content.dart';
import 'frost/frost_detail_content.dart';
import 'marquee/marquee_detail_content.dart';
import 'marquee/marquee_ticket.dart';
import 'premiere/premiere_detail_content.dart';
import 'quick_look/quick_look_detail_content.dart';
import 'stage/stage_detail_content.dart';
import 'person_links_row.dart';
import 'playlist_sort_filter_bar.dart';
import '../../widgets/skeleton/skeleton_detail_screen.dart';
import '../../widgets/skeleton/skeleton_shimmer.dart';
import '../../../data/repositories/seerr_repository.dart';
import '../../../data/services/seerr/seerr_api_models.dart';
import '../../../l10n/app_localizations.dart';
import '../../util/error_message.dart';
import '../../widgets/quick_return_wrapper.dart';
import '../../widgets/detail_reviews.dart';
import '../../widgets/trailer_picker.dart';
import '../../widgets/progress_snack_bar.dart';
import '../../../util/remote_subtitle_labels.dart';
import '../../../util/subtitle_appearance_schedule.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../preference/seerr_preferences.dart';
import '../../../ui/mixins/focus_state_mixin.dart';
import '../../../auth/repositories/user_repository.dart';
import '../../../util/focus/key_event_utils.dart';
import '../../../util/clock_format.dart';
import '../../../util/date_format_util.dart';
import '../../../util/overview_text.dart';
import '../../../util/personal_rating_intervals.dart';
import '../../../util/seerr_credits.dart';
import '../../navigation/destinations.dart';
import '../../widgets/adaptive/adaptive_dialog.dart';
import '../../widgets/adaptive/sf_symbol.dart';
import '../../widgets/book/book_navigation.dart';
import '../../widgets/settings/settings_panel.dart';
import '../../widgets/add_to_playlist_dialog.dart';
import '../../widgets/logo_view.dart';
import '../../widgets/media_card.dart';
import '../../widgets/marquee_text.dart';
import '../../widgets/seerr/seerr_cancel_request_dialog.dart';
import '../../widgets/seerr/seerr_different_release_dialog.dart';
import '../../widgets/seerr/seerr_collection_banner.dart';
import '../../widgets/seerr/seerr_image_urls.dart';
import '../../widgets/seerr/seerr_item_chips.dart';
import '../../widgets/seerr/seerr_item_status.dart';
import '../../widgets/seerr/seerr_manage_requests_sheet.dart';
import '../../widgets/seerr/seerr_report_issue_dialog.dart';
import '../../widgets/silo_report_issue_dialog.dart';
import '../../widgets/seerr/seerr_request_action.dart';
import '../../widgets/seerr/seerr_request_dialog.dart';
import '../../widgets/seerr/seerr_stats_card.dart';
import '../../widgets/seerr/seerr_streaming_row.dart';
import '../../widgets/seerr/seerr_status_dot.dart';
import '../../widgets/seerr/seerr_status_pill.dart';
import '../../widgets/status_pill.dart';
import '../../widgets/change_artwork_dialog.dart';
import '../../widgets/navigation_layout.dart';
import '../../widgets/bottom_nav/bottom_navbar.dart';
import '../../widgets/horizontal_scroll_section.dart';
import '../../widgets/rating_display.dart';
import '../../widgets/personal_rating_dialog.dart';
import '../../widgets/track_action_dialog.dart';
import '../../widgets/track_selector_dialog.dart';
import '../../widgets/remote_play_to_session_dialog.dart';
import '../../widgets/fullscreen_backdrop_switcher.dart';
import '../../widgets/seerr_icons.dart';
import '../../widgets/focus/can_claim_initial_focus.dart';
import '../../widgets/focus/context_action.dart';
import '../../widgets/focus/context_menu_sheet.dart';
import '../../widgets/live_tv/incomplete_recording.dart';
import '../../widgets/live_tv/shared_recording_warning.dart';
import '../../../data/services/recording_owners_service.dart';
import '../../widgets/focus/dpad_list_tile.dart';
import '../../widgets/focus/focusable_button.dart';
import '../../widgets/focus/menu_action_row.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../../widgets/overlay_sheet.dart';
import '../../../playback/external_player_policy.dart';
import '../../../playback/hdr_stream_capability.dart';
import '../../../playback/known_defects.dart';
import '../../../playback/media3_player_backend.dart';
import '../../../playback/server_shuffle_queue.dart';
import '../../../syncplay/syncplay_manager.dart';
import '../../../watch_party/silo_watch_party_manager.dart';
import '../livetv/recording_from_start.dart';
import '../watch_party/silo_watch_party_screen.dart';
import '../watch_party/watch_together_route.dart';
import '../../../util/audio_labels.dart';
import '../../../util/detail_trailer.dart';
import '../../../util/download_utils.dart';
import '../../../util/episode_playability.dart';
import '../../../util/item_watch_state.dart';
import '../../../util/season_queue_context.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/focus/input_mode_tracker.dart';
import '../../../util/language_matching.dart';
import '../../../util/media_source_summary.dart';
import '../../../util/subtitle_track_logic.dart';
import '../../../util/audio_track_logic.dart';
import '../../../util/artwork_request_size.dart';
import '../../../util/platform_detection.dart';
import '../../../util/original_title.dart';
import '../../../util/signed_in_server_features.dart';
import '../../../util/wheel_scroll_controller.dart';
import 'detail_hold.dart';
import 'detail_layout_metrics.dart';
import 'play_item_on_screen.dart';

const _textShadows = [Shadow(blurRadius: 4, color: Colors.black54)];

bool _isCompact(BuildContext context) => detailIsCompact(context);

bool _useDesktopDetailLayout(BuildContext context) =>
    useDesktopDetailLayout(context);

double _desktopUiScale({UserPreferences? prefs}) =>
    detailDesktopScale(prefs: prefs);

/// How far below its top edge every row starts its cards, so each section's
/// title sits the same distance from the row under it.
const double _kDetailRowTopInset = 4.0;

/// The UI scale the modern buttons are drawn at. A compact layout keeps its
/// fixed sizes like the rest of the screen does.
double _modernButtonScale(BuildContext context) =>
    _isCompact(context) ? 1.0 : _desktopUiScale();

/// Smoothly scrolls a position back to the top. Ignore if already there.
void _animateScrollToTop(ScrollPosition position) {
  if (position.pixels <= position.minScrollExtent) return;
  unawaited(
    position.animateTo(
      position.minScrollExtent,
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
    ),
  );
}

const _destructiveRed = Color(0xFFD32F2F);
const _destructiveRedDim = Color(0xFFB71C1C);

/// Types a personal rating can attach to. The servers store user data per
/// item, so a series, season and episode each carry their own rating with no
/// propagation between them. People, photos and playlists stay out.
const _ratableItemTypes = {
  'Movie',
  'Series',
  'Season',
  'Episode',
  'Video',
  'MusicVideo',
  'MusicAlbum',
  'MusicArtist',
  'Audio',
  'AudioBook',
  'Book',
  'BoxSet',
};

String _deleteFailureMessage(
  AppLocalizations l10n,
  DeleteItemFailure failure, {
  required bool isPlaylist,
}) {
  // Lacking the Jellyfin delete permission is the usual reason this fails, so
  // it gets its own string.
  if (failure.statusCode == 401 || failure.statusCode == 403) {
    return l10n.requestErrorPermission;
  }
  final detail = failure.detail;
  if (detail == null || detail.isEmpty) {
    return isPlaylist ? l10n.failedToDeletePlaylist : l10n.failedToDeleteItem;
  }
  return l10n.failedToDeleteItemWithError(detail);
}

/// Runs the delete once the caller has navigated away, so the result comes
/// back through the root navigator rather than the disposed detail screen.
void _deleteItemInBackground(
  ItemDetailViewModel viewModel, {
  required bool isPlaylist,
}) {
  unawaited(
    viewModel.deleteItem().then((failure) {
      // Ask for the refresh before looking for a context, otherwise a missing
      // navigator would also skip the refresh.
      if (failure == null) {
        homeRefreshBus.requestNowOrAfterNavigation();
      }

      final activeContext =
          appRouter.routerDelegate.navigatorKey.currentContext;
      if (activeContext == null || !activeContext.mounted) return;
      final l10n = AppLocalizations.of(activeContext);

      ScaffoldMessenger.of(activeContext).showSnackBar(
        failure == null
            ? SnackBar(content: Text(l10n.itemDeleted))
            : SnackBar(
                content: Text(
                  _deleteFailureMessage(l10n, failure, isPlaylist: isPlaylist),
                ),
                backgroundColor: _destructiveRed,
              ),
      );
    }),
  );
}

/// For a Live TV recording other users also own, asks the shared warning
/// instead of the generic delete confirmation. Null when it isn't a shared
/// recording, so the caller shows today's confirmation. Any item is asked
/// about, since a finished recording comes back as an Episode, Movie or Video;
/// the plugin only names owners for recordings.
Future<bool?> _confirmSharedRecordingDelete(
  BuildContext context,
  AggregatedItem item,
) async {
  if (item.isFolder || item.type == 'Playlist') return null;
  if (!ownersCoverServer(item.serverId)) return null;
  final others = await freshOtherOwners(OwnedKind.item, item.id);
  if (others.isEmpty || !context.mounted) return null;
  return confirmSharedDelete(context, others);
}

Future<bool> _showDeleteConfirmationDialog(
  BuildContext context, {
  required String title,
  required String message,
}) async {
  final confirmed = await showFocusRestoringDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog.adaptive(
      backgroundColor: const Color(0xFF171717),
      title: Text(title, style: const TextStyle(color: Colors.white)),
      content: Text(message, style: const TextStyle(color: Colors.white70)),
      actions: [
        adaptiveDialogAction(
          onPressed: () => Navigator.pop(ctx, false),
          focusRingColor: AppColorScheme.accent,
          child: Text(AppLocalizations.of(ctx).cancel),
        ),
        adaptiveDialogAction(
          onPressed: () => Navigator.pop(ctx, true),
          isDestructive: true,
          backgroundColor: _destructiveRedDim,
          focusedBackgroundColor: _destructiveRed,
          child: Text(
            AppLocalizations.of(ctx).delete,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ],
    ),
  );

  return confirmed == true;
}

class ItemDetailScreen extends StatefulWidget {
  final String itemId;
  final String? serverId;
  final bool autoPlay;
  final String? libraryId;

  /// Only used to resolve an IMDb-keyed Seerr id by searching for it.
  final String? seerrTitle;

  /// The season the viewer came from, when it is not this item's own season —
  /// see [ItemDetailViewModel.contextSeasonId].
  final String? contextSeasonId;

  /// Opens as Quick Look's drawer over the screen underneath, which keeps its
  /// own backdrop and theme music.
  final bool quickLook;

  /// The item as the card that opened this page held it, drawn while the full
  /// item loads. A link or a reload has none and loads by id alone.
  final AggregatedItem? cardItem;

  const ItemDetailScreen({
    super.key,
    required this.itemId,
    this.serverId,
    this.autoPlay = false,
    this.seerrTitle,
    this.contextSeasonId,
    this.quickLook = false,
    this.libraryId,
    this.cardItem,
  });

  @override
  State<ItemDetailScreen> createState() => _ItemDetailScreenState();
}

class _ItemDetailScreenState extends State<ItemDetailScreen>
    with WidgetsBindingObserver, RouteAware {
  late final ItemDetailViewModel _viewModel;
  final _backgroundService = GetIt.instance<BackgroundService>();
  final _themeMusicService = GetIt.instance<ThemeMusicService>();
  final _prefs = GetIt.instance<UserPreferences>();
  // Backdrop swaps (ambient service, focused-track scrubbing) are frequent;
  // driving them through a notifier repaints only the backdrop, not the tree.
  final ValueNotifier<String?> _backdropUrl = ValueNotifier<String?>(null);
  StreamSubscription<String?>? _backgroundSub;
  bool _themeMusicStarted = false;
  bool _seerrRedirectDone = false;
  String? _selectedMediaSourceId;
  bool _showNavbar = true;
  bool _actionsExpanded = false;
  bool _fullPageOpened = false;
  Timer? _focusedBackdropDebounce;
  String? _lastFocusedBackdropItemId;
  String? _lastDetailBackdropKey;
  String? _lastDetailItemId;
  bool _showedCardCopy = false;
  final GlobalKey<NouveauDetailContentState> _nouveauContentKey =
      GlobalKey<NouveauDetailContentState>();
  final Map<String, String> _focusedPrimaryBackdropUrlCache =
      <String, String>{};
  FocusNode? _initialContentFocusNode;
  ModalRoute<dynamic>? _observedRoute;
  late DetailSectionVisibility _sectionVisibility;

  FocusNode _ensureInitialFocusNode() => _initialContentFocusNode ??= FocusNode(
    debugLabel: 'detailInitialContent',
  );

  /// Shows and movies get their own page in Kids Mode.
  bool get _isKidsPage =>
      _prefs.get(UserPreferences.kidsModeEnabled) &&
      const {'Series', 'Movie'}.contains(_viewModel.item?.type);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _themeMusicService.registerDetailScreen(this);
    final factory = GetIt.instance<MediaServerClientFactory>();
    final client = widget.serverId != null
        ? factory.getClientIfExists(widget.serverId!) ??
              GetIt.instance<MediaServerClient>()
        : GetIt.instance<MediaServerClient>();
    _viewModel = ItemDetailViewModel(
      itemId: widget.itemId,
      serverId: widget.serverId,
      contextSeasonId: widget.contextSeasonId,
      client: client,
      mutations: ItemMutationRepository(client),
      mdbListRepository: GetIt.instance<MdbListRepository>(),
      tmdbRepository: GetIt.instance<TmdbRepository>(),
      libraryId: widget.libraryId,
      cardItem: widget.cardItem,
    );
    _viewModel.seerrOnlyTitle = widget.seerrTitle;
    _viewModel.addListener(_onChanged);
    _sectionVisibility = DetailSectionVisibility.of(_prefs);
    _prefs.addListener(_onPrefsChanged);
    GetIt.instance<PluginSyncService>().addListener(_onPrefsChanged);
    if (GetIt.instance.isRegistered<IncompleteRecordingsService>()) {
      GetIt.instance<IncompleteRecordingsService>().addListener(_onPrefsChanged);
    }
    _viewModel.load();

    _backdropUrl.value = _backgroundService.currentUrl;
    _backgroundSub = _backgroundService.backgroundStream.listen((url) {
      // Ignore null: a child screen clearing the shared service on its way out
      // must not blank this screen's backdrop after it has been restored.
      if (mounted && url != null) {
        _backdropUrl.value = url;
      }
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route == null || route == _observedRoute) return;
    if (_observedRoute != null) {
      routeLifecycleObserver.unsubscribe(this);
    }
    _observedRoute = route;
    routeLifecycleObserver.subscribe(this, route);
  }

  @override
  void didPopNext() {
    super.didPopNext();

    unawaited(_viewModel.syncUserDataIfStale());

    // Every style needs this cleared, not just Nouveau. The card focused on the
    // way out never got its backdrop applied, and _onBackdropItemFocused turns
    // away a repeat of the same id.
    _lastFocusedBackdropItemId = null;

    final nouveauState = _nouveauContentKey.currentState;
    final nouveauHandled =
        nouveauState?.restoreBackdropAfterResume() ?? false;

    if (!nouveauHandled && !widget.quickLook) {
      final item = _viewModel.item;
      if (item != null) {
        _backgroundService.setBackground(item, context: BlurContext.details);
        final nextUrl = _backgroundService.currentUrl;

        // Keep the last good backdrop if the service has none to give (e.g. after
        // returning from a child with no backdrop that cleared the shared service).
        if (nextUrl != null && nextUrl != _backdropUrl.value) {
          _backdropUrl.value = nextUrl;
        }
      }
    }

    // A pushed child screen (e.g. a similar item) clears the shared play-button
    // notifier on its way out; reclaim it so focus restoration finds this screen.
    if (!PlatformDetection.useMobileUi && _initialContentFocusNode != null) {
      NavigationLayout.focusDetailsPlayButtonNotifier.value =
          _initialContentFocusNode;
    }

    _resumeThemeMusicIfEligible();
  }

  @override
  void didPushNext() {
    super.didPushNext();
    _focusedBackdropDebounce?.cancel();
    // This screen stays mounted under the pushed route, so dispose does not run.
    // Stop the theme so it does not keep playing over the screen on top; the
    // paired didPopNext resumes it on return.
    _themeMusicService.fadeOutAndStop();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.hidden ||
        (state == AppLifecycleState.inactive &&
            !PlatformDetection.isDesktop &&
            !PlatformDetection.isWeb) ||
        state == AppLifecycleState.detached) {
      _themeMusicService.fadeOutAndStop();
      return;
    }

    if (state == AppLifecycleState.resumed) {
      _resumeThemeMusicIfEligible();
    }
  }

  @override
  void dispose() {
    if (_observedRoute != null) {
      routeLifecycleObserver.unsubscribe(this);
      _observedRoute = null;
    }
    WidgetsBinding.instance.removeObserver(this);
    _themeMusicService.unregisterDetailScreen(this);
    _backgroundSub?.cancel();
    _focusedBackdropDebounce?.cancel();
    if (!widget.quickLook &&
        _backgroundService.currentUrl == _backdropUrl.value) {
      _backgroundService.clearBackgrounds();
    }
    _backdropUrl.dispose();
    _viewModel.removeListener(_onChanged);
    _prefs.removeListener(_onPrefsChanged);
    try {
      GetIt.instance<PluginSyncService>().removeListener(_onPrefsChanged);
      if (GetIt.instance.isRegistered<IncompleteRecordingsService>()) {
        GetIt.instance<IncompleteRecordingsService>().removeListener(
          _onPrefsChanged,
        );
      }
    } catch (_) {}
    _viewModel.dispose();
    _initialContentFocusNode?.dispose();
    super.dispose();
  }

  void _onChanged() {
    if (!mounted) return;
    final resolvedLibraryId = _viewModel.seerrResolvedLibraryId;
    if (resolvedLibraryId != null && !_seerrRedirectDone) {
      _seerrRedirectDone = true;
      // A notify can arrive mid build, and pushing a route from there throws.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          context.pushReplacement(Destinations.item(resolvedLibraryId));
        }
      });
      return;
    }
    setState(() {});
    final item = _viewModel.item;
    if (item != null &&
        widget.quickLook &&
        !_fullPageOpened &&
        _viewModel.state == ItemDetailState.ready &&
        !detailPageDraws(item.type)) {
      // Quick Look draws what Stage and Premiere do. Anything else gets its
      // full page instead of a drawer.
      _fullPageOpened = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _openFullPage();
      });
      return;
    }
    _maybeLoadParentCollections();
    if (item != null) {
      final useTrackBackdrop = usesFirstTrackBackdrop(item, _viewModel.tracks);
      final backdropKey = detailBackdropKey(_backgroundService, item);
      bool needInitialBackdrop = _lastDetailBackdropKey != backdropKey;
      if (useTrackBackdrop && _lastFocusedBackdropItemId == null) {
        needInitialBackdrop = true;
      }

      if (needInitialBackdrop) {
        _lastDetailBackdropKey = backdropKey;
        _focusedPrimaryBackdropUrlCache.clear();

        final target = useTrackBackdrop ? _viewModel.tracks.first : item;
        if (!widget.quickLook) {
          _backgroundService.setBackground(
            target,
            context: BlurContext.details,
          );
          _backdropUrl.value = _backgroundService.currentUrl;
        }

        if (useTrackBackdrop) {
          _onBackdropItemFocused(_viewModel.tracks.first);
        }
      }
      if (_viewModel.isCardCopy) {
        _showedCardCopy = true;
      } else if (_showedCardCopy) {
        _showedCardCopy = false;
        // The card copy's content clears the play-button target on its way
        // out, after the full item's content has claimed it.
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted &&
              _viewModel.state == ItemDetailState.ready &&
              !PlatformDetection.useMobileUi &&
              _initialContentFocusNode != null) {
            NavigationLayout.focusDetailsPlayButtonNotifier.value =
                _initialContentFocusNode;
          }
        });
      }
      if (!_viewModel.isCardCopy && _lastDetailItemId != item.id) {
        _lastDetailItemId = item.id;
        if (item.mediaSources.isNotEmpty) {
          _selectedMediaSourceId = item.mediaSources.first['Id']?.toString();
        } else {
          _selectedMediaSourceId = null;
        }
      }
      // The card's copy hasn't been through the parental gate yet.
      if (!_themeMusicStarted && !widget.quickLook && !_viewModel.isCardCopy) {
        _themeMusicStarted = true;
        _themeMusicService.playForItem(item);
      }
    }
  }

  /// Swaps Quick Look's drawer for the full page at the same address.
  void _openFullPage() {
    final uri = GoRouterState.of(context).uri;
    context.pushReplacement(
      uri
          .replace(queryParameters: {...uri.queryParameters, 'full': 'true'})
          .toString(),
    );
  }

  /// Quick Look's full page is Modern.
  DetailScreenStyle get _style {
    if (widget.quickLook) return DetailScreenStyle.quickLook;
    final style = _prefs.effectiveDetailScreenStyle;
    return style == DetailScreenStyle.quickLook
        ? DetailScreenStyle.modern
        : style;
  }

  void _onBackdropItemFocused(AggregatedItem focusedItem) {
    final itemId = focusedItem.id;
    if (_lastFocusedBackdropItemId == itemId) return;
    _lastFocusedBackdropItemId = itemId;
    _focusedBackdropDebounce?.cancel();

    _focusedBackdropDebounce = Timer(const Duration(milliseconds: 80), () {
      if (!mounted || _lastFocusedBackdropItemId != itemId) return;

      final hasBackdrop =
          focusedItem.backdropImageTags.isNotEmpty ||
          (focusedItem.parentBackdropItemId != null &&
              focusedItem.parentBackdropImageTags.isNotEmpty);

      if (!hasBackdrop) {
        final tag = focusedItem.primaryImageTag;
        if (tag != null) {
          final cacheKey = '${focusedItem.id}:$tag';
          final url = _focusedPrimaryBackdropUrlCache.putIfAbsent(
            cacheKey,
            () => _viewModel.imageApi.getPrimaryImageUrl(
              focusedItem.id,
              maxHeight: 1080,
              tag: tag,
            ),
          );
          if (url != _backdropUrl.value) {
            _backgroundService.setBackgroundUrl(
              url,
              context: BlurContext.details,
            );
            _backdropUrl.value = url;
          }
          return;
        }
      }

      _backgroundService.setBackground(focusedItem, context: BlurContext.details);
      final nextUrl = _backgroundService.currentUrl;
      if (nextUrl != _backdropUrl.value) {
        _backdropUrl.value = nextUrl;
      }
    });
  }

  void _onPrefsChanged() {
    if (!mounted) return;
    final sections = DetailSectionVisibility.of(_prefs);
    final sectionsChanged = sections != _sectionVisibility;
    _sectionVisibility = sections;
    setState(() {});
    _maybeLoadParentCollections();
    if (sectionsChanged) _recoverFocusAfterSectionChange();
  }

  void _maybeLoadParentCollections() {
    const section = DetailSection.collections;
    final style = _style;
    final drawsCollections = style == DetailScreenStyle.frost
        ? !detailPageDraws(_viewModel.item?.type)
        : section.isAvailableIn(style);
    if (!widget.quickLook &&
        drawsCollections &&
        _sectionVisibility.shows(section)) {
      unawaited(_viewModel.loadParentCollections());
    }
  }

  /// A change synced from another device can take away the section that has
  /// focus. Focus then falls back to the scope around it, where a remote has
  /// nothing to move from, so it goes back to the top of the page.
  void _recoverFocusAfterSectionChange() {
    if (PlatformDetection.useMobileUi) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (ModalRoute.of(context)?.isCurrent == false) return;
      final focused = FocusManager.instance.primaryFocus;
      if (focused != null && focused is! FocusScopeNode) return;
      final node = _initialContentFocusNode;
      // A node keeps its last context after its widget goes, so check that
      // the context is still mounted, not just that it has one.
      if (node != null &&
          node.context?.mounted == true &&
          node.canRequestFocus) {
        node.requestFocus();
      }
    });
  }

  void _resumeThemeMusicIfEligible() {
    final item = _viewModel.item;
    if (item == null || widget.quickLook || _viewModel.isCardCopy) return;
    // There is no theme song on a server that has never heard of this title.
    if (_viewModel.isSeerrOnly) return;

    _themeMusicStarted = true;
    _themeMusicService.playForItem(item);
  }

  @override
  Widget build(BuildContext context) {
    final type = _viewModel.item?.type;
    final useTargetNode = type != null && type != 'Photo';
    final node = useTargetNode ? _ensureInitialFocusNode() : null;
    final lastCollapse = ExpandableBiography.lastCollapseTime;
    final now = DateTime.now();
    final wasCollapsedRecently =
        lastCollapse != null &&
        now.difference(lastCollapse) < const Duration(milliseconds: 350);

    // Albums/playlists hide the chrome on TV/desktop (their split hero owns the
    // top area); on mobile they need the back arrow like every other screen.
    final isAlbumOrPlaylist = type == 'MusicAlbum' || type == 'Playlist';
    final showNavigationChrome =
        _viewModel.state == ItemDetailState.ready &&
        _showNavbar &&
        (!isAlbumOrPlaylist || _isCompact(context));
    // A Kids Mode page has its own Home pill in place of the back arrow.
    final kidsPage = _viewModel.state == ItemDetailState.ready && _isKidsPage;
    // Follows the scroll flag rather than the chrome. Albums and playlists
    // switch the chrome off at every scroll position on TV and desktop, so
    // gating on it leaves those pages with no way back at all.
    final showBackButton =
        !kidsPage && (_viewModel.state != ItemDetailState.ready || _showNavbar);

    if (widget.quickLook) {
      return RequestInitialFocus(
        targetNode: node,
        child: QuickLookFrame(child: _buildBody(context)),
      );
    }

    Widget body = NavigationLayout(
      showBackButton: showBackButton,
      showNavigationChrome: showNavigationChrome,
      child: _buildBody(context),
    );

    if (!PlatformDetection.isTV) {
      final content = body;
      body = ValueListenableBuilder<NavbarPosition?>(
        valueListenable: NavigationLayout.positionNotifier,
        builder: (context, position, child) {
          void reveal() {
            if (!_showNavbar && mounted) setState(() => _showNavbar = true);
          }

          return Stack(
            children: [
              Positioned.fill(child: child!),
              if (!_showNavbar) ...[
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: 90,
                  child: _NavbarRevealZone(onReveal: reveal),
                ),
                if (position == NavbarPosition.left)
                  Positioned(
                    top: 0,
                    left: 0,
                    bottom: 0,
                    width: 80,
                    child: _NavbarRevealZone(onReveal: reveal),
                  ),
              ],
            ],
          );
        },
        child: content,
      );
    }

    body = PopScope(canPop: !wasCollapsedRecently, child: body);
    return RequestInitialFocus(
      targetNode: node,
      child: Scaffold(backgroundColor: Colors.black, body: body),
    );
  }

  Future<void> _playFromChapter(
    BuildContext context,
    AggregatedItem item,
    Duration startPosition,
    String? mediaSourceId,
  ) async {
    final manager = GetIt.instance<PlaybackManager>();
    await launchPlayerWhilePreparing(
      context,
      manager: manager,
      destination: Destinations.videoPlayer,
      startPlayback: (launchSession) async {
        final forceTranscode = await shouldForceTranscodeForDolbyVisionQueue(
          context,
          [item],
          mediaSourceId: mediaSourceId,
        );
        if (!context.mounted) return false;
        return _runWithDolbyVisionStartupFallbackPrompt(
          context,
          manager,
          () => runPlaybackStart(
            launchSession,
            () => manager.playItems(
              [item],
              startPosition: startPosition,
              mediaSourceId: mediaSourceId,
              pinMediaSource: _isPickedVersion(_viewModel, mediaSourceId),
              enableDirectPlay: !forceTranscode,
              enableDirectStream: !forceTranscode,
            ),
          ),
        );
      },
    );
  }

  Widget _buildModernContent() {
    return ModernDetailContent(
      viewModel: _viewModel,
      prefs: _prefs,
      backdropUrl: _backdropUrl,
      selectedMediaSourceId: _selectedMediaSourceId,
      initialFocusNode: _ensureInitialFocusNode(),
      onSelectedMediaSourceChanged: (id) {
        setState(() => _selectedMediaSourceId = id);
        _viewModel.load(mediaSourceId: id);
      },
      onBackdropItemFocused: _onBackdropItemFocused,
      autoPlay: widget.autoPlay,
      onPlayFromChapter: (position) => unawaited(
        _playFromChapter(
          context,
          _viewModel.item!,
          position,
          _selectedMediaSourceId,
        ),
      ),
      onToggleNavbar: (show) => setState(() => _showNavbar = show),
      actionsExpanded: _actionsExpanded,
      onActionsExpandedChanged: (val) =>
          setState(() => _actionsExpanded = val),
      onCollapseBiography: () => setState(() {}),
    );
  }

  Widget _buildSpotlightContent() {
    return SpotlightDetailContent(
      viewModel: _viewModel,
      prefs: _prefs,
      backdropUrl: _backdropUrl,
      selectedMediaSourceId: _selectedMediaSourceId,
      initialFocusNode: _ensureInitialFocusNode(),
      onSelectedMediaSourceChanged: (id) {
        setState(() => _selectedMediaSourceId = id);
        _viewModel.load(mediaSourceId: id);
      },
      onBackdropItemFocused: _onBackdropItemFocused,
      autoPlay: widget.autoPlay,
      onPlayFromChapter: (position) => unawaited(
        _playFromChapter(
          context,
          _viewModel.item!,
          position,
          _selectedMediaSourceId,
        ),
      ),
      onToggleNavbar: (show) => setState(() => _showNavbar = show),
      actionsExpanded: _actionsExpanded,
      onActionsExpandedChanged: (val) =>
          setState(() => _actionsExpanded = val),
      onCollapseBiography: () => setState(() {}),
    );
  }

  Widget _buildBody(BuildContext context) {
    return switch (_viewModel.state) {
      ItemDetailState.loading => DetailScreenSkeleton(
        style: _style,
        prefs: _prefs,
      ),
      // Nothing about the title, deliberately. No artwork, no name, and no
      // retry, which would read as an invitation.
      ItemDetailState.blocked => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const AdaptiveIcon(
              Icons.lock_outline,
              color: Colors.white54,
              size: 48,
            ),
            const SizedBox(height: 16),
            Text(
              AppLocalizations.of(context).itemBlockedByParentalControls,
              style: const TextStyle(color: Colors.white54),
            ),
          ],
        ),
      ),
      ItemDetailState.error => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const AdaptiveIcon(
              Icons.error_outline,
              color: Colors.white54,
              size: 48,
            ),
            const SizedBox(height: 16),
            Text(
              describeError(_viewModel.error!, AppLocalizations.of(context)),
              style: const TextStyle(color: Colors.white54),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _viewModel.load,
              child: Text(AppLocalizations.of(context).retry),
            ),
          ],
        ),
      ),
      ItemDetailState.ready => _guardCardCopy(switch (_style) {
        DetailScreenStyle.classic => _DetailContent(
          viewModel: _viewModel,
          prefs: _prefs,
          backdropUrl: _backdropUrl,
          selectedMediaSourceId: _selectedMediaSourceId,
          initialFocusNode: _ensureInitialFocusNode(),
          onSelectedMediaSourceChanged: (id) {
            setState(() => _selectedMediaSourceId = id);
            _viewModel.load(mediaSourceId: id);
          },
          onBackdropItemFocused: _onBackdropItemFocused,
          autoPlay: widget.autoPlay,
        ),

        DetailScreenStyle.modern => _buildModernContent(),

        DetailScreenStyle.spotlight =>
          detailFallsBackToModern(_viewModel.item?.type)
            ? _buildModernContent()
            : _buildSpotlightContent(),

        DetailScreenStyle.nouveau =>
          detailFallsBackToModern(_viewModel.item?.type)
            ? _buildModernContent()
            : NouveauDetailContent(
                key: _viewModel.isCardCopy ? null : _nouveauContentKey,
                viewModel: _viewModel,
                prefs: _prefs,
                backdropUrl: _backdropUrl,
                selectedMediaSourceId: _selectedMediaSourceId,
                initialFocusNode: _ensureInitialFocusNode(),
                onSelectedMediaSourceChanged: (id) {
                  setState(() => _selectedMediaSourceId = id);
                  _viewModel.load(mediaSourceId: id);
                },
                onBackdropItemFocused: _onBackdropItemFocused,
                autoPlay: widget.autoPlay,
                onPlayFromChapter: (position) => unawaited(
                  _playFromChapter(
                    context,
                    _viewModel.item!,
                    position,
                    _selectedMediaSourceId,
                  ),
                ),
                actionsExpanded: _actionsExpanded,
                onActionsExpandedChanged: (val) =>
                    setState(() => _actionsExpanded = val),
              ),

        DetailScreenStyle.minimalist =>
          _isKidsPage
              ? KidsDetailContent(
                  viewModel: _viewModel,
                  prefs: _prefs,
                  selectedMediaSourceId: _selectedMediaSourceId,
                  initialFocusNode: _ensureInitialFocusNode(),
                  onSelectedMediaSourceChanged: (id) {
                    setState(() => _selectedMediaSourceId = id);
                    _viewModel.load(mediaSourceId: id);
                  },
                  autoPlay: widget.autoPlay,
                )
              : MinimalistDetailContent(
                  viewModel: _viewModel,
                  prefs: _prefs,
                  backdropUrl: _backdropUrl,
                  selectedMediaSourceId: _selectedMediaSourceId,
                  initialFocusNode: _ensureInitialFocusNode(),
                  onSelectedMediaSourceChanged: (id) {
                    setState(() => _selectedMediaSourceId = id);
                    _viewModel.load(mediaSourceId: id);
                  },
                  autoPlay: widget.autoPlay,
                  actionsExpanded: _actionsExpanded,
                  onActionsExpandedChanged: (val) =>
                      setState(() => _actionsExpanded = val),
                ),

        DetailScreenStyle.stage =>
          detailPageDraws(_viewModel.item?.type)
            ? StageDetailContent(
                viewModel: _viewModel,
                prefs: _prefs,
                backdropUrl: _backdropUrl,
                selectedMediaSourceId: _selectedMediaSourceId,
                initialFocusNode: _ensureInitialFocusNode(),
                onSelectedMediaSourceChanged: (id) {
                  setState(() => _selectedMediaSourceId = id);
                  _viewModel.load(mediaSourceId: id);
                },
                autoPlay: widget.autoPlay,
                actionsExpanded: _actionsExpanded,
                onActionsExpandedChanged: (val) =>
                    setState(() => _actionsExpanded = val),
                onToggleNavbar: (show) => setState(() => _showNavbar = show),
                onCollapseBiography: () => setState(() {}),
              )
            : _buildModernContent(),

        DetailScreenStyle.premiere =>
          detailPageDraws(_viewModel.item?.type)
            ? PremiereDetailContent(
                viewModel: _viewModel,
                prefs: _prefs,
                backdropUrl: _backdropUrl,
                selectedMediaSourceId: _selectedMediaSourceId,
                initialFocusNode: _ensureInitialFocusNode(),
                onSelectedMediaSourceChanged: (id) {
                  setState(() => _selectedMediaSourceId = id);
                  _viewModel.load(mediaSourceId: id);
                },
                autoPlay: widget.autoPlay,
                actionsExpanded: _actionsExpanded,
                onActionsExpandedChanged: (val) =>
                    setState(() => _actionsExpanded = val),
                onToggleNavbar: (show) => setState(() => _showNavbar = show),
              )
            : _buildModernContent(),

        DetailScreenStyle.quickLook =>
          detailPageDraws(_viewModel.item?.type)
            ? QuickLookDetailContent(
                viewModel: _viewModel,
                prefs: _prefs,
                selectedMediaSourceId: _selectedMediaSourceId,
                initialFocusNode: _ensureInitialFocusNode(),
                onSelectedMediaSourceChanged: (id) {
                  setState(() => _selectedMediaSourceId = id);
                  _viewModel.load(mediaSourceId: id);
                },
                autoPlay: widget.autoPlay,
                actionsExpanded: _actionsExpanded,
                onActionsExpandedChanged: (val) =>
                    setState(() => _actionsExpanded = val),
                onOpenFullPage: _openFullPage,
              )
            : const SizedBox.shrink(),

        DetailScreenStyle.frost =>
          detailPageDraws(_viewModel.item?.type)
            ? FrostDetailContent(
                viewModel: _viewModel,
                prefs: _prefs,
                selectedMediaSourceId: _selectedMediaSourceId,
                initialFocusNode: _ensureInitialFocusNode(),
                onSelectedMediaSourceChanged: (id) {
                  setState(() => _selectedMediaSourceId = id);
                  _viewModel.load(mediaSourceId: id);
                },
                autoPlay: widget.autoPlay,
                actionsExpanded: _actionsExpanded,
                onActionsExpandedChanged: (val) =>
                    setState(() => _actionsExpanded = val),
              )
            : _buildModernContent(),

        DetailScreenStyle.marquee => MarqueeDetailContent(
          viewModel: _viewModel,
          prefs: _prefs,
          backdropUrl: _backdropUrl,
          selectedMediaSourceId: _selectedMediaSourceId,
          initialFocusNode: _ensureInitialFocusNode(),
          onSelectedMediaSourceChanged: (id) {
            setState(() => _selectedMediaSourceId = id);
            _viewModel.load(mediaSourceId: id);
          },
          autoPlay: widget.autoPlay,
          actionsExpanded: _actionsExpanded,
          onActionsExpandedChanged: (val) =>
              setState(() => _actionsExpanded = val),
          onPlayFromChapter: (position) => unawaited(
            _playFromChapter(
              context,
              _viewModel.item!,
              position,
              _selectedMediaSourceId,
            ),
          ),
        ),
      }),
    };
  }

  // The card's copy is only drawn. Nothing on it can be pressed or focused,
  // and the full item builds the content afresh, so each style sets itself up
  // and takes the first focus from the whole item.
  Widget _guardCardCopy(Widget content) {
    final cardCopy = _viewModel.isCardCopy;
    return IgnorePointer(
      ignoring: cardCopy,
      child: ExcludeFocus(
        excluding: cardCopy,
        child: KeyedSubtree(
          key: ValueKey(cardCopy),
          child: DetailHoldScope(
            held: cardCopy || !_viewModel.actionsSettled,
            child: content,
          ),
        ),
      ),
    );
  }
}

/// The Classic layout on its own, so a test can drive its focus without
/// standing up everything the full screen reaches for.
@visibleForTesting
Widget classicDetailContentForTesting({
  required ItemDetailViewModel viewModel,
  required UserPreferences prefs,
  FocusNode? initialFocusNode,
}) => _DetailContent(
  viewModel: viewModel,
  prefs: prefs,
  backdropUrl: ValueNotifier<String?>(null),
  onSelectedMediaSourceChanged: (_) {},
  initialFocusNode: initialFocusNode,
);

/// Silo's requests have no people, so there the person's name is searched
/// instead.
void _openRequestsForPerson(BuildContext context, AggregatedItem item) {
  final client =
      GetIt.instance<MediaServerClientFactory>().getClientIfExists(
        item.serverId,
      ) ??
      GetIt.instance<MediaServerClient>();
  context.push(
    client.serverType == ServerType.silo
        ? Destinations.searchRequestsWith(item.name)
        : Destinations.seerrPerson(item.tmdbId!),
  );
}

class _DetailContent extends StatefulWidget {
  final ItemDetailViewModel viewModel;
  final UserPreferences prefs;
  final ValueListenable<String?> backdropUrl;
  final String? selectedMediaSourceId;
  final ValueChanged<String?> onSelectedMediaSourceChanged;
  final ValueChanged<AggregatedItem>? onBackdropItemFocused;
  final FocusNode? initialFocusNode;
  final bool autoPlay;

  const _DetailContent({
    required this.viewModel,
    required this.prefs,
    required this.backdropUrl,
    this.selectedMediaSourceId,
    required this.onSelectedMediaSourceChanged,
    this.onBackdropItemFocused,
    this.initialFocusNode,
    this.autoPlay = false,
  });

  @override
  State<_DetailContent> createState() => _DetailContentState();
}

class _DetailContentState extends State<_DetailContent> {
  late ScrollController _scrollController;
  late FocusNode _contentFocusNode;
  final Map<String, FocusNode> _sectionFocusNodes = <String, FocusNode>{};

  /// The last target this screen put on the shared toolbar notifier, so it
  /// only releases one it still owns. A screen underneath may have reclaimed
  /// it while this one was covered.
  FocusNode? _publishedNavbarTarget;
  final Map<FocusNode, ScrollController> _sectionScrollControllers =
      <FocusNode, ScrollController>{};

  /// Where a row rests when focus enters or leaves it, for a row that doesn't
  /// start at its first item. An episode's season row starts on that episode.
  final Map<FocusNode, double> _sectionRestOffsets = <FocusNode, double>{};

  /// The episode whose season row has been scrolled to it, so that happens
  /// once per episode rather than on every rebuild.
  String? _episodesRowPlacedFor;
  final Set<FocusNode> _pendingSectionFocusRetries = <FocusNode>{};
  final FocusNode _firstChapterFocusNode = FocusNode(
    debugLabel: 'detailFirstChapter',
  );
  final FocusNode _firstFeatureFocusNode = FocusNode(
    debugLabel: 'detailFirstFeature',
  );
  final FocusNode _albumPlayFocusNode = FocusNode(
    debugLabel: 'albumPlayButton',
  );
  final Map<String, FocusNode> _trackFocusNodes = <String, FocusNode>{};
  final Map<String, FocusNode> _featureFocusNodes = <String, FocusNode>{};

  FocusNode get _albumPlayButtonNode =>
      widget.initialFocusNode ?? _albumPlayFocusNode;

  FocusNode _featureFocusNodeFor(String categoryKey) {
    return _featureFocusNodes.putIfAbsent(
      categoryKey,
      () => FocusNode(debugLabel: 'detailFeatureRow_$categoryKey'),
    );
  }

  FocusNode _getTrackFocusNode(String trackId) {
    return _trackFocusNodes.putIfAbsent(
      trackId,
      () => FocusNode(debugLabel: 'track-$trackId'),
    );
  }

  final FocusNode _nextEpisodeFocusNode = FocusNode(
    debugLabel: 'detailNextEpisode',
  );
  final FocusNode _seriesNextUpFocusNode = FocusNode(
    debugLabel: 'detailSeriesNextUp',
  );
  LibrarySortBy _playlistSortBy = LibrarySortBy.playlistOrder;
  SortDirection _playlistSortDirection = SortDirection.ascending;
  PlayedStatusFilter _playlistPlayedFilter = PlayedStatusFilter.all;
  bool _playlistFavoriteFilter = false;
  String? _playlistMediaTypeFilter;
  int? _playlistRandomSeed;
  final FocusNode _playlistSortFocusNode = FocusNode(
    debugLabel: 'playlistSortPill',
  );
  final FocusNode _playlistFilterFocusNode = FocusNode(
    debugLabel: 'playlistFilterPill',
  );
  final FocusNode _playlistClearFiltersFocusNode = FocusNode(
    debugLabel: 'playlistClearFiltersButton',
  );
  String? _tvAlbumPlayFocusAppliedForItemId;
  List<SeerrDiscoverItem>? _seerrAppearances;
  List<SeerrDiscoverItem>? _seerrCrewCredits;

  Future<void> _loadSeerrAppearances() async {
    final item = widget.viewModel.item;
    if (item == null || item.type != 'Person') return;
    final tmdbId = item.tmdbId;
    if (tmdbId == null || tmdbId.isEmpty) return;
    if (!GetIt.instance<PluginSyncService>().seerrAvailable) {
      return;
    }

    if (mounted) {
      setState(() {
        _seerrAppearances = null;
        _seerrCrewCredits = null;
      });
    }

    try {
      final repo = await GetIt.instance.getAsync<SeerrRepository>();
      await repo.ensureInitialized();
      final personId = int.tryParse(tmdbId);
      if (personId != null) {
        final credits = await loadSeerrPersonCredits(repo, personId);
        if (mounted) {
          setState(() {
            _seerrAppearances = credits.cast;
            _seerrCrewCredits = credits.crew;
          });
        }
      }
    } catch (e) {
      debugPrint('Error loading Seerr appearances: $e');
    }
  }

  ItemDetailViewModel get viewModel => widget.viewModel;
  UserPreferences get prefs => widget.prefs;
  String? get selectedMediaSourceId => widget.selectedMediaSourceId;
  ValueChanged<String?> get onSelectedMediaSourceChanged =>
      widget.onSelectedMediaSourceChanged;
  ValueChanged<AggregatedItem>? get onBackdropItemFocused =>
      widget.onBackdropItemFocused;
  FocusNode? get initialFocusNode => widget.initialFocusNode;

  FocusNode _sectionFocusNode(String debugLabel) {
    return _sectionFocusNodes.putIfAbsent(
      debugLabel,
      () => FocusNode(debugLabel: debugLabel),
    );
  }

  ScrollController _trackSectionScrollController(
    FocusNode? focusNode,
    ScrollController controller,
  ) {
    if (focusNode != null) {
      _sectionScrollControllers[focusNode] = controller;
    }
    return controller;
  }

  /// Returns whether the row was there to move.
  bool _resetSectionHorizontalOffset(FocusNode? sectionFocusNode) {
    if (sectionFocusNode == null) {
      return false;
    }
    final controller = _sectionScrollControllers[sectionFocusNode];
    if (controller == null || !controller.hasClients) {
      return false;
    }
    final position = controller.position;
    final restOffset =
        (position.minScrollExtent +
                (_sectionRestOffsets[sectionFocusNode] ?? 0))
            .clamp(position.minScrollExtent, position.maxScrollExtent);
    if (controller.offset != restOffset) {
      controller.jumpTo(restOffset);
    }
    return true;
  }

  bool _isLaidOutFocusNode(FocusNode target) {
    if (!target.canRequestFocus) {
      return false;
    }
    final context = target.context;
    if (context == null) {
      return false;
    }
    final renderObject = context.findRenderObject();
    return renderObject is RenderBox &&
        renderObject.attached &&
        renderObject.hasSize;
  }

  bool _shouldSkipSectionEnsureVisible(FocusNode target) {
    if (widget.viewModel.item?.type != 'Person') {
      return false;
    }
    final favoriteFocusNode =
        widget.initialFocusNode ?? _sectionFocusNodes['detailPersonFavorite'];
    final displayFocusNode = _sectionFocusNodes['detailPersonDisplayButton'];
    final seerrFocusNode = _sectionFocusNodes['detailPersonSeerrButton'];
    if (target == favoriteFocusNode ||
        target == displayFocusNode ||
        target == seerrFocusNode) {
      return true;
    }
    return target.context
            ?.findAncestorWidgetOfExactType<ExpandableBiography>() !=
        null;
  }

  bool _tryFocusNavbar() {
    _scrollMainToTop();

    final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
    if (focusNavbar != null) {
      focusNavbar();
      return true;
    }
    return false;
  }

  bool _tryFocusSidebar() {
    if (prefs.get(UserPreferences.navbarPosition) != NavbarPosition.left) {
      return false;
    }
    final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
    if (focusNavbar != null) {
      focusNavbar();
      return true;
    }
    return FocusScope.of(context).previousFocus();
  }

  FocusNode? _headerOverviewFocusNode(AggregatedItem item) {
    if (hidesMediaDescription(
      itemType: item.type,
      prefs: prefs,
      isSeerr: viewModel.isSeerrOnly,
    )) {
      return null;
    }
    final overview = item.overview?.trim();
    if (overview == null || overview.isEmpty) {
      return null;
    }
    if (item.type == 'Person' ||
        item.type == 'MusicArtist' ||
        item.type == 'MusicAlbum' ||
        item.type == 'Playlist' ||
        _isReadableBookItem(item)) {
      return null;
    }
    return _sectionFocusNode('detailHeaderOverview');
  }

  Future<void> _ensureSectionVisible(
    BuildContext context, {
    double alignment = 0.2,
  }) {
    return Scrollable.ensureVisible(
      context,
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
      alignment: alignment,
      alignmentPolicy: ScrollPositionAlignmentPolicy.explicit,
    );
  }

  double _sectionFocusAlignment(FocusNode target) {
    final primaryContext = FocusManager.instance.primaryFocus?.context;
    final fromActionButtons =
        primaryContext?.findAncestorWidgetOfExactType<DetailActionButtons>() !=
        null;
    if (!fromActionButtons) {
      return 0.2;
    }

    final targetInHeader =
        target.debugLabel == 'detailHeaderOverview' ||
        target.context?.findAncestorWidgetOfExactType<_HeaderSection>() != null;
    return targetInHeader ? 0.2 : 0.42;
  }

  BuildContext? _sectionContainerContext(FocusNode target) {
    final controller = _sectionScrollControllers[target];
    if (controller == null || !controller.hasClients) {
      return null;
    }
    return controller.position.context.storageContext;
  }

  void _scrollMainToTop() {
    if (_scrollController.hasClients) {
      _animateScrollToTop(_scrollController.position);
    }
  }

  bool _isActionButtonTarget(FocusNode target) =>
      target == widget.initialFocusNode ||
      target.debugLabel == 'detailActionButtons' ||
      target.debugLabel == 'detailBoxSetActionButtons';

  void _focusSectionTarget(FocusNode target, {double alignment = 0.2}) {
    target.requestFocus();
    if (_isActionButtonTarget(target)) {
      _scrollMainToTop();
    } else {
      final context = target.context;
      if (context != null && !_shouldSkipSectionEnsureVisible(target)) {
        unawaited(_ensureSectionVisible(context, alignment: alignment));
      }
    }
  }

  void _scheduleSingleSectionFocusRetry(
    FocusNode target, {
    double alignment = 0.2,
  }) {
    if (!_pendingSectionFocusRetries.add(target)) {
      return;
    }

    if (_isActionButtonTarget(target)) {
      _scrollMainToTop();
    } else {
      final sectionContext = _sectionContainerContext(target);
      if (sectionContext != null && !_shouldSkipSectionEnsureVisible(target)) {
        unawaited(_ensureSectionVisible(sectionContext, alignment: alignment));
      }
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _pendingSectionFocusRetries.remove(target);
      if (!mounted || !_isLaidOutFocusNode(target)) {
        return;
      }
      _focusSectionTarget(target, alignment: alignment);
    });
  }

  KeyEventResult _requestSectionFocus(FocusNode? target) {
    if (target == null) {
      return KeyEventResult.ignored;
    }

    final alignment = _sectionFocusAlignment(target);

    if (!target.canRequestFocus) {
      return KeyEventResult.ignored;
    }

    _resetSectionHorizontalOffset(target);

    if (_isLaidOutFocusNode(target)) {
      _focusSectionTarget(target, alignment: alignment);
      return KeyEventResult.handled;
    }

    _scheduleSingleSectionFocusRetry(target, alignment: alignment);
    // A row resting past its start can need a frame to build the card it was
    // just moved to. The press is spoken for meanwhile, so the default
    // traversal doesn't send focus somewhere else first.
    return _sectionRestOffsets.containsKey(target)
        ? KeyEventResult.handled
        : KeyEventResult.ignored;
  }

  KeyEventResult Function(int index, KeyEvent event)? _buildVerticalRowHandler({
    FocusNode? sourceFocusNode,
    FocusNode? upTarget,
    FocusNode? downTarget,
    FocusNode? leftTarget,
    int? itemCount,
    bool consumeDownWhenNoTarget = false,
  }) {
    final hasBoundaryGuards = itemCount != null && itemCount > 0;
    if (!PlatformDetection.isTV ||
        (upTarget == null &&
            downTarget == null &&
            leftTarget == null &&
            !hasBoundaryGuards)) {
      return null;
    }

    final favoriteFocusNode =
        widget.initialFocusNode ?? _sectionFocusNode('detailPersonFavorite');

    return (index, event) {
      if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
        return KeyEventResult.ignored;
      }
      if (hasBoundaryGuards &&
          event.logicalKey == LogicalKeyboardKey.arrowLeft &&
          index <= 0) {
        if (event is KeyDownEvent) {
          if (leftTarget != null) {
            _requestSectionFocus(leftTarget);
            return KeyEventResult.handled;
          }
          _tryFocusSidebar();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      }
      if (hasBoundaryGuards &&
          event.logicalKey == LogicalKeyboardKey.arrowRight &&
          index >= itemCount - 1) {
        return KeyEventResult.handled;
      }
      if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
        _resetSectionHorizontalOffset(sourceFocusNode);
        if (upTarget != null) {
          final displayFocusNode =
              _sectionFocusNodes['detailPersonDisplayButton'];
          final seerrFocusNode = _sectionFocusNodes['detailPersonSeerrButton'];
          if (upTarget == favoriteFocusNode ||
              upTarget == displayFocusNode ||
              upTarget == seerrFocusNode) {
            _scrollMainToTop();
          }
          _requestSectionFocus(upTarget);
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      }
      if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
        _resetSectionHorizontalOffset(sourceFocusNode);
        if (downTarget != null) {
          _requestSectionFocus(downTarget);
          return KeyEventResult.handled;
        }
        if (consumeDownWhenNoTarget) {
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      }
      return KeyEventResult.ignored;
    };
  }

  @override
  void initState() {
    super.initState();
    _scrollController = WheelScrollController();
    _contentFocusNode = FocusNode(
      debugLabel: 'detailContent',
      canRequestFocus: false,
      skipTraversal: true,
    );
    widget.prefs.addListener(_onPrefsChanged);
    _loadSeerrAppearances();
  }

  void _onPrefsChanged() {
    if (mounted) setState(() {});
  }

  @override
  void didUpdateWidget(covariant _DetailContent oldWidget) {
    super.didUpdateWidget(oldWidget);
    final newId = widget.viewModel.item?.id;
    final oldId = oldWidget.viewModel.item?.id;
    if (newId != oldId) {
      _tvAlbumPlayFocusAppliedForItemId = null;
      _sectionScrollControllers.clear();
      _pendingSectionFocusRetries.clear();
      _loadSeerrAppearances();
      _playlistSortBy = LibrarySortBy.playlistOrder;
      _playlistSortDirection = SortDirection.ascending;
      _playlistPlayedFilter = PlayedStatusFilter.all;
      _playlistFavoriteFilter = false;
      _playlistMediaTypeFilter = null;
      _playlistRandomSeed = null;
    }
  }

  void _ensureTvAlbumPlayFocus(AggregatedItem item) {
    if (PlatformDetection.useMobileUi) return;
    if (item.type != 'MusicAlbum' && item.type != 'Playlist') return;
    if (_tvAlbumPlayFocusAppliedForItemId == item.id) return;
    _tryRequestTvAlbumPlayFocus(item.id, 0);
  }

  void _tryRequestTvAlbumPlayFocus(String itemId, int attempt) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (!canClaimInitialFocus(context)) return;
      if (_tvAlbumPlayFocusAppliedForItemId == itemId) return;
      final node = _albumPlayButtonNode;
      if (node.context != null && node.canRequestFocus) {
        node.requestFocus();
        if (node.hasFocus) {
          _tvAlbumPlayFocusAppliedForItemId = itemId;
          return;
        }
      }
      if (attempt + 1 >= 60) return;
      Future<void>.delayed(const Duration(milliseconds: 50), () {
        if (!mounted) return;
        _tryRequestTvAlbumPlayFocus(itemId, attempt + 1);
      });
    });
  }

  @override
  void dispose() {
    widget.prefs.removeListener(_onPrefsChanged);
    _scrollController.dispose();
    _contentFocusNode.dispose();
    for (final node in _sectionFocusNodes.values) {
      node.dispose();
    }
    _sectionFocusNodes.clear();
    _sectionScrollControllers.clear();
    _pendingSectionFocusRetries.clear();
    _firstChapterFocusNode.dispose();
    _firstFeatureFocusNode.dispose();
    _albumPlayFocusNode.dispose();
    _playlistSortFocusNode.dispose();
    _playlistFilterFocusNode.dispose();
    _playlistClearFiltersFocusNode.dispose();
    for (final node in _trackFocusNodes.values) {
      node.dispose();
    }
    _trackFocusNodes.clear();
    for (final node in _featureFocusNodes.values) {
      node.dispose();
    }
    _featureFocusNodes.clear();
    _nextEpisodeFocusNode.dispose();
    _seriesNextUpFocusNode.dispose();
    if (NavigationLayout.focusDetailsPlayButtonNotifier.value ==
        _publishedNavbarTarget) {
      NavigationLayout.focusDetailsPlayButtonNotifier.value = null;
    }
    super.dispose();
  }

  /// Where a Down press on the top toolbar should land, which is the overview
  /// when there is one because that is what sits directly beneath the toolbar.
  FocusNode? _topNavbarFocusTarget(
    AggregatedItem item,
    FocusNode? overviewFocusNode,
  ) {
    if (overviewFocusNode != null) return overviewFocusNode;
    return switch (item.type) {
      'Person' =>
        widget.initialFocusNode ?? _sectionFocusNode('detailPersonFavorite'),
      'MusicAlbum' || 'Playlist' => _albumPlayButtonNode,
      'BoxSet' => _sectionFocusNode('detailBoxSetActionButtons'),
      _ => widget.initialFocusNode ?? _sectionFocusNode('detailActionButtons'),
    };
  }

  /// Hands the toolbar its target after the frame that laid the nodes out.
  ///
  /// Assigning during build would be a side effect on a notifier other
  /// widgets listen to, and the nodes it names have no context until the
  /// frame is done anyway.
  void _publishTopNavbarTarget(AggregatedItem item, FocusNode? overview) {
    if (PlatformDetection.useMobileUi) return;
    final target = _topNavbarFocusTarget(item, overview);
    _publishedNavbarTarget = target;
    if (NavigationLayout.focusDetailsPlayButtonNotifier.value == target) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      NavigationLayout.focusDetailsPlayButtonNotifier.value = target;
    });
  }

  Widget _buildStaticPersonProfilePanel(
    BuildContext context,
    AggregatedItem item,
  ) {
    final safeTop = MediaQuery.of(context).padding.top;
    final topOffset = safeTop + 80.0;

    String? imageUrl;
    if (item.primaryImageTag != null && !item.id.startsWith('tmdb:')) {
      imageUrl = viewModel.imageApi.getPrimaryImageUrl(
        item.id,
        maxHeight: 400,
        tag: item.primaryImageTag,
      );
    } else {
      final profilePath = item.rawData['ProfilePath'] as String?;
      if (profilePath != null && profilePath.isNotEmpty) {
        imageUrl = 'https://image.tmdb.org/t/p/w500$profilePath';
      }
    }

    final focusColor = Color(prefs.get(UserPreferences.focusColor).colorValue);

    const avatarRadius = 80.0;
    final avatar = Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: focusColor, width: 3.0),
      ),
      child: CircleAvatar(
        radius: avatarRadius,
        backgroundColor: Colors.white.withValues(alpha: 0.1),
        backgroundImage: imageUrl != null
            ? offlineAwareImageProvider(imageUrl)
            : null,
        child: imageUrl == null
            ? const AdaptiveIcon(Icons.person, color: Colors.white54, size: 64)
            : null,
      ),
    );

    final theme = Theme.of(context);

    return Container(
      width: 320,
      padding: EdgeInsets.fromLTRB(32, topOffset, 32, 32),
      decoration: BoxDecoration(
        color: AppColorScheme.background.withValues(alpha: 0.85),
        border: Border(
          right: BorderSide(
            color: AppColorScheme.edgeGlow
                ? AppColorScheme.accent
                : Colors.white.withValues(alpha: 0.1),
            width: 1,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          avatar,
          const SizedBox(height: 24),
          Text(
            item.name,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              shadows: _textShadows,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          PersonDatesVertical(item: item),
          if (item.productionLocations.isNotEmpty &&
              _visibility.shows(DetailSection.birthplace)) ...[
            const SizedBox(height: 6),
            Text(
              item.productionLocations.first,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.white.withValues(alpha: 0.6),
                shadows: _textShadows,
              ),
              textAlign: TextAlign.center,
            ),
          ],
          PersonLinksRow(
            item: item,
            accounts: viewModel.personAccounts,
            padding: const EdgeInsets.only(top: 24),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    _visibility = DetailSectionVisibility.of(widget.prefs);
    final item = widget.viewModel.item!;
    final headerOverviewFocusNode = _headerOverviewFocusNode(item);
    _ensureTvAlbumPlayFocus(item);
    _publishTopNavbarTarget(item, headerOverviewFocusNode);
    final isReadableBook = _isReadableBookItem(item);
    final selectedMediaSource = selectedMediaSourceForItem(
      item,
      widget.selectedMediaSourceId,
    );
    final blurAmount = widget.prefs
        .get(UserPreferences.detailsBackgroundBlurAmount)
        .toDouble();
    final backdropEnabled = widget.prefs.get(
      UserPreferences.detailsBackdropEnabled,
    );
    final useSplitLayout =
        item.type == 'Person' && _useDesktopDetailLayout(context);
    final isAlbumOrPlaylist =
        item.type == 'MusicAlbum' || item.type == 'Playlist';

    return QuickReturnWrapper(
      scrollController: _scrollController,
      topFocusNode: widget.initialFocusNode,
      hideNavbar: true,
      child: Focus(
        focusNode: _contentFocusNode,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (isReadableBook)
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: ThemeRegistry.active.book.background,
                  ),
                ),
              ),
            if (backdropEnabled && !isReadableBook)
              ValueListenableBuilder<String?>(
                valueListenable: widget.backdropUrl,
                builder: (context, url, _) => DetailBackdropFit(
                  prefs: widget.prefs,
                  child: _Backdrop(url: url, blurAmount: blurAmount),
                ),
              ),
            if (isReadableBook)
              Positioned.fill(
                child: BakedGradient(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      ThemeRegistry.active.book.background.withValues(alpha: 0),
                      const Color(0x440A1324),
                    ],
                  ),
                ),
              )
            else
              const RepaintBoundary(child: _GradientScrim()),
            if (useSplitLayout)
              Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildStaticPersonProfilePanel(context, item),
                  Expanded(
                    child: CustomScrollView(
                      controller: _scrollController,
                      cacheExtent: 4000,
                      slivers: [
                        SliverPadding(
                          padding: EdgeInsets.fromLTRB(
                            48,
                            MediaQuery.of(context).padding.top + 80.0,
                            48,
                            48 * _desktopUiScale(),
                          ),
                          sliver: SliverList(
                            delegate: SliverChildListDelegate(
                              _buildContentForType(context, item),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              )
            else
              DetailHold(
                child: CustomScrollView(
                  controller: _scrollController,
                  cacheExtent: 4000,
                  slivers: [
                    if (item.type != 'Person' &&
                        item.type != 'MusicArtist' &&
                        item.type != 'MusicAlbum' &&
                        item.type != 'Playlist' &&
                        !_isReadableBookItem(item))
                      SliverToBoxAdapter(
                        child: _HeaderSection(
                          viewModel: widget.viewModel,
                          prefs: widget.prefs,
                          selectedMediaSource: selectedMediaSource,
                          overviewFocusNode: headerOverviewFocusNode,
                          onArrowUp: _tryFocusNavbar,
                          onArrowDown: () {
                            final type = item.type;
                            final targetNode = switch (type) {
                              'BoxSet' => _sectionFocusNode(
                                'detailBoxSetActionButtons',
                              ),
                              _ =>
                                widget.initialFocusNode ??
                                    _sectionFocusNode('detailActionButtons'),
                            };
                            _requestSectionFocus(targetNode);
                          },
                          onArrowLeft: () => _tryFocusSidebar(),
                          onCollapseBiography: () => setState(() {}),
                        ),
                      ),
                    SliverPadding(
                      padding: isReadableBook
                          ? EdgeInsets.fromLTRB(
                              _isCompact(context) ? 16 : 48,
                              MediaQuery.of(context).padding.top +
                                  (_isCompact(context) ? 60 : 80),
                              _isCompact(context) ? 16 : 48,
                              0,
                            )
                          : EdgeInsets.fromLTRB(
                              _isCompact(context) ? 16 : 48,
                              0,
                              _isCompact(context) ? 16 : 48,
                              (bottomContentInset(context) + 48.0) *
                                  _desktopUiScale(),
                            ),
                      sliver: isAlbumOrPlaylist
                          ? SliverToBoxAdapter(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: _buildContentForType(context, item),
                              ),
                            )
                          : SliverList(
                              delegate: SliverChildListDelegate(
                                _buildContentForType(context, item),
                              ),
                            ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildContentForType(BuildContext context, AggregatedItem item) {
    return switch (item.type) {
      'Series' => _buildSeriesContent(context, item),
      'Season' => _buildSeasonContent(context, item),
      'Episode' => _buildEpisodeContent(context, item),
      'Person' => _buildPersonContent(context, item),
      'MusicArtist' => _buildArtistContent(context, item),
      'MusicAlbum' || 'Playlist' => _buildAlbumContent(context, item),
      'BoxSet' => _buildBoxSetContent(context, item),
      'Photo' => _buildPhotoContent(item),
      'BookSeries' => _buildBookContent(context, item),
      _ =>
        _isReadableBookItem(item)
            ? _buildBookContent(context, item)
            : _buildMovieContent(context, item),
    };
  }

  List<Widget> _buildPhotoContent(AggregatedItem item) {
    final raw = item.rawData;
    final width = raw['Width'] as int?;
    final height = raw['Height'] as int?;
    final cameraMake = raw['CameraMake'] as String?;
    final cameraModel = raw['CameraModel'] as String?;
    final software = raw['Software'] as String?;
    final dateTaken = raw['DateCreated'] as String?;

    final exifEntries = <String>[
      if (width != null && height != null) '$width×$height',
      ?cameraMake,
      ?cameraModel,
      ?software,
      if (dateTaken != null) dateTaken.split('T').first,
    ];

    return [
      DetailActionButtons(
        viewModel: viewModel,
        itemId: viewModel.item?.id,
        selectedMediaSourceId: selectedMediaSourceId,
        onSelectedMediaSourceChanged: onSelectedMediaSourceChanged,
        tvPlayFocusNode: _sectionFocusNode('detailActionButtons'),
        upTarget: _headerOverviewFocusNode(item),
        onRequestFocus: _requestSectionFocus,
        autoPlay: widget.autoPlay,
      ),
      if (exifEntries.isNotEmpty &&
          _visibility.shows(DetailSection.photoExif)) ...[
        const SizedBox(height: 24),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Wrap(
            spacing: 12,
            runSpacing: 8,
            children: exifEntries
                .map(
                  (e) => Chip(
                    label: Text(
                      e,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.white70,
                      ),
                    ),
                    backgroundColor: Colors.white.withValues(alpha: 0.08),
                    side: BorderSide.none,
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                  ),
                )
                .toList(),
          ),
        ),
      ],
      const SizedBox(height: 48),
    ];
  }

  String? _bookAuthorPersonId(AggregatedItem item) {
    for (final person in item.people) {
      final type = (person['Type'] as String?)?.toLowerCase();
      if (type != 'author' && type != 'writer') continue;

      final id = person['Id']?.toString().trim();
      if (id != null && id.isNotEmpty) {
        return id;
      }
    }
    return null;
  }

  void _openBookAuthorDetails(
    BuildContext context,
    AggregatedItem item,
    String authorName,
  ) {
    if (authorName.trim().isEmpty) {
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => _BookAuthorDetailScreen(
          authorName: authorName,
          authorPersonId: _bookAuthorPersonId(item),
          serverId: item.serverId,
        ),
      ),
    );
  }

  List<Widget> _buildBookContent(BuildContext context, AggregatedItem item) {
    final isSeries = item.type == 'BookSeries';
    final booksInSeries = isSeries
        ? viewModel.seriesBooks
        : const <AggregatedItem>[];
    item = viewModel.seriesFeaturedBook ?? item;
    final l10n = AppLocalizations.of(context);
    final bookTheme = ThemeRegistry.active.book;
    final author = bookAuthorName(item);
    final authorDisplay = author ?? l10n.unknownAuthor;
    final overview = item.overview?.trim();
    final hasOverview = overview != null && overview.isNotEmpty;
    final overviewFocusNode = hasOverview
        ? _sectionFocusNode('detailBookOverview')
        : null;
    final actionButtonsFocusNode =
        widget.initialFocusNode ?? _sectionFocusNode('detailActionButtons');
    final showSimilar =
        viewModel.similar.isNotEmpty &&
        _visibility.shows(DetailSection.moreLikeThis);
    final similarFocusNode = showSimilar
        ? _sectionFocusNode('detailBookSimilar')
        : null;
    final bookFocusNode = isSeries
        ? _sectionFocusNode('detailSeriesBook')
        : null;
    final coverTag = item.primaryImageTag;
    const coverWidth = 132.0;
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final coverUrl = coverTag == null
        ? null
        : viewModel.imageApi.getPrimaryImageUrl(
            item.id,
            maxHeight: artworkRequestWidth(
              coverWidth * 3 / 2,
              dpr,
              ArtworkShape.poster,
            ),
            tag: coverTag,
          );

    return [
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: coverWidth,
            child: AspectRatio(
              aspectRatio: 2 / 3,
              child: ClipRRect(
                borderRadius: AppRadius.circular(14),
                child: coverUrl == null
                    ? Container(
                        color: bookTheme.placeholder,
                        alignment: Alignment.center,
                        child: const AdaptiveIcon(
                          Icons.auto_stories_rounded,
                          color: Colors.white,
                          size: 30,
                        ),
                      )
                    : OfflineAwareImage(
                        imageUrl: coverUrl,
                        memCacheWidth: BoundedNetworkImage.cacheWidthFor(
                          coverWidth,
                          dpr,
                        ),
                        fit: BoxFit.cover,
                        errorWidget: (_, _, _) => Container(
                          color: bookTheme.placeholder,
                          alignment: Alignment.center,
                          child: const AdaptiveIcon(
                            Icons.auto_stories_rounded,
                            color: Colors.white,
                            size: 30,
                          ),
                        ),
                      ),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 8),
                InkWell(
                  onTap: author != null
                      ? () => _openBookAuthorDetails(context, item, author)
                      : null,
                  borderRadius: AppRadius.circular(6),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Text(
                      authorDisplay,
                      style: TextStyle(
                        color: bookTheme.mutedText,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.underline,
                        decorationColor: bookTheme.mutedText,
                      ),
                    ),
                  ),
                ),
                if (item.productionYear != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    l10n.firstPublished(item.productionYear!),
                    style: const TextStyle(
                      color: Color(0xFFBDD8EE),
                      fontSize: 13,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
      const SizedBox(height: 20),
      DetailActionButtons(
        viewModel: viewModel,
        itemId: viewModel.item?.id,
        selectedMediaSourceId: selectedMediaSourceId,
        onSelectedMediaSourceChanged: onSelectedMediaSourceChanged,
        tvPlayFocusNode: actionButtonsFocusNode,
        downTarget: overviewFocusNode ?? similarFocusNode,
        onRequestFocus: _requestSectionFocus,
        autoPlay: widget.autoPlay,
      ),
      const SizedBox(height: 28),
      _SectionHeader(title: l10n.overview),
      const SizedBox(height: 8),
      if (hasOverview)
        _OverviewText(
          text: overview,
          focusNode: overviewFocusNode,
          onArrowUp: () => _requestSectionFocus(actionButtonsFocusNode),
          onArrowDown: bookFocusNode != null
              ? () => _requestSectionFocus(bookFocusNode)
              : similarFocusNode != null
                  ? () => _requestSectionFocus(similarFocusNode)
                  : null,
          onArrowLeft: () => _tryFocusSidebar(),
          onCollapse: () => setState(() {}),
          style: const TextStyle(
            color: Color(0xFFD7E8F6),
            fontSize: 14,
            height: 1.5,
          ),
        )
      else
        Text(
          l10n.noOverviewAvailable,
          style: const TextStyle(
            color: Color(0xFFD7E8F6),
            fontSize: 14,
            height: 1.5,
          ),
        ),
      if (booksInSeries.isNotEmpty) ...[
        const SizedBox(height: 32),
        HorizontalScrollSection(
          title: l10n.books,
          titleStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppColorScheme.accentTitles
            ? AppColorScheme.accentSecondary
            : Colors.white,
            fontWeight: FontWeight.w700,
          ),
          builder: (_, ctrl) => DetailSimilarRow(
            items: booksInSeries,
            imageApi: viewModel.imageApi,
            prefs: prefs,
            firstItemFocusNode: bookFocusNode,
            onItemLongPress: _showItemContextMenu,
            scrollController: ctrl,
            onItemKeyEvent: _buildVerticalRowHandler(
              sourceFocusNode: bookFocusNode,
              upTarget: overviewFocusNode ?? actionButtonsFocusNode,
              itemCount: booksInSeries.length,
              consumeDownWhenNoTarget: true,
            ),
          )
        )
      ],
      if (item.genres.isNotEmpty &&
          _visibility.shows(DetailSection.bookGenres)) ...[
        const SizedBox(height: 20),
        _SectionHeader(title: l10n.genres),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: item.genres
              .take(24)
              .map(
                (genre) => Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: ThemeRegistry.active.borders.chipBackground,
                    borderRadius: AppRadius.circular(999),
                    border: Border.fromBorderSide(
                      ThemeRegistry.active.borders.chipBorder,
                    ),
                  ),
                  child: Text(
                    genre,
                    style: const TextStyle(
                      color: Color(0xFFD7E8F6),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              )
              .toList(),
        ),
      ],
      if (showSimilar) ...[
        const SizedBox(height: 32),
        HorizontalScrollSection(
          title: l10n.moreLikeThis,
          titleStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
            color: AppColorScheme.accentTitles
                ? AppColorScheme.accentSecondary
                : Colors.white,
            fontWeight: FontWeight.w700,
          ),
          builder: (_, ctrl) => DetailSimilarRow(
            items: viewModel.similar,
            imageApi: viewModel.imageApi,
            prefs: prefs,
            firstItemFocusNode: similarFocusNode,
            onItemLongPress: _showItemContextMenu,
            scrollController: ctrl,
            onItemKeyEvent: _buildVerticalRowHandler(
              sourceFocusNode: similarFocusNode,
              upTarget: overviewFocusNode ?? actionButtonsFocusNode,
              itemCount: viewModel.similar.length,
              consumeDownWhenNoTarget: true,
            ),
          ),
        ),
      ],
      const SizedBox(height: 48),
    ];
  }

  /// Read once per build, so every section and focus link agrees on it.
  DetailSectionVisibility _visibility = DetailSectionVisibility.all;

  TextStyle? _rowTitleStyle(BuildContext context) =>
      Theme.of(context).textTheme.titleLarge?.copyWith(
        color: AppColorScheme.onSurface,
        fontWeight: FontWeight.w700,
      );

  /// The D-pad stops among [specs], top to bottom.
  List<FocusNode> _stopsOf(List<_SectionSpec> specs) => [
    for (final spec in specs) ?spec.focusNode,
  ];

  /// Lays [specs] out under the action buttons and chains their focus. Up from
  /// the first stop goes to [head], Down from the last one goes nowhere. A
  /// section with nothing to show, or switched off, is left out of [specs], so
  /// no neighbour can be pointed at it.
  List<Widget> _composeSections(
    List<_SectionSpec> specs, {
    required FocusNode? head,
  }) {
    final stops = _stopsOf(specs);
    _SectionLinks linksFor(FocusNode? node) {
      final index = node == null ? -1 : stops.indexOf(node);
      if (index < 0) return _SectionLinks.unwired;
      final down = index + 1 < stops.length ? stops[index + 1] : null;
      return _SectionLinks(
        up: index == 0 ? head : stops[index - 1],
        down: down,
        endsChain: down == null,
      );
    }

    return [
      for (final spec in specs) ...[
        SizedBox(height: spec.gap),
        spec.build(linksFor(spec.focusNode)),
      ],
    ];
  }

  KeyEventResult Function(int index, KeyEvent event)? _sectionRowHandler(
    FocusNode node,
    _SectionLinks links,
    int itemCount,
  ) => _buildVerticalRowHandler(
    sourceFocusNode: node,
    upTarget: links.up,
    downTarget: links.down,
    itemCount: itemCount,
    consumeDownWhenNoTarget: links.endsChain,
  );

  _SectionSpec? _metadataSpec(AggregatedItem item, String label) {
    if (!_hasMetadata(item)) return null;
    final node = _sectionFocusNode(label);
    return _SectionSpec(
      focusNode: node,
      gap: 24,
      build: (links) => DetailMetadataSection(
        viewModel: viewModel,
        showCrew: _visibility.shows(DetailSection.crew),
        showStudios: _visibility.shows(DetailSection.studios),
        firstItemFocusNode: node,
        upTarget: links.up,
        downTarget: links.down,
        onRequestFocus: _requestSectionFocus,
      ),
    );
  }

  _SectionSpec? _castSpec(BuildContext context, String label) {
    final people = viewModel.actors;
    if (people.isEmpty || !_visibility.shows(DetailSection.cast)) return null;
    final node = _sectionFocusNode(label);
    return _SectionSpec(
      focusNode: node,
      build: (links) => HorizontalScrollSection(
        title: AppLocalizations.of(context).castMembers,
        titleStyle: _rowTitleStyle(context),
        builder: (_, ctrl) => DetailCastRow(
          people: people,
          imageApi: viewModel.imageApi,
          serverId: viewModel.item?.serverId,
          scrollController: _trackSectionScrollController(node, ctrl),
          firstItemFocusNode: node,
          onItemKeyEvent: _sectionRowHandler(node, links, people.length),
        ),
      ),
    );
  }

  _SectionSpec _itemRowSpec({
    required String label,
    required String title,
    required List<AggregatedItem> items,
    TextStyle? titleStyle,
    double gap = 32,
    void Function(AggregatedItem item)? onItemLongPress,
    VoidCallback? onNearEnd,
  }) {
    final node = _sectionFocusNode(label);
    return _SectionSpec(
      focusNode: node,
      gap: gap,
      build: (links) {
        final keys = _sectionRowHandler(node, links, items.length);
        return HorizontalScrollSection(
          title: title,
          titleStyle: titleStyle,
          builder: (_, ctrl) => DetailSimilarRow(
            items: items,
            imageApi: viewModel.imageApi,
            prefs: prefs,
            onItemLongPress: onItemLongPress ?? _showItemContextMenu,
            scrollController: _trackSectionScrollController(node, ctrl),
            firstItemFocusNode: node,
            onItemKeyEvent: onNearEnd == null
                ? keys
                : (index, event) {
                    if (index >= items.length - 8) onNearEnd();
                    return keys?.call(index, event) ?? KeyEventResult.ignored;
                  },
          ),
        );
      },
    );
  }

  _SectionSpec? _similarSpec(BuildContext context, String label) {
    if (viewModel.similar.isEmpty ||
        !_visibility.shows(DetailSection.moreLikeThis)) {
      return null;
    }
    return _itemRowSpec(
      label: label,
      title: AppLocalizations.of(context).moreLikeThis,
      items: viewModel.similar,
      titleStyle: _rowTitleStyle(context),
    );
  }

  _SectionSpec? _reviewsSpec(BuildContext context, String label) {
    final reviews = viewModel.reviews;
    if (reviews.isEmpty || !_visibility.shows(DetailSection.reviews)) {
      return null;
    }
    final node = _sectionFocusNode(label);
    return _SectionSpec(
      focusNode: node,
      build: (links) => HorizontalScrollSection(
        title: AppLocalizations.of(context).reviews,
        titleStyle: _rowTitleStyle(context),
        builder: (_, ctrl) => DetailReviewsRow(
          reviews: reviews,
          scrollController: _trackSectionScrollController(node, ctrl),
          firstItemFocusNode: node,
          onItemKeyEvent: _sectionRowHandler(node, links, reviews.length),
        ),
      ),
    );
  }

  /// The Next Up card on a series and the Next Episode card on an episode.
  _SectionSpec? _nextUpSpec(
    BuildContext context, {
    required AggregatedItem? episode,
    required String title,
    required FocusNode node,
    bool replacePage = false,
  }) {
    if (episode == null || !_visibility.shows(DetailSection.upNext)) {
      return null;
    }
    return _SectionSpec(
      focusNode: node,
      build: (links) => HorizontalScrollSection(
        title: title,
        titleStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
          color: AppColorScheme.onSurface,
          fontWeight: FontWeight.bold,
          shadows: _textShadows,
          fontSize: _isCompact(context) ? 17 : null,
        ),
        showControls: false,
        builder: (_, _) => Padding(
          padding: const EdgeInsets.only(top: _kDetailRowTopInset),
          child: DetailNextUpCard(
            episode: episode,
            imageApi: viewModel.imageApi,
            contextSeasonId: viewModel.effectiveSeasonId,
            replacePage: replacePage,
            focusNode: node,
            onKeyEvent: (event) {
              if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
                return KeyEventResult.ignored;
              }
              if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
                if (event is KeyDownEvent) {
                  _tryFocusSidebar();
                  return KeyEventResult.handled;
                }
                return KeyEventResult.ignored;
              }
              if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
                return KeyEventResult.handled;
              }
              if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
                return _requestSectionFocus(links.up);
              }
              if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
                if (links.endsChain) return KeyEventResult.handled;
                return _requestSectionFocus(links.down);
              }
              return KeyEventResult.ignored;
            },
          ),
        ),
      ),
    );
  }

  List<Widget> _buildMovieContent(BuildContext context, AggregatedItem item) {
    final actionButtonsFocusNode =
        widget.initialFocusNode ?? _sectionFocusNode('detailActionButtons');
    final showMissing = prefs.get(
      UserPreferences.seerrShowMissingCollectionItems,
    );
    final collections = [
      if (_visibility.shows(DetailSection.collections))
        for (final collection in viewModel.parentCollections)
          collection,
    ];

    final specs = <_SectionSpec>[
      ?_metadataSpec(item, 'detailMovieMetadata'),
      ..._chapterAndExtraSpecs(context, item),
      ?_castSpec(context, 'detailMovieCast'),
      for (final collection in collections)
        _itemRowSpec(
          label: 'detailMovieCollection:${collection.id}',
          title: collection.name,
          items: [
            collection.boxSetItem,
            ...(showMissing ? collection.itemsWithMissing : collection.items),
          ],
        ),
      ?_similarSpec(context, 'detailMovieSimilar'),
      ?_reviewsSpec(context, 'detailMovieReviews'),
      ..._seerrSpecs(context),
    ];

    return [
      DetailActionButtons(
        viewModel: viewModel,
        itemId: viewModel.item?.id,
        selectedMediaSourceId: selectedMediaSourceId,
        onSelectedMediaSourceChanged: onSelectedMediaSourceChanged,
        tvPlayFocusNode: actionButtonsFocusNode,
        upTarget: _headerOverviewFocusNode(item),
        onRequestFocus: _requestSectionFocus,
        downTarget: _stopsOf(specs).firstOrNull,
        autoPlay: widget.autoPlay,
      ),
      ..._composeSections(specs, head: actionButtonsFocusNode),
      const SizedBox(height: 48),
    ];
  }

  void Function(int seasonNumber)? _seerrSeasonTap() {
    final seerr = viewModel.seerr;
    if (!viewModel.isSeerrOnly || seerr == null) return null;
    return (seasonNumber) => showSeerrRequestDialog(
      context: context,
      vm: seerr,
      is4k: false,
      qualityToggle: true,
      season: seasonNumber > 0 ? seasonNumber : null,
    );
  }

  /// The Seerr side of a title, as rows under the library ones: what it is
  /// filed under, the facts behind it, and what it leads to.
  List<_SectionSpec> _seerrSpecs(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = seerrItemTabState(viewModel);
    final pieces = SeerrDetailPieces.resolve(state, _visibility, l10n);
    if (state == null || !pieces.hasAny) return const [];

    final titleStyle = _rowTitleStyle(context);
    final seerrLabel = GetIt.instance<SeerrPreferences>().labelOrDefault(
      l10n.seerr,
    );
    final chipsNode = _sectionFocusNode('detailSeerrChips');
    final bannerNode = _sectionFocusNode('detailSeerrCollection');

    _SectionSpec row(
      String title,
      List<SeerrDiscoverItem> items,
      FocusNode node,
    ) {
      return _SectionSpec(
        focusNode: node,
        build: (links) => HorizontalScrollSection(
          title: '$seerrLabel · $title',
          titleStyle: titleStyle,
          builder: (_, ctrl) => SeerrAppearancesRow(
            items: items,
            prefs: prefs,
            firstFocusNode: node,
            scrollController: ctrl,
            onItemKeyEvent: _sectionRowHandler(node, links, items.length),
          ),
        ),
      );
    }

    return [
      if (pieces.chips)
        _SectionSpec(
          focusNode: chipsNode,
          build: (links) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(seerrLabel, style: titleStyle),
              const SizedBox(height: 12),
              SeerrItemChips(
                state: state,
                firstFocusNode: chipsNode,
                onNavigateUp: links.up?.requestFocus,
                onNavigateDown: links.down?.requestFocus,
              ),
            ],
          ),
        ),
      if (pieces.stats)
        _SectionSpec(gap: 24, build: (_) => SeerrStatsCard(state: state)),
      if (pieces.streaming)
        _SectionSpec(
          gap: 24,
          build: (_) => SeerrStreamingRow(providers: state.streamingProviders),
        ),
      if (pieces.recommendations)
        row(
          l10n.recommendations,
          state.recommendations,
          _sectionFocusNode('detailSeerrRecommendations'),
        ),
      if (pieces.similar)
        row(
          l10n.similar,
          pieces.similarItems,
          _sectionFocusNode('detailSeerrSimilar'),
        ),
      if (pieces.collection)
        _SectionSpec(
          focusNode: bannerNode,
          gap: 24,
          build: (links) => SeerrCollectionBanner(
            collection: state.movie!.collection!,
            focusNode: bannerNode,
            onNavigateUp: links.up?.requestFocus,
          ),
        ),
    ];
  }

  List<Widget> _buildSeriesContent(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    final actionButtonsFocusNode =
        widget.initialFocusNode ?? _sectionFocusNode('detailActionButtons');
    final seasonsFocusNode = _sectionFocusNode('detailSeriesSeasons');
    final showMissing = prefs.get(
      UserPreferences.seerrShowMissingCollectionItems,
    );
    final collections = [
      if (_visibility.shows(DetailSection.collections))
        for (final collection in viewModel.parentCollections)
          collection,
    ];

    final specs = <_SectionSpec>[
      ?_metadataSpec(item, 'detailSeriesMetadata'),
      ?_nextUpSpec(
        context,
        episode: viewModel.nextUp,
        title: l10n.nextUp,
        node: _seriesNextUpFocusNode,
      ),
      if (viewModel.seasons.isNotEmpty)
        _SectionSpec(
          focusNode: seasonsFocusNode,
          build: (links) => HorizontalScrollSection(
            title: l10n.seasons,
            titleStyle: _rowTitleStyle(context),
            builder: (_, ctrl) => DetailSeasonsRow(
              seasons: viewModel.seasons,
              seerrSeasonStatus: seerrItemSeasonStatus(viewModel),
              onSeasonTap: _seerrSeasonTap(),
              imageApi: viewModel.imageApi,
              prefs: prefs,
              onItemLongPress: _showItemContextMenu,
              scrollController: _trackSectionScrollController(
                seasonsFocusNode,
                ctrl,
              ),
              firstItemFocusNode: seasonsFocusNode,
              onItemKeyEvent: _sectionRowHandler(
                seasonsFocusNode,
                links,
                viewModel.seasons.length,
              ),
            ),
          ),
        ),
      ?_castSpec(context, 'detailSeriesCast'),
      for (final collection in collections)
        _itemRowSpec(
          label: 'detailSeriesCollection:${collection.id}',
          title: collection.name,
          items: [
            collection.boxSetItem,
            ...(showMissing ? collection.itemsWithMissing : collection.items),
          ],
        ),
      ?_similarSpec(context, 'detailSeriesSimilar'),
      ?_reviewsSpec(context, 'detailSeriesReviews'),
      ..._chapterAndExtraSpecs(context, item),
      ..._seerrSpecs(context),
    ];

    return [
      DetailActionButtons(
        viewModel: viewModel,
        itemId: viewModel.item?.id,
        selectedMediaSourceId: selectedMediaSourceId,
        onSelectedMediaSourceChanged: onSelectedMediaSourceChanged,
        tvPlayFocusNode: actionButtonsFocusNode,
        upTarget: _headerOverviewFocusNode(item),
        onRequestFocus: _requestSectionFocus,
        downTarget: _stopsOf(specs).firstOrNull,
        autoPlay: widget.autoPlay,
      ),
      ..._composeSections(specs, head: actionButtonsFocusNode),
      const SizedBox(height: 48),
    ];
  }

  List<Widget> _buildSeasonContent(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    return [
      DetailActionButtons(
        viewModel: viewModel,
        itemId: viewModel.item?.id,
        selectedMediaSourceId: selectedMediaSourceId,
        onSelectedMediaSourceChanged: onSelectedMediaSourceChanged,
        tvPlayFocusNode: _sectionFocusNode('detailActionButtons'),
        upTarget: _headerOverviewFocusNode(item),
        onRequestFocus: _requestSectionFocus,
        autoPlay: widget.autoPlay,
      ),
      if (viewModel.episodes.isNotEmpty) ...[
        const SizedBox(height: 32),
        _SectionHeader(title: l10n.episodes),
        const SizedBox(height: 12),
        ...viewModel.episodes.map(
          (ep) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: DetailEpisodeCard(
              episode: ep,
              imageApi: viewModel.imageApi,
              onChanged: () => viewModel.load(),
              isActive: viewModel.nextUp?.id == ep.id,
              contextSeasonId: item.id,
            ),
          ),
        ),
      ],
      // The episode list above is a column of cards rather than one row, so
      // this page moves by the geometry of what is on screen instead of a
      // chain of sections.
      for (final spec in _chapterAndExtraSpecs(context, item)) ...[
        SizedBox(height: spec.gap),
        spec.build(_SectionLinks.unwired),
      ],
      const SizedBox(height: 48),
    ];
  }

  List<Widget> _buildEpisodeContent(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    final actionButtonsFocusNode =
        widget.initialFocusNode ?? _sectionFocusNode('detailActionButtons');
    final episodesFocusNode = _sectionFocusNode('detailEpisodeSeasonEpisodes');
    final currentEpisodeIndex = viewModel.episodes.indexWhere(
      (ep) => ep.id == item.id,
    );
    final nextEpisode =
        (currentEpisodeIndex >= 0 &&
            currentEpisodeIndex < viewModel.episodes.length - 1)
        ? viewModel.episodes[currentEpisodeIndex + 1]
        : null;

    // The season row starts on this episode, both where it rests and where
    // focus lands coming down into it.
    final startIndex = currentEpisodeIndex < 0 ? 0 : currentEpisodeIndex;
    _sectionRestOffsets[episodesFocusNode] =
        startIndex * _EpisodesRow.strideFor(context);
    if (startIndex > 0 && _episodesRowPlacedFor != item.id) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        // Until the row is built there's nothing to move, so a later build
        // tries again.
        if (mounted && _resetSectionHorizontalOffset(episodesFocusNode)) {
          _episodesRowPlacedFor = item.id;
        }
      });
    }

    final specs = <_SectionSpec>[
      ?_metadataSpec(item, 'detailEpisodeMetadata'),
      ..._chapterAndExtraSpecs(context, item),
      ?_nextUpSpec(
        context,
        episode: nextEpisode,
        title: l10n.nextEpisode,
        node: _nextEpisodeFocusNode,
        replacePage: true,
      ),
      if (viewModel.episodes.isNotEmpty &&
          _visibility.shows(DetailSection.moreEpisodes))
        _SectionSpec(
          focusNode: episodesFocusNode,
          build: (links) => HorizontalScrollSection(
            title: l10n.moreFromThisSeason,
            titleStyle: _rowTitleStyle(context),
            builder: (_, ctrl) => _EpisodesRow(
              episodes: viewModel.episodes,
              currentEpisodeId: item.id,
              imageApi: viewModel.imageApi,
              onChanged: () => viewModel.load(),
              contextSeasonId: viewModel.effectiveSeasonId,
              scrollController: _trackSectionScrollController(
                episodesFocusNode,
                ctrl,
              ),
              firstItemFocusNode: episodesFocusNode,
              focusIndex: startIndex,
              onItemKeyEvent: _sectionRowHandler(
                episodesFocusNode,
                links,
                viewModel.episodes.length,
              ),
            ),
          ),
        ),
      ?_castSpec(context, 'detailEpisodeCast'),
      ?_similarSpec(context, 'detailEpisodeSimilar'),
    ];

    return [
      DetailActionButtons(
        viewModel: viewModel,
        itemId: viewModel.item?.id,
        selectedMediaSourceId: selectedMediaSourceId,
        onSelectedMediaSourceChanged: onSelectedMediaSourceChanged,
        tvPlayFocusNode: actionButtonsFocusNode,
        upTarget: _headerOverviewFocusNode(item),
        onRequestFocus: _requestSectionFocus,
        downTarget: _stopsOf(specs).firstOrNull,
        autoPlay: widget.autoPlay,
      ),
      ..._composeSections(specs, head: actionButtonsFocusNode),
      const SizedBox(height: 48),
    ];
  }

  Future<void> _playFromChapter(
    BuildContext context,
    AggregatedItem item,
    Duration startPosition,
    String? mediaSourceId,
  ) async {
    final manager = GetIt.instance<PlaybackManager>();
    await launchPlayerWhilePreparing(
      context,
      manager: manager,
      destination: Destinations.videoPlayer,
      startPlayback: (launchSession) async {
        final forceTranscode = await shouldForceTranscodeForDolbyVisionQueue(
          context,
          [item],
          mediaSourceId: mediaSourceId,
        );
        if (!context.mounted) return false;
        return _runWithDolbyVisionStartupFallbackPrompt(
          context,
          manager,
          () => runPlaybackStart(
            launchSession,
            () => manager.playItems(
              [item],
              startPosition: startPosition,
              mediaSourceId: mediaSourceId,
              pinMediaSource: _isPickedVersion(widget.viewModel, mediaSourceId),
              enableDirectPlay: !forceTranscode,
              enableDirectStream: !forceTranscode,
            ),
          ),
        );
      },
    );
  }

  List<_SectionSpec> _chapterAndExtraSpecs(
    BuildContext context,
    AggregatedItem item,
  ) {
    final l10n = AppLocalizations.of(context);
    final specs = <_SectionSpec>[];

    if (item.chapters.isNotEmpty && _visibility.shows(DetailSection.chapters)) {
      final node = _firstChapterFocusNode;
      specs.add(
        _SectionSpec(
          focusNode: node,
          build: (links) => HorizontalScrollSection(
            title: l10n.chapters,
            builder: (_, ctrl) => DetailChaptersRow(
              item: item,
              imageApi: viewModel.imageApi,
              onPlayFromChapter: (position) => unawaited(
                _playFromChapter(
                  context,
                  item,
                  position,
                  selectedMediaSourceId,
                ),
              ),
              scrollController: _trackSectionScrollController(node, ctrl),
              firstItemFocusNode: node,
              onItemKeyEvent: _sectionRowHandler(
                node,
                links,
                item.chapters.length,
              ),
            ),
          ),
        ),
      );
    }

    if (!_visibility.shows(DetailSection.extras)) return specs;

    final groupedFeatures = <String, List<AggregatedItem>>{};
    for (final f in viewModel.features) {
      final cat = getExtraCategory(f);
      groupedFeatures.putIfAbsent(cat, () => []).add(f);
    }
    for (final cat in extraCategoriesOrder) {
      final items = groupedFeatures[cat];
      if (items == null || items.isEmpty) continue;
      final node = _featureFocusNodeFor(cat);
      specs.add(
        _SectionSpec(
          focusNode: node,
          build: (links) => HorizontalScrollSection(
            title: getExtraCategoryLabel(cat, l10n),
            builder: (_, ctrl) => DetailFeaturesRow(
              items: items,
              imageApi: viewModel.imageApi,
              prefs: prefs,
              onItemLongPress: _showItemContextMenu,
              scrollController: _trackSectionScrollController(node, ctrl),
              firstItemFocusNode: node,
              onItemKeyEvent: _sectionRowHandler(node, links, items.length),
            ),
          ),
        ),
      );
    }
    return specs;
  }

  List<Widget> _buildPersonContent(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    final sortOpt = widget.prefs.get(UserPreferences.personPageSortOption);
    final groupOpt = widget.prefs.get(UserPreferences.personPageGroupItems);

    List<AggregatedItem> sortJellyfinItems(List<AggregatedItem> list) =>
        sortJellyfinFilmography(list, sortOpt);

    List<SeerrDiscoverItem> groupSeerrItems(
      List<SeerrDiscoverItem> list,
      bool isCrew,
    ) =>
        groupOpt ? groupSeerrCredits(list, isCrew: isCrew) : list;

    List<SeerrDiscoverItem> sortSeerrItems(List<SeerrDiscoverItem> list) =>
        sortSeerrCredits(list, sortOpt);

    final movies = sortJellyfinItems(viewModel.filmographyMovies);
    final series = sortJellyfinItems(viewModel.filmographySeries);
    final musicVideos = _visibility.shows(DetailSection.musicVideos)
        ? sortJellyfinItems(viewModel.filmographyMusicVideos)
        : const <AggregatedItem>[];
    final useSplit = _useDesktopDetailLayout(context);

    final canFavorite = viewModel.supportsPersonFavorites;
    final favoriteFocusNode =
        initialFocusNode ?? _sectionFocusNode('detailPersonFavorite');
    // With no heart, Display takes over its focus.
    final displayFocusNode = canFavorite
        ? _sectionFocusNode('detailPersonDisplayButton')
        : favoriteFocusNode;
    final bioFocusNode = _sectionFocusNode('detailPersonBio');
    final firstFocus = bioFocusNode;
    final hasBio =
        item.overview != null &&
        item.overview!.isNotEmpty &&
        _visibility.shows(DetailSection.biography);

    final hasSeerrButton =
        item.tmdbId != null &&
        item.tmdbId!.isNotEmpty &&
        GetIt.instance<PluginSyncService>().seerrAvailable;
    final seerrFocusNode = hasSeerrButton
        ? _sectionFocusNode('detailPersonSeerrButton')
        : null;

    final guestAppearances = _visibility.shows(DetailSection.guestAppearances)
        ? sortJellyfinItems(
            viewModel.filmographyEpisodes.where((episode) {
              final sId = episode.seriesId;
              if (sId == null || sId.isEmpty) return true;
              final isMainCastOfSeries = series.any((s) => s.id == sId);
              return !isMainCastOfSeries;
            }).toList(),
          )
        : const <AggregatedItem>[];

    final rawCrew = _visibility.shows(DetailSection.seerrPersonCrew)
        ? _seerrCrewCredits
        : null;
    final seerrCrewCredits = rawCrew != null
        ? sortSeerrItems(groupSeerrItems(rawCrew, true))
        : const <SeerrDiscoverItem>[];

    final rawAppearances =
        _visibility.shows(DetailSection.seerrPersonAppearances)
        ? _seerrAppearances
        : null;
    final seerrAppearances = rawAppearances != null
        ? sortSeerrItems(groupSeerrItems(rawAppearances, false))
        : const <SeerrDiscoverItem>[];
    final seerrLabel = GetIt.instance<SeerrPreferences>().labelOrDefault(
      l10n.seerr,
    );

    _SectionSpec filmographyRow(
      String label,
      String title,
      List<AggregatedItem> items,
    ) {
      final node = _sectionFocusNode(label);
      return _SectionSpec(
        focusNode: node,
        build: (links) => HorizontalScrollSection(
          title: title,
          builder: (_, ctrl) => FilmographyRow(
            items: items,
            imageApi: viewModel.imageApi,
            prefs: prefs,
            onItemLongPress: _showItemContextMenu,
            scrollController: _trackSectionScrollController(node, ctrl),
            firstFocusNode: node,
            onItemKeyEvent: _sectionRowHandler(node, links, items.length),
          ),
        ),
      );
    }

    final seerrCrewCreditsFocusNode = _sectionFocusNode(
      'detailPersonSeerrCrewCredits',
    );
    final seerrAppearancesFocusNode = _sectionFocusNode(
      'detailPersonSeerrAppearances',
    );
    final specs = <_SectionSpec>[
      if (movies.isNotEmpty)
        filmographyRow('detailPersonMovies', l10n.movies, movies),
      if (series.isNotEmpty)
        filmographyRow('detailPersonSeries', l10n.series, series),
      if (guestAppearances.isNotEmpty)
        filmographyRow(
          'detailPersonGuestAppearances',
          l10n.guestAppearances,
          guestAppearances,
        ),
      if (musicVideos.isNotEmpty)
        filmographyRow(
          'detailPersonMusicVideos',
          l10n.musicVideos,
          musicVideos,
        ),
      if (seerrCrewCredits.isNotEmpty)
        _SectionSpec(
          focusNode: seerrCrewCreditsFocusNode,
          build: (links) => HorizontalScrollSection(
            title: seerrBrand(l10n.crewContributionsSeerr),
            builder: (_, ctrl) => SeerrCrewCreditsRow(
              items: seerrCrewCredits,
              prefs: prefs,
              scrollController: _trackSectionScrollController(
                seerrCrewCreditsFocusNode,
                ctrl,
              ),
              firstFocusNode: seerrCrewCreditsFocusNode,
              onItemKeyEvent: _sectionRowHandler(
                seerrCrewCreditsFocusNode,
                links,
                seerrCrewCredits.length,
              ),
            ),
          ),
        ),
      if (seerrAppearances.isNotEmpty)
        _SectionSpec(
          focusNode: seerrAppearancesFocusNode,
          build: (links) => HorizontalScrollSection(
            title: seerrBrand(l10n.appearancesSeerr),
            builder: (_, ctrl) => SeerrAppearancesRow(
              items: seerrAppearances,
              prefs: prefs,
              scrollController: _trackSectionScrollController(
                seerrAppearancesFocusNode,
                ctrl,
              ),
              firstFocusNode: seerrAppearancesFocusNode,
              onItemKeyEvent: _sectionRowHandler(
                seerrAppearancesFocusNode,
                links,
                seerrAppearances.length,
              ),
            ),
          ),
        ),
    ];
    final firstRowFocusNode = _stopsOf(specs).firstOrNull;
    void focusFirstRow() => _requestSectionFocus(firstRowFocusNode);

    return [
      if (!useSplit) ...[
        PersonHeader(
          item: item,
          imageApi: viewModel.imageApi,
          showBirthplace: _visibility.shows(DetailSection.birthplace),
        ),
        const SizedBox(height: 12),
      ],
      if (hasBio) ...[
        const SizedBox(height: 24),
        ExpandableBiography(
          text: item.overview!,
          toggleFocusNode: firstFocus,
          upTarget: null,
          onArrowUp: _tryFocusNavbar,
          onArrowDown: () {
            _requestSectionFocus(favoriteFocusNode);
          },
          onArrowLeft: () {
            _tryFocusSidebar();
          },
          onCollapse: () => setState(() {}),
        ),
      ],
      const SizedBox(height: 24),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: useSplit
              ? MainAxisAlignment.start
              : MainAxisAlignment.center,
          children: [
            if (canFavorite) ...[
              _DetailActionButton(
                label: item.isFavorite ? l10n.favorited : l10n.favorite,
                icon: Icons.favorite,
                onPressed: viewModel.toggleFavorite,
                isActive: item.isFavorite,
                activeColor: const Color(0xFFFF4757),
                focusNode: favoriteFocusNode,
                suppressAutoScrollToTop: true,
                onArrowUp: () {
                  if (hasBio && firstFocus.canRequestFocus) {
                    _requestSectionFocus(firstFocus);
                  } else {
                    _tryFocusNavbar();
                  }
                },
                onArrowDown: focusFirstRow,
                onArrowRight: () {
                  _requestSectionFocus(displayFocusNode);
                },
                onArrowLeft: () {
                  _tryFocusSidebar();
                },
              ),
              const SizedBox(width: 16),
            ],
            _DetailActionButton(
              label: l10n.display,
              icon: Icons.tune,
              onPressed: () => _showDisplaySettingsDialog(context),
              isActive: false,
              focusNode: displayFocusNode,
              suppressAutoScrollToTop: true,
              onArrowUp: () {
                if (hasBio && firstFocus.canRequestFocus) {
                  _requestSectionFocus(firstFocus);
                } else {
                  _tryFocusNavbar();
                }
              },
              onArrowDown: focusFirstRow,
              onArrowLeft: () {
                if (canFavorite) {
                  _requestSectionFocus(favoriteFocusNode);
                } else {
                  _tryFocusSidebar();
                }
              },
              onArrowRight: hasSeerrButton
                  ? () {
                      _requestSectionFocus(seerrFocusNode);
                    }
                  : () {},
            ),
            if (hasSeerrButton) ...[
              const SizedBox(width: 16),
              _DetailActionButton(
                label: seerrLabel,
                iconBuilder: (size, color) =>
                    SeerrIcon(size: size, color: color),
                onPressed: () {
                  _openRequestsForPerson(context, item);
                },
                isActive: false,
                focusNode: seerrFocusNode,
                suppressAutoScrollToTop: true,
                onArrowUp: () {
                  if (hasBio && firstFocus.canRequestFocus) {
                    _requestSectionFocus(firstFocus);
                  } else {
                    _tryFocusNavbar();
                  }
                },
                onArrowDown: focusFirstRow,
                onArrowLeft: () {
                  _requestSectionFocus(displayFocusNode);
                },
                onArrowRight: () {},
              ),
            ],
          ],
        ),
      ),
      // The split layout keeps the links in its profile panel.
      if (!useSplit)
        PersonLinksRow(
          item: item,
          accounts: viewModel.personAccounts,
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
        ),
      ..._composeSections(specs, head: favoriteFocusNode),
      const SizedBox(height: 48),
    ];
  }

  void _showDisplaySettingsDialog(BuildContext context) {
    showFocusRestoringDialog(
      context: context,
      useRootNavigator: false,
      builder: (_) => _PersonDisplaySettingsDialog(prefs: widget.prefs),
    );
  }

  List<Widget> _buildArtistContent(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    final hasOverview = item.overview != null && item.overview!.isNotEmpty;
    final overviewFocusNode = hasOverview
        ? _sectionFocusNode('detailArtistOverview')
        : null;
    final albumsFocusNode = _sectionFocusNode('detailArtistAlbums');

    final specs = <_SectionSpec>[
      if (viewModel.albums.isNotEmpty)
        _SectionSpec(
          focusNode: albumsFocusNode,
          build: (links) => HorizontalScrollSection(
            title: l10n.discography,
            builder: (_, ctrl) => _AlbumsRow(
              albums: viewModel.albums,
              imageApi: viewModel.imageApi,
              prefs: prefs,
              onItemLongPress: _showItemContextMenu,
              scrollController: _trackSectionScrollController(
                albumsFocusNode,
                ctrl,
              ),
              firstItemFocusNode: albumsFocusNode,
              onItemKeyEvent: _sectionRowHandler(
                albumsFocusNode,
                links,
                viewModel.albums.length,
              ),
            ),
          ),
        ),
      if (viewModel.similar.isNotEmpty &&
          _visibility.shows(DetailSection.moreLikeThis))
        _itemRowSpec(
          label: 'detailArtistSimilar',
          title: l10n.similarArtists,
          items: viewModel.similar,
        ),
    ];
    final firstRowFocusNode = _stopsOf(specs).firstOrNull;

    return [
      _ArtistHeader(item: item, imageApi: viewModel.imageApi),
      const SizedBox(height: 16),
      _AlbumActions(
        item: item,
        tracks: viewModel.tracks,
        playFocusNode: widget.initialFocusNode,
        showAddToPlaylist: false,
        onPlayDown: () {
          _requestSectionFocus(overviewFocusNode ?? firstRowFocusNode);
        },
      ),
      if (hasOverview) ...[
        const SizedBox(height: 24),
        _OverviewText(
          text: item.overview!,
          focusNode: overviewFocusNode,
          onArrowUp: () => _requestSectionFocus(widget.initialFocusNode),
          onArrowDown: firstRowFocusNode != null
              ? () => _requestSectionFocus(firstRowFocusNode)
              : null,
          onArrowLeft: () => _tryFocusSidebar(),
          onCollapse: () => setState(() {}),
        ),
      ],
      ..._composeSections(
        specs,
        head: overviewFocusNode ?? widget.initialFocusNode,
      ),
      const SizedBox(height: 48),
    ];
  }

  List<Widget> _buildAlbumContent(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    final isAudiobook = _isAudiobookCollectionItem(item);
    final isPlaylist = item.type == 'Playlist';
    final canManagePlaylistTracks =
        isPlaylist && viewModel.canManagePlaylistTracks;
    final canDeleteItem = item.canDelete;
    final canDeleteDownloaded =
        !PlatformDetection.isTV &&
        (item.type == 'MusicAlbum' || item.type == 'AudioBook');
    final availableMediaTypes = isPlaylist
        ? viewModel.tracks
            .map((t) => t.type)
            .whereType<String>()
            .toSet()
            .toList()
        : const <String>[];

    final displayedTracks = isPlaylist
        ? sortAndFilterPlaylistTracks(
            tracks: viewModel.tracks,
            sortBy: _playlistSortBy,
            sortDirection: _playlistSortDirection,
            playedFilter: _playlistPlayedFilter,
            favoriteOnly: _playlistFavoriteFilter,
            mediaTypeFilter: _playlistMediaTypeFilter,
            randomSeed: _playlistRandomSeed,
          )
        : viewModel.tracks;

    final canDownloadAll =
        userCanDownload() &&
        (item.type == 'MusicAlbum' ||
            item.type == 'AudioBook' ||
            (item.type == 'Playlist' &&
                displayedTracks.isNotEmpty &&
                displayedTracks.every(_isAudioItem)));

    final isDefaultPlaylistOrder =
        _playlistSortBy == LibrarySortBy.playlistOrder &&
        _playlistSortDirection == SortDirection.ascending &&
        _playlistPlayedFilter == PlayedStatusFilter.all &&
        !_playlistFavoriteFilter &&
        (_playlistMediaTypeFilter == null || _playlistMediaTypeFilter == 'all');

    return [
      _AlbumHeader(
        item: item,
        imageApi: viewModel.imageApi,
        isAudiobook: isAudiobook,
        onRenameRequested: isPlaylist
            ? () => _showRenamePlaylistDialog(context, item)
            : null,
      ),
      const SizedBox(height: 16),
      _AlbumActions(
        item: item,
        tracks: displayedTracks,
        playFocusNode: _albumPlayButtonNode,
        // Do not steal focus onto the media page when a settings panel is open
        // over the details and rebuilds it (detail style or theme change).
        autofocusPlay:
            !PlatformDetection.useMobileUi && !SettingsPanel.isOpenNotifier.value,
        onPlayDown: () {
          if (isPlaylist) {
            if (_playlistSortFocusNode.context?.mounted == true) {
              _playlistSortFocusNode.requestFocus();
              return;
            }
          }
          if (displayedTracks.isNotEmpty) {
            final first = displayedTracks.first;
            final rawId = first.rawData['PlaylistItemId']?.toString();
            final firstId = (rawId != null && rawId.isNotEmpty)
                ? rawId
                : first.id;
            final node = _getTrackFocusNode(firstId);
            if (node.context?.mounted == true) {
              node.requestFocus();
            }
          }
        },
        showAddToPlaylist: !isPlaylist,
        onDownloadAll: canDownloadAll
            ? () => _downloadTrackList(
                context,
                item.name,
                displayedTracks,
                itemLabel: isAudiobook ? 'chapters' : 'tracks',
              )
            : null,
        onDeleteDownloaded: canDeleteDownloaded
            ? () => _confirmDeleteDownloadedAlbum(context, item.name)
            : null,
        onDeletePlaylist: canDeleteItem
            ? () => _confirmDeleteServerItem(context, item)
            : null,
      ),
      if (viewModel.tracks.isNotEmpty) ...[
        const SizedBox(height: 24),
        _SectionHeader(
          title: isPlaylist
              ? l10n.playlist
              : (isAudiobook ? l10n.tableOfContents : l10n.tracklist),
        ),
        if (isPlaylist) ...[
          const SizedBox(height: 10),
          PlaylistSortFilterBar(
            sortBy: _playlistSortBy,
            sortDirection: _playlistSortDirection,
            onSortChanged: (pair) {
              setState(() {
                _playlistSortBy = pair.$1;
                _playlistSortDirection = pair.$2;
                if (pair.$1 == LibrarySortBy.random) {
                  _playlistRandomSeed = DateTime.now().millisecondsSinceEpoch;
                }
              });
            },
            playedFilter: _playlistPlayedFilter,
            favoriteOnly: _playlistFavoriteFilter,
            mediaTypeFilter: _playlistMediaTypeFilter,
            availableMediaTypes: availableMediaTypes,
            onFilterChanged: (played, fav, mediaType) {
              setState(() {
                _playlistPlayedFilter = played;
                _playlistFavoriteFilter = fav;
                _playlistMediaTypeFilter = mediaType;
              });
            },
            onReset: () {
              setState(() {
                _playlistSortBy = LibrarySortBy.playlistOrder;
                _playlistSortDirection = SortDirection.ascending;
                _playlistPlayedFilter = PlayedStatusFilter.all;
                _playlistFavoriteFilter = false;
                _playlistMediaTypeFilter = null;
                _playlistRandomSeed = null;
              });
            },
            totalCount: viewModel.tracks.length,
            filteredCount: displayedTracks.length,
            sortFocusNode: _playlistSortFocusNode,
            filterFocusNode: _playlistFilterFocusNode,
            onSortArrowUp: () {
              final targetNode = _albumPlayButtonNode;
              if (targetNode.canRequestFocus) targetNode.requestFocus();
            },
            onSortArrowDown: () {
              if (displayedTracks.isNotEmpty) {
                final first = displayedTracks.first;
                final rawId = first.rawData['PlaylistItemId']?.toString();
                final firstId = (rawId != null && rawId.isNotEmpty)
                    ? rawId
                    : first.id;
                final node = _getTrackFocusNode(firstId);
                if (node.context?.mounted == true) node.requestFocus();
              } else if (_playlistClearFiltersFocusNode.context?.mounted == true) {
                _playlistClearFiltersFocusNode.requestFocus();
              }
            },
            onSortArrowLeft: () {
              NavigationLayout.focusNavbarNotifier.value?.call();
            },
            onFilterArrowUp: () {
              final targetNode = _albumPlayButtonNode;
              if (targetNode.canRequestFocus) targetNode.requestFocus();
            },
            onFilterArrowDown: () {
              if (displayedTracks.isNotEmpty) {
                final first = displayedTracks.first;
                final rawId = first.rawData['PlaylistItemId']?.toString();
                final firstId = (rawId != null && rawId.isNotEmpty)
                    ? rawId
                    : first.id;
                final node = _getTrackFocusNode(firstId);
                if (node.context?.mounted == true) node.requestFocus();
              } else if (_playlistClearFiltersFocusNode.context?.mounted == true) {
                _playlistClearFiltersFocusNode.requestFocus();
              }
            },
          ),
        ],
        if (displayedTracks.isEmpty) ...[
          const SizedBox(height: 24),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.filter_list_off_rounded,
                  size: 40,
                  color: Colors.white38,
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.playlistNoMatchingTracks,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white54,
                      ),
                ),
                const SizedBox(height: 12),
                Focus(
                  onKeyEvent: (node, event) {
                    if (event is KeyDownEvent) {
                      if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
                        if (_playlistSortFocusNode.context?.mounted == true) {
                          _playlistSortFocusNode.requestFocus();
                          return KeyEventResult.handled;
                        }
                      }
                      if (isActivateKey(event)) {
                        setState(() {
                          _playlistPlayedFilter = PlayedStatusFilter.all;
                          _playlistFavoriteFilter = false;
                          _playlistMediaTypeFilter = null;
                        });
                        if (_playlistSortFocusNode.context?.mounted == true) {
                          _playlistSortFocusNode.requestFocus();
                        }
                        return KeyEventResult.handled;
                      }
                    }
                    return KeyEventResult.ignored;
                  },
                  child: AnimatedBuilder(
                    animation: _playlistClearFiltersFocusNode,
                    builder: (context, _) {
                      final isFocused = _playlistClearFiltersFocusNode.hasFocus;
                      return TextButton(
                        focusNode: _playlistClearFiltersFocusNode,
                        style: TextButton.styleFrom(
                          side: isFocused
                              ? BorderSide(color: AppColorScheme.accent, width: 2)
                              : null,
                          backgroundColor: isFocused
                              ? AppColorScheme.accent.withValues(alpha: 0.15)
                              : null,
                        ),
                        onPressed: () {
                          setState(() {
                            _playlistPlayedFilter = PlayedStatusFilter.all;
                            _playlistFavoriteFilter = false;
                            _playlistMediaTypeFilter = null;
                          });
                          if (_playlistSortFocusNode.context?.mounted == true) {
                            _playlistSortFocusNode.requestFocus();
                          }
                        },
                        child: Text(l10n.clearFilters),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ] else ...[
          const SizedBox(height: 12),
          DetailTrackList(
            tracks: displayedTracks,
            getFocusNode: _getTrackFocusNode,
            onFirstTrackUp: () {
              if (isPlaylist) {
                if (_playlistSortFocusNode.context?.mounted == true) {
                  _playlistSortFocusNode.requestFocus();
                  return;
                }
              }
              final targetNode = _albumPlayButtonNode;
              if (!targetNode.canRequestFocus) return;
              targetNode.requestFocus();
            },
            onTrackFocused: onBackdropItemFocused,
            isAudiobook: isAudiobook,
            groupByDisc: item.type == 'MusicAlbum',
            reorderable: canManagePlaylistTracks && isDefaultPlaylistOrder,
            isPlaylist: isPlaylist,
            imageApi: viewModel.imageApi,
            onPlayTrack: (index) {
              final manager = GetIt.instance<PlaybackManager>();
              unawaited(() async {
                final isAudio = displayedTracks.every(_isAudioItem);
                await launchPlayerWhilePreparing(
                  context,
                  manager: manager,
                  destination: isAudio
                      ? Destinations.audioPlayer
                      : Destinations.videoPlayer,
                  startPlayback: (launchSession) async {
                    await runPlaybackStart(
                      launchSession,
                      () =>
                          manager.playItems(displayedTracks, startIndex: index),
                    );
                    return true;
                  },
                );
              }());
            },
            onReorder: canManagePlaylistTracks && isDefaultPlaylistOrder
                ? (oldIndex, newIndex) {
                    var target = newIndex;
                    if (target > oldIndex) {
                      target -= 1;
                    }
                    viewModel.reorderPlaylistTrack(oldIndex, target);
                  }
                : null,
            onRemoveFromPlaylist: canManagePlaylistTracks
                ? (track) => viewModel.removeTrackFromPlaylist(track)
                : null,
            onMoveUp: canManagePlaylistTracks && isDefaultPlaylistOrder
                ? (index) => viewModel.reorderPlaylistTrack(index, index - 1)
                : null,
            onMoveDown: canManagePlaylistTracks && isDefaultPlaylistOrder
                ? (index) => viewModel.reorderPlaylistTrack(index, index + 1)
                : null,
          ),
        ],
        SizedBox(
          height: PlatformDetection.isTV
              ? MediaQuery.of(context).size.height * 0.2
              : 0,
        ),
      ],
      const SizedBox(height: 48),
    ];
  }

  bool _isAudioItem(AggregatedItem item) {
    final mediaType = item.rawData['MediaType'] as String?;
    return item.type == 'Audio' ||
        item.type == 'AudioBook' ||
        mediaType == 'Audio';
  }

  void _downloadTrackList(
    BuildContext context,
    String title,
    List<AggregatedItem> tracks, {
    String itemLabel = 'items',
  }) {
    final l10n = AppLocalizations.of(context);
    if (tracks.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.noItemsLoaded(itemLabel))));
      return;
    }

    GetIt.instance<DownloadService>().downloadItems(tracks);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.downloadingTitle(title, tracks.length)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _confirmDeleteDownloadedAlbum(
    BuildContext context,
    String title,
  ) async {
    final l10n = AppLocalizations.of(context);
    final tracks = viewModel.tracks.where(_isAudioItem).toList(growable: false);
    if (tracks.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.noTracksLoaded)));
      return;
    }

    final ok = await showFocusRestoringDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog.adaptive(
        backgroundColor: const Color(0xFF171717),
        title: Text(
          l10n.deleteDownloadedAlbum,
          style: const TextStyle(color: Colors.white),
        ),
        content: Text(
          l10n.deleteDownloadedTracksMessage(title),
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          adaptiveDialogAction(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(
              l10n.cancel,
              style: TextStyle(color: Colors.white.withValues(alpha: 0.8)),
            ),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFD32F2F),
            ),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;

    final success = await GetIt.instance<DownloadService>()
        .deleteDownloadedItems(tracks);
    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          success
              ? l10n.downloadedTracksDeleted
              : l10n.downloadedTracksDeleteFailed,
        ),
      ),
    );
  }

  Future<void> _confirmDeleteServerItem(
    BuildContext context,
    AggregatedItem item,
  ) async {
    final l10n = AppLocalizations.of(context);
    final isPlaylist = item.type == 'Playlist';
    final confirmed =
        await _confirmSharedRecordingDelete(context, item) ??
        (context.mounted
            ? await _showDeleteConfirmationDialog(
                context,
                title: isPlaylist ? l10n.deletePlaylist : l10n.deleteItem,
                message: isPlaylist
                    ? l10n.deletePlaylistMessage
                    : l10n.deleteItemMessage,
              )
            : false);
    if (!confirmed) return;

    appRouter.go(Destinations.home);
    _deleteItemInBackground(viewModel, isPlaylist: isPlaylist);
  }

  Future<void> _showRenamePlaylistDialog(
    BuildContext context,
    AggregatedItem item,
  ) async {
    final l10n = AppLocalizations.of(context);
    // The field keeps its own controller, since the rename rebuilds the page
    // while the dialog is still closing.
    var name = item.name;
    final newName = await showFocusRestoringDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog.adaptive(
        backgroundColor: const Color(0xFF171717),
        title: Text(
          l10n.renamePlaylist,
          style: const TextStyle(color: Colors.white),
        ),
        content: TextFormField(
          initialValue: item.name,
          autofocus: true,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(hintText: l10n.playlistName),
          onChanged: (value) => name = value,
          onFieldSubmitted: (_) => Navigator.pop(ctx, name.trim()),
        ),
        actions: [
          adaptiveDialogAction(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              l10n.cancel,
              style: TextStyle(color: Colors.white.withValues(alpha: 0.8)),
            ),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, name.trim()),
            child: Text(l10n.save),
          ),
        ],
      ),
    );
    if (newName == null || newName.isEmpty || newName == item.name) return;
    await viewModel.renamePlaylist(newName);
  }

  void _showItemContextMenu(AggregatedItem item) {
    unawaited(
      showContextMenu(
        context,
        item,
        onChanged: () {
          if (!mounted) return;
          setState(() {});
        },
      ),
    );
  }

  /// The same menu, plus the entry that pulls the card out of this collection.
  void _showBoxSetItemContextMenu(AggregatedItem item) {
    unawaited(
      showContextMenu(
        context,
        item,
        onChanged: () {
          if (!mounted) return;
          setState(() {});
        },
        collectionRemoval: viewModel.canRemoveFromCollection
            ? CollectionRemovalContext(
                collectionName: viewModel.item?.name ?? '',
                remove: viewModel.removeFromCollection,
              )
            : null,
      ),
    );
  }

  List<Widget> _buildBoxSetContent(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    int releaseSort(AggregatedItem a, AggregatedItem b) {
      final aDate =
          a.premiereDate ??
          (a.productionYear != null ? DateTime(a.productionYear!) : null);
      final bDate =
          b.premiereDate ??
          (b.productionYear != null ? DateTime(b.productionYear!) : null);
      if (aDate == null && bDate == null) {
        return a.name.toLowerCase().compareTo(b.name.toLowerCase());
      }
      if (aDate == null) return 1;
      if (bDate == null) return -1;
      final byDate = aDate.compareTo(bDate);
      if (byDate != 0) return byDate;
      return a.name.toLowerCase().compareTo(b.name.toLowerCase());
    }

    final showMissing = prefs.get(
      UserPreferences.seerrShowMissingCollectionItems,
    );
    final libraryMovies =
        viewModel.collectionItems.where((i) => i.type == 'Movie').toList()
          ..sort(releaseSort);
    final missingMovies = viewModel.missingCollectionItems
        .where((i) => i.type == 'Movie')
        .toList();
    final movies = showMissing
        ? mergeMissingByReleaseOrder(libraryMovies, missingMovies)
        : libraryMovies;

    final librarySeries =
        viewModel.collectionItems.where((i) => i.type == 'Series').toList()
          ..sort(releaseSort);
    final missingSeries = viewModel.missingCollectionItems
        .where((i) => i.type == 'Series')
        .toList();
    final series = showMissing
        ? mergeMissingByReleaseOrder(librarySeries, missingSeries)
        : librarySeries;

    final other =
        viewModel.collectionItems
            .where((i) => i.type != 'Movie' && i.type != 'Series')
            .toList()
          ..sort(releaseSort);
    final actionButtonsFocusNode = _sectionFocusNode(
      'detailBoxSetActionButtons',
    );
    final firstFocus = initialFocusNode ?? actionButtonsFocusNode;
    final metadataSpec = _metadataSpec(item, 'detailBoxSetMetadata');

    _SectionSpec itemRow(
      String label,
      String title,
      List<AggregatedItem> items, {
      required bool first,
    }) => _itemRowSpec(
      label: label,
      title: title,
      items: items,
      gap: first ? 8 : 32,
      onItemLongPress: _showBoxSetItemContextMenu,
      onNearEnd: () => unawaited(viewModel.loadMoreCollectionItems()),
    );

    final specs = <_SectionSpec>[
      ?metadataSpec,
      if (movies.isNotEmpty)
        itemRow('detailBoxSetMovies', l10n.movies, movies, first: true),
      if (series.isNotEmpty)
        itemRow(
          'detailBoxSetSeries',
          l10n.series,
          series,
          first: movies.isEmpty,
        ),
      if (other.isNotEmpty)
        itemRow(
          'detailBoxSetOther',
          l10n.other,
          other,
          first: movies.isEmpty && series.isEmpty,
        ),
      ?_castSpec(context, 'detailBoxSetCast'),
    ];

    return [
      if (metadataSpec == null) _NavbarFocusPoint(focusNode: firstFocus),
      DetailActionButtons(
        viewModel: viewModel,
        itemId: viewModel.item?.id,
        selectedMediaSourceId: selectedMediaSourceId,
        onSelectedMediaSourceChanged: onSelectedMediaSourceChanged,
        tvPlayFocusNode: actionButtonsFocusNode,
        upTarget: _headerOverviewFocusNode(item),
        onRequestFocus: _requestSectionFocus,
        downTarget: _stopsOf(specs).firstOrNull,
        autoPlay: widget.autoPlay,
      ),
      ..._composeSections(specs, head: actionButtonsFocusNode),
      const SizedBox(height: 48),
    ];
  }

  /// Whether the directors, writers and studios section has anything left to
  /// show once the viewer's hidden sections are taken out.
  bool _hasMetadata(AggregatedItem item) {
    return (_visibility.shows(DetailSection.crew) &&
            (viewModel.directors.isNotEmpty || viewModel.writers.isNotEmpty)) ||
        (_visibility.shows(DetailSection.studios) && item.studios.isNotEmpty);
  }
}

class _Backdrop extends StatelessWidget {
  final String? url;
  final double blurAmount;

  const _Backdrop({this.url, required this.blurAmount});

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: FullscreenBackdropSwitcher(
        imageUrl: url,
        duration: BackgroundService.transitionDuration,
        imageBuilder: (imageUrl) => _blurredImage(imageUrl, blurAmount),
      ),
    );
  }

  Widget _blurredImage(String imageUrl, double blur) {
    final blurred = blur > 0;
    return BoundedNetworkImage(
      imageUrl: imageUrl,
      memCacheWidth: blurred
          ? BackgroundService.backdropBlurredDecodeWidth
          : BackgroundService.backdropMaxWidth,
      blurSigma: blurred ? GlassSettings.decorativeSigma(blur) : 0,
      priority: ImageFetchPriority.high,
      errorBuilder: (_, _, _) => const SizedBox.shrink(),
    );
  }
}

class _GradientScrim extends StatelessWidget {
  const _GradientScrim();

  @override
  Widget build(BuildContext context) {
    final scrim = AppColorScheme.scrim;
    return IgnorePointer(
      child: BakedGradient(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            scrim.withAlpha(0xCC),
            scrim.withAlpha(0x66),
            scrim.withAlpha(0xCC),
          ],
          stops: const [0.0, 0.3, 1.0],
        ),
      ),
    );
  }
}

class _HeaderSection extends StatelessWidget {
  final ItemDetailViewModel viewModel;
  final UserPreferences prefs;
  final Map<String, dynamic>? selectedMediaSource;
  final FocusNode? overviewFocusNode;
  final VoidCallback? onArrowUp;
  final VoidCallback? onArrowDown;
  final VoidCallback? onArrowLeft;
  final VoidCallback? onCollapseBiography;

  const _HeaderSection({
    required this.viewModel,
    required this.prefs,
    this.selectedMediaSource,
    this.overviewFocusNode,
    this.onArrowUp,
    this.onArrowDown,
    this.onArrowLeft,
    this.onCollapseBiography,
  });

  @override
  Widget build(BuildContext context) {
    final item = viewModel.item!;
    final imageApi = viewModel.imageApi;
    final isEpisode = item.type == 'Episode';
    final useDesktopLayout = _useDesktopDetailLayout(context);
    final isMobile = !useDesktopLayout;
    final mediaType = item.rawData['MediaType'] as String?;
    final isMusicItem = item.type == 'Audio' || mediaType == 'Audio';
    final visibility = DetailSectionVisibility.of(prefs);
    final showLyrics =
        useDesktopLayout &&
        isMusicItem &&
        viewModel.lyrics.isNotEmpty &&
        visibility.shows(DetailSection.lyrics);
    final isCollection = item.type == 'BoxSet';
    final seerrStatus = seerrItemStatus(viewModel);
    final hasLogo =
        !isEpisode &&
        item.logoImageTag != null &&
        visibility.shows(DetailSection.logo);
    final origSubtitle = detailOriginalTitleLine(prefs, item, hasLogo: hasLogo);

    final infoColumn = Column(
      crossAxisAlignment: isMobile
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        if (isEpisode && item.seriesName != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Wrap(
              alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 8,
              children: [
                Text(
                  item.seriesName!,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.white.withValues(alpha: 0.7),
                    shadows: _textShadows,
                    fontSize: isMobile ? 14 : null,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (item.parentIndexNumber != null && item.indexNumber != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.15),
                      borderRadius: AppRadius.circular(12),
                    ),
                    child: Text(
                      'S${item.parentIndexNumber}E${item.indexNumber}',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                AnimeMarkerBadge(seriesId: item.seriesId, episodeId: item.id),
              ],
            ),
          ),
        if (hasLogo)
          Padding(
            padding: EdgeInsets.only(bottom: origSubtitle != null ? 6 : 12),
            // Sized ahead of the logo, so the text under it stays put when it
            // loads.
            child: SizedBox(
              height: isMobile ? 56 : 80,
              child: Align(
                alignment: isMobile
                    ? Alignment.bottomCenter
                    : Alignment.bottomLeft,
                child: LogoView(
                  imageUrl: imageApi.getLogoImageUrl(
                    item.id,
                    maxWidth: isMobile ? 240 : 350,
                    tag: item.logoImageTag,
                  ),
                  maxHeight: isMobile ? 56 : 80,
                  maxWidth: isMobile ? 240 : 350,
                ),
              ),
            ),
          )
        else
          Text(
            detailHeading(prefs, item),
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
              color: AppColorScheme.accentTitles
                  ? AppColorScheme.accent
                  : AppColorScheme.onBackground,
              fontWeight: FontWeight.bold,
              shadows: _textShadows,
              fontSize: isMobile ? 24 : null,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: isMobile ? TextAlign.center : null,
          ),
        if (origSubtitle != null) ...[
          const SizedBox(height: 4),
          OriginalTitleSubtitle(
            text: origSubtitle,
            fontSize: isMobile ? 14 : 16,
            textAlign: isMobile ? TextAlign.center : null,
            shadows: _textShadows,
          ),
        ],
        const SizedBox(height: 8),
        DetailMetadataRow(
          item: item,
          selectedMediaSource: selectedMediaSource,
          episodes: viewModel.episodes,
          upcomingEpisode: viewModel.upcomingEpisode,
          seerrStatus: seerrStatus,
        ),
        IncompleteRecordingDetailLine(
          itemId: item.id,
          textAlign: isMobile ? TextAlign.center : null,
        ),
        if (prefs.effectiveShowDetailRatings &&
            (viewModel.ratings.isNotEmpty ||
                item.communityRating != null ||
                item.criticRating != null ||
                item.personalRating != null)) ...[
          const SizedBox(height: 8),
          RatingsRow(
            ratings: viewModel.ratings,
            communityRating: item.communityRating,
            criticRating: item.criticRating,
            personalRating: item.personalRating,
            enableAdditionalRatings: prefs.get(
              UserPreferences.enableAdditionalRatings,
            ),
            enabledRatings: prefs.get(UserPreferences.enabledRatings),
            showLabels: prefs.get(UserPreferences.showRatingLabels),
            showBadges: prefs.get(UserPreferences.showRatingBadges),
          ),
        ],
        if (item.tagline != null &&
            visibility.shows(DetailSection.tagline)) ...[
          const SizedBox(height: 6),
          Text(
            item.tagline!,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColorScheme.accentTitles
                  ? AppColorScheme.accent
                  : AppColorScheme.onSurface.withValues(alpha: 0.7),
              fontStyle: FontStyle.italic,
              shadows: _textShadows,
              fontSize: isMobile ? 13 : null,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: isMobile ? TextAlign.center : null,
          ),
        ],
        if (item.overview != null &&
            item.overview!.isNotEmpty &&
            !hidesMediaDescription(
              itemType: item.type,
              prefs: prefs,
              isSeerr: viewModel.isSeerrOnly,
            )) ...[
          const SizedBox(height: 8),
          _OverviewText(
            text: item.overview!,
            focusNode: overviewFocusNode,
            onArrowUp: onArrowUp,
            onArrowDown: onArrowDown,
            onArrowLeft: onArrowLeft,
            onCollapse: onCollapseBiography,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColorScheme.onBackground,
              shadows: _textShadows,
              height: 1.4,
              fontSize: isMobile ? 13 : null,
            ),
            textAlign: isMobile ? TextAlign.center : null,
          ),
          const SizedBox(height: 8),
        ],
      ],
    );

    final Widget? posterWidget = visibility.shows(DetailSection.poster)
        ? (isEpisode
              ? _EpisodeThumbnail(item: item, imageApi: imageApi)
              : DetailPosterImage(item: item, imageApi: imageApi))
        : null;

    final safeTop = MediaQuery.of(context).padding.top;

    if (isMobile) {
      return Padding(
        padding: EdgeInsets.fromLTRB(16, safeTop + 60, 16, 12),
        child: Column(
          children: [
            if (posterWidget != null) ...[
              posterWidget,
              const SizedBox(height: 16),
            ],
            infoColumn,
          ],
        ),
      );
    }

    if (showLyrics) {
      return Padding(
        padding: EdgeInsets.fromLTRB(48, safeTop + 80, 48, 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (posterWidget != null) ...[
              posterWidget,
              const SizedBox(width: 32),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  infoColumn,
                  const SizedBox(height: 16),
                  _LyricsPanel(lyrics: viewModel.lyrics),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: EdgeInsets.fromLTRB(
        48,
        safeTop + (isCollection ? 96 : 80),
        48,
        isCollection ? 0 : 16,
      ),
      child: Row(
        crossAxisAlignment: isCollection
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.end,
        children: [
          Expanded(child: infoColumn),
          if (posterWidget != null) ...[
            const SizedBox(width: 32),
            posterWidget,
          ],
        ],
      ),
    );
  }
}

class _LyricsPanel extends StatelessWidget {
  final LyricsData lyrics;

  const _LyricsPanel({required this.lyrics});

  @override
  Widget build(BuildContext context) {
    final lines = lyrics.lines
        .map((line) => line.text.trim())
        .where((line) => line.isNotEmpty)
        .toList(growable: false);
    if (lines.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxHeight: 280),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.32),
        borderRadius: AppRadius.circular(10),
        border: Border.fromBorderSide(
          ThemeRegistry.active.borders.cardBorder.copyWith(
            color: Colors.white.withValues(alpha: 0.14),
          ),
        ),
      ),
      child: Scrollbar(
        thumbVisibility: true,
        child: SingleChildScrollView(
          child: Text(
            lines.join('\n'),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.9),
              height: 1.45,
              shadows: _textShadows,
            ),
          ),
        ),
      ),
    );
  }
}

class _DownloadedBadge extends StatefulWidget {
  final String itemId;
  const _DownloadedBadge({required this.itemId});

  @override
  State<_DownloadedBadge> createState() => _DownloadedBadgeState();
}

class _DownloadedBadgeState extends State<_DownloadedBadge> {
  bool _downloaded = false;
  DownloadService? _downloadService;

  @override
  void initState() {
    super.initState();
    if (GetIt.instance.isRegistered<DownloadService>()) {
      _downloadService = GetIt.instance<DownloadService>();
      _downloadService!.addListener(_onDownloadChanged);
    }
    _check();
  }

  @override
  void dispose() {
    _downloadService?.removeListener(_onDownloadChanged);
    super.dispose();
  }

  void _onDownloadChanged() => _check();

  Future<void> _check() async {
    final repo = GetIt.instance<OfflineRepository>();
    final available = await repo.isAvailableOffline(widget.itemId);
    if (mounted && available != _downloaded) {
      setState(() => _downloaded = available);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_downloaded) return const SizedBox.shrink();
    return Positioned(
      bottom: 8,
      left: 6,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: const Color(0xFF4CAF50),
          borderRadius: AppRadius.circular(4),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const AdaptiveIcon(
              Icons.download_done,
              color: Colors.white,
              size: 12,
            ),
            const SizedBox(width: 3),
            Text(
              AppLocalizations.of(context).downloaded,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w600,
                overflow: TextOverflow.clip,
              ),
              maxLines: 1,
            ),
          ],
        ),
      ),
    );
  }
}

class DetailPosterImage extends StatelessWidget {
  final AggregatedItem item;
  final ImageApi imageApi;

  /// Classic's own poster size when left out.
  final Size? size;

  const DetailPosterImage({
    super.key,
    required this.item,
    required this.imageApi,
    this.size,
  });

  @override
  Widget build(BuildContext context) {
    final posterSize = size ?? classicDetailPosterSize(context);
    final w = posterSize.width;
    final h = posterSize.height;
    final dpr = MediaQuery.devicePixelRatioOf(context);

    final posterPath = item.rawData['PosterPath'] as String?;
    if (item.primaryImageTag == null &&
        (posterPath == null || posterPath.isEmpty)) {
      return SizedBox(width: w, height: h);
    }

    return SizedBox(
      width: w,
      height: h,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: AppRadius.circular(8),
            child: OfflineAwareImage(
              imageUrl: item.primaryImageTag == null
                  ? '$seerrPosterBase$posterPath'
                  : imageApi.getPrimaryImageUrl(
                      item.id,
                      maxHeight: artworkRequestWidth(
                        h,
                        dpr,
                        ArtworkShape.poster,
                      ),
                      tag: item.primaryImageTag,
                    ),
              width: w,
              height: h,
              memCacheWidth: BoundedNetworkImage.cacheWidthFor(w, dpr),
              fit: BoxFit.cover,
              errorWidget: (_, _, _) => SizedBox(width: w, height: h),
            ),
          ),
          if (item.isFavorite)
            Positioned(
              top: 6,
              left: 6,
              child: MediaFavoriteBadge(size: 26),
            ),
          if (item.isPlayed)
            Positioned(
              top: 6,
              right: 6,
              child: MediaWatchedBadge(size: 26),
            ),
          if ((item.playedPercentage ?? 0) > 0)
            Positioned(
              left: 6,
              right: 6,
              bottom: 6,
              child: ClipRRect(
                borderRadius: AppRadius.circular(3),
                child: LinearProgressIndicator(
                  value: item.playedPercentage! / 100.0,
                  minHeight: 6,
                  backgroundColor: Colors.black54,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    AppColorScheme.accent,
                  ),
                ),
              ),
            ),
          _DownloadedBadge(itemId: item.id),
        ],
      ),
    );
  }
}

class _EpisodeThumbnail extends StatelessWidget {
  final AggregatedItem item;
  final ImageApi imageApi;

  const _EpisodeThumbnail({required this.item, required this.imageApi});

  @override
  Widget build(BuildContext context) {
    final isMobile = !_useDesktopDetailLayout(context);
    final desktopScale = _desktopUiScale();
    final w = isMobile ? 200.0 : 280.0 * desktopScale;
    final h = isMobile ? 113.0 : 158.0 * desktopScale;
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final maxW = artworkRequestWidth(w, dpr, ArtworkShape.landscape);

    final seriesThumbUrl =
        GetIt.instance<UserPreferences>().get(
          UserPreferences.detailUseSeriesThumbnails,
        )
        ? resolveSeriesLandscapeThumbnailUrl(item, imageApi, maxWidth: maxW)
        : null;

    final imageUrl =
        seriesThumbUrl ??
        (item.primaryImageTag != null
            ? imageApi.getPrimaryImageUrl(
                item.id,
                maxWidth: maxW,
                tag: item.primaryImageTag,
              )
            : null);

    if (imageUrl == null) return SizedBox(width: w, height: h);

    return SizedBox(
      width: w,
      height: h,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: AppRadius.circular(8),
            child: OfflineAwareImage(
              imageUrl: imageUrl,
              width: w,
              height: h,
              memCacheWidth: BoundedNetworkImage.cacheWidthFor(w, dpr),
              fit: BoxFit.cover,
              errorWidget: (_, _, _) => SizedBox(width: w, height: h),
            ),
          ),
          if (item.isFavorite)
            Positioned(
              top: 6,
              left: 6,
              child: MediaFavoriteBadge(size: 24),
            ),
          if (item.isPlayed)
            Positioned(
              top: 6,
              right: 6,
              child: MediaWatchedBadge(size: 24),
            ),
          if ((item.playedPercentage ?? 0) > 0)
            Positioned(
              left: 6,
              right: 6,
              bottom: 6,
              child: ClipRRect(
                borderRadius: AppRadius.circular(3),
                child: LinearProgressIndicator(
                  value: item.playedPercentage! / 100.0,
                  minHeight: 6,
                  backgroundColor: Colors.black54,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    AppColorScheme.accent,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class DetailMetadataRow extends StatelessWidget {
  final AggregatedItem item;
  final Map<String, dynamic>? selectedMediaSource;
  final List<AggregatedItem> episodes;
  final UpcomingEpisodeInfo? upcomingEpisode;
  final SeerrMediaDetailState? seerrStatus;

  /// When true, render only the file size and technical badges (no year, rating,
  /// runtime, seasons, status, ends-at or genres). Used by the Modern Details
  /// tab, where those fields already live in the hero metadata row.
  final bool technicalOnly;

  /// Trailing badges from elsewhere, laid out with the technical chips.
  final List<Widget> extraBadges;

  /// Centers both lines on any screen, for a title block that's centered.
  final bool centered;

  const DetailMetadataRow({
    required this.item,
    this.selectedMediaSource,
    this.episodes = const [],
    this.upcomingEpisode,
    this.seerrStatus,
    this.technicalOnly = false,
    this.extraBadges = const [],
    this.centered = false,
  });

  @override
  Widget build(BuildContext context) {
    final parts = <Widget>[];
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final prefs = GetIt.instance<UserPreferences>();

    final showTech = prefs.effectiveDetailShowTechnicalDetails;
    final tech = showTech
        ? technicalDetailsFor(item, selectedMediaSource)
        : null;

    if (!technicalOnly) {
      final hidden = detailMetadataLayout.hidden(prefs);
      final ordered = detailMetadataLayout.ordered(
        DetailMetadataItem.values,
        (entry) => entry.id,
        prefs,
      );

      final runtime = detailRuntimeForItem(
        item,
        selectedMediaSource,
        episodes: episodes,
      );
      final showFullDate = prefs.get(UserPreferences.detailShowFullDate);
      final locale = Localizations.localeOf(context).toString();

      for (final entry in ordered) {
        if (hidden.contains(entry.id)) continue;
        switch (entry) {
          case DetailMetadataItem.year:
            final dateText = formatDetailReleaseDate(
              item,
              showFullDate: showFullDate,
              locale: locale,
            );
            if (dateText != null) {
              parts.add(_text(theme, dateText));
            }
          case DetailMetadataItem.parentalRating:
            if (item.officialRating != null) {
              parts.add(_badge(theme, item.officialRating!));
            }
          case DetailMetadataItem.runtimeAndSeasons:
            if (item.type == 'Series') {
              final count = item.childCount;
              if (count != null) {
                parts.add(_text(theme, l10n.seasonCount(count)));
              }
            } else if (runtime != null) {
              final h = runtime.inHours;
              final m = runtime.inMinutes.remainder(60);
              parts.add(_text(theme, h > 0 ? '${h}h ${m}m' : '${m}m'));
              final endsAt = detailEndsAt(
                item,
                runtime,
                use24Hour: prefs.get(UserPreferences.use24HourClock),
                episodes: episodes,
              );
              parts.add(_text(theme, l10n.endsAt(endsAt)));
            }
          case DetailMetadataItem.status:
            if (item.type == 'Series' && SeriesStatus.of(item.status) != null) {
              parts.add(SeriesStatusPill(status: item.status));
            }
          case DetailMetadataItem.upcomingEpisodeDate:
            if (item.type == 'Series' && upcomingEpisode != null) {
              parts.add(
                UpcomingEpisodeBadge(text: upcomingEpisode!.format(context)),
              );
            }
          case DetailMetadataItem.genres:
            if (item.genres.isNotEmpty) {
              parts.add(_text(theme, item.genres.take(3).join(' \u2022 ')));
            }
          case DetailMetadataItem.seerrAvailability:
            if (seerrStatus != null) {
              parts.add(
                SeerrStatusPills(state: seerrStatus!, onlyNoteworthy: true),
              );
            }
        }
      }
    }

    if (tech?.formattedSize != null) {
      parts.add(_text(theme, tech!.formattedSize!));
    }

    if (parts.isEmpty) return const SizedBox.shrink();

    final separated = <Widget>[];
    for (var i = 0; i < parts.length; i++) {
      separated.add(parts[i]);
      if (i < parts.length - 1) {
        separated.add(
          Text(
            ' \u2022 ',
            style: theme.textTheme.bodySmall?.copyWith(
              color: AppColorScheme.onBackground.withValues(alpha: 0.6),
              shadows: _textShadows,
            ),
          ),
        );
      }
    }

    final badges = tech?.badges ?? const <String>[];

    final center = centered || !_useDesktopDetailLayout(context);

    return Column(
      crossAxisAlignment: center
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          alignment: center ? WrapAlignment.center : WrapAlignment.start,
          spacing: 2,
          runSpacing: 4,
          children: separated,
        ),
        if (badges.isNotEmpty || extraBadges.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Wrap(
              alignment: center ? WrapAlignment.center : WrapAlignment.start,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 6,
              runSpacing: 4,
              children: [
                ...badges.map((b) => _techChip(theme, b)),
                ...extraBadges,
              ],
            ),
          ),
      ],
    );
  }

  Widget _text(ThemeData theme, String value) {
    return Text(
      value,
      style: theme.textTheme.bodySmall?.copyWith(
        color: AppColorScheme.onSurface,
        fontWeight: FontWeight.w700,
        shadows: _textShadows,
      ),
    );
  }

  Widget _badge(ThemeData theme, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: AppColorScheme.accent.withValues(alpha: 0.15),
        border: AppColorScheme.edgeGlow
            ? Border.fromBorderSide(
                ThemeRegistry.active.borders.chipBorder.copyWith(
                  color: AppColorScheme.accent,
                ),
              )
            : null,
        borderRadius: AppRadius.circular(4),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelSmall?.copyWith(
          color: AppColorScheme.onSurface,
          shadows: _textShadows,
        ),
      ),
    );
  }

  Widget _techChip(ThemeData theme, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        border: Border.fromBorderSide(
          ThemeRegistry.active.borders.chipBorder.copyWith(
            color: AppColorScheme.edgeGlow
                ? AppColorScheme.accent.withValues(alpha: 0.7)
                : Colors.white.withValues(alpha: 0.3),
          ),
        ),
        borderRadius: AppRadius.circular(4),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelSmall?.copyWith(
          color: AppColorScheme.onSurface,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class DetailActionButtons extends StatefulWidget {
  final ItemDetailViewModel viewModel;
  final String? itemId;
  final String? selectedMediaSourceId;
  final ValueChanged<String?> onSelectedMediaSourceChanged;
  final FocusNode? tvPlayFocusNode;
  final FocusNode? upTarget;
  final FocusNode? downTarget;
  final KeyEventResult Function(FocusNode? target)? onRequestFocus;
  final bool autoPlay;

  /// When set, caps the number of buttons shown before the rest collapse under
  /// "More", regardless of form factor. Used by layouts (e.g. Modern) that
  /// host the buttons in a narrow pane where the width-based heuristic would
  /// otherwise show too many.
  final int? maxVisibleButtonsOverride;

  /// For a style with room for no more than [maxVisibleButtonsOverride], so
  /// All folds the rest under More there too.
  final bool capsAll;

  /// Invoked when the right arrow is pressed on the rightmost visible button.
  /// Lets a host layout move focus out of the button cluster (e.g. into a tab
  /// rail) instead of trapping it.
  final VoidCallback? onArrowRightAtEnd;

  /// Renders the "modern" detail style: a high-contrast Play pill plus circular
  /// secondary icon buttons. Defaults to the classic square layout.
  final bool modernStyle;

  /// Renders the "nouveau" detail style: a dedicated cinematic action layout
  /// with Nouveau-specific overflow, progress, and directional focus behavior.
  final bool nouveauStyle;

  /// In modern style, render the primary Play as a full-width pill (portrait).
  /// When false Play sits inline with the other buttons (landscape).
  final bool fullWidthPrimary;

  /// Spotlight mode: the overflow button is an ellipsis that opens a popup
  /// menu of the remaining actions instead of expanding them inline, and the
  /// count split applies to every item type (the Series/Season two-column
  /// heuristic is bypassed). Overflow also triggers strictly, so never more
  /// than [maxVisibleButtonsOverride] minus the ellipsis slot stays inline,
  /// even when the menu would hold a single action.
  final bool overflowAsMenu;

  /// How wide the column hosting the row is. The two column layout measures
  /// its buttons against this to decide when they stop fitting on one line,
  /// which the per device count gets wrong in a column this narrow. With
  /// [fullWidthPrimary] or [overflowAsMenu] it also caps how many buttons
  /// show before the rest move behind the ellipsis.
  final double? rowMaxWidth;
  final FocusNode? actionRowRightFocusNode;
  final FocusNode? extraFirstFocusNode;
  final ValueChanged<bool>? onFocusExtra;
  final bool? actionsExpanded;
  final ValueChanged<bool>? onActionsExpandedChanged;

  /// When set, overrides the tracks played by the primary Play action and
  /// shuffle action for playlist items (e.g. honoring active sorting or filtering).
  final List<AggregatedItem>? playlistTracksOverride;

  /// Callback when the Extras action button is pressed. When non-null, an Extras
  /// button is included in the actions row.
  final VoidCallback? onExtrasPressed;

  /// Adds a Collections button to the row when set.
  final VoidCallback? onCollectionsPressed;

  /// Names that button for what it opens, when that isn't Collections.
  final String? collectionsLabel;

  /// Leaves the audio, subtitle and version buttons out of the row, for a
  /// style that offers them on their own through
  /// [DetailActionButtonsState.trackChoices].
  final bool omitTrackButtons;

  /// Leaves out the download status when the page shows its own.
  final bool omitDownloads;

  /// A focused circle keeps its resting size and shows its label under it
  /// instead of growing to fit it, for a row too narrow for a circle to grow.
  final bool labelsUnderCircles;

  /// Centers the modern row under a centered title instead of starting it at
  /// the leading edge.
  final bool centerRow;

  /// Frost's toolbar: Play is a white pill and the rest are bare icons that
  /// take a lighter platter when focused, with the label floating above.
  final bool frosted;

  /// Marquee's strip: Play is a ticket with [marqueeStub] on its stub and the
  /// rest are square icon buttons. Needs [modernStyle].
  final bool marqueeStyle;
  final String? marqueeStub;

  const DetailActionButtons({
    super.key,
    required this.viewModel,
    this.itemId,
    this.selectedMediaSourceId,
    required this.onSelectedMediaSourceChanged,
    this.tvPlayFocusNode,
    this.upTarget,
    this.downTarget,
    this.onRequestFocus,
    this.autoPlay = false,
    this.maxVisibleButtonsOverride,
    this.capsAll = false,
    this.onArrowRightAtEnd,
    this.modernStyle = false,
    this.nouveauStyle = false,
    this.fullWidthPrimary = false,
    this.overflowAsMenu = false,
    this.rowMaxWidth,
    this.actionRowRightFocusNode,
    this.extraFirstFocusNode,
    this.onFocusExtra,
    this.actionsExpanded,
    this.onActionsExpandedChanged,
    this.playlistTracksOverride,
    this.onExtrasPressed,
    this.onCollectionsPressed,
    this.collectionsLabel,
    this.omitTrackButtons = false,
    this.omitDownloads = false,
    this.labelsUnderCircles = false,
    this.centerRow = false,
    this.frosted = false,
    this.marqueeStyle = false,
    this.marqueeStub,
  });

  @override
  State<DetailActionButtons> createState() => DetailActionButtonsState();
}

class _BookAuthorDetailScreen extends StatefulWidget {
  final String authorName;
  final String? authorPersonId;
  final String? serverId;

  const _BookAuthorDetailScreen({
    required this.authorName,
    this.authorPersonId,
    this.serverId,
  });

  @override
  State<_BookAuthorDetailScreen> createState() =>
      _BookAuthorDetailScreenState();
}

class _BookAuthorDetailScreenState extends State<_BookAuthorDetailScreen> {
  _BookAuthorDetailData? _data;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final client = _resolveClient();
    final libraryBooks = await _loadLibraryBooks(client);
    if (!mounted) return;

    final books = _dedupeAuthorBooks(libraryBooks);
    books.sort((a, b) {
      final ay = a.year ?? -1;
      final by = b.year ?? -1;
      return by.compareTo(ay);
    });
    final profile = await _loadAuthorProfile(client, books);

    setState(() {
      _data = _BookAuthorDetailData(
        authorName: widget.authorName,
        biography: profile.biography,
        photoUrl: profile.photoUrl,
        books: books,
      );
      _loading = false;
    });
  }

  MediaServerClient _resolveClient() {
    final clientFactory = GetIt.instance<MediaServerClientFactory>();
    final defaultClient = GetIt.instance<MediaServerClient>();
    return widget.serverId != null
        ? clientFactory.getClientIfExists(widget.serverId!) ?? defaultClient
        : defaultClient;
  }

  Future<List<_AuthorBookEntry>> _loadLibraryBooks(
    MediaServerClient client,
  ) async {
    try {
      final itemsApi = client.itemsApi;
      final rawItems = await _fetchBookItemsFromServer(itemsApi);

      final mapped = rawItems
          .map(
            (raw) => AggregatedItem(
              id: raw['Id']?.toString() ?? '',
              serverId: widget.serverId ?? client.baseUrl,
              rawData: raw,
            ),
          )
          .toList();

      final filtered =
          widget.authorPersonId != null &&
              widget.authorPersonId!.trim().isNotEmpty
          ? mapped
          : mapped.where((item) => _bookMatchesAuthor(item)).toList();

      return _dedupeAuthorBooks(
        filtered
            .map(
              (item) => _AuthorBookEntry.fromLibraryItem(item, client.imageApi),
            )
            .toList(),
      );
    } catch (_) {
      return const [];
    }
  }

  Future<({String? biography, String? photoUrl})> _loadAuthorProfile(
    MediaServerClient client,
    List<_AuthorBookEntry> books,
  ) async {
    String? biography;
    String? photoUrl;

    if (widget.authorPersonId != null &&
        widget.authorPersonId!.trim().isNotEmpty) {
      try {
        final personId = widget.authorPersonId!.trim();
        final person = await client.itemsApi.getItem(personId);
        final overview = (person['Overview'] as String?)?.trim();
        if (overview != null && overview.isNotEmpty) {
          biography = overview;
        }

        final imageTag = (person['PrimaryImageTag'] as String?)?.trim();
        photoUrl = client.imageApi.getPrimaryImageUrl(
          personId,
          tag: imageTag != null && imageTag.isNotEmpty ? imageTag : null,
          maxHeight: 300,
        );
      } catch (_) {}
    }

    if (photoUrl?.isEmpty ?? true) {
      try {
        final peopleData = await client.itemsApi.getItems(
          includeItemTypes: const ['Person'],
          recursive: true,
          searchTerm: widget.authorName,
          limit: 12,
        );
        final items =
            (peopleData['Items'] as List?)
                ?.whereType<Map>()
                .map((m) => m.cast<String, dynamic>())
                .toList() ??
            const <Map<String, dynamic>>[];

        final target = widget.authorName.trim().toLowerCase();
        final person = items.firstWhere(
          (item) =>
              ((item['Name'] as String?) ?? '').trim().toLowerCase() == target,
          orElse: () =>
              items.isNotEmpty ? items.first : const <String, dynamic>{},
        );
        final personId = person['Id']?.toString().trim();
        if (personId != null && personId.isNotEmpty) {
          final imageTag = (person['PrimaryImageTag'] as String?)?.trim();
          photoUrl = client.imageApi.getPrimaryImageUrl(
            personId,
            tag: imageTag != null && imageTag.isNotEmpty ? imageTag : null,
            maxHeight: 300,
          );
        }
      } catch (_) {}
    }

    if (biography == null || biography.isEmpty) {
      for (final book in books) {
        final overview = book.overview?.trim();
        if (overview != null && overview.isNotEmpty) {
          biography = overview;
          break;
        }
      }
    }

    return (biography: biography, photoUrl: photoUrl);
  }

  Future<List<Map<String, dynamic>>> _fetchBookItemsFromServer(
    ItemsApi itemsApi,
  ) async {
    final books = <Map<String, dynamic>>[];
    var startIndex = 0;
    const pageSize = 200;
    const maxItems = 2000;

    while (books.length < maxItems) {
      final data = await itemsApi.getItems(
        includeItemTypes: const ['Book'],
        recursive: true,
        sortBy: 'ProductionYear,SortName',
        sortOrder: 'Descending',
        startIndex: startIndex,
        limit: pageSize,
        searchTerm:
            widget.authorPersonId == null ||
                widget.authorPersonId!.trim().isEmpty
            ? widget.authorName
            : null,
        personIds:
            widget.authorPersonId != null &&
                widget.authorPersonId!.trim().isNotEmpty
            ? [widget.authorPersonId!.trim()]
            : null,
        enableTotalRecordCount: true,
      );

      final pageItems =
          (data['Items'] as List?)
              ?.whereType<Map>()
              .map((m) => m.cast<String, dynamic>())
              .toList() ??
          const <Map<String, dynamic>>[];
      if (pageItems.isEmpty) {
        break;
      }

      books.addAll(pageItems);
      startIndex += pageItems.length;

      final total = (data['TotalRecordCount'] as num?)?.toInt();
      if (pageItems.length < pageSize) break;
      if (total != null && startIndex >= total) break;
    }

    return books;
  }

  bool _bookMatchesAuthor(AggregatedItem item) {
    final target = widget.authorName.trim().toLowerCase();
    if (target.isEmpty) return false;

    final direct = (item.rawData['Author'] as String?)?.trim().toLowerCase();
    if (direct == target) return true;

    final authors =
        (item.rawData['Authors'] as List?)
            ?.whereType<String>()
            .map((name) => name.trim().toLowerCase())
            .toList() ??
        const <String>[];
    if (authors.any((name) => name == target)) {
      return true;
    }

    final peopleAuthor = item.people.any((person) {
      final type = (person['Type'] as String?)?.toLowerCase();
      if (type != 'author' && type != 'writer') return false;
      final name = (person['Name'] as String?)?.trim().toLowerCase();
      return name == target;
    });
    if (peopleAuthor) return true;

    return item.artists.map((a) => a.trim().toLowerCase()).contains(target);
  }

  String _bookIdentity(_AuthorBookEntry book) {
    final canonicalTitle = _canonicalBookTitle(book.title);
    final yearBucket = book.year != null
        ? (book.year! ~/ 5).toString()
        : 'unknown';
    return 'title:$canonicalTitle|year:$yearBucket';
  }

  List<_AuthorBookEntry> _dedupeAuthorBooks(List<_AuthorBookEntry> books) {
    final deduped = <String, _AuthorBookEntry>{};
    for (final book in books) {
      final key = _bookIdentity(book);
      final existing = deduped[key];
      deduped[key] = existing == null
          ? book
          : _preferAuthorBook(existing, book);
    }
    return deduped.values.toList();
  }

  _AuthorBookEntry _preferAuthorBook(
    _AuthorBookEntry left,
    _AuthorBookEntry right,
  ) {
    final leftScore = _authorBookScore(left);
    final rightScore = _authorBookScore(right);
    if (rightScore > leftScore) return right;
    return left;
  }

  int _authorBookScore(_AuthorBookEntry book) {
    var score = 0;
    if (book.inLibrary) score += 100;
    if (book.coverUrl != null && book.coverUrl!.isNotEmpty) score += 10;
    if (book.year != null) score += 1;
    return score;
  }

  String _canonicalBookTitle(String title) {
    var value = title.toLowerCase().trim();
    value = value.replaceAll(RegExp(r'\[[^\]]*\]|\([^\)]*\)'), ' ');
    value = value.replaceAll(RegExp(r'[:\-–].*$'), ' ');
    value = value.replaceAll(RegExp(r'\b(a|an|the)\b'), ' ');
    value = value.replaceAll(RegExp(r'[^a-z0-9]+'), '');
    return value;
  }

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = _isCompact(context) ? 16.0 : 48.0;
    final width = MediaQuery.sizeOf(context).width;
    final crossAxisCount = width >= 1500
        ? 7
        : width >= 1200
        ? 6
        : width >= 900
        ? 5
        : width >= 700
        ? 4
        : 3;
    const gridSpacing = 10.0;
    final data = _data;

    return Scaffold(
      backgroundColor: ThemeRegistry.active.book.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(AppLocalizations.of(context).authorDetails),
      ),
      body: SafeArea(
        child: _loading && data == null
            ? _buildSkeleton(
                context,
                horizontalPadding,
                crossAxisCount,
                gridSpacing,
              )
            : data == null
            ? Center(
                child: Text(
                  AppLocalizations.of(context).unableToLoadAuthorDetails,
                  style: const TextStyle(color: Color(0xFFD7E8F6)),
                ),
              )
            : SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  horizontalPadding,
                  8,
                  horizontalPadding,
                  24,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _AuthorHeader(
                      name: data.authorName,
                      photoUrl: data.photoUrl,
                    ),
                    const SizedBox(height: 20),
                    _SectionHeader(
                      title: AppLocalizations.of(context).biography,
                    ),
                    const SizedBox(height: 8),
                    if (data.biography != null &&
                        data.biography!.trim().isNotEmpty)
                      ExpandableBiography(
                        text: data.biography!,
                        onCollapse: () => setState(() {}),
                      )
                    else
                      Text(
                        AppLocalizations.of(context).noBiographyAvailable,
                        style: const TextStyle(
                          color: Color(0xFFD7E8F6),
                          fontSize: 14,
                          height: 1.5,
                        ),
                      ),
                    const SizedBox(height: 28),
                    _SectionHeader(title: AppLocalizations.of(context).books),
                    const SizedBox(height: 8),
                    if (data.books.isEmpty)
                      Text(
                        AppLocalizations.of(context).noBooksFound,
                        style: const TextStyle(
                          color: Color(0xFFD7E8F6),
                          fontSize: 14,
                          height: 1.5,
                        ),
                      )
                    else
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: data.books.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,
                          mainAxisSpacing: gridSpacing,
                          crossAxisSpacing: gridSpacing,
                          childAspectRatio: 0.72,
                        ),
                        itemBuilder: (context, index) {
                          final book = data.books[index];
                          return _AuthorBookTile(
                            book: book,
                            onTap: book.inLibrary && book.itemId != null
                                ? () => context.push(
                                    Destinations.item(
                                      book.itemId!,
                                      serverId: widget.serverId,
                                    ),
                                  )
                                : null,
                          );
                        },
                      ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildSkeleton(
    BuildContext context,
    double horizontalPadding,
    int crossAxisCount,
    double gridSpacing,
  ) {
    return SkeletonShimmer(
      child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          horizontalPadding,
          8,
          horizontalPadding,
          24,
        ),
        physics: const NeverScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                SkeletonBox(
                  width: 84,
                  height: 84,
                  borderRadius: BorderRadius.circular(42),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      SkeletonBox(
                        width: 200,
                        height: 24,
                        borderRadius: BorderRadius.all(Radius.circular(4)),
                      ),
                      SizedBox(height: 8),
                      SkeletonBox(
                        width: 110,
                        height: 14,
                        borderRadius: BorderRadius.all(Radius.circular(4)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const SkeletonBox(
              width: 100,
              height: 18,
              borderRadius: BorderRadius.all(Radius.circular(4)),
            ),
            const SizedBox(height: 10),
            const SkeletonBox(
              width: double.infinity,
              height: 13,
              borderRadius: BorderRadius.all(Radius.circular(4)),
            ),
            const SizedBox(height: 6),
            const SkeletonBox(
              width: double.infinity,
              height: 13,
              borderRadius: BorderRadius.all(Radius.circular(4)),
            ),
            const SizedBox(height: 6),
            const SkeletonBox(
              width: 240,
              height: 13,
              borderRadius: BorderRadius.all(Radius.circular(4)),
            ),
            const SizedBox(height: 32),
            const SkeletonBox(
              width: 80,
              height: 18,
              borderRadius: BorderRadius.all(Radius.circular(4)),
            ),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: gridSpacing,
                mainAxisSpacing: gridSpacing,
                childAspectRatio: 2 / 3,
              ),
              itemCount: crossAxisCount * 2,
              itemBuilder: (_, _) => const SkeletonBox(
                width: double.infinity,
                height: double.infinity,
                borderRadius: BorderRadius.all(Radius.circular(8)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AuthorHeader extends StatelessWidget {
  final String name;
  final String? photoUrl;

  const _AuthorHeader({required this.name, this.photoUrl});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 42,
          backgroundColor: const Color(0xFF1E3A5F),
          child: ClipOval(
            child: SizedBox(
              width: 84,
              height: 84,
              child: photoUrl == null
                  ? const AdaptiveIcon(
                      Icons.person,
                      size: 36,
                      color: Color(0xFFE4F0FA),
                    )
                  : OfflineAwareImage(
                      imageUrl: photoUrl!,
                      memCacheWidth: BoundedNetworkImage.cacheWidthFor(
                        84,
                        MediaQuery.devicePixelRatioOf(context),
                      ),
                      fit: BoxFit.cover,
                      errorWidget: (_, _, _) => const AdaptiveIcon(
                        Icons.person,
                        size: 36,
                        color: Color(0xFFE4F0FA),
                      ),
                    ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Text(
            name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.w700,
              height: 1.1,
            ),
          ),
        ),
      ],
    );
  }
}

class _AuthorBookTile extends StatelessWidget {
  final _AuthorBookEntry book;
  final VoidCallback? onTap;

  const _AuthorBookTile({required this.book, this.onTap});

  @override
  Widget build(BuildContext context) {
    final placeholder = ThemeRegistry.active.book.placeholder;
    final content = Column(
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 8,
          child: Stack(
            fit: StackFit.expand,
            children: [
              ClipRRect(
                borderRadius: AppRadius.circular(12),
                child: Container(
                  color: placeholder,
                  child: book.coverUrl == null
                      ? const Center(
                          child: AdaptiveIcon(
                            Icons.auto_stories_rounded,
                            color: Colors.white,
                            size: 28,
                          ),
                        )
                      : OfflineAwareImage(
                          imageUrl: book.coverUrl!,
                          fit: BoxFit.contain,
                          alignment: Alignment.center,
                          errorWidget: (_, _, _) => Container(
                            color: placeholder,
                            alignment: Alignment.center,
                            child: const AdaptiveIcon(
                              Icons.auto_stories_rounded,
                              color: Colors.white,
                              size: 28,
                            ),
                          ),
                        ),
                ),
              ),
              if (book.inLibrary)
                const Positioned(
                  top: 6,
                  right: 6,
                  child: CircleAvatar(
                    radius: 12,
                    backgroundColor: Color(0xFF2FA74B),
                    child: AdaptiveIcon(
                      Icons.check,
                      size: 15,
                      color: Colors.white,
                    ),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          flex: 3,
          child: Padding(
            padding: const EdgeInsets.only(left: 4, top: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _CardMarqueeText(
                  book.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  book.year != null
                      ? AppLocalizations.of(context).published(book.year!)
                      : AppLocalizations.of(context).publicationDateUnknown,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFFB9D4E8),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );

    if (onTap == null) {
      return content;
    }
    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.circular(12),
      child: content,
    );
  }
}

class _CardMarqueeText extends StatefulWidget {
  final String text;
  final TextStyle style;

  const _CardMarqueeText(this.text, {required this.style});

  @override
  State<_CardMarqueeText> createState() => _CardMarqueeTextState();
}

class _CardMarqueeTextState extends State<_CardMarqueeText>
    with SingleTickerProviderStateMixin {
  late final ScrollController _controller;
  late final AnimationController _animation;
  bool _started = false;
  bool _hovered = false;

  @override
  void initState() {
    super.initState();
    _controller = ScrollController();
    _animation = AnimationController(vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) => _startIfNeeded());
  }

  void _startIfNeeded() {
    if (!mounted || !_controller.hasClients || _started || !_hovered) return;
    final maxScroll = _controller.position.maxScrollExtent;
    if (maxScroll <= 0) return;

    _started = true;
    _animation.duration = Duration(
      milliseconds: (maxScroll * 34).round().clamp(1800, 8000),
    );
    _animation.addListener(_onTick);
    _animation.repeat(reverse: true);
  }

  void _onTick() {
    if (!_controller.hasClients) return;
    _controller.jumpTo(_animation.value * _controller.position.maxScrollExtent);
  }

  void _stopScroll() {
    _started = false;
    _animation.removeListener(_onTick);
    _animation.stop();
    if (_controller.hasClients) {
      _controller.jumpTo(0);
    }
  }

  @override
  void didUpdateWidget(covariant _CardMarqueeText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.text != widget.text) {
      _stopScroll();
      WidgetsBinding.instance.addPostFrameCallback((_) => _startIfNeeded());
    }
  }

  @override
  void dispose() {
    _stopScroll();
    _animation.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) {
        _hovered = true;
        WidgetsBinding.instance.addPostFrameCallback((_) => _startIfNeeded());
      },
      onExit: (_) {
        _hovered = false;
        _stopScroll();
      },
      child: SizedBox(
        height: 20,
        child: SingleChildScrollView(
          controller: _controller,
          scrollDirection: Axis.horizontal,
          physics: const NeverScrollableScrollPhysics(),
          child: Text(
            widget.text,
            maxLines: 1,
            overflow: _hovered ? TextOverflow.visible : TextOverflow.ellipsis,
            style: widget.style,
          ),
        ),
      ),
    );
  }
}

class _BookAuthorDetailData {
  final String authorName;
  final String? biography;
  final String? photoUrl;
  final List<_AuthorBookEntry> books;

  const _BookAuthorDetailData({
    required this.authorName,
    required this.biography,
    required this.photoUrl,
    required this.books,
  });
}

class _AuthorBookEntry {
  final String title;
  final int? year;
  final String? overview;
  final String? coverUrl;
  final String? sourceKey;
  final bool inLibrary;
  final String? itemId;

  const _AuthorBookEntry({
    required this.title,
    required this.year,
    required this.overview,
    required this.coverUrl,
    required this.sourceKey,
    required this.inLibrary,
    required this.itemId,
  });

  factory _AuthorBookEntry.fromLibraryItem(
    AggregatedItem item,
    ImageApi imageApi,
  ) {
    final tag = item.primaryImageTag;
    final coverUrl = tag == null
        ? null
        : imageApi.getPrimaryImageUrl(item.id, maxHeight: 300, tag: tag);

    return _AuthorBookEntry(
      title: item.name,
      year: item.productionYear,
      overview: item.overview,
      coverUrl: coverUrl,
      sourceKey: item.providerIds['OpenLibrary'],
      inLibrary: true,
      itemId: item.id,
    );
  }
}

class _DolbyVisionPlayDecision {
  final bool forceTranscode;
  final DolbyVisionFallbackBehavior? rememberBehavior;

  const _DolbyVisionPlayDecision({
    required this.forceTranscode,
    this.rememberBehavior,
  });
}

class _HorizontalActionRow extends StatefulWidget {
  final List<Widget> children;
  final double spacing;
  final double? buttonWidth;
  final AlignmentGeometry alignment;
  final CrossAxisAlignment crossAxisAlignment;

  const _HorizontalActionRow({
    required this.children,
    required this.spacing,
    this.buttonWidth,
    this.alignment = AlignmentDirectional.centerStart,
    this.crossAxisAlignment = CrossAxisAlignment.center,
  });

  @override
  State<_HorizontalActionRow> createState() => _HorizontalActionRowState();
}

class _HorizontalActionRowState extends State<_HorizontalActionRow> {
  final ScrollController _scrollController = ScrollController();
  bool _canScrollLeft = false;
  bool _canScrollRight = false;
  bool _hasOverflow = false;
  int _fitCount = 1;
  double _effectiveButtonWidth = 108.0;
  Key? _focusedChildKey;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_updateScrollMetrics);
    WidgetsBinding.instance.addPostFrameCallback((_) => _updateScrollMetrics());
  }

  @override
  void didUpdateWidget(covariant _HorizontalActionRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _updateScrollMetrics();
      // A focused button shifts when the ones before it come and go, and it's
      // only scrolled to when focus moves, so it could slide out of view.
      final key = _focusedChildKey;
      if (key == null) return;
      final index = widget.children.indexWhere((child) => child.key == key);
      if (index >= 0) _scrollToIndex(index);
    });
  }

  @override
  void dispose() {
    _scrollController.removeListener(_updateScrollMetrics);
    _scrollController.dispose();
    super.dispose();
  }

  void _updateScrollMetrics() {
    if (!mounted || !_scrollController.hasClients) return;
    final position = _scrollController.position;
    if (!position.hasContentDimensions) return;
    final maxScroll = position.maxScrollExtent;
    final hasOverflow = maxScroll > 0;
    final canLeft = position.pixels > 0;
    final canRight = position.pixels < maxScroll;
    if (hasOverflow != _hasOverflow ||
        canLeft != _canScrollLeft ||
        canRight != _canScrollRight) {
      setState(() {
        _hasOverflow = hasOverflow;
        _canScrollLeft = canLeft;
        _canScrollRight = canRight;
      });
    }
  }

  void _scrollToIndex(int index) {
    if (!mounted || !_scrollController.hasClients) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _scrollController.hasClients) _scrollToIndex(index);
      });
      return;
    }
    final stride = _effectiveButtonWidth + widget.spacing;
    final visibleContentWidth =
        _fitCount * _effectiveButtonWidth + (_fitCount - 1) * widget.spacing;
    final currentOffset = _scrollController.offset;
    final bStart = index * stride;
    final bEnd = bStart + _effectiveButtonWidth;

    if (bStart >= currentOffset - 1.0 &&
        bEnd <= currentOffset + visibleContentWidth + 1.0) {
      return;
    }

    double targetOffset;
    if (bEnd > currentOffset + visibleContentWidth) {
      targetOffset = (index - _fitCount + 1) * stride;
    } else {
      targetOffset = index * stride;
    }

    final maxOffset = _scrollController.position.maxScrollExtent;
    targetOffset = targetOffset.clamp(0.0, maxOffset);

    _scrollController.animateTo(
      targetOffset,
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
    );
  }

  void _scrollByButtons(int count) {
    if (!_scrollController.hasClients) return;
    final stride = _effectiveButtonWidth + widget.spacing;
    final current = _scrollController.offset;
    final targetIndex = ((current + count * stride) / stride).round();
    final maxOffset = _scrollController.position.maxScrollExtent;
    final maxIndex = (maxOffset / stride).ceil();
    final clampedIndex = targetIndex.clamp(0, maxIndex);
    final target = (clampedIndex * stride).clamp(0.0, maxOffset);
    _scrollController.animateTo(
      target,
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final showDesktopChevrons =
        _hasOverflow && PlatformDetection.useDesktopUi && !PlatformDetection.isTV;

    final scrollRow = NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        _updateScrollMetrics();
        return false;
      },
      child: SingleChildScrollView(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        physics: PlatformDetection.isTV
            ? const NeverScrollableScrollPhysics()
            : const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: widget.crossAxisAlignment,
            children: [
              for (var i = 0; i < widget.children.length; i++) ...[
                if (i > 0) SizedBox(width: widget.spacing),
                Focus(
                  // Lets a button's element follow it when the ones before it
                  // come and go.
                  key: widget.children[i].key,
                  canRequestFocus: false,
                  skipTraversal: true,
                  onFocusChange: (focused) {
                    final key = widget.children[i].key;
                    if (focused) {
                      _focusedChildKey = key;
                      _scrollToIndex(i);
                    } else if (_focusedChildKey == key) {
                      _focusedChildKey = null;
                    }
                  },
                  child: widget.children[i],
                ),
              ],
            ],
          ),
        ),
      ),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        WidgetsBinding.instance.addPostFrameCallback((_) => _updateScrollMetrics());

        final isMobile = _isCompact(context);
        final desktopScale = _desktopUiScale();
        final double bWidth = widget.buttonWidth ??
            (isMobile ? 80.0 : 108.0 * desktopScale);
        final double spacing = widget.spacing;
        _effectiveButtonWidth = bWidth;

        const double horizontalPadding = 14.0;
        const double totalPadding = horizontalPadding * 2;

        final double stride = bWidth + spacing;
        // With no width limit there's nothing to scroll, so every button fits.
        int fitCount = constraints.hasBoundedWidth
            ? ((constraints.maxWidth - totalPadding + spacing) / stride).floor()
            : widget.children.length;
        fitCount = fitCount.clamp(1, widget.children.length);
        _fitCount = fitCount;

        final double snappedInnerWidth =
            fitCount * bWidth + (fitCount - 1) * spacing;
        final double pillWidth = snappedInnerWidth + totalPadding;

        Widget pillRow = scrollRow;
        if (_hasOverflow) {
          pillRow = Container(
            width: pillWidth,
            clipBehavior: Clip.antiAlias,
            padding: const EdgeInsets.symmetric(horizontal: horizontalPadding, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.32),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.15),
                width: 1.0,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.25),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: scrollRow,
          );
        }

        if (!showDesktopChevrons) {
          return Align(
            alignment: widget.alignment,
            child: pillRow,
          );
        }

        final int chevronStep = fitCount >= 5 ? 3 : (fitCount >= 3 ? 2 : 1);

        return Align(
          alignment: widget.alignment,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: pillWidth,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Focus(
                      canRequestFocus: false,
                      skipTraversal: true,
                      descendantsAreFocusable: false,
                      child: IconButton(
                        icon: const Icon(Icons.chevron_left),
                        onPressed: _canScrollLeft
                            ? () => _scrollByButtons(-chevronStep)
                            : null,
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                    Focus(
                      canRequestFocus: false,
                      skipTraversal: true,
                      descendantsAreFocusable: false,
                      child: IconButton(
                        icon: const Icon(Icons.chevron_right),
                        onPressed: _canScrollRight
                            ? () => _scrollByButtons(chevronStep)
                            : null,
                        visualDensity: VisualDensity.compact,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              pillRow,
            ],
          ),
        );
      },
    );
  }
}

class DetailActionButtonsState extends State<DetailActionButtons> {
  int? get _selectedAudioIndex => viewModel.selectedAudioIndex;
  set _selectedAudioIndex(int? value) => viewModel.selectedAudioIndex = value;

  int? get _selectedSubtitleIndex => viewModel.selectedSubtitleIndex;
  set _selectedSubtitleIndex(int? value) =>
      viewModel.selectedSubtitleIndex = value;

  bool _localExpanded = false;
  bool get _expanded => widget.actionsExpanded ?? _localExpanded;
  set _expanded(bool val) {
    if (widget.onActionsExpandedChanged != null) {
      widget.onActionsExpandedChanged!(val);
    } else {
      setState(() => _localExpanded = val);
    }
  }

  bool _playLaunchInFlight = false;
  // Static so a page drawing these buttons twice still asks only once.
  static ({String key, Future<List<Map<String, dynamic>>> intros})?
  _earlyIntros;
  static const _indexPrefetchDelay = Duration(milliseconds: 1500);
  Timer? _indexPrefetchTimer;
  String? _indexPrefetchKey;
  bool _autoPlayTriggered = false;
  bool _availableOffline = false;
  DownloadService? _downloadService;
  StreamSubscription<Object?>? _userSub;
  final FocusNode _localTvPlayFocusNode = FocusNode(
    debugLabel: 'detail_play_button',
  );
  final FocusNode _overflowMoreFocusNode = FocusNode(
    debugLabel: 'detail_more_button',
  );
  final FocusNode _overflowFirstExtraFocusNode = FocusNode(
    debugLabel: 'detail_overflow_first_extra',
  );
  final List<FocusNode> _primaryFocusNodes = [];
  final List<FocusNode> _extraFocusNodes = [];

  FocusNode _primaryFocusNode(int index) {
    if (index == 0) return _tvPlayFocusNode;
    final listIndex = index - 1;
    while (_primaryFocusNodes.length <= listIndex) {
      _primaryFocusNodes.add(
        FocusNode(debugLabel: 'primary_btn_${_primaryFocusNodes.length + 1}'),
      );
    }
    return _primaryFocusNodes[listIndex];
  }

  /// Focus nodes of the row's actions, one per action rather than per slot.
  /// An action that comes or goes (Restart once the resume point is cleared)
  /// shifts the slots after it, and a node tied to a slot would leave focus on
  /// whichever button slid under it.
  final Map<Object, FocusNode> _actionFocusNodes = {};

  /// What sits in each slot of the first and second row in the last build.
  List<Object> _rowPrimaryIds = const [];
  List<Object> _rowExtraIds = const [];

  /// The node each action was given in the last build.
  Map<Object, FocusNode> _nodeByAction = const {};

  FocusNode _actionFocusNode(Object id) => _actionFocusNodes.putIfAbsent(
    id,
    () => FocusNode(debugLabel: 'detail_action_$id'),
  );

  /// Returns the focus node for extra-row button [index], matching the same
  /// logic used when assigning focus nodes during build so index 0 always
  /// resolves to [widget.extraFirstFocusNode] when provided.
  FocusNode _extraFocusNode(int index) {
    if (index == 0 && widget.extraFirstFocusNode != null) {
      return widget.extraFirstFocusNode!;
    }
    if (index < _rowExtraIds.length) {
      return _actionFocusNode(_rowExtraIds[index]);
    }
    while (_extraFocusNodes.length <= index) {
      _extraFocusNodes.add(
        FocusNode(debugLabel: 'extra_btn_${_extraFocusNodes.length}'),
      );
    }
    return _extraFocusNodes[index];
  }

  void _focusSecondRowButton(int index, int extraCount) {
    if (extraCount <= 0) return;
    final targetIndex = index.clamp(0, extraCount - 1);
    _extraFocusNode(targetIndex).requestFocus();
  }

  /// Resolves the focus node for primary-row button [index] in a full (non-
  /// overflow) row, where the last slot shares the right-edge node.
  FocusNode _primaryNodeAt(int index, int count) {
    if (index == 0) return widget.tvPlayFocusNode ?? _primaryFocusNode(0);
    if (index == count - 1) {
      return widget.actionRowRightFocusNode ?? _primaryNodePlain(index);
    }
    return _primaryNodePlain(index);
  }

  /// Resolves the focus node for primary-row button [index] in an overflow row,
  /// where the More button owns the right-edge node separately.
  FocusNode _primaryNodePlain(int index) {
    if (index == 0) return widget.tvPlayFocusNode ?? _primaryFocusNode(0);
    if (index < _rowPrimaryIds.length) {
      return _actionFocusNode(_rowPrimaryIds[index]);
    }
    return _primaryFocusNode(index);
  }

  /// Focuses the nearest mounted button along [nodeAt], scanning from [from] by
  /// [step]. Skips slots that currently render nothing (unattached focus node),
  /// e.g. the hidden delete-download action, so the d-pad chain is never
  /// stranded on an invisible button. A node keeps its context after its
  /// button goes away, so check that the context is still mounted.
  bool _focusAdjacent(
    FocusNode Function(int) nodeAt,
    int from,
    int step,
    int count,
  ) {
    for (var i = from; i >= 0 && i < count; i += step) {
      final node = nodeAt(i);
      if (node.context?.mounted == true) {
        node.requestFocus();
        return true;
      }
    }
    return false;
  }

  void _focusFirstRowButton(int index, int primaryCount) {
    final targetIndex = index.clamp(0, primaryCount - 1);
    _primaryNodePlain(targetIndex).requestFocus();
  }

  String? _tvPlayFocusAppliedForItemId;
  String? _tvPlayFocusRetryItemId;
  bool _rowHasFocus = false;

  FocusNode get _tvPlayFocusNode =>
      widget.tvPlayFocusNode ?? _localTvPlayFocusNode;

  ItemDetailViewModel get viewModel => widget.viewModel;

  @override
  void initState() {
    super.initState();
    if (GetIt.instance.isRegistered<DownloadService>()) {
      _downloadService = GetIt.instance<DownloadService>();
      _downloadService!.addListener(_onDownloadChanged);
    }
    _userSub = GetIt.instance<UserRepository>().currentUserStream.listen((_) {
      if (!mounted) return;
      setState(() {});
    });
    _checkOffline();
    _loadRecordingOwners();
    _maybeStartIntrosLookup();
    _maybeFindCopies();
    _maybeScheduleIndexPrefetch();
    _maybeTriggerAutoPlay();
  }

  @override
  void dispose() {
    _downloadService?.removeListener(_onDownloadChanged);
    _recordingOwners?.removeListener(_onOwnersChanged);
    _userSub?.cancel();
    _indexPrefetchTimer?.cancel();
    _localTvPlayFocusNode.dispose();
    _overflowMoreFocusNode.dispose();
    _overflowFirstExtraFocusNode.dispose();
    for (final node in _primaryFocusNodes) {
      node.dispose();
    }
    for (final node in _extraFocusNodes) {
      node.dispose();
    }
    for (final node in _actionFocusNodes.values) {
      node.dispose();
    }
    super.dispose();
  }

  _DetailActionButton _copyActionButton(
    _DetailActionButton button, {
    VoidCallback? onFocused,
    VoidCallback? onArrowUp,
    VoidCallback? onArrowDown,
    VoidCallback? onArrowLeft,
    VoidCallback? onArrowRight,
    FocusNode? focusNode,
    bool? autofocus,
    bool? suppressAutoScrollToTop,
  }) {
    return _DetailActionButton(
      label: button.label,
      icon: button.icon,
      iconBuilder: button.iconBuilder,
      onPressed: button.onPressed,
      onLongPress: button.onLongPress,
      onFocused: onFocused ?? button.onFocused,
      onArrowUp: onArrowUp ?? button.onArrowUp,
      onArrowDown: onArrowDown ?? button.onArrowDown,
      onArrowLeft: onArrowLeft ?? button.onArrowLeft,
      onArrowRight: onArrowRight ?? button.onArrowRight,
      isActive: button.isActive,
      activeColor: button.activeColor,
      focusNode: focusNode ?? button.focusNode,
      autofocus: autofocus ?? button.autofocus,
      neonAccentColor: button.neonAccentColor,
      suppressAutoScrollToTop:
          suppressAutoScrollToTop ?? button.suppressAutoScrollToTop,
      isPrimary: button.isPrimary,
    );
  }

  /// Applies the row's per-slot focus node and arrow wiring to any action
  /// widget, including the download/delete wrappers that are not themselves
  /// _DetailActionButtons (without this they never join the d-pad chain).
  Widget _wireButton(
    Widget button, {
    VoidCallback? onFocused,
    VoidCallback? onArrowUp,
    VoidCallback? onArrowDown,
    VoidCallback? onArrowLeft,
    VoidCallback? onArrowRight,
    FocusNode? focusNode,
    bool? autofocus,
    bool? suppressAutoScrollToTop,
  }) {
    if (button is _DetailActionButton) {
      return _copyActionButton(
        button,
        onFocused: onFocused,
        onArrowUp: onArrowUp,
        onArrowDown: onArrowDown,
        onArrowLeft: onArrowLeft,
        onArrowRight: onArrowRight,
        focusNode: focusNode,
        autofocus: autofocus,
        suppressAutoScrollToTop: suppressAutoScrollToTop,
      );
    }
    if (button is _DownloadButton) {
      return _DownloadButton(
        item: button.item,
        resolveAudioStreamIndex: button.resolveAudioStreamIndex,
        viewModel: button.viewModel,
        focusNode: focusNode,
        onFocused: onFocused,
        onArrowUp: onArrowUp,
        onArrowDown: onArrowDown,
        onArrowLeft: onArrowLeft,
        onArrowRight: onArrowRight,
        suppressAutoScrollToTop: suppressAutoScrollToTop ?? false,
      );
    }
    if (button is _DeleteDownloadButton) {
      return _DeleteDownloadButton(
        item: button.item,
        focusNode: focusNode,
        onFocused: onFocused,
        onArrowUp: onArrowUp,
        onArrowDown: onArrowDown,
        onArrowLeft: onArrowLeft,
        onArrowRight: onArrowRight,
        suppressAutoScrollToTop: suppressAutoScrollToTop ?? false,
      );
    }
    return button;
  }

  NouveauAction _toNouveauAction(
    _DetailActionButton button, {
    FocusNode? focusNode,
    VoidCallback? onFocused,
    VoidCallback? onArrowUp,
    VoidCallback? onArrowDown,
    VoidCallback? onArrowLeft,
    VoidCallback? onArrowRight,
    double? progress,
    String? trailingLabel,
  }) {
    return NouveauAction(
      label: button.label,
      icon: button.icon,
      iconBuilder: button.iconBuilder,
      onPressed: button.onPressed,
      onLongPress: button.onLongPress,
      onFocused: onFocused ?? button.onFocused,
      onArrowUp: onArrowUp ?? button.onArrowUp,
      onArrowDown: onArrowDown ?? button.onArrowDown,
      onArrowLeft: onArrowLeft ?? button.onArrowLeft,
      onArrowRight: onArrowRight ?? button.onArrowRight,
      focusNode: focusNode ?? button.focusNode,
      autofocus: button.autofocus,
      isActive: button.isActive,
      activeColor: button.activeColor,
      progress: progress,
      trailingLabel: trailingLabel,
    );
  }

  bool _tryFocusSidebar() {
    if (GetIt.instance<UserPreferences>().get(UserPreferences.navbarPosition) !=
        NavbarPosition.left) {
      return false;
    }
    final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
    if (focusNavbar != null) {
      focusNavbar();
      return true;
    }
    return FocusScope.of(context).previousFocus();
  }

  void _focusSidebar() {
    _tryFocusSidebar();
  }

  void _focusTarget(FocusNode? target, {double alignment = 0.2}) {
    if (target == null) {
      if (GetIt.instance<UserPreferences>().get(
            UserPreferences.navbarPosition,
          ) ==
          NavbarPosition.top) {
        NavigationLayout.focusNavbarNotifier.value?.call();
      }
      return;
    }

    final requestFocus = widget.onRequestFocus;
    if (requestFocus != null) {
      final result = requestFocus(target);
      if (result != KeyEventResult.ignored) {
        return;
      }
    }

    if (target.context?.mounted != true) {
      if (GetIt.instance<UserPreferences>().get(
            UserPreferences.navbarPosition,
          ) ==
          NavbarPosition.top) {
        NavigationLayout.focusNavbarNotifier.value?.call();
      }
      return;
    }

    if (target.canRequestFocus) {
      target.requestFocus();
      if (target.context
              ?.findAncestorWidgetOfExactType<ExpandableBiography>() !=
          null) {
        return;
      }
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final targetContext = target.context;
        if (targetContext == null) return;
        Scrollable.ensureVisible(
          targetContext,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          alignment: alignment,
          alignmentPolicy: ScrollPositionAlignmentPolicy.explicit,
        );
      });
    }
  }

  void _focusDownTarget() {
    _focusTarget(widget.downTarget, alignment: 0.42);
  }

  /// A full width Play sits over the other buttons rather than beside them,
  /// so Right from it leaves the row when the host has somewhere to send it.
  bool get _rightFromPlayLeavesRow =>
      widget.fullWidthPrimary && widget.onArrowRightAtEnd != null;

  /// The width both button kinds are laid out at when focused, and the one the
  /// circles are actually capped to.
  static const _modernFocusedFloor = 200.0;

  /// The narrowest the focused Play pill is drawn at, below
  /// [_modernFocusedFloor] so a short label does not reserve the width of a
  /// long one.
  static const _modernPlayFocusedFloor = 140.0;

  /// The width the focused Play pill actually takes, which is its label plus
  /// the icon, the gap and the padding around them. Bounded by the same cap
  /// the pill is drawn within, so a label too long to fit is measured at the
  /// width it ends up ellipsised to rather than the width it wanted.
  double _modernPlayFocusedWidth(String? label) {
    final scale = _modernButtonScale(context);
    if (label == null) return _modernFocusedFloor * scale;
    // Matching what _buildModernChild lays out around the label.
    final iconWidth = 54.0 * scale - 4; // height - 4
    final iconGap = 6.0 * scale;
    final horizontalPadding = 22.0 * scale; // left (6) + right (16)
    const borderWidth = 5.0; // showHighlight ? 2.5 * 2
    final painter = TextPainter(
      text: TextSpan(
        text: label,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          fontWeight: FontWeight.bold,
          fontSize: 13,
          height: 1.1,
        ),
      ),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
    )..layout();
    final measured =
        painter.width + iconWidth + iconGap + horizontalPadding + borderWidth;
    painter.dispose();
    return measured.clamp(
      _modernPlayFocusedFloor * scale,
      _modernFocusedFloor * scale,
    );
  }

  /// The widest a modern row of [buttonCount] buttons can get. One button
  /// holds focus and every grown button stops at the same cap, so the widest
  /// row is that cap plus the rest at rest, and Play rests wider than a
  /// circle. Counting Play grown as well describes a row that cannot happen
  /// and sends buttons to the overflow menu that had room to stay.
  ///
  /// Public for the width tests. Every production caller lives in this file.
  @visibleForTesting
  static double modernRowWorstWidth(
    int buttonCount,
    double spacing,
    double playFocused, {
    double scale = 1.0,
  }) {
    final playResting = 54.0 * scale;
    final circleResting = 52.0 * scale;
    final circleFocused = _modernFocusedFloor * scale;

    final circles = buttonCount - 1;
    if (circles <= 0) return playFocused;

    return circles * spacing +
        circleFocused +
        playResting +
        (circles - 1) * circleResting;
  }

  void _focusUpTarget() {
    final upTarget = widget.upTarget;
    if (upTarget != null &&
        upTarget.context?.mounted == true &&
        upTarget.canRequestFocus) {
      upTarget.requestFocus();
    } else if (NavigationLayout.focusNavbarNotifier.value != null) {
      final isAlbumOrPlaylist =
          widget.viewModel.item?.type == 'MusicAlbum' ||
          widget.viewModel.item?.type == 'Playlist';
      if (!isAlbumOrPlaylist) {
        NavigationLayout.focusNavbarNotifier.value?.call();
      }
    } else {
      _focusTarget(widget.upTarget);
    }
  }

  void _ensureOverflowButtonVisible(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        alignment: 0.82,
        alignmentPolicy: ScrollPositionAlignmentPolicy.explicit,
      );
    });
  }

  /// [node] defaults to Play's. A person page leads with Favorite instead.
  void _ensureTvPlayFocus(String itemId, {FocusNode? node}) {
    if (PlatformDetection.useMobileUi) return;
    // Marquee swaps rows as episodes are picked and claims Play once itself.
    if (widget.marqueeStyle) return;
    if (_tvPlayFocusAppliedForItemId == itemId) return;
    // Every build asks until focus lands, so only the first one retries.
    if (_tvPlayFocusRetryItemId == itemId) return;
    _tvPlayFocusRetryItemId = itemId;
    _tryRequestPlayFocus(itemId, 0, node);
  }

  void _tryRequestPlayFocus(String itemId, int attempt, FocusNode? target) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _tvPlayFocusRetryItemId != itemId) return;
      // Inside the retry rather than on the way in, since it runs for
      // seconds and a panel can open partway through it.
      if (!canClaimInitialFocus(context)) {
        _tvPlayFocusRetryItemId = null;
        return;
      }
      final node = target ?? _tvPlayFocusNode;
      if (node.context != null && node.canRequestFocus) node.requestFocus();
      // The request lands in a microtask. Checking after it, rather than on
      // the next try, keeps an arrow pressed in between from being undone.
      scheduleMicrotask(() {
        if (!mounted || _tvPlayFocusRetryItemId != itemId) return;
        final landed = node.hasFocus;
        if (landed) _tvPlayFocusAppliedForItemId = itemId;
        if (landed || !PlatformDetection.isTV || attempt + 1 >= 60) {
          _tvPlayFocusRetryItemId = null;
          return;
        }
        Future<void>.delayed(const Duration(milliseconds: 50), () {
          if (!mounted) return;
          _tryRequestPlayFocus(itemId, attempt + 1, target);
        });
      });
    });
  }

  void _onDownloadChanged() => _checkOffline();

  /// The download service notifies on every progress tick, so only rebuild
  /// when the resolved offline availability actually changes.
  Future<void> _checkOffline() async {
    final item = viewModel.item;
    if (item == null || !_isDownloadable(item.type)) return;
    final repo = GetIt.instance<OfflineRepository>();

    bool available;
    if (item.type == 'Season' || item.type == 'Series') {
      final episodes = item.type == 'Season'
          ? await repo.getSeasonEpisodes(item.id)
          : await repo.getSeriesEpisodes(item.id);
      available = episodes.any(
        (e) => e.downloadStatus == 2 && e.localFilePath != null,
      );
    } else {
      final row = await repo.getItem(item.id);
      available = row != null && row.downloadStatus == 2;
    }

    if (mounted && available != _availableOffline) {
      setState(() => _availableOffline = available);
    }
  }

  /// The actions behind More, as of the last build.
  List<Widget> _overflowButtons = const [];

  /// Opens the More menu, as its button does, for a style that offers it
  /// elsewhere too (Marquee's long press on a season poster). Does nothing
  /// when every action fits on the row.
  void openOverflowMenu() {
    if (!mounted || !widget.overflowAsMenu) return;
    unawaited(_showOverflowMenu(context, _overflowButtons));
  }

  /// Spotlight overflow: opens the remaining actions as a popup menu. Each
  /// row invokes the original button's handler after the menu closes, so no
  /// action logic is duplicated. Focus returns to the ellipsis through the
  /// dialog's focus-restore wrapper.
  Future<void> _showOverflowMenu(
    BuildContext context,
    List<Widget> extraButtons,
  ) async {
    final l10n = AppLocalizations.of(context);
    final actions = <_DetailActionButton>[
      for (final btn in extraButtons)
        ?_actionForOverflow(context, btn),
    ];
    if (actions.isEmpty) return;
    final selected = await showStyledPlayerDialog<VoidCallback>(
      context,
      title: l10n.spotlightMoreActions,
      builder: (dialogContext) => ListView.builder(
        shrinkWrap: true,
        itemCount: actions.length,
        itemBuilder: (rowContext, index) {
          final action = actions[index];
          return _SpotlightOverflowTile(
            action: action,
            autofocus: index == 0,
            onTap: () => Navigator.pop(rowContext, action.onPressed),
            onLongPress: action.onLongPress == null
                ? null
                : () => Navigator.pop(rowContext, action.onLongPress),
          );
        },
      ),
    );
    if (selected != null) {
      // Let the pop and focus restore settle first, since several actions
      // immediately open a dialog of their own.
      WidgetsBinding.instance.addPostFrameCallback((_) => selected());
    }
  }

  _DetailActionButton? _actionForOverflow(
    BuildContext context,
    Widget button,
  ) {
    if (button is _DetailActionButton) {
      return button;
    }
    if (button is _DownloadButton) {
      return _buildDownloadDetailAction(
        context,
        button.item,
        button.resolveAudioStreamIndex,
      );
    }
    if (button is _DeleteDownloadButton) {
      return _buildDeleteDetailAction(context, button.item);
    }
    return null;
  }

  _DetailActionButton _buildDownloadDetailAction(
    BuildContext context,
    AggregatedItem item,
    int? Function()? resolveAudioStreamIndex,
  ) {
    final l10n = AppLocalizations.of(context);
    final downloadService = GetIt.instance.isRegistered<DownloadService>()
        ? GetIt.instance<DownloadService>()
        : null;
    final progress = downloadService?.activeDownloads[item.id];
    final batch = downloadService?.batchProgressFor(item.id);

    if (progress != null && !progress.isComplete && progress.error == null) {
      final label = progress.isFinalizing
          ? l10n.finalizingDownload
          : progress.isQueued
          ? l10n.queuedDownload
          : progress.progress >= 0
          ? '${(progress.progress * 100).toInt()}%'
          : progress.bytesReceived > 0
          ? '${(progress.bytesReceived / 1048576).toStringAsFixed(1)} MB'
          : '…';
      return _DetailActionButton(
        label: label,
        icon: Icons.close,
        onPressed: () => downloadService?.cancelDownload(item.id),
        isActive: true,
        activeColor: AppColorScheme.accent,
      );
    }

    if (batch != null) {
      return _DetailActionButton(
        label: _DownloadButtonState._batchLabel(batch),
        icon: Icons.close,
        onPressed: () => downloadService!.cancelBatch(item.id),
        isActive: true,
        activeColor: AppColorScheme.accent,
      );
    }

    if (_availableOffline || (progress != null && progress.isComplete)) {
      return _DetailActionButton(
        label: l10n.downloaded,
        icon: Icons.download_done,
        isActive: true,
        activeColor: const Color(0xFF4CAF50),
        onPressed: () {
          if (downloadService != null) {
            _DownloadButton.showDownloadOptions(
              context,
              item,
              downloadService,
              audioStreamIndex: resolveAudioStreamIndex?.call(),
            );
          }
        },
      );
    }

    return _DetailActionButton(
      label: l10n.download,
      icon: Icons.download_for_offline,
      onPressed: () {
        if (downloadService != null) {
          _DownloadButton.showDownloadOptions(
            context,
            item,
            downloadService,
            audioStreamIndex: resolveAudioStreamIndex?.call(),
          );
        }
      },
    );
  }

  _DetailActionButton _buildDeleteDetailAction(
    BuildContext context,
    AggregatedItem item,
  ) {
    final l10n = AppLocalizations.of(context);
    return _DetailActionButton(
      label: l10n.deleteDownloadedFiles,
      icon: Icons.delete_outline,
      onPressed: () => _DeleteDownloadButton.confirmDelete(
        context,
        item,
        onDeleted: () {
          if (mounted) {
            setState(() => _availableOffline = false);
          }
        },
      ),
      isActive: true,
      activeColor: const Color(0xFFFF4757),
    );
  }

  /// The count-based overflow decision, extracted pure so the Spotlight cap
  /// (Play + 3 secondaries + ellipsis, strictly) is pinned by tests.
  ///
  /// [totalButtons] counts every button including the primary Play slot.
  /// On the modern mobile layout the full-width primary sits on its own row,
  /// so it neither occupies a visible slot nor counts toward the split. In
  /// [overflowAsMenu] (Spotlight) mode overflow triggers as soon as one more
  /// button exists than the visible slots hold, even when the ellipsis menu
  /// would hold a single action. Otherwise a row exactly at the cap stays
  /// inline.
  @visibleForTesting
  static ({int visibleCount, bool needsOverflow}) countSplit({
    required int totalButtons,
    required int maxVisible,
    required bool isModernMobile,
    required bool overflowAsMenu,
    required bool countCapped,
  }) {
    final secondaryCount = isModernMobile ? totalButtons - 1 : totalButtons;
    final visibleCount = isModernMobile ? maxVisible : maxVisible - 1;
    final overflowThreshold = overflowAsMenu
        ? (isModernMobile ? visibleCount - 1 : visibleCount)
        : maxVisible;
    return (
      visibleCount: visibleCount,
      needsOverflow: countCapped && secondaryCount > overflowThreshold,
    );
  }

  /// Whether a Series or Season row puts its everyday buttons inline and only
  /// the management ones behind More. The Modern mobile layout, the
  /// menu-overflow (Spotlight) mode, a button count the user picked and an
  /// order the user arranged all use the count split instead, the same as
  /// every other type. The management split ignores the order, so a button
  /// moved to the front would still end up behind More.
  @visibleForTesting
  static bool usesTwoColumnLayout({
    required String? itemType,
    required bool isModernMobile,
    required bool overflowAsMenu,
    required int buttonLimit,
    required bool userArranged,
  }) =>
      (itemType == 'Series' || itemType == 'Season') &&
      !isModernMobile &&
      !overflowAsMenu &&
      buttonLimit == 0 &&
      !userArranged;

  /// How a modern row of [width] lays out the circles under a full-width
  /// Play: how many share the line, the ellipsis among them, and the gap that
  /// spreads a full line to end flush with Play's edge. The gap may close to
  /// three quarters of the usual one to fit one more circle.
  @visibleForTesting
  static ({int circles, double spacing}) stackedRowLayout(
    double width, {
    double scale = 1.0,
  }) {
    final slot = 52.0 * scale;
    final usual = 8.0 * scale;
    final tightest = usual * 0.75;
    // A column exactly n slots wide can land a hair under n at some scales.
    final fit = ((width + tightest) / (slot + tightest) + 1e-6).floor();
    if (fit < 2) return (circles: fit < 1 ? 1 : fit, spacing: usual);
    // A hair under the exact gap, so rounding never pushes the last circle
    // onto a line of its own.
    final spacing = (width - fit * slot) / (fit - 1) - 0.01;
    return (circles: fit, spacing: spacing);
  }

  /// How many buttons a modern row of [width] holds with Play inline and the
  /// ellipsis at the end, measured with one circle grown to its widest so
  /// moving focus along the row never wraps it.
  @visibleForTesting
  static int inlineRowCapacity(
    double width,
    double spacing, {
    double scale = 1.0,
  }) {
    final grown = _modernFocusedFloor * scale;
    var count = 1;
    while (count < 50 &&
        modernRowWorstWidth(count + 1, spacing, grown, scale: scale) <=
            width) {
      count++;
    }
    return count;
  }

  /// The count that fits the host's column on a desktop or TV: the [stacked]
  /// line under a full-width Play plus Play's own slot when there is one, or
  /// what an ellipsis row holds inline with Play. Null when the host gives no
  /// width, for an inline row that expands its extras, and on a compact
  /// layout, which keeps the host's count.
  int? _rowFit(
    BuildContext context,
    ({int circles, double spacing})? stacked, {
    required bool hasPrimary,
  }) {
    if (stacked != null) return stacked.circles + (hasPrimary ? 1 : 0);
    final width = widget.rowMaxWidth;
    if (!widget.modernStyle ||
        !widget.overflowAsMenu ||
        width == null ||
        _isCompact(context)) {
      return null;
    }
    final scale = _desktopUiScale();
    return inlineRowCapacity(width, 8.0 * scale, scale: scale);
  }

  /// [stackedRowLayout] for this row, or null when Play doesn't span a
  /// column the host measured, or the layout is compact.
  ({int circles, double spacing})? _stackedLayout(BuildContext context) {
    final width = widget.rowMaxWidth;
    if (!widget.modernStyle ||
        !widget.fullWidthPrimary ||
        width == null ||
        _isCompact(context)) {
      return null;
    }
    return stackedRowLayout(width, scale: _desktopUiScale());
  }

  int _calculateMaxVisibleButtons(BuildContext context, int? fit) {
    final override = widget.maxVisibleButtonsOverride;
    if (override != null || fit != null) {
      final count = override == null
          ? fit!
          : (fit == null || override < fit ? override : fit);
      return count > 2 ? count : 2;
    }
    final prefs = GetIt.instance<UserPreferences>();
    final prefLimit = prefs.get(UserPreferences.detailButtonsMaxVisible);
    if (prefLimit > 0) {
      final target = prefLimit + 1;
      return target > 2 ? target : 2;
    }
    if (PlatformDetection.isTV) {
      final maxItems = widget.modernStyle ? 11 : 7;
      final desktopScale = _desktopUiScale();
      final maxTVButtons = (maxItems / desktopScale).floor();
      return maxTVButtons > 2 ? maxTVButtons : 2;
    }
    final screenWidth = MediaQuery.sizeOf(context).width;
    final compact =
        (widget.modernStyle && _isCompact(context)) ||
        !_useDesktopDetailLayout(context);
    final desktopScale = _desktopUiScale();
    // On mobile, secondary buttons are labelled vertical tiles 66 wide; the
    // spacing and content padding below mirror the real layout exactly so the
    // row packs as many tiles as physically fit before the rest fold into More.
    final buttonWidth = compact ? 66.0 : 108.0 * desktopScale;
    final spacing = compact ? 4.0 : 8.0 * desktopScale;
    final horizontalPadding = compact ? 40.0 : 64.0;

    final availableWidth = screenWidth - horizontalPadding;
    final maxButtons = ((availableWidth + spacing) / (buttonWidth + spacing))
        .floor();

    return maxButtons > 2 ? maxButtons : 2;
  }

  PersonalRatingStyle _personalRatingStyle() {
    final style = GetIt.instance<UserPreferences>().get(
      UserPreferences.personalRatingStyle,
    );
    return viewModel.supportsNumericUserRatings
        ? style
        : PersonalRatingStyle.thumbs;
  }

  int _personalRatingIntervals() =>
      _personalRatingStyle() != PersonalRatingStyle.thumbs &&
          viewModel.supportsFractionalRatings
      ? GetIt.instance<UserPreferences>().get(
          UserPreferences.personalRatingIntervals,
        )
      : defaultPersonalRatingIntervals;

  bool? _displayRatingLikes(AggregatedItem item) =>
      item.personalRatingLikes ??
      (item.personalRating == null
          ? null
          : item.personalRating! >= AggregatedItem.likedRatingThreshold);

  String _personalRatingActionLabel(
    AppLocalizations l10n,
    AggregatedItem item,
  ) {
    final rating = item.personalRating;
    switch (_personalRatingStyle()) {
      case PersonalRatingStyle.thumbs:
        // A thumb rating only stores Likes on the server, so the numeric
        // rating alone can't say whether this item was rated.
        final likes = _displayRatingLikes(item);
        if (likes == null) return l10n.rate;
        return likes ? l10n.like : l10n.dislike;
      case PersonalRatingStyle.stars:
        if (rating == null) return l10n.rate;
        return formatPersonalStarActionLabel(
          rating,
          _personalRatingIntervals(),
          l10n.personalRatingOutOfFive('0'),
        );
      case PersonalRatingStyle.numeric:
        return rating == null ? l10n.rate : l10n.personalRatingRated;
    }
  }

  Future<void> _showPersonalRatingDialog(BuildContext context) {
    final item = viewModel.item;
    if (item == null) return Future.value();
    return PersonalRatingDialog.show(
      context,
      style: _personalRatingStyle(),
      intervals: _personalRatingIntervals(),
      rating: item.personalRating,
      likes: _displayRatingLikes(item),
      onSetThumbRating: viewModel.setThumbRating,
      onSetNumericRating: viewModel.setNumericRating,
      onClearRating: viewModel.clearRating,
    );
  }

  RecordingOwnersService? _recordingOwners;
  String? _ownersLookedUpFor;
  // The item whose owners lookup is in flight, and whether owners changed
  // meanwhile (its answer may then be dropped, so one more read follows).
  String? _ownersLookupPendingFor;
  bool _ownersChangedDuringLookup = false;

  /// Whether this recording can be added to the current user's own
  /// recordings: the plugin keeps owners, the owners are known, the user isn't
  /// one, and the item is a recording. A finished recording isn't typed
  /// Recording, so the plugin's word or known owners also count.
  bool _canClaimRecording(AggregatedItem item) {
    final owners = _recordingOwners;
    if (owners == null || !owners.supported) return false;
    if (!ownersCoverServer(item.serverId)) return false;
    if (owners.isMine(OwnedKind.item, item.id) != false) return false;
    return item.type == 'Recording' ||
        owners.isRecording(item.id) == true ||
        owners.ownersOf(OwnedKind.item, item.id).isNotEmpty;
  }

  /// Reads who owns the shown item, once per item. The service is looked up
  /// and listened to once, even before the plugin is known to keep owners, and
  /// that same reference is released in dispose.
  void _loadRecordingOwners() {
    final item = viewModel.item;
    if (item == null || item.isFolder || !ownersCoverServer(item.serverId)) {
      return;
    }
    if (_recordingOwners == null) {
      final getIt = GetIt.instance;
      if (!getIt.isRegistered<RecordingOwnersService>()) return;
      _recordingOwners = getIt<RecordingOwnersService>()
        ..addListener(_onOwnersChanged);
    }
    final owners = _recordingOwners!;
    if (!owners.supported) return;
    if (_ownersLookedUpFor == item.id) return;
    _ownersLookedUpFor = item.id;
    _ownersLookupPendingFor = item.id;
    _ownersChangedDuringLookup = false;
    unawaited(
      owners.lookup(itemIds: [item.id]).catchError((_) {}).then((_) {
        if (_ownersLookupPendingFor != item.id) return;
        _ownersLookupPendingFor = null;
        if (!mounted) return;
        if (_ownersChangedDuringLookup) {
          _ownersChangedDuringLookup = false;
          _rereadOwnersIfUnknown();
        }
        setState(() {});
      }),
    );
  }

  // Reads the shown item's owners again when they aren't known, unless a read
  // for it is already in flight; that read then decides once it answers.
  void _rereadOwnersIfUnknown() {
    final owners = _recordingOwners;
    final item = viewModel.item;
    if (owners == null ||
        !owners.supported ||
        item == null ||
        GetIt.instance<UserRepository>().currentUser == null ||
        owners.isMine(OwnedKind.item, item.id) != null) {
      return;
    }
    if (_ownersLookupPendingFor == item.id) {
      _ownersChangedDuringLookup = true;
      return;
    }
    _ownersLookedUpFor = null;
    _loadRecordingOwners();
  }

  void _onOwnersChanged() {
    if (!mounted) return;
    // Owners dropped (a recording changed) or support arrived late: read them
    // again. A failed lookup doesn't notify, so this can't loop.
    _rereadOwnersIfUnknown();
    setState(() {});
  }

  Future<void> _claimRecording(BuildContext context, AggregatedItem item) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      // The claim goes to the active server, which can change after the
      // button was offered.
      if (!ownersCoverServer(item.serverId)) throw StateError('Another server');
      await joinRecording(OwnedKind.item, item.id);
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.addedToMyRecordings)),
      );
    } catch (_) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.unableToCreateRecording)),
      );
    }
  }

  @override
  void didUpdateWidget(covariant DetailActionButtons oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedMediaSourceId != widget.selectedMediaSourceId ||
        oldWidget.itemId != widget.itemId) {
      _selectedAudioIndex = null;
      _selectedSubtitleIndex = null;
    }
    if (oldWidget.itemId != widget.itemId) {
      _availableOffline = false;
      _checkOffline();
      _loadRecordingOwners();
    }
    // Auto play can be asked for again once the first has been used up.
    if (widget.autoPlay && !oldWidget.autoPlay) _autoPlayTriggered = false;
    _maybeStartIntrosLookup();
    _maybeFindCopies();
    _maybeScheduleIndexPrefetch();
    _maybeTriggerAutoPlay();
  }

  void _syncAudioSelectionFromActivePlayback() {
    final activeAudioIndex = _activePlaybackAudioIndex();
    if (activeAudioIndex != null) {
      _selectedAudioIndex = activeAudioIndex;
    }
  }

  void _syncSubtitleSelectionFromActivePlayback() {
    final activeSubtitleIndex = _activePlaybackSubtitleIndex();
    if (activeSubtitleIndex != null) {
      _selectedSubtitleIndex = activeSubtitleIndex;
    }
  }

  void _maybeTriggerAutoPlay() {
    if (!widget.autoPlay || _autoPlayTriggered) return;

    final item = widget.viewModel.item;
    if (item == null) return;

    _autoPlayTriggered = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      // Consume autoPlay from the current detail route so back navigation
      // doesn't re-trigger playback. The browsed season has to survive the
      // rewrite, or the screen reloads against the item's own season.
      context.replace(
        Destinations.item(
          item.id,
          serverId: item.serverId,
          seasonContext: viewModel.contextSeasonId,
        ),
      );

      final isPhoto = item.type == 'Photo';
      final ws = watchStateOf(item);
      _play(context, item, resume: !isPhoto && ws.hasProgress);
    });
  }

  List<Map<String, dynamic>> _streamsForTrackSelectors(
    AggregatedItem item,
    Map<String, dynamic>? selectedSource,
  ) {
    final manager = GetIt.instance<PlaybackManager>();
    final queued = manager.queueService.currentItem;
    final resolution = manager.currentResolution;
    if (queued?.id == item.id &&
        resolution != null &&
        resolution.mediaStreams.isNotEmpty &&
        !manager.streamsOutdatedFor(item.id)) {
      return resolution.mediaStreams;
    }
    return mediaStreamsForItem(item, selectedSource);
  }

  void _openSubtitleSelector(BuildContext context, AggregatedItem item) {
    final selectedSource = selectedMediaSourceForItem(
      item,
      widget.selectedMediaSourceId,
    );
    final selectorStreams = _streamsForTrackSelectors(item, selectedSource);
    final subtitleStreams = selectorStreams
        .where((s) => s['Type'] == 'Subtitle')
        .toList();
    final audioStreams = selectorStreams
        .where((s) => s['Type'] == 'Audio')
        .toList();
    _showSubtitleSelector(context, item, subtitleStreams, audioStreams);
  }

  bool _isManagementButton(_DetailActionButton button) {
    return button.icon == Icons.check_circle ||
        button.icon == Icons.check_circle_outline ||
        button.icon == Icons.favorite ||
        button.icon == Icons.playlist_add ||
        button.icon == Icons.delete_outline ||
        button.icon == Icons.movie_outlined;
  }

  bool _isSeasonManagementButton(_DetailActionButton button) {
    return button.icon == Icons.check_circle ||
        button.icon == Icons.check_circle_outline ||
        button.icon == Icons.favorite ||
        button.icon == Icons.playlist_add ||
        button.icon == Icons.settings;
  }

  bool _isSeriesManagementButton(_DetailActionButton button) {
    return button.icon == Icons.check_circle ||
        button.icon == Icons.check_circle_outline ||
        button.icon == Icons.favorite ||
        button.icon == Icons.playlist_add ||
        button.icon == Icons.settings ||
        button.icon == Icons.movie_outlined;
  }

  /// The buttons in the order they should be laid out.
  ///
  /// Kids Mode uses its own order rather than the saved arrangement, which
  /// belongs to the parent.
  List<DetailButton> _orderedButtons(UserPreferences prefs) =>
      prefs.get(UserPreferences.kidsModeEnabled)
      ? DetailButton.kidsModeOrder
      : detailButtonLayout.ordered(
          DetailButton.values,
          (button) => button.id,
          prefs,
        );

  // Held back for a moment while the late lookups land, so the row shows with
  // its buttons at once instead of growing one after the rest. It still lays
  // out, so nothing below it moves when it fades in. Focus is kept out too, or
  // OK on a remote would press an invisible Play. The rebuild that shows the
  // row asks for Play's focus again.
  @override
  Widget build(BuildContext context) {
    final settled = viewModel.actionsSettled;
    return ExcludeFocus(
      excluding: !settled,
      child: IgnorePointer(
        ignoring: !settled,
        child: AnimatedOpacity(
          opacity: settled ? 1 : 0,
          duration: const Duration(milliseconds: 100),
          child: _buildActions(context),
        ),
      ),
    );
  }

  Widget _buildActions(BuildContext context) {
    final featuredBook = viewModel.seriesFeaturedBook;
    final item = featuredBook ?? viewModel.item!;
    final l10n = AppLocalizations.of(context);
    // Only grab initial focus when this screen is actually in front. A settings
    // panel change (detail style or theme) rebuilds the details underneath the
    // open panel, and without this guard the play button would autofocus and
    // pull focus off the panel and onto the media page.
    final autofocusPlay =
        !PlatformDetection.useMobileUi && !SettingsPanel.isOpenNotifier.value;

    if (item.type == 'Person') {
      final canFavorite = viewModel.supportsPersonFavorites;
      // On a phone every button is a round tile with its label underneath,
      // Seerr included, rather than one wide Favorite.
      final compact = _isCompact(context);
      // Marquee's person page lists the Seerr credits itself.
      final hasSeerrButton =
          compact &&
          !widget.marqueeStyle &&
          (item.tmdbId?.isNotEmpty ?? false) &&
          GetIt.instance<PluginSyncService>().seerrAvailable;
      final favoriteFocusNode = widget.tvPlayFocusNode ?? _primaryFocusNode(0);
      // Autofocus alone tries once, and misses while the row is still held
      // back. With no heart Display has this node, so it needs the same help.
      if (autofocusPlay) {
        _ensureTvPlayFocus(item.id, node: favoriteFocusNode);
      }
      final normalizedPrimaryButtons = [
        if (canFavorite)
          _DetailActionButton(
            label: item.isFavorite ? l10n.favorited : l10n.favorite,
            icon: Icons.favorite,
            isPrimary: !compact,
            focusNode: favoriteFocusNode,
            autofocus: autofocusPlay,
            onPressed: viewModel.toggleFavorite,
            isActive: item.isFavorite,
            activeColor: const Color(0xFFFF4757),
            onArrowUp:
                NavigationLayout.focusNavbarNotifier.value != null ||
                    widget.upTarget != null
                ? _focusUpTarget
                : null,
            onArrowDown: widget.downTarget != null ? _focusDownTarget : null,
            onArrowLeft: _focusSidebar,
            onArrowRight: () {
              _primaryFocusNode(1).requestFocus();
            },
          ),
        _DetailActionButton(
          label: l10n.display,
          icon: Icons.tune,
          // With no heart, Display takes over its focus.
          focusNode: canFavorite
              ? _primaryFocusNode(1)
              : widget.tvPlayFocusNode ?? _primaryFocusNode(0),
          autofocus: !canFavorite && autofocusPlay,
          onPressed: () {
            showFocusRestoringDialog(
              context: context,
              useRootNavigator: false,
              builder: (_) => PersonDisplaySettingsDialog(
                prefs: GetIt.instance<UserPreferences>(),
              ),
            );
          },
          onArrowUp:
              NavigationLayout.focusNavbarNotifier.value != null ||
                  widget.upTarget != null
              ? _focusUpTarget
              : null,
          onArrowDown: widget.downTarget != null ? _focusDownTarget : null,
          onArrowLeft: canFavorite
              ? () {
                  (widget.tvPlayFocusNode ?? _primaryFocusNode(0))
                      .requestFocus();
                }
              : _focusSidebar,
          onArrowRight: hasSeerrButton
              ? () => _primaryFocusNode(2).requestFocus()
              : widget.onArrowRightAtEnd ?? () {},
        ),
        if (hasSeerrButton)
          _DetailActionButton(
            label: GetIt.instance<SeerrPreferences>().labelOrDefault(
              l10n.seerr,
            ),
            iconBuilder: (size, color) => SeerrIcon(size: size, color: color),
            focusNode: _primaryFocusNode(2),
            onPressed: () {
              _openRequestsForPerson(context, item);
            },
            onArrowUp:
                NavigationLayout.focusNavbarNotifier.value != null ||
                    widget.upTarget != null
                ? _focusUpTarget
                : null,
            onArrowDown: widget.downTarget != null ? _focusDownTarget : null,
            onArrowLeft: () => _primaryFocusNode(1).requestFocus(),
            onArrowRight: widget.onArrowRightAtEnd ?? () {},
          ),
      ];

      // Marquee centers its phone row, as it does its hero.
      final alignStart =
          widget.modernStyle && !(widget.marqueeStyle && compact);
      return Align(
        alignment: alignStart ? Alignment.centerLeft : Alignment.center,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: alignStart
              ? CrossAxisAlignment.start
              : CrossAxisAlignment.center,
          children: [
            Wrap(
              spacing: widget.modernStyle ? 12.0 : 8.0,
              runSpacing: 12.0,
              crossAxisAlignment: widget.modernStyle
                  ? WrapCrossAlignment.center
                  : WrapCrossAlignment.start,
              alignment: alignStart
                  ? WrapAlignment.start
                  : WrapAlignment.center,
              children: normalizedPrimaryButtons,
            ),
            PersonLinksRow(
              item: item,
              accounts: viewModel.personAccounts,
              alignment: alignStart
                  ? WrapAlignment.start
                  : WrapAlignment.center,
              padding: const EdgeInsets.only(top: 16),
            ),
          ],
        ),
      );
    }

    final prefs = GetIt.instance<UserPreferences>();
    final shows = _buttonVisibility();

    final isPhoto = item.type == 'Photo';
    final isBook = _isReadableBookItem(item);
    final isSeries = item.type == 'Series';
    final mediaType = item.rawData['MediaType'] as String?;
    final isAudio =
        item.type == 'Audio' ||
        item.type == 'MusicAlbum' ||
        item.type == 'AudioBook' ||
        mediaType == 'Audio';
    final isVideo = !isPhoto && !isBook && !isAudio;
    final isPlayableVideo =
        item.type == 'Movie' ||
        item.type == 'Episode' ||
        item.type == 'Video' ||
        item.type == 'MusicVideo';
    final isPlayableMedia =
        isPlayableVideo || item.type == 'Audio' || item.type == 'AudioBook';
    final ws = watchStateOf(item);
    final isFullyWatched = ws.isFullyWatched;
    final isFullyUnwatched = ws.isFullyUnwatched;
    final hasProgress = ws.hasProgress;
    final bool isBoxSet = item.type == 'BoxSet';
    final bool boxSetAllWatched;
    final bool boxSetAllUnwatched;
    if (isBoxSet) {
      final items = viewModel.collectionItems;
      if (items.isEmpty) {
        boxSetAllWatched = item.isPlayed;
        boxSetAllUnwatched = !item.isPlayed;
      } else {
        // A watched set with an item being rewatched resumes like a set in
        // progress.
        boxSetAllWatched =
            items.every((e) => e.isPlayed) && latestRewatch(items) == null;
        boxSetAllUnwatched = items.every(
          (e) =>
              !e.isPlayed &&
              (e.playbackPosition == null ||
                  e.playbackPosition == Duration.zero),
        );
      }
    } else {
      boxSetAllWatched = false;
      boxSetAllUnwatched = false;
    }
    final isSeason = item.type == 'Season';
    bool seasonAllWatched = false;
    bool seasonAllUnwatched = false;
    AggregatedItem? seasonNextUpEp;
    AggregatedItem? seasonRewatchEp;
    if (isSeason && viewModel.episodes.isNotEmpty) {
      seasonAllWatched = viewModel.episodes.every((e) => e.isPlayed);
      if (seasonAllWatched) {
        seasonRewatchEp = latestRewatch(
          viewModel.episodes.where(isEligibleNextEpisodeCandidate),
        );
      }
      seasonAllUnwatched = viewModel.episodes.every(
        (e) =>
            !e.isPlayed &&
            (e.playedPercentage == null || e.playedPercentage == 0),
      );
      if (!seasonAllWatched && !seasonAllUnwatched) {
        try {
          seasonNextUpEp = viewModel.episodes.firstWhere((e) => !e.isPlayed);
        } catch (_) {}
      }
    }
    final selectedSource = selectedMediaSourceForItem(
      item,
      widget.selectedMediaSourceId,
    );
    final mediaStreams = mediaStreamsForItem(item, selectedSource);
    final subtitleStreams = mediaStreams
        .where((s) => s['Type'] == 'Subtitle')
        .toList();
    final audioStreams = _streamsForTrackSelectors(
      item,
      selectedSource,
    ).where((s) => s['Type'] == 'Audio').toList();

    final canShowDownloadActions =
        _isDownloadable(item.type) && userCanDownload();

    final String playButtonLabel;
    if (isPhoto) {
      playButtonLabel = l10n.view;
    } else if (isBook) {
      playButtonLabel = hasProgress ? l10n.resumeReading : l10n.read;
    } else if (isSeason) {
      if (seasonRewatchEp != null) {
        playButtonLabel = l10n.resume;
      } else if (seasonAllWatched) {
        playButtonLabel = l10n.replay;
      } else if (seasonAllUnwatched) {
        playButtonLabel = l10n.play;
      } else {
        playButtonLabel = l10n.resume;
      }
    } else if (isSeries) {
      if (isFullyWatched) {
        playButtonLabel = l10n.replay;
      } else if (isFullyUnwatched) {
        playButtonLabel = l10n.play;
      } else {
        final nextUp = viewModel.nextUp;
        if (nextUp != null) {
          final s = nextUp.parentIndexNumber;
          final e = nextUp.indexNumber;
          if (s != null && e != null) {
            if (s == 1 && e == 1) {
              playButtonLabel = l10n.play;
            } else {
              playButtonLabel = l10n.resume;
            }
          } else {
            playButtonLabel = l10n.resume;
          }
        } else {
          playButtonLabel = l10n.resume;
        }
      }
    } else if (isBoxSet) {
      playButtonLabel = (boxSetAllWatched || boxSetAllUnwatched)
          ? l10n.play
          : l10n.resume;
    } else if (hasProgress) {
      playButtonLabel = l10n.resumeFrom(
        _formatResumePosition(item.playbackPosition),
      );
    } else {
      playButtonLabel = l10n.play;
    }

    _ensureTvPlayFocus(item.id);

    final playButton = _DetailActionButton(
      label: playButtonLabel,
      isPrimary: true,
      icon: isPhoto
          ? Icons.photo
          : isBook
          ? Icons.menu_book
          : Icons.play_arrow,
      focusNode: _tvPlayFocusNode,
      autofocus: autofocusPlay,
      onPressed: () {
        if (isSeason && viewModel.episodes.isNotEmpty) {
          final targetEp =
              seasonRewatchEp ?? seasonNextUpEp ?? viewModel.episodes[0];
          _play(
            context,
            targetEp,
            resume: seasonRewatchEp != null || seasonNextUpEp != null,
          );
        } else {
          // A watched series or box set may have an episode being rewatched,
          // which only the queue fetched on play can tell.
          _play(
            context,
            item,
            resume: isBoxSet
                ? !boxSetAllUnwatched
                : (!isPhoto && (hasProgress || (isSeries && isFullyWatched))),
          );
        }
      },
      onLongPress: isVideo
          ? () => _showAdvancedPlaybackMenu(context, item)
          : null,
    );

    // Null until the lookup lands, and null when it found nothing, so a title
    // Seerr doesn't have never grows a request button.
    final overlay = viewModel.seerr;
    final seerr = overlay != null && overlay.state.tmdbId != 0 ? overlay : null;
    final onWatchlist = seerr?.state.onUserWatchlist ?? false;
    final seerrTrailer = seerr?.state.bestTrailer;
    final seriesName = item.seriesName?.trim() ?? '';
    final copies = openedCopiesOf(item.serverId, item.id);

    final byButton = <DetailButton, Widget>{
      if (_supportsShuffle(item) && shows(DetailButton.shuffle))
        DetailButton.shuffle: _DetailActionButton(
          label: (item.type == 'MusicArtist' || item.type == 'AlbumArtist')
              ? l10n.shuffleAll
              : l10n.shuffle,
          icon: Icons.shuffle_rounded,
          onPressed: () => _shuffle(context, item),
        ),
      if (item.type == 'Series' ||
          (isBoxSet
              ? !(boxSetAllWatched || boxSetAllUnwatched)
              : (hasProgress && !isPhoto)))
        DetailButton.restart: _DetailActionButton(
          label: isBook ? l10n.startOver : l10n.restart,
          icon: Icons.restart_alt,
          onPressed: () => _play(context, item),
          onLongPress: isVideo
              ? () => _showAdvancedPlaybackMenu(
                  context,
                  item,
                  forceStartOver: true,
                )
              : null,
        ),
      if (!widget.omitTrackButtons &&
          isPlayableVideo &&
          audioStreams.length > 1 &&
          shows(DetailButton.audio))
        DetailButton.audio: _DetailActionButton(
          label: l10n.audio,
          icon: Icons.audiotrack,
          onPressed: () => _showAudioSelector(context, audioStreams),
        ),
      if (!widget.omitTrackButtons &&
          isPlayableVideo &&
          (subtitleStreams.isNotEmpty || _canDownloadRemoteSubtitles(item)) &&
          shows(DetailButton.subtitles))
        DetailButton.subtitles: _DetailActionButton(
          label: l10n.subtitles,
          icon: Icons.subtitles,
          onPressed: () => _openSubtitleSelector(context, item),
        ),
      if (!widget.omitTrackButtons &&
          isPlayableMedia &&
          item.mediaSources.length > 1 &&
          shows(DetailButton.version))
        DetailButton.version: _DetailActionButton(
          label: l10n.version,
          icon: Icons.video_file,
          onPressed: () => _showVersionSelector(context, item.mediaSources),
          isActive: widget.selectedMediaSourceId != null,
          activeColor: AppColorScheme.accent,
        ),
      // Copies on one server alone, such as two libraries' editions, have
      // no other server to switch to.
      if (copies.map((copy) => copy.serverId).toSet().length > 1 &&
          !viewModel.isSeerrOnly &&
          shows(DetailButton.server))
        DetailButton.server: _DetailActionButton(
          label: mergedServerName(item.serverId),
          icon: Icons.dns_rounded,
          onPressed: () => _switchServer(context, item, copies),
        ),
      if (!isBook && !PlatformDetection.isTV && shows(DetailButton.cast))
        DetailButton.cast: _DetailActionButton(
          label: l10n.cast,
          icon: Icons.cast,
          onPressed: () => _castToDevice(context, item),
        ),
      if (viewModel.isSeerrOnly
          ? seerrTrailer != null && shows(DetailButton.trailer)
          // A series keeps the button even when nothing was counted for it,
          // since a trailer in a season folder belongs to that season and
          // isn't counted against the series it came from.
          : (item.type == 'Series' ||
                    hasTrailer(item, viewModel.features) ||
                    (item.type == 'Movie' &&
                        viewModel.searchesYouTubeForTrailer)) &&
                shows(DetailButton.trailer))
        DetailButton.trailer: _DetailActionButton(
          label: l10n.trailer,
          icon: Icons.movie_outlined,
          onPressed: () => viewModel.isSeerrOnly
              ? _playSeerrTrailer(
                  context,
                  item.name,
                  seerr!.state.relatedVideos,
                  seerrTrailer!,
                )
              : _playTrailer(context, item),
        ),
      if (!isBook &&
          !isPhoto &&
          (_isInSyncPlayGroup() || _canPickForWatchParty()) &&
          shows(DetailButton.watchWithGroup))
        DetailButton.watchWithGroup: _DetailActionButton(
          label: l10n.watchWithGroup,
          icon: Icons.groups_rounded,
          onPressed: () => _isInSyncPlayGroup()
              ? _watchWithGroup(context, item)
              : _pickForWatchParty(context, item),
        ),
      if (shows(DetailButton.watched))
        DetailButton.watched: _DetailActionButton(
          label: isBook
              ? (item.isPlayed ? l10n.finished : l10n.unread)
              : (item.isPlayed ? l10n.watched : l10n.unwatched),
          icon: item.isPlayed ? Icons.check_circle : Icons.check_circle_outline,
          onPressed: viewModel.togglePlayed,
          isActive: item.isPlayed,
          activeColor: AppColorScheme.accent,
        ),
      if (shows(DetailButton.favorite))
        DetailButton.favorite: _DetailActionButton(
          label: item.isFavorite ? l10n.favorited : l10n.favorite,
          icon: Icons.favorite,
          onPressed: viewModel.toggleFavorite,
          isActive: item.isFavorite,
          activeColor: const Color(0xFFFF4757),
        ),
      if (_ratableItemTypes.contains(item.type) &&
          viewModel.supportsPersonalRating &&
          shows(DetailButton.personalRating))
        DetailButton.personalRating: _DetailActionButton(
          label: _personalRatingActionLabel(l10n, item),
          icon: switch (_personalRatingStyle()) {
            PersonalRatingStyle.thumbs =>
              _displayRatingLikes(item) == true
                  ? Icons.thumb_up
                  : _displayRatingLikes(item) == false
                  ? Icons.thumb_down
                  : Icons.thumb_up_outlined,
            PersonalRatingStyle.stars => Icons.star_outline,
            PersonalRatingStyle.numeric => Icons.numbers,
          },
          iconBuilder: (size, color) => _PersonalRatingActionIcon(
            style: _personalRatingStyle(),
            intervals: _personalRatingIntervals(),
            rating: item.personalRating,
            likes: _displayRatingLikes(item),
            size: size,
            color: color,
          ),
          onPressed: viewModel.isRatingMutationInProgress
              ? () {}
              : () => _showPersonalRatingDialog(context),
          isActive: _displayRatingLikes(item) != null,
          activeColor: Colors.amber,
        ),
      if (!isBook &&
          shows(DetailButton.playlist) &&
          itemServerSupports(item.serverId, (f) => f.supportsPlaylists))
        DetailButton.playlist: _DetailActionButton(
          label: l10n.addToPlaylist,
          icon: Icons.playlist_add,
          onPressed: () => AddToPlaylistDialog.show(
            context,
            itemIds: [item.id],
            serverId: item.serverId,
          ),
        ),
      if (canShowDownloadActions && shows(DetailButton.download))
        DetailButton.download: _DownloadButton(
          // Led by the picked version so the size estimate and the download
          // follow it.
          item: withPreferredMediaSource(item, widget.selectedMediaSourceId),
          resolveAudioStreamIndex: () => _effectiveAudioStreamIndex(
            _mediaStreamsForCurrentSelection(item),
          ),
          viewModel: viewModel,
        ),
      if (canShowDownloadActions &&
          shows(DetailButton.deleteFiles) &&
          _availableOffline)
        DetailButton.deleteFiles: _DeleteDownloadButton(item: item),
      if ((item.type == 'Episode' || item.type == 'Season') &&
          item.seriesId != null &&
          shows(DetailButton.goToSeries))
        DetailButton.goToSeries: _DetailActionButton(
          label: l10n.goToSeries,
          icon: Icons.tv,
          onPressed: () => context.push(
            Destinations.item(item.seriesId!, serverId: item.serverId),
          ),
        ),
      // A series page features one of its own books, which mustn't link back.
      if (item.type == 'Book' &&
          featuredBook == null &&
          seriesName.isNotEmpty &&
          shows(DetailButton.goToSeries))
        DetailButton.goToSeries: _DetailActionButton(
          label: l10n.goToSeries,
          icon: Icons.book,
          onPressed: () async {
            final libraryId = await viewModel.libraryIdOf(item);
            if (!context.mounted) return;
            context.push(
              Destinations.item(
                'bookSeries:$seriesName',
                serverId: item.serverId,
                libraryId: libraryId,
              ),
            );
          },
        ),
      if (shows(DetailButton.seerrRequest))
        DetailButton.seerrRequest: ?_seerrRequestButton(
          context,
          seerr,
          l10n,
          is4k: false,
        ),
      if (shows(DetailButton.seerrRequest4k))
        DetailButton.seerrRequest4k: ?_seerrRequestButton(
          context,
          seerr,
          l10n,
          is4k: true,
        ),
      if (seerr != null && shows(DetailButton.seerrWatchlist))
        DetailButton.seerrWatchlist: _DetailActionButton(
          label: onWatchlist ? l10n.removeFromWatchlist : l10n.addToWatchlist,
          icon: onWatchlist ? Icons.bookmark : Icons.bookmark_border,
          onPressed: () => seerr.toggleWatchlist(),
          isActive: onWatchlist,
          activeColor: AppColorScheme.accent,
        ),
      if (viewModel.siloIssueKind != null &&
          shows(DetailButton.seerrReportIssue))
        DetailButton.seerrReportIssue: _DetailActionButton(
          label: l10n.reportIssue,
          icon: Icons.report_problem_outlined,
          onPressed: () =>
              showSiloReportIssueDialog(context: context, vm: viewModel),
        )
      else if (seerr != null &&
          seerr.canReportIssue &&
          shows(DetailButton.seerrReportIssue))
        DetailButton.seerrReportIssue: _DetailActionButton(
          label: l10n.reportIssue,
          icon: Icons.report_problem_outlined,
          onPressed: () => showSeerrReportIssueDialog(
            context: context,
            vm: seerr,
            initialSeason: item.type == 'Episode'
                ? item.parentIndexNumber
                : (item.type == 'Season' ? item.indexNumber : null),
            initialEpisode: item.type == 'Episode' ? item.indexNumber : null,
          ),
        ),
      if (seerr != null &&
          seerr.canManageRequests &&
          seerrPendingRequests(seerr.state).isNotEmpty &&
          shows(DetailButton.seerrManage))
        DetailButton.seerrManage: _DetailActionButton(
          label: l10n.manageRequests,
          icon: Icons.rule,
          onPressed: () =>
              showSeerrManageRequestsSheet(context: context, vm: seerr),
        ),
      if (incompleteRecordingFor(item.id) != null &&
          shows(DetailButton.keepAsComplete))
        DetailButton.keepAsComplete: _DetailActionButton(
          label: l10n.keepAsComplete,
          icon: DetailButton.keepAsComplete.icon,
          onPressed: () => keepRecordingAsComplete(context, item.id),
        ),
      if (_canClaimRecording(item) && shows(DetailButton.addToMyRecordings))
        DetailButton.addToMyRecordings: _DetailActionButton(
          label: l10n.addToMyRecordings,
          icon: DetailButton.addToMyRecordings.icon,
          onPressed: () => _claimRecording(context, item),
        ),
      if (_adminActionsFor(item).isNotEmpty && shows(DetailButton.admin))
        DetailButton.admin: _DetailActionButton(
          label: l10n.admin,
          icon: Icons.settings,
          onPressed: () => _showAdminDialog(context, item),
          isActive: true,
          activeColor: const Color(0xFFD32F2F),
        ),
    };

    // Taking a request back rides in the same arrangement slot as the track's
    // request button, so moving or hiding seerrRequest carries its cancel
    // along with it. Swapping a stuck download for another release rides with
    // Manage Requests the same way, since both are an admin's request tools,
    // and that keeps the synced button arrangement free of a new id.
    final cancelByButton = <DetailButton, Widget>{
      if (shows(DetailButton.seerrRequest))
        DetailButton.seerrRequest: ?_seerrCancelButton(
          context,
          seerr,
          l10n,
          is4k: false,
        ),
      if (shows(DetailButton.seerrRequest4k))
        DetailButton.seerrRequest4k: ?_seerrCancelButton(
          context,
          seerr,
          l10n,
          is4k: true,
        ),
      // Only on the title itself. A season or episode page shows the series'
      // download, and offering there to swap another season's pack would
      // surprise.
      if (seerr != null &&
          item.type != 'Season' &&
          item.type != 'Episode' &&
          seerr.state.hd.replaceableDownload != null &&
          shows(DetailButton.seerrManage))
        DetailButton.seerrManage: _DetailActionButton(
          label: l10n.seerrGetDifferentRelease,
          icon: Icons.find_replace,
          onPressed: () =>
              showSeerrDifferentReleaseDialog(context: context, vm: seerr),
        ),
    };

    // Requesting is the only thing to do with a title you don't have, so it
    // takes the primary slot, keeping Play's focus node so everything that
    // reaches for that anchor still finds it. The request entry then leaves the
    // arranged row, since it is already leading it.
    final Widget? primaryAction;
    if (viewModel.isSeerrOnly) {
      // One slot covers both tracks, since the sheet it opens carries the
      // quality switch. It is built off the HD track, falling back to the 4K
      // one for a viewer who is only allowed that.
      Widget? requestSlot(bool is4k) => _seerrRequestButton(
        context,
        seerr,
        l10n,
        is4k: is4k,
        qualityToggle: true,
        isPrimary: true,
        focusNode: _tvPlayFocusNode,
        autofocus: autofocusPlay,
      );
      // A title with nothing left to ask for leads with its cancel instead, so
      // focus still has a primary button to land on. The row then drops that
      // copy rather than offering the same button twice.
      Widget? cancelSlot() {
        for (final slot in [
          DetailButton.seerrRequest,
          DetailButton.seerrRequest4k,
        ]) {
          final cancel = _seerrCancelButton(
            context,
            seerr,
            l10n,
            is4k: slot == DetailButton.seerrRequest4k,
            isPrimary: true,
            focusNode: _tvPlayFocusNode,
            autofocus: autofocusPlay,
          );
          if (cancel != null) {
            cancelByButton.remove(slot);
            return cancel;
          }
        }
        return null;
      }

      primaryAction = requestSlot(false) ?? requestSlot(true) ?? cancelSlot();
      byButton.removeWhere(
        (button, _) =>
            !button.availableInSeerrOnly || button == DetailButton.seerrRequest,
      );
    } else {
      primaryAction = playButton;
    }

    final extrasButton = widget.onExtrasPressed != null
        ? _DetailActionButton(
            label: l10n.detailSectionExtras,
            icon: Icons.video_library_outlined,
            onPressed: widget.onExtrasPressed!,
          )
        : null;
    final collectionsButton = widget.onCollectionsPressed != null
        ? _DetailActionButton(
            label: widget.collectionsLabel ?? l10n.detailSectionCollections,
            icon: Icons.collections_bookmark_outlined,
            onPressed: widget.onCollectionsPressed!,
          )
        : null;

    var allButtons = <Widget>[
      ?primaryAction,
      ?extrasButton,
      ?collectionsButton,
      for (final button in _orderedButtons(prefs)) ...[
        ?byButton[button],
        ?cancelByButton[button],
      ],
    ];
    // What each button is, in the same order, so its focus node and element
    // follow it when the buttons before it come and go.
    final allIds = <Object>[
      if (primaryAction != null) 'primary',
      if (extrasButton != null) 'extras',
      if (collectionsButton != null) 'collections',
      for (final button in _orderedButtons(prefs)) ...[
        if (byButton[button] != null) button,
        if (cancelByButton[button] != null) ('cancel', button),
      ],
    ];

    if (AppColorScheme.accentTitles) {
      var neonSlot = 0;
      allButtons = allButtons.map((widget) {
        if (widget is! _DetailActionButton) {
          return widget;
        }
        final accentColor = neonSlot.isEven
            ? AppColorScheme.accent
            : AppColorScheme.accentSecondary;
        neonSlot += 1;
        return _DetailActionButton(
          label: widget.label,
          icon: widget.icon,
          iconBuilder: widget.iconBuilder,
          isPrimary: widget.isPrimary,
          onPressed: widget.onPressed,
          onLongPress: widget.onLongPress,
          onFocused: widget.onFocused,
          onArrowUp: widget.onArrowUp,
          onArrowDown: widget.onArrowDown,
          onArrowLeft: widget.onArrowLeft,
          onArrowRight: widget.onArrowRight,
          isActive: widget.isActive,
          activeColor: widget.activeColor,
          focusNode: widget.focusNode,
          autofocus: widget.autofocus,
          neonAccentColor: accentColor,
          suppressAutoScrollToTop: widget.suppressAutoScrollToTop,
        );
      }).toList();
    }

    if (widget.nouveauStyle) {
      final orderedSecondary = <(Object, _DetailActionButton)>[
        for (final detailButton in _orderedButtons(prefs)) ...[
          if (byButton[detailButton] case final btn?)
            if (_actionForOverflow(context, btn) case final action?)
              (detailButton, action),
          if (cancelByButton[detailButton] case final btn?)
            if (_actionForOverflow(context, btn) case final action?)
              (('cancel', detailButton), action),
        ],
      ];
      final secondaryNodes = [
        for (final (id, _) in orderedSecondary) _actionFocusNode(id),
      ];

      // A null primary only means there is nothing to play, and the secondary
      // actions still stand on their own. NouveauActionButtons shrinks itself
      // when every slot is empty.
      final primaryButton = primaryAction is _DetailActionButton
          ? primaryAction
          : null;

      final primaryFocusNode =
          widget.tvPlayFocusNode ?? _primaryFocusNode(0);

      final runtime = item.runtime;
      final playbackPosition =
          item.playbackPosition ?? Duration.zero;

      double? playbackProgress;
      String? remainingLabel;

      if (runtime != null &&
          runtime.inMilliseconds > 0 &&
          playbackPosition.inMilliseconds > 0 &&
          playbackPosition < runtime) {
        playbackProgress =
            (playbackPosition.inMilliseconds /
                runtime.inMilliseconds)
                .clamp(0.0, 1.0);

        final remaining = runtime - playbackPosition;

        final remainingMinutes =
        (remaining.inSeconds / 60).ceil();

        if (remainingMinutes >= 60) {
          final hours = remainingMinutes ~/ 60;
          final minutes = remainingMinutes % 60;

          final formatted = minutes > 0
              ? '${hours}h ${minutes}m'
              : '${hours}h';

          remainingLabel = l10n.timeRemaining(formatted);
        } else if (remainingMinutes > 0) {
          remainingLabel =
              l10n.timeRemaining('${remainingMinutes}m');
        }
      }

      final nouveauPrimaryAction = primaryButton == null
          ? null
          : _toNouveauAction(
              primaryButton,
              focusNode: primaryFocusNode,
              progress: playbackProgress,
              trailingLabel: remainingLabel,
              onArrowUp:
                  NavigationLayout.focusNavbarNotifier.value != null ||
                      widget.upTarget != null
                  ? _focusUpTarget
                  : null,
              onArrowDown: widget.downTarget != null
                  ? _focusDownTarget
                  : null,
              onArrowLeft: _focusSidebar,
              onArrowRight: secondaryNodes.isNotEmpty
                  ? () => secondaryNodes.first.requestFocus()
                  : widget.onArrowRightAtEnd,
            );

      final secondaryActions = orderedSecondary.asMap().entries.map((entry) {
        final index = entry.key;
        final (_, button) = entry.value;

        return _toNouveauAction(
          button,
          focusNode: secondaryNodes[index],
          onArrowUp:
              NavigationLayout.focusNavbarNotifier.value != null ||
                  widget.upTarget != null
              ? _focusUpTarget
              : null,
          onArrowDown: widget.downTarget != null
              ? _focusDownTarget
              : null,
          // With no primary button there is nothing to the left of the first
          // secondary, so fall back to the sidebar the primary would have used.
          onArrowLeft: index == 0
              ? (primaryButton == null
                    ? _focusSidebar
                    : () => primaryFocusNode.requestFocus())
              : () => secondaryNodes[index - 1].requestFocus(),
          onArrowRight: index == secondaryNodes.length - 1
              ? widget.onArrowRightAtEnd
              : () => secondaryNodes[index + 1].requestFocus(),
        );
      }).toList();

      final rowContent = NouveauActionButtons(
        primaryAction: nouveauPrimaryAction,
        secondaryActions: secondaryActions,
        maxVisibleButtons: prefs.get(UserPreferences.detailButtonsMaxVisible),
      );

      final downloads = seerrItemDownloads(viewModel);

      final withDownloads = downloads == null
          ? rowContent
          : Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          rowContent,
          SeerrItemDownloadBars(
            state: downloads,
          ),
        ],
      );

      return Focus(
        canRequestFocus: false,
        skipTraversal: true,
        child: withDownloads,
      );
    }

    final compact =
        (widget.modernStyle && _isCompact(context)) ||
        !_useDesktopDetailLayout(context);
    final desktopScale = _desktopUiScale();
    // Marquee's phone row is centered with a fixed gap (MarqueeMetrics.stripGap).
    final buttonSpacing = widget.marqueeStyle && compact
        ? 8.0
        : compact
        ? 4.0
        : 8.0 * desktopScale;
    final buttonRunSpacing = compact ? 10.0 : 12.0 * desktopScale;
    final stacked = _stackedLayout(context);
    final rowFit = _rowFit(context, stacked, hasPrimary: primaryAction != null);
    final maxVisible = _calculateMaxVisibleButtons(context, rowFit);
    // Only a full line of circles spreads to end flush with Play. A shorter
    // one keeps the usual gap rather than drifting apart.
    double circleSpacing(int circles) =>
        stacked != null && circles >= stacked.circles
        ? stacked.spacing
        : buttonSpacing;

    List<Widget> primaryButtons;
    List<Widget> extraButtons;
    bool needsOverflow;

    final bool isTvSeries = item.type == 'Series';
    final bool isTvSeason = item.type == 'Season';
    final bool isModernMobile = widget.modernStyle && _isCompact(context);
    final storedLimit = prefs.get(UserPreferences.detailButtonsMaxVisible);
    final prefLimit = widget.capsAll && storedLimit == -1 ? 0 : storedLimit;
    final bool isTwoColumnLayout = usesTwoColumnLayout(
      itemType: item.type,
      isModernMobile: isModernMobile,
      overflowAsMenu: widget.overflowAsMenu,
      buttonLimit: prefLimit,
      userArranged: prefs.get(detailButtonLayout.orderPreference).isNotEmpty,
    );

    // The buttons only fold into More once they stop fitting on one line.
    // Measuring the worst case, where whichever button is focused has grown
    // to its widest, means focus can never push the end of the row past the
    // column and behind the Next Up card. Hosts that do not report a width
    // fall back to the count for this device.
    final rowBudget = widget.rowMaxWidth;
    final playLabel = allButtons
        .whereType<_DetailActionButton>()
        .where((button) => button.isPrimary)
        .map((button) => button.label)
        .firstOrNull;
    final fitsOneLine = prefLimit == -1
        ? true
        : (widget.modernStyle && rowBudget != null
            ? modernRowWorstWidth(
                    allButtons.length,
                    buttonSpacing,
                    _modernPlayFocusedWidth(playLabel),
                    scale: _modernButtonScale(context),
                  ) <=
                  rowBudget
            : allButtons.length <= maxVisible);

    if (isTwoColumnLayout && fitsOneLine) {
      primaryButtons = allButtons;
      extraButtons = const [];
      needsOverflow = false;
    } else if (isTwoColumnLayout) {
      final List<Widget> prim = [];
      final List<Widget> ext = [];
      for (final btn in allButtons) {
        if (btn is _DetailActionButton) {
          final isManagement = isTvSeries
              ? _isSeriesManagementButton(btn)
              : (isTvSeason
                    ? _isSeasonManagementButton(btn)
                    : _isManagementButton(btn));
          if (isManagement) {
            ext.add(btn);
          } else {
            prim.add(btn);
          }
        } else {
          prim.add(btn);
        }
      }
      primaryButtons = prim;
      extraButtons = ext;
      needsOverflow = extraButtons.isNotEmpty;
    } else {
      // On mobile the full-width primary sits on its own row, so it does not
      // occupy a slot in the secondary row: exclude it from the count and split.
      final split = countSplit(
        totalButtons: allButtons.length,
        maxVisible: maxVisible,
        isModernMobile: isModernMobile,
        overflowAsMenu: widget.overflowAsMenu,
        countCapped: prefLimit == -1
            ? false
            : (prefLimit > 0
                ? true
                : (compact ||
                    PlatformDetection.isTV ||
                    widget.maxVisibleButtonsOverride != null ||
                    rowFit != null)),
      );
      final int visibleCount = split.visibleCount;
      needsOverflow = split.needsOverflow;
      if (needsOverflow) {
        primaryButtons = allButtons.take(visibleCount).toList();
        extraButtons = allButtons.skip(visibleCount).toList();
      } else {
        primaryButtons = allButtons;
        extraButtons = const [];
      }
    }

    final idOf = Map<Widget, Object>.identity();
    for (var i = 0; i < allButtons.length; i++) {
      idOf[allButtons[i]] = allIds[i];
    }
    // Add to My Recordings lives in the More menu only, so the visible row
    // stays as it is even when a recording has few buttons.
    final claimIndex = allIds.indexOf(DetailButton.addToMyRecordings);
    if (claimIndex >= 0) {
      final claim = allButtons[claimIndex];
      if (primaryButtons.contains(claim)) {
        primaryButtons = [
          for (final button in primaryButtons)
            if (!identical(button, claim)) button,
        ];
        extraButtons = [...extraButtons, claim];
        needsOverflow = true;
      }
    }
    _rowPrimaryIds = [for (final button in primaryButtons) idOf[button]!];
    _rowExtraIds = [for (final button in extraButtons) idOf[button]!];
    _overflowButtons = const [];
    // The page's own nodes stay with their slot, so an action that moves into
    // or out of one changes node. Focus follows the action, not the node.
    final focused = FocusManager.instance.primaryFocus;
    final focusedAction = _nodeByAction.entries
        .where((entry) => identical(entry.value, focused))
        .firstOrNull
        ?.key;
    final nodeByAction = <Object, FocusNode>{};
    Widget keyed(Widget button, Widget wired, FocusNode node) {
      nodeByAction[idOf[button]!] = node;
      return KeyedSubtree(key: ValueKey(idOf[button]), child: wired);
    }

    final isRtl = Directionality.of(context) == TextDirection.rtl;

    final Widget rowContent;
    if (!needsOverflow) {
      final normalizedButtons = allButtons.asMap().entries.map((entry) {
        final index = entry.key;
        final button = entry.value;
        final existingUp = button is _DetailActionButton
            ? button.onArrowUp
            : null;
        final fNode = index == allButtons.length - 1
            ? (widget.actionRowRightFocusNode ?? _primaryNodePlain(index))
            : _primaryNodePlain(index);
        final wired = _wireButton(
          button,
          focusNode: fNode,
          onArrowUp:
              existingUp ??
              (NavigationLayout.focusNavbarNotifier.value != null ||
                      widget.upTarget != null
                  ? _focusUpTarget
                  : null),
          onArrowLeft: () {
            final step = isRtl ? 1 : -1;
            if (!_focusAdjacent(
              (i) => _primaryNodeAt(i, allButtons.length),
              index + step,
              step,
              allButtons.length,
            )) {
              _focusSidebar();
            }
          },
          onArrowDown: widget.downTarget != null ? _focusDownTarget : null,
          onArrowRight: () {
            if (index == 0 && _rightFromPlayLeavesRow) {
              widget.onArrowRightAtEnd!();
              return;
            }
            final step = isRtl ? -1 : 1;
            if (!_focusAdjacent(
              (i) => _primaryNodeAt(i, allButtons.length),
              index + step,
              step,
              allButtons.length,
            )) {
              (widget.onArrowRightAtEnd ?? () {})();
            }
          },
        );
        return keyed(button, wired, fNode);
      }).toList();
      final startsRow =
          widget.modernStyle &&
          !widget.centerRow &&
          !(widget.marqueeStyle && compact);
      final rowAlignment = startsRow
          ? AlignmentDirectional.centerStart
          : Alignment.center;
      // A classic tile grows a line when its label wraps, so the tiles line
      // up by their icons. Modern buttons share a height and stay centered.
      rowContent = prefLimit == -1
          ? _HorizontalActionRow(
              spacing: buttonSpacing,
              buttonWidth: compact ? 80.0 : 108.0 * desktopScale,
              alignment: rowAlignment,
              crossAxisAlignment: widget.modernStyle
                  ? CrossAxisAlignment.center
                  : CrossAxisAlignment.start,
              children: normalizedButtons,
            )
          : Align(
              alignment: rowAlignment,
              child: Wrap(
                spacing: circleSpacing(allButtons.length - 1),
                runSpacing: buttonRunSpacing,
                crossAxisAlignment: widget.modernStyle
                    ? WrapCrossAlignment.center
                    : WrapCrossAlignment.start,
                alignment: startsRow
                    ? WrapAlignment.start
                    : WrapAlignment.center,
                children: normalizedButtons,
              ),
            );
    } else {
      final normalizedPrimaryButtons = primaryButtons.asMap().entries.map((
        entry,
      ) {
        final index = entry.key;
        final button = entry.value;
        final existingUp = button is _DetailActionButton
            ? button.onArrowUp
            : null;
        final fNode = _primaryNodePlain(index);
        final wired = _wireButton(
          button,
          focusNode: fNode,
          onFocused: () => widget.onFocusExtra?.call(false),
          onArrowUp:
              existingUp ??
              (NavigationLayout.focusNavbarNotifier.value != null ||
                      widget.upTarget != null
                  ? _focusUpTarget
                  : null),
          onArrowLeft: () {
            final step = isRtl ? 1 : -1;
            if (!_focusAdjacent(
              _primaryNodePlain,
              index + step,
              step,
              primaryButtons.length,
            )) {
              _focusSidebar();
            }
          },
          onArrowRight: () {
            if (index == 0 && _rightFromPlayLeavesRow) {
              widget.onArrowRightAtEnd!();
              return;
            }
            // Skip any unmounted slot (e.g. hidden delete-download) and fall
            // through to the More button so it is always reachable.
            final step = isRtl ? -1 : 1;
            if (!_focusAdjacent(
              _primaryNodePlain,
              index + step,
              step,
              primaryButtons.length,
            )) {
              (widget.actionRowRightFocusNode ?? _overflowMoreFocusNode)
                  .requestFocus();
            }
          },
          onArrowDown: _expanded
              ? () => _focusSecondRowButton(index, extraButtons.length)
              : (widget.downTarget != null ? _focusDownTarget : null),
        );
        return keyed(button, wired, fNode);
      }).toList();

      final normalizedExtraButtons = extraButtons.asMap().entries.map((entry) {
        final index = entry.key;
        final button = entry.value;
        final fNode = _extraFocusNode(index);
        final wired = _wireButton(
          button,
          focusNode: fNode,
          onFocused: () {
            _ensureOverflowButtonVisible(context);
            widget.onFocusExtra?.call(true);
          },
          onArrowUp: () {
            if (index == extraButtons.length - 1) {
              (widget.actionRowRightFocusNode ?? _overflowMoreFocusNode)
                  .requestFocus();
            } else {
              _focusFirstRowButton(index, primaryButtons.length);
            }
          },
          onArrowDown: widget.downTarget != null ? _focusDownTarget : null,
          onArrowLeft: () {
            final step = isRtl ? 1 : -1;
            if (!_focusAdjacent(
              _extraFocusNode,
              index + step,
              step,
              extraButtons.length,
            )) {
              _focusSidebar();
            }
          },
          onArrowRight: () {
            final step = isRtl ? -1 : 1;
            if (!_focusAdjacent(
              _extraFocusNode,
              index + step,
              step,
              extraButtons.length,
            )) {
              (widget.onArrowRightAtEnd ?? () {})();
            }
          },
          suppressAutoScrollToTop: true,
        );
        return keyed(button, wired, fNode);
      }).toList();

      _overflowButtons = extraButtons;
      final moreButton = _DetailActionButton(
        label: widget.overflowAsMenu
            ? l10n.spotlightMoreActions
            : (_expanded ? l10n.less : l10n.more),
        icon: widget.overflowAsMenu
            ? Icons.more_horiz
            : (_expanded ? Icons.expand_less : Icons.expand_more),
        focusNode: widget.actionRowRightFocusNode ?? _overflowMoreFocusNode,
        onFocused: () => widget.onFocusExtra?.call(false),
        onArrowUp:
            NavigationLayout.focusNavbarNotifier.value != null ||
                widget.upTarget != null
            ? _focusUpTarget
            : null,
        onArrowDown: _expanded && extraButtons.isNotEmpty
            ? () {
                _extraFocusNode(extraButtons.length - 1).requestFocus();
              }
            : (widget.downTarget != null ? _focusDownTarget : null),
        onArrowLeft: () {
          // Scan back from the last primary slot, skipping any unmounted button
          // (e.g. hidden delete-download) so More can always return to the row.
          _focusAdjacent(
            _primaryNodePlain,
            isRtl ? 0 : primaryButtons.length - 1,
            isRtl ? 1 : -1,
            primaryButtons.length,
          );
        },
        onArrowRight: widget.onArrowRightAtEnd ?? () {},
        onPressed: widget.overflowAsMenu
            ? () => unawaited(_showOverflowMenu(context, extraButtons))
            : () => setState(() => _expanded = !_expanded),
      );

      if (widget.modernStyle) {
        if (isTwoColumnLayout) {
          // Build a Row so the play pill (first button) can grow via Flexible
          // to fill available space — avoids text truncation for long labels.
          final pillButton = normalizedPrimaryButtons.isNotEmpty
              ? normalizedPrimaryButtons.first
              : null;
          final circleButtons = normalizedPrimaryButtons.skip(1).toList();

          Widget primaryRow = Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (pillButton != null)
                Flexible(fit: FlexFit.loose, child: pillButton),
              for (final btn in circleButtons) ...[
                SizedBox(width: buttonSpacing),
                btn,
              ],
              SizedBox(width: buttonSpacing),
              moreButton,
            ],
          );

          if (_expanded) {
            rowContent = Align(
              alignment: AlignmentDirectional.centerStart,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  primaryRow,
                  Padding(
                    padding: EdgeInsets.only(top: buttonRunSpacing),
                    child: Wrap(
                      spacing: buttonSpacing,
                      runSpacing: buttonRunSpacing,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      alignment: WrapAlignment.start,
                      children: normalizedExtraButtons,
                    ),
                  ),
                ],
              ),
            );
          } else {
            rowContent = Align(
              alignment: AlignmentDirectional.centerStart,
              child: primaryRow,
            );
          }
        } else {
          // Primary row keeps the More/Less button pinned at its end; the extra
          // buttons reveal in a second wrap below, so More/Less never moves.
          rowContent = Align(
            alignment: widget.centerRow || (widget.marqueeStyle && compact)
                ? Alignment.center
                : AlignmentDirectional.centerStart,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Wrap(
                  spacing: circleSpacing(
                    primaryButtons.length + (primaryAction == null ? 1 : 0),
                  ),
                  runSpacing: buttonRunSpacing,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  // On mobile the collapsed row is full (overflow is active), so
                  // justify the tiles edge to edge with the full-width Play pill
                  // above instead of piling leftover space on the right.
                  alignment: compact
                      ? WrapAlignment.spaceBetween
                      : WrapAlignment.start,
                  children: [...normalizedPrimaryButtons, moreButton],
                ),
                if (_expanded) ...[
                  SizedBox(height: buttonRunSpacing),
                  // Force full width so spaceBetween has room to justify; unlike
                  // the collapsed row it has no full-width Play pill to stretch it.
                  SizedBox(
                    width: double.infinity,
                    child: Wrap(
                      spacing: circleSpacing(extraButtons.length),
                      runSpacing: buttonRunSpacing,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      // Match the collapsed row: justify the revealed tiles edge
                      // to edge on mobile instead of piling space on the right.
                      alignment: compact
                          ? WrapAlignment.spaceBetween
                          : WrapAlignment.start,
                      children: normalizedExtraButtons,
                    ),
                  ),
                ],
              ],
            ),
          );
        }
      } else {
        final wrapAlignment = widget.modernStyle
            ? WrapAlignment.start
            : WrapAlignment.center;
        rowContent = Align(
          alignment: widget.modernStyle
              ? AlignmentDirectional.centerStart
              : Alignment.center,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: widget.modernStyle
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.center,
            children: [
              Wrap(
                spacing: buttonSpacing,
                runSpacing: buttonRunSpacing,
                crossAxisAlignment: WrapCrossAlignment.start,
                alignment: wrapAlignment,
                children: [...normalizedPrimaryButtons, moreButton],
              ),
              if (_expanded) ...[
                SizedBox(height: buttonRunSpacing),
                Wrap(
                  spacing: buttonSpacing,
                  runSpacing: buttonRunSpacing,
                  crossAxisAlignment: WrapCrossAlignment.start,
                  alignment: wrapAlignment,
                  children: normalizedExtraButtons,
                ),
              ],
            ],
          ),
        );
      }
    }

    _nodeByAction = nodeByAction;
    final refocus = nodeByAction[focusedAction];
    if (refocus != null && !identical(refocus, focused)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && refocus.context?.mounted == true) refocus.requestFocus();
      });
    }

    // Under the row rather than in it, so a bar never takes a focus slot. The
    // row is left exactly as it was when nothing is downloading, since a Column
    // around it would re-align it.
    // Frost, Premiere and Stage show their own.
    final downloads = widget.frosted || widget.omitDownloads
        ? null
        : seerrItemDownloads(viewModel);
    final withDownloads = downloads == null
        ? rowContent
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              rowContent,
              // Space it off the buttons, or it reads as an underline.
              SizedBox(height: buttonRunSpacing),
              SeerrItemDownloadBars(state: downloads),
            ],
          );

    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onFocusChange: (focused) {
        if (focused == _rowHasFocus) return;
        _rowHasFocus = focused;
        if (!focused) return;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          final scrollable = Scrollable.maybeOf(context);
          if (scrollable == null) return;
          final position = scrollable.position;
          if (position.pixels <= position.minScrollExtent) return;
          position.animateTo(
            position.minScrollExtent,
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
          );
        });
      },
      child: withDownloads,
    );
  }

  String _formatResumePosition(Duration? position) {
    if (position == null) return '0:00';
    final h = position.inHours;
    final m = position.inMinutes.remainder(60);
    if (h > 0) return '${h}h ${m}m';
    return '${m}m';
  }

  Set<DetailAdminAction> _adminActionsFor(AggregatedItem item) =>
      detailAdminActions(
        isAdministrator:
            GetIt.instance<UserRepository>().currentUser?.isAdministrator ??
            false,
        isTV: PlatformDetection.isTV,
        itemType: item.type,
        canDelete: item.canDelete,
        adminPanel: adminServerSupported(),
      );

  void _afterIdentify(String? identified, AggregatedItem item) {
    if (identified == null || !mounted) return;
    if (identified == item.id) {
      viewModel.load();
    } else {
      // The match gave the item a new id, and the old one is gone.
      context.pushReplacement(
        Destinations.item(identified, serverId: item.serverId),
      );
    }
  }

  void _showAdminDialog(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    final actions = _adminActionsFor(item);
    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E1E24),
          title: Text(
            l10n.adminControls,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (actions.contains(DetailAdminAction.identify))
                Focus(
                  onKeyEvent: (_, event) {
                    if (isActivateKey(event)) {
                      Navigator.of(dialogCtx).pop();
                      IdentifyDialog.show(
                        context,
                        itemId: item.id,
                        itemType: item.type,
                        itemName: item.name,
                        itemYear: item.productionYear,
                      ).then((identified) => _afterIdentify(identified, item));
                      return KeyEventResult.handled;
                    }
                    return KeyEventResult.ignored;
                  },
                  child: Builder(
                    builder: (buttonCtx) {
                      final hasFocus = Focus.of(buttonCtx).hasFocus;
                      return InkWell(
                        onTap: () async {
                          Navigator.of(dialogCtx).pop();
                          final identified = await IdentifyDialog.show(
                            context,
                            itemId: item.id,
                            itemType: item.type,
                            itemName: item.name,
                            itemYear: item.productionYear,
                          );
                          _afterIdentify(identified, item);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 16,
                          ),
                          decoration: BoxDecoration(
                            color: hasFocus
                                ? Colors.white12
                                : Colors.transparent,
                            borderRadius: AppRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.search, color: Colors.white70),
                              const SizedBox(width: 12),
                              Text(
                                l10n.adminMetadataIdentify,
                                style: const TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              if (actions.contains(DetailAdminAction.editMetadata))
                Focus(
                  onKeyEvent: (_, event) {
                    if (isActivateKey(event)) {
                      Navigator.of(dialogCtx).pop();
                      context.push(Destinations.adminMetadata(item.id));
                      return KeyEventResult.handled;
                    }
                    return KeyEventResult.ignored;
                  },
                  child: Builder(
                    builder: (buttonCtx) {
                      final hasFocus = Focus.of(buttonCtx).hasFocus;
                      return InkWell(
                        onTap: () {
                          Navigator.of(dialogCtx).pop();
                          context.push(Destinations.adminMetadata(item.id));
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 16,
                          ),
                          decoration: BoxDecoration(
                            color: hasFocus
                                ? Colors.white12
                                : Colors.transparent,
                            borderRadius: AppRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.edit_note,
                                color: Colors.white70,
                              ),
                              const SizedBox(width: 12),
                              Text(
                                l10n.editMetadata,
                                style: const TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              if (actions.contains(DetailAdminAction.changeArtwork))
                Focus(
                  onKeyEvent: (_, event) {
                    if (isActivateKey(event)) {
                      Navigator.of(dialogCtx).pop();
                      ChangeArtworkDialog.show(context, item: item).then((
                        changed,
                      ) {
                        if (changed == true) {
                          viewModel.load();
                        }
                      });
                      return KeyEventResult.handled;
                    }
                    return KeyEventResult.ignored;
                  },
                  child: Builder(
                    builder: (buttonCtx) {
                      final hasFocus = Focus.of(buttonCtx).hasFocus;
                      return InkWell(
                        onTap: () async {
                          Navigator.of(dialogCtx).pop();
                          final changed = await ChangeArtworkDialog.show(
                            context,
                            item: item,
                          );
                          if (changed == true) {
                            viewModel.load();
                          }
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 16,
                          ),
                          decoration: BoxDecoration(
                            color: hasFocus ? Colors.white12 : Colors.transparent,
                            borderRadius: AppRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.image, color: Colors.white70),
                              const SizedBox(width: 12),
                              Text(
                                l10n.changeArtwork,
                                style: const TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              if (actions.contains(DetailAdminAction.delete))
                Focus(
                  onKeyEvent: (_, event) {
                    if (isActivateKey(event)) {
                      Navigator.of(dialogCtx).pop();
                      _confirmDeleteItem(context, item);
                      return KeyEventResult.handled;
                    }
                    return KeyEventResult.ignored;
                  },
                  child: Builder(
                    builder: (buttonCtx) {
                      final hasFocus = Focus.of(buttonCtx).hasFocus;
                      return InkWell(
                        onTap: () {
                          Navigator.of(dialogCtx).pop();
                          _confirmDeleteItem(context, item);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            vertical: 12,
                            horizontal: 16,
                          ),
                          decoration: BoxDecoration(
                            color: hasFocus
                                ? Colors.white12
                                : Colors.transparent,
                            borderRadius: AppRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.delete_forever,
                                color: Colors.redAccent,
                              ),
                              const SizedBox(width: 12),
                              Text(
                                l10n.delete,
                                style: const TextStyle(color: Colors.redAccent),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _confirmDeleteItem(
    BuildContext context,
    AggregatedItem item,
  ) async {
    final l10n = AppLocalizations.of(context);
    final confirmed =
        await _confirmSharedRecordingDelete(context, item) ??
        (context.mounted
            ? await _showDeleteConfirmationDialog(
                context,
                title: l10n.deleteItem,
                message: l10n.deleteConfirmMessage(item.name),
              )
            : false);
    if (!confirmed) return;

    appRouter.go(Destinations.home);
    _deleteItemInBackground(viewModel, isPlaylist: false);
  }

  int? _activePlaybackAudioIndex() {
    final item = widget.viewModel.item;
    if (item == null) return null;
    final manager = GetIt.instance<PlaybackManager>();
    final queued = manager.queueService.currentItem;
    if (queued?.id != item.id) return null;
    return manager.audioStreamIndex;
  }

  int? _activePlaybackSubtitleIndex() {
    final item = widget.viewModel.item;
    if (item == null) return null;
    final manager = GetIt.instance<PlaybackManager>();
    final queued = manager.queueService.currentItem;
    if (queued?.id != item.id) return null;
    return manager.subtitleStreamIndex;
  }

  int? _effectiveAudioStreamIndex(List<Map<String, dynamic>> audioStreams) {
    if (_selectedAudioIndex != null) {
      return _selectedAudioIndex;
    }
    final active = _activePlaybackAudioIndex();
    if (active != null) {
      return active;
    }

    final prefs = GetIt.instance<UserPreferences>();
    final manager = GetIt.instance<PlaybackManager>();
    return computeEffectiveAudioIndex(
      audioStreams: audioStreams,
      preferredAudioLanguage:
          manager.lastExplicitAudioLanguage ??
          prefs.get(UserPreferences.defaultAudioLanguage),
      fallbackAudioLanguage: prefs.get(UserPreferences.fallbackAudioLanguage),
      preferDefaultAudioTrack: prefs.get(
        UserPreferences.preferDefaultAudioTrack,
      ),
      preferAudioDescription: prefs.get(UserPreferences.preferAudioDescription),
      originalLanguage: widget.viewModel.item?.originalLanguage,
      explicitAudioIndex: null,
      lastExplicitAudioIndex: manager.lastExplicitAudioIndex,
      lastExplicitAudioTitle: manager.lastExplicitAudioTitle,
    );
  }

  int? _effectiveSubtitleStreamIndex(
    List<Map<String, dynamic>> subtitleStreams,
    List<Map<String, dynamic>> audioStreams, {
    AggregatedItem? item,
  }) {
    final prefs = GetIt.instance<UserPreferences>();
    final audioStreamIndex = _effectiveAudioStreamIndex(audioStreams);
    String? activeAudioLanguage;
    if (audioStreamIndex != null) {
      final activeAudioStream = audioStreams.firstWhere(
        (s) => s['Index'] == audioStreamIndex,
        orElse: () => <String, dynamic>{},
      );
      activeAudioLanguage = activeAudioStream['Language'] as String?;
    }

    // Only for the item on screen. Callers naming a different episode want it
    // resolved against that episode's own streams, where an index picked here
    // means nothing.
    if (item == null && _selectedSubtitleIndex != null) {
      return _selectedSubtitleIndex;
    }

    final targetItem = item ?? widget.viewModel.item;
    var preferredLanguage = prefs.get(UserPreferences.defaultSubtitleLanguage);
    var subtitleMode = prefs.get(UserPreferences.subtitleMode);

    if (targetItem != null) {
      final seriesId = targetItem.seriesId;
      if (seriesId != null && seriesId.isNotEmpty) {
        final seriesSubPref = prefs.getSeriesSubtitlePreference(seriesId);
        if (seriesSubPref.isNone) {
          return -1;
        } else if (seriesSubPref.isNotEmpty) {
          final matchedIndex = matchSeriesTrackIndex(
            streams: subtitleStreams,
            pref: seriesSubPref,
          );
          if (matchedIndex != null) return matchedIndex;
        }
      }
    }

    return computeEffectiveSubtitleIndex(
      subtitleStreams: subtitleStreams,
      selectedSubtitleIndex: _selectedSubtitleIndex,
      activePlaybackSubtitleIndex: _activePlaybackSubtitleIndex(),
      subtitleMode: subtitleMode,
      preferredLanguage: preferredLanguage,
      fallbackLanguage: prefs.get(UserPreferences.fallbackSubtitleLanguage),
      preferSdh: prefs.get(UserPreferences.preferSdhSubtitles),
      preferTextSubtitles: prefs.get(UserPreferences.preferTextSubtitles),
      preferExternalSubtitles:
          prefs.get(UserPreferences.preferExternalSubtitles),
      pgsDirectPlay: prefs.get(UserPreferences.pgsDirectPlay),
      assDirectPlay: prefs.get(UserPreferences.assDirectPlay),
      preferredAudioLanguage: prefs.get(UserPreferences.defaultAudioLanguage),
      activeAudioLanguage: activeAudioLanguage,
    );
  }

  bool _isInSyncPlayGroup() {
    try {
      return GetIt.instance<SyncPlayManager>().state.enabled;
    } catch (_) {
      return false;
    }
  }

  Future<bool> _shouldForceTranscodeForDolbyVision(
    BuildContext context,
    List<AggregatedItem> queue, {
    String? mediaSourceId,
  }) async {
    return shouldForceTranscodeForDolbyVisionQueue(
      context,
      queue,
      mediaSourceId: mediaSourceId ?? widget.selectedMediaSourceId,
    );
  }

  /// On Silo and Moonbase the host picks what a watch party watches, and
  /// anyone else can open a party by picking. A Jellyfin user who starts
  /// SyncPlay groups picks through SyncPlay instead.
  bool _canPickForWatchParty() {
    try {
      final party = GetIt.instance<SiloWatchPartyManager>();
      final moonbase =
          party.isMoonbase || (party.moonbaseAvailable && !startsSyncPlay());
      if (party.activeSiloClient == null && !moonbase) return false;
      return party.room?.isHost ?? true;
    } catch (_) {
      return false;
    }
  }

  Future<void> _pickForWatchParty(
    BuildContext context,
    AggregatedItem item,
  ) async {
    final party = GetIt.instance<SiloWatchPartyManager>();
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    final suggested = party.room?.isVoting == true && item.type == 'Movie';
    // A room plays files, so a series or season stands for its next episode.
    final episode = await _watchPartyEpisodeFor(item);
    if (!mounted) return;
    if (episode == null) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.noEpisodesLoaded)));
      return;
    }
    final picked = await party.pick(episode);
    if (!mounted) return;
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          !picked
              ? party.error ?? ''
              : suggested
              ? l10n.watchPartySuggested
              : l10n.watchPartyStaged,
        ),
      ),
    );
    if (picked) {
      unawaited(
        navigator.push(
          MaterialPageRoute<void>(builder: (_) => const SiloWatchPartyScreen()),
        ),
      );
    }
  }

  /// Next Up for a series, else its first unwatched episode (specials left
  /// out); a season's first unwatched episode. Other items are themselves.
  Future<AggregatedItem?> _watchPartyEpisodeFor(AggregatedItem item) async {
    Future<List<AggregatedItem>?> load(
      String seriesId, {
      String? seasonId,
    }) async {
      try {
        final data = await _clientForItem(
          item,
        ).itemsApi.getEpisodes(seriesId, seasonId: seasonId);
        return _mapRawItemsForServer(data['Items'], item.serverId);
      } catch (_) {
        return null;
      }
    }

    final List<AggregatedItem>? episodes;
    switch (item.type) {
      case 'Series':
        if (viewModel.nextUp != null) return viewModel.nextUp;
        // Episodes with no season number aren't specials.
        episodes = (await load(
          item.id,
        ))?.where((e) => e.parentIndexNumber != 0).toList();
      case 'Season':
        // The page's own list may not have loaded yet.
        final seriesId = item.seriesId;
        episodes = viewModel.episodes.isNotEmpty || seriesId == null
            ? viewModel.episodes
            : await load(seriesId, seasonId: item.id);
      default:
        return item;
    }
    if (episodes == null) return null;
    final playable = episodes.where(isEligibleNextEpisodeCandidate);
    return playable.where((e) => !e.isPlayed).firstOrNull ??
        playable.firstOrNull;
  }

  void _watchWithGroup(BuildContext context, AggregatedItem item) {
    _play(context, item);
    final syncPlay = GetIt.instance<SyncPlayManager>();
    final l10n = AppLocalizations.of(context);
    final groupName =
        syncPlay.state.groupName ?? l10n.syncPlayGroupFallbackName;
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.syncPlaySyncingPlaybackToGroup(groupName))),
      );
    }
  }

  void _showAdvancedPlaybackMenu(
    BuildContext context,
    AggregatedItem item, {
    bool forceStartOver = false,
  }) async {
    // A long press can land after the page it came from has closed.
    if (!context.mounted) return;
    // Transcode overrides and the external player handoff shouldn't be a
    // long press away in Kids Mode. Gated here to cover every entry point.
    if (GetIt.instance<UserPreferences>().get(
      UserPreferences.kidsModeEnabled,
    )) {
      return;
    }
    final l10n = AppLocalizations.of(context);
    final resume =
        !forceStartOver && (item.playbackPosition?.inMilliseconds ?? 0) > 0;

    final canChangeArtwork =
        GetIt.instance<UserRepository>().currentUser?.isAdministrator ?? false;

    final options = [
      if (canChangeArtwork)
        _AdvancedPlaybackOption(
          label: l10n.changeArtwork,
          icon: Icons.image_outlined,
          onTap: () async {
            final changed = await ChangeArtworkDialog.show(context, item: item);
            if (changed == true) {
              viewModel.load();
            }
          },
        ),
      if (PlatformDetection.isAndroid &&
          GetIt.instance<UserPreferences>()
              .get(UserPreferences.externalPlayerComponentName)
              .trim()
              .isNotEmpty)
        _AdvancedPlaybackOption(
          label: 'Open in External Player',
          icon: Icons.open_in_new,
          onTap: () {
            _play(context, item, resume: resume, openInExternalPlayer: true);
          },
        ),
      if (canPlayFromServer(item))
        _AdvancedPlaybackOption(
          label: l10n.playFromServer,
          icon: Icons.cloud_outlined,
          onTap: () {
            GetIt.instance<PlaybackManager>().streamFromServerOnce(item.id);
            _play(context, item, resume: resume);
          },
        ),
      _AdvancedPlaybackOption(
        label: 'Transcode Stream: High Quality (1080p)',
        icon: Icons.high_quality,
        onTap: () {
          _play(
            context,
            item,
            resume: resume,
            forceMaxBitrateMbps: 4,
            forceTranscode: true,
          );
        },
      ),
      _AdvancedPlaybackOption(
        label: 'Transcode Stream: Medium Quality (720p)',
        icon: Icons.video_settings,
        onTap: () {
          _play(
            context,
            item,
            resume: resume,
            forceMaxBitrateMbps: 2,
            forceTranscode: true,
          );
        },
      ),
      _AdvancedPlaybackOption(
        label: 'Transcode Stream: Low Quality (480p)',
        icon: Icons.sd,
        onTap: () {
          _play(
            context,
            item,
            resume: resume,
            forceMaxBitrateMbps: 1,
            forceTranscode: true,
          );
        },
      ),
    ];

    var picked = false;
    await showFocusRestoringDialog<void>(
      context: context,
      useRootNavigator: false,
      builder: (dialogContext) => SimpleDialog(
        title: const Text('Advanced Playback'),
        // Lines the row icons up under the title.
        contentPadding: const EdgeInsets.fromLTRB(4, 12, 4, 16),
        children: options.asMap().entries.map((entry) {
          final i = entry.key;
          final option = entry.value;
          return MenuActionRow(
            icon: option.icon,
            label: option.label,
            autofocus: i == 0,
            onPressed: () {
              if (picked) return;
              picked = true;
              Navigator.of(dialogContext).pop();
              option.onTap();
            },
          );
        }).toList(),
      ),
    );
  }

  Future<void> _play(
    BuildContext context,
    AggregatedItem item, {
    bool resume = false,
    int? forceMaxBitrateMbps,
    bool forceTranscode = false,
    bool openInExternalPlayer = false,
  }) async {
    if (_playLaunchInFlight) return;
    _playLaunchInFlight = true;
    try {
      final manager = GetIt.instance<PlaybackManager>();
      manager.setBitrateOverride(forceMaxBitrateMbps);
      if (openInExternalPlayer) {
        manager.forceExternalPlayerOnce();
      }
      await _playInternal(
        context,
        item,
        resume: resume,
        forceTranscode: forceTranscode,
        useExternalPlayer:
            openInExternalPlayer ||
            (PlatformDetection.isTV &&
                ExternalPlayerPolicy.coversQueue([item])),
      );
    } finally {
      _playLaunchInFlight = false;
    }
  }

  Future<void> playItem(
      BuildContext context,
      AggregatedItem item, {
        bool resume = false,
      }) {
    return _play(
      context,
      item,
      resume: resume,
    );
  }

  void shuffleItem(BuildContext context, AggregatedItem item) =>
      _shuffle(context, item);

  void _shuffle(BuildContext context, AggregatedItem item) async {
    if (_playLaunchInFlight) return;
    _playLaunchInFlight = true;
    try {
      await _shuffleInternal(context, item);
    } finally {
      _playLaunchInFlight = false;
    }
  }

  bool _supportsShuffle(AggregatedItem item) {
    switch (item.type) {
      case 'Series':
        // The seasons can land after the buttons show, so the item's own
        // season count stands in until then.
        return viewModel.nextUp != null ||
            (viewModel.seasonsLoaded
                ? viewModel.seasons.isNotEmpty
                : (item.childCount ?? 0) > 0);
      case 'Season':
        return viewModel.episodes.length > 1;
      case 'BoxSet':
        return viewModel.collectionItems.length > 1 ||
            (item.rawData['ChildCount'] as num? ?? 0) > 1;
      case 'Folder':
      case 'CollectionFolder':
      case 'UserView':
        final childCount = item.rawData['ChildCount'];
        if (childCount is num) {
          return childCount > 1;
        }
        return true;
      case 'MusicArtist':
      case 'AlbumArtist':
        if (viewModel.tracks.isNotEmpty) return viewModel.tracks.length > 1;
        if (viewModel.albums.isNotEmpty) return true;
        final childCount =
            item.rawData['ChildCount'] ?? item.rawData['SongCount'];
        if (childCount is num) return childCount > 1;
        return true;
      case 'MusicAlbum':
      case 'Playlist':
        if (item.type == 'Playlist' && widget.playlistTracksOverride != null) {
          return widget.playlistTracksOverride!.length > 1;
        }
        final playlistTracks =
            widget.playlistTracksOverride ?? viewModel.tracks;
        if (playlistTracks.isNotEmpty) return playlistTracks.length > 1;
        final childCount =
            item.rawData['ChildCount'] ??
            item.rawData['SongCount'] ??
            item.rawData['RecursiveItemCount'];
        if (childCount is num) return childCount > 1;
        return true;
      default:
        return false;
    }
  }

  MediaServerClient _clientForItem(AggregatedItem item) {
    final clientFactory = GetIt.instance<MediaServerClientFactory>();
    final defaultClient = GetIt.instance<MediaServerClient>();
    if (item.serverId.isEmpty) {
      return defaultClient;
    }
    return clientFactory.getClientIfExists(item.serverId) ?? defaultClient;
  }

  Future<AggregatedItem> _ensureHydrated(AggregatedItem target) async {
    if (target.mediaSources.isNotEmpty) {
      return target;
    }
    try {
      final client = _clientForItem(target);
      final fullData = await client.itemsApi.getItem(target.id);
      return AggregatedItem(
        id: target.id,
        serverId: target.serverId,
        rawData: Map<String, dynamic>.from(fullData),
      );
    } catch (_) {
      return target;
    }
  }

  /// Whether [item] could get prerolls. The server decides which libraries
  /// actually get them, so this only rules out what can't ever carry one.
  bool _mayHavePrerolls(AggregatedItem item) {
    if ((item.rawData['MediaType'] as String?) != 'Video' ||
        item.type == 'TvChannel' ||
        (item.rawData['Status'] as String?) == 'InProgress') {
      return false;
    }
    final prefs = GetIt.instance<UserPreferences>();
    if (!prefs.get(UserPreferences.cinemaModeEnabled)) return false;
    return item.type != 'Episode' ||
        prefs.get(UserPreferences.cinemaModeEpisodesEnabled);
  }

  static String _itemKey(AggregatedItem item) =>
      '${item.serverId}/${item.id}';

  /// Asks for the page item's prerolls as soon as it loads, so a Play press
  /// finds the answer waiting. The next play of that item takes it.
  void _maybeStartIntrosLookup() {
    final item = viewModel.item;
    if (item == null ||
        _earlyIntros?.key == _itemKey(item) ||
        !_mayHavePrerolls(item)) {
      return;
    }
    final intros = _clientForItem(item).itemsApi.getIntros(item.id);
    // A failure still reaches the play that awaits it, which then starts
    // without prerolls.
    intros.ignore();
    _earlyIntros = (key: _itemKey(item), intros: intros);
  }

  Future<List<AggregatedItem>> _prerollsForStart(
    AggregatedItem item,
    Duration startPosition, {
    required bool useExternalPlayer,
  }) async {
    if (useExternalPlayer ||
        startPosition > Duration.zero ||
        !_mayHavePrerolls(item)) {
      return const [];
    }

    try {
      final early = _earlyIntros;
      final Future<List<Map<String, dynamic>>> lookup;
      if (early != null && early.key == _itemKey(item)) {
        _earlyIntros = null;
        lookup = early.intros;
      } else {
        lookup = _clientForItem(item).itemsApi.getIntros(item.id);
      }
      final intros = await lookup;
      if (intros.isEmpty) {
        return const [];
      }

      final prerolls = <AggregatedItem>[];
      for (final raw in intros) {
        final id = raw['Id']?.toString();
        if (id == null || id.isEmpty) {
          continue;
        }
        final prerollRaw = Map<String, dynamic>.from(raw)
          ..['__moonfinIsPreroll'] = true;
        prerolls.add(
          AggregatedItem(id: id, serverId: item.serverId, rawData: prerollRaw),
        );
      }
      return prerolls;
    } catch (_) {
      return const [];
    }
  }

  /// The other files of a movie or episode split across several, like DVD1
  /// and DVD2, so they play on after it.
  Future<List<AggregatedItem>> _additionalPartsFor(
    AggregatedItem item,
    String? mediaSourceId,
  ) async {
    if (item.partCount < 2) return const [];
    // A picked alternate version has its own parts under its own id.
    final partsId = (mediaSourceId?.isNotEmpty ?? false)
        ? mediaSourceId!
        : item.id;
    try {
      final client = _clientForItem(item);
      final parts = await client.itemsApi.getAdditionalParts(partsId);
      return _mapRawItemsForServer(parts, item.serverId);
    } catch (_) {
      return const [];
    }
  }

  /// Starts [queue] with any [prerolls] playing ahead of [target] and its
  /// additional parts after it.
  ///
  /// The prerolls go in front of the target rather than in front of the queue,
  /// which can open on an earlier episode, so [startIndex] ends up pointing at
  /// the first preroll. The stream picks belong to the target, so when a
  /// preroll plays first they're held back instead of landing on the preroll.
  Future<void> _playQueueWithPrerolls(
    PlaybackManager manager, {
    PlaybackLaunchSession? launchSession,
    required List<AggregatedItem> queue,
    required List<AggregatedItem> prerolls,
    required AggregatedItem target,
    required Duration startPosition,
    required bool directAllowed,
    int startIndex = 0,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    String? mediaSourceId,
    bool audioSelectionExplicit = false,
    bool subtitleSelectionExplicit = false,
  }) async {
    final parts = await _additionalPartsFor(target, mediaSourceId);
    final withParts = queueWithAdditionalParts(
      queue,
      startIndex: startIndex,
      target: target,
      parts: parts,
    );
    if (!identical(withParts, queue)) {
      (startIndex, startPosition) = startInParts(
        startIndex: startIndex,
        startPosition: startPosition,
        firstFile: detailRuntimeForItem(
          target,
          selectedMediaSourceForItem(target, mediaSourceId),
        ),
        parts: parts,
      );
    }
    queue = withParts;
    final applyNow = prerolls.isEmpty;
    Future<void> playItems() => manager.playItems(
      applyNow
          ? queue
          : <AggregatedItem>[
              ...queue.take(startIndex),
              ...prerolls,
              ...queue.skip(startIndex),
            ],
      startIndex: startIndex,
      startPosition: startPosition,
      audioStreamIndex: applyNow ? audioStreamIndex : null,
      subtitleStreamIndex: applyNow ? subtitleStreamIndex : null,
      audioSelectionExplicit: applyNow && audioSelectionExplicit,
      subtitleSelectionExplicit: applyNow && subtitleSelectionExplicit,
      mediaSourceId: applyNow ? mediaSourceId : null,
      pinMediaSource: _isPickedVersion(widget.viewModel, mediaSourceId),
      enableDirectPlay: directAllowed,
      enableDirectStream: directAllowed,
    );
    final playItemsFuture = launchSession == null
        ? playItems()
        : launchSession.runIfActive(playItems);
    // playItems wipes any pending overrides as its first act, so the held back
    // picks have to land after the call and before the await.
    if (!applyNow &&
        (audioStreamIndex != null ||
            subtitleStreamIndex != null ||
            (mediaSourceId?.isNotEmpty ?? false))) {
      manager.setPendingItemOverrides(
        itemId: target.id,
        audioStreamIndex: audioStreamIndex,
        subtitleStreamIndex: subtitleStreamIndex,
        mediaSourceId: mediaSourceId,
        pinMediaSource: _isPickedVersion(widget.viewModel, mediaSourceId),
        audioSelectionExplicit: audioSelectionExplicit,
        subtitleSelectionExplicit: subtitleSelectionExplicit,
      );
    }
    await playItemsFuture;
  }

  Future<List<AggregatedItem>> _shuffleQueueForItem(AggregatedItem item) async {
    const shuffleQueueFields = 'Overview,RunTimeTicks,UserData';
    switch (item.type) {
      case 'Series':
        if (viewModel.episodes.length > 1) {
          return viewModel.episodes;
        }
        return _loadSeriesEpisodesForShuffle(item, fields: shuffleQueueFields);
      case 'Season':
        return viewModel.episodes;
      case 'BoxSet':
        if (viewModel.collectionItems.length > 1) {
          return viewModel.collectionItems;
        }
        return _loadFolderPlayableItemsForShuffle(
          item,
          fields: shuffleQueueFields,
        );
      case 'Folder':
      case 'CollectionFolder':
      case 'UserView':
        return _loadFolderPlayableItemsForShuffle(
          item,
          fields: shuffleQueueFields,
        );
      case 'MusicArtist':
      case 'AlbumArtist':
        if (viewModel.tracks.isNotEmpty) {
          return viewModel.tracks;
        }
        final client = _clientForItem(item);
        final data = await client.itemsApi.getItems(
          artistIds: [item.id],
          includeItemTypes: const ['Audio'],
          sortBy: 'Album,ParentIndexNumber,IndexNumber,SortName',
          recursive: true,
          fields: 'PrimaryImageAspectRatio,BasicSyncInfo',
        );
        return _mapRawItemsForServer(data['Items'], item.serverId);
      case 'MusicAlbum':
        if (viewModel.tracks.isNotEmpty) {
          return viewModel.tracks;
        }
        final client = _clientForItem(item);
        final data = await client.itemsApi.getItems(
          parentId: item.id,
          includeItemTypes: const ['Audio'],
          sortBy: 'ParentIndexNumber,IndexNumber,SortName',
          fields: 'PrimaryImageAspectRatio,BasicSyncInfo',
        );
        return _mapRawItemsForServer(data['Items'], item.serverId);
      case 'Playlist':
        if (widget.playlistTracksOverride != null) {
          return widget.playlistTracksOverride!;
        }
        if (viewModel.tracks.isNotEmpty) {
          return viewModel.tracks;
        }
        final client = _clientForItem(item);
        final data = await client.itemsApi.getPlaylistItems(item.id);
        return _mapRawItemsForServer(data['Items'], item.serverId);
      default:
        return const [];
    }
  }

  Future<List<AggregatedItem>> _loadSeriesEpisodesForShuffle(
    AggregatedItem item, {
    required String fields,
  }) async {
    final client = _clientForItem(item);
    try {
      final data = await client.itemsApi.getEpisodes(item.id, fields: fields);
      return _mapRawItemsForServer(data['Items'], item.serverId);
    } catch (_) {
      return const [];
    }
  }

  Future<List<AggregatedItem>> _loadFolderPlayableItemsForShuffle(
    AggregatedItem item, {
    required String fields,
  }) async {
    final client = _clientForItem(item);
    try {
      final isBoxSet = item.type == 'BoxSet';
      final data = await client.itemsApi.getItems(
        parentId: item.id,
        recursive: true,
        includeItemTypes: const ['Episode', 'Movie', 'Video', 'Audio'],
        sortBy: isBoxSet ? 'PremiereDate,ProductionYear,SortName' : 'SortName',
        sortOrder: isBoxSet ? 'Ascending' : null,
        fields: fields,
      );
      return _mapRawItemsForServer(data['Items'], item.serverId);
    } catch (_) {
      return const [];
    }
  }

  List<AggregatedItem> _mapRawItemsForServer(
    dynamic rawItems,
    String serverId,
  ) {
    final items =
        (rawItems as List?)
            ?.whereType<Map>()
            .map((raw) => raw.cast<String, dynamic>())
            .toList() ??
        const <Map<String, dynamic>>[];
    return items
        .where((raw) {
          final id = raw['Id']?.toString();
          return id != null && id.isNotEmpty;
        })
        .map(
          (raw) => AggregatedItem(
            id: raw['Id']?.toString() ?? '',
            serverId: serverId,
            rawData: raw,
          ),
        )
        .toList();
  }

  /// The playable season list that actually holds [target], as the season pages
  /// display it.
  ///
  /// A special is filed under Specials but shown inside a regular season once
  /// the library inlines it, and nothing on the item says which season claimed
  /// it. So for a special, ask about the seasons of its neighbours in aired
  /// order — the one that lists it is the one to queue. Regular episodes take
  /// the first candidate, their own season, on the first request.
  Future<List<AggregatedItem>> _seasonQueueContaining(
    MediaServerClient client, {
    required String seriesId,
    required String serverId,
    required AggregatedItem target,
    required List<AggregatedItem> airedEpisodes,
    required String fields,
  }) async {
    final candidates = <String>[];
    void addCandidate(String? seasonId) {
      if (seasonId == null || seasonId.isEmpty) return;
      if (candidates.contains(seasonId)) return;
      candidates.add(seasonId);
    }

    if (isSpecialEpisode(target)) {
      final at = airedEpisodes.indexWhere((e) => e.id == target.id);
      if (at >= 0) {
        // Airs-before is the common case, so the season that follows leads.
        for (var i = at + 1; i < airedEpisodes.length; i++) {
          if (isSpecialEpisode(airedEpisodes[i])) continue;
          addCandidate(airedEpisodes[i].seasonId);
          break;
        }
        for (var i = at - 1; i >= 0; i--) {
          if (isSpecialEpisode(airedEpisodes[i])) continue;
          addCandidate(airedEpisodes[i].seasonId);
          break;
        }
      }
    }
    addCandidate(target.seasonId);

    for (final seasonId in candidates) {
      try {
        final seasonData = await client.itemsApi.getEpisodes(
          seriesId,
          seasonId: seasonId,
          fields: fields,
        );
        final seasonEpisodes = _mapRawItemsForServer(
          seasonData['Items'],
          serverId,
        );
        if (!seasonEpisodes.any((e) => e.id == target.id)) continue;
        final playable = seasonEpisodes
            .where(isEligibleNextEpisodeCandidate)
            .toList();
        if (playable.isNotEmpty) return playable;
      } catch (_) {}
    }
    return const <AggregatedItem>[];
  }

  Future<List<AggregatedItem>> _truncateQueueIfImmediateNextUnplayable(
    List<AggregatedItem> queue, {
    required int startIndex,
  }) async {
    if (startIndex < 0 || startIndex >= queue.length - 1) {
      return queue;
    }

    // Queues arrive without MediaSources and a missing key reads as playable,
    // so hydrate the next item first or a broken episode passes the check and
    // fails once the current one ends.
    final nextIndex = startIndex + 1;
    final immediateNext = await _ensureHydrated(queue[nextIndex]);
    queue[nextIndex] = immediateNext;
    if (isEligibleNextEpisodeCandidate(immediateNext)) {
      return queue;
    }

    return queue.sublist(0, nextIndex);
  }

  /// Hydrates the episode about to play while the one after it is checked,
  /// since neither waits on the other. The page's own item already carries
  /// MediaSources, so it's reused instead of fetched again.
  Future<(AggregatedItem, List<AggregatedItem>)> _hydrateEpisodeQueue(
    List<AggregatedItem> queue,
    int index, {
    AggregatedItem? pageItem,
  }) async {
    final queued = queue[index];
    final hydrated =
        pageItem != null &&
            queued.id == pageItem.id &&
            pageItem.mediaSources.isNotEmpty
        ? Future.value(pageItem)
        : _ensureHydrated(queued);
    final truncated = _truncateQueueIfImmediateNextUnplayable(
      queue,
      startIndex: index,
    );
    final selected = await hydrated;
    queue[index] = selected;
    final result = await truncated;
    // A shortened queue is a copy that may predate the swap above.
    result[index] = selected;
    return (selected, result);
  }

  /// Starts what only needs the page's own item before the player screen is
  /// pushed, so it overlaps building that screen: the preroll lookup, and
  /// Media3's download of the file's startup bytes. Items without their own
  /// media, like a series or a playlist, play something else and are skipped.
  Future<List<AggregatedItem>>? _startEarlyPlaybackWork(
    AggregatedItem item, {
    required Duration startPosition,
    required bool useExternalPlayer,
    required bool forceTranscode,
  }) {
    if (item.rawData['MediaType'] != 'Video' || item.mediaSources.isEmpty) {
      return null;
    }
    if (!useExternalPlayer && !forceTranscode) _prefetchStartupBytes(item);
    return _prerollsForStart(
      item,
      startPosition,
      useExternalPlayer: useExternalPlayer,
    );
  }

  /// Once the page has been open a moment, fetches just its file's header and
  /// index, a few megabytes at most, so a later Play finds them on disk. A page
  /// left right away fetches nothing.
  void _maybeScheduleIndexPrefetch() {
    final item = viewModel.item;
    if (item == null ||
        _indexPrefetchKey == _itemKey(item) ||
        item.rawData['MediaType'] != 'Video' ||
        item.mediaSources.isEmpty ||
        (PlatformDetection.isTV && ExternalPlayerPolicy.coversQueue([item]))) {
      return;
    }
    _indexPrefetchKey = _itemKey(item);
    _indexPrefetchTimer?.cancel();
    _indexPrefetchTimer = Timer(_indexPrefetchDelay, () {
      if (!mounted || ModalRoute.of(context)?.isCurrent == false) return;
      _prefetchStartupBytes(item, indexOnly: true);
    });
  }

  void _prefetchStartupBytes(AggregatedItem item, {bool indexOnly = false}) {
    if (!PlatformDetection.isAndroid) return;
    final prefs = GetIt.instance<UserPreferences>();
    if (prefs.get(UserPreferences.playbackEnginePreference) !=
        PlaybackEnginePreference.media3) {
      return;
    }
    final source = selectedMediaSourceForItem(
      item,
      widget.selectedMediaSourceId,
    );
    final sourceId = source?['Id']?.toString();
    if (source == null ||
        sourceId == null ||
        source['Protocol'] != 'File' ||
        source['IsRemote'] == true) {
      return;
    }
    final client = _clientForItem(item);
    final token = client.accessToken;
    final type = client.serverType;
    if (token == null ||
        (type != ServerType.jellyfin && type != ServerType.emby)) {
      return;
    }
    final url = client.playbackApi.getStreamUrl(
      item.id,
      mediaSourceId: sourceId,
    );
    final separator = url.contains('?') ? '&' : '?';
    Media3PlayerBackend.prefetchStartup(
      url:
          '$url$separator${type.tokenQueryParam}='
          '${Uri.encodeQueryComponent(token)}',
      bitrate: (source['Bitrate'] as num?)?.toInt(),
      indexOnly: indexOnly,
    );
  }

  Future<bool> _pushPlayerRouteWhileStartingPlayback(
    BuildContext context, {
    required String destination,
    required PlaybackStarter startPlayback,
    bool reloadOnReturn = true,
  }) async {
    if (!context.mounted) return false;
    final manager = GetIt.instance<PlaybackManager>();
    final started = await launchPlayerWhilePreparing(
      context,
      manager: manager,
      destination: destination,
      startPlayback: startPlayback,
    );
    if (!started || !context.mounted) return false;

    _syncAudioSelectionFromActivePlayback();
    _syncSubtitleSelectionFromActivePlayback();

    final lastPlayed = manager.lastPlayedItem;
    if (lastPlayed is AggregatedItem) {
      final lastPlayedType = lastPlayed.type?.toLowerCase();
      final currentType = viewModel.item?.type?.toLowerCase();

      if (currentType == 'episode' &&
          lastPlayedType == 'episode' &&
          lastPlayed.id != widget.itemId) {
        if (context.mounted) {
          // An inlined special owns the Specials season while being listed in
          // the one on screen, so membership of the loaded list — not the
          // season id — decides whether playback left the season.
          final browsedSeasonId = viewModel.effectiveSeasonId;
          final stayedInSeason =
              viewModel.episodes.any((e) => e.id == lastPlayed.id) ||
              lastPlayed.seasonId == browsedSeasonId;
          // A special's own season is Specials, which is never the season the
          // viewer was moved into — rebuilding the stack under it would land
          // them exactly where this whole change keeps them out of.
          if (!stayedInSeason &&
              !isSpecialEpisode(lastPlayed) &&
              lastPlayed.seasonId != null &&
              lastPlayed.seasonId!.isNotEmpty) {
            final router = GoRouter.of(context);
            router.pushReplacement(
              Destinations.item(
                lastPlayed.seasonId!,
                serverId: lastPlayed.serverId,
              ),
            );
            WidgetsBinding.instance.addPostFrameCallback((_) {
              router.push(
                Destinations.item(lastPlayed.id, serverId: lastPlayed.serverId),
              );
            });
          } else {
            context.pushReplacement(
              Destinations.item(
                lastPlayed.id,
                serverId: lastPlayed.serverId,
                seasonContext: seasonContextParam(
                  contextSeasonId: browsedSeasonId,
                  episodeSeasonId: lastPlayed.seasonId,
                ),
              ),
            );
          }
        }
        return true;
      } else if (currentType == 'season' &&
          lastPlayedType == 'episode' &&
          lastPlayed.seasonId != null &&
          lastPlayed.seasonId!.isNotEmpty &&
          lastPlayed.seasonId != widget.itemId &&
          // A special inlined into this season is displayed here, so finishing
          // on one must not bounce the viewer over to the Specials season.
          !viewModel.episodes.any((e) => e.id == lastPlayed.id)) {
        if (context.mounted) {
          context.pushReplacement(
            Destinations.item(
              lastPlayed.seasonId!,
              serverId: lastPlayed.serverId,
            ),
          );
        }
        return true;
      }
    }

    if (reloadOnReturn) {
      viewModel.load();
    }
    return true;
  }

  /// Puts [queue] in playlist order. Items the playlist doesn't list go last,
  /// in the order they arrived.
  static void _sortQueueByFlattenedIds(
    List<AggregatedItem> queue,
    List<String>? flattenedIds,
  ) {
    if (flattenedIds == null || flattenedIds.isEmpty || queue.length < 2) return;
    final idOrder = {
      for (var i = 0; i < flattenedIds.length; i++) flattenedIds[i]: i,
    };
    final originalIndices = {
      for (var i = 0; i < queue.length; i++) queue[i].id: i,
    };
    queue.sort((a, b) {
      final aRank = idOrder[a.id];
      final bRank = idOrder[b.id];
      if (aRank != null && bRank != null) {
        return aRank.compareTo(bRank);
      }
      if (aRank != null) return -1;
      if (bRank != null) return 1;
      final aOrig = originalIndices[a.id] ?? 0;
      final bOrig = originalIndices[b.id] ?? 0;
      return aOrig.compareTo(bOrig);
    });
  }

  /// Resolves where a mixed video queue should start playing. Resumes an item
  /// left partway through, otherwise the first unwatched one, and the top when
  /// everything is watched or nothing has been started. With [resumeRewatch], a
  /// watched queue with an item being rewatched resumes that item.
  static (int, Duration) _resolveQueueResumeStart(
    List<AggregatedItem> items, {
    bool resumeRewatch = false,
  }) {
    final allWatched = items.every((e) => e.isPlayed);
    final allUnwatched = items.every(
      (e) =>
          !e.isPlayed &&
          (e.playbackPosition == null || e.playbackPosition == Duration.zero),
    );
    final rewatch = allWatched && resumeRewatch ? latestRewatch(items) : null;
    if (rewatch != null) {
      return (items.indexOf(rewatch), rewatch.playbackPosition!);
    }
    if (allWatched || allUnwatched) return (0, Duration.zero);

    final resumeIndex = items.indexWhere(
      (e) =>
          !e.isPlayed &&
          e.playbackPosition != null &&
          e.playbackPosition! > Duration.zero,
    );
    if (resumeIndex >= 0) {
      return (
        resumeIndex,
        items[resumeIndex].playbackPosition ?? Duration.zero,
      );
    }

    final nextUnwatchedIndex = items.indexWhere((e) => !e.isPlayed);
    return (nextUnwatchedIndex >= 0 ? nextUnwatchedIndex : 0, Duration.zero);
  }

  Future<void> _playInternal(
    BuildContext context,
    AggregatedItem item, {
    bool resume = false,
    bool forceTranscode = false,
    bool useExternalPlayer = false,
  }) async {
    final manager = GetIt.instance<PlaybackManager>();
    final mediaStreams = _mediaStreamsForCurrentSelection(item);
    final audioStreams = mediaStreams
        .where((s) => s['Type'] == 'Audio')
        .toList();
    final subtitleStreams = mediaStreams
        .where((s) => s['Type'] == 'Subtitle')
        .toList();
    final audioStreamIndex = _effectiveAudioStreamIndex(audioStreams);
    final subtitleStreamIndex = _effectiveSubtitleStreamIndex(
      subtitleStreams,
      audioStreams,
      item: item,
    );

    if (item.type == 'Photo') {
      await context.push(Destinations.photo(item.id));
      return;
    }

    if (Destinations.isLiveTvChannelType(item.type)) {
      final timerId = (item.rawData['CurrentProgram'] as Map?)?['TimerId'];
      if (timerId != null &&
          await offerRecordingFromStart(context, timerId: timerId.toString()) !=
              false) {
        return;
      }
      if (!context.mounted) return;
      await context.push(Destinations.liveTvChannel(item.id));
      return;
    }

    if (_isReadableBookItem(item)) {
      if (PlatformDetection.isAppleTV) {
        await showBookReadingUnavailableDialog(context);
        return;
      }
      final extension = BookReaderService.detectExtension(item);
      if (extension != null &&
          !BookReaderService.isSupportedExtension(extension)) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                AppLocalizations.of(context).unsupportedBookFormat(extension),
              ),
            ),
          );
        }
        return;
      }

      await context.push(Destinations.book(item.id, serverId: item.serverId));
      viewModel.load();
      return;
    }

    final mediaType = item.rawData['MediaType'] as String?;
    // Route by what the queue will contain, not just the tapped item: artists
    // are containers whose Type is not 'Audio' and whose MediaType is null,
    // but their play queue is all tracks. Without them here the queue opened
    // in the video player, which formats disc/track as "S1:E2".
    final isAudio =
        item.type == 'Audio' ||
        item.type == 'MusicAlbum' ||
        item.type == 'AudioBook' ||
        item.type == 'MusicArtist' ||
        item.type == 'AlbumArtist' ||
        mediaType == 'Audio';

    final earlyStart = resume
        ? (item.playbackPosition ?? Duration.zero)
        : Duration.zero;
    final earlyPrerolls = isAudio
        ? null
        : _startEarlyPlaybackWork(
            item,
            startPosition: earlyStart,
            useExternalPlayer: useExternalPlayer,
            forceTranscode: forceTranscode,
          );
    Future<List<AggregatedItem>> prerollsFor(
      AggregatedItem target,
      Duration startPosition,
    ) =>
        earlyPrerolls != null &&
            target.id == item.id &&
            startPosition == earlyStart
        ? earlyPrerolls
        : _prerollsForStart(
            target,
            startPosition,
            useExternalPlayer: useExternalPlayer,
          );

    PlaybackLaunchSession? launchSession;
    Future<bool> preparePlayback() => _runWithDolbyVisionStartupFallbackPrompt(
      context,
      manager,
      () async {
        switch (item.type) {
          case 'Series':
            const episodeQueueFields = 'Overview,RunTimeTicks,UserData';

            final client = _clientForItem(item);
            final ws = watchStateOf(item);
            final isFullyWatched = ws.isFullyWatched;
            final isFullyUnwatched = ws.isFullyUnwatched;

            // An unwatched Next Up is the episode to play. The whole series
            // list is only needed to find a special's season, so skip it.
            final shownNextUp = viewModel.nextUp;
            final knownNextUp =
                !isFullyWatched &&
                    !isFullyUnwatched &&
                    shownNextUp != null &&
                    !shownNextUp.isPlayed &&
                    !isSpecialEpisode(shownNextUp)
                ? shownNextUp
                : null;
            final allEpisodes = knownNextUp != null
                ? <AggregatedItem>[]
                : _mapRawItemsForServer(
                    (await client.itemsApi.getEpisodes(
                      item.id,
                      fields: episodeQueueFields,
                    ))['Items'],
                    item.serverId,
                  ).where(isEligibleNextEpisodeCandidate).toList();

            if (knownNextUp == null && allEpisodes.isEmpty) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      AppLocalizations.of(context).noEpisodesLoaded,
                    ),
                  ),
                );
              }
              throw PlaybackStartupRecoveryAbortedException();
            }

            // Resuming a watched run carries on with an episode being
            // rewatched instead of starting over.
            final rewatch = isFullyWatched && resume
                ? latestRewatch(allEpisodes)
                : null;
            AggregatedItem targetEpisode;
            if (knownNextUp != null) {
              targetEpisode = knownNextUp;
            } else if (rewatch != null) {
              targetEpisode = rewatch;
            } else if (isFullyWatched || isFullyUnwatched) {
              targetEpisode = allEpisodes.firstWhere(
                (e) => e.parentIndexNumber == 1 && e.indexNumber == 1,
                orElse: () => allEpisodes.first,
              );
            } else {
              // Next Up arrives on its own future, so fall back to whatever is part
              // way through. First unwatched can sit behind the user, since a
              // skipped episode or a special counts as unwatched. A Next Up
              // marked played is stale until its refetch lands, so go on from
              // the first unwatched episode after it.
              final shownNextUp = viewModel.nextUp;
              var nextUp = shownNextUp;
              if (shownNextUp != null && shownNextUp.isPlayed) {
                final at = allEpisodes.indexWhere(
                  (e) => e.id == shownNextUp.id,
                );
                nextUp = at < 0
                    ? null
                    : allEpisodes
                          .skip(at + 1)
                          .where((e) => !e.isPlayed)
                          .firstOrNull;
              }
              targetEpisode =
                  nextUp ??
                  allEpisodes.firstWhere(
                    (e) => !e.isPlayed && (e.playedPercentage ?? 0) > 0,
                    orElse: () => allEpisodes.firstWhere(
                      (e) => !e.isPlayed,
                      orElse: () => allEpisodes.first,
                    ),
                  );
            }

            final playableSeasonEpisodes = await _seasonQueueContaining(
              client,
              seriesId: item.id,
              serverId: item.serverId,
              target: targetEpisode,
              airedEpisodes: allEpisodes,
              fields: episodeQueueFields,
            );
            final queueEpisodes = playableSeasonEpisodes.isNotEmpty
                ? playableSeasonEpisodes
                : <AggregatedItem>[targetEpisode];

            final startIndex = queueEpisodes.indexWhere(
              (e) => e.id == targetEpisode.id,
            );
            final idx = startIndex >= 0 ? startIndex : 0;
            final (selectedEpisode, seriesQueue) =
                await _hydrateEpisodeQueue(queueEpisodes, idx);
            final startPosition =
                resume && (rewatch != null || !isFullyWatched)
                ? (selectedEpisode.playbackPosition ?? Duration.zero)
                : Duration.zero;

            ensureLaunchStillWanted(launchSession);
            final prerolls = await _prerollsForStart(
              selectedEpisode,
              startPosition,
              useExternalPlayer: useExternalPlayer,
            );
            ensureLaunchStillWanted(launchSession);
            final dvForceTranscode =
                context.mounted &&
                await _shouldForceTranscodeForDolbyVision(context, [
                  selectedEpisode,
                ]);
            final directAllowed = !dvForceTranscode && !forceTranscode;

            final epMediaStreams = _mediaStreamsForCurrentSelection(
              selectedEpisode,
            );
            final epAudioStreams = epMediaStreams
                .where((s) => s['Type'] == 'Audio')
                .toList();
            final epSubtitleStreams = epMediaStreams
                .where((s) => s['Type'] == 'Subtitle')
                .toList();
            final epAudioStreamIndex = _effectiveAudioStreamIndex(
              epAudioStreams,
            );
            final epSubtitleStreamIndex = _effectiveSubtitleStreamIndex(
              epSubtitleStreams,
              epAudioStreams,
              item: selectedEpisode,
            );

            await _playQueueWithPrerolls(
              manager,
              launchSession: launchSession,
              queue: seriesQueue,
              prerolls: prerolls,
              target: selectedEpisode,
              startIndex: idx,
              startPosition: startPosition,
              audioStreamIndex: epAudioStreamIndex,
              subtitleStreamIndex: epSubtitleStreamIndex,
              directAllowed: directAllowed,
            );

          case 'Season':
            final episodes = viewModel.episodes
                .where(isEligibleNextEpisodeCandidate)
                .toList();
            if (episodes.isEmpty) {
              throw PlaybackStartupRecoveryAbortedException();
            }
            final startIndex = resume
                ? episodes.indexWhere(
                    (e) => (e.playedPercentage ?? 0) > 0 && !e.isPlayed,
                  )
                : episodes.indexWhere((e) => !e.isPlayed);
            final idx = startIndex >= 0 ? startIndex : 0;
            final (selectedEpisode, seasonQueue) =
                await _hydrateEpisodeQueue(episodes, idx);
            ensureLaunchStillWanted(launchSession);
            final startPosition = resume
                ? (selectedEpisode.playbackPosition ?? Duration.zero)
                : Duration.zero;
            ensureLaunchStillWanted(launchSession);
            final prerolls = await _prerollsForStart(
              selectedEpisode,
              startPosition,
              useExternalPlayer: useExternalPlayer,
            );
            ensureLaunchStillWanted(launchSession);
            final dvForceTranscode =
                context.mounted &&
                await _shouldForceTranscodeForDolbyVision(context, [
                  selectedEpisode,
                ]);
            final directAllowed = !dvForceTranscode && !forceTranscode;

            final epMediaStreams = _mediaStreamsForCurrentSelection(
              selectedEpisode,
            );
            final epAudioStreams = epMediaStreams
                .where((s) => s['Type'] == 'Audio')
                .toList();
            final epSubtitleStreams = epMediaStreams
                .where((s) => s['Type'] == 'Subtitle')
                .toList();
            final epAudioStreamIndex = _effectiveAudioStreamIndex(
              epAudioStreams,
            );
            final epSubtitleStreamIndex = _effectiveSubtitleStreamIndex(
              epSubtitleStreams,
              epAudioStreams,
              item: selectedEpisode,
            );

            await _playQueueWithPrerolls(
              manager,
              launchSession: launchSession,
              queue: seasonQueue,
              prerolls: prerolls,
              target: selectedEpisode,
              startIndex: idx,
              startPosition: startPosition,
              audioStreamIndex: epAudioStreamIndex,
              subtitleStreamIndex: epSubtitleStreamIndex,
              directAllowed: directAllowed,
            );

          case 'Episode':
            var episodes = viewModel.episodes;
            if (episodes.isEmpty || !episodes.any((e) => e.id == item.id)) {
              final seriesId = item.seriesId;
              // Matches the list on screen, which for an inlined special is the
              // season being browsed rather than Specials.
              final seasonId = viewModel.effectiveSeasonId ?? item.seasonId;
              if (seriesId != null && seriesId.isNotEmpty) {
                try {
                  const episodeQueueFields = 'Overview,RunTimeTicks,UserData';
                  final client = _clientForItem(item);
                  final data = await client.itemsApi.getEpisodes(
                    seriesId,
                    seasonId: seasonId,
                    fields: episodeQueueFields,
                  );
                  episodes = _mapRawItemsForServer(
                    data['Items'],
                    item.serverId,
                  );
                } catch (_) {}
              }
            }
            ensureLaunchStillWanted(launchSession);

            if (episodes.length > 1) {
              final playableEpisodes = episodes
                  .where(
                    (e) => e.id == item.id || isEligibleNextEpisodeCandidate(e),
                  )
                  .toList();
              final startIndex = playableEpisodes.indexWhere(
                (e) => e.id == item.id,
              );
              final idx = startIndex >= 0 ? startIndex : 0;
              final (selectedEpisode, episodeQueue) =
                  await _hydrateEpisodeQueue(
                    playableEpisodes,
                    idx,
                    pageItem: item,
                  );
              ensureLaunchStillWanted(launchSession);

              // Fallback to the master item's position context if it's the target episode
              final startPosition = resume
                  ? ((selectedEpisode.id == item.id
                            ? item.playbackPosition
                            : selectedEpisode.playbackPosition) ??
                        Duration.zero)
                  : Duration.zero;

              final prerolls = await prerollsFor(
                selectedEpisode,
                startPosition,
              );
              ensureLaunchStillWanted(launchSession);

              final dvForceTranscode =
                  context.mounted &&
                  await _shouldForceTranscodeForDolbyVision(context, [
                    selectedEpisode,
                  ], mediaSourceId: widget.selectedMediaSourceId);
              final directAllowed = !dvForceTranscode && !forceTranscode;
              await _playQueueWithPrerolls(
                manager,
                launchSession: launchSession,
                queue: episodeQueue,
                prerolls: prerolls,
                target: selectedEpisode,
                startIndex: idx,
                startPosition: startPosition,
                audioStreamIndex: audioStreamIndex,
                subtitleStreamIndex: subtitleStreamIndex,
                mediaSourceId: widget.selectedMediaSourceId,
                audioSelectionExplicit: viewModel.selectedAudioIndex != null,
                subtitleSelectionExplicit:
                    viewModel.selectedSubtitleIndex != null,
                directAllowed: directAllowed,
              );
              break;
            }
            continue defaultCase;

          case 'Movie':
          case 'Video':
            if (viewModel.item?.type == 'BoxSet') {
              final playableQueue = await _loadFolderPlayableItemsForShuffle(
                viewModel.item!,
                fields: 'Overview,RunTimeTicks,UserData',
              );
              if (playableQueue.isNotEmpty) {
                _sortQueueByFlattenedIds(playableQueue, viewModel.flattenedIds);
                final startIndex = playableQueue.indexWhere(
                  (e) => e.id == item.id,
                );
                if (startIndex >= 0) {
                  ensureLaunchStillWanted(launchSession);
                  var targetItem = playableQueue[startIndex];
                  targetItem = await _ensureHydrated(targetItem);
                  playableQueue[startIndex] = targetItem;
                  ensureLaunchStillWanted(launchSession);

                  final startPosition = resume
                      ? (targetItem.playbackPosition ??
                            item.playbackPosition ??
                            Duration.zero)
                      : Duration.zero;
                  final prerolls = await _prerollsForStart(
                    targetItem,
                    startPosition,
                    useExternalPlayer: useExternalPlayer,
                  );
                  ensureLaunchStillWanted(launchSession);

                  final selectedMediaSourceId = widget.selectedMediaSourceId;
                  final dvForceTranscode =
                      !isAudio &&
                      context.mounted &&
                      await _shouldForceTranscodeForDolbyVision(context, [
                        targetItem,
                      ], mediaSourceId: selectedMediaSourceId);
                  final directAllowed = !dvForceTranscode && !forceTranscode;

                  final epMediaStreams =
                      _mediaStreamsForCurrentSelection(targetItem);
                  final epAudioStreams = epMediaStreams
                      .where((s) => s['Type'] == 'Audio')
                      .toList();
                  final epSubtitleStreams = epMediaStreams
                      .where((s) => s['Type'] == 'Subtitle')
                      .toList();
                  final epAudioStreamIndex = _effectiveAudioStreamIndex(
                    epAudioStreams,
                  );
                  final epSubtitleStreamIndex = _effectiveSubtitleStreamIndex(
                    epSubtitleStreams,
                    epAudioStreams,
                    item: targetItem,
                  );

                  await _playQueueWithPrerolls(
                    manager,
                    launchSession: launchSession,
                    queue: playableQueue,
                    prerolls: prerolls,
                    target: targetItem,
                    startIndex: startIndex,
                    startPosition: startPosition,
                    audioStreamIndex: epAudioStreamIndex,
                    subtitleStreamIndex: epSubtitleStreamIndex,
                    mediaSourceId: selectedMediaSourceId,
                    audioSelectionExplicit:
                        viewModel.selectedAudioIndex != null,
                    subtitleSelectionExplicit:
                        viewModel.selectedSubtitleIndex != null,
                    directAllowed: directAllowed,
                  );
                  break;
                }
              }
            }
            continue defaultCase;

          case 'BoxSet':
            final playableQueue = await _loadFolderPlayableItemsForShuffle(
              item,
              fields: 'Overview,RunTimeTicks,UserData',
            );
            if (playableQueue.isEmpty) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      AppLocalizations.of(context).noEpisodesLoaded,
                    ),
                  ),
                );
              }
              throw PlaybackStartupRecoveryAbortedException();
            }

            _sortQueueByFlattenedIds(playableQueue, viewModel.flattenedIds);

            final (startIndex, startPosition) = _resolveQueueResumeStart(
              playableQueue,
              resumeRewatch: resume,
            );

            ensureLaunchStillWanted(launchSession);
            var targetItem = playableQueue[startIndex];
            targetItem = await _ensureHydrated(targetItem);
            playableQueue[startIndex] = targetItem;
            ensureLaunchStillWanted(launchSession);

            final dvForceTranscode =
                context.mounted &&
                await _shouldForceTranscodeForDolbyVision(context, [
                  targetItem,
                ]);
            final directAllowed = !dvForceTranscode && !forceTranscode;

            final epMediaStreams = _mediaStreamsForCurrentSelection(targetItem);
            final epAudioStreams = epMediaStreams
                .where((s) => s['Type'] == 'Audio')
                .toList();
            final epSubtitleStreams = epMediaStreams
                .where((s) => s['Type'] == 'Subtitle')
                .toList();
            final epAudioStreamIndex = _effectiveAudioStreamIndex(
              epAudioStreams,
            );
            final epSubtitleStreamIndex = _effectiveSubtitleStreamIndex(
              epSubtitleStreams,
              epAudioStreams,
              item: targetItem,
            );

            await runPlaybackStart(
              launchSession,
              () => manager.playItems(
                playableQueue,
                startIndex: startIndex,
                startPosition: startPosition,
                audioStreamIndex: epAudioStreamIndex,
                subtitleStreamIndex: epSubtitleStreamIndex,
                audioSelectionExplicit: false,
                subtitleSelectionExplicit: false,
                enableDirectPlay: directAllowed,
                enableDirectStream: directAllowed,
              ),
            );
            break;

          case 'MusicArtist':
            final client = _clientForItem(item);
            final data = await client.itemsApi.getItems(
              artistIds: [item.id],
              includeItemTypes: const ['Audio'],
              sortBy: 'Album,ParentIndexNumber,IndexNumber,SortName',
              recursive: true,
              fields: 'PrimaryImageAspectRatio,BasicSyncInfo',
            );
            final tracks = _mapRawItemsForServer(data['Items'], item.serverId);
            if (tracks.isEmpty) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(AppLocalizations.of(context).noItemsFound),
                  ),
                );
              }
              throw PlaybackStartupRecoveryAbortedException();
            }
            await runPlaybackStart(
              launchSession,
              () => manager.playItems(tracks),
            );
            break;

          case 'MusicAlbum':
            var tracks = viewModel.tracks;
            if (tracks.isEmpty) {
              final client = _clientForItem(item);
              final data = await client.itemsApi.getItems(
                parentId: item.id,
                includeItemTypes: const ['Audio'],
                sortBy: 'ParentIndexNumber,IndexNumber,SortName',
                fields:
                    'PrimaryImageAspectRatio,BasicSyncInfo,UserData,RunTimeTicks',
              );
              tracks = _mapRawItemsForServer(data['Items'], item.serverId);
            }
            if (tracks.isEmpty) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(AppLocalizations.of(context).noItemsFound),
                  ),
                );
              }
              throw PlaybackStartupRecoveryAbortedException();
            }
            int albumStartIndex = 0;
            if (resume) {
              final resumeIdx = tracks.indexWhere(
                (e) =>
                    !e.isPlayed &&
                    ((e.playbackPosition?.inMilliseconds ?? 0) > 0 ||
                        (e.playedPercentage ?? 0) > 0),
              );
              if (resumeIdx >= 0) {
                albumStartIndex = resumeIdx;
              }
            }
            // Music remembers which track was playing but starts it from the
            // beginning, matching standard music player behavior.
            await runPlaybackStart(
              launchSession,
              () => manager.playItems(tracks, startIndex: albumStartIndex),
            );
            break;

          case 'Playlist':
            var tracks = widget.playlistTracksOverride ?? viewModel.tracks;
            if (tracks.isEmpty && widget.playlistTracksOverride == null) {
              final client = _clientForItem(item);
              final data = await client.itemsApi.getPlaylistItems(item.id);
              tracks = _mapRawItemsForServer(data['Items'], item.serverId);
            }
            if (tracks.isEmpty) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(AppLocalizations.of(context).noItemsFound),
                  ),
                );
              }
              throw PlaybackStartupRecoveryAbortedException();
            }
            ensureLaunchStillWanted(launchSession);

            // Start at the first unwatched item, or resume the one left partway
            // through, instead of always restarting from the top.
            final (startIndex, startPosition) = _resolveQueueResumeStart(
              tracks,
            );

            // Playlists can contain video, so honor the Dolby Vision
            // force-transcode check before allowing direct play/stream.
            final dvForceTranscode =
                context.mounted &&
                await _shouldForceTranscodeForDolbyVision(context, tracks);
            final directAllowed = !dvForceTranscode && !forceTranscode;
            await runPlaybackStart(
              launchSession,
              () => manager.playItems(
                tracks,
                startIndex: startIndex,
                startPosition: startPosition,
                enableDirectPlay: directAllowed,
                enableDirectStream: directAllowed,
              ),
            );
            break;

          case 'AudioBook':
            final client = _clientForItem(item);
            const audioChildFields =
                'BasicSyncInfo,PrimaryImageAspectRatio,RunTimeTicks,MediaSources,MediaSourceCount,MediaType,IndexNumber,ParentIndexNumber,Artists,AlbumArtist,Genres,Chapters,UserData';
            bool isAudioChild(dynamic e) {
              final childType = e is Map ? e['Type']?.toString() : null;
              return childType == 'Audio' || childType == 'AudioBook';
            }

            // A container audiobook lists its chapters as child items, so only
            // a folder is worth asking about. A ParentId query against a leaf
            // times the server out, and where it answers it ignores the filter
            // and hands back the top level libraries, which the check drops.
            if (item.isFolder) {
              final data = await client.itemsApi.getItems(
                parentId: item.id,
                includeItemTypes: const ['Audio', 'AudioBook'],
                sortBy: 'ParentIndexNumber,IndexNumber,SortName',
                fields: audioChildFields,
              );
              final rawChildren = (data['Items'] as List?) ?? const [];
              final childItems = rawChildren.where(isAudioChild).toList();
              if (childItems.isNotEmpty) {
                final children = _mapRawItemsForServer(childItems, item.serverId);
                int startIndex = 0;
                Duration startPos = Duration.zero;
                if (resume) {
                  final resumeIdx = children.indexWhere(
                    (e) =>
                        !e.isPlayed &&
                        ((e.playbackPosition?.inMilliseconds ?? 0) > 0 ||
                            (e.playedPercentage ?? 0) > 0),
                  );
                  if (resumeIdx >= 0) {
                    startIndex = resumeIdx;
                    startPos =
                        children[resumeIdx].playbackPosition ?? Duration.zero;
                  } else {
                    final nextUnplayed = children.indexWhere((e) => !e.isPlayed);
                    if (nextUnplayed >= 0) {
                      startIndex = nextUnplayed;
                    }
                  }
                }
                await runPlaybackStart(
                  launchSession,
                  () => manager.playItems(
                    children,
                    startIndex: startIndex,
                    startPosition: startPos,
                  ),
                );
                break;
              }
            }

            // Leaf audiobook: enqueue the sibling chapters from the parent
            // folder so the book plays through, starting at this file.
            final parentId = item.rawData['ParentId']?.toString();
            if (parentId != null && parentId.isNotEmpty) {
              final siblingsRaw = await audiobookSiblingsRaw(
                client.itemsApi,
                parentId,
                fields: audioChildFields,
              );
              final siblings = _mapRawItemsForServer(
                siblingsRaw.where(isAudioChild).toList(),
                item.serverId,
              );
              final startIndex = siblings.indexWhere((t) => t.id == item.id);
              if (siblings.isNotEmpty && startIndex >= 0) {
                final targetSibling = siblings[startIndex];
                final startPos = resume
                    ? (targetSibling.playbackPosition ??
                          item.playbackPosition ??
                          Duration.zero)
                    : Duration.zero;
                await runPlaybackStart(
                  launchSession,
                  () => manager.playItems(
                    siblings,
                    startIndex: startIndex,
                    startPosition: startPos,
                  ),
                );
                break;
              }
            }

            continue defaultCase;

          defaultCase:
          default:
            final startPosition = resume
                ? (item.playbackPosition ?? Duration.zero)
                : Duration.zero;
            final prerolls = await prerollsFor(item, startPosition);
            ensureLaunchStillWanted(launchSession);
            final selectedMediaSourceId = widget.selectedMediaSourceId;
            final dvForceTranscode =
                !isAudio &&
                context.mounted &&
                await _shouldForceTranscodeForDolbyVision(context, [
                  item,
                ], mediaSourceId: selectedMediaSourceId);
            final directAllowed = !dvForceTranscode && !forceTranscode;
            await _playQueueWithPrerolls(
              manager,
              launchSession: launchSession,
              queue: <AggregatedItem>[item],
              prerolls: prerolls,
              target: item,
              startPosition: startPosition,
              audioStreamIndex: audioStreamIndex,
              subtitleStreamIndex: subtitleStreamIndex,
              mediaSourceId: selectedMediaSourceId,
              audioSelectionExplicit: viewModel.selectedAudioIndex != null,
              subtitleSelectionExplicit:
                  viewModel.selectedSubtitleIndex != null,
              directAllowed: directAllowed,
            );
        }
      },
    );

    await _pushPlayerRouteWhileStartingPlayback(
      context,
      destination: isAudio
          ? Destinations.audioPlayer
          : Destinations.videoPlayer,
      startPlayback: (session) {
        launchSession = session;
        return preparePlayback();
      },
    );
  }

  /// The first items of the server's own shuffle of [item], or null when
  /// its server doesn't shuffle it (or starting one failed).
  Future<List<AggregatedItem>?> _serverShuffleQueue(AggregatedItem item) async {
    try {
      return await ServerShuffleQueue.instance.start(
        _clientForItem(item),
        item,
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> _shuffleInternal(
    BuildContext context,
    AggregatedItem item,
  ) async {
    final manager = GetIt.instance<PlaybackManager>();
    Future<({List<AggregatedItem> queue, bool isAudio, bool forceTranscode})?>
    prepareQueue(PlaybackLaunchSession? session) async {
      // With a player route already up, the session is the lifecycle: the
      // rotation the player forces on a phone unmounts this context while
      // the start is still wanted. Without one the context is all there is.
      bool launchGone() =>
          session == null ? !context.mounted : !session.isActive;
      // A server that shuffles itself (Silo) hands out the order. Otherwise
      // every item is loaded and shuffled here.
      final serverShuffled = await _serverShuffleQueue(item);
      if (launchGone()) return null;
      final List<AggregatedItem> shuffled;
      if (serverShuffled != null && serverShuffled.isNotEmpty) {
        shuffled = List<AggregatedItem>.from(serverShuffled);
      } else {
        final queue = await _shuffleQueueForItem(item);
        final playableQueue = queue
            .where((e) => isEligibleNextEpisodeCandidate(e) || e.id == item.id)
            .toList();
        if (playableQueue.isEmpty || launchGone()) return null;
        shuffled = List<AggregatedItem>.from(playableQueue)..shuffle();
      }
      shuffled[0] = await _ensureHydrated(shuffled.first);
      if (launchGone()) return null;
      final isAudio = shuffled.every((queuedItem) {
        final mediaType = queuedItem.rawData['MediaType'] as String?;
        return queuedItem.type == 'Audio' || mediaType == 'Audio';
      });
      final forceTranscode =
          !isAudio &&
          context.mounted &&
          await _shouldForceTranscodeForDolbyVision(context, [shuffled.first]);
      if (launchGone()) return null;
      return (
        queue: shuffled,
        isAudio: isAudio,
        forceTranscode: forceTranscode,
      );
    }

    Future<bool> startPlayback(
      PlaybackLaunchSession? launchSession,
      ({List<AggregatedItem> queue, bool isAudio, bool forceTranscode})
      prepared,
    ) => _runWithDolbyVisionStartupFallbackPrompt(
      context,
      manager,
      () => runPlaybackStart(
        launchSession,
        () => manager.playItems(
          prepared.queue,
          enableDirectPlay: !prepared.forceTranscode,
          enableDirectStream: !prepared.forceTranscode,
        ),
      ),
    );

    final canOpenVideoBeforeQueueWork = switch (item.type) {
      'Series' || 'Season' || 'BoxSet' => true,
      _ => false,
    };
    if (canOpenVideoBeforeQueueWork) {
      await _pushPlayerRouteWhileStartingPlayback(
        context,
        destination: Destinations.videoPlayer,
        startPlayback: (launchSession) async {
          final prepared = await prepareQueue(launchSession);
          if (prepared == null) return false;
          return startPlayback(launchSession, prepared);
        },
      );
      return;
    }

    final prepared = await prepareQueue(null);
    if (prepared == null || !context.mounted) return;

    await _pushPlayerRouteWhileStartingPlayback(
      context,
      destination: prepared.isAudio
          ? Destinations.audioPlayer
          : Destinations.videoPlayer,
      startPlayback: (launchSession) => startPlayback(launchSession, prepared),
    );
  }

  Future<void> _castToDevice(BuildContext context, AggregatedItem item) async {
    // A series, season or box set carries no media sources of its own, and
    // asking the server for PlaybackInfo on one fails with a 500. Cast
    // whatever the play button would play instead.
    if (item.mediaSources.isEmpty) {
      final nextUp = widget.viewModel.nextUp;
      if (nextUp == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).failedToLoad)),
        );
        return;
      }
      final resumeTicks = nextUp.playbackPosition == null
          ? null
          : nextUp.playbackPosition!.inMicroseconds * 10;
      await showRemotePlayToSessionDialog(
        context,
        item: nextUp,
        startPositionTicks: resumeTicks,
      );
      return;
    }

    final mediaStreams = _mediaStreamsForCurrentSelection(item);
    final audioStreams = mediaStreams
        .where((s) => s['Type'] == 'Audio')
        .toList();
    final subtitleStreams = mediaStreams
        .where((s) => s['Type'] == 'Subtitle')
        .toList();
    final audioStreamIndex = _effectiveAudioStreamIndex(audioStreams);
    final subtitleStreamIndex = _effectiveSubtitleStreamIndex(
      subtitleStreams,
      audioStreams,
      item: item,
    );
    final positionTicks = item.playbackPosition == null
        ? null
        : item.playbackPosition!.inMicroseconds * 10;
    await showRemotePlayToSessionDialog(
      context,
      item: item,
      startPositionTicks: positionTicks,
      mediaSourceId: widget.selectedMediaSourceId,
      pinMediaSource: _isPickedVersion(
        widget.viewModel,
        widget.selectedMediaSourceId,
      ),
      audioStreamIndex: audioStreamIndex,
      subtitleStreamIndex: subtitleStreamIndex,
    );
  }

  List<Map<String, dynamic>> _mediaStreamsForCurrentSelection(
    AggregatedItem item,
  ) {
    final selectedSource = selectedMediaSourceForItem(
      item,
      widget.selectedMediaSourceId,
    );
    return mediaStreamsForItem(item, selectedSource);
  }

  List<AggregatedItem> _localTrailersFromFeatures(
    List<AggregatedItem> features,
  ) => features
      .where((feature) => isTrailerFeature(feature) && feature.id.isNotEmpty)
      .toList(growable: false);

  List<AggregatedItem> _preferredLocalTrailerFirst(
    List<AggregatedItem> candidates,
  ) {
    final preferred = _preferredLocalTrailer(candidates);
    if (preferred == null) return candidates;
    return [preferred, ...candidates.where((c) => !identical(c, preferred))];
  }

  AggregatedItem? _preferredLocalTrailer(List<AggregatedItem> candidates) {
    if (candidates.isEmpty) {
      return null;
    }

    final preferred = GetIt.instance<UserPreferences>()
        .get(UserPreferences.defaultAudioLanguage)
        .trim();
    if (preferred.isEmpty) {
      return candidates.first;
    }

    final preferredNormalized = normalizeLanguage(preferred);
    if (preferredNormalized.isEmpty) {
      return candidates.first;
    }
    final preferredIso3 = toIso3Language(preferredNormalized);

    for (final candidate in candidates) {
      if (_trailerHasPreferredAudio(
        candidate,
        preferredNormalized,
        preferredIso3,
      )) {
        return candidate;
      }
    }

    return candidates.first;
  }

  bool _trailerHasPreferredAudio(
    AggregatedItem trailer,
    String preferredNormalized,
    String preferredIso3,
  ) {
    final audioStreams = _audioStreamsForTrailer(trailer);
    return audioStreams.any(
      (stream) => languageMatchesPreferred(
        (stream['Language'] as String?)?.trim(),
        preferredNormalized,
        preferredIso3,
      ),
    );
  }

  List<Map<String, dynamic>> _audioStreamsForTrailer(AggregatedItem trailer) {
    final List<Map<String, dynamic>> audio = <Map<String, dynamic>>[];

    for (final stream in trailer.mediaStreams) {
      if (stream['Type'] == 'Audio') {
        audio.add(stream);
      }
    }

    for (final source in trailer.mediaSources) {
      final streams =
          (source['MediaStreams'] as List?)?.whereType<Map>() ?? const <Map>[];
      for (final stream in streams) {
        final casted = stream.cast<String, dynamic>();
        if (casted['Type'] == 'Audio') {
          audio.add(casted);
        }
      }
    }

    return audio;
  }

  Future<List<AggregatedItem>> _loadLocalTrailersOnDemand(
    AggregatedItem item,
  ) async {
    final client = GetIt.instance<MediaServerClient>();
    final candidates = <AggregatedItem>[];
    try {
      final trailers = await client.itemsApi.getLocalTrailers(item.id);
      for (final raw in trailers) {
        final id = raw['Id']?.toString();
        if (id == null || id.isEmpty) {
          continue;
        }
        candidates.add(
          AggregatedItem(id: id, serverId: item.serverId, rawData: raw),
        );
      }
    } catch (_) {}
    return candidates;
  }

  String? _localTrailerImageUrl(AggregatedItem trailer, AggregatedItem item) {
    final imageApi = viewModel.imageApi;
    if (trailer.primaryImageTag case final tag?) {
      return imageApi.getPrimaryImageUrl(trailer.id, maxWidth: 320, tag: tag);
    }
    if (item.backdropImageTags.isEmpty) return null;
    return imageApi.getBackdropImageUrl(
      item.id,
      maxWidth: 320,
      tag: item.backdropImageTags.first,
    );
  }

  Future<void> _playTrailer(BuildContext context, AggregatedItem item) async {
    var locals = _localTrailersFromFeatures(viewModel.features);
    if (locals.isEmpty) locals = await _loadLocalTrailersOnDemand(item);
    final choices = trailerChoicesFor(
      locals: _preferredLocalTrailerFirst(locals),
      remoteTrailers: item.remoteTrailers,
      localImageUrl: (trailer) => _localTrailerImageUrl(trailer, item),
    );
    if (choices.isEmpty && viewModel.searchesYouTubeForTrailer) {
      final url = await YouTubeStreamResolver.searchTrailer(
        item.name,
        year: item.productionYear,
      );
      if (url != null) choices.add(TrailerChoice.remote(url, null));
    }
    if (!context.mounted) return;

    if (choices.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).noPlayableTrailerFound),
        ),
      );
      return;
    }
    final choice = choices.length == 1
        ? choices.single
        : await TrailerPicker.show(
            context,
            itemName: item.name,
            choices: choices,
          );
    if (choice == null || !context.mounted) return;
    await _playTrailerChoice(context, choice);
  }

  Future<void> _playSeerrTrailer(
    BuildContext context,
    String itemName,
    List<SeerrVideo> videos,
    SeerrVideo best,
  ) async {
    final choices = seerrTrailerChoices(videos);
    if (choices.length < 2) return openSeerrTrailer(context, best);
    final choice = await TrailerPicker.show(
      context,
      itemName: itemName,
      choices: choices,
    );
    if (choice == null || !context.mounted) return;
    await _playTrailerChoice(context, choice);
  }

  Future<void> _playTrailerChoice(
    BuildContext context,
    TrailerChoice choice,
  ) async {
    final manager = GetIt.instance<PlaybackManager>();
    final localTrailer = choice.local;
    if (localTrailer != null) {
      await _pushPlayerRouteWhileStartingPlayback(
        context,
        destination: Destinations.videoPlayer,
        startPlayback: (launchSession) async {
          final forceTranscode = await shouldForceTranscodeForDolbyVisionQueue(
            context,
            [localTrailer],
          );
          if (!context.mounted) return false;
          return _runWithDolbyVisionStartupFallbackPrompt(
            context,
            manager,
            () => runPlaybackStart(
              launchSession,
              () => manager.playItems(
                [localTrailer],
                enableDirectPlay: !forceTranscode,
                enableDirectStream: !forceTranscode,
              ),
            ),
          );
        },
      );
      return;
    }

    final trailerUrl = choice.url;
    if (trailerUrl == null) return;
    if (opensTrailersExternally() &&
        await launchTrailerExternally(trailerUrl)) {
      return;
    }
    if (!context.mounted) return;
    await context.push(Destinations.trailer(url: trailerUrl));
  }

  void _showAudioSelector(
    BuildContext context,
    List<Map<String, dynamic>> streams,
  ) async {
    _syncAudioSelectionFromActivePlayback();
    final effectiveAudioIndex = _effectiveAudioStreamIndex(streams);
    final currentIdx = effectiveAudioIndex != null
        ? streams.indexWhere((s) => s['Index'] == effectiveAudioIndex)
        : streams.indexWhere((s) => s['IsDefault'] == true);
    final result = await TrackSelectorDialog.show(
      context,
      title: AppLocalizations.of(context).audioTrack,
      options: streams.asMap().entries.map((entry) {
        final l10n = AppLocalizations.of(context);
        final trackNumber = entry.key + 1;
        final s = entry.value;
        final display =
            s['DisplayTitle'] as String? ??
            s['Language'] as String? ??
            l10n.unknown;
        final codec = s['Codec'] as String?;
        return TrackOption(
          label: '$trackNumber - $display',
          subtitle: codec?.toUpperCase(),
          scrollLabel: true,
          scrollSubtitle: true,
        );
      }).toList(),
      selectedIndex: currentIdx >= 0 ? currentIdx : null,
    );
    if (result != null && result < streams.length) {
      setState(() => _selectedAudioIndex = streams[result]['Index'] as int?);
    }
  }

  bool _canDownloadRemoteSubtitles(AggregatedItem item) {
    final user = GetIt.instance<UserRepository>().currentUser;
    final mediaType = item.rawData['MediaType'] as String?;
    final isAudio =
        item.type == 'Audio' ||
        item.type == 'MusicAlbum' ||
        item.type == 'AudioBook' ||
        mediaType == 'Audio';

    return (user?.canManageSubtitles ?? false) &&
        item.mediaSources.isNotEmpty &&
        item.type != 'Photo' &&
        !_isReadableBookItem(item) &&
        !isAudio;
  }

  /// Waits for a freshly downloaded subtitle to show up on the item.
  ///
  /// The wait asks the item endpoint for the media streams alone rather than
  /// reloading the view model: a view model load blanks the screen behind a
  /// loading overlay and fans out into ratings, similar items, features and
  /// Seerr, none of which say anything about whether the subtitle has landed.
  /// One reload happens at the end, when there is something new to show.
  Future<Map<String, dynamic>?> _awaitDownloadedSubtitle(
    AggregatedItem currentItem,
    MediaServerClient client,
    Set<int> existingIndexes,
  ) async {
    final found = await awaitNewSubtitleStream(
      client: client,
      item: currentItem,
      existingIndexes: existingIndexes,
      streamsOf: (refreshed) => mediaStreamsForItem(
        refreshed,
        selectedMediaSourceForItem(refreshed, widget.selectedMediaSourceId),
      ),
      keepGoing: () => mounted,
    );

    if (found != null) {
      // The playing session resolved before the download, so its stream list
      // has to stop standing in for the item the reload is about to bring back.
      GetIt.instance<PlaybackManager>().markStreamsOutdated(currentItem.id);
      await viewModel.load();
    }
    return found;
  }

  Future<void> _downloadRemoteSubtitles(
    BuildContext context,
    AggregatedItem item,
    List<Map<String, dynamic>> subtitleStreams,
    List<Map<String, dynamic>> audioStreams,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    final client = GetIt.instance<MediaServerClient>();
    final languages = remoteSubtitleLanguages(subtitleStreams, audioStreams);

    List<Map<String, dynamic>> results;
    try {
      results = await withProgressSnackBar(
        messenger,
        AppLocalizations.of(context).searchingSubtitles,
        () => searchRemoteSubtitlesIn(
          client.itemsApi,
          item.id,
          languages,
          mediaSourceId: selectedMediaSourceForItem(
            item,
            widget.selectedMediaSourceId,
          )?['Id']?.toString(),
        ),
      );
    } catch (error) {
      if (!context.mounted) {
        return;
      }
      trySnackBar(
        messenger,
        SnackBar(
          content: Text(
            remoteSubtitleErrorMessage(
              error,
              AppLocalizations.of(context),
              action: AppLocalizations.of(context).search,
            ),
          ),
        ),
      );
      return;
    }

    if (!context.mounted) {
      return;
    }
    if (results.isEmpty) {
      trySnackBar(
        messenger,
        SnackBar(
          content: Text(
            AppLocalizations.of(
              context,
            ).noRemoteSubtitlesFound(languages.join(', ')),
          ),
        ),
      );
      return;
    }

    final l10n = AppLocalizations.of(context);
    final result = await TrackSelectorDialog.show(
      context,
      title: l10n.downloadSubtitles,
      options: results.map((subtitle) {
        final label =
            subtitle['Name'] as String? ??
            subtitle['Author'] as String? ??
            l10n.subtitles;
        final subtitleText = remoteSubtitleDetails(subtitle, l10n);
        return TrackOption(
          label: label,
          subtitle: subtitleText.isNotEmpty ? subtitleText : null,
          subtitleMaxLines: 2,
          badges: remoteSubtitleFlags(subtitle, l10n),
        );
      }).toList(),
    );

    if (!context.mounted || result == null || result >= results.length) {
      return;
    }

    final subtitleId = results[result]['Id']?.toString();
    if (subtitleId == null || subtitleId.isEmpty) {
      trySnackBar(
        messenger,
        SnackBar(
          content: Text(AppLocalizations.of(context).selectedSubtitleInvalid),
        ),
      );
      return;
    }

    final existingIndexes = subtitleStreams
        .map((stream) => stream['Index'] as int?)
        .whereType<int>()
        .toSet();

    try {
      final newStream = await withProgressSnackBar(
        messenger,
        AppLocalizations.of(context).downloadingSubtitle,
        () async {
          await client.itemsApi.downloadRemoteSubtitle(item.id, subtitleId);
          return _awaitDownloadedSubtitle(item, client, existingIndexes);
        },
      );
      if (!context.mounted) {
        return;
      }

      if (newStream != null) {
        setState(() => _selectedSubtitleIndex = newStream['Index'] as int?);
        trySnackBar(
          messenger,
          SnackBar(
            content: Text(
              AppLocalizations.of(context).subtitleDownloadedSelected(
                newStream['DisplayTitle'] as String? ??
                    newStream['Title'] as String? ??
                    newStream['Language'] as String? ??
                    AppLocalizations.of(context).unknown,
              ),
            ),
          ),
        );
        return;
      }

      trySnackBar(
        messenger,
        SnackBar(
          content: Text(AppLocalizations.of(context).subtitleDownloadedPending),
        ),
      );
    } catch (error) {
      if (!context.mounted) {
        return;
      }
      trySnackBar(
        messenger,
        SnackBar(
          content: Text(
            remoteSubtitleErrorMessage(
              error,
              AppLocalizations.of(context),
              action: AppLocalizations.of(context).download,
            ),
          ),
        ),
      );
    }
  }

  void _showSubtitleSelector(
    BuildContext context,
    AggregatedItem item,
    List<Map<String, dynamic>> streams,
    List<Map<String, dynamic>> audioStreams,
  ) async {
    final prefs = GetIt.instance<UserPreferences>();
    _syncSubtitleSelectionFromActivePlayback();
    final canDownloadRemote = _canDownloadRemoteSubtitles(item);
    final displayStreams = sortedSubtitleStreams(streams);
    final effectiveSubtitleIndex = _effectiveSubtitleStreamIndex(
      streams,
      audioStreams,
    );
    final currentIdx = computeSubtitleDialogSelectedIndex(
      displayStreams,
      effectiveSubtitleIndex,
    );
    final options = [
      TrackOption(label: AppLocalizations.of(context).none),
      ...displayStreams.asMap().entries.map((entry) {
        final l10n = AppLocalizations.of(context);
        final trackNumber = entry.key + 1;
        final s = entry.value;
        final display =
            s['DisplayTitle'] as String? ??
            s['Language'] as String? ??
            l10n.unknown;
        final subtitleType = ((s['Codec'] as String?) ?? l10n.unknown)
            .toUpperCase();
        final deliveryMethod = (s['DeliveryMethod'] as String?)
            ?.trim()
            .toLowerCase();
        final location = s['IsExternal'] == true
            ? l10n.external
            : (deliveryMethod == 'embed' ? l10n.embedded : l10n.internal);
        return TrackOption(
          label: '$trackNumber - $display',
          subtitle: '$subtitleType · $location',
          scrollLabel: true,
          scrollSubtitle: true,
        );
      }),
    ];
    final downloadOptionIndex = canDownloadRemote ? options.length : null;
    if (canDownloadRemote) {
      options.add(
        TrackOption(
          label: AppLocalizations.of(context).downloadSubtitlesLabel,
          subtitle: AppLocalizations.of(context).searchOpenSubtitlesPlugin,
        ),
      );
    }
    final result = await TrackSelectorDialog.show(
      context,
      title: AppLocalizations.of(context).subtitleTrack,
      options: options,
      selectedIndex: currentIdx >= 0 ? currentIdx : 0,
    );
    if (!context.mounted) return;
    if (result != null) {
      if (downloadOptionIndex != null && result == downloadOptionIndex) {
        await _downloadRemoteSubtitles(context, item, streams, audioStreams);
        return;
      }
      final streamIndex = mapSubtitleResultToStreamIndex(
        result,
        displayStreams,
      );
      if (streamIndex != null) {
        setState(() => _selectedSubtitleIndex = streamIndex);
        if (item.type == 'Episode' && item.seriesId != null) {
          final pref = createSeriesTrackPreferenceFromStream(
            streams: streams,
            selectedIndex: streamIndex,
          );
          await prefs.setSeriesSubtitlePreference(item.seriesId!, pref);
        }
      }
    }
  }

  void _showVersionSelector(
    BuildContext context,
    List<Map<String, dynamic>> sources,
  ) async {
    final currentIdx = widget.selectedMediaSourceId != null
        ? sources.indexWhere((s) => s['Id'] == widget.selectedMediaSourceId)
        : 0;
    final result = await TrackSelectorDialog.show(
      context,
      title: AppLocalizations.of(context).selectVersion,
      options: sources.asMap().entries.map((entry) {
        final s = entry.value;
        final name =
            s['Name'] as String? ??
            AppLocalizations.of(context).versionNumber(entry.key + 1);
        final subtitle = versionSummary(s).join(' | ');
        return TrackOption(
          label: name,
          subtitle: subtitle.isNotEmpty ? subtitle : null,
          labelMaxLines: null,
          // On a phone the line can run past one row, and the size at its
          // end is what tells versions apart.
          subtitleMaxLines: 2,
        );
      }).toList(),
      selectedIndex: currentIdx >= 0 ? currentIdx : 0,
    );
    if (result != null && result < sources.length) {
      final id = sources[result]['Id']?.toString();
      widget.viewModel.pickedMediaSourceId = id;
      widget.onSelectedMediaSourceChanged(id);
    }
  }

  /// The arrangement is the user's own, and it can't speak for what this
  /// device allows, which is what isOffered is for. Kids Mode hands the
  /// screen to someone else entirely, so it offers its own fixed set rather
  /// than whatever the parent switched off for themselves.
  bool Function(DetailButton) _buttonVisibility() {
    final prefs = GetIt.instance<UserPreferences>();
    final hidden = prefs.get(UserPreferences.kidsModeEnabled)
        ? const <String>{}
        : detailButtonLayout.hidden(prefs);
    return (button) =>
        button.isOffered && (!button.canHide || !hidden.contains(button.id));
  }

  /// The audio, subtitle and version pickers with what each is set to, for a
  /// style that draws them away from the button row. A picker with nothing to
  /// choose between is left out, the same as its button would be.
  List<DetailTrackChoice> trackChoices(AppLocalizations l10n) {
    final item = viewModel.item;
    if (item == null || viewModel.isSeerrOnly) return const [];
    const videoTypes = {'Movie', 'Episode', 'Video', 'MusicVideo'};
    if (!videoTypes.contains(item.type)) return const [];

    final source = selectedMediaSourceForItem(
      item,
      widget.selectedMediaSourceId,
    );
    final streams = _streamsForTrackSelectors(item, source);
    final audio = streams.where((s) => s['Type'] == 'Audio').toList();
    final subtitles = streams.where((s) => s['Type'] == 'Subtitle').toList();
    final shows = _buttonVisibility();
    String nameOf(Map<String, dynamic> stream) =>
        stream['DisplayTitle'] as String? ??
        stream['Language'] as String? ??
        l10n.unknown;
    Map<String, dynamic>? byIndex(List<Map<String, dynamic>> list, int? i) {
      for (final s in list) {
        if (s['Index'] == i) return s;
      }
      return null;
    }

    final choices = <DetailTrackChoice>[];
    if (audio.length > 1 && shows(DetailButton.audio)) {
      final current =
          byIndex(audio, _effectiveAudioStreamIndex(audio)) ?? audio.first;
      choices.add(DetailTrackChoice(DetailButton.audio, nameOf(current)));
    }
    if ((subtitles.isNotEmpty || _canDownloadRemoteSubtitles(item)) &&
        shows(DetailButton.subtitles)) {
      final current = byIndex(
        subtitles,
        _effectiveSubtitleStreamIndex(subtitles, audio),
      );
      choices.add(
        DetailTrackChoice(
          DetailButton.subtitles,
          current == null ? l10n.none : nameOf(current),
        ),
      );
    }
    if (item.mediaSources.length > 1 && shows(DetailButton.version)) {
      final current = source ?? item.mediaSources.first;
      choices.add(
        DetailTrackChoice(
          DetailButton.version,
          current['Name'] as String? ?? l10n.versionNumber(1),
        ),
      );
    }
    return choices;
  }

  String? _copiesSought;

  /// Asks the other servers for this title, so its page can switch to another
  /// server's copy. A merged card only carries the copies its row fetched, so
  /// the servers it didn't bring are still asked.
  /// Waits for the full item when the card had no provider ids to match on.
  void _maybeFindCopies() {
    final item = viewModel.item;
    if (item == null ||
        !MultiServerRepository.mergesLibraries ||
        viewModel.isSeerrOnly ||
        _copiesSought == _itemKey(item) ||
        titleMatchKeys(item).isEmpty) {
      return;
    }
    _copiesSought = _itemKey(item);
    final knownServers = {
      for (final copy in openedCopiesOf(item.serverId, item.id)) copy.serverId,
    };
    final repository = GetIt.instance<MultiServerRepository>();
    repository.findCopiesOf(item, exceptServerIds: knownServers).then((found) {
      if (!mounted) return;
      final known = openedCopiesOf(item.serverId, item.id);
      final seen = <String>{};
      final copies = [
        for (final copy in [...known, ...found])
          if (seen.add(_itemKey(copy))) copy,
      ];
      if (copies.length == known.length ||
          copies.map((copy) => copy.serverId).toSet().length < 2) {
        return;
      }
      rememberOpenedCopies(copies);
      setState(() {});
    });
  }

  /// Lists the servers holding [copies] of [item]'s title, and opens the
  /// picked one's copy in place of this page.
  Future<void> _switchServer(
    BuildContext context,
    AggregatedItem item,
    List<AggregatedItem> copies,
  ) async {
    final picked = await pickCopy(context, copies, current: item);
    if (picked == null || !context.mounted) return;
    if (picked.serverId == item.serverId && picked.id == item.id) return;
    // Quick Look's full page stays the full page. The season and library the
    // page was reached through belong to the old server, so they are dropped.
    var full = false;
    try {
      full = GoRouterState.of(context).uri.queryParameters['full'] == 'true';
    } catch (_) {}
    context.pushReplacement(
      Destinations.item(picked.id, serverId: picked.serverId, full: full),
    );
  }

  /// Opens the picker a [trackChoices] entry stands for.
  void openTrackPicker(DetailButton kind) {
    final item = viewModel.item;
    if (item == null) return;
    switch (kind) {
      case DetailButton.audio:
        final source = selectedMediaSourceForItem(
          item,
          widget.selectedMediaSourceId,
        );
        _showAudioSelector(
          context,
          _streamsForTrackSelectors(
            item,
            source,
          ).where((s) => s['Type'] == 'Audio').toList(),
        );
      case DetailButton.subtitles:
        _openSubtitleSelector(context, item);
      case DetailButton.version:
        _showVersionSelector(context, item.mediaSources);
      default:
        break;
    }
  }
}

/// One picker from [DetailActionButtonsState.trackChoices]: which it is, and
/// the track or version it's set to.
@immutable
class DetailTrackChoice {
  final DetailButton kind;
  final String current;

  const DetailTrackChoice(this.kind, this.current);
}

Map<String, dynamic>? selectedMediaSourceForItem(
  AggregatedItem item,
  String? selectedMediaSourceId,
) {
  if (item.mediaSources.isEmpty) {
    return null;
  }
  if (selectedMediaSourceId == null || selectedMediaSourceId.isEmpty) {
    return item.mediaSources.first;
  }
  for (final source in item.mediaSources) {
    final id = source['Id']?.toString();
    if (id == selectedMediaSourceId) {
      return source;
    }
  }
  return item.mediaSources.first;
}

List<Map<String, dynamic>> mediaStreamsForItem(
  AggregatedItem item,
  Map<String, dynamic>? mediaSource,
) {
  final rawStreams = mediaSource?['MediaStreams'];
  if (rawStreams is List) {
    final parsed = rawStreams
        .whereType<Map>()
        .map((e) => e.cast<String, dynamic>())
        .toList(growable: false);
    if (parsed.isNotEmpty) {
      return parsed;
    }
  }
  return item.mediaStreams;
}

bool _allowDolbyVisionProfile7ElDirectPlay(UserPreferences prefs) {
  return KnownDefects.shouldAllowDolbyVisionProfile7ElDirectPlay(
    behavior: prefs.get(UserPreferences.dolbyVisionProfile7DirectPlayBehavior),
    hasHardwareDolbyVisionDecoder: PlatformDetection.supportsHevcDolbyVision,
    hasDoviCompat: PlatformDetection.isAndroid,
  );
}

bool _shouldPromptDolbyVisionDirectPlayStartupFailure(
  PlaybackStartupFailureContext failure,
  UserPreferences prefs,
) {
  if (failure.resolution.playMethod == StreamPlayMethod.transcode) {
    return false;
  }
  if (!_allowDolbyVisionProfile7ElDirectPlay(prefs)) {
    return false;
  }
  return failure.resolution.mediaStreams.any(
    HdrStreamCapability.isDolbyVisionVideoStream,
  );
}

Future<PlaybackStartupRecoveryDecision>
_showDolbyVisionDirectPlayStartupFailureDecisionDialog(
  BuildContext context,
) async {
  final l10n = AppLocalizations.of(context);
  final retryWithTranscode = await showFocusRestoringDialog<bool>(
    context: context,
    builder: (dialogContext) {
      return AlertDialog.adaptive(
        title: Text(l10n.dolbyVisionDirectPlayFailedTitle),
        content: Text(l10n.dolbyVisionDirectPlayFailedMessage),
        actions: [
          FocusableButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancel),
          ),
          FocusableButton(
            autofocus: true,
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.retryWithTranscode),
          ),
        ],
      );
    },
  );

  if (retryWithTranscode == true) {
    return PlaybackStartupRecoveryDecision.retryWithTranscode;
  }
  return PlaybackStartupRecoveryDecision.abortPlayback;
}

Future<bool> _runWithDolbyVisionStartupFallbackPrompt(
  BuildContext context,
  PlaybackManager manager,
  Future<void> Function() playAction,
) async {
  final prefs = GetIt.instance<UserPreferences>();

  manager.setStartupRecoveryDecider((failure) async {
    if (!_shouldPromptDolbyVisionDirectPlayStartupFailure(failure, prefs)) {
      return PlaybackStartupRecoveryDecision.retryWithTranscode;
    }
    if (!context.mounted) {
      return PlaybackStartupRecoveryDecision.retryWithTranscode;
    }
    return _showDolbyVisionDirectPlayStartupFailureDecisionDialog(context);
  });

  try {
    await playAction();
    return true;
  } on PlaybackStartupRecoveryAbortedException {
    return false;
  } finally {
    manager.setStartupRecoveryDecider(null);
  }
}

({bool needsFallback, bool hasUnsupportedProfile}) _analyzeDolbyVisionQueue(
  List<AggregatedItem> queue, {
  String? mediaSourceId,
  bool allowDolbyVisionProfile7ElDirectPlay = false,
}) {
  var needsFallback = false;
  var hasUnsupportedProfile = false;

  for (final item in queue) {
    final selectedSource = selectedMediaSourceForItem(item, mediaSourceId);
    final streams = mediaStreamsForItem(item, selectedSource);
    for (final stream in streams) {
      if (!needsFallback &&
          HdrStreamCapability.needsDolbyVisionFallback(stream)) {
        needsFallback = true;
      }
      if (!hasUnsupportedProfile &&
          HdrStreamCapability.streamNeedsDolbyVisionProfileTranscode(
            stream,
            allowDolbyVisionProfile7ElDirectPlay:
                allowDolbyVisionProfile7ElDirectPlay,
          )) {
        hasUnsupportedProfile = true;
      }
      if (needsFallback && hasUnsupportedProfile) {
        return (needsFallback: true, hasUnsupportedProfile: true);
      }
    }
  }

  return (
    needsFallback: needsFallback,
    hasUnsupportedProfile: hasUnsupportedProfile,
  );
}

Future<_DolbyVisionPlayDecision?> _showDolbyVisionFallbackDecisionDialog(
  BuildContext context,
) async {
  final l10n = AppLocalizations.of(context);
  var rememberChoice = false;

  final choice = await showFocusRestoringDialog<DolbyVisionFallbackBehavior>(
    context: context,
    builder: (dialogContext) {
      return StatefulBuilder(
        builder: (dialogContext, setDialogState) {
          return AlertDialog.adaptive(
            title: Text(l10n.dolbyVisionNotSupportedTitle),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.dolbyVisionNotSupportedMessage),
                const SizedBox(height: 12),
                FocusableButton(
                  onPressed: () => setDialogState(() {
                    rememberChoice = !rememberChoice;
                  }),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AdaptiveIcon(
                        rememberChoice
                            ? Icons.check_box
                            : Icons.check_box_outline_blank,
                      ),
                      const SizedBox(width: 8),
                      Text(l10n.rememberMyChoice),
                    ],
                  ),
                ),
              ],
            ),
            actions: [
              FocusableButton(
                autofocus: true,
                onPressed: () {
                  Navigator.of(
                    dialogContext,
                  ).pop(DolbyVisionFallbackBehavior.hdr10Fallback);
                },
                child: Text(l10n.playHdr10Fallback),
              ),
              FocusableButton(
                onPressed: () {
                  Navigator.of(
                    dialogContext,
                  ).pop(DolbyVisionFallbackBehavior.transcode);
                },
                child: Text(l10n.requestTranscode),
              ),
            ],
          );
        },
      );
    },
  );

  if (choice == null) return null;
  return _DolbyVisionPlayDecision(
    forceTranscode: choice == DolbyVisionFallbackBehavior.transcode,
    rememberBehavior: rememberChoice ? choice : null,
  );
}

/// Only a version the viewer picked is pinned, so Silo can still fall back
/// from a default this device can't play.
bool _isPickedVersion(ItemDetailViewModel viewModel, String? mediaSourceId) =>
    mediaSourceId != null && mediaSourceId == viewModel.pickedMediaSourceId;

Future<bool> _anyItemHasCompletedDownload(
  Iterable<AggregatedItem> items,
) async {
  final repo = GetIt.instance<OfflineRepository>();
  for (final item in items) {
    final row = await repo.getItem(item.id);
    if (row != null && row.downloadStatus == 2 && row.localFilePath != null) {
      return true;
    }
  }
  return false;
}

/// Only a playlist with no backdrop of its own borrows its first track's art,
/// so one set through Change Artwork wins.
@visibleForTesting
bool usesFirstTrackBackdrop(AggregatedItem item, List<AggregatedItem> tracks) =>
    item.type == 'Playlist' &&
    tracks.isNotEmpty &&
    item.backdropImageTags.isEmpty;

/// A reload after Change Artwork keeps the item's id but brings new image tags,
/// so the page picks its backdrop again when either changes.
@visibleForTesting
String detailBackdropKey(BackgroundService backgrounds, AggregatedItem item) =>
    '${item.id}|${backgrounds.backdropUrlsFor(item).join('|')}';

/// [queue] with [parts] playing right after [target], or unchanged when the
/// target isn't the item at [startIndex]. Public for its tests. Every
/// production caller lives in this file.
@visibleForTesting
List<AggregatedItem> queueWithAdditionalParts(
  List<AggregatedItem> queue, {
  required int startIndex,
  required AggregatedItem target,
  required List<AggregatedItem> parts,
}) {
  if (parts.isEmpty || queue.elementAtOrNull(startIndex)?.id != target.id) {
    return queue;
  }
  return [
    ...queue.take(startIndex + 1),
    ...parts,
    ...queue.skip(startIndex + 1),
  ];
}

/// The Audio and AudioBook items in an audiobook file's folder. A folder
/// holding many books can outlast the request timeout, so a failed lookup
/// returns nothing and the file plays on its own.
@visibleForTesting
Future<List<dynamic>> audiobookSiblingsRaw(
  ItemsApi itemsApi,
  String parentId, {
  required String fields,
}) async {
  try {
    final data = await itemsApi.getItems(
      parentId: parentId,
      includeItemTypes: const ['Audio', 'AudioBook'],
      sortBy: 'ParentIndexNumber,IndexNumber,SortName',
      fields: fields,
    );
    return (data['Items'] as List?) ?? const [];
  } catch (_) {
    return const [];
  }
}

/// Where [startPosition] lands once [parts] follow the started item. A server
/// that keeps one resume point for a whole split movie can hand back a time
/// past the first file, and that time belongs to a later part.
(int, Duration) startInParts({
  required int startIndex,
  required Duration startPosition,
  required Duration? firstFile,
  required List<AggregatedItem> parts,
}) {
  var index = startIndex;
  var position = startPosition;
  var length = firstFile;
  for (final part in parts) {
    if (length == null || position < length) break;
    position -= length;
    index++;
    length = part.runtime;
  }
  return (index, position);
}

/// Whether Android TV playback of [queue] must stream a Dolby Vision
/// transcode instead of direct playing the original. Public and annotated for
/// the gate regression tests; every production caller lives in this file.
@visibleForTesting
Future<bool> shouldForceTranscodeForDolbyVisionQueue(
  BuildContext context,
  List<AggregatedItem> queue, {
  String? mediaSourceId,
}) async {
  if (!(PlatformDetection.isAndroid && PlatformDetection.isTV)) {
    return false;
  }

  if (await _anyItemHasCompletedDownload(queue)) {
    return false;
  }

  final prefs = GetIt.instance<UserPreferences>();
  final allowDolbyVisionProfile7ElDirectPlay =
      _allowDolbyVisionProfile7ElDirectPlay(prefs);

  final dvAnalysis = _analyzeDolbyVisionQueue(
    queue,
    mediaSourceId: mediaSourceId,
    allowDolbyVisionProfile7ElDirectPlay: allowDolbyVisionProfile7ElDirectPlay,
  );
  if (!dvAnalysis.needsFallback) {
    return false;
  }

  if (dvAnalysis.hasUnsupportedProfile) {
    return true;
  }

  if (PlatformDetection.supportsDolbyVision) {
    return false;
  }

  if (!PlatformDetection.supportsAnyHdr) {
    return true;
  }

  final behavior = prefs.get(UserPreferences.dolbyVisionFallbackBehavior);
  if (behavior == DolbyVisionFallbackBehavior.transcode) {
    return true;
  }
  if (behavior == DolbyVisionFallbackBehavior.hdr10Fallback) {
    return !PlatformDetection.supportsHdr10;
  }

  if (!context.mounted) return false;
  final decision = await _showDolbyVisionFallbackDecisionDialog(context);
  if (decision == null) {
    return false;
  }
  final remember = decision.rememberBehavior;
  if (remember != null) {
    await prefs.set(UserPreferences.dolbyVisionFallbackBehavior, remember);
  }

  return decision.forceTranscode;
}

Duration? detailRuntimeForItem(
  AggregatedItem item,
  Map<String, dynamic>? mediaSource, {
  List<AggregatedItem> episodes = const [],
}) {
  final ticks = mediaSource?['RunTimeTicks'];
  if (ticks is num && ticks > 0) {
    return Duration(microseconds: (ticks ~/ 10));
  }
  if (item.type == 'Season') {
    final total = episodes.fold(
      Duration.zero,
      (sum, ep) => sum + (ep.runtime ?? Duration.zero),
    );
    if (total > Duration.zero) return total;
  }
  final runtime = item.runtime;
  return runtime != null && runtime > Duration.zero ? runtime : null;
}

String detailEndsAt(
  AggregatedItem item,
  Duration runtime, {
  required bool use24Hour,
  List<AggregatedItem> episodes = const [],
  DateTime? now,
}) {
  final Duration left;
  if (item.type == 'Season') {
    // A season's played percentage counts episodes, not time.
    final unwatched = episodes.fold(Duration.zero, (sum, ep) {
      if (ep.isPlayed) return sum;
      final rest =
          (ep.runtime ?? Duration.zero) -
          (ep.playbackPosition ?? Duration.zero);
      return rest > Duration.zero ? sum + rest : sum;
    });
    left = unwatched > Duration.zero ? unwatched : runtime;
  } else {
    final percentage = item.playedPercentage ?? 0;
    left = percentage > 0 && percentage < 100
        ? runtime * (1 - percentage / 100)
        : runtime;
  }
  return formatClockTime(
    (now ?? DateTime.now()).add(left),
    use24Hour: use24Hour,
  );
}

String? resolutionFromStreams(List<Map<String, dynamic>> streams) {
  final video = streams.where((s) => s['Type'] == 'Video').firstOrNull;
  if (video == null) {
    return null;
  }
  final width = video['Width'] as int?;
  final height = video['Height'] as int?;
  if (width == null || height == null || width <= 0 || height <= 0) {
    return null;
  }

  final interlaced = video['IsInterlaced'] == true;
  final suffix = interlaced ? 'i' : 'p';

  if (width >= 7600 || height >= 4300) return '8K';
  if (width >= 3800 || height >= 2000) return '4K';
  if (width >= 2500 || height >= 1400) return '1440$suffix';
  if (width >= 1800 || height >= 1000) return '1080$suffix';
  if (width >= 1200 || height >= 700) return '720$suffix';
  if (width >= 600 || height >= 400) return '480$suffix';
  return 'SD';
}

/// The range badges for the video stream (`DV P8`, `HDR10+`, `SDR`), or none
/// when there's no video stream or it carries no range at all.
List<String> hdrBadgesFromStreams(List<Map<String, dynamic>> streams) {
  final video = streams.where((s) => s['Type'] == 'Video').firstOrNull;
  return video == null ? const [] : videoRangeBadges(video);
}

String? audioLabelFromStreams(List<Map<String, dynamic>> streams) {
  final audio = streams.where((s) => s['Type'] == 'Audio').firstOrNull;
  if (audio == null) return null;
  return audioLabelFromProfileCodec(
    audio['Profile'] as String?,
    audio['Codec'] as String?,
  );
}

String? codecFromStreams(
  List<Map<String, dynamic>> streams,
  String streamType,
) {
  final stream = streams.where((s) => s['Type'] == streamType).firstOrNull;
  final codec = stream?['Codec'] as String?;
  if (codec == null || codec.isEmpty) {
    return null;
  }
  return codec.toUpperCase();
}

/// Formatted file size and technical stream badges (resolution, HDR, video and
/// audio codec, channel layout) for an item, shared by the classic and modern
/// detail layouts.
({String? formattedSize, List<String> badges}) technicalDetailsFor(
  AggregatedItem item,
  Map<String, dynamic>? selectedMediaSource,
) {
  final streams = mediaStreamsForItem(item, selectedMediaSource);
  final badges = <String>[];
  final res = resolutionFromStreams(streams) ?? item.videoResolution;
  if (res != null) badges.add(res);
  var hdr = hdrBadgesFromStreams(streams);
  // The item's own streams are its first version's, so they only stand in for
  // that one.
  if (hdr.isEmpty &&
      selectedMediaSource?['Id'] == item.mediaSources.firstOrNull?['Id']) {
    hdr = hdrBadgesFromStreams(item.mediaStreams);
  }
  badges.addAll(hdr);
  final vcodec =
      codecFromStreams(streams, 'Video') ?? item.videoCodec?.toUpperCase();
  if (vcodec != null) badges.add(vcodec);
  final acodec =
      audioLabelFromStreams(streams) ??
      audioLabelFromProfileCodec(item.audioProfile, item.audioCodec);
  if (acodec != null) badges.add(acodec);
  final layout = channelLayoutFromStreams(streams) ?? item.channelLayout;
  if (layout != null) badges.add(layout);

  final sizeBytes =
      selectedMediaSource?['Size'] as int? ??
      (item.mediaSources.isNotEmpty
          ? item.mediaSources.first['Size'] as int?
          : null);
  String? formattedSize;
  if (sizeBytes != null &&
      sizeBytes > 0 &&
      item.type != 'Series' &&
      item.type != 'Season') {
    final double mb = sizeBytes / (1024 * 1024);
    formattedSize = mb > 999
        ? '${(mb / 1024).toStringAsFixed(2)} GB'
        : '${mb.toStringAsFixed(0)} MB';
  }

  return (formattedSize: formattedSize, badges: badges);
}

String? channelLayoutFromStreams(List<Map<String, dynamic>> streams) {
  final audio = streams.where((s) => s['Type'] == 'Audio').firstOrNull;
  if (audio == null) {
    return null;
  }
  final layout = audio['ChannelLayout'] as String?;
  if (layout != null && layout.isNotEmpty) {
    return layout;
  }
  final channels = audio['Channels'];
  if (channels is int) {
    return switch (channels) {
      1 => 'Mono',
      2 => 'Stereo',
      6 => '5.1',
      8 => '7.1',
      _ => '${channels}ch',
    };
  }
  return null;
}

bool _showsEpisodeOverview(AggregatedItem episode, UserPreferences prefs) =>
    episode.overview != null &&
    !hidesMediaDescription(
      itemType: episode.type,
      prefs: prefs,
      isSeerr: episode.serverId == 'seerr',
    );

/// A book's author: its Author field, its Authors, an author or writer
/// among its people, else its first artist.
String? bookAuthorName(AggregatedItem item) {
  final directAuthor = (item.rawData['Author'] as String?)?.trim();
  if (directAuthor != null && directAuthor.isNotEmpty) return directAuthor;

  final authors = (item.rawData['Authors'] as List?)
      ?.whereType<String>()
      .map((name) => name.trim())
      .where((name) => name.isNotEmpty)
      .toList();
  if (authors != null && authors.isNotEmpty) return authors.first;

  final peopleAuthor = item.people
      .where((person) {
        final type = (person['Type'] as String?)?.toLowerCase();
        return type == 'author' || type == 'writer';
      })
      .map((person) => (person['Name'] as String?)?.trim() ?? '')
      .firstWhere((name) => name.isNotEmpty, orElse: () => '');
  if (peopleAuthor.isNotEmpty) return peopleAuthor;

  if (item.artists.isNotEmpty) return item.artists.first;

  return null;
}

bool _isReadableBookItem(AggregatedItem item) {
  final mediaType = item.rawData['MediaType'] as String?;
  return item.type == 'Book' && mediaType != 'Audio';
}

bool _isAudiobookCollectionItem(AggregatedItem item) {
  if (item.type == 'AudioBook') return true;

  final genres =
      (item.rawData['Genres'] as List?)
          ?.whereType<String>()
          .map((g) => g.toLowerCase())
          .toList() ??
      const <String>[];
  return genres.any((g) => g.contains('audiobook') || g.contains('audio book'));
}

bool _isDownloadable(String? type) {
  return type == 'Movie' ||
      type == 'Audio' ||
      type == 'AudioBook' ||
      type == 'Book' ||
      type == 'Episode' ||
      type == 'Season' ||
      type == 'Series' ||
      type == 'BoxSet' ||
      type == 'MusicVideo' ||
      type == 'Video' ||
      type == 'MusicAlbum';
}

class _DownloadButton extends StatefulWidget {
  final AggregatedItem item;

  /// Reads the track the Audio button shows when Download is pressed, since a
  /// transcode keeps only that one.
  final int? Function()? resolveAudioStreamIndex;
  final ItemDetailViewModel viewModel;
  final FocusNode? focusNode;
  final VoidCallback? onFocused;
  final VoidCallback? onArrowUp;
  final VoidCallback? onArrowDown;
  final VoidCallback? onArrowLeft;
  final VoidCallback? onArrowRight;
  final bool suppressAutoScrollToTop;

  const _DownloadButton({
    required this.item,
    this.resolveAudioStreamIndex,
    required this.viewModel,
    this.focusNode,
    this.onFocused,
    this.onArrowUp,
    this.onArrowDown,
    this.onArrowLeft,
    this.onArrowRight,
    this.suppressAutoScrollToTop = false,
  });

  static void showDownloadOptions(
    BuildContext context,
    AggregatedItem item,
    DownloadService service, {
    int? audioStreamIndex,
  }) => _DownloadButtonState._showDownloadOptionsFor(
    context,
    item,
    service,
    audioStreamIndex: audioStreamIndex,
  );

  @override
  State<_DownloadButton> createState() => _DownloadButtonState();
}

class _DownloadButtonState extends State<_DownloadButton> {
  bool _isOffline = false;
  DownloadService? _downloadService;

  static String _originalQualitySubtitle(
    BuildContext context,
    AggregatedItem item, {
    required bool isMulti,
    List<AggregatedItem> batchItems = const [],
  }) {
    final l10n = AppLocalizations.of(context);
    if (isMulti) {
      final sizeLabel = _batchSizeLabel(
        context,
        batchItems,
        sourceSizeBytes,
        l10n.downloadSizeTotal,
      );
      return sizeLabel == null
          ? l10n.originalFilesNoReencoding
          : '$sizeLabel • ${l10n.originalFilesNoReencoding}';
    }

    final mediaSource = item.mediaSources.isNotEmpty
        ? item.mediaSources.first
        : null;
    final sizeBytes = sourceSizeBytes(item);
    final container = (mediaSource?['Container'] as String?)?.toUpperCase();
    final videoCodec = item.videoCodec?.toUpperCase();
    final audioCodec = item.audioCodec?.toUpperCase();

    final details = <String>[];
    if (sizeBytes > 0) {
      details.add(formatBytes(sizeBytes));
    }
    if (container != null && container.isNotEmpty) {
      details.add(container);
    }
    if (videoCodec != null && audioCodec != null) {
      details.add('$videoCodec/$audioCodec');
    } else if (videoCodec != null) {
      details.add(videoCodec);
    } else if (audioCodec != null) {
      details.add(audioCodec);
    }

    if (details.isEmpty) {
      return l10n.originalFileNoReencoding;
    }

    return details.join(' • ');
  }

  static String _qualitySubtitle(
    BuildContext context,
    AggregatedItem item,
    DownloadQuality quality, {
    required bool supportsTranscoding,
    required bool isMulti,
    List<AggregatedItem> batchItems = const [],
  }) {
    if (!quality.isTranscoded || !supportsTranscoding) {
      return _originalQualitySubtitle(
        context,
        item,
        isMulti: isMulti,
        batchItems: batchItems,
      );
    }

    final estimate = isMulti
        ? _batchSizeLabel(
            context,
            batchItems,
            (batchItem) => estimateTranscodedSizeBytes(batchItem, quality),
            AppLocalizations.of(context).downloadEstimateTotal,
          )
        : switch (estimateTranscodedSizeBytes(item, quality)) {
            final bytes? => '~${formatBytes(bytes)}',
            null => null,
          };
    // The server picks the codec, so the size is all a preset promises.
    return estimate ?? quality.estimatedSizePerHour;
  }

  /// Sums [bytesOf] over [items], skipping items whose size is unknown, and
  /// formats the total with [label]. Notes how many items were skipped.
  /// Null when no item had a size.
  static String? _batchSizeLabel(
    BuildContext context,
    List<AggregatedItem> items,
    int? Function(AggregatedItem item) bytesOf,
    String Function(String size) label,
  ) {
    var totalBytes = 0;
    var knownCount = 0;
    for (final item in items) {
      final bytes = bytesOf(item);
      if (bytes != null && bytes > 0) {
        totalBytes += bytes;
        knownCount++;
      }
    }
    if (knownCount == 0) return null;

    final sizeLabel = label(formatBytes(totalBytes));
    if (knownCount == items.length) return sizeLabel;
    final unknown = AppLocalizations.of(
      context,
    ).downloadEstimateUnknownCount(items.length - knownCount);
    return '$sizeLabel ($unknown)';
  }

  @override
  void initState() {
    super.initState();
    if (GetIt.instance.isRegistered<DownloadService>()) {
      _downloadService = GetIt.instance<DownloadService>();
      _downloadService!.addListener(_onChanged);
    }
    _checkOffline();
  }

  @override
  void dispose() {
    _downloadService?.removeListener(_onChanged);
    super.dispose();
  }

  void _onChanged() => _checkOffline();

  Future<void> _checkOffline() async {
    final repo = GetIt.instance<OfflineRepository>();
    final available = await repo.isAvailableOffline(widget.item.id);
    if (mounted && available != _isOffline) {
      setState(() => _isOffline = available);
    }
  }

  @override
  Widget build(BuildContext context) {
    final downloadService =
        _downloadService ?? GetIt.instance<DownloadService>();
    return ListenableBuilder(
      listenable: downloadService,
      builder: (context, _) {
        final item = widget.item;
        final batch = downloadService.batchProgressFor(item.id);
        final progress = downloadService.activeDownloads[item.id];
        final downloadError = progress?.error;

        // Forward the focus node and arrow wiring the action row assigns to this
        // slot so the button is reachable by d-pad in every download state.
        _DetailActionButton wire({
          required String label,
          required IconData icon,
          required VoidCallback onPressed,
          bool isActive = false,
          Color? activeColor,
        }) {
          return _DetailActionButton(
            label: label,
            icon: icon,
            onPressed: onPressed,
            isActive: isActive,
            activeColor: activeColor,
            focusNode: widget.focusNode,
            onFocused: widget.onFocused,
            onArrowUp: widget.onArrowUp,
            onArrowDown: widget.onArrowDown,
            onArrowLeft: widget.onArrowLeft,
            onArrowRight: widget.onArrowRight,
            suppressAutoScrollToTop: widget.suppressAutoScrollToTop,
          );
        }

        if (progress != null &&
            !progress.isComplete &&
            progress.error == null) {
          // Transcoded downloads on the native engine report no byte counts,
          // so show an ellipsis rather than a misleading "0.0 MB".
          final label = progress.isFinalizing
              ? AppLocalizations.of(context).finalizingDownload
              : progress.isQueued
              ? AppLocalizations.of(context).queuedDownload
              : progress.progress >= 0
              ? '${(progress.progress * 100).toInt()}%'
              : progress.bytesReceived > 0
              ? '${(progress.bytesReceived / 1048576).toStringAsFixed(1)} MB'
              : '…';
          return wire(
            label: label,
            icon: Icons.close,
            onPressed: () => downloadService.cancelDownload(item.id),
            isActive: true,
            activeColor: AppColorScheme.accent,
          );
        }

        if (batch != null) {
          return wire(
            label: _batchLabel(batch),
            icon: Icons.close,
            onPressed: () => downloadService.cancelBatch(item.id),
            isActive: true,
            activeColor: AppColorScheme.accent,
          );
        }

        if (_isOffline || (progress != null && progress.isComplete)) {
          return wire(
            label: AppLocalizations.of(context).downloaded,
            icon: Icons.download_done,
            isActive: true,
            activeColor: const Color(0xFF4CAF50),
            onPressed: () => _showDownloadOptions(context, downloadService),
          );
        }

        if (downloadError != null) {
          return wire(
            label: AppLocalizations.of(context).retry,
            icon: Icons.error_outline,
            isActive: true,
            activeColor: const Color(0xFFD32F2F),
            onPressed: () {
              if (downloadError.isNotEmpty) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(downloadError)));
              }
              _showDownloadOptions(context, downloadService);
            },
          );
        }

        return wire(
          label: AppLocalizations.of(context).download,
          icon: Icons.download_for_offline,
          onPressed: () => _showDownloadOptions(context, downloadService),
        );
      },
    );
  }

  static bool _isBatchType(String? type) =>
      type == 'Season' || type == 'Series' || type == 'BoxSet';

  /// "2/5 · 40%": the item in progress and, when known, its percentage.
  static String _batchLabel(BatchProgress batch) {
    final current = batch.current;
    final pct = current != null && current.progress >= 0
        ? ' · ${(current.progress * 100).toInt()}%'
        : '';
    return '${batch.done + 1}/${batch.total}$pct';
  }

  /// One line of context under a sheet title.
  static Widget _sheetNote(BuildContext sheetContext, String text) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
    child: Text(
      text,
      style: TextStyle(
        fontSize: 13,
        color: PlatformDetection.isTV
            ? null
            : Colors.white.withValues(alpha: 0.6),
      ),
    ),
  );

  static Widget _sheetTitle(BuildContext sheetContext, String text) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
    child: Text(
      text,
      style: Theme.of(sheetContext).textTheme.titleMedium?.copyWith(
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
    ),
  );

  void _showDownloadOptions(BuildContext context, DownloadService service) {
    _showDownloadOptionsFor(
      context,
      widget.item,
      service,
      audioStreamIndex: widget.resolveAudioStreamIndex?.call(),
    );
  }

  /// Entry point for the download button. Series, seasons and collections
  /// first ask whether to download everything or only unwatched items; single
  /// items go straight to the quality picker.
  static void _showDownloadOptionsFor(
    BuildContext context,
    AggregatedItem item,
    DownloadService service, {
    int? audioStreamIndex,
  }) {
    if (_isBatchType(item.type)) {
      _showScopePicker(context, item, service);
    } else {
      _showQualityPicker(
        context,
        item,
        service,
        audioStreamIndex: audioStreamIndex,
      );
    }
  }

  /// Asks whether to download all items or only unwatched ones, then opens
  /// the quality picker for the chosen list. The list is resolved once here
  /// so the counts, the size estimates and the queued downloads all agree.
  static Future<void> _showScopePicker(
    BuildContext context,
    AggregatedItem item,
    DownloadService service,
  ) async {
    final isCollection = item.type == 'BoxSet';
    final seriesId = item.seriesId;

    // Always fetched through the service: the detail view model loads only
    // overview fields, and the Original row needs media sources for sizes.
    final Future<List<AggregatedItem>> fetch = switch (item.type) {
      'Season' =>
        seriesId == null
            ? Future.error(StateError('Season ${item.id} has no SeriesId'))
            : service.fetchEpisodes(seriesId, seasonId: item.id),
      'Series' => service.fetchEpisodes(item.id),
      _ => service.fetchBoxSetPlayableItems(item.id),
    };
    // Failure becomes null: the sheet subscribes a frame later, so a fast
    // failure would otherwise surface as an unhandled async error.
    final Future<List<AggregatedItem>?> itemsFuture = fetch
        .then<List<AggregatedItem>?>(
          (items) => items,
          onError: (Object error) {
            debugPrint('Download scope fetch failed for ${item.id}: $error');
            return null;
          },
        );

    final autoDownloads =
        item.type == 'Series' &&
            GetIt.instance.isRegistered<AutoDownloadService>()
        ? GetIt.instance<AutoDownloadService>()
        : null;

    // Set by the auto-download row before it closes the sheet.
    var autoChosen = false;
    // Read before the sheet opens so the row knows from its first frame
    // whether the series is followed. On the stream alone it would offer to
    // follow one already followed, and a tap that early would follow it
    // again and move its start date forward.
    AutoDownloadSubscription? subscription = autoDownloads == null
        ? null
        : await autoDownloads.getSubscription(item.id);
    if (!context.mounted) return;

    final chosen =
        await showFocusRestoringModalBottomSheet<List<AggregatedItem>>(
          context: context,
          isScrollControlled: PlatformDetection.isTV,
          backgroundColor: const Color(0xFF1E1E1E),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          builder: (sheetContext) {
            final l10n = AppLocalizations.of(sheetContext);
            return SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sheetTitle(sheetContext, l10n.downloadScopeTitle),
                  FutureBuilder<List<AggregatedItem>?>(
                    future: itemsFuture,
                    builder: (_, snapshot) {
                      final loading =
                          snapshot.connectionState != ConnectionState.done;
                      final allItems =
                          snapshot.data ?? const <AggregatedItem>[];
                      if (!loading && allItems.isEmpty) {
                        return Padding(
                          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                          child: Text(
                            snapshot.data == null
                                ? l10n.downloadScopeLoadFailed
                                : isCollection
                                ? l10n.noItems
                                : l10n.noEpisodesLoaded,
                            style: TextStyle(
                              color: PlatformDetection.isTV
                                  ? null
                                  : Colors.white70,
                            ),
                          ),
                        );
                      }
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _scopeRow(
                            sheetContext,
                            item: item,
                            autofocus: true,
                            icon: Icons.download_for_offline,
                            label: isCollection
                                ? l10n.downloadAllMovies
                                : l10n.downloadAllEpisodes,
                            items: allItems,
                            loading: loading,
                          ),
                          _scopeRow(
                            sheetContext,
                            item: item,
                            autofocus: false,
                            icon: Icons.visibility_off_outlined,
                            label: isCollection
                                ? l10n.downloadUnwatchedMovies
                                : l10n.downloadUnwatchedEpisodes,
                            items: allItems.where((i) => !i.isPlayed).toList(),
                            loading: loading,
                          ),
                        ],
                      );
                    },
                  ),
                  ?_keepDownloadedRow(item),
                  if (autoDownloads != null)
                    _autoDownloadRow(
                      sheetContext,
                      item,
                      autoDownloads,
                      initial: subscription,
                      onSubscription: (current) => subscription = current,
                      onTap: () {
                        autoChosen = true;
                        Navigator.pop(sheetContext);
                      },
                    ),
                  const SizedBox(height: 8),
                ],
              ),
            );
          },
        );
    // Opened only after the scope sheet is gone, so the quality picker
    // restores focus to the Download button rather than to a disposed row.
    if (!context.mounted) return;
    if (autoChosen) {
      await _toggleAutoDownload(context, item, autoDownloads!, existing: subscription);
      return;
    }
    if (chosen == null) return;
    final resolved = await _resolveBatchVersion(context, item, chosen);
    if (resolved == null || !context.mounted) return;
    _showQualityPicker(context, item, service, items: resolved);
  }

  /// Prompts for a file version when [items] contains multi-version titles,
  /// returning [items] reordered to prefer the chosen version (or null if the
  /// sheet was dismissed). Single-version batches pass straight through.
  static Future<List<AggregatedItem>?> _resolveBatchVersion(
    BuildContext context,
    AggregatedItem parent,
    List<AggregatedItem> items,
  ) async {
    final l10n = AppLocalizations.of(context);
    final options = batchDownloadVersionOptions(
      items,
      fallbackVersionLabel: l10n.versionNumber,
    );
    if (options.length < 2) return items;
    final picked = await _pickBatchVersion(
      context,
      parent,
      items: items,
      options: options,
    );
    return picked?.apply(items);
  }

  static Future<BatchDownloadVersionOption?> _pickBatchVersion(
    BuildContext context,
    AggregatedItem parent, {
    required List<AggregatedItem> items,
    required List<BatchDownloadVersionOption> options,
  }) {
    final l10n = AppLocalizations.of(context);
    final isCollection = parent.type == 'BoxSet';
    final subtitles = <BatchDownloadVersionOption, String>{
      for (final option in options)
        option: (() {
          final applied = option.apply(items);
          final sizeLabel = _batchSizeLabel(
            context,
            applied,
            sourceSizeBytes,
            l10n.downloadSizeTotal,
          );
          final partial = option.matchedItemCount < items.length
              ? (isCollection
                    ? l10n.itemCountLabel(option.matchedItemCount)
                    : l10n.episodeCount(option.matchedItemCount))
              : null;
          final parts = <String>[
            sizeLabel ?? l10n.originalFilesNoReencoding,
            ?partial,
          ];
          return parts.join(' • ');
        })(),
    };

    if (PlatformDetection.isTV) {
      return showFocusRestoringModalBottomSheet<BatchDownloadVersionOption>(
        context: context,
        isScrollControlled: true,
        backgroundColor: const Color(0xFF1E1E1E),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        builder: (sheetContext) => SafeArea(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.9,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sheetTitle(sheetContext, l10n.selectVersion),
                Flexible(
                  child: ListView(
                    shrinkWrap: true,
                    padding: const EdgeInsets.only(bottom: 8),
                    children: options.asMap().entries.map((entry) {
                      final index = entry.key;
                      final option = entry.value;
                      return DpadListTile(
                        autofocus: index == 0,
                        leading: const AdaptiveIcon(Icons.video_file_outlined),
                        title: Text(option.label),
                        subtitle: Text(subtitles[option]!),
                        onTap: () => Navigator.pop(sheetContext, option),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return showFocusRestoringModalBottomSheet<BatchDownloadVersionOption>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1E1E1E),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (sheetContext) => SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.9,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _sheetTitle(sheetContext, l10n.selectVersion),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  padding: const EdgeInsets.only(bottom: 8),
                  children: options
                      .map(
                        (option) => ListTile(
                          leading: const AdaptiveIcon(
                            Icons.video_file_outlined,
                            color: Colors.white70,
                          ),
                          title: Text(
                            option.label,
                            style: const TextStyle(color: Colors.white),
                          ),
                          subtitle: Text(
                            subtitles[option]!,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.5),
                            ),
                          ),
                          onTap: () => Navigator.pop(sheetContext, option),
                        ),
                      )
                      .toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Follows or unfollows the series. Following asks for a quality first so
  /// the subscription records one.
  static Future<void> _toggleAutoDownload(
    BuildContext context,
    AggregatedItem item,
    AutoDownloadService autoDownloads, {
    required AutoDownloadSubscription? existing,
  }) async {
    final l10n = AppLocalizations.of(context);
    if (existing != null) {
      await autoDownloads.unsubscribe(item.id);
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.autoDownloadStoppedFor(item.name))),
      );
      return;
    }
    final qualities = await GetIt.instance<DownloadService>()
        .offeredQualities();
    if (!context.mounted) return;
    final quality = await _pickQuality(
      context,
      item,
      qualities: qualities,
      title: l10n.autoDownloadQualityTitle,
      note: l10n.autoDownloadTranscodedForegroundNote,
    );
    if (quality == null || !context.mounted) return;
    unawaited(autoDownloads.subscribe(item, quality: quality));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.autoDownloadEnabledFor(item.name))),
    );
  }

  /// Keeps a downloaded movie or episode, or every episode of a series, out
  /// of the remove-watched rules. Null when no rule could remove it: movies
  /// only go by the remove-watched setting, episodes also by smart downloads
  /// and a followed series' delete setting.
  static Widget? _keepDownloadedRow(AggregatedItem item) {
    final prefs = GetIt.instance<UserPreferences>();
    final removeWatchedHours = prefs.get(
      UserPreferences.downloadRemoveWatchedAfterHours,
    );
    final removeWatched =
        removeWatchedHours >= 0 ||
        removeWatchedHours == UserPreferences.removeWatchedAsk;
    final autoDownloads = GetIt.instance.isRegistered<AutoDownloadService>();
    final episodeRules =
        autoDownloads &&
        (prefs.get(UserPreferences.smartDownloadsEnabled) ||
            (prefs.get(UserPreferences.autoDownloadEnabled) &&
                prefs.get(UserPreferences.autoDownloadDeleteAfterHours) >= 0));
    final applies = switch (item.type) {
      'Movie' => removeWatched,
      'Episode' || 'Series' => removeWatched || episodeRules,
      _ => false,
    };
    if (!applies) return null;
    // Keys use the id the rules read them by, which needs the client.
    final factory = GetIt.instance<MediaServerClientFactory>();
    final client = factory.getClientIfExists(item.serverId);
    if (client == null) return null;
    final serverId = factory.serverIdOf(client);
    final isTV = PlatformDetection.isTV;
    return ListenableBuilder(
      listenable: prefs,
      builder: (context, _) {
        final l10n = AppLocalizations.of(context);
        final seriesId = item.type == 'Episode' ? item.seriesId : null;
        // A kept series keeps this episode whatever its own switch says.
        final seriesKept =
            seriesId != null && prefs.isDownloadKept(serverId, seriesId);
        return DpadSwitchListTile(
          secondary: AdaptiveIcon(
            Icons.push_pin_outlined,
            color: isTV ? null : Colors.white70,
          ),
          title: Text(
            l10n.keepDownloaded,
            style: isTV ? null : const TextStyle(color: Colors.white),
          ),
          subtitle: Text(
            l10n.keepDownloadedSubtitle,
            style: isTV
                ? null
                : TextStyle(color: Colors.white.withValues(alpha: 0.5)),
          ),
          value: seriesKept || prefs.isDownloadKept(serverId, item.id),
          onChanged: seriesKept
              ? null
              : (keep) => prefs.setDownloadKept(serverId, item.id, keep: keep),
        );
      },
    );
  }

  /// Last row of a series' scope sheet: subscribe to new episodes, or stop.
  /// Reports the current subscription through [onSubscription] so the
  /// caller knows which of the two [onTap] meant.
  static Widget _autoDownloadRow(
    BuildContext sheetContext,
    AggregatedItem item,
    AutoDownloadService autoDownloads, {
    required AutoDownloadSubscription? initial,
    required void Function(AutoDownloadSubscription?) onSubscription,
    required VoidCallback onTap,
  }) {
    final l10n = AppLocalizations.of(sheetContext);
    final isTV = PlatformDetection.isTV;
    final keep = GetIt.instance<UserPreferences>().get(
      UserPreferences.autoDownloadKeepUnwatched,
    );
    return StreamBuilder<AutoDownloadSubscription?>(
      initialData: initial,
      stream: autoDownloads.watchSubscription(item.id),
      builder: (_, snapshot) {
        final subscription = snapshot.data;
        onSubscription(subscription);
        final quality = subscription == null
            ? null
            : DownloadQuality.fromName(subscription.qualityPreset);
        return DpadListTile(
          autofocus: false,
          leading: AdaptiveIcon(
            subscription == null ? Icons.autorenew : Icons.stop_circle_outlined,
            color: isTV ? null : Colors.white70,
          ),
          title: Text(
            subscription == null
                ? l10n.autoDownloadNewEpisodes
                : l10n.autoDownloadStop,
            style: isTV ? null : const TextStyle(color: Colors.white),
          ),
          subtitle: Text(
            subscription == null
                ? l10n.autoDownloadKeepUnwatchedSubtitle(keep)
                : AutoDownloadService.isForegroundOnly(quality!)
                ? '${l10n.autoDownloadStopSubtitle(quality.label(l10n))} • ${l10n.autoDownloadForegroundOnly}'
                : l10n.autoDownloadStopSubtitle(quality.label(l10n)),
            style: isTV
                ? null
                : TextStyle(color: Colors.white.withValues(alpha: 0.5)),
          ),
          onTap: onTap,
        );
      },
    );
  }

  static Widget _scopeRow(
    BuildContext sheetContext, {
    required AggregatedItem item,
    required bool autofocus,
    required IconData icon,
    required String label,
    required List<AggregatedItem> items,
    required bool loading,
  }) {
    final l10n = AppLocalizations.of(sheetContext);
    final isTV = PlatformDetection.isTV;
    final enabled = loading || items.isNotEmpty;
    final subtitle = loading
        ? l10n.downloadScopeLoading
        : item.type == 'BoxSet'
        ? l10n.itemCountLabel(items.length)
        : l10n.episodeCount(items.length);
    return DpadListTile(
      autofocus: autofocus,
      enabled: enabled,
      leading: AdaptiveIcon(icon, color: isTV ? null : Colors.white70),
      title: Text(
        label,
        style: isTV
            ? null
            : TextStyle(color: enabled ? Colors.white : Colors.white38),
      ),
      subtitle: Text(
        subtitle,
        style: isTV
            ? null
            : TextStyle(color: Colors.white.withValues(alpha: 0.5)),
      ),
      // Always tappable so the row can take focus on TV while loading; the
      // guard keeps a press during the fetch from selecting an empty list.
      onTap: () {
        if (loading) return;
        Navigator.pop(sheetContext, items);
      },
    );
  }

  /// Shows the quality picker and queues the download. For series, seasons
  /// and collections [items] is the list resolved by the scope picker and
  /// drives both the size estimate and what gets queued.
  static Future<void> _showQualityPicker(
    BuildContext context,
    AggregatedItem item,
    DownloadService service, {
    List<AggregatedItem>? items,
    int? audioStreamIndex,
  }) async {
    final isMulti = _isBatchType(item.type);
    final qualities = await service.offeredQualities();
    if (!context.mounted) return;
    if (qualities.length < 2 ||
        (!isMulti && !_supportsTranscoding(item.type))) {
      _startDownload(
        context,
        item,
        service,
        DownloadQuality.original,
        items: items,
      );
      return;
    }
    final keepRow = isMulti || !await service.hasDownloadedFiles(item)
        ? null
        : _keepDownloadedRow(item);
    if (!context.mounted) return;
    final quality = await _pickQuality(
      context,
      item,
      qualities: qualities,
      title: isMulti
          ? AppLocalizations.of(context).downloadAllQuality
          : AppLocalizations.of(context).downloadQuality,
      items: items ?? const [],
      header: keepRow,
    );
    if (quality == null || !context.mounted) return;
    _startDownload(
      context,
      item,
      service,
      quality,
      items: items,
      audioStreamIndex: audioStreamIndex,
    );
  }

  static bool _supportsTranscoding(String? type) =>
      type == 'Movie' ||
      type == 'Episode' ||
      type == 'MusicVideo' ||
      type == 'Video';

  /// Lets the user pick a quality for [widget.item] among the server's
  /// [qualities]. Size estimates cover [items] for batches. Null when the
  /// sheet is dismissed.
  /// [note] is shown once under the title, for callers where the choice has
  /// a consequence worth stating.
  static Future<DownloadQuality?> _pickQuality(
    BuildContext context,
    AggregatedItem item, {
    required List<DownloadQuality> qualities,
    required String title,
    List<AggregatedItem> items = const [],
    String? note,
    Widget? header,
  }) {
    final isMulti = _isBatchType(item.type);
    final supportsTranscoding = isMulti || _supportsTranscoding(item.type);
    final batchItems = items;

    final sourceWidth = isMulti
        ? (() {
            int? maxWidth;
            for (final episode in batchItems) {
              final width = episode.sourceVideoWidth;
              if (width == null) continue;
              maxWidth = maxWidth == null || width > maxWidth
                  ? width
                  : maxWidth;
            }
            return maxWidth;
          })()
        : item.sourceVideoWidth;
    final availableQualities = qualities.where((q) {
      if (q.maxWidth == null) return true;
      if (sourceWidth == null) return true;
      return q.maxWidth! <= sourceWidth;
    }).toList();
    // Computed once: summing a whole series' sizes on every sheet rebuild
    // (each focus move on TV) is wasted work.
    final subtitles = {
      for (final quality in availableQualities)
        quality: _qualitySubtitle(
          context,
          item,
          quality,
          supportsTranscoding: supportsTranscoding,
          isMulti: isMulti,
          batchItems: batchItems,
        ),
    };
    if (PlatformDetection.isTV) {
      return showFocusRestoringModalBottomSheet<DownloadQuality>(
        context: context,
        isScrollControlled: true,
        backgroundColor: const Color(0xFF1E1E1E),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
        ),
        builder: (sheetContext) => SafeArea(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(sheetContext).height * 0.9,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sheetTitle(sheetContext, title),
                if (note != null) _sheetNote(sheetContext, note),
                ?header,
                Flexible(
                  child: ListView(
                    shrinkWrap: true,
                    padding: const EdgeInsets.only(bottom: 8),
                    children: availableQualities.asMap().entries.map((entry) {
                      final index = entry.key;
                      final quality = entry.value;
                      return DpadListTile(
                        autofocus: index == 0,
                        leading: AdaptiveIcon(
                          quality.isTranscoded
                              ? Icons.compress
                              : Icons.file_copy_outlined,
                        ),
                        title: Text(
                          quality.label(AppLocalizations.of(context)),
                        ),
                        subtitle: Text(subtitles[quality]!),
                        onTap: () => Navigator.pop(sheetContext, quality),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return showFocusRestoringModalBottomSheet<DownloadQuality>(
      context: context,
      backgroundColor: const Color(0xFF1E1E1E),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _sheetTitle(context, title),
            if (note != null) _sheetNote(context, note),
            ?header,
            ...availableQualities.map(
              (quality) => ListTile(
                leading: AdaptiveIcon(
                  quality.isTranscoded
                      ? Icons.compress
                      : Icons.file_copy_outlined,
                  color: Colors.white70,
                ),
                title: Text(
                  quality.label(AppLocalizations.of(context)),
                  style: const TextStyle(color: Colors.white),
                ),
                subtitle: Text(
                  subtitles[quality]!,
                  style: TextStyle(color: Colors.white.withValues(alpha: 0.5)),
                ),
                onTap: () => Navigator.pop(context, quality),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  /// Queues the download. [items] is the list chosen in the scope sheet for
  /// series, seasons and collections; single items leave it null.
  static void _startDownload(
    BuildContext context,
    AggregatedItem item,
    DownloadService service,
    DownloadQuality quality, {
    List<AggregatedItem>? items,
    int? audioStreamIndex,
  }) {
    final l10n = AppLocalizations.of(context);
    final String message;
    if (items != null) {
      if (items.isEmpty) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.noEpisodesLoaded)));
        return;
      }
      service.downloadItems(items, quality: quality, ownerId: item.id);
      message = l10n.downloadingTitle(item.name, items.length);
    } else {
      if (item.type == 'MusicAlbum') {
        service.downloadAlbum(item.id, quality: quality);
      } else {
        // The button's item leads with the picked version.
        service.downloadItem(
          item,
          quality: quality,
          mediaSourceId: item.mediaSources.firstOrNull?['Id']?.toString(),
          audioStreamIndex: audioStreamIndex,
        );
      }
      message = l10n.downloadingItem(item.name, quality.label(l10n));
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 2)),
    );
  }
}

class _DeleteDownloadButton extends StatefulWidget {
  final AggregatedItem item;
  final FocusNode? focusNode;
  final VoidCallback? onFocused;
  final VoidCallback? onArrowUp;
  final VoidCallback? onArrowDown;
  final VoidCallback? onArrowLeft;
  final VoidCallback? onArrowRight;
  final bool suppressAutoScrollToTop;

  const _DeleteDownloadButton({
    required this.item,
    this.focusNode,
    this.onFocused,
    this.onArrowUp,
    this.onArrowDown,
    this.onArrowLeft,
    this.onArrowRight,
    this.suppressAutoScrollToTop = false,
  });

  static Future<void> confirmDelete(
    BuildContext context,
    AggregatedItem item, {
    VoidCallback? onDeleted,
  }) => _DeleteDownloadButtonState._confirmDelete(
    context,
    item,
    onDeleted: onDeleted,
  );

  @override
  State<_DeleteDownloadButton> createState() => _DeleteDownloadButtonState();
}

class _DeleteDownloadButtonState extends State<_DeleteDownloadButton> {
  bool _hasFiles = false;
  bool _checking = true;
  DownloadService? _downloadService;

  @override
  void initState() {
    super.initState();
    if (GetIt.instance.isRegistered<DownloadService>()) {
      _downloadService = GetIt.instance<DownloadService>();
      _downloadService!.addListener(_onDownloadChanged);
    }
    _checkFiles();
  }

  @override
  void dispose() {
    _downloadService?.removeListener(_onDownloadChanged);
    super.dispose();
  }

  void _onDownloadChanged() => _checkFiles();

  Future<void> _checkFiles() async {
    final service = GetIt.instance<DownloadService>();
    final exists = await service.hasDownloadedFiles(widget.item);
    if (mounted) {
      setState(() {
        _hasFiles = exists;
        _checking = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_checking || !_hasFiles) return const SizedBox.shrink();

    return _DetailActionButton(
      label: AppLocalizations.of(context).deleteDownloadedFiles,
      icon: Icons.delete_outline,
      onPressed: () => _confirmDelete(
        context,
        widget.item,
        onDeleted: () {
          if (mounted) {
            setState(() => _hasFiles = false);
          }
        },
      ),
      isActive: true,
      activeColor: const Color(0xFFFF4757),
      focusNode: widget.focusNode,
      onFocused: widget.onFocused,
      onArrowUp: widget.onArrowUp,
      onArrowDown: widget.onArrowDown,
      onArrowLeft: widget.onArrowLeft,
      onArrowRight: widget.onArrowRight,
      suppressAutoScrollToTop: widget.suppressAutoScrollToTop,
    );
  }

  static Future<void> _confirmDelete(
    BuildContext context,
    AggregatedItem item, {
    VoidCallback? onDeleted,
  }) async {
    final l10n = AppLocalizations.of(context);
    final typeLabel = switch (item.type) {
      'Series' => l10n.deleteSeriesFiles(item.seriesName ?? item.name),
      'Season' => l10n.deleteSeasonFiles,
      _ => '"${item.name}"',
    };

    final confirmed = await showFocusRestoringDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog.adaptive(
        backgroundColor: const Color(0xFF1E1E1E),
        title: Text(
          AppLocalizations.of(ctx).deleteDownloadedFiles,
          style: const TextStyle(color: Colors.white),
        ),
        content: Text(
          AppLocalizations.of(ctx).deleteLocalFilesMessage(typeLabel),
          style: TextStyle(color: Colors.white.withValues(alpha: 0.8)),
        ),
        actions: [
          adaptiveDialogAction(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(AppLocalizations.of(ctx).cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: TextButton.styleFrom(
              foregroundColor: const Color(0xFFFF4757),
            ),
            child: Text(AppLocalizations.of(ctx).delete),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      final service = GetIt.instance<DownloadService>();
      final success = await service.deleteDownloadedFiles(item);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              success ? l10n.downloadedFilesDeleted : l10n.failedToDeleteFiles,
            ),
            duration: const Duration(seconds: 2),
          ),
        );
        if (success) {
          onDeleted?.call();
        }
      }
    }
  }
}

class _PersonalRatingActionIcon extends StatelessWidget {
  final PersonalRatingStyle style;
  final int intervals;
  final double? rating;
  final bool? likes;
  final double size;
  final Color color;

  const _PersonalRatingActionIcon({
    required this.style,
    required this.intervals,
    required this.rating,
    required this.likes,
    required this.size,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return switch (style) {
      PersonalRatingStyle.thumbs => Icon(
        likes == null
            ? Icons.thumb_up_outlined
            : (likes! ? Icons.thumb_up : Icons.thumb_down),
        color: color,
        size: size * 0.85,
      ),
      PersonalRatingStyle.stars => _StarFillIcon(
        fill: ((rating ?? 0).clamp(0, 10) / 10).toDouble(),
        size: size * 0.82,
        color: color,
      ),
      PersonalRatingStyle.numeric => Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Text(
            rating == null
                ? '–'
                : formatPersonalRatingBadge(
                    rating!,
                    PersonalRatingStyle.numeric,
                    intervals,
                  ),
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w800,
              fontSize: size * 0.58,
              height: 1,
            ),
          ),
          Text(
            ' / 10',
            style: TextStyle(
              color: color.withValues(alpha: 0.82),
              fontWeight: FontWeight.w700,
              fontSize: size * 0.28,
              height: 1,
            ),
          ),
        ],
      ),
    };
  }
}

class _StarFillIcon extends StatelessWidget {
  final double fill;
  final double size;
  final Color color;

  const _StarFillIcon({
    required this.fill,
    required this.size,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    // A linear fill is imperceptible at this button size: 1/5 looks empty and
    // 4/5 looks full because the missing portion falls into a star point.
    // Keep exact empty/full endpoints, but pull intermediate values toward the
    // middle so every saved rating remains visually distinguishable.
    final visualFill = fill == 0
        ? 0.0
        : fill == 1
        ? 1.0
        : 0.5 + (fill - 0.5) * 0.3;
    if (visualFill == 0) {
      return Icon(Icons.star_border, color: color, size: size);
    }
    if (visualFill == 1) {
      return Icon(Icons.star, color: color, size: size);
    }
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        children: [
          Icon(Icons.star_border, color: color, size: size),
          ShaderMask(
            blendMode: BlendMode.srcIn,
            shaderCallback: (bounds) => LinearGradient(
              colors: [
                color,
                color,
                color.withValues(alpha: 0),
                color.withValues(alpha: 0),
              ],
              stops: [0, visualFill, visualFill, 1],
            ).createShader(bounds),
            child: Icon(Icons.star, color: Colors.white, size: size),
          ),
        ],
      ),
    );
  }
}

class _FrostedButtonFace extends StatefulWidget {
  final String label;
  final IconData? icon;
  final Widget Function(double size, Color color)? iconBuilder;
  final bool isPrimary;
  final bool isActive;
  final Color? activeColor;
  final bool focused;

  /// A phone has no focus to show the label for, and less room.
  final bool compact;

  /// Play takes its own row, with the circles under it.
  final bool fill;

  const _FrostedButtonFace({
    required this.label,
    required this.icon,
    required this.iconBuilder,
    required this.isPrimary,
    required this.isActive,
    required this.activeColor,
    required this.focused,
    required this.compact,
    required this.fill,
  });

  @override
  State<_FrostedButtonFace> createState() => _FrostedButtonFaceState();
}

class _FrostedButtonFaceState extends State<_FrostedButtonFace> {
  // The label is drawn in the overlay, since the glass under the toolbar
  // clips anything that reaches past it.
  final _tip = OverlayPortalController();
  final _link = LayerLink();

  @override
  void initState() {
    super.initState();
    _tip.show();
  }

  @override
  Widget build(BuildContext context) {
    const duration = Duration(milliseconds: 180);
    final focused = widget.focused;
    final compact = widget.compact;
    final size = compact ? 46.0 : 60.0;

    if (widget.isPrimary) {
      // Filled in the accent until it has focus. The circles beside it have
      // no fill of their own to match, so Play keeps one on the glass.
      final ink = focused
          ? AppColorScheme.onButtonFocused
          : AppColorScheme.onAccent;
      return AnimatedScale(
        scale: focused ? 1.06 : 1,
        duration: duration,
        child: AnimatedContainer(
          duration: duration,
          height: compact ? 48 : size,
          width: widget.fill ? double.infinity : null,
          constraints: BoxConstraints(minWidth: compact ? 140 : 200),
          padding: EdgeInsets.symmetric(horizontal: compact ? 20 : 28),
          decoration: BoxDecoration(
            color: focused
                ? AppColorScheme.buttonFocused
                : AppColorScheme.accent,
            borderRadius: AppRadius.circular(size / 2),
            boxShadow: [
              if (focused)
                BoxShadow(
                  color: AppColorScheme.buttonFocused.withValues(alpha: 0.3),
                  spreadRadius: 4,
                ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AdaptiveIcon(
                widget.icon ?? Icons.play_arrow,
                color: ink,
                size: 22,
              ),
              const SizedBox(width: 8),
              // Capped rather than flexible, so the toolbar can measure it.
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 300),
                child: Text(
                  widget.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: ink,
                    fontSize: compact ? 17 : 19,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    final Color color;
    if (widget.isActive && widget.icon == Icons.favorite) {
      color = const Color(0xFFFF375F);
    } else if (widget.isActive) {
      color = widget.activeColor ?? AppColorScheme.accent;
    } else {
      color = AppColorScheme.onButtonNormal;
    }
    final face = AnimatedScale(
      scale: focused ? 1.12 : 1,
      duration: duration,
      child: AnimatedContainer(
        duration: duration,
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColorScheme.buttonFocused.withValues(
            alpha: focused ? 0.32 : 0,
          ),
        ),
        child: Center(
          child: widget.iconBuilder != null
              ? widget.iconBuilder!(30, color)
              : AdaptiveIcon(
                  widget.icon!,
                  color: color,
                  size: compact ? 22 : 25,
                ),
        ),
      ),
    );
    if (compact) return face;

    return OverlayPortal(
      controller: _tip,
      overlayChildBuilder: (context) => Align(
        alignment: Alignment.topLeft,
        child: CompositedTransformFollower(
          link: _link,
          showWhenUnlinked: false,
          targetAnchor: Alignment.topCenter,
          followerAnchor: Alignment.bottomCenter,
          offset: const Offset(0, -16),
          child: IgnorePointer(
            child: AnimatedOpacity(
              opacity: focused ? 1 : 0,
              duration: duration,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: AppColorScheme.surface.withValues(alpha: 0.95),
                  borderRadius: AppRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x59000000),
                      blurRadius: 20,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: Text(
                  widget.label,
                  style: TextStyle(
                    color: AppColorScheme.onSurface,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      child: CompositedTransformTarget(link: _link, child: face),
    );
  }
}

class _DetailActionButton extends StatefulWidget {
  final String label;
  final IconData? icon;
  final Widget Function(double size, Color color)? iconBuilder;
  final VoidCallback onPressed;
  final VoidCallback? onLongPress;
  final VoidCallback? onFocused;
  final VoidCallback? onArrowUp;
  final VoidCallback? onArrowDown;
  final VoidCallback? onArrowLeft;
  final VoidCallback? onArrowRight;
  final bool isActive;
  final Color? activeColor;
  final Color? neonAccentColor;
  final FocusNode? focusNode;
  final bool autofocus;
  final bool suppressAutoScrollToTop;

  /// In the "modern" detail style this button is rendered as the high-contrast
  /// primary Play pill; secondary buttons render as circular icon buttons.
  final bool isPrimary;

  const _DetailActionButton({
    required this.label,
    this.icon,
    this.iconBuilder,
    required this.onPressed,
    this.onLongPress,
    this.onFocused,
    this.onArrowUp,
    this.onArrowDown,
    this.onArrowLeft,
    this.onArrowRight,
    this.isActive = false,
    this.activeColor,
    this.neonAccentColor,
    this.focusNode,
    this.autofocus = false,
    this.suppressAutoScrollToTop = false,
    this.isPrimary = false,
  });

  @override
  State<_DetailActionButton> createState() => _DetailActionButtonState();
}

class _DetailActionButtonState extends State<_DetailActionButton>
    with FocusStateMixin {
  Timer? _longPressTimer;
  bool _longPressFired = false;
  bool _selectDownSeen = false;

  @override
  void dispose() {
    _longPressTimer?.cancel();
    super.dispose();
  }

  /// Modern detail style. Phones show every button as a circle with its label
  /// underneath, except portrait Play, which spans the width as a pill. Larger
  /// screens show circles that grow their label while focused, and show it in
  /// a tooltip while hovered.
  Widget _buildModernChild(
    BuildContext context, {
    required bool isMobile,
    required bool showHighlight,
    required bool focusShown,
    required Color focusColor,
    required Color iconColor,
    required Color labelColor,
  }) {
    final host = context.findAncestorWidgetOfExactType<DetailActionButtons>();
    if (host?.marqueeStyle ?? false) {
      return MarqueeButtonFace(
        label: widget.label,
        icon: widget.icon,
        iconBuilder: widget.iconBuilder,
        isPrimary: widget.isPrimary,
        isActive: widget.isActive,
        activeColor: widget.activeColor,
        focused: showHighlight,
        stub: host!.marqueeStub,
      );
    }
    if (host?.frosted ?? false) {
      return _FrostedButtonFace(
        label: widget.label,
        icon: widget.icon,
        iconBuilder: widget.iconBuilder,
        isPrimary: widget.isPrimary,
        isActive: widget.isActive,
        activeColor: widget.activeColor,
        focused: showHighlight,
        compact: isMobile,
        fill: host!.fullWidthPrimary,
      );
    }
    final labelUnder = host?.labelsUnderCircles ?? false;
    // With the circles' labels under them, Play keeps its own in the pill.
    final labeledPlay = widget.isPrimary && labelUnder;
    // Only focus grows a circle. A hovered one that no longer fit its line
    // would wrap to the next, out from under the pointer, then shrink and wrap
    // back.
    final isExpanded = labeledPlay || (focusShown && !labelUnder);
    final scale = _modernButtonScale(context);
    final double height = widget.isPrimary
        ? (isMobile ? 50.0 : 54.0 * scale)
        : (isMobile ? 48.0 : 52.0 * scale);

    // Portrait spans the primary Play full width (circular secondary actions
    // wrap beneath); landscape keeps it content-width, inline with them.
    final fullWidth = widget.isPrimary && (host?.fullWidthPrimary ?? false);

    // Only a compact layout, which has no focus to show, keeps Play filled
    // with the accent. Everywhere else it looks like the buttons beside it
    // until it has focus, or a white accent would read as focused next to the
    // one that is.
    final accentPrimary = widget.isPrimary && isMobile;

    if (fullWidth) {
      final fg = showHighlight
          ? AppColorScheme.onButtonFocused
          : (accentPrimary ? AppColorScheme.onAccent : labelColor);
      final heartColor = (widget.icon == Icons.favorite && widget.isActive)
          ? const Color(0xFFE50914)
          : fg;
      final pillInner = Container(
        height: height,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: showHighlight
              ? AppColorScheme.buttonFocused
              : (accentPrimary
                    ? AppColorScheme.accent
                    : Colors.white.withValues(alpha: 0.06)),
          borderRadius: AppRadius.circular(height / 2),
          border: Border.all(
            color: showHighlight
                ? focusColor
                : (accentPrimary
                      ? Colors.transparent
                      : AppColorScheme.onSurface.withValues(alpha: 0.35)),
            width: showHighlight || accentPrimary ? 3 : 1.5,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AdaptiveIcon(
              widget.icon ?? Icons.play_arrow,
              color: heartColor,
              size: 24,
            ),
            const SizedBox(width: 8),
            Text(
              widget.label,
              maxLines: 1,
              softWrap: false,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: fg,
                fontWeight: FontWeight.bold,
                fontSize: 14,
                height: 1.1,
              ),
            ),
          ],
        ),
      );
      return SizedBox(width: double.infinity, child: pillInner);
    }

    final containerColor = showHighlight
        ? AppColorScheme.buttonFocused
        : (accentPrimary
              ? AppColorScheme.accent
              : (widget.isActive
                    ? (widget.activeColor ?? AppColorScheme.accent).withValues(
                        alpha: 0.18,
                      )
                    : Colors.white.withValues(alpha: 0.06)));

    final borderColor = showHighlight
        ? focusColor
        : (accentPrimary
              ? Colors.transparent
              : AppColorScheme.onSurface.withValues(alpha: 0.35));

    final iconWidget = widget.isPrimary
        ? AdaptiveIcon(
            widget.icon ?? Icons.play_arrow,
            color: (widget.icon == Icons.favorite && widget.isActive)
                ? const Color(0xFFE50914)
                : (accentPrimary && !showHighlight
                      ? AppColorScheme.onAccent
                      : iconColor),
            size: 24 * scale,
          )
        : (widget.iconBuilder != null
              ? widget.iconBuilder!(36 * scale, iconColor)
              : AdaptiveIcon(
                  widget.icon!,
                  color: (widget.icon == Icons.favorite && widget.isActive)
                      ? const Color(0xFFE50914)
                      : iconColor,
                  size: 24 * scale,
                ));

    if (isMobile) {
      // Vertical tile: circular icon with its label always shown underneath.
      return SizedBox(
        width: 66,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: height,
              height: height,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: containerColor,
                border: Border.all(
                  color: borderColor,
                  width: showHighlight ? 2.5 : 1.5,
                ),
              ),
              child: Center(child: iconWidget),
            ),
            const SizedBox(height: 6),
            // Shrink long labels (e.g. "Unwatched") to fit the tile on one line
            // instead of wrapping a lone letter into the row below.
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                widget.label,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: labelColor,
                  fontWeight: FontWeight.w600,
                  height: 1.1,
                ),
                textAlign: TextAlign.center,
                maxLines: 1,
                softWrap: false,
              ),
            ),
          ],
        ),
      );
    }

    final double minWidth = height;
    // Play gets the room for a label like "Resume from 1h 12m" without
    // scrolling it, since it holds focus while the page is read.
    final double maxWidth = isExpanded
        ? (widget.isPrimary ? 280.0 : 200.0) * scale
        : height;
    final double maxLabelWidth =
        (maxWidth -
                (isExpanded ? 22.0 * scale : 0.0) -
                (showHighlight ? 5.0 : 3.0) -
                (height - 4) -
                6.0 * scale)
            .clamp(0.0, maxWidth);

    final circle = AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      curve: Curves.easeOut,
      height: height,
      constraints: BoxConstraints(minWidth: minWidth, maxWidth: maxWidth),
      padding: EdgeInsets.only(
        left: isExpanded ? 6 * scale : 0,
        right: isExpanded ? 16 * scale : 0,
      ),
      decoration: BoxDecoration(
        borderRadius: AppRadius.circular(height / 2),
        color: containerColor,
        border: Border.all(
          color: borderColor,
          width: showHighlight ? 2.5 : 1.5,
        ),
      ),
      child: ClipRRect(
        borderRadius: AppRadius.circular(height / 2),
        clipBehavior: Clip.hardEdge,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const NeverScrollableScrollPhysics(),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: height - 4, // keep icon centered when collapsed
                child: Center(child: iconWidget),
              ),
              if (isExpanded && widget.label.isNotEmpty) ...[
                SizedBox(width: 6 * scale),
                ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: maxLabelWidth),
                  child: MarqueeText(
                    text: widget.label,
                    maxPasses: 1,
                    style:
                        Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: labelColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          height: 1.1,
                        ) ??
                        TextStyle(
                          color: labelColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          height: 1.1,
                        ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
    // The tooltip stays while focused, since taking it away would rebuild the
    // circle and skip its grow animation.
    if (!labelUnder) {
      return widget.label.isEmpty
          ? circle
          : Tooltip(
              message: widget.label,
              triggerMode: TooltipTriggerMode.manual,
              child: circle,
            );
    }

    // The label's space is kept even with nothing in it, so the row doesn't
    // shift as focus moves along it. A long label stays centered under its
    // circle.
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        circle,
        SizedBox(height: 6 * scale),
        SizedBox(
          width: height,
          height: 16 * scale,
          child: OverflowBox(
            maxWidth: 160 * scale,
            child: Text(
              showHighlight && !labeledPlay ? widget.label : '',
              maxLines: 1,
              softWrap: false,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: AppColorScheme.onBackground,
                fontWeight: FontWeight.w600,
                height: 1.1,
              ),
            ),
          ),
        ),
      ],
    );
  }

  bool _tryFocusSidebar() {
    if (GetIt.instance<UserPreferences>().get(UserPreferences.navbarPosition) !=
        NavbarPosition.left) {
      return false;
    }
    final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
    if (focusNavbar != null) {
      focusNavbar();
      return true;
    }
    return FocusScope.of(context).previousFocus();
  }

  void _scrollToTopOnFocus() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ScrollableState? verticalScrollable;
      context.visitAncestorElements((element) {
        if (element is StatefulElement && element.state is ScrollableState) {
          final state = element.state as ScrollableState;
          if (state.position.axis == Axis.vertical) {
            verticalScrollable = state;
            return false;
          }
        }
        return true;
      });
      if (verticalScrollable == null) return;
      final position = verticalScrollable!.position;
      if (position.pixels <= position.minScrollExtent) return;
      position.animateTo(
        position.minScrollExtent,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
      );
    });
  }

  bool _moveHorizontalFocus({required bool forward}) {
    final current = widget.focusNode ?? Focus.of(context);
    final moved = forward
        ? FocusScope.of(context).nextFocus()
        : FocusScope.of(context).previousFocus();
    if (!moved) {
      if (!forward) {
        _tryFocusSidebar();
      }
      return true;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final primary = FocusManager.instance.primaryFocus;
      final inActionButtons =
          primary?.context
                  ?.findAncestorWidgetOfExactType<DetailActionButtons>() !=
              null ||
          primary?.context?.findAncestorWidgetOfExactType<_AlbumActions>() !=
              null;
      if (!inActionButtons) {
        if (forward) {
          current.requestFocus();
        } else {
          _tryFocusSidebar();
        }
      }
    });
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = _isCompact(context);
    final desktopScale = _desktopUiScale();
    final accentTitles = AppColorScheme.accentTitles;
    final outlinePanels = AppColorScheme.outlinePanels;
    final focusColor = Color(
      GetIt.instance<UserPreferences>()
          .get(UserPreferences.focusColor)
          .colorValue,
    );
    final nodeHasFocus = widget.focusNode?.hasFocus ?? false;
    // Focus only shows while the keys are driving, or the Play button that
    // takes focus on arrival would stay lit beside whatever the mouse hovers.
    final focusShown = InputModeTracker.showFocusVisuals(
      context,
      focused || nodeHasFocus,
    );
    final showHighlight = hovered || focusShown;
    final modern =
        context
            .findAncestorWidgetOfExactType<DetailActionButtons>()
            ?.modernStyle ??
        false;

    final activeColor = widget.isActive ? widget.activeColor : null;
    final neonAccent = widget.neonAccentColor ?? AppColorScheme.onSurface;
    final iconColor = showHighlight
        ? AppColorScheme.onButtonFocused
        : (widget.isActive
              ? (widget.activeColor ??
                    (accentTitles ? neonAccent : AppColorScheme.onButtonNormal))
              : (accentTitles ? neonAccent : AppColorScheme.onButtonNormal));
    final showLabelInside = modern && !isMobile;
    final labelColor = (showHighlight && showLabelInside)
        ? AppColorScheme.onButtonFocused
        : (accentTitles ? neonAccent : AppColorScheme.onButtonNormal);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setHovered(true),
      onExit: (_) => setHovered(false),
      child: Focus(
        focusNode: widget.focusNode,
        autofocus: widget.autofocus,
        onFocusChange: (focused) {
          setFocused(focused);
          if (focused) {
            if (!widget.suppressAutoScrollToTop) {
              _scrollToTopOnFocus();
            }
            widget.onFocused?.call();
          }
        },
        onKeyEvent: (_, event) {
          // Marquee's strip while a new pick loads: nothing to press yet.
          if (MarqueeHold.of(context) &&
              (event.logicalKey.isSelectKey ||
                  event.logicalKey.isContextMenuKey ||
                  isActivateKey(event))) {
            return KeyEventResult.handled;
          }
          final isNavigationEvent =
              event is KeyDownEvent || event is KeyRepeatEvent;
          if (isNavigationEvent &&
              event.logicalKey == LogicalKeyboardKey.arrowRight) {
            if (widget.onArrowRight != null) {
              widget.onArrowRight!();
              return KeyEventResult.handled;
            }
            return _moveHorizontalFocus(forward: true)
                ? KeyEventResult.handled
                : KeyEventResult.ignored;
          }
          if (isNavigationEvent &&
              event.logicalKey == LogicalKeyboardKey.arrowLeft) {
            if (widget.onArrowLeft != null) {
              widget.onArrowLeft!();
              return KeyEventResult.handled;
            }
            return _moveHorizontalFocus(forward: false)
                ? KeyEventResult.handled
                : KeyEventResult.ignored;
          }
          if (isNavigationEvent &&
              event.logicalKey == LogicalKeyboardKey.arrowUp &&
              widget.onArrowUp != null) {
            widget.onArrowUp!();
            return KeyEventResult.handled;
          }
          if (isNavigationEvent &&
              event.logicalKey == LogicalKeyboardKey.arrowDown &&
              widget.onArrowDown != null) {
            widget.onArrowDown!();
            return KeyEventResult.handled;
          }
          if (widget.onLongPress != null) {
            if (event.logicalKey.isContextMenuKey) {
              if (event is KeyDownEvent) {
                widget.onLongPress!();
              }
              return KeyEventResult.handled;
            }
            if (event.logicalKey.isSelectKey) {
              if (event is KeyDownEvent) {
                _selectDownSeen = true;
                _longPressFired = false;
                _longPressTimer?.cancel();
                _longPressTimer = Timer(const Duration(milliseconds: 500), () {
                  _longPressFired = true;
                  widget.onLongPress?.call();
                });
                return KeyEventResult.handled;
              }
              if (event is KeyRepeatEvent) {
                return _selectDownSeen
                    ? KeyEventResult.handled
                    : KeyEventResult.ignored;
              }
              if (event is KeyUpEvent) {
                if (!_selectDownSeen) return KeyEventResult.ignored;
                _selectDownSeen = false;
                _longPressTimer?.cancel();
                _longPressTimer = null;
                if (!_longPressFired) {
                  widget.onPressed();
                }
                _longPressFired = false;
                return KeyEventResult.handled;
              }
            }
          }
          if (isActivateKey(event)) {
            widget.onPressed();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: GestureDetector(
          onTap: widget.onPressed,
          onLongPress: widget.onLongPress,
          onSecondaryTap: widget.onLongPress,
          child: modern
              ? _buildModernChild(
                  context,
                  isMobile: isMobile,
                  showHighlight: showHighlight,
                  focusShown: focusShown,
                  focusColor: focusColor,
                  iconColor: iconColor,
                  labelColor: labelColor,
                )
              : SizedBox(
                  width: isMobile ? 80 : 108 * desktopScale,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: isMobile ? 44 : 58 * desktopScale,
                        height: isMobile ? 44 : 58 * desktopScale,
                        decoration: BoxDecoration(
                          color: showHighlight
                              ? (outlinePanels
                                    ? Colors.transparent
                                    : AppColorScheme.buttonFocused)
                              : activeColor != null
                              ? activeColor.withValues(
                                  alpha: outlinePanels ? 0.12 : 0.15,
                                )
                              : (outlinePanels
                                    ? Colors.transparent
                                    : Colors.white.withValues(alpha: 0.08)),
                          border: showHighlight
                              ? Border.fromBorderSide(
                                  ThemeRegistry.active.borders.focusBorder
                                      .copyWith(
                                        color: focusColor,
                                      ),
                                )
                              : null,
                          borderRadius: AppRadius.circular(
                            isMobile ? 14 : 15 * desktopScale,
                          ),
                        ),
                        child: widget.iconBuilder != null
                            ? widget.iconBuilder!(
                                isMobile ? 22 : 27 * desktopScale,
                                iconColor,
                              )
                            : AdaptiveIcon(
                                widget.icon!,
                                color: iconColor,
                                size: isMobile ? 22 : 27 * desktopScale,
                              ),
                      ),
                      SizedBox(height: isMobile ? 6 : 8 * desktopScale),
                      Text(
                        widget.label,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: labelColor,
                          fontWeight: FontWeight.w600,
                        ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}

class _SpotlightOverflowTile extends StatefulWidget {
  final _DetailActionButton action;
  final bool autofocus;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  const _SpotlightOverflowTile({
    required this.action,
    this.autofocus = false,
    required this.onTap,
    this.onLongPress,
  });

  @override
  State<_SpotlightOverflowTile> createState() => _SpotlightOverflowTileState();
}

class _SpotlightOverflowTileState extends State<_SpotlightOverflowTile> {
  final _focusNode = FocusNode();
  bool _isFocused = false;
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      if (mounted) {
        final hasFocus = _focusNode.hasFocus;
        setState(() => _isFocused = hasFocus);
        if (hasFocus) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              Scrollable.ensureVisible(
                context,
                alignment: 0.5,
                duration: const Duration(milliseconds: 150),
                curve: Curves.easeOut,
              );
            }
          });
        }
      }
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final action = widget.action;
    final isTv = PlatformDetection.isTV;
    final showHighlight = _isFocused || _isHovered;

    final focusBg = AppColorScheme.buttonFocused;
    final focusedFg = readableOnFocusFill(focusBg);

    final textColor = showHighlight
        ? (isTv ? focusedFg : Colors.white)
        : Colors.white;

    final iconColor = showHighlight
        ? (isTv ? focusedFg : AppColorScheme.accent)
        : (action.isActive
            ? (action.activeColor ?? AppColorScheme.accent)
            : Colors.white.withValues(alpha: 0.85));

    // The plain icon first. The builders draw for the button row, where the
    // rating one pairs a thumb up and down and the star one part fills, and
    // both come out a smudge at 22. The label carries the rating anyway.
    final Widget? leadingWidget;
    if (action.icon != null) {
      leadingWidget = AdaptiveIcon(action.icon!, color: iconColor, size: 22);
    } else if (action.iconBuilder != null) {
      leadingWidget = action.iconBuilder!(22, iconColor);
    } else {
      leadingWidget = null;
    }

    final focusColor = Color(
      GetIt.instance<UserPreferences>()
          .get(UserPreferences.focusColor)
          .colorValue,
    );

    return Focus(
      focusNode: _focusNode,
      autofocus: widget.autofocus,
      onKeyEvent: (_, event) {
        if (!event.logicalKey.isSelectKey) return KeyEventResult.ignored;
        if (event is KeyDownEvent) {
          widget.onTap();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: GestureDetector(
          onTap: widget.onTap,
          onLongPress: widget.onLongPress,
          behavior: HitTestBehavior.opaque,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 3),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 90),
              curve: Curves.easeOut,
              decoration: BoxDecoration(
                color: showHighlight
                    ? (isTv
                        ? focusBg
                        : AppColorScheme.accent.withValues(alpha: 0.16))
                    : Colors.transparent,
                borderRadius: AppRadius.circular(10),
                border: Border.all(
                  color: showHighlight
                      ? (isTv
                          ? focusColor
                          : AppColorScheme.accent.withValues(alpha: 0.6))
                      : Colors.white.withValues(alpha: 0.15),
                  width: showHighlight ? 1.5 : 1.0,
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  if (leadingWidget != null) ...[
                    SizedBox(
                      width: 24,
                      height: 24,
                      child: Center(child: leadingWidget),
                    ),
                    const SizedBox(width: 14),
                  ],
                  Expanded(
                    child: Text(
                      action.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: textColor,
                        fontWeight: action.isActive ? FontWeight.w600 : FontWeight.w500,
                        fontSize: 15,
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
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
        color: AppColorScheme.accentTitles
            ? AppColorScheme.accent
            : AppColorScheme.onBackground,
        fontWeight: FontWeight.bold,
        shadows: _textShadows,
        fontSize: _isCompact(context) ? 17 : null,
      ),
    );
  }
}

class DetailCastRow extends StatelessWidget {
  final List<Map<String, dynamic>> people;
  final ImageApi imageApi;
  final String? serverId;
  final ScrollController? scrollController;
  final FocusNode? firstItemFocusNode;
  final KeyEventResult Function(int index, KeyEvent event)? onItemKeyEvent;
  final VoidCallback? onNavigateUp;

  const DetailCastRow({
    required this.people,
    required this.imageApi,
    this.serverId,
    this.scrollController,
    this.firstItemFocusNode,
    this.onItemKeyEvent,
    this.onNavigateUp,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = _isCompact(context);
    final desktopScale = _desktopUiScale();
    final cardWidth = isMobile ? 80.0 : 100.0 * desktopScale;
    final avatarRadius = isMobile ? 35.0 : 45.0 * desktopScale;

    return SizedBox(
      height: isMobile ? 172 : 196 * desktopScale,
      child: ListView.separated(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        // The ring around each avatar adds the other 3.5.
        padding: const EdgeInsets.fromLTRB(
          4,
          _kDetailRowTopInset - 3.5,
          4,
          12,
        ),
        itemCount: people.length,
        separatorBuilder: (_, _) =>
            SizedBox(width: isMobile ? 12 : 16 * desktopScale),
        itemBuilder: (context, index) {
          final person = people[index];
          final name = person['Name'] as String? ?? '';
          final role = person['Role'] as String?;
          final personId = person['Id']?.toString();
          final tag = person['PrimaryImageTag'] as String?;

          final profilePath = person['ProfilePath'] as String?;
          String? imageUrl;
          if (personId != null && tag != null) {
            imageUrl = imageApi.getPrimaryImageUrl(
              personId,
              maxHeight: isMobile ? 140 : (200 * desktopScale).round(),
              tag: tag,
            );
          } else if (profilePath != null && profilePath.isNotEmpty) {
            imageUrl = '$seerrProfileBase$profilePath';
          }

          return _CastPersonCard(
            cardWidth: cardWidth,
            avatarRadius: avatarRadius,
            name: name,
            role: role,
            imageUrl: imageUrl,
            isMobile: isMobile,
            focusNode: index == 0 ? firstItemFocusNode : null,
            onNavigateUp: onNavigateUp,
            onKeyEvent: onItemKeyEvent == null
                ? null
                : (event) => onItemKeyEvent!(index, event),
            onTap: personId == null
                ? null
                : () => context.push(
                    // A person who only exists in Seerr has a TMDB id, which
                    // the library wouldn't know what to do with.
                    serverId == 'seerr'
                        ? Destinations.seerrPerson(personId)
                        : Destinations.item(personId, serverId: serverId),
                  ),
          );
        },
      ),
    );
  }
}

class _CastPersonCard extends StatefulWidget {
  final double cardWidth;
  final double avatarRadius;
  final String name;
  final String? role;
  final String? imageUrl;
  final bool isMobile;
  final FocusNode? focusNode;
  final KeyEventResult Function(KeyEvent event)? onKeyEvent;
  final VoidCallback? onTap;
  final VoidCallback? onNavigateUp;

  const _CastPersonCard({
    required this.cardWidth,
    required this.avatarRadius,
    required this.name,
    required this.role,
    required this.imageUrl,
    required this.isMobile,
    this.focusNode,
    this.onKeyEvent,
    this.onTap,
    this.onNavigateUp,
  });

  @override
  State<_CastPersonCard> createState() => _CastPersonCardState();
}

class _CastPersonCardState extends State<_CastPersonCard> with FocusStateMixin {
  @override
  Widget build(BuildContext context) {
    final cardExpansion = GetIt.instance<UserPreferences>().get(
      UserPreferences.cardFocusExpansion,
    );
    final focusColor = Color(
      GetIt.instance<UserPreferences>()
          .get(UserPreferences.focusColor)
          .colorValue,
    );

    return MouseRegion(
      cursor: widget.onTap != null
          ? SystemMouseCursors.click
          : MouseCursor.defer,
      onEnter: (_) => setHovered(true),
      onExit: (_) => setHovered(false),
      child: Focus(
        focusNode: widget.focusNode,
        onFocusChange: (focused) => setFocused(focused),
        onKeyEvent: (_, event) {
          final isNavigationEvent =
              event is KeyDownEvent || event is KeyRepeatEvent;
          if (isNavigationEvent &&
              event.logicalKey == LogicalKeyboardKey.arrowUp &&
              widget.onNavigateUp != null) {
            widget.onNavigateUp!();
            return KeyEventResult.handled;
          }
          final customResult = widget.onKeyEvent?.call(event);
          if (customResult != null && customResult != KeyEventResult.ignored) {
            return customResult;
          }
          if (widget.onTap != null && isActivateKey(event)) {
            widget.onTap!();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedScale(
            scale: cardExpansion && showFocusBorder ? 1.05 : 1.0,
            duration: const Duration(milliseconds: 120),
            alignment: Alignment.topCenter,
            child: SizedBox(
              width: widget.cardWidth,
              child: Column(
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 120),
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.fromBorderSide(
                        ThemeRegistry.active.borders.focusBorder.copyWith(
                          color: showFocusBorder
                              ? focusColor
                              : Colors.transparent,
                          width: 1.5,
                        ),
                      ),
                    ),
                    child: CircleAvatar(
                      radius: widget.avatarRadius,
                      backgroundColor: Colors.white.withValues(alpha: 0.1),
                      backgroundImage: widget.imageUrl != null
                          ? offlineAwareImageProvider(widget.imageUrl!)
                          : null,
                      child: widget.imageUrl == null
                          ? AdaptiveIcon(
                              Icons.person,
                              color: Colors.white54,
                              size: widget.isMobile ? 24 : 32,
                            )
                          : null,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    widget.name,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColorScheme.accentTitles
                          ? AppColorScheme.accent
                          : AppColorScheme.onSurface,
                      fontWeight: FontWeight.w600,
                      fontSize: widget.isMobile ? 11 : null,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (widget.role != null)
                    Text(
                      widget.role!,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColorScheme.accentTitles
                            ? AppColorScheme.accentSecondary
                            : AppColorScheme.onSurface.withValues(alpha: 0.6),
                        fontSize: widget.isMobile ? 10 : 11,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class DetailSimilarRow extends StatelessWidget {
  final List<AggregatedItem> items;
  final ImageApi imageApi;
  final UserPreferences prefs;
  final ScrollController? scrollController;
  final FocusNode? firstItemFocusNode;
  final KeyEventResult Function(int index, KeyEvent event)? onItemKeyEvent;
  final ValueChanged<AggregatedItem>? onItemLongPress;
  final double? customCardWidth;
  final double? customHeight;

  const DetailSimilarRow({
    required this.items,
    required this.imageApi,
    required this.prefs,
    this.scrollController,
    this.firstItemFocusNode,
    this.onItemKeyEvent,
    this.onItemLongPress,
    this.customCardWidth,
    this.customHeight,
  });

  @override
  Widget build(BuildContext context) {
    final watchedBehavior = prefs.get(UserPreferences.watchedIndicatorBehavior);
    final cardExpansion = prefs.get(UserPreferences.cardFocusExpansion);
    final titleColor =
        AppColorScheme.accentTitles ? AppColorScheme.accent : null;
    final focusColor = Color(prefs.get(UserPreferences.focusColor).colorValue);
    final edgeGlow = AppColorScheme.edgeGlow;
    final isMobile = _isCompact(context);
    final desktopScale = _desktopUiScale(prefs: prefs);
    final cardWidth =
        customCardWidth ?? (isMobile ? 120.0 : 150.0 * desktopScale);
    final baseGap = isMobile ? 8.0 : 12 * desktopScale;
    final separatorWidth = cardExpansion && !isMobile
        ? MediaCard.focusGap(cardWidth, minimum: baseGap)
        : baseGap;

    return SizedBox(
      height: customHeight ?? (isMobile ? 228 : 282 * desktopScale),
      child: ListView.separated(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        padding: const EdgeInsets.only(top: _kDetailRowTopInset),
        itemCount: items.length,
        separatorBuilder: (_, _) => SizedBox(width: separatorWidth),
        itemBuilder: (context, index) {
          final item = items[index];
          final ar = MediaCard.aspectRatioForType(item.type);
          final isSeerrItem =
              item.id.startsWith('tmdb:') || item.serverId == 'seerr';
          return MediaCard(
            posterBadgeItemId: isSeerrItem ? null : item.id,
            title: item.name,
            titleColor: titleColor,
            imageUrl: item.primaryImageTag != null
                ? imageApi.getPrimaryImageUrl(
                    item.id,
                    maxHeight: isMobile ? 300 : (400 * desktopScale).round(),
                    tag: item.primaryImageTag,
                  )
                : (item.rawData['PosterPath'] != null &&
                          (item.rawData['PosterPath'] as String).isNotEmpty
                      ? 'https://image.tmdb.org/t/p/w342${item.rawData['PosterPath']}'
                      : null),
            width: cardWidth,
            aspectRatio: ar,
            focusColor: focusColor,
            cardFocusExpansion: cardExpansion,
            suppressFocusGlow: edgeGlow,
            isFavorite: isSeerrItem ? false : item.isFavorite,
            isPlayed: isSeerrItem ? false : item.isPlayed,
            playedPercentage: isSeerrItem ? null : item.playedPercentage,
            watchedBehavior: isSeerrItem
                ? WatchedIndicatorBehavior.never
                : watchedBehavior,
            itemType: item.type,
            imageOverlays: [
              if (isSeerrItem)
                const Positioned(
                  top: 4,
                  right: 4,
                  child: SeerrBadge(size: 18),
                ),
            ],
            focusNode: index == 0 ? firstItemFocusNode : null,
            onKeyEvent: onItemKeyEvent == null
                ? null
                : (_, event) => onItemKeyEvent!(index, event),
            onLongPress: isSeerrItem || onItemLongPress == null
                ? null
                : () => onItemLongPress!(item),
            onTap: () {
              if (item.serverId == 'seerr') {
                final mediaType =
                    item.seerrMediaType ??
                    (item.type == 'Series' ? 'tv' : 'movie');
                final tmdbId = item.tmdbId;
                final targetId = (tmdbId != null && tmdbId.isNotEmpty)
                    ? tmdbId
                    : item.id.replaceAll(
                        RegExp(r'^tmdb:(?:movie:|tv:)?'),
                        '',
                      );
                context.push(
                  Destinations.seerrMedia(
                    targetId,
                    mediaType: mediaType,
                    title: item.name,
                  ),
                );
              } else {
                context.push(
                  Destinations.itemOrPhoto(
                    item.id,
                    serverId: item.serverId,
                    type: item.type,
                    channelId: item.channelId,
                  ),
                );
              }
            },
          );
        },
      ),
    );
  }
}

class DetailFeaturesRow extends StatelessWidget {
  final List<AggregatedItem> items;
  final ImageApi imageApi;
  final UserPreferences prefs;
  final ScrollController? scrollController;
  final FocusNode? firstItemFocusNode;
  final KeyEventResult Function(int index, KeyEvent event)? onItemKeyEvent;
  final void Function(AggregatedItem item)? onItemLongPress;

  const DetailFeaturesRow({
    required this.items,
    required this.imageApi,
    required this.prefs,
    this.scrollController,
    this.firstItemFocusNode,
    this.onItemKeyEvent,
    this.onItemLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final accentTitles = AppColorScheme.accentTitles;
    final watchedBehavior = prefs.get(UserPreferences.watchedIndicatorBehavior);
    final cardExpansion = prefs.get(UserPreferences.cardFocusExpansion);
    final isMobile = _isCompact(context);
    final desktopScale = _desktopUiScale(prefs: prefs);
    final cardWidth = isMobile ? 140.0 : 170.0 * desktopScale;
    const padding = EdgeInsets.fromLTRB(0, _kDetailRowTopInset, 0, 4);

    var tallestCard = 0.0;
    for (final item in items) {
      final cardHeight = MediaCard.layoutHeight(
        context,
        width: cardWidth,
        aspectRatio: MediaCard.aspectRatioForType(item.type),
        hasSubtitle: item.subtitle?.isNotEmpty ?? false,
      );
      if (cardHeight > tallestCard) tallestCard = cardHeight;
    }

    return SizedBox(
      height: tallestCard + padding.vertical,
      child: ListView.separated(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        padding: padding,
        itemCount: items.length,
        separatorBuilder: (_, _) =>
            SizedBox(width: isMobile ? 8 : 12 * desktopScale),
        itemBuilder: (context, index) {
          final item = items[index];
          return MediaCard(
            posterBadgeItemId: item.id,
            title: item.name,
            subtitle: item.subtitle,
            titleColor: accentTitles ? AppColorScheme.onSurface : null,
            subtitleColor: accentTitles
                ? AppColorScheme.accentSecondary.withValues(alpha: 0.85)
                : null,
            imageUrl: item.primaryImageTag != null
                ? imageApi.getPrimaryImageUrl(
                    item.id,
                    maxHeight: isMobile ? 300 : (400 * desktopScale).round(),
                    tag: item.primaryImageTag,
                  )
                : null,
            width: cardWidth,
            aspectRatio: MediaCard.aspectRatioForType(item.type),
            focusColor: Color(prefs.get(UserPreferences.focusColor).colorValue),
            cardFocusExpansion: cardExpansion,
            isFavorite: item.isFavorite,
            isPlayed: item.isPlayed,
            playedPercentage: item.playedPercentage,
            watchedBehavior: watchedBehavior,
            itemType: item.type,
            focusNode: index == 0 ? firstItemFocusNode : null,
            onKeyEvent: onItemKeyEvent == null
                ? null
                : (_, event) => onItemKeyEvent!(index, event),
            onLongPress: onItemLongPress != null
                ? () => onItemLongPress!(item)
                : null,
            onTap: () => context.push(
              Destinations.item(item.id, serverId: item.serverId),
            ),
          );
        },
      ),
    );
  }
}

class DetailChaptersRow extends StatelessWidget {
  final AggregatedItem item;
  final ImageApi imageApi;
  final ValueChanged<Duration> onPlayFromChapter;
  final ScrollController? scrollController;
  final FocusNode? firstItemFocusNode;
  final KeyEventResult Function(int index, KeyEvent event)? onItemKeyEvent;

  const DetailChaptersRow({
    required this.item,
    required this.imageApi,
    required this.onPlayFromChapter,
    this.scrollController,
    this.firstItemFocusNode,
    this.onItemKeyEvent,
  });

  @override
  Widget build(BuildContext context) {
    final chapters = item.chapters;
    final isMobile = _isCompact(context);
    final desktopScale = _desktopUiScale();
    final chapterCardWidth = isMobile ? 220.0 : 280.0 * desktopScale;
    final devicePixelRatio = MediaQuery.devicePixelRatioOf(context);
    final chapterImageWidth = (chapterCardWidth * devicePixelRatio).ceil();
    final seriesThumbUrl =
        GetIt.instance<UserPreferences>().get(
          UserPreferences.detailUseSeriesThumbnails,
        )
        ? resolveSeriesLandscapeThumbnailUrl(
            item,
            imageApi,
            maxWidth: chapterImageWidth,
          )
        : null;

    return SizedBox(
      height: isMobile ? 180 : 210 * desktopScale,
      child: ListView.separated(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        padding: const EdgeInsets.only(top: _kDetailRowTopInset),
        itemCount: chapters.length,
        separatorBuilder: (_, _) =>
            SizedBox(width: isMobile ? 8 : 12 * desktopScale),
        itemBuilder: (context, index) {
          final chapter = chapters[index];
          final ticks = chapter['StartPositionTicks'] as int? ?? 0;
          final position = Duration(microseconds: ticks ~/ 10);
          final name = (chapter['Name'] as String?)?.trim().isNotEmpty == true
              ? (chapter['Name'] as String)
              : AppLocalizations.of(context).chapterNumber(index + 1);
          final imageTag = chapter['ImageTag'] as String?;
          final chapterImageUrl =
              seriesThumbUrl ??
              imageApi.getChapterImageUrl(
                item.id,
                index: index,
                maxWidth: chapterImageWidth,
                tag: imageTag,
              );

          return _ChapterListCard(
            chapterName: name,
            chapterImageUrl: chapterImageUrl,
            chapterCardWidth: chapterCardWidth,
            isMobile: isMobile,
            position: position,
            focusNode: index == 0 ? firstItemFocusNode : null,
            onKeyEvent: onItemKeyEvent == null
                ? null
                : (event) => onItemKeyEvent!(index, event),
            onTap: () => onPlayFromChapter(position),
            formatDuration: _formatDuration,
          );
        },
      ),
    );
  }

  String _formatDuration(Duration d) {
    final h = d.inHours;
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    if (h > 0) {
      return '$h:$m:$s';
    }
    return '${d.inMinutes}:$s';
  }
}

class _ChapterListCard extends StatefulWidget {
  final String chapterName;
  final String chapterImageUrl;
  final double chapterCardWidth;
  final bool isMobile;
  final Duration position;
  final FocusNode? focusNode;
  final KeyEventResult Function(KeyEvent event)? onKeyEvent;
  final VoidCallback onTap;
  final String Function(Duration) formatDuration;

  const _ChapterListCard({
    required this.chapterName,
    required this.chapterImageUrl,
    required this.chapterCardWidth,
    required this.isMobile,
    required this.position,
    this.focusNode,
    this.onKeyEvent,
    required this.onTap,
    required this.formatDuration,
  });

  @override
  State<_ChapterListCard> createState() => _ChapterListCardState();
}

class _ChapterListCardState extends State<_ChapterListCard>
    with FocusStateMixin {
  String _normalizeTimeString(String s) {
    s = s.trim();
    final parts = s.split(':');
    if (parts.length == 2) {
      final m = int.tryParse(parts[0]);
      final sec = parts[1];
      if (m != null) return '$m:$sec';
    } else if (parts.length == 3) {
      final h = int.tryParse(parts[0]);
      final m = int.tryParse(parts[1]);
      final sec = parts[2];
      if (h != null && m != null) {
        if (h == 0) return '$m:$sec';
        return '$h:${m.toString().padLeft(2, '0')}:$sec';
      }
    }
    return s;
  }

  String _cleanChapterDisplay(
    String rawName,
    Duration position,
    String Function(Duration) formatDuration,
  ) {
    final lDuration = formatDuration(position);
    final normDuration = _normalizeTimeString(lDuration);

    final parts = rawName.split(RegExp(r'\s*-\s*'));
    final normalizedParts = parts.map(_normalizeTimeString).toList();

    final uniqueParts = <String>[];
    for (final part in normalizedParts) {
      if (part.isEmpty) continue;
      if (!uniqueParts.contains(part)) {
        uniqueParts.add(part);
      }
    }

    if (uniqueParts.isNotEmpty && uniqueParts.last == normDuration) {
      uniqueParts.removeLast();
    }

    if (uniqueParts.isEmpty) {
      return normDuration;
    }
    return '${uniqueParts.join(' - ')} - $normDuration';
  }

  @override
  Widget build(BuildContext context) {
    final focusColor = Color(
      GetIt.instance<UserPreferences>()
          .get(UserPreferences.focusColor)
          .colorValue,
    );

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setHovered(true),
      onExit: (_) => setHovered(false),
      child: Focus(
        focusNode: widget.focusNode,
        onFocusChange: (focused) => setFocused(focused),
        onKeyEvent: (_, event) {
          final customResult = widget.onKeyEvent?.call(event);
          if (customResult != null && customResult != KeyEventResult.ignored) {
            return customResult;
          }
          if (isActivateKey(event)) {
            widget.onTap();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: GestureDetector(
          onTap: widget.onTap,
          child: SizedBox(
            width: widget.chapterCardWidth,
            child: Column(
              children: [
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: DecoratedBox(
                    position: DecorationPosition.foreground,
                    decoration: BoxDecoration(
                      borderRadius: AppRadius.circular(10),
                      border: showFocusBorder
                          ? Border.fromBorderSide(
                              ThemeRegistry.active.borders.focusBorder.copyWith(
                                color: focusColor,
                                width: 2,
                              ),
                            )
                          : Border.fromBorderSide(
                              ThemeRegistry.active.borders.cardBorder.copyWith(
                                color: Colors.white.withValues(alpha: 0.1),
                              ),
                            ),
                    ),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.06),
                        borderRadius: AppRadius.circular(10),
                      ),
                      child: ClipRRect(
                        borderRadius: AppRadius.circular(9),
                        child: SizedBox(
                          width: double.infinity,
                          child: Image.network(
                            widget.chapterImageUrl,
                            headers: serverImageHeaders,
                            fit: BoxFit.cover,
                            filterQuality: FilterQuality.high,
                            errorBuilder: (_, _, _) => Container(
                              color: Colors.white.withValues(alpha: 0.08),
                              alignment: Alignment.center,
                              child: AdaptiveIcon(
                                Icons.movie,
                                size: widget.isMobile ? 22 : 26,
                                color: Colors.white.withValues(alpha: 0.4),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _cleanChapterDisplay(
                    widget.chapterName,
                    widget.position,
                    widget.formatDuration,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A group's share of the width, from the length of its names. The floor keeps
/// a single name on one line.
int detailGroupWeight(Iterable<String> names) =>
    names.fold(0, (sum, name) => sum + name.length).clamp(20, 60);

class _MetadataItem {
  final String name;
  final String? id;
  final VoidCallback? onTap;

  const _MetadataItem({required this.name, this.id, this.onTap});
}

class _MetadataGroup {
  final String title;
  final List<_MetadataItem> items;

  const _MetadataGroup({required this.title, required this.items});
}

class _MetadataChip extends StatefulWidget {
  final _MetadataItem item;
  final FocusNode? focusNode;

  const _MetadataChip({required this.item, this.focusNode});

  @override
  State<_MetadataChip> createState() => _MetadataChipState();
}

class _MetadataChipState extends State<_MetadataChip> with FocusStateMixin {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final focusColor = Color(
      GetIt.instance<UserPreferences>()
          .get(UserPreferences.focusColor)
          .colorValue,
    );

    return MouseRegion(
      cursor: widget.item.onTap != null
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      onEnter: (_) => setHovered(true),
      onExit: (_) => setHovered(false),
      child: Focus(
        focusNode: widget.focusNode,
        onFocusChange: (focused) => setFocused(focused),
        onKeyEvent: (node, event) {
          if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
            return KeyEventResult.ignored;
          }
          if (isActivateKey(event)) {
            widget.item.onTap?.call();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: GestureDetector(
          onTap: widget.item.onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: showFocusBorder
                  ? focusColor.withValues(alpha: 0.15)
                  : Colors.white.withValues(alpha: 0.04),
              // Border width and font weight are kept constant across focus so
              // the chip's footprint never changes; only color/fill react to
              // focus, which avoids the wrap reflowing as focus moves.
              border: Border.all(
                color: showFocusBorder
                    ? focusColor
                    : (AppColorScheme.outlinePanels
                          ? AppColorScheme.accent.withValues(alpha: 0.3)
                          : Colors.white.withValues(alpha: 0.1)),
                width: 1.5,
              ),
              borderRadius: AppRadius.circular(8),
            ),
            child: Text(
              widget.item.name,
              style: theme.textTheme.bodySmall?.copyWith(
                color: showFocusBorder
                    ? (AppColorScheme.accentTitles
                          ? AppColorScheme.onSurface
                          : Colors.white)
                    : Colors.white.withValues(alpha: 0.85),
                fontSize: 12,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A focusable category cell (Director / Writers / Studio) for the two-level
/// D-pad model. The whole cell is the parent focus stop; Select drills into its
/// name chips, which traverse trapped inside [trapScope] until Back.
class _MetadataGroupCell extends StatefulWidget {
  final String title;
  final List<_MetadataItem> items;
  final List<FocusNode> childNodes;
  final FocusScopeNode trapScope;
  final FocusNode focusNode;
  final bool accentTitles;
  final bool isEntered;
  final VoidCallback onEnter;
  final VoidCallback? onLeft;
  final VoidCallback? onRight;
  final VoidCallback onUp;
  final VoidCallback onDown;
  final BorderRadius borderRadius;

  const _MetadataGroupCell({
    required this.title,
    required this.items,
    required this.childNodes,
    required this.trapScope,
    required this.focusNode,
    required this.accentTitles,
    required this.isEntered,
    required this.onEnter,
    required this.onUp,
    required this.onDown,
    required this.borderRadius,
    this.onLeft,
    this.onRight,
  });

  @override
  State<_MetadataGroupCell> createState() => _MetadataGroupCellState();
}

class _MetadataGroupCellState extends State<_MetadataGroupCell>
    with FocusStateMixin {
  @override
  Widget build(BuildContext context) {
    // The cell border shows only while the cell itself holds focus at the
    // parent level. Once entered, focus (and the border) moves to a name chip.
    final showCellBorder = focused && !widget.isEntered;
    return Focus(
      focusNode: widget.focusNode,
      onFocusChange: (f) => setFocused(f),
      onKeyEvent: (node, event) {
        if (widget.isEntered) return KeyEventResult.ignored;
        if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
          return KeyEventResult.ignored;
        }
        if (isActivateKey(event)) {
          widget.onEnter();
          return KeyEventResult.handled;
        }
        // onLeft/onRight are null at the row edges, so returning handled there
        // caps focus inside the category row.
        if (event.logicalKey.isLeftKey) {
          widget.onLeft?.call();
          return KeyEventResult.handled;
        }
        if (event.logicalKey.isRightKey) {
          widget.onRight?.call();
          return KeyEventResult.handled;
        }
        if (event.logicalKey.isUpKey) {
          widget.onUp();
          return KeyEventResult.handled;
        }
        if (event.logicalKey.isDownKey) {
          widget.onDown();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: showCellBorder
              ? focusColor.withValues(alpha: 0.10)
              : Colors.transparent,
          border: Border.all(
            color: showCellBorder ? focusColor : Colors.transparent,
            width: 1.5,
          ),
          borderRadius: widget.borderRadius,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              widget.title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: widget.accentTitles
                    ? AppColorScheme.accent
                    : Colors.white.withValues(alpha: 0.4),
                fontWeight: FontWeight.w600,
                letterSpacing: 1.0,
              ),
            ),
            const SizedBox(height: 8),
            Focus(
              canRequestFocus: false,
              descendantsAreFocusable: widget.isEntered,
              child: FocusScope(
                node: widget.trapScope,
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: [
                    for (var c = 0; c < widget.items.length; c++)
                      _MetadataChip(
                        item: widget.items[c],
                        focusNode: widget.childNodes[c],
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

class DetailMetadataSection extends StatefulWidget {
  final ItemDetailViewModel viewModel;

  /// The directors and writers groups.
  final bool showCrew;
  final bool showStudios;
  final FocusNode? firstItemFocusNode;
  final FocusNode? upTarget;
  final FocusNode? downTarget;
  final KeyEventResult Function(FocusNode? target)? onRequestFocus;

  /// Gives each group a share of the width by how much it has to say, so a
  /// long list of studios sits side by side rather than one to a line.
  final bool weighByText;

  const DetailMetadataSection({
    required this.viewModel,
    this.showCrew = true,
    this.showStudios = true,
    this.firstItemFocusNode,
    this.upTarget,
    this.downTarget,
    this.onRequestFocus,
    this.weighByText = false,
  });

  @override
  State<DetailMetadataSection> createState() => DetailMetadataSectionState();
}

class DetailMetadataSectionState extends State<DetailMetadataSection> {
  final List<FocusNode> _groupFocusNodes = [];
  final List<List<FocusNode>> _childFocusNodes = [];
  // Per-category scope that traps directional traversal while entered.
  final List<FocusScopeNode> _groupTrapScopes = [];
  // null = parent (category) level; a value = that category is entered.
  int? _enteredGroupIndex;
  List<_MetadataGroup> _groups = [];
  bool _builtGroups = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Built here rather than in initState because group titles come from
    // AppLocalizations.of(context), which registers an inherited dependency
    // that initState is not allowed to access.
    if (!_builtGroups) {
      _builtGroups = true;
      _buildGroupsAndFocusNodes();
    }
  }

  @override
  void didUpdateWidget(covariant DetailMetadataSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.viewModel.item != oldWidget.viewModel.item ||
        widget.showCrew != oldWidget.showCrew ||
        widget.showStudios != oldWidget.showStudios) {
      _buildGroupsAndFocusNodes();
    }
  }

  void _buildGroupsAndFocusNodes() {
    _disposeFocusNodes();
    _groupFocusNodes.clear();
    _childFocusNodes.clear();
    _groupTrapScopes.clear();
    _enteredGroupIndex = null;
    InlineBackInterceptor.remove(_handleInterceptedBack);

    final item = widget.viewModel.item!;
    final l10n = AppLocalizations.of(context);
    final serverId = widget.viewModel.item?.serverId;
    final newGroups = <_MetadataGroup>[];

    if (widget.showCrew && widget.viewModel.directors.isNotEmpty) {
      newGroups.add(
        _MetadataGroup(
          title: widget.viewModel.directors.length == 1
              ? l10n.director
              : l10n.directors,
          items: widget.viewModel.directors.map((d) {
            final name = d['Name']?.toString() ?? '';
            final id = d['Id']?.toString();
            return _MetadataItem(
              name: name,
              id: id,
              onTap: id != null
                  ? () =>
                        context.push(Destinations.item(id, serverId: serverId))
                  : null,
            );
          }).toList(),
        ),
      );
    }

    if (widget.showCrew && widget.viewModel.writers.isNotEmpty) {
      newGroups.add(
        _MetadataGroup(
          title: widget.viewModel.writers.length == 1
              ? l10n.writer
              : l10n.writers,
          items: widget.viewModel.writers.map((w) {
            final name = w['Name']?.toString() ?? '';
            final id = w['Id']?.toString();
            return _MetadataItem(
              name: name,
              id: id,
              onTap: id != null
                  ? () =>
                        context.push(Destinations.item(id, serverId: serverId))
                  : null,
            );
          }).toList(),
        ),
      );
    }

    if (widget.showStudios && item.studios.isNotEmpty) {
      newGroups.add(
        _MetadataGroup(
          title: l10n.studio,
          items: item.studios.map((s) {
            final name = s['Name']?.toString() ?? '';
            final id = s['Id']?.toString();
            return _MetadataItem(
              name: name,
              id: id,
              onTap: name.isNotEmpty
                  ? () => context.push(
                      Destinations.studio(name, serverId: serverId),
                    )
                  : null,
            );
          }).toList(),
        ),
      );
    }

    _groups = newGroups;

    for (var g = 0; g < _groups.length; g++) {
      // The first parent chip adopts the parent-owned firstItemFocusNode so the
      // screen's existing section-entry target lands on the first category.
      final parentNode = (g == 0 && widget.firstItemFocusNode != null)
          ? widget.firstItemFocusNode!
          : FocusNode(debugLabel: 'metadata_parent_$g');
      _groupFocusNodes.add(parentNode);
      _childFocusNodes.add([
        for (var c = 0; c < _groups[g].items.length; c++)
          FocusNode(debugLabel: 'metadata_child_${g}_$c'),
      ]);
      _groupTrapScopes.add(
        FocusScopeNode(
          debugLabel: 'metadata_trap_$g',
          traversalEdgeBehavior: TraversalEdgeBehavior.stop,
        ),
      );
    }
  }

  void _enterGroup(int g) {
    if (g < 0 || g >= _groups.length) return;
    final children = _childFocusNodes[g];
    if (children.isEmpty) return;
    // Single-item categories drill straight through to the lone item.
    if (_groups[g].items.length == 1) {
      _groups[g].items.first.onTap?.call();
      return;
    }
    setState(() => _enteredGroupIndex = g);
    InlineBackInterceptor.push(_handleInterceptedBack);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || _enteredGroupIndex != g) return;
      children.first.requestFocus();
    });
  }

  bool _handleInterceptedBack() {
    final g = _enteredGroupIndex;
    if (g == null) return false;
    _exitGroup(g);
    return true;
  }

  void _exitGroup(int g) {
    if (g < 0 || g >= _groupFocusNodes.length) return;
    InlineBackInterceptor.remove(_handleInterceptedBack);
    setState(() => _enteredGroupIndex = null);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || g >= _groupFocusNodes.length) return;
      _groupFocusNodes[g].requestFocus();
    });
  }

  void _focusTarget(FocusNode? target) {
    if (widget.onRequestFocus != null) {
      widget.onRequestFocus!(target);
    } else {
      target?.requestFocus();
    }
  }

  void _disposeFocusNodes() {
    for (final node in _groupFocusNodes) {
      if (node != widget.firstItemFocusNode) {
        node.dispose();
      }
    }
    for (final group in _childFocusNodes) {
      for (final node in group) {
        node.dispose();
      }
    }
    for (final scope in _groupTrapScopes) {
      scope.dispose();
    }
  }

  @override
  void dispose() {
    InlineBackInterceptor.remove(_handleInterceptedBack);
    _disposeFocusNodes();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_groups.isEmpty) return const SizedBox.shrink();

    final isMobile = _isCompact(context);
    final outlinePanels = AppColorScheme.outlinePanels;
    final accentTitles = AppColorScheme.accentTitles;

    return Container(
      decoration: BoxDecoration(
        color: outlinePanels
            ? AppColorScheme.background.withValues(alpha: 0.25)
            : Colors.white.withValues(alpha: 0.03),
        border: Border.fromBorderSide(
          ThemeRegistry.active.borders.cardBorder.copyWith(
            color: outlinePanels
                ? AppColorScheme.accent.withValues(alpha: 0.95)
                : Colors.white.withValues(alpha: 0.06),
            width: outlinePanels ? 1.2 : null,
          ),
        ),
        borderRadius: AppRadius.circular(12),
      ),
      child: isMobile
          ? Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: _groups.map((group) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          group.title,
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(
                                color: accentTitles
                                    ? AppColorScheme.accent
                                    : Colors.white.withValues(alpha: 0.4),
                                fontWeight: FontWeight.w600,
                                letterSpacing: 1.0,
                                fontSize: 10,
                              ),
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: group.items
                              .map((item) => _MetadataChip(item: item))
                              .toList(),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            )
          : IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: _groups.asMap().entries.map((e) {
                  final groupIndex = e.key;
                  final group = e.value;
                  return Expanded(
                    flex: widget.weighByText
                        ? detailGroupWeight(group.items.map((i) => i.name))
                        : 1,
                    child: Row(
                      children: [
                        if (groupIndex > 0)
                          Container(
                            width: 1,
                            color: outlinePanels
                                ? AppColorScheme.accent.withValues(alpha: 0.8)
                                : Colors.white.withValues(alpha: 0.08),
                          ),
                        Expanded(
                          child: _MetadataGroupCell(
                            title: group.title,
                            items: group.items,
                            childNodes: _childFocusNodes[groupIndex],
                            trapScope: _groupTrapScopes[groupIndex],
                            focusNode: _groupFocusNodes[groupIndex],
                            accentTitles: accentTitles,
                            isEntered: _enteredGroupIndex == groupIndex,
                            onEnter: () => _enterGroup(groupIndex),
                            onLeft: groupIndex == 0
                                ? null
                                : () => _groupFocusNodes[groupIndex - 1]
                                      .requestFocus(),
                            onRight: groupIndex == _groups.length - 1
                                ? null
                                : () => _groupFocusNodes[groupIndex + 1]
                                      .requestFocus(),
                            onUp: () => _focusTarget(widget.upTarget),
                            onDown: () => _focusTarget(widget.downTarget),
                            borderRadius: BorderRadius.only(
                              topLeft: groupIndex == 0
                                  ? const Radius.circular(11)
                                  : Radius.zero,
                              bottomLeft: groupIndex == 0
                                  ? const Radius.circular(11)
                                  : Radius.zero,
                              topRight: groupIndex == _groups.length - 1
                                  ? const Radius.circular(11)
                                  : Radius.zero,
                              bottomRight: groupIndex == _groups.length - 1
                                  ? const Radius.circular(11)
                                  : Radius.zero,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
    );
  }
}

class _OverviewText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final FocusNode? focusNode;
  final VoidCallback? onArrowUp;
  final VoidCallback? onArrowDown;
  final VoidCallback? onArrowLeft;
  final VoidCallback? onCollapse;

  const _OverviewText({
    required this.text,
    this.style,
    this.textAlign,
    this.focusNode,
    this.onArrowUp,
    this.onArrowDown,
    this.onArrowLeft,
    this.onCollapse,
  });

  @override
  Widget build(BuildContext context) {
    final prunedText = cleanOverview(text);
    return ExpandableBiography(
      text: prunedText,
      toggleFocusNode: focusNode,
      onArrowUp: onArrowUp,
      onArrowDown: onArrowDown,
      onArrowLeft: onArrowLeft,
      onCollapse: onCollapse,
      style:
          style ??
          Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: AppColorScheme.onBackground,
            shadows: _textShadows,
            height: 1.5,
          ),
      textAlign: textAlign,
    );
  }
}

class _EpisodeProgressBar extends StatelessWidget {
  final double percentage;

  const _EpisodeProgressBar({required this.percentage});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: LinearProgressIndicator(
        value: percentage / 100.0,
        minHeight: 3,
        backgroundColor: Colors.black38,
        valueColor: AlwaysStoppedAnimation<Color>(AppColorScheme.accent),
      ),
    );
  }
}

/// The request slot for one quality track: Request or Request More, and
/// nothing when there is nothing left to ask for on that track.
Widget? _seerrRequestButton(
  BuildContext context,
  SeerrMediaDetailViewModel? seerr,
  AppLocalizations l10n, {
  required bool is4k,
  bool qualityToggle = false,
  bool isPrimary = false,
  FocusNode? focusNode,
  bool autofocus = false,
}) {
  if (seerr == null) return null;
  // A series counts as continuing until it has settled. An unknown status
  // stays false, so a lookup that found nothing never opens the button.
  final status = (seerr.state.tv?.status ?? '').toLowerCase();
  final isContinuing =
      status.isNotEmpty && status != 'ended' && status != 'canceled';
  final quality = seerr.state.quality(is4k: is4k);
  // The same set the request sheet reads to decide which seasons it may offer.
  final hasUnrequestedSeasons =
      seerr.state.isTv &&
      seerrSeasonNumbersOf(
        seerr.state.tv?.seasons ?? const [],
        seerr.state.numberOfSeasons ?? 0,
      ).any((s) => !quality.unavailableOrRequestedSeasons.contains(s));
  final action = seerrRequestActionFor(
    quality,
    l10n,
    allowed: is4k ? seerr.canRequest4k : seerr.canRequest,
    isTv: seerr.state.isTv,
    isContinuing: isContinuing,
    hasUnrequestedSeasons: hasUnrequestedSeasons,
  );
  if (action.kind != SeerrRequestActionKind.request) return null;
  return _DetailActionButton(
    label: action.label,
    icon: Icons.add,
    isPrimary: isPrimary,
    focusNode: focusNode,
    autofocus: autofocus,
    onPressed: () => showSeerrRequestDialog(
      context: context,
      vm: seerr,
      is4k: is4k,
      qualityToggle: qualityToggle,
      isContinuing: isContinuing,
    ),
  );
}

/// Takes this track's open request back. Rides in the same arrangement slot
/// as the track's request button, so an open request on a partially available
/// series shows Request More and Cancel Request side by side.
Widget? _seerrCancelButton(
  BuildContext context,
  SeerrMediaDetailViewModel? seerr,
  AppLocalizations l10n, {
  required bool is4k,
  bool isPrimary = false,
  FocusNode? focusNode,
  bool autofocus = false,
}) {
  if (seerr == null) return null;
  final label = seerrCancelLabelFor(seerr.state.quality(is4k: is4k), l10n);
  if (label == null) return null;
  return _DetailActionButton(
    label: label,
    icon: Icons.close,
    isPrimary: isPrimary,
    focusNode: focusNode,
    autofocus: autofocus,
    onPressed: () =>
        showSeerrCancelRequestDialog(context: context, vm: seerr, is4k: is4k),
  );
}

class DetailSeasonsRow extends StatelessWidget {
  final List<AggregatedItem> seasons;
  final ImageApi imageApi;
  final UserPreferences prefs;
  final ScrollController? scrollController;
  final FocusNode? firstItemFocusNode;
  final KeyEventResult Function(int index, KeyEvent event)? onItemKeyEvent;
  final void Function(AggregatedItem item)? onItemLongPress;

  /// Season number to Seerr media status. Drawn in the top left rather than
  /// through MediaCard's own `seerrStatus`, which would take the top right
  /// corner from the watched checkmark.
  final Map<int, int>? seerrSeasonStatus;

  /// Replaces opening the season, for a series with no season to open because
  /// it is not in the library.
  final void Function(int seasonNumber)? onSeasonTap;

  const DetailSeasonsRow({
    required this.seasons,
    required this.imageApi,
    required this.prefs,
    this.scrollController,
    this.firstItemFocusNode,
    this.onItemKeyEvent,
    this.onItemLongPress,
    this.seerrSeasonStatus,
    this.onSeasonTap,
  });

  @override
  Widget build(BuildContext context) {
    final accentTitles = AppColorScheme.accentTitles;
    final watchedBehavior = prefs.get(UserPreferences.watchedIndicatorBehavior);
    final cardExpansion = prefs.get(UserPreferences.cardFocusExpansion);
    final focusColor = Color(prefs.get(UserPreferences.focusColor).colorValue);
    final edgeGlow = AppColorScheme.edgeGlow;
    final isMobile = _isCompact(context);
    final desktopScale = _desktopUiScale(prefs: prefs);
    final cardWidth = isMobile ? 120.0 : 150.0 * desktopScale;

    return SizedBox(
      height: isMobile ? 230 : 290 * desktopScale,
      child: ListView.separated(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        padding: const EdgeInsets.only(top: _kDetailRowTopInset),
        itemCount: seasons.length,
        separatorBuilder: (_, _) =>
            SizedBox(width: isMobile ? 8 : 12 * desktopScale),
        itemBuilder: (context, index) {
          final season = seasons[index];
          final seerrStatus = seerrSeasonStatus?[season.indexNumber];
          final seerrStyle = SeerrMediaStatus.hasDot(seerrStatus)
              ? seerrBadgeStyle(prefs)
              : null;
          final hasSeerrDot = seerrStyle == SeerrBadgeStyle.badge;
          final hasSeerrBanner = seerrStyle == SeerrBadgeStyle.banner;
          return MediaCard(
            title: season.name,
            subtitle: _progressText(season),
            titleColor: accentTitles ? AppColorScheme.accent : null,
            subtitleColor: accentTitles
                ? AppColorScheme.accentSecondary.withValues(alpha: 0.85)
                : null,
            imageUrl: _seasonImageUrl(season, isMobile: isMobile),
            width: cardWidth,
            aspectRatio: 2 / 3,
            // The card draws a banner itself, while its own dot would take the
            // watched corner, so the dot goes top left here.
            seerrStatus: hasSeerrBanner ? seerrStatus : null,
            overlayOccupiesTopLeft: hasSeerrDot,
            imageOverlays: [
              if (hasSeerrDot)
                Positioned(
                  top: 6,
                  left: 6,
                  child: SeerrStatusDot(status: seerrStatus, size: 18),
                ),
              // Top left, dropped below the Seerr dot or banner when there is one so
              // the two stack rather than overlap.
              Positioned(
                top: hasSeerrDot
                    ? 30
                    : (hasSeerrBanner ? kSeerrStatusBannerHeight : 0) + 6,
                left: 6,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimeSeasonAudioBadge(
                      seriesId: season.seriesId,
                      seasonId: season.id,
                      scale: 0.85,
                      padding: onSeasonTap == null
                          ? const EdgeInsets.only(bottom: 4)
                          : EdgeInsets.zero,
                    ),
                    // A Seerr-only season isn't in the library, so it has no labels.
                    if (onSeasonTap == null)
                      PosterBadges(itemId: season.id, scale: 0.85),
                  ],
                ),
              ),
              // The other corners, clear of the Seerr banner and the watched badge.
              if (onSeasonTap == null)
                Positioned.fill(
                  child: PosterBadgeCorners(
                    itemId: season.id,
                    scale: 0.85,
                    top: (hasSeerrBanner ? kSeerrStatusBannerHeight : 0) +
                        (season.isPlayed || (season.unplayedItemCount ?? 0) > 0
                            ? 34
                            : 6),
                  ),
                ),
            ],
            focusColor: focusColor,
            cardFocusExpansion: cardExpansion,
            suppressFocusGlow: edgeGlow,
            isPlayed: season.isPlayed,
            unplayedCount: season.unplayedItemCount,
            watchedBehavior: watchedBehavior,
            itemType: season.type,
            focusNode: index == 0 ? firstItemFocusNode : null,
            onKeyEvent: onItemKeyEvent == null
                ? null
                : (_, event) => onItemKeyEvent!(index, event),
            onTap: onSeasonTap != null
                ? () => onSeasonTap!(season.indexNumber ?? 0)
                : () => context.push(
                    Destinations.item(season.id, serverId: season.serverId),
                  ),
            onLongPress: onItemLongPress != null
                ? () => onItemLongPress!(season)
                : null,
          );
        },
      ),
    );
  }

  String? _seasonImageUrl(AggregatedItem season, {required bool isMobile}) {
    // A season only Seerr knows of has no server artwork, just its TMDB poster.
    if (season.serverId == 'seerr') {
      final path = season.rawData['PosterPath'] as String?;
      return path == null || path.isEmpty ? null : '$seerrPosterBase$path';
    }
    final desktopScale = _desktopUiScale(prefs: prefs);
    final primaryHeight = isMobile ? 300 : (400 * desktopScale).round();
    final secondaryWidth = isMobile ? 200 : (260 * desktopScale).round();

    String? primary(String? id, String? tag) {
      if (id == null || tag == null) return null;
      return imageApi.getPrimaryImageUrl(
        id,
        maxHeight: primaryHeight,
        tag: tag,
      );
    }

    String? thumb(String? id, String? tag) {
      if (id == null) return null;
      return imageApi.getThumbImageUrl(id, maxWidth: secondaryWidth, tag: tag);
    }

    String? backdrop(String? id, List<String> tags) {
      if (id == null || tags.isEmpty) return null;
      return imageApi.getBackdropImageUrl(
        id,
        maxWidth: secondaryWidth,
        index: 0,
        tag: tags.first,
      );
    }

    return primary(season.id, season.primaryImageTag) ??
        primary(season.seriesId, season.seriesPrimaryImageTag) ??
        primary(season.primaryImageItemId, season.primaryImageTagField) ??
        primary(
          season.parentPrimaryImageItemId,
          season.parentPrimaryImageTag,
        ) ??
        thumb(season.id, season.thumbImageTag) ??
        backdrop(season.id, season.backdropImageTags) ??
        thumb(season.seriesId, season.seriesThumbImageTag) ??
        thumb(season.parentThumbItemId, season.parentThumbImageTag) ??
        backdrop(season.parentBackdropItemId, season.parentBackdropImageTags);
  }

  String? _progressText(AggregatedItem season) {
    final total = season.childCount;
    final unplayed = season.unplayedItemCount;
    if (total == null) return null;
    if (unplayed == null || unplayed == 0) return '$total';
    final watched = total - unplayed;
    return '$watched / $total';
  }
}

class _EpisodesRow extends StatelessWidget {
  final List<AggregatedItem> episodes;
  final String currentEpisodeId;
  final ImageApi imageApi;
  final ScrollController? scrollController;
  final FocusNode? firstItemFocusNode;

  /// The card that takes [firstItemFocusNode], so the row is entered there.
  final int focusIndex;
  final KeyEventResult Function(int index, KeyEvent event)? onItemKeyEvent;
  final VoidCallback? onChanged;

  /// The season these episodes are listed under — see
  /// [DetailEpisodeCard.contextSeasonId].
  final String? contextSeasonId;

  const _EpisodesRow({
    required this.episodes,
    required this.currentEpisodeId,
    required this.imageApi,
    this.scrollController,
    this.firstItemFocusNode,
    this.focusIndex = 0,
    this.onItemKeyEvent,
    this.onChanged,
    this.contextSeasonId,
  });

  static const _compactCardWidth = 180.0;
  static const _cardWidth = 220.0;
  static const _compactGap = 8.0;
  static const _gap = 12.0;

  static double cardWidth({required bool isMobile}) =>
      isMobile ? _compactCardWidth : _cardWidth * _desktopUiScale();

  static double gap({required bool isMobile}) =>
      isMobile ? _compactGap : _gap * _desktopUiScale();

  /// One card and the gap after it, as [build] lays them out.
  static double strideFor(BuildContext context) {
    final isMobile = _isCompact(context);
    return cardWidth(isMobile: isMobile) + gap(isMobile: isMobile);
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = _isCompact(context);
    final desktopScale = _desktopUiScale();

    // The card is a fixed-height poster plus a single label line. The poster
    // tracks the desktop scale while the label tracks the text scaler, so size
    // the row from both. Folding the text scaler in keeps a larger system font
    // from overflowing the row and clipping the labels.
    final imageHeight = isMobile ? 100.0 : 124 * desktopScale;
    final labelStyle = Theme.of(context).textTheme.bodySmall;
    final labelLine = MediaQuery.textScalerOf(
      context,
    ).scale((labelStyle?.fontSize ?? 12) * (labelStyle?.height ?? 1.4));

    return SizedBox(
      height: _kDetailRowTopInset + imageHeight + 10 + labelLine + 6,
      child: ListView.separated(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        padding: const EdgeInsets.only(top: _kDetailRowTopInset),
        itemCount: episodes.length,
        separatorBuilder: (_, _) =>
            SizedBox(width: gap(isMobile: isMobile)),
        itemBuilder: (context, index) {
          final ep = episodes[index];
          final isCurrent = ep.id == currentEpisodeId;
          return _EpisodeListCard(
            episode: ep,
            isCurrent: isCurrent,
            imageApi: imageApi,
            isMobile: isMobile,
            focusNode: index == focusIndex.clamp(0, episodes.length - 1)
                ? firstItemFocusNode
                : null,
            onKeyEvent: onItemKeyEvent == null
                ? null
                : (event) => onItemKeyEvent!(index, event),
            onChanged: onChanged,
            contextSeasonId: contextSeasonId,
          );
        },
      ),
    );
  }
}

class _EpisodeListCard extends StatefulWidget {
  final AggregatedItem episode;
  final bool isCurrent;
  final ImageApi imageApi;
  final bool isMobile;
  final FocusNode? focusNode;
  final KeyEventResult Function(KeyEvent event)? onKeyEvent;
  final VoidCallback? onChanged;

  /// The season this card is listed under — see
  /// [DetailEpisodeCard.contextSeasonId].
  final String? contextSeasonId;

  const _EpisodeListCard({
    required this.episode,
    required this.isCurrent,
    required this.imageApi,
    required this.isMobile,
    this.focusNode,
    this.onKeyEvent,
    this.onChanged,
    this.contextSeasonId,
  });

  @override
  State<_EpisodeListCard> createState() => _EpisodeListCardState();
}

class _EpisodeListCardState extends State<_EpisodeListCard>
    with FocusStateMixin {
  final _selectKeyHandler = LongPressSelectKeyHandler();

  @override
  void dispose() {
    _selectKeyHandler.dispose();
    super.dispose();
  }

  void _handleLongPress() {
    showContextMenu(context, widget.episode, onChanged: widget.onChanged);
  }

  // The row only shows on an episode, so the one picked takes this page's place.
  void _open() {
    if (widget.isCurrent) {
      playItemOnScreen(context);
      return;
    }
    _openEpisodeDetails(
      context,
      widget.episode,
      contextSeasonId: widget.contextSeasonId,
      replacePage: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    final ep = widget.episode;
    final desktopScale = _desktopUiScale();
    final epNum = ep.indexNumber;
    final runtime = ep.runtime;
    final runtimeText = runtime != null
        ? (runtime.inHours > 0
              ? '${runtime.inHours}h ${runtime.inMinutes.remainder(60)}m'
              : '${runtime.inMinutes}m')
        : null;
    final prefs = GetIt.instance<UserPreferences>();
    final focusColor = Color(prefs.get(UserPreferences.focusColor).colorValue);
    final maxH = widget.isMobile ? 250 : (250 * desktopScale).round();
    final seriesThumbUrl = prefs.get(UserPreferences.detailUseSeriesThumbnails)
        ? resolveSeriesLandscapeThumbnailUrl(
            ep,
            widget.imageApi,
            maxWidth: landscapeWidthFor(maxH),
          )
        : null;

    final epImageUrl =
        seriesThumbUrl ??
        (ep.primaryImageTag != null
            ? widget.imageApi.getPrimaryImageUrl(
                ep.id,
                maxHeight: maxH,
                tag: ep.primaryImageTag,
              )
            : null);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setHovered(true),
      onExit: (_) => setHovered(false),
      child: Focus(
        focusNode: widget.focusNode,
        onFocusChange: (focused) => setFocused(focused),
        onKeyEvent: (_, event) {
          final customResult = widget.onKeyEvent?.call(event);
          if (customResult != null && customResult != KeyEventResult.ignored) {
            return customResult;
          }
          final handlerResult = _selectKeyHandler.handleKeyEvent(
            event,
            onTap: _open,
            onLongPress: _handleLongPress,
          );
          if (handlerResult != KeyEventResult.ignored) {
            return handlerResult;
          }
          return KeyEventResult.ignored;
        },
        child: GestureDetector(
          onTap: _open,
          onLongPress: _handleLongPress,
          onSecondaryTap: _handleLongPress,
          child: Container(
            width: _EpisodesRow.cardWidth(isMobile: widget.isMobile),
            decoration: BoxDecoration(borderRadius: AppRadius.circular(8)),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              fit: StackFit.passthrough,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: widget.isMobile ? 100 : 124 * desktopScale,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          if (epImageUrl != null)
                            OfflineAwareImage(
                              imageUrl: epImageUrl,
                              fit: BoxFit.cover,
                              errorWidget: (_, _, _) => Container(
                                color: Colors.white.withValues(alpha: 0.05),
                                child: const AdaptiveIcon(
                                  Icons.movie,
                                  color: Colors.white24,
                                  size: 32,
                                ),
                              ),
                            )
                          else
                            Container(
                              color: Colors.white.withValues(alpha: 0.05),
                              child: const AdaptiveIcon(
                                Icons.movie,
                                color: Colors.white24,
                                size: 32,
                              ),
                            ),
                          if ((ep.playedPercentage ?? 0) > 0)
                            _EpisodeProgressBar(
                              percentage: ep.playedPercentage!,
                            ),
                          if (ep.isPlayed && (ep.playedPercentage ?? 0) == 0)
                            const Positioned(
                              top: 6,
                              right: 6,
                              child: AdaptiveIcon(
                                Icons.check_circle,
                                color: Colors.green,
                                size: 18,
                              ),
                            ),
                          Positioned(
                            top: 6,
                            left: 6,
                            child: PosterBadges(itemId: ep.id, scale: 0.8),
                          ),
                          Positioned.fill(
                            child: PosterBadgeCorners(
                              itemId: ep.id,
                              scale: 0.8,
                              top: ep.isPlayed && (ep.playedPercentage ?? 0) == 0
                                  ? 30
                                  : 6,
                              bottom: (ep.playedPercentage ?? 0) > 0 ? 12 : 6,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(8, 6, 8, 4),
                      child: Row(
                        children: [
                          if (epNum != null)
                            Text(
                              'E$epNum',
                              style: Theme.of(context).textTheme.labelSmall
                                  ?.copyWith(
                                    color: AppColorScheme.onSurface.withValues(
                                      alpha: 0.85,
                                    ),
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          if (epNum != null) const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              ep.name,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    color: AppColorScheme.accentTitles
                                        ? AppColorScheme.accent
                                        : AppColorScheme.onSurface,
                                    fontWeight: FontWeight.w600,
                                  ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (runtimeText != null) ...[
                            const SizedBox(width: 4),
                            Text(
                              runtimeText,
                              style: Theme.of(context).textTheme.labelSmall
                                  ?.copyWith(
                                    color: AppColorScheme.onSurface.withValues(
                                      alpha: 0.8,
                                    ),
                                  ),
                            ),
                          ],
                          AnimeMarkerBadge(
                            seriesId: widget.episode.seriesId,
                            episodeId: widget.episode.id,
                            scale: 0.9,
                            padding: const EdgeInsets.only(left: 6),
                          ),
                          IncompleteRecordingBadge(
                            itemId: widget.episode.id,
                            height: 18,
                            padding: const EdgeInsets.only(left: 6),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                if (showFocusBorder || widget.isCurrent)
                  Positioned.fill(
                    child: IgnorePointer(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: AppRadius.circular(8),
                          border: showFocusBorder
                              ? Border.fromBorderSide(
                                  ThemeRegistry.active.borders.focusBorder
                                      .copyWith(
                                        color: focusColor,
                                        width: 1.5,
                                      ),
                                )
                              : Border.fromBorderSide(
                                  ThemeRegistry.active.borders.focusBorder
                                      .copyWith(
                                        color: AppColorScheme.edgeGlow
                                            ? AppColorScheme.accentSecondary
                                            : AppColorScheme.accent
                                                  .withValues(alpha: 0.7),
                                        width: 1.5,
                                      ),
                                ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// With [replacePage] the episode takes the current page's place, so Back
/// leaves the run of episodes in one press.
void _openEpisodeDetails(
  BuildContext context,
  AggregatedItem episode, {
  String? contextSeasonId,
  bool replacePage = false,
}) {
  final location = Destinations.item(
    episode.id,
    serverId: episode.serverId,
    seasonContext: seasonContextParam(
      contextSeasonId: contextSeasonId,
      episodeSeasonId: episode.seasonId,
    ),
  );
  replacePage ? context.pushReplacement(location) : context.push(location);
}

class DetailNextUpCard extends StatefulWidget {
  final AggregatedItem episode;
  final ImageApi imageApi;
  final FocusNode? focusNode;
  final KeyEventResult Function(KeyEvent event)? onKeyEvent;

  /// The season this card is listed under — see
  /// [DetailEpisodeCard.contextSeasonId].
  final String? contextSeasonId;

  /// See [DetailEpisodeCard.replacePage].
  final bool replacePage;

  const DetailNextUpCard({
    required this.episode,
    required this.imageApi,
    this.focusNode,
    this.onKeyEvent,
    this.contextSeasonId,
    this.replacePage = false,
  });

  @override
  State<DetailNextUpCard> createState() => DetailNextUpCardState();
}

class DetailNextUpCardState extends State<DetailNextUpCard>
    with FocusStateMixin {
  void _open() {
    _openEpisodeDetails(
      context,
      widget.episode,
      contextSeasonId: widget.contextSeasonId,
      replacePage: widget.replacePage,
    );
  }

  @override
  Widget build(BuildContext context) {
    final episode = widget.episode;
    final desktopScale = _desktopUiScale();
    final s = episode.parentIndexNumber;
    final e = episode.indexNumber;
    final label = s != null && e != null ? 'S$s:E$e' : null;
    final subtitle = [?label, episode.name].join(' - ');

    final isMobile = _isCompact(context);
    final prefs = GetIt.instance<UserPreferences>();
    final focusColor = Color(prefs.get(UserPreferences.focusColor).colorValue);
    final cardExpansion = prefs.get(UserPreferences.cardFocusExpansion);
    final maxH = isMobile ? 240 : (240 * desktopScale).round();
    final seriesThumbUrl = prefs.get(UserPreferences.detailUseSeriesThumbnails)
        ? resolveSeriesLandscapeThumbnailUrl(
            episode,
            widget.imageApi,
            maxWidth: landscapeWidthFor(maxH),
          )
        : null;

    final epThumbTag = episode.primaryImageTag;
    final epImageUrl =
        seriesThumbUrl ??
        (epThumbTag != null
            ? widget.imageApi.getPrimaryImageUrl(
                episode.id,
                maxHeight: maxH,
                tag: epThumbTag,
              )
            : null);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setHovered(true),
      onExit: (_) => setHovered(false),
      child: Focus(
        focusNode: widget.focusNode,
        onFocusChange: (focused) => setFocused(focused),
        onKeyEvent: (_, event) {
          final customResult = widget.onKeyEvent?.call(event);
          if (customResult != null && customResult != KeyEventResult.ignored) {
            return customResult;
          }
          if (isActivateKey(event)) {
            _open();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: GestureDetector(
          onTap: _open,
          child: AnimatedScale(
            scale: cardExpansion && showFocusBorder ? 1.02 : 1.0,
            duration: const Duration(milliseconds: 120),
            child: Container(
              height: isMobile ? 100.0 : 120.0 * desktopScale,
              decoration: BoxDecoration(
                color: AppColorScheme.outlinePanels
                    ? Colors.transparent
                    : Colors.white.withValues(alpha: 0.08),
                borderRadius: AppRadius.circular(8),
              ),
              clipBehavior: Clip.antiAlias,
              child: Stack(
                fit: StackFit.passthrough,
                children: [
                  Row(
                    children: [
                      SizedBox(
                        width: isMobile ? 178.0 : 213.0 * desktopScale,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            if (epImageUrl != null)
                              OfflineAwareImage(
                                imageUrl: epImageUrl,
                                fit: BoxFit.cover,
                                errorWidget: (_, _, _) =>
                                    const SizedBox.shrink(),
                              ),
                            if ((episode.playedPercentage ?? 0) > 0)
                              _EpisodeProgressBar(
                                percentage: episode.playedPercentage!,
                              ),
                            Positioned(
                              top: 6,
                              left: 6,
                              child: PosterBadges(itemId: episode.id, scale: 0.8),
                            ),
                            Positioned.fill(
                              child: PosterBadgeCorners(
                                itemId: episode.id,
                                scale: 0.8,
                                bottom: (episode.playedPercentage ?? 0) > 0 ? 12 : 6,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: isMobile ? 16 : 16 * desktopScale),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              subtitle,
                              style: Theme.of(context).textTheme.titleSmall
                                  ?.copyWith(
                                    color: AppColorScheme.accentTitles
                                        ? AppColorScheme.accent
                                        : AppColorScheme.onSurface,
                                    fontWeight: FontWeight.w600,
                                  ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            // The next episode is the one someone is about to start, so
                            // whether it is filler belongs here as much as in the list.
                            AnimeMarkerBadge(
                              seriesId: episode.seriesId,
                              episodeId: episode.id,
                              padding: const EdgeInsets.only(top: 4),
                            ),
                            if (_showsEpisodeOverview(episode, prefs)) ...[
                              const SizedBox(height: 4),
                              Text(
                                episode.overview!,
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(
                                      color: AppColorScheme.accentTitles
                                          ? AppColorScheme.accentSecondary
                                          : AppColorScheme.onSurface.withValues(
                                              alpha: 0.7,
                                            ),
                                    ),
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ],
                        ),
                      ),
                      SizedBox(width: isMobile ? 16 : 16 * desktopScale),
                      AdaptiveIcon(
                        Icons.play_circle_outline,
                        color: Colors.white54,
                        size: isMobile ? 40 : 40 * desktopScale,
                      ),
                      SizedBox(width: isMobile ? 16 : 16 * desktopScale),
                    ],
                  ),
                  if (showFocusBorder)
                    Positioned.fill(
                      child: IgnorePointer(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: AppRadius.circular(8),
                            border: Border.fromBorderSide(
                              ThemeRegistry.active.borders.focusBorder.copyWith(
                                color: focusColor,
                                width: 1.5,
                              ),
                            ),
                          ),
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
}

/// Numbers the episode without spelling out the word, which is what made long
/// titles unreadable on a phone. An episode with no title of its own still
/// gets the spelled out label, since a bare number says nothing on its own.
///
/// Public for the title tests. Every production caller lives in this file.
@visibleForTesting
String episodeCardTitle(BuildContext context, String name, int? number) {
  if (name.isEmpty) {
    return number == null
        ? ''
        : AppLocalizations.of(context).episodeLabel(number);
  }
  return number == null ? name : 'E$number: $name';
}

class DetailEpisodeCard extends StatefulWidget {
  final AggregatedItem episode;
  final ImageApi imageApi;
  final VoidCallback? onChanged;
  final FocusNode? focusNode;
  final FocusOnKeyEventCallback? onKeyEvent;

  /// The season this card is listed under, forwarded so an inlined special
  /// opens in the season the viewer is browsing instead of Specials.
  final String? contextSeasonId;

  final bool isActive;

  /// Set on an episode's own page, so the episode picked takes that page's place.
  final bool replacePage;

  /// The episode whose page this is, which plays rather than opens.
  final bool isOnScreen;

  const DetailEpisodeCard({
    required this.episode,
    required this.imageApi,
    this.onChanged,
    this.focusNode,
    this.onKeyEvent,
    this.contextSeasonId,
    this.isActive = false,
    this.replacePage = false,
    this.isOnScreen = false,
  });

  @override
  State<DetailEpisodeCard> createState() => DetailEpisodeCardState();
}

class DetailEpisodeCardState extends State<DetailEpisodeCard>
    with FocusStateMixin {
  final _selectKeyHandler = LongPressSelectKeyHandler();

  @override
  void dispose() {
    _selectKeyHandler.dispose();
    super.dispose();
  }

  void _handleLongPress() {
    showContextMenu(context, widget.episode, onChanged: widget.onChanged);
  }

  void _open() {
    if (widget.isOnScreen) {
      playItemOnScreen(context);
      return;
    }
    _openEpisodeDetails(
      context,
      widget.episode,
      contextSeasonId: widget.contextSeasonId,
      replacePage: widget.replacePage,
    );
  }

  @override
  Widget build(BuildContext context) {
    final episode = widget.episode;
    final desktopScale = _desktopUiScale();
    final epNum = episode.indexNumber;
    final runtime = episode.runtime;
    final runtimeText = runtime != null
        ? (runtime.inHours > 0
              ? '${runtime.inHours}h ${runtime.inMinutes.remainder(60)}m'
              : '${runtime.inMinutes}m')
        : null;

    final prefs = GetIt.instance<UserPreferences>();
    final focusColor = Color(prefs.get(UserPreferences.focusColor).colorValue);
    final cardExpansion = prefs.get(UserPreferences.cardFocusExpansion);
    final isMobile = _isCompact(context);
    final maxH = isMobile ? 220 : (220 * desktopScale).round();
    final seriesThumbUrl = prefs.get(UserPreferences.detailUseSeriesThumbnails)
        ? resolveSeriesLandscapeThumbnailUrl(
            episode,
            widget.imageApi,
            maxWidth: landscapeWidthFor(maxH),
          )
        : null;

    final epThumbTag = episode.primaryImageTag;
    final epImageUrl =
        seriesThumbUrl ??
        (epThumbTag != null
            ? widget.imageApi.getPrimaryImageUrl(
                episode.id,
                maxHeight: maxH,
                tag: epThumbTag,
              )
            : null);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setHovered(true),
      onExit: (_) => setHovered(false),
      child: Focus(
        focusNode: widget.focusNode,
        onFocusChange: (focused) => setFocused(focused),
        onKeyEvent: (node, event) {
          if (widget.onKeyEvent != null) {
            final res = widget.onKeyEvent!(node, event);
            if (res != KeyEventResult.ignored) return res;
          }
          final handlerResult = _selectKeyHandler.handleKeyEvent(
            event,
            onTap: _open,
            onLongPress: _handleLongPress,
          );
          if (handlerResult != KeyEventResult.ignored) {
            return handlerResult;
          }
          return KeyEventResult.ignored;
        },
        child: GestureDetector(
          onTap: _open,
          onLongPress: _handleLongPress,
          onSecondaryTap: _handleLongPress,
          child: AnimatedScale(
            scale: cardExpansion && showFocusBorder ? 1.02 : 1.0,
            duration: const Duration(milliseconds: 120),
            child: Container(
              height: isMobile ? 90.0 : 110.0 * desktopScale,
              decoration: BoxDecoration(
                color: AppColorScheme.outlinePanels
                    ? Colors.transparent
                    : Colors.white.withValues(alpha: 0.06),
                borderRadius: AppRadius.circular(8),
              ),
              clipBehavior: Clip.none,
              child: Stack(
                clipBehavior: Clip.none,
                fit: StackFit.passthrough,
                children: [
                  ClipRRect(
                    borderRadius: AppRadius.circular(8),
                    child: Row(
                      children: [
                        SizedBox(
                          width: isMobile ? 160.0 : 196.0 * desktopScale,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              if (epImageUrl != null)
                                OfflineAwareImage(
                                  imageUrl: epImageUrl,
                                  fit: BoxFit.cover,
                                  errorWidget: (_, _, _) => Container(
                                    color: Colors.white.withValues(alpha: 0.05),
                                    child: const AdaptiveIcon(
                                      Icons.movie,
                                      color: Colors.white24,
                                      size: 32,
                                    ),
                                  ),
                                ),
                              if ((episode.playedPercentage ?? 0) > 0)
                                _EpisodeProgressBar(
                                  percentage: episode.playedPercentage!,
                                ),
                              // Top left, opposite the played tick and above the progress
                              // bar. The anime pill draws only when the server picked this
                              // placement, and pads itself only when it does.
                              Positioned(
                                top: 6,
                                left: 6,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    AnimeMarkerBadge(
                                      seriesId: episode.seriesId,
                                      episodeId: episode.id,
                                      scale: 0.8,
                                      slot: AnimeMarkerPlacement.thumbnail,
                                      filled: true,
                                      padding: const EdgeInsets.only(bottom: 4),
                                    ),
                                    PosterBadges(itemId: episode.id, scale: 0.8),
                                  ],
                                ),
                              ),
                              Positioned.fill(
                                child: PosterBadgeCorners(
                                  itemId: episode.id,
                                  scale: 0.8,
                                  top: episode.isPlayed ? 30 : 6,
                                  bottom: (episode.playedPercentage ?? 0) > 0
                                      ? 12
                                      : 6,
                                ),
                              ),
                              if (episode.isPlayed)
                                Positioned(
                                  top: 6,
                                  right: 6,
                                  child: DecoratedBox(
                                    decoration: BoxDecoration(
                                      color: AppColorScheme.accent,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Padding(
                                      padding: EdgeInsets.all(3),
                                      child: AdaptiveIcon(
                                        Icons.check,
                                        color: Colors.white,
                                        size: 14,
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        SizedBox(width: isMobile ? 16 : 16 * desktopScale),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                episodeCardTitle(context, episode.name, epNum),
                                style: Theme.of(context).textTheme.titleSmall
                                    ?.copyWith(
                                      color: AppColorScheme.accentTitles
                                          ? AppColorScheme.accent
                                          : AppColorScheme.onSurface,
                                      fontWeight: FontWeight.w600,
                                    ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              if (runtimeText != null) ...[
                                const SizedBox(height: 2),
                                // A phone's card is a fixed height with no room for the
                                // Incomplete badge on a line of its own.
                                Row(
                                  children: [
                                    Flexible(
                                      // The runtime and the pills share a line, and the pills
                                      // wrap underneath it when the row runs out of room.
                                      child: AnimeMarkerBadge(
                                        seriesId: episode.seriesId,
                                        episodeId: episode.id,
                                        scale: desktopScale,
                                        slot: AnimeMarkerPlacement.beside,
                                        leading: Text(
                                          runtimeText,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(
                                                color: AppColorScheme.onSurface
                                                    .withValues(alpha: 0.8),
                                              ),
                                          maxLines: 1,
                                        ),
                                      ),
                                    ),
                                    IncompleteRecordingBadge(
                                      itemId: episode.id,
                                      height: 18,
                                      padding: const EdgeInsets.only(left: 6),
                                    ),
                                  ],
                                ),
                              ] else
                                IncompleteRecordingBadge(
                                  itemId: episode.id,
                                  height: 18,
                                  padding: const EdgeInsets.only(top: 4),
                                ),
                              AnimeMarkerBadge(
                                seriesId: episode.seriesId,
                                episodeId: episode.id,
                                scale: desktopScale,
                                slot: AnimeMarkerPlacement.below,
                                padding: const EdgeInsets.only(top: 4),
                              ),
                              if (_showsEpisodeOverview(episode, prefs)) ...[
                                const SizedBox(height: 4),
                                Text(
                                  episode.overview!,
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(
                                        color: AppColorScheme.accentTitles
                                            ? AppColorScheme.accentSecondary
                                            : AppColorScheme.onSurface
                                                  .withValues(alpha: 0.7),
                                      ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ],
                          ),
                        ),
                        SizedBox(width: isMobile ? 12 : 12 * desktopScale),
                      ],
                    ),
                  ),
                  if (showFocusBorder || widget.isActive)
                    Positioned.fill(
                      child: IgnorePointer(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: AppRadius.circular(8),
                            border: showFocusBorder
                                ? Border.fromBorderSide(
                                    ThemeRegistry.active.borders.focusBorder
                                        .copyWith(
                                          color: focusColor,
                                          width: 1.5,
                                        ),
                                  )
                                : Border.fromBorderSide(
                                    ThemeRegistry.active.borders.focusBorder
                                        .copyWith(
                                          color: AppColorScheme.edgeGlow
                                              ? AppColorScheme.accentSecondary
                                              : AppColorScheme.accent
                                                    .withValues(alpha: 0.7),
                                          width: 1.5,
                                        ),
                                  ),
                          ),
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
}

class PersonHeader extends StatelessWidget {
  final AggregatedItem item;
  final ImageApi imageApi;
  final bool showBirthplace;

  const PersonHeader({
    required this.item,
    required this.imageApi,
    this.showBirthplace = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isMobile = _isCompact(context);
    final safeTop = MediaQuery.of(context).padding.top;
    String? imageUrl;
    if (item.primaryImageTag != null && !item.id.startsWith('tmdb:')) {
      imageUrl = imageApi.getPrimaryImageUrl(
        item.id,
        maxHeight: 400,
        tag: item.primaryImageTag,
      );
    } else {
      final profilePath = item.rawData['ProfilePath'] as String?;
      if (profilePath != null && profilePath.isNotEmpty) {
        imageUrl = 'https://image.tmdb.org/t/p/w500$profilePath';
      }
    }

    final avatarRadius = isMobile ? 60.0 : 80.0;
    final avatar = CircleAvatar(
      radius: avatarRadius,
      backgroundColor: Colors.white.withValues(alpha: 0.1),
      backgroundImage: imageUrl != null
          ? offlineAwareImageProvider(imageUrl)
          : null,
      child: imageUrl == null
          ? AdaptiveIcon(
              Icons.person,
              color: Colors.white54,
              size: isMobile ? 48 : 64,
            )
          : null,
    );

    final info = Column(
      crossAxisAlignment: isMobile
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        if (!isMobile) const SizedBox(height: 16),
        Text(
          item.name,
          style:
              (isMobile
                      ? theme.textTheme.headlineSmall
                      : theme.textTheme.headlineLarge)
                  ?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    shadows: _textShadows,
                  ),
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
        ),
        const SizedBox(height: 8),
        PersonDates(item: item),
        if (showBirthplace && item.productionLocations.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              item.productionLocations.first,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: Colors.white.withValues(alpha: 0.7),
                shadows: _textShadows,
              ),
            ),
          ),
      ],
    );

    return Padding(
      padding: EdgeInsets.only(top: safeTop + (isMobile ? 60 : 80)),
      child: isMobile
          ? Column(children: [avatar, const SizedBox(height: 16), info])
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                avatar,
                const SizedBox(width: 32),
                Expanded(child: info),
              ],
            ),
    );
  }
}

class PersonDates extends StatelessWidget {
  final AggregatedItem item;

  const PersonDates({required this.item});

  @override
  Widget build(BuildContext context) {
    final birth = item.premiereDate;
    final death = item.endDate;
    if (birth == null && death == null) return const SizedBox.shrink();

    final parts = <String>[];
    if (birth != null) {
      parts.add(AppLocalizations.of(context).born(_formatDate(birth)));
    }
    if (death != null) {
      parts.add(AppLocalizations.of(context).died(_formatDate(death)));
    } else if (birth != null) {
      final age = _calculateAge(birth);
      if (age > 0) parts.add(AppLocalizations.of(context).age(age));
    }

    return Text(
      parts.join('  \u2022  '),
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
        color: Colors.white.withValues(alpha: 0.7),
        shadows: _textShadows,
      ),
    );
  }

  String _formatDate(DateTime date) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  int _calculateAge(DateTime birth) {
    final now = DateTime.now();
    var age = now.year - birth.year;
    if (now.month < birth.month ||
        (now.month == birth.month && now.day < birth.day)) {
      age--;
    }
    return age;
  }
}

class PersonDatesVertical extends StatelessWidget {
  final AggregatedItem item;

  const PersonDatesVertical({required this.item});

  @override
  Widget build(BuildContext context) {
    final birth = item.premiereDate;
    final death = item.endDate;
    if (birth == null && death == null) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context);
    final style = Theme.of(context).textTheme.bodyMedium?.copyWith(
      color: Colors.white.withValues(alpha: 0.7),
      shadows: _textShadows,
    );

    final lines = <String>[];
    if (birth != null) {
      lines.add(l10n.born(_formatDate(birth)));
    }
    if (death != null) {
      lines.add(l10n.died(_formatDate(death)));
    } else if (birth != null) {
      final age = _calculateAge(birth);
      if (age > 0) lines.add(l10n.age(age));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: lines
          .map(
            (line) => Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(line, style: style, textAlign: TextAlign.center),
            ),
          )
          .toList(),
    );
  }

  String _formatDate(DateTime date) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  int _calculateAge(DateTime birth) {
    final now = DateTime.now();
    var age = now.year - birth.year;
    if (now.month < birth.month ||
        (now.month == birth.month && now.day < birth.day)) {
      age--;
    }
    return age;
  }
}

class ExpandableBiography extends StatefulWidget {
  final String text;
  final FocusNode? toggleFocusNode;
  final FocusNode? upTarget;
  final VoidCallback? onArrowUp;
  final VoidCallback? onArrowDown;
  final VoidCallback? onArrowLeft;
  final VoidCallback? onArrowRight;
  final VoidCallback? onCollapse;
  final TextStyle? style;
  final TextAlign? textAlign;

  static DateTime? lastCollapseTime;

  const ExpandableBiography({
    required this.text,
    this.toggleFocusNode,
    this.upTarget,
    this.onArrowUp,
    this.onArrowDown,
    this.onArrowLeft,
    this.onArrowRight,
    this.onCollapse,
    this.style,
    this.textAlign,
  });

  @override
  State<ExpandableBiography> createState() => _ExpandableBiographyState();
}

class _ExpandableBiographyState extends State<ExpandableBiography> {
  bool _expanded = false;
  bool _focused = false;
  // Tracks the padding the toggle container puts around the text, so the
  // measurement runs against the width the text actually gets.
  static const double _contentHorizontalPadding = 12;
  final ScrollController _scrollbarController = ScrollController();

  @override
  void dispose() {
    _scrollbarController.dispose();
    super.dispose();
  }

  bool _handleUpWithoutToggle() {
    if (widget.onArrowUp != null) {
      widget.onArrowUp!();
      return true;
    }
    final upTarget = widget.upTarget;
    if (upTarget != null && upTarget.canRequestFocus) {
      upTarget.requestFocus();
      return true;
    }

    final navbarPosition = GetIt.instance<UserPreferences>().get(
      UserPreferences.navbarPosition,
    );
    if (navbarPosition != NavbarPosition.top) {
      return true;
    }

    final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
    if (focusNavbar != null) {
      final scrollable = Scrollable.maybeOf(context);
      if (scrollable != null) {
        _animateScrollToTop(scrollable.position);
      }
      focusNavbar();
      return true;
    }

    return false;
  }

  bool _textOverflows(BoxConstraints constraints, TextStyle? style) {
    final maxWidth = constraints.maxWidth.isFinite
        ? (constraints.maxWidth - (_contentHorizontalPadding * 2)).clamp(
            0.0,
            double.infinity,
          )
        : constraints.maxWidth;
    if (maxWidth <= 0) {
      return false;
    }
    final limit =
        (GetIt.instance<UserPreferences>()
                .get(UserPreferences.desktopUiScale)
                .scaleFactor >=
            1.2)
        ? 2
        : 4;
    final tp = TextPainter(
      text: TextSpan(text: widget.text, style: style),
      maxLines: limit,
      textDirection: TextDirection.ltr,
      // UI scaling arrives as a text scaler, so measuring without it reads
      // short at the larger sizes and the text ends up clipped with no way to
      // expand it.
      textScaler: MediaQuery.textScalerOf(context),
    )..layout(maxWidth: maxWidth);
    return tp.didExceedMaxLines;
  }

  bool _stepScrollDirect({required bool down}) {
    if (!_scrollbarController.hasClients) return false;
    final maxScroll = _scrollbarController.position.maxScrollExtent;
    final currentScroll = _scrollbarController.offset;
    if (down) {
      if (currentScroll < maxScroll) {
        _scrollbarController.animateTo(
          (currentScroll + 40.0).clamp(0.0, maxScroll),
          duration: const Duration(milliseconds: 80),
          curve: Curves.easeOut,
        );
        return true;
      }
    } else {
      if (currentScroll > 0.0) {
        _scrollbarController.animateTo(
          (currentScroll - 40.0).clamp(0.0, double.infinity),
          duration: const Duration(milliseconds: 80),
          curve: Curves.easeOut,
        );
        return true;
      }
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final style =
        widget.style ??
        Theme.of(context).textTheme.bodyLarge?.copyWith(
          color: Colors.white.withValues(alpha: 0.9),
          shadows: _textShadows,
          height: 1.5,
        );
    final l10n = AppLocalizations.of(context);
    final focusColor = Color(
      GetIt.instance<UserPreferences>()
          .get(UserPreferences.focusColor)
          .colorValue,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final overflows = _textOverflows(constraints, style);
        final canToggle = overflows;

        return Focus(
          focusNode: canToggle ? widget.toggleFocusNode : null,
          canRequestFocus: canToggle,
          skipTraversal: !canToggle,
          onFocusChange: (focused) {
            if (_focused != focused) {
              setState(() => _focused = focused);
            }
          },
          onKeyEvent: (_, event) {
            if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
              return KeyEventResult.ignored;
            }

            final isBackKey =
                event.logicalKey == LogicalKeyboardKey.escape ||
                event.logicalKey == LogicalKeyboardKey.goBack ||
                event.logicalKey == LogicalKeyboardKey.browserBack ||
                event.logicalKey == LogicalKeyboardKey.gameButtonB ||
                event.logicalKey == LogicalKeyboardKey.backspace;
            if (_expanded && isBackKey) {
              setState(() {
                _expanded = false;
              });
              ExpandableBiography.lastCollapseTime = DateTime.now();
              widget.onCollapse?.call();
              return KeyEventResult.handled;
            }

            if (event.logicalKey == LogicalKeyboardKey.arrowLeft) {
              if (widget.onArrowLeft != null) {
                widget.onArrowLeft!();
                return KeyEventResult.handled;
              }
              return KeyEventResult.handled;
            }

            if (event.logicalKey == LogicalKeyboardKey.arrowRight) {
              if (widget.onArrowRight != null) {
                widget.onArrowRight!();
                return KeyEventResult.handled;
              }
              return KeyEventResult.handled;
            }

            if (event.logicalKey == LogicalKeyboardKey.arrowUp &&
                (!canToggle || !_expanded)) {
              return _handleUpWithoutToggle()
                  ? KeyEventResult.handled
                  : KeyEventResult.ignored;
            }

            if (event.logicalKey == LogicalKeyboardKey.arrowDown &&
                (!canToggle || !_expanded)) {
              if (widget.onArrowDown != null) {
                widget.onArrowDown!();
                return KeyEventResult.handled;
              }
            }

            if (_expanded && event.logicalKey == LogicalKeyboardKey.arrowDown) {
              _stepScrollDirect(down: true);
              return KeyEventResult.handled;
            }
            if (_expanded && event.logicalKey == LogicalKeyboardKey.arrowUp) {
              _stepScrollDirect(down: false);
              return KeyEventResult.handled;
            }
            if (canToggle && isActivateKey(event)) {
              setState(() => _expanded = !_expanded);
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
          child: GestureDetector(
            onTap: canToggle
                ? () => setState(() => _expanded = !_expanded)
                : null,
            child: AnimatedSize(
              alignment: Alignment.topCenter,
              duration: const Duration(milliseconds: 150),
              curve: Curves.easeOut,
              child: Container(
                constraints: (canToggle && _expanded)
                    ? const BoxConstraints(maxHeight: 220.0)
                    : const BoxConstraints(),
                padding: canToggle ? const EdgeInsets.all(12) : EdgeInsets.zero,
                decoration: canToggle
                    ? BoxDecoration(
                        borderRadius: AppRadius.circular(12),
                        border: Border.all(
                          color: _focused
                              ? focusColor
                              : Colors.white.withValues(alpha: 0.08),
                          width: _focused ? 1.5 : 1.0,
                        ),
                        color: _focused
                            ? focusColor.withValues(alpha: 0.04)
                            : Colors.white.withValues(alpha: 0.02),
                      )
                    : const BoxDecoration(),
                child: _expanded
                    ? NotificationListener<ScrollNotification>(
                        onNotification: (notification) => true, // Stop bubbling
                        child: SingleChildScrollView(
                          controller: _scrollbarController,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.text,
                                style: style,
                                textAlign: widget.textAlign,
                              ),
                              if (canToggle) ...[
                                const SizedBox(height: 8),
                                Text(
                                  l10n.showLess,
                                  style: Theme.of(context).textTheme.bodySmall
                                      ?.copyWith(
                                        color: AppColorScheme.accent,
                                        fontWeight: FontWeight.w600,
                                      ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            widget.text,
                            style: style,
                            maxLines:
                                (GetIt.instance<UserPreferences>()
                                        .get(UserPreferences.desktopUiScale)
                                        .scaleFactor >=
                                    1.2)
                                ? 2
                                : 4,
                            overflow: TextOverflow.ellipsis,
                            textAlign: widget.textAlign,
                          ),
                          if (canToggle) ...[
                            const SizedBox(height: 8),
                            Text(
                              l10n.readMore,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    color: AppColorScheme.accent,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ],
                        ],
                      ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class FilmographyRow extends StatelessWidget {
  final List<AggregatedItem> items;
  final ImageApi imageApi;
  final UserPreferences prefs;
  final ScrollController? scrollController;
  final FocusNode? firstFocusNode;
  final KeyEventResult Function(int index, KeyEvent event)? onItemKeyEvent;
  final void Function(AggregatedItem item)? onItemLongPress;

  const FilmographyRow({
    required this.items,
    required this.imageApi,
    required this.prefs,
    this.scrollController,
    this.firstFocusNode,
    this.onItemKeyEvent,
    this.onItemLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final watchedBehavior = prefs.get(UserPreferences.watchedIndicatorBehavior);
    final cardExpansion = prefs.get(UserPreferences.cardFocusExpansion);
    final isMobile = _isCompact(context);
    final desktopScale = _desktopUiScale(prefs: prefs);

    // Aligned with the Home Screen's scaling logic:
    final platformScale = PlatformDetection.isTV
        ? 0.8 * desktopScale
        : desktopScale;
    final metadataScale = desktopScale;
    final posterSize = prefs.get(UserPreferences.posterSize).upToExtraLarge;
    final cardHeight = posterSize.portraitHeight.toDouble() * platformScale;

    // Check if the items are of type 'Episode' (landscape aspect ratio 16/9)
    final isEpisode = items.isNotEmpty && items.first.type == 'Episode';
    final cardAspectRatio = isEpisode ? 16 / 9 : 2 / 3;

    final cardWidth = isMobile
        ? (isEpisode ? 160.0 : 120.0)
        : cardHeight * cardAspectRatio;
    final rowHeight =
        _kDetailRowTopInset +
        (isMobile ? 240.0 : cardHeight + (56 * metadataScale));

    return SizedBox(
      height: rowHeight,
      child: ListView.separated(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        padding: const EdgeInsets.only(top: _kDetailRowTopInset),
        itemCount: items.length,
        separatorBuilder: (_, _) =>
            SizedBox(width: isMobile ? 8 : 12 * desktopScale),
        itemBuilder: (context, index) {
          final item = items[index];
          final year = item.productionYear;

          final String title;
          final String? subtitle;
          if (isEpisode) {
            final s = item.parentIndexNumber;
            final e = item.indexNumber;
            final episodeInfo = switch ((s, e)) {
              (final season?, final episode?) => 'S$season:E$episode',
              _ => null,
            };
            title = item.seriesName ?? item.name;
            subtitle = episodeInfo != null
                ? '$episodeInfo - ${item.name}'
                : item.name;
          } else {
            title = item.name;
            subtitle = item.personRole ?? year?.toString();
          }

          return MediaCard(
            posterBadgeItemId: item.id,
            title: title,
            subtitle: subtitle,
            imageUrl: item.primaryImageTag != null
                ? imageApi.getPrimaryImageUrl(
                    item.id,
                    maxHeight: isMobile ? 300 : (400 * desktopScale).round(),
                    tag: item.primaryImageTag,
                  )
                : null,
            width: cardWidth,
            aspectRatio: cardAspectRatio,
            focusColor: Color(prefs.get(UserPreferences.focusColor).colorValue),
            cardFocusExpansion: cardExpansion,
            isFavorite: item.isFavorite,
            isPlayed: item.isPlayed,
            playedPercentage: item.playedPercentage,
            watchedBehavior: watchedBehavior,
            itemType: item.type,
            focusNode: index == 0 ? firstFocusNode : null,
            onKeyEvent: onItemKeyEvent == null
                ? null
                : (_, event) => onItemKeyEvent!(index, event),
            onLongPress: onItemLongPress != null
                ? () => onItemLongPress!(item)
                : null,
            onTap: () => context.push(
              Destinations.item(item.id, serverId: item.serverId),
            ),
          );
        },
      ),
    );
  }
}

class SeerrAppearancesRow extends StatelessWidget {
  final List<SeerrDiscoverItem> items;
  final UserPreferences prefs;
  final ScrollController? scrollController;
  final FocusNode? firstFocusNode;
  final KeyEventResult Function(int index, KeyEvent event)? onItemKeyEvent;

  /// Sizes the posters to match a row beside it rather than the Home poster
  /// size.
  final double? customCardWidth;

  const SeerrAppearancesRow({
    required this.items,
    required this.prefs,
    this.scrollController,
    this.firstFocusNode,
    this.onItemKeyEvent,
    this.customCardWidth,
  });

  @override
  Widget build(BuildContext context) {
    final cardExpansion = prefs.get(UserPreferences.cardFocusExpansion);
    final isMobile = _isCompact(context);
    final desktopScale = _desktopUiScale(prefs: prefs);

    // Aligned with the Home Screen's scaling logic:
    final platformScale = PlatformDetection.isTV
        ? 0.8 * desktopScale
        : desktopScale;
    final metadataScale = desktopScale;
    final posterSize = prefs.get(UserPreferences.posterSize).upToExtraLarge;
    final custom = customCardWidth;
    final cardHeight = custom != null
        ? custom * 1.5
        : posterSize.portraitHeight.toDouble() * platformScale;

    final cardWidth = custom ?? (isMobile ? 120.0 : cardHeight * (2 / 3));
    final rowHeight =
        _kDetailRowTopInset +
        (isMobile ? 240.0 : cardHeight + (56 * metadataScale));
    final focusColor = Color(prefs.get(UserPreferences.focusColor).colorValue);
    final suppressFocusGlow = ThemeRegistry.active.borders.focusGlow.isNotEmpty;
    final baseGap = isMobile ? 8.0 : 12 * desktopScale;
    final separatorWidth = cardExpansion && !isMobile
        ? MediaCard.focusGap(cardWidth, minimum: baseGap)
        : baseGap;

    return SizedBox(
      height: rowHeight,
      child: ListView.separated(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        padding: const EdgeInsets.only(top: _kDetailRowTopInset),
        itemCount: items.length,
        separatorBuilder: (_, _) => SizedBox(width: separatorWidth),
        itemBuilder: (context, index) {
          final item = items[index];

          return MediaCard(
            title: item.displayTitle,
            subtitle: item.character,
            imageUrl: item.posterPath != null
                ? seerrImageUrl(seerrPosterBase, item.posterPath!)
                : null,
            width: cardWidth,
            aspectRatio: 2 / 3,
            focusColor: focusColor,
            cardFocusExpansion: cardExpansion,
            suppressFocusGlow: suppressFocusGlow,
            seerrMediaType: item.mediaType,
            seerrStatus: item.mediaInfo?.status,
            focusNode: index == 0 ? firstFocusNode : null,
            onKeyEvent: onItemKeyEvent == null
                ? null
                : (_, event) => onItemKeyEvent!(index, event),
            onTap: () {
              final mediaType = item.mediaType ?? 'movie';
              context.push(
                Destinations.seerrMedia(
                  item.id.toString(),
                  mediaType: mediaType,
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class SeerrCrewCreditsRow extends StatelessWidget {
  final List<SeerrDiscoverItem> items;
  final UserPreferences prefs;
  final ScrollController? scrollController;
  final FocusNode? firstFocusNode;
  final KeyEventResult Function(int index, KeyEvent event)? onItemKeyEvent;

  const SeerrCrewCreditsRow({
    required this.items,
    required this.prefs,
    this.scrollController,
    this.firstFocusNode,
    this.onItemKeyEvent,
  });

  @override
  Widget build(BuildContext context) {
    final cardExpansion = prefs.get(UserPreferences.cardFocusExpansion);
    final isMobile = _isCompact(context);
    final desktopScale = _desktopUiScale(prefs: prefs);

    final platformScale = PlatformDetection.isTV
        ? 0.8 * desktopScale
        : desktopScale;
    final metadataScale = desktopScale;
    final posterSize = prefs.get(UserPreferences.posterSize).upToExtraLarge;
    final cardHeight = posterSize.portraitHeight.toDouble() * platformScale;

    final cardWidth = isMobile ? 120.0 : cardHeight * (2 / 3);
    final rowHeight =
        _kDetailRowTopInset +
        (isMobile ? 240.0 : cardHeight + (56 * metadataScale));
    final focusColor = Color(prefs.get(UserPreferences.focusColor).colorValue);
    final suppressFocusGlow = ThemeRegistry.active.borders.focusGlow.isNotEmpty;

    return SizedBox(
      height: rowHeight,
      child: ListView.separated(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        padding: const EdgeInsets.only(top: _kDetailRowTopInset),
        itemCount: items.length,
        separatorBuilder: (_, _) =>
            SizedBox(width: isMobile ? 8 : 12 * desktopScale),
        itemBuilder: (context, index) {
          final item = items[index];

          return MediaCard(
            title: item.displayTitle,
            subtitle: item.job ?? item.department,
            imageUrl: item.posterPath != null
                ? 'https://image.tmdb.org/t/p/w342${item.posterPath}'
                : null,
            width: cardWidth,
            aspectRatio: 2 / 3,
            focusColor: focusColor,
            cardFocusExpansion: cardExpansion,
            suppressFocusGlow: suppressFocusGlow,
            seerrMediaType: item.mediaType,
            seerrStatus: item.mediaInfo?.status,
            focusNode: index == 0 ? firstFocusNode : null,
            onKeyEvent: onItemKeyEvent == null
                ? null
                : (_, event) => onItemKeyEvent!(index, event),
            onTap: () {
              final mediaType = item.mediaType ?? 'movie';
              context.push(
                Destinations.seerrMedia(
                  item.id.toString(),
                  mediaType: mediaType,
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _ArtistHeader extends StatelessWidget {
  final AggregatedItem item;
  final ImageApi imageApi;

  const _ArtistHeader({required this.item, required this.imageApi});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isMobile = _isCompact(context);
    final safeTop = MediaQuery.of(context).padding.top;
    String? imageUrl;
    if (item.primaryImageTag != null) {
      imageUrl = imageApi.getPrimaryImageUrl(
        item.id,
        maxHeight: 400,
        tag: item.primaryImageTag,
      );
    }

    final avatarRadius = isMobile ? 60.0 : 80.0;
    final avatar = CircleAvatar(
      radius: avatarRadius,
      backgroundColor: Colors.white.withValues(alpha: 0.1),
      backgroundImage: imageUrl != null
          ? offlineAwareImageProvider(imageUrl)
          : null,
      child: imageUrl == null
          ? AdaptiveIcon(
              Icons.music_note,
              color: Colors.white54,
              size: isMobile ? 48 : 64,
            )
          : null,
    );

    final info = Column(
      crossAxisAlignment: isMobile
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        if (!isMobile) const SizedBox(height: 16),
        Text(
          item.name,
          style:
              (isMobile
                      ? theme.textTheme.headlineSmall
                      : theme.textTheme.headlineLarge)
                  ?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    shadows: _textShadows,
                  ),
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
        ),
        if (item.genres.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(
            item.genres.join(' \u2022 '),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.7),
              shadows: _textShadows,
            ),
          ),
        ],
      ],
    );

    return Padding(
      padding: EdgeInsets.only(top: safeTop + (isMobile ? 60 : 80)),
      child: isMobile
          ? Column(children: [avatar, const SizedBox(height: 16), info])
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                avatar,
                const SizedBox(width: 32),
                Expanded(child: info),
              ],
            ),
    );
  }
}

class _AlbumHeader extends StatelessWidget {
  final AggregatedItem item;
  final ImageApi imageApi;
  final bool isAudiobook;
  final VoidCallback? onRenameRequested;

  const _AlbumHeader({
    required this.item,
    required this.imageApi,
    this.isAudiobook = false,
    this.onRenameRequested,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isMobile = _isCompact(context);
    final safeTop = MediaQuery.of(context).padding.top;
    final desktopScale = _desktopUiScale();
    final albumSize = isMobile ? 150.0 : 200.0 * desktopScale;

    final albumArt = ClipRRect(
      borderRadius: AppRadius.circular(8),
      child: item.primaryImageTag != null
          ? OfflineAwareImage(
              imageUrl: imageApi.getPrimaryImageUrl(
                item.id,
                maxHeight: 400,
                tag: item.primaryImageTag,
              ),
              width: albumSize,
              height: albumSize,
              fit: BoxFit.cover,
              errorWidget: (_, _, _) => _albumPlaceholder(albumSize),
            )
          : _albumPlaceholder(albumSize),
    );

    final info = Column(
      crossAxisAlignment: isMobile
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        if (!isMobile) const SizedBox(height: 16),
        GestureDetector(
          onTap: onRenameRequested,
          child: Text(
            item.name,
            style:
                (isMobile
                        ? theme.textTheme.headlineSmall
                        : theme.textTheme.headlineLarge)
                    ?.copyWith(
                      color: onRenameRequested != null
                          ? AppColorScheme.accent
                          : Colors.white,
                      fontWeight: FontWeight.bold,
                      shadows: _textShadows,
                    ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: isMobile ? TextAlign.center : TextAlign.start,
          ),
        ),
        if (item.albumArtist != null) ...[
          const SizedBox(height: 4),
          GestureDetector(
            onTap: () {
              final artistId = item.albumArtists.isNotEmpty
                  ? item.albumArtists.first['Id']?.toString()
                  : null;
              if (artistId != null) {
                context.push(
                  Destinations.item(artistId, serverId: item.serverId),
                );
              }
            },
            child: Text(
              item.albumArtist!,
              style: theme.textTheme.titleMedium?.copyWith(
                color: AppColorScheme.accent,
                shadows: _textShadows,
              ),
            ),
          ),
        ],
        const SizedBox(height: 8),
        _AlbumMeta(item: item, isAudiobook: isAudiobook),
      ],
    );

    return Padding(
      padding: EdgeInsets.only(top: safeTop + (isMobile ? 60 : 80)),
      child: isMobile
          ? Column(children: [albumArt, const SizedBox(height: 16), info])
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                albumArt,
                const SizedBox(width: 32),
                Expanded(child: info),
              ],
            ),
    );
  }

  Widget _albumPlaceholder(double size) {
    return Container(
      width: size,
      height: size,
      color: Colors.white.withValues(alpha: 0.1),
      child: const AdaptiveIcon(Icons.album, color: Colors.white24, size: 64),
    );
  }
}

class _AlbumMeta extends StatelessWidget {
  final AggregatedItem item;
  final bool isAudiobook;

  const _AlbumMeta({required this.item, this.isAudiobook = false});

  @override
  Widget build(BuildContext context) {
    final parts = <String>[];
    if (item.productionYear != null) parts.add(item.productionYear.toString());
    final songCount = item.childCount ?? item.recursiveItemCount;
    if (songCount != null) {
      parts.add(
        isAudiobook
            ? AppLocalizations.of(context).chapterCount(songCount)
            : AppLocalizations.of(context).trackCount(songCount),
      );
    }
    if (item.genres.isNotEmpty) {
      final genresList = item.type == 'Playlist'
          ? item.genres
          : item.genres.take(2);
      parts.add(genresList.join(', '));
    }
    if (parts.isEmpty) return const SizedBox.shrink();
    return Text(
      parts.join(' \u2022 '),
      style: Theme.of(context).textTheme.bodySmall?.copyWith(
        color: Colors.white.withValues(alpha: 0.7),
        shadows: _textShadows,
      ),
    );
  }
}

class _AlbumActions extends StatelessWidget {
  final AggregatedItem item;
  final List<AggregatedItem> tracks;
  final FocusNode? playFocusNode;
  final bool autofocusPlay;
  final VoidCallback? onPlayDown;
  final bool showAddToPlaylist;
  final VoidCallback? onDownloadAll;
  final VoidCallback? onDeleteDownloaded;
  final VoidCallback? onDeletePlaylist;

  const _AlbumActions({
    required this.item,
    required this.tracks,
    this.playFocusNode,
    this.autofocusPlay = false,
    this.onPlayDown,
    this.showAddToPlaylist = true,
    this.onDownloadAll,
    this.onDeleteDownloaded,
    this.onDeletePlaylist,
  });

  void _playAndOpen(
    BuildContext context,
    PlaybackManager manager,
    List<AggregatedItem> queue,
  ) {
    final isAudioQueue = queue.every(_isAudioItem);
    unawaited(() async {
      try {
        await launchPlayerWhilePreparing(
          context,
          manager: manager,
          destination: isAudioQueue
              ? Destinations.audioPlayer
              : Destinations.videoPlayer,
          startPlayback: (launchSession) async {
            await runPlaybackStart(
              launchSession,
              () => manager.playItems(queue),
            );
            return true;
          },
        );
      } catch (_) {
        return;
      }
    }());
  }

  bool _isAudioItem(AggregatedItem item) {
    final mediaType = item.rawData['MediaType'] as String?;
    return item.type == 'Audio' ||
        item.type == 'AudioBook' ||
        mediaType == 'Audio';
  }

  @override
  Widget build(BuildContext context) {
    final manager = GetIt.instance<PlaybackManager>();
    final offlineRepo = GetIt.instance<OfflineRepository>();
    final trackIds = tracks.map((track) => track.id).toSet();
    if (trackIds.isEmpty) {
      return _buildActions(context, manager, false);
    }

    return StreamBuilder<List<DownloadedItem>>(
      stream: offlineRepo.watchItems(),
      builder: (context, snapshot) {
        final hasDownloadedTracks =
            snapshot.data?.any(
              (row) =>
                  row.downloadStatus == 2 &&
                  row.localFilePath != null &&
                  trackIds.contains(row.itemId),
            ) ??
            false;
        return _buildActions(context, manager, hasDownloadedTracks);
      },
    );
  }

  Widget _buildActions(
    BuildContext context,
    PlaybackManager manager,
    bool hasDownloadedTracks,
  ) {
    final l10n = AppLocalizations.of(context);
    final hasPlay = tracks.isNotEmpty;
    final rawButtons = <_DetailActionButton>[
      if (hasPlay) ...[
        _DetailActionButton(
          label: l10n.play,
          icon: Icons.play_arrow,
          focusNode: playFocusNode,
          autofocus: autofocusPlay,
          onArrowDown: onPlayDown,
          onPressed: () {
            if (tracks.isEmpty) return;
            _playAndOpen(context, manager, tracks);
          },
        ),
        if (tracks.length > 1)
          _DetailActionButton(
            label: l10n.shuffle,
            icon: Icons.shuffle,
            onArrowDown: onPlayDown,
            onPressed: () {
              if (tracks.isEmpty) return;
              final shuffled = List<AggregatedItem>.from(tracks)..shuffle();
              _playAndOpen(context, manager, shuffled);
            },
          ),
      ],
      if (onDownloadAll != null && hasPlay)
        _DetailActionButton(
          label: l10n.download,
          icon: Icons.download_for_offline,
          onArrowDown: onPlayDown,
          onPressed: onDownloadAll!,
        ),
      if (onDeleteDownloaded != null && hasDownloadedTracks)
        _DetailActionButton(
          label: l10n.deleteDownloaded,
          icon: Icons.delete_sweep,
          onArrowDown: onPlayDown,
          onPressed: onDeleteDownloaded!,
        ),
      if (onDeletePlaylist != null)
        _DetailActionButton(
          label: l10n.delete,
          icon: Icons.delete_outline,
          onArrowDown: onPlayDown,
          onPressed: onDeletePlaylist!,
        ),
      if (showAddToPlaylist)
        _DetailActionButton(
          label: l10n.playlist,
          icon: Icons.playlist_add,
          onArrowDown: onPlayDown,
          onPressed: () => AddToPlaylistDialog.show(
            context,
            itemIds: [item.id],
            serverId: item.serverId,
          ),
        ),
    ];

    if (!hasPlay && rawButtons.isNotEmpty) {
      final first = rawButtons.first;
      rawButtons[0] = _DetailActionButton(
        label: first.label,
        icon: first.icon,
        iconBuilder: first.iconBuilder,
        onPressed: first.onPressed,
        onLongPress: first.onLongPress,
        onFocused: first.onFocused,
        onArrowUp: first.onArrowUp,
        onArrowDown: first.onArrowDown,
        onArrowLeft: first.onArrowLeft,
        onArrowRight: first.onArrowRight,
        isActive: first.isActive,
        activeColor: first.activeColor,
        neonAccentColor: first.neonAccentColor,
        focusNode: playFocusNode,
        autofocus: autofocusPlay,
        suppressAutoScrollToTop: first.suppressAutoScrollToTop,
      );
    }

    final processedButtons = <Widget>[];
    for (var i = 0; i < rawButtons.length; i++) {
      final btn = rawButtons[i];
      processedButtons.add(
        _DetailActionButton(
          label: btn.label,
          icon: btn.icon,
          onPressed: btn.onPressed,
          onLongPress: btn.onLongPress,
          onFocused: btn.onFocused,
          onArrowUp: () {},
          onArrowDown: btn.onArrowDown,
          onArrowLeft: i == 0 ? () {} : btn.onArrowLeft,
          onArrowRight: i == rawButtons.length - 1 ? () {} : btn.onArrowRight,
          isActive: btn.isActive,
          activeColor: btn.activeColor,
          neonAccentColor: btn.neonAccentColor,
          focusNode: btn.focusNode,
          autofocus: btn.autofocus,
          suppressAutoScrollToTop: btn.suppressAutoScrollToTop,
        ),
      );
    }

    return Center(
      child: Wrap(
        spacing: 8,
        runSpacing: 12,
        alignment: WrapAlignment.center,
        children: processedButtons,
      ),
    );
  }
}

class _AlbumsRow extends StatelessWidget {
  final List<AggregatedItem> albums;
  final ImageApi imageApi;
  final UserPreferences prefs;
  final ScrollController? scrollController;
  final FocusNode? firstItemFocusNode;
  final KeyEventResult Function(int index, KeyEvent event)? onItemKeyEvent;
  final void Function(AggregatedItem item)? onItemLongPress;

  const _AlbumsRow({
    required this.albums,
    required this.imageApi,
    required this.prefs,
    this.scrollController,
    this.firstItemFocusNode,
    this.onItemKeyEvent,
    this.onItemLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final watchedBehavior = prefs.get(UserPreferences.watchedIndicatorBehavior);
    final cardExpansion = prefs.get(UserPreferences.cardFocusExpansion);
    final isMobile = _isCompact(context);
    final desktopScale = _desktopUiScale(prefs: prefs);
    final cardWidth = isMobile ? 120.0 : 150.0 * desktopScale;

    return SizedBox(
      height: _kDetailRowTopInset + (isMobile ? 180 : 220 * desktopScale),
      child: ListView.separated(
        controller: scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        padding: const EdgeInsets.only(top: _kDetailRowTopInset),
        itemCount: albums.length,
        separatorBuilder: (_, _) =>
            SizedBox(width: isMobile ? 8 : 12 * desktopScale),
        itemBuilder: (context, index) {
          final album = albums[index];
          return MediaCard(
            title: album.name,
            subtitle: album.productionYear?.toString(),
            imageUrl: album.primaryImageTag != null
                ? imageApi.getPrimaryImageUrl(
                    album.id,
                    maxHeight: isMobile ? 240 : (300 * desktopScale).round(),
                    tag: album.primaryImageTag,
                  )
                : null,
            width: cardWidth,
            aspectRatio: 1.0,
            focusColor: Color(prefs.get(UserPreferences.focusColor).colorValue),
            cardFocusExpansion: cardExpansion,
            watchedBehavior: watchedBehavior,
            itemType: album.type,
            focusNode: index == 0 ? firstItemFocusNode : null,
            onKeyEvent: onItemKeyEvent == null
                ? null
                : (_, event) => onItemKeyEvent!(index, event),
            onLongPress: onItemLongPress != null
                ? () => onItemLongPress!(album)
                : null,
            onTap: () => context.push(
              Destinations.item(album.id, serverId: album.serverId),
            ),
          );
        },
      ),
    );
  }
}

class DetailTrackList extends StatelessWidget {
  final List<AggregatedItem> tracks;
  final FocusNode Function(String) getFocusNode;
  final VoidCallback? onFirstTrackUp;
  final ValueChanged<AggregatedItem>? onTrackFocused;
  final bool isAudiobook;
  final bool groupByDisc;
  final ValueChanged<int> onPlayTrack;
  final bool reorderable;
  final ReorderCallback? onReorder;
  final ValueChanged<AggregatedItem>? onRemoveFromPlaylist;
  final ValueChanged<int>? onMoveUp;
  final ValueChanged<int>? onMoveDown;
  final bool isPlaylist;
  final bool showAlbum;
  final ImageApi? imageApi;

  const DetailTrackList({
    required this.tracks,
    required this.getFocusNode,
    this.onFirstTrackUp,
    this.onTrackFocused,
    this.isAudiobook = false,
    this.groupByDisc = false,
    required this.onPlayTrack,
    this.reorderable = false,
    this.onReorder,
    this.onRemoveFromPlaylist,
    this.onMoveUp,
    this.onMoveDown,
    this.isPlaylist = false,
    this.showAlbum = false,
    this.imageApi,
  });

  @override
  Widget build(BuildContext context) {
    if (!PlatformDetection.isTV && reorderable && onReorder != null) {
      return ReorderableListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        buildDefaultDragHandles: false,
        itemCount: tracks.length,
        onReorder: onReorder!,
        itemBuilder: (context, index) {
          final track = tracks[index];
          final playlistItemId = track.rawData['PlaylistItemId']?.toString();
          final keyId = (playlistItemId != null && playlistItemId.isNotEmpty)
              ? '${playlistItemId}_$index'
              : '${track.id}_$index';
          final focusId = (playlistItemId != null && playlistItemId.isNotEmpty)
              ? playlistItemId
              : track.id;
          return TrackTile(
            key: ValueKey('playlist-track-$keyId'),
            track: track,
            focusNode: getFocusNode(focusId),
            onArrowUp: index == 0 ? onFirstTrackUp : null,
            onFocused: onTrackFocused == null
                ? null
                : () => onTrackFocused!(track),
            index: index + 1,
            totalCount: tracks.length,
            currentIndex: index,
            reorderable: true,
            reorderIndex: index,
            onTap: () => onPlayTrack(index),
            onRemoveFromPlaylist: onRemoveFromPlaylist,
            onMoveUp: onMoveUp,
            onMoveDown: onMoveDown,
            isAudiobook: isAudiobook,
            isPlaylist: isPlaylist,
            showAlbum: showAlbum,
            imageApi: imageApi,
          );
        },
      );
    }

    final hasMultipleDiscs =
        groupByDisc &&
        tracks.map((track) => track.parentIndexNumber ?? 1).toSet().length > 1;
    final l10n = hasMultipleDiscs ? AppLocalizations.of(context) : null;
    final children = <Widget>[];
    int? previousDiscNumber;

    for (var index = 0; index < tracks.length; index++) {
      final track = tracks[index];
      final discNumber = track.parentIndexNumber ?? 1;

      if (hasMultipleDiscs && discNumber != previousDiscNumber) {
        children.add(
          Padding(
            padding: EdgeInsets.fromLTRB(4, index == 0 ? 0 : 16, 4, 8),
            child: Text(
              l10n!.discNumber(discNumber),
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: Colors.white.withValues(alpha: 0.85),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        );
      }

      final playlistItemId = track.rawData['PlaylistItemId']?.toString();
      final keyId = (playlistItemId != null && playlistItemId.isNotEmpty)
          ? '${playlistItemId}_$index'
          : '${track.id}_$index';
      final focusId = (playlistItemId != null && playlistItemId.isNotEmpty)
          ? playlistItemId
          : track.id;

      children.add(
        TrackTile(
          key: ValueKey('playlist-track-$keyId'),
          track: track,
          focusNode: getFocusNode(focusId),
          onArrowUp: index == 0 ? onFirstTrackUp : null,
          onFocused: onTrackFocused == null
              ? null
              : () => onTrackFocused!(track),
          index: index + 1,
          totalCount: tracks.length,
          currentIndex: index,
          reorderable: reorderable,
          reorderIndex: index,
          onTap: () => onPlayTrack(index),
          onRemoveFromPlaylist: onRemoveFromPlaylist,
          onMoveUp: onMoveUp,
          onMoveDown: onMoveDown,
          isAudiobook: isAudiobook,
          isPlaylist: isPlaylist,
          showAlbum: showAlbum,
          imageApi: imageApi,
        ),
      );

      previousDiscNumber = discNumber;
    }

    return Column(children: children);
  }
}

class TrackTile extends StatefulWidget {
  final AggregatedItem track;
  final FocusNode? focusNode;
  final VoidCallback? onFocused;
  final VoidCallback? onArrowUp;
  final bool isAudiobook;
  final bool isPlaylist;
  final bool showAlbum;
  final ImageApi? imageApi;
  final int index;
  final int currentIndex;
  final int totalCount;
  final bool reorderable;
  final int reorderIndex;
  final VoidCallback onTap;
  final ValueChanged<AggregatedItem>? onRemoveFromPlaylist;
  final ValueChanged<int>? onMoveUp;
  final ValueChanged<int>? onMoveDown;

  const TrackTile({
    super.key,
    required this.track,
    this.focusNode,
    this.onFocused,
    this.onArrowUp,
    this.isAudiobook = false,
    this.isPlaylist = false,
    this.showAlbum = false,
    this.imageApi,
    required this.index,
    required this.currentIndex,
    required this.totalCount,
    required this.reorderable,
    required this.reorderIndex,
    required this.onTap,
    this.onRemoveFromPlaylist,
    this.onMoveUp,
    this.onMoveDown,
  });

  @override
  State<TrackTile> createState() => _TrackTileState();
}

class _TrackTileState extends State<TrackTile> with FocusStateMixin {
  final _selectKeyHandler = LongPressSelectKeyHandler();

  void _keepTrackVisible() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 180),
        alignment: 0.5,
        curve: Curves.easeOut,
      );
    });
  }

  @override
  void dispose() {
    _selectKeyHandler.dispose();
    super.dispose();
  }

  KeyEventResult _handleTvKeys(KeyEvent event) {
    final key = event.logicalKey;

    if (key.isUpKey && event.isActionable && widget.onArrowUp != null) {
      widget.onArrowUp!.call();
      return KeyEventResult.handled;
    }

    if (widget.reorderable && event.isActionable) {
      if (key.isLeftKey) {
        if (widget.onMoveUp != null && widget.currentIndex > 0) {
          widget.onMoveUp!(widget.currentIndex);
          _keepTrackVisible();
        }
        return KeyEventResult.handled;
      }
      if (key.isRightKey) {
        if (widget.onMoveDown != null &&
            widget.currentIndex < widget.totalCount - 1) {
          widget.onMoveDown!(widget.currentIndex);
          _keepTrackVisible();
        }
        return KeyEventResult.handled;
      }
    }

    return _selectKeyHandler.handleKeyEvent(
      event,
      onTap: widget.onTap,
      onLongPress: () => _showTrackActions(context),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final runtime = widget.track.runtime;
    final isAudio = widget.track.type == 'Audio';
    final runtimeText = runtime != null
        ? (isAudio
              ? '${runtime.inMinutes}:${(runtime.inSeconds % 60).toString().padLeft(2, '0')}'
              : (runtime.inHours > 0
                    ? '${runtime.inHours}h ${runtime.inMinutes.remainder(60)}m'
                    : '${runtime.inMinutes}m'))
        : null;

    final trackNumber = widget.isPlaylist
        ? widget.index
        : (widget.track.indexNumber ?? widget.index);

    final isEpisode = widget.track.type == 'Episode';
    final title = isEpisode
        ? (widget.track.seriesName ?? widget.track.name)
        : widget.track.name;

    final subtitle = isEpisode
        ? () {
            final s = widget.track.parentIndexNumber;
            final e = widget.track.indexNumber;
            final epName = widget.track.name;
            final episodeInfo = switch ((s, e)) {
              (final season?, final episode?) => 'S$season:E$episode',
              _ => null,
            };
            if (episodeInfo != null) {
              return '$episodeInfo - $epName';
            }
            return epName;
          }()
        : () {
            if (widget.isAudiobook) {
              return null;
            }
            final artistText = widget.track.artists.isNotEmpty
                ? widget.track.artists.join(', ')
                : widget.track.albumArtist ?? '';
            if (widget.showAlbum) {
              final albumText =
                  widget.track.album ??
                  widget.track.rawData['Album'] as String?;
              if (albumText != null && albumText.isNotEmpty) {
                if (artistText.isNotEmpty) {
                  return '$albumText • $artistText';
                }
                return albumText;
              }
            }
            return artistText.isNotEmpty ? artistText : null;
          }();

    final subtitleLine = [
      if (subtitle != null && subtitle.isNotEmpty) subtitle,
      ?runtimeText,
    ].join(' • ');

    Widget? thumbnailWidget;
    if (widget.isPlaylist && widget.imageApi != null) {
      final imgId = widget.track.primaryImageItemId ?? widget.track.id;
      final logoTag = widget.track.logoImageTag;
      final thumbTag = widget.track.thumbImageTag;
      final backdropTags = widget.track.backdropImageTags;
      final primaryTag = widget.track.primaryImageTag;

      final String imageUrl;
      final BoxFit fit;
      if (thumbTag != null) {
        imageUrl = widget.imageApi!.getThumbImageUrl(
          imgId,
          tag: thumbTag,
          maxWidth: 120,
        );
        fit = BoxFit.cover;
      } else if (backdropTags.isNotEmpty) {
        imageUrl = widget.imageApi!.getBackdropImageUrl(
          imgId,
          tag: backdropTags.first,
          maxWidth: 120,
        );
        fit = BoxFit.cover;
      } else if (primaryTag != null) {
        imageUrl = widget.imageApi!.getPrimaryImageUrl(
          imgId,
          tag: primaryTag,
          maxHeight: 120,
        );
        fit = BoxFit.cover;
      } else if (logoTag != null) {
        imageUrl = widget.imageApi!.getLogoImageUrl(
          imgId,
          tag: logoTag,
          maxWidth: 120,
        );
        fit = BoxFit.contain;
      } else {
        imageUrl = '';
        fit = BoxFit.cover;
      }

      final alternateAccentColor = AppColorScheme.navColorCycle.length >= 2
          ? AppColorScheme.navColorCycle[1]
          : AppColorScheme.accent;

      thumbnailWidget = Container(
        width: 72,
        height: 40,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.05),
          borderRadius: AppRadius.circular(4),
          border: Border.all(color: alternateAccentColor, width: 1.5),
        ),
        child: ClipRRect(
          borderRadius: AppRadius.circular(2.5),
          child: Stack(
            fit: StackFit.expand,
            children: [
              OfflineAwareImage(
                imageUrl: imageUrl,
                fit: fit,
                errorWidget: (context, url, error) => Container(
                  color: Colors.white.withValues(alpha: 0.05),
                  child: const Icon(
                    Icons.movie_outlined,
                    color: Colors.white24,
                    size: 16,
                  ),
                ),
              ),
              if (widget.track.isPlayed)
                Positioned(
                  top: 2,
                  right: 2,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColorScheme.accent,
                      shape: BoxShape.circle,
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(2),
                      child: AdaptiveIcon(
                        Icons.check,
                        color: Colors.white,
                        size: 9,
                      ),
                    ),
                  ),
                )
              else if ((widget.track.playedPercentage ?? 0) > 0)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: LinearProgressIndicator(
                    value: widget.track.playedPercentage! / 100.0,
                    minHeight: 3,
                    backgroundColor: Colors.black54,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppColorScheme.accent,
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
    }

    final activeColor = focusColor;
    final baseBackground = widget.index.isOdd
        ? Colors.white.withValues(alpha: 0.04)
        : Colors.transparent;
    final activeBackground = activeColor.withValues(alpha: 0.14);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setHovered(true),
      onExit: (_) => setHovered(false),
      child: Focus(
        focusNode: widget.focusNode,
        onFocusChange: (hasFocus) {
          setFocused(hasFocus);
          if (hasFocus) {
            _keepTrackVisible();
            widget.onFocused?.call();
          }
        },
        onKeyEvent: (_, event) => _handleTvKeys(event),
        child: GestureDetector(
          onTap: widget.onTap,
          // A reorderable row drags from its handle, and a long press there
          // would open the menu instead. The menu button still opens it.
          onLongPress: widget.reorderable
              ? null
              : () => _showTrackActions(context),
          onSecondaryTap: () => _showTrackActions(context),
          behavior: HitTestBehavior.opaque,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 120),
            height: 56,
            decoration: BoxDecoration(
              color: showFocusBorder ? activeBackground : baseBackground,
              borderRadius: AppRadius.circular(4),
              border: showFocusBorder
                  ? Border.fromBorderSide(
                      ThemeRegistry.active.borders.focusBorder.copyWith(
                        color: activeColor.withValues(alpha: 0.85),
                        width: ThemeRegistry.active.borders.focusBorder.width,
                      ),
                    )
                  : null,
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 40,
                  child: Center(
                    child: Text(
                      trackNumber.toString(),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: showFocusBorder
                            ? Colors.white
                            : Colors.white.withValues(alpha: 0.5),
                      ),
                    ),
                  ),
                ),
                if (thumbnailWidget != null) thumbnailWidget,
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: Colors.white,
                          fontWeight: showFocusBorder
                              ? FontWeight.w600
                              : FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (subtitleLine.isNotEmpty)
                        Text(
                          subtitleLine,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: showFocusBorder
                                ? Colors.white.withValues(alpha: 0.82)
                                : Colors.white.withValues(alpha: 0.6),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                    ],
                  ),
                ),
                if (PlatformDetection.isTV) ...[
                  if (widget.reorderable)
                    ExcludeFocus(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: widget.currentIndex > 0
                                ? () {
                                    widget.onMoveUp?.call(widget.currentIndex);
                                    _keepTrackVisible();
                                  }
                                : null,
                            icon: AdaptiveIcon(
                              Icons.arrow_back,
                              color: showFocusBorder
                                  ? Colors.white
                                  : Colors.white38,
                              size: 18,
                            ),
                            splashRadius: 20,
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(
                              minWidth: 32,
                              minHeight: 32,
                            ),
                          ),
                          IconButton(
                            onPressed:
                                widget.currentIndex < widget.totalCount - 1
                                ? () {
                                    widget.onMoveDown?.call(
                                      widget.currentIndex,
                                    );
                                    _keepTrackVisible();
                                  }
                                : null,
                            icon: AdaptiveIcon(
                              Icons.arrow_forward,
                              color: showFocusBorder
                                  ? Colors.white
                                  : Colors.white38,
                              size: 18,
                            ),
                            splashRadius: 20,
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(
                              minWidth: 32,
                              minHeight: 32,
                            ),
                          ),
                        ],
                      ),
                    ),
                ] else ...[
                  if (widget.reorderable)
                    ReorderableDragStartListener(
                      index: widget.reorderIndex,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: AdaptiveIcon(
                          Icons.drag_indicator,
                          color: showFocusBorder
                              ? Colors.white70
                              : Colors.white38,
                          size: 18,
                        ),
                      ),
                    ),
                  IconButton(
                    onPressed: () => _showTrackActions(context),
                    icon: AdaptiveIcon(
                      Icons.more_vert,
                      color: showFocusBorder ? Colors.white : Colors.white54,
                      size: 20,
                    ),
                    splashRadius: 20,
                  ),
                ],
                const SizedBox(width: 4),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showTrackActions(BuildContext context) {
    final manager = GetIt.instance<PlaybackManager>();
    TrackActionDialog.show(
      context,
      track: widget.track,
      onPlay: widget.onTap,
      onPlayNext: () => manager.queueService.insertNext(widget.track),
      onViewDetails: () {
        context.push(
          Destinations.itemOrPhoto(
            widget.track.id,
            serverId: widget.track.serverId,
            type: widget.track.type,
            channelId: widget.track.channelId,
          ),
        );
      },
      onAddToQueue: () => manager.queueService.addToQueue(widget.track),
      onAddToPlaylist: () => AddToPlaylistDialog.show(
        context,
        itemIds: [widget.track.id],
        serverId: widget.track.serverId,
      ),
      onRemoveFromPlaylist: widget.onRemoveFromPlaylist != null
          ? () => widget.onRemoveFromPlaylist!(widget.track)
          : null,
      onMoveUp:
          widget.reorderable &&
              widget.onMoveUp != null &&
              widget.currentIndex > 0
          ? () => widget.onMoveUp!(widget.currentIndex)
          : null,
      onMoveDown:
          widget.reorderable &&
              widget.onMoveDown != null &&
              widget.currentIndex < widget.totalCount - 1
          ? () => widget.onMoveDown!(widget.currentIndex)
          : null,
      onToggleFavorite: () {
        GetIt.instance<ItemMutationRepository>().setFavorite(
          widget.track.id,
          isFavorite: !widget.track.isFavorite,
        );
      },
    );
  }
}

/// One section of a Classic details page: what it draws and, when it can take
/// focus, the node a neighbour moves to.
class _SectionSpec {
  const _SectionSpec({this.focusNode, this.gap = 32, required this.build});

  /// Null for a section a remote passes over, like the Seerr stats card.
  final FocusNode? focusNode;

  /// The space above it.
  final double gap;
  final Widget Function(_SectionLinks links) build;
}

/// Where Up and Down go from a section.
class _SectionLinks {
  const _SectionLinks({this.up, this.down, this.endsChain = false});

  /// For a page that leaves its sections to geometric traversal.
  static const unwired = _SectionLinks();

  final FocusNode? up;
  final FocusNode? down;

  /// The last section on a chained page, where Down stops on purpose.
  final bool endsChain;
}

class _NavbarFocusPoint extends StatelessWidget {
  final FocusNode focusNode;

  const _NavbarFocusPoint({required this.focusNode});

  @override
  Widget build(BuildContext context) {
    return Focus(
      focusNode: focusNode,
      onFocusChange: (focused) {
        if (!focused) return;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final scrollable = Scrollable.maybeOf(context);
          if (scrollable == null) return;
          final position = scrollable.position;
          if (position.pixels <= position.minScrollExtent) return;
          position.animateTo(
            position.minScrollExtent,
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
          );
        });
      },
      onKeyEvent: (_, event) {
        if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
          return KeyEventResult.ignored;
        }
        if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
          NavigationLayout.focusNavbarNotifier.value?.call();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: const SizedBox(height: 1, width: double.infinity),
    );
  }
}

class _AdvancedPlaybackOption {
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  _AdvancedPlaybackOption({
    required this.label,
    required this.icon,
    required this.onTap,
  });
}

class _PersonDisplaySettingsDialog extends StatefulWidget {
  final UserPreferences prefs;

  const _PersonDisplaySettingsDialog({required this.prefs});

  @override
  State<_PersonDisplaySettingsDialog> createState() =>
      _PersonDisplaySettingsDialogState();
}

class _PersonDisplaySettingsDialogState
    extends State<_PersonDisplaySettingsDialog> {
  late String _sortOption;
  late bool _groupItems;
  DateTime? _lastTapTime;

  @override
  void initState() {
    super.initState();
    _sortOption = widget.prefs.get(UserPreferences.personPageSortOption);
    _groupItems = widget.prefs.get(UserPreferences.personPageGroupItems);
  }

  @override
  void didUpdateWidget(covariant _PersonDisplaySettingsDialog oldWidget) {
    super.didUpdateWidget(oldWidget);
    _sortOption = widget.prefs.get(UserPreferences.personPageSortOption);
    _groupItems = widget.prefs.get(UserPreferences.personPageGroupItems);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final onSurface = AppColorScheme.onSurface;
    final accent = AppColorScheme.accent;
    final dividerColor = onSurface.withValues(alpha: 0.12);
    final sectionColor = onSurface.withValues(alpha: 0.72);
    final dialogWidth = (MediaQuery.sizeOf(context).width - 32).clamp(
      280.0,
      380.0,
    );

    return Dialog(
      backgroundColor: AppColorScheme.surface.withValues(alpha: 0.92),
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.circular(20),
        side: ThemeRegistry.active.borders.chipBorder.copyWith(
          color: onSurface.withValues(alpha: 0.18),
        ),
      ),
      child: SizedBox(
        width: dialogWidth,
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.symmetric(vertical: 20),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Text(
                l10n.displayOptions,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: onSurface,
                ),
              ),
            ),
            Divider(color: dividerColor),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 4),
              child: Text(
                l10n.sortBy,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: sectionColor,
                ),
              ),
            ),
            _radioTile(
              label: l10n.settingsAlphabetical,
              selected: _sortOption == 'alphabetical',
              onTap: () => _updateSort('alphabetical'),
              accent: accent,
              onSurface: onSurface,
            ),
            _radioTile(
              label: l10n.releaseDateAscending,
              selected: _sortOption == 'releaseDateAsc',
              onTap: () => _updateSort('releaseDateAsc'),
              accent: accent,
              onSurface: onSurface,
            ),
            _radioTile(
              label: l10n.releaseDateDescending,
              selected: _sortOption == 'releaseDateDesc',
              onTap: () => _updateSort('releaseDateDesc'),
              accent: accent,
              onSurface: onSurface,
            ),
            Divider(color: dividerColor),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 4),
              child: Text(
                l10n.groupContributions,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: sectionColor,
                ),
              ),
            ),
            _checkboxTile(
              label: l10n.groupMultipleRoles,
              checked: _groupItems,
              onTap: () => _updateGroup(!_groupItems),
              accent: accent,
              onSurface: onSurface,
            ),
          ],
        ),
      ),
    );
  }

  bool _shouldThrottleTap() {
    final now = DateTime.now();
    if (_lastTapTime != null &&
        now.difference(_lastTapTime!) < const Duration(milliseconds: 300)) {
      return true;
    }
    _lastTapTime = now;
    return false;
  }

  void _updateSort(String option) {
    if (_shouldThrottleTap()) return;
    setState(() {
      _sortOption = option;
    });
    widget.prefs.set(UserPreferences.personPageSortOption, option);
  }

  void _updateGroup(bool value) {
    if (_shouldThrottleTap()) return;
    setState(() {
      _groupItems = value;
    });
    widget.prefs.set(UserPreferences.personPageGroupItems, value);
  }

  Widget _radioTile({
    required String label,
    required bool selected,
    required VoidCallback onTap,
    Color? accent,
    required Color onSurface,
  }) {
    final effectiveAccent = accent ?? AppColorScheme.accent;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.fromBorderSide(
                  ThemeRegistry.active.borders.chipBorder.copyWith(
                    color: selected
                        ? effectiveAccent
                        : onSurface.withValues(alpha: 0.5),
                    width: 2,
                  ),
                ),
                color: selected ? effectiveAccent : Colors.transparent,
              ),
              child: selected
                  ? Center(
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: onSurface,
                        ),
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 15,
                  color: selected
                      ? onSurface
                      : onSurface.withValues(alpha: 0.72),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _checkboxTile({
    required String label,
    required bool checked,
    required VoidCallback onTap,
    required Color accent,
    required Color onSurface,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                borderRadius: AppRadius.circular(4),
                border: Border.fromBorderSide(
                  ThemeRegistry.active.borders.chipBorder.copyWith(
                    color: checked ? accent : onSurface.withValues(alpha: 0.5),
                    width: 2,
                  ),
                ),
                color: checked ? accent : Colors.transparent,
              ),
              child: checked
                  ? Center(
                      child: Text(
                        '✓',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: onSurface,
                        ),
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 15,
                  color: checked
                      ? onSurface
                      : onSurface.withValues(alpha: 0.72),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

typedef PersonDisplaySettingsDialog = _PersonDisplaySettingsDialog;

/// An invisible edge strip that brings the hidden navbar back when the
/// pointer reaches it. Mouse only, so it stays out of the way on touch.
class _NavbarRevealZone extends StatelessWidget {
  const _NavbarRevealZone({required this.onReveal});

  final VoidCallback onReveal;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      opaque: false,
      onEnter: (_) => onReveal(),
      onHover: (_) => onReveal(),
    );
  }
}
