import 'dart:async';
import 'dart:math' as math;

import '../../theme/focus_foreground.dart';
import '../../widgets/baked_gradient.dart';
import '../../widgets/bidi_text.dart';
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
import 'package:flutter/rendering.dart' show ScrollCacheExtent;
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
import '../../../data/services/cast/playback_selection.dart';
import '../../../data/services/download_service.dart';
import '../../../data/utils/video_range_label.dart';
import '../../../data/utils/merged_copies.dart';
import '../../widgets/merged_copy_picker.dart';
import '../../../data/models/download_quality.dart';
import '../../../data/database/offline_database.dart';
import '../../../data/models/lyrics.dart';
import '../../../data/models/tmdb_item_ref.dart';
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
import '../../../preference/detail_section_layout.dart';
import 'detail_episode_images.dart';
import 'kids/kids_detail_content.dart';
import 'minimalist/minimalist_detail_content.dart';
import 'nouveau/collection/nouveau_collection_section.dart';
import 'nouveau/nouveau_detail_content.dart';
import 'nouveau/hero/nouveau_action_buttons.dart';
import 'modern/modern_detail_content.dart';
import 'spotlight/spotlight_detail_content.dart';
import 'frost/frost_detail_content.dart';
import 'layout/detail_layout.dart';
import 'layout/layout_detail_content.dart';
import 'layout/layout_person_content.dart';
import '../../widgets/seerr/seerr_collection_request_sheet.dart';
import 'detail_backdrop.dart';
import 'detail_extras.dart';
import 'detail_logo.dart';
import 'detail_metadata_parts.dart';
import 'detail_screen_picker.dart';
import 'marquee/marquee_collection.dart';
import 'marquee/marquee_detail_content.dart';
import 'marquee/marquee_ticket.dart';
import 'premiere/premiere_detail_content.dart';
import 'quick_look/quick_look_detail_content.dart';
import 'stage/stage_detail_content.dart';
import 'person_dates.dart';
import 'person_links_row.dart';
import 'playlist_sort_filter_bar.dart';
import '../../widgets/skeleton/skeleton_detail_screen.dart';
import '../../widgets/skeleton/skeleton_shimmer.dart';
import '../../../data/services/seerr/seerr_api_models.dart';
import '../../../l10n/app_localizations.dart';
import '../../util/error_message.dart';
import '../../widgets/quick_return_wrapper.dart';
import '../../widgets/detail_reviews.dart';
import '../../widgets/trailer_picker.dart';
import '../../widgets/progress_snack_bar.dart';
import '../../../util/episode_labels.dart';
import '../../../util/remote_subtitle_labels.dart';
import '../../../util/subtitle_appearance_schedule.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../preference/seerr_preferences.dart';
import '../../../ui/mixins/focus_state_mixin.dart';
import '../../../auth/repositories/user_repository.dart';
import '../../../util/focus/key_event_utils.dart';
import '../../../util/clock_format.dart';
import '../../../util/overview_text.dart';
import '../../../util/playback_time_label.dart';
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
import '../../widgets/seerr/seerr_facts.dart';
import '../../widgets/seerr/seerr_item_status.dart';
import '../../widgets/seerr/seerr_manage_requests_sheet.dart';
import '../../widgets/seerr/seerr_report_issue_dialog.dart';
import '../../widgets/silo_report_issue_dialog.dart';
import '../../widgets/seerr/seerr_request_action.dart';
import '../../widgets/seerr/seerr_request_dialog.dart';
import '../../widgets/seerr/seerr_status_dot.dart';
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
import '../browse/library_selection.dart';
import '../browse/library_selection_bar.dart';
import '../browse/library_selection_cards.dart';
import '../../../data/services/item_membership_service.dart';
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
import '../../../util/detail_track_highlight.dart';
import '../../../util/artwork_request_size.dart';
import '../../../util/platform_detection.dart';
import '../../../util/original_title.dart';
import '../../../util/signed_in_server_features.dart';
import '../../../util/wheel_scroll_controller.dart';
import 'detail_hold.dart';
import 'detail_layout_metrics.dart';
import 'detail_page.dart';
import 'detail_selection.dart';
import 'play_item_on_screen.dart';

