import 'package:flutter_test/flutter_test.dart';
import 'package:playback_core/playback_core.dart';

class _Backend extends Fake implements PlayerBackend {
  @override
  Duration get position => Duration.zero;
  @override
  Duration get duration => Duration.zero;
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
  }) => <String, dynamic>{
    'CodecProfiles': <Map<String, dynamic>>[
      {'Type': 'Video', 'Codec': 'h264', 'Conditions': <dynamic>[]},
    ],
  };

  @override
  Future<void> play(
    dynamic mediaItem, {
    Duration startPosition = Duration.zero,
  }) async {}

  @override
  Future<void> stop() async {}
  @override
  Future<void> disableSubtitleTrack() async {}
  @override
  Future<void> waitForTracksReady() async {}
  @override
  void dispose() {}
}

class _CapturingResolver extends MediaStreamResolver {
  final List<Map<String, dynamic>?> profiles = <Map<String, dynamic>?>[];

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
    profiles.add(deviceProfile);
    return const StreamResolutionResult(
      streamUrl: 'https://example.test/live.m3u8',
      mediaSourceId: 'source-1',
      playSessionId: 'session-1',
      playMethod: StreamPlayMethod.directStream,
    );
  }
}

Future<List<dynamic>> _codecProfilesSentFor(
  String type, {
  required bool deinterlaceLiveTvOnServer,
}) async {
  final resolver = _CapturingResolver();
  final manager = PlaybackManager()
    ..deinterlaceLiveTvOnServer = (() => deinterlaceLiveTvOnServer)
    ..setBackend(_Backend())
    ..setResolver(resolver);
  await manager.playItems(<dynamic>[
    <String, dynamic>{'Id': 'item', 'Type': type},
  ]);
  manager.dispose();
  return resolver.profiles.first!['CodecProfiles'] as List;
}

bool _refusesInterlaced(List<dynamic> codecProfiles, String codec) =>
    codecProfiles.cast<Map<String, dynamic>>().any(
      (entry) =>
          entry['Codec'] == codec &&
          (entry['Conditions'] as List).cast<Map<String, dynamic>>().any(
            (condition) =>
                condition['Property'] == 'IsInterlaced' &&
                condition['Condition'] == 'NotEquals' &&
                condition['Value'] == 'true' &&
                condition['IsRequired'] == false,
          ),
    );

void main() {
  test(
    'a live channel asks the server to deinterlace when the player needs it',
    () async {
      final sent = await _codecProfilesSentFor(
        'TvChannel',
        deinterlaceLiveTvOnServer: true,
      );

      for (final codec in const ['h264', 'hevc', 'av1']) {
        expect(_refusesInterlaced(sent, codec), isTrue, reason: codec);
      }
      expect(sent.first, {
        'Type': 'Video',
        'Codec': 'h264',
        'Conditions': <dynamic>[],
      });
    },
  );

  test('anything but live TV keeps interlaced video', () async {
    final sent = await _codecProfilesSentFor(
      'Episode',
      deinterlaceLiveTvOnServer: true,
    );

    expect(_refusesInterlaced(sent, 'h264'), isFalse);
  });

  test(
    'live TV keeps interlaced video on a player that deinterlaces',
    () async {
      final sent = await _codecProfilesSentFor(
        'TvChannel',
        deinterlaceLiveTvOnServer: false,
      );

      expect(_refusesInterlaced(sent, 'h264'), isFalse);
    },
  );
}
