import 'letterbox_crop.dart';
import 'stream_credentials.dart';

enum SubtitleRendererMode { native, assOverlay }

/// The part of a live stream that can be sought back into, on the same clock
/// as the player's position: from the oldest moment the stream still keeps to
/// its live edge.
class LiveSeekWindow {
  const LiveSeekWindow({required this.start, required this.edge});

  final Duration start;
  final Duration edge;

  Duration get length => edge - start;
}

/// A caption track the player found inside the video itself, like the CEA-608
/// captions broadcasters carry in H.264 SEI data.
///
/// Servers don't list these as subtitle streams because nothing declares them
/// ahead of time, so they have no stream index and only exist once the player
/// has read far enough into the stream to find them.
class EmbeddedCaptionTrack {
  const EmbeddedCaptionTrack({
    required this.id,
    required this.label,
    this.language,
    this.isDefault = false,
  });

  /// Identifies the track to the backend it came from. Only meaningful to that
  /// backend.
  final int id;

  /// What to show in a track menu, like "CC1".
  final String label;

  final String? language;

  /// Whether the device asks for this caption until the user picks something.
  final bool isDefault;

  /// Reads the caption tracks a platform player reports finding inside the
  /// video, as a list of `{id, label, language, isDefault}` maps. An entry
  /// without a usable id is dropped rather than offered as a menu row that
  /// can't be selected.
  static List<EmbeddedCaptionTrack> listFromWire(dynamic value) {
    if (value is! List) return const [];
    final tracks = <EmbeddedCaptionTrack>[];
    for (final entry in value) {
      if (entry is! Map) continue;
      final id = entry['id'];
      if (id is! int || id <= 0) continue;
      final label = entry['label']?.toString() ?? '';
      final language = entry['language']?.toString() ?? '';
      tracks.add(
        EmbeddedCaptionTrack(
          id: id,
          label: label.isEmpty ? 'CC$id' : label,
          language: language.isEmpty ? null : language,
          isDefault: entry['isDefault'] == true,
        ),
      );
    }
    return List.unmodifiable(tracks);
  }
}

/// Turns the audio and subtitle tracks a platform player reports finding in a
/// file, each `{id, name, language, title, codec, isDefault, isForced}` with
/// `id` its 1-based position among its kind, into server-style `MediaStreams`
/// maps. Every track counts as part of the file, so each one's position among
/// its kind is the position the player selects it by.
List<Map<String, dynamic>> fileMediaStreamsFromWire(
  dynamic audioTracks,
  dynamic subtitleTracks,
) {
  final streams = <Map<String, dynamic>>[];
  void add(dynamic tracks, String type) {
    if (tracks is! List) return;
    for (final entry in tracks) {
      if (entry is! Map) continue;
      final name = entry['name']?.toString() ?? '';
      final title = entry['title']?.toString() ?? '';
      final language = entry['language']?.toString() ?? '';
      final codec = entry['codec']?.toString() ?? '';
      streams.add(<String, dynamic>{
        'Type': type,
        'Index': streams.length,
        'DisplayTitle': title.isNotEmpty
            ? title
            : name.isNotEmpty
            ? name
            : '$type ${streams.where((s) => s['Type'] == type).length + 1}',
        if (title.isNotEmpty) 'Title': title,
        if (language.isNotEmpty) 'Language': language,
        if (codec.isNotEmpty) 'Codec': codec,
        'IsDefault': entry['isDefault'] == true,
        'IsForced': entry['isForced'] == true,
        'IsExternal': false,
      });
    }
  }

  add(audioTracks, 'Audio');
  add(subtitleTracks, 'Subtitle');
  return List.unmodifiable(streams);
}

/// Whether the chosen external subtitle is still being prepared, retries
/// included. False also covers a canceled or failed load, so it doesn't mean
/// the subtitle arrived, and it never waits for a cue to show. Backends opt in
/// by implementing this interface.
abstract interface class SubtitleLoadingBackend {
  bool get isSubtitleLoading;
  Stream<bool> get subtitleLoadingStream;
}

/// Reports which secondary subtitle controls a backend supports.
abstract interface class SecondarySubtitleBackend {
  bool get supportsSecondarySubtitleDelay;
  bool get supportsSecondarySubtitlePosition;
  bool get supportsSecondarySubtitleStyle;
}

/// Lets a backend expose secondary size and color support independently.
/// Backends that don't implement this keep the all-or-nothing
/// [SecondarySubtitleBackend.supportsSecondarySubtitleStyle] behavior.
abstract interface class SecondarySubtitleAppearanceBackend {
  bool get supportsSecondarySubtitleSize;
  bool get supportsSecondarySubtitleColor;
}