part 'item_detail/classic_detail_content.dart';
part 'item_detail/classic_header.dart';
part 'item_detail/detail_poster_metadata.dart';
part 'item_detail/detail_action_buttons.dart';
part 'item_detail/book_author_detail.dart';
part 'item_detail/detail_playback_helpers.dart';
part 'item_detail/detail_download_buttons.dart';
part 'item_detail/detail_action_button_faces.dart';
part 'item_detail/detail_rows.dart';
part 'item_detail/detail_metadata_section.dart';
part 'item_detail/detail_seasons_episodes.dart';
part 'item_detail/detail_person.dart';
part 'item_detail/detail_music.dart';

const _textShadows = [Shadow(blurRadius: 4, color: Colors.black54)];

bool _isCompact(BuildContext context) => detailIsCompact(context);

bool _useDesktopDetailLayout(BuildContext context) =>
    useDesktopDetailLayout(context);

double _desktopUiScale({UserPreferences? prefs}) =>
    detailDesktopScale(prefs: prefs);

/// How far below its top edge every row starts its cards, so each section's
/// title sits the same distance from the row under it and a focus ring fits.
const double _kDetailRowTopInset = detailRowRingRoom;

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
/// about, since a finished recording comes back as an Episode, Movie or Video.
/// The plugin only names owners for recordings.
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

  /// The season the viewer came from, when it isn't this item's own season.
  /// See [ItemDetailViewModel.contextSeasonId].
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
  // Backdrop swaps from the ambient service and focused-track scrubbing are
  // frequent, so a notifier repaints only the backdrop, not the tree.
  final ValueNotifier<String?> _backdropUrl = ValueNotifier<String?>(null);
  StreamSubscription<String?>? _backgroundSub;
  bool _themeMusicStarted = false;
  bool _seerrRedirectDone = false;
  bool _showNavbar = true;
  DetailScreen? _drawnScreen;
  bool _actionsExpanded = false;
  bool _fullPageOpened = false;
  Timer? _focusedBackdropDebounce;
  String? _lastFocusedBackdropItemId;
  String? _lastDetailBackdropKey;
  bool _showedCardCopy = false;
  final GlobalKey<NouveauDetailContentState> _nouveauContentKey =
      GlobalKey<NouveauDetailContentState>();
  final Map<String, String> _focusedPrimaryBackdropUrlCache =
      <String, String>{};
  FocusNode? _initialContentFocusNode;
  late DetailSectionVisibility _sectionVisibility;

  late final _detailSelection = DetailSelection(
    CollectionSelectionSource(_viewModel, _collectionGroups),
    inPanel: widget.quickLook,
  );
  LibrarySelection get _selection => _detailSelection.selection;

  /// The styles that can select among a collection's titles.
  static const _selectingScreens = {
    DetailScreen.stage,
    DetailScreen.premiere,
    DetailScreen.classic,
    DetailScreen.quickLook,
    DetailScreen.modern,
    DetailScreen.nouveau,
    DetailScreen.spotlight,
    DetailScreen.minimalist,
    DetailScreen.marquee,
  };

  bool get _canSelect =>
      _selectingScreens.contains(_screen) &&
      _viewModel.item?.type == 'BoxSet' &&
      !_viewModel.isCardCopy;

  /// The titles in the order the style shows them.
  List<(String, String, List<AggregatedItem>)> _collectionGroups() {
    final groups = switch (_screen) {
      DetailScreen.classic => _releaseOrderGroups,
      DetailScreen.modern => playlistOrderGroups,
      DetailScreen.nouveau => nouveauCollectionGroup,
      DetailScreen.marquee => marqueeCollectionGroup,
      _ => collectionGroups,
    };
    return groups(_viewModel, _prefs, AppLocalizations.of(context));
  }

  FocusNode _ensureInitialFocusNode() => _initialContentFocusNode ??= FocusNode(
    debugLabel: 'detailInitialContent',
  );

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
    _selection.addListener(_onSelectionChanged);
    _collectionChanges.addListener(_syncCollection);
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

  final _collectionChanges = ItemMembershipService.instance.collectionChanges;

  /// Picks up a title added to or taken out of the collection, wherever that
  /// was done. Another page on top closes first.
  void _syncCollection() => scheduleMicrotask(() {
    if (mounted && _onTop) unawaited(_viewModel.syncCollectionIfChanged());
  });

  int _collectionCount = 0;

  /// The card with the focus can be one that left the collection. The focus
  /// would then go back to wherever it was before.
  void _recoverCardFocus() {
    final before = _collectionCount;
    _collectionCount = _viewModel.collectionItems.length;
    if (_collectionCount >= before || PlatformDetection.useMobileUi) return;
    final focused = FocusManager.instance.primaryFocus;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted &&
          _canSelect &&
          _onTop &&
          focused?.context?.mounted != true) {
        _focusCards();
      }
    });
  }

  /// Whether nothing covers the page, or the window with its titles. Asked from
  /// its body, as asking from here could rebuild the whole page whenever that
  /// changes.
  bool get _onTop {
    final page = _detailSelection.inWindow
        ? _detailSelection.source.page?.context
        : _bodyKey.currentContext;
    return page != null && canClaimInitialFocus(page);
  }

  final _bodyKey = GlobalKey();

  bool _wasSelecting = false;

  /// The page the selection was started on.
  DetailScreen? _selectingOn;

  void _onSelectionChanged() {
    if (!mounted) return;
    if (_selection.active && !_wasSelecting) _selectingOn = _screen;
    final ended = _wasSelecting && !_selection.active;
    _wasSelecting = _selection.active;
    // The bar goes away with the focus in it, and a remote goes on from the
    // card it was on. What was just taken out leaves the page first. Kids Mode
    // ends it from settings on top, which keep the focus until they close.
    if (ended &&
        selectionAllowed &&
        (_detailSelection.barKey.currentState?.hasFocus ?? false)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _focusCards();
      });
    }
    setState(() {});
  }

  void _focusCards() {
    // A window without titles closes, and says itself where the focus goes.
    if (!_detailSelection.focusCards() && !_detailSelection.inWindow) {
      _initialContentFocusNode?.requestFocus();
    }
  }

  @override
  void didPopNext() {
    super.didPopNext();

    unawaited(_viewModel.syncUserDataIfStale());
    _syncCollection();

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

    // A pushed child screen, like a similar item, clears the shared play-button
    // notifier on its way out, so take it back for focus restoration to find.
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
    // This screen stays mounted under the pushed route, so dispose doesn't run.
    // Stop the theme so it doesn't keep playing over the screen on top.
    // didPopNext resumes it on return.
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
    WidgetsBinding.instance.removeObserver(this);
    _themeMusicService.unregisterDetailScreen(this);
    _backgroundSub?.cancel();
    _focusedBackdropDebounce?.cancel();
    if (!widget.quickLook &&
        _backgroundService.currentUrl == _backdropUrl.value) {
      _backgroundService.clearBackgrounds();
    }
    _backdropUrl.dispose();
    _collectionChanges.removeListener(_syncCollection);
    _selection.dispose();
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
    _selection.listChanged();
    _recoverCardFocus();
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
        _screen == DetailScreen.none) {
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

  /// The item's type as far as it's known yet: from the item, the card that
  /// opened the page, or a Seerr id. The loading skeleton is the page's own.
  String? get _knownType =>
      _viewModel.item?.type ??
      widget.cardItem?.type ??
      switch (TmdbItemRef.tryParse(widget.itemId)?.kind) {
        TmdbItemKind.person => 'Person',
        TmdbItemKind.movie => 'Movie',
        TmdbItemKind.tv => 'Series',
        TmdbItemKind.collection => 'BoxSet',
        null => null,
      };

  DetailScreen get _screen => pickDetailScreen(
    type: _knownType,
    style: _prefs.get(UserPreferences.detailScreenStyle),
    kidsMode: _prefs.get(UserPreferences.kidsModeEnabled),
    quickLook: widget.quickLook,
    detailsTree: activeDetailsLayout(_prefs) != null,
    personTree: activePersonLayout(_prefs) != null,
  );

  /// Read from the view model each time, so it always matches the progress the
  /// item shows.
  String? get _selectedMediaSourceId => _viewModel.isCardCopy
      ? null
      : _viewModel.pickedMediaSourceId ??
            _viewModel.item?.mediaSources.firstOrNull?['Id']?.toString();

  DetailContentArgs get _contentArgs => DetailContentArgs(
    viewModel: _viewModel,
    prefs: _prefs,
    backdropUrl: _backdropUrl,
    selectedMediaSourceId: _selectedMediaSourceId,
    onSelectedMediaSourceChanged: (id) => _viewModel.load(mediaSourceId: id),
    initialFocusNode: _ensureInitialFocusNode(),
    autoPlay: widget.autoPlay,
    actionsExpanded: _actionsExpanded,
    onActionsExpandedChanged: (val) => setState(() => _actionsExpanded = val),
    onBackdropItemFocused: _onBackdropItemFocused,
    onPlayFromChapter: (position) => unawaited(
      playDetailFromChapter(
        context,
        _viewModel,
        _viewModel.item!,
        position,
        _selectedMediaSourceId,
      ),
    ),
    onToggleNavbar: (show) => setState(() => _showNavbar = show),
    onCollapseBiography: () => setState(() {}),
    onOpenFullPage: _openFullPage,
    nouveauKey: _viewModel.isCardCopy ? null : _nouveauContentKey,
  );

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
    // A theme's own layout can't select, and another style, synced from
    // another device, shows the titles its own way.
    if (!_canSelect || _screen != _selectingOn) _selection.stop();
    setState(() {});
    _maybeLoadParentCollections();
    if (sectionsChanged) _recoverFocusAfterSectionChange();
  }

  void _maybeLoadParentCollections() {
    const section = DetailSection.collections;
    final drawsCollections = switch (_screen) {
      DetailScreen.detailsTree => true,
      DetailScreen.kids || DetailScreen.none || DetailScreen.personTree => false,
      final screen => section.styles.contains(screen.skeletonStyle),
    };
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
      final focused = FocusManager.instance.primaryFocus;
      if (focused != null && focused is! FocusScopeNode) return;
      final node = _initialContentFocusNode;
      // A node keeps its last context after its widget goes, so check that
      // the context is still mounted, not just that it has one.
      if (node != null &&
          node.context?.mounted == true &&
          node.canRequestFocus &&
          canClaimInitialFocus(node.context!)) {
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
    // Whatever replaces the content starts at its top, so a navbar the old
    // content hid comes back with it.
    final drawn = _viewModel.state == ItemDetailState.ready ? _screen : null;
    if (drawn != _drawnScreen) {
      _drawnScreen = drawn;
      _showNavbar = true;
    }
    final type = _viewModel.item?.type;
    final useTargetNode = type != null && type != 'Photo';
    final node = useTargetNode ? _ensureInitialFocusNode() : null;
    final lastCollapse = ExpandableBiography.lastCollapseTime;
    final now = DateTime.now();
    final wasCollapsedRecently =
        lastCollapse != null &&
        now.difference(lastCollapse) < const Duration(milliseconds: 350);

    // Albums and playlists hide the chrome on TV and desktop, since their split
    // hero owns the top area. On mobile they need the back arrow like every
    // other screen.
    final isAlbumOrPlaylist = type == 'MusicAlbum' || type == 'Playlist';
    // The selection bar takes their place while it's up.
    final showNavigationChrome =
        _viewModel.state == ItemDetailState.ready &&
        _showNavbar &&
        !_detailSelection.activeOnPage &&
        (!isAlbumOrPlaylist || _isCompact(context));
    // A Kids Mode page has its own Home pill in place of the back arrow.
    final kidsPage =
        _viewModel.state == ItemDetailState.ready &&
        _screen == DetailScreen.kids;
    // Follows the scroll flag rather than the chrome. Albums and playlists
    // switch the chrome off at every scroll position on TV and desktop, so
    // gating on it leaves those pages with no way back at all.
    final showBackButton =
        !kidsPage &&
        !_detailSelection.activeOnPage &&
        (_viewModel.state != ItemDetailState.ready || _showNavbar);

    if (widget.quickLook) {
      return RouteListener(
        listener: this,
        child: RequestInitialFocus(
          targetNode: node,
          // Of its own, as the page underneath would show its messages behind
          // the drawer.
          child: _selectingScope(
            Scaffold(
              backgroundColor: Colors.transparent,
              resizeToAvoidBottomInset: false,
              body: QuickLookFrame(
                barHeight: _selection.active
                    ? LibrarySelectionBar.heightFor(
                        compact: _isCompact(context),
                      )
                    : 0,
                // Measured from inside the panel.
                child: Builder(builder: _buildBody),
              ),
            ),
          ),
        ),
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
              if (!_showNavbar && !_detailSelection.activeOnPage) ...[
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
    return RouteListener(
      listener: this,
      child: RequestInitialFocus(
        targetNode: node,
        child: _selectingScope(
          Scaffold(backgroundColor: Colors.black, body: body),
        ),
      ),
    );
  }

  /// A window with the titles has a scope of its own on top of this one, which
  /// then gets Back and Ctrl+A first.
  Widget _selectingScope(Widget page) => LibrarySelectionScope(
    selection: _selection,
    onSelectAll: () =>
        unawaited(changeWholeList(_bodyContext, _selection.selectAll)),
    child: page,
  );

  /// Under the page's own Scaffold, which shows its messages.
  BuildContext get _bodyContext => _bodyKey.currentContext ?? context;

  /// The page with the selection bar over its top. A style that can select
  /// keeps clear of it with [DetailSelection.barBottom].
  Widget _buildBody(BuildContext context) {
    final compact = _isCompact(context);
    return Stack(
      key: _bodyKey,
      fit: StackFit.expand,
      children: [
        DetailSelectionScope(
          selection: _canSelect ? _detailSelection : null,
          child: _buildContent(context),
        ),
        if (_detailSelection.activeOnPage)
          Positioned(
            top: _detailSelection.barTop(context),
            left: 0,
            right: 0,
            child: LibrarySelectionBar(
              key: _detailSelection.barKey,
              selection: _selection,
              compact: compact,
              gutter: compact
                  ? 8
                  : widget.quickLook
                  ? 14
                  : 48,
              namesOnTv: !widget.quickLook,
              onLeaveUp: () => _detailSelection.source.page?.leaveBarUp(),
              onLeaveDown: () {
                final page = _detailSelection.source.page;
                if (!(page?.focusTabs() ?? false)) _focusCards();
              },
              onLeaveLeft: null,
              onItemChanged: () => setState(() {}),
            ),
          ),
      ],
    );
  }

  Widget _buildContent(BuildContext context) {
    return switch (_viewModel.state) {
      ItemDetailState.loading => DetailScreenSkeleton(
        style: _screen.skeletonStyle,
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
      ItemDetailState.ready => _guardCardCopy(
        buildDetailContent(_screen, _contentArgs),
      ),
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

/// What every details page is built from.
class DetailContentArgs {
  final ItemDetailViewModel viewModel;
  final UserPreferences prefs;
  final ValueListenable<String?> backdropUrl;
  final String? selectedMediaSourceId;
  final ValueChanged<String?> onSelectedMediaSourceChanged;
  final FocusNode? initialFocusNode;
  final bool autoPlay;
  final bool actionsExpanded;
  final ValueChanged<bool> onActionsExpandedChanged;
  final ValueChanged<AggregatedItem> onBackdropItemFocused;
  final ValueChanged<Duration> onPlayFromChapter;
  final ValueChanged<bool> onToggleNavbar;
  final VoidCallback onCollapseBiography;
  final VoidCallback onOpenFullPage;
  final Key? nouveauKey;

  const DetailContentArgs({
    required this.viewModel,
    required this.prefs,
    required this.backdropUrl,
    this.selectedMediaSourceId,
    required this.onSelectedMediaSourceChanged,
    this.initialFocusNode,
    required this.autoPlay,
    required this.actionsExpanded,
    required this.onActionsExpandedChanged,
    required this.onBackdropItemFocused,
    required this.onPlayFromChapter,
    required this.onToggleNavbar,
    required this.onCollapseBiography,
    required this.onOpenFullPage,
    this.nouveauKey,
  });
}

/// The page [screen] names, built from [a].
Widget buildDetailContent(DetailScreen screen, DetailContentArgs a) =>
    switch (screen) {
      DetailScreen.detailsTree => LayoutDetailContent(
        root: activeDetailsLayout(a.prefs)!,
        viewModel: a.viewModel,
        prefs: a.prefs,
        backdropUrl: a.backdropUrl,
        selectedMediaSourceId: a.selectedMediaSourceId,
        onSelectedMediaSourceChanged: a.onSelectedMediaSourceChanged,
        initialFocusNode: a.initialFocusNode,
        autoPlay: a.autoPlay,
        actionsExpanded: a.actionsExpanded,
        onActionsExpandedChanged: a.onActionsExpandedChanged,
        onToggleNavbar: a.onToggleNavbar,
        onCollapseBiography: a.onCollapseBiography,
        onPlayFromChapter: a.onPlayFromChapter,
      ),
      DetailScreen.personTree => LayoutPersonContent(
        root: activePersonLayout(a.prefs)!,
        viewModel: a.viewModel,
        prefs: a.prefs,
        backdropUrl: a.backdropUrl,
        onSelectedMediaSourceChanged: a.onSelectedMediaSourceChanged,
        initialFocusNode: a.initialFocusNode,
        actionsExpanded: a.actionsExpanded,
        onActionsExpandedChanged: a.onActionsExpandedChanged,
        onToggleNavbar: a.onToggleNavbar,
        onCollapseBiography: a.onCollapseBiography,
      ),
      DetailScreen.kids => KidsDetailContent(
        viewModel: a.viewModel,
        prefs: a.prefs,
        selectedMediaSourceId: a.selectedMediaSourceId,
        initialFocusNode: a.initialFocusNode!,
        onSelectedMediaSourceChanged: a.onSelectedMediaSourceChanged,
        autoPlay: a.autoPlay,
      ),
      DetailScreen.classic => _DetailContent(
        viewModel: a.viewModel,
        prefs: a.prefs,
        backdropUrl: a.backdropUrl,
        selectedMediaSourceId: a.selectedMediaSourceId,
        initialFocusNode: a.initialFocusNode,
        onSelectedMediaSourceChanged: a.onSelectedMediaSourceChanged,
        onBackdropItemFocused: a.onBackdropItemFocused,
        autoPlay: a.autoPlay,
        onToggleNavbar: a.onToggleNavbar,
      ),
      DetailScreen.modern => ModernDetailContent(
        viewModel: a.viewModel,
        prefs: a.prefs,
        backdropUrl: a.backdropUrl,
        selectedMediaSourceId: a.selectedMediaSourceId,
        initialFocusNode: a.initialFocusNode,
        onSelectedMediaSourceChanged: a.onSelectedMediaSourceChanged,
        onBackdropItemFocused: a.onBackdropItemFocused,
        autoPlay: a.autoPlay,
        onPlayFromChapter: a.onPlayFromChapter,
        onToggleNavbar: a.onToggleNavbar,
        actionsExpanded: a.actionsExpanded,
        onActionsExpandedChanged: a.onActionsExpandedChanged,
        onCollapseBiography: a.onCollapseBiography,
      ),
      DetailScreen.spotlight => SpotlightDetailContent(
        viewModel: a.viewModel,
        prefs: a.prefs,
        backdropUrl: a.backdropUrl,
        selectedMediaSourceId: a.selectedMediaSourceId,
        initialFocusNode: a.initialFocusNode,
        onSelectedMediaSourceChanged: a.onSelectedMediaSourceChanged,
        onBackdropItemFocused: a.onBackdropItemFocused,
        autoPlay: a.autoPlay,
        onPlayFromChapter: a.onPlayFromChapter,
        onToggleNavbar: a.onToggleNavbar,
        actionsExpanded: a.actionsExpanded,
        onActionsExpandedChanged: a.onActionsExpandedChanged,
        onCollapseBiography: a.onCollapseBiography,
      ),
      DetailScreen.nouveau => NouveauDetailContent(
        key: a.nouveauKey,
        viewModel: a.viewModel,
        prefs: a.prefs,
        backdropUrl: a.backdropUrl,
        selectedMediaSourceId: a.selectedMediaSourceId,
        initialFocusNode: a.initialFocusNode,
        onSelectedMediaSourceChanged: a.onSelectedMediaSourceChanged,
        onBackdropItemFocused: a.onBackdropItemFocused,
        autoPlay: a.autoPlay,
        onPlayFromChapter: a.onPlayFromChapter,
        actionsExpanded: a.actionsExpanded,
        onActionsExpandedChanged: a.onActionsExpandedChanged,
        onToggleNavbar: a.onToggleNavbar,
      ),
      DetailScreen.minimalist => MinimalistDetailContent(
        viewModel: a.viewModel,
        prefs: a.prefs,
        backdropUrl: a.backdropUrl,
        selectedMediaSourceId: a.selectedMediaSourceId,
        initialFocusNode: a.initialFocusNode,
        onSelectedMediaSourceChanged: a.onSelectedMediaSourceChanged,
        autoPlay: a.autoPlay,
        actionsExpanded: a.actionsExpanded,
        onActionsExpandedChanged: a.onActionsExpandedChanged,
      ),
      DetailScreen.stage => StageDetailContent(
        viewModel: a.viewModel,
        prefs: a.prefs,
        backdropUrl: a.backdropUrl,
        selectedMediaSourceId: a.selectedMediaSourceId,
        initialFocusNode: a.initialFocusNode,
        onSelectedMediaSourceChanged: a.onSelectedMediaSourceChanged,
        autoPlay: a.autoPlay,
        actionsExpanded: a.actionsExpanded,
        onActionsExpandedChanged: a.onActionsExpandedChanged,
        onToggleNavbar: a.onToggleNavbar,
        onCollapseBiography: a.onCollapseBiography,
        onPlayFromChapter: a.onPlayFromChapter,
      ),
      DetailScreen.premiere => PremiereDetailContent(
        viewModel: a.viewModel,
        prefs: a.prefs,
        backdropUrl: a.backdropUrl,
        selectedMediaSourceId: a.selectedMediaSourceId,
        initialFocusNode: a.initialFocusNode,
        onSelectedMediaSourceChanged: a.onSelectedMediaSourceChanged,
        autoPlay: a.autoPlay,
        actionsExpanded: a.actionsExpanded,
        onActionsExpandedChanged: a.onActionsExpandedChanged,
        onToggleNavbar: a.onToggleNavbar,
        onPlayFromChapter: a.onPlayFromChapter,
      ),
      DetailScreen.quickLook => QuickLookDetailContent(
        viewModel: a.viewModel,
        prefs: a.prefs,
        selectedMediaSourceId: a.selectedMediaSourceId,
        initialFocusNode: a.initialFocusNode,
        onSelectedMediaSourceChanged: a.onSelectedMediaSourceChanged,
        autoPlay: a.autoPlay,
        actionsExpanded: a.actionsExpanded,
        onActionsExpandedChanged: a.onActionsExpandedChanged,
        onOpenFullPage: a.onOpenFullPage,
      ),
      DetailScreen.frost => FrostDetailContent(
        viewModel: a.viewModel,
        prefs: a.prefs,
        selectedMediaSourceId: a.selectedMediaSourceId,
        initialFocusNode: a.initialFocusNode,
        onSelectedMediaSourceChanged: a.onSelectedMediaSourceChanged,
        autoPlay: a.autoPlay,
        actionsExpanded: a.actionsExpanded,
        onActionsExpandedChanged: a.onActionsExpandedChanged,
        onPlayFromChapter: a.onPlayFromChapter,
      ),
      DetailScreen.marquee => MarqueeDetailContent(
        viewModel: a.viewModel,
        prefs: a.prefs,
        backdropUrl: a.backdropUrl,
        selectedMediaSourceId: a.selectedMediaSourceId,
        initialFocusNode: a.initialFocusNode,
        onSelectedMediaSourceChanged: a.onSelectedMediaSourceChanged,
        autoPlay: a.autoPlay,
        actionsExpanded: a.actionsExpanded,
        onActionsExpandedChanged: a.onActionsExpandedChanged,
        onPlayFromChapter: a.onPlayFromChapter,
        onToggleNavbar: a.onToggleNavbar,
      ),
      DetailScreen.none => const SizedBox.shrink(),
    };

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
