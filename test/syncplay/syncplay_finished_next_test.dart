import 'dart:async';

import 'package:drift/drift.dart' show DatabaseConnection;
import 'package:drift/native.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/database/offline_database.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/offline/connectivity_aware_media_server_client.dart';
import 'package:moonfin/data/offline/offline_catalog.dart';
import 'package:moonfin/data/repositories/offline_repository.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/services/pending_rating_store.dart';
import 'package:moonfin/data/services/storage_path_service.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/syncplay/syncplay_manager.dart';
import 'package:moonfin/ui/navigation/app_router.dart';
import 'package:moonfin/ui/navigation/destinations.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _TestBackend extends Fake implements PlayerBackend {
  final positions = StreamController<Duration>.broadcast(sync: true);
  final playingController = StreamController<bool>.broadcast(sync: true);
  final bufferingController = StreamController<bool>.broadcast(sync: true);
  bool playing = false;
  Duration currentPosition = Duration.zero;
  Duration currentDuration = Duration.zero;

  /// The page that was open as the last item started.
  String? playedOn;

  void emitPosition(Duration position) {
    currentPosition = position;
    positions.add(position);
  }

  @override
  Duration get position => currentPosition;

  @override
  Duration get duration => currentDuration;

  @override
  Duration get buffer => Duration.zero;

  @override
  bool get isPlaying => playing;

  @override
  bool get playWhenReady => playing;

  @override
  double get playbackSpeed => 1.0;

  @override
  bool get isBuffering => false;

  @override
  Stream<Duration> get positionStream => positions.stream;

  @override
  Stream<Duration> get durationStream => const Stream<Duration>.empty();

  @override
  Stream<Duration> get bufferStream => const Stream<Duration>.empty();

  @override
  Stream<bool> get playingStream => playingController.stream;

  @override
  Stream<bool> get bufferingStream => bufferingController.stream;

  @override
  Stream<bool> get completedStream => const Stream<bool>.empty();

  @override
  Stream<Map<String, dynamic>>? get errorStream => null;

  @override
  bool get supportsRuntimeTrackSelection => false;

  @override
  bool get supportsDirectPlayAudioSwitch => false;

  @override
  bool get canRenderBitmapSubtitles => false;

  @override
  bool get requiresStartupMediaReadyCheck => false;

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
  }) async {
    currentPosition = startPosition;
    playing = true;
    playedOn = appRouter.routeInformationProvider.value.uri.path;
  }

  @override
  Future<void> pause() async => playing = false;

  @override
  Future<void> resume() async => playing = true;

  @override
  Future<void> seekTo(Duration position) async => currentPosition = position;

  @override
  Duration get typicalSeekLatency => const Duration(milliseconds: 100);

  @override
  Duration get maxSeekLatency => const Duration(seconds: 1);

  @override
  bool get supportsSmoothRateChange => true;

  @override
  Future<void> stop() async => playing = false;

  @override
  Future<void> setSubtitleRendererMode(SubtitleRendererMode mode) async {}

  @override
  Future<void> waitForTracksReady() async {}

  @override
  void dispose() {
    positions.close();
    playingController.close();
    bufferingController.close();
  }
}

class _TestResolver extends MediaStreamResolver {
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
    streamUrl: 'https://example.test/stream',
    mediaSourceId: 'source',
    playSessionId: 'session',
    playMethod: StreamPlayMethod.directStream,
  );
}

class _TestService extends Fake implements PlayerService {
  final stops = <Duration>[];

  @override
  Future<void> onPlaybackStart(
    dynamic mediaItem,
    StreamResolutionResult resolution, {
    int? positionTicks,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
  }) async {}

  @override
  Future<void> onPlaybackProgress(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    Duration position, {
    bool isPaused = false,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    int? volumeLevel,
    bool? isMuted,
  }) async {}

