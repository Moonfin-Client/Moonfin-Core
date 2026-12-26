import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:path_provider/path_provider.dart';
import 'package:playback_core/playback_core.dart';

import '../preference/preference_constants.dart';
import '../preference/user_preferences.dart';
import '../util/auto_hdr_switcher.dart';
import '../util/disk_free_space.dart';
import '../util/platform_detection.dart';
import '../util/trace.dart';
import 'buffer_ahead.dart';
import 'device_profile_builder.dart';
import 'hdr_output_controller.dart';
import 'known_defects.dart';
import 'letterbox_croppers.dart';
import 'mpv_client_certificate.dart';
import 'mpv_letterbox_crop.dart';
import 'mpv_pgs_crop.dart';
import 'mpv_player_registry.dart';
import 'mpv_frame_sample.dart';
import 'mpv_frame_sampler.dart';
import 'pending_subtitle_choice.dart';
import 'secondary_subtitle_position.dart';
import 'server_transcode_capabilities.dart';
import 'subtitle_fonts.dart';

class _ParsedMpvConfCacheEntry {
  final DateTime modified;
  final int length;
  final List<(String, String)> entries;

  const _ParsedMpvConfCacheEntry({
    required this.modified,
    required this.length,
    required this.entries,
  });
}

class _MediaKitDeviceProfileCapabilities {
  const _MediaKitDeviceProfileCapabilities({
    required this.supportsAvc,
    required this.supportsAvcHigh10,
    required this.avcMainLevel,
    required this.avcHigh10Level,
    required this.supportsHevc,
    required this.supportsHevcMain10,
    required this.hevcMainLevel,
    required this.supportsHevcDolbyVision,
    required this.supportsHevcDolbyVisionEl,
    required this.supportsHevcHdr10,
    required this.supportsHevcHdr10Plus,
    required this.supportsAv1,
    required this.supportsAv1Main10,
    required this.supportsAv1DolbyVision,
    required this.supportsAv1Hdr10,
    required this.supportsAv1Hdr10Plus,
    required this.supportsVc1,
    required this.maxResolutionAvcWidth,
    required this.maxResolutionAvcHeight,
    required this.maxResolutionHevcWidth,
    required this.maxResolutionHevcHeight,
    required this.maxResolutionAv1Width,
    required this.maxResolutionAv1Height,
    required this.maxResolutionVc1Width,
    required this.maxResolutionVc1Height,
    required this.supportsDvProfile5,
    required this.supportsDvProfile7,
    required this.supportsDvProfile8,
    required this.knownHevcDoviHdr10PlusBug,
  });

  final bool supportsAvc;
  final bool supportsAvcHigh10;
  final int avcMainLevel;
  final int avcHigh10Level;
  final bool supportsHevc;
  final bool supportsHevcMain10;
  final int hevcMainLevel;
  final bool supportsHevcDolbyVision;
  final bool supportsHevcDolbyVisionEl;
  final bool supportsHevcHdr10;
  final bool supportsHevcHdr10Plus;
  final bool supportsAv1;
  final bool supportsAv1Main10;
  final bool supportsAv1DolbyVision;
  final bool supportsAv1Hdr10;
  final bool supportsAv1Hdr10Plus;
  final bool supportsVc1;
  final int maxResolutionAvcWidth;
  final int maxResolutionAvcHeight;
  final int maxResolutionHevcWidth;
  final int maxResolutionHevcHeight;
  final int maxResolutionAv1Width;
  final int maxResolutionAv1Height;
  final int maxResolutionVc1Width;
  final int maxResolutionVc1Height;
  final bool supportsDvProfile5;
  final bool supportsDvProfile7;
  final bool supportsDvProfile8;
  final bool knownHevcDoviHdr10PlusBug;

  static const _k8kWidth = 7680;
  static const _k8kHeight = 4320;
  static const _h264Level52 = 52;
  static const _hevcLevel62 = 183;

  static _MediaKitDeviceProfileCapabilities fromPlatformDetection() {
    return _MediaKitDeviceProfileCapabilities(
      supportsAvc: PlatformDetection.supportsAvc,
      supportsAvcHigh10: PlatformDetection.supportsAvcHigh10,
      avcMainLevel: PlatformDetection.avcMainLevel,
      avcHigh10Level: PlatformDetection.avcHigh10Level,
      supportsHevc: PlatformDetection.supportsHevc,
      supportsHevcMain10: PlatformDetection.supportsHevcMain10,
      hevcMainLevel: PlatformDetection.hevcMainLevel,
      supportsHevcDolbyVision: PlatformDetection.supportsHevcDolbyVision,
      supportsHevcDolbyVisionEl: PlatformDetection.supportsHevcDolbyVisionEl,
      supportsHevcHdr10: PlatformDetection.supportsHevcHdr10,
      supportsHevcHdr10Plus: PlatformDetection.supportsHevcHdr10Plus,
      supportsAv1: PlatformDetection.supportsAv1,
      supportsAv1Main10: PlatformDetection.supportsAv1Main10,
      supportsAv1DolbyVision: PlatformDetection.supportsAv1DolbyVision,
      supportsAv1Hdr10: PlatformDetection.supportsAv1Hdr10,
      supportsAv1Hdr10Plus: PlatformDetection.supportsAv1Hdr10Plus,
      supportsVc1: PlatformDetection.supportsVc1,
      maxResolutionAvcWidth: PlatformDetection.maxResolutionAvcWidth,
      maxResolutionAvcHeight: PlatformDetection.maxResolutionAvcHeight,
      maxResolutionHevcWidth: PlatformDetection.maxResolutionHevcWidth,
      maxResolutionHevcHeight: PlatformDetection.maxResolutionHevcHeight,
      maxResolutionAv1Width: PlatformDetection.maxResolutionAv1Width,
      maxResolutionAv1Height: PlatformDetection.maxResolutionAv1Height,
      maxResolutionVc1Width: PlatformDetection.maxResolutionVc1Width,
      maxResolutionVc1Height: PlatformDetection.maxResolutionVc1Height,
      supportsDvProfile5: PlatformDetection.supportsDoViProfile5,
      supportsDvProfile7: PlatformDetection.supportsDoViProfile7,
      supportsDvProfile8: PlatformDetection.supportsDoViProfile8,
      knownHevcDoviHdr10PlusBug: PlatformDetection.knownHevcDoviHdr10PlusBug,
    );
  }

  static _MediaKitDeviceProfileCapabilities libMpvDefaults({
    required bool allowDolbyVisionProfile7DirectPlay,
  }) {
    return _MediaKitDeviceProfileCapabilities(
      supportsAvc: true,
      supportsAvcHigh10: true,
      avcMainLevel: _h264Level52,
      avcHigh10Level: _h264Level52,
      supportsHevc: true,
      supportsHevcMain10: true,
      hevcMainLevel: _hevcLevel62,
      supportsHevcDolbyVision: true,
      supportsHevcDolbyVisionEl: allowDolbyVisionProfile7DirectPlay,
      supportsHevcHdr10: true,
      supportsHevcHdr10Plus: true,
      supportsAv1: true,
      supportsAv1Main10: true,
      supportsAv1DolbyVision: false,
      supportsAv1Hdr10: true,
      supportsAv1Hdr10Plus: true,
      supportsVc1: true,
      maxResolutionAvcWidth: _k8kWidth,
      maxResolutionAvcHeight: _k8kHeight,
      maxResolutionHevcWidth: _k8kWidth,
      maxResolutionHevcHeight: _k8kHeight,
      maxResolutionAv1Width: _k8kWidth,
      maxResolutionAv1Height: _k8kHeight,
      maxResolutionVc1Width: _k8kWidth,
      maxResolutionVc1Height: _k8kHeight,
      // Profile 5 has no HDR10 fallback. On Linux the embedded libmpv
      // renderer skips Dolby Vision reshaping, so ask the server to transcode.
      supportsDvProfile5: !PlatformDetection.isIOS && !PlatformDetection.isLinux,
      supportsDvProfile7: allowDolbyVisionProfile7DirectPlay,
      supportsDvProfile8: true,
      knownHevcDoviHdr10PlusBug: false,
    );
  }
}

/// The loudest the app's own player volume goes, in percent. Windows and
/// Linux play through mpv, which amplifies past full scale. The players on
/// macOS and the web stop at 100.
double get maxPlayerVolume =>
    PlatformDetection.isWindows || PlatformDetection.isLinux
    ? MediaKitPlayerBackend.maxVolume
    : 100;

