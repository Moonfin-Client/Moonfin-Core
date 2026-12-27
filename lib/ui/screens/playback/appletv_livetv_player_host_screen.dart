import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../../../playback/subtitle_style.dart';
import '../../../data/models/aggregated_item.dart';
import '../../../data/models/live_tv_recording_state.dart';
import '../../../data/repositories/item_mutation_repository.dart';
import '../../../data/services/user_data_sync.dart';
import '../../../data/viewmodels/live_tv_guide_view_model.dart';
import '../../../playback/apple_player_ui.dart';
import '../../../playback/live_captions.dart';
import '../../../playback/native_apple_player_backend.dart';
import '../../../playback/native_player_strings.dart';
import '../../../playback/appletv_subtitles.dart';
import '../../../playback/playback_info_sections.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../l10n/app_localizations.dart';
import '../../../util/clock_format.dart';
import '../../../util/platform_detection.dart';
import '../livetv/channel_tune_observer.dart';
import '../livetv/live_tv_guide_screen.dart';
import '../../navigation/destinations.dart';
import '../../screensaver/screensaver_controller.dart';
import '../../theme/app_theme_controller.dart';
import '../../widgets/live_tv/channel_carousel_overlay.dart';
import '../../widgets/live_tv/incomplete_recording.dart';
import '../../widgets/live_tv/live_tv_recording_dialog.dart';
import '../../widgets/playback/native_player_picture.dart';
import '../../widgets/playback/player_loading_overlay.dart';
import 'osd_buttons.dart';

class AppleTvLiveTvPlayerHostScreen extends StatefulWidget {
  final List<GuideChannel> channels;
  final int startIndex;
  final GuideFilterChoice guideFilter;

  const AppleTvLiveTvPlayerHostScreen({
    super.key,
    required this.channels,
    required this.startIndex,
    this.guideFilter = (GuideFilter.all, null),
  });

  @override
  State<AppleTvLiveTvPlayerHostScreen> createState() =>
      _AppleTvLiveTvPlayerHostScreenState();
}