  @override
  Future<void> onPlaybackStop(
    dynamic mediaItem,
    StreamResolutionResult resolution,
    Duration position, {
    bool releaseLiveStream = true,
  }) async => stops.add(position);

  @override
  Future<void> closeLiveStream(String liveStreamId) async {}

  @override
  Future<void> stopTranscoding(StreamResolutionResult resolution) async {}

  @override
  void dispose() {}
}

class _FakeSyncPlayApi extends Fake implements SyncPlayApi {
  final List<String> nextItemCalls = [];
  Object? nextError;
  Future<void> Function(String playlistItemId)? onNextItem;

  @override
  Future<UtcTimeResponse> getUtcTime() async =>
      const UtcTimeResponse(
        requestReceptionTimeMs: 1000,
        responseTransmissionTimeMs: 1000,
      );

  @override
  Future<void> nextItem(String playlistItemId) async {
    nextItemCalls.add(playlistItemId);
    final handler = onNextItem;
    if (handler != null) {
      await handler(playlistItemId);
      return;
    }
    final error = nextError;
    if (error != null) throw error;
  }

  @override
  Future<void> sendPing(int ping) async {}

  @override
  Future<void> sendReady({
    required bool isPlaying,
    required String playlistItemId,
    required int positionTicks,
    DateTime? when,
  }) async {}

  @override
  Future<void> leaveGroup() async {}
}

class _FakeItemsApi extends Fake implements ItemsApi {
  final Map<String, Map<String, dynamic>> items = {
    'ep1': {'Id': 'ep1', 'Type': 'Episode', 'Name': 'Episode 1'},
    'ep2': {'Id': 'ep2', 'Type': 'Episode', 'Name': 'Episode 2'},
    'ep3': {'Id': 'ep3', 'Type': 'Episode', 'Name': 'Episode 3'},
  };
  Completer<void>? getItemGate;
  Future<void> Function(String itemId)? onGetItem;

  @override
  Future<Map<String, dynamic>> getItem(
    String itemId, {
    String? mediaSourceId,
    String? fields,
  }) async {
    await onGetItem?.call(itemId);
    await getItemGate?.future;
    return items[itemId] ?? {'Id': itemId, 'Type': 'Episode'};
  }
}

class _MockMediaServerClient extends Mock implements MediaServerClient {}

class _FakeImageApi extends Fake implements ImageApi {}

class _FakeClientFactory extends Fake implements MediaServerClientFactory {
  _FakeClientFactory(this._clients);

  final Map<String, MediaServerClient> _clients;

  @override
  Map<String, MediaServerClient> get clients => _clients;

  // Like the real factory, a connectivity wrapper matches the client inside it.
  @override
  String serverIdOf(MediaServerClient client) {
    final target = client is ConnectivityAwareMediaServerClient
        ? client.onlineClient
        : client;
    for (final entry in _clients.entries) {
      if (identical(entry.value, target)) return entry.key;
    }
    return client.baseUrl;
  }

  @override
  MediaServerClient getActiveClient() => _clients.values.first;
}

class _FakeUserPreferences extends Fake
    with ChangeNotifier
    implements UserPreferences {
  @override
  T get<T>(Preference<T> preference) => preference.defaultValue;
}

