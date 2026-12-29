import 'dart:async';
import 'dart:math' show max;
import 'dart:ui' show ImageFilter;
import 'package:collection/collection.dart';
import '../../../widgets/bidi_text.dart';
import '../../../widgets/baked_gradient.dart';
import '../../../widgets/offline_aware_image.dart';
import '../../../widgets/anime_marker_badge.dart';
import '../../../widgets/separated_wrap.dart';
import 'package:flutter/foundation.dart' hide mergeSort;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';
import '../../../mixins/focus_state_mixin.dart';

import '../../../../data/models/aggregated_item.dart';
import '../../../../data/viewmodels/item_detail_view_model.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../preference/detail_section_layout.dart';
import '../../../../preference/user_preferences.dart';
import '../../../../preference/preference_constants.dart';
import '../../../../util/seerr_credits.dart';
import '../../../../util/detail_playback_info.dart';
import '../../../../util/detail_track_highlight.dart';
import '../../../../util/direct_play_reasons_formatter.dart';
import '../../../../util/episode_labels.dart';
import '../../../../util/episode_playability.dart';
import '../../../../util/item_watch_state.dart';
import '../../../../util/media_source_summary.dart';
import '../../../../util/overview_text.dart';
import '../../../../util/playback_time_label.dart';
import '../../../../util/wheel_scroll_controller.dart';
import '../../../../util/platform_detection.dart';
import '../../../../util/original_title.dart';
import '../../../../util/focus/dpad_keys.dart';
import '../../../../util/focus/focus_scroll.dart';
import '../../../navigation/destinations.dart';
import '../../../navigation/playback_launcher.dart';
import '../../../widgets/horizontal_scroll_section.dart';
import '../../../widgets/live_tv/incomplete_recording.dart';
import '../../../widgets/logo_view.dart';
import '../../../widgets/marquee_text.dart';
import '../../../widgets/media_card.dart';
import '../../../widgets/rating_display.dart';
import '../../../widgets/focus/can_claim_initial_focus.dart';
import '../../../widgets/focus/focusable_wrapper.dart';
import '../../../widgets/focus/focusable_toolbar_button.dart';
import '../../../widgets/navigation_layout.dart';
import '../../../widgets/quick_return_wrapper.dart';
import '../../../widgets/top_toolbar.dart';
import '../../browse/library_selection.dart';
import '../../browse/library_selection_cards.dart';
import '../../../widgets/skeleton/skeleton_home_row.dart';
import '../../../../data/repositories/tmdb_repository.dart';
import '../../../../data/services/seerr/seerr_api_models.dart';
import '../../../../data/services/plugin_sync_service.dart';
import '../../../../data/services/book_reader_service.dart';
import '../collection_sort_dialog.dart';
import '../detail_backdrop.dart';
import '../detail_extras.dart';
import '../detail_logo.dart';
import '../detail_layout_metrics.dart';
import '../detail_selection.dart';
import '../playlist_sort_filter_bar.dart';
import '../spotlight/spotlight_images.dart';
import '../detail_metadata_parts.dart';
import '../item_detail_screen.dart'
    show
        DetailActionButtons,
        DetailCastRow,
        DetailChaptersRow,
        DetailFeaturesRow,
        DetailEpisodeCard,
        DetailSimilarRow,
        DetailTrackList,
        ExpandableBiography,
        playDetailTracks,
        selectedMediaSourceForItem,
        PersonDates,
        FilmographyRow,
        filmographyLabels,
        SeerrAppearancesRow,
        SeerrCrewCreditsRow,
        detailTechRow;
import 'modern_landscape_layout.dart';
import 'modern_portrait_layout.dart';
import 'widgets/details_tab_bar.dart';
import 'widgets/season_card.dart';
import 'widgets/up_next_card.dart';
import '../../../../data/viewmodels/seerr_media_detail_view_model.dart';
import '../../../../preference/seerr_preferences.dart';
import '../../../widgets/overlay_sheet.dart';
import '../../../widgets/seerr/seerr_collection_banner.dart';
import '../../../widgets/seerr/seerr_image_urls.dart';
import '../../../widgets/seerr/seerr_facts.dart';
import '../../../widgets/seerr/seerr_request_dialog.dart';
import '../../../widgets/seerr/seerr_item_status.dart';
import '../../../widgets/detail_reviews.dart';
import '../../../widgets/seerr_icons.dart';

double _desktopUiScale({UserPreferences? prefs}) {
  final effectivePrefs = prefs ?? GetIt.instance<UserPreferences>();
  return effectivePrefs.get(UserPreferences.desktopUiScale).scaleFactor;
}

final _studioNamePunctuation = RegExp(r'[^a-z0-9]');

/// Library and TMDB studio names rarely agree on punctuation or spacing, so
/// they are compared without either.
String normalizeStudioName(String name) =>
    name.toLowerCase().replaceAll(_studioNamePunctuation, '');

typedef StudioLogoIndex = ({
  Map<String, String> byName,
  Map<String, String> byNormalizedName,
});

/// Indexes [companies] under both their exact and normalized names. Two of
/// them can share a normalized key, Apple TV and Apple TV+ for one, so the
/// exact names are kept apart and consulted first.
StudioLogoIndex studioLogoIndex(Iterable<StudioCompany> companies) {
  final byName = <String, String>{};
  final byNormalizedName = <String, String>{};
  for (final company in companies) {
    final logo = company.imageUrl;
    if (logo == null) continue;
    byName[company.name.trim().toLowerCase()] = logo;
    final normalized = normalizeStudioName(company.name);
    if (normalized.isNotEmpty) {
      byNormalizedName[normalized] = logo;
    }
  }
  return (byName: byName, byNormalizedName: byNormalizedName);
}

/// The logo to show for [studioName], if one of [index] is close enough.
///
/// Exact names win, then normalized ones. Anything left has to share a start,
/// because matching anywhere in the name handed Netflix the logo of a company
/// called X. The longest key wins so the closest name does, rather than
/// whichever the server listed first.
String? studioLogoUrlFor(String studioName, StudioLogoIndex index) {
  final normalized = normalizeStudioName(studioName);
  final exact =
      index.byName[studioName.trim().toLowerCase()] ??
      index.byNormalizedName[normalized];
  if (exact != null || normalized.isEmpty) return exact;

  String? best;
  var bestKeyLength = 0;
  for (final entry in index.byNormalizedName.entries) {
    final shareStart =
        entry.key.startsWith(normalized) || normalized.startsWith(entry.key);
    if (shareStart && entry.key.length > bestKeyLength) {
      bestKeyLength = entry.key.length;
      best = entry.value;
    }
  }
  return best;
}

/// Where each title of a collection first comes up in its playlist, by its id.
/// A show comes up with its first episode.
Map<String, int> _playlistPlaces(ItemDetailViewModel vm) {
  final places = <String, int>{};
  for (final (place, entry) in vm.playlistItems.indexed) {
    places.putIfAbsent(entry.id, () => place);
    if (entry.seriesId case final show?) {
      places.putIfAbsent(show, () => place);
    }
  }
  return places;
}

/// [titles] in the order of the playlist. What isn't in it yet goes last, as
/// the collection has it.
List<AggregatedItem> _inPlaylistOrder(
  Iterable<AggregatedItem> titles,
  Map<String, int> places,
) {
  int placeOf(AggregatedItem item) => places[item.id] ?? places.length;
  final sorted = titles.toList();
  mergeSort(sorted, compare: (a, b) => placeOf(a).compareTo(placeOf(b)));
  return sorted;
}

/// A collection's titles as Modern shows them, in the groups of its tabs and
/// each in the order of the playlist.
List<(String, String, List<AggregatedItem>)> playlistOrderGroups(
  ItemDetailViewModel vm,
  UserPreferences prefs,
  AppLocalizations l10n,
) {
  // Worked out once, as this runs on every tap while selecting.
  final places = _playlistPlaces(vm);
  final showMissing = vm.showsMissingCollectionItems(prefs);
  List<AggregatedItem> group(String type) {
    final library = _inPlaylistOrder(
      vm.collectionItems.where((i) => i.type == type),
      places,
    );
    return showMissing
        ? mergeMissingByReleaseOrder(
            library,
            vm.missingCollectionItems.where((i) => i.type == type).toList(),
          )
        : library;
  }

  final movies = group('Movie');
  final series = group('Series');
  final other = vm.collectionItems
      .where((i) => i.type != 'Movie' && i.type != 'Series')
      .toList();
  return [
    if (movies.isNotEmpty) ('movies', l10n.movies, movies),
    if (series.isNotEmpty) ('series', l10n.series, series),
    if (other.isNotEmpty) ('other', l10n.other, other),
  ];
}

/// "Modern" detail-screen style: one responsive screen that chooses a landscape
/// (TV / desktop / any landscape device) or portrait (phone / tablet portrait)
/// layout. Selected globally via [UserPreferences.detailScreenStyle].
///
/// Mirrors the default content widget's constructor so the swap in
/// `_ItemDetailScreenState._buildBody` is a drop-in, and reuses the public
/// action/content widgets so playback and data logic are shared, not duplicated.
class ModernDetailContent extends StatefulWidget {
  final ItemDetailViewModel viewModel;
  final UserPreferences prefs;
  final ValueListenable<String?> backdropUrl;
  final String? selectedMediaSourceId;
  final ValueChanged<String?> onSelectedMediaSourceChanged;
  final FocusNode? initialFocusNode;
  final bool autoPlay;
  final void Function(Duration position)? onPlayFromChapter;
  final ValueChanged<bool>? onToggleNavbar;
  final bool actionsExpanded;
  final ValueChanged<bool> onActionsExpandedChanged;
  final ValueChanged<AggregatedItem>? onBackdropItemFocused;
  final VoidCallback? onCollapseBiography;

  const ModernDetailContent({
    super.key,
    required this.viewModel,
    required this.prefs,
    required this.backdropUrl,
    this.selectedMediaSourceId,
    required this.onSelectedMediaSourceChanged,
    this.onBackdropItemFocused,
    this.initialFocusNode,
    this.autoPlay = false,
    this.onPlayFromChapter,
    this.onToggleNavbar,
    required this.actionsExpanded,
    required this.onActionsExpandedChanged,
    this.onCollapseBiography,
  });

  @override
  State<ModernDetailContent> createState() => _ModernDetailContentState();
}