/// A backend that adds a saved default audio delay to the one set through
/// [PlayerBackend.setAudioDelay], so the player UI can show the total.
abstract interface class SavedAudioDelay {
  /// The saved default in effect for the current audio output, in seconds.
  double get audioDelayBaseSeconds;
}

/// Keeps subtitle timing through source reloads within a viewing session.
mixin SubtitleDelayState {
  double subtitleDelaySeconds = 0;
  int? _subtitleDelaySessionId;

  void updateSubtitleDelaySession(int? sessionId) {
    // A source without a session ID is a fresh playback request.
    if (sessionId == null || sessionId != _subtitleDelaySessionId) {
      subtitleDelaySeconds = 0;
    }
    _subtitleDelaySessionId = sessionId;
  }
}

abstract class PlayerBackend {
  Future<void> play(
    dynamic mediaItem, {
    Duration startPosition = Duration.zero,
  });
  Future<void> resume();
  Future<void> pause();
  Future<void> stop();
  Future<void> seekTo(Duration position);

  Duration get position;
  Duration get duration;
  Duration get buffer;
  bool get isPlaying;
  bool get isBuffering;
  double get playbackSpeed;

  Stream<Duration> get positionStream;
  Stream<Duration> get durationStream;
  Stream<Duration> get bufferStream;
  Stream<bool> get playingStream;
  Stream<bool> get bufferingStream;
  Stream<bool> get completedStream;
  /// Backend error events. A backend may report a terminal video decoder
  /// startup failure as `event: playerError`, `recoverable: true`, and
  /// `kind: video_decoder_failure` after its bounded local startup recovery
  /// attempts are exhausted. If the backend also emits a generic error for
  /// that same failure, both events carry the same `decoderFailureEventId`.
  /// This kind is backend-neutral; consumers must not infer backend-specific
  /// renderer, codec, device, or retry details from it.
  Stream<Map<String, dynamic>>? get errorStream => null;

  /// Whether the player has been told to play. Null on engines that don't
  /// expose their own intent, and callers then fall back to "not playing".
  ///
  /// This exists because `isPlaying` is derived: a viewer pause, a starved
  /// stream and a transient audio focus loss all read as not playing. Only a
  /// starved stream leaves this true.
  bool? get playWhenReady => null;

  Map<String, dynamic> getDeviceProfile({bool useProgressiveTranscode = false});

  Future<void> setPlaybackSpeed(double speed);
  Future<void> setAudioTrack(int index);
  Future<void> setSubtitleTrack(
    int index, {
    bool isBitmapSubtitle = false,
    String? subtitleCodec,
    bool isExternalSubtitle = false,
    String? externalSubtitleUrl,
  });
  Future<void> disableSubtitleTrack();

  /// Selects a secondary subtitle by a 1-based embedded track number or an external
  /// URL. Omit both to turn it off. Backends advertise support through
  /// [SecondarySubtitleBackend].
  Future<void> setSecondarySubtitle({
    String? url,
    String? codec,
    String? language,
    int? embeddedTrackId,
  }) async {}
  /// Additional delay, in seconds, on top of the primary subtitle delay.
  Future<void> setSecondarySubtitleDelay(double seconds) async {}

  /// Null fontSize or textColor follows the primary style. verticalOffset adds spacing
  /// between the tracks as a fraction of player height. Positive values increase the
  /// gap. Top-aligned secondary text moves down, and centered layouts may move both
  /// tracks.
  Future<void> configureSecondarySubtitleStyle({
    double? fontSize,
    double? verticalOffset,
    int? textColor,
  }) async {}
  Future<void> waitForTracksReady();
  Future<void> waitForEmbeddedSubtitleCount(int count);
  Future<void> setVolume(double volume);
  Future<void> setAudioDelay(double seconds);
  double get subtitleDelaySeconds => 0;
  Future<void> setSubtitleDelay(double seconds);
  Future<void> addExternalSubtitle(
    String url, {
    String? title,
    String? language,
    String? codec,
  });

