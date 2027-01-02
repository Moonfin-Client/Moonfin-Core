import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../data/models/live_tv_recording_state.dart';
import '../../../data/services/user_data_sync.dart';
import '../../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../../l10n/app_localizations.dart';
import '../../../preference/preference_constants.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../screens/livetv/epg/epg_genre.dart';
import '../../screens/livetv/guide/guide_window.dart';
import 'channel_carousel.dart';
import 'channel_carousel_card.dart';
import '../marquee_text.dart';

/// How long the strip takes to slide up into place.
const Duration kCarouselEnterDuration = Duration(milliseconds: 180);

/// The way out is a secret touch quicker than the way in, so dismissal never feels
/// like it is holding the picture back.
const Duration kCarouselExitDuration = Duration(milliseconds: 140);

/// Viewport capacity assumed before the strip has been laid out once.
const int _defaultVisibleCards = 5;

/// The run of channels around [centeredId] the strip can show, wrapping at
/// both ends. Shared so a warm fetch asks for exactly what an open one would.
List<String> carouselNeighborhood(
  List<GuideChannel> channels,
  String centeredId,
  int visibleCards,
) {
  if (channels.isEmpty) return const [];
  final center = math.max(
    0,
    channels.indexWhere((channel) => channel.id == centeredId),
  );
  final radius = (visibleCards / 2).ceil() + 1;
  return {
    for (var offset = -radius; offset <= radius; offset++)
      channels[(center + offset) % channels.length].id,
  }.toList();
}

/// Keeps the channel changer's guide data loaded while the overlay is closed,
/// so the first UP press opens onto real cards instead of skeletons.
///
/// Data only: presentation entries are still built from `build`, where the
/// localisations `TimeOfDay.format` needs are available. Warming them here
/// would mean formatting off a context the holder doesn't have, and the
/// entries a closed overlay could produce are mostly placeholders that the
/// neighbourhood fetch invalidates a moment later anyway.
class ChannelCarouselPrewarm {
  /// A tune is often one step of channel surfing, so the complete channel
  /// program fetch waits for the lineup to settle rather than firing per step.
  static const Duration settleDelay = Duration(seconds: 1);

  final LiveTvGuideViewModel viewModel;
  final Duration _hourlyRefreshInterval;
  final DateTime Function() _now;

  Timer? _timer;
  Timer? _hourlyTimer;
  DateTime? _hourlyDueAt;
  Future<void>? _inFlight;
  bool _warmPending = false;
  bool _canRetryWarm = false;
  bool _hourlyPending = false;
  bool _disposed = false;

  ChannelCarouselPrewarm(
    MediaServerClient client, {
    LiveTvGuideViewModel Function(MediaServerClient)? viewModelFactory,
    this._hourlyRefreshInterval = const Duration(hours: 1),
    DateTime Function()? now,
  }) : _now = now ?? DateTime.now,
       viewModel =
           viewModelFactory?.call(client) ?? LiveTvGuideViewModel(client) {
    liveTvRecordingRevision.addListener(_onRecordingsChanged);
    userDataSync.addListener(viewModel.syncChannelUserData);
  }

  /// The cached programs carry each showing's recording state, so a change
  /// made in the player or guide re-reads them.
  void _onRecordingsChanged() {
    if (_disposed || !isWarm) return;
    if (_inFlight != null) {
      _hourlyPending = true;
      return;
    }
    unawaited(_runExclusive(() => viewModel.refreshCarouselPrograms()));
  }

  /// True once the lineup and its carousel programs are resident, which is
  /// what lets the overlay mount already showing cards.
  bool get isWarm => viewModel.state == GuideState.ready;

  @visibleForTesting
  DateTime? get hourlyDueAt => _hourlyDueAt;

  /// Called when a channel is tuned. The delayed load covers the complete
  /// carousel lineup after rapid channel changes settle.
  void tuned(List<GuideChannel> channels, String channelId) {
    if (_disposed || channels.isEmpty) return;
    _channels = List<GuideChannel>.of(channels);
    viewModel.setCarouselLineup(_channels);
    _warmPending = false;
    _canRetryWarm = true;
    _timer?.cancel();
    _timer = Timer(settleDelay, _requestWarm);
  }

  List<GuideChannel> _channels = const [];

