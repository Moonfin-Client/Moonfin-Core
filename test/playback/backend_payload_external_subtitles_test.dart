import 'package:flutter_test/flutter_test.dart';
import 'package:playback_core/playback_core.dart';

/// A transcoded download carries no embedded subtitle streams, so its media
/// streams describe the sidecars and nothing else.
const _transcodedDownloadStreams = <Map<String, dynamic>>[
  <String, dynamic>{
    'Type': 'Subtitle',
    'Index': 3,
    'IsExternal': true,
    'Codec': 'ass',
  },
  <String, dynamic>{
    'Type': 'Subtitle',
    'Index': 4,
    'IsExternal': true,
    'Codec': 'ass',
  },
];

class _CapturingBackend extends Fake
    implements PlayerBackend, SecondarySubtitleBackend, PgsCropBackend {
  @override
  bool supportsPgsCrop = true;
  Map<String, dynamic>? payload;
  String? selectedSecondaryLanguage;

  @override
  Duration get position => Duration.zero;
  @override
  Duration get duration => const Duration(minutes: 20);
  @override
  Duration get buffer => Duration.zero;
  @override
  bool get isPlaying => false;
  @override
  bool get isBuffering => false;
  @override
  double get playbackSpeed => 1.0;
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
  bool get supportsRuntimeTrackSelection => true;
  @override
  bool get canRenderBitmapSubtitles => true;
  @override
  bool get requiresStartupMediaReadyCheck => false;
  @override
  bool get nativelyHandlesStartPosition => true;
  @override
  bool get demuxesEmbeddedSubtitles => true;

  @override
  Map<String, dynamic> getDeviceProfile({
    bool useProgressiveTranscode = false,
  }) => <String, dynamic>{};

  @override
  Future<void> play(
    dynamic mediaItem, {
    Duration startPosition = Duration.zero,
  }) async {
    payload = mediaItem as Map<String, dynamic>;
  }

  @override
  Future<void> stop() async {}
  @override
  Future<void> setSubtitleTrack(
    int trackId, {
    bool isBitmapSubtitle = false,
    String? subtitleCodec,
    bool isExternalSubtitle = false,
    String? externalSubtitleUrl,
  }) async {}
  @override
  Future<void> disableSubtitleTrack() async {}
  @override
  Future<void> waitForTracksReady() async {}
  @override
  Future<void> waitForEmbeddedSubtitleCount(int count) async {}
  @override
  Future<void> setAudioTrack(int trackId) async {}
  @override
  Future<void> setSecondarySubtitle({
    String? url,
    String? codec,
    String? language,
    int? embeddedTrackId,
  }) async {
    selectedSecondaryLanguage = language;
  }
  @override
  Future<void> setSecondarySubtitleDelay(double seconds) async {}
  @override
  Future<void> configureSecondarySubtitleStyle({
    double? fontSize,
    double? verticalOffset,
    int? textColor,
  }) async {}
  @override
  Future<void> addExternalSubtitle(
    String url, {
    String? title,
    String? language,
    String? codec,
  }) async {}
  @override
  Future<void> setSubtitleRendererMode(SubtitleRendererMode mode) async {}
  @override
  void dispose() {}
}

class _StubResolver extends MediaStreamResolver {
  _StubResolver({
    required this.mediaStreams,
    required this.externalSubtitles,
    this.pgsUrls = const {},
    required this.local,
    required this.offset,
    this.playMethod = StreamPlayMethod.directPlay,
  });

  final StreamPlayMethod playMethod;
  final Map<int, String> pgsUrls;
  final bool local;
  final Duration offset;

  final List<Map<String, dynamic>> mediaStreams;
  final List<ExternalSubtitle> externalSubtitles;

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
  }) async => StreamResolutionResult(
    streamUrl: '/downloads/movie.mp4',
    mediaSourceId: 'source-1',
    playSessionId: 'session-1',
    playMethod: playMethod,
    mediaStreams: mediaStreams,
    externalSubtitles: externalSubtitles,
    isLocalMedia: local,
    timelineOffset: offset,
    embeddedPgsUrls: pgsUrls,
  );
}

Future<Map<String, dynamic>> _payloadFor({
  required List<Map<String, dynamic>> mediaStreams,
  required List<ExternalSubtitle> externalSubtitles,
  Map<int, String> pgsUrls = const {},
  bool supportsPgs = true,
  bool local = true,
  Duration offset = Duration.zero,
  int? subtitleStreamIndex,
  int? secondarySubtitleStreamIndex,
  Future<void> Function(PlaybackManager, _CapturingBackend)? onStarted,
  StreamPlayMethod playMethod = StreamPlayMethod.directPlay,
}) async {
  final backend = _CapturingBackend()..supportsPgsCrop = supportsPgs;
  final manager = PlaybackManager()
    ..secondarySubtitleTrackSelector = ((_, _) => secondarySubtitleStreamIndex)
    ..setBackend(backend)
    ..setResolver(
      _StubResolver(
        mediaStreams: mediaStreams,
        pgsUrls: pgsUrls,
        local: local,
        offset: offset,
        externalSubtitles: externalSubtitles,
        playMethod: playMethod,
      ),
    );
  await manager.playItems(<dynamic>[
    <String, dynamic>{'Id': 'movie', 'Type': 'Movie'},
  ], subtitleStreamIndex: subtitleStreamIndex);
  await onStarted?.call(manager, backend);
  manager.dispose();
  return backend.payload!;
}

