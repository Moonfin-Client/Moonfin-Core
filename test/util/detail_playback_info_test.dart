import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/util/detail_playback_info.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

const _placeholderId = '3';
const _probedId = '12:1:0:3507857533895181475';

Map<String, dynamic> _placeholder() => <String, dynamic>{
      'Id': _placeholderId,
      'SupportsDirectPlay': false,
      'SupportsDirectStream': false,
      'SupportsTranscoding': true,
      'MediaStreams': <Map<String, dynamic>>[],
    };

Map<String, dynamic> _probed() => <String, dynamic>{
      'Id': _probedId,
      'SupportsDirectPlay': true,
      'SupportsDirectStream': true,
      'SupportsTranscoding': true,
      'MediaStreams': <Map<String, dynamic>>[
        <String, dynamic>{'Type': 'Video', 'Codec': 'h264', 'Index': 0},
      ],
    };

/// Answers the way Emby does for a channel item: the placeholder alone when
/// it is asked for by id, the probed source ahead of it otherwise.
class _ChannelPlaybackApi extends Fake implements PlaybackApi {
  _ChannelPlaybackApi({this.probes = true});

  final bool probes;
  final List<String?> requestedSourceIds = [];

  @override
  Future<Map<String, dynamic>> getPlaybackInfo(
    String itemId, {
    Map<String, dynamic>? requestBody,
    String? userId,
    int? startTimeTicks,
    bool waitForMediaProbe = false,
  }) async {
    final sourceId = requestBody?['MediaSourceId'] as String?;
    requestedSourceIds.add(sourceId);
    return <String, dynamic>{
      'PlaySessionId': 'ps1',
      'MediaSources': <Map<String, dynamic>>[
        if (sourceId == null && probes) _probed(),
        if (sourceId == null || sourceId == _placeholderId) _placeholder(),
        if (sourceId == _probedId) _probed(),
      ],
    };
  }
}

class _FakeClient extends Fake implements MediaServerClient {
  _FakeClient(this.playbackApi);

  @override
  final PlaybackApi playbackApi;
  @override
  String? get userId => 'u1';
}

class _FakePlaybackManager extends Fake implements PlaybackManager {
  @override
  PlayerBackend? get backend => null;
}

