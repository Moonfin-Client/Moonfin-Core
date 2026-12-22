import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/playback/appletv_audio_now_playing_feeder.dart';
import 'package:moonfin/playback/native_apple_player_backend.dart';
import 'package:moonfin/playback/prismatic_backend.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

// On tvOS music has no player screen, so the feeder takes the presses that
// reach its session, and those for the engine's video in the Flutter player.

class _RecordingManager extends PlaybackManager {
  final calls = <String>[];
  PlayerBackend? playing;

  @override
  PlayerBackend? get backend => playing;

  @override
  Future<void> resume() async => calls.add('resume');

  @override
  Future<void> pause() async => calls.add('pause');

  @override
  Future<void> seekTo(Duration position) async =>
      calls.add('seek ${position.inMilliseconds}');

  @override
  Future<void> next() async => calls.add('next');

  @override
  Future<void> previous() async => calls.add('previous');
}

class _FakeBackend implements NativeApplePlayerBackend {
  final actions = StreamController<Map<String, dynamic>>.broadcast();
  final metadata = <Map<Symbol, dynamic>>[];
  final engineCards = <Map<Symbol, dynamic>>[];
  var cleared = 0;
  PlayerBackend? shown;

  @override
  bool hosts(PlayerBackend? backend) => backend != null && backend == shown;

  @override
  Stream<Map<String, dynamic>> get uiActionStream => actions.stream;

  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName == #setUiMetadata) {
      metadata.add(invocation.namedArguments);
    } else if (invocation.memberName == #setEngineNowPlaying) {
      engineCards.add(invocation.namedArguments);
    } else if (invocation.memberName == #clearEngineNowPlaying) {
      cleared++;
    }
    return Future<void>.value();
  }
}

class _Engine extends Fake implements PrismaticBackend {}

class _FakeClientFactory extends Fake implements MediaServerClientFactory {
  @override
  MediaServerClient? getClientIfExists(String serverId) => _ArtClient();
}

class _ArtClient extends Fake implements MediaServerClient {
  @override
  ImageApi get imageApi => _CoverImageApi();
}

class _CoverImageApi extends Fake implements ImageApi {
  @override
  String getPrimaryImageUrl(
    String itemId, {
    int? maxWidth,
    int? maxHeight,
    String? tag,
  }) => 'Primary/$itemId/$tag';
}

const _song = AggregatedItem(
  id: 'song',
  serverId: 'server',
  rawData: {
    'Type': 'Audio',
    'Name': 'Song',
    'AlbumId': 'album',
    'AlbumPrimaryImageTag': 'cover',
  },
);

const _movie = AggregatedItem(
  id: 'movie',
  serverId: 'server',
  rawData: {'Type': 'Movie', 'Name': 'Movie'},
);

const _episode = AggregatedItem(
  id: 'episode',
  serverId: 'server',
  rawData: {'Type': 'Episode', 'Name': 'Episode', 'SeriesName': 'Series'},
);

void main() {
  late _RecordingManager manager;
  late _FakeBackend backend;

  setUp(() {
    manager = _RecordingManager();
    backend = _FakeBackend();
    AppleTvAudioNowPlayingFeeder(
      manager: manager,
      clientFactory: _FakeClientFactory(),
      backend: backend,
    ).start();
  });

  Future<void> press(List<Map<String, dynamic>> commands) async {
    commands.forEach(backend.actions.add);
    await pumpEventQueue();
  }

  test('presses during music drive playback', () async {
    manager.queueService.setQueue([_song]);
    await pumpEventQueue();

    await press([
      {'event': 'play'},
      {'event': 'pause'},
      {'event': 'seek', 'positionMs': 42000},
      {'event': 'next'},
      {'event': 'previous'},
    ]);

    expect(manager.calls, ['resume', 'pause', 'seek 42000', 'next', 'previous']);
  });

  test('presses during video are left to its player screen', () async {
    manager.queueService.setQueue([_movie]);
    await pumpEventQueue();

    await press([
      {'event': 'pause'},
      {'event': 'next'},
    ]);

    expect(manager.calls, isEmpty);
  });

  test('sends the cover as artworkUrl, not logoUrl', () async {
    manager.queueService.setQueue([_song]);
    await pumpEventQueue();

    final last = backend.metadata.last;
    expect(last[#artworkUrl], 'Primary/album/cover');
    expect(last[#logoUrl] ?? '', isEmpty);
  });

  test('the engine gets a card for music and video, cleared after', () async {
    manager.playing = _Engine();
    manager.queueService.setQueue([_song]);
    await pumpEventQueue();

    final card = backend.engineCards.last;
    expect(card[#title], 'Song');
    expect(card[#audio], isTrue);
    expect(card[#artworkUrl], 'Primary/album/cover');

    manager.queueService.setQueue([_episode]);
    await pumpEventQueue();
    expect(backend.engineCards.last[#title], 'Episode');
    expect(backend.engineCards.last[#artist], 'Series');
    expect(backend.engineCards.last[#audio], isFalse);
    expect(backend.metadata, isEmpty);
    expect(backend.cleared, 0);

    manager.queueService.setQueue([]);
    await pumpEventQueue();
    expect(backend.cleared, 1);
  });

  group('presses during engine video', () {
    setUp(() async {
      manager.playing = _Engine();
      manager.queueService.setQueue([_episode]);
      await pumpEventQueue();
    });

    test('drive playback in the Flutter player', () async {
      await press([
        {'event': 'pause'},
        {'event': 'seek', 'positionMs': 42000},
      ]);
      expect(manager.calls, ['pause', 'seek 42000']);
    });

    test('are left to the native screen that shows it', () async {
      backend.shown = manager.playing;
      await press([
        {'event': 'pause'},
        {'event': 'seek', 'positionMs': 42000},
      ]);
      expect(manager.calls, isEmpty);
    });
  });
}
