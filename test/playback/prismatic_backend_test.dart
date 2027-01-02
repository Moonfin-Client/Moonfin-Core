import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin/data/services/log_service.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/playback/hdr_video_window.dart';
import 'package:moonfin/playback/prismatic_backend.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin_native_video/moonfin_native_video.dart';
import 'package:playback_core/playback_core.dart';
import 'package:prismatic_engine/prismatic_engine.dart';
import 'package:server_core/server_core.dart';

import '../util/media_segment_fakes.dart';

class _FakeClientFactory extends Fake implements MediaServerClientFactory {}

/// Answers with a direct stream, or a converted one when that's all it may.
class _Resolver extends MediaStreamResolver {
  final List<bool> directPlay = [];

  @override
  Future<StreamResolutionResult> resolve(
    dynamic mediaItem, {
    Map<String, dynamic>? deviceProfile,
    int? maxStreamingBitrate,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    int? startTimeTicks,
    String? mediaSourceId,
    bool pinMediaSource = false,
    bool enableDirectPlay = true,
    bool enableDirectStream = true,
    bool enableTranscoding = true,
  }) async {
    directPlay.add(enableDirectPlay);
    return StreamResolutionResult(
      streamUrl: enableDirectPlay ? 'https://host/x' : 'https://host/x.m3u8',
      mediaSourceId: 'x',
      liveStreamId: (mediaItem as Map)['Type'] == 'TvChannel' ? 'live' : null,
      playMethod: enableDirectPlay
          ? StreamPlayMethod.directPlay
          : StreamPlayMethod.transcode,
      mediaStreams: const [],
    );
  }
}

final _player = Object();

/// Stands in for the runner's window behind the app's own.
class _FakeWindow extends Fake implements HdrVideoWindow {
  final List<String> log = [];

  @override
  Future<int?> create(Object player) async => 4242;

  @override
  Future<void> claim(Object presenter, Rect rect) async =>
      log.add('claim ${rect.width.round()}');

  @override
  Future<void> release(Object presenter) async => log.add('release');

  @override
  Future<void> destroy(Object player) async => log.add('destroy');
}

class _FakeEngineApi implements EngineApi {
  int _nextMedia = 1;
  int _selectedTrack = -1;
  int _sequence = 0;
  double _rate = 1.0;
  bool _paused = false;
  int _positionUs = 0;
  int lengthUs = 12000000;
  final List<EngineEvent> _queued = [];

  MediaSource? lastSource;
  StateError? openError;
  bool hardwareDecodes = false;
  bool hardwareAllowed = true;
  int received = 0;
  final List<String> logLines = [];
  final List<int?> readAhead = [];
  int liveAtUs = 0;
  int trackSwitches = 0;
  int? audioTrackNumber;
  final List<HttpMediaSource?> renewed = [];
  int? lastTexture;
  int? lastPush;
  int subtitleTrack = -1;
  int subtitleDelayUs = 0;
  int audioDelayUs = 0;
  int audioChannels = -1;
  Set<CodedSound> passthrough = const {};
  bool? nightMode;
  bool passesThrough = false;
  PictureArea? crop;
  PictureSize? shownSize;
  CheckedPicture checked = (
    width: 1920,
    height: 1080,
    inside: (x: 0, y: 138, width: 1920, height: 804),
    hdr: PictureHdr.none,
  );
  double volume = 1;
  SubtitleStyle? subtitleStyle;
  final List<MediaSource> subtitleFiles = [];
  int secondSubtitleTrack = -1;
  int secondSubtitleDelayUs = 0;
  SubtitleStyle? secondSubtitleStyle;
  final List<MediaSource> secondSubtitleFiles = [];

  double get rate => _rate;

  @override
  EngineCapabilities capabilities() => const EngineCapabilities(
    flags: 0,
    defaultEventCapacity: 16,
    maxEventCapacity: 64,
    maxSourceHintLen: 256,
    abiMajor: 1,
    abiMinor: 0,
  );

  @override
  void shutdown() {}

  @override
  int openMedia(MediaSource source, {int startUs = 0, int audioTrack = -1}) {
    if (openError case final error?) throw error;
    lastSource = source;
    _selectedTrack = audioTrack;
    _paused = false;
    _rate = 1.0;
    _positionUs = startUs;
    return _nextMedia++;
  }

  @override
  void destroyMedia(int media) {}

  @override
  void renewMedia(int media, HttpMediaSource? source) => renewed.add(source);

  @override
  void play(int media) => _paused = false;

  @override
  void pause(int media) => _paused = true;

  @override
  int seek(int media, int targetUs) {
    _positionUs = targetUs;
    seeks.add(targetUs);
    return 0;
  }

  final seeks = <int>[];

  @override
  void stop(int media) => _paused = true;

  @override
  void setVolume(int media, double volume) => this.volume = volume;

  @override
  void setRate(int media, double rate) => _rate = rate <= 0 ? 1.0 : rate;

  @override
  void selectAudioTrack(int media, int index) {
    _selectedTrack = index;
    trackSwitches++;
  }

  @override
  void selectAudioTrackNumber(int media, int number) =>
      audioTrackNumber = number;

  @override
  void selectSubtitleTrack(int media, int index, {bool second = false}) =>
      second ? secondSubtitleTrack = index : subtitleTrack = index;

  @override
  void openSubtitle(int media, MediaSource source, {bool second = false}) =>
      (second ? secondSubtitleFiles : subtitleFiles).add(source);

  @override
  void setAudioDelay(int media, int delayUs) => audioDelayUs = delayUs;

  @override
  void setAudioChannels(int media, int max) => audioChannels = max;

  @override
  void setHardwareDecoding(int media, bool on) => hardwareAllowed = on;

  @override
  void setReadAhead(int media, int? aheadUs, String folder, int maxBytes) =>
      readAhead.add(aheadUs);

  @override
  void setPassthrough(int media, Set<CodedSound> codecs) =>
      passthrough = codecs;

  @override
  void setNightMode(int media, bool on) => nightMode = on;

  @override
  bool passingThrough(int media) => passesThrough;

  @override
  void checkBars(int media) => queue(EngineEventKind.barsChecked);

  @override
  CheckedPicture checkedPicture(int media) => checked;

  @override
  PictureSize? pictureSize(int media) => shownSize;

  @override
  void setCrop(int media, PictureArea? crop) => this.crop = crop;

  @override
  void setSubtitleDelay(int media, int delayUs, {bool second = false}) =>
      second ? secondSubtitleDelayUs = delayUs : subtitleDelayUs = delayUs;

  double subtitleClearance = 0;

  @override
  void setSubtitleClearance(int media, double share) =>
      subtitleClearance = share;

  @override
  void setSubtitleStyle(
    int media,
    SubtitleStyle style, {
    bool second = false,
  }) => second ? secondSubtitleStyle = style : subtitleStyle = style;

  @override
  List<EngineEvent> pumpEvents(int media) {
    final drained = List<EngineEvent>.of(_queued);
    _queued.clear();
    return drained;
  }

  @override
  int positionUs(int media) => _positionUs;

  @override
  int liveEdgeUs(int media) => liveAtUs;

  @override
  int durationUs(int media) => lengthUs;

  @override
  int bufferedUs(int media) => (_positionUs + 5000000).clamp(0, lengthUs);

  @override
  int receivedBytes(int media) => received;

  @override
  List<String> takeLog() {
    final lines = List.of(logLines);
    logLines.clear();
    return lines;
  }

  @override
  bool isPaused(int media) => _paused;

  @override
  int audioTrack(int media) => _selectedTrack;

  @override
  bool hardwareDecoding(int media) => hardwareDecodes;

  @override
  int createVideoOutput(String title) => 11;

  @override
  int createTextureVideoOutput(int texture, int pushFn) {
    lastTexture = texture;
    lastPush = pushFn;
    return 12;
  }

  @override
  int createWindowVideoOutput(int window, {int? decoderWindow}) {
    windows.add((window: window, decoder: decoderWindow));
    return 15;
  }

  final windows = <({int window, int? decoder})>[];

  ({int display, int surface, int redraw, int redrawArg})? lastWindow;
  ({int x, int y, int width, int height, int scale, VideoFit fit})? lastPlace;

  @override
  ({int output, int surface}) createSurfaceVideoOutput(
    int display,
    int surface,
    int redrawFn,
    int redrawArg,
  ) {
    lastWindow = (
      display: display,
      surface: surface,
      redraw: redrawFn,
      redrawArg: redrawArg,
    );
    return (output: 14, surface: 15);
  }

  @override
  void placeSurface(
    int surface, {
    required int x,
    required int y,
    required int width,
    required int height,
    required int scale,
    required VideoFit fit,
  }) {
    lastPlace = (
      x: x,
      y: y,
      width: width,
      height: height,
      scale: scale,
      fit: fit,
    );
  }

  @override
  void releaseSurface(int surface) {}

  @override
  int createAudioOutput() => 13;

  @override
  void attachOutput(int media, int output) {}

  @override
  void detachOutput(int media) {}

  void queue(EngineEventKind kind, {int code = 0}) {
    _queued.add(
      EngineEvent(
        kind: kind,
        code: code,
        sequence: ++_sequence,
        timestamp: Duration.zero,
      ),
    );
  }
}