  void _requestWarm() {
    if (_disposed) return;
    if (_inFlight != null) {
      _warmPending = true;
      return;
    }
    unawaited(_warm());
  }

  Future<void> _warm() async {
    if (_disposed || _channels.isEmpty) return;
    final ids = _channels.map((channel) => channel.id).toSet().toList();
    final wasCold = !isWarm;
    await _runExclusive(() async {
      await _warmPrograms(ids);
      // A recording changed during the first load was ignored, since nothing
      // was warm yet to refresh.
      if (wasCold && isWarm) await viewModel.reloadIfRecordingsChanged();
    });
    if (_disposed) return;
    viewModel.scheduleBoundaryRefresh();
    if (_hourlyDueAt == null) _armHourly();
  }

  Future<void> _warmPrograms(List<String> ids) async {
    if (isWarm) {
      final lineup = _channels;
      try {
        await viewModel.ensureProgramsForChannels(ids, fromPlaybackLineup: true);
      } catch (_) {
        // Failed rows remain missing.
      }
      // Hourly refresh only covers cached rows. Retry missing rows once per tune.
      final now = _now();
      if (!_disposed &&
          identical(lineup, _channels) &&
          _canRetryWarm &&
          ids.any((id) => !viewModel.hasUnfilteredListingsFor(id, at: now))) {
        _canRetryWarm = false;
        _timer = Timer(settleDelay, _requestWarm);
      }
      return;
    }
    await viewModel.load(
      initialChannelIds: ids,
      windowStart: guideLeftEdge(_now()),
      livePosition: true,
    );
  }

  Future<void> _runExclusive(Future<void> Function() work) async {
    final inFlight = _inFlight;
    if (inFlight != null) {
      await inFlight;
      return;
    }
    late Future<void> tracked;
    tracked = Future<void>.sync(work)
        .catchError((Object _) {
          // Failed listings requests leave the last good cache in place.
        })
        .whenComplete(() {
          if (identical(_inFlight, tracked)) {
            _inFlight = null;
            _drainPending();
          }
        });
    _inFlight = tracked;
    await tracked;
  }

  void _drainPending() {
    if (_disposed || _inFlight != null) return;
    if (_warmPending) {
      _warmPending = false;
      unawaited(_warm());
    } else if (_hourlyPending) {
      _hourlyPending = false;
      unawaited(_refreshHourly());
    }
  }

  void _armHourly() {
    if (_disposed) return;
    _hourlyTimer?.cancel();
    _hourlyDueAt = _now().add(_hourlyRefreshInterval);
    _hourlyTimer = Timer(_hourlyRefreshInterval, () {
      _hourlyTimer = null;
      _hourlyDueAt = null;
      unawaited(_refreshHourly());
    });
  }

  Future<void> _refreshHourly() async {
    if (_disposed) return;
    if (_inFlight != null) {
      _hourlyPending = true;
      await _waitForExclusiveWork();
      return;
    }
    await _runExclusive(() => viewModel.refreshCarouselPrograms());
    if (_disposed) return;
    _armHourly();
  }

  Future<void> _waitForExclusiveWork() async {
    while (!_disposed) {
      final inFlight = _inFlight;
      if (inFlight == null) return;
      await inFlight;
    }
  }

  /// Re-arms boundary scheduling and performs any hourly work missed while the
  /// app was suspended. The player forwards resume here. The overlay doesn't
  /// become a second lifecycle owner when it adopts this prewarm.
  Future<void> onAppResumed() async {
    if (_disposed) return;
    final due = _hourlyDueAt;
    if (due == null || !due.isAfter(_now())) {
      await _refreshHourly();
      await _waitForExclusiveWork();
    }
    if (!_disposed) viewModel.scheduleBoundaryRefresh();
  }

  Future<void> ensureVisibleChannels(
    List<String> channelIds, {
    bool Function()? isCurrent,
    bool Function()? isVisible,
  }) async {
    while (_inFlight != null && !_disposed) {
      await _waitForExclusiveWork();
    }
    if (_disposed || isCurrent?.call() == false || isVisible?.call() == false) {
      return;
    }
    await _runExclusive(
      () => viewModel.ensureProgramsForChannels(
        channelIds,
        isCurrent: isCurrent,
        fromPlaybackLineup: true,
      ),
    );
    if (!_disposed) viewModel.scheduleBoundaryRefresh();
  }