List<Map<String, dynamic>> _declared(Map<String, dynamic> payload) =>
    ((payload['externalSubtitles'] as List?) ?? const [])
        .cast<Map<String, dynamic>>();

void main() {
  test('only opted-in direct play receives PGS by embedded ordinal', () async {
    const url = 'https://server/sub.sup';
    for (final method in StreamPlayMethod.values) {
      for (final enabled in [true, false]) {
        final payload = await _payloadFor(
          mediaStreams: const [
            {'Type': 'Video', 'Index': 0},
            {'Type': 'Subtitle', 'Index': 2, 'Codec': 'srt', 'IsExternal': true},
            {'Type': 'Subtitle', 'Index': 5, 'Codec': 'subrip'},
            {'Type': 'Subtitle', 'Index': 42, 'Codec': 'pgssub'},
          ],
          externalSubtitles: const [],
          subtitleStreamIndex: 42,
          local: false,
          pgsUrls: const {42: url},
          supportsPgs: enabled,
          playMethod: method,
        );
        final expected = enabled && method == StreamPlayMethod.directPlay;
        expect(payload['embeddedPgsUrls'], expected ? {2: url} : null);
        expect(_declared(payload), isEmpty);
      }
    }
  });

  for (final method in StreamPlayMethod.values) {
    test('only separately delivered PGS on the original timeline for $method', () async {
      const url = 'https://server/sub.sup';
      Future<String?> selected({
        String delivery = 'External',
        bool local = false,
        bool enabled = true,
        Duration offset = Duration.zero,
        String codec = 'pgssub',
      }) async {
        final payload = await _payloadFor(
          mediaStreams: [
            {'Type': 'Video', 'Index': 0},
            {
              'Type': 'Subtitle',
              'Index': 42,
              'Codec': codec,
              'IsExternal': true,
              'DeliveryMethod': delivery,
            },
          ],
          externalSubtitles: [
            ExternalSubtitle(deliveryUrl: url, codec: codec, streamIndex: 42),
          ],
          subtitleStreamIndex: 42,
          local: local,
          offset: offset,
          supportsPgs: enabled,
          playMethod: method,
        );
        expect(payload['embeddedPgsUrls'], isNull);
        return payload['externalPgsUrl'] as String?;
      }
      expect(await selected(), url);
      expect(await selected(enabled: false), isNull);
      expect(await selected(local: true), isNull);
      expect(await selected(offset: const Duration(seconds: 2)), isNull);
      expect(await selected(codec: 'subrip'), isNull);
      if (method == StreamPlayMethod.transcode) {
        expect(await selected(delivery: 'Encode'), isNull);
      }
    });
  }

  for (final remux in [false, true]) {
    test('secondary startup uses ${remux ? "server file" : "embedded ordinal"} and retains language', () async {
      const url = 'https://server/sub.srt';
      final payload = await _payloadFor(
        mediaStreams: const [
          {'Type': 'Video', 'Index': 0},
          {'Type': 'Subtitle', 'Index': 2, 'Codec': 'srt', 'IsExternal': true},
          {'Type': 'Subtitle', 'Index': 4, 'Codec': 'subrip'},
          {'Type': 'Subtitle', 'Index': 7, 'Codec': 'subrip', 'Language': 'fr-CA'},
        ],
        externalSubtitles: remux ? const [ExternalSubtitle(deliveryUrl: url, codec: 'subrip', streamIndex: 7)] : const [],
        subtitleStreamIndex: remux ? -1 : 4,
        secondarySubtitleStreamIndex: 7,
        playMethod: remux ? StreamPlayMethod.directStream : StreamPlayMethod.directPlay,
        onStarted: (manager, backend) async {
          await manager.changeSecondarySubtitleTrack(null);
          await manager.changeSecondarySubtitleTrack(7);
          expect(backend.selectedSecondaryLanguage, 'fr-CA');
        },
      );
      expect(payload['secondarySubtitleTrackId'], remux ? null : 2);
      expect(payload['secondarySubtitleUrl'], remux ? url : null);
      expect(payload['secondarySubtitleLanguage'], remux ? 'fr-CA' : null);
    });
  }

  test('a transcoded download declares its sidecars with the source', () async {
    final payload = await _payloadFor(
      mediaStreams: _transcodedDownloadStreams,
      externalSubtitles: const [
        ExternalSubtitle(
          deliveryUrl: '/downloads/movie_sub_3.ass',
          codec: 'ass',
          language: 'eng',
          streamIndex: 3,
        ),
        ExternalSubtitle(
          deliveryUrl: '/downloads/movie_sub_4.ass',
          codec: 'ass',
          language: 'jpn',
          streamIndex: 4,
        ),
      ],
    );

    final declared = _declared(payload);
    expect(declared, hasLength(2));
    expect(declared[0]['url'], '/downloads/movie_sub_3.ass');
    expect(declared[0]['codec'], 'ass');
    expect(declared[0]['language'], 'eng');
    expect(declared[1]['url'], '/downloads/movie_sub_4.ass');
    expect(declared[1]['language'], 'jpn');
  });

  test('declared order is the order the ordinals are counted in', () async {
    final payload = await _payloadFor(
      mediaStreams: _transcodedDownloadStreams,
      externalSubtitles: const [
        ExternalSubtitle(
          deliveryUrl: '/downloads/movie_sub_3.ass',
          codec: 'ass',
          streamIndex: 3,
        ),
        ExternalSubtitle(
          deliveryUrl: '/downloads/movie_sub_4.ass',
          codec: 'ass',
          streamIndex: 4,
        ),
      ],
    );

    final expected = TrackOrdinalMapper.effectiveExternalSubtitles(
      mediaStreams: _transcodedDownloadStreams,
      externalSubtitles: const [
        ExternalSubtitle(
          deliveryUrl: '/downloads/movie_sub_3.ass',
          codec: 'ass',
          streamIndex: 3,
        ),
        ExternalSubtitle(
          deliveryUrl: '/downloads/movie_sub_4.ass',
          codec: 'ass',
          streamIndex: 4,
        ),
      ],
      embeddedStripped: false,
    ).map((s) => s.deliveryUrl).toList();

    expect(_declared(payload).map((s) => s['url']).toList(), expected);
  });

  test('a bitmap sidecar is left to the runtime path', () async {
    final payload = await _payloadFor(
      mediaStreams: const [
        <String, dynamic>{
          'Type': 'Subtitle',
          'Index': 3,
          'IsExternal': true,
          'Codec': 'pgssub',
        },
      ],
      externalSubtitles: const [
        ExternalSubtitle(
          deliveryUrl: '/downloads/movie_sub_3.sup',
          codec: 'pgssub',
          streamIndex: 3,
        ),
      ],
    );

    expect(payload.containsKey('externalSubtitles'), isFalse);
  });

  test('nothing is declared when the item has no sidecars', () async {
    final payload = await _payloadFor(
      mediaStreams: const [
        <String, dynamic>{'Type': 'Video', 'Index': 0},
        <String, dynamic>{'Type': 'Audio', 'Index': 1},
      ],
      externalSubtitles: const [],
    );

    expect(payload.containsKey('externalSubtitles'), isFalse);
  });

  test('a sidecar that duplicates an embedded stream is not declared', () async {
    final payload = await _payloadFor(
      mediaStreams: const [
        <String, dynamic>{'Type': 'Video', 'Index': 0},
        <String, dynamic>{'Type': 'Audio', 'Index': 1},
        <String, dynamic>{'Type': 'Subtitle', 'Index': 2, 'Codec': 'subrip'},
      ],
      externalSubtitles: const [
        ExternalSubtitle(
          deliveryUrl: 'http://server.test/sub2.srt',
          codec: 'srt',
          streamIndex: 2,
        ),
      ],
    );

    expect(payload.containsKey('externalSubtitles'), isFalse);
  });

  test('a chosen sidecar goes out with the source', () async {
    final payload = await _payloadFor(
      mediaStreams: _transcodedDownloadStreams,
      externalSubtitles: const [
        ExternalSubtitle(
          deliveryUrl: '/downloads/movie_sub_3.ass',
          codec: 'ass',
          streamIndex: 3,
        ),
        ExternalSubtitle(
          deliveryUrl: '/downloads/movie_sub_4.ass',
          codec: 'ass',
          streamIndex: 4,
        ),
      ],
      subtitleStreamIndex: 4,
    );

    expect(
      payload['selectedExternalSubtitleUrl'],
      '/downloads/movie_sub_4.ass',
    );
    expect(
      _declared(payload).map((s) => s['url']),
      contains(payload['selectedExternalSubtitleUrl']),
    );
  });

  test('no sidecar is chosen when subtitles are turned off', () async {
    final payload = await _payloadFor(
      mediaStreams: _transcodedDownloadStreams,
      externalSubtitles: const [
        ExternalSubtitle(
          deliveryUrl: '/downloads/movie_sub_3.ass',
          codec: 'ass',
          streamIndex: 3,
        ),
      ],
      subtitleStreamIndex: -1,
    );

    expect(payload.containsKey('selectedExternalSubtitleUrl'), isFalse);
  });

  test('an embedded subtitle is not seeded as a sidecar', () async {
    final payload = await _payloadFor(
      mediaStreams: const [
        <String, dynamic>{'Type': 'Video', 'Index': 0},
        <String, dynamic>{'Type': 'Audio', 'Index': 1},
        <String, dynamic>{'Type': 'Subtitle', 'Index': 2, 'Codec': 'subrip'},
      ],
      externalSubtitles: const [],
      subtitleStreamIndex: 2,
    );

    expect(payload.containsKey('selectedExternalSubtitleUrl'), isFalse);
  });

}