class _ModernDetailContentState extends State<ModernDetailContent>
    with CollectionPage<ModernDetailContent> {
  int _selectedTab = 0;

  /// Set when the episodes tab opens, so the page is brought to the episode
  /// up next once its card exists. Focus only scrolls on arrival, so a mouse
  /// or a touch would otherwise see the list from its top.
  bool _showNextUpEpisode = false;
  final _nextUpEpisodeKey = GlobalKey();
  String? _selectedTabId;

  /// The tab the selection was last told about.
  String? _shownTabId;
  String? _lastItemId;
  bool _tabPickedByUser = false;
  bool _landscape = true;

  /// Expanded Tabs preference: when on, tabs behave like the search pill, with
  /// the first tab expanded and focusing a tab showing its content. When off,
  /// tabs start collapsed and are opened or closed by pressing them.
  bool get _expandedTabs => widget.prefs.effectiveDetailExpandedTabs;

  /// The sections the viewer left on, read once per build so the tabs, the
  /// hero and every focus hand-off agree on what is on screen.
  DetailSectionVisibility _sections = DetailSectionVisibility.all;

  // Studios for the Studios tab. Logos always come from TMDB via the Moonfin
  // plugin's server-side cache; the Jellyfin studio list is only a name-only
  // fallback when the plugin is unavailable or has no logo.
  List<StudioCompany> _tmdbStudios = const [];
  String? _tmdbStudiosItemId;

  final Map<String, FocusNode> _trackFocusNodes = {};
  final List<FocusNode> _tabFocusNodes = [];
  final FocusNode _upNextFocusNode = FocusNode(debugLabel: 'modernUpNext');
  final FocusNode _actionRowRightFocusNode = FocusNode(debugLabel: 'actionRowRight');
  final FocusNode _extraFirstFocusNode = FocusNode(debugLabel: 'extraFirstBtn');
  final FocusNode _artistFocusNode = FocusNode(debugLabel: 'albumArtist');
  final FocusNode _audioShowAllFocusNode = FocusNode(debugLabel: 'audioShowAll');
  final FocusNode _subtitleShowAllFocusNode = FocusNode(debugLabel: 'subtitleShowAll');
  final FocusNode _directPlayRetryFocusNode = FocusNode(debugLabel: 'directPlayRetry');
  final FocusNode _detailsTabFocusNode = FocusNode(debugLabel: 'detailsTabContent');
  final FocusNode _castFirstFocusNode = FocusNode(debugLabel: 'castFirst');
  final FocusNode _crewFirstFocusNode = FocusNode(debugLabel: 'crewFirst');
  final FocusNode _studiosFirstFocusNode = FocusNode(debugLabel: 'studiosFirst');
  final FocusNode _chaptersFirstFocusNode = FocusNode(debugLabel: 'chaptersFirst');
  final FocusNode _similarFirstFocusNode = FocusNode(debugLabel: 'similarFirst');
  final FocusNode _reviewsFirstFocusNode = FocusNode(debugLabel: 'reviewsFirst');
  final FocusNode _gridFirstFocusNode = FocusNode(debugLabel: 'gridFirst');
  final FocusNode _collectionSortFocusNode = FocusNode(debugLabel: 'collectionSort');
  LibrarySortBy _playlistSortBy = LibrarySortBy.playlistOrder;
  SortDirection _playlistSortDirection = SortDirection.ascending;
  PlayedStatusFilter _playlistPlayedFilter = PlayedStatusFilter.all;
  bool _playlistFavoriteFilter = false;
  String? _playlistMediaTypeFilter;
  int? _playlistRandomSeed;
  final FocusNode _playlistSortFocusNode =
      FocusNode(debugLabel: 'modernPlaylistSort');
  final FocusNode _playlistFilterFocusNode =
      FocusNode(debugLabel: 'modernPlaylistFilter');
  final FocusNode _playlistClearFiltersFocusNode =
      FocusNode(debugLabel: 'modernPlaylistClearFilters');

  List<AggregatedItem> get _displayedPlaylistTracks {
    if (_vm.item?.type != 'Playlist') return _vm.tracks;
    return sortAndFilterPlaylistTracks(
      tracks: _vm.tracks,
      sortBy: _playlistSortBy,
      sortDirection: _playlistSortDirection,
      playedFilter: _playlistPlayedFilter,
      favoriteOnly: _playlistFavoriteFilter,
      mediaTypeFilter: _playlistMediaTypeFilter,
      randomSeed: _playlistRandomSeed,
    );
  }
  final FocusNode _moviesFirstFocusNode = FocusNode(debugLabel: 'moviesFirst');
  final FocusNode _seriesFirstFocusNode = FocusNode(debugLabel: 'seriesFirst');
  final FocusNode _otherFirstFocusNode = FocusNode(debugLabel: 'otherFirst');
  final FocusNode _collectionFirstFocusNode = FocusNode(debugLabel: 'collectionFirst');
  final FocusNode _seasonsFirstFocusNode = FocusNode(debugLabel: 'seasonsFirst');
  final FocusNode _episodesFirstFocusNode = FocusNode(debugLabel: 'episodesFirst');
  final FocusNode _episodesCurrentFocusNode = FocusNode(debugLabel: 'episodesCurrent');
  final FocusNode _overviewFocusNode = FocusNode(debugLabel: 'overview');
  final FocusNode _booksFirstFocusNode = FocusNode(debugLabel: 'booksFirst');
  final FocusNode _personMoviesFirstFocusNode = FocusNode(debugLabel: 'personMoviesFirst');
  final FocusNode _personSeriesFirstFocusNode = FocusNode(debugLabel: 'personSeriesFirst');
  final FocusNode _personSeerrAppearancesFirstFocusNode = FocusNode(debugLabel: 'personSeerrAppearancesFirst');
  final FocusNode _seerrChipsFocusNode =
      FocusNode(debugLabel: 'seerrChipsFirst');
  final FocusNode _seerrRecommendationsFocusNode =
      FocusNode(debugLabel: 'seerrRecommendationsFirst');
  final FocusNode _seerrSimilarFocusNode =
      FocusNode(debugLabel: 'seerrSimilarFirst');
  final FocusNode _seerrBannerFocusNode =
      FocusNode(debugLabel: 'seerrCollectionBanner');
  final FocusNode _personSeerrCrewCreditsFirstFocusNode = FocusNode(debugLabel: 'personSeerrCrewCreditsFirst');
  final Map<String, FocusNode> _boxSetHeadingFocusNodes = {};
  final Map<String, FocusNode> _boxSetRowFirstFocusNodes = {};
  final Map<String, FocusNode> _collectionRowFocusNodes = {};
  final Map<String, FocusNode> _featuresFirstFocusNodes = {};

  FocusNode _collectionRowFocusNodeFor(String colId) {
    return _collectionRowFocusNodes.putIfAbsent(
      colId,
      () => FocusNode(debugLabel: 'modernCollectionRow_$colId'),
    );
  }
  late final ScrollController _scrollController = WheelScrollController();

  // The scroll extent the last collection page was asked for at. A page landing
  // grows the extent, so holding the previous one stops the notifications that
  // arrive during that reflow from asking for the same page again.
  double _boxSetLastTriggerMaxExtent = -1;

  /// Built for the card's copy, which is replaced once the full item lands.
  bool _builtForCardCopy = false;
  bool _showNavbarState = true;
  bool _audioExpanded = false;
  bool _subtitlesExpanded = false;
  int? _loadedAudioIndex;
  int? _loadedSubtitleIndex;
  // The person the backdrop was rolled for, so repeated view-model
  // notifications don't roll it again.
  String? _randomBackdropForItemId;
  String? _randomBackdropUrl;

  PlaybackInfoResult? _playbackInfo;
  bool _loadingPlaybackInfo = false;
  // A failed request has to count as loaded too. This runs from build, so
  // retrying just because the last attempt failed turns one server error into
  // a request every frame.
  bool _playbackInfoFailed = false;
  String? _loadedPlaybackInfoItemId;
  String? _loadedMediaSourceId;

  bool _upNextResolvedThisBuild = false;
  Widget? _upNextCard;

  Future<void> _loadPlaybackInfo(AggregatedItem item) async {
    if (_loadingPlaybackInfo) return;
    if ((_playbackInfo != null || _playbackInfoFailed) &&
        _loadedPlaybackInfoItemId == item.id &&
        _loadedMediaSourceId == widget.selectedMediaSourceId &&
        _loadedAudioIndex == _vm.selectedAudioIndex &&
        _loadedSubtitleIndex == _vm.selectedSubtitleIndex) {
      return;
    }

    _loadingPlaybackInfo = true;
    _playbackInfoFailed = false;
    _loadedPlaybackInfoItemId = item.id;
    _loadedMediaSourceId = widget.selectedMediaSourceId;
    _loadedAudioIndex = _vm.selectedAudioIndex;
    _loadedSubtitleIndex = _vm.selectedSubtitleIndex;
    // Delay state change slightly to prevent setstate during build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() {});
    });

    try {
      final mediaSource = selectedMediaSourceForItem(item, widget.selectedMediaSourceId);

      final manager = GetIt.instance<PlaybackManager>();
      final rawStreams = (mediaSource?['MediaStreams'] as List?)
              ?.whereType<Map>()
              .map((e) => e.cast<String, dynamic>())
              .toList() ??
          [];
      final audioStreams = rawStreams.where((s) => s['Type'] == 'Audio').toList();
      final subtitleStreams = rawStreams.where((s) => s['Type'] == 'Subtitle').toList();
      final isPlayingThisItem = manager.queueService.currentItem is AggregatedItem &&
          (manager.queueService.currentItem as AggregatedItem).id == item.id;
      final effectiveAudio = highlightedAudioIndex(
        audioStreams: audioStreams,
        seriesId: item.seriesId,
        serverAudioIndex: mediaSource?['DefaultAudioStreamIndex'],
        originalLanguage: item.originalLanguage,
        selectedIndex: _vm.selectedAudioIndex,
        activePlaybackIndex: isPlayingThisItem ? manager.audioStreamIndex : null,
      );
      final effectiveSubtitle = highlightedSubtitleIndex(
        subtitleStreams: subtitleStreams,
        audioStreams: audioStreams,
        seriesId: item.seriesId,
        selectedIndex: _vm.selectedSubtitleIndex,
        activePlaybackIndex: isPlayingThisItem
            ? manager.subtitleStreamIndex
            : null,
        activeAudioIndex: effectiveAudio,
      );

      final parsed = await fetchDetailPlaybackInfo(
        itemId: item.id,
        serverId: item.serverId,
        mediaSourceId: mediaSource?['Id']?.toString(),
        audioStreamIndex: _vm.selectedAudioIndex ?? effectiveAudio,
        subtitleStreamIndex: _vm.selectedSubtitleIndex ?? effectiveSubtitle,
        hasOtherVersions: item.mediaSources.length > 1,
      );
      if (mounted) {
        // Drop the result if the track selection changed mid-request.
        final stillCurrent = _loadedAudioIndex == _vm.selectedAudioIndex &&
            _loadedSubtitleIndex == _vm.selectedSubtitleIndex &&
            _loadedMediaSourceId == widget.selectedMediaSourceId;
        setState(() {
          _loadingPlaybackInfo = false;
          if (stillCurrent) _playbackInfo = parsed;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _loadingPlaybackInfo = false;
          _playbackInfo = null;
          _playbackInfoFailed = true;
        });
      }
    }
  }

  void _selectRandomBackdrop() {
    final item = _vm.item;
    if (item == null || item.type != 'Person') return;
    if (_randomBackdropForItemId == item.id && _randomBackdropUrl != null) return;
    final url = randomPersonLocalBackdrop(_vm);
    if (url != null) {
      setState(() {
        _randomBackdropUrl = url;
        _randomBackdropForItemId = item.id;
      });
    }
  }

  List<AggregatedItem> _sortJellyfinItems(List<AggregatedItem> list) =>
      sortJellyfinFilmography(
        list,
        widget.prefs.get(UserPreferences.personPageSortOption),
      );

  ItemDetailViewModel get _vm => widget.viewModel;

  @override
  ItemDetailViewModel get pageViewModel => _vm;

  @override
  ScrollController get pageScroll => _scrollController;

  @override
  String get openGroup => _selectedTabId ?? '';

  /// From a tab without titles, or none, it goes to the first that has some to
  /// select. That one stays open whatever tabs come in front of it.
  @override
  void openTitles() {
    final l10n = AppLocalizations.of(context);
    final selectable = [
      for (final (id, _, titles)
          in playlistOrderGroups(_vm, widget.prefs, l10n))
        if (titles.any(isSelectableItem)) id,
    ];
    if (!selectable.contains(openGroup)) {
      _selectTab(
        _tabsFor(_vm.item!, l10n).indexWhere((t) => t.id == selectable.first),
      );
    }
    _tabPickedByUser = true;
  }

  /// Not once the page has scrolled them out of sight.
  @override
  bool focusTabs() {
    final tab = _entryTabNode.context;
    return tab != null &&
        tab.mounted &&
        offScreen(tab) == 0 &&
        _focusSelectedTab();
  }

  /// A tab without titles has no card, but another one may.
  @override
  bool focusLastCard() {
    if (super.focusLastCard()) return true;
    if (_vm.collectionItems.isEmpty) return false;
    _focusSelectedTab();
    return true;
  }

  @override
  void onPageResized() {
    if (_vm.item?.type != 'BoxSet' || !_scrollController.hasClients) return;
    // Titles taken out bring the end of the page closer, and reaching it has
    // to load more again.
    if (_scrollController.position.maxScrollExtent <
        _boxSetLastTriggerMaxExtent) {
      _boxSetLastTriggerMaxExtent = -1;
    }
    _loadWhileShort();
    _toggleNavbar();
  }

  /// A page that fits its window can't be scrolled to ask for more titles.
  void _loadWhileShort() {
    if (!mounted ||
        !_vm.collectionPagesPending ||
        !const {'movies', 'series', 'other'}.contains(openGroup) ||
        !_scrollController.hasClients ||
        _scrollController.position.maxScrollExtent > 0) {
      return;
    }
    unawaited(_vm.loadMoreCollectionItems());
  }

  @override
  void initState() {
    super.initState();
    
    KeyEventResult leftToSidebarHandler(FocusNode node, KeyEvent event) {
      if (event is KeyDownEvent &&
          event.logicalKey == LogicalKeyboardKey.arrowLeft &&
          !selecting) {
        final navbarPosition = widget.prefs.get(UserPreferences.navbarPosition);
        if (navbarPosition == NavbarPosition.left) {
          final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
          if (focusNavbar != null) {
            focusNavbar();
            return KeyEventResult.handled;
          }
        }
      }
      return KeyEventResult.ignored;
    }

    _castFirstFocusNode.onKeyEvent = leftToSidebarHandler;
    _crewFirstFocusNode.onKeyEvent = leftToSidebarHandler;
    _studiosFirstFocusNode.onKeyEvent = leftToSidebarHandler;
    _chaptersFirstFocusNode.onKeyEvent = leftToSidebarHandler;
    _similarFirstFocusNode.onKeyEvent = leftToSidebarHandler;
    _reviewsFirstFocusNode.onKeyEvent = leftToSidebarHandler;
    _seasonsFirstFocusNode.onKeyEvent = leftToSidebarHandler;
    _episodesFirstFocusNode.onKeyEvent = leftToSidebarHandler;
    _booksFirstFocusNode.onKeyEvent = leftToSidebarHandler;
    _personMoviesFirstFocusNode.onKeyEvent = leftToSidebarHandler;
    _personSeriesFirstFocusNode.onKeyEvent = leftToSidebarHandler;
    _personSeerrAppearancesFirstFocusNode.onKeyEvent = leftToSidebarHandler;
    _seerrChipsFocusNode.onKeyEvent = leftToSidebarHandler;
    _seerrRecommendationsFocusNode.onKeyEvent = leftToSidebarHandler;
    _seerrSimilarFocusNode.onKeyEvent = leftToSidebarHandler;
    _seerrBannerFocusNode.onKeyEvent = leftToSidebarHandler;
    _personSeerrCrewCreditsFirstFocusNode.onKeyEvent = leftToSidebarHandler;
    _gridFirstFocusNode.onKeyEvent = leftToSidebarHandler;
    _moviesFirstFocusNode.onKeyEvent = leftToSidebarHandler;
    _seriesFirstFocusNode.onKeyEvent = leftToSidebarHandler;
    _otherFirstFocusNode.onKeyEvent = leftToSidebarHandler;
    _collectionFirstFocusNode.onKeyEvent = leftToSidebarHandler;

    void attachAutoScroll(FocusNode node) {
      node.addListener(() {
        final ctx = node.context;
        if (node.hasFocus && mounted && ctx != null) {
          scrollFocusIntoView(ctx);
        }
      });
    }

    // _seerrChipsFocusNode is left out on purpose. It lands on a
    // SeerrBrowseChip, which scrolls itself, and two calls racing over the same
    // viewport settle wherever the slower one happens to finish.
    attachAutoScroll(_seerrRecommendationsFocusNode);
    attachAutoScroll(_seerrSimilarFocusNode);
    attachAutoScroll(_seerrBannerFocusNode);
    attachAutoScroll(_castFirstFocusNode);
    attachAutoScroll(_crewFirstFocusNode);
    attachAutoScroll(_similarFirstFocusNode);
    attachAutoScroll(_seasonsFirstFocusNode);
    attachAutoScroll(_episodesFirstFocusNode);
    attachAutoScroll(_episodesCurrentFocusNode);
    attachAutoScroll(_booksFirstFocusNode);

    for (final cat in extraCategoriesOrder) {
      final node = FocusNode(debugLabel: 'modernFeatureFirst_$cat');
      node.onKeyEvent = leftToSidebarHandler;
      _featuresFirstFocusNodes[cat] = node;
    }
    _collectionSortFocusNode.onKeyEvent = (node, event) {
      if (event is KeyDownEvent) {
        if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
          if (_focusFirstTrack(_vm.collectionPlaylistItems)) {
            return KeyEventResult.handled;
          }
        } else if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
          _focusSelectedTab();
          return KeyEventResult.handled;
        }
      }
      return leftToSidebarHandler(node, event);
    };

    _builtForCardCopy = _vm.isCardCopy;
    _vm.addListener(_onViewModelChanged);
    _scrollController.addListener(_onScroll);
    // With Expanded Tabs off the tabs start collapsed on every platform and are
    // opened by clicking; Seasons always start expanded.
    _selectedTab = (_expandedTabs || _vm.item?.type == 'Season') ? 0 : -1;
    if (PlatformDetection.isTV) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || !canClaimInitialFocus(context)) return;
        widget.initialFocusNode?.requestFocus();
      });
      NavigationLayout.focusDetailsPlayButtonNotifier.value = widget.initialFocusNode;
    }
    _loadStudioLogos();
    Future<void>.microtask(() {
      if (mounted) _selectRandomBackdrop();
    });
  }

  @override
  void didUpdateWidget(ModernDetailContent oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.viewModel.item?.id != oldWidget.viewModel.item?.id) {
      _playlistSortBy = LibrarySortBy.playlistOrder;
      _playlistSortDirection = SortDirection.ascending;
      _playlistPlayedFilter = PlayedStatusFilter.all;
      _playlistFavoriteFilter = false;
      _playlistMediaTypeFilter = null;
      _playlistRandomSeed = null;
    }
    if (widget.initialFocusNode != oldWidget.initialFocusNode && PlatformDetection.isTV) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || !canClaimInitialFocus(context)) return;
        widget.initialFocusNode?.requestFocus();
      });
      NavigationLayout.focusDetailsPlayButtonNotifier.value = widget.initialFocusNode;
    }
    Future<void>.microtask(() {
      if (mounted) _selectRandomBackdrop();
    });
  }

  void _onScroll() {
    if (!mounted) return;

    // Ahead of the isTV return below, so a D-pad walk down a collection pulls
    // the next page the same way a touch scroll does.
    if (_vm.item?.type == 'BoxSet' && _scrollController.hasClients) {
      final pos = _scrollController.position;
      final maxExtent = pos.maxScrollExtent;
      if (pos.pixels > maxExtent - 400 &&
          maxExtent > _boxSetLastTriggerMaxExtent) {
        _boxSetLastTriggerMaxExtent = maxExtent;
        _vm.loadMoreCollectionItems();
        _vm.loadMorePlaylistItems();
      }
    }

    _toggleNavbar();
  }

  void _toggleNavbar() {
    if (PlatformDetection.isTV) return;
    final scrolledDown = _scrollController.offset > 50.0;
    if (scrolledDown && _showNavbarState) {
      _showNavbarState = false;
      widget.onToggleNavbar?.call(false);
    } else if (!scrolledDown && !_showNavbarState) {
      _showNavbarState = true;
      widget.onToggleNavbar?.call(true);
    }
  }

  void _onViewModelChanged() {
    if (mounted) {
      // A new collection, or one whose list restarted after a sort change,
      // needs the trigger to fire again from wherever the scroll now sits.
      if (_vm.item?.type == 'BoxSet' &&
          (_vm.state == ItemDetailState.loading || _vm.playlistItems.isEmpty)) {
        _boxSetLastTriggerMaxExtent = -1;
      }
      setState(() {});
      if (_vm.item?.type == 'BoxSet') {
        WidgetsBinding.instance.addPostFrameCallback((_) => _loadWhileShort());
      }
      _loadStudioLogos();
      Future<void>.microtask(() {
        if (mounted) _selectRandomBackdrop();
      });
    }
  }

  @override
  void dispose() {
    if (NavigationLayout.focusDetailsPlayButtonNotifier.value == widget.initialFocusNode) {
      NavigationLayout.focusDetailsPlayButtonNotifier.value = null;
    }
    _vm.removeListener(_onViewModelChanged);
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    for (final node in _trackFocusNodes.values) {
      node.dispose();
    }
    for (final node in _tabFocusNodes) {
      node.dispose();
    }
    _upNextFocusNode.dispose();
    _actionRowRightFocusNode.dispose();
    _extraFirstFocusNode.dispose();
    _artistFocusNode.dispose();
    _audioShowAllFocusNode.dispose();
    _subtitleShowAllFocusNode.dispose();
    _directPlayRetryFocusNode.dispose();
    _detailsTabFocusNode.dispose();
    _castFirstFocusNode.dispose();
    _crewFirstFocusNode.dispose();
    _studiosFirstFocusNode.dispose();
    _chaptersFirstFocusNode.dispose();
    _similarFirstFocusNode.dispose();
    _reviewsFirstFocusNode.dispose();
    _gridFirstFocusNode.dispose();
    _collectionSortFocusNode.dispose();
    _playlistSortFocusNode.dispose();
    _playlistFilterFocusNode.dispose();
    _playlistClearFiltersFocusNode.dispose();
    _moviesFirstFocusNode.dispose();
    _seriesFirstFocusNode.dispose();
    _otherFirstFocusNode.dispose();
    _collectionFirstFocusNode.dispose();
    _seasonsFirstFocusNode.dispose();
    _episodesFirstFocusNode.dispose();
    _episodesCurrentFocusNode.dispose();
    _overviewFocusNode.dispose();
    _booksFirstFocusNode.dispose();
    _personMoviesFirstFocusNode.dispose();
    _personSeriesFirstFocusNode.dispose();
    _personSeerrAppearancesFirstFocusNode.dispose();
    _seerrChipsFocusNode.dispose();
    _seerrRecommendationsFocusNode.dispose();
    _seerrSimilarFocusNode.dispose();
    _seerrBannerFocusNode.dispose();
    _personSeerrCrewCreditsFirstFocusNode.dispose();
    for (final node in _boxSetHeadingFocusNodes.values) {
      node.dispose();
    }
    for (final node in _boxSetRowFirstFocusNodes.values) {
      node.dispose();
    }
    for (final node in _collectionRowFocusNodes.values) {
      node.dispose();
    }
    _collectionRowFocusNodes.clear();
    for (final node in _featuresFirstFocusNodes.values) {
      node.dispose();
    }
    _featuresFirstFocusNodes.clear();
    super.dispose();
  }

  // Fetch the item's production companies from TMDB so the Studios tab can show
  // real studio logos. Needs the user's TMDB API key; without it or on failure
  // the tab falls back to Jellyfin studio names.
  Future<void> _loadStudioLogos() async {
    final item = _vm.item;
    if (item == null || _tmdbStudiosItemId == item.id) return;
    _tmdbStudiosItemId = item.id;
    if (_tmdbStudios.isNotEmpty && mounted) {
      setState(() => _tmdbStudios = const []);
    }

    final tmdbId = item.tmdbId;
    final tmdbType = TmdbRepository.tmdbMediaTypeForItemType(item.type);
    final pluginAvailable = GetIt.instance<PluginSyncService>().pluginAvailable;
    if (tmdbType == null || tmdbId == null || !pluginAvailable) return;

    final companies = await GetIt.instance<TmdbRepository>().getProductionCompanies(
      tmdbId: tmdbId,
      type: tmdbType,
    );
    // The page may have moved on to another item while this one was asked for.
    if (!mounted || companies == null || _tmdbStudiosItemId != item.id) return;
    setState(() => _tmdbStudios = companies);
  }

  /// Right of the action buttons goes to the Up Next card when it's present,
  /// otherwise into the tab rail.
  void _focusRightOfActions() {
    if (_upNextFocusNode.context?.mounted == true) {
      _upNextFocusNode.requestFocus();
    } else {
      _focusSelectedTab();
    }
  }

  FocusNode _tabNode(int index) {
    while (_tabFocusNodes.length <= index) {
      final i = _tabFocusNodes.length;
      final node = FocusNode(debugLabel: 'tab_$i');
      if (PlatformDetection.isTV || PlatformDetection.useDesktopUi) {
        node.addListener(() {
          if (!node.hasFocus || !mounted) return;
          // Expanded Tabs makes focus follow selection like the search pill.
          // Otherwise the tab opens only when the user presses select or clicks.
          if (_expandedTabs && _selectedTab != i) _selectTab(i);
        });
      }
      _tabFocusNodes.add(node);
    }
    return _tabFocusNodes[index];
  }

  /// The picked tab, or the first one while none is picked.
  FocusNode get _entryTabNode => _tabNode(max(_selectedTab, 0));

  bool _focusSelectedTab() {
    // With every tab hidden there's no tab bar to land on.
    final node = _entryTabNode;
    if (node.context?.mounted != true) return false;
    node.requestFocus();
    return true;
  }

  /// Where Down from the action buttons goes. Null when every tab is hidden or
  /// empty, since the tab bar isn't built then and a node it never attached
  /// would send Down up to the navbar instead.
  FocusNode? _tabBarDownTarget(List<_ModernTab> tabs) =>
      tabs.isEmpty ? null : _entryTabNode;

  // Moves D-pad focus into the first track of the track list, using the same
  // focus node the DetailTrackList attaches to that row. Returns false when
  // that row isn't on screen.
  bool _focusFirstTrack([List<AggregatedItem>? tracksOverride]) {
    final list = tracksOverride ?? _vm.tracks;
    if (list.isEmpty) return false;
    final firstTrack = list.first;
    final rawId = firstTrack.rawData['PlaylistItemId']?.toString();
    final firstTrackId =
        (rawId != null && rawId.isNotEmpty) ? rawId : firstTrack.id;
    final node = _trackFocusNodes.putIfAbsent(firstTrackId, () => FocusNode());
    if (node.context?.mounted != true) return false;
    node.requestFocus();
    return true;
  }

  void _onTabBarNavigateDown(int tabIndex) {
    if (_vm.item == null) return;
    _tabPickedByUser = true;
    if (_selectedTab != tabIndex) {
      _selectTab(tabIndex);
    } else if (selecting && super.focusLastCard()) {
      return;
    }
    Future.delayed(const Duration(milliseconds: 50), () {
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      final tabs = _tabsFor(_vm.item!, l10n);
      if (tabIndex >= 0 && tabIndex < tabs.length) {
        final tab = tabs[tabIndex];
        if (tab.id.startsWith('extra_')) {
          final cat = tab.id.substring('extra_'.length);
          _featuresFirstFocusNodes[cat]?.requestFocus();
        } else {
          switch (tab.id) {
            case 'cast':
              _castFirstFocusNode.requestFocus();
              break;
            case 'crew':
              _crewFirstFocusNode.requestFocus();
              break;
            case 'studios':
              _studiosFirstFocusNode.requestFocus();
              break;
            case 'chapters':
              _chaptersFirstFocusNode.requestFocus();
              break;
            case 'details':
              _detailsTabFocusNode.requestFocus();
              break;
            case 'similar':
              _similarFirstFocusNode.requestFocus();
              break;
            case 'reviews':
              _reviewsFirstFocusNode.requestFocus();
              break;
            case 'collections':
              if (_vm.parentCollections.length == 1) {
                _collectionFirstFocusNode.requestFocus();
              } else if (_vm.parentCollections.isNotEmpty) {
                _collectionRowFocusNodeFor(_vm.parentCollections.first.id).requestFocus();
              }
              break;
            case 'seasons':
              _seasonsFirstFocusNode.requestFocus();
              break;
            case 'episodes':
              // Opens on the episode being viewed when it isn't the first one.
              (_episodesCurrentFocusNode.context?.mounted == true
                      ? _episodesCurrentFocusNode
                      : _episodesFirstFocusNode)
                  .requestFocus();
              break;
            case 'movies':
              if (_vm.item?.type == 'BoxSet') {
                _moviesFirstFocusNode.requestFocus();
              } else {
                _personMoviesFirstFocusNode.requestFocus();
              }
              break;
            case 'series':
              if (_vm.item?.type == 'BoxSet') {
                _seriesFirstFocusNode.requestFocus();
              } else {
                _personSeriesFirstFocusNode.requestFocus();
              }
              break;
            case 'books':
              _booksFirstFocusNode.requestFocus();
            case 'other':
              _otherFirstFocusNode.requestFocus();
              break;
            case 'seerr':
              final pieces = SeerrDetailPieces.resolve(
                seerrItemTabState(_vm),
                _sections,
                l10n,
              );
              _seerrTabChain(pieces).firstOrNull?.requestFocus();
              break;
            case 'seerrAppearances':
              _personSeerrAppearancesFirstFocusNode.requestFocus();
              break;
            case 'seerrCrewContributions':
              _personSeerrCrewCreditsFirstFocusNode.requestFocus();
              break;
            case 'albums':
            case 'appearances':
            case 'guestAppearances':
            case 'musicVideos':
              _gridFirstFocusNode.requestFocus();
              break;
            case 'tracks':
              _focusFirstTrack();
              break;
            case 'playlist':
              if (_collectionSortFocusNode.context?.mounted == true) {
                _collectionSortFocusNode.requestFocus();
              } else {
                _focusFirstTrack(_vm.collectionPlaylistItems);
              }
              break;
          }
        }
      }
    });
  }

  bool _isAudiobook(AggregatedItem item) =>
      item.type == 'AudioBook' ||
      (item.type == 'Book' && item.rawData['MediaType'] == 'Audio');

  String? _getAuthorName(AggregatedItem item) {
    if (item.artists.isNotEmpty) {
      return item.artists.join(', ');
    }
    if (item.albumArtist != null && item.albumArtist!.trim().isNotEmpty) {
      return item.albumArtist!.trim();
    }
    if (item.albumArtists.isNotEmpty) {
      final name = item.albumArtists.first['Name'] as String?;
      if (name != null && name.trim().isNotEmpty) return name.trim();
    }
    if (item.seriesName != null && item.seriesName!.trim().isNotEmpty) {
      return item.seriesName!.trim();
    }
    final rawAuthor =
        item.rawData['Author'] as String? ?? item.rawData['Writer'] as String?;
    if (rawAuthor != null && rawAuthor.trim().isNotEmpty) return rawAuthor.trim();

    final people = item.people;
    for (final p in people) {
      final role = p['Type']?.toString() ?? p['Role']?.toString() ?? '';
      if (role == 'Author' || role == 'Writer') {
        final name = p['Name'] as String?;
        if (name != null && name.trim().isNotEmpty) return name.trim();
      }
    }
    return null;
  }

  /// The tabs [item] has something to show in. A section the viewer switched
  /// off counts as one with nothing in it, so its tab goes the same way.
  List<_ModernTab> _tabsFor(AggregatedItem item, AppLocalizations l10n) {
    final sections = _sections;
    final hasCast = sections.shows(DetailSection.cast) && _vm.actors.isNotEmpty;
    final cast = _ModernTab('cast', l10n.castMembers, _castTab);
    final seerrState = seerrItemTabState(_vm);
    final seerrPieces = SeerrDetailPieces.resolve(seerrState, sections, l10n);
    final seerrTab = seerrState == null || !seerrPieces.hasAny
        ? null
        : _ModernTab(
            'seerr',
            GetIt.instance<SeerrPreferences>().labelOrDefault(l10n.seerr),
            (context, item) => _seerrTab(context, seerrState, seerrPieces),
          );

    final hasReviews =
        sections.shows(DetailSection.reviews) && _vm.reviews.isNotEmpty;
    final reviews = _ModernTab('reviews', l10n.reviews, (_, _) => _reviewsTab());
    final hasCrew = sections.shows(DetailSection.crew) &&
        (_vm.directors.isNotEmpty || _vm.writers.isNotEmpty);
    final hasStudios =
        sections.shows(DetailSection.studios) && item.studios.isNotEmpty;
    final crew = _ModernTab('crew', l10n.crewSection, _crewTab);
    final studios = _ModernTab('studios', l10n.studios, _studiosTab);

    // A title that isn't in the library has no episodes to list, no chapters,
    // no extras and no file to describe, so the rest would all be empty.
    if (_vm.isSeerrOnly) {
      // A collection only in Seerr lists its titles, every one of them missing.
      final titles = item.type == 'BoxSet'
          ? _vm.missingCollectionItems
          : const <AggregatedItem>[];
      return [
        // Each season card asks Seerr for that season.
        if (item.type == 'Series' && _vm.seasons.isNotEmpty)
          _ModernTab('seasons', l10n.seasons, _seasonsTab),
        if (titles.isNotEmpty)
          _ModernTab(
            'movies',
            l10n.movies,
            (context, item) => _mediaGrid(
              context,
              titles,
              firstFocusNode: _moviesFirstFocusNode,
            ),
          ),
        if (hasCast) cast,
        if (hasCrew) crew,
        if (hasStudios) studios,
        if (hasReviews) reviews,
        ?seerrTab,
      ];
    }

    final hasChapters =
        sections.shows(DetailSection.chapters) && item.chapters.isNotEmpty;
    final hasSimilar =
        sections.shows(DetailSection.moreLikeThis) && _vm.similar.isNotEmpty;
    final hasCollections = sections.shows(DetailSection.collections) &&
        _vm.parentCollections.isNotEmpty;
    final showDetails = sections.shows(DetailSection.mediaInfo);

    final List<_ModernTab> extraTabs = [];
    if (sections.shows(DetailSection.extras)) {
      _vm.pickSeason(_vm.nextUpSeason);
      for (final group in groupExtras(_vm.extras, l10n)) {
        extraTabs.add(_ModernTab(
          'extra_${group.key}',
          group.label,
          (context, item) => _extrasTab(context, item, group.items, _featuresFirstFocusNodes[group.key]),
        ));
      }
    }

    final chapters = _ModernTab('chapters', l10n.chapters, _chaptersTab);
    final details = _ModernTab('details', l10n.details, _detailsTab);
    final similar = _ModernTab('similar', l10n.similar, (_, _) => _similarTab(context, _vm.similar));

    switch (item.type) {
      case 'Series':
        return [
          _ModernTab('seasons', l10n.seasons, _seasonsTab),
          _ModernTab('episodes', l10n.episodes, _seriesEpisodesTab),
          if (hasCast) cast,
          if (hasCrew) crew,
          if (hasStudios) studios,
          if (hasChapters) chapters,
          ...extraTabs,
          if (hasCollections)
            _ModernTab(
              'collections',
              l10n.collections,
              (context, item) => _collectionsTab(context, item),
            ),
          if (hasSimilar) similar,
          if (hasReviews) reviews,
          ?seerrTab,
        ];
      case 'Season':
        return [
          _ModernTab('episodes', l10n.episodes, _episodeListTab),
          if (hasCast) cast,
          if (hasCrew) crew,
          if (hasStudios) studios,
          if (hasChapters) chapters,
          ...extraTabs,
          if (hasSimilar) similar,
        ];
      case 'Episode':
        return [
          // On an episode this lists the rest of its season, which is the
          // More episodes section. A season's own list is the page itself.
          if (sections.shows(DetailSection.moreEpisodes))
            _ModernTab('episodes', l10n.episodes, _episodeListTab),
          if (hasCast) cast,
          if (hasCrew) crew,
          if (hasStudios) studios,
          if (hasChapters) chapters,
          if (showDetails) details,
          ...extraTabs,
          if (hasSimilar) similar,
        ];
      case 'BookSeries':
        final booksList = _vm.seriesBooks;
        return [
          _ModernTab('books', l10n.books, (context, item) => _mediaGrid(context, booksList, firstFocusNode: _booksFirstFocusNode)),
        ];
      case 'MusicAlbum':
      case 'Playlist':
      case 'AudioBook':
        return [
          if (_vm.tracks.isNotEmpty) _ModernTab('tracks', l10n.trackList, _tracksTab),
          if (showDetails) details,
          if (hasSimilar) similar,
        ];
      case 'MusicArtist':
        return [
          if (_vm.albums.isNotEmpty)
            _ModernTab(
              'albums',
              artistAlbumsTitle(l10n, _vm.albums),
              (_, _) => _itemGrid(_vm.albums, aspectRatio: 1.0),
            ),
          if (hasSimilar) similar,
        ];
      case 'Person':
        final movies = _sortJellyfinItems(_vm.filmographyMovies);
        final series = _sortJellyfinItems(_vm.filmographySeries);
        final guestEpisodes = _vm.filmographyGuestEpisodes;
        final showsGuest = sections.shows(DetailSection.guestAppearances);
        final showsMusicVideos = sections.shows(DetailSection.musicVideos);
        final guest = showsGuest ? _sortJellyfinItems(guestEpisodes) : const <AggregatedItem>[];
        final musicVideos = showsMusicVideos
            ? _sortJellyfinItems(_vm.filmographyMusicVideos)
            : const <AggregatedItem>[];
        // Falling back to everything can't bring back a hidden kind.
        final hiddenIds = {
          if (!showsGuest) for (final e in guestEpisodes) e.id,
          if (!showsMusicVideos) for (final v in _vm.filmographyMusicVideos) v.id,
        };
        final everything = _vm.filmography.where((i) => !hiddenIds.contains(i.id)).toList();
        final hasSeerrAppearances = sections.shows(DetailSection.seerrPersonAppearances) &&
            (_vm.seerrCredits?.cast.isNotEmpty ?? false);
        final hasSeerrCrewCredits = sections.shows(DetailSection.seerrPersonCrew) &&
            (_vm.seerrCredits?.crew.isNotEmpty ?? false);
        final sortedSeerrAppearances = hasSeerrAppearances ? arrangeSeerrCredits(_vm.seerrCredits!.cast, widget.prefs, isCrew: false) : const <SeerrDiscoverItem>[];
        final sortedSeerrCrewCredits = hasSeerrCrewCredits ? arrangeSeerrCredits(_vm.seerrCredits!.crew, widget.prefs, isCrew: true) : const <SeerrDiscoverItem>[];
        return [
          if (movies.isNotEmpty)
            _ModernTab('movies', l10n.movies, (context, item) => _moviesTab(context, movies)),
          if (series.isNotEmpty)
            _ModernTab('series', l10n.series, (context, item) => _seriesTab(context, series)),
          if (guest.isNotEmpty)
            _ModernTab('guestAppearances', l10n.guestAppearances, (_, _) => _itemGrid(guest)),
          if (musicVideos.isNotEmpty)
            _ModernTab('musicVideos', l10n.musicVideos, (_, _) => _itemGrid(musicVideos)),
          if (sortedSeerrAppearances.isNotEmpty)
            _ModernTab('seerrAppearances', seerrBrand(l10n.appearancesSeerr), (context, item) => _seerrAppearancesTab(context, sortedSeerrAppearances)),
          if (sortedSeerrCrewCredits.isNotEmpty)
            _ModernTab('seerrCrewContributions', seerrBrand(l10n.crewContributionsSeerr), (context, item) => _seerrCrewCreditsTab(context, sortedSeerrCrewCredits)),
          if (movies.isEmpty && series.isEmpty && guest.isEmpty && musicVideos.isEmpty && sortedSeerrAppearances.isEmpty && sortedSeerrCrewCredits.isEmpty && everything.isNotEmpty)
            _ModernTab('appearances', l10n.appearances, (_, _) => _itemGrid(_sortJellyfinItems(everything))),
        ];
      case 'BoxSet':
        return [
          for (final (id, title, titles)
              in playlistOrderGroups(_vm, widget.prefs, l10n))
            _ModernTab(
              id,
              title,
              (context, item) => _mediaGrid(
                context,
                titles,
                firstFocusNode: switch (id) {
                  'movies' => _moviesFirstFocusNode,
                  'series' => _seriesFirstFocusNode,
                  _ => _otherFirstFocusNode,
                },
                collectionGroup: id,
              ),
            ),
          if (hasCast) _ModernTab('cast', l10n.castMembers, _boxSetCastTab),
          if (hasCrew) _ModernTab('crew', l10n.crewSection, _boxSetCrewTab),
          if (hasStudios) studios,
          // Placed last so movie-only collections still open on Movies.
          if (sections.shows(DetailSection.playlistOrder))
            _ModernTab(
              'playlist',
              l10n.playlist,
              (context, item) {
                final hasPlaylistItems = _vm.playlistItems.isNotEmpty;
                if (_vm.playlistSortRefreshing ||
                    (_vm.playlistIndexBuilding && !hasPlaylistItems)) {
                  return const Center(child: CircularProgressIndicator());
                }

                final listWidget = DetailTrackList(
                  tracks: _vm.collectionPlaylistItems,
                  imageApi: _vm.imageApi,
                  isPlaylist: true,
                  getFocusNode: (id) =>
                      _trackFocusNodes.putIfAbsent(id, () => FocusNode()),
                  onPlayTrack: (index) => _playPlaylistTrack(context, index),
                  onPlayTrackFromStart: (index) =>
                      _playPlaylistTrack(context, index, fromStart: true),
                  reorderable: hasPlaylistItems && _vm.collectionSort == CollectionSortOption.custom,
                  onReorder: hasPlaylistItems
                      ? (oldIndex, newIndex) {
                          var target = newIndex;
                          if (target > oldIndex) {
                            target -= 1;
                          }
                          _vm.reorderCollectionPlaylistItem(oldIndex, target);
                        }
                      : null,
                  onMoveUp: hasPlaylistItems
                      ? (index) => _vm.reorderCollectionPlaylistItem(index, index - 1)
                      : null,
                  onMoveDown: hasPlaylistItems
                      ? (index) => _vm.reorderCollectionPlaylistItem(index, index + 1)
                      : null,
                  onFirstTrackUp: () => _collectionSortFocusNode.requestFocus(),
                  onTrackFocused: widget.onBackdropItemFocused,
                );

                return Focus(
                  canRequestFocus: false,
                  onFocusChange: (focused) {
                    if (focused && mounted) {
                      widget.onToggleNavbar?.call(false);
                    } else if (!focused && mounted) {
                      widget.onToggleNavbar?.call(true);
                    }
                  },
                  onKeyEvent: (node, event) {
                    return KeyEventResult.ignored;
                  },
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 800),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12.0),
                            child: Row(
                              children: [
                                FocusableToolbarButton(
                                  icon: Icons.sort_rounded,
                                  focusNode: _collectionSortFocusNode,
                                  tooltip: l10n.playlistSortOptions,
                                  onTap: () => showCollectionSortDialog(context, vm: _vm),
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  l10n.sortCurrent(getCollectionSortLabel(_vm.collectionSort, l10n)),
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                        color: Colors.white70,
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          listWidget,
                          // Phase 3: page loading footer spinner.
                          if (_vm.playlistLoadingMore)
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 16),
                              child: Center(child: CircularProgressIndicator()),
                            ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
        ];

      default:
        return [
          if (hasCast) cast,
          if (hasCrew) crew,
          if (hasStudios) studios,
          if (hasChapters) chapters,
          if (showDetails) details,
          ...extraTabs,
          if (hasCollections)
            _ModernTab(
              'collections',
              l10n.collections,
              (context, item) => _collectionsTab(context, item),
            ),
          if (hasSimilar) similar,
          if (hasReviews) reviews,
          ?seerrTab,
        ];
    }
  }

  /// Body for a reserved tab with nothing in it yet: the placeholder row while
  /// the fetch is out, then the message once it has come back empty, since a
  /// shimmer that outlives the fetch reads as a row still on its way. Up goes
  /// back to the tab bar so neither one is a focus dead end.
  Widget _reservedTabBody({
    required FocusNode focusNode,
    required bool loaded,
    required String emptyMessage,
    required double cardWidth,
    required double heightRatio,
  }) {
    return Focus(
      focusNode: focusNode,
      onKeyEvent: (node, event) {
        if (event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.arrowUp) {
          _focusSelectedTab();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: loaded
          ? Padding(
              padding: const EdgeInsets.symmetric(vertical: 32),
              child: Center(
                child: Text(
                  emptyMessage,
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: Colors.white70),
                ),
              ),
            )
          : Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 24),
              child: SkeletonHomeRow(
                cardWidth: cardWidth,
                imageHeight: cardWidth * heightRatio,
                isModern: true,
              ),
            ),
    );
  }

  Widget _seasonsTab(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    if (_vm.seasons.isEmpty) {
      return _reservedTabBody(
        focusNode: _seasonsFirstFocusNode,
        loaded: _vm.seasonsLoaded,
        emptyMessage: l10n.noItemsLoaded(l10n.seasons),
        cardWidth: _landscape ? 150.0 : 120.0,
        heightRatio: 1.5,
      );
    }
    final textTheme = Theme.of(context).textTheme;
    final counts = _episodeCountsBySeason();
    final showPosterUrl = _imageUrl(item);
    final watchedBehavior =
        widget.prefs.get(UserPreferences.watchedIndicatorBehavior);
    // Determine which season contains the "next up" episode, mirroring the
    // episode-card logic: prefer _vm.nextUp.seasonId, fall back to the first
    // unplayed episode's seasonId so the cyan border always renders correctly.
    final nextUpSeasonId = _vm.nextUp?.seasonId ??
        _vm.seriesEpisodes.firstWhereOrNull((e) => !e.isPlayed)?.seasonId;
    final seerrSeasonStatus = seerrItemSeasonStatus(_vm);
    // Set only for a series with no season to open, where the card offers to
    // request that season instead.
    final seerrOnlyVm = _vm.isSeerrOnly ? _vm.seerr : null;
    SeasonCard buildSeasonCard(
      int i, {
      double? width,
      double? height,
      bool topRow = true,
    }) {
      final season = _vm.seasons[i];
      final seasonEpisodes = _vm.seriesEpisodes
          .where(
            (e) =>
                e.seasonId == season.id ||
                (season.indexNumber != null &&
                    e.parentIndexNumber == season.indexNumber),
          )
          .toList(growable: false);
      final unplayed = seasonEpisodes.where((e) => !e.isPlayed).length;
      final isFullyPlayed =
          season.isPlayed || (seasonEpisodes.isNotEmpty && unplayed == 0);
      final remaining = isFullyPlayed
          ? 0
          : (seasonEpisodes.isNotEmpty
              ? unplayed
              : (season.unplayedItemCount ?? 0));
      final showsIndicator = showsWatchedIndicator(
        behavior: watchedBehavior,
        isPlayed: isFullyPlayed,
        itemType: 'Season',
        unplayedCount: remaining,
      );

      return SeasonCard(
        posterBadgeItemId: seerrOnlyVm != null ? null : season.id,
        seerrStatus: seerrSeasonStatus[season.indexNumber],
        badge: AnimeSeasonAudioBadge(
          seriesId: season.seriesId,
          seasonId: season.id,
          scale: 0.85,
          padding: seerrOnlyVm != null
              ? EdgeInsets.zero
              : const EdgeInsets.only(bottom: 4),
        ),
        title: season.name,
        subtitle: l10n.episodeCount(
          counts[season.id] ?? season.childCount ?? 0,
        ),
        imageUrl: _imageUrl(season) ?? showPosterUrl,
        isFallbackImage: _imageUrl(season) == null,
        landscape: _landscape,
        isNextUp: season.id == nextUpSeasonId,
        isPlayed: showsIndicator && isFullyPlayed,
        unplayedCount: showsIndicator && !isFullyPlayed ? remaining : null,
        onNavigateUp: topRow ? _focusSelectedTab : null,
        focusNode: i == 0 ? _seasonsFirstFocusNode : null,
        width: width,
        height: height,
        autoScroll: true,
        onTap: () => seerrOnlyVm != null
            ? showSeerrSeasonRequestDialog(
                context,
                seerrOnlyVm,
                season.indexNumber ?? 0,
              )
            : context.push(
                Destinations.item(
                  season.id,
                  serverId: season.serverId,
                ),
              ),
      );
    }
    final seasonLabelStyle = textTheme.labelMedium?.copyWith(
      color: Colors.white70,
      fontWeight: FontWeight.bold,
      letterSpacing: 1.0,
      fontSize: 10,
    );
    // Centered when it fits, horizontally scrollable when the name is longer
    // than the card, so a long season name never wraps to a second line.
    Widget seasonLabel(int i, double viewportWidth) => SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: ConstrainedBox(
            constraints: BoxConstraints(minWidth: viewportWidth),
            child: Text(
              _vm.seasons[i].name.toUpperCase(),
              maxLines: 1,
              softWrap: false,
              style: seasonLabelStyle,
              textAlign: TextAlign.center,
            ),
          ),
        );
    final child = LayoutBuilder(
      builder: (context, constraints) {
        const spacing = 12.0;
        final columns = (constraints.maxWidth / (_landscape ? 160.0 : 130.0))
            .floor()
            .clamp(3, _landscape ? 8 : 6);
        final cardWidth =
            ((constraints.maxWidth - spacing * (columns - 1)) / columns)
                .floorToDouble();
        final cardHeight = cardWidth * 1.5;
        return Wrap(
          spacing: spacing,
          runSpacing: 16,
          children: [
            for (var i = 0; i < _vm.seasons.length; i++)
              SizedBox(
                width: cardWidth,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    seasonLabel(i, cardWidth),
                    const SizedBox(height: 6),
                    buildSeasonCard(
                      i,
                      width: cardWidth,
                      height: cardHeight,
                      topRow: i < columns,
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );

    return Focus(
      canRequestFocus: false,
      onFocusChange: (focused) {
        if (focused && mounted) {
          widget.onToggleNavbar?.call(false);
        } else if (!focused && mounted) {
          widget.onToggleNavbar?.call(true);
        }
      },
      child: Padding(
        padding: const EdgeInsets.only(bottom: 32),
        child: child,
      ),
    );
  }

  Widget _episodeListTab(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    if (_vm.episodes.isEmpty) {
      return _reservedTabBody(
        focusNode: _episodesFirstFocusNode,
        loaded: _vm.episodesLoaded,
        emptyMessage: l10n.noEpisodesLoaded,
        cardWidth: _landscape ? 240.0 : 180.0,
        heightRatio: 9 / 16,
      );
    }
    // An episode marks itself. A season page has no next up loaded, so it
    // marks its first unplayed episode.
    final activeId = item.type == 'Episode'
        ? item.id
        : _vm.nextUp?.id ??
            _vm.episodes.firstWhereOrNull((e) => !e.isPlayed)?.id;

    return Focus(
      canRequestFocus: false,
      onFocusChange: (focused) {
        if (focused && mounted) {
          widget.onToggleNavbar?.call(false);
        } else if (!focused && mounted) {
          widget.onToggleNavbar?.call(true);
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < _vm.episodes.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: DetailEpisodeCard(
                episode: _vm.episodes[i],
                imageApi: _vm.imageApi,
                onChanged: () => _vm.load(),
                isActive: _vm.episodes[i].id == activeId,
                isOnScreen: _vm.episodes[i].id == item.id,
                contextSeasonId: _vm.effectiveSeasonId,
                replacePage: item.type == 'Episode',
                focusNode: i == 0
                    ? _episodesFirstFocusNode
                    : _vm.episodes[i].id == item.id
                        ? _episodesCurrentFocusNode
                        : null,
                onKeyEvent: i == 0
                    ? (node, event) {
                        if (event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.arrowUp) {
                          _focusSelectedTab();
                          return KeyEventResult.handled;
                        }
                        return KeyEventResult.ignored;
                      }
                    : null,
              ),
            ),
        ],
      ),
    );
  }

  Map<String, int> _episodeCountsBySeason() {
    final counts = <String, int>{};
    for (final e in _vm.seriesEpisodes) {
      final id = e.seasonId;
      if (id == null) continue;
      counts[id] = (counts[id] ?? 0) + 1;
    }
    return counts;
  }

  final Set<int> _expandedSeasons = {};
  bool _initializedExpandedSeasons = false;

  /// Once per opening of the tab. Runs after the tab's own scroll to its
  /// content, which it replaces.
  void _scrollToNextUpEpisode() {
    if (!_showNextUpEpisode) return;
    _showNextUpEpisode = false;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final context = _nextUpEpisodeKey.currentContext;
      // A tab focused while the episodes loaded has to stay in view.
      if (!mounted ||
          context == null ||
          _tabFocusNodes.any((node) => node.hasFocus)) {
        return;
      }
      Scrollable.ensureVisible(
        context,
        alignment: 0.2,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    });
  }

  /// All episodes of a Series grouped into collapsible season containers.
  Widget _seriesEpisodesTab(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    final episodes = _vm.seriesEpisodes;
    if (episodes.isEmpty) {
      return _reservedTabBody(
        focusNode: _episodesFirstFocusNode,
        loaded: _vm.seriesEpisodesLoaded,
        emptyMessage: l10n.noEpisodesLoaded,
        cardWidth: _landscape ? 240.0 : 180.0,
        heightRatio: 9 / 16,
      );
    }
    final sorted = [...episodes]..sort(_vm.compareEpisodes);

    // Group by season
    final Map<int, List<AggregatedItem>> seasonGroups = {};
    for (final episode in sorted) {
      final s = _vm.seasonOf(episode);
      seasonGroups.putIfAbsent(s, () => []).add(episode);
    }

    if (!_initializedExpandedSeasons && seasonGroups.isNotEmpty) {
      _initializedExpandedSeasons = true;
      final nextUp = _vm.nextUp;
      final nextUpSeason = nextUp == null ? null : _vm.seasonOf(nextUp);
      if (nextUpSeason != null && seasonGroups.containsKey(nextUpSeason)) {
        _expandedSeasons.add(nextUpSeason);
      } else {
        _expandedSeasons.add(seasonGroups.keys.first);
      }
    }

    var nextUpKeyed = false;
    final children = <Widget>[];
    for (final entry in seasonGroups.entries) {
      final season = entry.key;
      final eps = entry.value;
      final isExpanded = _expandedSeasons.contains(season);
      final isFirst = children.isEmpty;

      children.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: FocusableWrapper(
            onNavigateUp: isFirst ? _focusSelectedTab : null,
            focusNode: isFirst ? _episodesFirstFocusNode : null,
            onSelect: () {
              setState(() {
                if (_expandedSeasons.contains(season)) {
                  _expandedSeasons.remove(season);
                } else {
                  _expandedSeasons.add(season);
                }
              });
            },
            borderRadius: 8,
            suppressFocusGlow: true,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  Icon(
                    isExpanded ? Icons.expand_more : Icons.chevron_right,
                    color: Colors.white70,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    season == 0
                        ? l10n.seasonNumber(season)
                        : _vm.seasonLabel(l10n, season),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    '(${eps.length})',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.white38,
                        ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      if (isExpanded) {
        children.add(
          Padding(
            padding: const EdgeInsets.only(left: 12, bottom: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: eps.map((episode) {
                final isNextUp = episode.id == _vm.nextUp?.id;
                // A list holding an episode twice gets one key.
                final keyed = isNextUp && !nextUpKeyed;
                if (keyed) {
                  nextUpKeyed = true;
                  _scrollToNextUpEpisode();
                }
                return Padding(
                  key: keyed ? _nextUpEpisodeKey : null,
                  padding: const EdgeInsets.only(bottom: 8),
                  child: DetailEpisodeCard(
                    episode: episode,
                    imageApi: _vm.imageApi,
                    onChanged: () => _vm.load(),
                    isActive: isNextUp,
                  ),
                );
              }).toList(),
            ),
          ),
        );
      }
    }
    // Next up isn't in an open season: the page isn't moved later on, when
    // the viewer opens it or next up changes.
    if (!nextUpKeyed) _showNextUpEpisode = false;

    return Focus(
      canRequestFocus: false,
      onFocusChange: (focused) {
        if (focused && mounted) {
          widget.onToggleNavbar?.call(false);
        } else if (!focused && mounted) {
          widget.onToggleNavbar?.call(true);
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }

  Widget _castTab(BuildContext context, AggregatedItem item) => Focus(
        canRequestFocus: false,
        onFocusChange: (focused) {
          if (focused && mounted) {
            widget.onToggleNavbar?.call(false);
          } else if (!focused && mounted) {
            widget.onToggleNavbar?.call(true);
          }
        },
        onKeyEvent: (node, event) {
          if (event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.arrowUp) {
            _focusSelectedTab();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: HorizontalScrollSection(
          title: '',
          contentSpacing: 0,
          builder: (context, controller) => DetailCastRow(
            people: _vm.actors,
            imageApi: _vm.imageApi,
            serverId: item.serverId,
            scrollController: controller,
            firstItemFocusNode: _castFirstFocusNode,
            onNavigateUp: _focusSelectedTab,
            onItemKeyEvent: (index, event) {
              if (event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.arrowRight && index == _vm.actors.length - 1) {
                return KeyEventResult.handled;
              }
              return KeyEventResult.ignored;
            },
          ),
        ),
      );

  Widget _crewTab(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    final isEpisode = item.type == 'Episode';
    final fallbackDirector = isEpisode ? l10n.episodeDirector : l10n.director;
    final fallbackWriter = isEpisode ? l10n.episodeWriter : l10n.writer;
    final Map<String, Map<String, dynamic>> merged = {};
    for (final d in _vm.directors) {
      final id = d['Id']?.toString() ?? d['Name']?.toString() ?? '';
      if (id.isEmpty) continue;
      final roleStr = d['Role']?.toString().trim();
      final role = (roleStr != null && roleStr.isNotEmpty) ? roleStr : fallbackDirector;
      merged[id] = {
        ...d,
        'Roles': <String>{role},
      };
    }
    for (final w in _vm.writers) {
      final id = w['Id']?.toString() ?? w['Name']?.toString() ?? '';
      if (id.isEmpty) continue;
      final roleStr = w['Role']?.toString().trim();
      final role = (roleStr != null && roleStr.isNotEmpty) ? roleStr : fallbackWriter;
      if (merged.containsKey(id)) {
        final roles = merged[id]!['Roles'] as Set<String>;
        roles.add(role);
      } else {
        merged[id] = {
          ...w,
          'Roles': <String>{role},
        };
      }
    }
    final crew = merged.values.map((person) {
      final roles = person['Roles'] as Set<String>;
      final normalizedRoles = roles.map((r) {
        final trimmed = r.trim();
        if (trimmed.isEmpty) return '';
        return trimmed.split(RegExp(r'[;,]'))
            .map((s) => s.trim())
            .where((s) => s.isNotEmpty)
            .map((s) {
              if (s == s.toUpperCase() && s.length > 1) {
                return s[0] + s.substring(1).toLowerCase();
              }
              return s;
            })
            .join('\n');
      }).expand((r) => r.split('\n')).where((r) => r.isNotEmpty).toSet();

      return {
        ...person,
        'Role': normalizedRoles.join('\n'),
      };
    }).toList();

    return Focus(
      canRequestFocus: false,
      onFocusChange: (focused) {
        if (focused && mounted) {
          widget.onToggleNavbar?.call(false);
        } else if (!focused && mounted) {
          widget.onToggleNavbar?.call(true);
        }
      },
      onKeyEvent: (node, event) {
        if (event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.arrowUp) {
          _focusSelectedTab();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: HorizontalScrollSection(
        title: '',
        contentSpacing: 0,
        builder: (context, controller) => DetailCastRow(
          people: crew,
          imageApi: _vm.imageApi,
          serverId: item.serverId,
          scrollController: controller,
          firstItemFocusNode: _crewFirstFocusNode,
          onNavigateUp: _focusSelectedTab,
          onItemKeyEvent: (index, event) {
            if (event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.arrowRight && index == crew.length - 1) {
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
        ),
      ),
    );
  }

  bool _initializedBoxSetCastExpanded = false;
  bool _initializedBoxSetCrewExpanded = false;
  final Set<String> _expandedCollectionCastItems = {};
  final Set<String> _expandedCollectionCrewItems = {};

  /// The box set's titles in playlist order, each with the people [peopleFor]
  /// gives it. Titles with nobody to show are left out, so focus moves between
  /// the ones that draw.
  List<(AggregatedItem, List<Map<String, dynamic>>)> _boxSetPeopleRows(
    List<Map<String, dynamic>>? Function(AggregatedItem) peopleFor,
  ) {
    return [
      for (final childItem
          in _inPlaylistOrder(_vm.collectionItems, _playlistPlaces(_vm)))
        if (peopleFor(childItem) case final people?) (childItem, people),
    ];
  }

  /// Cast members for one box set title, or null when it has no actors to show.
  List<Map<String, dynamic>>? _boxSetCastPeopleFor(AggregatedItem childItem) {
    final people = childItem.rawData['People'] as List?;
    if (people == null || people.isEmpty) return null;
    final childActors = people.cast<Map<String, dynamic>>().where((p) {
      final type = p['Type'] as String?;
      return type == 'Actor' || type == 'GuestStar';
    }).toList();
    return childActors.isEmpty ? null : childActors;
  }

  Widget _boxSetCastTab(BuildContext context, AggregatedItem item) {
    final renderable = _boxSetPeopleRows(_boxSetCastPeopleFor);

    if (!_initializedBoxSetCastExpanded && renderable.isNotEmpty) {
      _initializedBoxSetCastExpanded = true;
      _expandedCollectionCastItems.add(renderable.first.$1.id);
    }

    final children = <Widget>[];
    for (var i = 0; i < renderable.length; i++) {
      final (childItem, childActors) = renderable[i];

      final isExpanded = _expandedCollectionCastItems.contains(childItem.id);
      
      final headingNode = i == 0
          ? _castFirstFocusNode
          : _boxSetHeadingFocusNodes.putIfAbsent(childItem.id, () => FocusNode(debugLabel: 'heading_cast_${childItem.name}'));
      final rowFirstNode = _boxSetRowFirstFocusNodes.putIfAbsent(childItem.id, () => FocusNode(debugLabel: 'row_first_cast_${childItem.name}'));

      children.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: FocusableWrapper(
            focusNode: headingNode,
            onFocusChange: (focused) {
              if (focused && mounted) {
                Scrollable.ensureVisible(
                  context,
                  duration: const Duration(milliseconds: 150),
                  alignment: 0.3,
                );
              }
            },
            onNavigateLeft: () {
              final navbarPosition = widget.prefs.get(UserPreferences.navbarPosition);
              if (navbarPosition == NavbarPosition.left) {
                final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
                if (focusNavbar != null) {
                  focusNavbar();
                }
              }
            },
            onNavigateRight: () {}, // Cap on right
            onNavigateUp: () {
              if (i == 0) {
                _focusSelectedTab();
              } else {
                final prevItem = renderable[i - 1].$1;
                final prevExpanded = _expandedCollectionCastItems.contains(prevItem.id);
                if (prevExpanded) {
                  _boxSetRowFirstFocusNodes[prevItem.id]?.requestFocus();
                } else {
                  if (i - 1 == 0) {
                    _castFirstFocusNode.requestFocus();
                  } else {
                    _boxSetHeadingFocusNodes[prevItem.id]?.requestFocus();
                  }
                }
              }
            },
            onNavigateDown: () {
              if (isExpanded) {
                rowFirstNode.requestFocus();
              } else if (i < renderable.length - 1) {
                final nextItem = renderable[i + 1].$1;
                final nextNode = _boxSetHeadingFocusNodes.putIfAbsent(nextItem.id, () => FocusNode(debugLabel: 'heading_cast_${nextItem.name}'));
                nextNode.requestFocus();
              }
            },
            onSelect: () {
              setState(() {
                if (_expandedCollectionCastItems.contains(childItem.id)) {
                  _expandedCollectionCastItems.remove(childItem.id);
                } else {
                  _expandedCollectionCastItems.add(childItem.id);
                }
              });
            },
            borderRadius: 8,
            suppressFocusGlow: true,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  Icon(
                    isExpanded ? Icons.expand_more : Icons.chevron_right,
                    color: Colors.white70,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    childItem.name,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    '(${childActors.length})',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.white38,
                        ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      if (isExpanded) {
        children.add(
          Padding(
            padding: const EdgeInsets.only(left: 12, bottom: 12),
            child: Focus(
              canRequestFocus: false,
              onFocusChange: (focused) {
                if (focused && mounted) {
                  Scrollable.ensureVisible(
                    context,
                    duration: const Duration(milliseconds: 150),
                    alignment: 0.5,
                  );
                }
              },
              child: HorizontalScrollSection(
                title: '',
                contentSpacing: 0,
                builder: (context, controller) => DetailCastRow(
                  people: childActors,
                  imageApi: _vm.imageApi,
                  serverId: childItem.serverId,
                  scrollController: controller,
                  firstItemFocusNode: rowFirstNode,
                  onNavigateUp: () {
                    headingNode.requestFocus();
                  },
                  onItemKeyEvent: (index, event) {
                    if (event is KeyDownEvent || event is KeyRepeatEvent) {
                      if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
                        if (i < renderable.length - 1) {
                          final nextItem = renderable[i + 1].$1;
                          final nextNode = _boxSetHeadingFocusNodes.putIfAbsent(nextItem.id, () => FocusNode(debugLabel: 'heading_cast_${nextItem.name}'));
                          nextNode.requestFocus();
                        }
                        return KeyEventResult.handled;
                      } else if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
                        headingNode.requestFocus();
                        return KeyEventResult.handled;
                      } else if (event.logicalKey == LogicalKeyboardKey.arrowLeft && index == 0) {
                        final navbarPosition = widget.prefs.get(UserPreferences.navbarPosition);
                        if (navbarPosition == NavbarPosition.left) {
                          final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
                          if (focusNavbar != null) {
                            focusNavbar();
                            return KeyEventResult.handled;
                          }
                        }
                        return KeyEventResult.handled; // Cap on left
                      } else if (event.logicalKey == LogicalKeyboardKey.arrowRight && index == childActors.length - 1) {
                        return KeyEventResult.handled; // Cap on right
                      }
                    }
                    return KeyEventResult.ignored;
                  },
                ),
              ),
            ),
          ),
        );
      }
    }

    return Focus(
      canRequestFocus: false,
      onFocusChange: (focused) {
        if (focused && mounted) {
          widget.onToggleNavbar?.call(false);
        } else if (!focused && mounted) {
          widget.onToggleNavbar?.call(true);
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }

  /// Crew members for one box set title with roles merged and normalized, or
  /// null when the title has no crew to show.
  List<Map<String, dynamic>>? _boxSetCrewPeopleFor(
      AggregatedItem childItem, AppLocalizations l10n) {
    final people = childItem.rawData['People'] as List?;
    if (people == null || people.isEmpty) return null;
    final childCrewRaw = people.cast<Map<String, dynamic>>().where((p) {
      final type = p['Type'] as String?;
      return type == 'Director' || type == 'Writer';
    }).toList();
    if (childCrewRaw.isEmpty) return null;

    final Map<String, Map<String, dynamic>> merged = {};
    for (final person in childCrewRaw) {
      final id = person['Id']?.toString() ?? person['Name']?.toString() ?? '';
      if (id.isEmpty) continue;
      final type = person['Type'] as String?;
      final roleStr = person['Role']?.toString().trim();
      final role = (roleStr != null && roleStr.isNotEmpty)
          ? roleStr
          : (type == 'Director' ? l10n.director : l10n.writer);
      if (merged.containsKey(id)) {
        final roles = merged[id]!['Roles'] as Set<String>;
        roles.add(role);
      } else {
        merged[id] = {
          ...person,
          'Roles': <String>{role},
        };
      }
    }
    final childCrew = merged.values.map((person) {
      final roles = person['Roles'] as Set<String>;
      final normalizedRoles = roles.map((r) {
        final trimmed = r.trim();
        if (trimmed.isEmpty) return '';
        return trimmed.split(RegExp(r'[;,]'))
            .map((s) => s.trim())
            .where((s) => s.isNotEmpty)
            .map((s) {
              if (s == s.toUpperCase() && s.length > 1) {
                return s[0] + s.substring(1).toLowerCase();
              }
              return s;
            })
            .join('\n');
      }).expand((r) => r.split('\n')).where((r) => r.isNotEmpty).toSet();

      return {
        ...person,
        'Role': normalizedRoles.join('\n'),
      };
    }).toList();

    return childCrew.isEmpty ? null : childCrew;
  }

  Widget _boxSetCrewTab(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    final renderable = _boxSetPeopleRows(
      (childItem) => _boxSetCrewPeopleFor(childItem, l10n),
    );

    if (!_initializedBoxSetCrewExpanded && renderable.isNotEmpty) {
      _initializedBoxSetCrewExpanded = true;
      _expandedCollectionCrewItems.add(renderable.first.$1.id);
    }

    final children = <Widget>[];
    for (var i = 0; i < renderable.length; i++) {
      final (childItem, childCrew) = renderable[i];

      final isExpanded = _expandedCollectionCrewItems.contains(childItem.id);
      
      final headingNode = i == 0
          ? _crewFirstFocusNode
          : _boxSetHeadingFocusNodes.putIfAbsent(childItem.id, () => FocusNode(debugLabel: 'heading_crew_${childItem.name}'));
      final rowFirstNode = _boxSetRowFirstFocusNodes.putIfAbsent(childItem.id, () => FocusNode(debugLabel: 'row_first_crew_${childItem.name}'));

      children.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: FocusableWrapper(
            focusNode: headingNode,
            onFocusChange: (focused) {
              if (focused && mounted) {
                Scrollable.ensureVisible(
                  context,
                  duration: const Duration(milliseconds: 150),
                  alignment: 0.3,
                );
              }
            },
            onNavigateLeft: () {
              final navbarPosition = widget.prefs.get(UserPreferences.navbarPosition);
              if (navbarPosition == NavbarPosition.left) {
                final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
                if (focusNavbar != null) {
                  focusNavbar();
                }
              }
            },
            onNavigateRight: () {}, // Cap on right
            onNavigateUp: () {
              if (i == 0) {
                _focusSelectedTab();
              } else {
                final prevItem = renderable[i - 1].$1;
                final prevExpanded = _expandedCollectionCrewItems.contains(prevItem.id);
                if (prevExpanded) {
                  _boxSetRowFirstFocusNodes[prevItem.id]?.requestFocus();
                } else {
                  if (i - 1 == 0) {
                    _crewFirstFocusNode.requestFocus();
                  } else {
                    _boxSetHeadingFocusNodes[prevItem.id]?.requestFocus();
                  }
                }
              }
            },
            onNavigateDown: () {
              if (isExpanded) {
                rowFirstNode.requestFocus();
              } else if (i < renderable.length - 1) {
                final nextItem = renderable[i + 1].$1;
                final nextNode = _boxSetHeadingFocusNodes.putIfAbsent(nextItem.id, () => FocusNode(debugLabel: 'heading_crew_${nextItem.name}'));
                nextNode.requestFocus();
              }
            },
            onSelect: () {
              setState(() {
                if (_expandedCollectionCrewItems.contains(childItem.id)) {
                  _expandedCollectionCrewItems.remove(childItem.id);
                } else {
                  _expandedCollectionCrewItems.add(childItem.id);
                }
              });
            },
            borderRadius: 8,
            suppressFocusGlow: true,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  Icon(
                    isExpanded ? Icons.expand_more : Icons.chevron_right,
                    color: Colors.white70,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    childItem.name,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    '(${childCrew.length})',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.white38,
                        ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      if (isExpanded) {
        children.add(
          Padding(
            padding: const EdgeInsets.only(left: 12, bottom: 12),
            child: Focus(
              canRequestFocus: false,
              onFocusChange: (focused) {
                if (focused && mounted) {
                  Scrollable.ensureVisible(
                    context,
                    duration: const Duration(milliseconds: 150),
                    alignment: 0.5,
                  );
                }
              },
              child: HorizontalScrollSection(
                title: '',
                contentSpacing: 0,
                builder: (context, controller) => DetailCastRow(
                  people: childCrew,
                  imageApi: _vm.imageApi,
                  serverId: childItem.serverId,
                  scrollController: controller,
                  firstItemFocusNode: rowFirstNode,
                  onNavigateUp: () {
                    headingNode.requestFocus();
                  },
                  onItemKeyEvent: (index, event) {
                    if (event is KeyDownEvent || event is KeyRepeatEvent) {
                      if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
                        if (i < renderable.length - 1) {
                          final nextItem = renderable[i + 1].$1;
                          final nextNode = _boxSetHeadingFocusNodes.putIfAbsent(nextItem.id, () => FocusNode(debugLabel: 'heading_crew_${nextItem.name}'));
                          nextNode.requestFocus();
                        }
                        return KeyEventResult.handled;
                      } else if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
                        headingNode.requestFocus();
                        return KeyEventResult.handled;
                      } else if (event.logicalKey == LogicalKeyboardKey.arrowLeft && index == 0) {
                        final navbarPosition = widget.prefs.get(UserPreferences.navbarPosition);
                        if (navbarPosition == NavbarPosition.left) {
                          final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
                          if (focusNavbar != null) {
                            focusNavbar();
                            return KeyEventResult.handled;
                          }
                        }
                        return KeyEventResult.handled; // Cap on left
                      } else if (event.logicalKey == LogicalKeyboardKey.arrowRight && index == childCrew.length - 1) {
                        return KeyEventResult.handled; // Cap on right
                      }
                    }
                    return KeyEventResult.ignored;
                  },
                ),
              ),
            ),
          ),
        );
      }
    }

    return Focus(
      canRequestFocus: false,
      onFocusChange: (focused) {
        if (focused && mounted) {
          widget.onToggleNavbar?.call(false);
        } else if (!focused && mounted) {
          widget.onToggleNavbar?.call(true);
        }
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }

  Widget _buildStudioFallback(BuildContext context, String name) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Theme.of(context).colorScheme.primary.withValues(alpha: 0.25),
            Theme.of(context).colorScheme.secondary.withValues(alpha: 0.05),
            Colors.transparent,
          ],
          stops: const [0.0, 0.5, 1.0],
        ),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            name.toUpperCase(),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
              color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
        ),
      ),
    );
  }

  Widget _studiosTab(BuildContext context, AggregatedItem item) {
    // Only the library's own studios can be filtered, so build the cards from
    // those and reuse a TMDB logo whenever a studio name matches one.
    final logos = studioLogoIndex(_tmdbStudios);
    final studios = <({String name, String? logoUrl})>[];
    for (final s in item.studios) {
      final name = s['Name']?.toString() ?? '';
      if (name.isEmpty) continue;
      studios.add((name: name, logoUrl: studioLogoUrlFor(name, logos)));
    }
    if (studios.isEmpty) {
      return const SizedBox.shrink();
    }

    final isMobile = _landscape == false;
    final desktopScale = widget.prefs.get(UserPreferences.desktopUiScale).scaleFactor;
    final cardWidth = isMobile ? 120.0 : 160.0 * desktopScale;
    final cardHeight = isMobile ? 80.0 : 100.0 * desktopScale;

    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Focus(
        canRequestFocus: false,
        onFocusChange: (focused) {
          if (focused && mounted) {
            widget.onToggleNavbar?.call(false);
          } else if (!focused && mounted) {
            widget.onToggleNavbar?.call(true);
          }
        },
        onKeyEvent: (node, event) {
          if (event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.arrowUp) {
            _focusSelectedTab();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: HorizontalScrollSection(
          title: '',
          contentSpacing: 0,
          builder: (context, controller) => SizedBox(
            height: cardHeight + 20,
            child: ListView.separated(
              controller: controller,
              scrollDirection: Axis.horizontal,
              clipBehavior: Clip.none,
              itemCount: studios.length,
              separatorBuilder: (_, _) => const SizedBox(width: 16),
              itemBuilder: (context, index) {
                final studio = studios[index];
                final name = studio.name;
                final imageUrl = studio.logoUrl;

                return FocusableWrapper(
                  focusNode: index == 0 ? _studiosFirstFocusNode : null,
                  onSelect: name.isNotEmpty
                      ? () => context.push(
                          Destinations.studio(name, serverId: item.serverId),
                        )
                      : null,
                  borderRadius: 12,
                  suppressFocusGlow: true,
                  disableScale: true,
                  onNavigateUp: _focusSelectedTab,
                  onNavigateRight: index == studios.length - 1 ? () {} : null,
                  child: Container(
                    width: cardWidth,
                    height: cardHeight,
                    decoration: BoxDecoration(
                      borderRadius: AppRadius.circular(12),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.15),
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.2),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: AppRadius.circular(12),
                      child: imageUrl != null
                          ? OfflineAwareImage(
                              imageUrl: imageUrl,
                              fit: BoxFit.contain,
                              imageBuilder: (context, imageProvider) {
                                return Container(
                                  color: imageUrl.contains('duotone,ffffff')
                                      ? const Color(0xFF1A1A1A)
                                      : Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 8,
                                  ),
                                  child: Image(
                                    image: imageProvider,
                                    fit: BoxFit.contain,
                                  ),
                                );
                              },
                              placeholder: (context, url) => _buildStudioFallback(context, name),
                              errorWidget: (context, url, error) => _buildStudioFallback(context, name),
                            )
                          : _buildStudioFallback(context, name),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _moviesTab(BuildContext context, List<AggregatedItem> movies, {FocusNode? focusNode}) {
    return Focus(
      canRequestFocus: false,
      onFocusChange: (focused) {
        if (focused && mounted) {
          widget.onToggleNavbar?.call(false);
        } else if (!focused && mounted) {
          widget.onToggleNavbar?.call(true);
        }
      },
      child: HorizontalScrollSection(
        title: '',
        contentSpacing: 0,
        builder: (context, controller) => FilmographyRow(
          items: movies,
          imageApi: _vm.imageApi,
          prefs: widget.prefs,
          scrollController: controller,
          firstFocusNode: focusNode ?? _personMoviesFirstFocusNode,
          onItemKeyEvent: (index, event) {
            if (event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.arrowUp) {
              _focusSelectedTab();
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
        ),
      ),
    );
  }

  Widget _seriesTab(BuildContext context, List<AggregatedItem> series, {FocusNode? focusNode}) {
    return Focus(
      canRequestFocus: false,
      onFocusChange: (focused) {
        if (focused && mounted) {
          widget.onToggleNavbar?.call(false);
        } else if (!focused && mounted) {
          widget.onToggleNavbar?.call(true);
        }
      },
      child: HorizontalScrollSection(
        title: '',
        contentSpacing: 0,
        builder: (context, controller) => FilmographyRow(
          items: series,
          imageApi: _vm.imageApi,
          prefs: widget.prefs,
          scrollController: controller,
          firstFocusNode: focusNode ?? _personSeriesFirstFocusNode,
          onItemKeyEvent: (index, event) {
            if (event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.arrowUp) {
              _focusSelectedTab();
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
        ),
      ),
    );
  }

  Widget _seerrAppearancesTab(BuildContext context, List<SeerrDiscoverItem> items) {
    return Focus(
      canRequestFocus: false,
      onFocusChange: (focused) {
        if (focused && mounted) {
          widget.onToggleNavbar?.call(false);
        } else if (!focused && mounted) {
          widget.onToggleNavbar?.call(true);
        }
      },
      child: HorizontalScrollSection(
        title: '',
        contentSpacing: 0,
        builder: (context, controller) => SeerrAppearancesRow(
          items: items,
          prefs: widget.prefs,
          scrollController: controller,
          firstFocusNode: _personSeerrAppearancesFirstFocusNode,
          onItemKeyEvent: (index, event) {
            if (event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.arrowUp) {
              _focusSelectedTab();
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
        ),
      ),
    );
  }

  /// The focusable pieces of the Seerr tab, in the order they appear, so each
  /// can hand off to its neighbour without every branch restating the order.
  /// The tab draws from the same [pieces], so the chain never names a row
  /// that isn't there.
  List<FocusNode> _seerrTabChain(SeerrDetailPieces pieces) => [
        if (pieces.chips) _seerrChipsFocusNode,
        if (pieces.recommendations) _seerrRecommendationsFocusNode,
        if (pieces.similar) _seerrSimilarFocusNode,
        if (pieces.collection) _seerrBannerFocusNode,
      ];

  /// The Seerr side of a title: what it is filed under, the facts behind it,
  /// and what it leads to.
  Widget _seerrTab(
    BuildContext context,
    SeerrMediaDetailState state,
    SeerrDetailPieces pieces,
  ) {
    final l10n = AppLocalizations.of(context);
    final collection = state.movie?.collection;
    final chain = _seerrTabChain(pieces);

    VoidCallback above(FocusNode node) {
      final i = chain.indexOf(node);
      return i > 0 ? chain[i - 1].requestFocus : _focusSelectedTab;
    }

    VoidCallback? below(FocusNode node) {
      final i = chain.indexOf(node);
      return i >= 0 && i < chain.length - 1 ? chain[i + 1].requestFocus : null;
    }

    final sections = <Widget>[
      if (SeerrFacts.shown(pieces).isNotEmpty)
        SeerrFacts(
          state: state,
          pieces: pieces,
          spacing: 16,
          tagsFocusNode: _seerrChipsFocusNode,
          onNavigateUp: above(_seerrChipsFocusNode),
          onNavigateDown: below(_seerrChipsFocusNode),
        ),
      if (pieces.recommendations)
        _seerrTabRow(
          l10n.recommendations,
          state.recommendations,
          firstFocusNode: _seerrRecommendationsFocusNode,
          onNavigateUp: above(_seerrRecommendationsFocusNode),
          onNavigateDown: below(_seerrRecommendationsFocusNode),
        ),
      if (pieces.similar)
        _seerrTabRow(
          l10n.similar,
          pieces.similarItems,
          firstFocusNode: _seerrSimilarFocusNode,
          onNavigateUp: above(_seerrSimilarFocusNode),
          onNavigateDown: below(_seerrSimilarFocusNode),
        ),
      if (pieces.collection && collection != null)
        SeerrCollectionBanner(
          collection: collection,
          focusNode: _seerrBannerFocusNode,
          onNavigateUp: above(_seerrBannerFocusNode),
        ),
    ];

    return Focus(
      canRequestFocus: false,
      onFocusChange: (focused) {
        if (!mounted) return;
        widget.onToggleNavbar?.call(!focused);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < sections.length; i++) ...[
            if (i > 0)
              SizedBox(
                height: sections[i - 1] is HorizontalScrollSection
                    ? detailRowGap(landscape: _landscape)
                    : 16,
              ),
            sections[i],
          ],
        ],
      ),
    );
  }

  Widget _seerrTabRow(
    String title,
    List<SeerrDiscoverItem> items, {
    FocusNode? firstFocusNode,
    VoidCallback? onNavigateUp,
    VoidCallback? onNavigateDown,
  }) {
    final textTheme = Theme.of(context).textTheme;
    return HorizontalScrollSection(
      title: title,
      titleStyle: textTheme.titleMedium?.copyWith(
        color: Colors.white,
        fontWeight: FontWeight.w700,
      ),
      contentSpacing: detailRowHeadingGap,
      builder: (context, controller) => SeerrAppearancesRow(
        items: items,
        prefs: widget.prefs,
        scrollController: controller,
        firstFocusNode: firstFocusNode,
        onItemKeyEvent: (index, event) {
          if (event is! KeyDownEvent) return KeyEventResult.ignored;
          if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
            (onNavigateUp ?? _focusSelectedTab)();
            return KeyEventResult.handled;
          }
          if (event.logicalKey == LogicalKeyboardKey.arrowDown &&
              onNavigateDown != null) {
            onNavigateDown();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
      ),
    );
  }

  Widget _seerrCrewCreditsTab(BuildContext context, List<SeerrDiscoverItem> items) {
    return Focus(
      canRequestFocus: false,
      onFocusChange: (focused) {
        if (focused && mounted) {
          widget.onToggleNavbar?.call(false);
        } else if (!focused && mounted) {
          widget.onToggleNavbar?.call(true);
        }
      },
      child: HorizontalScrollSection(
        title: '',
        contentSpacing: 0,
        builder: (context, controller) => SeerrCrewCreditsRow(
          items: items,
          prefs: widget.prefs,
          scrollController: controller,
          firstFocusNode: _personSeerrCrewCreditsFirstFocusNode,
          onItemKeyEvent: (index, event) {
            if (event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.arrowUp) {
              _focusSelectedTab();
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
        ),
      ),
    );
  }

  Widget _chaptersTab(BuildContext context, AggregatedItem item) {
    if (item.chapters.isEmpty) {
      return const SizedBox.shrink();
    }
    return Focus(
      canRequestFocus: false,
      onFocusChange: (focused) {
        if (focused && mounted) {
          widget.onToggleNavbar?.call(false);
        } else if (!focused && mounted) {
          widget.onToggleNavbar?.call(true);
        }
      },
      onKeyEvent: (node, event) {
        if (event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.arrowUp) {
          _focusSelectedTab();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: HorizontalScrollSection(
        title: '',
        contentSpacing: 0,
        builder: (context, controller) => DetailChaptersRow(
          item: item,
          imageApi: _vm.imageApi,
          onPlayFromChapter: widget.onPlayFromChapter ?? (_) {},
          scrollController: controller,
          firstItemFocusNode: _chaptersFirstFocusNode,
        ),
      ),
    );
  }

  Widget _extrasTab(BuildContext context, AggregatedItem item, List<AggregatedItem> items, FocusNode? firstItemFocusNode) =>
        Focus(
          canRequestFocus: false,
          onFocusChange: (focused) {
            if (focused && mounted) {
              widget.onToggleNavbar?.call(false);
            } else if (!focused && mounted) {
              widget.onToggleNavbar?.call(true);
            }
          },
          onKeyEvent: (node, event) {
            if (event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.arrowUp) {
              _focusSelectedTab();
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
          child: HorizontalScrollSection(
            title: '',
            contentSpacing: 0,
            builder: (context, controller) => DetailFeaturesRow(
              items: items,
              imageApi: _vm.imageApi,
              prefs: widget.prefs,
              scrollController: controller,
              firstItemFocusNode: firstItemFocusNode,
            ),
          ),
        );

  Widget _collectionsTab(BuildContext context, AggregatedItem item) {
    final collections = _vm.parentCollections;
    if (collections.isEmpty) {
      return const SizedBox.shrink();
    }

    final showMissing = _vm.showsMissingCollectionItems(widget.prefs);

    if (collections.length == 1) {
      final col = collections.first;
      final items = [
        col.boxSetItem,
        ...(showMissing ? col.itemsWithMissing : col.items),
      ];
      return _mediaGrid(context, items,
          firstFocusNode: _collectionFirstFocusNode);
    }

    final isMobile = _landscape == false;
    final desktopScale = _desktopUiScale(prefs: widget.prefs);
    final cardWidth = isMobile ? 96.0 : 120.0 * desktopScale;
    final rowHeight =
        2 * detailRowRingRoom +
        MediaCard.layoutHeight(context, width: cardWidth, aspectRatio: 2 / 3);

    return Focus(
      canRequestFocus: false,
      onFocusChange: (focused) {
        if (focused && mounted) {
          widget.onToggleNavbar?.call(false);
        } else if (!focused && mounted) {
          widget.onToggleNavbar?.call(true);
        }
      },
      onKeyEvent: (node, event) {
        if (event is KeyDownEvent &&
            event.logicalKey == LogicalKeyboardKey.arrowUp) {
          _focusSelectedTab();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: collections.length,
        separatorBuilder: (_, _) =>
            SizedBox(height: detailRowGap(landscape: _landscape)),
        itemBuilder: (context, index) {
          final col = collections[index];
          final rowFocusNode = _collectionRowFocusNodeFor(col.id);
          final items = [
            col.boxSetItem,
            ...(showMissing ? col.itemsWithMissing : col.items),
          ];

          return Builder(
            builder: (rowContext) {
              return Focus(
                canRequestFocus: false,
                onFocusChange: (focused) {
                  if (focused) {
                    Scrollable.ensureVisible(
                      rowContext,
                      alignment: 0.20,
                      duration: const Duration(milliseconds: 150),
                    );
                  }
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      col.name,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: detailRowHeadingGap),
                    DetailSimilarRow(
                      items: items,
                      imageApi: _vm.imageApi,
                      prefs: widget.prefs,
                      customCardWidth: cardWidth,
                      customHeight: rowHeight,
                      onItemLongPress: widget.onBackdropItemFocused,
                      firstItemFocusNode: rowFocusNode,
                      onItemKeyEvent: (itemIndex, event) {
                        if (event is KeyDownEvent) {
                          if (event.logicalKey == LogicalKeyboardKey.arrowLeft &&
                              itemIndex == 0) {
                            final navbarPosition =
                                widget.prefs.get(UserPreferences.navbarPosition);
                            if (navbarPosition == NavbarPosition.left) {
                              final focusNavbar =
                                  NavigationLayout.focusNavbarNotifier.value;
                              if (focusNavbar != null) {
                                focusNavbar();
                                return KeyEventResult.handled;
                              }
                            }
                          }
                          if (event.logicalKey == LogicalKeyboardKey.arrowRight &&
                              itemIndex == items.length - 1) {
                            return KeyEventResult.handled;
                          }
                          if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
                            if (index > 0) {
                              _collectionRowFocusNodeFor(collections[index - 1].id).requestFocus();
                              return KeyEventResult.handled;
                            } else {
                              _focusSelectedTab();
                              return KeyEventResult.handled;
                            }
                          }
                          if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
                            if (index < collections.length - 1) {
                              _collectionRowFocusNodeFor(collections[index + 1].id).requestFocus();
                              return KeyEventResult.handled;
                            }
                          }
                        }
                        return KeyEventResult.ignored;
                      },
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  AggregatedItem? _getRelevantEpisode(AggregatedItem item) {
    if (item.type == 'Episode') return item;
    if (item.type == 'Series') {
      if (_vm.nextUp != null) {
        return _vm.nextUp;
      }
      if (_vm.seriesEpisodes.isNotEmpty) {
        try {
          return _vm.seriesEpisodes.firstWhere((e) => !e.isPlayed);
        } catch (_) {
          return _vm.seriesEpisodes.first;
        }
      }
    } else if (item.type == 'Season') {
      if (_vm.episodes.isNotEmpty) {
        return _vm.episodes.first;
      }
    }
    return null;
  }

  Widget _detailsTab(BuildContext context, AggregatedItem item) {
    final targetItem = _getRelevantEpisode(item) ?? item;
    final mediaSource = selectedMediaSourceForItem(targetItem, widget.selectedMediaSourceId);
    final isPlayable = targetItem.type != 'Series' && targetItem.type != 'Season' && targetItem.type != 'Person';

    if (isPlayable && (mediaSource != null || targetItem.type == 'Book')) {
      final List<Map<String, dynamic>> rawStreams = (mediaSource?['MediaStreams'] as List?)
              ?.whereType<Map>()
              .map((e) => e.cast<String, dynamic>())
              .toList() ??
          [];
      final audioStreams = rawStreams.where((s) => s['Type'] == 'Audio').toList();
      final subtitleStreams = rawStreams.where((s) => s['Type'] == 'Subtitle').toList();
      
      final hasButtons = audioStreams.length > 2 || subtitleStreams.length > 2;
      return Focus(
        canRequestFocus: false,
        onFocusChange: (focused) {
          if (focused && mounted) {
            widget.onToggleNavbar?.call(false);
          } else if (!focused && mounted) {
            widget.onToggleNavbar?.call(true);
          }
        },
        child: _DetailsContainer(
          isScrollable: hasButtons,
          hasAudioButton: audioStreams.length > 2,
          hasSubtitleButton: subtitleStreams.length > 2,
          audioButtonFocusNode: _audioShowAllFocusNode,
          subtitleButtonFocusNode: _subtitleShowAllFocusNode,
          canRequestFocus: true,
          focusNode: _detailsTabFocusNode,
          onNavigateUp: _focusSelectedTab,
          onSelect: hasButtons
              ? () {
                  if (audioStreams.length > 2) {
                    _audioShowAllFocusNode.requestFocus();
                  } else if (subtitleStreams.length > 2) {
                    _subtitleShowAllFocusNode.requestFocus();
                  }
                }
              : null,
          child: mediaSource == null
              ? _buildBookFileInformation(context, targetItem)
              : _buildFileInformation(context, targetItem, mediaSource),
        ),
      );
    }
    return const SizedBox.shrink();
  }

  Widget _buildBookFileInformation(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    final extension = BookReaderService.detectExtension(item);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: _fileSummary(
        context,
        item,
        BookReaderService.fileName(item),
        extension == null ? null : l10n.formatExtension(extension),
      ),
    );
  }

  /// The section heading and the card with the file name, [detail] under it
  /// when there is one, and the date the item was added.
  List<Widget> _fileSummary(
    BuildContext context,
    AggregatedItem item,
    String fileName,
    String? detail,
  ) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    // Sent as UTC, so an evening west of UTC would otherwise read as tomorrow.
    final DateTime? addedOn = item.dateCreated?.toLocal();
    final String? addedLabel = addedOn == null
        ? null
        : DateFormat.yMMMd(
            Localizations.localeOf(context).toString(),
          ).format(addedOn);

    return [
      Text(
        l10n.fileInformation,
        style: textTheme.titleMedium?.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: 12),
      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.04),
          borderRadius: AppRadius.circular(8),
          border: Border.all(color: Colors.white10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              fileName,
              style: textTheme.bodyLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            if (detail != null)
              Text(
                detail,
                style: textTheme.bodySmall?.copyWith(color: Colors.white70),
              ),
            if (addedLabel != null)
              Text(
                l10n.dateCreatedFormat(addedLabel),
                style: textTheme.bodySmall?.copyWith(color: Colors.white70),
              ),
          ],
        ),
      ),
    ];
  }

  Widget _buildFileInformation(
    BuildContext context,
    AggregatedItem item,
    Map<String, dynamic> mediaSource,
  ) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final textTheme = theme.textTheme;

    // File name and Size
    final formattedSize =
        formatMediaSourceSize(mediaSource['Size'] as int? ?? 0) ??
        l10n.unknownSize;

    final String path = mediaSource['Path'] as String? ?? '';
    final String fileName = path.split('/').last.split('\\').last;
    final String container = mediaSource['Container']?.toString().toUpperCase() ?? l10n.unknown;

    // Parse streams
    final rawStreams = mediaSourceStreams(mediaSource);

    final videoStreams = rawStreams.where((s) => s['Type'] == 'Video').toList();
    final audioStreams = rawStreams.where((s) => s['Type'] == 'Audio').toList();
    final subtitleStreams = rawStreams.where((s) => s['Type'] == 'Subtitle').toList();

    final videoDetails = videoStreams.isEmpty
        ? const <String>[]
        : videoStreamSummary(videoStreams.first, unknownCodec: l10n.unknownCodec);

    String formatLang(String? code) =>
        streamLanguageLabel(code, unknown: l10n.unknown);

    final manager = GetIt.instance<PlaybackManager>();
    // The queue holds bare id strings during offline playback, so this checks
    // the type before asking for an item id.
    final currentQueueItem = manager.queueService.currentItem;
    final isPlayingThisItem =
        currentQueueItem is AggregatedItem && currentQueueItem.id == item.id;

    final activeAudioIndex = highlightedAudioIndex(
      audioStreams: audioStreams,
      seriesId: item.seriesId,
      serverAudioIndex: mediaSource['DefaultAudioStreamIndex'],
      originalLanguage: item.originalLanguage,
      selectedIndex: _vm.selectedAudioIndex,
      activePlaybackIndex: isPlayingThisItem ? manager.audioStreamIndex : null,
    );
    final activeSubtitleIndex = highlightedSubtitleIndex(
      subtitleStreams: subtitleStreams,
      audioStreams: audioStreams,
      seriesId: item.seriesId,
      selectedIndex: _vm.selectedSubtitleIndex,
      activePlaybackIndex: isPlayingThisItem
          ? manager.subtitleStreamIndex
          : null,
      activeAudioIndex: activeAudioIndex,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ..._fileSummary(
          context,
          item,
          fileName,
          l10n.fileSizeFormat(formattedSize, container),
        ),
        const SizedBox(height: 24),
        if (videoDetails.isNotEmpty) ...[
          _buildInfoRow(
            'Video',
            Text(
              videoDetails.join('  •  '),
              style: textTheme.bodyMedium?.copyWith(
                color: Colors.white.withValues(alpha: 0.9),
                height: 1.3,
              ),
            ),
            textTheme,
          ),
          const SizedBox(height: 10),
        ],

        if (audioStreams.isNotEmpty) ...[
          _buildInfoRow(
            l10n.audio,
            Text.rich(
              TextSpan(
                children: [
                  ...((_audioExpanded || audioStreams.length <= 2)
                          ? audioStreams
                          : audioStreams.take(2))
                      .toList()
                      .asMap()
                      .entries
                      .map((entry) {
                    final idx = entry.key;
                    final a = entry.value;
                    final title = a['DisplayTitle'] ?? a['Codec']?.toString().toUpperCase();
                    final lang = formatLang(a['Language']);
                    final isDefault = a['IsDefault'] == true ? ' [${l10n.defaultLabel}]' : '';
                    final isSelected = a['Index'] == activeAudioIndex;

                    return [
                      if (idx > 0) const TextSpan(text: '\n'),
                      TextSpan(
                        text: '$title ($lang)$isDefault',
                        style: textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withValues(alpha: isSelected ? 1.0 : 0.7),
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          decoration: isSelected ? TextDecoration.underline : TextDecoration.none,
                          decorationColor: AppColorScheme.accent,
                          decorationThickness: 1.5,
                          height: 1.3,
                        ),
                      ),
                    ];
                  }).expand((e) => e),
                ],
              ),
            ),
            textTheme,
          ),
          if (audioStreams.length > 2) ...[
            const SizedBox(height: 4),
            Row(
              children: [
                const SizedBox(width: 90),
                FocusableWrapper(
                  focusNode: _audioShowAllFocusNode,
                  onSelect: () => setState(() => _audioExpanded = !_audioExpanded),
                  borderRadius: 6,
                  suppressFocusGlow: true,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    child: Text(
                      _audioExpanded ? l10n.showLess : l10n.showAllAudioTracks(audioStreams.length),
                      style: TextStyle(
                        color: AppColorScheme.accent,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 10),
        ],

        if (subtitleStreams.isNotEmpty) ...[
          _buildInfoRow(
            l10n.subtitles,
            Text.rich(
              TextSpan(
                children: [
                  ...((_subtitlesExpanded || subtitleStreams.length <= 2)
                          ? subtitleStreams
                          : subtitleStreams.take(2))
                      .toList()
                      .asMap()
                      .entries
                      .map((entry) {
                    final idx = entry.key;
                    final s = entry.value;
                    final title = s['DisplayTitle'] ?? s['Codec']?.toString().toUpperCase();
                    final lang = formatLang(s['Language']);
                    final isDefault = s['IsDefault'] == true ? ' [${l10n.defaultLabel}]' : '';
                    final isForced = s['IsForced'] == true ? ' [${l10n.forced}]' : '';
                    final isSelected = s['Index'] == activeSubtitleIndex;

                    return [
                      if (idx > 0) const TextSpan(text: '\n'),
                      TextSpan(
                        text: '$title ($lang)$isDefault$isForced',
                        style: textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withValues(alpha: isSelected ? 1.0 : 0.7),
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          decoration: isSelected ? TextDecoration.underline : TextDecoration.none,
                          decorationColor: AppColorScheme.accent,
                          decorationThickness: 1.5,
                          height: 1.3,
                        ),
                      ),
                    ];
                  }).expand((e) => e),
                ],
              ),
            ),
            textTheme,
          ),
          if (subtitleStreams.length > 2) ...[
            const SizedBox(height: 4),
            Row(
              children: [
                const SizedBox(width: 90),
                FocusableWrapper(
                  focusNode: _subtitleShowAllFocusNode,
                  onSelect: () => setState(() => _subtitlesExpanded = !_subtitlesExpanded),
                  borderRadius: 6,
                  suppressFocusGlow: true,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    child: Text(
                      _subtitlesExpanded ? l10n.showLess : l10n.showAllSubtitleTracks(subtitleStreams.length),
                      style: TextStyle(
                        color: AppColorScheme.accent,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 10),
        ],

        const SizedBox(height: 12),
        _buildDirectPlaySection(
          context,
          item,
          textTheme,
          activeAudioIndex: activeAudioIndex,
          activeSubtitleIndex: activeSubtitleIndex,
        ),
      ],
    );
  }

  Widget _buildInfoRow(String label, Widget child, TextTheme textTheme) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 90,
          child: Text(
            label,
            style: textTheme.bodyMedium?.copyWith(
              color: Colors.white54,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Expanded(
          child: child,
        ),
      ],
    );
  }

  Widget _buildDirectPlaySection(
    BuildContext context,
    AggregatedItem item,
    TextTheme textTheme, {
    int? activeAudioIndex,
    int? activeSubtitleIndex,
  }) {
    final l10n = AppLocalizations.of(context);
    if (_loadingPlaybackInfo) {
      return Row(
        children: [
          const SizedBox(
            width: 14,
            height: 14,
            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white70),
          ),
          const SizedBox(width: 8),
          Text(
            l10n.checkingDirectPlay,
            style: textTheme.bodySmall?.copyWith(color: Colors.white54),
          ),
        ],
      );
    }

    if (_playbackInfoFailed) {
      return Row(
        children: [
          Text(
            l10n.directPlayCapabilityLabel,
            style: textTheme.bodyMedium?.copyWith(
              color: Colors.white54,
              fontWeight: FontWeight.w600,
            ),
          ),
          Flexible(
            child: Text(
              l10n.failedToLoad,
              style: textTheme.bodyMedium?.copyWith(color: Colors.white70),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 8),
          FocusableWrapper(
            focusNode: _directPlayRetryFocusNode,
            onSelect: () => setState(() => _playbackInfoFailed = false),
            borderRadius: 6,
            suppressFocusGlow: true,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              child: Text(
                l10n.retry,
                style: TextStyle(
                  color: AppColorScheme.accent,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ),
        ],
      );
    }

    if (_playbackInfo == null) {
      return const SizedBox.shrink();
    }

    if (_playbackInfo!.mediaSources.isEmpty) {
      return const SizedBox.shrink();
    }

    final source = _playbackInfo!.mediaSources.firstWhere(
      (s) => s.id == widget.selectedMediaSourceId || widget.selectedMediaSourceId == null,
      orElse: () => _playbackInfo!.mediaSources.first,
    );

    final manager = GetIt.instance.isRegistered<PlaybackManager>()
        ? GetIt.instance<PlaybackManager>()
        : null;
    final profile = manager?.backend?.getDeviceProfile() ?? <String, dynamic>{};
    // Cast receiver profiles can carry this as a double, so read it as a
    // number rather than an int.
    final bitrate = (profile['MaxStreamingBitrate'] as num?)?.toInt();

    final selectedSource = selectedMediaSourceForItem(item, widget.selectedMediaSourceId);
    final mediaStreams = source.mediaStreams.isNotEmpty
        ? source.mediaStreams
        : (selectedSource?['MediaStreams'] as List?)
            ?.whereType<Map>()
            .map((e) => e.cast<String, dynamic>())
            .toList() ??
            const [];

    final clientDvReason = checkClientDolbyVisionTranscodeReason(
      mediaStreams,
      widget.prefs,
    );

    final canDirectPlay = source.supportsDirectPlay && clientDvReason == null;

    final mediaSourceMap = <String, dynamic>{
      'Container': source.container ?? selectedSource?['Container'],
      'Bitrate': source.bitrate ?? selectedSource?['Bitrate'],
      'TranscodingUrl': source.transcodingUrl,
      'MediaStreams': mediaStreams,
    };

    final reasons = !canDirectPlay
        ? buildDirectPlayReasonItems(
            serverReasons: source.transcodingReasons,
            mediaSource: mediaSourceMap,
            deviceProfile: profile,
            prefs: widget.prefs,
            l10n: l10n,
            selectedAudioIndex: _vm.selectedAudioIndex ?? activeAudioIndex,
            selectedSubtitleIndex: _vm.selectedSubtitleIndex ?? activeSubtitleIndex,
            maxStreamingBitrate: bitrate,
          )
        : const <DirectPlayReasonItem>[];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              l10n.directPlayCapabilityLabel,
              style: textTheme.bodyMedium?.copyWith(
                color: Colors.white54,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text(
              canDirectPlay ? l10n.yes : l10n.no,
              style: textTheme.bodyMedium?.copyWith(
                color: canDirectPlay ? const Color(0xFF2E7D32) : const Color(0xFFD32F2F),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        if (!canDirectPlay && reasons.isNotEmpty) ...[
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.only(left: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: reasons.map((reason) {
                return Padding(
                  padding: const EdgeInsets.only(top: 3),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '• ${reason.description}',
                        style: textTheme.bodySmall?.copyWith(
                          color: Colors.white70,
                        ),
                      ),
                      if (reason.hint != null)
                        Padding(
                          padding: const EdgeInsets.only(left: 12, top: 2),
                          child: Text(
                            reason.hint!,
                            style: textTheme.bodySmall?.copyWith(
                              color: AppColorScheme.accent,
                              fontStyle: FontStyle.italic,
                              fontSize: 11,
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ],
    );
  }

  Widget _itemGrid(List<AggregatedItem> items, {double aspectRatio = 2 / 3, FocusNode? focusNode}) {
    final focusColor =
        Color(widget.prefs.get(UserPreferences.focusColor).colorValue);
    final titleColor =
        AppColorScheme.accentTitles ? AppColorScheme.accent : null;
    final watchedBehavior =
        widget.prefs.get(UserPreferences.watchedIndicatorBehavior);

    return LayoutBuilder(
      builder: (context, constraints) {
        const minSpacing = 12.0;
        const desiredWidth = 150.0;
        final crossAxisCount =
            ((constraints.maxWidth + minSpacing) / (desiredWidth + minSpacing))
                .floor()
                .clamp(2, 8);
        final cellWidth =
            (constraints.maxWidth - (crossAxisCount - 1) * minSpacing) /
            crossAxisCount;
        final cardRatio = aspectRatio;
        const textHeight = 44.0;
        // An episode credit adds its show under the title, and large text
        // needs more than the fixed allowance.
        final cellHeight = max(
          cellWidth / cardRatio + textHeight,
          MediaCard.layoutHeight(
            context,
            width: cellWidth,
            aspectRatio: cardRatio,
            hasSubtitle: items.any((e) => e.type == 'Episode'),
          ),
        );
        final childAspectRatio = cellWidth / cellHeight;
        return Focus(
          canRequestFocus: false,
          onFocusChange: (focused) {
            if (focused && mounted) {
              widget.onToggleNavbar?.call(false);
            } else if (!focused && mounted) {
              widget.onToggleNavbar?.call(true);
            }
          },
          onKeyEvent: (node, event) {
            if (event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.arrowUp) {
              _focusSelectedTab();
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(vertical: detailRowRingRoom),
            itemCount: items.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: minSpacing,
              mainAxisSpacing: minSpacing,
              childAspectRatio: childAspectRatio,
            ),
            itemBuilder: (context, i) {
              final entry = items[i];
              final labels =
                  entry.type == 'Episode'
                      ? filmographyLabels(entry, AppLocalizations.of(context))
                      : null;
              return MediaCard(
                posterBadgeItemId: entry.id,
                title: labels?.title ?? entry.name,
                subtitle: labels?.subtitle,
                titleColor: titleColor,
                focusNode: i == 0 ? (focusNode ?? _gridFirstFocusNode) : null,
                focusColor: focusColor,
                cardFocusExpansion: detailCardFocusExpansion,
                imageUrl: _imageUrl(entry),
                width: double.infinity,
                aspectRatio: cardRatio,
                isPlayed: entry.isPlayed,
                isFavorite: entry.isFavorite,
                itemType: entry.type,
                watchedBehavior: watchedBehavior,
                onTap: () {
                  if (entry.serverId == 'seerr') {
                    final mediaType = entry.seerrMediaType ??
                        (entry.type == 'Series' ? 'tv' : 'movie');
                    context.push(
                      Destinations.seerrMedia(entry.id, mediaType: mediaType),
                    );
                  } else {
                    context.push(
                      Destinations.item(entry.id, serverId: entry.serverId),
                    );
                  }
                },
              );
            },
          ),
        );
      },
    );
  }

  Widget _similarTab(BuildContext context, List<AggregatedItem> items) =>
      _mediaGrid(context, items, firstFocusNode: _similarFirstFocusNode);

  Widget _reviewsTab() => DetailReviewsGrid(
    reviews: _vm.reviews,
    firstFocusNode: _reviewsFirstFocusNode,
    onTopRowUp: _focusSelectedTab,
  );

  /// Responsive poster grid shared by the Similar tab and the collection
  /// Movies/Shows/Other tabs. Columns scale to width, d-pad uses default geometric
  /// traversal, the top row escapes up to the tab bar, and cards scroll into
  /// view on focus so rows below the fold stay reachable.
  ///
  /// [collectionGroup] is which of the open collection's own groups the cards
  /// are, null for any other grid.
  Widget _mediaGrid(
    BuildContext context,
    List<AggregatedItem> items, {
    FocusNode? firstFocusNode,
    String? collectionGroup,
  }) {
    if (items.isEmpty) return const SizedBox.shrink();
    final selection = collectionGroup == null ? null : pageSelection?.selection;
    final nodeFor = collectionGroup == null || firstFocusNode == null
        ? null
        : cardNodesFor(collectionGroup, row: 0, entry: firstFocusNode);
    const cardRatio = 2 / 3;
    final focusColor =
        Color(widget.prefs.get(UserPreferences.focusColor).colorValue);
    final titleColor =
        AppColorScheme.accentTitles ? AppColorScheme.accent : null;
    final watchedBehavior =
        widget.prefs.get(UserPreferences.watchedIndicatorBehavior);

    final grid = LayoutBuilder(
      builder: (context, constraints) {
        const minSpacing = 12.0;
        const minRunSpacing = 16.0;
        final columns = (constraints.maxWidth / (_landscape ? 160.0 : 130.0))
            .floor()
            .clamp(3, _landscape ? 10 : 6);
        final cardWidth =
            (((constraints.maxWidth - minSpacing * (columns - 1)) / columns)
                    .floorToDouble())
                .clamp(0.0, 260.0 * _desktopUiScale(prefs: widget.prefs));
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: detailRowRingRoom),
          child: Wrap(
            spacing: minSpacing,
            runSpacing: minRunSpacing,
            children: [
              for (var i = 0; i < items.length; i++)
                Builder(
                  builder: (cellContext) {
                    final entry = items[i];
                    final isSeerrItem = entry.isSeerrOnly;
                    final topRow = i < columns;
                    return MediaCard(
                      posterBadgeItemId: isSeerrItem ? null : entry.id,
                      title: entry.name,
                      titleColor: titleColor,
                      imageUrl: _imageUrl(entry),
                      width: cardWidth,
                      aspectRatio: cardRatio,
                      isPlayed: isSeerrItem ? false : entry.isPlayed,
                      isFavorite: isSeerrItem ? false : entry.isFavorite,
                      itemType: entry.type,
                      focusNode:
                          nodeFor?.call(i) ?? (i == 0 ? firstFocusNode : null),
                      focusColor: focusColor,
                      cardFocusExpansion: detailCardFocusExpansion,
                      watchedBehavior: isSeerrItem
                          ? WatchedIndicatorBehavior.never
                          : watchedBehavior,
                      imageOverlays: [
                        if (isSeerrItem)
                          const Positioned(
                            top: 4,
                            right: 4,
                            child: SeerrBadge(size: 18),
                          ),
                        ?selection?.cardMark(entry),
                      ],
                      onLongPress: isSeerrItem || collectionGroup == null
                          ? null
                          : () => onCollectionCardMenu(entry),
                      onTouchLongPress: selection?.onCardTouchLongPress(entry),
                      onFocus: () => Scrollable.ensureVisible(
                        cellContext,
                        alignment: 0.5,
                        duration: const Duration(milliseconds: 200),
                        curve: Curves.easeOut,
                      ),
                      onKeyEvent: (node, event) {
                        if (leavesRow(
                          event,
                          first: i % columns == 0,
                          last:
                              i % columns == columns - 1 ||
                              i == items.length - 1,
                        )) {
                          return KeyEventResult.handled;
                        }
                        if (!topRow) return KeyEventResult.ignored;
                        if (cardKeyToBar(event, row: 0)) {
                          return KeyEventResult.handled;
                        }
                        if (event is KeyDownEvent &&
                            event.logicalKey == LogicalKeyboardKey.arrowUp) {
                          _focusSelectedTab();
                          return KeyEventResult.handled;
                        }
                        return KeyEventResult.ignored;
                      },
                      onTap: () {
                        if (selection?.tapSelects(entry) ?? false) return;
                        if (entry.serverId == 'seerr') {
                          final mediaType = entry.seerrMediaType ??
                              (entry.type == 'Series' ? 'tv' : 'movie');
                          final tmdbId = entry.tmdbId;
                          final targetId = (tmdbId != null && tmdbId.isNotEmpty)
                              ? tmdbId
                              : entry.id.replaceAll(
                                  RegExp(r'^tmdb:(?:movie:|tv:)?'),
                                  '',
                                );
                          context.push(
                            Destinations.seerrMedia(
                              targetId,
                              mediaType: mediaType,
                              title: entry.name,
                            ),
                          );
                        } else {
                          context.push(
                            Destinations.itemOrPhoto(
                              entry.id,
                              serverId: entry.serverId,
                              type: entry.type,
                              channelId: entry.channelId,
                            ),
                          );
                        }
                      },
                    );
                  },
                ),
            ],
          ),
        );
      },
    );

    return Focus(
      canRequestFocus: false,
      onFocusChange: (focused) {
        if (focused && mounted) {
          widget.onToggleNavbar?.call(false);
        } else if (!focused && mounted) {
          widget.onToggleNavbar?.call(true);
        }
      },
      child: Padding(
        padding: const EdgeInsets.only(bottom: 32),
        child: grid,
      ),
    );
  }

  Widget _tracksTab(BuildContext context, AggregatedItem item) {
    final l10n = AppLocalizations.of(context);
    final isPlaylist = item.type == 'Playlist';
    final availableMediaTypes = isPlaylist
        ? _vm.tracks
            .map((t) => t.type)
            .whereType<String>()
            .toSet()
            .toList()
        : const <String>[];

    final displayedTracks = _displayedPlaylistTracks;

    final isDefaultPlaylistOrder =
        _playlistSortBy == LibrarySortBy.playlistOrder &&
        _playlistSortDirection == SortDirection.ascending &&
        _playlistPlayedFilter == PlayedStatusFilter.all &&
        !_playlistFavoriteFilter &&
        (_playlistMediaTypeFilter == null || _playlistMediaTypeFilter == 'all');

    final canManagePlaylistTracks =
        isPlaylist && _vm.canManagePlaylistTracks && isDefaultPlaylistOrder;

    final listWidget = DetailTrackList(
      tracks: displayedTracks,
      imageApi: _vm.imageApi,
      isAudiobook: _isAudiobook(item),
      isPlaylist: isPlaylist,
      groupByDisc: item.type == 'MusicAlbum',
      getFocusNode: (id) =>
          _trackFocusNodes.putIfAbsent(id, () => FocusNode()),
      onPlayTrack: (index) => playDetailTracks(context, displayedTracks, index),
      onPlayTrackFromStart: (index) =>
          playDetailTracks(context, displayedTracks, index, fromStart: true),
      reorderable: canManagePlaylistTracks,
      onReorder: canManagePlaylistTracks
          ? (oldIndex, newIndex) {
              var target = newIndex;
              if (target > oldIndex) {
                target -= 1;
              }
              _vm.reorderPlaylistTrack(oldIndex, target);
            }
          : null,
      onRemoveFromPlaylist: (isPlaylist && _vm.canManagePlaylistTracks)
          ? (track) => _vm.removeTrackFromPlaylist(track)
          : null,
      onMoveUp: canManagePlaylistTracks
          ? (index) => _vm.reorderPlaylistTrack(index, index - 1)
          : null,
      onMoveDown: canManagePlaylistTracks
          ? (index) => _vm.reorderPlaylistTrack(index, index + 1)
          : null,
      onFirstTrackUp: () {
        if (isPlaylist) {
          if (_playlistSortFocusNode.context?.mounted == true) {
            _playlistSortFocusNode.requestFocus();
            return;
          }
        }
        widget.initialFocusNode?.requestFocus();
      },
      onTrackFocused: widget.onBackdropItemFocused,
    );

    Widget contentWidget;
    if (isPlaylist && displayedTracks.isEmpty) {
      contentWidget = Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24),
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
      );
    } else {
      contentWidget = listWidget;
    }

    return Focus(
      canRequestFocus: false,
      onFocusChange: (focused) {
        if (focused && mounted) {
          widget.onToggleNavbar?.call(false);
        } else if (!focused && mounted) {
          widget.onToggleNavbar?.call(true);
        }
      },
      onKeyEvent: (node, event) {
        if (item.type == 'Playlist' || item.type == 'MusicAlbum') {
          return KeyEventResult.ignored;
        }
        if (event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.arrowUp) {
          _focusSelectedTab();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: (item.type == 'Playlist' || item.type == 'MusicAlbum')
          ? Align(
              alignment: Alignment.topLeft,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 800),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (isPlaylist) ...[
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: PlaylistSortFilterBar(
                          sortBy: _playlistSortBy,
                          sortDirection: _playlistSortDirection,
                          onSortChanged: (pair) {
                            setState(() {
                              _playlistSortBy = pair.$1;
                              _playlistSortDirection = pair.$2;
                              if (pair.$1 == LibrarySortBy.random) {
                                _playlistRandomSeed =
                                    DateTime.now().millisecondsSinceEpoch;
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
                          totalCount: _vm.tracks.length,
                          filteredCount: displayedTracks.length,
                          sortFocusNode: _playlistSortFocusNode,
                          filterFocusNode: _playlistFilterFocusNode,
                          onSortArrowUp: () =>
                              widget.initialFocusNode?.requestFocus(),
                          onSortArrowDown: () {
                            if (displayedTracks.isNotEmpty) {
                              final first = displayedTracks.first;
                              final rawId =
                                  first.rawData['PlaylistItemId']?.toString();
                              final firstId = (rawId != null && rawId.isNotEmpty)
                                  ? rawId
                                  : first.id;
                              final node = _trackFocusNodes[firstId];
                              if (node != null && node.context?.mounted == true) {
                                node.requestFocus();
                              }
                            } else if (_playlistClearFiltersFocusNode.context?.mounted == true) {
                              _playlistClearFiltersFocusNode.requestFocus();
                            }
                          },
                          onSortArrowLeft: () {
                            NavigationLayout.focusNavbarNotifier.value?.call();
                          },
                          onFilterArrowUp: () =>
                              widget.initialFocusNode?.requestFocus(),
                          onFilterArrowDown: () {
                            if (displayedTracks.isNotEmpty) {
                              final first = displayedTracks.first;
                              final rawId =
                                  first.rawData['PlaylistItemId']?.toString();
                              final firstId = (rawId != null && rawId.isNotEmpty)
                                  ? rawId
                                  : first.id;
                              final node = _trackFocusNodes[firstId];
                              if (node != null && node.context?.mounted == true) {
                                node.requestFocus();
                              }
                            } else if (_playlistClearFiltersFocusNode.context?.mounted == true) {
                              _playlistClearFiltersFocusNode.requestFocus();
                            }
                          },
                        ),
                      ),
                    ],
                    contentWidget,
                  ],
                ),
              ),
            )
          : listWidget,
    );
  }

  Future<void> _playPlaylistTrack(
    BuildContext context,
    int index, {
    bool fromStart = false,
  }) async {
    if (_vm.playlistSortRefreshing) return;
    await playDetailTracks(
      context,
      _vm.collectionPlaylistItems,
      index,
      fromStart: fromStart,
    );
  }

  Color get _titleColor => AppColorScheme.accentTitles
      ? AppColorScheme.accent
      : AppColorScheme.onBackground;

  List<Shadow>? _titleGlow(double blurRadius) =>
      ThemeRegistry.active.textGlow.isNotEmpty
          ? [Shadow(color: AppColorScheme.accent, blurRadius: blurRadius)]
          : null;

  /// The expandable summary block every hero layout shares.
  Widget _buildOverviewText(
    BuildContext context,
    String overview, {
    double maxWidth = 800,
    VoidCallback? onArrowRight,
  }) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: _landscape ? maxWidth : double.infinity,
      ),
      child: ExpandableBiography(
        text: overview,
        toggleFocusNode: _overviewFocusNode,
        onArrowDown: () {
          widget.initialFocusNode?.requestFocus();
        },
        onArrowUp: () {
          if (pageSelection?.focusBar() ?? false) return;
          NavigationLayout.focusNavbarNotifier.value?.call();
        },
        onArrowLeft: () {
          final navbarPosition = widget.prefs.get(UserPreferences.navbarPosition);
          if (navbarPosition == NavbarPosition.left && !selecting) {
            NavigationLayout.focusNavbarNotifier.value?.call();
          }
        },
        onArrowRight: onArrowRight,
        onCollapse: widget.onCollapseBiography,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          height: 1.45,
          color: AppColorScheme.onBackground.withValues(alpha: 0.85),
        ),
      ),
    );
  }

  /// The name of the version that will play, beside the logo or title of an
  /// item with more than one. Empty when there's one version or the viewer
  /// hid the badge. The logo or title keeps the width it needs, so a narrow
  /// window shortens the name instead of overflowing the row.
  List<Widget> _versionBadge(
    AggregatedItem item,
    Map<String, dynamic>? selectedSource,
    TextTheme textTheme,
  ) {
    if (item.mediaSources.length <= 1 ||
        !_sections.shows(DetailSection.versionBadge)) {
      return const [];
    }
    return [
      const SizedBox(width: 16),
      Flexible(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: AppColorScheme.accent.withValues(alpha: 0.15),
            borderRadius: AppRadius.circular(4),
            border: Border.all(
              color: AppColorScheme.accent.withValues(alpha: 0.4),
              width: 1,
            ),
          ),
          child: Text(
            selectedSource?['Name'] as String? ?? 'Default',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.bodySmall?.copyWith(
              color: AppColorScheme.accent,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    ];
  }

  /// A season's heading: the show's logo with the season's name beside it.
  /// Null when it isn't a season, logos are hidden or the show has none.
  Widget? _seasonLogoHeading(
    AggregatedItem item,
    TextTheme textTheme,
    double logoScaleFactor,
  ) {
    final tag = item.seriesLogoImageTag;
    final id = item.parentLogoItemId ?? item.seriesId;
    if (item.type != 'Season' ||
        !_sections.shows(DetailSection.logo) ||
        tag == null ||
        id == null) {
      return null;
    }
    return Row(
      children: [
        LogoView(
          imageUrl: _vm.imageApi.getLogoImageUrl(
            id,
            maxWidth: 200,
            tag: tag,
          ),
          maxHeight: 50 * logoScaleFactor,
          maxWidth: 150 * logoScaleFactor,
        ),
        const SizedBox(width: 16),
        Flexible(
          child: Text(
            item.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style:
                (_landscape ? textTheme.displaySmall : textTheme.headlineMedium)
                    ?.copyWith(fontWeight: FontWeight.w700, color: _titleColor),
          ),
        ),
      ],
    );
  }

  Widget _buildHero(
    BuildContext context,
    AggregatedItem item,
    List<_ModernTab> tabs,
  ) {
    final series = item.type == 'BookSeries' ? item : null;
    item = _vm.seriesFeaturedBook ?? item;

    final textTheme = Theme.of(context).textTheme;
    final isEpisode = item.type == 'Episode';
    // A hidden logo falls back to the title text, as a missing one does.
    final showLogo = _sections.shows(DetailSection.logo);
    final logo = detailLogoRef(item, _sections, seriesLogoFor: const {'Episode'});
    final overview =
        detailOverview(item, widget.prefs, isSeerr: _vm.isSeerrOnly) ?? '';
    final hideTitleAndLogo = _landscape && _buildUpNext(context, item) != null;
    final hasUpNext = _landscape && _buildUpNext(context, item) != null;
    final ratingsRow = RatingsRow.forDetailScreen(
      item: item,
      extraRatings: _vm.ratings,
      prefs: widget.prefs,
    );

    final desktopScale = _desktopUiScale(prefs: widget.prefs);
    final logoScaleFactor = desktopScale > 1.1 ? 0.70 : 1.0;

    if (item.type == 'Person') {
      final profileUrl = _imageUrl(item);
      final profileBorderColor =
          Color(widget.prefs.get(UserPreferences.focusColor).colorValue);


      final avatar = Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: profileBorderColor, width: 3.0),
        ),
        child: CircleAvatar(
          radius: 60.0,
          backgroundColor: Colors.white.withValues(alpha: 0.1),
          backgroundImage: profileUrl != null
              ? offlineAwareImageProvider(profileUrl)
              : null,
          child: profileUrl == null
              ? const Icon(Icons.person, color: Colors.white54, size: 48)
              : null,
        ),
      );

      final personInfo = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            item.name,
            style: textTheme.displaySmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: _titleColor,
            ),
          ),
          const SizedBox(height: 8),
          PersonDates(item: item),
          if (_sections.shows(DetailSection.birthplace) &&
              item.productionLocations.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              item.productionLocations.first,
              style: textTheme.bodyMedium?.copyWith(
                color: Colors.white.withValues(alpha: 0.7),
              ),
            ),
          ],
        ],
      );

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: hasUpNext ? MainAxisSize.max : MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              avatar,
              const SizedBox(width: 24),
              Expanded(child: personInfo),
            ],
          ),
          if (_sections.shows(DetailSection.biography) &&
              overview.isNotEmpty) ...[
            const SizedBox(height: 24),
            _buildOverviewText(context, overview, maxWidth: 850),
          ],
          const SizedBox(height: 24),
          Focus(
            canRequestFocus: false,
            skipTraversal: true,
            onFocusChange: (focused) {
              if (focused) {
                widget.onToggleNavbar?.call(true);
                if (_scrollController.hasClients) {
                  _scrollController.animateTo(
                    0.0,
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeInOut,
                  );
                }
              }
            },
            child: DetailActionButtons(
              viewModel: _vm,
              itemId: item.id,
              selectedMediaSourceId: widget.selectedMediaSourceId,
              onSelectedMediaSourceChanged: widget.onSelectedMediaSourceChanged,
              tvPlayFocusNode: widget.initialFocusNode,
              downTarget: _tabBarDownTarget(tabs),
              upTarget: _overviewFocusNode,
              autoPlay: widget.autoPlay,
              modernStyle: true,
              fullWidthPrimary: !_landscape,
              maxVisibleButtonsOverride: null,
              onArrowRightAtEnd: _landscape ? _focusRightOfActions : null,
              actionRowRightFocusNode: _actionRowRightFocusNode,
              onFocusExtra: (_) {},
            ),
          ),
        ],
      );
    }

    final isMusicAlbumOrPlaylist = item.type == 'Playlist' || item.type == 'MusicAlbum';
    final isAudiobookOrBook = item.type == 'AudioBook' ||
        item.type == 'Book' ||
        (item.type == 'Audio' && item.isAudioLike) ||
        item.isAudiobook;

    if (isMusicAlbumOrPlaylist || isAudiobookOrBook) {
      final l10n = AppLocalizations.of(context);
      final coverUrl = _imageUrl(item);
      final isBookLayout = isAudiobookOrBook || item.type == 'Book';
      final coverImage = Container(
        width: 180,
        height: isBookLayout ? 240 : 180,
        decoration: BoxDecoration(
          borderRadius: AppRadius.circular(12),
          border: Border.all(
            color: AppColorScheme.onSurface.withValues(alpha: 0.18),
            width: 2.0,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.4),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: AppRadius.circular(10),
          child: coverUrl != null
              ? OfflineAwareImage(
                  imageUrl: coverUrl,
                  fit: BoxFit.cover,
                )
              : Container(
                  color: Colors.white.withValues(alpha: 0.05),
                  child: Icon(
                    isBookLayout
                        ? Icons.menu_book
                        : (item.type == 'MusicAlbum' ? Icons.album : Icons.playlist_play),
                    color: Colors.white24,
                    size: 64,
                  ),
                ),
        ),
      );

      final authorOrArtistName = series == null
          ? isBookLayout
              ? (_getAuthorName(item) ?? item.albumArtist)
              : item.albumArtist
          : item.name;

      final origSubtitle =
          item.partOfBook ??
          detailOriginalTitleLine(widget.prefs, series ?? item, hasLogo: false);

      final playlistInfo = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: _landscape ? 600 : (MediaQuery.sizeOf(context).width - 40),
            ),
            child: MarqueeText(
              text: detailHeading(widget.prefs, series ?? item),
              style: textTheme.displaySmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: _titleColor,
                shadows: _titleGlow(12),
              ) ?? const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 28),
            ),
          ),
          if (origSubtitle != null) ...[
            const SizedBox(height: 4),
            ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: _landscape ? 600 : (MediaQuery.sizeOf(context).width - 40),
              ),
              child: OriginalTitleSubtitle(
                text: origSubtitle,
                fontSize: _landscape ? 16 : 14,
              ),
            ),
          ],
          if (authorOrArtistName != null && authorOrArtistName.trim().isNotEmpty) ...[
            const SizedBox(height: 6),
            Focus(
              focusNode: _artistFocusNode,
              onKeyEvent: (node, event) {
                if (event is KeyDownEvent) {
                  if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
                    widget.initialFocusNode?.requestFocus();
                    return KeyEventResult.handled;
                  }
                  if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
                    return KeyEventResult.handled;
                  }
                }
                if (isActivateKey(event)) {
                  final artistId = item.albumArtists.isNotEmpty
                      ? item.albumArtists.first['Id']?.toString()
                      : null;
                  if (artistId != null) {
                    context.push(
                      Destinations.item(artistId, serverId: item.serverId),
                    );
                  }
                  return KeyEventResult.handled;
                }
                return KeyEventResult.ignored;
              },
              child: Builder(
                builder: (context) {
                  final focused = Focus.of(context).hasFocus;
                  return GestureDetector(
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
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        borderRadius: AppRadius.circular(4),
                        border: focused
                            ? Border.fromBorderSide(
                                ThemeRegistry.active.borders.focusBorder.copyWith(
                                  color: AppColorScheme.accent,
                                  width: 1.5,
                                ),
                              )
                            : null,
                      ),
                      child: Text(
                        authorOrArtistName,
                        style: textTheme.titleMedium?.copyWith(
                          color: AppColorScheme.accent,
                          fontWeight: FontWeight.bold,
                          shadows: _titleGlow(8),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
          const SizedBox(height: 8),
          Text(
            () {
              final parts = <String>[];
              if (item.productionYear != null) {
                parts.add(item.productionYear.toString());
              }
              final runtime = item.runtime;
              if (isBookLayout && runtime != null && runtime.inMinutes > 0) {
                parts.add(formatRuntimeShort(runtime));
              } else if (!isBookLayout && _vm.tracks.isNotEmpty) {
                final count = _vm.tracks.length;
                parts.add(l10n.trackCount(count));
              }
              if (isAudiobookOrBook) {
                parts.add(item.isAudiobook ? l10n.audiobooks : l10n.books);
              }
              if (item.genres.isNotEmpty) {
                final genresList = item.genres.take(2);
                parts.add(genresList.join(', '));
              }
              return parts.join(' • ');
            }(),
            style: textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.7),
            ),
          ),
          // Albums rarely carry a summary so this layout never showed one, but
          // for a book it is the point of the page.
          if (isAudiobookOrBook && overview.isNotEmpty) ...[
            const SizedBox(height: 16),
            _buildOverviewText(context, overview),
          ],
          const SizedBox(height: 24),
          Focus(
            canRequestFocus: false,
            skipTraversal: true,
            onFocusChange: (focused) {
              if (focused) {
                widget.onToggleNavbar?.call(true);
                if (_scrollController.hasClients) {
                  _scrollController.animateTo(
                    0.0,
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeInOut,
                  );
                }
              }
            },
            child: DetailActionButtons(
              viewModel: _vm,
              itemId: item.id,
              playlistTracksOverride:
                  item.type == 'Playlist' ? _displayedPlaylistTracks : null,
              selectedMediaSourceId: widget.selectedMediaSourceId,
              onSelectedMediaSourceChanged: widget.onSelectedMediaSourceChanged,
              tvPlayFocusNode: widget.initialFocusNode,
              downTarget: (item.type == 'Playlist' && _vm.tracks.isNotEmpty)
                  ? _playlistSortFocusNode
                  : (_vm.tracks.isNotEmpty
                      ? _trackFocusNodes.putIfAbsent(_vm.tracks.first.id, () => FocusNode())
                      : null),
              upTarget:
                  authorOrArtistName != null && authorOrArtistName.trim().isNotEmpty
                      ? _artistFocusNode
                      : null,
              autoPlay: widget.autoPlay,
              modernStyle: true,
              fullWidthPrimary: !_landscape,
              maxVisibleButtonsOverride: _landscape ? 10 : null,
              onArrowRightAtEnd: null,
              actionRowRightFocusNode: _actionRowRightFocusNode,
              onFocusExtra: (_) {},
            ),
          ),
        ],
      );

      if (_landscape) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            coverImage,
            const SizedBox(width: 28),
            Expanded(child: playlistInfo),
          ],
        );
      }
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: coverImage),
          const SizedBox(height: 20),
          playlistInfo,
        ],
      );
    }

    final selectedSource = selectedMediaSourceForItem(item, widget.selectedMediaSourceId);
    final showTech = widget.prefs.effectiveDetailShowTechnicalDetails;
    final techRow = showTech ? detailTechRow(context, item, selectedSource, sizeSeparator: true) : null;

    final seriesLogoHeight = (_landscape ? 90.0 : 64.0) * logoScaleFactor;
    final seriesLogoWidth = (_landscape ? 360.0 : 260.0) * logoScaleFactor;
    final itemLogoHeight = (_landscape ? 75.0 : 64.0) * logoScaleFactor;
    final itemLogoWidth = (_landscape ? 300.0 : 260.0) * logoScaleFactor;
    final seriesLogoTag = item.seriesLogoImageTag;
    final seriesLogoId = item.parentLogoItemId ?? item.seriesId;
    final hasSeriesLogo = showLogo &&
        seriesLogoTag != null &&
        seriesLogoId != null;
    final tagline = detailTagline(item, _sections) ?? '';

    final Column childrenCol = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: hasUpNext ? MainAxisSize.max : MainAxisSize.min,
      children: [
        if (!hideTitleAndLogo) ...[
          if (_seasonLogoHeading(item, textTheme, logoScaleFactor)
              case final seasonHeading?)
            seasonHeading
          else if (isEpisode) ...[
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: SizedBox(
                height: seriesLogoHeight,
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: hasSeriesLogo
                      ? LogoView(
                          imageUrl: _vm.imageApi.getLogoImageUrl(
                            seriesLogoId,
                            maxWidth: 350,
                            tag: seriesLogoTag,
                          ),
                          maxHeight: seriesLogoHeight,
                          maxWidth: seriesLogoWidth,
                        )
                      : (item.seriesName != null
                          ? Text(
                              item.seriesName!,
                              style: textTheme.labelLarge?.copyWith(
                                color: AppColorScheme.onSurface.withValues(alpha: 0.7),
                                letterSpacing: 1.2,
                              ),
                            )
                          : const SizedBox.shrink()),
                ),
              ),
            ),
            Text(
              item.name,
              style: (_landscape
                      ? textTheme.displaySmall
                      : textTheme.headlineMedium)
                  ?.copyWith(fontWeight: FontWeight.w700, color: _titleColor),
            ),
          ] else if (logo != null) ...[
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: SizedBox(
                height: itemLogoHeight,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    LogoView(
                      imageUrl: _vm.imageApi
                          .getLogoImageUrl(logo.id, maxWidth: 350, tag: logo.tag),
                      maxHeight: itemLogoHeight,
                      maxWidth: itemLogoWidth,
                    ),
                    ..._versionBadge(item, selectedSource, textTheme),
                  ],
                ),
              ),
            ),
            if (detailOriginalTitleLine(widget.prefs, item, hasLogo: true)
                case final origSubtitle?)
              Padding(
                padding: const EdgeInsets.only(top: 2, bottom: 2),
                child: OriginalTitleSubtitle(
                  text: origSubtitle,
                  fontSize: _landscape ? 16 : 14,
                ),
              ),
          ] else ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  child: Text(
                    detailHeading(widget.prefs, item),
                    style: (_landscape
                            ? textTheme.displaySmall
                            : textTheme.headlineMedium)
                        ?.copyWith(fontWeight: FontWeight.w700, color: _titleColor),
                  ),
                ),
                ..._versionBadge(item, selectedSource, textTheme),
              ],
            ),
            if (detailOriginalTitleLine(widget.prefs, item, hasLogo: false)
                case final origSubtitle?)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: OriginalTitleSubtitle(
                  text: origSubtitle,
                  fontSize: _landscape ? 16 : 14,
                ),
              ),
          ],
          const SizedBox(height: 6),
          modernMetadataLine(
            context,
            item,
            _vm,
            prefs: GetIt.instance<UserPreferences>(),
            mediaSource: selectedSource,
          ),
          IncompleteRecordingDetailLine(itemId: item.id),
          if (techRow != null) ...[
            const SizedBox(height: 6),
            techRow,
          ],
          if (ratingsRow != null) ...[
            const SizedBox(height: 6),
            ratingsRow,
          ],
          const SizedBox(height: 6),
        ],
        if (tagline.isNotEmpty) ...[
          if (!hideTitleAndLogo)
            const SizedBox(height: 8),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: _landscape ? 800 : double.infinity),
            child: BidiText(
              tagline,
              style: textTheme.titleSmall?.copyWith(
                fontStyle: FontStyle.italic,
                color: AppColorScheme.onSurface.withValues(alpha: 0.9),
              ),
            ),
          ),
        ],
        if (overview.isNotEmpty) ...[
          if (!hideTitleAndLogo || tagline.isNotEmpty)
            const SizedBox(height: 8),
          _buildOverviewText(
            context,
            overview,
            onArrowRight:
                hasUpNext ? () => _upNextFocusNode.requestFocus() : null,
          ),
        ],
        SizedBox(height: techRow != null ? 12 : 24),
        barEntry,
        Focus(
          canRequestFocus: false,
          skipTraversal: true,
          onFocusChange: (focused) {
            // As in DetailActionButtonsState.build.
            if (focused && !selecting) {
              widget.onToggleNavbar?.call(true);
              if (_scrollController.hasClients) {
                _scrollController.animateTo(
                  0.0,
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeInOut,
                );
              }
            }
          },
          child: DetailActionButtons(
            viewModel: _vm,
            itemId: item.id,
            onSelectItems: pageSelection?.onSelectItems,
            selectingItems: selecting,
            playlistTracksOverride:
                item.type == 'Playlist' ? _displayedPlaylistTracks : null,
            selectedMediaSourceId: widget.selectedMediaSourceId,
            onSelectedMediaSourceChanged: widget.onSelectedMediaSourceChanged,
            tvPlayFocusNode: widget.initialFocusNode,
            downTarget: _tabBarDownTarget(tabs),
            upTarget: selecting ? barEntryNode : _overviewFocusNode,
            autoPlay: widget.autoPlay,
            modernStyle: true,
            fullWidthPrimary: !_landscape,
            maxVisibleButtonsOverride: null,
            rowMaxWidth: _landscape
                ? ModernLandscapeLayout.heroWidthFor(
                    context,
                    hasUpNext: hasUpNext,
                    isBoxSet: item.type == 'BoxSet',
                  )
                : null,
            onArrowRightAtEnd: _landscape ? _focusRightOfActions : null,
            actionRowRightFocusNode: _actionRowRightFocusNode,
            extraFirstFocusNode: _extraFirstFocusNode,
            onFocusExtra: (_) {},
            actionsExpanded: widget.actionsExpanded,
            onActionsExpandedChanged: widget.onActionsExpandedChanged,
          ),
        ),
      ],
    );

    return childrenCol;
  }

  Widget? _buildUpNext(BuildContext context, AggregatedItem item) {
    // Queried several times per build but inserted once; build it once.
    if (!_upNextResolvedThisBuild) {
      _upNextCard = _computeUpNext(context, item);
      _upNextResolvedThisBuild = true;
    }
    return _upNextCard;
  }

  Widget? _computeUpNext(BuildContext context, AggregatedItem item) {
    // Hidden reads the same as nothing up next, which every caller handles.
    if (!_sections.shows(DetailSection.upNext)) return null;
    const supported = {'Series', 'Season', 'BoxSet'};
    if (!supported.contains(item.type)) return null;
    final isBoxSet = item.type == 'BoxSet';

    final l10n = AppLocalizations.of(context);
    AggregatedItem? episode;
    String? customLabel;

    if (item.type == 'Season') {
      if (_vm.episodes.isEmpty) return null;
      final seasonAllWatched = _vm.episodes.every((e) => e.isPlayed);
      final seasonAllUnwatched = _vm.episodes.every((e) => !e.isPlayed && (e.playedPercentage == null || e.playedPercentage == 0));
      if (seasonAllWatched) {
        // The episode being rewatched, as Play resumes it, else the first.
        episode =
            latestRewatch(_vm.episodes.where(isEligibleNextEpisodeCandidate)) ??
            _vm.episodes[0];
        customLabel = l10n.rewatchSeasonEpisode(
          episode.parentIndexNumber ?? item.indexNumber ?? 0,
          episode.indexNumber ?? 1,
        );
      } else if (!seasonAllUnwatched) {
        try {
          episode = _vm.episodes.firstWhere((e) => !e.isPlayed);
        } catch (_) {}
      }
    } else if (item.type == 'BoxSet') {
      episode = _vm.nextUp;
      if (episode != null) {
        final playedAll = _vm.playlistItems.every((item) => item.rawData['UserData']?['Played'] == true);
        if (playedAll) {
          customLabel = l10n.rewatchPlaylist;
        }
      }
    } else {
      episode = _vm.nextUp;
      if (episode == null && _vm.seriesEpisodes.isNotEmpty) {
        try {
          episode = _vm.seriesEpisodes.firstWhere((e) => !e.isPlayed);
        } catch (_) {
          episode =
              latestRewatch(
                _vm.seriesEpisodes.where(isEligibleNextEpisodeCandidate),
              ) ??
              _vm.seriesEpisodes.first;
          final s = episode.parentIndexNumber ?? 1;
          final e = episode.indexNumber ?? 1;
          customLabel = l10n.rewatchSeasonEpisode(s, e);
        }
      }
    }

    if (episode == null) return null;

    final code = episode.seasonEpisodeLabel(l10n);
    final title = code != null ? '$code - ${episode.name}' : episode.name;
    final combinedLabel = customLabel != null
        ? '$customLabel - ${episode.name}'
        : '${l10n.nextUp} - $title';
    final progress = (episode.playedPercentage ?? 0) / 100.0;
    return UpNextCard(
      label: combinedLabel,
      title: '',
      description: detailOverview(
        episode,
        widget.prefs,
        isSeerr: episode.serverId == 'seerr',
      ),
      imageUrl: _imageUrl(episode),
      aspectRatio: episode.primaryImageAspectRatio,
      progress: progress,
      remainingLabel: _remainingLabel(episode, l10n),
      focusNode: _upNextFocusNode,
      minimal: isBoxSet,
      width: isBoxSet ? 200.0 : double.infinity,
      onNavigateLeft: () {
        if (_overviewFocusNode.context?.mounted == true && _overviewFocusNode.canRequestFocus) {
          _overviewFocusNode.requestFocus();
        } else if (_actionRowRightFocusNode.context?.mounted == true && _actionRowRightFocusNode.canRequestFocus) {
          _actionRowRightFocusNode.requestFocus();
        } else {
          widget.initialFocusNode?.requestFocus();
        }
      },
      onNavigateDown: _focusSelectedTab,
      onTap: () async {
        final manager = GetIt.instance<PlaybackManager>();
        final targetEpisode = episode!;
        final hasProgress =
            (targetEpisode.playbackPosition?.inMilliseconds ?? 0) > 0 ||
            (targetEpisode.playedPercentage ?? 0) > 0;
        // On a season, follow the list as displayed so playback carries on
        // through the season instead of stopping after this one item.
        var queue = <AggregatedItem>[targetEpisode];
        var startIndex = 0;
        if (item.type == 'Season') {
          final playable = _vm.episodes
              .where(
                (e) =>
                    e.id == targetEpisode.id ||
                    isEligibleNextEpisodeCandidate(e),
              )
              .toList();
          final at = playable.indexWhere((e) => e.id == targetEpisode.id);
          if (at >= 0) {
            queue = playable;
            startIndex = at;
          }
        }
        await launchPlayerWhilePreparing(
          context,
          manager: manager,
          destination: Destinations.videoPlayer,
          startPlayback: (launchSession) async {
            await runPlaybackStart(
              launchSession,
              () => manager.playItems(
                queue,
                startIndex: startIndex,
                startPosition: hasProgress
                    ? (targetEpisode.playbackPosition ?? Duration.zero)
                    : Duration.zero,
              ),
            );
            return true;
          },
        );
      },
    );
  }

  String? _remainingLabel(AggregatedItem episode, AppLocalizations l10n) {
    final runtime = episode.runtime;
    if (runtime == null || runtime.inSeconds <= 0) return null;
    final position = episode.playbackPosition ?? Duration.zero;
    final remaining = runtime - position;
    if (remaining.inMinutes <= 0) return null;
    return l10n.timeRemaining(formatRuntimeShort(remaining));
  }

  /// Full-bleed cinematic backdrop owned by the Modern screen. The blur
  /// preference darkens it rather than blurring it, and with the backdrop
  /// switched off only the plain background is left. In landscape the
  /// image is right-aligned and embedded into the page with layered scrims: a
  /// strong left-to-right gradient keeping the left content readable, a
  /// bottom-to-top gradient blending the lower UI into the background, and a
  /// subtle edge vignette. In portrait it fades from the top into the content.
  Widget _buildBackdrop(bool landscape, String? backdropUrl) {
    final base = AppColorScheme.background;
    final item = _vm.item;
    final url = !widget.prefs.get(UserPreferences.detailsBackdropEnabled)
        ? null
        : backdropUrl ?? (item?.type == 'Person' ? (_randomBackdropUrl ?? _imageUrl(item!)) : null);
    final opacityFactor = detailBackdropAmount(widget.prefs) / 25.0;
    final maxAlpha = item?.type == 'Person' ? 0.40 : 0.80;
    final alpha = opacityFactor * maxAlpha;
    final gradientScale = 0.3 + 0.7 * opacityFactor;

    return Stack(
      fit: StackFit.expand,
      children: [
        ColoredBox(color: base),
        if (url != null && url.isNotEmpty) ...[
          DetailBackdropImage(
            url: url,
            prefs: widget.prefs,
            alignment: landscape ? Alignment.centerRight : Alignment.topCenter,
            crossfade: false,
          ),
          if (item?.type == 'Person' && _randomBackdropUrl == null)
            Positioned.fill(
              child: GlassSettings.blursBackdrop
                  ? BackdropFilter(
                      filter: ImageFilter.blur(
                        sigmaX: GlassSettings.capSigma(12),
                        sigmaY: GlassSettings.capSigma(12),
                      ),
                      child: Container(
                        color: AppColorScheme.scrim.withValues(alpha: 0.2),
                      ),
                    )
                  : Container(
                      color: AppColorScheme.scrim.withValues(alpha: 0.35),
                    ),
            ),
          ColoredBox(color: AppColorScheme.scrim.withValues(alpha: alpha)),
        ],
        if (landscape) ...[
          BakedGradient(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                base.withValues(alpha: gradientScale),
                base.withValues(alpha: 0.90 * gradientScale),
                base.withValues(alpha: 0.45 * gradientScale),
                base.withValues(alpha: 0.0),
              ],
              stops: const [0.0, 0.35, 0.60, 0.85],
            ),
          ),
          BakedGradient(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [
                base.withValues(alpha: gradientScale),
                base.withValues(alpha: 0.80 * gradientScale),
                base.withValues(alpha: 0.0),
              ],
              stops: const [0.0, 0.45, 0.80],
            ),
          ),
          BakedGradient(
            gradient: RadialGradient(
              center: Alignment.center,
              radius: 1.05,
              colors: [
                base.withValues(alpha: 0.0),
                base.withValues(alpha: 0.0),
                base.withValues(alpha: 0.32 * gradientScale),
              ],
              stops: const [0.0, 0.7, 1.0],
            ),
          ),
        ] else
          // Never reaches full opacity, so the image carries all the way down
          // rather than stopping partway.
          BakedGradient(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                base.withValues(alpha: 0.15 * gradientScale),
                base.withValues(alpha: 0.45 * gradientScale),
                base.withValues(alpha: 0.85 * gradientScale),
              ],
              stops: const [0.0, 0.55, 1.0],
            ),
          ),
      ],
    );
  }

  String? _imageUrl(AggregatedItem item) {
    final tag = item.primaryImageTag;
    if (tag != null && !item.id.startsWith('tmdb:')) {
      return _vm.imageApi.getPrimaryImageUrl(item.id, maxHeight: 360, tag: tag);
    }
    final posterPath = item.rawData['PosterPath'] as String?;
    if (posterPath != null && posterPath.isNotEmpty) {
      return seerrImageUrl(seerrPosterBase, posterPath);
    }
    final profilePath = item.rawData['ProfilePath'] as String?;
    if (profilePath != null && profilePath.isNotEmpty) {
      return 'https://image.tmdb.org/t/p/w500$profilePath';
    }
    return null;
  }

  void _selectTab(int index) {
    _tabPickedByUser = true;
    if (index == _selectedTab) {
      // With Expanded Tabs on, reselecting the current tab never collapses.
      if (!_expandedTabs) {
        setState(() {
          _selectedTab = -1;
          _selectedTabId = null;
        });
        if (_scrollController.hasClients) {
          _scrollController.animateTo(
            0.0,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        }
      }
      return;
    }

    final wasCollapsed = _selectedTab < 0;
    final item = _vm.item;
    if (item != null) {
      final l10n = AppLocalizations.of(context);
      final tabs = _tabsFor(item, l10n);
      if (index >= 0 && index < tabs.length) {
        _selectedTabId = tabs[index].id;
        // A focused tab has to stay in view, and focus coming down brings
        // the list along.
        _showNextUpEpisode =
            tabs[index].id == 'episodes' &&
            item.type == 'Series' &&
            !_tabNode(index).hasFocus;
      }
    }
    setState(() => _selectedTab = index);
    if (index >= 0 && !_expandedTabs && wasCollapsed) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scrollController.hasClients) {
          final desktopScale = _desktopUiScale(prefs: widget.prefs);
          _scrollController.animateTo(
            260.0 * desktopScale,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final item = _vm.item;
    if (item == null) return const SizedBox.shrink();
    _upNextResolvedThisBuild = false;

    if (item.type == 'Series') {
      _vm.loadAllSeriesEpisodes();
    }

    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    final desktopScale = _desktopUiScale(prefs: widget.prefs);
    final logoScaleFactor = desktopScale > 1.1 ? 0.70 : 1.0;

    _landscape = detailUsesLandscapeLayout(context);
    _sections = DetailSectionVisibility.of(widget.prefs);

    final tabs = _tabsFor(item, l10n);
    final isMusicAlbumOrPlaylist = item.type == 'Playlist' || item.type == 'MusicAlbum';

    // Reset tab selection if the item changed completely.
    if (_lastItemId != item.id) {
      _lastItemId = item.id;
      _tabPickedByUser = false;
      _selectedTab = (isMusicAlbumOrPlaylist || _expandedTabs || item.type == 'Season') ? 0 : -1;
      _selectedTabId = (_selectedTab == 0 && tabs.isNotEmpty) ? tabs[0].id : null;
    }

    if (isMusicAlbumOrPlaylist) {
      _selectedTab = 0;
      _selectedTabId = tabs.isNotEmpty ? tabs[0].id : null;
    } else if (tabs.isEmpty) {
      _selectedTab = -1;
      _selectedTabId = null;
    } else if (!_tabPickedByUser && _selectedTab == 0) {
      // Tabs that load later can land in front of the default one, so until the
      // user picks a tab the selection stays on whichever tab is first.
      _selectedTabId = tabs[0].id;
    } else {
      // Identity-aware resolution: anchor to _selectedTabId across dynamic tab insertions/prepending
      if (_selectedTabId != null) {
        final foundIndex = tabs.indexWhere((t) => t.id == _selectedTabId);
        if (foundIndex != -1) {
          _selectedTab = foundIndex;
        } else {
          // The selected tab is gone, hidden or emptied. Its old index now
          // belongs to whichever tab slid into the gap, so start over rather
          // than open that one under the old id. A collection's titles come
          // first, so what is left of them takes over from a group that went.
          final lostTitles =
              item.type == 'BoxSet' &&
              _vm.collectionItems.isNotEmpty &&
              const {'movies', 'series', 'other'}.contains(_selectedTabId);
          _selectedTab =
              (_expandedTabs || item.type == 'Season' || lostTitles) ? 0 : -1;
          _selectedTabId = _selectedTab >= 0 ? tabs[_selectedTab].id : null;
        }
      } else if (_selectedTab >= 0 && _selectedTab < tabs.length) {
        _selectedTabId = tabs[_selectedTab].id;
      } else if (_expandedTabs || item.type == 'Season') {
        _selectedTab = 0;
        _selectedTabId = tabs[0].id;
      } else {
        _selectedTab = -1;
      }
    }

    if (_shownTabId != _selectedTabId) {
      _shownTabId = _selectedTabId;
      forgetLastCard();
      if (selecting) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) pageSelection?.selection.listChanged();
        });
      }
    }

    if (tabs.isNotEmpty && _selectedTab >= 0 && _selectedTab < tabs.length && tabs[_selectedTab].id == 'details') {
      final targetItem = _getRelevantEpisode(item) ?? item;
      final isPlayable = targetItem.type != 'Series' && targetItem.type != 'Season' && targetItem.type != 'Person';
      // A server answers this with an error for an item that has no media
      // source, such as a playlist or an album.
      final hasSource = selectedMediaSourceForItem(targetItem, widget.selectedMediaSourceId) != null;
      // The card's copy is thrown away when the full item lands, and the
      // request with it.
      if (isPlayable && hasSource && !_builtForCardCopy) {
        _loadPlaybackInfo(targetItem);
      }
    }

    final tabContent = (tabs.isEmpty || _selectedTab < 0)
        ? const SizedBox.shrink()
        : tabs[_selectedTab].builder(context, item);

    final tabBar = tabs.isEmpty ? null : DetailsTabBar(
      pill: true,
      labels: [for (final t in tabs) t.label],
      selectedIndex: _selectedTab,
      onSelect: _selectTab,
      focusNodeFor: _tabNode,
      onExitLeft: () {
        final isTvSection = item.type == 'Season' || item.type == 'Series';
        if (isTvSection && widget.actionsExpanded) {
          // If More row is open, go to first extra button (Watched/Unwatched)
          _extraFirstFocusNode.requestFocus();
          return;
        }
        final navbarPosition = widget.prefs.get(UserPreferences.navbarPosition);
        if (navbarPosition == NavbarPosition.left && !selecting) {
          final focusNavbar = NavigationLayout.focusNavbarNotifier.value;
          if (focusNavbar != null) {
            focusNavbar();
            return;
          }
        }
        // Default: focus Play/Resume button
        widget.initialFocusNode?.requestFocus();
      },
      onExitUp: () {
        if (pageSelection?.focusBar() ?? false) return;
        widget.initialFocusNode?.requestFocus();
      },
      onNavigateDown: _onTabBarNavigateDown,
    );

    final Widget? tabBarWidget;
    if (isMusicAlbumOrPlaylist && tabs.isNotEmpty) {
      tabBarWidget = Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Text(
          item.type == 'Playlist' ? l10n.playlist : l10n.trackList,
          style: textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            shadows: _titleGlow(10),
          ),
        ),
      );
    } else {
      tabBarWidget = tabBar;
    }

    // Isolate hero art and backdrop into their own layers so scrolling content
    // does not re-rasterize them; the backdrop repaints only when its URL swaps.
    final hero = RepaintBoundary(child: _buildHero(context, item, tabs));
    final upNext = _buildUpNext(context, item);
    final backdrop = RepaintBoundary(
      child: ValueListenableBuilder<String?>(
        valueListenable: widget.backdropUrl,
        builder: (context, backdropUrl, _) =>
            _buildBackdrop(_landscape, backdropUrl),
      ),
    );
    final topInset = TopToolbar.baseHeightFor(context);

    final logo = detailLogoRef(item, _sections, seriesLogoFor: const {'Episode'});

    final ratingsRow = RatingsRow.forDetailScreen(
      item: item,
      extraRatings: _vm.ratings,
      prefs: widget.prefs,
    );

    final selectedSource = selectedMediaSourceForItem(item, widget.selectedMediaSourceId);

    final Widget? aboveHeroWidget = (_landscape && upNext != null)
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_seasonLogoHeading(item, textTheme, logoScaleFactor)
                  case final seasonHeading?) ...[
                seasonHeading,
                const SizedBox(height: 6),
              ] else if (logo != null) ...[
                SizedBox(
                  height: 75 * logoScaleFactor,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      LogoView(
                        imageUrl: _vm.imageApi
                            .getLogoImageUrl(logo.id, maxWidth: 350, tag: logo.tag),
                        maxHeight: 75 * logoScaleFactor,
                        maxWidth: 300 * logoScaleFactor,
                      ),
                      ..._versionBadge(item, selectedSource, textTheme),
                    ],
                  ),
                ),
                if (detailOriginalTitleLine(widget.prefs, item, hasLogo: true)
                    case final origSubtitle?) ...[
                  const SizedBox(height: 4),
                  OriginalTitleSubtitle(text: origSubtitle),
                ],
                const SizedBox(height: 6),
              ] else ...[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        detailHeading(widget.prefs, item),
                        style: textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w700, color: _titleColor),
                      ),
                    ),
                    ..._versionBadge(item, selectedSource, textTheme),
                  ],
                ),
                if (detailOriginalTitleLine(widget.prefs, item, hasLogo: false)
                    case final origSubtitle?) ...[
                  const SizedBox(height: 4),
                  OriginalTitleSubtitle(text: origSubtitle),
                ],
                const SizedBox(height: 6),
              ],
              modernMetadataLine(
                context,
                item,
                _vm,
                prefs: GetIt.instance<UserPreferences>(),
                mediaSource: selectedSource,
              ),
              IncompleteRecordingDetailLine(itemId: item.id),
              if (ratingsRow != null) ...[
                const SizedBox(height: 6),
                ratingsRow,
              ],
            ],
          )
        : null;

    final barBottom = pageSelection?.barBottom(context) ?? 0;
    final layout = _landscape
        ? ModernLandscapeLayout(
            underBar: underSelectionBar,
            barBottom: barBottom,
            barReach: pageSelection?.barReach(context) ?? 0,
            backdrop: backdrop,
            hero: hero,
            upNext: upNext,
            tabBar: tabBarWidget,
            tabContent: tabContent,
            topInset: topInset,
            scrollController: _scrollController,
            aboveHero: aboveHeroWidget,
            isBoxSet: item.type == 'BoxSet',
          )
        : ModernPortraitLayout(
            underBar: underSelectionBar,
            barBottom: barBottom,
            backdrop: backdrop,
            hero: hero,
            upNext: upNext,
            tabBar: tabBarWidget,
            tabContent: tabContent,
            topInset: topInset,
            scrollController: _scrollController,
          );

    return QuickReturnWrapper(
      scrollController: _scrollController,
      topFocusNode: widget.initialFocusNode,
      hideNavbar: true,
      takesBack: !selecting,
      child: layout,
    );
  }
}