class MediaKitPlayerBackend extends PlayerBackend
    with SubtitleDelayState, WidgetsBindingObserver
    implements
        SubtitleLoadingBackend,
        PgsCropBackend,
        SecondarySubtitleBackend,
        SecondarySubtitleAppearanceBackend,
        SavedAudioDelay {
  static const Duration _linuxHwdecFirstFrameTimeout = Duration(
    milliseconds: 1500,
  );
  static const Duration _linuxPassthroughStartTimeout = Duration(seconds: 3);
  final Player _player;
  final VideoController? _videoController;
  final UserPreferences _prefs;
  final Future<void> Function(int handle)? _onNativeHandleReady;
  bool _hwDecodingEnabled;
  int _appliedBufferAhead = 0;
  Map<String, String>? _mpvCacheDefaults;

  /// Owns the decision about native HDR output and the window it needs.
  /// Public so the playback info sheet can report what actually happened.
  final HdrOutputController hdrOutput = HdrOutputController();

  bool _didNotifyNativeHandle = false;
  bool _didConfigureAppleMobileLibassFont = false;
  bool _didConfigureAndroidLibassFonts = false;
  Map<String, String>? _appliedAudioPassthroughProperties;
  bool _audioPassthroughApplyInProgress = false;
  bool _audioPassthroughApplyQueued = false;
  bool _isDisposed = false;
  late final MpvLetterboxCropper _letterboxCropper;
  late final _MediaKitLetterboxHost _letterboxHost;
  late final MpvPgsCrop _pgsCrop;
  Map<int, String> _pgsUrls = const {};
  String? _externalPgsUrl;
  String? _externalPgsPath;
  ({String sid, String url})? _pgsSelection;
  StreamSubscription<MpvCropGeometry?>? _letterboxGeometrySub;
  String? _appliedCustomMpvConfPath;
  DateTime? _appliedCustomMpvConfMtime;
  bool _desktopRenderQualityApplied = false;
  static final Map<String, _ParsedMpvConfCacheEntry> _parsedMpvConfCache =
      <String, _ParsedMpvConfCacheEntry>{};

  static String _mpvAudioChannelsLayout(int channels) {
    return switch (channels) {
      1 => 'mono',
      2 => 'stereo',
      3 => '2.1',
      4 => '3.1',
      5 => '4.1',
      6 => '5.1',
      7 => '6.1',
      8 => '7.1',
      _ => 'auto',
    };
  }

  static bool _passthroughActive(UserPreferences prefs) {
    return passthroughCodecsFromSet(
      passthroughCodecsFor(prefs),
      downmixToStereo: prefs.get(UserPreferences.downmixToStereo),
    ).isNotEmpty;
  }

  /// mpv can't filter a bitstream, so Night Mode decodes passthrough tracks.
  static Set<PassthroughCodec> passthroughCodecsFor(UserPreferences prefs) =>
      _nightModeOn(prefs)
      ? const <PassthroughCodec>{}
      : prefs.resolvedPassthroughCodecs();

  // The Android libmpv is built without acompressor and alimiter, so adding
  // the filter there stops playback.
  static bool _nightModeOn(UserPreferences prefs) =>
      !PlatformDetection.isAndroid && prefs.get(UserPreferences.audioNightMode);

  static const String _nightModeLabel = '@moonfin-night';

  // ffmpeg wants linear values, so this is a -30 dB threshold, +10 dB of
  // makeup, a 6 dB knee and a -1 dB limit. level=0 stops the limiter from
  // raising the output back to full scale.
  @visibleForTesting
  static const String nightModeFilter =
      '$_nightModeLabel:lavfi=[acompressor=threshold=0.0316:ratio=4:attack=5:'
      'release=250:makeup=3.162:knee=2,alimiter=limit=0.891:level=0]';

  bool _isStale = false;
  // Held the way media_kit normalizes it, since that is what its playlist
  // reports back. A Windows path comes back with forward slashes.
  String? _currentUrl;

  // The viewer asked for no subtitles. Held here so the deferred visibility
  // pass can tell a fresh source apart from a choice it must not undo.
  bool _subtitlesDisabled = false;
  bool _primaryIsBitmapSubtitle = false;
  bool _primaryIsAssSubtitle = false;

  bool get _primaryUsesTopFallback =>
      _primaryIsBitmapSubtitle || _primaryIsAssSubtitle;

  String? _selectedExternalSubtitleUrl;
  bool _isSubtitleLoading = false;
  final _subtitleLoadingStream = StreamController<bool>.broadcast();

  @override
  bool get isSubtitleLoading => _isSubtitleLoading;

  @override
  Stream<bool> get subtitleLoadingStream => _subtitleLoadingStream.stream;

  void _setSubtitleLoading(bool loading) {
    if (_isDisposed || _isSubtitleLoading == loading) return;
    _isSubtitleLoading = loading;
    _subtitleLoadingStream.add(loading);
  }

  void _setSelectedExternalSubtitle(String? url) {
    _selectedExternalSubtitleUrl = url;
    _setSubtitleLoading(url != null);
  }

  bool _isSelectedExternalSubtitle(String url) =>
      _selectedExternalSubtitleUrl == url;

  // Bumped by every subtitle choice and every new or stopped source, so a
  // selection or retry still waiting on mpv can tell it was replaced.
  int _subtitleSelectionGeneration = 0;
  ({int ordinal, int generation, Future<void> Function() select})?
      _pendingEmbeddedSubtitle;

  // Retained after a source ends so late mpv failures still read as subtitle
  // errors. The generation distinguishes that history from URLs registered
  // by the current source.
  final _externalSubtitles =
      <String, ({String? title, String? language, int sourceGeneration})>{};
  final _externalSubtitleLoads = <String, Future<void>>{};
  final _pendingSubtitleChoice = PendingSubtitleChoice();
  int _secondarySubtitleGeneration = 0;
  double _secondarySubtitleDelay = 0;
  ({int? ordinal, String? url, String? codec, int generation})?
      _pendingSecondarySubtitle;
  // A new choice made while mpv is opening must not resolve against the old
  // file's track list. Only the completed source may consume that choice.
  int _secondarySourceReadyGeneration = 0;
  late final Future<void> _secondaryControlsReady;
  bool _secondaryDelaySupported = false;
  bool _secondaryPositionSupported = false;
  bool _secondaryScaleSupported = false;
  bool _secondarySubtitleRequested = false;
  double _secondaryVerticalOffset = 0;
  double _secondaryScale = 1;
  int? _lastSecondaryStackPosition;
  String? _lastPrimaryText;
  String? _lastSecondaryText;
  int _primaryPlacementGeneration = 0;
  DateTime? _lastSecondaryPositionCheck;
  Completer<void>? _secondaryPositionUpdate;
  StreamSubscription<Duration>? _secondaryPositionSub;
  Timer? _secondaryMetricsTimer;
  Timer? _textureSizeTimer;
  static final _mpvSrtAlignment = RegExp(r'\\an([1-9])');

  @override
  bool get supportsSecondarySubtitleDelay => _secondaryDelaySupported;
  @override
  bool get supportsSecondarySubtitlePosition => _secondaryPositionSupported;
  // mpv has a dedicated secondary scale, but no independent secondary color.
  @override
  bool get supportsSecondarySubtitleStyle => false;
  @override
  bool get supportsSecondarySubtitleSize => _secondaryScaleSupported;
  @override
  bool get supportsSecondarySubtitleColor => false;

  Future<void> _probeSecondaryControls() async {
    final native = _player.platform;
    if (native is! NativePlayer) return;
    _secondaryDelaySupported =
        await _tryNativeGetProperty(native, 'secondary-sub-delay') != null;
    _secondaryPositionSupported =
        await _tryNativeGetProperty(native, 'secondary-sub-pos') != null;
    _secondaryScaleSupported =
        await _tryNativeGetProperty(native, 'secondary-sub-scale') != null;
  }

  static const _externalSubtitleRetries = 5;
  static const _externalSubtitleRetryDelay = Duration(seconds: 10);

  // Keep the last cues across dialogue gaps, but not across tracks or seeks.
  void _resetPrimarySubtitlePlacement() {
    _primaryPlacementGeneration++;
    _lastPrimaryText = null;
    _lastSecondaryText = null;
    _lastSecondaryStackPosition = null;
    _lastSecondaryPositionCheck = null;
  }

  @override
  bool get supportsPgsCrop =>
      PlatformDetection.isLinux && supportsLetterboxCrop;

  void _refreshPgsCrop() {
    final selection = _pgsSelection;
    final crop = _letterboxCropper.geometry?.rect;
    if (selection == null) return;
    if (crop == null || _secondarySubtitleRequested) {
      unawaited(_pgsCrop.clear(keepSource: true));
      return;
    }
    unawaited(_pgsCrop.update(selection.url, selection.sid, crop));
  }

  void _resetSubtitleState() {
    _pgsUrls = const {};
    _externalPgsUrl = null;
    _externalPgsPath = null;
    _pgsSelection = null;
    unawaited(_pgsCrop.clear(unloading: true));
    _subtitleSelectionGeneration++;
    _pendingEmbeddedSubtitle = null;
    _secondarySubtitleGeneration++;
    _pendingSecondarySubtitle = null;
    _secondarySubtitleDelay = 0;
    _secondarySubtitleRequested = false;
    _subtitlesDisabled = false;
    _primaryIsBitmapSubtitle = false;
    _primaryIsAssSubtitle = false;
    _resetPrimarySubtitlePlacement();
    _externalSubtitleLoads.clear();
    _pendingSubtitleChoice.nextSource();
  }

  bool _isLatestSubtitleSelection(int generation) =>
      !_isDisposed && generation == _subtitleSelectionGeneration;

  // Captions mpv found inside the video, cached from the async track-list
  // property so the sync getter can serve them. An EmbeddedCaptionTrack id is
  // a 1-based position into [_ccTrackSids], which holds the real mpv sids.
  List<EmbeddedCaptionTrack> _embeddedCaptionTracks = const [];
  List<int> _ccTrackSids = const [];
  StreamSubscription<dynamic>? _ccTracksSub;
  final _tracksChangedController = StreamController<void>.broadcast();

  /// What mpv reported decoding for the file `play()` last opened, or null
  /// until it has. Kept here rather than read from `Player.state.videoParams`
  /// because media_kit never clears that on `open` - it only pushes an empty
  /// event down the stream - so straight after opening the next title the
  /// state still describes the previous one.
  VideoParams? _decodedVideoParams;
  StreamSubscription<VideoParams>? _videoParamsSub;

  /// Bumped by every open, stop and dispose, so a play() still awaiting an
  /// earlier step can tell it has been overtaken and leave the player alone.
  int _playbackGeneration = 0;

  /// MediaKit reports playing=true as soon as it asks mpv to play, before mpv
  /// has loaded anything. On a live video that made the manager treat the
  /// whole startup as playback and arm its short stall timeout, so the
  /// playing signal is held until mpv reports core-idle=no. Null is no gate,
  /// false hides playing while a source opens or stops, true waits for
  /// core-idle=no.
  bool? _liveStartupGate;
  late final Future<bool> _liveStartupObserverReady;
  final _playingGateChangedController = StreamController<void>.broadcast();

  bool _ownsPlayback(int generation) =>
      !_isDisposed && generation == _playbackGeneration;

  void _releaseLiveStartupGate() {
    if (_liveStartupGate != true) return;
    _liveStartupGate = null;
    // playing=true may have already fired, so refresh the public stream.
    _playingGateChangedController.add(null);
  }

  Future<bool> _installLiveStartupObserver() async {
    final native = _player.platform;
    if (native is! NativePlayer) return false;

    try {
      final dynamic dyn = native;
      await dyn.observeProperty('core-idle', (String value) async {
        if (value == 'no') _releaseLiveStartupGate();
      });
      return true;
    } catch (_) {
      // Without the observer a live startup runs ungated.
      return false;
    }
  }

  late final Stream<bool> _playingStream = _mergeWithStale<bool>(
    _player.stream.playing,
    () => _isStale || _liveStartupGate != null
        ? false
        : _player.state.playing,
    extraTrigger: _playingGateChangedController.stream,
  );

  late final Stream<bool> _bufferingStream = _mergeWithStale<bool>(
    _player.stream.buffering,
    () => _isStale ? false : _player.state.buffering,
  );

  void _updateStaleState() {
    if (!_isStale) return;
    try {
      final playlist = _player.state.playlist;
      if (playlist.index >= 0 && playlist.index < playlist.medias.length) {
        final currentMedia = playlist.medias[playlist.index];
        if (currentMedia.uri == _currentUrl) {
          _isStale = false;
        }
      }
    } catch (_) {}
  }

  Future<String?> _tryNativeGetProperty(Object native, String key) async {
    try {
      final dynamic dyn = native;
      final value = await Future.value(dyn.getProperty(key));
      // media_kit stringifies an unset property as '' or the literal 'null';
      // every caller wants that as null.
      final text = value.toString();
      if (text.isEmpty || text == 'null') return null;
      return text;
    } catch (_) {
      return null;
    }
  }

  /// A track entry from mpv's `track-list` property, in list order.
  /// [externalFilename] is the URL/path a sub-added external track was
  /// loaded from (null for demuxed embedded tracks).
  static List<
    ({
      int id,
      bool external,
      String? externalFilename,
      String codec,
      String? title,
      String? lang,
    })
  >
  _extractTrackEntries(String? trackListRaw, {required String type}) {
    if (trackListRaw == null || trackListRaw.isEmpty) return const [];
    try {
      final decoded = jsonDecode(trackListRaw);
      if (decoded is! List) return const [];
      final entries =
          <
            ({
              int id,
              bool external,
              String? externalFilename,
              String codec,
              String? title,
              String? lang,
            })
          >[];
      for (final item in decoded) {
        if (item is! Map) continue;
        if (item['type']?.toString() != type) continue;
        final idValue = item['id'];
        final parsed = idValue is int
            ? idValue
            : int.tryParse(idValue?.toString() ?? '');
        if (parsed == null || parsed <= 0) continue;
        entries.add((
          id: parsed,
          external: item['external'] == true,
          externalFilename: item['external-filename']?.toString(),
          codec: item['codec']?.toString() ?? '',
          title: item['title']?.toString(),
          lang: item['lang']?.toString(),
        ));
      }
      return entries;
    } catch (_) {
      return const [];
    }
  }

  /// True for the subtitle track mpv creates from the CEA-608/708 captions a
  /// broadcaster carries inside the video (see `sub-create-cc-track`). These
  /// have no server stream to map to, so every place that lines mpv's track
  /// list up against the server's must skip them.
  static bool _isClosedCaptionCodec(String codec) {
    final c = codec.toLowerCase();
    return c == 'eia_608' || c == 'eia_708' || c == 'cea708' || c == 'cea_708';
  }

  // Whether an mpv external track was sub-added from the requested URL. mpv can
  // re-encode the URL it reports in `external-filename`, so an exact compare
  // misses. Jellyfin external subtitle URLs carry the unique subtitle stream
  // index in the path, so a decoded-path match still identifies the sub.
  static bool _externalFilenameMatches(
    String? mpvFilename,
    String requestedUrl,
  ) {
    if (mpvFilename == null || mpvFilename.isEmpty) return false;
    if (mpvFilename == requestedUrl) return true;
    final a = Uri.tryParse(mpvFilename);
    final b = Uri.tryParse(requestedUrl);
    if (a == null || b == null) return false;
    return Uri.decodeFull(a.path) == Uri.decodeFull(b.path);
  }

  /// Null lets media_kit pick, which is `auto` on desktop and `auto-safe` on
  /// Android, or `no` in an emulator.
  static String? _controllerHwdec(bool enabled) => enabled
      ? (PlatformDetection.isAndroid && PlatformDetection.isTV
            ? 'auto-copy'
            : (PlatformDetection.isLinux ? 'auto-safe' : null))
      : 'no';

  /// The backend lives as long as the app, so a toggle change has to reach mpv
  /// when the next title opens. Null while the toggle hasn't moved, so a
  /// fallback that turned hwdec off for the session isn't undone.
  @visibleForTesting
  static String? hwdecForToggle({
    required bool applied,
    required bool enabled,
  }) {
    if (enabled == applied) return null;
    return _controllerHwdec(enabled) ??
        (PlatformDetection.isAndroid ? 'auto-safe' : 'auto');
  }

  static const _bufferAheadKeys = [
    'cache-secs',
    'demuxer-readahead-secs',
    'demuxer-max-bytes',
    'cache-on-disk',
    'demuxer-cache-dir',
  ];

  // Sizes a choice when the server doesn't name the source's bitrate, high
  // enough that a remux still fits its seconds.
  static const _bufferAheadPeakBitrate = 120 * 1000 * 1000;

  /// mpv's cache options for a buffer ahead choice. What fits in mpv's own
  /// byte limit stays in memory. Past that the cache moves to disk, capped at
  /// a quarter of free storage. 0 puts back [defaults].
  @visibleForTesting
  static Map<String, String> mpvBufferAheadOptions({
    required int seconds,
    required Map<String, String> defaults,
    int? bitrate,
    int? freeBytes,
    String? cacheDir,
  }) {
    if (seconds == 0) return defaults;
    final options = {
      ...defaults,
      if (seconds > 0) ...{
        'cache-secs': '$seconds',
        'demuxer-readahead-secs': '$seconds',
      },
    };
    final memoryBytes = int.tryParse(defaults['demuxer-max-bytes'] ?? '') ?? 0;
    final capBytes = freeBytes == null ? null : freeBytes ~/ 4;
    final bitsPerSecond = bitrate != null && bitrate > 0
        ? bitrate
        : _bufferAheadPeakBitrate;
    // A quarter over the average leaves room for the peaks of a VBR file.
    final bytesPerSecond = bitsPerSecond * 5 ~/ 32;
    final wanted = seconds == bufferAheadWhole
        ? capBytes
        : seconds * bytesPerSecond;
    if (cacheDir == null ||
        capBytes == null ||
        wanted == null ||
        wanted <= memoryBytes) {
      return options;
    }
    return {
      ...options,
      'demuxer-max-bytes': '${wanted < capBytes ? wanted : capBytes}',
      'cache-on-disk': 'yes',
      'demuxer-cache-dir': cacheDir,
    };
  }

  /// Sets mpv's read-ahead for the source about to open, and reports whether
  /// anything changed.
  Future<bool> _applyBufferAhead(Map<dynamic, dynamic> payload) async {
    final native = _player.platform;
    if (native is! NativePlayer) return false;
    // Live, audio and server transcodes keep mpv's own buffer.
    final path = Uri.tryParse(payload['url']?.toString() ?? '')?.path ?? '';
    final seconds =
        payload['isLive'] == true ||
            payload['mediaType'] != 'video' ||
            path.endsWith('.m3u8')
        ? 0
        : bufferAheadSeconds(_prefs.get(UserPreferences.bufferAhead));
    if (seconds == _appliedBufferAhead) return false;
    final defaults = _mpvCacheDefaults ??= {
      for (final key in _bufferAheadKeys)
        key: await _tryNativeGetProperty(native, key) ?? '',
    };
    String? cacheDir;
    int? freeBytes;
    if (seconds != 0) {
      try {
        final cache = await getApplicationCacheDirectory();
        cacheDir = '${cache.path}${Platform.pathSeparator}mpv-buffer-ahead';
        await Directory(cacheDir).create(recursive: true);
        freeBytes = await availableDiskSpaceBytes(cacheDir);
      } catch (_) {
        cacheDir = null;
      }
    }
    final options = mpvBufferAheadOptions(
      seconds: seconds,
      defaults: defaults,
      bitrate: (payload['sourceBitrate'] as num?)?.toInt(),
      freeBytes: freeBytes,
      cacheDir: cacheDir,
    );
    for (final option in options.entries) {
      await _nativeSetProperty(native, option.key, option.value);
    }
    _appliedBufferAhead = seconds;
    return true;
  }

  static Future<void> _nativeSetProperty(
    Object native,
    String key,
    String value,
  ) async {
    try {
      final dynamic dyn = native;
      await Future<void>.value(dyn.setProperty(key, value));
    } catch (_) {}
  }

  static Future<bool> _tryNativeSetProperty(
    Object native,
    String key,
    String value,
  ) async {
    try {
      final dynamic dyn = native;
      await Future<void>.value(dyn.setProperty(key, value));
      return true;
    } catch (_) {
      return false;
    }
  }

  static Future<bool> _tryNativeCommand(
    Object native,
    List<String> command,
  ) async {
    try {
      final dynamic dyn = native;
      await Future<void>.value(dyn.command(command));
      return true;
    } catch (_) {
      return false;
    }
  }

  static Future<void> _nativeCommand(
    Object native,
    List<String> command,
  ) async {
    try {
      final dynamic dyn = native;
      await Future<void>.value(dyn.command(command));
    } catch (_) {}
  }

  static bool get _useLibass =>
      PlatformDetection.isAndroid || PlatformDetection.isIOS;

  /// mpv amplifies past 100, but its own default ceiling is 130.
  static const double maxVolume = 150;

  // libass needs a font with CJK glyphs bundled or Asian subtitles show as
  // tofu. The family name has to match the font's internal name.
  static const String _libassFontAsset = 'assets/fonts/NotoSansCJK-Regular.otf';
  static const String _libassFontFamily = 'Noto Sans CJK SC';

  static bool get _useNativeSurface => PlatformDetection.useNativeVideoSurface;

  @visibleForTesting
  MediaKitPlayerBackend.forTesting(Player player, UserPreferences prefs)
      : this._(player, null, prefs, null, false);

  MediaKitPlayerBackend._(
    this._player,
    this._videoController,
    this._prefs,
    this._onNativeHandleReady,
    this._hwDecodingEnabled,
  ) {
    final controller = _videoController;
    if (PlatformDetection.isLinux && controller != null) {
      hdrOutput.window.bindSurface(controller);
    }
    _liveStartupObserverReady = _installLiveStartupObserver();
    unawaited(_installAudioFormatObserver());
    _secondaryControlsReady = _probeSecondaryControls();
    _letterboxHost = _MediaKitLetterboxHost(this);
    _pgsCrop = MpvPgsCrop(_letterboxHost, _externalSubtitleSid);
    _letterboxCropper = MpvLetterboxCropper(
      _letterboxHost,
      supported: letterboxCropAvailable(),
    );
    // The desktop texture keeps the source size under video-crop, so mpv
    // letterboxes the cropped picture inside it and the bars come back.
    // Sizing the texture to the crop lets the picture fit any window.
    if (!PlatformDetection.useNativeVideoSurface) {
      _letterboxGeometrySub = _letterboxCropper.geometryStream.listen((_) {
        unawaited(_sizeTexture());
        _refreshPgsCrop();
      });
    }
    _prefs.addListener(_onPreferencesChanged);
    WidgetsBinding.instance.addObserver(this);
    _ccTracksSub = _player.stream.tracks.listen((_) {
      unawaited(_refreshEmbeddedCaptionTracks());
      unawaited(_retryPendingEmbeddedSubtitle());
      unawaited(_applyPendingSecondarySubtitle());
    });
    _videoParamsSub = _player.stream.videoParams.listen(_onVideoParams);
    hdrOutput.status.addListener(_refreshSubtitleFontSize);
    _secondaryPositionSub = _player.stream.position.listen((_) {
      if (_secondarySubtitleRequested && supportsSecondarySubtitlePosition) {
        unawaited(_refreshStackedSecondaryPosition());
      }
    });
  }

  @override
  void didChangeMetrics() {
    if (_isDisposed) return;
    // A window drag reports every step, and each new size rebuilds the
    // texture, so only the size it settles on is applied.
    if (_videoController != null &&
        (PlatformDetection.isWindows || PlatformDetection.isLinux)) {
      _textureSizeTimer?.cancel();
      _textureSizeTimer = Timer(const Duration(milliseconds: 250), () {
        if (!_isDisposed) unawaited(_sizeTexture());
      });
    }
    _scheduleSecondaryRemeasure();
  }

  /// mpv's OSD dimensions may settle after Flutter reports the new viewport.
  /// Debounce resize events so a paused player still recomputes wrapping.
  void _scheduleSecondaryRemeasure() {
    if (!_secondarySubtitleRequested) return;
    _secondaryMetricsTimer?.cancel();
    _secondaryMetricsTimer = Timer(const Duration(milliseconds: 100), () {
      if (!_isDisposed) unawaited(_refreshStackedSecondaryPosition(force: true));
    });
  }

  factory MediaKitPlayerBackend(
    UserPreferences prefs, {
    Future<void> Function(int handle)? onNativeHandleReady,
  }) {
    final hwDecodingEnabled = prefs.get(UserPreferences.hardwareDecoding);
    final hwdec = _controllerHwdec(hwDecodingEnabled);

    final player = MpvPlayerRegistry.instance.create(
      configuration: PlayerConfiguration(
        libass: _useLibass,
        libassAndroidFont: PlatformDetection.isAndroid
            ? _libassFontAsset
            : null,
        libassAndroidFontName: PlatformDetection.isAndroid
            ? _libassFontFamily
            : null,
      ),
    );
    unawaited(player.setPlaylistMode(PlaylistMode.none));
    final platform = player.platform;
    if (platform is NativePlayer) {
      // A connection that died while playback sat paused is only noticed when
      // the resumed read blocks and times out, and the reconnect options can't
      // re-open the stream until the read gives up, so this bounds how long a
      // resume can sit frozen.
      _nativeSetProperty(platform, 'network-timeout', '20');
      // Before the custom mpv.conf, so a volume-max there still wins.
      _nativeSetProperty(platform, 'volume-max', maxVolume.toStringAsFixed(0));
      // mpv stops reading ahead at 150MiB, which a high bitrate remux burns
      // through in seconds, so bursty networks stutter. A larger demuxer
      // budget keeps a real runway on desktop, but a filled 256MiB cache on
      // top of decode buffers can get the app killed on phones and TV boxes,
      // so those stay at the mpv default.
      if (!PlatformDetection.isAndroid && !PlatformDetection.isIOS) {
        _nativeSetProperty(platform, 'demuxer-max-bytes', '256MiB');
      }
      // mpv builds with libcurl read http through it, which has no read
      // timeout and ignores network-timeout and the reconnect options below,
      // so a resume on a stalled connection can sit frozen.
      _nativeSetProperty(platform, 'curl-enabled', 'no');
      _nativeSetProperty(
        platform,
        'stream-lavf-o',
        'reconnect=1,reconnect_on_network_error=1,reconnect_on_http_error=5xx,'
            'reconnect_streamed=1,reconnect_delay_max=5',
      );
      // Surface the CEA-608/708 captions broadcasters carry inside the video
      // as an mpv subtitle track. It only appears once caption data is seen,
      // and every server-index mapping in this file skips it by codec.
      _nativeSetProperty(platform, 'sub-create-cc-track', 'yes');

      final maxChannels = prefs.get(UserPreferences.maxAudioChannels);
      // An explicit downmix wins over any channel cap. Passthrough streams
      // skip the mpv mixer entirely, so they stay unaffected.
      final audioChannelsLayout = prefs.get(UserPreferences.downmixToStereo)
          ? 'stereo'
          : (maxChannels == 0 || _passthroughActive(prefs))
          ? (PlatformDetection.isIOS ? 'stereo' : 'auto')
          : _mpvAudioChannelsLayout(maxChannels);
      _nativeSetProperty(platform, 'audio-channels', audioChannelsLayout);

      if (PlatformDetection.isAndroid && PlatformDetection.isTV) {
        // Prefer AudioTrack + preloaded scaletempo2 for stable TV speed changes.
        _nativeSetProperty(platform, 'ao', 'audiotrack');
        _nativeSetProperty(platform, 'af', 'scaletempo2');
        _nativeSetProperty(platform, 'audio-normalize-downmix', 'no');
        _nativeSetProperty(platform, 'audio-fallback-to-null', 'no');
      }
      if (PlatformDetection.isIOS || PlatformDetection.isAndroid) {
        _nativeSetProperty(platform, 'tone-mapping', 'auto');
      }

      if (_useNativeSurface) {
        _nativeSetProperty(platform, 'vo', 'null');
        _nativeSetProperty(
          platform,
          'hwdec',
          hwDecodingEnabled ? 'auto-copy' : 'no',
        );
        _nativeSetProperty(
          platform,
          'hwdec-codecs',
          'h264,hevc,mpeg4,mpeg2video,vp8,vp9,av1',
        );
        _nativeSetProperty(platform, 'vid', 'auto');
        _nativeSetProperty(platform, 'force-window', 'yes');
      }
    }

    VideoController? controller;
    if (_useNativeSurface) {
      player.platform?.isVideoControllerAttached = true;
      if (!(player.platform?.videoControllerCompleter.isCompleted ?? true)) {
        player.platform?.videoControllerCompleter.complete();
      }
    } else {
      controller = VideoController(
        player,
        configuration: VideoControllerConfiguration(
          hwdec: hwdec,
          enableHardwareAcceleration:
              !(PlatformDetection.isIOS &&
                  PlatformDetection.iosMajorVersion >= 26),
          // Lets the video move onto a Wayland subsurface for native HDR.
          surfaceOutput: PlatformDetection.supportsNativeHdrWindow,
        ),
      );
    }

    return MediaKitPlayerBackend._(
      player,
      controller,
      prefs,
      onNativeHandleReady,
      hwDecodingEnabled,
    );
  }

  @override
  bool get supportsRuntimeTrackSelection => true;

  @override
  LetterboxCropper get letterboxCropper => _letterboxCropper;

  @override
  bool get requiresStartupMediaReadyCheck => true;

  @override
  bool get nativelyHandlesStartPosition => false;

  @override
  bool get canRenderBitmapSubtitles =>
      PlatformDetection.isDesktop ||
      PlatformDetection.isAndroid ||
      PlatformDetection.isIOS;

  Player get player => _player;

  VideoController? get videoController => _videoController;

  @override
  Map<String, dynamic> getDeviceProfile({
    bool useProgressiveTranscode = false,
  }) {
    final maxBitrate = int.tryParse(_prefs.get(UserPreferences.maxBitrate));
    final maxResolution = _prefs.get(UserPreferences.maxVideoResolution);
    final allowDolbyVisionProfile7DirectPlay =
        KnownDefects.shouldAllowDolbyVisionProfile7ElDirectPlay(
          behavior: _prefs.get(
            UserPreferences.dolbyVisionProfile7DirectPlayBehavior,
          ),
        );
    final useDetectedPlatformCapabilities =
        PlatformDetection.isAndroid && PlatformDetection.isTV;
    final capabilities = useDetectedPlatformCapabilities
        ? _MediaKitDeviceProfileCapabilities.fromPlatformDetection()
        : _MediaKitDeviceProfileCapabilities.libMpvDefaults(
            allowDolbyVisionProfile7DirectPlay:
                allowDolbyVisionProfile7DirectPlay,
          );
    final audioCapabilityProfile = _prefs.detectedAudioCapabilities;

    return DeviceProfileBuilder.build(
      maxBitrateMbps: maxBitrate,
      audioCapabilityProfile: audioCapabilityProfile,
      audioFallbackCodec: _prefs.resolveAudioFallbackCodec(),
      transcodeAudioCodecs: _prefs.resolveTranscodeAudioCodecs(),
      ac3PassthroughEnabled: _prefs.resolveAc3PassthroughEnabled(),
      eac3PassthroughEnabled: _prefs.resolveEac3PassthroughEnabled(),
      dtsCorePassthroughEnabled: _prefs.resolveDtsCorePassthroughEnabled(),
      trueHdPassthroughEnabled: _prefs.resolveTrueHdPassthroughEnabled(),
      maxAudioChannels: _prefs.resolveMaxAudioChannels(),
      downmixToStereo: _prefs.get(UserPreferences.downmixToStereo),
      // mpv decodes all advertised audio codecs in software and downmixes
      // locally, so stereo routes never need a server-side audio transcode.
      universalAudioDecode: true,
      // The Android libmpv is built without the TrueHD and MLP decoders. The
      // Windows and Linux builds have them.
      playerDecodesTrueHd: !PlatformDetection.isAndroid,
      maxResolution: maxResolution,
      pgsDirectPlay:
          _prefs.get(UserPreferences.pgsDirectPlay) && canRenderBitmapSubtitles,
      assDirectPlay: _prefs.get(UserPreferences.assDirectPlay),
      supportsAvc: capabilities.supportsAvc,
      supportsAvcHigh10: capabilities.supportsAvcHigh10,
      avcMainLevel: capabilities.avcMainLevel,
      avcHigh10Level: capabilities.avcHigh10Level,
      supportsHevc: capabilities.supportsHevc,
      supportsHevcMain10: capabilities.supportsHevcMain10,
      transcodeHevcAllowed: serverAllowsHevcTranscode(),
      hevcMainLevel: capabilities.hevcMainLevel,
      supportsHevcDolbyVision: capabilities.supportsHevcDolbyVision,
      supportsHevcDolbyVisionEl: capabilities.supportsHevcDolbyVisionEl,
      supportsHevcHdr10: capabilities.supportsHevcHdr10,
      supportsHevcHdr10Plus: capabilities.supportsHevcHdr10Plus,
      supportsAv1: capabilities.supportsAv1,
      supportsAv1Main10: capabilities.supportsAv1Main10,
      supportsAv1DolbyVision: capabilities.supportsAv1DolbyVision,
      supportsAv1Hdr10: capabilities.supportsAv1Hdr10,
      supportsAv1Hdr10Plus: capabilities.supportsAv1Hdr10Plus,
      supportsVc1: capabilities.supportsVc1,
      maxResolutionAvcWidth: capabilities.maxResolutionAvcWidth,
      maxResolutionAvcHeight: capabilities.maxResolutionAvcHeight,
      maxResolutionHevcWidth: capabilities.maxResolutionHevcWidth,
      maxResolutionHevcHeight: capabilities.maxResolutionHevcHeight,
      maxResolutionAv1Width: capabilities.maxResolutionAv1Width,
      maxResolutionAv1Height: capabilities.maxResolutionAv1Height,
      maxResolutionVc1Width: capabilities.maxResolutionVc1Width,
      maxResolutionVc1Height: capabilities.maxResolutionVc1Height,
      supportsDvProfile5: capabilities.supportsDvProfile5,
      supportsDvProfile7: capabilities.supportsDvProfile7,
      supportsDvProfile8: capabilities.supportsDvProfile8,
      knownHevcDoviHdr10PlusBug: capabilities.knownHevcDoviHdr10PlusBug,
      allowDolbyVisionProfile7ElDirectPlay: allowDolbyVisionProfile7DirectPlay,
    );
  }

  /// The [Media] to open for [url]: with the stream's headers from
  /// [payload] (`headers`, the resolution's request headers), which mpv then
  /// sends on every request for this file, HLS playlists and segments
  /// included. media_kit sets them when the file loads and clears them when
  /// it unloads, so they never reach another file.
  @visibleForTesting
  static Media mediaForPayload(String url, Map<dynamic, dynamic> payload) {
    final raw = payload['headers'];
    final headers = <String, String>{
      if (raw is Map)
        for (final e in raw.entries)
          if (e.key != null && e.value != null) '${e.key}': '${e.value}',
    };
    return headers.isEmpty ? Media(url) : Media(url, httpHeaders: headers);
  }

  @override
  Future<void> play(
    dynamic mediaItem, {
    Duration startPosition = Duration.zero,
  }) => traceAsync(
    'mf.player.open',
    () => _play(mediaItem, startPosition: startPosition),
  );

  Future<void> _play(
    dynamic mediaItem, {
    required Duration startPosition,
  }) async {
    final payload = mediaItem is Map ? mediaItem : const <String, dynamic>{};
    final autoPlay = payload['autoPlay'] != false;
    final url = mediaItem is String
        ? mediaItem
        : payload['url']?.toString() ?? '';
    if (url.isEmpty) return;
    updateSubtitleDelaySession(payload['subtitleDelaySessionId'] as int?);

    final generation = ++_playbackGeneration;
    _liveStartupGate = null;

    _resetSubtitleState();
    if (supportsPgsCrop && payload['isLive'] != true) {
      _pgsUrls = payload['embeddedPgsUrls'] as Map<int, String>? ?? const {};
      final sidecar = payload['externalPgsUrl'] as String?;
      final uri = sidecar == null ? null : Uri.tryParse(sidecar);
      if (uri != null &&
          (uri.scheme == 'https' || uri.scheme == 'http') &&
          const {'sup', 'pgssub', 'pgs'}.contains(
            uri.path.toLowerCase().split('.').last,
          )) {
        _externalPgsUrl = sidecar;
      }
    }
    if (!_ownsPlayback(generation)) return;
    // Seed this source before awaiting preparation. Later user changes must
    // replace these values and be reapplied after mpv resets the source.
    _secondarySubtitleDelay =
        (((payload['secondarySubtitleDelayMs'] as num?) ?? 0) / 1000)
            .clamp(-5.0, 5.0);
    _secondaryVerticalOffset =
        PlaybackManager.clampSecondarySubtitleOffset(
          (payload['secondarySubtitleOffset'] as num?)?.toDouble() ??
              PlaybackManager.defaultSecondarySubtitleOffset,
        );
    _setSelectedExternalSubtitle(
      payload['selectedExternalSubtitleUrl'] as String?,
    );
    final subtitleGeneration = _subtitleSelectionGeneration;
    final secondaryGeneration = _secondarySubtitleGeneration;
    final media = mediaForPayload(url, payload);
    _currentUrl = media.uri;
    _isStale = true;
    _embeddedCaptionTracks = const [];
    _ccTrackSids = const [];

    final gateLiveVideo =
        payload['isLive'] == true &&
        payload['mediaType']?.toString().trim().toLowerCase() == 'video' &&
        (await _liveStartupObserverReady);
    if (!_ownsPlayback(generation)) return;

    await _notifyNativeHandleReady();
    await _configureAppleMobileLibassFont();
    await _configureAndroidLibassFonts();
    if (_player.platform is NativePlayer) {
      await _writeSubtitleFont(
        _player.platform as NativePlayer,
        _lastFontFamily ?? _prefs.get(UserPreferences.subtitlesFont),
      );
    }
    await _applyAudioPassthroughOptions();
    // Applied once and before the custom mpv.conf, which is only re-applied
    // when it changes, so the user's own values still win.
    if (!_desktopRenderQualityApplied &&
        (PlatformDetection.isWindows || PlatformDetection.isLinux) &&
        _player.platform is NativePlayer) {
      _desktopRenderQualityApplied = true;
      final native = _player.platform as NativePlayer;
      await _applyDesktopRenderQuality(native);
      // libmpv starts without a config folder, so mpv has nowhere to keep
      // compiled shaders and builds them all again for each new renderer. On
      // Windows that holds the native window's first frame back by ~175 ms.
      if (PlatformDetection.isWindows) {
        try {
          final support = await getApplicationSupportDirectory();
          await _nativeSetProperty(
            native,
            'gpu-shader-cache-dir',
            '${support.path}\\mpv-shader-cache',
          );
        } catch (_) {}
      }
    }
    final hwDecodingEnabled = _prefs.get(UserPreferences.hardwareDecoding);
    final hwdec = hwdecForToggle(
      applied: _hwDecodingEnabled,
      enabled: hwDecodingEnabled,
    );
    if (hwdec != null) {
      _hwDecodingEnabled = hwDecodingEnabled;
      // The native surface sets hwdec itself each time it attaches.
      final native = _player.platform;
      if (!_useNativeSurface && native is NativePlayer) {
        await _nativeSetProperty(native, 'hwdec', hwdec);
      }
    }
    final bufferAheadChanged = await _applyBufferAhead(payload);
    // A hwdec or cache line in the user's mpv.conf still wins over these.
    await _applyCustomMpvConfIfEnabled(
      force: hwdec != null || bufferAheadChanged,
    );
    await _applyNightMode();
    await _applyAssOverrideMode();

    if (_player.platform is NativePlayer) {
      final native = _player.platform as NativePlayer;
      // A growing recording's playlist has no end, so FFmpeg would open it
      // three segments from the newest one instead of at the start.
      await _nativeCommand(native, [
        'change-list', 'demuxer-lavf-o', 'remove', 'live_start_index',
      ]);
      if (payload['declaredDurationMs'] is num) {
        await _nativeCommand(native, [
          'change-list', 'demuxer-lavf-o', 'append', 'live_start_index=0',
        ]);
      }
      await _nativeSetProperty(native, 'sid', 'auto');
      await _nativeSetProperty(native, 'secondary-sid', 'no');
      await _nativeSetProperty(native, 'sub-visibility', 'yes');
      // PlayerConfiguration(libass: false) initializes mpv with sub-ass=no,
      // which strips ASS styling on desktop, so always turn it back on.
      await _nativeSetProperty(native, 'sub-ass', 'yes');
    }
    // mpv starts with no delay, so the saved one goes in before the file plays.
    await _applyAudioDelay();

    if (!_ownsPlayback(generation)) return;

    final openPaused = !autoPlay || startPosition > Duration.zero;
    if (gateLiveVideo) {
      _liveStartupGate = false;
      // Hide any playing=true left over from the previous source.
      _playingGateChangedController.add(null);
    }

    // Whatever mpv reported for the previous title must not answer for this
    // one; the listener repopulates it once this file is loaded.
    _decodedVideoParams = null;
    _handBackChecked = false;
    await _prepareNativeWindowForOpen(payload);
    if (!_ownsPlayback(generation)) return;
    await applyMpvClientCertificate(_player, media.uri);
    try {
      await _player.open(media, play: !openPaused);
    } catch (_) {
      if (_isLatestSubtitleSelection(subtitleGeneration)) {
        _setSelectedExternalSubtitle(null);
      }
      rethrow;
    }
    if (!_ownsPlayback(generation)) return;

    if (gateLiveVideo) {
      _liveStartupGate = true;
      // The core may have gone active before the gate went up, and the
      // observer only releases a gate that is already up.
      final platform = _player.platform;
      final coreIdle = platform == null
          ? null
          : await _tryNativeGetProperty(platform, 'core-idle');
      if (!_ownsPlayback(generation)) return;
      if (coreIdle == 'no') _releaseLiveStartupGate();
    }
    _updateStaleState();
    await _applyLinuxHwdecFallbackIfNeeded(media, openPaused: openPaused);
    unawaited(_applyLinuxPassthroughFallbackIfNeeded(generation));
    if (!_useLibass) {
      _enableNativeSubtitleRendering();
    }
    await _maybeEngageNativeHdr();
    final native = _player.platform;
    if (native is NativePlayer) {
      await _nativeSetProperty(
        native,
        'sub-delay',
        subtitleDelaySeconds.toStringAsFixed(3),
      );
    }
    if (!_ownsPlayback(generation)) return;
    await setSecondarySubtitleDelay(_secondarySubtitleDelay);
    if (!_ownsPlayback(generation)) return;
    await _reapplySecondarySubtitleAppearance();
    if (!_ownsPlayback(generation)) return;
    _secondarySourceReadyGeneration = generation;
    if (secondaryGeneration == _secondarySubtitleGeneration) {
      await setSecondarySubtitle(
        embeddedTrackId: payload['secondarySubtitleTrackId'] as int?,
        url: payload['secondarySubtitleUrl'] as String?,
        codec: payload['secondarySubtitleCodec'] as String?,
      );
    } else {
      // A newer choice arrived during open. Apply it to this file, including
      // the external subtitle load that had to wait for the new source.
      final pending = _pendingSecondarySubtitle;
      await _applyPendingSecondarySubtitle();
      if (pending != null && pending.url != null &&
          _pendingSecondarySubtitle == pending &&
          _isCurrentSecondarySubtitle(pending.generation)) {
        unawaited(_loadSecondarySubtitle(
          pending.url!, pending.codec, pending.generation,
        ));
      }
    }
    unawaited(() async {
      await _configureLetterboxCropper();
      await _letterboxCropper.onSourceOpened(media.uri);
    }());
  }

  /// Gives mpv its own D3D11 window for every video: HDR reaches the screen
  /// untouched instead of being flattened into media_kit's 8-bit texture, and
  /// mpv paces frames against the display. [UserPreferences.videoRenderer]
  /// can keep SDR, or everything, on the texture.
  ///
  /// The main path is [_prepareNativeWindowForOpen], before the file opens.
  /// This is the correction once mpv has decoded it: confirm the renderer
  /// took, hand back a title the setting keeps on the texture, and engage an
  /// HDR title the server called SDR.
  Future<void> _maybeEngageNativeHdr() async {
    if (!PlatformDetection.supportsNativeHdrWindow) return;
    // Nothing to engage or hand back: Live TV and audio return here without
    // waiting on a release they have nothing to do with.
    if (!hdrOutput.presenterActive && !hdrOutput.isEngaged) return;
    // A screen that claims while its predecessor is still releasing must not
    // engage a window that release is about to destroy.
    await _nativeRelease;
    final native = _player.platform;
    if (native is! NativePlayer) return;
    if (_decodedVideoParams == null) return;
    if (_voVerificationPending && hdrOutput.isEngaged) {
      _voVerificationPending = false;
      final handle = hdrOutput.window.handle;
      // Video params can be published a moment before the renderer is built,
      // and reading `current-vo` in that gap would mistake it for a refusal.
      // `vo-configured` says the renderer is up; bounded, so a renderer that
      // never comes up is still caught below.
      for (var i = 0; i < 40; i++) {
        if (await _tryNativeGetProperty(native, 'vo-configured') == 'yes') {
          break;
        }
        await Future<void>.delayed(const Duration(milliseconds: 50));
      }
      // Released, or released and engaged afresh, during the wait: this
      // check belonged to a window that is gone, and reading the new one
      // mid-handover would tear it down.
      if (!hdrOutput.isEngaged || hdrOutput.window.handle != handle) return;
      if (await _tryNativeGetProperty(native, 'current-vo') !=
          _nativeWindowVo) {
        // mpv would not build its renderer on the window before the file
        // opened. Fall back to engaging now that it has, as before.
        debugPrint('[HDR] renderer refused before open; retrying after load');
        await _queueNativeRelease(_standDownNativeWindow);
      }
    }
    final renderer = _prefs.get(UserPreferences.videoRenderer);
    // Once per title: a passing params event that reads SDR mid-playback must
    // not tear the window down and build it again.
    if (hdrOutput.isEngaged &&
        !_handBackChecked &&
        renderer != VideoRenderer.nativeWindow) {
      _handBackChecked = true;
      if (!renderer.usesNativeWindow(isHdr: isPlayingHdrContent)) {
        await _queueNativeRelease(_standDownNativeWindow);
        return;
      }
    }
    // Music and audiobooks share this singleton but never mount a presenter,
    // so the controller refuses them before anything is created.
    await hdrOutput.maybeEngage(
      renderer: renderer,
      isHdrContent: isPlayingHdrContent,
      engageMpv: (handle) => _handOverToNativeWindow(native, handle),
    );
  }

  /// Puts mpv on the native window before the file opens, so the first frame
  /// is already gpu-next and nothing flashes over from the texture.
  ///
  /// Only for a main video: Live TV and audio share this singleton and render
  /// the texture. [UserPreferences.videoRenderer] can keep the title on the
  /// texture, going by the server's range type until mpv has decoded the
  /// file. The correction in [_maybeEngageNativeHdr] covers a server that was
  /// wrong.
  Future<void> _prepareNativeWindowForOpen(
    Map<dynamic, dynamic> payload,
  ) async {
    if (!PlatformDetection.supportsNativeHdrWindow) return;
    final native = _player.platform;
    if (native is! NativePlayer) return;
    final isMainVideo =
        payload['mediaType']?.toString().trim().toLowerCase() == 'video' &&
        payload['isLive'] != true &&
        payload['preview'] != true;
    if (!isMainVideo) {
      // Live TV and audio render the texture, so they must not open onto a
      // window a main video engaged for a screen that never came.
      await _standDownOrphanedNativeWindow();
      return;
    }
    await _nativeRelease;
    // A handover from a superseded play() still in flight would read as not
    // engaged, and land on the window after this title has opened.
    await hdrOutput.settled;

    final renderer = _prefs.get(UserPreferences.videoRenderer);
    final serverHdr = isHdrRangeType(payload['videoRangeType']?.toString());
    if (!renderer.usesNativeWindow(isHdr: serverHdr)) {
      // A title after one that engaged in the same screen starts on the
      // texture instead of moving there after its first frames.
      if (hdrOutput.isEngaged) {
        _handBackChecked = true;
        await _queueNativeRelease(_standDownNativeWindow);
      }
      return;
    }
    if (hdrOutput.isEngaged) return;

    await hdrOutput.maybeEngage(
      renderer: renderer,
      isHdrContent: serverHdr,
      beforePresenter: true,
      engageMpv: (handle) =>
          _handOverToNativeWindow(native, handle, fileLoaded: false),
    );
    // Even when this play() has been superseded meanwhile: a main video that
    // follows inherits the engagement and needs the check and the watchdog,
    // and a stop() or a Live TV or audio play() that follows stands it down
    // through [_standDownOrphanedNativeWindow], having waited this one out.
    if (!hdrOutput.isEngaged) return;
    _voVerificationPending = true;
    _armPresenterWatchdog();
  }

  /// Stands down a window engaged ahead of a player screen that never
  /// mounted - the viewer backed out, or something other than a main video
  /// is about to play. Waits out a handover still in flight first, since it
  /// reads as not engaged until it lands. Leaves a presented session alone.
  Future<void> _standDownOrphanedNativeWindow() async {
    if (!PlatformDetection.supportsNativeHdrWindow) return;
    await hdrOutput.settled;
    if (hdrOutput.isEngaged && !hdrOutput.presenterActive) {
      await _queueNativeRelease(_standDownNativeWindow);
    }
  }

  /// Vouched for a screen that has not mounted yet. If it never does, nothing
  /// would ever release the window. Counted from load, not from open: the
  /// screen can be pushed only once the media is ready, and a slow remux
  /// would otherwise lose the window and flash back over to it.
  void _armPresenterWatchdog([int loadingChecks = 0]) {
    _presenterWatchdog?.cancel();
    _presenterWatchdog = Timer(const Duration(seconds: 10), () {
      _presenterWatchdog = null;
      if (!hdrOutput.isEngaged || hdrOutput.presenterActive) return;
      // Still loading: wait on, but not forever for a file that never loads.
      if (_decodedVideoParams == null && loadingChecks < 6) {
        _armPresenterWatchdog(loadingChecks + 1);
        return;
      }
      unawaited(_queueNativeRelease(_standDownNativeWindow));
    });
  }

  /// Engaged before the file opened, when `current-vo` cannot be read yet;
  /// [_maybeEngageNativeHdr] checks it once the file is loaded.
  bool _voVerificationPending = false;

  /// Whether this title has had its [VideoRenderer] hand-back check.
  bool _handBackChecked = false;

  Timer? _presenterWatchdog;

  /// Tracks what mpv decoded, and decides engagement once a file has loaded:
  /// the tail of `play()` and the screen's mount can both come before the
  /// first frame, which a 4K remux over the network takes a while to demux.
  /// Cheap when nothing changed: the controller refuses without a presenter,
  /// and a failed session is not revisited. An engaged one is only until its
  /// renderer is confirmed and its hand-back check has run.
  void _onVideoParams(VideoParams params) {
    final loaded = params.gamma != null || params.primaries != null;
    _decodedVideoParams = loaded ? params : null;
    if (loaded) {
      _refreshSubtitleFontSize();
      unawaited(_sizeTexture());
    }
    if (!loaded || !PlatformDetection.supportsNativeHdrWindow) return;
    final status = hdrOutput.status.value;
    final engagedCheckDue =
        status.isActive &&
        (_voVerificationPending ||
            (!_handBackChecked &&
                _prefs.get(UserPreferences.videoRenderer) !=
                    VideoRenderer.nativeWindow));
    if (!status.isRevisitable && !engagedCheckDue) return;
    unawaited(_maybeEngageNativeHdr());
  }

  /// Whether mpv decoded the current title as HDR. The native window carries
  /// SDR titles too, so engagement alone does not mean HDR is playing.
  bool get isPlayingHdrContent {
    final params = _decodedVideoParams;
    return params != null &&
        isHdrVideoParams(gamma: params.gamma, primaries: params.primaries);
  }

  /// Claims the native window for the presenting screen, and runs the
  /// post-load checks in [_maybeEngageNativeHdr] if the file has loaded.
  ///
  /// A main video usually engaged ahead of the screen in `play()`; the claim
  /// is what keeps the presenter watchdog from standing it down. Anything
  /// that did not engage ahead - an HDR title the server called SDR under
  /// [VideoRenderer.nativeHdrOnly] - gets its decision here or on load.
  ///
  /// Claims by identity - see [HdrOutputController.presenter].
  Future<void> ensureNativeHdrForPresenter(Object presenter) {
    hdrOutput.presenter = presenter;
    return _maybeEngageNativeHdr();
  }

  /// Moves the native HDR session from one presenter to another without
  /// touching mpv, so the video player screen can hand it to the mini player
  /// and take it back. Releasing instead would swap mpv to the texture and
  /// back, a black frame each way, and the window would have to be rebuilt.
  ///
  /// Only the current presenter can hand over; anything else is ignored.
  /// Returns whether the session moved.
  bool transferNativeHdrPresenter({
    required Object from,
    required Object to,
  }) {
    if (!identical(hdrOutput.presenter, from)) return false;
    hdrOutput.presenter = to;
    hdrOutput.window.transferOwnership(from: from, to: to);
    return true;
  }

  /// Hands the native HDR path back when the presenting screen goes away.
  ///
  /// mpv returns to media_kit's texture output, subtitles are re-asserted
  /// across the vo swap, the native window is destroyed (which also reverts
  /// the DWM composition), and the controller forgets the session - Live TV
  /// and the mini player share this singleton and can only render the
  /// texture, so leaving mpv on a window nothing presents would black them
  /// out for the rest of the process.
  Future<void> releaseNativeHdrPresenter(Object presenter) {
    // A release from a screen that already handed over is not a release.
    if (!identical(hdrOutput.presenter, presenter)) return Future.value();
    // Before any await, so a successor claiming meanwhile is not wiped.
    hdrOutput.presenter = null;
    return _queueNativeRelease(_releaseNativeHdr);
  }

  /// The last release or hand-back queued, or null. Engagement waits on it,
  /// so nothing hands mpv a window that is about to be destroyed. Never
  /// completes with an error, so waiting on it cannot fail `play()`.
  Future<void>? _nativeRelease;

  /// Runs [run] after any release already queued. Chained, not replaced: a
  /// release that started during a hand-back would otherwise see nothing
  /// engaged and destroy the window while the hand-back is still restoring,
  /// and engagement would wait on the release alone.
  ///
  /// With nothing queued, [run] starts synchronously, so its own synchronous
  /// head (the reset that flips `isEngaged`) lands before the caller resumes.
  Future<void> _queueNativeRelease(Future<void> Function() run) {
    final previous = _nativeRelease;
    late final Future<void> release;
    release =
        (previous == null ? Future.sync(run) : previous.then((_) => run()))
            .catchError((Object error) {
              debugPrint('[HDR] native window release failed: $error');
            })
            .whenComplete(() {
              if (identical(_nativeRelease, release)) _nativeRelease = null;
            });
    _nativeRelease = release;
    return release;
  }

  Future<void> _releaseNativeHdr() async {
    // Same lifetime as the native path: the overlay must not follow mpv into
    // Live TV or the mini player.
    await _hideMpvStats();
    // A handover still in flight reports active only once it lands. Let it
    // land first, so the cleanup below undoes it instead of running ahead of
    // it and leaving mpv on a destroyed window. No new decision can start in
    // the meantime: the presenter is gone, and a successor waits on this.
    await hdrOutput.settled;
    // A successor screen that claimed during the wait inherits the session.
    if (hdrOutput.presenterActive) return;
    await _standDownNativeWindow();
  }

  /// Puts mpv back on media_kit's texture and destroys the native window,
  /// leaving the controller undecided.
  Future<void> _standDownNativeWindow() async {
    _voVerificationPending = false;
    _presenterWatchdog?.cancel();
    _presenterWatchdog = null;
    _renegotiateSettleTimer?.cancel();
    _renegotiateSettleTimer = null;
    // A leftover deadline would make the next real trigger look covered.
    _renegotiateDue = null;
    _renegotiatePending = false;
    // A crossing that lands after this point must not re-arm the timer.
    hdrOutput.window.onMonitorChanged = null;
    if (hdrOutput.isEngaged) {
      // Forgetting the session first flips isEngaged, which is what an
      // in-flight renegotiation checks between its awaits - so it aborts
      // instead of writing vo=gpu-next straight over the restore below.
      hdrOutput.reset();
      // And wait the cycle out (bounded) so the property writes cannot
      // interleave even if it was already past its last check.
      for (var i = 0; i < 40 && _renegotiating; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 50));
      }
      final native = _player.platform;
      if (native is NativePlayer) {
        final sid = await _tryNativeGetProperty(native, 'sid');
        await _restoreTexturePath(native, sid: sid);
      }
    }
    // Unconditional, and outside the engaged branch: a failed renegotiation
    // leaves the window up with status=failed, and skipping this would leave
    // the runner composited transparent for the rest of the process.
    await hdrOutput.window.destroy();
  }

  /// What this display is actually receiving right now, as opposed to what
  /// the session negotiated at engage time.
  ///
  /// The two can differ: drag the window onto an SDR monitor mid-playback and
  /// the screen shows SDR while the session stays engaged. The monitor's own
  /// HDR state is the authority - whichever side does the conversion, an SDR
  /// display is not showing HDR - and mpv's `video-target-params`, its
  /// account of the output target after every conversion, refines it where
  /// available.
  ///
  /// Null when there is nothing to say (not engaged, no native player), so
  /// callers can fall back to the session-level status.
  Future<bool?> isCurrentOutputHdr() async {
    if (!hdrOutput.isEngaged) return null;
    // media_kit tags the surface for the compositor's preferred description
    // and says what it settled on; there is no display state to ask for.
    if (PlatformDetection.isLinux) return _videoController?.surfaceHdr.value;
    final native = _player.platform;
    if (native is! NativePlayer) return null;
    final (displayHdr, outputtingHdr) = await _readHdrOutputState(native);
    if (displayHdr == false) return false;
    if (displayHdr == null) return null;
    return outputtingHdr ?? true;
  }

  /// Whether this libmpv build ships the `stats` script. Verified on the
  /// Windows DLL (LuaJIT + stats.lua); Linux distro builds and the Android
  /// libs probably do too, but stay off until checked on a device.
  bool get supportsMpvStats => PlatformDetection.isWindows;

  /// Whether mpv's built-in statistics overlay is showing.
  bool _mpvStatsVisible = false;
  bool get mpvStatsVisible => _mpvStatsVisible;

  /// Toggles mpv's own statistics overlay (mpv's Shift+I). It draws inside
  /// mpv's output, so it works on the native HDR window and the texture path.
  ///
  /// media_kit starts mpv with `osd-level=0`, which hides the OSD the stats
  /// script draws with, so the level is raised only while the overlay is up.
  Future<void> toggleMpvStats() async {
    final native = _player.platform;
    if (native is! NativePlayer || !supportsMpvStats) return;
    final show = !_mpvStatsVisible;
    if (show) {
      await _nativeSetProperty(native, 'osd-level', '1');
    }
    final ok = await _tryNativeCommand(native, [
      'script-binding',
      'stats/display-stats-toggle',
    ]);
    if (ok) {
      _mpvStatsVisible = show;
    }
    if (!_mpvStatsVisible) {
      await _nativeSetProperty(native, 'osd-level', '0');
    }
  }

  Future<void> _hideMpvStats() async {
    if (_mpvStatsVisible) {
      await toggleMpvStats();
    }
  }

  /// The two halves of "is HDR really reaching the screen": the monitor's own
  /// state, and what mpv actually negotiated - each null when it could not be
  /// read. Kept separate because the two consumers need different shapes: the
  /// info row collapses them with the display as authority, while the
  /// monitor-crossing skip compares them for equality and must skip only when
  /// both are known. Independent reads, so they run together.
  Future<(bool?, bool?)> _readHdrOutputState(NativePlayer native) async {
    final (displayHdr, gamma) = await (
      AutoHdrSwitcher.displayHdrState(),
      _readTargetGamma(native),
    ).wait;
    final bool? outputtingHdr = gamma == null
        ? null
        // primaries deliberately null: wide gamut alone is not HDR output.
        : isHdrVideoParams(gamma: gamma, primaries: null);
    return (displayHdr, outputtingHdr);
  }

  /// mpv's output transfer function, after every conversion. libmpv 0.41 only
  /// has `video-target-params`; the older `target-params` is a fallback.
  Future<String?> _readTargetGamma(NativePlayer native) async =>
      await _tryNativeGetProperty(native, 'video-target-params/gamma') ??
      await _tryNativeGetProperty(native, 'target-params/gamma');

  /// Points mpv at the native window and switches it to the libplacebo
  /// renderer over D3D11. All of these are settable after `mpv_initialize`,
  /// so this happens mid-session without a second Player.
  Future<bool> _handOverToNativeWindow(
    NativePlayer native,
    int handle, {
    bool fileLoaded = true,
  }) async {
    // Linux keeps the render context: no `vo` swap, so the subtitle track and
    // the options (a custom mpv.conf included) stay as the texture had them.
    if (PlatformDetection.isLinux) return hdrOutput.window.attach();
    // Swapping the video output tears down mpv's subtitle renderer and drops
    // the active track, so the selection is carried across by hand on every
    // path - re-selecting in the menu would not bring it back.
    String? sid;
    // SDR displays engage too, where passthrough would wash the picture out.
    // Started now to overlap the reads below.
    final displayHdr = AutoHdrSwitcher.displayHdrState();
    try {
      sid = await _tryNativeGetProperty(native, 'sid');

      // Before the first write: these are process-wide, and Live TV and the
      // mini player go on using them after the native path hands back.
      await _captureNativeRenderState(native);

      await _nativeSetProperty(native, 'wid', handle.toString());
      await _nativeSetProperty(native, 'gpu-api', 'd3d11');
      // Before `vo`, not after: the swapchain colorspace is negotiated at
      // creation.
      await _applyPassthroughHint(native, displayHdr: await displayHdr);
      await _nativeSetProperty(native, 'vo', 'gpu-next');
      await _applyDesktopRenderQuality(native);
      // The quality overrides above replace keys a custom mpv.conf may also
      // set, and the conf was applied before this. Re-apply it so the user's
      // values win, which is what the allowlist promised them.
      await _reapplyCustomMpvConfOverNativeWindow(native);

      // Before a file opens mpv has no renderer at all, so `current-vo` is
      // empty whatever it will build - checking it here is what used to fail
      // an engagement at screen mount. [_maybeEngageNativeHdr] checks it once
      // the file has loaded, and nothing is selected yet to carry across.
      if (fileLoaded) {
        // If the renderer refused, `current-vo` still reads as the old one
        // and the window would sit black over the player.
        final vo = await _tryNativeGetProperty(native, 'current-vo');
        if (vo != 'gpu-next') {
          await _restoreTexturePath(native, sid: sid);
          return false;
        }
        await _restoreSubtitleState(native, sid);
      }
      // From here on, a crossing between an HDR and an SDR monitor recreates
      // the renderer: `wid`-mode mpv negotiates the swapchain colorspace only
      // at creation, and a resize does not re-ask.
      hdrOutput.window.onMonitorChanged = () {
        // Trailing-edge debounce: a drag along the boundary between two
        // screens fires a crossing per flip, and each cycle is a full renderer
        // recreation.
        _scheduleDisplayRenegotiation(const Duration(milliseconds: 400));
      };
      return true;
    } catch (_) {
      await _restoreTexturePath(native, sid: sid);
      return false;
    }
  }

  /// Rebuilds mpv's subtitle rendering after the video output was swapped.
  ///
  /// mpv renders subtitles itself in the native window, so they come along
  /// inside it - but only once the renderer exists again. Re-asserting
  /// `sub-ass` and `sub-visibility` brings it back, and [sid] restores the
  /// track that was selected before the swap. Setting `sid` last matters: it
  /// is what actually re-initialises the renderer for that track.
  Future<void> _restoreSubtitleState(NativePlayer native, String? sid) async {
    try {
      // PlayerConfiguration(libass: false) starts mpv with sub-ass=no, and the
      // swap resets it again.
      await _nativeSetProperty(native, 'sub-ass', 'yes');
      await _nativeSetProperty(native, 'sub-visibility', 'yes');
      if (sid != null && sid != 'no') {
        await _nativeSetProperty(native, 'sid', sid);
      }
    } catch (_) {
      // Subtitles can still be re-picked from the menu; the video path is
      // already up and must not be torn down over this.
    }
  }

  /// Whether a renderer cycle is already under way, so
  /// two cannot overlap.
  bool _renegotiating = false;

  /// A crossing landed while a cycle was running; one more cycle runs after
  /// the current one, against wherever the window ended up.
  bool _renegotiatePending = false;

  /// Debounces renegotiation - see [_scheduleDisplayRenegotiation].
  Timer? _renegotiateSettleTimer;

  /// When the pending [_renegotiateSettleTimer] is due, so a later reason to
  /// renegotiate cannot shorten an earlier one's settle.
  DateTime? _renegotiateDue;

  /// Queues one pass, [delay] from now. Shared by every reason to
  /// renegotiate, and only ever pushes the deadline out: firing on a shorter
  /// delay reads the display before the longer reason's event landed, and a
  /// stale read makes the pass skip itself - a lost cycle, not a late one.
  void _scheduleDisplayRenegotiation(Duration delay) {
    final due = DateTime.now().add(delay);
    final pending = _renegotiateDue;
    if (_renegotiateSettleTimer != null &&
        pending != null &&
        pending.isAfter(due)) {
      return;
    }
    _renegotiateSettleTimer?.cancel();
    _renegotiateDue = due;
    _renegotiateSettleTimer = Timer(delay, () {
      _renegotiateDue = null;
      unawaited(_renegotiateForDisplay());
    });
  }

  /// Re-checks the display after the auto-HDR switcher changed its mode with
  /// no window move. Both directions: a drop to SDR strands mpv on a PQ
  /// swapchain, a rise to HDR is the fact a revisitable "no" was missing.
  ///
  /// Call only when the mode actually moved - a pass costs a display sweep and
  /// an mpv read - and the settle is long because Windows applies mode changes
  /// slowly. A display changed behind the app's back is not covered; that
  /// needs watching, which belongs on the runner's position heartbeat.
  void refreshNativeHdrForDisplayState() {
    // media_kit follows the compositor's preferred description itself.
    if (PlatformDetection.isLinux) return;
    if (!hdrOutput.isEngaged && !hdrOutput.status.value.isRevisitable) return;
    _scheduleDisplayRenegotiation(const Duration(milliseconds: 1500));
  }

  /// True while the native renderer is being torn down and recreated for a
  /// renegotiation. In the behind-the-window arrangement the runner is
  /// transparent, so the player screen paints black instead while this is
  /// set - otherwise the desktop shows through the UI until mpv's first frame
  /// lands in the new swapchain.
  final ValueNotifier<bool> nativeRendererCycling = ValueNotifier(false);

  /// Recreates the renderer so the swapchain negotiates against the display
  /// the window is on now. The same vo cycle as engagement, subtitles carried
  /// across the same way.
  Future<void> _renegotiateForDisplay() async {
    if (!hdrOutput.isEngaged) {
      // A revisitable "no" and a display that may have just come up to HDR.
      // The controller re-runs its own gates and settles back if not.
      if (hdrOutput.status.value.isRevisitable) {
        await _maybeEngageNativeHdr();
      }
      return;
    }
    if (_renegotiating) {
      _renegotiatePending = true;
      return;
    }
    final native = _player.platform;
    if (native is! NativePlayer) return;
    // Engaged ahead of a file still loading: there is no renderer to cycle,
    // and `current-vo` reads empty, which the check below would take for a
    // refusal and fail the session. mpv builds the renderer at load with
    // whatever hint is set, so setting the hint is the whole renegotiation.
    if (_voVerificationPending && _decodedVideoParams == null) {
      await _applyPassthroughHint(
        native,
        displayHdr: await AutoHdrSwitcher.displayHdrState(),
      );
      return;
    }
    _renegotiating = true;
    String? sid;
    try {
      // Only when the answer would change. A crossing between two SDR screens
      // or two HDR screens renegotiates to the same result, and the cycle is
      // a visible blink - skipping it makes those crossings seamless.
      final (displayHdr, outputtingHdr) = await _readHdrOutputState(native);
      if (renegotiationUnchanged(
        displayHdr: displayHdr,
        outputtingHdr: outputtingHdr,
        hintOn: _passthroughHintOn,
        hdrContent: isPlayingHdrContent,
      )) {
        return;
      }

      // The presenting screen can go away during the reads above; its release
      // restores the texture path, and cycling now would write vo=gpu-next
      // straight over it.
      if (!hdrOutput.isEngaged) return;

      sid = await _tryNativeGetProperty(native, 'sid');
      nativeRendererCycling.value = true;
      await _nativeSetProperty(native, 'vo', 'null');
      await _applyPassthroughHint(native, displayHdr: displayHdr);
      await _nativeSetProperty(native, 'vo', 'gpu-next');
      // The hint is in the mpv.conf allowlist and was just overwritten. The
      // handover re-applies the conf for the same reason.
      await _reapplyCustomMpvConfOverNativeWindow(native);
      // The renderer can refuse to come back on the new adapter. Without this
      // check vo stays null and the session keeps claiming HDR over a black
      // picture - the same verification the original handover does.
      final vo = await _tryNativeGetProperty(native, 'current-vo');
      if (vo != 'gpu-next') {
        await _restoreTexturePath(native, sid: sid);
        if (hdrOutput.isEngaged) {
          hdrOutput.status.value = HdrOutputStatus.failed;
        }
        return;
      }
      await _restoreSubtitleState(native, sid);
      // current-vo flips as soon as the renderer exists, a little before its
      // first frame is presented; hold the black over that too.
      await Future<void>.delayed(const Duration(milliseconds: 250));
    } catch (_) {
      await _restoreTexturePath(native, sid: sid);
      if (hdrOutput.isEngaged) {
        hdrOutput.status.value = HdrOutputStatus.failed;
      }
    } finally {
      nativeRendererCycling.value = false;
      _renegotiating = false;
      if (_renegotiatePending) {
        _renegotiatePending = false;
        if (hdrOutput.isEngaged) {
          _scheduleDisplayRenegotiation(const Duration(milliseconds: 100));
        }
      }
    }
  }

  /// Puts mpv back on media_kit's render-API output after leaving the native
  /// window - a failed handover, a failed renegotiation, or the presenting
  /// screen going away.
  ///
  /// Must run on every exit path: `vo` has already left `libmpv` and `wid`
  /// points at a window about to be destroyed. The vo swap also drops mpv's
  /// subtitle renderer, so [sid] carries the active track across.
  Future<void> _restoreTexturePath(NativePlayer native, {String? sid}) async {
    if (PlatformDetection.isLinux) {
      // The render context and the subtitle renderer stay as they were, and
      // media_kit puts back the target-* options it set.
      await hdrOutput.window.detach();
      return;
    }
    try {
      await _nativeSetProperty(native, 'wid', '0');
      // Survives the vo swap, so clear it rather than promise passthrough
      // into media_kit's 8-bit texture.
      await _applyPassthroughHint(native, displayHdr: false);
      await _nativeSetProperty(native, 'vo', 'libmpv');
      // gpu-api and the desktop quality overrides are process-wide. Left
      // behind, one HDR title would pin d3d11 on a context that is the
      // OpenGL render API again, for Live TV and every later SDR title.
      await _restoreNativeRenderState(native);
      await _restoreSubtitleState(native, sid);
    } catch (_) {
      // Nothing further to try; the diagnostics row reports the failure.
    }
  }

  /// Everything the native handover overwrites that outlives it: `gpu-api`
  /// plus the keys [_applyDesktopRenderQuality] replaces.
  static const List<String> _nativeRenderStateKeys = [
    'gpu-api',
    'dither',
    'dither-depth',
    'scale',
    'dscale',
    'cscale',
    'sigmoid-upscaling',
    'hdr-compute-peak',
    'tone-mapping',
  ];

  /// What those keys held before the handover, so handing back puts them back.
  final Map<String, String> _preNativeRenderState = {};

  Future<void> _captureNativeRenderState(NativePlayer native) async {
    _preNativeRenderState.clear();
    for (final key in _nativeRenderStateKeys) {
      final value = await _tryNativeGetProperty(native, key);
      if (value != null) _preNativeRenderState[key] = value;
    }
  }

  Future<void> _restoreNativeRenderState(NativePlayer native) async {
    if (_preNativeRenderState.isEmpty) return;
    final saved = Map<String, String>.from(_preNativeRenderState);
    _preNativeRenderState.clear();
    for (final entry in saved.entries) {
      await _nativeSetProperty(native, entry.key, entry.value);
    }
  }

  /// Whether the hint currently says passthrough, so a failed display query
  /// can hold the last answer instead of guessing.
  bool _passthroughHintOn = false;

  /// Whether recreating the renderer would change nothing, so the blink can be
  /// skipped.
  ///
  /// The hint is what a cycle changes, so it must match a known display. An
  /// SDR title needs nothing more - on an HDR display mpv targets PQ for it
  /// too, so its output proves nothing. An HDR title must also be reaching the
  /// display as HDR. When in doubt, cycle.
  @visibleForTesting
  static bool renegotiationUnchanged({
    required bool? displayHdr,
    required bool? outputtingHdr,
    required bool hintOn,
    required bool hdrContent,
  }) {
    if (displayHdr == null) return false;
    if (hintOn != displayHdr) return false;
    if (!hdrContent) return true;
    return outputtingHdr != null && outputtingHdr == displayHdr;
  }

  /// The single owner of `target-colorspace-hint`, which suppresses
  /// tone-mapping - right only where the display is in HDR mode. DXGI accepts
  /// G2084 on an SDR swapchain on plenty of drivers, so leaving it on hands PQ
  /// to a display that reads it as sRGB and washes out to white. A null
  /// [displayHdr] is a failed query, not an answer, and holds the last answer.
  ///
  /// Written while `vo` is unset: the swapchain colorspace is negotiated once.
  Future<void> _applyPassthroughHint(
    NativePlayer native, {
    required bool? displayHdr,
  }) async {
    final on = displayHdr ?? _passthroughHintOn;
    _passthroughHintOn = on;
    // mpv 0.41+ defaults the mode to `target`, which adapts to the monitor's
    // EDID and leaves weak-HDR panels dim and double-tone-mapped. `source`
    // passes the stream's own metadata. Older builds ignore the write.
    await _nativeSetProperty(native, 'target-colorspace-hint-mode', 'source');
    await _nativeSetProperty(
      native,
      'target-colorspace-hint',
      on ? 'yes' : 'no',
    );
  }

  /// The renderer mpv runs while the native window has it: gpu-next on the
  /// Windows swapchain, and on Linux the render API it already ran for the
  /// texture.
  static String get _nativeWindowVo =>
      PlatformDetection.isLinux ? 'libmpv' : 'gpu-next';

  /// Re-applies a custom mpv.conf so its values win over the renderer's,
  /// except `target-colorspace-hint=yes` on a display not in HDR mode, where
  /// it would wash the picture out.
  Future<void> _reapplyCustomMpvConfOverNativeWindow(
    NativePlayer native,
  ) async {
    await _applyCustomMpvConfIfEnabled(force: true);
    if (!_passthroughHintOn) {
      await _nativeSetProperty(native, 'target-colorspace-hint', 'no');
    }
  }

  /// Undoes the defaults media_kit applies to every native platform.
  ///
  /// It sets `dither=no`, `scale=bilinear`, `dscale=bilinear`,
  /// `hdr-compute-peak=no` and `sigmoid-upscaling=no` regardless of platform.
  /// Those are phone performance choices that a desktop GPU doesn't need, and
  /// `dither=no` alone visibly bands dark gradients. The caller re-applies any
  /// custom mpv.conf afterwards, so a user who set these keys themselves still
  /// wins.
  Future<void> _applyDesktopRenderQuality(NativePlayer native) async {
    await _nativeSetProperty(native, 'dither', 'fruit');
    await _nativeSetProperty(native, 'dither-depth', 'auto');
    await _nativeSetProperty(native, 'scale', 'spline36');
    await _nativeSetProperty(native, 'dscale', 'mitchell');
    await _nativeSetProperty(native, 'cscale', 'spline36');
    await _nativeSetProperty(native, 'sigmoid-upscaling', 'yes');
    // Dynamic peak detection, which is what makes HDR10+ and Dolby Vision
    // dynamic metadata worth anything when tone-mapping down.
    await _nativeSetProperty(native, 'hdr-compute-peak', 'yes');
    await _nativeSetProperty(native, 'tone-mapping', 'bt.2390');
  }

  Future<void> _applyLinuxHwdecFallbackIfNeeded(
    Media media, {
    required bool openPaused,
  }) async {
    if (!PlatformDetection.isLinux || !_hwDecodingEnabled) {
      return;
    }
    if (openPaused) {
      return;
    }
    // The surface renders instead of the texture, so the texture's first
    // frame never comes and would read as a decoder failure.
    if (hdrOutput.isEngaged) {
      return;
    }
    if (_prefs.get(UserPreferences.customMpvConfEnabled)) {
      return;
    }
    try {
      await _videoController!.waitUntilFirstFrameRendered.timeout(
        _linuxHwdecFirstFrameTimeout,
      );
      return;
    } on TimeoutException {
      // Engaged while this was waiting.
      if (hdrOutput.isEngaged) return;
      var hasVideoTrack = _player.state.tracks.video.isNotEmpty;
      if (!hasVideoTrack) {
        try {
          final tracks = await _player.stream.tracks
              .firstWhere((t) => t.video.isNotEmpty)
              .timeout(const Duration(milliseconds: 800));
          hasVideoTrack = tracks.video.isNotEmpty;
        } catch (_) {}
      }
      if (!hasVideoTrack) {
        return;
      }
      try {
        final native = _player.platform as NativePlayer;
        await _nativeSetProperty(native, 'hwdec', 'no');

        final resumePosition = _player.state.position;
        await _player.open(media, play: false);
        if (resumePosition > Duration.zero) {
          await _player.seek(resumePosition);
        }
        await _player.play();
      } catch (_) {}
    } catch (_) {}
  }

  /// A PipeWire output that can't take a bitstream leaves the audio silent:
  /// the bundled mpv 0.37 has no SPDIF in its PipeWire driver and can stall
  /// at the start, and 0.41 keeps reopening an output that refuses the format
  /// while the video plays on. Decoding the track brings the sound back.
  /// audio-spdif then stays empty until the passthrough settings change, so
  /// the next file doesn't go silent the same way.
  Future<void> _applyLinuxPassthroughFallbackIfNeeded(int generation) async {
    if (!PlatformDetection.isLinux ||
        !_prefs.get(UserPreferences.passthroughSilentFallback)) {
      return;
    }
    final spdif = _appliedAudioPassthroughProperties?['audio-spdif'] ?? '';
    if (spdif.isEmpty) return;
    final native = _player.platform;
    if (native is! NativePlayer) return;
    // Only the latest check counts, so a quick second track switch isn't
    // judged by the first switch's timer.
    final check = ++_linuxPassthroughCheck;
    String? format;
    // mpv has no audio position while no output plays the bitstream. A seek
    // or a reopened output only clears it for a moment, so check twice.
    for (final wait in const [
      _linuxPassthroughStartTimeout,
      Duration(milliseconds: 500),
    ]) {
      await Future<void>.delayed(wait);
      if (!_ownsPlayback(generation) || check != _linuxPassthroughCheck) {
        return;
      }
      format = await _tryNativeGetProperty(native, 'audio-params/format');
      if (format == null || !format.startsWith('spdif')) return;
      if (_player.state.buffering) {
        // mpv leaves a cache pause by itself, with no resume or track switch
        // to start another check, so check again once it has.
        try {
          await _player.stream.buffering.firstWhere((b) => !b);
        } catch (_) {
          return;
        }
        if (check == _linuxPassthroughCheck) {
          unawaited(_applyLinuxPassthroughFallbackIfNeeded(generation));
        }
        return;
      }
      if (await _tryNativeGetProperty(native, 'pause') != 'no' ||
          await _tryNativeGetProperty(native, 'paused-for-cache') != 'no' ||
          await _tryNativeGetProperty(native, 'audio-pts') != null) {
        return;
      }
      // A slow start also has no audio position yet, but its output is open
      // and the video waits for it. Silent output either plays the video on
      // (0.41) or stalls with no output at all (0.37).
      if (await _tryNativeGetProperty(native, 'core-idle') != 'no' &&
          await _tryNativeGetProperty(native, 'current-ao') != null) {
        return;
      }
    }
    if (!_ownsPlayback(generation) ||
        check != _linuxPassthroughCheck ||
        !_prefs.get(UserPreferences.passthroughSilentFallback)) {
      return;
    }
    debugPrint('[audio] $format output never played, decoding instead');
    await _nativeSetProperty(native, 'audio-spdif', '');
    // Before mpv 0.41, audio-spdif only takes effect once the audio decoder
    // is recreated, which selecting the track again does. Queued with
    // setAudioTrack so a track the viewer picks meanwhile isn't undone.
    await _queueAudioTrackChange(() async {
      final aid = await _tryNativeGetProperty(native, 'aid');
      if (aid == null || !_ownsPlayback(generation)) return;
      await _nativeSetProperty(native, 'aid', 'no');
      await _nativeSetProperty(native, 'aid', aid);
    });
  }

  int _linuxPassthroughCheck = 0;

  Future<void> _audioTrackChanges = Future<void>.value();

  Future<void> _queueAudioTrackChange(Future<void> Function() change) {
    final next = _audioTrackChanges.then((_) => change());
    _audioTrackChanges = next.catchError((_) {});
    return next;
  }

  /// Maps the effective passthrough codec set to mpv spdif names. Downmixing
  /// decodes everything locally, so it empties the set.
  static List<String> passthroughCodecsFromSet(
    Set<PassthroughCodec> codecs, {
    required bool downmixToStereo,
  }) {
    if (downmixToStereo) {
      return const <String>[];
    }

    final names = <String>[];
    if (codecs.contains(PassthroughCodec.ac3)) {
      names.add('ac3');
    }
    if (codecs.contains(PassthroughCodec.eac3)) {
      names.add('eac3');
    }
    if (codecs.contains(PassthroughCodec.dtsHd)) {
      names.add('dts-hd');
    } else if (codecs.contains(PassthroughCodec.dtsCore)) {
      names.add('dts');
    }
    if (codecs.contains(PassthroughCodec.trueHd)) {
      names.add('truehd');
    }
    return names;
  }

  @visibleForTesting
  static Map<String, String> passthroughMpvPropertiesFromSet(
    Set<PassthroughCodec> codecs, {
    required bool downmixToStereo,
    required bool includeAudioExclusive,
  }) {
    final names = passthroughCodecsFromSet(
      codecs,
      downmixToStereo: downmixToStereo,
    );

    final properties = <String, String>{'audio-spdif': names.join(',')};
    if (includeAudioExclusive) {
      properties['audio-exclusive'] = names.isNotEmpty ? 'yes' : 'no';
    }
    return properties;
  }

  Future<void> _applyAudioPassthroughOptions() async {
    if (_player.platform is! NativePlayer) {
      return;
    }

    try {
      final native = _player.platform as NativePlayer;
      final properties = passthroughMpvPropertiesFromSet(
        passthroughCodecsFor(_prefs),
        downmixToStereo: _prefs.get(UserPreferences.downmixToStereo),
        // Windows needs exclusive mode to bitstream. PipeWire can't link an
        // exclusive stream while anything else plays, so Linux goes silent.
        includeAudioExclusive: PlatformDetection.isWindows,
      );

      if (mapEquals(_appliedAudioPassthroughProperties, properties)) {
        return;
      }
      // A check still sampling would judge, and clear, the old setting.
      ++_linuxPassthroughCheck;

      var allApplied = true;

      for (final entry in properties.entries) {
        final key = entry.key;
        final value = entry.value;

        final setOk = await _tryNativeSetProperty(native, key, value);
        if (setOk) {
          continue;
        }

        final commandOk = await _tryNativeCommand(native, [
          'set_property',
          key,
          value,
        ]);
        if (!commandOk) {
          allApplied = false;
        }
      }

      if (allApplied) {
        _appliedAudioPassthroughProperties = Map<String, String>.from(
          properties,
        );
      } else {
        _appliedAudioPassthroughProperties = null;
      }
      // The new setting can be just as silent, so check it again.
      unawaited(_applyLinuxPassthroughFallbackIfNeeded(_playbackGeneration));
    } catch (_) {}
  }

  /// Sizes the video texture to the crop, and on desktop to no more than the
  /// window shows. mpv otherwise draws at the source size, so a 4K title in
  /// a 1080p window renders four times the pixels Flutter then scales away.
  Future<void> _sizeTexture() async {
    final controller = _videoController;
    if (controller == null || _isDisposed) return;
    final crop = _letterboxCropper.geometry?.rect;
    (int?, int?) size = (crop?.w, crop?.h);
    final params = _decodedVideoParams;
    // mpv reports the stored size; a quarter turn shows it the other way up.
    final turned = params?.rotate == 90 || params?.rotate == 270;
    final width = crop?.w ?? (turned ? params?.dh : params?.dw);
    final height = crop?.h ?? (turned ? params?.dw : params?.dh);
    final window = PlatformDispatcher.instance.implicitView?.physicalSize;
    if ((PlatformDetection.isWindows || PlatformDetection.isLinux) &&
        width != null &&
        height != null &&
        window != null) {
      // A minimised window has no size; keep the texture until it's back.
      if (window.isEmpty) return;
      size =
          cappedTextureSize(width: width, height: height, window: window) ??
          size;
    }
    try {
      await controller.setSize(width: size.$1, height: size.$2);
    } catch (_) {
      // The controller can be torn down while a resize is in flight.
    }
    _refreshSubtitleFontSize();
    // The font size can change with the window's shape, after the resize's
    // own measurement, and nothing measures again while paused.
    _scheduleSecondaryRemeasure();
  }

  /// The smallest texture that still covers [window], or null when the
  /// source is no bigger than that. Covering rather than fitting means Zoom
  /// to Fill and Stretch never have to enlarge it.
  @visibleForTesting
  static (int, int)? cappedTextureSize({
    required int width,
    required int height,
    required Size window,
  }) {
    if (width <= 0 || height <= 0 || window.isEmpty) return null;
    final scaleX = window.width / width;
    final scaleY = window.height / height;
    final scale = scaleX > scaleY ? scaleX : scaleY;
    if (scale >= 1) return null;
    return ((width * scale).round(), (height * scale).round());
  }

  Future<void> _configureLetterboxCropper() async {
    final seconds = _prefs.get(UserPreferences.cropBlackBarsIntervalSeconds);
    await _letterboxCropper.setRecropInterval(Duration(seconds: seconds));
    await _letterboxCropper.setEnabled(
      _prefs.get(UserPreferences.cropBlackBars),
    );
  }

  void _onPreferencesChanged() {
    if (_isDisposed) {
      return;
    }

    unawaited(_configureLetterboxCropper());
    // The player shows a changed saved delay right away, so apply it now too.
    if (audioDelayBaseSeconds != _appliedAudioDelayBaseSeconds) {
      unawaited(_applyAudioDelay());
    }

    if (_audioPassthroughApplyInProgress) {
      _audioPassthroughApplyQueued = true;
      return;
    }

    _audioPassthroughApplyInProgress = true;
    unawaited(_drainAudioPassthroughApplyQueue());
  }

  Future<void> _applyNightMode() async {
    final native = _player.platform;
    if (native is! NativePlayer) return;
    await _nativeCommand(native, ['af', 'remove', _nightModeLabel]);
    if (_nightModeOn(_prefs)) {
      await _nativeCommand(native, ['af', 'add', nightModeFilter]);
    }
  }

  Future<void> _drainAudioPassthroughApplyQueue() async {
    try {
      do {
        _audioPassthroughApplyQueued = false;
        await _applyAudioPassthroughOptions();
      } while (_audioPassthroughApplyQueued && !_isDisposed);
    } finally {
      _audioPassthroughApplyInProgress = false;
    }
  }

  /// [force] re-applies even when the same file was applied already. Handing
  /// mpv the native HDR window resets a batch of render options, so the user's
  /// conf has to be laid back over the top; the path/mtime cache would
  /// otherwise skip it and their values would be gone for the session.
  Future<void> _applyCustomMpvConfIfEnabled({bool force = false}) async {
    if (!PlatformDetection.isDesktop && !PlatformDetection.isAndroid) {
      return;
    }
    if (!_prefs.get(UserPreferences.customMpvConfEnabled)) {
      return;
    }
    if (_player.platform is! NativePlayer) {
      return;
    }

    try {
      final path = await _resolveCustomMpvConfPath();
      if (path == null) {
        return;
      }

      final file = File(path);
      if (!await file.exists()) {
        return;
      }
      final length = await file.length();
      if (length > 256 * 1024) {
        return;
      }

      final stat = await file.stat();
      if (!force &&
          _appliedCustomMpvConfPath == path &&
          _appliedCustomMpvConfMtime == stat.modified) {
        return;
      }

      final parsedEntries = await _loadParsedMpvConf(
        path: path,
        file: file,
        modified: stat.modified,
        length: length,
      );
      final native = _player.platform as NativePlayer;
      final unsafeAdvanced = _prefs.get(
        UserPreferences.customMpvConfUnsafeAdvanced,
      );

      var replacedAf = false;
      for (final parsed in parsedEntries) {
        final key = parsed.$1;
        final value = parsed.$2;

        if (_deniedMpvKeys.contains(key) ||
            _deniedMpvPrefixes.any((prefix) => key.startsWith(prefix))) {
          continue;
        }
        if (_protectedMpvKeys.contains(key)) {
          continue;
        }
        if (!_isAllowedMpvKey(key, unsafeAdvanced: unsafeAdvanced)) {
          continue;
        }

        try {
          await _nativeSetProperty(native, key, value);
        } catch (_) {}
        if (key == 'af') replacedAf = true;
      }
      // An af line replaces the whole chain, so the night filter has to go
      // back on.
      if (replacedAf) await _applyNightMode();
      // The surface is tagged for the targets media_kit set, and a target-*
      // line here would have mpv render for different ones.
      if (PlatformDetection.isLinux) await hdrOutput.window.retarget();

      _appliedCustomMpvConfPath = path;
      _appliedCustomMpvConfMtime = stat.modified;
    } catch (_) {}
  }

  Future<List<(String, String)>> _loadParsedMpvConf({
    required String path,
    required File file,
    required DateTime modified,
    required int length,
  }) async {
    final cached = _parsedMpvConfCache[path];
    if (cached != null &&
        cached.modified == modified &&
        cached.length == length) {
      return cached.entries;
    }

    final content = await file.readAsString();
    final immutable = List<(String, String)>.unmodifiable(
      parseMpvConf(content),
    );
    _parsedMpvConfCache[path] = _ParsedMpvConfCacheEntry(
      modified: modified,
      length: length,
      entries: immutable,
    );
    return immutable;
  }

  Future<String?> _resolveCustomMpvConfPath() async {
    final configured = _prefs.get(UserPreferences.customMpvConfPath).trim();
    if (configured.isNotEmpty) {
      return configured;
    }

    try {
      final support = await getApplicationSupportDirectory();
      final candidate = File('${support.path}/mpv.conf');
      if (await candidate.exists()) {
        return candidate.path;
      }
    } catch (_) {}

    try {
      final local = File('${Directory.current.path}/mpv.conf');
      if (await local.exists()) {
        return local.path;
      }
    } catch (_) {}

    return null;
  }

  @visibleForTesting
  static List<(String, String)> parseMpvConf(String content) {
    final entries = <(String, String)>[];
    var inProfile = false;
    for (final rawLine in content.split('\n')) {
      final line = rawLine.trim();
      // Keys under [name] belong to an mpv profile, which only applies when
      // that profile is used. [default] or [] goes back to the top level.
      // Like mpv, the name runs to the first ], before any # comment.
      final close = line.startsWith('[') ? line.indexOf(']') : -1;
      if (close > 0) {
        final name = line.substring(1, close);
        inProfile = name.isNotEmpty && name != 'default';
        continue;
      }
      if (inProfile) continue;
      final parsed = _parseMpvConfLine(line);
      if (parsed != null) {
        entries.add(parsed);
      }
    }
    return entries;
  }

  static (String, String)? _parseMpvConfLine(String line) {
    final trimmed = line.trim();
    if (trimmed.isEmpty || trimmed.startsWith('#')) {
      return null;
    }

    final noComment = _stripInlineComment(trimmed);
    if (noComment.isEmpty) {
      return null;
    }

    var rawKey = '';
    String? rawValue;

    final eq = noComment.indexOf('=');
    if (eq >= 0) {
      rawKey = noComment.substring(0, eq).trim();
      rawValue = noComment.substring(eq + 1).trim();
    } else {
      final ws = noComment.indexOf(RegExp(r'\s+'));
      if (ws < 0) {
        rawKey = noComment;
      } else {
        rawKey = noComment.substring(0, ws).trim();
        rawValue = noComment.substring(ws).trim();
      }
    }

    if (rawKey.isEmpty) {
      return null;
    }

    var key = rawKey.toLowerCase();
    var value = (rawValue == null || rawValue.isEmpty) ? 'yes' : rawValue;
    // mpv drops one pair of quotes around a value.
    if (value.length >= 2 &&
        (value[0] == '"' || value[0] == "'") &&
        value.endsWith(value[0])) {
      value = value.substring(1, value.length - 1);
    }

    if (key.startsWith('no-') && (rawValue == null || rawValue.isEmpty)) {
      key = key.substring(3);
      value = 'no';
    }

    return (key, value);
  }

  static String _stripInlineComment(String input) {
    var inSingleQuote = false;
    var inDoubleQuote = false;
    for (var i = 0; i < input.length; i++) {
      final ch = input[i];
      if (ch == '"' && !inSingleQuote) {
        inDoubleQuote = !inDoubleQuote;
        continue;
      }
      if (ch == '\'' && !inDoubleQuote) {
        inSingleQuote = !inSingleQuote;
        continue;
      }
      if (!inSingleQuote && !inDoubleQuote && ch == '#') {
        return input.substring(0, i).trimRight();
      }
    }
    return input;
  }

  bool _isAllowedMpvKey(String key, {required bool unsafeAdvanced}) {
    if (_allowedMpvKeys.contains(key) ||
        _allowedMpvPrefixes.any((prefix) => key.startsWith(prefix))) {
      return true;
    }
    if (unsafeAdvanced &&
        (_advancedMpvKeys.contains(key) ||
            _advancedMpvPrefixes.any((prefix) => key.startsWith(prefix)))) {
      return true;
    }
    return false;
  }

  static const Set<String> _protectedMpvKeys = {
    'aid',
    'sid',
    'vid',
    'sub-visibility',
    'sub-ass',
    'sub-ass-override',
    'sub-delay',
    'audio-delay',
    'network-timeout',
    'sub-fonts-dir',
    'sub-font',
  };

  static const Set<String> _deniedMpvKeys = {
    'script',
    'scripts',
    'script-opts',
    'load-scripts',
    'include',
    'profile',
    'input-conf',
  };

  static const List<String> _deniedMpvPrefixes = ['script-', 'ipc-'];

  static const Set<String> _allowedMpvKeys = {
    'scale',
    'cscale',
    'dscale',
    'sigmoid-upscaling',
    'deband',
    'interpolation',
    'tscale',
    'video-sync',
    'tone-mapping',
    'tone-mapping-param',
    // Removed in mpv 0.37, but Android still bundles a 0.36 build.
    'tone-mapping-mode',
    'gamut-mapping-mode',
    'target-trc',
    'target-prim',
    'target-peak',
    'target-contrast',
    // Tags the swapchain's colorspace, which is what HDR passthrough rides on.
    // Only the contexts that own their swapchain (d3d11, winvk, wayland) act on
    // it, so it is inert on the Flutter texture path and harmless to allow.
    'target-colorspace-hint',
    'target-colorspace-hint-mode',
    'hdr-compute-peak',
    // gpu-api and gpu-context deliberately stay OUT of this list: they belong
    // to the unsafe-advanced tier, and listing them here would bypass that
    // gate on every platform - a wrong gpu-context blacks out all playback.
    'inverse-tone-mapping',
    // media_kit initializes every native platform with dither=no, which bands
    // dark gradients on desktop. Let a conf turn it back on.
    'dither',
    'dither-depth',
    'brightness',
    'contrast',
    'saturation',
    'gamma',
    'sharpen',
    'audio-spdif',
    'audio-channels',
    'audio-normalize-downmix',
    'volume-gain',
    'volume-max',
    'replaygain',
    'replaygain-preamp',
    'replaygain-clip',
    'replaygain-fallback',
    'deinterlace',
    'keep-open',
  };

  static const List<String> _allowedMpvPrefixes = [
    'deband-',
    'glsl-shader',
    'scale-',
    'cscale-',
    'dscale-',
  ];

  static const Set<String> _advancedMpvKeys = {
    'vo',
    'gpu-api',
    'gpu-context',
    'hwdec',
    'audio-exclusive',
    'vf',
    'af',
    'input-ipc-server',
  };

  static const List<String> _advancedMpvPrefixes = [
    'vd-lavc-',
    'demuxer-',
    'cache-',
  ];

  Future<void> _configureAppleMobileLibassFont() async {
    if (!PlatformDetection.isIOS || _didConfigureAppleMobileLibassFont) {
      return;
    }
    try {
      final supportDirectory = await getApplicationSupportDirectory();
      final fontsDirectory = Directory(
        '${supportDirectory.path}/moonfin-subfonts',
      );
      await fontsDirectory.create(recursive: true);

      final fontFile = File(
        '${fontsDirectory.path}/${_libassFontAsset.split('/').last}',
      );
      if (!await fontFile.exists()) {
        final data = await rootBundle.load(_libassFontAsset);
        await fontFile.writeAsBytes(data.buffer.asUint8List(), flush: true);
      }

      await _copyBundledScriptFonts(fontsDirectory);

      final native = _player.platform as NativePlayer;
      await _nativeSetProperty(native, 'sub-fonts-dir', fontsDirectory.path);
      await _nativeSetProperty(native, 'sub-font', _libassFontFamily);
      await _nativeSetProperty(native, 'sub-ass', 'yes');
      await _nativeSetProperty(native, 'sub-visibility', 'yes');
      _didConfigureAppleMobileLibassFont = true;
    } catch (_) {}
  }

  static const String _subtitleFontAssetDir = 'assets/subtitle_fonts';

  Future<void> _copyBundledScriptFonts(Directory fontsDirectory) async {
    try {
      final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
      final assets = manifest.listAssets().where(
        (asset) => asset.startsWith('$_subtitleFontAssetDir/'),
      );
      for (final asset in assets) {
        final name = asset.split('/').last;
        final target = File('${fontsDirectory.path}/$name');
        if (await target.exists()) continue;
        final data = await rootBundle.load(asset);
        await target.writeAsBytes(data.buffer.asUint8List(), flush: true);
      }
    } catch (_) {}
  }

  static const List<String> _androidScriptFontPrefixes = [
    'NotoNaskhArabic',
    'NotoSansArabic',
    'NotoSansDevanagari',
    'NotoSansBengali',
    'NotoSansTamil',
    'NotoSansTelugu',
    'NotoSansKannada',
    'NotoSansMalayalam',
    'NotoSansGujarati',
    'NotoSansGurmukhi',
    'NotoSansOriya',
    'NotoSansSinhala',
    'NotoSansThai',
    'NotoSansLao',
    'NotoSansKhmer',
    'NotoSansMyanmar',
    'NotoSansHebrew',
    'NotoSansGeorgian',
    'NotoSansArmenian',
    'NotoSansEthiopic',
    'NotoSansSymbols',
    'NotoSansSymbols2',
    'NotoSansMath',
    'NotoMusic',
  ];

  Future<void> _configureAndroidLibassFonts() async {
    if (!PlatformDetection.isAndroid || _didConfigureAndroidLibassFonts) {
      return;
    }
    if (_player.platform is! NativePlayer) return;
    try {
      final native = _player.platform as NativePlayer;
      final fontsDirPath =
          ((await (native as dynamic).getProperty('sub-fonts-dir')) as String)
              .trim();
      if (fontsDirPath.isEmpty) return;
      final fontsDir = Directory(fontsDirPath);
      if (!await fontsDir.exists()) return;

      final systemFonts = Directory('/system/fonts');
      if (!await systemFonts.exists()) return;
      final systemFiles = systemFonts.listSync().whereType<File>().toList();

      for (final prefix in _androidScriptFontPrefixes) {
        final source = _firstScriptFont(systemFiles, prefix);
        if (source == null) continue;
        final name = source.path.split('/').last;
        final target = File('${fontsDir.path}/$name');
        if (await target.exists()) continue;
        await target.writeAsBytes(await source.readAsBytes(), flush: true);
      }
      _didConfigureAndroidLibassFonts = true;
    } catch (_) {}
  }

  // Match by filename prefix, but the following character must not be a digit so
  // "NotoSansSymbols" does not swallow "NotoSansSymbols2".
  static File? _firstScriptFont(List<File> fonts, String prefix) {
    final lowerPrefix = prefix.toLowerCase();
    for (final font in fonts) {
      final name = font.path.split('/').last;
      if (!name.toLowerCase().startsWith(lowerPrefix)) continue;
      if (name.length > prefix.length) {
        final next = name.codeUnitAt(prefix.length);
        if (next >= 0x30 && next <= 0x39) continue;
      }
      return font;
    }
    return null;
  }

  Future<void> _applyAssOverrideMode() async {
    try {
      final native = _player.platform as NativePlayer;
      final assEnabled = _prefs.get(UserPreferences.assDirectPlay);
      // Scale keeps the authored ASS styling and only applies sub-scale. At
      // the default size the track stays exactly as authored.
      await _nativeSetProperty(
        native,
        'sub-ass-override',
        !assEnabled ? 'force' : (_assSubtitleScale == 1 ? 'no' : 'scale'),
      );
      await _writeSubtitleFontSize(native);
    } catch (_) {}
  }

  // The size setting as a multiple of an ASS track's own sizes. Both subtitle
  // profiles default to 20, which leaves the track as authored.
  double get _assSubtitleScale =>
      _primaryIsAssSubtitle && _prefs.get(UserPreferences.assDirectPlay)
      ? (_lastFontSize ?? 20) / 20
      : 1;

  Future<void> _notifyNativeHandleReady() async {
    final onNativeHandleReady = _onNativeHandleReady;
    if (_didNotifyNativeHandle || onNativeHandleReady == null) {
      return;
    }
    if (_player.platform is! NativePlayer) {
      return;
    }
    try {
      final handle = await _player.handle;
      await onNativeHandleReady(handle);
      _didNotifyNativeHandle = true;
    } catch (_) {}
  }

  @override
  Future<void> resume() async {
    await _player.play();
    // A source opened paused only meets its passthrough output now.
    unawaited(_applyLinuxPassthroughFallbackIfNeeded(_playbackGeneration));
  }

  @override
  Future<void> pause() async {
    await _player.pause();
  }

  @override
  Future<void> stop() async {
    ++_playbackGeneration;
    _resetSubtitleState();
    _setSelectedExternalSubtitle(null);
    _isStale = true;
    // An earlier open() may still emit playing=true before stop() finishes.
    _liveStartupGate = false;
    await _player.stop();
    await _standDownOrphanedNativeWindow();
  }

  Future<void> setVideoEnabled(bool enabled) async {
    try {
      final native = _player.platform as NativePlayer;
      await _nativeSetProperty(native, 'vid', enabled ? 'auto' : 'no');
    } catch (_) {}
  }

  @override
  Future<void> seekTo(Duration position) async {
    final generation = _playbackGeneration;
    await _player.seek(position);
    if (!_ownsPlayback(generation)) return;
    if (_pgsSelection != null) unawaited(_pgsCrop.afterSeek(position));
    _resetPrimarySubtitlePlacement();
    await _refreshStackedSecondaryPosition(force: true);
  }

  @override
  Duration get position {
    _updateStaleState();
    return _isStale ? Duration.zero : _player.state.position;
  }

  @override
  Duration get duration {
    _updateStaleState();
    return _isStale ? Duration.zero : _player.state.duration;
  }

  @override
  Duration get buffer {
    _updateStaleState();
    return _isStale ? Duration.zero : _player.state.buffer;
  }

  @override
  bool get isPlaying {
    _updateStaleState();
    return _isStale ? false : _player.state.playing;
  }

  @override
  bool get isBuffering {
    _updateStaleState();
    return _isStale ? false : _player.state.buffering;
  }

  @override
  double get playbackSpeed => _player.state.rate;

  @override
  Stream<Duration> get positionStream => _player.stream.position.map((pos) {
    _updateStaleState();
    return _isStale ? Duration.zero : pos;
  });

  @override
  Stream<Duration> get durationStream => _player.stream.duration.map((dur) {
    _updateStaleState();
    return _isStale ? Duration.zero : dur;
  });

  @override
  Stream<Duration> get bufferStream => _player.stream.buffer.map((buf) {
    _updateStaleState();
    return _isStale ? Duration.zero : buf;
  });

  @override
  Stream<bool> get playingStream => _playingStream;

  @override
  Stream<bool> get bufferingStream => _bufferingStream;

  @override
  Stream<bool> get completedStream => _player.stream.completed.map((completed) {
    _updateStaleState();
    return _isStale ? false : completed;
  });

  // Some errors are just the socket dropping mid-stream, like a connection
  // reset or a broken pipe. The reconnect options quietly re-open the stream
  // and playback keeps going, so we don't want these popping up as a fatal
  // "playback failed". Real trouble reaching the stream (connection refused,
  // timed out, 403/404, a TLS error) reads differently and still gets through.
  static bool _isTransientReconnectError(String message) {
    final lower = message.toLowerCase();
    // ffmpeg's socket read or write dropped mid-stream.
    if (lower.contains('ffurl_read') || lower.contains('ffurl_write')) {
      return true;
    }
    // How most platforms word a dropped connection.
    if (lower.contains('connection reset') ||
        lower.contains('connection abort') ||
        lower.contains('broken pipe')) {
      return true;
    }
    // Windows reports the same drops as hex codes. 0xffffd8ba is WSAECONNRESET
    // (10054) and 0xffffd8bb is WSAECONNABORTED (10053).
    if (lower.contains('0xffffd8ba') || lower.contains('0xffffd8bb')) {
      return true;
    }
    return false;
  }

  /// mpv 0.41 logs these when the frame sampler's software screenshot meets
  /// a frame libswscale can't read. Playback is fine, so they're dropped
  /// while a sample is in flight. At any other time they're real errors.
  bool _isScreenshotScalerNoise(String message) {
    if (!_letterboxHost.sampledRecently) return false;
    final lower = message.toLowerCase();
    return lower.contains('libswscale initialization failed') ||
        lower.contains('not supported by libswscale');
  }

  // A subtitle that fails to load leaves the video playing, so it's reported
  // apart from video errors and the manager only logs it.
  Map<String, dynamic> _errorEvent(String message) {
    final subtitleUrl = externalSubtitleInError(
      message,
      _externalSubtitles.keys,
    );
    if (subtitleUrl == null) return {'event': 'error', 'message': message};
    return {
      'event': 'subtitleError',
      'message':
          'Could not load subtitle file: ${subtitleUrl.split('?').first}',
    };
  }

  // mpv names the failed file in its error, sometimes decoded, so the match
  // uses the URL without its query.
  @visibleForTesting
  static String? externalSubtitleInError(
    String message,
    Iterable<String> subtitleUrls,
  ) {
    for (final url in subtitleUrls) {
      final withoutQuery = url.split('?').first;
      if (withoutQuery.isEmpty) continue;
      if (message.contains(withoutQuery)) return url;
      try {
        if (message.contains(Uri.decodeFull(withoutQuery))) return url;
      } catch (_) {
        // A % that isn't a valid escape, like one in a local filename.
      }
    }
    return null;
  }

  @override
  Stream<Map<String, dynamic>>? get errorStream => _player.stream.error
      .where(
        (err) =>
            !_isTransientReconnectError(err) && !_isScreenshotScalerNoise(err),
      )
      .map(_errorEvent);

  @override
  Future<void> setPlaybackSpeed(double speed) async {
    if (PlatformDetection.isAndroid && PlatformDetection.isTV) {
      try {
        final native = _player.platform as NativePlayer;
        final speedValue = speed.toString();
        final setOk = await _tryNativeSetProperty(native, 'speed', speedValue);
        if (!setOk) {
          await _tryNativeCommand(native, [
            'set_property',
            'speed',
            speedValue,
          ]);
        }
        return;
      } catch (_) {}
    }
    await _player.setRate(speed);
  }

  @override
  Future<void> setAudioTrack(int mpvTrackId) {
    final generation = _playbackGeneration;
    // A change still queued when another source opens was meant for the old
    // one, and its ordinal would pick a track in the new one.
    final change = _queueAudioTrackChange(() async {
      if (_ownsPlayback(generation)) await _setAudioTrack(mpvTrackId);
    });
    unawaited(_applyLinuxPassthroughFallbackIfNeeded(generation));
    return change;
  }

  Future<void> _setAudioTrack(int mpvTrackId) async {
    if (mpvTrackId < 1) return;
    try {
      final native = _player.platform as NativePlayer;
      // The incoming value is a 1-based position among the stream's audio
      // tracks, not an mpv aid, so resolve it against the live track list
      // like the subtitle path does (aids can have gaps or a shifted origin).
      final trackList = await _tryNativeGetProperty(native, 'track-list');
      final audioEntries = _extractTrackEntries(trackList, type: 'audio');
      if (audioEntries.isNotEmpty && mpvTrackId > audioEntries.length) {
        // The position doesn't exist in this stream (e.g. a stale Jellyfin
        // ordinal against a single-track transcode); selecting a nonexistent
        // aid would mute playback.
        return;
      }
      final aidToApply = audioEntries.isNotEmpty
          ? audioEntries[mpvTrackId - 1].id.toString()
          : mpvTrackId.toString();

      AudioTrack? match;
      for (final t in _player.state.tracks.audio) {
        if (t.id == aidToApply) {
          match = t;
          break;
        }
      }
      if (match != null) {
        await _player.setAudioTrack(match);
      } else {
        await _player.setAudioTrack(AudioTrack(aidToApply, null, null));
      }
      final aidAfter = await _tryNativeGetProperty(native, 'aid');
      if (aidAfter != aidToApply) {
        await _nativeSetProperty(native, 'aid', aidToApply);
      }
    } catch (_) {}
  }

  @override
  int? get activeSubtitleTrackIndex {
    if (_player.platform is! NativePlayer) {
      return null;
    }
    try {
      final active = _player.state.track.subtitle;
      if (active.id == 'no') {
        return -1;
      }
      if (active.id == 'auto') {
        return null;
      }
      // An active CC track isn't a server-stream selection, so the server
      // menu shows nothing selected, the same as the other backends.
      if (_isCcSid(active.id)) {
        return -1;
      }
      final subtitleTracks = _player.state.tracks.subtitle;
      final playableSubtitleTracks = subtitleTracks
          .where((t) => t.id != 'auto' && t.id != 'no' && !_isCcSid(t.id))
          .toList();
      final original = _pgsCrop.originalSid(active.id);
      final idx = playableSubtitleTracks.indexWhere((t) => t.id == original);
      if (idx >= 0) {
        return idx + 1;
      }
    } catch (_) {}
    return null;
  }

  @override
  Future<int?> getActiveSubtitleTrackIndexAsync() async =>
      activeSubtitleTrackIndex;

  static void _subtitleDebug(String message) {
    if (kDebugMode) {
      debugPrint('[subtitle_mpv] $message');
    }
  }

  static bool _isAssSubtitleCodec(String? codec) {
    final normalized = codec?.trim().toLowerCase();
    return normalized == 'ass' || normalized == 'ssa';
  }

  @override
  Future<void> setSubtitleTrack(
    int mpvTrackId, {
    bool isBitmapSubtitle = false,
    String? subtitleCodec,
    bool isExternalSubtitle = false,
    String? externalSubtitleUrl,
  }) async {
    if (mpvTrackId < 1) return;
    final generation = ++_subtitleSelectionGeneration;
    _pendingEmbeddedSubtitle = null;
    bool isCurrentSelection() => _isLatestSubtitleSelection(generation);
    final pgsUrl = isExternalSubtitle
        ? (externalSubtitleUrl == _externalPgsUrl ? externalSubtitleUrl : null)
        : _pgsUrls[mpvTrackId];
    if (_pgsSelection != null || _pgsCrop.cachedUrl != null) {
      final sameTrack = pgsUrl != null &&
          pgsUrl == (_pgsSelection?.url ?? _pgsCrop.cachedUrl);
      _pgsSelection = null;
      await _pgsCrop.clear(keepSource: sameTrack);
      if (!isCurrentSelection()) return;
    }
    _setSelectedExternalSubtitle(
      isExternalSubtitle ? externalSubtitleUrl : null,
    );
    _subtitlesDisabled = false;
    final usedTopFallback = _primaryUsesTopFallback;
    _primaryIsBitmapSubtitle = isBitmapSubtitle;
    _primaryIsAssSubtitle = _isAssSubtitleCodec(subtitleCodec);
    if (usedTopFallback != _primaryUsesTopFallback) {
      _resetPrimarySubtitlePlacement();
    }
    try {
      final native = _player.platform as NativePlayer;
      final trackListBefore = await _tryNativeGetProperty(native, 'track-list');
      if (!isCurrentSelection()) return;
      // The CC track mpv creates from in-video captions has no server stream,
      // so it must not shift the positions this mapping hands out.
      final subEntries = _extractTrackEntries(
        trackListBefore,
        type: 'sub',
      ).where((e) => !_isClosedCaptionCodec(e.codec)).toList();

      // Resolve the 1-based position to a real mpv sid. External tracks are
      // matched by the URL they were sub-added from, so a scrambled add order
      // (external added before a slow embedded demux finished) can't select
      // the wrong track. Embedded positions count only demuxed tracks for the
      // same reason.
      final String? sidToApply;
      if (isExternalSubtitle) {
        sidToApply = externalSubtitleUrl == null
            ? null
            : _externalSubtitleSid(
                trackListBefore,
                _subtitlePath(externalSubtitleUrl),
              );
      } else {
        final embedded = subEntries.where((e) => !e.external).toList();
        sidToApply = mpvTrackId <= embedded.length
            ? embedded[mpvTrackId - 1].id.toString()
            : null;
      }
      // A track that isn't there stays off. Falling back to a list position
      // can land on another language.
      if (sidToApply == null) {
        _resetPrimarySubtitlePlacement();
        if (!isExternalSubtitle) {
          _pendingEmbeddedSubtitle = (
            ordinal: mpvTrackId,
            generation: generation,
            select: () => setSubtitleTrack(
              mpvTrackId,
              isBitmapSubtitle: isBitmapSubtitle,
              subtitleCodec: subtitleCodec,
            ),
          );
        }
        await _player.setSubtitleTrack(SubtitleTrack.no());
        if (!isCurrentSelection()) return;
        await _nativeSetProperty(native, 'sid', 'no');
        if (!isCurrentSelection()) return;
        // Recheck after registering: discovery may have completed while the
        // original track-list read was in flight.
        if (!isExternalSubtitle) {
          unawaited(_retryPendingEmbeddedSubtitle());
        }
        if (isExternalSubtitle && externalSubtitleUrl != null) {
          // The shared download already owns its bounded gateway retries.
          if (externalSubtitleUrl == _pgsCrop.cachedUrl) {
            _setSubtitleLoading(false);
            return;
          }
          Future<void> selectTrack() => setSubtitleTrack(
            mpvTrackId,
            isBitmapSubtitle: isBitmapSubtitle,
            subtitleCodec: subtitleCodec,
            isExternalSubtitle: true,
            externalSubtitleUrl: externalSubtitleUrl,
          );
          if (_externalSubtitles[externalSubtitleUrl]?.sourceGeneration !=
              _pendingSubtitleChoice.source) {
            _pendingSubtitleChoice.hold(
              externalSubtitleUrl,
              isCurrent: isCurrentSelection,
              select: selectTrack,
            );
          } else {
            unawaited(
              _retryExternalSubtitle(
                externalSubtitleUrl,
                isCurrentSelection: isCurrentSelection,
                selectTrack: selectTrack,
              ),
            );
          }
        }
        return;
      }

      final previousSid = await _tryNativeGetProperty(native, 'sid');
      if (!isCurrentSelection()) return;
      if (previousSid != sidToApply) _resetPrimarySubtitlePlacement();

      // media_kit's own track list can lag behind mpv's, so a track it
      // doesn't know yet is selected by the sid mpv reported.
      final target =
          _player.state.tracks.subtitle
              .where((t) => t.id == sidToApply)
              .firstOrNull ??
          SubtitleTrack(sidToApply, null, null);
      await _player.setSubtitleTrack(target);
      if (!isCurrentSelection()) return;
      var sidAfter = await _tryNativeGetProperty(native, 'sid');
      if (!isCurrentSelection()) return;

      if (sidAfter != sidToApply) {
        await _nativeSetProperty(native, 'sid', sidToApply);
        if (!isCurrentSelection()) return;
        sidAfter = await _tryNativeGetProperty(native, 'sid');
        if (!isCurrentSelection()) return;
      }
      if (sidAfter != sidToApply) {
        await _nativeCommand(native, ['set_property', 'sid', sidToApply]);
        if (!isCurrentSelection()) return;
        sidAfter = await _tryNativeGetProperty(native, 'sid');
        if (!isCurrentSelection()) return;
      }

      // Moonfin never shows a Flutter subtitle overlay (media_kit disables its
      // SubtitleView when libass is on, and it stays hidden otherwise), so mpv
      // has to draw every subtitle including plain text like SRT and VTT.
      await _nativeSetProperty(native, 'sub-visibility', 'yes');
      if (!isCurrentSelection()) return;
      await _nativeSetProperty(native, 'sub-ass', 'yes');
      if (!isCurrentSelection()) return;
      await _applyAssOverrideMode();
      if (!isCurrentSelection()) return;
      if (pgsUrl != null && sidAfter == sidToApply) {
        _pgsSelection = (sid: sidToApply, url: pgsUrl);
        _refreshPgsCrop();
      }
      // Startup can still be waiting on other sub-adds after this file loads.
      // Finish here so the indicator stays visible until its selection is applied.
      if (isExternalSubtitle) _setSubtitleLoading(false);
      _subtitleDebug(
        'set track=$mpvTrackId sid_requested=$sidToApply sid_after=$sidAfter '
        'codec=$subtitleCodec external=$isExternalSubtitle '
        'bitmap=$isBitmapSubtitle mpv_sub_tracks=${subEntries.length}',
      );
    } catch (e) {
      if (isExternalSubtitle && isCurrentSelection()) {
        _setSubtitleLoading(false);
      }
      _subtitleDebug('set track=$mpvTrackId threw: $e');
    } finally {
      if (isCurrentSelection()) {
        await _applyPendingSecondarySubtitle();
        if (isCurrentSelection()) {
          await _refreshStackedSecondaryPosition(force: true);
        }
      }
    }
  }

  String _subtitlePath(String url) =>
      url == _externalPgsUrl ? _externalPgsPath ?? url : url;

  static String? _externalSubtitleSid(String? trackList, String url) {
    for (final entry in _extractTrackEntries(trackList, type: 'sub')) {
      if (entry.external &&
          _externalFilenameMatches(entry.externalFilename, url)) {
        return entry.id.toString();
      }
    }
    return null;
  }

  // Jellyfin can still be extracting a subtitle when mpv gives up on it, so
  // the selected one is added again a few times while it stays selected.
  Future<void> _retryExternalSubtitle(
    String url, {
    required bool Function() isCurrentSelection,
    required Future<void> Function() selectTrack,
  }) async {
    final scheme = Uri.tryParse(url)?.scheme;
    if (scheme != 'http' && scheme != 'https') {
      if (isCurrentSelection() && _isSelectedExternalSubtitle(url)) {
        _setSubtitleLoading(false);
      }
      return;
    }
    if (!_externalSubtitles.containsKey(url)) {
      // The background add hasn't reached this subtitle yet. It stays
      // loading until the held choice selects it.
      return;
    }
    final native = _player.platform as NativePlayer;
    var retries = 0;
    while (true) {
      await _externalSubtitleLoads[url];
      if (!isCurrentSelection()) return;
      final tracks = await _tryNativeGetProperty(native, 'track-list');
      if (!isCurrentSelection()) return;
      if (_externalSubtitleSid(tracks, _subtitlePath(url)) != null) {
        await selectTrack();
        return;
      }
      if (retries++ == _externalSubtitleRetries) {
        if (isCurrentSelection() && _isSelectedExternalSubtitle(url)) {
          _setSubtitleLoading(false);
        }
        return;
      }
      await Future<void>.delayed(_externalSubtitleRetryDelay);
      if (!isCurrentSelection()) return;
      await _addExternalSubtitle(url);
    }
  }

  Future<void> _retryPendingEmbeddedSubtitle() async {
    final pending = _pendingEmbeddedSubtitle;
    if (pending == null || !_isLatestSubtitleSelection(pending.generation)) {
      return;
    }
    final native = _player.platform as NativePlayer;
    final raw = await _tryNativeGetProperty(native, 'track-list');
    if (!_isLatestSubtitleSelection(pending.generation) ||
        _pendingEmbeddedSubtitle != pending) {
      return;
    }
    final embedded = _extractTrackEntries(raw, type: 'sub')
        .where((entry) => !entry.external && !_isClosedCaptionCodec(entry.codec));
    if (embedded.length < pending.ordinal) return;
    // Consume before dispatch so overlapping discovery events select once.
    _pendingEmbeddedSubtitle = null;
    await pending.select();
  }

  /// Re-reads mpv's track list for the CC track it creates once caption data
  /// is seen, which on a live channel can be well after playback began.
  Future<void> _refreshEmbeddedCaptionTracks() async {
    if (_isDisposed) return;
    final platform = _player.platform;
    if (platform is! NativePlayer) return;
    final raw = await _tryNativeGetProperty(platform, 'track-list');
    if (_isDisposed) return;
    final ccEntries = _extractTrackEntries(
      raw,
      type: 'sub',
    ).where((e) => _isClosedCaptionCodec(e.codec)).toList();

    final sids = [for (final e in ccEntries) e.id];
    final changed = !listEquals(sids, _ccTrackSids);
    _ccTrackSids = sids;
    _embeddedCaptionTracks = List.unmodifiable([
      for (var i = 0; i < ccEntries.length; i++)
        EmbeddedCaptionTrack(
          id: i + 1,
          label: (ccEntries[i].title?.isNotEmpty ?? false)
              ? ccEntries[i].title!
              : 'CC${i + 1}',
          language: (ccEntries[i].lang?.isNotEmpty ?? false)
              ? ccEntries[i].lang
              : null,
        ),
    ]);
    if (changed && !_tracksChangedController.isClosed) {
      _tracksChangedController.add(null);
    }
  }

  @override
  List<EmbeddedCaptionTrack> get embeddedCaptionTracks =>
      _embeddedCaptionTracks;

  @override
  Stream<void> get tracksChangedStream => _tracksChangedController.stream;

  @override
  Future<void> setEmbeddedCaptionTrack(int id) async {
    if (id <= 0 || id > _ccTrackSids.length) return;
    _setSelectedExternalSubtitle(null);
    final generation = ++_subtitleSelectionGeneration;
    if (_pgsSelection != null || _pgsCrop.cachedUrl != null) {
      _pgsSelection = null;
      await _pgsCrop.clear();
      if (!_isLatestSubtitleSelection(generation)) return;
    }
    _subtitlesDisabled = false;
    final usedTopFallback = _primaryUsesTopFallback;
    _primaryIsBitmapSubtitle = false;
    _primaryIsAssSubtitle = false;
    if (usedTopFallback) _resetPrimarySubtitlePlacement();
    final platform = _player.platform;
    if (platform is! NativePlayer) return;
    final sid = _ccTrackSids[id - 1].toString();
    final previousSid = await _tryNativeGetProperty(platform, 'sid');
    if (!_isLatestSubtitleSelection(generation)) return;
    if (previousSid != sid) _resetPrimarySubtitlePlacement();
    await _nativeSetProperty(platform, 'sid', sid);
    if (!_isLatestSubtitleSelection(generation)) return;
    await _nativeSetProperty(platform, 'sub-visibility', 'yes');
    if (!_isLatestSubtitleSelection(generation)) return;
    await _nativeSetProperty(platform, 'sub-ass', 'yes');
    if (!_isLatestSubtitleSelection(generation)) return;
    await _applyAssOverrideMode();
    if (!_isLatestSubtitleSelection(generation)) return;
    await _applyPendingSecondarySubtitle();
    if (_isLatestSubtitleSelection(generation)) {
      await _refreshStackedSecondaryPosition(force: true);
    }
  }

  @override
  Future<void> disableSubtitleTrack() async {
    _setSelectedExternalSubtitle(null);
    final generation = ++_subtitleSelectionGeneration;
    _pendingEmbeddedSubtitle = null;
    if (_pgsSelection != null || _pgsCrop.cachedUrl != null) {
      _pgsSelection = null;
      await _pgsCrop.clear();
      if (!_isLatestSubtitleSelection(generation)) return;
    }
    _subtitlesDisabled = true;
    _primaryIsBitmapSubtitle = false;
    _primaryIsAssSubtitle = false;
    // Turning primary Off clears saved placement, but ordinary dialogue gaps don't.
    _resetPrimarySubtitlePlacement();
    await _player.setSubtitleTrack(SubtitleTrack.no());
    if (!_isLatestSubtitleSelection(generation)) return;
    try {
      final native = _player.platform as NativePlayer;
      await _nativeSetProperty(native, 'sid', 'no');
      if (!_isLatestSubtitleSelection(generation)) return;
      await _nativeSetProperty(native, 'sub-visibility', 'no');
    } catch (_) {}
    if (!_isLatestSubtitleSelection(generation)) return;
    await _applyAssOverrideMode();
    if (!_isLatestSubtitleSelection(generation)) return;
    await _applyPendingSecondarySubtitle();
    if (_isLatestSubtitleSelection(generation)) {
      await _refreshStackedSecondaryPosition(force: true);
    }
  }

  // media_kit lists its 'auto' and 'no' entries before mpv has read the
  // file. A track picked that early is undone when mpv finds a different
  // layout than the last file and resets to the default track.
  static bool _fileTracksLoaded(Tracks tracks) =>
      tracks.video.any((t) => t.id != 'auto' && t.id != 'no') ||
      tracks.audio.any((t) => t.id != 'auto' && t.id != 'no');

  @override
  Future<void> waitForTracksReady() async {
    final generation = _playbackGeneration;
    while (_ownsPlayback(generation)) {
      _updateStaleState();
      if (!_isStale && _fileTracksLoaded(_player.state.tracks)) {
        return;
      }
      try {
        await _player.stream.tracks.first.timeout(const Duration(seconds: 5));
      } on TimeoutException {
        // media_kit also empties its list when a video ends, so check with mpv
        // before waiting on.
        final platform = _player.platform;
        final count = platform == null
            ? null
            : await _tryNativeGetProperty(platform, 'track-list/count');
        if ((int.tryParse(count ?? '') ?? 0) > 0) return;
      } catch (_) {
        return;
      }
    }
  }

  /// Whether an mpv track id (a sid rendered as a string) is the CC track
  /// created from in-video captions.
  bool _isCcSid(String id) => _ccTrackSids.contains(int.tryParse(id));

  // media_kit's track list includes the 'auto' and 'no' pseudo-tracks.
  // Counting them lets waits finish early, so external sub-adds can race
  // the embedded track demux and scramble the sid order. The CC track isn't
  // a server stream either, so it must not satisfy a server-count wait.
  int _realSubtitleTrackCount(List<SubtitleTrack> tracks) => tracks
      .where((t) => t.id != 'auto' && t.id != 'no' && !_isCcSid(t.id))
      .length;

  @override
  Future<void> waitForEmbeddedSubtitleCount(int count) async {
    if (count <= 0) return;
    await waitForTracksReady();
    _updateStaleState();
    if (!_isStale &&
        _realSubtitleTrackCount(_player.state.tracks.subtitle) >= count) {
      return;
    }
    try {
      await _player.stream.tracks
          .firstWhere((t) {
            _updateStaleState();
            return !_isStale && _realSubtitleTrackCount(t.subtitle) >= count;
          })
          .timeout(const Duration(seconds: 5));
    } catch (_) {}
  }

  @override
  Future<void> setVolume(double volume) async {
    await _player.setVolume(volume.clamp(0, maxVolume));
  }

  /// The delay dialed in for this playback, without the saved default.
  double _audioDelaySeconds = 0.0;

  /// Whether mpv is sending the current track out as a bitstream, which
  /// picks the passthrough saved delay over the decoded one.
  bool _audioIsBitstream = false;

  /// mpv shifts a bitstream through audio-delay just like decoded audio, so
  /// the same property carries both saved delays.
  @override
  double get audioDelayBaseSeconds =>
      _prefs.get(
        _audioIsBitstream
            ? UserPreferences.audioDelayPassthrough
            : UserPreferences.audioDelayDecoded,
      ) /
      1000.0;

  Future<void> _installAudioFormatObserver() async {
    final native = _player.platform;
    if (native is! NativePlayer) return;
    try {
      final dynamic dyn = native;
      await dyn.observeProperty('audio-params/format', (String value) async {
        // mpv reports a bitstream output as an spdif-* format.
        final bitstream = value.startsWith('spdif');
        if (bitstream == _audioIsBitstream) return;
        _audioIsBitstream = bitstream;
        await _applyAudioDelay();
      });
    } catch (_) {
      // Without the observer the decoded saved delay is used throughout.
    }
  }

  /// The saved default last written to mpv, to spot a change in settings.
  double _appliedAudioDelayBaseSeconds = 0.0;

  Future<void> _applyAudioDelay() async {
    final native = _player.platform;
    if (native is! NativePlayer) return;
    final base = audioDelayBaseSeconds;
    _appliedAudioDelayBaseSeconds = base;
    final total = _audioDelaySeconds + base;
    await _nativeSetProperty(native, 'audio-delay', total.toStringAsFixed(3));
  }

  @override
  Future<void> setAudioDelay(double seconds) async {
    _audioDelaySeconds = seconds;
    await _applyAudioDelay();
  }

  @override
  Future<void> setSubtitleDelay(double seconds) async {
    subtitleDelaySeconds = seconds;
    final native = _player.platform;
    if (native is! NativePlayer) return;
    await _nativeSetProperty(native, 'sub-delay', seconds.toStringAsFixed(3));
    await setSecondarySubtitleDelay(_secondarySubtitleDelay);
    if (!supportsSecondarySubtitleDelay) {
      await _refreshStackedSecondaryPosition(force: true);
    }
  }

  @override
  Future<void> setSecondarySubtitle({
    String? url,
    String? codec,
    String? language,
    int? embeddedTrackId,
  }) async {
    final generation = ++_secondarySubtitleGeneration;
    _secondarySubtitleRequested = embeddedTrackId != null || url?.isNotEmpty == true;
    _lastSecondaryText = null;
    _lastSecondaryStackPosition = null;
    final ordinal = embeddedTrackId != null && embeddedTrackId > 0
        ? embeddedTrackId
        : null;
    final externalUrl = url?.isNotEmpty == true ? url : null;
    _pendingSecondarySubtitle = ordinal == null && externalUrl == null
        ? null
        : (ordinal: ordinal, url: externalUrl, codec: codec, generation: generation);
    final native = _player.platform;
    if (native is! NativePlayer) return;
    if (!_secondarySubtitleRequested) _lastPrimaryText = null;
    if (_secondarySubtitleRequested && _pgsSelection != null) {
      await _pgsCrop.clear(keepSource: true);
      if (!_isCurrentSecondarySubtitle(generation)) return;
    }
    await _nativeSetProperty(native, 'secondary-sid', 'no');
    if (!_secondarySubtitleRequested) _refreshPgsCrop();
    if (!_isCurrentSecondarySubtitle(generation) ||
        _secondarySourceReadyGeneration != _playbackGeneration) {
      return;
    }
    await _applyPendingSecondarySubtitle();
    if (!_isCurrentSecondarySubtitle(generation) ||
        _pendingSecondarySubtitle == null ||
        ordinal != null ||
        externalUrl == null) {
      return;
    }
    // The server may still be extracting this file. Load it in the background using the
    // existing subtitle-add and retry logic so playback and later selections can
    // continue.
    unawaited(_loadSecondarySubtitle(externalUrl, codec, generation));
  }

  bool _isCurrentSecondarySubtitle(int generation) =>
      !_isDisposed && generation == _secondarySubtitleGeneration;

  Future<void> _applyPendingSecondarySubtitle() async {
    final pending = _pendingSecondarySubtitle;
    final native = _player.platform;
    if (pending == null ||
        native is! NativePlayer ||
        _secondarySourceReadyGeneration != _playbackGeneration ||
        !_isCurrentSecondarySubtitle(pending.generation)) {
      return;
    }
    final raw = await _tryNativeGetProperty(native, 'track-list');
    if (!_isCurrentSecondarySubtitle(pending.generation) ||
        _secondarySourceReadyGeneration != _playbackGeneration ||
        _pendingSecondarySubtitle != pending) {
      return;
    }
    final embedded = _extractTrackEntries(raw, type: 'sub')
        .where(
          (entry) => !entry.external && !_isClosedCaptionCodec(entry.codec),
        )
        .toList();
    final ordinal = pending.ordinal;
    final sid = ordinal != null
        ? (ordinal <= embedded.length
              ? embedded[ordinal - 1].id.toString()
              : null)
        : _externalSubtitleSid(raw, pending.url!);
    if (sid == null) return;
    await _nativeSetProperty(native, 'secondary-sid', sid);
    if (!_isCurrentSecondarySubtitle(pending.generation) ||
        _pendingSecondarySubtitle != pending) {
      return;
    }
    // mpv can reject the secondary selection while the same track is primary, including
    // its automatic startup selection. Keep the request pending until the primary
    // changes and the secondary selection succeeds.
    final selectedSid = await _tryNativeGetProperty(native, 'secondary-sid');
    if (!_isCurrentSecondarySubtitle(pending.generation) ||
        _pendingSecondarySubtitle != pending ||
        selectedSid != sid) {
      return;
    }
    _pendingSecondarySubtitle = null;
    await _nativeSetProperty(native, 'secondary-sub-visibility', 'yes');
    await _refreshStackedSecondaryPosition(force: true);
    _subtitleDebug('secondary sid=$sid embedded=${ordinal != null}');
  }

  Future<void> _loadSecondarySubtitle(
    String url,
    String? codec,
    int generation,
  ) async {
    bool isCurrent() =>
        _isCurrentSecondarySubtitle(generation) &&
        _pendingSecondarySubtitle != null;
    try {
      await addExternalSubtitle(url, codec: codec);
      if (!isCurrent()) return;
      await _applyPendingSecondarySubtitle();
      if (!isCurrent()) return;
      await _retryExternalSubtitle(
        url,
        isCurrentSelection: isCurrent,
        selectTrack: _applyPendingSecondarySubtitle,
      );
    } catch (error) {
      _subtitleDebug('secondary subtitle load failed: $error');
    }
  }

  @override
  Future<void> setSecondarySubtitleDelay(double seconds) async {
    _secondarySubtitleDelay = seconds.clamp(-5.0, 5.0);
    await _secondaryControlsReady;
    if (_isDisposed || !supportsSecondarySubtitleDelay) return;
    final native = _player.platform as NativePlayer;
    await _nativeSetProperty(
      native, 'secondary-sub-delay',
      (subtitleDelaySeconds + _secondarySubtitleDelay).toStringAsFixed(3),
    );
    if (_secondarySubtitleRequested && supportsSecondarySubtitlePosition) {
      // The native subtitle cue can change after the delay property returns.
      // Re-read its bounds once the playback thread has had time to settle.
      await Future<void>.delayed(const Duration(milliseconds: 50));
      await _refreshStackedSecondaryPosition(force: true);
    }
  }

  @override
  Future<void> configureSecondarySubtitleStyle({
    double? fontSize,
    double? verticalOffset,
    int? textColor,
  }) async {
    final primarySize = (_lastFontSize ?? 24).clamp(6.0, 72.0);
    _secondaryScale = fontSize == null
        ? 1
        : (fontSize / primarySize).clamp(0.5, 1.5).toDouble();
    _secondaryVerticalOffset = PlaybackManager.clampSecondarySubtitleOffset(
      verticalOffset ?? PlaybackManager.defaultSecondarySubtitleOffset,
    );
    await _reapplySecondarySubtitleAppearance();
  }

  Future<void> _reapplySecondarySubtitleAppearance() async {
    await _secondaryControlsReady;
    if (_isDisposed) return;
    final native = _player.platform;
    if (native is! NativePlayer) return;
    if (supportsSecondarySubtitleSize) {
      await _nativeSetProperty(
        native,
        'secondary-sub-scale',
        _secondaryScale.toStringAsFixed(3),
      );
    }
    if (!supportsSecondarySubtitlePosition) return;
    await _refreshStackedSecondaryPosition(force: true);
  }

  // libass sizes plain text on a 720-line canvas. Measure wrapping at that
  // scale too. A fixed character count misses wide glyphs and narrow windows.
  double _subtitleHeight(String text, double fontSize, double width) {
    if (text.isEmpty) return 0;
    final plain = text
        .replaceAll(RegExp(r'\{[^}]*\}'), '')
        .replaceAll(r'\N', '\n');
    final painter = TextPainter(
      text: TextSpan(
        text: plain,
        style: TextStyle(
          fontFamily: _libassFontFamily,
          fontSize: fontSize,
          fontWeight: (_lastFontWeight ?? 400) >= 700
              ? FontWeight.bold
              : FontWeight.normal,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: width.clamp(1.0, 10000.0));
    final lines = painter.computeLineMetrics().length;
    final height =
        painter.height.clamp(fontSize * lines, double.infinity) / 720;
    painter.dispose();
    return height;
  }

  Future<void> _refreshStackedSecondaryPosition({bool force = false}) async {
    final pending = _secondaryPositionUpdate;
    if (pending != null) {
      if (!force) return;
      await pending.future;
      return _refreshStackedSecondaryPosition(force: true);
    }
    if (_isDisposed ||
        !_secondarySubtitleRequested ||
        !_secondaryPositionSupported) {
      return;
    }
    final now = DateTime.now();
    if (!force &&
        _lastSecondaryPositionCheck != null &&
        now.difference(_lastSecondaryPositionCheck!) <
            const Duration(milliseconds: 350)) {
      return;
    }
    _lastSecondaryPositionCheck = now;
    final native = _player.platform;
    if (native is! NativePlayer) return;
    final update = _secondaryPositionUpdate = Completer<void>();
    final generation = _secondarySubtitleGeneration;
    final placementGeneration = _primaryPlacementGeneration;
    bool isCurrent() =>
        _isCurrentSecondarySubtitle(generation) &&
        placementGeneration == _primaryPlacementGeneration &&
        _secondarySubtitleRequested;
    try {
      final primaryAss =
          await _tryNativeGetProperty(native, 'sub-text/ass') ?? '';
      final secondaryText =
          await _tryNativeGetProperty(native, 'secondary-sub-text') ?? '';
      if (!isCurrent()) return;
      final fontSize =
          double.tryParse(
            await _tryNativeGetProperty(native, 'sub-font-size') ?? '',
          ) ??
          (((_lastFontSize ?? 24) / 24) * 55).round().clamp(24, 120).toDouble();
      final margin =
          (double.tryParse(
                await _tryNativeGetProperty(native, 'sub-margin-y') ?? '',
              ) ??
              (_lastVerticalOffset ?? 0.04) * 720) /
          720;
      // mpv exposes OSD dimensions as scalar subproperties, not JSON strings.
      final osdWidth = double.tryParse(
            await _tryNativeGetProperty(native, 'osd-width') ?? '',
          ) ?? 0;
      final osdHeight = double.tryParse(
            await _tryNativeGetProperty(native, 'osd-height') ?? '',
          ) ?? 0;
      final width = osdWidth.isFinite &&
              osdHeight.isFinite &&
              osdWidth > 0 &&
              osdHeight > 0
          ? osdWidth / osdHeight * 720
          : 1280.0;
      final marginX =
          double.tryParse(
            await _tryNativeGetProperty(native, 'sub-margin-x') ?? '',
          ) ??
          25;
      final primaryScale =
          double.tryParse(
            await _tryNativeGetProperty(native, 'sub-scale') ?? '',
          ) ??
          1;
      final secondaryScale =
          double.tryParse(
            await _tryNativeGetProperty(native, 'secondary-sub-scale') ?? '',
          ) ??
          1;
      if (!isCurrent()) return;
      if (!_subtitlesDisabled &&
          !_primaryUsesTopFallback &&
          primaryAss.isNotEmpty) {
        _lastPrimaryText = primaryAss;
      }
      if (secondaryText.trim().isNotEmpty) {
        _lastSecondaryText = secondaryText;
      }

      // Retain both cues through dialogue gaps, but remeasure them with the current
      // font and viewport so size and window changes can't leave stale geometry.
      final primaryText = _lastPrimaryText ?? '';
      final secondaryMeasurementText =
          secondaryText.trim().isNotEmpty
          ? secondaryText
          : (_lastSecondaryText ?? 'Ag');
      final alignment =
          int.tryParse(_mpvSrtAlignment.firstMatch(primaryText)?[1] ?? '') ?? 2;
      final availableWidth = width - marginX * 2;
      final primaryHeight = _subtitleHeight(
        primaryText,
        fontSize * primaryScale,
        availableWidth,
      );
      final secondaryHeight = _subtitleHeight(
        secondaryMeasurementText,
        fontSize * primaryScale * secondaryScale,
        availableWidth,
      );
      final primaryAnchor = mpvPrimaryStackingAnchor(alignment, margin: margin);

      // secondary-sub-pos sets the bottom edge. For text primaries whose placement
      // mpv exposes reliably, keep the secondary stacked relative to that text.
      // PGS/bitmap and ASS/SSA can have authored geometry that mpv doesn't expose
      // as usable bounds here, so reserve a stable top lane instead. Before the
      // first secondary cue arrives, a one-line estimate prevents a flash at the
      // top edge. Dialogue gaps reuse the last non-empty cue and remeasure it.
      final useTopFallback =
          _primaryUsesTopFallback || _lastPrimaryText == null;
      final secondaryTop = useTopFallback
          ? (margin + _secondaryVerticalOffset)
                .clamp(0.0, (1 - secondaryHeight).clamp(0.0, 1.0))
          : stackedSecondaryTop(
              alignment: alignment,
              primaryAnchor: primaryAnchor,
              primaryHeight: primaryHeight,
              secondaryHeight: secondaryHeight,
              offset: _secondaryVerticalOffset,
            );
      // mpv passes 100 - sub-pos to libass as line_position. For ordinary
      // bottom-aligned text, libass interpolates that value between the normal
      // bottom margin and the top of the frame. Invert that interpolation here:
      // a desired screen-space bottom edge must be normalized by (1 - margin).
      final position = _subtitlesDisabled
          ? 100
          : ((secondaryTop + secondaryHeight) /
                    (1 - margin).clamp(0.01, 1.0) *
                    100)
                .round()
                .clamp(0, 150);
      if (force || position != _lastSecondaryStackPosition) {
        await _nativeSetProperty(native, 'secondary-sub-pos', '$position');
        if (isCurrent()) {
          _lastSecondaryStackPosition = position;
        }
      }
    } catch (_) {
      // If a position update fails, keep the current subtitle selection.
    } finally {
      _secondaryPositionUpdate = null;
      update.complete();
    }
  }

  @override
  Future<void> addExternalSubtitle(
    String url, {
    String? title,
    String? language,
    String? codec,
  }) async {
    final sourceGeneration = _pendingSubtitleChoice.source;
    final alreadyRegistered =
        _externalSubtitles[url]?.sourceGeneration == sourceGeneration;
    _externalSubtitles[url] = (
      title: title,
      language: language,
      sourceGeneration: sourceGeneration,
    );
    if (alreadyRegistered) {
      final raw = await _tryNativeGetProperty(
        _player.platform as NativePlayer, 'track-list',
      );
      if (_isDisposed || sourceGeneration != _pendingSubtitleChoice.source) {
        return;
      }
      if (_externalSubtitleSid(raw, _subtitlePath(url)) != null) {
        await _pendingSubtitleChoice.added(url, sourceGeneration);
        return;
      }
    }
    // mpv normally owns the HTTP download. When cropping is enabled,
    // share the selected SUP with the cropper instead of requesting it twice.
    if (url == _externalPgsUrl &&
        _isSelectedExternalSubtitle(url) &&
        _prefs.get(UserPreferences.cropBlackBars)) {
      final path = await _pgsCrop.cacheSidecar(url);
      if (_isDisposed ||
          sourceGeneration != _pendingSubtitleChoice.source ||
          !_isSelectedExternalSubtitle(url)) {
        return;
      }
      _externalPgsPath = path;
      if (path == null) {
        _setSubtitleLoading(false);
        return;
      }
    }
    await _addExternalSubtitle(url);
    await _pendingSubtitleChoice.added(url, sourceGeneration);

    _subtitleDebug(
      'sub-add title=$title lang=$language codec=$codec '
      'mpv_sub_tracks=${_realSubtitleTrackCount(_player.state.tracks.subtitle)}',
    );
  }

  // The retry and the first add can overlap, so a URL that is still being
  // added is waited on rather than added again.
  Future<void> _addExternalSubtitle(String url) {
    final pending = _externalSubtitleLoads[url];
    if (pending != null) return pending;
    final subtitle = _externalSubtitles[url];
    final load = _nativeCommand(_player.platform as NativePlayer, [
      'sub-add',
      _subtitlePath(url),
      'auto',
      subtitle?.title ?? 'external',
      subtitle?.language ?? '',
    ]);
    _externalSubtitleLoads[url] = load;
    return load.whenComplete(() {
      if (identical(_externalSubtitleLoads[url], load)) {
        _externalSubtitleLoads.remove(url);
      }
    });
  }

  int? _lastTextColor;
  int? _lastBackgroundColor;
  int? _lastStrokeColor;
  double? _lastFontSize;
  int? _lastFontWeight;
  double? _lastVerticalOffset;
  double? _lastStrokeScale;
  int? _lastShadowColor;
  double? _lastShadowOffset;
  double? _lastShadowBlur;
  String? _lastFontFamily;
  bool _assScaleWritten = false;

  @override
  Future<void> configureSubtitleStyle({
    int? textColor,
    int? backgroundColor,
    int? strokeColor,
    double? fontSize,
    int? fontWeight,
    double? verticalOffset,
    double? strokeScale,
    int? shadowColor,
    double? shadowOffset,
    double? shadowBlur,
    String? fontFamily,
  }) async {
    if (textColor != null) _lastTextColor = textColor;
    if (backgroundColor != null) _lastBackgroundColor = backgroundColor;
    if (strokeColor != null) _lastStrokeColor = strokeColor;
    if (fontSize != null) _lastFontSize = fontSize;
    if (fontWeight != null) _lastFontWeight = fontWeight;
    if (verticalOffset != null) _lastVerticalOffset = verticalOffset;
    if (strokeScale != null) _lastStrokeScale = strokeScale;
    if (shadowColor != null) _lastShadowColor = shadowColor;
    if (shadowOffset != null) _lastShadowOffset = shadowOffset;
    if (shadowBlur != null) _lastShadowBlur = shadowBlur;
    if (fontFamily != null) _lastFontFamily = fontFamily;

    try {
      await _writeSubtitleStyle(_player.platform as NativePlayer);
    } catch (_) {}
  }

  /// Writes the cached style rather than any arguments, so the replay after a
  /// stream opens runs the same code as the original write.
  Future<void> _writeSubtitleStyle(NativePlayer native) async {
    final textColor = _lastTextColor;
    if (textColor != null) {
      await _nativeSetProperty(native, 'sub-color', _argbToMpvColor(textColor));
    }
    final backgroundColor = _lastBackgroundColor;
    if (backgroundColor != null) {
      // The shadow is sized on the same 720 line canvas as the text.
      final textSize = mpvSubtitleFontSize(
        _lastFontSize ?? UserPreferences.subtitlesTextSize.defaultValue,
      );
      for (final entry in subtitleBackgroundMpvProperties(
        backgroundColor,
        shadowColor: _lastShadowColor ?? 0,
        shadowOffset: (_lastShadowOffset ?? 0) * textSize,
        shadowBlur: (_lastShadowBlur ?? 0) * textSize,
      ).entries) {
        await _nativeSetProperty(native, entry.key, entry.value);
      }
    }
    final strokeColor = _lastStrokeColor;
    if (strokeColor != null) {
      await _nativeSetProperty(
        native,
        'sub-border-color',
        _argbToMpvColor(strokeColor),
      );
      await _nativeSetProperty(
        native,
        'sub-border-size',
        (2 * (_lastStrokeScale ?? 1)).round().toString(),
      );
    }
    final fontWeight = _lastFontWeight;
    if (fontWeight != null) {
      // mpv holds this across titles, so it has to be written either way or a
      // title that was bold once stays bold.
      await _nativeSetProperty(
        native,
        'sub-bold',
        fontWeight >= 700 ? 'yes' : 'no',
      );
    }
    final verticalOffset = _lastVerticalOffset;
    if (verticalOffset != null) {
      final marginY = (verticalOffset * 720).round();
      await _nativeSetProperty(native, 'sub-margin-y', marginY.toString());
    }
    final fontFamily = _lastFontFamily;
    if (fontFamily != null) await _writeSubtitleFont(native, fontFamily);
    // Last, because it decides whether the colors above reach an ASS subtitle
    // at all, and it writes the size.
    await _applyAssOverrideMode();
    await _refreshStackedSecondaryPosition(force: true);
  }

  Future<void> _writeSubtitleFontSize(NativePlayer native) async {
    final assScale = _assSubtitleScale;
    // Left alone until an ASS track needs it, so a custom mpv.conf keeps its
    // own value.
    if (assScale != 1 || _assScaleWritten) {
      await _nativeSetProperty(native, 'sub-scale', assScale.toString());
      _assScaleWritten = assScale != 1;
    }
    final fontSize = _lastFontSize;
    if (fontSize == null) return;
    // sub-scale reaches plain text too, a secondary SRT included, so its base
    // size is divided back down.
    final mpvSize =
        mpvSubtitleFontSize(fontSize) * _textSubtitleScale / assScale;
    await _nativeSetProperty(
      native,
      'sub-font-size',
      mpvSize.round().toString(),
    );
  }

  void _refreshSubtitleFontSize() {
    if (_isDisposed) return;
    unawaited(() async {
      try {
        await _writeSubtitleFontSize(_player.platform as NativePlayer);
      } catch (_) {}
    }());
  }

  /// A native window or surface draws the black bars too, so mpv already
  /// sizes text against the screen there. A crop is left alone because mpv
  /// lays subtitles out on the uncropped frame.
  double get _textSubtitleScale {
    final params = _decodedVideoParams;
    final width = params?.dw;
    final height = params?.dh;
    if (_useNativeSurface ||
        hdrOutput.isEngaged ||
        _letterboxCropper.geometry != null ||
        width == null ||
        height == null ||
        height <= 0) {
      return 1;
    }
    // The screen shape is only read when the size is written, so a window
    // resized wider than 16:9 waits for the next title or style change.
    final screen = PlatformDispatcher.instance.implicitView?.physicalSize;
    return textSubtitleFrameScale(
      frameAspect: width / height,
      screenAspect: screen == null || screen.height <= 0
          ? 16 / 9
          : screen.width / screen.height,
    );
  }

  /// How much to enlarge text subtitles on a frame wider than the screen.
  ///
  /// mpv sizes text subtitles against the frame it draws into, and the
  /// texture is the video alone, so a scope title gets smaller text than a
  /// 16:9 one. This brings it back to the size a 16:9 title gets on the same
  /// screen, and leaves frames no wider than that alone.
  static double textSubtitleFrameScale({
    required double frameAspect,
    required double screenAspect,
  }) {
    final reference = screenAspect > 16 / 9 ? screenAspect : 16 / 9;
    return frameAspect > reference ? frameAspect / reference : 1;
  }

  @override
  Future<void> setSubtitleRendererMode(SubtitleRendererMode mode) async {}

  void _enableNativeSubtitleRendering() {
    Future.delayed(const Duration(milliseconds: 500), () async {
      // Read on the way out rather than on the way in, since the viewer can
      // turn subtitles off, or leave the player, while this is still pending.
      if (_isDisposed || _subtitlesDisabled) return;
      try {
        final native = _player.platform as NativePlayer;
        await _nativeSetProperty(native, 'sub-visibility', 'yes');
        await _nativeSetProperty(native, 'sub-ass', 'yes');
        await _nativeSetProperty(native, 'sub-forced-events-only', 'no');
        // Opening a stream resets the style mpv was holding.
        await _writeSubtitleStyle(native);
      } catch (_) {}
    });
  }

  static String _argbToMpvColor(int argb) {
    // mpv expects #AARRGGBB (alpha first). Emitting #RRGGBBAA causes channels
    // to be reinterpreted (e.g. solid red -> blue).
    final a = (argb >> 24) & 0xFF;
    final r = (argb >> 16) & 0xFF;
    final g = (argb >> 8) & 0xFF;
    final b = argb & 0xFF;
    return '#${a.toRadixString(16).padLeft(2, '0')}'
        '${r.toRadixString(16).padLeft(2, '0')}'
        '${g.toRadixString(16).padLeft(2, '0')}'
        '${b.toRadixString(16).padLeft(2, '0')}';
  }

  /// mpv uses sub-back-color for a shadow until a background box is selected.
  /// Reset both style and padding when the background becomes transparent.
  /// The box takes the place of a shadow, and libass blurs the outline along
  /// with the shadow since it has no blur for the shadow alone.
  static Map<String, String> subtitleBackgroundMpvProperties(
    int color, {
    int shadowColor = 0,
    double shadowOffset = 0,
    double shadowBlur = 0,
  }) {
    final hasBackground = ((color >> 24) & 0xff) != 0;
    final hasShadow = !hasBackground && shadowColor != 0;
    return {
      'sub-back-color': _argbToMpvColor(color),
      // Before 0.39 mpv draws a box for any sub-back-color with alpha. From
      // 0.39 this is an alias of sub-back-color, so it has to come after it.
      if (hasShadow) 'sub-shadow-color': _argbToMpvColor(shadowColor),
      'sub-border-style': hasBackground
          ? 'background-box'
          : 'outline-and-shadow',
      'sub-shadow-offset': hasBackground
          ? '4'
          : hasShadow
          ? shadowOffset.toStringAsFixed(1)
          : '0',
      'sub-blur': hasShadow ? shadowBlur.toStringAsFixed(1) : '0',
    };
  }

  /// Points libass at the picked font. mpv only reads the fonts folder as a
  /// track loads, so this also runs before each stream opens. A font that
  /// can't be placed leaves the player's own.
  Future<void> _writeSubtitleFont(NativePlayer native, String family) async {
    var font = _useLibass ? _libassFontFamily : 'sans-serif';
    try {
      final files = await SubtitleFonts.instance.files(family);
      if (files != null) {
        // Android and iOS already give libass a folder of bundled fonts, so
        // the picked one joins them there.
        final folder = _useLibass
            ? (await _tryNativeGetProperty(native, 'sub-fonts-dir'))?.trim()
            : null;
        if (folder == null || folder.isEmpty) {
          await _nativeSetProperty(
            native,
            'sub-fonts-dir',
            File(files.regular).parent.path,
          );
        } else {
          for (final path in [files.regular, files.bold]) {
            final target = File('$folder/${path.split('/').last}');
            if (!await target.exists()) await File(path).copy(target.path);
          }
        }
        font = family;
      }
    } catch (_) {}
    await _nativeSetProperty(native, 'sub-font', font);
  }

  Stream<T> _mergeWithStale<T>(
    Stream<T> source,
    T Function() getValue, {
    Stream<void>? extraTrigger,
  }) {
    late StreamController<T> controller;
    StreamSubscription<T>? sourceSub;
    StreamSubscription<Playlist>? playlistSub;
    StreamSubscription<void>? extraSub;

    controller = StreamController<T>.broadcast(
      onListen: () {
        void checkAndPush() {
          _updateStaleState();
          if (!controller.isClosed) {
            controller.add(getValue());
          }
        }

        sourceSub = source.listen((_) => checkAndPush());
        playlistSub = _player.stream.playlist.listen((_) => checkAndPush());
        extraSub = extraTrigger?.listen((_) => checkAndPush());
        checkAndPush();
      },
      onCancel: () {
        sourceSub?.cancel();
        playlistSub?.cancel();
        extraSub?.cancel();
      },
    );
    return controller.stream;
  }

  @override
  void dispose() {
    _setSelectedExternalSubtitle(null);
    _isDisposed = true;
    ++_playbackGeneration;
    _liveStartupGate = null;
    _presenterWatchdog?.cancel();
    _renegotiateSettleTimer?.cancel();
    _letterboxGeometrySub?.cancel();
    unawaited(_pgsCrop.clear(unloading: true));
    hdrOutput.status.removeListener(_refreshSubtitleFontSize);
    _pendingEmbeddedSubtitle = null;
    _letterboxCropper.cancel();
    _prefs.removeListener(_onPreferencesChanged);
    _ccTracksSub?.cancel();
    _videoParamsSub?.cancel();
    _secondaryPositionSub?.cancel();
    _secondaryMetricsTimer?.cancel();
    _textureSizeTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    _tracksChangedController.close();
    _playingGateChangedController.close();
    _subtitleLoadingStream.close();
    unawaited(MpvPlayerRegistry.instance.dispose(_player));
  }
}

class _MediaKitLetterboxHost implements MpvLetterboxHost, MpvFrameSampleHost {
  _MediaKitLetterboxHost(this._backend);

  final _frameSampler = MpvFrameSampler();
  bool _sampling = false;
  DateTime? _sampleEnded;

  /// A capture is running or just finished. mpv reports a scaler failure a
  /// moment after the shot, so the window runs past the capture.
  bool get sampledRecently {
    if (_sampling) return true;
    final ended = _sampleEnded;
    return ended != null &&
        DateTime.now().difference(ended) < const Duration(seconds: 2);
  }

  @override
  Future<MpvFrameSample?> sampleFrame(int width, int height) async {
    if (_backend._isDisposed) return null;
    final handle = await _backend._player.handle;
    if (_backend._isDisposed) return null;
    _sampling = true;
    try {
      return await _frameSampler.capture(handle, width, height);
    } finally {
      _sampling = false;
      _sampleEnded = DateTime.now();
    }
  }

  final MediaKitPlayerBackend _backend;

  NativePlayer? get _native {
    final platform = _backend._player.platform;
    return platform is NativePlayer ? platform : null;
  }

  @override
  bool get hasNativePlayer => _native != null;

  @override
  Future<String?> getProperty(String key) async {
    final native = _native;
    if (native == null) return null;
    return _backend._tryNativeGetProperty(native, key);
  }

  @override
  Future<void> setProperty(String key, String value) async {
    final native = _native;
    if (native == null) return;
    await MediaKitPlayerBackend._nativeSetProperty(native, key, value);
  }

  @override
  Future<bool> command(List<String> args) async {
    final native = _native;
    if (native == null) return false;
    return MediaKitPlayerBackend._tryNativeCommand(native, args);
  }

  @override
  bool get isPlaying => _backend._player.state.playing;

  @override
  Duration get position => _backend._player.state.position;

  @override
  Duration get duration => _backend._player.state.duration;

  @override
  Stream<bool> get playingStream => _backend._player.stream.playing;

  @override
  String? get currentUrl => _backend._currentUrl;

  @override
  bool get isDisposed => _backend._isDisposed;
}