  /// [shadowColor] is zero for no shadow. [shadowOffset] and [shadowBlur] are
  /// fractions of the text size, and [fontFamily] is empty for the player's
  /// own font.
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
  });

  Future<void> setSubtitleRendererMode(SubtitleRendererMode mode);

  bool get supportsRuntimeTrackSelection;

  /// Whether a direct-played source can switch audio tracks in place through
  /// [setAudioTrack]. When true the manager skips the PlaybackInfo round trip
  /// and player rebuild that a re-resolve costs, since every embedded track is
  /// already in the stream.
  bool get supportsDirectPlayAudioSwitch => false;

  int? get activeSubtitleTrackIndex => null;

  Future<int?> getActiveSubtitleTrackIndexAsync() async => null;

  bool get requiresStartupMediaReadyCheck => true;

  bool get nativelyHandlesStartPosition => false;

  /// Whether this backend requests and holds Android audio focus itself, like
  /// media3/ExoPlayer built with handleAudioFocus=true. When true, the Dart
  /// audio_session layer stays out of the way so the two do not fight over focus
  /// and pause each other.
  bool get managesAudioFocus => false;

  bool get canRenderBitmapSubtitles;

  /// Whether the player reads subtitle tracks out of the stream itself. A
  /// browser only shows what it is handed as its own file, so subtitles living
  /// inside the container have to be added the same way an external one is,
  /// even when nothing stripped them from the stream.
  bool get demuxesEmbeddedSubtitles => true;

  /// Whether HEVC only plays from the original file. The device decodes it in
  /// software, and its native player can't take a server HLS copy of it.
  bool get decodesHevcOnlyFromOriginalFile => false;

  /// Caption tracks the player found inside the video, which no server stream
  /// list can describe. Empty on engines that don't decode them.
  List<EmbeddedCaptionTrack> get embeddedCaptionTracks => const [];

  /// The audio and subtitle tracks the player found in the file it plays, as
  /// `MediaStreams` maps, for a file opened with no server item to describe
  /// it. Empty on engines that don't report them.
  List<Map<String, dynamic>> get fileMediaStreams => const [];

  /// Turns on one of [embeddedCaptionTracks]. Turning captions back off goes
  /// through [disableSubtitleTrack], the same as any other subtitle.
  Future<void> setEmbeddedCaptionTrack(int id) async {}

  /// Picks a live stream back up after the player ran out of media, returning
  /// whether it could. A live source has no end, so reaching one means the
  /// source starved, and the cheapest answer is to re-open it where the stream
  /// is now rather than tear the server session down. False means the engine
  /// did nothing, and the caller must escalate rather than wait for a recovery
  /// that is never coming.
  Future<bool> resumeLiveEdge() async => false;

  /// Gives the stream that is playing new credentials (see
  /// [StreamCredentialRefresher]) without reopening it, returning whether
  /// its next requests carry them. False means the engine can't change a
  /// stream it has opened, and the caller has to reopen it to renew them.
  Future<bool> updateStreamCredentials(StreamCredentials credentials) async =>
      false;

  /// Where a live stream can be sought within, or null when it keeps nothing
  /// to go back to, as a tuner's raw transport stream doesn't.
  LiveSeekWindow? get liveSeekWindow => null;

  /// Fires when the player's own track list changes. Captions carried inside
  /// the video turn up part way through playback, so a menu built when the
  /// stream started has to be rebuilt when this fires.
  Stream<void> get tracksChangedStream => const Stream.empty();

  /// How long this player usually takes to render again after a seek. Only
  /// paces how often SyncPlay may correct: the cost it actually compensates
  /// for is measured from the player, never taken from here.
  Duration get typicalSeekLatency => const Duration(milliseconds: 1500);

  /// The longest a seek on this player may plausibly take. SyncPlay treats a
  /// gap larger than this as the client being genuinely late rather than as
  /// the seek still landing, and stops waiting on a seek that exceeds it.
  /// Backends that restart a transcode to seek need this much higher than the
  /// in-buffer seek a desktop player does.
  Duration get maxSeekLatency => const Duration(seconds: 8);

  /// Whether the rate can be changed a few percent mid-playback without the
  /// audio dropping or glitching. mpv and ExoPlayer stretch audio in place;
  /// the AVPlayer-based engines rebuild the audio pipeline on every rate write
  /// and cannot pass Dolby audio through at anything but 1x. SyncPlay only
  /// nudges the rate where this is true, and holds the player instead where
  /// it is not.
  bool get supportsSmoothRateChange => true;

  /// Detect encoded letterbox and crop it. Cover-zoom is not this.
  ///
  /// Desktop libmpv and Android Media3 ship a cropper. Aether / Tizen / HTML
  /// return [UnsupportedLetterboxCropper] until they implement [LetterboxCropper].
  LetterboxCropper get letterboxCropper => const UnsupportedLetterboxCropper();

  bool get supportsLetterboxCrop => letterboxCropper.isSupported;

  void dispose();
}
