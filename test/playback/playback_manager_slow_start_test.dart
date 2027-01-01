import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:playback_core/playback_core.dart';

/// Opens every title paused with nothing loaded, like mpv does on a resume.
class _SlowBackend extends Fake implements PlayerBackend {
  final _errors = StreamController<Map<String, dynamic>>.broadcast();
  bool loaded = false;

  void fail() => _errors.add(const <String, dynamic>{
    'event': 'error',
    'message': 'Failed to open',
  });

  @override
  Duration get position => Duration.zero;

  @override
  Duration get duration => loaded ? const Duration(hours: 1) : Duration.zero;

  @override
  Duration get buffer => Duration.zero;

  @override
  bool get isPlaying => false;

  @override
  bool get isBuffering => !loaded;

  @override
  Stream<Duration> get positionStream => const Stream<Duration>.empty();

  @override
  Stream<Duration> get durationStream => const Stream<Duration>.empty();

  @override
  Stream<Duration> get bufferStream => const Stream<Duration>.empty();

  @override
  Stream<bool> get playingStream => const Stream<bool>.empty();

  @override
  Stream<bool> get bufferingStream => const Stream<bool>.empty();

  @override
  Stream<bool> get completedStream => const Stream<bool>.empty();

  @override
  Stream<Map<String, dynamic>>? get errorStream => _errors.stream;

  @override
  bool get requiresStartupMediaReadyCheck => true;

  @override
  bool get nativelyHandlesStartPosition => true;

  @override
  Map<String, dynamic> getDeviceProfile({
    bool useProgressiveTranscode = false,
  }) => <String, dynamic>{};

  @override
  Future<void> play(
    dynamic mediaItem, {
    Duration startPosition = Duration.zero,
  }) async {}

  @override
  Future<void> stop() async {}

  @override
  void dispose() => _errors.close();
}

class _Resolver extends MediaStreamResolver {
  final List<String> asked = <String>[];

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
    final method = enableDirectPlay
        ? StreamPlayMethod.directPlay
        : StreamPlayMethod.transcode;
    asked.add('${(mediaItem as Map)['Id']} ${method.name}');
    return StreamResolutionResult(
      streamUrl: 'https://example.test/${asked.length}',
      mediaSourceId: 'source',
      playMethod: method,
    );
  }
}

const _film = <String, dynamic>{'Id': 'film', 'Type': 'Movie'};
const _intro = <String, dynamic>{
  'Id': 'intro',
  'Type': 'Video',
  '__moonfinIsPreroll': true,
};

void main() {
  late _SlowBackend backend;
  late _Resolver resolver;
  late PlaybackManager manager;
  late bool startEnded;

  void resume(FakeAsync async, List<dynamic> items) {
    backend = _SlowBackend();
    resolver = _Resolver();
    manager = PlaybackManager()
      ..setBackend(backend)
      ..setResolver(resolver);
    addTearDown(manager.dispose);
    startEnded = false;
    unawaited(
      manager
          .playItems(items, startPosition: const Duration(minutes: 5))
          .whenComplete(() => startEnded = true),
    );
    async.elapse(const Duration(seconds: 3));
    expect(manager.bringupState.phase, PlaybackBringupPhase.waitingForReady);
  }

  test('a resume waits for a server that needs half a minute', () {
    fakeAsync((async) {
      resume(async, [_film]);
      async.elapse(const Duration(seconds: 30));
      backend.loaded = true;
      async.elapse(const Duration(seconds: 1));

      expect(resolver.asked, ['film directPlay']);
      expect(manager.bringupState.phase, PlaybackBringupPhase.ready);
    });
  });

  test('a stream that fails to open falls back at once', () {
    fakeAsync((async) {
      resume(async, [_film]);
      backend.fail();
      async.elapse(const Duration(seconds: 1));
      expect(resolver.asked, ['film directPlay', 'film transcode']);
      expect(manager.bringupState.phase, PlaybackBringupPhase.waitingForReady);

      backend.fail();
      async.elapse(const Duration(seconds: 1));
      expect(startEnded, isTrue);
      expect(manager.bringupState.phase, PlaybackBringupPhase.failed);
    });
  });

  test('leaving ends the wait', () {
    fakeAsync((async) {
      resume(async, [_film]);
      unawaited(manager.stop());
      async.elapse(const Duration(seconds: 1));

      expect(startEnded, isTrue);
      expect(resolver.asked, ['film directPlay']);
    });
  });

  test('an intro that never starts makes way for the film sooner', () {
    fakeAsync((async) {
      resume(async, [_intro, _film]);
      async.elapse(const Duration(seconds: 15));

      expect(resolver.asked, ['intro directPlay', 'film directPlay']);
    });
  });
}
