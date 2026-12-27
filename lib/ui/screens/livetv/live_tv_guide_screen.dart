import 'dart:async';
import 'dart:math' show min, max;

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show RenderAbstractViewport;
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../data/models/series_recording_episodes.dart';
import '../../../data/services/recording_owners_service.dart';
import '../../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../../data/services/user_data_sync.dart';
import '../../../l10n/app_localizations.dart';
import '../../widgets/emby_premiere_dialog.dart';
import '../../util/error_message.dart';
import '../../../util/platform_detection.dart';
import '../../../util/tv_ui_scale.dart';
import '../../../util/idiom/app_ui_idiom.dart';
import '../../navigation/destinations.dart';
import '../../widgets/adaptive/adaptive_dialog.dart';
import '../../widgets/bounded_network_image.dart';
import '../../widgets/horizontal_scroll_section.dart';
import '../../widgets/live_tv/incomplete_recording.dart';
import '../../widgets/live_tv/live_tv_mini_player.dart';
import '../../widgets/live_tv/live_tv_recording_icon.dart';
import '../../widgets/live_tv/recording_owner_line.dart';
import '../../widgets/live_tv/series_recording_dialog.dart';
import '../../widgets/live_tv/shared_recording_warning.dart';
import '../../widgets/overlay_sheet.dart';
import '../../widgets/local_search_field.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/focus/key_event_utils.dart';
import '../../../util/focus/siri_remote_glide.dart';
import '../../../playback/external_player_policy.dart';
import '../../../preference/user_preferences.dart';
import '../../../preference/preference_constants.dart';
import '../../../util/clock_format.dart';
import 'epg/epg_genre.dart';
import 'epg/widgets/epg_channel_cell.dart';
import 'epg/widgets/epg_filter_rail.dart';
import 'epg/widgets/epg_hero_preview.dart';
import 'epg/widgets/epg_now_next_card.dart';
import 'epg/widgets/epg_program_cell.dart';
import 'guide/guide_cell.dart';
import 'guide/guide_filter_picker.dart';
import 'guide/guide_filter_labels.dart';
import 'guide/guide_layout_profile.dart';
import 'guide/guide_selection.dart';
import 'guide/guide_window.dart';
import 'live_tv_channel_player_loader.dart';
import 'recording_from_start.dart';

// Start fetching the next batch of channel programs this many rows before the
// lazily-loaded edge, so rows are usually populated by the time they're visible.
const _kProgramPrefetchRows = 12;
const _kGuideScrollLead = 24.0;
const _kGuideLogoPrecacheRows = 24;
// Extra rows of slack above/below the viewport carried into the artwork
// prefetch window, so a small scroll doesn't immediately fall outside it.
const _kArtworkPrefetchRowMargin = 5;

/// How far back the guide will page. Most EPG sources keep little history,
/// so beyond this the grid would only ever show empty cells.
const _kMaxGuideHistory = Duration(hours: 24);

const _kMiniPlayerWidth = 300.0;
const _kMiniPlayerHeight = 168.0;
const _kCompactToolbarHeight = 38.0;
const _kMaxChannelSearchWidth = 360.0;
// A re-anchor waits this long after the last d-pad event, so the window
// never moves under an in-progress navigation.
const _kReanchorInputQuiet = Duration(seconds: 1);

// Holding up or down moves a row at a time for this long, then a page at a
// time, but no faster than one page per [_kHeldPageEvery] however quickly the
// remote repeats.
const _kHoldBeforePaging = Duration(milliseconds: 1500);
const _kHeldPageEvery = Duration(milliseconds: 350);

/// Indices of the controls row's buttons, left to right. LEFT/RIGHT walk this
/// range, so a button added to the row must take the next index in order.
const int _kWindowBarPrevious = 0;
const int _kWindowBarNow = 1;
const int _kWindowBarNext = 2;
const int _kWindowBarSort = 3;
const int _kWindowBarDate = 4;
const int _kWindowBarRecordings = 5;

/// Handed to an embedded [LiveTvGuideScreen] so its host's [PopScope] can
/// offer it a back press before closing the guide outright.
class LiveTvGuideBackController {
  bool Function()? _onBackPressed;

  /// True when the guide consumed the press (it reset itself); false when
  /// the host should proceed with its own close/exit handling.
  bool consumeBackPress() => _onBackPressed?.call() ?? false;
}

class LiveTvGuideScreen extends StatefulWidget {
  final DateTime Function() now;
  final bool miniPlayerMode;
  final GuideChannel? currentChannel;
  final GuideProgram? currentProgram;
  final GuideFilterChoice initialFilter;
  final ValueListenable<int?>? appleTvTextureId;

  /// When true the guide is embedded inside another screen's widget tree (the
  /// in-player Live TV overlay in this case) rather than pushed as its own route.
  /// In this mode the [Scaffold]/[SafeArea] chrome is dropped, the mini-player
  /// frame is transparent (the host draws the real video behind it), and channel
  /// selection / close are reported via [onChannelSelected] / [onClose] instead
  /// of [Navigator] pops.
  final bool embedded;

  final ValueChanged<GuidePlaybackSelection>? onChannelSelected;
  final bool Function()? canOpenFilterPicker;

  /// Lets the embedded player move the guide alongside its video surface.
  final ValueChanged<bool>? onFilterPanelChanged;

  /// Called when the user dismisses the embedded guide (activates the
  /// mini-player frame) instead of `Navigator.pop()`.
  final VoidCallback? onClose;

  /// Leaves the hosting player before opening recordings.
  final Future<void> Function()? onOpenRecordings;

  /// Lets an [embedded] host, which owns the only [PopScope] in its route,
  /// give this screen first refusal on a back press so it can reset to its
  /// entry state instead of always closing. Unused on the standalone route,
  /// which handles this itself.
  final LiveTvGuideBackController? backController;

  const LiveTvGuideScreen({
    super.key,
    this.now = DateTime.now,
    this.miniPlayerMode = false,
    this.currentChannel,
    this.currentProgram,
    this.initialFilter = (GuideFilter.all, null),
    this.appleTvTextureId,
    this.embedded = false,
    this.onChannelSelected,
    this.canOpenFilterPicker,
    this.onFilterPanelChanged,
    this.onClose,
    this.onOpenRecordings,
    this.backController,
  });

  /// Geometry of the mini-player video box in [embedded] mode, in the host
  /// overlay's coordinate space. Single source of truth shared with the host
  /// player so the real video surface it draws lines up with this frame:
  /// Include the content padding, the header padding and its border inset.
  static double get miniPlayerVideoLeft =>
      24 + 16 + ThemeRegistry.active.borders.cardBorder.strokeInset;
  static double get miniPlayerVideoTop =>
      20 + 12 + ThemeRegistry.active.borders.cardBorder.strokeInset;
  static const double miniPlayerVideoWidth = _kMiniPlayerWidth;
  static const double miniPlayerVideoHeight = _kMiniPlayerHeight;

  static double _filterPanelWidth(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return min(width, (width * 0.34).clamp(300.0, 480.0));
  }

  static bool _miniPlayerFitsSidePanel(BuildContext context) =>
      MediaQuery.sizeOf(context).width >=
      _filterPanelWidth(context) + miniPlayerVideoLeft + miniPlayerVideoWidth;

  static Offset filterPanelOffset(BuildContext context) {
    final panel = _filterPanelWidth(context);
    return Offset(
      Directionality.of(context) == TextDirection.ltr ? panel : -panel,
      0,
    );
  }

  @override
  State<LiveTvGuideScreen> createState() => _LiveTvGuideScreenState();
}

/// A vertical move that couldn't be resolved when the key was pressed. At
/// most one is held. It is superseded by the next navigation key and cancelled
/// outright by anything that invalidates the destination.
class _PendingVerticalMove {
  final String channelId;
  final DateTime anchorTime;
  final bool fromChannelRail;

  const _PendingVerticalMove({
    required this.channelId,
    required this.anchorTime,
    this.fromChannelRail = false,
  });
}