void main() {
  late _ChannelPlaybackApi api;

  void register({bool probes = true}) {
    api = _ChannelPlaybackApi(probes: probes);
    GetIt.instance.registerSingleton<MediaServerClient>(_FakeClient(api));
    GetIt.instance.registerSingleton<PlaybackManager>(_FakePlaybackManager());
    GetIt.instance.registerSingleton<MediaServerClientFactory>(
      MediaServerClientFactory(
        deviceInfo: const DeviceInfo(
          id: 'device',
          name: 'Device',
          appName: 'Moonfin',
          appVersion: '1.0.0',
        ),
      ),
    );
  }

  setUp(() => GetIt.instance.reset());
  tearDown(() => GetIt.instance.reset());

  Future<PlaybackInfoResult> fetch(
    String? mediaSourceId, {
    bool hasOtherVersions = false,
    String serverId = '',
    String? itemType,
  }) =>
      fetchDetailPlaybackInfo(
        itemId: '620157',
        serverId: serverId,
        mediaSourceId: mediaSourceId,
        audioStreamIndex: null,
        subtitleStreamIndex: null,
        hasOtherVersions: hasOtherVersions,
        itemType: itemType,
      );

  test('keeps the picked version when the item has other versions', () async {
    register();

    final result = await fetch(_placeholderId, hasOtherVersions: true);

    expect(api.requestedSourceIds, [_placeholderId]);
    expect(result.mediaSources.map((s) => s.id), [_placeholderId]);
  });

  test('reports on the probed source when the id names a placeholder',
      () async {
    register();

    final result = await fetch(_placeholderId);

    expect(api.requestedSourceIds, [_placeholderId, null]);
    expect(result.mediaSources.map((s) => s.id), [_probedId]);
    expect(result.mediaSources.single.supportsDirectPlay, isTrue);
  });

  test('keeps the placeholder when the server has nothing better', () async {
    register(probes: false);

    final result = await fetch(_placeholderId);

    expect(result.mediaSources.map((s) => s.id), [_placeholderId]);
  });

  test('asks once for a source that lists its streams', () async {
    register();

    final result = await fetch(_probedId);

    expect(api.requestedSourceIds, [_probedId]);
    expect(result.mediaSources.map((s) => s.id), [_probedId]);
  });

  test('asks once when no source is picked', () async {
    register();

    final result = await fetch(null);

    expect(api.requestedSourceIds, [null]);
    expect(result.mediaSources.map((s) => s.id), [_probedId, _placeholderId]);
  });

  test('asks the item\'s own server when one is named', () async {
    register();
    final other = _ChannelPlaybackApi();
    GetIt.instance<MediaServerClientFactory>().putClient(
      's2',
      _FakeClient(other),
    );

    await fetch(null, serverId: 's2');

    expect(other.requestedSourceIds, isNotEmpty);
    expect(api.requestedSourceIds, isEmpty);
  });

  test('falls back to the active client for an empty server id', () async {
    register();
    GetIt.instance<MediaServerClientFactory>().putClient(
      's2',
      _FakeClient(_ChannelPlaybackApi()),
    );

    await fetch(null, serverId: '');

    expect(api.requestedSourceIds, isNotEmpty);
  });

  group('canFetchDetailPlaybackInfo', () {
    const blockedTypes = <String>[
      'Playlist',
      'BoxSet',
      'Series',
      'Season',
      'Folder',
      'CollectionFolder',
      'UserView',
      'MusicAlbum',
      'MusicArtist',
      'AlbumArtist',
      'PhotoAlbum',
      'BookSeries',
      'Person',
      'Genre',
      'MusicGenre',
      'Studio',
      'Book',
    ];

    const allowedTypes = <String?>[
      'Movie',
      'Episode',
      'Audio',
      'AudioBook',
      'Video',
      'MusicVideo',
      null,
    ];

    test('returns false for non-playable containers and Book', () {
      for (final type in blockedTypes) {
        expect(
          canFetchDetailPlaybackInfo(type),
          isFalse,
          reason: '$type should not fetch detail playback info',
        );
      }
    });

    test('returns true for playable types and null', () {
      for (final type in allowedTypes) {
        expect(
          canFetchDetailPlaybackInfo(type),
          isTrue,
          reason: '$type should be allowed to fetch detail playback info',
        );
      }
    });
    test('allows Book items with MediaType Audio', () {
      expect(canFetchDetailPlaybackInfo('Book', mediaType: 'Audio'), isTrue);
      expect(canFetchDetailPlaybackInfo('Book', mediaType: 'Book'), isFalse);
    });
  });

  group('fetchDetailPlaybackInfo itemType guard', () {
    const guardedTypes = <String>[
      'Playlist',
      'BoxSet',
      'Series',
      'Season',
      'Folder',
      'CollectionFolder',
      'MusicAlbum',
      'Book',
    ];

    for (final itemType in guardedTypes) {
      test('skips getPlaybackInfo for $itemType and returns empty result',
          () async {
        register();

        final result = await fetch(null, itemType: itemType);

        expect(result.mediaSources, isEmpty);
        expect(api.requestedSourceIds, isEmpty);
      });
    }

    test('calls getPlaybackInfo normally for Movie', () async {
      register();

      final result = await fetch(null, itemType: 'Movie');

      expect(api.requestedSourceIds, [null]);
      expect(result.mediaSources, isNotEmpty);
    });

    test('calls getPlaybackInfo normally for Audio', () async {
      register();

      final result = await fetch(null, itemType: 'Audio');

      expect(api.requestedSourceIds, [null]);
      expect(result.mediaSources, isNotEmpty);
    });

    test('calls getPlaybackInfo for Book with MediaType Audio', () async {
      register();

      final result = await fetchDetailPlaybackInfo(
        itemId: '620157',
        serverId: '',
        mediaSourceId: null,
        audioStreamIndex: null,
        subtitleStreamIndex: null,
        itemType: 'Book',
        mediaType: 'Audio',
      );

      expect(api.requestedSourceIds, [null]);
      expect(result.mediaSources, isNotEmpty);
    });
  });
}