const _textureChannel = MethodChannel('dev.prismaticengine/texture');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _FakeEngineApi api;
  late PrismaticController controller;

  setUp(() {
    api = _FakeEngineApi();
    controller = PrismaticController(api);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_textureChannel, (call) async {
          return {'id': 7, 'texture': 111, 'push': 222};
        });
  });

  tearDown(() {
    controller.dispose();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_textureChannel, null);
  });

  Future<PrismaticBackend> makeBackend(
    PrismaticController controller, {
    PrismaticController? airPlayController,
    UserPreferences? prefs,
    bool inBrowser = false,
    bool? inSurfaceView,
    bool? cropsBars,
    HdrVideoWindow? runnerWindow,
  }) async {
    return PrismaticBackend(
      prefs ?? await testPrefs(),
      controller: controller,
      airPlayController: airPlayController,
      inBrowser: inBrowser,
      inSurfaceView: inSurfaceView,
      cropsBars: cropsBars,
      runnerWindow: runnerWindow,
    );
  }

  /// A backend that shows video in Android's surface view, with the engine
  /// taken as loaded, and that view.
  Future<(PrismaticBackend, PrismaticSurfaceView)> surfaceBackend({
    UserPreferences? prefs,
    bool inBrowser = false,
  }) async {
    const engineLoad = MethodChannel('dev.prismaticengine/window');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(engineLoad, (call) async => null);
    addTearDown(() => messenger.setMockMethodCallHandler(engineLoad, null));
    // It loads once for all tests, and never finishes on a fake clock.
    await PrismaticSurfaceView.warmUp();
    final backend = await makeBackend(
      controller,
      prefs: prefs,
      inBrowser: inBrowser,
      inSurfaceView: true,
    );
    addTearDown(backend.dispose);
    final view = backend.buildView(fit: BoxFit.contain) as UnscaledPlatformView;
    return (backend, view.child as PrismaticSurfaceView);
  }

  test('in a browser the picture goes in an element of the page', () async {
    final (backend, view) = await surfaceBackend(inBrowser: true);
    final starting = backend.play({'url': 'https://host/x.mkv'});
    // A page has no second surface for a decoder.
    view.onReady(() async => (window: 5, decoder: 0));
    await starting;
    expect(api.windows.map((w) => w.window), [5]);
    expect(api.lastTexture, isNull);
    expect(backend.supportsLetterboxCrop, isTrue);
    // No browser is there to ask, so the profile only has what every one shows.
    expect(
      backend.getDeviceProfile()['DirectPlayProfiles'],
      contains(containsPair('VideoCodec', 'h264')),
    );
  });

  test('says whether there is an engine to play with', () async {
    expect((await makeBackend(controller)).loads, isTrue);
    expect(PrismaticBackend(await testPrefs()).loads, isFalse);
  });

  test('notes what the engine was last told to do', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    String last() => PrismaticBackend.lastAction.value!;
    await backend.play({'url': 'https://host/x.mkv'});
    expect(last(), matches(r'^open@\d\d:\d\d:\d\d$'));
    await backend.pause();
    expect(last(), startsWith('pause@'));
    await backend.seekTo(const Duration(seconds: 5));
    expect(last(), startsWith('seek@'));
    await backend.stop();
    expect(last(), startsWith('stop@'));
  });

  test('an audio track is switched by its place among the audio tracks', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    await backend.play({'url': '/media/tracks.mkv'});
    await backend.setAudioTrack(2);
    expect(api.audioTrackNumber, 1);
  });

  test('AirPlay takes video to the TV and leaves music here', () async {
    addTearDown(() => PrismaticBackend.airPlayTakesVideo = false);
    final tv = _FakeEngineApi();
    final backend = await makeBackend(
      controller,
      airPlayController: PrismaticController(tv),
    );
    addTearDown(backend.dispose);
    const video = {'url': 'https://host/a.mp4', 'mediaType': 'video'};
    await backend.play(video);
    expect(backend.onAirPlay, isFalse);
    expect(backend.canRenderBitmapSubtitles, isTrue);

    PrismaticBackend.airPlayTakesVideo = true;
    await backend.play(video, startPosition: const Duration(seconds: 5));
    expect(backend.onAirPlay, isTrue);
    expect((tv.lastSource! as HttpMediaSource).url, 'https://host/a.mp4');
    expect(backend.position, const Duration(seconds: 5));
    expect(backend.canRenderBitmapSubtitles, isFalse);
    expect(backend.getDeviceProfile()['Name'], 'Moonfin AirPlay');

    await backend.play({'url': 'https://host/a.flac', 'mediaType': 'audio'});
    expect(backend.onAirPlay, isFalse);
  });

  test('a recording still being written starts at its beginning', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    const url = 'https://host/recording/main.m3u8';
    await backend.play({'url': url, 'isLive': true});
    expect(api._positionUs, 0);
    final recording = {'url': url, 'declaredDurationMs': 3600000};
    await backend.play(recording);
    expect(api._positionUs, 1);
    await backend.play(recording, startPosition: const Duration(minutes: 1));
    expect(api._positionUs, 60000000);
  });

  test('the length of a recording grows while it is still being written', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    final durations = <Duration>[];
    backend.durationStream.listen(durations.add);
    await backend.play({
      'url': 'https://host/recording/main.m3u8',
      'declaredDurationMs': 3600000,
    });
    api.queue(EngineEventKind.opened);
    await Future<void>.delayed(const Duration(milliseconds: 300));
    api.lengthUs = 15000000;
    await Future<void>.delayed(const Duration(milliseconds: 600));
    expect(durations, const [Duration(seconds: 12), Duration(seconds: 15)]);
  });

  test('play opens the local path and pushes frames into the host texture', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    await backend.play({'url': 'file:///media/pulse.mp4', 'autoPlay': true});
    expect(api.lastSource, isA<LocalMediaSource>());
    // Windows writes the same path with backslashes.
    expect(
      (api.lastSource! as LocalMediaSource).path,
      Uri.file('/media/pulse.mp4').toFilePath(),
    );
    expect(api.lastTexture, 111);
    expect(api.lastPush, 222);
    expect(backend.isPlaying, isTrue);
  });

  test('music opens with no picture, is ready once opened and is leveled', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    await backend.play({
      'url': '/media/song.flac',
      'mediaType': 'audio',
      'normalizationGainDb': -6.0,
    });
    expect(api.lastTexture, isNull);
    expect(backend.isBuffering, isTrue);
    api.queue(EngineEventKind.opened);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(backend.isBuffering, isFalse);
    expect(api.volume, closeTo(0.501, 0.001));
  });

  test("the texture shows only once a video's first picture is in it", () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    await backend.play({'url': '/media/pulse.mp4'});
    expect(backend.texture.value, isNull);
    api.queue(EngineEventKind.firstPresented);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(backend.texture.value?.id, 7);
    await backend.stop();
    expect(backend.texture.value, isNull);
  });

  test('black bars are cropped as the picture changes shape', () async {
    final prefs = await testPrefs();
    await prefs.set(UserPreferences.cropBlackBars, true);
    await prefs.set(UserPreferences.cropBlackBarsIntervalSeconds, 1);
    final backend = await makeBackend(
      controller,
      prefs: prefs,
      cropsBars: true,
    );
    final film = {
      'url': '/media/film.mkv',
      'videoWidth': 1920,
      'videoHeight': 1080,
    };
    fakeAsync((async) {
      void watch(int seconds) => async.elapse(Duration(seconds: seconds));
      backend.play(film);
      async.flushMicrotasks();
      expect(api.crop, isNull);
      api.queue(EngineEventKind.firstPresented);
      async.elapse(const Duration(milliseconds: 100));
      expect(backend.texture.value?.size, const Size(1920, 1080));

      watch(10);
      expect(api.crop, (x: 0, y: 138, width: 1920, height: 804));
      expect(backend.texture.value?.size, const Size(1920, 804));
      expect(backend.letterboxCropper.isApplied, isTrue);
      expect(backend.cropFillsWindow(width: 1920, height: 1080), isTrue);
      expect(backend.cropFillsWindow(width: 5120, height: 1440), isFalse);

      // A black picture says nothing about the bars.
      const none = (x: 0, y: 0, width: 0, height: 0);
      api.checked = (width: 1920, height: 1080, inside: none, hdr: PictureHdr.none);
      watch(5);
      expect(api.crop, isNotNull);

      // The same video opened again is a new session, which is told at once.
      api.crop = null;
      backend.play(film);
      async.flushMicrotasks();
      expect(api.crop, isNotNull);
      api.queue(EngineEventKind.firstPresented);
      async.elapse(const Duration(milliseconds: 100));
      expect(backend.texture.value?.size, const Size(1920, 804));

      const all = (x: 0, y: 0, width: 1920, height: 1080);
      api.checked = (width: 1920, height: 1080, inside: all, hdr: PictureHdr.none);
      watch(5);
      expect(api.crop, isNull);
      expect(backend.texture.value?.size, const Size(1920, 1080));
      expect(backend.letterboxCropper.isApplied, isFalse);

      backend.stop();
      backend.dispose();
      watch(60);
    });
  });

  test('a crop before the first picture sizes the texture', () async {
    final backend = await makeBackend(controller, cropsBars: false);
    addTearDown(backend.dispose);
    await backend.play({
      'url': '/media/film.mkv',
      'videoWidth': 1920,
      'videoHeight': 1080,
    });
    await backend.setLetterboxCrop(
      const LetterboxCropRect(w: 1920, h: 804, x: 0, y: 138),
    );
    api.queue(EngineEventKind.firstPresented);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(backend.texture.value?.size, const Size(1920, 804));
  });

  test('the picture is laid out at the size the engine shows it at', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    await backend.configureSubtitleStyle(fontSize: 24);
    await backend.play({
      'url': '/media/film.mkv',
      'videoWidth': 1920,
      'videoHeight': 1080,
    });
    expect(api.subtitleStyle?.size, 55);
    // The container trims the bars off, which the server doesn't say.
    api.shownSize = (width: 1920, height: 810);
    api.queue(EngineEventKind.pictureSized);
    api.queue(EngineEventKind.firstPresented);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(backend.texture.value?.size, const Size(1920, 810));
    expect(api.subtitleStyle?.size, closeTo(55 * 4 / 3, 1e-6));

    // A live channel can change shape while it plays.
    api.shownSize = (width: 1440, height: 1080);
    api.queue(EngineEventKind.pictureSized);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(backend.texture.value?.size, const Size(1440, 1080));
  });

  test('a live playlist can be gone back in up to its live edge', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    await backend.play({'url': 'http://host/live.m3u8', 'isLive': true});
    expect((api.lastSource! as HttpMediaSource).endless, isFalse);
    expect(backend.liveSeekWindow, isNull);
    api.liveAtUs = 90000000;
    final window = backend.liveSeekWindow!;
    expect(window.start, Duration.zero);
    expect(window.edge, const Duration(seconds: 90));
  });

  test('a stalled live playlist picks up at its live edge', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    await backend.play({'url': 'http://host/live.m3u8', 'isLive': true});
    expect(await backend.resumeLiveEdge(), isFalse);
    api.liveAtUs = 90000000;
    expect(await backend.resumeLiveEdge(), isTrue);
    expect(api.seeks, [90000000]);

    api.queue(EngineEventKind.failed);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(await backend.resumeLiveEdge(), isFalse);
  });

  test("a tuner's stream opens as one that never ends", () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    await backend.play({'url': 'http://host/stream.ts', 'isLive': true});
    expect((api.lastSource! as HttpMediaSource).endless, isTrue);

    await backend.updateStreamCredentials(
      const StreamCredentials(streamUrl: 'http://host/stream.ts?t=2'),
    );
    api.queue(EngineEventKind.expired);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(api.renewed.single?.endless, isTrue);

    await backend.play({'url': 'http://host/movie.mkv'});
    expect((api.lastSource! as HttpMediaSource).endless, isFalse);
  });

  test('hardware decoding is what the engine says of the open video', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    api.hardwareDecodes = true;
    expect(backend.hardwareDecoding, isFalse);
    await backend.play({'url': 'file:///media/pulse.mp4', 'autoPlay': true});
    expect(backend.hardwareDecoding, isTrue);
  });

  test('turning hardware decoding off keeps the engine in software', () async {
    final prefs = await testPrefs();
    final backend = await makeBackend(controller, prefs: prefs);
    addTearDown(backend.dispose);
    await backend.play({'url': '/media/pulse.mp4'});
    expect(api.hardwareAllowed, isTrue);

    await prefs.set(UserPreferences.hardwareDecoding, false);
    await backend.play({'url': '/media/pulse.mp4'});
    expect(api.hardwareAllowed, isFalse);
  });

  test('a streamed video loads as far ahead as the viewer picked', () async {
    final prefs = await testPrefs();
    final backend = await makeBackend(controller, prefs: prefs);
    addTearDown(backend.dispose);
    Future<void> play(Map<String, Object> payload) async {
      await backend.play(payload);
      await pumpEventQueue();
    }

    const film = 'https://media.example/film.mkv';
    await play({'url': film});
    expect(api.readAhead, isEmpty);

    await prefs.set(UserPreferences.bufferAhead, '300');
    await play({'url': film});
    await prefs.set(UserPreferences.bufferAhead, 'whole');
    await play({'url': film});
    expect(api.readAhead, [300000000, null]);

    api.readAhead.clear();
    await play({'url': '/media/film.mkv'});
    await play({'url': 'https://media.example/film.m3u8'});
    await play({'url': film, 'isLive': true});
    await play({'url': film, 'mediaType': 'audio'});
    expect(api.readAhead, isEmpty);
  });

  group('on a window the engine can show video under', () {
    final seeThrough = <bool>[];

    setUp(() {
      seeThrough.clear();
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(_textureChannel, (call) async {
            if (call.method == 'seeThrough') {
              seeThrough.add(call.arguments as bool);
            }
            return switch (call.method) {
              'surface' => {
                'display': 31,
                'surface': 32,
                'redraw': 33,
                'redrawArg': 34,
              },
              'viewOffset' => [26, 50],
              'seeThrough' => null,
              _ => {'id': 7, 'texture': 111, 'push': 222},
            };
          });
    });

    test('play opens a surface there and places it under the view', () async {
      final backend = await makeBackend(controller);
      addTearDown(backend.dispose);
      await backend.play({'url': '/media/pulse.mp4'});
      expect(api.lastWindow?.surface, 32);
      expect(api.lastTexture, isNull);
      expect(backend.underlay.value, isTrue);
      expect(backend.texture.value, isNull);

      backend.underFit = BoxFit.cover;
      backend.placeUnder(
        const Rect.fromLTWH(0, 100, 2560, 1440),
        by: _player,
        pixelRatio: 2,
      );
      await Future<void>.delayed(Duration.zero);
      expect(api.lastPlace, (
        x: 26,
        y: 100,
        width: 1280,
        height: 720,
        scale: 2,
        fit: VideoFit.cover,
      ));

      // The next video opens a surface of its own, put where the last was.
      api.lastPlace = null;
      await backend.play({'url': '/media/next.mp4'});
      await Future<void>.delayed(Duration.zero);
      expect(api.lastPlace?.width, 1280);

      backend.placeUnder(null, by: _player);
      await Future<void>.delayed(Duration.zero);
      expect(api.lastPlace?.width, 0);
      await backend.stop();
      expect(backend.underlay.value, isFalse);
    });

    test('a place given up late leaves the surface where the next put it', () async {
      final backend = await makeBackend(controller);
      addTearDown(backend.dispose);
      await backend.play({'url': '/media/pulse.mp4'});
      final mini = Object();
      backend.placeUnder(const Rect.fromLTWH(0, 0, 1920, 1080), by: _player);
      expect(backend.underShownBy.value, same(_player));

      backend.placeUnder(const Rect.fromLTWH(20, 900, 192, 108), by: mini);
      backend.placeUnder(null, by: _player);
      await Future<void>.delayed(Duration.zero);
      expect(api.lastPlace?.width, 192);
      expect(backend.underShownBy.value, same(mini));

      backend.placeUnder(null, by: mini);
      await Future<void>.delayed(Duration.zero);
      expect(api.lastPlace?.width, 0);
      expect(backend.underShownBy.value, isNull);
    });

    test('the view turns see-through once the surface has a picture', () async {
      final backend = await makeBackend(controller);
      addTearDown(backend.dispose);
      await backend.play({'url': '/media/pulse.mp4'});
      await Future<void>.delayed(Duration.zero);
      expect(seeThrough, isEmpty);
      api.queue(EngineEventKind.firstPresented);
      await Future<void>.delayed(const Duration(milliseconds: 100));
      expect(seeThrough, [true]);
    });

    test('a crop leaves out the sides that the surface cuts off', () async {
      final backend = await makeBackend(controller, cropsBars: false);
      addTearDown(backend.dispose);
      await backend.play({'url': '/media/film.mkv'});
      backend.placeUnder(const Rect.fromLTWH(0, 0, 1280, 720), by: _player);
      await backend.setLetterboxCrop(
        const LetterboxCropRect(w: 1920, h: 804, x: 0, y: 138),
      );
      expect(api.crop, (x: 0, y: 138, width: 1920, height: 804));

      backend.underFit = BoxFit.cover;
      await Future<void>.delayed(Duration.zero);
      expect(api.crop, (x: 245, y: 138, width: 1429, height: 804));

      await backend.setLetterboxCrop(null);
      expect(api.crop, isNull);
    });

    test('subtitles stay clear of the controls in every video and fit', () async {
      final backend = await makeBackend(controller, cropsBars: false);
      addTearDown(backend.dispose);
      await backend.setSubtitleClearance(0.25, aspectRatio: 16 / 9);
      await backend.play({'url': '/media/pulse.mp4'});
      expect(api.subtitleClearance, 0.25);

      // Bars take up an eighth of the height below a picture this wide.
      const wide = LetterboxCropRect(w: 1920, h: 810, x: 0, y: 135);
      await backend.setLetterboxCrop(wide);
      expect(api.subtitleClearance, closeTo(1 / 6, 1e-6));
      backend.underFit = BoxFit.cover;
      expect(api.subtitleClearance, 0.25);

      await backend.setSubtitleClearance(0);
      expect(api.subtitleClearance, 0);
    });

    test('subtitles stay in a zoomed picture without the controls', () async {
      const narrow = LetterboxCropRect(w: 1440, h: 1080, x: 240, y: 0);
      final backend = await makeBackend(controller, cropsBars: false);
      addTearDown(backend.dispose);
      api.hardwareDecodes = true;
      backend.underFit = BoxFit.cover;
      await backend.play({'url': '/media/pulse.mp4'});
      await backend.setLetterboxCrop(narrow);
      expect(api.subtitleClearance, closeTo(1 / 8, 1e-6));
    });

    test('on Android a zoom only cuts subtitles off in software', () async {
      const narrow = LetterboxCropRect(w: 1440, h: 1080, x: 240, y: 0);
      final (backend, view) = await surfaceBackend();
      view.onReady(() async => (window: 7, decoder: 8));
      backend.underFit = BoxFit.cover;
      await backend.play({'url': '/media/pulse.mp4'});
      await backend.setLetterboxCrop(narrow);
      expect(api.subtitleClearance, closeTo(1 / 8, 1e-6));

      api.hardwareDecodes = true;
      api.queue(EngineEventKind.firstPresented);
      await pumpEventQueue();
      await Future<void>.delayed(const Duration(milliseconds: 60));
      expect(api.subtitleClearance, 0);
    });

    test('text on a wide picture is as large as on a 16:9 one', () async {
      final backend = await makeBackend(controller, cropsBars: false);
      addTearDown(backend.dispose);
      await backend.configureSubtitleStyle(fontSize: 24);
      await backend.play({
        'url': '/media/pulse.mp4',
        'videoWidth': 1920,
        'videoHeight': 810,
        'secondarySubtitleFontSize': 12,
      });
      expect(api.subtitleStyle?.size, closeTo(55 * 4 / 3, 1e-6));
      expect(api.secondSubtitleStyle?.size, closeTo(27.5 * 4 / 3, 1e-6));

      // Zoomed, or in a window of its own shape, it fills the height.
      backend.underFit = BoxFit.cover;
      expect(api.subtitleStyle?.size, 55);
      backend.underFit = BoxFit.contain;
      expect(api.subtitleStyle?.size, closeTo(55 * 4 / 3, 1e-6));
      await backend.setSubtitleClearance(0, aspectRatio: 1920 / 810);
      expect(api.subtitleStyle?.size, 55);

      await backend.setSubtitleClearance(0, aspectRatio: 16 / 9);
      await backend.play({'url': '/media/pulse.mp4'});
      expect(api.subtitleStyle?.size, 55);
      expect(api.secondSubtitleStyle?.size, 55);
    });

    test('on Android a zoom only enlarges text in software', () async {
      const wide = LetterboxCropRect(w: 1920, h: 810, x: 0, y: 135);
      final (backend, view) = await surfaceBackend();
      view.onReady(() async => (window: 7, decoder: 8));
      await backend.configureSubtitleStyle(fontSize: 24);
      backend.underFit = BoxFit.cover;
      await backend.play({'url': '/media/pulse.mp4'});
      await backend.setLetterboxCrop(wide);
      expect(api.subtitleStyle?.size, 55);

      api.hardwareDecodes = true;
      api.queue(EngineEventKind.firstPresented);
      await pumpEventQueue();
      await Future<void>.delayed(const Duration(milliseconds: 60));
      expect(api.subtitleStyle?.size, closeTo(55 * 4 / 3, 1e-6));
    });

    test('a surface that fails to open falls back to the texture', () async {
      final backend = await makeBackend(controller);
      addTearDown(backend.dispose);
      final errors = <Map<String, dynamic>>[];
      backend.errorStream!.listen(errors.add);
      await backend.play(
        {'url': '/media/pulse.mp4'},
        startPosition: const Duration(seconds: 9),
      );
      api.queue(EngineEventKind.failed, code: MediaFailure.output.wireValue);
      await Future<void>.delayed(const Duration(milliseconds: 100));
      expect(errors, isEmpty);
      expect(backend.underlay.value, isFalse);
      expect(api.lastTexture, 111);
      expect(backend.position, const Duration(seconds: 9));
    });
  });

  test('on Android a video opens while the player\'s view comes up and shows on its windows', () async {
    final (backend, view) = await surfaceBackend();
    final errors = <Map<String, dynamic>>[];
    backend.errorStream!.listen(errors.add);
    var asked = 0;
    var gone = false;
    Future<PrismaticWindows> windows() async => gone
        ? (window: 0, decoder: 0)
        : (window: 70 + asked++, decoder: 90);

    final played = backend.play({'url': '/media/pulse.mp4'});
    await Future<void>.delayed(const Duration(milliseconds: 10));
    expect(api.lastSource, isNotNull);
    expect(api.windows, isEmpty);
    view.onReady(windows);
    await played;
    expect(api.windows, [(window: 70, decoder: 90)]);
    expect(api.lastTexture, isNull);

    // The surfaces go while the app is behind and the video takes the ones
    // that come back.
    gone = true;
    api.queue(EngineEventKind.outputLost);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(api.windows, hasLength(1));
    gone = false;
    view.onReady(windows);
    await pumpEventQueue();
    expect(api.windows.last, (window: 71, decoder: 90));
    expect(errors, isEmpty);
  });

  test('on Android a crashed video output is opened again once a play', () async {
    final (backend, view) = await surfaceBackend();
    final errors = <Map<String, dynamic>>[];
    backend.errorStream!.listen(errors.add);
    view.onReady(() async => (window: 70, decoder: 90));
    Future<void> crash() async {
      api.queue(EngineEventKind.outputLost);
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }

    await backend.play({'url': '/media/pulse.mp4'});
    await crash();
    expect(api.windows, hasLength(2));
    expect(errors, isEmpty);
    await crash();
    expect(api.windows, hasLength(2));
    expect(errors.single['recoverable'], isFalse);

    await backend.play({'url': '/media/pulse.mp4'});
    await crash();
    expect(api.windows, hasLength(4));
    expect(errors, hasLength(1));
  });

  test('on Android a video opened as the screen locks waits for the unlock', () async {
    final (backend, view) = await surfaceBackend();
    final states = TestWidgetsFlutterBinding.instance;
    final time = FakeAsync();
    states.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    time.run((_) => backend.play({'url': '/media/pulse.mp4'}));
    // The engine's load answers outside the fake time.
    await pumpEventQueue();
    time.elapse(const Duration(minutes: 1));
    states.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    time.elapse(const Duration(seconds: 5));
    expect(api.windows, isEmpty);
    view.onReady(() async => (window: 70, decoder: 90));
    await pumpEventQueue();
    time.flushMicrotasks();
    expect(api.windows, [(window: 70, decoder: 90)]);
  });

  test("on Android a view that never comes up isn't waited for forever", () async {
    final (backend, _) = await surfaceBackend();
    final time = FakeAsync();
    Object? failure;
    time.run((_) {
      backend
          .play({'url': '/media/pulse.mp4'})
          .catchError((Object e) => failure = e);
    });
    await pumpEventQueue();
    time.elapse(const Duration(seconds: 9));
    expect(failure, isNull);
    time.elapse(const Duration(seconds: 2));
    expect(failure, isA<TimeoutException>());
  });

  group('on Android a TV that switches its refresh rate', () {
    late Completer<int> switched;
    late int released;
    late PrismaticBackend backend;
    late PrismaticSurfaceView view;
    const film = {'url': '/media/film.mkv', 'videoFrameRate': 23.976};

    setUp(() async {
      switched = Completer();
      released = 0;
      const channel = MethodChannel('moonfin/display_rate');
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      messenger.setMockMethodCallHandler(channel, (call) async {
        if (call.method == 'release') {
          released++;
          if (!switched.isCompleted) switched.complete(0);
        }
        return switch (call.method) {
          'match' => {
            'width': 1920,
            'height': 1080,
            'refreshRate': 23.976,
            'switching': true,
          },
          'awaitSwitch' => switched.future,
          _ => null,
        };
      });
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
      final prefs = await testPrefs();
      await prefs.set(
        UserPreferences.refreshRateSwitchingBehavior,
        RefreshRateSwitchingBehavior.scaleOnTv,
      );
      (backend, view) = await surfaceBackend(prefs: prefs);
      view.onReady(() async => (window: 70, decoder: 90));
    });

    test('is waited for before the video opens', () async {
      final played = backend.play(film);
      await pumpEventQueue();
      expect(api.lastSource, isNull);
      switched.complete(1600);
      await played;
      expect(api.lastSource, isNotNull);
      expect(backend.isPlaying, isTrue);
    });

    test("doesn't open a video stopped in the meantime", () async {
      final played = backend.play(film);
      await pumpEventQueue();
      await backend.stop();
      await played;
      expect(api.lastSource, isNull);
    });

    test("starts where it's told, not where the last video ended", () async {
      final first = backend.play(film);
      switched.complete(1600);
      await first;
      await backend.seekTo(const Duration(seconds: 11));
      expect(backend.position, const Duration(seconds: 11));

      switched = Completer();
      final next = backend.play(film, startPosition: const Duration(seconds: 2));
      await pumpEventQueue();
      expect(backend.isPlaying, isFalse);
      expect(backend.position, const Duration(seconds: 2));
      await backend.seekTo(const Duration(seconds: 5));
      switched.complete(1600);
      await next;
      expect(backend.position, const Duration(seconds: 5));
    });

    test('goes back when music follows the video', () async {
      switched.complete(1600);
      await backend.play(film);
      expect(released, 0);
      await backend.play({'url': '/media/song.flac', 'mediaType': 'audio'});
      expect(released, 1);
    });

    test('leaves no start behind when stopped or failing to open', () async {
      const start = Duration(minutes: 10);
      final played = backend.play(film, startPosition: start);
      await pumpEventQueue();
      expect(backend.position, start);
      await backend.stop();
      await played;
      expect(backend.position, Duration.zero);

      api.openError = StateError('no such file');
      await expectLater(
        backend.play(film, startPosition: start),
        throwsStateError,
      );
      expect(backend.position, Duration.zero);
    });

    test('keeps a pause pressed in the meantime', () async {
      final played = backend.play(film);
      await pumpEventQueue();
      await backend.pause();
      switched.complete(1600);
      await played;
      expect(api.lastSource, isNotNull);
      expect(backend.isPlaying, isFalse);
    });
  });

  test("on Android music doesn't wait for the player's view", () async {
    final (backend, _) = await surfaceBackend();
    await backend.play({'url': '/media/song.flac', 'mediaType': 'audio'});
    expect(api.lastSource, isNotNull);
    expect(api.windows, isEmpty);
  });

  for (final lastAnswers in [false, true]) {
    test(
      'a view that comes up while a play asks the last one is shown on '
      'once${lastAnswers ? ', even when the last one answers' : ''}',
      () async {
        final (backend, view) = await surfaceBackend();
        final last = Completer<PrismaticWindows>();
        view.onReady(() => last.future);
        var asked = 0;
        Future<PrismaticWindows> windows() async =>
            (window: 70 + asked++, decoder: 90);

        final played = backend.play({'url': '/media/pulse.mp4'});
        await Future<void>.delayed(const Duration(milliseconds: 10));
        view.onReady(windows);
        if (lastAnswers) {
          last.complete((window: 50, decoder: 60));
        } else {
          last.completeError(MissingPluginException());
        }
        await played;
        await Future<void>.delayed(const Duration(milliseconds: 100));
        expect(api.windows, [(window: 70, decoder: 90)]);
      },
    );
  }

  for (final stopped in [true, false]) {
    test('a view that comes up just before a play is that play\'s'
        '${stopped ? ' after the last one stopped' : ''}', () async {
      final (backend, view) = await surfaceBackend();
      final first = backend.play({'url': '/media/pulse.mp4'});
      view.onReady(() async => (window: 70, decoder: 90));
      await first;
      if (stopped) await backend.stop();

      // The next view's answers come slowly while the app's busy opening.
      final answers = <Completer<PrismaticWindows>>[];
      view.onReady(() => (answers..add(Completer())).last.future);
      final played = backend.play({'url': '/media/pulse.mp4'});
      await Future<void>.delayed(const Duration(milliseconds: 10));
      for (final (i, answer) in answers.indexed) {
        answer.complete((window: 80 + i, decoder: 90));
      }
      await played;
      await Future<void>.delayed(const Duration(milliseconds: 100));
      expect(api.windows, hasLength(2));
      expect(api.seeks, isEmpty);
    });
  }

  test("the picture goes to the runner's window, which closes on stop", () async {
    final window = _FakeWindow();
    final backend = await makeBackend(controller, runnerWindow: window);
    addTearDown(backend.dispose);
    await backend.play({'url': '/media/hdr.mp4', 'videoRangeType': 'HDR10'});
    expect(api.lastWindow?.surface, 4242);
    expect(api.lastTexture, isNull);
    expect(backend.underlay.value, isTrue);

    backend.placeUnder(const Rect.fromLTWH(0, 0, 1920, 1080), by: _player);
    await Future<void>.delayed(Duration.zero);
    expect(window.log, ['release', 'claim 1920']);
    expect(api.lastPlace?.width, 1920);

    await backend.stop();
    expect(window.log, ['release', 'claim 1920', 'destroy', 'release']);
    expect(backend.underlay.value, isFalse);
  });

  test("HDR shows in the runner's window when its screen has it on", () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.windows;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    const display = MethodChannel('moonfin/hdr_display');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    bool? on = true;
    messenger.setMockMethodCallHandler(
      display,
      (_) async => on == null ? null : {'supported': true, 'enabled': on},
    );
    addTearDown(() => messenger.setMockMethodCallHandler(display, null));

    final backend = await makeBackend(controller, runnerWindow: _FakeWindow());
    addTearDown(backend.dispose);
    expect(await backend.showsHdr(), isFalse, reason: 'nothing in the window');
    await backend.play({'url': '/media/hdr.mp4', 'videoRangeType': 'HDR10'});
    expect(await backend.showsHdr(), isTrue);
    on = false;
    expect(await backend.showsHdr(), isFalse);
    on = null;
    expect(await backend.showsHdr(), isNull, reason: 'the screen said nothing');
  });

  test('a video the renderer setting keeps in the app stays on the texture', () async {
    final prefs = await testPrefs();
    await prefs.set(UserPreferences.videoRenderer, VideoRenderer.inApp);
    final backend = await makeBackend(
      controller,
      prefs: prefs,
      runnerWindow: _FakeWindow(),
    );
    addTearDown(backend.dispose);
    await backend.play({'url': '/media/hdr.mp4', 'videoRangeType': 'HDR10'});
    expect(api.lastTexture, 111);
    expect(backend.underlay.value, isFalse);
  });

  test('a source opened with autoPlay off stays paused', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    await backend.play({'url': 'file:///media/pulse.mp4', 'autoPlay': false});
    expect(backend.isPlaying, isFalse);
  });

  test('only a pause nobody asked for counts as the engine\'s own', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    await backend.play({'url': 'file:///media/pulse.mp4'});
    expect(backend.pausedByItself, isFalse);
    await backend.pause();
    expect(backend.pausedByItself, isFalse);
    await backend.resume();
    controller.pause();
    expect(backend.pausedByItself, isTrue);
  });

  test('play opens a server stream with its headers, trust setting and certificate', () async {
    gAllowSelfSignedCertificates = true;
    gIsOwnServerHost = (host) => host == 'own.test';
    gAcceptedCertificates = {'own.test:443': 'AQID', 'other.test:443': 'AQID'};
    setClientCertificates([
      const ClientCertificateMaterial(
        host: 'own.test',
        chainPem: 'chain',
        keyPem: 'key',
      ),
    ]);
    addTearDown(() {
      gAllowSelfSignedCertificates = false;
      gIsOwnServerHost = (_) => false;
      gAcceptedCertificates = {};
      setClientCertificates(const []);
    });
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);

    await backend.play(
      {
        'url': 'https://own.test/Videos/1/stream.mkv',
        'headers': {'Authorization': 'token'},
      },
      startPosition: const Duration(seconds: 600),
    );
    final own = api.lastSource! as HttpMediaSource;
    expect(own.url, 'https://own.test/Videos/1/stream.mkv');
    expect(own.headers, {'Authorization': 'token'});
    expect(own.allowUntrusted, isTrue);
    expect(own.acceptedCertificate, [1, 2, 3]);
    expect(own.clientCertificate, (chain: 'chain', key: 'key'));
    expect(backend.position, const Duration(seconds: 600));
    expect(backend.nativelyHandlesStartPosition, isTrue);

    await backend.play({'url': 'https://other.test/x.mkv'});
    final other = api.lastSource! as HttpMediaSource;
    expect(other.allowUntrusted, isFalse);
    expect(other.clientCertificate, isNull);
  });

  test('a login in the address goes to the engine as a header unless the server has its own', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);

    await backend.play({
      'url': 'https://user:p%40ss@strm.test/films/a@b.mkv?sig=a%2Fb',
    });
    final strm = api.lastSource! as HttpMediaSource;
    expect(strm.url, 'https://strm.test/films/a@b.mkv?sig=a%2Fb');
    expect(strm.headers, {'Authorization': 'Basic dXNlcjpwQHNz'});

    await backend.play({'url': 'https://us%zz:pw@strm.test/x.mkv'});
    expect(
      (api.lastSource! as HttpMediaSource).headers,
      {'Authorization': 'Basic dXMleno6cHc='},
    );

    await backend.play({
      'url': 'http://user:p%40ss@own.test/Videos/1/stream?ApiKey=token',
      'headers': {'Authorization': 'MediaBrowser Token="token"'},
    });
    final own = api.lastSource! as HttpMediaSource;
    expect(own.url, 'http://user:p%40ss@own.test/Videos/1/stream?ApiKey=token');
    expect(own.headers, {'Authorization': 'MediaBrowser Token="token"'});
  });

  test('a refused stream carries on with renewed credentials', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    final errors = <Map<String, dynamic>>[];
    backend.errorStream!.listen(errors.add);
    await backend.play({'url': 'https://host/x.mkv?token=old'});

    api.queue(EngineEventKind.expired);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(errors.single['event'], 'credentialsRefused');
    expect(api.renewed, isEmpty);

    const renewed = StreamCredentials(
      streamUrl: 'https://host/x.mkv?token=new',
      requestHeaders: {'Authorization': 'new'},
    );
    expect(await backend.updateStreamCredentials(renewed), isTrue);
    await Future<void>.delayed(Duration.zero);
    expect(api.renewed.single?.url, renewed.streamUrl);
    expect(api.renewed.single?.headers, renewed.requestHeaders);

    // Credentials that arrive ahead of a refusal answer it without asking.
    await backend.updateStreamCredentials(
      const StreamCredentials(streamUrl: 'https://host/x.mkv?token=newer'),
    );
    api.queue(EngineEventKind.expired);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(api.renewed.last?.url, 'https://host/x.mkv?token=newer');
    expect(errors, hasLength(1));
  });

  test("a new stream doesn't take the last one's renewed credentials", () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    final errors = <Map<String, dynamic>>[];
    backend.errorStream!.listen(errors.add);
    await backend.play({'url': 'https://host/a.mkv'});
    await backend.updateStreamCredentials(
      const StreamCredentials(streamUrl: 'https://host/a.mkv?token=new'),
    );

    await backend.play({'url': '/downloads/a.mkv'});
    await backend.play({'url': 'https://host/b.mkv'});
    api.queue(EngineEventKind.expired);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(api.renewed, isEmpty);
    expect(errors.single['event'], 'credentialsRefused');
  });

  test('a refusal nobody answers gives up', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    await backend.play({'url': 'https://host/x.mkv'});
    final source = api.lastSource! as HttpMediaSource;

    fakeAsync((async) {
      HttpMediaSource? answer = source;
      source.onExpired!().then((value) => answer = value);
      async.elapse(const Duration(seconds: 10));
      expect(answer, isNull);
    });

    await backend.updateStreamCredentials(
      const StreamCredentials(streamUrl: 'https://host/x.mkv?token=late'),
    );
    expect((await source.onExpired!())?.url, 'https://host/x.mkv?token=late');
  });

  test('a refusal the app has nothing new for gives up at once', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    await backend.play({'url': 'https://host/x.mkv'});
    final source = api.lastSource! as HttpMediaSource;

    final answer = source.onExpired!();
    backend.streamCredentialsUnchanged();
    expect(await answer.timeout(const Duration(seconds: 1)), isNull);
  });

  testWidgets('the picture keeps its shape and the app still takes clicks', (
    tester,
  ) async {
    final backend = (await tester.runAsync(() => makeBackend(controller)))!;
    addTearDown(backend.dispose);
    Future<void> play(Map<String, dynamic> size) => tester.runAsync(() async {
      await backend.play({'url': '/media/pulse.mp4', ...size});
      api.queue(EngineEventKind.firstPresented);
      await Future<void>.delayed(const Duration(milliseconds: 100));
    });
    await play({'videoWidth': 640, 'videoHeight': 480});

    var taps = 0;
    Widget app(Widget child) => Directionality(
      textDirection: TextDirection.ltr,
      child: Center(child: child),
    );
    final home = app(
      GestureDetector(onTap: () => taps++, child: const Text('Home')),
    );
    await tester.pumpWidget(home);
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: const Offset(400, 300));

    await tester.pumpWidget(
      app(
        SizedBox(
          width: 800,
          height: 450,
          child: backend.buildView(fit: BoxFit.contain),
        ),
      ),
    );
    await mouse.moveTo(const Offset(410, 310));
    await tester.pump();
    expect(tester.getRect(find.byType(Texture)).size, const Size(600, 450));

    // The next video arrives on the same texture.
    await play({});
    await tester.pump();
    expect(tester.getRect(find.byType(Texture)).size, const Size(800, 450));

    // A widescreen DVD, then a phone clip shown upright.
    await play({
      'videoWidth': 720,
      'videoHeight': 576,
      'videoAspectRatio': '16:9',
    });
    await tester.pump();
    expect(tester.getRect(find.byType(Texture)).size, const Size(800, 450));
    await play({'videoWidth': 1600, 'videoHeight': 900, 'videoRotation': -90});
    await tester.pump();
    expect(tester.getRect(find.byType(Texture)).size, const Size(253.125, 450));

    await tester.pumpWidget(home);
    await tester.tap(find.text('Home'));
    expect(taps, 1);
  });

  test('play opens on the audio track, and opened publishes duration and readies tracks', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    final durations = <Duration>[];
    backend.durationStream.listen(durations.add);
    await backend.play({
      'url': '/media/tracks.mkv',
      'audioStreamIndex': 2,
      'mediaStreams': [
        {'Type': 'Video', 'Index': 0},
        {'Type': 'Audio', 'Index': 1},
        {'Type': 'Audio', 'Index': 2},
      ],
    });
    // The engine matches the container's stream index, same as the server's.
    expect(api.audioTrack(1), 2);
    api.queue(EngineEventKind.opened);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(durations, [const Duration(seconds: 12)]);
    expect(api.trackSwitches, 0);
    await backend
        .waitForTracksReady()
        .timeout(const Duration(seconds: 1));
  });

  test('tracks are waited for however long an open takes, and through a restart', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    fakeAsync((async) {
      var ready = false;
      backend.play({'url': 'https://host/slow.mkv'});
      backend.waitForTracksReady().then((_) => ready = true);
      async.elapse(const Duration(minutes: 1));
      backend.play({'url': 'https://host/slow.mkv'});
      async.elapse(const Duration(minutes: 1));
      expect(ready, isFalse);
      api.queue(EngineEventKind.opened);
      async.elapse(const Duration(seconds: 1));
      expect(ready, isTrue);
      backend.closeForExit();
    });
  });

  test('firstPresented clears buffering and ended completes the session', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    final buffering = <bool>[];
    final completed = <bool>[];
    backend.bufferingStream.listen(buffering.add);
    backend.completedStream.listen(completed.add);
    await backend.play({'url': '/media/pulse.mp4'});
    expect(backend.isBuffering, isTrue);
    api.queue(EngineEventKind.firstPresented);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(buffering, contains(false));
    expect(backend.isBuffering, isFalse);

    api.queue(EngineEventKind.buffering, code: 1);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(backend.isBuffering, isTrue);
    expect(buffering.last, isTrue);
    api.queue(EngineEventKind.buffering);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(backend.isBuffering, isFalse);
    expect(buffering.last, isFalse);

    api.queue(EngineEventKind.ended);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(completed, [true]);
  });

  test('the stats overlay gets the buffer, the network and the stalls', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    const settle = Duration(milliseconds: 100);
    expect(backend.networkStats, isNull);

    await backend.play({'url': 'https://host/film.mkv'});
    api.queue(EngineEventKind.buffering, code: 1);
    api.queue(EngineEventKind.buffering);
    api.queue(EngineEventKind.firstPresented);
    await Future<void>.delayed(settle);
    var stats = backend.networkStats!;
    expect(stats.bufferAhead, const Duration(seconds: 5));
    expect(stats.activityBitsPerSecond, isNull);
    expect(stats.rebuffers, 0);

    api.received = 1000000;
    api.queue(EngineEventKind.buffering, code: 1);
    api.queue(EngineEventKind.buffering);
    await Future<void>.delayed(const Duration(milliseconds: 1400));
    stats = backend.networkStats!;
    expect(stats.activityBitsPerSecond, inInclusiveRange(4000000, 8000000));
    expect(stats.rebuffers, 1);

    await backend.seekTo(const Duration(seconds: 3));
    api.queue(EngineEventKind.buffering, code: 1);
    api.queue(EngineEventKind.buffering);
    api.queue(EngineEventKind.seekSettled);
    await Future<void>.delayed(settle);
    expect(backend.networkStats!.rebuffers, 1);

    await backend.play({'url': '/media/pulse.mp4'});
    expect(backend.networkStats!.activityBitsPerSecond, isNull);
    expect(backend.networkStats!.rebuffers, 0);
  });

  test("the engine's lines go into the diagnostic log", () async {
    final prefs = await testPrefs();
    await prefs.set(UserPreferences.diagnosticLoggingEnabled, true);
    final log = LogService(
      prefs,
      _FakeClientFactory(),
      const DeviceInfo(
        id: 'dev-1',
        name: 'Test Device',
        appName: 'Moonfin',
        appVersion: '0.0.0',
      ),
    );
    GetIt.instance.registerSingleton<LogService>(log);
    addTearDown(GetIt.instance.reset);
    final backend = await makeBackend(controller, prefs: prefs);
    addTearDown(backend.dispose);
    api.logLines.add('opened, 12.0 s long, from 0.0 s');
    await backend.play({'url': '/media/pulse.mp4'});
    await pumpEventQueue();
    expect(
      log.entries.map((entry) => entry.message),
      contains('Prismatic: opened, 12.0 s long, from 0.0 s'),
    );
  });

  test('each failure says whether another try can help', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    final errors = <Map<String, dynamic>>[];
    backend.errorStream!.listen(errors.add);
    Future<(Object?, Object?)> failWith(
      MediaFailure failure, {
      bool isLive = false,
    }) async {
      errors.clear();
      await backend.play({'url': 'https://host/x', 'isLive': isLive});
      api.queue(EngineEventKind.failed, code: failure.wireValue);
      await Future<void>.delayed(const Duration(milliseconds: 100));
      expect(errors.map((error) => error['event']), ['playerError', 'error']);
      expect(errors.last['message'], isNotEmpty);
      return (errors.first['kind'], errors.first['recoverable']);
    }

    expect(await failWith(MediaFailure.network), ('network', true));
    expect(await failWith(MediaFailure.expired), ('source_refused', true));
    expect(
      await failWith(MediaFailure.open),
      ('unsupported_container', true),
    );
    expect(await failWith(MediaFailure.open, isLive: true), ('network', true));
    expect(
      await failWith(MediaFailure.decoder, isLive: true),
      ('unsupported_container', true),
    );
    expect(await failWith(MediaFailure.output), (null, false));
    expect(await failWith(MediaFailure.untrusted), (null, false));
  });

  test('a track without a decoder is reported while playback goes on', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    final errors = <Map<String, dynamic>>[];
    backend.errorStream!.listen(errors.add);
    await backend.play({'url': 'https://host/x'});
    api.queue(EngineEventKind.opened);
    api.queue(EngineEventKind.audioUnsupported, code: 2);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(errors, hasLength(1));
    expect(errors.single, containsPair('kind', 'unsupported_audio'));
    expect(errors.single, containsPair('recoverable', true));
    expect(errors.single, containsPair('playsOn', true));
    expect(errors.single, containsPair('audioContainerIndex', 2));
    expect(backend.isPlaying, isTrue);
  });

  test('the wait for the sound device ends with whatever ends it', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    Future<void> tell(EngineEventKind kind, {int code = 0}) {
      api.queue(kind, code: code);
      return Future<void>.delayed(const Duration(milliseconds: 100));
    }

    Future<void> wait() async {
      await tell(EngineEventKind.audioWaiting, code: 1);
      expect(backend.awaitsSoundDevice.value, isTrue);
    }

    await backend.play({'url': 'https://host/x'});
    await tell(EngineEventKind.opened);
    expect(backend.awaitsSoundDevice.value, isFalse);
    await wait();
    await tell(EngineEventKind.audioWaiting);
    expect(backend.awaitsSoundDevice.value, isFalse);

    // The engine gives up without saying that the wait is over.
    await wait();
    await tell(
      EngineEventKind.failed,
      code: MediaFailure.output.wireValue,
    );
    expect(backend.awaitsSoundDevice.value, isFalse);

    await backend.play({'url': 'https://host/x'});
    await wait();
    await backend.play({'url': 'https://host/y'});
    expect(backend.awaitsSoundDevice.value, isFalse);

    await wait();
    await backend.stop();
    expect(backend.awaitsSoundDevice.value, isFalse);
    await tell(EngineEventKind.audioWaiting, code: 1);
    // The last events are collected a second after a stop.
    await Future<void>.delayed(const Duration(seconds: 1));
    expect(backend.awaitsSoundDevice.value, isFalse);
  });

  test('a picture the browser refuses is asked for in another format', () async {
    final backend = await makeBackend(
      controller,
      inBrowser: true,
      inSurfaceView: false,
    );
    addTearDown(backend.dispose);
    final errors = <Map<String, dynamic>>[];
    backend.errorStream!.listen(errors.add);
    await backend.play({'url': 'https://host/x.mkv'});
    api.queue(EngineEventKind.failed, code: MediaFailure.decoder.wireValue);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(errors.first['kind'], 'video_decoder_failure');
    expect(errors.first['recoverable'], isTrue);
    // The manager drops the second one, which is about the same failure.
    expect(errors.last['event'], 'error');
    expect(errors.last['decoderFailureEventId'], isNotNull);
    expect(
      errors.last['decoderFailureEventId'],
      errors.first['decoderFailureEventId'],
    );
    expect(backend.refusesHevc, isFalse);

    // A channel is only opened again.
    errors.clear();
    await backend.play({
      'url': 'https://host/x.ts',
      'isLive': true,
      'videoCodec': 'hevc',
    });
    api.queue(EngineEventKind.failed, code: MediaFailure.decoder.wireValue);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(errors.first['kind'], 'unsupported_container');
    expect(errors.last['decoderFailureEventId'], isNull);
    expect(backend.refusesHevc, isTrue);
  });

  test('a failure ends the loading', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    final buffering = <bool>[];
    backend.bufferingStream.listen(buffering.add);
    await backend.play({'url': 'https://host/x.mkv'});
    expect(backend.isBuffering, isTrue);
    api.queue(EngineEventKind.failed, code: MediaFailure.open.wireValue);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(backend.isBuffering, isFalse);
    expect(buffering.last, isFalse);
    await backend.play({'url': 'https://host/x.mkv'});
    expect(backend.isBuffering, isTrue);
  });

  test('a stopped video stops telling where it is', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    final playing = <bool>[];
    backend.playingStream.listen(playing.add);
    await backend.play({'url': 'https://host/x.mkv'});
    await Future<void>.delayed(const Duration(milliseconds: 300));
    expect(playing, [true]);

    await backend.stop();
    final positions = <Duration>[];
    backend.positionStream.listen(positions.add);
    await Future<void>.delayed(const Duration(milliseconds: 300));
    expect(positions, isEmpty);
    expect(playing, [true, false]);
  });

  group('a stream that fails to open', () {
    Future<(PlaybackManager, _Resolver)> playing(List<Map> items) async {
      final backend = await makeBackend(controller);
      final resolver = _Resolver();
      final manager = PlaybackManager()
        ..setBackend(backend)
        ..setResolver(resolver);
      addTearDown(manager.dispose);
      await manager.playItems(items);
      return (manager, resolver);
    }

    Future<void> failOpen() async {
      api.queue(EngineEventKind.failed, code: MediaFailure.open.wireValue);
      await Future<void>.delayed(const Duration(milliseconds: 200));
    }

    test('is asked for once more converted when it is a film', () async {
      final (manager, resolver) = await playing([
        {'Id': 'x', 'Type': 'Movie'},
      ]);
      await failOpen();
      expect(resolver.directPlay, [true, false]);
      expect(manager.bringupState.phase, isNot(PlaybackBringupPhase.failed));

      await failOpen();
      expect(resolver.directPlay, hasLength(2));
      expect(manager.bringupState.phase, PlaybackBringupPhase.failed);
    });

    test('is asked for again as it was when it is a channel', () async {
      final (manager, resolver) = await playing([
        {'Id': 'x', 'Type': 'TvChannel'},
      ]);
      await failOpen();
      expect(resolver.directPlay, [true, true]);
      expect(manager.bringupState.phase, isNot(PlaybackBringupPhase.failed));
    });

    test('is skipped once when it is an intro', () async {
      final (manager, _) = await playing([
        {'Id': 'intro', 'Type': 'Video', '__moonfinIsPreroll': true},
        {'Id': 'x', 'Type': 'Movie'},
        {'Id': 'y', 'Type': 'Movie'},
      ]);
      await failOpen();
      expect(manager.queueService.currentIndex, 1);
      expect(manager.bringupState.phase, isNot(PlaybackBringupPhase.failed));
    });
  });

  test('the volume percent reaches the engine as a gain', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    await backend.setVolume(50);
    await backend.play({'url': '/media/pulse.mp4'});
    expect(api.volume, 0.125);
    await backend.setVolume(100);
    expect(api.volume, 1);
    await backend.setVolume(0);
    expect(api.volume, 0);
  });

  test('the audio delay is added to the saved one', () async {
    final prefs = await testPrefs();
    await prefs.set(UserPreferences.audioDelayDecoded, 80);
    final backend = await makeBackend(controller, prefs: prefs);
    addTearDown(backend.dispose);
    await backend.setAudioDelay(-0.2);
    await backend.play({'url': '/media/pulse.mp4'});
    expect(api.audioDelayUs, -120000);
    await backend.setAudioDelay(0.5);
    expect(api.audioDelayUs, 580000);
    expect(backend.audioDelayBaseSeconds, 0.08);
  });

  test('the codecs left to a receiver follow the passthrough settings', () async {
    final prefs = await testPrefs();
    final backend = await makeBackend(controller, prefs: prefs);
    addTearDown(backend.dispose);
    await backend.play({'url': '/media/pulse.mp4'});
    expect(api.passthrough, isEmpty);

    await prefs.set(
      UserPreferences.audioPassthroughMode,
      AudioPassthroughMode.manual,
    );
    for (final toggle in UserPreferences.passthroughTogglePreferences) {
      await prefs.set(toggle, false);
    }
    await prefs.set(UserPreferences.ac3PassthroughEnabled, true);
    await prefs.set(UserPreferences.dtsCorePassthroughEnabled, true);
    await prefs.set(UserPreferences.dtsHdPassthroughEnabled, true);
    await backend.play({'url': '/media/pulse.mp4'});
    expect(api.passthrough, {
      CodedSound.ac3,
      CodedSound.dts,
      CodedSound.dtsHd,
    });

    await prefs.set(UserPreferences.downmixToStereo, true);
    await backend.play({'url': '/media/pulse.mp4'});
    expect(api.passthrough, isEmpty);
  });

  test('an Apple TV is handed E-AC-3 unless stereo is asked for', () async {
    final prefs = await testPrefs();
    final backend = await makeBackend(controller, prefs: prefs);
    addTearDown(backend.dispose);
    await backend.play({'url': '/media/pulse.mp4'});
    expect(api.passthrough, {CodedSound.eac3});

    await prefs.set(UserPreferences.downmixToStereo, true);
    await backend.play({'url': '/media/pulse.mp4'});
    expect(api.passthrough, isEmpty);
  }, skip: !PlatformDetection.isAppleTV);

  test('a receiver decoding the sound brings its own saved delay', () async {
    final prefs = await testPrefs();
    await prefs.set(UserPreferences.audioDelayDecoded, 80);
    await prefs.set(UserPreferences.audioDelayPassthrough, -40);
    final backend = await makeBackend(controller, prefs: prefs);
    addTearDown(backend.dispose);
    await backend.play({'url': '/media/pulse.mp4'});
    expect(api.audioDelayUs, 80000);
    api.passesThrough = true;
    await Future<void>.delayed(const Duration(milliseconds: 300));
    expect(api.audioDelayUs, -40000);
    api.passesThrough = false;
    await Future<void>.delayed(const Duration(milliseconds: 300));
    expect(api.audioDelayUs, 80000);
  });

  test('the stereo mix setting wins over the channel limit', () async {
    final prefs = await testPrefs();
    final backend = await makeBackend(controller, prefs: prefs);
    addTearDown(backend.dispose);
    await backend.play({'url': '/media/pulse.mp4'});
    expect(api.audioChannels, 0);
    await prefs.set(UserPreferences.maxAudioChannels, 6);
    await backend.play({'url': '/media/pulse.mp4'});
    expect(api.audioChannels, 6);
    await prefs.set(UserPreferences.downmixToStereo, true);
    await backend.play({'url': '/media/pulse.mp4'});
    expect(api.audioChannels, 2);
  });

  test('the night mode setting reaches the engine', () async {
    final prefs = await testPrefs();
    final backend = await makeBackend(controller, prefs: prefs);
    addTearDown(backend.dispose);
    await backend.play({'url': '/media/pulse.mp4'});
    expect(api.nightMode, isFalse);
    await prefs.set(UserPreferences.audioNightMode, true);
    await backend.play({'url': '/media/pulse.mp4'});
    expect(api.nightMode, isTrue);
  });

  test('playback speed mirrors the engine rate reset', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    await backend.play({'url': '/media/pulse.mp4'});
    await backend.setPlaybackSpeed(1.5);
    expect(backend.playbackSpeed, 1.5);
    expect(api.rate, 1.5);
    await backend.setPlaybackSpeed(0);
    expect(backend.playbackSpeed, 1.0);
    expect(api.rate, 1.0);
  });

  test('playback speed stays for the next file', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    await backend.setPlaybackSpeed(5);
    await backend.play({'url': '/media/pulse.mp4'});
    expect(api.rate, 5);
    await backend.setPlaybackSpeed(2);
    await backend.play({'url': '/media/next.mp4'});
    expect(api.rate, 2);
  });

  test('an embedded subtitle track is picked by its place', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    await backend.play({'url': '/media/x.mkv'});
    await backend.waitForEmbeddedSubtitleCount(2);
    await backend.setSubtitleTrack(2);
    expect(api.subtitleTrack, 1);
    await backend.disableSubtitleTrack();
    expect(api.subtitleTrack, -1);
  });

  test('captions inside the video are offered once they turn up', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    var changes = 0;
    backend.tracksChangedStream.listen((_) => changes++);
    await backend.play({'url': '/media/x.mkv'});
    expect(backend.embeddedCaptionTracks, isEmpty);
    api.queue(EngineEventKind.captionsFound);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(changes, 1);
    expect(backend.embeddedCaptionTracks.single.label, 'CC1');
    await backend.setEmbeddedCaptionTrack(1);
    expect(api.subtitleTrack, kCaptionsTrack);
    await backend.play({'url': '/media/y.mkv'});
    expect(backend.embeddedCaptionTracks, isEmpty);
  });

  test('a second subtitle keeps its own track, delay and look', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    await backend.play({
      'url': 'https://host/x.mkv',
      'headers': {'Authorization': 'secret'},
      'secondarySubtitleTrackId': 2,
      'secondarySubtitleDelayMs': 500,
      'secondarySubtitleOffset': 0.05,
      'secondarySubtitleFontSize': 12,
      'secondarySubtitleTextColor': 0xFF00FFFF,
    });
    expect(api.secondSubtitleTrack, 1);
    expect(api.secondSubtitleDelayUs, 500000);
    expect(api.secondSubtitleStyle?.size, 27.5);
    expect(api.secondSubtitleStyle?.color, 0xFF00FFFF);
    expect(api.secondSubtitleStyle?.margin, closeTo(44, 0.01));

    // Its delay is counted from the first track's, and without a size or
    // color of its own it looks like the first.
    await backend.setSubtitleDelay(1);
    await backend.setSecondarySubtitleDelay(-0.25);
    await backend.configureSubtitleStyle(fontSize: 24, textColor: 0xFFFFFF00);
    await backend.configureSecondarySubtitleStyle();
    expect(api.subtitleDelayUs, 1000000);
    expect(api.secondSubtitleDelayUs, 750000);
    expect(api.secondSubtitleStyle?.size, 55);
    expect(api.secondSubtitleStyle?.color, 0xFFFFFF00);
    expect(api.secondSubtitleStyle?.margin, 8);

    await backend.setSecondarySubtitle(url: 'https://host/x.srt');
    final file = api.secondSubtitleFiles.single as HttpMediaSource;
    expect(file.headers, {'Authorization': 'secret'});
    await backend.setSecondarySubtitle();
    expect(api.secondSubtitleTrack, -1);
    expect(api.subtitleTrack, -1);
    expect(api.subtitleFiles, isEmpty);
  });

  test('a subtitle file is opened from where it is', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    await backend.play({
      'url': 'https://host/x.mkv',
      'headers': {'Authorization': 'secret'},
    });
    await backend.addExternalSubtitle('https://host/x.srt');
    expect(api.subtitleFiles, isEmpty);

    Future<MediaSource> pick(String url) async {
      await backend.setSubtitleTrack(
        3,
        isExternalSubtitle: true,
        externalSubtitleUrl: url,
      );
      return api.subtitleFiles.last;
    }

    final same = await pick('https://host/x.srt') as HttpMediaSource;
    expect(same.url, 'https://host/x.srt');
    expect(same.headers, {'Authorization': 'secret'});
    for (final other in [
      'https://elsewhere/x.srt',
      'https://host:8920/x.srt',
      'http://host/x.srt',
    ]) {
      expect((await pick(other) as HttpMediaSource).headers, isEmpty);
    }
    final local = await pick('/downloads/x_sub_2.srt') as LocalMediaSource;
    expect(local.path, '/downloads/x_sub_2.srt');

    await backend.setSubtitleTrack(3, isExternalSubtitle: true);
    expect(api.subtitleFiles, hasLength(5));
    expect(api.subtitleTrack, -1);
  });

  test('a chosen subtitle file counts as loading until the engine has it', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    await backend.play({'url': 'https://host/x.mkv'});
    Future<void> pick() => backend.setSubtitleTrack(
      3,
      isExternalSubtitle: true,
      externalSubtitleUrl: 'https://host/x.srt',
    );
    Future<void> report(EngineEventKind kind, int code) async {
      api.queue(kind, code: code);
      await Future<void>.delayed(const Duration(milliseconds: 100));
    }

    final seen = <bool>[];
    backend.subtitleLoadingStream.listen(seen.add);
    await pick();
    await report(EngineEventKind.subtitleLoaded, 3);
    expect(backend.isSubtitleLoading, isTrue, reason: "the second track's");
    await report(EngineEventKind.subtitleLoaded, 1);
    await pick();
    await report(EngineEventKind.subtitleLoaded, 0);
    await pick();
    await backend.setSubtitleTrack(1);
    await pick();
    await report(EngineEventKind.failed, 3);
    expect(seen, [for (var i = 0; i < 4; i++) ...[true, false]]);
  });

  test('the subtitle delay and style carry into the next stream', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    await backend.play({'url': '/media/x.mkv', 'subtitleDelaySessionId': 1});
    await backend.setSubtitleDelay(-0.25);
    await backend.configureSubtitleStyle(
      fontSize: 24,
      textColor: 0xFFFFFF00,
      fontWeight: 700,
    );
    expect(api.subtitleDelayUs, -250000);
    expect(backend.subtitleDelaySeconds, -0.25);
    expect(api.subtitleStyle?.size, 55);
    expect(api.subtitleStyle?.color, 0xFFFFFF00);
    expect(api.subtitleStyle?.bold, isTrue);

    api
      ..subtitleDelayUs = 0
      ..subtitleStyle = null;
    await backend.play({'url': '/media/x.mkv', 'subtitleDelaySessionId': 1});
    expect(api.subtitleDelayUs, -250000);
    expect(api.subtitleStyle?.color, 0xFFFFFF00);

    // Another viewing session starts without the delay.
    api.subtitleDelayUs = 0;
    await backend.play({'url': '/media/y.mkv', 'subtitleDelaySessionId': 2});
    expect(api.subtitleDelayUs, 0);
    expect(backend.subtitleDelaySeconds, 0);
  });

  test("the subtitle settings map onto the engine's style", () {
    final plain = PrismaticBackend.engineSubtitleStyle(fontSize: 20);
    expect(plain.size, closeTo(45.83, 0.01));
    expect(plain.outline, 3);
    expect(plain.margin, 22);
    expect(plain.boxed, isFalse);
    expect(plain.shadow, 0);
    expect(plain.scriptScale, 1);
    expect(plain.plainScripts, isFalse);

    final shadowed = PrismaticBackend.engineSubtitleStyle(
      fontSize: 24,
      strokeColor: 0xFF000000,
      strokeScale: 1.5,
      verticalOffset: 0.1,
      shadowColor: 0x80000000,
      shadowOffset: 0.04,
      shadowBlur: 0.02,
      scaleScripts: false,
    );
    expect(shadowed.outline, 3);
    expect(shadowed.margin, 72);
    expect(shadowed.backColor, 0x80000000);
    expect(shadowed.shadow, closeTo(2.2, 0.001));
    expect(shadowed.blur, closeTo(1.1, 0.001));
    expect(shadowed.scriptScale, 1);
    expect(shadowed.plainScripts, isTrue);

    final boxed = PrismaticBackend.engineSubtitleStyle(
      fontSize: 30,
      backgroundColor: 0xCC101010,
      shadowColor: 0x80000000,
      shadowOffset: 0.04,
    );
    expect(boxed.boxed, isTrue);
    expect(boxed.backColor, 0xCC101010);
    expect(boxed.shadow, 4);
    expect(boxed.blur, 0);
    expect(boxed.scriptScale, 1.5);
  });

  test('play starts at the requested position', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    await backend.play(
      {'url': '/media/pulse.mp4'},
      startPosition: const Duration(seconds: 42),
    );
    expect(backend.position, const Duration(seconds: 42));
  });

  test('position and seek map through the engine timeline', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    final positions = <Duration>[];
    backend.positionStream.listen(positions.add);
    await backend.play({'url': '/media/pulse.mp4'});
    await backend.seekTo(const Duration(seconds: 7));
    expect(backend.position, const Duration(seconds: 7));
    await Future<void>.delayed(const Duration(milliseconds: 300));
    expect(positions, contains(const Duration(seconds: 7)));
  });

  test('the buffered position is how far the engine has read', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    final buffered = <Duration>[];
    backend.bufferStream.listen(buffered.add);
    await backend.play({'url': '/media/pulse.mp4'});
    await backend.seekTo(const Duration(seconds: 3));
    expect(backend.buffer, const Duration(seconds: 8));
    await Future<void>.delayed(const Duration(milliseconds: 300));
    expect(buffered, contains(const Duration(seconds: 8)));

    await backend.seekTo(const Duration(seconds: 10));
    expect(backend.buffer, const Duration(seconds: 12));
  });

  test('positions come more often while a coordinator follows', () async {
    final backend = await makeBackend(controller);
    addTearDown(backend.dispose);
    fakeAsync((async) {
      final positions = <Duration>[];
      backend.positionStream.listen(positions.add);
      backend.play({'url': '/media/pulse.mp4'});
      async.flushMicrotasks();
      async.elapse(const Duration(seconds: 1));
      expect(positions, hasLength(4));
      backend.setCoordinated(true);
      positions.clear();
      async.elapse(const Duration(seconds: 1));
      expect(positions, hasLength(20));
      backend.setCoordinated(false);
      positions.clear();
      async.elapse(const Duration(seconds: 1));
      expect(positions, hasLength(4));
    });
  });
}