class _LiveTvGuideScreenState extends State<LiveTvGuideScreen>
    with WidgetsBindingObserver {
  late final LiveTvGuideViewModel _vm;
  @visibleForTesting
  LiveTvGuideViewModel get debugGuideViewModel => _vm;

  final _prefs = GetIt.instance<UserPreferences>();
  final _client = GetIt.instance<MediaServerClient>();

  int get _maxWindowBarIndex => _kWindowBarRecordings;
  final _guideErrorRetryFocus = FocusNode(debugLabel: 'GuideErrorRetry');
  final _channelScrollController = ScrollController();
  final _programScrollController = ScrollController();
  final _nowNextScrollController = ScrollController();
  final _timeHeaderHorizontalScrollController = ScrollController();
  final _guideHorizontalScrollController = ScrollController();
  final _miniPlayerFocusNode = FocusNode(debugLabel: 'GuideMiniPlayer');
  final Map<int, FocusNode> _channelFocusNodes = {};
  final Map<GuideFilter, FocusNode> _filterFocusNodes = {};
  late LiveTvCategoryDisplay _categoryDisplay;
  final _browseFocus = FocusNode(debugLabel: 'GuideBrowse');
  final _shortcutNodes = <GuideFilterChoice, FocusNode>{};
  // Keep the active keyboard when group metadata moves search into the Browse row.
  final _channelSearchKey = GlobalKey();
  final _channelSearchFocus = FocusNode(debugLabel: 'GuideSearch');
  final _channelSearch = TextEditingController();
  int _channelSearchRevision = 0;
  Timer? _channelSearchDebounce;
  bool? _pickerSidePanel;
  bool get _pickerOpen => _pickerSidePanel != null;
  ({
    Object request,
    String? channelId,
    int row,
    GuideFilterChoice choice,
    int navigation,
  })?
  _pendingPickerRestore;
  Future<void> Function()? _pendingPlaybackFocusRestore;
  bool _checkingPickerRestore = false;
  ({Object token, String channelId, int navigation, GuideFilterChoice choice})? _pendingChannelRebind;
  String? get _pendingChannelRebindId => _pendingChannelRebind?.channelId;
  bool _suppressPickerRestorePrefetch = false;
  bool get _showGroups =>
      _vm.supportsGroupPicker &&
      _vm.availableGroups.isNotEmpty &&
      _categoryDisplay != LiveTvCategoryDisplay.programmes;
  bool get _showProgrammeCategories =>
      !_showGroups || _categoryDisplay == LiveTvCategoryDisplay.both;
  bool get _usesPicker => widget.miniPlayerMode || _showGroups;
  TextDirection get _timelineDirection => Directionality.of(context);
  bool get _sidePanel {
    final pickerSidePanel = _pickerSidePanel;
    if (pickerSidePanel != null) return pickerSidePanel;
    final size = MediaQuery.sizeOf(context);
    if (widget.miniPlayerMode &&
        !LiveTvGuideScreen._miniPlayerFitsSidePanel(context)) {
      return false;
    }
    return PlatformDetection.isTV ||
        (PlatformDetection.useDesktopUi && _isLandscapeSize(size));
  }

  final Map<int, FocusNode> _windowBarFocusNodes = {};

  /// Where the controls row was left, so returning to it from either
  /// direction lands where the user last was.
  int _lastWindowBarIndex = _kWindowBarPrevious;

  bool _syncingScroll = false;
  bool _syncingHorizontalScroll = false;
  bool _isShowingDatePicker = false;
  bool _isOpeningRecordings = false;
  int? _lastFocusedRowIndex;
  final ValueNotifier<GuideProgram?> _focusedProgram = ValueNotifier(null);
  final ValueNotifier<GuideChannel?> _focusedChannel = ValueNotifier(null);
  final ValueNotifier<bool> _channelRailFocused = ValueNotifier(false);
  late final _previewListenable = Listenable.merge([
    _focusedProgram,
    _focusedChannel,
    _channelRailFocused,
  ]);

  /// Debounces the hero's per-program artwork lookup (see
  /// [LiveTvGuideViewModel.artworkSourceFor]) so scrolling through the
  /// channel column doesn't fire a request per row passed through.
  Timer? _artworkLookupDebounce;

  /// Debounces re-submitting the bounded artwork prefetch window on scroll, so
  /// a fling doesn't resubmit on every frame.
  Timer? _artworkPrefetchScrollDebounce;
  bool _didInitializeMiniPlayerMode = false;
  ({Object token, int navigation})? _pendingMiniPlayerFocus;
  bool _didRestoreInitialChannelFocus = false;
  bool _usedChannelSearch = false;
  bool _pickedFilter = false;

  late EpgMobileView _mobileView;
  // A placeholder for the one frame before the first layout measures the real
  // surface, which then replaces it. The canvas every television lays out on
  // is the closest guess there's going to be, and naming it keeps the
  // placeholder honest if that canvas ever moves.
  GuideLayoutProfile _layoutProfile = GuideLayoutProfile.fromAvailableArea(
    availableWidth: kTvDesignWidth,
    availableHeight: kTvDesignWidth * 9 / 16,
  );
  Duration? _pendingGuideWindow;

  /// Whether the current layout actually renders the hero band, the only
  /// widget that consumes per-program artwork.
  bool _heroVisible = false;

  /// The grid's selection model. Vertical navigation resolves against its
  /// anchor time instead of focus geometry. Seeded on the first cell focus.
  GuideSelection? _selection;

  /// The single deferred vertical move, or null when nothing is pending.
  _PendingVerticalMove? _pendingVerticalMove;

  Timer? _verticalHold;
  bool _verticalHoldPages = false;

  /// One-shot timer to the next half hour. Rescheduled when it fires.
  Timer? _reanchorTimer;
  Timer? _displayClockTimer;

  /// When the last d-pad event arrived, or null before the first one.
  DateTime? _lastDpadEventAt;
  int _navigationRevision = 0;
  int _playbackReturnRevision = 0;

  /// Mounted program rows by row index, so the screen can focus a cell in a
  /// row whose focus nodes are private to that row's state.
  final Map<int, _GuideProgramRowState> _rowStates = {};
  List<String> _visibleChannelIds = const [];
  final Set<String> _precachedGuideLogoUrls = <String>{};

  bool get _apple => AppUiIdiomResolver.isApple;

  // Standalone landscape guides can reclaim the route's top breathing room.
  // Mobile and embedded guides keep their existing inset.
  double _contentTopInset({bool landscape = false}) => guideContentTopInset(
    landscape: landscape,
    miniPlayerMode: widget.miniPlayerMode,
  );

  GuideFilterChoice get _playbackFilter =>
      _categoryDisplay == LiveTvCategoryDisplay.programmes && widget.initialFilter.$2 != null
          ? (GuideFilter.all, null)
          : widget.initialFilter;

  @override
  void didUpdateWidget(covariant LiveTvGuideScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    final restore = _pendingMiniPlayerFocus;
    final stationChanged = oldWidget.currentChannel?.id != widget.currentChannel?.id;
    if (stationChanged && restore != null) {
      _pendingMiniPlayerFocus = null;
      if (_canRestoreFocus(restore.navigation) && !_searchOrBrowseFocused) {
        _didInitializeMiniPlayerMode = false;
      }
    }
    _syncPlayback(oldWidget.initialFilter);
    if (stationChanged && restore != null && !_didInitializeMiniPlayerMode) {
      unawaited(_initializeMiniPlayerMode());
    }
  }

  void _syncPlayback(GuideFilterChoice previousFilter) {
    if (!widget.miniPlayerMode) return;
    // A late tune can finish after the viewer has already reopened the Guide.
    final followPlayback = widget.initialFilter != previousFilter &&
        !_pickedFilter && !_pickerOpen && !_usedChannelSearch;
    _vm.updatePlayback(widget.currentChannel?.id, filter: followPlayback ? _playbackFilter : null);
  }

  @override
  void initState() {
    super.initState();
    _categoryDisplay = _prefs.get(UserPreferences.liveTvCategoryDisplay);
    _vm = LiveTvGuideViewModel(
      _client,
      now: widget.now,
      initialSortBy: _prefs.get(UserPreferences.liveTvChannelSortBy),
      includeChannelGroups: true,
      previewChannelId: widget.miniPlayerMode
          ? widget.currentChannel?.id
          : null,
      initialFilter: _playbackFilter,
    );
    _prefs.addListener(_onCategoryDisplayChanged);
    _vm.addListener(_onChanged);
    userDataSync.addListener(_vm.syncChannelUserData);
    widget.backController?._onBackPressed = _consumeBackIfExploring;
    WidgetsBinding.instance.addObserver(this);
    _mobileView = _prefs.get(UserPreferences.epgMobileView);
    _focusedProgram.addListener(_scheduleArtworkLookup);
    _focusedChannel.addListener(_scheduleArtworkLookup);
    _channelRailFocused.addListener(_scheduleArtworkLookup);
    _channelSearchFocus.addListener(() {
      if (!_channelSearchFocus.hasFocus) return;
      // Removing a row can briefly send focus to Search during a rebind.
      if (_pendingChannelRebind == null) {
        _onNavigationKey();
      } else {
        _cancelPendingVerticalMove();
      }
    });

    _channelScrollController.addListener(_syncVerticalScroll);
    _programScrollController.addListener(_syncVerticalScroll);
    _timeHeaderHorizontalScrollController.addListener(
      _syncHorizontalFromHeader,
    );
    _guideHorizontalScrollController.addListener(_syncHorizontalFromGuide);
    _scheduleReanchor();
    _displayClockTimer = Timer.periodic(const Duration(seconds: 15), (_) {
      if (!mounted) return;
      setState(() {});
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final mediaQuery = MediaQuery.of(context);
      final landscape = _isLandscapeSize(mediaQuery.size);
      final area = guideAvailableArea(
        maxWidth: mediaQuery.size.width,
        maxHeight: mediaQuery.size.height,
        landscape: landscape,
        miniPlayerMode: widget.miniPlayerMode,
      );
      final profile = GuideLayoutProfile.fromAvailableArea(
        availableWidth: area.width,
        availableHeight: area.height,
        textScaleFactor: mediaQuery.textScaler.scale(1),
      );
      _layoutProfile = profile;
      unawaited(
        _vm.load(
          window: profile.guideWindow,
          windowStart: guideLeftEdge(widget.now()),
          livePosition: true,
        ),
      );
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    final now = widget.now();
    _scheduleReanchor();
    unawaited(_resumeGuide(now));
  }

  Future<void> _resumeGuide(DateTime now) async {
    final liveStart = guideLeftEdge(now);
    await _vm.reloadIfStale(
      window: _layoutProfile.guideWindow,
      windowStart: liveStart,
    );
    if (!mounted) return;
    _vm.scheduleBoundaryRefresh();
    await _vm.refreshAtQuarterHour();
  }

  void _syncVerticalScroll() {
    _scheduleArtworkPrefetch();
    if (_syncingScroll) return;
    if (!_channelScrollController.hasClients ||
        !_programScrollController.hasClients) {
      return;
    }

    _syncingScroll = true;
    try {
      final source = _channelScrollController.position.isScrollingNotifier.value
          ? _channelScrollController
          : _programScrollController;
      final target = source == _channelScrollController
          ? _programScrollController
          : _channelScrollController;
      if (target.hasClients) {
        target.jumpTo(source.offset);
      }
    } catch (_) {}
    _syncingScroll = false;
  }

  void _syncHorizontalFromHeader() {
    _syncHorizontalScroll(
      _timeHeaderHorizontalScrollController,
      _guideHorizontalScrollController,
    );
  }

  void _syncHorizontalFromGuide() {
    _syncHorizontalScroll(
      _guideHorizontalScrollController,
      _timeHeaderHorizontalScrollController,
    );
  }

  void _syncHorizontalScroll(ScrollController source, ScrollController target) {
    if (_syncingHorizontalScroll) return;
    if (!source.hasClients || !target.hasClients) return;

    _syncingHorizontalScroll = true;
    try {
      final targetOffset = source.offset.clamp(
        0.0,
        target.position.maxScrollExtent,
      );
      if ((target.offset - targetOffset).abs() > 0.5) {
        target.jumpTo(targetOffset);
      }
    } catch (_) {}
    _syncingHorizontalScroll = false;
  }

  void _onChanged() {
    if (!mounted) return;
    if (_vm.filter.isProgrammeCategory &&
        (!_showProgrammeCategories ||
            !_vm.availableProgrammeCategories.contains(_vm.filter))) {
      _vm.setFilter(GuideFilter.all);
      return;
    }
    if (_vm.state == GuideState.ready) _vm.scheduleBoundaryRefresh();
    _syncFilterControlFocus();
    final channels = _vm.filteredChannels;
    final channelIds = [for (final channel in channels) channel.id];
    _precacheGuideLogos(channels);
    // The whole lineup is submitted on ordinary lineups; only large ones
    // are bounded to the rows around the current viewport.
    _queueArtworkPrefetch();
    final previousIds = _visibleChannelIds;
    final lineupChanged = !listEquals(channelIds, previousIds);
    _visibleChannelIds = channelIds;
    setState(() {});
    unawaited(_initializeMiniPlayerMode());
    if (_vm.hasFailedWindow && PlatformDetection.isTV && _gridHasFocus) {
      _focusWindowRetry(_navigationRevision);
    }
    if (lineupChanged) {
      final programSelection = _selection;
      final restoreProgram =
          programSelection != null &&
          _rowStates.values.any((row) => row.hasPrimaryFocus);
      final navigation = _navigationRevision;
      final filter = _vm.filterChoice;
      // Removing the focused row can send focus anywhere, so only a key press
      // counts as the viewer moving on.
      bool canRestoreProgram() =>
          _canRestoreFocus(navigation, filter) && _pendingVerticalMove == null;

      _refreshFocusedChannelAfterLineupChange(previousIds);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        if (restoreProgram && canRestoreProgram()) {
          unawaited(
            _restoreChannelFocus(
              programSelection.channelId,
              canRestoreProgram,
              fallbackRow: max(
                0,
                previousIds.indexOf(programSelection.channelId),
              ),
              programSelection: programSelection,
            ),
          );
        } else {
          _rebindSelectionAfterLineupChange();
        }
      });
    }
    _scheduleInitialChannelFocus();
    if (_pendingPickerRestore != null) _schedulePickerRestore();
    final restorePlaybackFocus = _pendingPlaybackFocusRestore;
    if (restorePlaybackFocus != null && _vm.state != GuideState.loading) {
      _pendingPlaybackFocusRestore = null;
      if (_hasUsableLineup) unawaited(restorePlaybackFocus());
    }
    _scheduleApplyPendingVerticalMove();
  }

  String? _channelLogoUrl(GuideChannel? channel, {int? maxHeight}) {
    if (channel == null || channel.imageTag == null) return null;
    return _vm.imageApi.getPrimaryImageUrl(
      channel.id,
      maxHeight: maxHeight ?? _layoutProfile.rowHeight.toInt(),
      tag: channel.imageTag,
    );
  }

  void _precacheGuideLogos(Iterable<GuideChannel> channels) {
    if (!mounted) return;
    if (_precachedGuideLogoUrls.length > 512) {
      _precachedGuideLogoUrls.clear();
    }
    for (final channel in channels.take(_kGuideLogoPrecacheRows)) {
      final url = _channelLogoUrl(channel);
      if (url == null) continue;
      _precacheGuideLogoUrl(url, layoutWidth: 34, maxWidth: 128);
    }
  }

  void _scheduleArtworkPrefetch() {
    _artworkPrefetchScrollDebounce?.cancel();
    if (!_heroVisible) return;
    _artworkPrefetchScrollDebounce = Timer(
      const Duration(milliseconds: 250),
      () {
        if (mounted) _queueArtworkPrefetch();
      },
    );
  }

  /// Submits artwork prefetch for the channel rows near the current viewport,
  /// plus [_kArtworkPrefetchRowMargin] rows of slack above and below. Falls
  /// back to the first screenful of channels before the scroll controller has
  /// attached. Every submission replaces the pending queue, so a filter change
  /// can't leave requests for channels that are no longer shown ahead of the
  /// new work.
  ///
  /// The bound applies to every lineup, not just large ones. Submitting a
  /// whole lineup queued a request per program, which is the same load issue
  /// #666 was about spread across many small requests, and a submission
  /// bigger than the view model's artwork cache made each pass evict entries
  /// the next pass then re-fetched. Since [_onChanged] resubmits on every
  /// notification and each resolved fetch notifies, that fed itself. A
  /// viewport-sized submission stays well under the cache cap, so once its
  /// rows resolve a resubmission does nothing.
  void _queueArtworkPrefetch() {
    // The hero band is the only consumer of per-program artwork.
    if (!_heroVisible) return;
    final channels = _vm.filteredChannels;
    if (channels.isEmpty) {
      // A filter matching nothing must still drop work queued for the
      // lineup it replaced.
      _vm.queueArtworkPrefetch(const [], replace: true);
      return;
    }

    final rowHeight = _layoutProfile.rowHeight;

    var firstRow = 0;
    var visibleCount = _kGuideLogoPrecacheRows;
    if (_channelScrollController.hasClients) {
      final offset = _channelScrollController.offset;
      final viewport = _channelScrollController.position.viewportDimension;
      firstRow = (offset / rowHeight).floor();
      visibleCount = (viewport / rowHeight).ceil();
    }

    final start = (firstRow - _kArtworkPrefetchRowMargin).clamp(
      0,
      channels.length,
    );
    final end = (firstRow + visibleCount + _kArtworkPrefetchRowMargin).clamp(
      0,
      channels.length,
    );
    if (start >= end) return;

    _vm.queueArtworkPrefetch([
      for (final channel in channels.sublist(start, end))
        ..._vm.programsForChannel(channel.id),
    ], replace: true);
  }

  bool get _searchOrBrowseFocused =>
      _browseFocus.hasFocus || _channelSearchFocus.hasFocus;

  /// Only the channel rail or a programme cell can own grid focus.
  bool get _gridHasFocus =>
      _mayTakeFocus &&
      (_focusedChannelRow != null ||
          _rowStates.values.any((row) => row.hasPrimaryFocus));

  int? get _focusedChannelRow => _channelFocusNodes.entries
      .where((entry) => entry.value.hasFocus)
      .firstOrNull
      ?.key;

  void _trackChannelFocus(GuideChannel channel) {
    _channelRailFocused.value = true;
    _focusedProgram.value = null;
    _focusedChannel.value = channel;
  }

  /// Focus nodes use row indices, but category paging can insert new rows
  /// before the focused channel. Rebind by ID rather than selecting a different
  /// channel when its old index is reused.
  void _refreshFocusedChannelAfterLineupChange(List<String> previousIds) {
    final index = _focusedChannelRow;
    if (index == null) return;
    final channels = _vm.filteredChannels;
    final pending = _pendingChannelRebind;
    final previousId = pending?.channelId ?? previousIds.elementAtOrNull(index);
    if (previousId != null &&
        _pendingPickerRestore == null &&
        !_pickerOpen &&
        _mayTakeFocus) {
      var newIndex = channels.indexWhere((channel) => channel.id == previousId);
      if (newIndex < 0 &&
          PlatformDetection.isTV &&
          _vm.state == GuideState.ready) {
        if (channels.isNotEmpty) {
          newIndex = _channelSearch.text.trim().isEmpty
              ? min(index, channels.length - 1)
              : 0;
        } else if (_channelSearch.text.trim().isNotEmpty) {
          _channelSearchFocus.requestFocus();
          return;
        }
      }
      if (newIndex >= 0 && newIndex != index) {
        final channel = channels[newIndex];
        if (pending != null &&
            pending.channelId == channel.id &&
            pending.navigation == _navigationRevision &&
            pending.choice == _vm.filterChoice) {
          return;
        }
        _trackChannelFocus(channel);
        unawaited(_rebindChannelFocus(channel.id));
        return;
      }
    }
    _pendingChannelRebind = null;
    final channel = channels.elementAtOrNull(index);
    if (channel != null && _focusedChannel.value?.id != channel.id) {
      _trackChannelFocus(channel);
    }
  }

  Future<void> _rebindChannelFocus(
    String channelId, {
    FocusNode? fromControl,
  }) async {
    final request = (
      token: Object(),
      channelId: channelId,
      navigation: _navigationRevision,
      choice: _vm.filterChoice,
    );
    _pendingChannelRebind = request;
    bool canRestore() =>
        _canRestoreFocus(request.navigation, request.choice) &&
        _pendingChannelRebind == request &&
        (fromControl == null || fromControl.hasFocus);

    await _restoreChannelFocus(channelId, canRestore);
    if (_pendingChannelRebind == request) _pendingChannelRebind = null;
  }

  /// Scrolling can rebuild the rows and change their order. Resolve the station
  /// again after layout before handing focus to an index-based focus node.
  Future<GuideChannel?> _restoreChannelFocus(
    String? channelId,
    bool Function() canRestore, {
    int? fallbackRow,
    GuideSelection? programSelection,
  }) async {
    final binding = WidgetsBinding.instance;
    (int, double?)? lastGridJump;
    var firstListFrame = true;
    while (true) {
      binding.scheduleFrame();
      await binding.endOfFrame;
      if (!canRestore()) return null;
      final rows = _vm.filteredChannels;
      if (rows.isEmpty) return null;
      var index = rows.indexWhere((channel) => channel.id == channelId);
      if (index < 0 && fallbackRow != null) {
        index = min(fallbackRow, rows.length - 1);
      }
      if (index < 0) return null;
      final mountedRow = _channelFocusNodes[index]?.context?.mounted == true;
      if (_nowNextScrollController.hasClients) {
        if (firstListFrame) {
          firstListFrame = false;
          continue;
        }
        if (_scrollTowardNowNextCard(index)) continue;
      } else if (lastGridJump?.$1 != index || !mountedRow) {
        // A new page can move the target before the grid measures its new end.
        final jump = (
          index,
          _channelScrollController.positions.firstOrNull?.maxScrollExtent,
        );
        if (jump == lastGridJump) return null;
        lastGridJump = jump;
        if (!mountedRow || _gridRowOutsideViewport(index)) {
          _lastFocusedRowIndex = null;
        }
        _scrollToRow(index, animate: false);
        continue;
      }
      if (!mountedRow) return null;
      final channel = rows[index];
      if (programSelection != null &&
          _rowStates[index] != null) {
        final cells = _cellsForChannel(channel.id);
        if (cells.isNotEmpty && !_cellsAreLoading(cells)) {
          final anchor = programSelection.anchorTime;
          final restored = channel.id == programSelection.channelId
              ? reanchorSelection(
                  current: programSelection,
                  cells: cells,
                  now: widget.now(),
                )
              : GuideSelection.inCell(
                  channel.id,
                  cells[resolveCellIndexAt(cells, anchor)],
                  anchor,
                );
          _selection = restored;
          _focusSelectedCell(restored, cells);
          return channel;
        }
        if (_cellsAreLoading(cells) && _channelSearch.text.trim().isNotEmpty) {
          _focusChannelRow(index, animate: false);
          _pendingVerticalMove = _PendingVerticalMove(
            channelId: channel.id,
            anchorTime: programSelection.anchorTime,
            fromChannelRail: true,
          );
          return channel;
        }
      }
      _focusChannelRow(index, animate: false);
      return channel;
    }
  }

  /// Now/Next cards have variable heights. Move toward an offscreen card
  /// using the nearest built row, then resolve the channel again after layout.
  bool _scrollTowardNowNextCard(int index) {
    final target = _channelFocusNodes[index]?.context;
    if (target != null && target.mounted) {
      unawaited(Scrollable.ensureVisible(target, alignment: 0.5));
      return false;
    }
    final position = _nowNextScrollController.position;
    double offset;
    if (index == 0) {
      offset = position.minScrollExtent;
    } else if (index == _visibleChannelIds.length - 1) {
      offset = position.maxScrollExtent;
    } else {
      final built = _channelFocusNodes.entries.where(
        (row) => row.value.context?.mounted == true,
      );
      if (built.isEmpty) return false;
      final nearest = built.reduce(
        (a, b) => (a.key - index).abs() < (b.key - index).abs() ? a : b,
      );
      final card = nearest.value.context!.findRenderObject()!;
      final top = RenderAbstractViewport.of(card)
          .getOffsetToReveal(card, 0)
          .offset;
      // Every card is at least one tap target tall, so this approaches the
      // destination even when neighboring cards show different amounts of text.
      offset = top + (index - nearest.key) * kMinInteractiveDimension;
    }
    offset = offset.clamp(position.minScrollExtent, position.maxScrollExtent);
    if (offset == position.pixels) return false;
    final focus = FocusManager.instance.primaryFocus;
    if (focus != null && _channelFocusNodes.containsValue(focus)) {
      // Keep focus in the scope while the scrolled-out row is replaced.
      focus.unfocus(disposition: UnfocusDisposition.scope);
    }
    position.jumpTo(offset);
    return true;
  }

  void _rebindSelectionAfterLineupChange() {
    // Let an unfinished page move reach the station the viewer chose.
    if (_pendingVerticalMove != null) return;
    final selection = _selection;
    final channels = _vm.filteredChannels;
    if (selection == null || channels.isEmpty) return;

    var rowIndex = channels.indexWhere(
      (channel) => channel.id == selection.channelId,
    );
    if (rowIndex < 0) {
      rowIndex = (_lastFocusedRowIndex ?? 0).clamp(0, channels.length - 1);
      final channelId = channels[rowIndex].id;
      final cells = _cellsForChannel(channelId);
      if (cells.isEmpty) return;
      final cell = cells[resolveCellIndexAt(cells, selection.anchorTime)];
      _selection = GuideSelection.inCell(channelId, cell, selection.anchorTime);
    }
    final rebound = _selection!;
    final cells = _cellsForChannel(rebound.channelId);
    if (cells.isEmpty) return;
    // Keep program selection up to date, but don't scroll or take focus from
    // a channel column being rebound by ID as category pages arrive.
    if (_pendingChannelRebindId != null ||
        (_channelRailFocused.value && _focusedChannelRow != null)) {
      return;
    }
    _scrollToRow(rowIndex);
    if (_gridHasFocus) _focusSelectedCell(rebound, cells);
  }

  bool get _hasUsableLineup => _vm.state == GuideState.ready || _vm.hasFailedPage;

  Future<void> _initializeMiniPlayerMode() async {
    if (!widget.miniPlayerMode ||
        _didInitializeMiniPlayerMode ||
        !_hasUsableLineup) {
      return;
    }

    final channels = _vm.filteredChannels;
    if (channels.isEmpty) return;

    final currentChannelId = widget.currentChannel?.id;
    final channel = channels.firstWhere(
      (channel) => channel.id == currentChannelId,
      orElse: () => channels.first,
    );

    _didInitializeMiniPlayerMode = true;
    _focusedChannel.value = channel;
    _focusedProgram.value = _currentProgramForChannel(channel.id);

    final navigation = _navigationRevision;
    final choice = _vm.filterChoice;
    final restore = (token: Object(), navigation: navigation);
    _pendingMiniPlayerFocus = restore;
    bool canRestore() {
      if (_pendingMiniPlayerFocus != restore ||
          widget.currentChannel?.id != currentChannelId) {
        return false;
      }
      final ownsFocus = _canRestoreFocus(navigation) && !_searchOrBrowseFocused;
      if (ownsFocus &&
          _vm.state == GuideState.loading &&
          _pendingGuideWindow != null) {
        _didInitializeMiniPlayerMode = false;
      }
      return ownsFocus && _hasUsableLineup;
    }

    if (currentChannelId != null &&
        currentChannelId != channel.id &&
        choice.$1.isProgrammeCategory &&
        canRestore()) {
      final display = _categoryDisplay;
      await _ensureCategoryChannel(currentChannelId, canRestore);
      if (_pendingMiniPlayerFocus != restore) return;
      if (_vm.filterChoice != choice &&
          (_categoryDisplay == display ||
              !_vm.filteredChannels.any((row) => row.id == currentChannelId))) {
        _pendingMiniPlayerFocus = null;
        return;
      }
    }
    await _restoreChannelFocus(
      currentChannelId ?? channel.id,
      canRestore,
      fallbackRow: 0,
    );
    if (_pendingMiniPlayerFocus == restore) _pendingMiniPlayerFocus = null;
  }

  // A clock tick can discard a pending lookup without changing the filter.
  Future<void> _ensureCategoryChannel(String channelId, bool Function() canRestore) async {
    final choice = _vm.filterChoice;
    while (canRestore() && _vm.filterChoice == choice) {
      final window = (_vm.windowStart, _vm.windowEnd);
      await _vm.ensureCategoryChannel(channelId);
      if (!mounted || window == (_vm.windowStart, _vm.windowEnd)) return;
    }
  }

  void _scheduleInitialChannelFocus() {
    if (widget.miniPlayerMode ||
        _didRestoreInitialChannelFocus ||
        _usedChannelSearch ||
        !_hasUsableLineup ||
        _vm.filteredChannels.isEmpty) {
      return;
    }

    // A viewer already on the toolbar owns focus, even after the next page.
    _didRestoreInitialChannelFocus = true;
    if (_searchOrBrowseFocused || _shortcutNodes.containsValue(FocusManager.instance.primaryFocus)) {
      return;
    }
    final navigation = _navigationRevision;
    final choice = _vm.filterChoice;
    unawaited(
      _restoreChannelFocus(
        _prefs.get(UserPreferences.liveTvLastChannelId).trim(),
        () {
          final canRestore =
              _canRestoreFocus(navigation, choice) &&
              !_usedChannelSearch &&
              !_searchOrBrowseFocused;
          if (canRestore &&
              _vm.state == GuideState.loading &&
              _pendingGuideWindow != null) {
            _didRestoreInitialChannelFocus = false;
          }
          return canRestore && _hasUsableLineup;
        },
        fallbackRow: 0,
      ),
    );
  }

  /// [animate] is false for jumps that reposition the whole grid to a
  /// channel that may be nowhere near the current viewport -- entering the
  /// guide, or the back-to-entry reset -- where animating the tween across a
  /// long lineup is pure wasted paint on slower hardware. Ordinary vertical
  /// navigation keeps the animated version so a one-row move still reads as
  /// a scroll.
  void _scrollToRow(int index, {bool animate = true}) {
    final offset = index * _layoutProfile.rowHeight;
    // The remembered row alone is insufficient after reloading the lists.
    if (_lastFocusedRowIndex == index && _isScrolledTo(offset)) return;
    _lastFocusedRowIndex = index;
    for (final controller in [
      _channelScrollController,
      _programScrollController,
    ]) {
      if (!controller.hasClients) continue;
      final clamped = offset.clamp(0.0, controller.position.maxScrollExtent);
      if (animate) {
        controller.animateTo(
          clamped,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      } else {
        controller.jumpTo(clamped);
      }
    }
  }

  /// Whether both row lists already sit at [offset], clamped to what each
  /// can scroll to.
  bool _isScrolledTo(double offset) {
    for (final controller in [
      _channelScrollController,
      _programScrollController,
    ]) {
      if (!controller.hasClients) continue;
      final position = controller.position;
      final target = offset.clamp(0.0, position.maxScrollExtent);
      if ((position.pixels - target).abs() > 0.5) return false;
    }
    return true;
  }

  FocusNode _channelFocusNodeFor(int index) {
    return _channelFocusNodes.putIfAbsent(
      index,
      () => FocusNode(debugLabel: 'GuideChannel:$index'),
    );
  }

  /// Whether focus is this screen's to take right now.
  ///
  /// Several of these requests are deferred to a post-frame callback, and a
  /// route pushed on top of the guide does NOT unmount it -- the guide stays
  /// alive underneath. So `mounted` alone is not enough: a callback landing
  /// after the viewer opened a channel would pull focus out of the player and
  /// back onto a row nobody can see, leaving the remote apparently dead
  /// because every key goes to the hidden screen. Measured on a Shield with
  /// primaryFocus stranded on `GuideFilter:0` while the player was on top.
  ///
  /// A null route means the guide is embedded rather than pushed, and then
  /// nothing is on top of it to protect.
  bool get _mayTakeFocus {
    if (!mounted) return false;
    final route = ModalRoute.of(context);
    return route == null || route.isCurrent;
  }

  bool _canRestoreFocus(int navigation, [GuideFilterChoice? choice]) =>
      _mayTakeFocus &&
      !_pickerOpen &&
      _navigationRevision == navigation &&
      (choice == null || _vm.filterChoice == choice);

  bool _focusUnchangedOrUnset(FocusNode? original) {
    final focus = FocusManager.instance.primaryFocus;
    return focus == original || focus is FocusScopeNode || focus == null;
  }

  void _focusChannelRow(int index, {bool animate = true}) {
    if (!_mayTakeFocus) return;
    _cancelPendingVerticalMove();
    _scrollToRow(index, animate: animate);
    _channelFocusNodeFor(index).requestFocus();
  }

  void _focusMiniPlayer() {
    if (!widget.miniPlayerMode || !_mayTakeFocus) return;
    _cancelPendingVerticalMove();
    _miniPlayerFocusNode.requestFocus();
  }

  /// Returns focus to the video, the filter control, or Search in compact view.
  bool _focusGuideHeader() {
    if (!_mayTakeFocus) return false;
    var target = _usesPicker ? _browseFocus : _filterFocusNodes[_vm.filter];
    if (widget.miniPlayerMode) target = _miniPlayerFocusNode;
    if (target == null || target.context?.mounted != true) {
      target = _channelSearchFocus;
    }
    if (target.context?.mounted != true) return false;
    _onNavigationKey();
    target.requestFocus();
    return true;
  }

  void _syncFilterControlFocus() {
    if (!_mayTakeFocus) return;
    final focused = FocusManager.instance.primaryFocus;
    final onShortcut = _shortcutNodes.containsValue(focused);
    if (_usesPicker) {
      if (_filterFocusNodes.containsValue(focused) ||
          (onShortcut &&
              !_shortcuts.any((choice) => _shortcutNodes[choice] == focused))) {
        _browseFocus.requestFocus();
      }
    } else if (_browseFocus.hasPrimaryFocus || onShortcut) {
      _focusFilterRail();
    }
  }

  void _focusFilterRail() {
    if (!_mayTakeFocus) return;
    _cancelPendingVerticalMove();
    if (_usesPicker) {
      _browseFocus.requestFocus();
    } else {
      _filterFocusNodeFor(_vm.filter).requestFocus();
    }
  }

  /// Moves within the controls row, refusing a move off either end.
  void _focusWindowBar(int index) {
    if (index < _kWindowBarPrevious || index > _maxWindowBarIndex) return;
    if (!_mayTakeFocus) return;
    _cancelPendingVerticalMove();
    _lastWindowBarIndex = index;
    _windowBarFocusNodeFor(index).requestFocus();
  }

  /// UP out of the grid or channel column.
  void _focusAboveGrid() {
    if (widget.miniPlayerMode) {
      if (PlatformDetection.isTV && _browseFocus.context?.mounted == true) {
        _focusFilterRail();
      } else {
        _focusMiniPlayer();
      }
      return;
    }
    // Compact phone search hides the window controls.
    final target = _windowBarFocusNodes[_lastWindowBarIndex];
    if (target?.context?.mounted != true &&
        _channelSearchFocus.context?.mounted == true) {
      _channelSearchFocus.requestFocus();
      return;
    }
    _focusBelowToolbar();
  }

  void _focusBelowToolbar() {
    if (_windowBarFocusNodes[_lastWindowBarIndex]?.context?.mounted == true) {
      _focusWindowBar(_lastWindowBarIndex);
    } else if (_guideErrorRetryFocus.context?.mounted == true) {
      _guideErrorRetryFocus.requestFocus();
    } else if (_nowNextScrollController.hasClients) {
      final first = _vm.filteredChannels.firstOrNull;
      if (first != null) _focusToolbarStation(first.id);
    } else if (_channelScrollController.hasClients) {
      _focusLastChannelRow();
    }
  }

  void _focusLastChannelRow() {
    if (_vm.state == GuideState.error &&
        _guideErrorRetryFocus.context?.mounted == true) {
      _guideErrorRetryFocus.requestFocus();
      return;
    }
    if (_vm.filteredChannels.isEmpty) return;
    _focusToolbarStation(
      _focusedChannel.value?.id,
      fallbackRow: _lastFocusedRowIndex ?? 0,
    );
  }

  void _focusToolbarStation(String? channelId, {int? fallbackRow}) {
    _cancelPendingVerticalMove();
    final navigation = _navigationRevision;
    final choice = _vm.filterChoice;
    unawaited(
      _restoreChannelFocus(
        channelId,
        () => _canRestoreFocus(navigation, choice),
        fallbackRow: fallbackRow,
      ),
    );
  }

  bool _gridRowOutsideViewport(int index) {
    final scroll = _channelScrollController.positions.firstOrNull;
    if (scroll == null) return false;
    final rowTop = index * _layoutProfile.rowHeight;
    return rowTop < scroll.pixels ||
        rowTop + _layoutProfile.rowHeight >
            scroll.pixels + scroll.viewportDimension;
  }

  Future<void> _openDatePicker() async {
    if (_isShowingDatePicker) return;
    _cancelPendingVerticalMove();
    _isShowingDatePicker = true;
    try {
      final picked = await showDatePicker(
        context: context,
        initialDate: _vm.guideDate,
        firstDate: widget.now().subtract(const Duration(days: 7)),
        lastDate: widget.now().add(const Duration(days: 14)),
        builder: (context, child) {
          return FocusTraversalGroup(
            policy: OrderedTraversalPolicy(),
            child: child ?? const SizedBox.shrink(),
          );
        },
      );
      if (mounted && picked != null) {
        _onNavigationKey();
        final navigation = _navigationRevision;
        final choice = _vm.filterChoice;
        await _vm.setDate(picked);
        if (_canRestoreFocus(navigation, choice)) {
          _anchorInWindow(focusGrid: !_channelSearchFocus.hasFocus);
        }
      }
    } finally {
      _isShowingDatePicker = false;
    }
  }

  void _openSortDialog() {
    _cancelPendingVerticalMove();
    final l10n = AppLocalizations.of(context);
    showFocusRestoringDialog(
      context: context,
      builder: (dialogContext) => AlertDialog.adaptive(
        backgroundColor: AppColorScheme.surface,
        title: Text(l10n.sortBy, style: const TextStyle(color: Colors.white)),
        content: RadioGroup<ChannelSortBy>(
          groupValue: _vm.sortBy,
          onChanged: (value) {
            if (value == null) return;
            _prefs.set(UserPreferences.liveTvChannelSortBy, value);
            _cancelPendingVerticalMove();
            _vm.setSortBy(value);
            Navigator.of(dialogContext).pop();
          },
          // RadioGroup binds the arrow keys to "select the adjacent radio", so
          // on a d-pad the first move commits a sort and closes the dialog.
          // Restore plain directional focus. Centre-press still picks.
          child: Shortcuts(
            shortcuts: const <ShortcutActivator, Intent>{
              SingleActivator(LogicalKeyboardKey.arrowUp):
                  DirectionalFocusIntent(TraversalDirection.up),
              SingleActivator(LogicalKeyboardKey.arrowDown):
                  DirectionalFocusIntent(TraversalDirection.down),
              SingleActivator(LogicalKeyboardKey.arrowLeft):
                  DirectionalFocusIntent(TraversalDirection.left),
              SingleActivator(LogicalKeyboardKey.arrowRight):
                  DirectionalFocusIntent(TraversalDirection.right),
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final option in ChannelSortBy.values)
                  RadioListTile<ChannelSortBy>(
                    value: option,
                    autofocus: option == _vm.sortBy,
                    title: Text(
                      option.displayName,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _openRecordings() async {
    if (_isOpeningRecordings) return;
    _cancelPendingVerticalMove();
    _isOpeningRecordings = true;
    try {
      if (widget.onOpenRecordings case final open?) {
        await open();
      } else {
        await context.push(Destinations.liveTvRecordings);
      }
    } finally {
      _isOpeningRecordings = false;
    }
    if (!mounted) return;
    await _vm.reloadIfRecordingsChanged();
    if (mounted) unawaited(_initializeMiniPlayerMode());
  }

  @override
  void dispose() {
    userDataSync.removeListener(_vm.syncChannelUserData);
    _prefs.removeListener(_onCategoryDisplayChanged);
    widget.backController?._onBackPressed = null;
    _reanchorTimer?.cancel();
    _displayClockTimer?.cancel();
    _verticalHold?.cancel();
    _artworkLookupDebounce?.cancel();
    _artworkPrefetchScrollDebounce?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    _vm.cancelBoundaryRefresh();
    _vm.removeListener(_onChanged);
    _vm.dispose();
    _focusedProgram.removeListener(_scheduleArtworkLookup);
    _focusedChannel.removeListener(_scheduleArtworkLookup);
    _channelRailFocused.removeListener(_scheduleArtworkLookup);
    _guideErrorRetryFocus.dispose();
    _channelScrollController.dispose();
    _programScrollController.dispose();
    _nowNextScrollController.dispose();
    _timeHeaderHorizontalScrollController.dispose();
    _guideHorizontalScrollController.dispose();
    _miniPlayerFocusNode.dispose();
    for (final node in _shortcutNodes.values) {
      node.dispose();
    }
    _browseFocus.dispose();
    _channelSearchFocus.dispose();
    _channelSearchDebounce?.cancel();
    _channelSearch.dispose();
    for (final node in _channelFocusNodes.values) {
      node.dispose();
    }
    _channelFocusNodes.clear();
    for (final node in _filterFocusNodes.values) {
      node.dispose();
    }
    _filterFocusNodes.clear();
    for (final node in _windowBarFocusNodes.values) {
      node.dispose();
    }
    _windowBarFocusNodes.clear();
    _focusedProgram.dispose();
    _focusedChannel.dispose();
    _channelRailFocused.dispose();
    super.dispose();
  }

  String _formatTime(DateTime dt) {
    return formatClockTime(
      dt,
      use24Hour: _prefs.get(UserPreferences.use24HourClock),
    );
  }

  String _formatDate(DateTime dt) {
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${days[dt.weekday - 1]}, ${months[dt.month - 1]} ${dt.day}';
  }

  GuideProgram? _currentProgramForChannel(String channelId) {
    final programs = _vm.programsForChannel(channelId);
    if (programs.isEmpty) return null;

    final now = widget.now();
    for (final program in programs) {
      if (!now.isBefore(program.startDate) && now.isBefore(program.endDate)) {
        return program;
      }
    }

    return programs.first;
  }

  double _totalGuideWidth() {
    final minutes = _vm.windowEnd.difference(_vm.windowStart).inMinutes;
    return minutes * _layoutProfile.pixelsPerMinute;
  }

  // Called from row itemBuilders: as the guide scrolls toward the lazily-loaded
  // edge, request the next batch of programs (the VM guards against re-entry).
  void _resumePickerRestorePrefetch({bool scrolling = false}) {
    if (scrolling && _vm.hasFailedPage) {
      _suppressPickerRestorePrefetch = false;
      unawaited(_vm.retry());
      return;
    }
    if (!_suppressPickerRestorePrefetch) return;
    _suppressPickerRestorePrefetch = false;
    // A real scroll can ask for the next page even if the restored channel
    // is currently the final visible row.
    if (_hasUsableLineup && _vm.hasMorePrograms) {
      unawaited(_loadMoreAfterPickerRestore());
    }
  }

  Future<void> _loadMoreAfterPickerRestore() async {
    final choice = _vm.filterChoice;
    final window = (_vm.windowStart, _vm.windowEnd);
    final search = _channelSearch.text;
    try {
      await _vm.loadMorePrograms();
      if (mounted && _vm.hasFailedPage) {
        _suppressPickerRestorePrefetch = true;
      }
    } catch (error) {
      if (mounted &&
          !_pickerOpen &&
          _vm.state == GuideState.ready &&
          choice == _vm.filterChoice &&
          window == (_vm.windowStart, _vm.windowEnd) &&
          search == _channelSearch.text) {
        // Let the next navigation input retry the page from the restored row.
        _suppressPickerRestorePrefetch = true;
      }
      debugPrint('Live TV listings page failed (${error.runtimeType})');
    }
  }

  void _maybeLoadMore(int index) {
    if (_suppressPickerRestorePrefetch || _vm.hasFailedPage) return;
    if (index + _kProgramPrefetchRows >= _vm.programsHighWater) {
      unawaited(_vm.loadMorePrograms());
    }
  }

  @override
  Widget build(BuildContext context) {
    final content = Focus(
      canRequestFocus: false,
      onKeyEvent: (_, event) {
        if (event is KeyDownEvent &&
            event.logicalKey == LogicalKeyboardKey.tab) {
          _cancelPickerRestore();
          _onNavigationKey();
        }
        if (!event.logicalKey.isRecordingsKey) {
          return KeyEventResult.ignored;
        }
        if (event is KeyDownEvent) {
          unawaited(_openRecordings());
        }
        return KeyEventResult.handled;
      },
      child: NotificationListener<ScrollStartNotification>(
        onNotification: (notification) {
          if (notification.dragDetails != null) {
            _navigationRevision++;
            _cancelPendingVerticalMove();
            _resumePickerRestorePrefetch(scrolling: notification.metrics.axis == Axis.vertical);
          }
          return false;
        },
        child: Listener(
          onPointerSignal: (event) {
            if (event is PointerScrollEvent) {
              _navigationRevision++;
              _cancelPendingVerticalMove();
              _resumePickerRestorePrefetch(scrolling: event.scrollDelta.dy > 0);
            }
          },
          child: RequestInitialFocus(child: _buildContent(context)),
        ),
      ),
    );
    // The embedded overlay shares its host's single route and its PopScope;
    // the host asks widget.backController instead. The standalone route owns
    // its own pop attempts, so it needs its own PopScope here.
    if (widget.embedded) return content;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (_consumeBackIfExploring()) return;
        Navigator.of(context).pop();
      },
      child: content,
    );
  }

  Widget _buildContent(BuildContext context) {
    final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;
    final body = LayoutBuilder(
      builder: (context, constraints) {
        final landscape = _isLandscapeSize(MediaQuery.sizeOf(context));
        final area = guideAvailableArea(
          maxWidth: constraints.maxWidth,
          maxHeight: constraints.maxHeight,
          landscape: landscape,
          miniPlayerMode: widget.miniPlayerMode,
        );
        final profile = GuideLayoutProfile.fromAvailableArea(
          availableWidth: area.width,
          availableHeight: area.height,
          textScaleFactor: MediaQuery.textScalerOf(context).scale(1),
        );
        _layoutProfile = profile;
        final searchWithKeyboard = !widget.miniPlayerMode && keyboardOpen;
        final compactSearch = landscape && searchWithKeyboard;
        final heroVisible =
            landscape && !widget.miniPlayerMode && !compactSearch;
        if (heroVisible != _heroVisible) {
          _heroVisible = heroVisible;
          // Deferred because this runs during build: gaining the hero has
          // to start artwork work that nothing else will trigger until the
          // next notification, and losing it has to drop work already
          // queued for a band that is no longer on screen.
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;
            if (_heroVisible) {
              _queueArtworkPrefetch();
              _scheduleArtworkLookup();
            } else {
              _artworkPrefetchScrollDebounce?.cancel();
              _artworkLookupDebounce?.cancel();
              _vm.queueArtworkPrefetch(const [], replace: true);
            }
          });
        }
        if (landscape || PlatformDetection.useDesktopUi) {
          _scheduleGuideWindowUpdate(profile.guideWindow);
        }
        // Portrait puts the title and date controls above Search. The
        // programme-only layout also keeps its own filter row.
        final portraitControlsHeight = landscape
            ? 0.0
            : kMinInteractiveDimension +
                  6 +
                  8 +
                  (_usesPicker ? 0 : kMinInteractiveDimension);
        final minimumGridHeight =
            kMinInteractiveDimension +
            2 +
            portraitControlsHeight +
            profile.timeHeaderHeight +
            profile.rowHeight;
        if (searchWithKeyboard && area.height < minimumGridHeight) {
          final contentWidth = max(0.0, constraints.maxWidth - 8);
          // Touch search reserves space for both the search and Clear icons.
          final searchWidth = max(
            contentWidth / 3,
            min(180.0, contentWidth * 0.6),
          );
          return Row(
            children: [
              SizedBox(
                width: searchWidth,
                child: _buildChannelSearchField(compact: true),
              ),
              const SizedBox(width: 8),
              Expanded(child: _buildBody(compactSearch: true)),
            ],
          );
        }
        return Padding(
          padding: EdgeInsets.only(
            top: _contentTopInset(landscape: landscape),
            left: landscape ? guideContentLeftInset : 8,
            right: landscape ? 24 : 8,
            bottom: guideContentBottomInset,
          ),
          child: landscape
              ? _buildLandscape(compactSearch: compactSearch)
              : _buildMobile(),
        );
      },
    );

    final shiftGuide =
        _pickerOpen && _sidePanel && widget.onFilterPanelChanged == null;
    final visibleGuide = ClipRect(
      child: Transform.translate(
        offset: shiftGuide
            ? LiveTvGuideScreen.filterPanelOffset(context)
            : Offset.zero,
        child: body,
      ),
    );
    if (widget.embedded) {
      return visibleGuide;
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        left: !PlatformDetection.isAppleTV,
        top: !PlatformDetection.isAppleTV,
        right: !PlatformDetection.isAppleTV,
        bottom: !PlatformDetection.isAppleTV,
        child: visibleGuide,
      ),
    );
  }

  bool _isLandscapeSize(Size size) {
    if (widget.miniPlayerMode || PlatformDetection.isTV) return true;
    if (PlatformDetection.useDesktopUi) return size.width >= 600;
    return size.width >= size.height;
  }

  void _scheduleGuideWindowUpdate(Duration window) {
    if (_vm.state != GuideState.ready ||
        window == _vm.guideWindow ||
        window == _pendingGuideWindow) {
      return;
    }
    _pendingGuideWindow = window;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted || _pendingGuideWindow != window) return;
      final restore = _pendingMiniPlayerFocus;
      if (restore != null &&
          _canRestoreFocus(restore.navigation) &&
          !_searchOrBrowseFocused) {
        _pendingMiniPlayerFocus = null;
        _didInitializeMiniPlayerMode = false;
      }
      try {
        await _vm.setWindow(window);
      } finally {
        if (mounted && _pendingGuideWindow == window) {
          _pendingGuideWindow = null;
        }
      }
    });
  }

  Widget _buildLandscape({required bool compactSearch}) {
    return Column(
      children: [
        _buildTopSection(showHero: !compactSearch),
        SizedBox(height: widget.miniPlayerMode ? 8 : 2),
        // The window control sits directly above the grid. The tick strip's
        // left region is only channel-column wide and 22-24 px tall, so it
        // can't hold the chevrons and the range text at the narrowest size.
        if (!widget.miniPlayerMode && !compactSearch) _buildGuideWindowBar(),
        Expanded(child: _buildBody()),
      ],
    );
  }

  Widget _buildMobile() {
    return Column(
      children: [
        _buildMobileHeader(),
        if (_usesPicker)
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 6, 8, 0),
            child: _buildBrowseControls(),
          )
        else ...[
          _buildFilterRail(),
          if (!widget.miniPlayerMode)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
              child: Align(
                alignment: AlignmentDirectional.centerEnd,
                child: _buildChannelSearchField(),
              ),
            ),
        ],
        const SizedBox(height: 8),
        Expanded(
          child: _buildBody(showNowNext: _mobileView != EpgMobileView.grid),
        ),
      ],
    );
  }

  Widget _buildTopSection({required bool showHero}) {
    if (widget.miniPlayerMode) {
      return ListenableBuilder(
        listenable: _previewListenable,
        builder: (context, _) {
          final (:channel, :program) = _currentPreview();
          return _buildProgramInfoHeader(program: program, channel: channel);
        },
      );
    }

    if (!showHero) return _buildToolbar();
    // Let the preview give up the extra height of a touch-sized search field.
    // The search target and the space reserved for Guide rows stay intact.
    final toolbarBudget = PlatformDetection.useDesktopUi
        ? _kCompactToolbarHeight
        : 36.0;
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight:
            EpgHeroPreview.compactHeight +
            MediaQuery.textScalerOf(context).scale(toolbarBudget) +
            2,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildToolbar(),
          const SizedBox(height: 2),
          Flexible(child: _buildHero()),
        ],
      ),
    );
  }

  /// Look up the focused channel and program again, since the guide may
  /// have changed without moving focus.
  ({GuideChannel? channel, GuideProgram? program}) _currentPreview() {
    final focused = _channelRailFocused.value ? null : _focusedProgram.value;
    final trackedId = focused?.channelId ?? _focusedChannel.value?.id;
    final playing = widget.miniPlayerMode ? widget.currentChannel : null;
    final tracked = trackedId == null
        ? null
        : _vm.filteredChannels
              .where((channel) => channel.id == trackedId)
              .firstOrNull;
    final channel = tracked ?? playing;
    if (channel == null) return (channel: null, program: null);
    if (tracked != null && focused != null && focused.channelId == channel.id) {
      final programs = _vm.programsForChannel(channel.id);
      final match = programs.where((p) => p.id == focused.id).firstOrNull;
      if (match != null) return (channel: channel, program: match);
      final anchor = _selection?.anchorTime ?? focused.startDate;
      final replacement = programs
          .where(
            (p) => !anchor.isBefore(p.startDate) && anchor.isBefore(p.endDate),
          )
          .firstOrNull;
      return (channel: channel, program: replacement);
    }
    return (
      channel: channel,
      program: channel.id == playing?.id
          ? _airingMiniPlayerProgram(channel.id)
          : _vm.nowNextForChannel(channel.id).now,
    );
  }

  /// The bulk guide fetch disables images to keep its payload small (issue
  /// #666), so it never carries a program's own `ImageTags` even when the
  /// server has one on file. This debounces a per-program re-fetch (see
  /// [LiveTvGuideViewModel.artworkSourceFor]) so scrolling through the
  /// channel column doesn't fire a request per row passed through, and skips
  /// it entirely once cached. Not limited to currently-airing programs —
  /// future programs carry artwork just as often as live ones.
  void _scheduleArtworkLookup() {
    _artworkLookupDebounce?.cancel();
    if (!_heroVisible) return;
    final preview = _currentPreview().program;
    if (preview == null ||
        preview.artworkSource != null ||
        _vm.hasArtworkResult(preview.id)) {
      return;
    }
    final programId = preview.id;
    _artworkLookupDebounce = Timer(const Duration(milliseconds: 500), () async {
      // Nothing came back, so the hero has nothing new to paint. Rebuilding
      // the whole guide anyway would cost a frame per focus move on any
      // server whose programs carry no artwork.
      if (await _vm.artworkSourceFor(preview) == null) return;
      if (mounted && _currentPreview().program?.id == programId) {
        setState(() {});
      }
    });
  }

  Widget _buildHero() {
    return ListenableBuilder(
      listenable: _previewListenable,
      builder: (context, _) {
        final (:channel, program: preview) = _currentPreview();
        final now = widget.now();
        final isLive =
            preview != null &&
            now.isAfter(preview.startDate) &&
            now.isBefore(preview.endDate);
        final channelLogoUrl = _channelLogoUrl(
          channel,
          maxHeight: EpgHeroPreview.compactHeight.toInt(),
        );
        final artwork = preview == null
            ? null
            : preview.artworkSource ?? _vm.cachedArtworkFor(preview.id);
        // A thumb tag names the parent's Thumb image, so asking for its
        // Primary with that tag serves the wrong image or nothing at all.
        final programImageUrl = artwork == null
            ? null
            : artwork.isThumb
            ? _vm.imageApi.getThumbImageUrl(
                artwork.itemId,
                maxWidth: EpgHeroPreview.plateWidth.toInt(),
                tag: artwork.tag,
              )
            : _vm.imageApi.getPrimaryImageUrl(
                artwork.itemId,
                maxHeight: EpgHeroPreview.compactHeight.toInt(),
                maxWidth: EpgHeroPreview.plateWidth.toInt(),
                tag: artwork.tag,
              );
        for (final url in [channelLogoUrl, programImageUrl]) {
          if (url != null) {
            _precacheGuideLogoUrl(url, layoutWidth: EpgHeroPreview.plateWidth);
          }
        }
        final episodeTitle = preview?.episodeTitle;
        final episodeSuffix =
            episodeTitle != null &&
                episodeTitle.isNotEmpty &&
                episodeTitle != preview?.name
            ? ' - $episodeTitle'
            : '';
        final seasonEpisodeSuffix = preview?.seasonEpisodeLabel != null
            ? ' (${preview!.seasonEpisodeLabel})'
            : '';
        final l10n = AppLocalizations.of(context);
        final badgeLabel = preview == null
            ? null
            : preview.isPremiere
            ? l10n.premiere
            : preview.isNew
            ? l10n.calendarBadgeNew
            : preview.isRepeat
            ? l10n.guideRepeatBadge
            : null;
        return EpgHeroPreview(
          title: channel?.name ?? preview?.name ?? l10n.guideTimeline,
          programTitle: channel == null ? null : preview?.name,
          programSubtitle: '$episodeSuffix$seasonEpisodeSuffix',
          channelLogoUrl: channelLogoUrl,
          programImageUrl: programImageUrl,
          timeLabel: preview == null
              ? null
              : '${_formatTime(preview.startDate)} - ${_formatTime(preview.endDate)}',
          genreLabel: preview == null ? null : epgGenreFor(preview).label,
          officialRating: preview?.officialRating,
          communityRating: preview?.communityRating,
          badgeLabel: badgeLabel,
          synopsis: preview?.overview,
          isLive: isLive,
          hasTimer: preview?.hasTimer ?? false,
          hasSeriesTimer: preview?.hasSeriesTimer ?? false,
          apple: _apple,
          compact: true,
        );
      },
    );
  }

  void _precacheGuideLogoUrl(
    String url, {
    required double layoutWidth,
    int maxWidth = 256,
  }) {
    if (!mounted || url.isEmpty || !_precachedGuideLogoUrls.add(url)) return;
    unawaited(
      BoundedNetworkImage.precache(
        context,
        url,
        layoutWidth: layoutWidth,
        maxWidth: maxWidth,
      ).catchError((_) {
        _precachedGuideLogoUrls.remove(url);
      }),
    );
  }

  void _onCategoryDisplayChanged() {
    final mode = _prefs.get(UserPreferences.liveTvCategoryDisplay);
    if (mode == _categoryDisplay) {
      return;
    }
    _suppressPickerRestorePrefetch = false;
    setState(() => _categoryDisplay = mode);
    if ((mode == LiveTvCategoryDisplay.programmes &&
            (_vm.selectedGroup != null || _vm.filter == GuideFilter.all)) ||
        (_showGroups &&
            mode == LiveTvCategoryDisplay.groups &&
            _vm.filter.isProgrammeCategory)) {
      if (_vm.filter.isProgrammeCategory &&
          _pendingMiniPlayerFocus?.navigation == _navigationRevision) {
        _pendingMiniPlayerFocus = null;
        _didInitializeMiniPlayerMode = false;
      }
      _vm.setFilter(GuideFilter.all);
    }
    _syncFilterControlFocus();
  }

  void _queuePickerRestore(int row, {String? channelId}) {
    _pendingPickerRestore = (
      request: Object(),
      channelId: channelId,
      row: row,
      choice: _vm.filterChoice,
      navigation: _navigationRevision,
    );
    if (_usesPicker) _browseFocus.requestFocus();
    _schedulePickerRestore();
  }

  void _schedulePickerRestore() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) unawaited(_restorePendingPickerFocus());
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  /// Wait for the chosen filter's first row or the station from before Browse.
  /// While Browse is visible, only that control may hand focus back.
  Future<void> _restorePendingPickerFocus() async {
    final pending = _pendingPickerRestore;
    if (pending == null) return;
    final channelId = pending.channelId;
    final isCategory = pending.choice.$1.isProgrammeCategory;
    bool canRestore() =>
        _canRestoreFocus(pending.navigation, pending.choice) &&
        (!_usesPicker || _browseFocus.hasFocus);
    bool validateRestore() {
      if (canRestore()) return true;
      _pendingPickerRestore = null;
      _suppressPickerRestorePrefetch = false;
      return false;
    }

    if (!validateRestore()) return;
    if (_vm.state == GuideState.loading) {
      if (channelId != null) _suppressPickerRestorePrefetch = true;
      return;
    }
    var rows = _vm.filteredChannels;
    var index = rows.indexWhere((channel) => channel.id == channelId);

    if (channelId != null &&
        index < 0 &&
        isCategory &&
        _vm.state == GuideState.ready &&
        _vm.hasMorePrograms) {
      if (_checkingPickerRestore) return;
      _suppressPickerRestorePrefetch = true;
      // The category is ready after its first page, but the original channel
      // may be farther down. Check only that channel, not the entire lineup.
      _checkingPickerRestore = true;
      try {
        await _ensureCategoryChannel(channelId, canRestore);
      } catch (_) {
        // A failed lookup can still fall back to a visible channel.
      } finally {
        _checkingPickerRestore = false;
      }
      if (!mounted) return;
      if (_pendingPickerRestore != pending) {
        if (_pendingPickerRestore != null) await _restorePendingPickerFocus();
        return;
      }
      if (!validateRestore() || _vm.state == GuideState.loading) return;
      rows = _vm.filteredChannels;
      index = rows.indexWhere((channel) => channel.id == channelId);
    }

    _pendingPickerRestore = null;
    _suppressPickerRestorePrefetch =
        index >= 0 && isCategory && _vm.hasMorePrograms;
    if (rows.isEmpty) return;
    final row = index >= 0 ? index : pending.row.clamp(0, rows.length - 1);
    if (_usesPicker) {
      unawaited(_rebindChannelFocus(rows[row].id, fromControl: _browseFocus));
    } else {
      unawaited(_restoreChannelFocus(rows[row].id, canRestore));
    }
  }

  /// A held key or a long swipe stops at the edge instead of running on into
  /// the filter menu.
  void _openFilterPickerOnPress(KeyEvent event) {
    if (event is KeyRepeatEvent || SiriRemoteGlide.instance.isContinuingSwipe) {
      return;
    }
    unawaited(_openFilterPicker());
  }

  Future<void> _openFilterPicker() async {
    if (_pickerOpen || !_mayTakeFocus || widget.canOpenFilterPicker?.call() == false) {
      return;
    }
    _onNavigationKey(keepChannelRebind: true);
    _suppressPickerRestorePrefetch = false;
    final panel = _sidePanel;
    final playbackFilter = widget.initialFilter;
    final previousFocus = FocusManager.instance.primaryFocus;
    final previousRow = _focusedChannelRow;
    final channels = _vm.filteredChannels;
    final previousChannelId = previousRow == null
        ? null
        : _pendingChannelRebindId ?? channels.elementAtOrNull(previousRow)?.id;
    _pendingChannelRebind = null;
    var closedWithArrow = false;
    setState(() => _pickerSidePanel = panel);
    _clearChannelSearch();
    if (panel) widget.onFilterPanelChanged?.call(true);
    final choice = await showGeneralDialog<GuideFilterChoice>(
      context: context,
      barrierDismissible: true,
      barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
      barrierColor: Colors.black26,
      pageBuilder: (context, _, _) {
        if (panel &&
            widget.miniPlayerMode &&
            !LiveTvGuideScreen._miniPlayerFitsSidePanel(context)) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (context.mounted &&
                ModalRoute.isCurrentOf(context) == true &&
                !LiveTvGuideScreen._miniPlayerFitsSidePanel(context)) {
              Navigator.of(context).pop();
            }
          });
        }
        final picker = ListenableBuilder(
          listenable: _prefs,
          builder: (context, _) => GuideFilterPicker(
            vm: _vm,
            includeGroups: _categoryDisplay != LiveTvCategoryDisplay.programmes,
            includeCategories: () => _showProgrammeCategories,
            sidePanel: panel,
            onDirectionalClose: () => closedWithArrow = true,
          ),
        );
        return panel
            ? Align(
                alignment: AlignmentDirectional.centerStart,
                child: SizedBox(
                  width: LiveTvGuideScreen._filterPanelWidth(context),
                  height: double.infinity,
                  child: picker,
                ),
              )
            : picker;
      },
    );
    if (!mounted) return;
    setState(() => _pickerSidePanel = null);
    if (panel) widget.onFilterPanelChanged?.call(false);
    if (choice != null) {
      _applyPickerChoice(choice);
      if (!_usesPicker) _focusFilterRail();
      return;
    }
    _syncPlayback(playbackFilter);
    if (!closedWithArrow && previousChannelId == null) {
      if (!_usesPicker && previousFocus == _browseFocus) _focusFilterRail();
      return;
    }
    final navigation = _navigationRevision;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_canRestoreFocus(navigation)) return;
      if (previousRow != null) {
        _queuePickerRestore(previousRow, channelId: previousChannelId);
      } else if (previousFocus?.context?.mounted == true) {
        previousFocus?.requestFocus();
      } else {
        _focusFilterRail();
      }
    });
  }

  void _applyPickerChoice(GuideFilterChoice choice, {bool restoreFocus = true}) {
    _cancelPendingVerticalMove();
    _pendingPickerRestore = null;
    final previous = _vm.filterChoice;
    final (filter, group) = choice;
    if (group != null &&
        (!_showGroups || !_vm.availableGroups.contains(group))) {
      return;
    }
    if (group != null ||
        !filter.isProgrammeCategory ||
        (_showProgrammeCategories &&
            _vm.availableProgrammeCategories.contains(filter))) {
      _selectGuideFilter(filter, group: group);
    }
    final restoreSidePanelFocus = restoreFocus && _usesPicker && _sidePanel;
    if (!restoreSidePanelFocus && previous == _vm.filterChoice) return;
    _selection = null;
    _lastFocusedRowIndex = null;
    if (!restoreSidePanelFocus) {
      _scrollToRow(0, animate: false);
      return;
    }
    final navigation = _navigationRevision;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_canRestoreFocus(navigation, choice)) _queuePickerRestore(0);
    });
  }

  void _selectGuideFilter(GuideFilter filter, {String? group}) {
    _pickedFilter = true;
    _navigationRevision++;
    if (_vm.filterChoice != (filter, group)) {
      _suppressPickerRestorePrefetch = false;
    }
    _vm.setFilter(filter, group: group, clearSearch: true);
    _clearChannelSearch();
  }

  void _clearChannelSearch() {
    _channelSearchDebounce?.cancel();
    if (_channelSearch.text.isNotEmpty) _channelSearch.clear();
  }

  void _searchChannels(String value) {
    _channelSearchRevision++;
    _usedChannelSearch = true;
    _channelSearchDebounce?.cancel();
    if (value.trim().isEmpty) {
      _applyChannelQuery('');
    } else {
      _channelSearchDebounce = Timer(
        const Duration(milliseconds: 180),
        () => _applyChannelQuery(value),
      );
    }
  }

  void _applyChannelQuery(String query) {
    _suppressPickerRestorePrefetch = false;
    _pendingPickerRestore = null;
    _pendingPlaybackFocusRestore = null;
    _pendingChannelRebind = null;
    final previousIds = _visibleChannelIds;
    final previousSelection = _selection;
    final focusedProgramme =
        PlatformDetection.isTV &&
            query.trim().isNotEmpty &&
            _rowStates.values.any((row) => row.hasPrimaryFocus)
        ? previousSelection
        : null;
    final originalFocus = FocusManager.instance.primaryFocus;
    final previousRow = _lastFocusedRowIndex;
    final previousProgram = _focusedProgram.value;
    final previousChannel = _focusedChannel.value;
    final focusedRow =
        _focusedChannelRow ??
        (previousChannel == null ? -1 : previousIds.indexOf(previousChannel.id));
    // The view model notifies listeners synchronously. Clear the old grid
    // selection first so a retained channel cannot restore its previous row.
    _cancelPendingVerticalMove();
    _selection = null;
    _lastFocusedRowIndex = null;
    _focusedProgram.value = null;
    _focusedChannel.value = null;
    _vm.setChannelQuery(query);
    final retainedFocusedRow =
        focusedRow >= 0 &&
        focusedRow < _visibleChannelIds.length &&
        previousIds.elementAtOrNull(focusedRow) == _visibleChannelIds[focusedRow];
    if (_gridHasFocus &&
        (retainedFocusedRow || listEquals(previousIds, _visibleChannelIds))) {
      _selection = previousSelection;
      _lastFocusedRowIndex = previousRow;
      _focusedProgram.value = previousProgram;
      _focusedChannel.value = previousChannel;
      return;
    }
    if (focusedProgramme != null && _mayTakeFocus && !_pickerOpen) {
      if (_visibleChannelIds.isEmpty) {
        _channelSearchFocus.requestFocus();
        return;
      }
      originalFocus?.unfocus(disposition: UnfocusDisposition.scope);
      final navigation = _navigationRevision;
      final filter = _vm.filterChoice;
      final search = _channelSearchRevision;
      unawaited(
        _restoreChannelFocus(
          focusedProgramme.channelId,
          () =>
              _canRestoreFocus(navigation, filter) &&
              search == _channelSearchRevision &&
              _focusUnchangedOrUnset(originalFocus),
          fallbackRow: 0,
          programSelection: focusedProgramme,
        ),
      );
      return;
    }
    _scrollToRow(0, animate: false);
    if (_nowNextScrollController.hasClients) {
      _nowNextScrollController.jumpTo(0);
    }
  }

  List<GuideFilterChoice> get _shortcuts => [
    (GuideFilter.favorites, null),
    if (_categoryDisplay == LiveTvCategoryDisplay.both)
      for (final filter in _vm.availableProgrammeCategories) (filter, null),
  ];

  FocusNode _shortcutNode(GuideFilterChoice choice) =>
      _shortcutNodes.putIfAbsent(
        choice,
        () => FocusNode(debugLabel: 'GuideShortcut:category:${choice.$1.name}'),
      );

  void _cancelPickerRestore() {
    if (_pendingPickerRestore == null) return;
    _pendingPickerRestore = null;
    _resumePickerRestorePrefetch();
  }

  KeyEventResult _headerKey(
    KeyEvent event,
    List<GuideFilterChoice> choices,
    int index,
  ) {
    if (!event.isActionable) return KeyEventResult.ignored;
    final direction = Directionality.of(context);
    if (event.logicalKey.isTowardEnd(direction)) {
      _cancelPickerRestore();
      if (!_mayTakeFocus) return KeyEventResult.ignored;
      final next = _shortcutNodes[choices.elementAtOrNull(index + 1)];
      final target = next?.context?.mounted == true
          ? next!
          : _channelSearchFocus;
      _onNavigationKey();
      target.requestFocus();
      return KeyEventResult.handled;
    }
    if (event.logicalKey.isTowardStart(direction) && choices.isNotEmpty) {
      if (index < 0) {
        _openFilterPickerOnPress(event);
        return KeyEventResult.handled;
      }
      return _focusShortcutOrBrowse(index == 0 ? null : choices[index - 1]);
    }
    if (event.logicalKey.isDownKey && _sidePanel) {
      _cancelPickerRestore();
      _onNavigationKey();
      _focusBelowToolbar();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  KeyEventResult _focusShortcutOrBrowse(GuideFilterChoice? choice) {
    final shortcut = _shortcutNodes[choice];
    final target = shortcut?.context?.mounted == true
        ? shortcut!
        : _browseFocus;
    if (!_mayTakeFocus || target.context?.mounted != true) {
      return KeyEventResult.ignored;
    }
    _onNavigationKey();
    target.requestFocus();
    return KeyEventResult.handled;
  }

  Widget _filterButton(
    List<GuideFilterChoice> shortcuts,
    ButtonStyle style,
    double maxWidth, {
    int index = -1,
  }) {
    final l10n = AppLocalizations.of(context);
    final choice = index < 0 ? null : shortcuts[index];
    final node = choice == null ? _browseFocus : _shortcutNode(choice);
    final label = guideFilterChoiceLabel(choice ?? _vm.filterChoice, l10n);
    if (choice == _vm.filterChoice) {
      style = style.copyWith(
        side: WidgetStatePropertyAll(
          BorderSide(color: Colors.white.withValues(alpha: 0.4), width: 1.25),
        ),
      );
    }
    final button = FilledButton.icon(
      focusNode: node,
      style: style,
      onPressed: choice == null
          ? _openFilterPicker
          : () => _applyPickerChoice(choice, restoreFocus: false),
      icon: switch (choice) {
        null => const Icon(Icons.filter_list),
        (GuideFilter.favorites, _) => const Icon(Icons.favorite_border),
        _ => null,
      },
      label: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
    );
    return Focus(
      key: choice == null ? null : ValueKey(choice),
      canRequestFocus: false,
      onKeyEvent: (_, event) => _headerKey(event, shortcuts, index),
      onFocusChange: (focused) {
        final target = node.context;
        if (choice != null && focused && target != null && target.mounted) {
          Scrollable.ensureVisible(target);
        }
      },
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: choice == null
            ? Tooltip(message: l10n.filters, child: button)
            : button,
      ),
    );
  }

  Widget _buildBrowseControls({bool compact = false}) {
    final search = _buildChannelSearchField(compact: compact);
    final compactBrowse = compact && !PlatformDetection.useMobileUi;
    final browseHeight = compactBrowse
        ? _kCompactToolbarHeight
        : kMinInteractiveDimension;
    final minSearchWidth = compact
        ? 2 * kMinInteractiveDimension + 16
        : 3 * kMinInteractiveDimension + 8;
    final style =
        FilledButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          minimumSize: Size(0, browseHeight),
          maximumSize: Size(double.infinity, browseHeight),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          iconSize: 18,
          textStyle: const TextStyle(fontSize: 17),
        ).copyWith(
          backgroundColor: WidgetStateProperty.fromMap({
            WidgetState.focused: _guidePillFill(true),
            WidgetState.any: AppColorScheme.surface.withValues(alpha: 0.72),
          }),
          foregroundColor: WidgetStateProperty.fromMap({
            WidgetState.focused: _guidePillInk(true),
            WidgetState.any: AppColorScheme.onSurface,
          }),
          overlayColor: const WidgetStateProperty.fromMap({
            WidgetState.pressed: Colors.white12,
            WidgetState.hovered: Colors.white10,
            WidgetState.any: Colors.transparent,
          }),
        );
    final desktop = PlatformDetection.useDesktopUi;
    final minStripWidth = desktop
        ? 280.0 * max(1.0, MediaQuery.textScalerOf(context).scale(1))
        : 100.0;
    final reservedWidth = _kMaxChannelSearchWidth + minStripWidth + 16;

    return LayoutBuilder(
      builder: (context, constraints) {
        // Desktop needs room for a 200px filter, shortcuts and a full search field.
        final width = constraints.maxWidth;
        final showChips =
            PlatformDetection.isTV || (desktop && width >= 200 + reservedWidth);
        final shortcuts = showChips ? _shortcuts : const <GuideFilterChoice>[];
        final filterWidth = shortcuts.isEmpty
            ? max(72.0, width - 8 - minSearchWidth)
            : max(96.0, width - reservedWidth);

        Widget buildStrip(BuildContext context, BoxConstraints remaining) {
          final available = max(0.0, remaining.maxWidth - 8);
          final searchWidth = min(
            _kMaxChannelSearchWidth,
            available - min(minStripWidth, available * 0.35),
          );
          final stripWidth = available - searchWidth;
          final chips = Row(
            spacing: 4,
            children: [
              for (var i = 0; i < shortcuts.length; i++)
                _filterButton(shortcuts, style, stripWidth, index: i),
            ],
          );
          return Row(
            spacing: 8,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: chips,
                ),
              ),
              SizedBox(width: searchWidth, child: search),
            ],
          );
        }

        return Row(
          spacing: 8,
          children: [
            _filterButton(shortcuts, style, min(width * 0.48, filterWidth)),
            Expanded(
              child: shortcuts.isEmpty
                  ? Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: search,
                    )
                  : LayoutBuilder(builder: buildStrip),
            ),
          ],
        );
      },
    );
  }

  Widget _buildChannelSearchField({bool compact = false}) {
    final field = LocalSearchField(
      key: _channelSearchKey,
      controller: _channelSearch,
      focusNode: _channelSearchFocus,
      hint: AppLocalizations.of(context).guideSearchChannels,
      compact: compact,
      compactTargetSize: _kCompactToolbarHeight,
      onChanged: _searchChannels,
      onTvKeyEvent: (_, event) {
        if (!event.isActionable) return KeyEventResult.ignored;
        if (event.logicalKey.isTowardStart(Directionality.of(context))) {
          if (_usesPicker) {
            return _focusShortcutOrBrowse(_shortcuts.lastOrNull);
          }
          if (_filterFocusNodes[_vm.filter]?.context?.mounted != true) {
            return KeyEventResult.ignored;
          }
          _onNavigationKey();
          _focusFilterRail();
          return KeyEventResult.handled;
        }
        if (event.logicalKey.isDownKey) {
          _onNavigationKey();
          _focusBelowToolbar();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
    );
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: _kMaxChannelSearchWidth),
      child: Listener(
        onPointerDown: (_) {
          if (_pendingChannelRebind != null) _onNavigationKey();
        },
        child: field,
      ),
    );
  }

  Widget _buildFilterRail({
    EdgeInsetsGeometry padding = const EdgeInsets.fromLTRB(16, 6, 16, 6),
    VoidCallback? onNavigateDown,
    VoidCallback? onNavigateEnd,
    bool tallerChips = false,
  }) {
    final filters = [
      GuideFilter.all,
      ..._vm.availableProgrammeCategories,
      GuideFilter.favorites,
    ];
    return Padding(
      padding: padding,
      child: EpgFilterRail(
        labels: [for (final filter in filters) _filterLabel(filter)],
        selectedIndex: filters.indexOf(_vm.filter),
        onSelect: (i) {
          _cancelPendingVerticalMove();
          if (_vm.filter != filters[i]) {
            _lastFocusedRowIndex = null;
            _focusedChannel.value = null;
          }
          _selectGuideFilter(filters[i]);
        },
        apple: _apple,
        tallerChips: tallerChips,
        focusNodeFor: (i) => _filterFocusNodeFor(filters[i]),
        onNavigate: _onNavigationKey,
        onNavigateDown: onNavigateDown ?? _focusLastChannelRow,
        onNavigateEnd: onNavigateEnd,
      ),
    );
  }

  FocusNode _filterFocusNodeFor(GuideFilter filter) =>
      _filterFocusNodes.putIfAbsent(
        filter,
        () => FocusNode(debugLabel: 'GuideFilter:${filter.index}'),
      );

  FocusNode _windowBarFocusNodeFor(int index) {
    return _windowBarFocusNodes.putIfAbsent(
      index,
      () => FocusNode(debugLabel: 'GuideWindowBar:$index'),
    );
  }

  Widget _buildMobileHeader() {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 4, 8, 0),
      child: OverflowBar(
        alignment: MainAxisAlignment.spaceBetween,
        overflowAlignment: OverflowBarAlignment.end,
        overflowSpacing: 4,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _GuidePillButton(
                icon: Icons.arrow_back,
                onPressed: () => Navigator.of(context).pop(),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  l10n.guideTimeline,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: AppTypography.fontSizeLg,
                    fontWeight: FontWeight.w700,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          Wrap(
            spacing: 6,
            runSpacing: 4,
            children: [
              _GuidePillButton(icon: Icons.sort, onPressed: _openSortDialog),
              if (PlatformDetection.useDesktopUi)
                _GuidePillButton(
                  label: l10n.now,
                  focusNode: _windowBarFocusNodeFor(_kWindowBarNow),
                  onPressed: _goToNow,
                ),
              _GuidePillButton(
                icon: Icons.calendar_today,
                onPressed: _openDatePicker,
              ),
              _GuidePillButton(
                icon: _mobileView == EpgMobileView.grid
                    ? Icons.view_agenda
                    : Icons.grid_view,
                onPressed: _toggleMobileView,
              ),
              if (PlatformDetection.useDesktopUi)
                Tooltip(
                  message: l10n.recordings,
                  child: _GuidePillButton(
                    icon: Icons.fiber_dvr,
                    onPressed: _openRecordings,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  void _toggleMobileView() {
    final next = _mobileView == EpgMobileView.list
        ? EpgMobileView.grid
        : EpgMobileView.list;
    setState(() => _mobileView = next);
    _prefs.set(UserPreferences.epgMobileView, next);
  }

  Widget _buildGuideError() {
    final l10n = AppLocalizations.of(context);
    final message = l10n.failedToLoadGuide(describeError(_vm.error!, l10n));
    final retry = Focus(
      canRequestFocus: false,
      onKeyEvent: (_, event) {
        if (event.isActionable && event.logicalKey.isUpKey) {
          _onNavigationKey();
          _focusAboveGrid();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: OutlinedButton.icon(
        autofocus: true,
        focusNode: _guideErrorRetryFocus,
        onPressed: _retryGuideLoad,
        icon: const Icon(Icons.refresh),
        label: Text(l10n.retry),
      ),
    );
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white.withAlpha(179)),
          ),
          const SizedBox(height: 16),
          retry,
        ],
      ),
    );
  }

  void _focusWindowRetry(int navigation) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_canRestoreFocus(navigation) && _vm.hasFailedWindow) {
        _guideErrorRetryFocus.requestFocus();
      }
    });
  }

  Future<void> _retryGuideLoad() async {
    final restoreRow = _vm.hasFailedWindow && _guideErrorRetryFocus.hasFocus;
    final navigation = _navigationRevision;
    await _vm.retry(
      windowStart: _vm.atLivePosition && !_vm.hasFailedWindow
          ? guideLeftEdge(widget.now())
          : null,
    );
    if (!restoreRow || !_canRestoreFocus(navigation) || _vm.state != GuideState.ready) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_canRestoreFocus(navigation) && _vm.state == GuideState.ready) {
        _focusLastChannelRow();
      }
    });
  }

  Widget _buildEmptyGuide() => Center(
    child: Text(
      AppLocalizations.of(context).noChannelsFound,
      style: const TextStyle(color: Colors.white70),
    ),
  );

  Widget _buildChannelList(
    List<GuideChannel> channels, {
    required bool compactSearch,
  }) {
    final hasMorePrograms = _vm.hasMorePrograms;
    return ListView.builder(
      controller: _nowNextScrollController,
      physics: hasMorePrograms ? const AlwaysScrollableScrollPhysics() : null,
      key: compactSearch ? null : ValueKey(_vm.filterChoice),
      padding: compactSearch ? null : const EdgeInsets.fromLTRB(8, 4, 8, 16),
      itemCount: channels.length,
      itemBuilder: (context, index) {
        if (hasMorePrograms) _maybeLoadMore(index);
        final channel = channels[index];
        if (compactSearch) {
          // This row can reuse a focus node from the full grid.
          final focusNode = _channelFocusNodeFor(index)
            ..onKeyEvent = _compactSearchRowKey;
          return ListTile(
            key: ValueKey(channel.id),
            focusNode: focusNode,
            onFocusChange: (focused) {
              if (focused) _trackChannelFocus(channel);
            },
            leading: channel.isFavorite
                ? Icon(
                    Icons.favorite,
                    size: 16,
                    color: AppColors.red500,
                    semanticLabel: AppLocalizations.of(context).favorited,
                  )
                : null,
            title: Text(channel.name),
            trailing: channel.number == null ? null : Text(channel.number!),
            onTap: () => _watchChannel(channel.id),
          );
        }
        final nowNext = _vm.nowNextForChannel(channel.id);
        final now = nowNext.now;
        final next = nowNext.next;
        final t = widget.now();
        final isLive =
            now != null && t.isAfter(now.startDate) && t.isBefore(now.endDate);
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: EpgNowNextCard(
            key: ValueKey(channel.id),
            logoUrl: _channelLogoUrl(channel, maxHeight: 112),
            channelName: channel.name,
            channelNumber: channel.number,
            nowTitle: now?.titleWithEpisode,
            nowProgress: now?.progressAt(t) ?? 0,
            remainingLabel: now == null
                ? null
                : _remainingLabel(now.endDate, t),
            nextLabel: next == null
                ? null
                : AppLocalizations.of(context).guideNextProgram(
                    _formatTime(next.startDate),
                    next.titleWithEpisode,
                  ),
            loadState: _vm.loadStateFor(channel.id),
            showNoProgramData:
                !_vm.filter.isProgrammeCategory &&
                _vm.unfilteredProgramsForChannel(channel.id).isEmpty,
            isLive: isLive,
            apple: _apple,
            isFavorite: channel.isFavorite,
            onTap: () => _watchChannel(channel.id),
            focusNode: _channelFocusNodeFor(index),
            onKeyEvent: _selectPendingChannel,
          ),
        );
      },
    );
  }

  KeyEventResult _compactSearchRowKey(FocusNode node, KeyEvent event) {
    if (PlatformDetection.isTV &&
        event.isActionable &&
        event.logicalKey.isTowardStart(Directionality.of(context)) &&
        _mayTakeFocus &&
        _channelSearchFocus.context?.mounted == true) {
      _onNavigationKey();
      _channelSearchFocus.requestFocus();
      return KeyEventResult.handled;
    }
    return _selectPendingChannel(node, event);
  }

  KeyEventResult _selectPendingChannel(FocusNode _, KeyEvent event) {
    final channelId = _pendingChannelRebindId;
    final row = channelId == null
        ? _focusedChannelRow ?? -1
        : _visibleChannelIds.indexOf(channelId);
    if (_retryPageOnDown(event, row)) return KeyEventResult.handled;
    final key = event.logicalKey;
    if (event.isActionable && (key.isUpKey || key.isDownKey)) {
      _resumePrefetchOnKey(event);
      if (channelId != null && row >= 0) {
        final next = row + (key.isUpKey ? -1 : 1);
        if (next >= _visibleChannelIds.length) return KeyEventResult.handled;
        _onNavigationKey();
        if (next < 0) {
          _focusAboveGrid();
        } else {
          unawaited(_rebindChannelFocus(_visibleChannelIds[next]));
        }
        return KeyEventResult.handled;
      }
      _onNavigationKey();
    }
    if (channelId == null || !key.isSelectKey) {
      return KeyEventResult.ignored;
    }
    return handleOneShotSelect(event, () => _watchChannel(channelId));
  }

  String? _remainingLabel(DateTime end, DateTime now) {
    final mins = end.difference(now).inMinutes;
    if (mins <= 0) return null;
    final l10n = AppLocalizations.of(context);
    if (mins < 60) return l10n.guideMinutesLeft(mins);
    final h = mins ~/ 60;
    final m = mins % 60;
    return m == 0 ? l10n.guideHoursLeft(h) : l10n.guideHoursMinutesLeft(h, m);
  }

  Widget _buildProgramInfoHeader({
    required GuideProgram? program,
    required GuideChannel? channel,
  }) {
    final l10n = AppLocalizations.of(context);
    final hasTimer = program?.hasTimer ?? false;
    final hasSeriesTimer = program?.hasSeriesTimer ?? false;
    final title = program?.name ?? channel?.name ?? l10n.guideTimeline;
    final episodeLine = program?.episodeLine ?? '';
    final timeRange = program == null
        ? null
        : '${_formatTime(program.startDate)} - ${_formatTime(program.endDate)}';
    final overview = program?.overview;
    final channelLabel = channel == null
        ? null
        : channel.number == null || channel.number!.isEmpty
        ? channel.name
        : '${channel.number}  ${channel.name}';

    return Stack(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.06),
            borderRadius: AppRadius.circular(12),
            border: Border.fromBorderSide(
              ThemeRegistry.active.borders.cardBorder,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (widget.miniPlayerMode) ...[
                SizedBox(
                  width: _kMiniPlayerWidth,
                  height: _kMiniPlayerHeight,
                  child: _buildMiniPlayerCard(),
                ),
                const SizedBox(width: 16),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: AppTypography.fontSizeXl,
                        fontWeight: FontWeight.w700,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (timeRange != null || channelLabel != null) ...[
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              [?timeRange, ?channelLabel].join('   '),
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: AppTypography.fontSizeSm,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (LiveTvRecordingIcon.shows(
                            hasTimer: hasTimer,
                            hasSeriesTimer: hasSeriesTimer,
                          )) ...[
                            const SizedBox(width: 10),
                            LiveTvRecordingIcon(
                              hasTimer: hasTimer,
                              hasSeriesTimer: hasSeriesTimer,
                              size: AppTypography.fontSizeSm * 1.2,
                            ),
                          ],
                        ],
                      ),
                    ],
                    if (episodeLine.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        episodeLine,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: AppTypography.fontSizeSm,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                    if (overview != null && overview.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Text(
                        overview,
                        style: const TextStyle(
                          color: Colors.white60,
                          fontSize: AppTypography.fontSizeSm,
                          height: 1.3,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
        if (!PlatformDetection.isTV)
          PositionedDirectional(
            top: 4,
            end: 4,
            child: _GuidePillButton(icon: Icons.close, onPressed: _closeGuide),
          ),
      ],
    );
  }

  GuideProgram? _airingMiniPlayerProgram(String channelId) {
    final now = widget.now();
    bool isAiring(GuideProgram program) =>
        !now.isBefore(program.startDate) && now.isBefore(program.endDate);

    final unfiltered =
        _vm.unfilteredProgramsForChannel(channelId).where(isAiring).firstOrNull;
    final filtered = _vm.programsForChannel(channelId).where(isAiring);
    final listed = unfiltered == null
        ? filtered.firstOrNull
        : filtered.where((program) => program.id == unfiltered.id).firstOrNull ??
            unfiltered;
    if (listed != null) return listed;
    final playing = widget.currentProgram;
    return playing != null && playing.channelId == channelId && isAiring(playing)
        ? playing
        : null;
  }

  Widget _buildMiniPlayerCard() {
    final l10n = AppLocalizations.of(context);
    final currentChannel = widget.currentChannel;
    final currentProgram = currentChannel == null
        ? null
        : _airingMiniPlayerProgram(currentChannel.id);

    return LiveTvMiniPlayer(
      imageUrl: _channelLogoUrl(currentChannel, maxHeight: 80),
      channelName: currentChannel?.name ?? l10n.channels,
      channelNumber: currentChannel?.number,
      programTitle: currentProgram?.name,
      showLiveVideo: true,
      transparentPreview: widget.embedded,
      appleTvTextureId: widget.appleTvTextureId,
      onActivate: _closeGuide,
      focusNode: _miniPlayerFocusNode,
      onKeyEvent: (_, event) {
        if (!event.isActionable) return KeyEventResult.ignored;
        final key = event.logicalKey;
        if (key.isTowardStart(_timelineDirection) &&
            _browseFocus.context?.mounted == true) {
          _openFilterPickerOnPress(event);
          return KeyEventResult.handled;
        }
        if (key.isDownKey) {
          _onNavigationKey();
          if ((PlatformDetection.isTV && _browseFocus.context?.mounted == true) ||
              (_vm.state != GuideState.error &&
                  (_vm.state == GuideState.loading || _vm.filteredChannels.isEmpty))) {
            _browseFocus.requestFocus();
          } else {
            _focusLastChannelRow();
          }
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
    );
  }

  void _closeGuide() {
    if (widget.embedded && widget.onClose != null) {
      widget.onClose!();
    } else {
      Navigator.of(context).pop();
    }
  }

  Widget _buildToolbar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
      child: Row(
        children: [
          if (!PlatformDetection.isTV) ...[
            _GuidePillButton(icon: Icons.arrow_back, onPressed: _closeGuide),
            const SizedBox(width: 8),
          ],
          Expanded(
            child: _usesPicker
                ? _buildBrowseControls(compact: true)
                : LayoutBuilder(
                    builder: (context, constraints) {
                      final preferred =
                          (MediaQuery.sizeOf(context).width * 0.28).clamp(
                            190.0,
                            320.0,
                          );
                      final available = max(0.0, constraints.maxWidth - 8);
                      // Leave room for the query, Clear, and the field insets.
                      const minSearchWidth = 2 * kMinInteractiveDimension + 16;
                      final searchWidth = (constraints.maxWidth * 0.55)
                          .clamp(
                            min(minSearchWidth, available),
                            min(preferred, available),
                          )
                          .toDouble();
                      return Row(
                        spacing: 8,
                        children: [
                          Expanded(
                            child: _buildFilterRail(
                              padding: EdgeInsets.zero,
                              onNavigateDown: _focusBelowToolbar,
                              onNavigateEnd: () {
                                _onNavigationKey();
                                _channelSearchFocus.requestFocus();
                              },
                              tallerChips: !PlatformDetection.useMobileUi,
                            ),
                          ),
                          SizedBox(
                            width: searchWidth,
                            child: _buildChannelSearchField(compact: true),
                          ),
                        ],
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  /// Window paging and the rendered range on the left, the filter, calendar
  /// and recordings controls on the right. Every button in the row is one
  /// continuous LEFT/RIGHT run between the genre rail and the channel column.
  Widget _buildGuideWindowBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 0, 8, 2),
      child: Row(
        children: [
          _windowBarButton(
            _kWindowBarPrevious,
            icon: Icons.chevron_left,
            onPressed: () => _shiftGuideWindow(
              -_vm.guideWindow,
              focusGrid: false,
              allowPast: true,
            ),
          ),
          const SizedBox(width: 2),
          _windowBarButton(
            _kWindowBarNow,
            label: AppLocalizations.of(context).now,
            onPressed: _goToNow,
          ),
          const SizedBox(width: 2),
          _windowBarButton(
            _kWindowBarNext,
            icon: Icons.chevron_right,
            onPressed: () =>
                _shiftGuideWindow(_vm.guideWindow, focusGrid: false),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              '${_formatDate(_vm.guideDate)}  ${_formatTime(_vm.windowStart)} – ${_formatTime(_vm.windowEnd)}',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.8),
                fontSize: 14,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 8),
          _windowBarButton(
            _kWindowBarSort,
            icon: Icons.sort,
            onPressed: _openSortDialog,
          ),
          const SizedBox(width: 4),
          _windowBarButton(
            _kWindowBarDate,
            icon: Icons.calendar_today,
            onPressed: _openDatePicker,
          ),
          ...[
            const SizedBox(width: 4),
            _windowBarButton(
              _kWindowBarRecordings,
              icon: Icons.fiber_dvr,
              label: AppLocalizations.of(context).recordings,
              onPressed: _openRecordings,
            ),
          ],
        ],
      ),
    );
  }

  /// One button of the controls row, wired into its horizontal run and into
  /// the genre rail above and the channel column below.
  Widget _windowBarButton(
    int index, {
    IconData? icon,
    String? label,
    required VoidCallback onPressed,
  }) {
    return _GuidePillButton(
      icon: icon,
      label: label,
      compact: true,
      focusNode: _windowBarFocusNodeFor(index),
      onPressed: onPressed,
      onKeyEvent: (_, event) {
        if (!event.isActionable) return KeyEventResult.ignored;
        final key = event.logicalKey;
        if (key.isTowardStart(_timelineDirection)) {
          if (index == _kWindowBarPrevious &&
              _usesPicker &&
              PlatformDetection.isTV) {
            _openFilterPickerOnPress(event);
          } else {
            _onNavigationKey();
            _focusWindowBar(index - 1);
          }
          return KeyEventResult.handled;
        }
        if (key.isTowardEnd(_timelineDirection)) {
          _onNavigationKey();
          _focusWindowBar(index + 1);
          return KeyEventResult.handled;
        }
        if (key.isUpKey) {
          _focusGuideHeader();
          return KeyEventResult.handled;
        }
        if (key.isDownKey) {
          _onNavigationKey();
          _focusLastChannelRow();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
    );
  }

  String _filterLabel(GuideFilter filter) =>
      guideFilterLabel(filter, AppLocalizations.of(context));

  Widget _buildPlayerFilter() {
    final l10n = AppLocalizations.of(context);
    final label = guideFilterChoiceLabel(_vm.filterChoice, l10n);
    return SizedBox(
      width: _layoutProfile.channelColumnWidth,
      height: max(
        _layoutProfile.timeHeaderHeight,
        PlatformDetection.useMobileUi ? kMinInteractiveDimension : 30.0,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Tooltip(
          message: l10n.filters,
          child: _GuideFocusableSurface(
            focusNode: _browseFocus,
            onPressed: _openFilterPicker,
            onKeyEvent: (_, event) {
              if (!event.isActionable) return KeyEventResult.ignored;
              final key = event.logicalKey;
              if (key.isUpKey) {
                _onNavigationKey();
                _focusMiniPlayer();
              } else if (key.isDownKey) {
                _onNavigationKey();
                if (_vm.state != GuideState.loading) _focusLastChannelRow();
              } else if (key.isTowardStart(_timelineDirection)) {
                _openFilterPickerOnPress(event);
              } else {
                return KeyEventResult.ignored;
              }
              return KeyEventResult.handled;
            },
            builder: (focused) {
              final color = _guidePillInk(focused);
              return Container(
                decoration: BoxDecoration(
                  color: _guidePillFill(focused),
                  borderRadius: AppRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    Icon(Icons.filter_list, size: 16, color: color),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 13, color: color),
                      ),
                    ),
                    Icon(Icons.expand_more, size: 16, color: color),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildBody({bool showNowNext = false, bool compactSearch = false}) {
    final channels = _vm.filteredChannels;
    final placeholder = switch (_vm.state) {
      GuideState.loading => const Center(child: CircularProgressIndicator()),
      GuideState.error when !_vm.hasFailedPage => _buildGuideError(),
      GuideState.error => null,
      GuideState.ready when channels.isEmpty => _buildEmptyGuide(),
      GuideState.ready => null,
    };
    if (placeholder != null) {
      if (widget.miniPlayerMode) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPlayerFilter(),
            Expanded(child: placeholder),
          ],
        );
      }
      return compactSearch
          ? SingleChildScrollView(child: placeholder)
          : placeholder;
    }
    return showNowNext || compactSearch
        ? _buildChannelList(channels, compactSearch: compactSearch)
        : _buildGuideGrid(channels);
  }

  Widget _buildGuideGrid(List<GuideChannel> channels) {
    final guideWidth = _totalGuideWidth();
    final profile = _layoutProfile;
    final hasMorePrograms = _vm.hasMorePrograms;
    final pagingPhysics = hasMorePrograms
        ? const AlwaysScrollableScrollPhysics()
        : null;

    return Column(
      children: [
        HorizontalScrollSection(
          title: '',
          scrollController: _timeHeaderHorizontalScrollController,
          onScrollPastStart: () =>
              _shiftGuideWindow(const Duration(minutes: -30), focusGrid: false),
          onScrollPastEnd: () =>
              _shiftGuideWindow(const Duration(minutes: 30), focusGrid: false),
          showControls: false,
          builder: (_, controller) => SizedBox(
            height: widget.miniPlayerMode ? null : profile.timeHeaderHeight,
            child: Row(
              children: [
                if (widget.miniPlayerMode)
                  _buildPlayerFilter()
                else
                  SizedBox(width: profile.channelColumnWidth),
                Expanded(
                  child: SingleChildScrollView(
                    controller: controller,
                    scrollDirection: Axis.horizontal,
                    child: _buildTimeHeader(guideWidth),
                  ),
                ),
              ],
            ),
          ),
        ),
        Divider(
          color: ThemeRegistry.active.borders.chipBorder.color,
          height: 1,
        ),
        Expanded(
          child: Row(
            children: [
              SizedBox(
                width: profile.channelColumnWidth,
                child: ListView.builder(
                  controller: _channelScrollController,
                  physics: pagingPhysics,
                  itemCount: channels.length,
                  itemExtent: profile.rowHeight,
                  itemBuilder: (context, index) {
                    if (hasMorePrograms) _maybeLoadMore(index);
                    return _buildChannelCell(channels[index], index);
                  },
                ),
              ),
              VerticalDivider(
                width: 1,
                color: ThemeRegistry.active.borders.chipBorder.color,
              ),
              Expanded(
                child: _GuideGridView(
                  channels: channels,
                  guideWidth: guideWidth,
                  rowHeight: profile.rowHeight,
                  verticalController: _programScrollController,
                  verticalPhysics: pagingPhysics,
                  horizontalController: _guideHorizontalScrollController,
                  buildProgramRow: _buildProgramRow,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTimeHeader(double totalWidth) {
    final profile = _layoutProfile;
    final slots = <Widget>[];
    var time = _vm.windowStart;
    while (time.isBefore(_vm.windowEnd)) {
      final slotWidth = 30 * profile.pixelsPerMinute;
      slots.add(
        SizedBox(
          width: slotWidth,
          height: profile.timeHeaderHeight,
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: Padding(
              padding: const EdgeInsetsDirectional.only(start: 8),
              child: Text(
                _formatTime(time),
                style: const TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ),
          ),
        ),
      );
      time = time.add(const Duration(minutes: 30));
    }
    return SizedBox(
      width: totalWidth,
      height: profile.timeHeaderHeight,
      child: Row(children: slots),
    );
  }

  Widget _buildChannelCell(GuideChannel channel, int index) {
    final imageUrl = _channelLogoUrl(channel);
    if (imageUrl != null) {
      _precacheGuideLogoUrl(imageUrl, layoutWidth: 34);
    }

    return _GuideFocusableSurface(
      gestureKey: ValueKey(channel.id),
      focusNode: _channelFocusNodeFor(index),
      onPressed: () => _watchChannel(channel.id),
      onKeyEvent: (_, event) {
        final move = _pendingVerticalMove;
        final pendingChannelId = _pendingChannelRebindId ??
            (move != null && move.fromChannelRail ? move.channelId : null);
        if (event.logicalKey.isSelectKey && pendingChannelId != null) {
          return handleOneShotSelect(event, () => _watchChannel(pendingChannelId));
        }
        if (!event.isActionable) return KeyEventResult.ignored;
        final channels = _vm.filteredChannels;
        final reboundIndex = pendingChannelId == null
            ? -1
            : channels.indexWhere((channel) => channel.id == pendingChannelId);
        final focusedIndex = reboundIndex >= 0 ? reboundIndex : index;
        void moveTo(int target) {
          if (pendingChannelId != null) {
            unawaited(_rebindChannelFocus(channels[target].id));
          } else {
            _focusChannelRow(target);
          }
        }

        final pageDirection = _pageDirectionFor(event, focusedIndex);
        if (pageDirection == null) return KeyEventResult.handled;
        if (pageDirection != 0) {
          _onNavigationKey();
          if (channels.isEmpty) return KeyEventResult.handled;
          moveTo(
            (focusedIndex + pageDirection * _rowsPerViewport()).clamp(
              0,
              channels.length - 1,
            ),
          );
          return KeyEventResult.handled;
        }
        final key = event.logicalKey;
        if (key.isUpKey) {
          _onNavigationKey();
          if (focusedIndex == 0) {
            _focusAboveGrid();
          } else {
            moveTo(focusedIndex - 1);
          }
          return KeyEventResult.handled;
        }
        if (key.isDownKey) {
          final canMoveDown = focusedIndex < channels.length - 1;
          if (canMoveDown || reboundIndex < 0) _onNavigationKey();
          if (canMoveDown) {
            moveTo(focusedIndex + 1);
          }
          return KeyEventResult.handled;
        }
        if (key.isTowardEnd(_timelineDirection)) {
          _focusProgramFromChannel(index, pendingChannelId: pendingChannelId);
          return KeyEventResult.handled;
        }
        if (key.isTowardStart(_timelineDirection)) {
          if (_usesPicker) {
            _openFilterPickerOnPress(event);
          } else {
            _onNavigationKey();
            _focusFilterRail();
          }
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      onFocusChange: (focused) {
        if (!focused) return;
        final focusedChannel = _vm.filteredChannels.elementAtOrNull(index);
        if (focusedChannel == null) return;
        _scrollToRow(index);
        _trackChannelFocus(focusedChannel);
      },
      builder: (focused) => Container(
        height: _layoutProfile.rowHeight,
        // The cell brings its own vertical padding. Doubling it here starved
        // the number chip and name of height and overflowed the row.
        padding: const EdgeInsets.symmetric(horizontal: 6),
        decoration: BoxDecoration(
          border: Border(bottom: ThemeRegistry.active.borders.cardBorder),
        ),
        child: EpgChannelCell(
          logoUrl: imageUrl,
          name: channel.name,
          number: channel.number,
          focused: focused,
          apple: _apple,
          isFavorite: channel.isFavorite,
        ),
      ),
    );
  }

  /// The cell timeline for one channel. The single place `buildRowCells` is
  /// called, so a row the screen navigates to is built the same way it renders.
  List<GuideCell> _cellsForChannel(String channelId) => buildRowCells(
    visible: _vm.programsForChannel(channelId),
    unfiltered: _vm.unfilteredProgramsForChannel(channelId),
    windowStart: _vm.windowStart,
    windowEnd: _vm.windowEnd,
    loadState: _vm.loadStateFor(channelId),
  );

  /// True while a row's cells are nothing but the placeholder the loading
  /// state produces, so there is no real cell to land on yet.
  static bool _cellsAreLoading(List<GuideCell> cells) =>
      cells.length == 1 && cells.first.kind == GuideCellKind.loading;

  /// Enters the program row at the same timeline anchor the viewer last
  /// used, falling back to now when focus arrived through the channel rail.
  void _focusProgramFromChannel(int rowIndex, {String? pendingChannelId}) {
    final channels = _vm.filteredChannels;
    final channelId =
        pendingChannelId ?? channels.elementAtOrNull(rowIndex)?.id;
    final cells = channelId == null
        ? const <GuideCell>[]
        : _cellsForChannel(channelId);
    final canEnter = cells.isNotEmpty && !_cellsAreLoading(cells);
    // If Right can't open the timeline yet, let the channel finish rebinding.
    if (canEnter || pendingChannelId == null) _onNavigationKey();
    if (channelId == null || !canEnter) return;

    final current = _selection;
    final rawAnchor = current?.anchorTime ?? widget.now();
    final anchor = rawAnchor.isBefore(_vm.windowStart)
        ? _vm.windowStart
        : rawAnchor.isAfter(_vm.windowEnd)
        ? _vm.windowEnd.subtract(const Duration(microseconds: 1))
        : rawAnchor;
    if (pendingChannelId != null) {
      _pendingVerticalMove = _PendingVerticalMove(
        channelId: channelId,
        anchorTime: anchor,
        fromChannelRail: true,
      );
      _scheduleApplyPendingVerticalMove();
      WidgetsBinding.instance.ensureVisualUpdate();
      return;
    }

    final rowState = _rowStates[rowIndex];
    if (rowState == null) return;
    final index = resolveCellIndexAt(cells, anchor);
    _selection = GuideSelection.inCell(channelId, cells[index], anchor);
    rowState.focusCellAt(index);
  }

  /// Moves one row while holding [GuideSelection.anchorTime], so the selection
  /// keeps its place in time instead of following the nearest rectangle. An
  /// unresolvable row defers the move instead of landing arbitrarily.
  void _moveSelectionVertically(int fromRowIndex, int delta) {
    final selection = _selection;
    if (selection == null) return;
    final target = fromRowIndex + delta;
    final channels = _vm.filteredChannels;
    if (target < 0 || target >= channels.length) return;
    final channelId = channels[target].id;
    final cells = _cellsForChannel(channelId);
    if (cells.isEmpty) return;

    final rowState = _rowStates[target];
    if (rowState == null ||
        rowState.widget.channelId != channelId ||
        _cellsAreLoading(cells)) {
      _pendingVerticalMove = _PendingVerticalMove(
        channelId: channelId,
        anchorTime: selection.anchorTime,
      );
      _scheduleApplyPendingVerticalMove();
      return;
    }
    rowState.focusCellAt(resolveCellIndexAt(cells, selection.anchorTime));
  }

  /// Completes the deferred move once its row is mounted and loaded. The
  /// intent survives until then or until something clears it.
  void _applyPendingVerticalMove() {
    final pending = _pendingVerticalMove;
    if (pending == null) return;
    // Deferred to a later frame, so the viewer may have opened a channel in
    // the meantime. The move is theirs to finish when they come back, not
    // something to take the remote for now.
    if (!_mayTakeFocus) return;
    final index = _vm.filteredChannels.indexWhere(
      (channel) => channel.id == pending.channelId,
    );
    if (index < 0) {
      _cancelPendingVerticalMove();
      _rebindSelectionAfterLineupChange();
      return;
    }
    final cells = _cellsForChannel(pending.channelId);
    if (cells.isEmpty || _cellsAreLoading(cells)) return;
    final rowState = _rowStates[index];
    if (rowState == null) {
      _scrollToRow(index, animate: false);
      return;
    }

    _pendingVerticalMove = null;
    final cellIndex = resolveCellIndexAt(cells, pending.anchorTime);
    if (pending.fromChannelRail) {
      _selection = GuideSelection.inCell(
        pending.channelId,
        cells[cellIndex],
        pending.anchorTime,
      );
    }
    rowState.focusCellAt(cellIndex);
  }

  /// Defers the apply to after the current frame. Rows report themselves while
  /// building, when focus must not be requested.
  void _scheduleApplyPendingVerticalMove() {
    if (_pendingVerticalMove == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _applyPendingVerticalMove();
    });
  }

  bool _isFreshPress(KeyEvent event) =>
      event is KeyDownEvent && !SiriRemoteGlide.instance.isContinuingSwipe;

  void _resumePrefetchOnKey(KeyEvent event) {
    if (_vm.hasFailedPage && !_isFreshPress(event)) return;
    _resumePickerRestorePrefetch();
  }

  bool _retryPageOnDown(KeyEvent event, int row) {
    if (!event.logicalKey.isDownKey ||
        !_vm.hasFailedPage ||
        row < _vm.programsHighWater - 1) {
      return false;
    }
    // A held Down or a continuous swipe should retry only once.
    if (_isFreshPress(event)) {
      _startVerticalHold();
      final channelId = _pendingChannelRebindId;
      _onNavigationKey();
      // Retry stays on the same station, even if its row just moved.
      if (channelId != null) unawaited(_rebindChannelFocus(channelId));
      _suppressPickerRestorePrefetch = false;
      unawaited(_vm.retry());
    }
    return true;
  }

  void _startVerticalHold() {
    _verticalHold?.cancel();
    _verticalHoldPages = false;
    _verticalHold = Timer(_kHoldBeforePaging, () => _verticalHoldPages = true);
  }

  /// Which way [event] pages: a page key's own way, or a held up or down's
  /// once it has built up. 0 moves a single row, and null lets a repeat pass
  /// while the last page settles.
  int? _pageDirectionFor(KeyEvent event, int row) {
    final key = event.logicalKey;
    if (_retryPageOnDown(event, row)) return null;
    if (key.pageDirection != 0 || key.isUpKey || key.isDownKey) {
      _resumePrefetchOnKey(event);
    }
    if (key.pageDirection != 0) return key.pageDirection;
    if (!key.isUpKey && !key.isDownKey) return 0;
    if (event is! KeyRepeatEvent) {
      _startVerticalHold();
      return 0;
    }
    if (!_verticalHoldPages) return 0;
    if (_verticalHold?.isActive ?? false) return null;
    _verticalHold = Timer(_kHeldPageEvery, () {});
    return key.isUpKey ? -1 : 1;
  }

  /// Records the input so a re-anchor can stay out of the way, then drops the
  /// deferred move.
  void _onNavigationKey({bool keepChannelRebind = false}) {
    _navigationRevision++;
    _pendingPickerRestore = null;
    if (!keepChannelRebind) _pendingChannelRebind = null;
    _lastDpadEventAt = widget.now();
    _cancelPendingVerticalMove();
  }

  /// Arms a single timer for the next :00/:30 rather than polling. The window
  /// only moves on the half hour [guideLeftEdge] floors to.
  void _scheduleReanchor() {
    _reanchorTimer?.cancel();
    final now = widget.now();
    final next = floorToHalfHour(now).add(const Duration(minutes: 30));
    _reanchorTimer = Timer(next.difference(now), _onReanchorTick);
  }

  void _onReanchorTick() {
    if (!mounted) return;
    final now = widget.now();
    final lastInput = _lastDpadEventAt;
    if (lastInput != null) {
      final quiet = _kReanchorInputQuiet - now.difference(lastInput);
      if (quiet > Duration.zero) {
        // Mid-input: wait out the quiet period instead of moving under the user.
        _reanchorTimer = Timer(quiet, _onReanchorTick);
        return;
      }
    }
    _scheduleReanchor();
    unawaited(_reanchor(now));
  }

  /// Re-resolves the selection against the window as the clock moves it, and
  /// puts focus back on the cell the new anchor lands on.
  Future<void> _reanchor(DateTime now) async {
    if (!_vm.atLivePosition) return;
    final start = guideLeftEdge(now);
    try {
      await _vm.setWindowStart(start, livePosition: true);
    } catch (_) {
      if (mounted) _vm.scheduleBoundaryRefresh();
      return;
    }
    if (!mounted || _vm.hasFailedWindow) return;
    await _vm.refreshAtQuarterHour();
    if (!mounted) return;
    final selection = _selection;
    if (selection == null) return;
    final cells = _cellsForChannel(selection.channelId);
    if (cells.isEmpty) return;

    final updated = reanchorSelection(
      current: selection,
      cells: cells,
      now: now,
    );
    if (updated.anchorTime == selection.anchorTime &&
        updated.programId == selection.programId) {
      return;
    }

    _cancelPendingVerticalMove();
    _selection = updated;
    if (_gridHasFocus) _focusSelectedCell(updated, cells);
  }

  void _focusSelectedCell(GuideSelection selection, List<GuideCell> cells) {
    // The reanchor timer reaches here on its own, driven by the clock rather
    // than by the viewer: when a programme boundary passes it re-resolves the
    // selection and puts focus on the new cell. If the viewer has since opened
    // a channel, that focus lands on a cell behind the player and every remote
    // key goes to a screen nobody can see -- watching fine for a while, then
    // the remote stops answering, with nothing the viewer did to cause it.
    // Keep re-resolving the selection so the guide is correct when they come
    // back; just do not take the remote to do it.
    if (!_mayTakeFocus) return;
    if (_cellsAreLoading(cells)) return;
    final rowIndex = _vm.filteredChannels.indexWhere(
      (channel) => channel.id == selection.channelId,
    );
    if (rowIndex < 0) return;
    _rowStates[rowIndex]?.focusCellAt(
      resolveCellIndexAt(cells, selection.anchorTime),
    );
  }

  /// Drops the deferred move: the destination it referred to is no longer what
  /// the user is asking for.
  void _cancelPendingVerticalMove() {
    _pendingVerticalMove = null;
  }

  /// [focusGrid] is false when a control drove the shift, so pressing a
  /// chevron doesn't yank focus down into the grid. [allowPast] is true only
  /// for the back chevron, the one way to browse earlier than the live window.
  Future<void> _shiftGuideWindow(
    Duration amount, {
    bool focusGrid = true,
    bool allowPast = false,
  }) async {
    _cancelPendingVerticalMove();
    final oldStart = _vm.windowStart;
    final oldEnd = _vm.windowEnd;
    final target = oldStart.add(amount);
    final liveStart = guideLeftEdge(widget.now());
    // Only the back chevron may look at history, and only as far as the
    // server realistically keeps it. Every other backward path exists to
    // return toward live after paging ahead.
    final backFloor = liveStart.subtract(_kMaxGuideHistory);
    final floor = allowPast ? backFloor : liveStart;
    final clamped = amount.isNegative && target.isBefore(floor)
        ? floor
        : target;
    if (clamped == oldStart) return;
    if (!focusGrid) _onNavigationKey();

    final navigation = _navigationRevision;
    final edgeAnchor = amount.isNegative
        ? oldStart.subtract(const Duration(microseconds: 1))
        : oldEnd;
    try {
      await _vm.setWindowStart(clamped, livePosition: clamped == liveStart);
    } catch (_) {
      return;
    }
    // The viewer may have moved on while the listings loaded.
    if (!mounted || navigation != _navigationRevision) return;
    if (_vm.hasFailedWindow) {
      if (PlatformDetection.isTV && !focusGrid) _focusWindowRetry(navigation);
      return;
    }
    final selection = _selection;
    if (selection == null) return;
    final cells = _cellsForChannel(selection.channelId);
    if (cells.isEmpty) return;
    final index = resolveCellIndexAt(cells, edgeAnchor);
    final cell = cells[index];
    final updated = selection.copyWith(
      anchorTime: clampAnchorInto(cell, edgeAnchor),
      programId: cell.program?.id,
      clearProgramId: cell.program == null,
    );
    _selection = updated;
    if (focusGrid) {
      // This move owns focus now, over any restore the new rows started.
      final moved = ++_navigationRevision;
      await _restoreChannelFocus(
        updated.channelId,
        () => _canRestoreFocus(moved),
        fallbackRow: _lastFocusedRowIndex ?? 0,
        programSelection: updated,
      );
    }
  }

  /// Whole rows the grid shows at once, so a page key moves exactly one screen.
  int _rowsPerViewport() {
    if (!_programScrollController.hasClients) return 1;
    final rows =
        (_programScrollController.position.viewportDimension /
                _layoutProfile.rowHeight)
            .floor();
    return rows < 1 ? 1 : rows;
  }

  /// Pages channel rows by one viewport. This is vertical movement, so it runs
  /// through the same resolver and leaves the anchor time untouched.
  void _pageChannelRows(int fromRowIndex, int direction) {
    final channels = _vm.filteredChannels;
    if (channels.isEmpty) return;
    final target = (fromRowIndex + direction * _rowsPerViewport()).clamp(
      0,
      channels.length - 1,
    );
    if (target == fromRowIndex) return;
    _moveSelectionVertically(fromRowIndex, target - fromRowIndex);
    // A row a viewport away is usually unbuilt. Scrolling mounts it so the
    // deferred move can complete.
    if (_pendingVerticalMove != null) _scrollToRow(target);
  }

  /// Resolves the selection at a time within the new window after a jump.
  void _anchorInWindow({
    Duration offset = Duration.zero,
    bool focusGrid = true,
  }) {
    final selection = _selection;
    if (selection == null) return;
    final time = _vm.windowStart.add(offset);
    final cells = _cellsForChannel(selection.channelId);
    if (cells.isEmpty) {
      _selection = selection.copyWith(anchorTime: time, clearProgramId: true);
      return;
    }
    final cell = cells[resolveCellIndexAt(cells, time)];
    final updated = GuideSelection.inCell(selection.channelId, cell, time);
    _selection = updated;
    if (focusGrid) _focusSelectedCell(updated, cells);
  }

  Future<void> _goToNow() async {
    _onNavigationKey();
    final navigation = _navigationRevision;
    final filter = _vm.filterChoice;
    await _vm.goToNow(windowStart: guideLeftEdge(widget.now()));
    if (!_canRestoreFocus(navigation, filter)) return;
    _anchorInWindow(focusGrid: !_channelSearchFocus.hasFocus);
  }

  /// The channel the guide considers "home": the last one the user actually
  /// tuned, read live off the always-current preference rather than a copy
  /// cached at some earlier point.
  String? get _homeChannelId {
    final id = _prefs.get(UserPreferences.liveTvLastChannelId).trim();
    return id.isEmpty ? null : id;
  }

  /// True once the user has paged the window off live or moved focus onto a
  /// channel other than [_homeChannelId] -- anywhere in the grid, channel
  /// column included. When nothing has ever been tuned, row 0 stands in for
  /// home, since that is where [_scheduleInitialChannelFocus] falls back to
  /// on first use; checked by real focus on that row's node rather than
  /// channel identity, since a genre filter can swap which channel sits at
  /// row 0 without moving focus off a node that was already focused there.
  bool _isExploringAwayFromEntry() {
    final homeId = _homeChannelId;
    if (homeId != null) {
      final focusedListRow =
          _nowNextScrollController.hasClients ? _focusedChannelRow : null;
      final focusedId = focusedListRow == null
          ? _focusedChannel.value?.id
          : _vm.filteredChannels.elementAtOrNull(focusedListRow)?.id;
      return !_vm.atLivePosition || focusedId != homeId;
    }
    if (_vm.filteredChannels.isEmpty) return false;
    return !_vm.atLivePosition || !_channelFocusNodeFor(0).hasFocus;
  }

  /// True while [_resetToEntryState] is awaiting its reload, so a second back
  /// press in that window doesn't start the reset over.
  bool _resettingToEntryState = false;

  /// Resets to [_homeChannelId], re-resolving it into
  /// [LiveTvGuideViewModel.filteredChannels] after reloading the time window,
  /// since a genre filter can change which channels are present
  /// during that reload -- resolving before it would risk landing on
  /// whatever channel now sits at a stale index. With nothing ever tuned,
  /// resets to row 0 instead, the same first-use fallback as
  /// [_scheduleInitialChannelFocus].
  Future<void> _resetToEntryState() async {
    _resettingToEntryState = true;
    // Reloading can detach the compact list until the next layout.
    final compactSearch = PlatformDetection.isTV &&
        _nowNextScrollController.hasClients &&
        MediaQuery.viewInsetsOf(context).bottom > 0;
    var navigation = ++_navigationRevision;
    final choice = _vm.filterChoice;
    bool canRestore() =>
        _canRestoreFocus(navigation, choice) && !_channelSearchFocus.hasFocus;
    final live = guideLeftEdge(widget.now());
    try {
      // Keep the rows up and refetch only when the window was paged away.
      _cancelPendingVerticalMove();
      await _vm.setWindowStart(live, livePosition: true);
    } catch (_) {
      // Fall back to the full reload, which shows its own error state.
      if (mounted) await _vm.goToNow(windowStart: live);
    }
    if (!canRestore() || _vm.hasFailedWindow) {
      _resettingToEntryState = false;
      return;
    }
    // Going home owns focus now, over any restore the new rows started.
    navigation = ++_navigationRevision;
    _anchorInWindow();
    final homeId = _homeChannelId;
    final channels = _vm.filteredChannels;
    int index;
    if (homeId != null) {
      index = channels.indexWhere((channel) => channel.id == homeId);
      if (index < 0) {
        _resettingToEntryState = false;
        return;
      }
    } else {
      if (channels.isEmpty) {
        _resettingToEntryState = false;
        return;
      }
      index = 0;
    }
    final needsGridFocus = compactSearch || _channelSearch.text.trim().isNotEmpty;
    final target = channels[index];
    if (!needsGridFocus) _trackChannelFocus(target);
    // A category page can insert channels while the target row is mounting.
    final restored = await _restoreChannelFocus(
      target.id,
      () => canRestore() &&
          (!needsGridFocus ||
              _gridHasFocus ||
              FocusManager.instance.primaryFocus is FocusScopeNode),
    );
    if (restored != null && canRestore()) _trackChannelFocus(restored);
    _resettingToEntryState = false;
  }

  /// A back press resolves here first: if the grid has drifted from where the
  /// user would have landed opening the guide fresh, back re-homes it instead
  /// of exiting. Returns true when it handled the press. With nothing to
  /// re-home (already there, or a filter hides the entry channel), a TV moves
  /// focus up to the header and the next back leaves. Elsewhere the press
  /// falls through to the normal close/exit path. With no channel ever tuned,
  /// the target is row 0 as long as the lineup is non-empty.
  bool _consumeBackIfExploring() {
    // A reset already running owns this press. Consuming it keeps the guide
    // from closing out from under a reset that is about to land.
    if (_resettingToEntryState) return true;
    if (PlatformDetection.isTV && !_gridHasFocus) return false;
    if (_channelSearchFocus.hasFocus &&
        MediaQuery.viewInsetsOf(context).bottom == 0) {
      return false;
    }
    if (!_isExploringAwayFromEntry()) {
      if (!PlatformDetection.isTV) return false;
      return _focusGuideHeader();
    }
    final homeId = _homeChannelId;
    if (homeId != null) {
      final index = _vm.filteredChannels.indexWhere(
        (channel) => channel.id == homeId,
      );
      if (index < 0) {
        if (!PlatformDetection.isTV) return false;
        return _focusGuideHeader();
      }
    } else if (_vm.filteredChannels.isEmpty) {
      if (!PlatformDetection.isTV) return false;
      return _focusGuideHeader();
    }
    unawaited(_resetToEntryState());
    return true;
  }

  /// Anchor for the first focused cell: now while the window covers it, and
  /// the window start otherwise.
  DateTime _initialAnchorTime() {
    final now = widget.now();
    return !now.isBefore(_vm.windowStart) && now.isBefore(_vm.windowEnd)
        ? now
        : _vm.windowStart;
  }

  /// A horizontal move is the only navigation that rewrites the anchor.
  void _onHorizontalMove(GuideCell cell, double left, double width) {
    final selection = _selection;
    if (selection != null) {
      _selection = selection.copyWith(
        anchorTime: clampAnchorInto(cell, cell.start),
      );
    }
    _ensureProgramVisible(left, width);
  }

  Widget _buildProgramRow(String channelId, int rowIndex) {
    // A category page can move the station before Flutter redraws its row.
    int currentRow() => _visibleChannelIds.elementAtOrNull(rowIndex) == channelId
        ? rowIndex
        : _visibleChannelIds.indexOf(channelId);

    return _GuideProgramRow(
      channelId: channelId,
      now: widget.now,
      timelineDirection: _timelineDirection,
      cells: _cellsForChannel(channelId),
      rowIndex: rowIndex,
      rowStates: _rowStates,
      selection: _selection,
      onVerticalMove: (delta) {
        final row = currentRow();
        if (row == 0 && delta < 0) {
          _focusAboveGrid();
        } else if (row >= 0) {
          _moveSelectionVertically(row, delta);
        }
      },
      onPageRows: (direction) {
        final row = currentRow();
        if (row >= 0) _pageChannelRows(row, direction);
      },
      pageDirectionFor: (event) {
        final row = currentRow();
        return row < 0 ? null : _pageDirectionFor(event, row);
      },
      onNavigationKey: _onNavigationKey,
      onRowMounted: _scheduleApplyPendingVerticalMove,
      windowStart: _vm.windowStart,
      windowEnd: _vm.windowEnd,
      pixelsPerMinute: _layoutProfile.pixelsPerMinute,
      rowHeight: _layoutProfile.rowHeight,
      horizontalController: _guideHorizontalScrollController,
      apple: _apple,
      onLeftEdge: () {
        final row = currentRow();
        if (row >= 0) _onProgramLeftEdge(row);
      },
      onRightEdge: () =>
          unawaited(_shiftGuideWindow(const Duration(minutes: 30))),
      noProgramDataLabel:
          !_vm.filter.isProgrammeCategory ||
              _vm.hasUnfilteredListingsFor(channelId)
          ? AppLocalizations.of(context).noProgramData
          : null,
      onProgramSelected: (cell) {
        switch (cell.kind) {
          case GuideCellKind.program:
            final program = cell.program;
            if (program == null) return;
            _showProgramDetails(program);
          case GuideCellKind.gap:
          case GuideCellKind.filtered:
            _watchChannel(channelId);
          case GuideCellKind.loading:
            break;
          case GuideCellKind.failed:
            unawaited(_retryGuideLoad());
        }
      },
      onProgramFocused: (cell, _, _) {
        _channelRailFocused.value = false;
        _focusedProgram.value = cell.program;
        _focusedChannel.value = _vm.channelForId(channelId);
        _scrollToRow(rowIndex);
        final current = _selection;
        _selection = current == null
            ? GuideSelection.inCell(channelId, cell, _initialAnchorTime())
            : current.copyWith(
                channelId: channelId,
                programId: cell.program?.id,
                clearProgramId: cell.program == null,
              );
      },
      onHorizontalMove: _onHorizontalMove,
    );
  }

  void _onProgramLeftEdge(int rowIndex) {
    final liveStart = guideLeftEdge(widget.now());
    if (_vm.windowStart.isAfter(liveStart)) {
      unawaited(_shiftGuideWindow(const Duration(minutes: -30)));
      return;
    }
    _focusChannelRow(rowIndex);
  }

  /// Scrolls the guide the minimum distance needed to bring a cell on screen.
  void _ensureProgramVisible(double left, double width) {
    if (!_guideHorizontalScrollController.hasClients) return;
    final position = _guideHorizontalScrollController.position;
    final offset = position.pixels;
    final viewport = position.viewportDimension;
    final right = left + width;

    double? target;
    if (left < offset) {
      target = left - _kGuideScrollLead;
    } else if (right > offset + viewport) {
      // A cell wider than the viewport aligns on its leading edge instead.
      target = width > viewport
          ? left - _kGuideScrollLead
          : right + _kGuideScrollLead - viewport;
    }
    if (target == null) return;

    final clamped = target.clamp(0.0, position.maxScrollExtent);
    if (clamped == offset) return;
    _guideHorizontalScrollController.animateTo(
      clamped,
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOut,
    );
  }

  Future<void> _watchChannel(String channelId, {bool fromDetails = false}) async {
    if (!fromDetails &&
        !_vm.filteredChannels.any((channel) => channel.id == channelId)) {
      return;
    }
    var channels = _vm.surfingChannels;
    var index = channels.indexWhere((channel) => channel.id == channelId);
    if (index < 0) {
      if (!fromDetails) return;
      final channel = _vm.channelForId(channelId);
      if (channel == null) return;
      if (_vm.filterChoice.$2 != null) {
        final message = AppLocalizations.of(context)
            .failedToPlayChannel(channel.name);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(message)),
        );
        return;
      }
      // A window change can remove a category row while details are open.
      if (!_vm.filter.isProgrammeCategory) return;
      channels = [...channels, channel]
        ..sort(LiveTvGuideViewModel.comparatorFor(_vm.sortBy));
      index = channels.indexOf(channel);
    }
    final filter = _vm.filterChoice;
    if (widget.embedded || widget.miniPlayerMode) {
      final selection = GuidePlaybackSelection(
        channels: channels,
        index: index,
        filter: filter,
      );
      if (widget.embedded) {
        widget.onChannelSelected?.call(selection);
      } else {
        Navigator.of(context).pop(selection);
      }
      return;
    }
    unawaited(_prefs.set(UserPreferences.liveTvLastChannelId, channelId));
    final timerId = _vm.nowNextForChannel(channelId).now?.rawData['TimerId'];
    if (timerId != null) {
      final handled = await offerRecordingFromStart(
        context,
        timerId: timerId.toString(),
      );
      if (handled != false || !mounted) return;
    }
    _vm.resetWindowOnExit(windowStart: guideLeftEdge(widget.now()));
    // With the setting off nothing is awaited, so the built-in player still
    // opens on this frame.
    final external =
        ExternalPlayerPolicy.isEnabled &&
        await queueChannelForExternalPlayer(channels[index]);
    if (!mounted) return;
    final playbackReturn = ++_playbackReturnRevision;
    final navigation = ++_navigationRevision;
    GuidePlaybackResult? result;
    if (external) {
      await context.push<void>(Destinations.externalPlayer);
    } else {
      result = await context.push<GuidePlaybackResult>(
        Destinations.liveTvPlayer,
        extra: {'channels': channels, 'startIndex': index, 'guideFilter': filter},
      );
    }
    if (!mounted || _navigationRevision != navigation) return;
    final confirmedChannelId = result?.channelId;
    final refresh = _vm.reloadIfStale(
      window: _layoutProfile.guideWindow,
      windowStart: guideLeftEdge(widget.now()),
    );
    // Clear before the refreshed lineup can move focus to an empty Search.
    if (confirmedChannelId != null) _clearChannelSearch();
    if (result != null && result.filter != filter) {
      final (value, group) = result.filter;
      final visible = group != null
          ? _categoryDisplay != LiveTvCategoryDisplay.programmes
          : !value.isProgrammeCategory || _showProgrammeCategories;
      _vm.updatePlayback(
        null,
        filter: visible ? result.filter : (GuideFilter.all, null),
      );
    }
    final search = _channelSearch.text;
    final searchRevision = _channelSearchRevision;
    await refresh;
    if (!mounted) return;
    _vm.scheduleBoundaryRefresh();
    // A refreshed lineup can fall back to All Channels when a group disappears.
    final returnFilter = _vm.filterChoice;

    bool canRestore() =>
        mounted &&
        _playbackReturnRevision == playbackReturn &&
        !_pickerOpen &&
        _vm.filterChoice == returnFilter &&
        _navigationRevision == navigation &&
        _mayTakeFocus &&
        !_channelSearchFocus.hasFocus &&
        _channelSearchRevision == searchRevision &&
        _channelSearch.text == search;
    if (!canRestore()) return;

    Future<void> restoreFocus() async {
      bool isVisible(String? id) =>
          _vm.filteredChannels.any((channel) => channel.id == id);

      final home = confirmedChannelId ?? (search.isEmpty ? _homeChannelId : null);
      if (confirmedChannelId != null &&
          returnFilter.$1.isProgrammeCategory &&
          _vm.hasMorePrograms &&
          canRestore() &&
          !isVisible(confirmedChannelId)) {
        try {
          await _ensureCategoryChannel(confirmedChannelId, canRestore);
        } catch (_) {
          // The launch channel remains the fallback if the lookup fails.
        }
      }
      if (!canRestore()) return;
      await _restoreChannelFocus(
        isVisible(home) ? home : channelId,
        canRestore,
        fallbackRow: confirmedChannelId == null ? null : 0,
      );
    }

    if (_vm.state == GuideState.loading) {
      _pendingPlaybackFocusRestore = restoreFocus;
    } else {
      await restoreFocus();
    }
  }

  void _showProgramDetails(GuideProgram program) {
    _cancelPendingVerticalMove();
    final owners = supportedRecordingOwners();
    final timerId = program.hasTimer
        ? program.rawData['TimerId']?.toString() ?? ''
        : '';
    final seriesTimerId = program.hasSeriesTimer
        ? program.rawData['SeriesTimerId']?.toString() ?? ''
        : '';
    if (owners == null || (timerId.isEmpty && seriesTimerId.isEmpty)) {
      _openProgramDetails(program);
      return;
    }
    // Who owns the recording decides the buttons, so it is read first. A
    // slow or failed read opens the dialog with today's buttons.
    if (_programDetailsPending) return;
    _programDetailsPending = true;
    owners
        .lookup(
          timerIds: [if (timerId.isNotEmpty) timerId],
          seriesTimerIds: [if (seriesTimerId.isNotEmpty) seriesTimerId],
        )
        .timeout(const Duration(seconds: 2))
        .catchError((_) {})
        .whenComplete(() {
          _programDetailsPending = false;
          // Not over another screen the user moved to meanwhile.
          if (mounted && (ModalRoute.of(context)?.isCurrent ?? false)) {
            _openProgramDetails(program);
          }
        });
  }

  bool _programDetailsPending = false;

  void _openProgramDetails(GuideProgram program) {
    final pageContext = context;
    final channel = _vm.channelForId(program.channelId);
    final isFavoriteChannel = channel?.isFavorite ?? false;
    final hasTimer = program.hasTimer;
    final hasSeriesTimer = program.hasSeriesTimer;
    final now = widget.now();
    // That airing is over. Only a future or currently-airing showing can still be recorded.
    final isEnded = now.isAfter(program.endDate);
    final isFuture = now.isBefore(program.startDate);
    // Airing right now with a timer set: the recording is in progress, so
    // cancelling it is the action the dialog was almost certainly opened for.
    final isRecordingNow = hasTimer && !isEnded && !isFuture;
    final l10n = AppLocalizations.of(context);
    var dialogActionInProgress = false;
    final defaultActionFocusNode = FocusNode(
      debugLabel: 'GuideProgramDialogDefaultAction',
    );
    var defaultActionFocusRequested = false;
    final episodeLine = program.episodeLine;
    // Owners as read just before; all empty or unknown without the plugin's
    // owners support, which leaves the dialog as it always was.
    final owners = supportedRecordingOwners();
    final timerId = hasTimer
        ? program.rawData['TimerId']?.toString() ?? ''
        : '';
    final seriesTimerId = hasSeriesTimer
        ? program.rawData['SeriesTimerId']?.toString() ?? ''
        : '';
    final timerOthers = owners == null || timerId.isEmpty
        ? const <RecordingOwner>[]
        : owners.othersOf(OwnedKind.timer, timerId);
    final seriesOthers = owners == null || seriesTimerId.isEmpty
        ? const <RecordingOwner>[]
        : owners.othersOf(OwnedKind.series, seriesTimerId);
    final ownerOthers = [
      ...timerOthers,
      ...seriesOthers.where(
        (o) => !timerOthers.any((t) => t.userId == o.userId),
      ),
    ];
    final canManage = canManageLiveTv();
    // A series episode is joined through its series, so only a one-off
    // recording offers Add to My Recordings.
    final joinProgram =
        canManage &&
        !isEnded &&
        timerId.isNotEmpty &&
        !hasSeriesTimer &&
        owners?.isMine(OwnedKind.timer, timerId) == false;
    final joinSeries =
        canManage &&
        seriesTimerId.isNotEmpty &&
        owners?.isMine(OwnedKind.series, seriesTimerId) == false;
    final chipLabels = [
      for (final group in _vm.groupsForChannel(program.channelId)) group,
      if (program.isMovie) l10n.movie,
      if (program.isSeries) l10n.series,
      if (program.isSports) l10n.sports,
      if (program.isNews) l10n.news,
      if (program.isKids) l10n.kids,
      if (program.isPremiere) l10n.premiere,
    ];

    showFocusRestoringDialog(
      context: context,
      builder: (dialogContext) {
        if (!defaultActionFocusRequested) {
          defaultActionFocusRequested = true;
          // On TV a navigator observer hands a freshly pushed route's first
          // focusable the focus from a post-frame callback registered at push
          // time, which lands after `autofocus` resolves. Re-assert from a
          // later callback so the intended action keeps it.
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (defaultActionFocusNode.context != null) {
              defaultActionFocusNode.requestFocus();
            }
          });
        }
        // Add (Series) to My Recordings: joins the owners as things stand.
        Future<void> join(
          OwnedKind kind,
          String id,
          String done,
          String failed,
        ) async {
          if (dialogActionInProgress) return;
          dialogActionInProgress = true;
          try {
            await joinRecording(kind, id);
            if (!pageContext.mounted || !dialogContext.mounted) return;
            Navigator.of(dialogContext).pop();
            ScaffoldMessenger.of(pageContext)
                .showSnackBar(SnackBar(content: Text(done)));
          } catch (_) {
            dialogActionInProgress = false;
            if (!pageContext.mounted) return;
            ScaffoldMessenger.of(pageContext)
                .showSnackBar(SnackBar(content: Text(failed)));
          }
        }

        return AlertDialog.adaptive(
          backgroundColor: AppColorScheme.surface,
          title: Text(
            program.name,
            style: const TextStyle(color: Colors.white),
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (ownerOthers.isNotEmpty) ...[
                  RecordingOwnerLine(others: ownerOthers),
                  const SizedBox(height: 8),
                ],
                Text(
                  '${_formatTime(program.startDate)} – ${_formatTime(program.endDate)}',
                  style: const TextStyle(color: Colors.white70),
                ),
                if (episodeLine.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    episodeLine,
                    style: const TextStyle(color: Colors.white70),
                  ),
                ],
                if (hasSeriesTimer && !hasTimer && !isEnded) ...[
                  const SizedBox(height: 8),
                  Text(
                    l10n.seriesRecordingSkipsShowing,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
                if (program.overview != null &&
                    program.overview!.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(
                    program.overview!,
                    style: const TextStyle(color: Colors.white60, fontSize: 13),
                  ),
                ],
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final label in chipLabels)
                      Chip(
                        label: Text(label),
                        visualDensity: VisualDensity.compact,
                      ),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            // Someone else's (or nobody's) one-off recording: joining comes
            // before Cancel, the only other thing an owner could do with it.
            if (joinProgram)
              adaptiveDialogAction(
                onPressed: () => join(
                  OwnedKind.timer,
                  timerId,
                  l10n.programSetToRecord,
                  l10n.unableToCreateRecording,
                ),
                child: Text(l10n.addToMyRecordings),
              ),
            // That airing is over. Single-episode recording no longer applies.
            if (canManage && !isEnded)
              adaptiveDialogAction(
                focusRingColor: AppColorScheme.accent,
                autofocus: isRecordingNow,
                focusNode: isRecordingNow ? defaultActionFocusNode : null,
                onPressed: () async {
                  if (dialogActionInProgress) return;
                  dialogActionInProgress = true;
                  try {
                    final String? message;
                    if (hasTimer) {
                      // Refused while other users own the timer: they are
                      // named first, and only Cancel for Everyone goes on.
                      if (!await _vm.toggleProgramRecording(program)) {
                        if (!dialogContext.mounted) return;
                        final confirmed = await confirmSharedCancel(
                          dialogContext,
                          supportedRecordingOwners()?.othersOf(
                                OwnedKind.timer,
                                timerId,
                              ) ??
                              const [],
                        );
                        if (!confirmed) {
                          dialogActionInProgress = false;
                          return;
                        }
                        await _vm.toggleProgramRecording(
                          program,
                          sharedCancelConfirmed: true,
                        );
                      }
                      message = l10n.recordingCancelled;
                    } else {
                      final outcome = await recordAiring(
                        context: dialogContext,
                        programId: program.id,
                        programName: program.name,
                        programStart: program.startDate,
                        rawProgram: program.rawData,
                        createTimer: () => _vm.toggleProgramRecording(program),
                        stillValid: () => dialogContext.mounted,
                        channel: channel == null
                            ? null
                            : recordPromptChannel(channel.number, channel.name),
                      );
                      // The guide refreshed before the future showing was
                      // added, or not at all when only the future showing was
                      // asked for, so refresh to show it.
                      if (outcome ==
                              RecordAiringOutcome.recordedWithLaterShowing ||
                          outcome == RecordAiringOutcome.laterShowingOnly) {
                        await _vm.recordingChanged();
                      }
                      message = recordAiringMessage(
                        l10n,
                        outcome,
                        programId: program.id,
                      );
                    }
                    if (message == null) {
                      dialogActionInProgress = false;
                      return;
                    }
                    if (!pageContext.mounted || !dialogContext.mounted) return;
                    Navigator.of(dialogContext).pop();
                    ScaffoldMessenger.of(pageContext)
                        .showSnackBar(SnackBar(content: Text(message)));
                  } catch (_) {
                    dialogActionInProgress = false;
                    if (!pageContext.mounted) return;
                    ScaffoldMessenger.of(pageContext).showSnackBar(
                      SnackBar(
                        content: Text(
                          hasTimer
                              ? l10n.failedToCancelRecording
                              : l10n.unableToCreateRecording,
                        ),
                      ),
                    );
                  }
                },
                child: Text(
                  hasTimer ? l10n.cancelRecordingAction : l10n.record,
                ),
              ),
            if (hasSeriesTimer && joinSeries)
              adaptiveDialogAction(
                onPressed: () => join(
                  OwnedKind.series,
                  seriesTimerId,
                  l10n.seriesSetToRecord,
                  l10n.unableToCreateSeriesRecording,
                ),
                child: Text(l10n.addSeriesToMyRecordings),
              )
            else if (canManage && hasSeriesTimer)
              adaptiveDialogAction(
                focusRingColor: AppColorScheme.accent,
                onPressed: () async {
                  if (dialogActionInProgress) return;
                  final seriesTimerId = program.rawData['SeriesTimerId']
                      ?.toString();
                  if (seriesTimerId == null || seriesTimerId.isEmpty) return;
                  dialogActionInProgress = true;
                  try {
                    final changed = await changeSeriesRecordingEpisodes(
                      context: dialogContext,
                      liveTvApi: _vm.liveTvApi,
                      seriesTimerId: seriesTimerId,
                    );
                    if (!changed) {
                      dialogActionInProgress = false;
                      return;
                    }
                    // Changing the rule already announced itself, so only
                    // this guide's programs need reading again.
                    await _vm.reloadIfRecordingsChanged();
                    if (!pageContext.mounted || !dialogContext.mounted) return;
                    Navigator.of(dialogContext).pop();
                    ScaffoldMessenger.of(pageContext).showSnackBar(
                      SnackBar(content: Text(l10n.seriesRecordingUpdated)),
                    );
                  } catch (_) {
                    dialogActionInProgress = false;
                    if (!pageContext.mounted) return;
                    ScaffoldMessenger.of(pageContext).showSnackBar(
                      SnackBar(
                        content: Text(l10n.failedToUpdateSeriesRecording),
                      ),
                    );
                  }
                },
                child: Text(l10n.seriesRecordingSettings),
              ),
            if (canManage && program.isSeries)
              adaptiveDialogAction(
                focusRingColor: AppColorScheme.accent,
                onPressed: () async {
                  if (dialogActionInProgress) return;
                  dialogActionInProgress = true;
                  try {
                    SeriesRecordingEpisodes? episodes;
                    if (!hasSeriesTimer) {
                      episodes = await showSeriesRecordingEpisodesDialog(
                        context: dialogContext,
                      );
                      if (episodes == null) {
                        dialogActionInProgress = false;
                        return;
                      }
                    } else if (!await confirmRecordingCancel(
                      dialogContext,
                      OwnedKind.series,
                      seriesTimerId,
                    )) {
                      dialogActionInProgress = false;
                      return;
                    }
                    await _vm.toggleSeriesRecording(
                      program,
                      episodes: episodes,
                    );
                    if (!pageContext.mounted || !dialogContext.mounted) return;
                    Navigator.of(dialogContext).pop();
                    ScaffoldMessenger.of(pageContext).showSnackBar(
                      SnackBar(
                        content: Text(
                          hasSeriesTimer
                              ? l10n.seriesRecordingCancelled
                              : l10n.seriesSetToRecord,
                        ),
                      ),
                    );
                  } catch (e) {
                    dialogActionInProgress = false;
                    if (!pageContext.mounted) return;
                    if (isPremiereError(e)) {
                      await showPremiereRequiredDialog(pageContext);
                      return;
                    }
                    ScaffoldMessenger.of(pageContext).showSnackBar(
                      SnackBar(
                        content: Text(
                          hasSeriesTimer
                              ? l10n.failedToCancelSeriesRecording
                              : l10n.unableToCreateSeriesRecording,
                        ),
                      ),
                    );
                  }
                },
                child: Text(
                  hasSeriesTimer
                      ? l10n.cancelSeriesRecording
                      : l10n.recordSeries,
                ),
              ),
            adaptiveDialogAction(
              focusRingColor: AppColorScheme.accent,
              onPressed: channel == null
                  ? null
                  : () async {
                      if (dialogActionInProgress) return;
                      dialogActionInProgress = true;
                      try {
                        await _vm.toggleChannelFavorite(program.channelId);
                        if (!pageContext.mounted || !dialogContext.mounted) {
                          return;
                        }
                        Navigator.of(dialogContext).pop();
                        ScaffoldMessenger.of(pageContext).showSnackBar(
                          SnackBar(
                            content: Text(
                              isFavoriteChannel
                                  ? l10n.removedFromFavoriteChannels
                                  : l10n.addedToFavoriteChannels,
                            ),
                          ),
                        );
                      } catch (_) {
                        dialogActionInProgress = false;
                        if (!pageContext.mounted) return;
                        ScaffoldMessenger.of(pageContext).showSnackBar(
                          SnackBar(
                            content: Text(l10n.failedToUpdateFavoriteChannel),
                          ),
                        );
                      }
                    },
              child: Text(
                isFavoriteChannel
                    ? l10n.unfavoriteChannel
                    : l10n.favoriteChannel,
              ),
            ),
            adaptiveDialogAction(
              focusRingColor: AppColorScheme.accent,
              autofocus: !isRecordingNow,
              focusNode: isRecordingNow ? null : defaultActionFocusNode,
              onPressed: () {
                if (dialogActionInProgress) return;
                dialogActionInProgress = true;
                Navigator.of(dialogContext).pop();
                _watchChannel(program.channelId, fromDetails: true);
              },
              // A future or ended showing won't itself play. The label says so.
              child: Text(
                isEnded || isFuture ? l10n.watchChannelLive : l10n.watch,
              ),
            ),
            adaptiveDialogAction(
              focusRingColor: AppColorScheme.accent,
              onPressed: () {
                if (dialogActionInProgress) return;
                dialogActionInProgress = true;
                Navigator.of(dialogContext).pop();
              },
              child: Text(l10n.close),
            ),
          ],
        );
      },
    ).whenComplete(defaultActionFocusNode.dispose);
  }
}

class _GuideGridView extends StatelessWidget {
  final List<GuideChannel> channels;
  final double guideWidth;
  final double rowHeight;
  final ScrollController verticalController;
  final ScrollPhysics? verticalPhysics;
  final ScrollController horizontalController;
  final Widget Function(String channelId, int rowIndex) buildProgramRow;

  const _GuideGridView({
    required this.channels,
    required this.guideWidth,
    required this.rowHeight,
    required this.verticalController,
    required this.verticalPhysics,
    required this.horizontalController,
    required this.buildProgramRow,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      controller: horizontalController,
      child: SizedBox(
        width: guideWidth,
        child: ListView.builder(
          controller: verticalController,
          physics: verticalPhysics,
          itemCount: channels.length,
          itemExtent: rowHeight,
          itemBuilder: (context, index) {
            // Always the real row. An unloaded channel's `loading` cell carries
            // the loading treatment and stays focusable.
            return SizedBox(
              key: ValueKey(channels[index].id),
              width: guideWidth,
              height: rowHeight,
              child: buildProgramRow(channels[index].id, index),
            );
          },
        ),
      ),
    );
  }
}

Color _guidePillFill(bool focused) =>
    focused ? AppColorScheme.accent : Colors.white.withValues(alpha: 0.10);

Color _guidePillInk(bool focused) =>
    focused ? AppColorScheme.onAccent : Colors.white.withValues(alpha: 0.8);

class _GuidePillButton extends StatefulWidget {
  final String? label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final FocusNode? focusNode;
  final FocusOnKeyEventCallback? onKeyEvent;
  final bool compact;

  const _GuidePillButton({
    this.label,
    this.icon,
    this.onPressed,
    this.focusNode,
    this.onKeyEvent,
    this.compact = false,
  });

  @override
  State<_GuidePillButton> createState() => _GuidePillButtonState();
}

class _GuidePillButtonState extends State<_GuidePillButton> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final active = _focused;
    return _GuideFocusableSurface(
      focusNode: widget.focusNode,
      onKeyEvent: widget.onKeyEvent,
      onPressed: widget.onPressed,
      onFocusChange: (focused) {
        if (_focused != focused) setState(() => _focused = focused);
      },
      borderRadius: AppRadius.circular(20),
      builder: (_) => AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: widget.compact
            ? const EdgeInsets.symmetric(horizontal: 12, vertical: 5)
            : const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: _guidePillFill(active),
          borderRadius: AppRadius.circular(20),
        ),
        child: _buildChild(active),
      ),
    );
  }

  Widget _buildChild(bool active) {
    final color = _guidePillInk(active);
    if (widget.icon != null && widget.label != null) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(widget.icon, color: color, size: 16),
          const SizedBox(width: 6),
          Text(widget.label!, style: TextStyle(color: color, fontSize: 13)),
        ],
      );
    }
    if (widget.icon != null) {
      return Icon(widget.icon, color: color, size: 18);
    }
    return Text(
      widget.label ?? '',
      style: TextStyle(color: color, fontSize: 13),
    );
  }
}

class _GuideFocusableSurface extends StatefulWidget {
  final Key? gestureKey;
  final VoidCallback? onPressed;
  final ValueChanged<bool>? onFocusChange;
  final Widget Function(bool focused) builder;
  final BorderRadiusGeometry? borderRadius;
  final FocusNode? focusNode;
  final FocusOnKeyEventCallback? onKeyEvent;

  const _GuideFocusableSurface({
    this.gestureKey,
    required this.builder,
    this.onPressed,
    this.onFocusChange,
    this.borderRadius,
    this.focusNode,
    this.onKeyEvent,
  });

  @override
  State<_GuideFocusableSurface> createState() => _GuideFocusableSurfaceState();
}

class _GuideFocusableSurfaceState extends State<_GuideFocusableSurface> {
  FocusNode? _ownedFocusNode;
  bool _focused = false;

  FocusNode get _focusNode =>
      widget.focusNode ?? (_ownedFocusNode ??= FocusNode());

  @override
  void dispose() {
    _ownedFocusNode?.dispose();
    super.dispose();
  }

  KeyEventResult _handleKeyEvent(FocusNode node, KeyEvent event) {
    final override = widget.onKeyEvent?.call(node, event);
    if (override != null && override != KeyEventResult.ignored) {
      return override;
    }
    final onPressed = widget.onPressed;
    if (onPressed == null) return KeyEventResult.ignored;
    return handleOneShotSelect(event, onPressed);
  }

  @override
  Widget build(BuildContext context) {
    Widget child = widget.builder(_focused);
    if (widget.borderRadius != null) {
      child = ClipRRect(borderRadius: widget.borderRadius!, child: child);
    }

    return Focus(
      focusNode: _focusNode,
      onKeyEvent: _handleKeyEvent,
      onFocusChange: (focused) {
        if (_focused != focused) {
          setState(() => _focused = focused);
        }
        widget.onFocusChange?.call(focused);
      },
      child: GestureDetector(
        key: widget.gestureKey,
        behavior: HitTestBehavior.opaque,
        onTap: widget.onPressed,
        child: child,
      ),
    );
  }
}

class _GuideProgramRow extends StatefulWidget {
  final String channelId;
  final TextDirection timelineDirection;
  final DateTime Function() now;
  final List<GuideCell> cells;
  final int rowIndex;

  /// The screen's registry of mounted rows. This row adds and removes itself.
  final Map<int, _GuideProgramRowState> rowStates;

  /// Null until the first cell takes focus.
  final GuideSelection? selection;
  final ValueChanged<int> onVerticalMove;

  /// Pages whole channel rows. Like any vertical move it preserves the anchor.
  final ValueChanged<int> onPageRows;

  /// Asked of the screen, since a held key carries across rows as focus moves.
  final int? Function(KeyEvent event) pageDirectionFor;

  /// Fired before any arrow key is acted on, so a deferred move the user has
  /// moved past can be dropped.
  final VoidCallback onNavigationKey;

  /// Fired when this row registers itself, so a move deferred on an unmounted
  /// row can complete.
  final VoidCallback onRowMounted;
  final DateTime windowStart;
  final DateTime windowEnd;
  final double pixelsPerMinute;
  final double rowHeight;
  final ScrollController horizontalController;
  final bool apple;
  final VoidCallback? onLeftEdge;
  final VoidCallback? onRightEdge;
  final ValueChanged<GuideCell> onProgramSelected;
  final void Function(GuideCell cell, double left, double width)
  onProgramFocused;
  final void Function(GuideCell cell, double left, double width)?
  onHorizontalMove;

  /// Label for a confirmed gap in the unfiltered schedule.
  final String? noProgramDataLabel;

  const _GuideProgramRow({
    required this.channelId,
    required this.now,
    required this.timelineDirection,
    required this.cells,
    required this.rowIndex,
    required this.rowStates,
    required this.selection,
    required this.onVerticalMove,
    required this.onPageRows,
    required this.pageDirectionFor,
    required this.onNavigationKey,
    required this.onRowMounted,
    required this.windowStart,
    required this.windowEnd,
    required this.pixelsPerMinute,
    required this.rowHeight,
    required this.horizontalController,
    required this.apple,
    this.onLeftEdge,
    this.onRightEdge,
    required this.onProgramSelected,
    required this.onProgramFocused,
    this.onHorizontalMove,
    required this.noProgramDataLabel,
  });

  @override
  State<_GuideProgramRow> createState() => _GuideProgramRowState();
}

class _GuideProgramRowState extends State<_GuideProgramRow> {
  final List<FocusNode> _focusNodes = [];

  bool get hasPrimaryFocus => _focusNodes.any((node) => node.hasPrimaryFocus);

  @override
  void initState() {
    super.initState();
    _syncFocusNodes();
    widget.rowStates[widget.rowIndex] = this;
    widget.onRowMounted();
  }

  @override
  void didUpdateWidget(covariant _GuideProgramRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    final focused = _focusNodes.indexWhere((node) => node.hasFocus);
    if (oldWidget.rowIndex != widget.rowIndex) {
      if (widget.rowStates[oldWidget.rowIndex] == this) {
        widget.rowStates.remove(oldWidget.rowIndex);
      }
      widget.rowStates[widget.rowIndex] = this;
    }
    if (oldWidget.cells.length != widget.cells.length) {
      _syncFocusNodes();
    }
    if (_cellsDiffer(oldWidget.cells, widget.cells)) {
      _reresolveFocus(focused);
    }
  }

  /// Re-binds focus to the selected program after a data change, so a
  /// same-length refresh can't leave focus on a different show.
  void _reresolveFocus(int focused) {
    if (focused < 0) return;
    final selection = widget.selection;
    if (selection == null || widget.cells.isEmpty) return;

    final programId = selection.programId;
    var target = programId == null
        ? -1
        : widget.cells.indexWhere((cell) => cell.program?.id == programId);
    if (target < 0) {
      target = resolveCellIndexAt(widget.cells, selection.anchorTime);
    }
    if (target == focused) return;
    _focusNodes[target].requestFocus();
  }

  static bool _cellsDiffer(List<GuideCell> a, List<GuideCell> b) {
    if (a.length != b.length) return true;
    for (var i = 0; i < a.length; i++) {
      if (a[i].start != b[i].start ||
          a[i].end != b[i].end ||
          a[i].program?.id != b[i].program?.id) {
        return true;
      }
    }
    return false;
  }

  /// Focuses one of this row's cells on the screen's behalf. The nodes are
  /// private to this state.
  void focusCellAt(int index) {
    if (index < 0 || index >= _focusNodes.length) return;
    _focusNodes[index].requestFocus();
  }

  void _syncFocusNodes() {
    while (_focusNodes.length < widget.cells.length) {
      _focusNodes.add(
        FocusNode(
          debugLabel: 'GuideProgramRow${widget.rowIndex}:${_focusNodes.length}',
        ),
      );
    }
    while (_focusNodes.length > widget.cells.length) {
      _focusNodes.removeLast().dispose();
    }
  }

  @override
  void dispose() {
    if (widget.rowStates[widget.rowIndex] == this) {
      widget.rowStates.remove(widget.rowIndex);
    }
    for (final node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  KeyEventResult _handleProgramKeyEvent(
    int index,
    FocusNode node,
    KeyEvent event,
  ) {
    final selected = handleOneShotSelect(event, () {
      widget.onProgramSelected(widget.cells[index]);
    });
    if (selected != KeyEventResult.ignored) return selected;
    if (!event.isActionable) return KeyEventResult.ignored;

    final pageDirection = widget.pageDirectionFor(event);
    if (pageDirection == null) return KeyEventResult.handled;
    final key = event.logicalKey;
    if (pageDirection != 0) {
      widget.onNavigationKey();
      widget.onPageRows(pageDirection);
      return KeyEventResult.handled;
    }
    if (key.isLeftKey || key.isRightKey || key.isUpKey || key.isDownKey) {
      widget.onNavigationKey();
    }
    if (key.isTowardStart(widget.timelineDirection)) {
      if (index > 0) {
        _focusNodes[index - 1].requestFocus();
        _notifyHorizontalMove(index - 1);
        return KeyEventResult.handled;
      }
      if (widget.onLeftEdge != null) {
        widget.onLeftEdge!();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }
    if (key.isTowardEnd(widget.timelineDirection)) {
      if (index < _focusNodes.length - 1) {
        _focusNodes[index + 1].requestFocus();
        _notifyHorizontalMove(index + 1);
        return KeyEventResult.handled;
      }
      if (widget.onRightEdge != null) {
        widget.onRightEdge!();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }
    if (key.isUpKey) {
      widget.onVerticalMove(-1);
      return KeyEventResult.handled;
    }
    if (key.isDownKey) {
      // Consumed even when refused, so directional traversal can't pick a
      // cell by geometry and drift the selection in time.
      widget.onVerticalMove(1);
      return KeyEventResult.handled;
    }

    return KeyEventResult.ignored;
  }

  void _notifyHorizontalMove(int index) {
    final geometry = _cellGeometry(index);
    widget.onHorizontalMove?.call(
      widget.cells[index],
      geometry.left,
      geometry.width,
    );
  }

  /// The single source of a cell's timeline geometry. `buildRowCells` already
  /// clips every cell to the window, so no clamping is needed here.
  ({double left, double width}) _cellGeometry(int index) {
    final cell = widget.cells[index];
    final startMinutes =
        cell.start.difference(widget.windowStart).inMicroseconds /
        Duration.microsecondsPerMinute;
    final endMinutes =
        cell.end.difference(widget.windowStart).inMicroseconds /
        Duration.microsecondsPerMinute;
    return (
      left: startMinutes * widget.pixelsPerMinute,
      width: (endMinutes - startMinutes) * widget.pixelsPerMinute,
    );
  }

  @override
  Widget build(BuildContext context) {
    final now = widget.now();

    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: ThemeRegistry.active.borders.cardBorder),
      ),
      child: Stack(
        children: [
          for (var index = 0; index < widget.cells.length; index++)
            _buildProgramCell(index, widget.cells[index], now),
        ],
      ),
    );
  }

  Widget _buildProgramCell(int index, GuideCell cell, DateTime now) {
    final geometry = _cellGeometry(index);
    final left = geometry.left;
    final width = geometry.width;

    if (width <= 0) return const SizedBox.shrink();

    final program = cell.program;
    final isLive =
        program != null &&
        now.isAfter(program.startDate) &&
        now.isBefore(program.endDate);

    final cellWidget = _GuideFocusableSurface(
      focusNode: _focusNodes[index],
      onPressed: () => widget.onProgramSelected(cell),
      onKeyEvent: (node, event) => _handleProgramKeyEvent(index, node, event),
      onFocusChange: (focused) {
        if (!focused) return;
        widget.onProgramFocused(cell, left, width);
      },
      builder: (focused) => ListenableBuilder(
        listenable: widget.horizontalController,
        builder: (_, _) => EpgProgramCell(
          title: program?.name ?? '',
          episodeLine: program?.episodeLine,
          // The geometry clips a cell to the window, so the program's own
          // start says whether it began before the visible range.
          startsBeforeWindow:
              program != null && program.startDate.isBefore(widget.windowStart),
          timelineDirection: widget.timelineDirection,
          genre: program == null
              ? EpgGenre('', AppColorScheme.onSurface.withValues(alpha: 0.18))
              : epgGenreFor(program),
          isLive: isLive,
          isPast: program != null && program.endDate.isBefore(now),
          progress: isLive ? program.progressAt(now) : 0,
          hasTimer: program?.hasTimer ?? false,
          hasSeriesTimer: program?.hasSeriesTimer ?? false,
          focused: focused,
          apple: widget.apple,
          placeholderLabel: cell.kind == GuideCellKind.gap
              ? widget.noProgramDataLabel
              : null,
          loading: cell.kind == GuideCellKind.loading,
          failed: cell.kind == GuideCellKind.failed,
          textLeftPadding: widget.timelineDirection == TextDirection.ltr
              ? _clippedStart(left, width)
              : 0,
          textRightPadding: widget.timelineDirection == TextDirection.rtl
              ? _clippedStart(left, width)
              : 0,
        ),
      ),
    );

    return Positioned.directional(
      textDirection: widget.timelineDirection,
      start: left,
      width: width,
      top: 2,
      bottom: 2,
      child: Padding(
        padding: const EdgeInsetsDirectional.only(end: 1)
            .resolve(widget.timelineDirection),
        child: cellWidget,
      ),
    );
  }

  double _clippedStart(double left, double width) {
    if (!widget.horizontalController.hasClients) return 0;
    final maxInset = (width - 20).clamp(0.0, width);
    return (widget.horizontalController.offset - left).clamp(0.0, maxInset);
  }
}