void main() {
  const credits = Duration(minutes: 20);
  const end = Duration(minutes: 25);

  late _TestBackend backend;
  late _TestService service;
  late PlaybackManager playbackManager;
  late _FakeSyncPlayApi syncPlayApi;
  late _FakeItemsApi itemsApi;
  late SyncPlayManager syncPlayManager;
  late DateTime now;

  setUp(() async {
    await GetIt.instance.reset();
    now = DateTime(2026, 1, 1, 12);
    backend = _TestBackend();
    service = _TestService();
    playbackManager = PlaybackManager()
      ..clock = (() => now)
      ..setBackend(backend)
      ..setResolver(_TestResolver())
      ..setPlayerService(service);

    syncPlayApi = _FakeSyncPlayApi();
    itemsApi = _FakeItemsApi();
    final client = _MockMediaServerClient();
    when(() => client.baseUrl).thenReturn('http://jf');
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    when(() => client.syncPlayApi).thenReturn(syncPlayApi);
    when(() => client.itemsApi).thenReturn(itemsApi);

    GetIt.instance.registerSingleton<MediaServerClientFactory>(
      _FakeClientFactory({'server1': client}),
    );

    syncPlayManager = SyncPlayManager(
      playbackManager,
      _FakeUserPreferences(),
    );

    await playbackManager.playItems(<dynamic>[
      <String, dynamic>{'Id': 'ep1', 'Type': 'Episode'},
      <String, dynamic>{'Id': 'ep2', 'Type': 'Episode'},
    ]);

    syncPlayManager.handleGroupUpdate(
      const SyncPlayGroupUpdate(
        groupId: 'g1',
        type: SyncPlayGroupUpdateType.groupJoined,
        payload: SyncPlayGroupJoinedPayload(
          SyncPlayGroupInfo(
            groupId: 'g1',
            groupName: 'Group',
            state: SyncPlayGroupState.playing,
          ),
        ),
      ),
    );
    syncPlayManager.handleGroupUpdate(
      const SyncPlayGroupUpdate(
        groupId: 'g1',
        type: SyncPlayGroupUpdateType.playQueue,
        payload: SyncPlayPlayQueuePayload(
          SyncPlayPlayQueueUpdate(
            reason: SyncPlayQueueUpdateReason.newPlaylist,
            lastUpdate: '2026-01-01T00:00:00.000Z',
            playlist: [
              SyncPlayQueueItem(itemId: 'ep1', playlistItemId: 'pl1'),
              SyncPlayQueueItem(itemId: 'ep2', playlistItemId: 'pl2'),
            ],
            playingItemIndex: 0,
            startPositionTicks: 0,
            isPlaying: true,
            shuffleMode: SyncPlayShuffleMode.sorted,
            repeatMode: SyncPlayRepeatMode.repeatNone,
          ),
        ),
      ),
    );
    await Future<void>.delayed(Duration.zero);
    backend.currentDuration = end;
    backend.emitPosition(credits);
    service.stops.clear();
  });

  tearDown(() async {
    syncPlayManager.dispose();
    playbackManager.dispose();
    await GetIt.instance.reset();
  });

  test(
    'delayed SyncPlay nextItem switch after >10s still closes outgoing item as finished',
    () async {
      itemsApi.getItemGate = Completer<void>();

      await playbackManager.nextInQueueAsFinished();
      expect(syncPlayApi.nextItemCalls, ['pl1']);
      expect(service.stops, isEmpty);

      syncPlayManager.handleGroupUpdate(
        const SyncPlayGroupUpdate(
          groupId: 'g1',
          type: SyncPlayGroupUpdateType.playQueue,
          payload: SyncPlayPlayQueuePayload(
            SyncPlayPlayQueueUpdate(
              reason: SyncPlayQueueUpdateReason.nextItem,
              lastUpdate: '2026-01-01T00:00:01.000Z',
              playlist: [
                SyncPlayQueueItem(itemId: 'ep1', playlistItemId: 'pl1'),
                SyncPlayQueueItem(itemId: 'ep2', playlistItemId: 'pl2'),
              ],
              playingItemIndex: 1,
              startPositionTicks: 0,
              isPlaying: true,
              shuffleMode: SyncPlayShuffleMode.sorted,
              repeatMode: SyncPlayRepeatMode.repeatNone,
            ),
          ),
        ),
      );
      await Future<void>.delayed(Duration.zero);

      // Simulate a slow item fetch taking well past 10 seconds before playItems.
      now = now.add(const Duration(seconds: 30));
      itemsApi.getItemGate!.complete();
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(Duration.zero);

      expect(service.stops, [end]);
    },
  );

  test("the player opens before the group's item starts", () async {
    appRouter.go(Destinations.home);
    syncPlayManager.handleGroupUpdate(
      const SyncPlayGroupUpdate(
        groupId: 'g1',
        type: SyncPlayGroupUpdateType.playQueue,
        payload: SyncPlayPlayQueuePayload(
          SyncPlayPlayQueueUpdate(
            reason: SyncPlayQueueUpdateReason.newPlaylist,
            lastUpdate: '2026-01-01T00:00:02.000Z',
            playlist: [SyncPlayQueueItem(itemId: 'ep3', playlistItemId: 'pl3')],
            playingItemIndex: 0,
            startPositionTicks: 0,
            isPlaying: true,
            shuffleMode: SyncPlayShuffleMode.sorted,
            repeatMode: SyncPlayRepeatMode.repeatNone,
          ),
        ),
      ),
    );
    await pumpEventQueue();
    expect(backend.playedOn, Destinations.videoPlayer);
  });

  test(
    'ignored SyncPlay next request does not mark a subsequent unrelated playItems as finished',
    () async {
      syncPlayApi.nextError = StateError('next rejected');

      await playbackManager.nextInQueueAsFinished();
      expect(syncPlayApi.nextItemCalls, ['pl1']);
      expect(service.stops, isEmpty);

      // User starts an unrelated item directly; outgoing item keeps credits pos.
      await playbackManager.playItems(<dynamic>[
        <String, dynamic>{'Id': 'ep3', 'Type': 'Episode'},
      ]);
      expect(service.stops, [credits]);
    },
  );

  test(
    'unrelated remote SyncPlay queue switch after pending nextAsFinished does not mark outgoing item finished',
    () async {
      await playbackManager.nextInQueueAsFinished();
      expect(syncPlayApi.nextItemCalls, ['pl1']);

      // Another participant replaces the playlist instead of advancing nextItem.
      syncPlayManager.handleGroupUpdate(
        const SyncPlayGroupUpdate(
          groupId: 'g1',
          type: SyncPlayGroupUpdateType.playQueue,
          payload: SyncPlayPlayQueuePayload(
            SyncPlayPlayQueueUpdate(
              reason: SyncPlayQueueUpdateReason.newPlaylist,
              lastUpdate: '2026-01-01T00:00:02.000Z',
              playlist: [
                SyncPlayQueueItem(itemId: 'ep3', playlistItemId: 'pl3'),
              ],
              playingItemIndex: 0,
              startPositionTicks: 0,
              isPlaying: true,
              shuffleMode: SyncPlayShuffleMode.sorted,
              repeatMode: SyncPlayRepeatMode.repeatNone,
            ),
          ),
        ),
      );
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(Duration.zero);

      expect(service.stops, [credits]);
    },
  );

  test(
    'superseded nextItem load (A -> B -> C) preserves finished stop for outgoing item A',
    () async {
      final bGate = Completer<void>();
      itemsApi.onGetItem = (itemId) async {
        if (itemId == 'ep2') await bGate.future;
      };

      await playbackManager.nextInQueueAsFinished();

      // Update B arrives while B's item fetch stays in flight; local item is still ep1.
      syncPlayManager.handleGroupUpdate(
        const SyncPlayGroupUpdate(
          groupId: 'g1',
          type: SyncPlayGroupUpdateType.playQueue,
          payload: SyncPlayPlayQueuePayload(
            SyncPlayPlayQueueUpdate(
              reason: SyncPlayQueueUpdateReason.nextItem,
              lastUpdate: '2026-01-01T00:00:01.000Z',
              playlist: [
                SyncPlayQueueItem(itemId: 'ep1', playlistItemId: 'pl1'),
                SyncPlayQueueItem(itemId: 'ep2', playlistItemId: 'pl2'),
              ],
              playingItemIndex: 1,
              startPositionTicks: 0,
              isPlaying: true,
              shuffleMode: SyncPlayShuffleMode.sorted,
              repeatMode: SyncPlayRepeatMode.repeatNone,
            ),
          ),
        ),
      );
      await Future<void>.delayed(Duration.zero);

      // Update C arrives before B finishes fetching, replacing target to ep3.
      syncPlayManager.handleGroupUpdate(
        const SyncPlayGroupUpdate(
          groupId: 'g1',
          type: SyncPlayGroupUpdateType.playQueue,
          payload: SyncPlayPlayQueuePayload(
            SyncPlayPlayQueueUpdate(
              reason: SyncPlayQueueUpdateReason.nextItem,
              lastUpdate: '2026-01-01T00:00:02.000Z',
              playlist: [
                SyncPlayQueueItem(itemId: 'ep1', playlistItemId: 'pl1'),
                SyncPlayQueueItem(itemId: 'ep3', playlistItemId: 'pl3'),
              ],
              playingItemIndex: 1,
              startPositionTicks: 0,
              isPlaying: true,
              shuffleMode: SyncPlayShuffleMode.sorted,
              repeatMode: SyncPlayRepeatMode.repeatNone,
            ),
          ),
        ),
      );
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(Duration.zero);

      // C loads first and closes A as finished; completing stale B does nothing.
      expect(service.stops, [end]);
      bGate.complete();
      await Future<void>.delayed(Duration.zero);
      expect(service.stops, [end]);
    },
  );

  test(
    'failed earlier nextAsFinished request does not clear a newer pending advance',
    () async {
      final firstRequestGate = Completer<void>();
      var callCount = 0;
      syncPlayApi.onNextItem = (_) async {
        callCount++;
        if (callCount == 1) {
          await firstRequestGate.future;
          throw StateError('first timed out');
        }
      };

      final firstAdvance = playbackManager.nextInQueueAsFinished();
      await Future<void>.delayed(Duration.zero);

      // Second request starts and succeeds while first is still in flight.
      await playbackManager.nextInQueueAsFinished();

      // Now the first request fails after the second record took ownership.
      firstRequestGate.complete();
      await firstAdvance;

      syncPlayManager.handleGroupUpdate(
        const SyncPlayGroupUpdate(
          groupId: 'g1',
          type: SyncPlayGroupUpdateType.playQueue,
          payload: SyncPlayPlayQueuePayload(
            SyncPlayPlayQueueUpdate(
              reason: SyncPlayQueueUpdateReason.nextItem,
              lastUpdate: '2026-01-01T00:00:03.000Z',
              playlist: [
                SyncPlayQueueItem(itemId: 'ep1', playlistItemId: 'pl1'),
                SyncPlayQueueItem(itemId: 'ep2', playlistItemId: 'pl2'),
              ],
              playingItemIndex: 1,
              startPositionTicks: 0,
              isPlaying: true,
              shuffleMode: SyncPlayShuffleMode.sorted,
              repeatMode: SyncPlayRepeatMode.repeatNone,
            ),
          ),
        ),
      );
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(Duration.zero);

      expect(service.stops, [end]);
    },
  );

  test(
    'non-echo user seek clears pending finished advance before nextItem lands',
    () async {
      await playbackManager.nextInQueueAsFinished();
      expect(syncPlayApi.nextItemCalls, ['pl1']);

      await playbackManager.seekTo(const Duration(minutes: 10));

      syncPlayManager.handleGroupUpdate(
        const SyncPlayGroupUpdate(
          groupId: 'g1',
          type: SyncPlayGroupUpdateType.playQueue,
          payload: SyncPlayPlayQueuePayload(
            SyncPlayPlayQueueUpdate(
              reason: SyncPlayQueueUpdateReason.nextItem,
              lastUpdate: '2026-01-01T00:00:04.000Z',
              playlist: [
                SyncPlayQueueItem(itemId: 'ep1', playlistItemId: 'pl1'),
                SyncPlayQueueItem(itemId: 'ep2', playlistItemId: 'pl2'),
              ],
              playingItemIndex: 1,
              startPositionTicks: 0,
              isPlaying: true,
              shuffleMode: SyncPlayShuffleMode.sorted,
              repeatMode: SyncPlayRepeatMode.repeatNone,
            ),
          ),
        ),
      );
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(Duration.zero);

      expect(service.stops, [credits]);
    },
  );

  test(
    'second nextAsFinished during in-flight B load still finishes outgoing item A when B lands first',
    () async {
      final bGate = Completer<void>();
      itemsApi.onGetItem = (itemId) async {
        if (itemId == 'ep2' && !bGate.isCompleted) {
          await bGate.future;
        }
      };

      await playbackManager.nextInQueueAsFinished();

      syncPlayManager.handleGroupUpdate(
        const SyncPlayGroupUpdate(
          groupId: 'g1',
          type: SyncPlayGroupUpdateType.playQueue,
          payload: SyncPlayPlayQueuePayload(
            SyncPlayPlayQueueUpdate(
              reason: SyncPlayQueueUpdateReason.nextItem,
              lastUpdate: '2026-01-01T00:00:05.000Z',
              playlist: [
                SyncPlayQueueItem(itemId: 'ep1', playlistItemId: 'pl1'),
                SyncPlayQueueItem(itemId: 'ep2', playlistItemId: 'pl2'),
              ],
              playingItemIndex: 1,
              startPositionTicks: 0,
              isPlaying: true,
              shuffleMode: SyncPlayShuffleMode.sorted,
              repeatMode: SyncPlayRepeatMode.repeatNone,
            ),
          ),
        ),
      );
      await Future<void>.delayed(Duration.zero);

      // Viewer presses Next Up again while ep1 is still current and B is loading.
      await playbackManager.nextInQueueAsFinished();

      // B finishes loading before any C update arrives; ep1 must still stop finished.
      bGate.complete();
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(Duration.zero);

      expect(service.stops, [end]);
    },
  );

  test(
    'failed newer nextAsFinished request restores earlier valid pending advance',
    () async {
      var callCount = 0;
      syncPlayApi.onNextItem = (_) async {
        callCount++;
        if (callCount == 2) {
          throw StateError('second failed');
        }
      };

      await playbackManager.nextInQueueAsFinished();
      // Second press fails while first advance was already accepted.
      await playbackManager.nextInQueueAsFinished();

      syncPlayManager.handleGroupUpdate(
        const SyncPlayGroupUpdate(
          groupId: 'g1',
          type: SyncPlayGroupUpdateType.playQueue,
          payload: SyncPlayPlayQueuePayload(
            SyncPlayPlayQueueUpdate(
              reason: SyncPlayQueueUpdateReason.nextItem,
              lastUpdate: '2026-01-01T00:00:06.000Z',
              playlist: [
                SyncPlayQueueItem(itemId: 'ep1', playlistItemId: 'pl1'),
                SyncPlayQueueItem(itemId: 'ep2', playlistItemId: 'pl2'),
              ],
              playingItemIndex: 1,
              startPositionTicks: 0,
              isPlaying: true,
              shuffleMode: SyncPlayShuffleMode.sorted,
              repeatMode: SyncPlayRepeatMode.repeatNone,
            ),
          ),
        ),
      );
      await Future<void>.delayed(Duration.zero);
      await Future<void>.delayed(Duration.zero);

      expect(service.stops, [end]);
    },
  );

  test('a guest loads the queue the host starts', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = PreferenceStore();
    await prefs.init();
    final db = OfflineDatabase(DatabaseConnection(NativeDatabase.memory()));
    final repo = OfflineRepository(db);
    final catalog = OfflineCatalog(repo);
    addTearDown(() async {
      catalog.dispose();
      await db.close();
    });
    final raw = GetIt.instance<MediaServerClientFactory>().clients['server1']!;
    when(() => raw.imageApi).thenReturn(_FakeImageApi());

    // The app registers its own wrapper around the factory's client and never
    // hands the manager a client.
    GetIt.instance.registerSingleton<MediaServerClient>(
      ConnectivityAwareMediaServerClient(
        raw,
        useOffline: () => false,
        catalog: catalog,
        storagePath: StoragePathService(),
        pendingRatings: PendingRatingStore(prefs),
        offlineRepo: repo,
      ),
    );

    syncPlayManager.handleGroupUpdate(
      const SyncPlayGroupUpdate(
        groupId: 'g2',
        type: SyncPlayGroupUpdateType.groupJoined,
        payload: SyncPlayGroupJoinedPayload(
          SyncPlayGroupInfo(
            groupId: 'g2',
            groupName: 'Group',
            state: SyncPlayGroupState.idle,
          ),
        ),
      ),
    );
    syncPlayManager.handleGroupUpdate(
      const SyncPlayGroupUpdate(
        groupId: 'g2',
        type: SyncPlayGroupUpdateType.playQueue,
        payload: SyncPlayPlayQueuePayload(
          SyncPlayPlayQueueUpdate(
            reason: SyncPlayQueueUpdateReason.newPlaylist,
            lastUpdate: '2026-01-01T00:01:00.000Z',
            playlist: [
              SyncPlayQueueItem(itemId: 'ep3', playlistItemId: 'pl3'),
            ],
            playingItemIndex: 0,
            startPositionTicks: 0,
            isPlaying: false,
            shuffleMode: SyncPlayShuffleMode.sorted,
            repeatMode: SyncPlayRepeatMode.repeatNone,
          ),
        ),
      ),
    );
    await pumpEventQueue();

    expect(
      playbackManager.queueService.currentItem,
      isA<AggregatedItem>().having((item) => item.id, 'id', 'ep3'),
    );
  });

  SyncPlayCommand command(SyncPlayCommandType type, Duration position,
      {int delayMs = 0, String playlistItemId = 'pl1'}) {
    final when =
        syncPlayManager.timeSyncManager!.getServerTimeNow() + delayMs;
    return SyncPlayCommand(
      groupId: 'g1',
      command: type,
      positionTicks: position.inMicroseconds * 10,
      whenUtcMs: when,
      emittedAtUtcMs: when,
      playlistItemId: playlistItemId,
    );
  }

  void restartFromQueue() {
    syncPlayManager.handleGroupUpdate(
      const SyncPlayGroupUpdate(
        groupId: 'g1',
        type: SyncPlayGroupUpdateType.playQueue,
        payload: SyncPlayPlayQueuePayload(
          SyncPlayPlayQueueUpdate(
            reason: SyncPlayQueueUpdateReason.newPlaylist,
            lastUpdate: '2026-01-01T00:00:10.000Z',
            playlist: [
              SyncPlayQueueItem(itemId: 'ep1', playlistItemId: 'pl9'),
            ],
            playingItemIndex: 0,
            startPositionTicks: 0,
            isPlaying: false,
            shuffleMode: SyncPlayShuffleMode.sorted,
            repeatMode: SyncPlayRepeatMode.repeatNone,
          ),
        ),
      ),
    );
  }

  for (final type in [SyncPlayCommandType.pause, SyncPlayCommandType.seek]) {
    test('a ${type.name} cancels an Unpause scheduled before it', () async {
      syncPlayManager.handlePlaybackCommand(
        command(SyncPlayCommandType.pause, credits),
      );
      await pumpEventQueue();
      expect(backend.playing, isFalse);

      syncPlayManager.handlePlaybackCommand(
        command(SyncPlayCommandType.unpause, credits, delayMs: 300),
      );
      syncPlayManager.handlePlaybackCommand(
        command(type, credits + const Duration(seconds: 1)),
      );
      await Future<void>.delayed(const Duration(milliseconds: 500));

      expect(backend.playing, isFalse);
    });
  }

  test('a queue change cancels an Unpause scheduled before it', () async {
    syncPlayManager.handlePlaybackCommand(
      command(SyncPlayCommandType.pause, credits),
    );
    await pumpEventQueue();
    expect(backend.playing, isFalse);

    syncPlayManager.handlePlaybackCommand(
      command(SyncPlayCommandType.unpause, credits, delayMs: 300),
    );
    syncPlayManager.handleGroupUpdate(
      const SyncPlayGroupUpdate(
        groupId: 'g1',
        type: SyncPlayGroupUpdateType.playQueue,
        payload: SyncPlayPlayQueuePayload(
          SyncPlayPlayQueueUpdate(
            reason: SyncPlayQueueUpdateReason.newPlaylist,
            lastUpdate: '2026-01-01T00:00:08.000Z',
            playlist: [
              SyncPlayQueueItem(itemId: 'ep1', playlistItemId: 'pl9'),
            ],
            playingItemIndex: 0,
            startPositionTicks: 0,
            isPlaying: false,
            shuffleMode: SyncPlayShuffleMode.sorted,
            repeatMode: SyncPlayRepeatMode.repeatNone,
          ),
        ),
      ),
    );
    await Future<void>.delayed(const Duration(milliseconds: 500));

    expect(backend.playing, isFalse);
  });

  test('a queue update that restarts the current item seeks to 0:00', () async {
    syncPlayManager.handleGroupUpdate(
      const SyncPlayGroupUpdate(
        groupId: 'g1',
        type: SyncPlayGroupUpdateType.playQueue,
        payload: SyncPlayPlayQueuePayload(
          SyncPlayPlayQueueUpdate(
            reason: SyncPlayQueueUpdateReason.newPlaylist,
            lastUpdate: '2026-01-01T00:00:07.000Z',
            playlist: [
              SyncPlayQueueItem(itemId: 'ep1', playlistItemId: 'pl9'),
            ],
            playingItemIndex: 0,
            startPositionTicks: 0,
            isPlaying: true,
            shuffleMode: SyncPlayShuffleMode.sorted,
            repeatMode: SyncPlayRepeatMode.repeatNone,
          ),
        ),
      ),
    );
    await Future<void>.delayed(const Duration(milliseconds: 800));

    expect(backend.currentPosition, Duration.zero);
  });

  test('a Seek is not undone by an earlier queue update', () async {
    restartFromQueue();
    syncPlayManager.handlePlaybackCommand(
      command(
        SyncPlayCommandType.seek,
        credits + const Duration(seconds: 1),
        playlistItemId: 'pl9',
      ),
    );
    await Future<void>.delayed(const Duration(milliseconds: 800));

    expect(backend.currentPosition, credits + const Duration(seconds: 1));
  });

  test('an emptied queue leaves the player where it is', () async {
    syncPlayManager.handleGroupUpdate(
      const SyncPlayGroupUpdate(
        groupId: 'g1',
        type: SyncPlayGroupUpdateType.playQueue,
        payload: SyncPlayPlayQueuePayload(
          SyncPlayPlayQueueUpdate(
            reason: SyncPlayQueueUpdateReason.removeItems,
            lastUpdate: '2026-01-01T00:00:09.000Z',
            playlist: [],
            playingItemIndex: -1,
            startPositionTicks: 0,
            isPlaying: false,
            shuffleMode: SyncPlayShuffleMode.sorted,
            repeatMode: SyncPlayRepeatMode.repeatNone,
          ),
        ),
      ),
    );
    await Future<void>.delayed(const Duration(milliseconds: 800));

    expect(backend.currentPosition, credits);
  });
}