class _ModernTab {
  final String id;
  final String label;
  final Widget Function(BuildContext, AggregatedItem) builder;
  const _ModernTab(this.id, this.label, this.builder);
}

class _DetailsContainer extends StatefulWidget {
  final Widget child;
  final bool isScrollable;
  final bool hasAudioButton;
  final bool hasSubtitleButton;
  final FocusNode audioButtonFocusNode;
  final FocusNode subtitleButtonFocusNode;
  final bool canRequestFocus;
  final FocusNode? focusNode;
  final VoidCallback? onNavigateUp;
  final VoidCallback? onSelect;

  const _DetailsContainer({
    required this.child,
    required this.isScrollable,
    required this.hasAudioButton,
    required this.hasSubtitleButton,
    required this.audioButtonFocusNode,
    required this.subtitleButtonFocusNode,
    required this.canRequestFocus,
    this.focusNode,
    this.onNavigateUp,
    this.onSelect,
  });

  @override
  State<_DetailsContainer> createState() => _DetailsContainerState();
}

class _DetailsContainerState extends State<_DetailsContainer> with FocusStateMixin {
  final ScrollController _scrollController = ScrollController();
  bool _hasInterceptor = false;

  void _registerBackInterceptor() {
    if (_hasInterceptor) return;
    _hasInterceptor = true;
    InlineBackInterceptor.push(_handleBack);
  }

