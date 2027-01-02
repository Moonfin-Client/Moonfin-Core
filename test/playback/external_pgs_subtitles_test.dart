import 'package:flutter_test/flutter_test.dart';
import 'package:playback_core/playback_core.dart';

Map<String, dynamic> _profileOfferingPgsAsFile() => <String, dynamic>{
  'SubtitleProfiles': <Map<String, dynamic>>[
    {'Format': 'srt', 'Method': 'External'},
    {'Format': 'pgs', 'Method': 'Embed'},
    {'Format': 'pgs', 'Method': 'External'},
    {'Format': 'pgs', 'Method': 'Encode'},
    {'Format': 'pgssub', 'Method': 'Embed'},
    {'Format': 'pgssub', 'Method': 'External'},
    {'Format': 'pgssub', 'Method': 'Encode'},
  ],
};

bool _offersPgsAsFile(Map<String, dynamic>? profile) =>
    ((profile?['SubtitleProfiles'] as List?) ?? const [])
        .cast<Map<String, dynamic>>()
        .any(
          (entry) =>
              entry['Format'] == 'pgssub' && entry['Method'] == 'External',
        );

class _Backend extends Fake implements PlayerBackend {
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
  bool get canRenderBitmapSubtitles => true;
  @override
  bool get requiresStartupMediaReadyCheck => false;
  @override
  bool get demuxesEmbeddedSubtitles => true;

  @override
  Map<String, dynamic> getDeviceProfile({
    bool useProgressiveTranscode = false,
  }) => _profileOfferingPgsAsFile();

  @override
  Future<void> play(
    dynamic mediaItem, {
    Duration startPosition = Duration.zero,
  }) async {}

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
  void dispose() {}
}

/// Answers the way Jellyfin does for a file with a PGS track inside it
/// (index 1) and a .sup file next to it (index 2). Direct play keeps the
/// embedded track embedded. Otherwise a PGS track goes out as a file when the
/// profile offers that, and is burned in when it doesn't.
class _ServerLikeResolver extends MediaStreamResolver {
  _ServerLikeResolver(this.playMethod);

  final StreamPlayMethod playMethod;
  final List<bool> offeredPgsAsFile = <bool>[];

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
    final asFile = _offersPgsAsFile(deviceProfile);
    offeredPgsAsFile.add(asFile);
    String delivery({required bool isExternal}) {
      if (!isExternal && playMethod == StreamPlayMethod.directPlay) {
        return 'Embed';
      }
      return asFile ? 'External' : 'Encode';
    }

    return StreamResolutionResult(
      streamUrl: 'https://example.test/master.m3u8',
      mediaSourceId: 'source-1',
      playSessionId: 'session-1',
      playMethod: playMethod,
      mediaStreams: <Map<String, dynamic>>[
        {'Type': 'Video', 'Index': 0, 'Codec': 'av1'},
        {
          'Type': 'Subtitle',
          'Index': 1,
          'Codec': 'PGSSUB',
          'IsExternal': false,
          'DeliveryMethod': delivery(isExternal: false),
        },
        {
          'Type': 'Subtitle',
          'Index': 2,
          'Codec': 'PGSSUB',
          'IsExternal': true,
          'DeliveryMethod': delivery(isExternal: true),
        },
      ],
      selectedSubtitleStreamIndex: subtitleStreamIndex,
    );
  }
}

/// Burns in the picked track only when the request names the source, and goes
/// by its own choice otherwise, the way Jellyfin does.
class _NamedSourceResolver extends MediaStreamResolver {
  _NamedSourceResolver({this.liveStreamId});

  final String? liveStreamId;
  final List<String?> namedSources = <String?>[];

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
    namedSources.add(mediaSourceId);
    return StreamResolutionResult(
      streamUrl: 'https://example.test/master.m3u8',
      mediaSourceId: 'source-1',
      liveStreamId: liveStreamId,
      playSessionId: 'session-1',
      playMethod: StreamPlayMethod.transcode,
      mediaStreams: const <Map<String, dynamic>>[
        {'Type': 'Video', 'Index': 0, 'Codec': 'h264'},
        {
          'Type': 'Subtitle',
          'Index': 1,
          'Codec': 'DVDSUB',
          'DeliveryMethod': 'Encode',
        },
        {
          'Type': 'Subtitle',
          'Index': 2,
          'Codec': 'subrip',
          'DeliveryMethod': 'External',
        },
      ],
      selectedSubtitleStreamIndex: mediaSourceId == null
          ? null
          : subtitleStreamIndex,
    );
  }
}