class _AppleTvLiveTvPlayerHostScreenState
    extends State<AppleTvLiveTvPlayerHostScreen>
    with WidgetsBindingObserver {
  final _manager = GetIt.instance<PlaybackManager>();
  final _client = GetIt.instance<MediaServerClient>();
  final _prefs = GetIt.instance<UserPreferences>();
  String? _deviceLabel;

  StreamSubscription<void>? _exitSub;
  StreamSubscription<Map<String, dynamic>>? _actionSub;
  StreamSubscription<PlaybackBringupState>? _bringupSub;
  StreamSubscription<bool>? _screensaverPlayingSub;

  (SubtitleStyle, double, double, int)? _lastSubtitleStyle;
  late AppleTvClickpadSeekMode _clickpadSeekMode = _prefs.get(
    UserPreferences.appleTvClickpadSeekMode,
  );

  late int _currentIndex;
  bool _exiting = false;
  bool _switching = false;
  bool _inGuide = false;
  bool _recordingFlow = false;
  bool _channelIsUp = false;
  final _confirmedTuneRequest = ValueNotifier<int?>(null);

  /// Holds landscape until the viewer unlocks rotation, like the Flutter player.
  bool _orientationLocked = true;
  StreamSubscription<LiveRecoveryStatus?>? _liveRecoverySub;
  Timer? _schedulePushDebounce;

  /// The live picture while the player is suspended for the guide, which
  /// shows it in its mini player.
  final _guideTexture = ValueNotifier<int?>(null);

  int? _recordingTexture;

  // Captions the player found inside the video, which the server never lists
  // as subtitle streams. The native subtitle menu round-trips a plain index
  // int, so caption rows ride above _ccMenuIndexBase to stay clear of every
  // real server stream index.
  static const _ccMenuIndexBase = 100000;
  late final _captions = LiveCaptions(_manager);
  StreamSubscription<void>? _tracksChangedSub;

  final _playingProgram = ValueNotifier<GuideProgram?>(null);
  GuideProgram? get _currentProgram => _playingProgram.value;
  final Map<String, GuideProgram> _nowPlayingByChannel = {};
  final _logoUrlCache = <(String, String?), String>{};

  /// Holds the lineup's schedule for the header and the channel list, and
  /// refreshes it on a program boundary and once an hour.
  ChannelCarouselPrewarm? _carouselPrewarm;
  AppThemeController? _themeController;
  ScreensaverController? _screensaverController;

  NativeApplePlayerBackend? get _backend {
    try {
      return GetIt.instance<NativeApplePlayerBackend>();
    } catch (_) {
      return null;
    }
  }

  late List<GuideChannel> _syncedChannels;
  late GuideFilterChoice _guideFilter;
  GuidePlaybackSelection? _pendingGuideSelection;
  ({int requestRevision, int minimumSessionToken})? _recoverableTune;
  String? _flutterTuneFailure;

  GuideChannel get _currentChannel => _syncedChannels[_currentIndex];

  // Present the requested station without committing its lineup before Ready.
  GuideChannel get _displayChannel =>
      _pendingGuideSelection?.channel.withSyncedUserData() ?? _currentChannel;
  GuideProgram? get _displayProgram =>
      _currentProgram?.channelId == _displayChannel.id ? _currentProgram : null;

  void _adoptGuideSelection(GuidePlaybackSelection selection) {
    _syncedChannels = [
      for (final channel in selection.channels) channel.withSyncedUserData(),
    ];
    _currentIndex = selection.index;
    _guideFilter = selection.filter;
    _pendingGuideSelection = null;
    _clearTuneRecovery();
  }

  @override
  void initState() {
    super.initState();
    unawaited(playbackDeviceLabel().then((label) => _deviceLabel = label));
    try {
      _screensaverController = GetIt.instance<ScreensaverController>();
    } catch (_) {}
    _screensaverController?.setNativePlayerPresented(true);
    _adoptGuideSelection(
      GuidePlaybackSelection(
        channels: widget.channels,
        index: widget.startIndex,
        filter: widget.guideFilter,
      ),
    );
    userDataSync.addListener(_onChannelUserDataChanged);
    if (PlatformDetection.isIOS) unawaited(_applyOrientationLock());
    if (!PlatformDetection.isAppleTV) {
      // A phone or a Mac only keeps its screen on while playback is marked
      // active. The television follows the playing stream itself and lets its
      // screensaver run while paused.
      _screensaverPlayingSub = _manager.state.playingStream.listen(
        (playing) => _screensaverController?.setPlaybackActive(playing),
      );
    }
    _exitSub = _backend?.userExitStream.listen((_) => _handleExit());
    _actionSub = _backend?.uiActionStream.listen(_handleUiAction);
    _tracksChangedSub = _backend?.tracksChangedStream.listen(
      (_) => _onPlayerTracksChanged(),
    );
    _bringupSub = _manager.bringupStateStream.listen((state) {
      if (!mounted || _exiting) return;
      final recovered =
          state.phase == PlaybackBringupPhase.ready &&
          _finishRecoveredTune();
      if (!recovered) _pushMetadata();
      if (state.phase == PlaybackBringupPhase.ready) {
        _pushSubtitleStyle(force: true);
        _backend?.reportVolumeTo(_manager);
      }
      // A failure once the channel is playing means the manager's recovery
      // couldn't save the stream. The tune never sees it.
      if (state.phase == PlaybackBringupPhase.failed &&
          identical(state, _manager.bringupState) &&
          _channelIsUp &&
          !_exiting) {
        final session = state.sessionToken;
        if (session != null && _ownsConfirmedTuneRequest(state)) {
          _recoverableTune = (
            requestRevision: _manager.playbackRequestRevision,
            minimumSessionToken: session,
          );
        }
        _channelIsUp = false;
        _showChannelFailed(_currentChannel.name);
      }
    });
    _liveRecoverySub = _manager.liveRecoveryStatusStream.listen((status) {
      if (!mounted) return;
      unawaited(
        _backend?.setReconnecting(
              status == null
                  ? null
                  : AppLocalizations.of(
                      context,
                    ).liveReconnecting(status.attempt, status.maxAttempts),
            ) ??
            Future<void>.value(),
      );
    });
    _prefs.addListener(_onPrefsChanged);
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _pushSubtitleStyle();
      _pushThemeConfig();
      _pushPromptStrings();
      _playCurrentChannel();
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState lifecycleState) {
    if (lifecycleState == AppLifecycleState.resumed) {
      unawaited(_carouselPrewarm?.onAppResumed());
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    AppThemeController? controller;
    try {
      controller = AppThemeScope.of(context);
    } catch (_) {
      controller = null;
    }
    if (!identical(controller, _themeController)) {
      _themeController?.removeListener(_onThemeChanged);
      _themeController = controller;
      _themeController?.addListener(_onThemeChanged);
    }
  }

  void _onThemeChanged() => _pushThemeConfig();

  void _pushPromptStrings() {
    if (!mounted) return;
    unawaited(
      _backend?.setPromptStrings(
        nativePlayerStrings(AppLocalizations.of(context)),
      ),
    );
  }

  void _pushThemeConfig() {
    final backend = _backend;
    if (backend == null) return;
    unawaited(
      backend.setThemeConfig(
        isGlass: AppColorScheme.isGlass,
        accentARGB: AppColorScheme.accent.toARGB32(),
        surfaceARGB: AppColorScheme.surface.toARGB32(),
        surfaceVariantARGB: AppColorScheme.surfaceVariant.toARGB32(),
        onSurfaceARGB: AppColorScheme.onSurface.toARGB32(),
        rangeProgressARGB: AppColorScheme.rangeProgress.toARGB32(),
        rangeTrackARGB: AppColorScheme.rangeTrack.toARGB32(),
      ),
    );
  }

  @override
  void didUpdateWidget(covariant AppleTvLiveTvPlayerHostScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.channels, widget.channels) ||
        oldWidget.guideFilter != widget.guideFilter) {
      final index = widget.channels.indexWhere(
        (channel) => channel.id == _currentChannel.id,
      );
      _adoptGuideSelection(
        GuidePlaybackSelection(
          channels: widget.channels,
          index: index < 0 ? widget.startIndex : index,
          filter: widget.guideFilter,
        ),
      );
    }
  }

  @override
  void dispose() {
    userDataSync.removeListener(_onChannelUserDataChanged);
    _exitSub?.cancel();
    _actionSub?.cancel();
    _bringupSub?.cancel();
    _tracksChangedSub?.cancel();
    _captions.dispose();
    _screensaverPlayingSub?.cancel();
    _liveRecoverySub?.cancel();
    _schedulePushDebounce?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    _carouselPrewarm?.dispose();
    _screensaverController?.setNativePlayerPresented(false);
    _themeController?.removeListener(_onThemeChanged);
    _prefs.removeListener(_onPrefsChanged);
    _confirmedTuneRequest.dispose();
    _playingProgram.dispose();
    _guideTexture.dispose();
    if (!PlatformDetection.isAppleTV) {
      _screensaverController?.setPlaybackActive(false);
    }
    if (PlatformDetection.isIOS) {
      unawaited(SystemChrome.setPreferredOrientations([]));
    }
    unawaited(_backend?.dismissPlayer() ?? Future<void>.value());
    try {
      GetIt.instance<PlaybackManager>().stop(userInitiated: true);
    } catch (_) {}
    super.dispose();
  }

  void _onPrefsChanged() {
    final previous = _lastSubtitleStyle;
    _pushSubtitleStyle();
    final mode = _prefs.get(UserPreferences.appleTvClickpadSeekMode);
    final modeChanged = mode != _clickpadSeekMode;
    _clickpadSeekMode = mode;
    if (previous != _lastSubtitleStyle || modeChanged) _pushMetadata();
  }

  /// [force] pushes even when nothing changed, for a new stream or backend.
  void _pushSubtitleStyle({bool force = false}) {
    final backend = _backend;
    if (backend == null) return;
    try {
      final style = SubtitleStyle.forResolution(
        _prefs,
        _manager.currentResolution,
      );
      final appearance = (
        style,
        _prefs.get(UserPreferences.secondarySubtitleSizeAdjustment),
        _prefs.get(UserPreferences.secondarySubtitleOffsetPosition),
        _prefs.get(UserPreferences.secondarySubtitleTextColor),
      );
      final previous = _lastSubtitleStyle;
      if (!force && appearance == previous) return;
      _lastSubtitleStyle = appearance;
      if (!force && style == previous?.$1) return;
      backend.configureSubtitleStyle(
        textColor: style.textColor,
        backgroundColor: style.backgroundColor,
        strokeColor: style.strokeColor,
        fontSize: style.fontSize,
        fontWeight: style.fontWeight,
        verticalOffset: style.verticalOffset,
        strokeScale: style.strokeScale,
        shadowColor: style.shadowColor,
        shadowOffset: style.shadowOffset,
        shadowBlur: style.shadowBlur,
        fontFamily: style.fontFamily,
      );
    } catch (_) {}
  }

  Future<void> _playCurrentChannel() async {
    _clearTuneRecovery();
    _captions.onNewStream();
    // Until the new channel is up, a failure belongs to the tune below.
    _channelIsUp = false;
    final selection = _pendingGuideSelection;
    final channel = selection?.channel ?? _currentChannel;
    if (selection == null) {
      unawaited(_prefs.set(UserPreferences.liveTvLastChannelId, channel.id));
    }
    final item = AggregatedItem(
      id: channel.id,
      serverId: _client.baseUrl,
      rawData: channel.rawData,
    );
    final allowDirect = _prefs.get(UserPreferences.liveTvDirectPlayEnabled);
    final previousRequest = _manager.playbackRequestRevision;
    final previousSession = _manager.playbackSessionToken;
    int? minimumSession;
    int? requestRevision;
    final terminalState = await observeChannelTune(
      channelId: channel.id,
      states: _manager.bringupStateStream,
      timeout: channelTuneTimeout,
      onTimeout: (token) => minimumSession = token ?? (previousSession + 1),
      start: () {
        final playback = _manager.playItems(
          [item],
          subtitleStreamIndex: _captions.picked ? -1 : null,
          subtitleSelectionExplicit: _captions.picked,
          enableDirectPlay: allowDirect,
          // The remux keeps the live window a raw transport stream lacks.
          enableDirectStream: true,
          // A failed direct-play can recover through a server transcode.
          enableTranscoding: true,
        );
        requestRevision = _manager.playbackRequestRevision;
        return playback;
      },
    );
    if (!mounted ||
        _exiting ||
        (requestRevision != null && requestRevision != _manager.playbackRequestRevision) ||
        selection != _pendingGuideSelection ||
        (selection == null && _currentChannel.id != channel.id)) {
      return;
    }
    final latest = _manager.bringupState;
    final readySession = latest.sessionToken;
    final observedSession = terminalState?.sessionToken;
    // A startup fallback can open a newer session within this same request.
    final isReady =
        observedSession != null &&
        readySession != null &&
        readySession == _manager.playbackSessionToken &&
        latest.phase == PlaybackBringupPhase.ready &&
        latest.itemId == channel.id &&
        readySession >= observedSession &&
        requestRevision != previousRequest &&
        requestRevision == _manager.playbackRequestRevision;
    if (!isReady) {
      // A resolver can publish failure and throw before the observer returns it.
      final failedSession = latest.phase == PlaybackBringupPhase.failed &&
              latest.itemId == channel.id &&
              readySession == _manager.playbackSessionToken &&
              readySession != null &&
              readySession > previousSession
          ? readySession
          : null;
      final session = minimumSession ?? observedSession ?? failedSession;
      final request = requestRevision;
      // Changing quality can reopen a failed tune under the same request.
      if (session != null &&
          request != null &&
          request != previousRequest &&
          request == _manager.playbackRequestRevision) {
        _recoverableTune = (
          requestRevision: request,
          minimumSessionToken: session,
        );
        if (_finishRecoveredTune()) return;
      }
      if (selection != null) _pushMetadata();
      _showChannelFailed(channel.name, timedOut: minimumSession != null && _recoverableTune != null);
      return;
    }
    _finishChannelTune(selection);
  }

  bool _matchesRecoverableTune(PlaybackBringupState state) {
    final tune = _recoverableTune;
    final channelId = (_pendingGuideSelection?.channel ?? _currentChannel).id;
    final session = state.sessionToken;
    return tune != null &&
        state.itemId == channelId &&
        session != null &&
        session == _manager.playbackSessionToken &&
        session >= tune.minimumSessionToken &&
        tune.requestRevision == _manager.playbackRequestRevision;
  }

  bool _finishRecoveredTune() {
    final latest = _manager.bringupState;
    if (latest.phase != PlaybackBringupPhase.ready ||
        !_matchesRecoverableTune(latest)) {
      return false;
    }
    _finishChannelTune(_pendingGuideSelection);
    return true;
  }

  void _finishChannelTune(GuidePlaybackSelection? selection) {
    _channelIsUp = true;
    if (selection != null) {
      _adoptGuideSelection(selection);
      unawaited(
        _prefs.set(UserPreferences.liveTvLastChannelId, selection.channel.id),
      );
      _readSchedule();
    } else {
      _clearTuneRecovery();
    }
    _confirmedTuneRequest.value = _manager.playbackRequestRevision;
    _pushMetadata();
    _warmSchedule();
  }

  void _clearTuneRecovery() {
    _recoverableTune = null;
    if (_flutterTuneFailure != null) {
      setState(() => _flutterTuneFailure = null);
    }
  }

  /// The Flutter player's failure card, as an alert over the native player
  /// with the same Retry. Before the player is up, there's only Flutter to
  /// show it on.
  void _showChannelFailed(String channelName, {bool timedOut = false}) {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    final message = l10n.failedToPlayChannel(channelName);
    final backend = _backend;
    if (backend != null && backend.isPlayerOnScreen) {
      unawaited(
        backend.showMessage(
          message,
          actionLabel: l10n.retry,
          closeLabel: l10n.close,
        ),
      );
      return;
    }
    if (timedOut) {
      setState(() => _flutterTuneFailure = message);
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        action: SnackBarAction(
          label: l10n.retry,
          onPressed: () => unawaited(_retryCurrentChannel()),
        ),
      ),
    );
  }

  Future<void> _retryCurrentChannel() async {
    if (_switching || _exiting || _channelIsUp) return;
    _switching = true;
    try {
      await _playCurrentChannel();
    } finally {
      _switching = false;
    }
  }

  Future<void> _switchChannel(
    String channelId, {
    GuidePlaybackSelection? selection,
  }) async {
    if (_switching || _exiting) return;
    final index =
        selection?.index ?? _syncedChannels.indexWhere((c) => c.id == channelId);
    final sameChannel = channelId == _currentChannel.id;
    if (index < 0 ||
        (selection == null && sameChannel && _pendingGuideSelection == null)) {
      return;
    }

    final state = _manager.bringupState;
    final keepPlaying =
        sameChannel &&
        state.phase == PlaybackBringupPhase.ready &&
        _ownsCurrentChannel(state);
    _switching = true;
    try {
      _pendingGuideSelection = selection;
      if (selection != null && !keepPlaying) {
        await _playCurrentChannel();
        return;
      }
      if (selection == null) {
        _currentIndex = index;
      } else {
        _adoptGuideSelection(selection);
      }
      _readSchedule();
      _pushMetadata();
      if (keepPlaying) {
        _warmSchedule();
      } else {
        await _playCurrentChannel();
      }
    } finally {
      _switching = false;
    }
  }

  /// Opens the guide with the channel still playing in its mini player, the
  /// way the Flutter player shrinks its video into that box. The player steps
  /// off screen and hands its picture over, so nothing is tuned again and
  /// closing the guide puts the same stream back.
  Future<void> _enterGuideMode() async {
    final backend = _backend;
    if (backend == null || _inGuide || _switching || _exiting) return;
    _inGuide = true;
    _guideTexture.value = await backend.suspendPlayer();
    if (!mounted) {
      _inGuide = false;
      return;
    }

    GuidePlaybackSelection? selection;
    try {
      selection = await Navigator.of(context).push<GuidePlaybackSelection>(
        MaterialPageRoute(
          builder: (_) => ListenableBuilder(
            listenable: Listenable.merge([_confirmedTuneRequest, _playingProgram]),
            builder: (_, _) => LiveTvGuideScreen(
              miniPlayerMode: true,
              currentChannel: _currentChannel,
              currentProgram: _currentProgram,
              initialFilter: _guideFilter,
              appleTvTextureId: _guideTexture,
            ),
          ),
        ),
      );
    } finally {
      _guideTexture.value = null;
      _inGuide = false;
    }

    if (!mounted || _exiting) return;
    await backend.resumePlayer();
    if (mounted && selection != null) {
      await _switchChannel(selection.channel.id, selection: selection);
    }
  }

  /// The recording dialogs are the Flutter player's own, so the native player
  /// steps aside for them with the channel still playing behind.
  Future<void> _showRecordingDialog() async {
    final backend = _backend;
    final program = _currentProgram;
    if (backend == null ||
        program == null ||
        !canRecordAiring(program) ||
        _recordingFlow ||
        _inGuide ||
        _switching ||
        _exiting) {
      return;
    }
    final l10n = AppLocalizations.of(context);
    _recordingFlow = true;
    final texture = await backend.suspendPlayer();
    String? message;
    try {
      if (!mounted) return;
      setState(() => _recordingTexture = texture);
      final timers = await _client.liveTvApi.getTimers();
      if (!mounted) return;
      message = await runLiveTvRecordingFlow(
        context: context,
        liveTvApi: _client.liveTvApi,
        program: program,
        recording: LiveTvRecordingState.fromProgram(
          program.rawData,
          (timers['Items'] as List?) ?? const [],
        ),
        programTime:
            '${_clock(program.startDate)} – ${_clock(program.endDate)}',
        channel: recordPromptChannel(
          _currentChannel.number,
          _currentChannel.name,
        ),
        use24HourClock: _prefs.get(UserPreferences.use24HourClock),
        stillOnProgram: () =>
            mounted && !_exiting && _currentProgram?.id == program.id,
      );
    } catch (_) {
      message = l10n.failedToLoadRecordings;
    } finally {
      _recordingFlow = false;
      if (mounted && !_exiting) {
        setState(() => _recordingTexture = null);
        await backend.resumePlayer();
        if (message != null) {
          unawaited(backend.showMessage(message, closeLabel: l10n.close));
        }
      }
    }
  }

  String _clock(DateTime time) => formatClockTime(
    time,
    use24Hour: _prefs.get(UserPreferences.use24HourClock),
  );

  // The native player on iOS sits over this route, and iOS asks the Flutter
  // view which way it may turn, so the lock has to be set here as well.
  Future<void> _applyOrientationLock() => SystemChrome.setPreferredOrientations(
    _orientationLocked
        ? const [
            DeviceOrientation.landscapeLeft,
            DeviceOrientation.landscapeRight,
          ]
        : const [],
  );

  void _warmSchedule() {
    if (_syncedChannels.isEmpty) return;
    var prewarm = _carouselPrewarm;
    if (prewarm == null) {
      prewarm = ChannelCarouselPrewarm(_client);
      prewarm.viewModel.addListener(_onScheduleChanged);
      _carouselPrewarm = prewarm;
    }
    prewarm.tuned(_syncedChannels, _currentChannel.id);
  }

  /// The schedule notifies several times a second while artwork loads, and
  /// each push sends the whole lineup, so a burst becomes one push.
  void _onScheduleChanged() {
    _schedulePushDebounce?.cancel();
    _schedulePushDebounce = Timer(const Duration(milliseconds: 500), () {
      if (!mounted) return;
      _readSchedule();
      _pushMetadata();
    });
  }

  /// Reads what is airing now out of the loaded schedule. Nothing is fetched
  /// here, so a boundary the schedule already covers costs nothing.
  void _readSchedule() {
    final viewModel = _carouselPrewarm?.viewModel;
    if (viewModel == null) return;
    final currentId = _currentChannel.id;
    for (final channel in _syncedChannels) {
      final program = viewModel.nowNextForChannel(channel.id).now;
      if (program != null) _nowPlayingByChannel[channel.id] = program;
      if (channel.id == currentId) _playingProgram.value = program;
    }
  }

  String _channelLogoUrl(GuideChannel channel) => _logoUrlCache.putIfAbsent(
    (channel.id, channel.imageTag),
    () => _buildLogoUrl(channel),
  );

  String _buildLogoUrl(GuideChannel channel) {
    final tag = channel.imageTag;
    if (tag == null || tag.isEmpty) return '';
    try {
      return _client.imageApi.getPrimaryImageUrl(
        channel.id,
        maxHeight: 160,
        tag: tag,
      );
    } catch (_) {
      return '';
    }
  }

  /// One carousel card per channel, fully resolved. The native strip does no
  /// fetching and no formatting, so every label is built here where the
  /// localizations are.
  List<Map<String, dynamic>> _channelListPayload() {
    final viewModel = _carouselPrewarm?.viewModel;
    final currentId = _currentChannel.id;
    final l10n = AppLocalizations.of(context);
    final now = DateTime.now();
    return [
      for (final channel in _syncedChannels)
        {
          'id': channel.id,
          'number': channel.number ?? '',
          'name': channel.name,
          'logoUrl': _channelLogoUrl(channel),
          'isFavorite': channel.isFavorite,
          'selected': channel.id == currentId,
          ..._programPayload(
            _nowPlayingByChannel[channel.id],
            viewModel?.loadStateFor(channel.id) == GuideChannelLoadState.loaded,
            l10n,
            now,
          ),
        },
    ];
  }

  Map<String, dynamic> _programPayload(
    GuideProgram? program,
    bool scheduleLoaded,
    AppLocalizations l10n,
    DateTime now,
  ) {
    if (program == null) {
      return {
        'programName': '',
        'episodeTitle': '',
        'overview': '',
        'seasonEpisode': '',
        'timeLabel': '',
        'rating': '',
        'tags': const <String>[],
        'genre': '',
        'isLive': false,
        'progress': 0.0,
        'hasTimer': false,
        'programLoading': !scheduleLoaded,
      };
    }
    final seasonEpisode = program.seasonEpisodeLabel;
    return {
      'programName': program.name,
      'episodeTitle': program.episodeTitle ?? '',
      'overview': program.overview ?? '',
      'seasonEpisode': seasonEpisode == null ? '' : ' ($seasonEpisode)',
      'timeLabel': _timeRange(program),
      'rating': program.officialRating ?? '',
      'tags': _categoryLabels(program, l10n),
      'genre': _genreKey(program),
      'isLive': true,
      'progress': program.progressAt(now),
      'hasTimer': program.hasTimer,
      'hasSeriesTimer': program.hasSeriesTimer,
      'programLoading': false,
    };
  }

  String _timeRange(GuideProgram program) =>
      '${TimeOfDay.fromDateTime(program.startDate).format(context)} - '
      '${TimeOfDay.fromDateTime(program.endDate).format(context)}';

  /// The card tints itself from this, so the five genres the guide cells use
  /// are named rather than sent as colors.
  String _genreKey(GuideProgram program) {
    if (program.isMovie) return 'movie';
    if (program.isSports) return 'sports';
    if (program.isNews) return 'news';
    if (program.isKids) return 'kids';
    if (program.isSeries) return 'series';
    return 'none';
  }

  List<String> _categoryLabels(GuideProgram program, AppLocalizations l10n) {
    return [
      for (final tag in program.categoryTags)
        switch (tag) {
          GuideFilter.all => l10n.all,
          GuideFilter.movies => l10n.movies,
          GuideFilter.series => l10n.series,
          GuideFilter.sports => l10n.sports,
          GuideFilter.news => l10n.news,
          GuideFilter.kids => l10n.kids,
          GuideFilter.premiere => l10n.premiere,
          GuideFilter.favorites => l10n.favorites,
        },
    ];
  }

  Map<String, dynamic>? _liveProgramPayload() {
    final program = _displayProgram;
    if (program == null) return null;
    return {
      'name': program.name,
      'startMs': program.startDate.millisecondsSinceEpoch,
      'endMs': program.endDate.millisecondsSinceEpoch,
      'hasTimer': program.hasTimer,
      'hasSeriesTimer': program.hasSeriesTimer,
      'episodeLine': program.episodeLine,
    };
  }

  /// What the record button shows, present while the airing on now can be
  /// recorded. Since it's on now, a timer of its own means it's recording.
  Map<String, dynamic>? _liveRecordPayload() {
    final program = _displayProgram;
    if (program == null || !canRecordAiring(program)) return null;
    return {'series': program.hasSeriesTimer, 'timer': program.hasTimer};
  }

  List<Map<String, dynamic>> _streamStatsPayload() {
    final resolution = _manager.currentResolution;
    final streams = resolution?.mediaStreams ?? const <Map<String, dynamic>>[];

    Map<String, dynamic>? pickStream(String type, int? preferredIndex) {
      if (preferredIndex != null && preferredIndex >= 0) {
        final preferred = streams
            .where((s) => s['Type'] == type)
            .firstWhere(
              (s) => s['Index'] == preferredIndex,
              orElse: () => const <String, dynamic>{},
            );
        if (preferred.isNotEmpty) return preferred;
      }
      return streams
              .where((s) => s['Type'] == type && s['IsDefault'] == true)
              .firstOrNull ??
          streams.where((s) => s['Type'] == type).firstOrNull;
    }

    final videoStream = streams.where((s) => s['Type'] == 'Video').firstOrNull;
    final audioStream = pickStream('Audio', _manager.audioStreamIndex);
    final subtitleStream = _manager.subtitleStreamIndex == -1
        ? null
        : pickStream('Subtitle', _manager.subtitleStreamIndex);

    final audioCodec = ((audioStream?['Codec'] as String?) ?? '')
        .trim()
        .toUpperCase();
    final audioChannels = _formatChannels(audioStream?['Channels'] as int?);
    final audioLabel = audioStream == null
        ? 'Unknown'
        : (audioChannels.isEmpty ? audioCodec : '$audioCodec $audioChannels')
              .trim();

    final bitrate = videoStream?['BitRate'] as int?;
    final bitrateLabel = (bitrate == null || bitrate <= 0)
        ? 'Unknown'
        : '${(bitrate / 1000000).toStringAsFixed(1)} Mbps';

    final subtitleLabel = subtitleStream == null
        ? 'Off'
        : ((subtitleStream['DisplayTitle'] as String?)?.trim().isNotEmpty ==
                  true
              ? (subtitleStream['DisplayTitle'] as String).trim()
              : (subtitleStream['Language'] as String?)?.trim() ?? 'On');

    return [
      {'label': 'Audio', 'value': audioLabel},
      {'label': 'Bitrate', 'value': bitrateLabel},
      {'label': 'Subtitles', 'value': subtitleLabel},
    ];
  }

  String _formatChannels(int? channels) {
    return switch (channels) {
      null => '',
      8 => '7.1',
      6 => '5.1',
      2 => 'Stereo',
      1 => 'Mono',
      _ => '${channels}ch',
    };
  }

  List<Map<String, dynamic>> _liveStreamInfoSections() {
    final resolution = _manager.currentResolution;
    final channel = _displayChannel;
    return buildPlaybackInfoSections(
      l10n: AppLocalizations.of(context),
      resolution: resolution,
      mediaStreams: resolution?.mediaStreams ?? const <Map<String, dynamic>>[],
      audioStreamIndex: _manager.audioStreamIndex,
      // A caption track isn't a server stream, so it gets no Subtitles section.
      subtitleStreamIndex: _captions.activeId == null
          ? _manager.subtitleStreamIndex
          : -1,
      transcodeForced: transcodeForcedBySettings(_manager),
      qualityLimitMbps: userQualityLimitMbps(
        _manager.maxBitrateOverrideMbps,
        _prefs.get(UserPreferences.maxBitrate),
      ),
      channel: channel.number == null
          ? channel.name
          : '${channel.number} ${channel.name}',
      program: _displayProgram?.name,
      player: 'AetherEngine',
      device: _deviceLabel,
      audioRoute: playbackAudioRoute(resolution?.mediaSourceId),
    );
  }

  void _pushMetadata() {
    final backend = _backend;
    if (backend == null || !mounted) return;
    final channel = _displayChannel;

    final audioStreams =
        (_manager.currentResolution?.mediaStreams ??
                const <Map<String, dynamic>>[])
            .where((s) => s['Type'] == 'Audio')
            .toList();
    final subtitleStreams =
        (_manager.currentResolution?.mediaStreams ??
                const <Map<String, dynamic>>[])
            .where((s) => s['Type'] == 'Subtitle')
            .toList();

    backend.setUiMetadata(
      topTitle: channel.name,
      topSubtitle: _displayProgram?.name ?? '',
      chapters: const [],
      hasPrevious: false,
      hasNext: false,
      skipForwardMs: _prefs.get(UserPreferences.skipForwardLength),
      skipBackMs: _prefs.get(UserPreferences.skipBackLength),
      clickpadSeekMode: _clickpadSeekMode,
      audioTracks: _trackOptions(audioStreams, _manager.audioStreamIndex),
      subtitleTracks: [
        ..._trackOptions(
          subtitleStreams,
          // A caption choice turns the server-stream selection off, so its
          // row must not stay marked as the active one.
          _captions.activeId == null ? _manager.subtitleStreamIndex : null,
        ),
        ..._captionTrackOptions(),
      ],
      subtitleControls: appleTvSubtitleMetadata(
        manager: _manager,
        prefs: _prefs,
        l10n: AppLocalizations.of(context),
        // Live TV uses a single subtitle menu, so skip the Primary/Secondary chooser.
        tracks: const [],
      ),
      streamInfoSections: _liveStreamInfoSections(),
      streamInfoTitle: AppLocalizations.of(context).playbackInformation,
      streamInfoDroppedFramesLabel: AppLocalizations.of(
        context,
      ).playbackInfoDroppedFrames,
      selectedBitrateMbps: _manager.maxBitrateOverrideMbps ?? -1,
      isLive: true,
      liveProgram: _liveProgramPayload(),
      liveRecord: _liveRecordPayload(),
      orientationLocked: PlatformDetection.isIOS ? _orientationLocked : null,
      liveChannelNumber: channel.number ?? '',
      canFavorite: true,
      isFavorite: channel.isFavorite,
      channelList: _channelListPayload(),
      streamStats: _streamStatsPayload(),
      osdButtons: visibleOsdButtonIds(_prefs),
      transportDocked: nativeTransportDocked(_prefs),
      shortcuts: nativePlayerShortcuts(AppLocalizations.of(context)),
    );
  }

  List<Map<String, dynamic>> _trackOptions(
    List<Map<String, dynamic>> streams,
    int? selectedIndex,
  ) {
    final options = <Map<String, dynamic>>[];
    for (final s in streams) {
      final index = (s['Index'] as int?) ?? -1;
      final label =
          s['DisplayTitle'] as String? ??
          s['Title'] as String? ??
          s['Language'] as String? ??
          'Track';
      final codec = (s['Codec'] as String?)?.toUpperCase() ?? '';
      options.add({
        'index': index,
        'label': label,
        'subtitle': codec,
        'selected': index == selectedIndex,
      });
    }
    return options;
  }

  /// Caption rows follow the server streams in the native menu, carrying a
  /// sentinel index the selection handler maps back to the backend's own
  /// caption id.
  List<Map<String, dynamic>> _captionTrackOptions() {
    final l10n = AppLocalizations.of(context);
    return [
      for (final track in _captions.tracks)
        {
          'index': _ccMenuIndexBase + track.id,
          'label': track.label,
          'subtitle': track.language ?? l10n.embedded,
          'selected': track.id == _captions.activeId,
        },
    ];
  }

  void _onPlayerTracksChanged() {
    if (!mounted) return;
    _captions.onTracksChanged();
    _pushMetadata();
  }

  void _handleUiAction(Map<String, dynamic> action) {
    final subtitleAction = handleAppleTvSubtitleAction(
      action,
      _manager,
      _prefs,
    );
    if (subtitleAction != null) {
      unawaited(subtitleAction.then((_) {
        if (mounted) _pushMetadata();
      }));
      return;
    }
    switch (action['event']?.toString()) {
      case 'play':
        unawaited(_manager.resume());
      case 'pause':
        unawaited(_manager.pause());
      case 'openGuide':
        unawaited(_enterGuideMode());
        return;
      case 'guideButton':
        _onGuideButton();
        return;
      case 'record':
        unawaited(_showRecordingDialog());
        return;
      case 'toggleFavorite':
        unawaited(_toggleChannelFavorite());
        return;
      case 'messageAction':
        unawaited(_retryCurrentChannel());
        return;
      case 'volumeChanged':
        _backend?.reportVolumeTo(_manager);
        return;
      case 'toggleOrientation':
        _orientationLocked = !_orientationLocked;
        unawaited(_applyOrientationLock());
      case 'setBitrate':
        final mbps = (action['mbps'] as num?)?.toInt();
        unawaited(
          _manager.changeBitrate(mbps == null || mbps < 0 ? null : mbps),
        );
      case 'selectChannel':
        final id = action['channelId']?.toString();
        if (id != null && id.isNotEmpty) {
          unawaited(_switchChannel(id));
        }
      case 'selectAudio':
        final index = (action['index'] as num?)?.toInt();
        if (index != null) {
          unawaited(_manager.changeAudioTrack(index));
        }
      case 'selectSubtitle':
        final index = (action['index'] as num?)?.toInt();
        if (index == null) break;
        if (index >= _ccMenuIndexBase) {
          unawaited(_captions.pick(index - _ccMenuIndexBase));
        } else if (index < 0) {
          unawaited(_captions.pick(null));
          unawaited(_manager.disableSubtitles());
        } else {
          _captions.release();
          unawaited(_manager.changeSubtitleTrack(index));
        }
    }
    Future<void>.delayed(const Duration(milliseconds: 300), _pushMetadata);
  }

  void _onChannelUserDataChanged() {
    if (!mounted) return;
    final updated = GuideChannel.withSyncedUserDataAll(_syncedChannels);
    if (updated == null) {
      if (_pendingGuideSelection != null) _pushMetadata();
      return;
    }
    if (_guideFilter.$2 == null &&
        _carouselPrewarm?.viewModel.sortBy == ChannelSortBy.favoritesFirst) {
      final currentId = _currentChannel.id;
      updated.sort(
        LiveTvGuideViewModel.comparatorFor(ChannelSortBy.favoritesFirst),
      );
      _currentIndex = updated.indexWhere((c) => c.id == currentId);
    }
    _syncedChannels = updated;
    _pushMetadata();
  }

  /// setFavorite flips the synced flag at once, and the user data listener
  /// pushes the new heart. A failed request flips it back the same way.
  Future<void> _toggleChannelFavorite() async {
    final channel = _displayChannel;
    try {
      await ItemMutationRepository(
        _client,
      ).setFavorite(channel.id, isFavorite: !channel.isFavorite);
    } catch (_) {
      final backend = _backend;
      if (!mounted || backend == null) return;
      final l10n = AppLocalizations.of(context);
      unawaited(
        backend.showMessage(
          l10n.failedToUpdateFavoriteChannel,
          closeLabel: l10n.close,
        ),
      );
    }
  }

  /// The remote's Guide button closes the player's own guide, or else leaves
  /// the player for the full guide.
  void _onGuideButton() {
    if (!mounted || _exiting || _recordingFlow || _switching) return;
    final navigator = Navigator.of(context);
    if (_inGuide) {
      final hostRoute = ModalRoute.of(context);
      navigator.popUntil((route) => route == hostRoute);
      return;
    }
    final confirmedPlayback = _confirmedPlaybackOnExit;
    _exiting = true;
    unawaited(_backend?.dismissPlayer() ?? Future<void>.value());
    final router = GoRouter.of(context);
    final matches = router.routerDelegate.currentConfiguration.matches;
    final below = matches.length < 2
        ? null
        : matches[matches.length - 2].matchedLocation;
    navigator.pop<GuidePlaybackResult>(confirmedPlayback);
    // A player opened from the guide is already back there once it closes.
    if (below != Destinations.liveTvGuide) {
      unawaited(router.push(Destinations.liveTvGuide));
    }
  }

  bool _ownsConfirmedTuneRequest(PlaybackBringupState state) =>
      _channelIsUp &&
      _confirmedTuneRequest.value == _manager.playbackRequestRevision &&
      state.itemId == _currentChannel.id;

  bool _ownsCurrentChannel(PlaybackBringupState state) =>
      _ownsConfirmedTuneRequest(state) &&
      state.sessionToken != null &&
      state.sessionToken == _manager.playbackSessionToken;

  GuidePlaybackResult? get _confirmedPlaybackOnExit {
    final state = _manager.bringupState;
    return state.phase != PlaybackBringupPhase.failed &&
            _ownsConfirmedTuneRequest(state)
        ? (channelId: _currentChannel.id, filter: _guideFilter)
        : null;
  }

  void _handleExit() {
    if (_exiting || _inGuide || !mounted) return;
    final confirmedPlayback = _confirmedPlaybackOnExit;
    _exiting = true;
    unawaited(_backend?.dismissPlayer() ?? Future<void>.value());
    if (context.canPop()) {
      context.pop<GuidePlaybackResult>(confirmedPlayback);
    }
  }

  @override
  Widget build(BuildContext context) {
    final texture = _recordingTexture;
    final failure = _flutterTuneFailure;
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: Colors.black,
      bottomNavigationBar: failure == null
          ? null
          : SafeArea(
              top: false,
              child: MaterialBanner(
                content: Text(failure),
                actions: [
                  TextButton(
                    onPressed: _handleExit,
                    child: Text(l10n.close),
                  ),
                  TextButton(
                    autofocus: true,
                    onPressed: _retryCurrentChannel,
                    child: Text(l10n.retry),
                  ),
                ],
              ),
            ),
      body: texture != null
          ? NativePlayerPicture(texture)
          : PlatformDetection.isAppleTV
          ? const SizedBox.expand()
          : StreamBuilder(
              stream: _manager.bringupStateStream,
              builder: (_, _) => NativePlayerLoadingOverlay(
                preparing: _manager.bringupState.phase.isInProgress,
                awaitingPicture: _backend?.awaitingPicture,
              ),
            ),
    );
  }
}