  void _unregisterBackInterceptor() {
    if (!_hasInterceptor) return;
    _hasInterceptor = false;
    InlineBackInterceptor.remove(_handleBack);
  }

  bool _handleBack() {
    widget.onNavigateUp?.call();
    return true;
  }

  @override
  void dispose() {
    _unregisterBackInterceptor();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final focusColor = Color(
      GetIt.instance<UserPreferences>()
          .get(UserPreferences.focusColor)
          .colorValue,
    );

    return Focus(
      focusNode: widget.focusNode,
      canRequestFocus: widget.canRequestFocus,
      onFocusChange: (focused) {
        setFocused(focused);
        if (focused) {
          _registerBackInterceptor();
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              Scrollable.ensureVisible(
                context,
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeInOut,
                alignment: 0.0,
              );
            }
          });
        } else {
          _unregisterBackInterceptor();
        }
      },
      onKeyEvent: (_, event) {
        if (event.logicalKey.isBackKey) {
          if (event is KeyDownEvent) {
            widget.onNavigateUp?.call();
          }
          return KeyEventResult.handled;
        }

        // onKeyEvent always passes this handler its own node, so read the
        // actually-focused descendant to know which child is active.
        final focused = FocusManager.instance.primaryFocus;

        if (event is KeyDownEvent) {
          if (event.logicalKey == LogicalKeyboardKey.enter ||
              event.logicalKey == LogicalKeyboardKey.select) {
            if (focused == widget.audioButtonFocusNode ||
                focused == widget.subtitleButtonFocusNode) {
              return KeyEventResult.ignored;
            }
            if (widget.onSelect != null) {
              widget.onSelect!();
              return KeyEventResult.handled;
            }
          }
        }

        if (event is KeyDownEvent || event is KeyRepeatEvent) {
          if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
            if (focused == widget.focusNode) {
              if (widget.isScrollable) {
                final maxScroll = _scrollController.position.maxScrollExtent;
                final currentScroll = _scrollController.offset;
                if (currentScroll < maxScroll) {
                  _scrollController.animateTo(
                    (currentScroll + 60.0).clamp(0.0, maxScroll),
                    duration: const Duration(milliseconds: 100),
                    curve: Curves.easeOut,
                  );
                  return KeyEventResult.handled;
                }
              }
              if (widget.hasAudioButton) {
                widget.audioButtonFocusNode.requestFocus();
              } else if (widget.hasSubtitleButton) {
                widget.subtitleButtonFocusNode.requestFocus();
              }
              return KeyEventResult.handled;
            } else if (focused == widget.audioButtonFocusNode) {
              if (widget.hasSubtitleButton) {
                widget.subtitleButtonFocusNode.requestFocus();
              }
              return KeyEventResult.handled;
            } else if (focused == widget.subtitleButtonFocusNode) {
              return KeyEventResult.handled;
            }
          } else if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
            if (focused == widget.focusNode) {
              if (widget.isScrollable) {
                final currentScroll = _scrollController.offset;
                if (currentScroll > 0.0) {
                  _scrollController.animateTo(
                    (currentScroll - 60.0).clamp(0.0, double.infinity),
                    duration: const Duration(milliseconds: 100),
                    curve: Curves.easeOut,
                  );
                  return KeyEventResult.handled;
                }
              }
              widget.onNavigateUp?.call();
              return KeyEventResult.handled;
            } else if (focused == widget.audioButtonFocusNode) {
              widget.focusNode?.requestFocus();
              return KeyEventResult.handled;
            } else if (focused == widget.subtitleButtonFocusNode) {
              if (widget.hasAudioButton) {
                widget.audioButtonFocusNode.requestFocus();
              } else {
                widget.focusNode?.requestFocus();
              }
              return KeyEventResult.handled;
            }
          }
        }
        return KeyEventResult.ignored;
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        constraints: const BoxConstraints(maxHeight: 400),
        decoration: BoxDecoration(
          borderRadius: AppRadius.circular(12),
          border: Border.all(
            color: showFocusBorder
                ? focusColor
                : Colors.white.withValues(alpha: 0.08),
            width: showFocusBorder ? 1.5 : 1.0,
          ),
          color: Colors.white.withValues(alpha: 0.02),
        ),
        padding: const EdgeInsets.all(16),
        child: widget.isScrollable
            ? SingleChildScrollView(
                controller: _scrollController,
                child: widget.child,
              )
            : widget.child,
      ),
    );
  }
}

