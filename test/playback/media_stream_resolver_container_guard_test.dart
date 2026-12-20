import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:playback_core/playback_core.dart';
import 'package:playback_emby/playback_emby.dart';
import 'package:playback_jellyfin/playback_jellyfin.dart';
import 'package:server_core/server_core.dart';

class _RecordingPlaybackApi extends Fake implements PlaybackApi {
  int getPlaybackInfoCalls = 0;

  @override
  Future<Map<String, dynamic>> getPlaybackInfo(
    String itemId, {
    Map<String, dynamic>? requestBody,
    String? userId,
    int? startTimeTicks,
    bool waitForMediaProbe = false,
  }) async {
    getPlaybackInfoCalls++;
    return <String, dynamic>{
      'PlaySessionId': 'ps1',
      'MediaSources': <Map<String, dynamic>>[],
    };
  }
}

class _FakeClient extends Fake implements MediaServerClient {
  _FakeClient(this.playbackApi);

  @override
  final PlaybackApi playbackApi;
  @override
  String get baseUrl => 'http://192.168.100.50:8096';
  @override
  String? get accessToken => 'token';
  @override
  String? get userId => 'u1';
  @override
  DeviceInfo get deviceInfo => const DeviceInfo(
        id: 'd',
        name: 'test',
        appName: 'Moonfin',
        appVersion: '1',
      );
}

void main() {
  group('MediaStreamResolver.isNonPlayableContainerType', () {
    const nonPlayableTypes = <String>[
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
    ];

    const playableTypes = <String>[
      'Movie',
      'Episode',
      'Audio',
      'AudioBook',
      'Video',
      'MusicVideo',
      'Trailer',
      'TvChannel',
      'LiveTvChannel',
      'Program',
      'Recording',
    ];

    test('returns true for non-playable container types', () {
      for (final type in nonPlayableTypes) {
        expect(
          MediaStreamResolver.isNonPlayableContainerType(type),
          isTrue,
          reason: '$type should be classified as a non-playable container',
        );
      }
    });

    test('returns false for playable types and null', () {
      expect(MediaStreamResolver.isNonPlayableContainerType(null), isFalse);
      for (final type in playableTypes) {
        expect(
          MediaStreamResolver.isNonPlayableContainerType(type),
          isFalse,
          reason: '$type should be playable',
        );
      }
    });
  });

  group('MediaStreamResolver.isNonPlayableContainer', () {
    test('reads Type from a raw Map', () {
      expect(
        MediaStreamResolver.isNonPlayableContainer(
          <String, dynamic>{'Id': 'pl-1', 'Type': 'Playlist'},
        ),
        isTrue,
      );
      expect(
        MediaStreamResolver.isNonPlayableContainer(
          <String, dynamic>{'Id': 'box-1', 'Type': 'BoxSet'},
        ),
        isTrue,
      );
      expect(
        MediaStreamResolver.isNonPlayableContainer(
          <String, dynamic>{'Id': 'm-1', 'Type': 'Movie'},
        ),
        isFalse,
      );
      expect(
        MediaStreamResolver.isNonPlayableContainer(<String, dynamic>{'Id': 'x'}),
        isFalse,
      );
    });

    test('reads Type from an AggregatedItem via rawData', () {
      const playlist = AggregatedItem(
        id: 'pl-1',
        serverId: 's1',
        rawData: <String, dynamic>{'Id': 'pl-1', 'Type': 'Playlist'},
      );
      const boxSet = AggregatedItem(
        id: 'box-1',
        serverId: 's1',
        rawData: <String, dynamic>{'Id': 'box-1', 'Type': 'BoxSet'},
      );
      const movie = AggregatedItem(
        id: 'm-1',
        serverId: 's1',
        rawData: <String, dynamic>{'Id': 'm-1', 'Type': 'Movie'},
      );

      expect(MediaStreamResolver.isNonPlayableContainer(playlist), isTrue);
      expect(MediaStreamResolver.isNonPlayableContainer(boxSet), isTrue);
      expect(MediaStreamResolver.isNonPlayableContainer(movie), isFalse);
    });

    test('blocks folder AudioBook and readable Book, allows leaf/audio books',
        () {
      expect(
        MediaStreamResolver.isNonPlayableContainer(<String, dynamic>{
          'Id': 'ab-folder',
          'Type': 'AudioBook',
          'IsFolder': true,
        }),
        isTrue,
      );
      expect(
        MediaStreamResolver.isNonPlayableContainer(<String, dynamic>{
          'Id': 'ab-count-int',
          'Type': 'AudioBook',
          'ChildCount': 5,
        }),
        isTrue,
      );
      expect(
        MediaStreamResolver.isNonPlayableContainer(<String, dynamic>{
          'Id': 'ab-count-str',
          'Type': 'AudioBook',
          'ChildCount': '5',
        }),
        isTrue,
      );
      expect(
        MediaStreamResolver.isNonPlayableContainer(<String, dynamic>{
          'Id': 'ab-leaf',
          'Type': 'AudioBook',
          'IsFolder': false,
        }),
        isFalse,
      );
      expect(
        MediaStreamResolver.isNonPlayableContainer(<String, dynamic>{
          'Id': 'book-readable',
          'Type': 'Book',
        }),
        isTrue,
      );
      expect(
        MediaStreamResolver.isNonPlayableContainer(<String, dynamic>{
          'Id': 'book-audio',
          'Type': 'Book',
          'MediaType': 'Audio',
        }),
        isFalse,
      );
    });
  });

  group('JellyfinMediaStreamResolver.resolve container guard', () {
    test('throws ArgumentError without calling getPlaybackInfo for Playlist',
        () async {
      final api = _RecordingPlaybackApi();
      final resolver = JellyfinMediaStreamResolver(_FakeClient(api));

      await expectLater(
        () => resolver.resolve(<String, dynamic>{
          'Id': 'pl-1',
          'Type': 'Playlist',
        }),
        throwsArgumentError,
      );
      expect(api.getPlaybackInfoCalls, 0);
    });

    test('throws ArgumentError without calling getPlaybackInfo for BoxSet',
        () async {
      final api = _RecordingPlaybackApi();
      final resolver = JellyfinMediaStreamResolver(_FakeClient(api));

      await expectLater(
        () => resolver.resolve(<String, dynamic>{
          'Id': 'box-1',
          'Type': 'BoxSet',
        }),
        throwsArgumentError,
      );
      expect(api.getPlaybackInfoCalls, 0);
    });
  });

  group('EmbyMediaStreamResolver.resolve container guard', () {
    test('throws ArgumentError without calling getPlaybackInfo for Playlist',
        () async {
      final api = _RecordingPlaybackApi();
      final resolver = EmbyMediaStreamResolver(_FakeClient(api));

      await expectLater(
        () => resolver.resolve(<String, dynamic>{
          'Id': 'pl-1',
          'Type': 'Playlist',
        }),
        throwsArgumentError,
      );
      expect(api.getPlaybackInfoCalls, 0);
    });

    test('throws ArgumentError without calling getPlaybackInfo for BoxSet',
        () async {
      final api = _RecordingPlaybackApi();
      final resolver = EmbyMediaStreamResolver(_FakeClient(api));

      await expectLater(
        () => resolver.resolve(<String, dynamic>{
          'Id': 'box-1',
          'Type': 'BoxSet',
        }),
        throwsArgumentError,
      );
      expect(api.getPlaybackInfoCalls, 0);
    });
  });
}