Future<List<String?>> _sourcesNamedWhenPicking(
  int subtitleStreamIndex, {
  String? liveStreamId,
}) async {
  final resolver = _NamedSourceResolver(liveStreamId: liveStreamId);
  final manager = PlaybackManager()
    ..setBackend(_Backend())
    ..setResolver(resolver);
  await manager.playItems(
    <dynamic>[
      <String, dynamic>{'Id': 'episode', 'Type': 'Episode'},
    ],
    subtitleStreamIndex: subtitleStreamIndex,
    subtitleSelectionExplicit: true,
  );
  manager.dispose();
  return resolver.namedSources;
}

Future<List<bool>> _offersWhenPicking(
  int subtitleStreamIndex,
  StreamPlayMethod playMethod,
) async {
  final resolver = _ServerLikeResolver(playMethod);
  final manager = PlaybackManager()
    ..setBackend(_Backend())
    ..setResolver(resolver);
  await manager.playItems(
    <dynamic>[
      <String, dynamic>{'Id': 'episode', 'Type': 'Episode'},
    ],
    subtitleStreamIndex: subtitleStreamIndex,
    subtitleSelectionExplicit: true,
  );
  manager.dispose();
  return resolver.offeredPgsAsFile;
}

void main() {
  group('withholdExternalPgsSubtitles', () {
    test('drops only the External PGS entries', () {
      final profile = _profileOfferingPgsAsFile();
      withholdExternalPgsSubtitles(profile);

      final left = (profile['SubtitleProfiles'] as List)
          .cast<Map<String, dynamic>>()
          .map((entry) => '${entry['Format']}:${entry['Method']}')
          .toList();
      expect(left, [
        'srt:External',
        'pgs:Embed',
        'pgs:Encode',
        'pgssub:Embed',
        'pgssub:Encode',
      ]);
    });

    test('leaves a profile with no subtitle list alone', () {
      final profile = <String, dynamic>{'Name': 'bare'};
      withholdExternalPgsSubtitles(profile);

      expect(profile, {'Name': 'bare'});
    });
  });

  const embeddedText = <Map<String, dynamic>>[
    {
      'Type': 'Subtitle',
      'Index': 3,
      'Codec': 'subrip',
      'IsExternal': false,
      'SupportsExternalStream': true,
    },
    {
      'Type': 'Subtitle',
      'Index': 4,
      'Codec': 'webvtt',
      'IsExternal': false,
      'SupportsExternalStream': true,
    },
    {
      'Type': 'Subtitle',
      'Index': 5,
      'Codec': 'ass',
      'IsExternal': false,
      'SupportsExternalStream': true,
    },
    {
      'Type': 'Subtitle',
      'Index': 6,
      'Codec': 'subrip',
      'IsExternal': true,
      'SupportsExternalStream': true,
      'DeliveryUrl': '/Videos/item/source/Subtitles/6/0/Stream.srt',
    },
  ];

  group('extractEmbeddedTextSubtitles', () {
    test('builds a file URL for embedded SRT and WebVTT tracks only', () {
      final subs = MediaStreamResolver.extractEmbeddedTextSubtitles(
        embeddedText,
        'https://example.test/jellyfin',
        itemId: 'item id',
        mediaSourceId: 'source',
      );

      expect(subs.map((subtitle) => subtitle.deliveryUrl), [
        'https://example.test/jellyfin/Videos/item%20id/source/'
            'Subtitles/3/0/Stream.srt',
        'https://example.test/jellyfin/Videos/item%20id/source/'
            'Subtitles/4/0/Stream.vtt',
      ]);
      expect(subs.map((subtitle) => subtitle.streamIndex), [3, 4]);
    });

    test('leaves the primary sidecars to the server delivery URLs', () {
      final subs = MediaStreamResolver.extractExternalSubtitles(
        embeddedText,
        'https://example.test/jellyfin',
      );

      expect(subs.map((subtitle) => subtitle.streamIndex), [6]);
    });
  });

  group('extractExternalSubtitles', () {
    test(
      'keeps a .sup file and skips a PGS track the server would extract',
      () {
        final subs = MediaStreamResolver.extractExternalSubtitles(
          <Map<String, dynamic>>[
            {
              'Type': 'Subtitle',
              'Index': 1,
              'Codec': 'PGSSUB',
              'IsExternal': false,
              'SupportsExternalStream': true,
              'DeliveryUrl': '/Videos/e/s/Subtitles/1/0/Stream.pgssub',
            },
            {
              'Type': 'Subtitle',
              'Index': 2,
              'Codec': 'PGSSUB',
              'IsExternal': true,
              'DeliveryUrl': '/Videos/e/s/Subtitles/2/0/Stream.pgssub',
            },
            {
              'Type': 'Subtitle',
              'Index': 3,
              'Codec': 'subrip',
              'IsExternal': false,
              'SupportsExternalStream': true,
              'DeliveryUrl': '/Videos/e/s/Subtitles/3/0/Stream.srt',
            },
          ],
          'https://example.test',
        );

        expect(subs.map((s) => s.streamIndex), [2, 3]);
        expect(subs.first.codec, 'PGSSUB');
        expect(subs.last.codec, 'srt');
      },
    );

    test('takes the format of a converted track from its file', () {
      final subs = MediaStreamResolver.extractExternalSubtitles(
        <Map<String, dynamic>>[
          {
            'Type': 'Subtitle',
            'Index': 2,
            'Codec': 'mov_text',
            'IsExternal': false,
            'SupportsExternalStream': true,
            'DeliveryUrl': '/Videos/e/s/Subtitles/2/0/Stream.vtt?ApiKey=k',
          },
          {
            'Type': 'Subtitle',
            'Index': 3,
            'Codec': 'mov_text',
            'IsExternal': true,
            'DeliveryUrl': '/library/streams/9001',
          },
        ],
        'https://example.test',
      );

      expect(subs.map((s) => s.codec), ['vtt', 'mov_text']);
    });
  });

  group('picking a track with no source named', () {
    test('asks again with the source when it has to be burned in', () async {
      expect(await _sourcesNamedWhenPicking(1), [null, 'source-1']);
    });

    test('asks once when it comes as a file', () async {
      expect(await _sourcesNamedWhenPicking(2), [null]);
    });

    test('asks once for a live stream', () async {
      expect(await _sourcesNamedWhenPicking(1, liveStreamId: 'live-1'), [null]);
    });
  });

  test('only a track drawn by the server counts as burned in', () async {
    for (final (track, burnedIn) in [(1, true), (2, false), (-1, false)]) {
      final manager = PlaybackManager()
        ..setBackend(_Backend())
        ..setResolver(_NamedSourceResolver());
      addTearDown(manager.dispose);
      await manager.playItems(
        <dynamic>[
          <String, dynamic>{'Id': 'episode', 'Type': 'Episode'},
        ],
        subtitleStreamIndex: track,
        subtitleSelectionExplicit: true,
      );
      expect(manager.subtitleIsBurnedIn, burnedIn, reason: 'track $track');
    }
  });

  group('picking a PGS track', () {
    test(
      'an embedded track in a transcode asks again and gets burned in',
      () async {
        final offers = await _offersWhenPicking(1, StreamPlayMethod.transcode);

        expect(offers, [true, false]);
      },
    );

    test('a .sup file in a transcode is handed over in one request', () async {
      final offers = await _offersWhenPicking(2, StreamPlayMethod.transcode);

      expect(offers, [true]);
    });

    test('an embedded track in direct play stays embedded', () async {
      final offers = await _offersWhenPicking(1, StreamPlayMethod.directPlay);

      expect(offers, [true]);
    });
  });
}