/// The info line under the title: date, rating, runtime, status pills and
/// the rest, as the viewer ordered them. Spotlight draws the same line.
Widget modernMetadataLine(
  BuildContext context,
  AggregatedItem item,
  ItemDetailViewModel vm, {
  required UserPreferences prefs,
  Map<String, dynamic>? mediaSource,
}) {
  final muted = AppColorScheme.onBackground.withValues(alpha: 0.75);
  final style = Theme.of(context).textTheme.bodyMedium?.copyWith(color: muted);
  final pieces = detailMetadataWidgets(
    context,
    detailMetadataParts(
      item,
      prefs: prefs,
      locale: Localizations.localeOf(context).toString(),
      mediaSource: mediaSource,
      episodes: vm.episodes,
      upcoming: vm.upcomingEpisode,
      seerr: seerrItemStatus(vm),
    ),
    style: style,
    runtimeIcon: Icon(Icons.schedule, size: 14, color: muted),
    episodeLabel: (season, episode, last) => seasonEpisodeText(
      AppLocalizations.of(context),
      season: season,
      episode: episode,
      last: last,
    )!,
  );
  if (pieces.isEmpty) return const SizedBox.shrink();

  return SeparatedWrap(
    separator: Text('·', style: style),
    spacing: 8,
    runSpacing: 6,
    children: pieces,
  );
}