  Future<void> ensureReady() async {
    if (_disposed) return;
    if (isWarm) {
      final due = _hourlyDueAt;
      if (due == null || !due.isAfter(_now())) {
        await _refreshHourly();
        await _waitForExclusiveWork();
      }
      if (!_disposed) viewModel.scheduleBoundaryRefresh();
      return;
    }
    _timer?.cancel();
    _timer = null;
    _requestWarm();
    final inFlight = _inFlight;
    if (inFlight != null) await inFlight;
  }

  void dispose() {
    _disposed = true;
    liveTvRecordingRevision.removeListener(_onRecordingsChanged);
    userDataSync.removeListener(viewModel.syncChannelUserData);
    _timer?.cancel();
    _hourlyTimer?.cancel();
    _hourlyTimer = null;
    _hourlyDueAt = null;
    viewModel.cancelBoundaryRefresh();
    viewModel.dispose();
  }
}

/// Owns the carousel's guide data and timers while video remains behind it.
class ChannelCarouselOverlay extends StatefulWidget {
  final MediaServerClient client;
  final List<GuideChannel> channels;
  final String currentChannelId;
  final bool preservePlaybackOrder;
  final int selectionRevision;
  final ValueChanged<String> onChannelSelected;
  final VoidCallback onDismiss;
  final VoidCallback onShowControls;
  final Duration inactivityDuration;
  final LiveTvGuideViewModel Function(MediaServerClient)? viewModelFactory;

  /// Guide data warmed at tune time. When supplied the overlay adopts it and
  /// doesn't dispose it. The host that warmed it owns its lifetime.
  final ChannelCarouselPrewarm? prewarm;

  const ChannelCarouselOverlay({
    super.key,
    required this.client,
    required this.channels,
    required this.currentChannelId,
    this.preservePlaybackOrder = false,
    this.selectionRevision = 0,
    required this.onChannelSelected,
    required this.onDismiss,
    required this.onShowControls,
    this.inactivityDuration = const Duration(minutes: 2),
    this.viewModelFactory,
    this.prewarm,
  });

  @override
  State<ChannelCarouselOverlay> createState() => _ChannelCarouselOverlayState();
}

