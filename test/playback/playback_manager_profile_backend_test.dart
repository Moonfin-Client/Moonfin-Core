import 'package:flutter_test/flutter_test.dart';
import 'package:playback_core/playback_core.dart';

class _Backend extends Fake implements PlayerBackend {
  _Backend(this.name);

  final String name;

  @override
  Duration get position => Duration.zero;
  @override
  Duration get duration => const Duration(minutes: 50);
  @override
  Duration get buffer => Duration.zero;
  @override
  bool get isPlaying => false;
  @override
  bool get isBuffering => false;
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
  Stream<Map<String, dynamic>>? get errorStream => null;
  @override
  bool get requiresStartupMediaReadyCheck => false;

  @override
  Map<String, dynamic> getDeviceProfile({
    bool useProgressiveTranscode = false,
  }) => <String, dynamic>{'Name': name};

  @override
  Future<void> play(
    dynamic mediaItem, {
    Duration startPosition = Duration.zero,
  }) async {}

  @override
  Future<void> stop() async {}
  @override
  void dispose() {}
}

class _Resolver extends MediaStreamResolver {
  final List<String?> profiles = <String?>[];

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
    profiles.add(deviceProfile?['Name'] as String?);
    return StreamResolutionResult(
      streamUrl: 'https://example.test/stream',
      mediaSourceId: 'source-1',
      playSessionId: 'session-1',
      playMethod: StreamPlayMethod.directPlay,
    );
  }
}

Future<List<String?>> _requested(PlayerBackend? Function()? named) async {
  final resolver = _Resolver();
  final manager = PlaybackManager()
    ..setBackend(_Backend('current'))
    ..setResolver(resolver)
    ..profileBackend = named;
  await manager.playItems(<dynamic>[
    const <String, dynamic>{'Id': 'episode', 'Type': 'Episode'},
  ]);
  manager.dispose();
  return resolver.profiles;
}

void main() {
  test("a request carries the named backend's profile", () async {
    final engine = _Backend('engine');
    expect(await _requested(() => engine), <String?>['engine']);
  });

  test("a request carries the current backend's profile otherwise", () async {
    expect(await _requested(() => null), <String?>['current']);
    expect(await _requested(null), <String?>['current']);
  });
}