class _ChannelCarouselOverlayState extends State<ChannelCarouselOverlay>
    with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  // Keep this longer than the carousel's 110 ms hold-repeat interval so a
  // sustained left/right press settles before visible guide data is loaded.
  static const _debounce = Duration(milliseconds: 150);

  /// The header reserves room for its four lines whether or not the centred
  /// program fills them, so the strip never shifts as the selection moves.
  /// Measuring the lines rather than guessing a fixed height keeps that
  /// promise without leaving a band of empty scrim above the cards.
  static const EdgeInsets _headerPadding = EdgeInsets.fromLTRB(16, 6, 16, 0);
  static const double _titleGap = 2;
  static const double _overviewGap = 4;
  static const int _overviewLines = 2;

  /// The header is the one place a viewer reads more than a label, so its
  /// three lines are sized for reading at ten feet. A panel paints the canvas
  /// at about 1.67 pixels to the point, which lands the description near 30
  /// and the metadata near 23, and the title keeps a step on both.
  static const TextStyle _titleStyle = TextStyle(
    color: Colors.white,
    fontSize: AppTypography.fontSizeXl,
    fontWeight: FontWeight.w700,
  );
  static const TextStyle _metaStyle = TextStyle(
    color: Colors.white70,
    fontSize: AppTypography.fontSizeSm,
  );
  static const TextStyle _overviewStyle = TextStyle(
    color: Colors.white60,
    fontSize: AppTypography.fontSizeLg,
    height: 1.25,
  );
  // Keep the prewarm holder paired with the view model while the overlay is open.
  late final ChannelCarouselPrewarm? _prewarm;
  late final LiveTvGuideViewModel _vm;

  /// False when the view model came from a prewarm holder, which owns it.
  late final bool _ownsViewModel;
  late final AnimationController _slide;
  late final Animation<Offset> _offset;
  late List<GuideChannel> _channels;

  /// Presentation entries, recomputed only when the guide data changes.
  /// Building them per frame would walk the whole lineup, reformatting times
  /// and image URLs it already had.
  List<ChannelCarouselEntry> _entries = const [];
  bool _entriesDirty = true;
  late String _centeredId;
  Timer? _headerTimer;
  Timer? _loadTimer;
  Timer? _hideTimer;
  Timer? _quarterTimer;
  GuideProgram? _headerProgram;
  GuideChannel? _headerChannel;
  int _visibleCards = _defaultVisibleCards;
  bool _scrolling = false;
  bool _ready = false;
  bool _dismissed = false;
  bool _loadingVisible = false;
  bool _loadAgain = false;
  final FocusNode _overlayFocus = FocusNode(
    debugLabel: 'ChannelCarouselOverlay',
  );
  final FocusNode _carouselFocus = FocusNode(debugLabel: 'ChannelCarousel');

  @override
  void initState() {
    super.initState();
    _prewarm = widget.prewarm;
    final warm = _prewarm;
    _ownsViewModel = warm == null;
    _vm =
        warm?.viewModel ??
        widget.viewModelFactory?.call(widget.client) ??
        LiveTvGuideViewModel(widget.client);
    _slide = AnimationController(
      vsync: this,
      duration: kCarouselEnterDuration,
      reverseDuration: kCarouselExitDuration,
    );
    _offset = Tween(begin: const Offset(0, 1), end: Offset.zero).animate(
      CurvedAnimation(
        parent: _slide,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      ),
    );
    _slide.addStatusListener(_onSlideStatus);
    _slide.forward();
    _channels = List.of(widget.channels);
    if (_ownsViewModel) _vm.setCarouselLineup(_channels);
    if (!widget.preservePlaybackOrder) {
      _channels.sort(LiveTvGuideViewModel.comparatorFor(_vm.sortBy));
    }
    _centeredId = widget.currentChannelId;
    if (_channels.isNotEmpty &&
        !_channels.any((channel) => channel.id == _centeredId)) {
      _centeredId = _channels.first.id;
    }
    // Warm data is adopted by assignment only. Nothing here builds entries, so
    // no localised formatting runs before the first build has a context.
    if (warm?.isWarm == true) _adoptWarmChannels();
    _vm.addListener(_onDataChanged);
    userDataSync.addListener(_onChannelUserDataChanged);
    if (warm?.isWarm == true) unawaited(warm!.ensureReady());
    if (_ownsViewModel) WidgetsBinding.instance.addObserver(this);
    _resetInactivity();
    if (_ownsViewModel) _vm.scheduleBoundaryRefresh();
    if (_ownsViewModel) _scheduleQuarterRefresh();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _carouselFocus.canRequestFocus) {
        FocusScope.of(context).requestFocus(_carouselFocus);
      }
    });
    if (_ready) {
      // Already warm: top up only what the neighbourhood is missing.
      _scheduleHeader();
      _scheduleVisibleLoad();
    } else {
      unawaited(_load());
    }
  }

  /// Takes the lineup straight off the warmed view model so the first frame
  /// renders real cards. Field assignment only, so it is safe in `initState`.
  void _adoptWarmChannels() {
    final warmed = _playbackLineup();
    if (warmed.isEmpty) return;
    _channels = warmed;
    if (!_channels.any((channel) => channel.id == _centeredId)) {
      _centeredId = _channels.first.id;
    }
    // Both lookups are context-free, so the header is on screen from the
    // first frame instead of after the debounce.
    _updateHeader();
    _ready = true;
  }

  List<GuideChannel> _playbackLineup() {
    if (widget.preservePlaybackOrder) {
      return [
        for (final channel in widget.channels) channel.withSyncedUserData(),
      ];
    }
    final missingIds = {for (final channel in widget.channels) channel.id};
    final channels = [
      for (final channel in _vm.filteredChannels)
        if (missingIds.remove(channel.id)) channel,
    ];
    if (missingIds.isEmpty) return channels;

    // A schedule cache can be older than the Guide's selected lineup.
    for (final channel in widget.channels) {
      if (missingIds.remove(channel.id)) {
        channels.add(channel.withSyncedUserData());
      }
    }
    return channels..sort(LiveTvGuideViewModel.comparatorFor(_vm.sortBy));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _invalidateEntries();
  }

  @override
  void didUpdateWidget(covariant ChannelCarouselOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    _restoreCarouselFocus();
    final selectionChanged =
        oldWidget.selectionRevision != widget.selectionRevision;
    if (oldWidget.currentChannelId == widget.currentChannelId &&
        !selectionChanged) {
      return;
    }
    final lineupChanged =
        selectionChanged && oldWidget.channels != widget.channels;
    if (lineupChanged) {
      _channels = _playbackLineup();
      if (_ownsViewModel) _vm.setCarouselLineup(_channels);
      if (_channels.isNotEmpty) _ready = true;
      _invalidateEntries();
    }
    if (!_channels.any((channel) => channel.id == widget.currentChannelId)) {
      return;
    }
    _centeredId = widget.currentChannelId;
    if (lineupChanged) _updateHeader();
    _scheduleHeader();
    _scheduleVisibleLoad();
  }

  @override
  void dispose() {
    if (_ownsViewModel) WidgetsBinding.instance.removeObserver(this);
    _headerTimer?.cancel();
    _loadTimer?.cancel();
    _hideTimer?.cancel();
    _quarterTimer?.cancel();
    userDataSync.removeListener(_onChannelUserDataChanged);
    _vm.removeListener(_onDataChanged);
    if (_ownsViewModel) _vm.cancelBoundaryRefresh();
    if (_ownsViewModel) _vm.dispose();
    _slide.dispose();
    _overlayFocus.dispose();
    _carouselFocus.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      if (_ownsViewModel) {
        _vm.scheduleBoundaryRefresh();
        _scheduleQuarterRefresh();
      }
      _scheduleHeader();
      setState(_invalidateEntries);
    }
  }

  Future<void> _load() async {
    final prewarm = _prewarm;
    if (prewarm != null) {
      await prewarm.ensureReady();
    } else {
      await _vm.load(
        initialChannelIds: _neighborhood(),
        windowStart: guideLeftEdge(DateTime.now()),
        livePosition: true,
      );
    }
    if (!mounted) return;
    setState(() {
      _channels = _playbackLineup();
      _ready = true;
      if (_channels.isNotEmpty &&
          !_channels.any((channel) => channel.id == _centeredId)) {
        _centeredId = _channels.first.id;
      }
      _invalidateEntries();
    });
    if (_channels.isEmpty) {
      _dismiss();
      return;
    }
    if (_ownsViewModel) _vm.scheduleBoundaryRefresh();
    _scheduleHeader();
    _scheduleVisibleLoad();
  }

  List<String> _neighborhood() =>
      carouselNeighborhood(_channels, _centeredId, _visibleCards);

  void _onChannelUserDataChanged() {
    if (!mounted) return;
    if (_ownsViewModel) _vm.syncChannelUserData();
    final updated = GuideChannel.withSyncedUserDataAll(_channels);
    if (updated == null) return;
    if (!widget.preservePlaybackOrder &&
        _vm.sortBy == ChannelSortBy.favoritesFirst) {
      updated.sort(LiveTvGuideViewModel.comparatorFor(_vm.sortBy));
    }
    setState(() {
      _channels = updated;
      _invalidateEntries();
    });
  }

  void _onDataChanged() {
    if (!mounted) return;
    setState(() {
      _invalidateEntries();
      if (_ready && !_scrolling) _updateHeader();
    });
    if (_ready && _scrolling) _scheduleHeader();
    _restoreCarouselFocus();
  }

  void _updateHeader() {
    _headerChannel =
        (widget.preservePlaybackOrder ? null : _vm.channelForId(_centeredId)) ??
        _channels.where((channel) => channel.id == _centeredId).firstOrNull;
    _headerProgram = _currentProgram(_centeredId);
  }

  /// A player-level program refresh can rebuild this overlay at the same
  /// instant that the guide promotes a new program. Keep navigation owned by
  /// the carousel child. Otherwise the parent player focus node receives the
  /// next arrow event and the open carousel looks frozen.
  void _restoreCarouselFocus() {
    if (_dismissed) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted &&
          !_dismissed &&
          !_carouselFocus.hasFocus &&
          _carouselFocus.canRequestFocus) {
        FocusScope.of(context).requestFocus(_carouselFocus);
      }
    });
  }

  void _invalidateEntries() => _entriesDirty = true;

  /// Rebuilt lazily from `build`, where localisations are available, with one
  /// `now` for the whole lineup. The list identity is stable between data
  /// changes, which is what lets the strip reuse its card widgets.
  List<ChannelCarouselEntry> get _currentEntries {
    if (!_entriesDirty) return _entries;
    _entriesDirty = false;
    final now = DateTime.now();
    var changed = _entries.length != _channels.length;
    final next = <ChannelCarouselEntry>[];
    for (var i = 0; i < _channels.length; i++) {
      final fresh = _entry(_channels[i], now);
      final previous = i < _entries.length ? _entries[i] : null;
      if (previous != null && previous == fresh) {
        next.add(previous);
      } else {
        changed = true;
        next.add(fresh);
      }
    }
    // An unchanged lineup keeps its list identity, which is what lets the
    // strip reuse every built card instead of rebuilding the visible run.
    if (changed) _entries = next;
    return _entries;
  }

  void _centered(int index) {
    _centeredId = _channels[index].id;
    _clearHeader();
    _scheduleHeader();
    _scheduleVisibleLoad();
  }

  void _clearHeader() {
    if (!mounted || (_headerChannel == null && _headerProgram == null)) return;
    setState(() {
      _headerChannel = null;
      _headerProgram = null;
    });
  }

  /// Landing on a channel with nothing cached forces a fetch instead, at most
  /// this often, without allowing sustained movement to queue one load per
  /// repeated key event.
  static const _blindThrottle = Duration(milliseconds: 500);
  DateTime? _lastBlindLoad;

  void _scheduleVisibleLoad() {
    _loadTimer?.cancel();
    if (_ready && _vm.unfilteredProgramsForChannel(_centeredId).isEmpty) {
      final now = DateTime.now();
      final last = _lastBlindLoad;
      if (last == null || now.difference(last) >= _blindThrottle) {
        _lastBlindLoad = now;
        unawaited(_loadVisible());
        return;
      }
    }
    _loadTimer = Timer(_debounce, () => unawaited(_loadVisible()));
  }

  Future<void> _loadVisible() async {
    if (!_ready || !mounted || _dismissed) return;
    if (_loadingVisible) {
      _loadAgain = true;
      return;
    }
    _loadingVisible = true;
    final revision = widget.selectionRevision;
    final center = _centeredId;
    bool isCurrent() =>
        mounted &&
        !_dismissed &&
        revision == widget.selectionRevision;
    bool isVisible() => isCurrent() && center == _centeredId;
    try {
      final prewarm = _prewarm;
      if (prewarm != null) {
        await prewarm.ensureVisibleChannels(
          _neighborhood(),
          isCurrent: isCurrent,
          isVisible: isVisible,
        );
      } else {
        await _vm.ensureProgramsForChannels(
          _neighborhood(),
          isCurrent: isCurrent,
          fromPlaybackLineup: true,
        );
        if (mounted) _vm.scheduleBoundaryRefresh();
      }
    } catch (_) {
      // Keep cached cards until the next visible load or scheduled refresh.
    } finally {
      _loadingVisible = false;
      if (mounted && !_dismissed && _loadAgain) {
        _loadAgain = false;
        _scheduleVisibleLoad();
      }
    }
  }

  void _scheduleQuarterRefresh() {
    _quarterTimer?.cancel();
    final now = DateTime.now();
    final next = DateTime(
      now.year,
      now.month,
      now.day,
      now.hour,
      (now.minute ~/ 15 + 1) * 15,
    );
    _quarterTimer = Timer(next.difference(now), () {
      unawaited(_vm.refreshAtQuarterHour());
      _scheduleQuarterRefresh();
    });
  }

  void _scheduleHeader() {
    _headerTimer?.cancel();
    _headerTimer = Timer(_debounce, () {
      if (_scrolling) {
        _scheduleHeader();
        return;
      }
      setState(_updateHeader);
    });
  }

  bool _onScroll(ScrollNotification notification) {
    if (notification.metrics.axis != Axis.horizontal) return false;
    if (notification is ScrollStartNotification) {
      _scrolling = true;
      _clearHeader();
      _scheduleHeader();
    } else if (notification is ScrollEndNotification) {
      _scrolling = false;
      _scheduleHeader();
    }
    return false;
  }

  void _resetInactivity() {
    _hideTimer?.cancel();
    if (!_dismissed) _hideTimer = Timer(widget.inactivityDuration, _dismiss);
  }

  /// Reverses the entrance before handing back to the host. The overlay stays
  /// mounted and focused throughout, so the back key-up that follows the
  /// key-down it consumed is swallowed here rather than reaching the route.
  /// The host's own suppression window then covers the unmounted case.
  void _dismiss() {
    if (_dismissed) return;
    _dismissed = true;
    _hideTimer?.cancel();
    _slide.reverse();
  }

  /// The host is told only once the strip has left the screen, so the overlay
  /// keeps focus, and keeps eating the trailing back key-up, until then.
  void _onSlideStatus(AnimationStatus status) {
    if (status == AnimationStatus.dismissed && _dismissed && mounted) {
      widget.onDismiss();
    }
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    _resetInactivity();
    if (event.logicalKey.isBackKey) {
      if (event is KeyDownEvent) _dismiss();
      return KeyEventResult.handled;
    }
    if (event.logicalKey.isDownKey) {
      if (event is KeyDownEvent) {
        _dismissed = true;
        _hideTimer?.cancel();
        widget.onShowControls();
      }
      return KeyEventResult.handled;
    }
    // The strip only moves sideways. Left unhandled, UP falls through to the
    // host and then to directional traversal, which pulls focus off the strip
    // so LEFT, RIGHT and OK stop reaching it and only back gets out.
    if (event.logicalKey.isUpKey) return KeyEventResult.handled;
    return KeyEventResult.ignored;
  }

  GuideProgram? _currentProgram(String channelId, [DateTime? at]) {
    final now = at ?? DateTime.now();
    for (final program in _vm.unfilteredProgramsForChannel(channelId)) {
      if (!now.isBefore(program.startDate) && now.isBefore(program.endDate)) {
        return program;
      }
    }
    return null;
  }

  /// [GuideFilter] is localised here, at the UI edge, so the data layer stays
  /// language-free.
  String _filterLabel(GuideFilter filter) {
    final l10n = AppLocalizations.of(context);
    return switch (filter) {
      GuideFilter.all => l10n.all,
      GuideFilter.movies => l10n.movies,
      GuideFilter.series => l10n.series,
      GuideFilter.sports => l10n.sports,
      GuideFilter.news => l10n.news,
      GuideFilter.kids => l10n.kids,
      GuideFilter.premiere => l10n.premiere,
      GuideFilter.favorites => l10n.favorites,
    };
  }

  List<String> _categoryLabels(GuideProgram program) => [
    for (final tag in program.categoryTags) _filterLabel(tag),
  ];

  String _timeRange(GuideProgram program) =>
      '${TimeOfDay.fromDateTime(program.startDate).format(context)} - '
      '${TimeOfDay.fromDateTime(program.endDate).format(context)}';

  ChannelCarouselEntry _entry(GuideChannel channel, DateTime now) {
    final program = _currentProgram(channel.id, now);
    return ChannelCarouselEntry(
      channelId: channel.id,
      channelNumber: channel.number,
      channelName: channel.name,
      logoUrl: channel.imageTag == null
          ? null
          : _vm.imageApi.getPrimaryImageUrl(
              channel.id,
              maxHeight: 80,
              tag: channel.imageTag,
            ),
      isFavorite: channel.isFavorite,
      programTitle: program?.name,
      timeLabel: program == null ? null : _timeRange(program),
      rating: program?.officialRating,
      tags: program == null ? const [] : _categoryLabels(program),
      genre: program == null ? null : epgGenreFor(program),
      isLive: program != null,
      progress: program?.progressAt(now) ?? 0,
      hasTimer: program?.hasTimer == true,
      hasSeriesTimer: program?.hasSeriesTimer == true,
      programLoading:
          program == null &&
          _vm.loadStateFor(channel.id) != GuideChannelLoadState.loaded,
    );
  }

  /// Height the four header lines occupy. The header styles name no font, so
  /// the theme's family decides the line boxes and belongs in the key: a pixel
  /// theme lays out taller than the default one. Cached because laying out
  /// three `TextPainter`s on every debounced rebuild would cost more than the
  /// header does.
  static final Map<(TextScaler, TextStyle, TextStyle, TextStyle), double>
  _headerExtents = {};

  static double _headerExtent(BuildContext context) {
    final base = DefaultTextStyle.of(context).style;
    final scaler = MediaQuery.textScalerOf(context);
    final title = base.merge(_titleStyle);
    final meta = base.merge(_metaStyle);
    final overview = base.merge(_overviewStyle);
    return _headerExtents[(scaler, title, meta, overview)] ??=
        _headerPadding.vertical +
        _lineHeight(title, scaler) +
        _titleGap +
        _lineHeight(meta, scaler) +
        _overviewGap +
        _overviewLines * _lineHeight(overview, scaler);
  }

  static double _lineHeight(TextStyle style, TextScaler scaler) {
    final painter = TextPainter(
      text: TextSpan(text: 'Ag', style: style),
      textDirection: TextDirection.ltr,
      textScaler: scaler,
      maxLines: 1,
    )..layout();
    final height = painter.height.ceilToDouble();
    painter.dispose();
    return height;
  }

  Widget _header() {
    final channel = _headerChannel;
    final program = _headerProgram;
    if (channel == null) return const SizedBox.shrink();
    final number = program?.seasonEpisodeLabel;
    final suffix = number == null ? '' : ' ($number)';
    // Some sources repeat the program name as the episode title. Showing it
    // twice reads as a glitch.
    final episodeTitle = program?.episodeTitle;
    final episodeName =
        episodeTitle != null &&
            episodeTitle.isNotEmpty &&
            episodeTitle != program?.name
        ? ' - $episodeTitle'
        : '';
    // No panel of its own: the description and the strip read as one block
    // over the overlay scrim, which is what carries legibility here.
    return Container(
      key: const ValueKey('carousel-program-header'),
      width: double.infinity,
      padding: _headerPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${program?.name ?? channel.name}$episodeName$suffix',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: _titleStyle,
          ),
          const SizedBox(height: _titleGap),
          Text(
            [
              // Channel number and call sign are on the focused card already.
              if (program != null) _timeRange(program),
              if (program?.officialRating?.trim() case final String rating
                  when rating.isNotEmpty)
                rating,
              if (program != null) ..._categoryLabels(program),
            ].join(' · '),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: _metaStyle,
          ),
          if (program?.overview case final String overview) ...[
            const SizedBox(height: _overviewGap),
            MarqueeText(
              text: overview,
              maxLines: _overviewLines,
              style: _overviewStyle,
              pauseDurationMs: 1600,
              showDotSeparator: false,
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) => Focus(
    focusNode: _overlayFocus,
    onKeyEvent: _onKey,
    child: Align(
      alignment: Alignment.bottomCenter,
      child: SlideTransition(
        position: _offset,
        child: Container(
          // Inside the 5% a television keeps clear at its edges, which is
          // about 37 points of the canvas every panel lays out on, while
          // still dropping the overlay close to that line.
          padding: const EdgeInsets.fromLTRB(33, 33, 33, 33),
          decoration: BoxDecoration(
            // Reaches most of its darkness by the time it is behind the
            // description, which no longer carries a panel of its own.
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              stops: const [0.0, 0.28, 1.0],
              colors: [
                Colors.transparent,
                Colors.black.withValues(alpha: 0.82),
                Colors.black.withValues(alpha: 0.94),
              ],
            ),
          ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final visible = ChannelCarouselCard.layoutFor(
                constraints.maxWidth,
              ).count;
              if (_scrolling && _channels.length <= visible) {
                _scrolling = false;
                _updateHeader();
              }
              if (_visibleCards != visible) {
                _visibleCards = visible;
                _scheduleVisibleLoad();
              }
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(height: _headerExtent(context), child: _header()),
                  const SizedBox(height: 12),
                  if (_ready && _channels.isNotEmpty)
                    NotificationListener<ScrollNotification>(
                      onNotification: _onScroll,
                      child: ChannelCarousel(
                        focusNode: _carouselFocus,
                        channels: _currentEntries,
                        selectionRevision: widget.selectionRevision,
                        initialIndex: math.max(
                          0,
                          _channels.indexWhere(
                            (channel) => channel.id == _centeredId,
                          ),
                        ),
                        onChannelCentered: _centered,
                        onChannelSelected: (entry) =>
                            widget.onChannelSelected(entry.channelId),
                        onBack: _dismiss,
                        onKeyInteraction: _resetInactivity,
                      ),
                    )
                  else
                    const SizedBox(height: ChannelCarousel.stripHeight),
                ],
              );
            },
          ),
        ),
      ),
    ),
  );
}
