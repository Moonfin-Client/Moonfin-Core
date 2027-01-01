import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart' hide RepeatMode;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:moonfin/auth/models/user.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/models/upcoming_episode_info.dart';
import 'package:moonfin/data/services/cast/cast_service.dart';
import 'package:moonfin/data/services/cast/cast_target.dart';
import 'package:moonfin/data/services/cast/native_airplay_channel.dart';
import 'package:moonfin/data/services/cast/native_cast_channel.dart';
import 'package:moonfin/data/services/cast/native_dlna_channel.dart';
import 'package:moonfin/data/services/cast/playback_selection.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/services/theme_music_service.dart';
import 'package:moonfin/data/services/upcoming_episode_service.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/platform/pip_service.dart';
import 'package:moonfin/playback/playback_lifecycle_handler.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/playback/osd_buttons.dart';
import 'package:moonfin/ui/screens/playback/player_media_row.dart';
import 'package:moonfin/ui/screens/playback/video_player_screen.dart';
import 'package:moonfin/ui/screens/playback/video_queue_panel.dart';
import 'package:moonfin/ui/screensaver/screensaver_controller.dart';
import 'package:moonfin/ui/widgets/marquee_text.dart';
import 'package:moonfin/ui/widgets/playback/next_up_overlay.dart';
import 'package:moonfin/ui/widgets/playback/skip_segment_overlay.dart';
import 'package:moonfin/ui/widgets/playback/still_watching_dialog.dart';
import 'package:moonfin/ui/widgets/video_mini_player.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin/watch_party/silo_watch_party_manager.dart';

import '../util/media_segment_fakes.dart';

class _Images extends Fake implements ImageApi {
  @override
  String getBackdropImageUrl(
    String itemId, {
    int? index,
    int? maxWidth,
    int? maxHeight,
    String? tag,
  }) => 'https://server/$itemId/backdrop?tag=$tag';

  @override
  String getChapterImageUrl(
    String itemId, {
    required int index,
    int? maxWidth,
    String? tag,
  }) => 'https://server/$itemId/chapter/$index?tag=$tag';
}

class _UserLibrary implements UserLibraryApi {
  final markedPlayed = <String>[];

  @override
  Future<void> markPlayed(String itemId) async => markedPlayed.add(itemId);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Items extends FakeItemsApi {
  @override
  Future<Map<String, dynamic>> getItem(
    String itemId, {
    String? mediaSourceId,
    String? fields,
  }) async => {'Id': itemId, 'Type': 'Series', 'Name': 'Test series'};
}

class _Upcoming extends Fake implements UpcomingEpisodeService {
  @override
  Future<UpcomingEpisodeInfo?> resolveUpcomingEpisode({
    required String seriesId,
    required Map<String, String?> providerIds,
  }) async => UpcomingEpisodeInfo(
    seasonNumber: 1,
    episodeNumber: 3,
    airDate: DateTime.now().add(const Duration(days: 2)),
  );
}

class _Client extends Fake implements MediaServerClient {
  final items = _Items();
  final userLibrary = _UserLibrary();

  @override
  ServerType get serverType => ServerType.jellyfin;

  @override
  ItemsApi get itemsApi => items;

  @override
  ImageApi get imageApi => _Images();

  @override
  UserLibraryApi get userLibraryApi => userLibrary;

  @override
  TrickplayApi? get trickplayApi => null;
}

class _Factory extends Fake implements MediaServerClientFactory {
  @override
  MediaServerClient? getClientIfExists(String id) => null;

  @override
  MediaServerClient clientForServerOrActive(String? serverId) =>
      GetIt.instance<MediaServerClient>();
}

class _Cast extends Fake implements CastService {
  final calls = <String>[];
  @override
  final activeKindNotifier = ValueNotifier<CastTargetKind?>(null);
  @override
  final castItemNotifier = ValueNotifier<AggregatedItem?>(null);
  @override
  final remoteStateNotifier = ValueNotifier<String?>(null);
  @override
  final remotePositionNotifier = ValueNotifier<int>(0);
  @override
  CastTargetKind? get activeKind => activeKindNotifier.value;

  @override
  Stream<CastTarget> discoverTargetsStreamed(AggregatedItem item) =>
      Stream.value(
        const CastTarget(
          id: 'tv',
          kind: CastTargetKind.googleCast,
          title: 'Living Room',
        ),
      );

  @override
  Future<void> playToTarget(
    CastTarget target,
    PlaybackSelection selection,
  ) async {
    selections.add(selection);
    castItemNotifier.value = selection.item;
    activeKindNotifier.value = target.kind;
    remotePositionNotifier.value = selection.startPositionTicks ?? 0;
  }

  final selections = <PlaybackSelection>[];

  @override
  Future<void> play(CastTargetKind kind) async => calls.add('play');

  @override
  Future<void> pause(CastTargetKind kind) async => calls.add('pause');

  @override
  Future<void> seek(CastTargetKind kind, {required int positionTicks}) async =>
      calls.add('seek ${positionTicks ~/ 10000000}s');
}

class _ThemeMusic extends Fake implements ThemeMusicService {
  @override
  void setExternalAudioActive(bool active) {}
}

class _Screensaver extends Fake implements ScreensaverController {
  @override
  void setPlaybackActive(bool active) {}
}

class _Lifecycle extends Fake implements PlaybackLifecycleHandler {
  @override
  Stream<void> get staleReturnStream => const Stream.empty();
}

class _InParty extends SiloWatchPartyManager {
  _InParty(super.playbackManager);

  @override
  bool get controlsPlayback => true;
}

class _Users extends Fake implements UserRepository {
  @override
  User? get currentUser => null;
}

class _Manager extends PlaybackManager {
  final selectedQueueIndices = <int>[];
  int releases = 0;
  bool heldEnd = false;

  @override
  bool get hasHeldPlaybackEnd => suppressAutoNext && heldEnd;

  @override
  void releaseAutoNextSuppression() {
    releases++;
    super.releaseAutoNextSuppression();
  }

  @override
  Future<void> playFromQueue(int index) async {
    selectedQueueIndices.add(index);
    queueService.jumpTo(index);
  }

  final transport = <String>[];
  final seeks = <Duration>[];
  final speeds = <double>[];
  int stopCalls = 0;
  int finishedStopCalls = 0;
  int nextInQueueCalls = 0;
  int finishedNextInQueueCalls = 0;
  Object? finishedNextSuccessor;
  bool blockNextAdvance = false;
  Completer<void>? nextAdvanceGate;
  bool failPause = false;

  /// Playbacks started under an unchanged queue entry.
  int replacements = 0;

  @override
  PlaybackIntent get playbackIntent {
    final intent = super.playbackIntent;
    return (
      source: intent.source + replacements,
      seek: intent.seek,
      seekTarget: intent.seekTarget,
    );
  }
  PlaybackBringupState bringup = const PlaybackBringupState.idle();
  final _ready = StreamController<PlaybackBringupState>.broadcast();
  int _readyToken = 0;
  final _ended = StreamController<void>.broadcast();

  @override
  Stream<void> get sessionEndedStream => _ended.stream;

  @override
  Stream<PlaybackBringupState> get bringupStateStream => _ready.stream;

  @override
  void beginPlaybackPreparation() {
    super.beginPlaybackPreparation();
    bringup = super.bringupState;
    _ready.add(bringup);
  }

  void reportReadyEpisodeTransition() => _ready.add(
    PlaybackBringupState(
      phase: PlaybackBringupPhase.ready,
      sessionToken: ++_readyToken,
      unattendedEpisodeTransition: true,
    ),
  );
  StreamResolutionResult? resolution;
  int? subtitleIndex;

  /// Each subtitle change, with -1 for off.
  final subtitleChanges = <int>[];
  bool _briefSubtitle = false;
  int briefSubtitleEnds = 0;

  @override
  bool canShowSubtitleWithoutRestart(int streamIndex) => true;

  @override
  bool get briefSubtitleShowing => _briefSubtitle;

  @override
  Future<void> showSubtitleBriefly(int streamIndex) async {
    _briefSubtitle = true;
  }

  @override
  Future<void> endBriefSubtitle() async {
    _briefSubtitle = false;
    briefSubtitleEnds++;
  }

  @override
  int? get subtitleStreamIndex => subtitleIndex;

  @override
  Future<void> disableSubtitles() async {
    subtitleChanges.add(-1);
    subtitleIndex = null;
  }

  @override
  Future<void> changeSubtitleTrack(
    int streamIndex, {
    bool userInitiated = true,
    bool refreshStreams = false,
  }) async {
    subtitleChanges.add(streamIndex);
    subtitleIndex = streamIndex;
  }

  @override
  PlaybackBringupState get bringupState => bringup;

  @override
  StreamResolutionResult? get currentResolution => resolution;

  // The real calls run too, since they record the viewer's pause.
  @override
  Future<void> pause() async {
    transport.add('pause');
    await super.pause();
    if (failPause) throw StateError('backend pause failed');
  }

  @override
  Future<bool> pauseForPrompt() async {
    await pause();
    return true;
  }

  @override
  Future<void> resume() async {
    transport.add('resume');
    await super.resume();
  }

  @override
  Future<void> seekTo(Duration position) async {
    seeks.add(position);
    await super.seekTo(position);
  }

  @override
  Future<void> setPlaybackSpeed(double speed) async {
    speeds.add(speed);
    state.setPlaybackSpeed(speed);
  }

  @override
  Future<void> stop({bool userInitiated = true}) async {
    stopCalls++;
  }

  @override
  Future<void> stopAsFinished() async {
    finishedStopCalls++;
  }

  @override
  Future<void> nextInQueue() async {
    nextInQueueCalls++;
    queueService.next();
  }

  @override
  Future<bool> nextInQueueAsFinished({
    Object? expectedSuccessor,
    bool unattended = false,
  }) async {
    finishedNextInQueueCalls++;
    finishedNextSuccessor = expectedSuccessor;
    if (hasTransportInterceptor) {
      return super.nextInQueueAsFinished(
        expectedSuccessor: expectedSuccessor,
        unattended: unattended,
      );
    }
    final gate = nextAdvanceGate;
    if (gate != null) await gate.future;
    if (blockNextAdvance) return false;
    notifyFinishedItemStop(queueService.currentItem);
    final advanced = queueService.next();
    if (advanced && unattended) reportReadyEpisodeTransition();
    return advanced;
  }
}

void main() {
  late _Manager manager;
  late _Client client;
  late PipService pip;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    manager = _Manager();
    GetIt.instance.registerSingleton<PlaybackManager>(manager);
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
    client = _Client();
    GetIt.instance.registerSingleton<MediaServerClient>(client);
    GetIt.instance.registerSingleton<MediaServerClientFactory>(_Factory());
    GetIt.instance.registerSingleton<CastService>(_Cast());
    GetIt.instance.registerSingleton<NativeCastChannel>(NativeCastChannel());
    GetIt.instance.registerSingleton<NativeDlnaChannel>(NativeDlnaChannel());
    GetIt.instance.registerSingleton<NativeAirPlayChannel>(
      NativeAirPlayChannel(),
    );
    pip = PipService();
    GetIt.instance.registerSingleton<PipService>(pip);
    GetIt.instance.registerSingleton<PlaybackLifecycleHandler>(_Lifecycle());
    GetIt.instance.registerSingleton<ThemeMusicService>(_ThemeMusic());
    GetIt.instance.registerSingleton<ScreensaverController>(_Screensaver());
    GetIt.instance.registerSingleton<UserRepository>(_Users());
  });

  tearDown(() async {
    manager.dispose();
    await manager._ready.close();
    await manager._ended.close();
    pip.dispose();
    await GetIt.instance.reset();
  });

  Future<void> mountPlayer(WidgetTester tester, {Locale? locale}) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: [const Locale('en'), ?locale],
        home: const VideoPlayerScreen(),
      ),
    );
    await tester.pumpAndSettle();
  }

  /// Mounts the player over a home route, so leaving it goes back there.
  Future<void> mountRoutedPlayer(WidgetTester tester) async {
    // Leaving playback resets the orientations, which waits on this channel.
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (_) async => null,
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    final router = GoRouter(
      initialLocation: '/home',
      routes: [
        GoRoute(path: '/home', builder: (_, _) => const SizedBox()),
        GoRoute(path: '/play', builder: (_, _) => const VideoPlayerScreen()),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
      ),
    );
    router.push('/play');
    await tester.pumpAndSettle();
  }

  AggregatedItem playlistEntry(
    String id, {
    String type = 'Movie',
    Map<String, dynamic> extra = const {},
  }) => AggregatedItem(
    id: id,
    serverId: 'server',
    rawData: {
      'Id': id,
      'Name': id,
      'Type': type,
      'PlaylistItemId': 'entry-$id',
      ...extra,
    },
  );

  testWidgets('the queue button opens the panel, jumps with the existing '
      'queue call and closes when the queue empties', (tester) async {
    final first = playlistEntry(
      'first',
      extra: {
        'BackdropImageTags': ['wide'],
      },
    );
    manager.queueService.setQueue([
      first,
      playlistEntry('second', type: 'Episode'),
      playlistEntry('third'),
    ]);
    manager.state.setDuration(const Duration(minutes: 20));
    manager.state.setPosition(const Duration(minutes: 2));
    manager.setChapterStarts([Duration.zero, const Duration(minutes: 5)]);
    await mountPlayer(tester);
    await tester.tap(find.byIcon(Icons.playlist_play_rounded));
    await tester.pumpAndSettle();
    expect(find.byType(VideoQueuePanel), findsOneWidget);
    final row = find.byKey(const ValueKey('queue-item-0'));
    expect(
      tester.widget<PlayerMediaRow>(row).imageUrl,
      'https://server/first/backdrop?tag=wide',
    );
    // Next is the next queued item, not the next chapter.
    await tester.tap(find.byTooltip('Next queue item'));
    await tester.pumpAndSettle();
    expect(manager.selectedQueueIndices, [1]);
    expect(manager.seeks, isEmpty);
    await tester.tap(find.byKey(const ValueKey('queue-item-2')));
    await tester.pumpAndSettle();
    expect(manager.selectedQueueIndices, [1, 2]);
    manager.queueService.clear();
    await tester.pumpAndSettle();
    expect(find.byType(VideoQueuePanel), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  AggregatedItem nextUpEpisode(String id) => AggregatedItem(
    id: id,
    serverId: 'server',
    rawData: {
      'Id': id,
      'Type': 'Episode',
      'SeriesId': 'series',
      'ParentIndexNumber': 1,
      'IndexNumber': id == 'ep2' ? 2 : 1,
      'PlaylistItemId': 'entry-$id',
    },
  );

  Future<void> reachEnd(WidgetTester tester) async {
    manager.state.setDuration(const Duration(seconds: 10));
    manager.state.setPosition(const Duration(milliseconds: 9500));
    await tester.pump();
    await tester.pump();
  }

  for (final repeat in [false, true]) {
    testWidgets('held Next Up preserves due confirmation (repeat=$repeat)', (
      tester,
    ) async {
      final prefs = GetIt.instance<UserPreferences>();
      await prefs.set(UserPreferences.nextUpBehavior, NextUpBehavior.extended);
      await prefs.set(UserPreferences.nextUpTimeout, 2000);
      await prefs.set(
        UserPreferences.stillWatchingBehavior,
        StillWatchingBehavior.short_,
      );
      final queue = manager.queueService;
      queue.setQueue([for (var i = 0; i < 5; i++) nextUpEpisode('ep$i')]);
      await mountPlayer(tester);
      for (final index in [1, 2]) {
        queue.jumpTo(index);
        manager.reportReadyEpisodeTransition();
        await tester.pump();
      }
      final current = queue.currentOccurrenceIdentity;
      await reachEnd(tester);
      expect(find.byType(NextUpOverlay), findsOneWidget);
      manager.heldEnd = true;
      if (repeat) {
        manager.toggleRepeat();
        manager.toggleRepeat();
      } else {
        queue.addToQueue(nextUpEpisode('appended'));
      }
      await tester.pump(const Duration(milliseconds: 100));
      expect(manager.hasHeldPlaybackEnd, isTrue);
      expect(manager.releases, 0);
      if (!repeat) {
        tester.widget<NextUpOverlay>(find.byType(NextUpOverlay)).onPlayNext!();
        await tester.pumpAndSettle();
      }
      final dialog = find.byType(StillWatchingDialog);
      expect(dialog, findsOneWidget);
      Navigator.of(tester.element(dialog)).pop(true);
      await tester.pumpAndSettle();
      expect(manager.finishedStopCalls, 0);
      expect(manager.releases, repeat ? 1 : 0);
      expect(manager.finishedNextInQueueCalls, repeat ? 0 : 1);
      if (repeat) {
        expect(queue.currentOccurrenceIdentity, same(current));
        expect(manager.transport, [
          'pause',
        ], reason: 'do not resume a spent source');
      }
      await tester.pumpWidget(const SizedBox());
    });
  }

  for (final repeatOne in [false, true]) {
    testWidgets('Next Up respects repeat mode, repeat one=$repeatOne', (
      tester,
    ) async {
      final prefs = GetIt.instance<UserPreferences>();
      await prefs.set(UserPreferences.nextUpBehavior, NextUpBehavior.extended);
      await prefs.set(UserPreferences.nextUpTimeout, 2000);
      manager.queueService.setQueue([nextUpEpisode('ep1'), nextUpEpisode('ep2')]);
      manager.toggleRepeat();
      if (repeatOne) manager.toggleRepeat();
      await mountPlayer(tester);
      await reachEnd(tester);
      final visible = find.byType(NextUpOverlay).evaluate().isNotEmpty;
      final held = manager.suppressAutoNext;
      await tester.pumpWidget(const SizedBox());
      expect(visible, !repeatOne);
      expect(held, !repeatOne);
    });
  }

  testWidgets('Next Up timeout advances Repeat All with autoplay disabled', (tester) async {
    final prefs = GetIt.instance<UserPreferences>();
    await prefs.set(UserPreferences.nextUpBehavior, NextUpBehavior.extended);
    await prefs.set(UserPreferences.nextUpTimeout, 2000);
    await prefs.set(UserPreferences.autoplayNextEpisode, false);
    manager.queueService.setQueue([nextUpEpisode('ep1'), nextUpEpisode('ep2')]);
    manager.toggleRepeat();
    await mountRoutedPlayer(tester);
    await reachEnd(tester);
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(manager.queueService.currentIndex, 1);
    expect(manager.finishedNextInQueueCalls, 1);
    expect(manager.finishedStopCalls, 0);
    await tester.pumpWidget(const SizedBox());
  });

  for (final repeatAll in [true, false]) {
    for (final timeout in [true, false]) {
      testWidgets('air date closes or releases EOF: repeat all=$repeatAll, timeout=$timeout', (tester) async {
        final prefs = GetIt.instance<UserPreferences>();
        await prefs.set(UserPreferences.showNextAirDate, true);
        await prefs.set(UserPreferences.nextUpBehavior, NextUpBehavior.extended);
        await prefs.set(UserPreferences.nextUpTimeout, 2000);
        await prefs.set(UserPreferences.autoplayNextEpisode, false);
        GetIt.instance.registerSingleton<UpcomingEpisodeService>(_Upcoming());
        final queue = manager.queueService;
        queue.setQueue([nextUpEpisode('ep1'), nextUpEpisode('ep2')], startIndex: 1);
        if (repeatAll) manager.toggleRepeat();
        await mountRoutedPlayer(tester);
        await reachEnd(tester);
        final card = tester.widget<NextUpOverlay>(find.byType(NextUpOverlay));
        expect(card.onPlayNext, isNull);
        expect(manager.suppressAutoNext, isTrue);
        final releases = manager.releases;
        if (timeout) {
          await tester.pump(const Duration(seconds: 3));
        } else {
          card.onDismiss();
        }
        await tester.pumpAndSettle();
        expect(manager.releases, repeatAll ? releases + 1 : releases);
        expect(manager.finishedStopCalls, repeatAll ? 0 : 1);
        expect(find.byType(VideoPlayerScreen), repeatAll ? findsOneWidget : findsNothing);
        await tester.pumpWidget(const SizedBox());
      });
    }
  }

  for (final action in [
    'dismiss',
    'continue',
    'stop',
    'before EOF',
    'enqueue',
    'enqueue stop',
  ]) {
    testWidgets('due Repeat All air date: $action', (tester) async {
      final prefs = GetIt.instance<UserPreferences>();
      await prefs.set(UserPreferences.showNextAirDate, true);
      await prefs.set(UserPreferences.nextUpBehavior, NextUpBehavior.extended);
      await prefs.set(UserPreferences.nextUpTimeout, 2000);
      await prefs.set(UserPreferences.autoplayNextEpisode, false);
      await prefs.set(
        UserPreferences.stillWatchingBehavior,
        StillWatchingBehavior.short_,
      );
      GetIt.instance.registerSingleton<UpcomingEpisodeService>(_Upcoming());
      final queue = manager.queueService;
      queue.setQueue([for (var i = 0; i < 3; i++) nextUpEpisode('ep$i')]);
      manager.toggleRepeat();
      await mountRoutedPlayer(tester);
      for (final index in [1, 2]) {
        queue.jumpTo(index);
        manager.reportReadyEpisodeTransition();
        await tester.pump();
      }
      await reachEnd(tester);
      final card = tester.widget<NextUpOverlay>(find.byType(NextUpOverlay));
      expect(card.onPlayNext, isNull);
      manager.heldEnd = action != 'before EOF';
      final releases = manager.releases;
      final enqueue = action.startsWith('enqueue');
      final stop = action == 'stop' || action == 'enqueue stop';
      final entry = queue.currentOccurrenceIdentity;
      if (enqueue) {
        queue.addItems([nextUpEpisode('ep3')]);
        await tester.pump();
      }
      if (action == 'dismiss') {
        card.onDismiss();
        expect(find.byType(StillWatchingDialog), findsNothing);
      } else {
        await tester.pump(const Duration(seconds: 3));
        await tester.pumpAndSettle();
        final dialog = find.byType(StillWatchingDialog);
        expect(dialog, findsOneWidget);
        expect(manager.suppressAutoNext, isTrue);
        expect(manager.releases, releases);
        if (enqueue) {
          queue.addItems([nextUpEpisode('ep4')]);
          await tester.pump();
          expect(dialog, findsOneWidget);
          expect(queue.currentOccurrenceIdentity, same(entry));
          expect(manager.releases, releases);
          expect(manager.finishedNextInQueueCalls, 0);
          expect(client.userLibrary.markedPlayed, isEmpty);
        }
        Navigator.of(tester.element(dialog)).pop(!stop);
        await tester.pumpAndSettle();
      }
      expect(manager.releases, stop ? releases : releases + 1);
      expect(manager.finishedStopCalls, stop ? 1 : 0);
      expect(manager.finishedNextInQueueCalls, 0);
      expect(manager.transport.contains('resume'), action == 'before EOF');
      await tester.pumpWidget(const SizedBox());
    });
  }

  for (final seek in ['left', 'right', 'swipe']) {
    testWidgets('seeking from Next Up discards its completion hold ($seek)', (tester) async {
      final prefs = GetIt.instance<UserPreferences>();
      await prefs.set(UserPreferences.nextUpBehavior, NextUpBehavior.extended);
      await prefs.set(UserPreferences.nextUpTimeout, 10000);
      manager.queueService.setQueue([nextUpEpisode('ep1'), nextUpEpisode('ep2')]);
      await mountPlayer(tester);
      await reachEnd(tester);
      final card = tester.widget<NextUpOverlay>(find.byType(NextUpOverlay));
      expect(manager.suppressAutoNext, isTrue);
      final releases = manager.releases;
      switch (seek) {
        case 'left':
          await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
        case 'right':
          await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
        case 'swipe':
          await tester.dragFrom(const Offset(500, 300), const Offset(-200, 0));
      }
      await tester.pump();
      expect(manager.releases, releases);
      expect(manager.suppressAutoNext, isFalse);
      expect(manager.seeks, hasLength(1));
      card.onTimeout!();
      await tester.pump(const Duration(seconds: 2));
      expect(manager.queueService.currentIndex, 0);
      expect(manager.finishedNextInQueueCalls, 0);
      expect(manager.finishedStopCalls, 0);
      await tester.pumpWidget(const SizedBox());
    });
  }

  for (final changeAfterCallback in [false, true]) {
    testWidgets('a Next Up countdown cannot act after repeat one is chosen '
        'change after callback=$changeAfterCallback', (tester) async {
      final prefs = GetIt.instance<UserPreferences>();
      await prefs.set(UserPreferences.nextUpBehavior, NextUpBehavior.extended);
      await prefs.set(UserPreferences.nextUpTimeout, 2000);
      await prefs.set(UserPreferences.autoplayNextEpisode, true);
      manager.queueService.setQueue([nextUpEpisode('ep1'), nextUpEpisode('ep2')]);
      manager.toggleRepeat();
      await mountPlayer(tester);
      await reachEnd(tester);
      final old = tester.widget<NextUpOverlay>(find.byType(NextUpOverlay));
      if (!changeAfterCallback) manager.toggleRepeat();
      old.onTimeout!();
      if (changeAfterCallback) manager.toggleRepeat();
      await tester.pump();
      await tester.pump(const Duration(seconds: 3));
      final calls = manager.finishedNextInQueueCalls;
      await tester.pumpWidget(const SizedBox());
      expect(calls, 0);
      expect(manager.queueService.currentIndex, 0);
    });
  }

  for (final held in [false, true]) {
    testWidgets('coordinator owns intercepted Next Up (held: $held)', (
      tester,
    ) async {
      final prefs = GetIt.instance<UserPreferences>();
      await prefs.set(UserPreferences.nextUpBehavior, NextUpBehavior.extended);
      final queue = manager.queueService;
      queue.setQueue([nextUpEpisode('ep1'), nextUpEpisode('ep2')]);
      await mountRoutedPlayer(tester);
      await reachEnd(tester);
      manager.heldEnd = held;
      final requests = <TransportAction>[];
      manager.setTransportInterceptor((action, {position}) async {
        requests.add(action);
        return true;
      });
      tester.widget<NextUpOverlay>(find.byType(NextUpOverlay)).onPlayNext!();
      await tester.pumpAndSettle();
      expect(requests, [TransportAction.nextAsFinished]);
      expect(manager.finishedStopCalls, 0);
      expect(manager.stopCalls, 0);
      expect(find.byType(VideoPlayerScreen), findsOneWidget);
      expect(manager.suppressAutoNext, isTrue);
      expect(queue.currentIndex, 0);
      expect(client.userLibrary.markedPlayed, isEmpty);
      manager.state.setPosition(const Duration(milliseconds: 9700));
      await tester.pump();
      expect(find.byType(NextUpOverlay), findsNothing);
      // The group, not the card, eventually supplies the next item.
      queue.jumpTo(1);
      await tester.pump();
      expect(manager.suppressAutoNext, isFalse);
      expect(queue.currentIndex, 1);
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('locally rejected Next Up still retires the preview', (
    tester,
  ) async {
    final prefs = GetIt.instance<UserPreferences>();
    await prefs.set(UserPreferences.nextUpBehavior, NextUpBehavior.extended);
    final queue = manager.queueService;
    queue.setQueue([nextUpEpisode('ep1'), nextUpEpisode('ep2')]);
    await mountRoutedPlayer(tester);
    await reachEnd(tester);
    manager.setTransportInterceptor((action, {position}) async {
      queue.insertNext(nextUpEpisode('inserted'));
      return false;
    });
    tester.widget<NextUpOverlay>(find.byType(NextUpOverlay)).onPlayNext!();
    await tester.pumpAndSettle();
    expect(manager.suppressAutoNext, isFalse);
    expect(manager.stopCalls, 0);
    expect(manager.finishedStopCalls, 0);
    expect(queue.currentIndex, 0);
    await tester.pumpWidget(const SizedBox());
  });

  for (final (autoplay, repeatAll) in [
    (true, false),
    (false, true),
    (false, false),
  ]) {
    testWidgets(
      'restoring order at held EOF follows autoplay=$autoplay and repeatAll=$repeatAll',
      (tester) async {
        final prefs = GetIt.instance<UserPreferences>();
        await prefs.set(
          UserPreferences.nextUpBehavior,
          NextUpBehavior.extended,
        );
        await prefs.set(UserPreferences.autoplayNextEpisode, autoplay);
        final queue = manager.queueService;
        final first = nextUpEpisode('ep1');
        final last = nextUpEpisode('ep3');
        queue.setQueue([first, nextUpEpisode('ep2'), last], startIndex: 1);
        manager.toggleShuffle();
        // Fix the shuffled order at 2, 1, 3 regardless of the random seed.
        if (queue.peekNext != first) queue.reorder(2, 1);
        if (repeatAll) manager.toggleRepeat();
        await mountRoutedPlayer(tester);
        await tester.tap(find.byIcon(Icons.playlist_play_rounded));
        await tester.pumpAndSettle();
        await reachEnd(tester);
        final card = tester.widget<NextUpOverlay>(find.byType(NextUpOverlay));
        expect(card.nextItem, same(first));
        manager.heldEnd = true;
        await tester.tap(find.byKey(const ValueKey('queue-shuffle')));
        await tester.pumpAndSettle();
        card.onTimeout!();
        await tester.pump();

        expect(queue.peekNext, same(last));
        expect(manager.finishedNextInQueueCalls, 0);
        final advance = autoplay || repeatAll;
        expect(manager.releases, advance ? 1 : 0);
        expect(manager.finishedStopCalls, advance ? 0 : 1);
        expect(
          find.byType(VideoPlayerScreen),
          advance ? findsOneWidget : findsNothing,
        );
        await tester.pumpWidget(const SizedBox());
      },
    );
  }

  for (final proceed in [true, false]) {
    testWidgets(
      'a new successor at held EOF waits for Still Watching (continue=$proceed)',
      (tester) async {
        final prefs = GetIt.instance<UserPreferences>();
        await prefs.set(
          UserPreferences.nextUpBehavior,
          NextUpBehavior.extended,
        );
        await prefs.set(UserPreferences.autoplayNextEpisode, true);
        await prefs.set(
          UserPreferences.stillWatchingBehavior,
          StillWatchingBehavior.short_,
        );
        final queue = manager.queueService;
        queue.setQueue([for (var i = 0; i < 4; i++) nextUpEpisode('ep$i')]);
        await mountRoutedPlayer(tester);
        for (final index in [1, 2]) {
          queue.jumpTo(index);
          manager.reportReadyEpisodeTransition();
          await tester.pump();
        }
        await reachEnd(tester);
        expect(find.byType(NextUpOverlay), findsOneWidget);
        manager.heldEnd = true;
        queue.insertNext(nextUpEpisode('inserted'));
        await tester.pumpAndSettle();
        final dialog = find.byType(StillWatchingDialog);
        expect(dialog, findsOneWidget);
        expect(manager.releases, 0);
        expect(manager.finishedStopCalls, 0);
        Navigator.of(tester.element(dialog)).pop(proceed);
        await tester.pumpAndSettle();
        expect(manager.releases, proceed ? 1 : 0);
        expect(manager.finishedStopCalls, proceed ? 0 : 1);
        expect(manager.finishedNextInQueueCalls, 0);
        expect(manager.transport, ['pause']);
        await tester.pumpWidget(const SizedBox());
      },
    );
  }

  for (final when in [
    'before stop',
    'same entry',
    'session ended',
    'before pop',
    'no replacement',
  ]) {
    testWidgets('held preview cleanup and Play Now ($when)', (tester) async {
      final prefs = GetIt.instance<UserPreferences>();
      await prefs.set(UserPreferences.nextUpBehavior, NextUpBehavior.extended);
      final queue = manager.queueService;
      // Shuffle moves the final occurrence to the front. Restoring the
      // original order always removes its successor, regardless of the seed.
      queue.setQueue([
        nextUpEpisode('ep1'),
        nextUpEpisode('ep2'),
      ], startIndex: 1);
      manager.toggleShuffle();
      await mountRoutedPlayer(tester);
      await reachEnd(tester);
      manager.heldEnd = true;
      final gate = Completer<void>();
      var restoring = false;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'SystemChrome.setPreferredOrientations' &&
              (call.arguments as List).isEmpty) {
            restoring = true;
            await gate.future;
          }
          return null;
        },
      );
      if (when == 'session ended') {
        manager._ended.add(null);
      } else {
        expect(manager.tryToggleQueueShuffle(), isTrue);
      }
      await tester.pump();
      expect(restoring, isTrue);
      void replace() {
        manager.replacements++;
        queue.setQueue([nextUpEpisode('new')]);
      }
      if (when == 'before stop' || when == 'session ended') replace();
      if (when == 'same entry') manager.replacements++;
      gate.complete();
      await tester.idle();
      if (when == 'before pop') replace();
      await tester.pumpAndSettle();
      expect(manager.stopCalls, 0);
      final stopped = when == 'before pop' || when == 'no replacement';
      expect(manager.finishedStopCalls, stopped ? 1 : 0);
      if (when == 'no replacement') {
        expect(find.byType(VideoPlayerScreen), findsNothing);
      } else {
        expect(find.byType(VideoPlayerScreen), findsOneWidget);
        expect(
          (queue.currentItem as AggregatedItem).id,
          when == 'same entry' ? 'ep2' : 'new',
        );
      }
      await tester.pumpWidget(const SizedBox());
    });
  }

  group('Next Up during remote replacement', () {
    setUp(() {
      PlatformDetection.setTvMode(true);
      PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    });
    tearDown(() {
      PlatformDetection.setTvMode(false);
      PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
    });

    for (final airDate in [false, true]) {
      testWidgets(
        'a rebuilt card cannot close the new source (air date=$airDate)',
        (tester) async {
          final prefs = GetIt.instance<UserPreferences>();
          await prefs.set(
            UserPreferences.nextUpBehavior,
            NextUpBehavior.extended,
          );
          if (airDate) {
            await prefs.set(UserPreferences.autoplayNextEpisode, false);
            await prefs.set(UserPreferences.showNextAirDate, true);
            GetIt.instance.registerSingleton<UpcomingEpisodeService>(
              _Upcoming(),
            );
          }
          manager.queueService.setQueue([
            nextUpEpisode('ep1'),
            nextUpEpisode('ep2'),
          ], startIndex: airDate ? 1 : 0);
          await mountRoutedPlayer(tester);
          await reachEnd(tester);
          final card = find.byType(NextUpOverlay);
          expect(card, findsOneWidget);

          // Play Now announces the new source before replacing the old queue.
          manager.replacements++;
          manager._ready.add(
            const PlaybackBringupState(
              phase: PlaybackBringupPhase.stoppingPrevious,
            ),
          );
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 30));
          await tester.tap(
            find.descendant(
              of: card,
              matching: find.byIcon(Icons.close_rounded),
            ),
          );
          // The replacement spinner runs until the backend finishes stopping.
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 300));
          expect(manager.finishedStopCalls, 0);
          expect(client.userLibrary.markedPlayed, isEmpty);
          expect(find.byType(VideoPlayerScreen), findsOneWidget);
          await tester.pumpWidget(const SizedBox());
        },
      );
    }
  });

  testWidgets('a stale Next Up callback cannot act before the cursor event', (
    tester,
  ) async {
    final prefs = GetIt.instance<UserPreferences>();
    await prefs.set(UserPreferences.nextUpBehavior, NextUpBehavior.extended);
    await prefs.set(UserPreferences.nextUpTimeout, 2000);
    final duplicate = nextUpEpisode('ep1');
    manager.queueService.setQueue([
      duplicate,
      nextUpEpisode('ep2'),
      duplicate,
      nextUpEpisode('ep3'),
    ]);
    await mountPlayer(tester);
    await reachEnd(tester);
    final preview = tester.widget<NextUpOverlay>(find.byType(NextUpOverlay));
    manager.queueService.jumpTo(2);
    preview.onPlayNext!();
    // A queue notification by itself can later retire the preview. The
    // callback must refuse synchronously, before that event reaches the UI.
    preview.onDismiss();
    final stillHeld = manager.suppressAutoNext;
    await tester.pump();
    await tester.pumpWidget(const SizedBox());
    expect(stillHeld, isTrue);
    expect(manager.finishedNextInQueueCalls, 0);
    expect(manager.queueService.currentIndex, 2);
  });

  for (final edit in ['insert', 'reorder', 'remove', 'remove only successor']) {
    testWidgets(
      'Next Up rejects a stale successor before notification ($edit)',
      (tester) async {
        final prefs = GetIt.instance<UserPreferences>();
        await prefs.set(
          UserPreferences.nextUpBehavior,
          NextUpBehavior.extended,
        );
        await prefs.set(UserPreferences.nextUpTimeout, 2000);
        await prefs.set(
          UserPreferences.stillWatchingBehavior,
          StillWatchingBehavior.short_,
        );
        final queue = manager.queueService;
        queue.setQueue([
          nextUpEpisode('ep0'),
          nextUpEpisode('ep1'),
          nextUpEpisode('ep2'),
          nextUpEpisode('ep3'),
          if (edit != 'remove only successor') nextUpEpisode('ep4'),
        ]);
        await mountPlayer(tester);
        for (final index in [1, 2]) {
          queue.jumpTo(index);
          manager.reportReadyEpisodeTransition();
          await tester.pump();
        }
        await reachEnd(tester);
        final card = tester.widget<NextUpOverlay>(find.byType(NextUpOverlay));
        final current = queue.currentOccurrenceIdentity;
        final pauses = manager.transport
            .where((event) => event == 'pause')
            .length;
        final releases = manager.releases;
        switch (edit) {
          case 'insert':
            queue.insertNext(nextUpEpisode('inserted'));
          case 'reorder':
            queue.reorder(4, 3);
          default:
            queue.removeAt(3);
        }
        card.onPlayNext!();
        card.onDismiss();
        expect(
          manager.transport.where((event) => event == 'pause'),
          hasLength(pauses),
        );
        expect(manager.releases, releases);
        expect(manager.suppressAutoNext, isTrue);
        expect(manager.finishedStopCalls, 0);
        // Draw synchronously: pumping would first deliver the queue event,
        // which may legitimately retire the card independently of its callback.
        tester.binding.drawFrame();
        expect(find.byType(NextUpOverlay), findsOneWidget);
        await tester.pumpAndSettle();
        expect(find.byType(StillWatchingDialog), findsNothing);
        expect(manager.finishedStopCalls, 0);
        expect(client.userLibrary.markedPlayed, isEmpty);
        expect(manager.finishedNextInQueueCalls, 0);
        expect(queue.currentOccurrenceIdentity, same(current));
        await tester.pumpWidget(const SizedBox());
      },
    );
  }

  for (final scenario in [
    'stale Continue',
    'stale Stop',
    'append',
    'failed pause',
  ]) {
    testWidgets(
      'Next Up honors only the current confirmation and its pause ($scenario)',
      (tester) async {
        final prefs = GetIt.instance<UserPreferences>();
        await prefs.set(
          UserPreferences.nextUpBehavior,
          NextUpBehavior.extended,
        );
        await prefs.set(UserPreferences.nextUpTimeout, 2000);
        await prefs.set(
          UserPreferences.stillWatchingBehavior,
          StillWatchingBehavior.short_,
        );
        final queue = manager.queueService;
        queue.setQueue([for (var i = 0; i < 5; i++) nextUpEpisode('ep$i')]);
        await mountPlayer(tester);
        for (final index in [1, 2]) {
          queue.jumpTo(index);
          manager.reportReadyEpisodeTransition();
          await tester.pump();
        }
        await reachEnd(tester);
        manager.failPause = scenario == 'failed pause';
        tester.widget<NextUpOverlay>(find.byType(NextUpOverlay)).onPlayNext!();
        await tester.pumpAndSettle();
        final dialog = find.byType(StillWatchingDialog);
        expect(dialog, findsOneWidget);
        final current = queue.currentOccurrenceIdentity;
        final successor = queue.occurrenceIdentityAt(queue.currentIndex + 1);
        if (scenario == 'append') {
          queue.addToQueue(nextUpEpisode('appended'));
          await tester.pump();
        } else if (!manager.failPause) {
          queue.insertNext(nextUpEpisode('inserted'));
        }
        Navigator.of(tester.element(dialog)).pop(scenario != 'stale Stop');
        await tester.pumpAndSettle();
        if (scenario == 'append') {
          expect(manager.finishedNextInQueueCalls, 1);
          expect(queue.currentOccurrenceIdentity, same(successor));
          await tester.pumpWidget(const SizedBox());
          return;
        }
        if (scenario == 'failed pause') {
          expect(tester.takeException(), isNull);
          expect(manager.suppressAutoNext, isFalse);
          expect(manager.finishedNextInQueueCalls, 0);
          expect(queue.currentOccurrenceIdentity, same(current));
          await tester.pumpWidget(const SizedBox());
          return;
        }
        expect(manager.transport, ['pause', 'resume']);
        expect(manager.finishedNextInQueueCalls, 0);
        expect(manager.finishedStopCalls, 0);
        expect(manager.stopCalls, 0);
        expect(client.userLibrary.markedPlayed, isEmpty);
        expect(queue.currentOccurrenceIdentity, same(current));
        await tester.pumpWidget(const SizedBox());
      },
    );
  }

  testWidgets('Next Up without a modal cannot resume a viewer pause', (
    tester,
  ) async {
    final prefs = GetIt.instance<UserPreferences>();
    await prefs.set(UserPreferences.nextUpBehavior, NextUpBehavior.extended);
    await prefs.set(UserPreferences.nextUpTimeout, 2000);
    final queue = manager.queueService;
    queue.setQueue([nextUpEpisode('ep1'), nextUpEpisode('ep2')]);
    await mountPlayer(tester);
    await reachEnd(tester);
    manager.nextAdvanceGate = Completer<void>();
    manager.blockNextAdvance = true;
    tester.widget<NextUpOverlay>(find.byType(NextUpOverlay)).onPlayNext!();
    await tester.pump();
    expect(manager.finishedNextInQueueCalls, 1);
    await manager.pause();
    manager.nextAdvanceGate!.complete();
    await tester.pumpAndSettle();
    expect(manager.transport, ['pause']);
    expect(manager.viewerPaused, isTrue);
    expect(queue.currentIndex, 0);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('dismissing Next Up releases its completion hold immediately', (
    tester,
  ) async {
    final prefs = GetIt.instance<UserPreferences>();
    await prefs.set(UserPreferences.nextUpBehavior, NextUpBehavior.extended);
    await prefs.set(UserPreferences.nextUpTimeout, 2000);
    manager.queueService.setQueue([nextUpEpisode('ep1'), nextUpEpisode('ep2')]);
    await mountPlayer(tester);
    await reachEnd(tester);
    final preview = tester.widget<NextUpOverlay>(find.byType(NextUpOverlay));
    final releases = manager.releases;
    expect(manager.suppressAutoNext, isTrue);
    preview.onDismiss();
    expect(manager.releases, releases + 1);
    expect(manager.suppressAutoNext, isFalse);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('minimizing releases the Next Up completion hold', (
    tester,
  ) async {
    final prefs = GetIt.instance<UserPreferences>();
    await prefs.set(UserPreferences.nextUpBehavior, NextUpBehavior.extended);
    await prefs.set(UserPreferences.nextUpTimeout, 2000);
    manager.queueService.setQueue([nextUpEpisode('ep1'), nextUpEpisode('ep2')]);
    manager.bringup = const PlaybackBringupState(
      phase: PlaybackBringupPhase.ready,
    );
    await mountRoutedPlayer(tester);
    final minimize = tester.widget<IconButton>(
      find.byWidgetPredicate(
        (widget) => widget is IconButton && widget.tooltip == 'Minimize player',
      ),
    );
    await reachEnd(tester);
    expect(manager.suppressAutoNext, isTrue);
    final releases = manager.releases;
    minimize.onPressed!();
    await tester.pumpAndSettle();
    expect(manager.releases, releases + 1);
    expect(manager.suppressAutoNext, isFalse);
    VideoMiniPlayerController.instance.clear();
    await tester.pumpWidget(const SizedBox());
  }, variant: TargetPlatformVariant.only(TargetPlatform.windows));

  for (final resetWhileNotificationPending in [false, true]) {
    testWidgets(
      'Still Watching counts occurrences (mode reset=$resetWhileNotificationPending)',
      (tester) async {
        final prefs = GetIt.instance<UserPreferences>();
        await prefs.set(
          UserPreferences.nextUpBehavior,
          NextUpBehavior.extended,
        );
        await prefs.set(UserPreferences.nextUpTimeout, 2000);
        await prefs.set(
          UserPreferences.stillWatchingBehavior,
          StillWatchingBehavior.short_,
        );
        manager.queueService.setQueue([
          nextUpEpisode('ep1'),
          nextUpEpisode('ep2'),
          nextUpEpisode('ep3'),
          nextUpEpisode('ep4'),
        ]);
        await mountPlayer(tester);
        if (resetWhileNotificationPending) {
          await tester.tap(find.byIcon(Icons.playlist_play_rounded));
          await tester.pumpAndSettle();
          final panel = tester.widget<VideoQueuePanel>(
            find.byType(VideoQueuePanel),
          );
          manager.queueService.jumpTo(1);
          expect(panel.onRepeat!(), isTrue);
          await tester.pump();
          Navigator.of(tester.element(find.byType(VideoQueuePanel))).pop();
          await tester.pumpAndSettle();
          expect(find.byType(VideoQueuePanel), findsNothing);
          manager.queueService.jumpTo(0);
          await tester.pump();
          // One real transition since the mode press is still below the threshold.
        } else {
          manager.toggleShuffle();
          await tester.pump();
          manager.toggleShuffle();
          await tester.pump();
        }
        await reachEnd(tester);
        final successor = manager.queueService.occurrenceIdentityAt(1);
        tester.widget<NextUpOverlay>(find.byType(NextUpOverlay)).onTimeout!();
        await tester.pumpAndSettle();
        expect(manager.finishedNextSuccessor, same(successor));
        expect(find.byType(StillWatchingDialog), findsNothing);
        expect(manager.queueService.currentIndex, 1);
        if (resetWhileNotificationPending) {
          await tester.pumpWidget(const SizedBox());
          return;
        }

        manager.queueService.jumpTo(2);
        manager.reportReadyEpisodeTransition();
        manager.state.setPosition(const Duration(seconds: 1));
        await tester.pump();
        await reachEnd(tester);
        tester.widget<NextUpOverlay>(find.byType(NextUpOverlay)).onPlayNext!();
        await tester.pumpAndSettle();
        expect(find.byType(StillWatchingDialog), findsOneWidget);
        await tester.pumpWidget(const SizedBox());
      },
    );
  }

  for (final advance in [false, true]) {
    testWidgets(
      'brief rewind subtitles retire at the right position (advance=$advance)',
      (tester) async {
        final prefs = GetIt.instance<UserPreferences>();
        await prefs.set(UserPreferences.rewindSubtitles, true);
        manager.queueService.setQueue([
          nextUpEpisode('ep1'),
          nextUpEpisode('ep2'),
        ]);
        manager.resolution = StreamResolutionResult(
          streamUrl: 'https://server.test/stream',
          mediaSourceId: 'source',
          playMethod: StreamPlayMethod.directPlay,
          mediaStreams: const [
            {'Type': 'Subtitle', 'Index': 3, 'Language': 'eng'},
          ],
        );
        await mountPlayer(tester);
        manager.state.setDuration(const Duration(minutes: 30));
        manager.state.setPosition(const Duration(seconds: 60));
        await tester.pump();
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
        await tester.pump();
        expect(manager.briefSubtitleShowing, isTrue);
        manager.state.setPosition(const Duration(seconds: 50));
        await tester.pump();
        if (advance) {
          manager.queueService.jumpTo(1);
        } else {
          manager.toggleRepeat();
          manager.toggleShuffle();
        }
        await tester.pump();
        manager.state.setPosition(const Duration(seconds: 60));
        await tester.pump();
        expect(manager.briefSubtitleEnds, advance ? 0 : 1);
        await tester.pumpWidget(const SizedBox());
      },
    );
  }

  testWidgets('a mode change with the same successor invalidates old actions', (
    tester,
  ) async {
    final prefs = GetIt.instance<UserPreferences>();
    await prefs.set(UserPreferences.nextUpBehavior, NextUpBehavior.extended);
    await prefs.set(UserPreferences.nextUpTimeout, 2000);
    manager.queueService.setQueue([
      nextUpEpisode('ep1'),
      nextUpEpisode('ep2'),
      nextUpEpisode('ep3'),
    ]);
    await mountPlayer(tester);
    await reachEnd(tester);
    final before = tester.widget<NextUpOverlay>(find.byType(NextUpOverlay));
    manager.toggleRepeat();
    await tester.pump();
    expect(find.byType(NextUpOverlay), findsNothing);
    manager.state.setPosition(const Duration(milliseconds: 9600));
    await tester.pump();
    final after = tester.widget<NextUpOverlay>(find.byType(NextUpOverlay));
    expect(after.key, isNot(before.key));
    before.onPlayNext!();
    await tester.pump();
    final calls = manager.finishedNextInQueueCalls;
    await tester.pumpWidget(const SizedBox());
    expect(calls, 0);
  });

  // A mode change can retire a preview. Release only when its successor is
  // still valid; otherwise discard the hold and don't present a replacement.
  for (final control in ['queue-shuffle', 'queue-repeat']) {
    testWidgets('changing a queue mode during a held Next Up preview '
        'releases it, control=$control', (tester) async {
      final prefs = GetIt.instance<UserPreferences>();
      await prefs.set(UserPreferences.nextUpBehavior, NextUpBehavior.extended);
      await prefs.set(UserPreferences.nextUpTimeout, 2000);
      manager.queueService.setQueue([
        nextUpEpisode('ep1'),
        nextUpEpisode('ep2'),
        nextUpEpisode('ep3'),
      ]);
      await mountPlayer(tester);
      await reachEnd(tester);
      expect(find.byType(NextUpOverlay), findsOneWidget);
      expect(manager.suppressAutoNext, isTrue);
      final before = manager.releases;
      final queue = manager.queueService;
      final shown = queue.occurrenceIdentityAt(queue.currentIndex + 1);
      if (control == 'queue-shuffle') {
        manager.tryToggleQueueShuffle();
      } else {
        manager.tryToggleQueueRepeat();
        manager.tryToggleQueueRepeat();
      }
      await tester.pump();
      final obsolete =
          queue.repeatMode == RepeatMode.repeatOne ||
          !identical(shown, queue.occurrenceIdentityAt(queue.currentIndex + 1));
      expect(manager.releases, obsolete ? before : greaterThan(before));
      expect(manager.suppressAutoNext, isFalse);
      expect(manager.finishedNextInQueueCalls, 0);
      // Position updates cannot immediately re-present an obsolete preview.
      manager.state.setPosition(const Duration(milliseconds: 9550));
      await tester.pump();
      manager.state.setPosition(const Duration(milliseconds: 9600));
      await tester.pump();
      expect(
        find.byType(NextUpOverlay),
        obsolete ? findsNothing : findsOneWidget,
      );
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('the queue panel changes shuffle and repeat through the manager',
      (tester) async {
    manager.queueService.setQueue([
      playlistEntry('a'),
      playlistEntry('b'),
      playlistEntry('c'),
    ]);
    await mountPlayer(tester);
    await tester.tap(find.byIcon(Icons.playlist_play_rounded));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('queue-shuffle')));
    await tester.pumpAndSettle();
    expect(manager.queueService.isShuffled, isTrue);
    expect(manager.state.isShuffled, isTrue);
    await tester.tap(find.byKey(const ValueKey('queue-repeat')));
    await tester.pumpAndSettle();
    expect(manager.queueService.repeatMode, RepeatMode.repeatAll);
    await tester.tap(find.byKey(const ValueKey('queue-shuffle')));
    await tester.pumpAndSettle();
    expect(manager.queueService.isShuffled, isFalse);
    expect(manager.queueService.currentIndex, 0);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('the queue panel cannot change modes while playback is starting',
      (tester) async {
    manager.queueService.setQueue([playlistEntry('a'), playlistEntry('b')]);
    await mountPlayer(tester);
    await tester.tap(find.byIcon(Icons.playlist_play_rounded));
    await tester.pumpAndSettle();
    manager.bringup = const PlaybackBringupState(
      phase: PlaybackBringupPhase.opening,
    );
    await tester.tap(find.byKey(const ValueKey('queue-repeat')));
    await tester.pumpAndSettle();
    expect(manager.queueService.repeatMode, RepeatMode.none);
    await tester.pumpWidget(const SizedBox());
  });
  testWidgets('the queue button shows for a playlist and follows its switch', (
    tester,
  ) async {
    final prefs = GetIt.instance<UserPreferences>();
    const movie = AggregatedItem(
      id: 'movie',
      serverId: 'server',
      rawData: {'Id': 'movie', 'Type': 'Movie'},
    );
    manager.queueService.setQueue([movie]);
    await mountPlayer(tester);
    expect(find.byIcon(Icons.playlist_play_rounded), findsNothing);
    manager.queueService.setQueue([playlistEntry('movie')]);
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.playlist_play_rounded));
    await tester.pumpAndSettle();
    expect(find.byType(VideoQueuePanel), findsOneWidget);
    await prefs.set(osdButtonLayout.hiddenPreference, 'queue');
    await tester.pumpAndSettle();
    expect(find.byType(VideoQueuePanel), findsNothing);
    expect(find.byIcon(Icons.playlist_play_rounded), findsNothing);
    expect(manager.stopCalls, 0);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a queue emptied while the panel opens leaves no panel', (
    tester,
  ) async {
    manager.queueService.setQueue([playlistEntry('a')]);
    await mountPlayer(tester);
    await tester.tap(find.byIcon(Icons.playlist_play_rounded));
    manager.queueService.clear();
    await tester.pumpAndSettle();
    expect(find.byType(VideoQueuePanel), findsNothing);
    expect(manager.stopCalls, 0);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets(
    'closing the player while the panel opens leaves nothing behind',
    (tester) async {
      manager.queueService.setQueue([playlistEntry('a')]);
      final visible = ValueNotifier(true);
      addTearDown(visible.dispose);
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: const [Locale('en')],
          home: ValueListenableBuilder<bool>(
            valueListenable: visible,
            builder: (_, show, _) =>
                show ? const VideoPlayerScreen() : const SizedBox(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.playlist_play_rounded));
      visible.value = false;
      await tester.pumpAndSettle();
      expect(find.byType(VideoQueuePanel), findsNothing);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    },
  );

  testWidgets('the panel fits a narrow phone and Back closes only the panel', (
    tester,
  ) async {
    await GetIt.instance<UserPreferences>().set(
      UserPreferences.playerTransportPosition,
      PlayerTransportPosition.docked,
    );
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    manager.queueService.setQueue([playlistEntry('movie')]);
    await mountPlayer(tester);
    await tester.tap(find.byIcon(Icons.playlist_play_rounded));
    await tester.pumpAndSettle();
    final panel = tester.getRect(find.byType(VideoQueuePanel));
    expect(panel.left, greaterThanOrEqualTo(0));
    expect(panel.right, lessThanOrEqualTo(360));
    expect(tester.takeException(), isNull);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.byType(VideoQueuePanel), findsNothing);
    expect(find.byType(VideoPlayerScreen), findsOneWidget);
    expect(manager.stopCalls, 0);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('desktop Escape and Cinema Skip dismiss keys', (tester) async {
    var fullscreen = true;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('window_manager'),
      (call) async {
        if (call.method == 'isFullScreen') return fullscreen;
        if (call.method == 'setFullScreen') {
          fullscreen = (call.arguments as Map)['isFullScreen'] as bool;
        }
        if (call.method == 'isVisible') return true;
        return call.method.startsWith('is') ? false : null;
      },
    );
    addTearDown(() => tester.binding.defaultBinaryMessenger
        .setMockMethodCallHandler(const MethodChannel('window_manager'), null));
    await GetIt.instance<UserPreferences>()
        .set(UserPreferences.cinemaModeSkipEnabled, true);
    manager.queueService.setQueue([
      {'Id': 'trailer', '__moonfinIsPreroll': true, 'RunTimeTicks': 900000000},
    ]);
    await mountPlayer(tester);
    final skip = find.byType(SkipSegmentOverlay);

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(fullscreen, isFalse);
    expect(skip, findsOneWidget);

    for (final key in [
      LogicalKeyboardKey.backspace,
      LogicalKeyboardKey.delete,
    ]) {
      await tester.sendKeyEvent(key);
      await tester.pump();
      expect(skip, findsNothing);
      await tester.sendKeyEvent(key);
      await tester.pump();
      expect(manager.stopCalls, 0);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(skip, findsOneWidget);
    }
    await tester.pumpWidget(const SizedBox());
  }, variant: TargetPlatformVariant.only(TargetPlatform.windows));

  testWidgets('moving the mouse after the X keeps Cinema Skip hidden', (
    tester,
  ) async {
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('window_manager'),
      (call) async {
        if (call.method == 'isVisible') return true;
        return call.method.startsWith('is') ? false : null;
      },
    );
    addTearDown(() => tester.binding.defaultBinaryMessenger
        .setMockMethodCallHandler(const MethodChannel('window_manager'), null));
    await GetIt.instance<UserPreferences>()
        .set(UserPreferences.cinemaModeSkipEnabled, true);
    manager.queueService.setQueue([
      {'Id': 'trailer', '__moonfinIsPreroll': true, 'RunTimeTicks': 900000000},
    ]);
    await mountPlayer(tester);
    final skip = find.byType(SkipSegmentOverlay);

    await tester.tap(find.byIcon(Icons.close_rounded));
    await tester.pump();
    expect(skip, findsNothing);

    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: const Offset(100, 300));
    await tester.pump(const Duration(seconds: 2));
    await mouse.moveTo(const Offset(300, 300));
    await tester.pump();
    expect(skip, findsNothing);
    await mouse.removePointer();
    await tester.pumpWidget(const SizedBox());
  }, variant: TargetPlatformVariant.only(TargetPlatform.windows));

  testWidgets('with Cinema Skip off, Escape in a pre-roll still exits', (
    tester,
  ) async {
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('window_manager'),
      (call) async {
        if (call.method == 'isFullScreen' || call.method == 'isVisible') {
          return true;
        }
        return call.method.startsWith('is') ? false : null;
      },
    );
    addTearDown(() => tester.binding.defaultBinaryMessenger
        .setMockMethodCallHandler(const MethodChannel('window_manager'), null));
    // Leaving playback resets the orientations, which waits on this channel.
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (_) async => null,
    );
    addTearDown(() => tester.binding.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null));
    manager.queueService.setQueue([
      {'Id': 'trailer', '__moonfinIsPreroll': true, 'RunTimeTicks': 900000000},
    ]);
    final router = GoRouter(
      initialLocation: '/home',
      routes: [
        GoRoute(path: '/home', builder: (_, _) => const SizedBox()),
        GoRoute(path: '/play', builder: (_, _) => const VideoPlayerScreen()),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
      ),
    );
    router.push('/play');
    await tester.pumpAndSettle();

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(manager.stopCalls, 1);
    expect(find.byType(VideoPlayerScreen), findsNothing);
    await tester.pumpWidget(const SizedBox());
  }, variant: TargetPlatformVariant.only(TargetPlatform.windows));

  testWidgets('Back hides, Right reveals, Select and Fast Forward advance', (
    tester,
  ) async {
    PlatformDetection.setTvMode(true);
    addTearDown(() => PlatformDetection.setTvMode(false));
    await GetIt.instance<UserPreferences>().set(
      UserPreferences.cinemaModeSkipEnabled,
      true,
    );
    manager.queueService.setQueue([
      {'Id': 'first', '__moonfinIsPreroll': true, 'RunTimeTicks': 900000000},
      {'Id': 'second', '__moonfinIsPreroll': true, 'RunTimeTicks': 450000000},
      {'Id': 'short', '__moonfinIsPreroll': true, 'RunTimeTicks': 50000000},
    ]);
    await mountPlayer(tester);
    final button = find.byType(SkipSegmentOverlay);
    expect(
      tester.widget<SkipSegmentOverlay>(button).focusNode!.hasPrimaryFocus,
      isTrue,
    );
    await tester.sendKeyEvent(
      LogicalKeyboardKey.goBack,
      physicalKey: PhysicalKeyboardKey.escape,
    );
    await tester.pumpAndSettle();
    expect(button, findsNothing);
    expect(manager.queueService.currentIndex, 0);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    expect(button, findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(manager.queueService.currentIndex, 1);
    expect(tester.widget<SkipSegmentOverlay>(button).segment.itemId, 'second');
    await tester.pump(const Duration(milliseconds: 400));
    await tester.sendKeyEvent(LogicalKeyboardKey.mediaFastForward);
    await tester.pump();
    expect(manager.queueService.currentIndex, 2);
    await tester.pumpWidget(const SizedBox());
  });

  /// A TV player with the skip intro button up and focused.
  Future<void> mountTvSkipButton(WidgetTester tester) async {
    PlatformDetection.setTvMode(true);
    addTearDown(() => PlatformDetection.setTvMode(false));
    client.items.segments = [
      segmentJson(id: 'intro', type: 'Intro', startMs: 0, endMs: 90000),
    ];
    manager.queueService.setQueue([
      AggregatedItem(
        id: 'ep1',
        serverId: 'server',
        rawData: const {'Id': 'ep1', 'Type': 'Episode'},
      ),
    ]);
    await mountPlayer(tester);
    manager.state.setPosition(const Duration(seconds: 5));
    await tester.pump();
    await tester.pump();
  }

  // Focus moves wait for a frame and retry a moment later, so this keeps
  // frames coming the way playing video does.
  Future<void> pressWithFrames(
    WidgetTester tester,
    LogicalKeyboardKey key,
  ) async {
    await tester.sendKeyEvent(key);
    for (var i = 0; i < 3; i++) {
      tester.binding.scheduleFrame();
      await tester.pump(const Duration(milliseconds: 60));
    }
  }

  // Issue #1886: on TV, Up from the seek bar never reached the skip button
  // sitting just above it.
  testWidgets('on TV, Up from the seek bar reaches the skip button', (
    tester,
  ) async {
    await mountTvSkipButton(tester);
    final skip = tester
        .widget<SkipSegmentOverlay>(find.byType(SkipSegmentOverlay))
        .focusNode!;

    expect(skip.hasPrimaryFocus, isTrue);
    await pressWithFrames(tester, LogicalKeyboardKey.arrowDown);
    await pressWithFrames(tester, LogicalKeyboardKey.arrowLeft);
    expect(skip.hasPrimaryFocus, isFalse);
    await pressWithFrames(tester, LogicalKeyboardKey.arrowDown);
    await pressWithFrames(tester, LogicalKeyboardKey.arrowUp);
    expect(skip.hasPrimaryFocus, isFalse, reason: 'the seek bar comes first');
    await pressWithFrames(tester, LogicalKeyboardKey.arrowUp);
    expect(skip.hasPrimaryFocus, isTrue);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('on TV, Back on the skip button hands focus to the controls', (
    tester,
  ) async {
    await mountTvSkipButton(tester);

    String? focused() => FocusManager.instance.primaryFocus?.debugLabel;

    await pressWithFrames(tester, LogicalKeyboardKey.arrowDown);
    expect(focused(), 'video_player_tv_skip_segment');
    await pressWithFrames(tester, LogicalKeyboardKey.escape);
    expect(find.byType(SkipSegmentOverlay), findsNothing);
    expect(focused(), 'video_player_tv_seekbar');

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('holding Space plays at 2x until it is let go', (tester) async {
    await mountPlayer(tester);
    manager.state.setPlaying(true);
    await tester.pump();

    await tester.sendKeyDownEvent(LogicalKeyboardKey.space);
    await tester.pump(const Duration(milliseconds: 500));
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyRepeatEvent(LogicalKeyboardKey.space);
    }
    await tester.sendKeyUpEvent(LogicalKeyboardKey.space);
    await tester.pump();
    expect(manager.speeds, [2.0, 1.0]);
    expect(manager.transport, isEmpty, reason: 'a hold never toggles');

    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pump();
    expect(manager.transport, ['pause'], reason: 'a tap still toggles');

    // A dialog that opens mid-hold gets the key-up instead, so opening it ends
    // the hold.
    manager.state.setPlaying(true);
    await tester.pump();
    await tester.sendKeyDownEvent(LogicalKeyboardKey.space);
    await tester.pump(const Duration(milliseconds: 500));
    final player = tester.element(find.byType(VideoPlayerScreen));
    showDialog<void>(context: player, builder: (_) => const SizedBox());
    await tester.pump();
    expect(manager.speeds, [2.0, 1.0, 2.0, 1.0]);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.space);

    await tester.pumpWidget(const SizedBox());
  });

  group('holding Left or Right on TV', () {
    Future<void> playOnTv(WidgetTester tester, {Locale? locale}) async {
      PlatformDetection.setTvMode(true);
      addTearDown(() => PlatformDetection.setTvMode(false));
      await GetIt.instance<UserPreferences>().set(
        UserPreferences.skipForwardLength,
        10000,
      );
      await mountPlayer(tester, locale: locale);
      manager.state.setDuration(const Duration(hours: 10));
      manager.state.setPlaying(true);
      await tester.pump();
      // Lets the controls hide.
      await tester.pump(const Duration(seconds: 10));
    }

    // Focus moves wait for a frame and retry, so frames keep coming the way
    // playing video does.
    Future<void> advance(WidgetTester tester, int milliseconds) async {
      for (var t = 0; t < milliseconds; t += 10) {
        tester.binding.scheduleFrame();
        await tester.pump(const Duration(milliseconds: 10));
      }
    }

    Future<void> pausedWithControlsUp(WidgetTester tester) async {
      await GetIt.instance<UserPreferences>().set(
        UserPreferences.appleTvClickpadSeekMode,
        AppleTvClickpadSeekMode.pausedOnly,
      );
      await playOnTv(tester);
      manager.state.setPlaying(false);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await advance(tester, 300);
    }

    // The seek bar retries its focus for a few frames after the controls come
    // up. A quick second Down used to be pulled back to it, and Right seeked.
    group('on the TV layout', () {
      setUp(() => PlatformDetection.setInterfaceLayout(InterfaceLayout.tv));
      tearDown(
        () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
      );

      testWidgets('a quick Down to the buttons stays there', (tester) async {
        String? focused() => FocusManager.instance.primaryFocus?.debugLabel;
        await playOnTv(tester);

        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await advance(tester, 30);
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await advance(tester, 20);
        expect(focused(), 'video_player_primary_play');
        await advance(tester, 600);
        expect(focused(), 'video_player_primary_play', reason: 'kept');
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
        await advance(tester, 100);
        expect(focused(), isNot('video_player_primary_play'));
        expect(focused(), isNot('video_player_tv_seekbar'));
        expect(manager.seeks, isEmpty, reason: 'Right moved along the buttons');

        await tester.pumpWidget(const SizedBox());
      });

      testWidgets('right to left, the seek bar and the buttons stay left to '
          'right', (tester) async {
        double focusedLeft() => FocusManager.instance.primaryFocus!.rect.left;
        Future<void> press(LogicalKeyboardKey key, [int wait = 300]) async {
          await tester.sendKeyEvent(key);
          await advance(tester, wait);
        }

        await playOnTv(tester, locale: const Locale('he'));
        manager.state.setPosition(const Duration(minutes: 10));
        await press(LogicalKeyboardKey.arrowDown, 700);
        expect(
          Directionality.of(tester.element(find.byType(Slider))),
          TextDirection.ltr,
        );
        await press(LogicalKeyboardKey.arrowDown);
        final play = focusedLeft();
        await press(LogicalKeyboardKey.arrowLeft);
        expect(focusedLeft(), lessThan(play));
        await press(LogicalKeyboardKey.arrowRight);
        await press(LogicalKeyboardKey.arrowRight);
        expect(focusedLeft(), greaterThan(play));
        expect(manager.seeks, isEmpty);

        await press(LogicalKeyboardKey.arrowUp);
        await press(LogicalKeyboardKey.arrowLeft);
        expect(manager.seeks.single, lessThan(const Duration(minutes: 10)));

        await tester.pump(const Duration(seconds: 2));
        await tester.pumpWidget(const SizedBox());
      });
    });

    test('grows from the set step to 30, 60 and 180 seconds', () {
      expect(
        [
          for (var count = 1; count <= 18; count++)
            heldSeekStepMs(10000, count) ~/ 1000,
        ],
        [10, 10, 10, 30, 30, 30, 30, 30, 60, 60, 60, 60, 60, 60, 60, 60, 180, 180],
      );
      expect(heldSeekStepMs(60000, 5), 60000, reason: 'never below the set step');
    });

    testWidgets('steps on a timer, not on key repeats', (tester) async {
      await playOnTv(tester);

      await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);
      expect(manager.seeks, [const Duration(seconds: 10)]);
      manager.state.setPosition(const Duration(seconds: 10));
      await advance(tester, 200);
      for (var i = 0; i < 5; i++) {
        await tester.sendKeyRepeatEvent(LogicalKeyboardKey.arrowRight);
      }
      // Steps land at 350 ms, then every 110 ms, through the eighth.
      await advance(tester, 850);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(manager.seeks, [
        const Duration(seconds: 10),
        const Duration(seconds: 10 + 10 + 10 + 5 * 30),
      ]);

      await advance(tester, 1000);
      expect(manager.seeks, hasLength(2), reason: 'release stops the hold');

      // A tap on the seek bar moves one set step.
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(manager.seeks.last, const Duration(seconds: 190));
      await advance(tester, 1000);
      expect(manager.seeks, hasLength(3));

      // Lets the last commit stop waiting for the player to land.
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('set to seek with the controls up, a press first shows them', (
      tester,
    ) async {
      await GetIt.instance<UserPreferences>().set(
        UserPreferences.appleTvClickpadSeekMode,
        AppleTvClickpadSeekMode.controlsVisible,
      );
      await playOnTv(tester);

      await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);
      await advance(tester, 500);
      await tester.sendKeyRepeatEvent(LogicalKeyboardKey.arrowRight);
      await advance(tester, 500);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(manager.seeks, isEmpty, reason: 'held, it stays blocked');

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(manager.seeks, [const Duration(seconds: 10)]);

      await tester.pump(const Duration(seconds: 2));
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('set to seek only while paused, playback never seeks', (
      tester,
    ) async {
      await GetIt.instance<UserPreferences>().set(
        UserPreferences.appleTvClickpadSeekMode,
        AppleTvClickpadSeekMode.pausedOnly,
      );
      await playOnTv(tester);

      for (var i = 0; i < 2; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
        await advance(tester, 300);
      }
      expect(manager.seeks, isEmpty);

      // A stalled stream isn't a pause.
      manager.state
        ..setPlayWhenReady(true)
        ..setPlaying(false);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(manager.seeks, isEmpty);

      manager.state.setPlayWhenReady(false);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(manager.seeks, [const Duration(seconds: 10)]);

      await tester.pump(const Duration(seconds: 2));
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('set to seek only while paused, resuming drops a hold', (
      tester,
    ) async {
      await pausedWithControlsUp(tester);

      await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);
      await advance(tester, 200);
      manager.state.setPlaying(true);
      await advance(tester, 600);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(manager.seeks, isEmpty);

      await tester.pump(const Duration(seconds: 2));
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('a hold ended before its first step stays ended', (
      tester,
    ) async {
      await pausedWithControlsUp(tester);

      await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);
      manager.state.setPlaying(true);
      await advance(tester, 400);
      manager.state.setPlaying(false);
      await advance(tester, 600);
      await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
      await advance(tester, 600);
      expect(manager.seeks, isEmpty);

      await tester.pump(const Duration(seconds: 2));
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('stops by itself when the release never comes', (
      tester,
    ) async {
      await playOnTv(tester);

      await tester.sendKeyDownEvent(LogicalKeyboardKey.arrowRight);
      manager.state.setPosition(const Duration(seconds: 10));
      await advance(tester, 1000);
      await tester.pump(const Duration(seconds: 11));
      await tester.sendKeyUpEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      // From 10 s, ten seconds of steps: 10, 10, five of 30, eight of 60 and
      // 73 of 180.
      expect(
        manager.seeks.last,
        const Duration(seconds: 10 + 10 + 10 + 5 * 30 + 8 * 60 + 73 * 180),
      );

      await tester.pump(const Duration(seconds: 2));
      await tester.pumpWidget(const SizedBox());
    });
  });

  testWidgets('short Cinema pre-roll blocks ordinary intro/outro actions', (
    tester,
  ) async {
    final prefs = GetIt.instance<UserPreferences>();
    await prefs.set(UserPreferences.cinemaModeSkipEnabled, true);
    await prefs.set(UserPreferences.mediaSegmentActions, 'intro:skip,outro:skip');
    (GetIt.instance<MediaServerClient>() as _Client).items.segments = [
      segmentJson(id: 'intro', type: 'Intro', startMs: 1000, endMs: 2000),
      segmentJson(id: 'outro', type: 'Outro', startMs: 3000, endMs: 4000),
    ];
    manager.queueService.setQueue([
      const AggregatedItem(
        id: 'short',
        serverId: 'server',
        rawData: {
          'Id': 'short',
          '__moonfinIsPreroll': true,
          'RunTimeTicks': 50000000,
          'Chapters': [{'StartPositionTicks': 0}],
        },
      ),
    ]);
    await mountPlayer(tester);
    expect(find.byType(SkipSegmentOverlay), findsNothing);
    manager.state.setPosition(const Duration(milliseconds: 1500));
    await tester.pump();
    manager.state.setPosition(const Duration(milliseconds: 3500));
    await tester.pump();
    expect(manager.seeks, isEmpty);
    expect(manager.stopCalls, 0);
    await prefs.set(UserPreferences.cinemaModeSkipEnabled, false);
    manager.state.setPosition(const Duration(milliseconds: 1500));
    await tester.pump();
    expect(manager.seeks, [const Duration(seconds: 2)]);
    await tester.pumpWidget(const SizedBox());
  });

  for (final repeat in [RepeatMode.repeatOne, RepeatMode.repeatAll]) {
    for (final automatic in [true, false]) {
      testWidgets('terminal credits honor $repeat (automatic=$automatic)', (tester) async {
        final prefs = GetIt.instance<UserPreferences>();
        if (automatic) await prefs.set(UserPreferences.mediaSegmentActions, 'outro:skip');
        await prefs.set(UserPreferences.autoplayNextEpisode, false);
        client.items.segments = [
          segmentJson(id: 'outro', type: 'Outro', startMs: 3000, endMs: 7000),
        ];
        final queue = manager.queueService;
        queue.setQueue([nextUpEpisode('ep1'), nextUpEpisode('ep2')], startIndex: 1);
        manager.toggleRepeat();
        if (repeat == RepeatMode.repeatOne) manager.toggleRepeat();
        final current = queue.currentOccurrenceIdentity;
        await mountRoutedPlayer(tester);
        manager.state.setDuration(const Duration(seconds: 7));
        manager.state.setPosition(const Duration(milliseconds: 3500));
        await tester.pump();
        if (!automatic) {
          await tester.pump();
          await tester.sendKeyEvent(LogicalKeyboardKey.keyS);
        }
        await tester.pumpAndSettle();
        expect(manager.seeks, isEmpty);
        expect(manager.finishedStopCalls, 0);
        expect(manager.finishedNextInQueueCalls, 1);
        expect(queue.repeatMode, repeat);
        expect(queue.currentOccurrenceIdentity, same(repeat == RepeatMode.repeatOne ? current : queue.occurrenceIdentityAt(0)));
        expect(find.byType(VideoPlayerScreen), findsOneWidget);
        await tester.pumpWidget(const SizedBox());
      }, variant: TargetPlatformVariant.only(TargetPlatform.windows));
    }
  }

  group('Still Watching before an automatic repeat skip', () {
    const credits = Duration(milliseconds: 3500);

    /// Plays up to the last of three entries through [transitions] unattended
    /// episode changes, then reaches its credits.
    Future<void> reachCredits(
      WidgetTester tester,
      RepeatMode repeat, {
      int transitions = 2,
      StillWatchingBehavior behavior = StillWatchingBehavior.short_,
      String action = 'outro:skip',
    }) async {
      final prefs = GetIt.instance<UserPreferences>();
      await prefs.set(UserPreferences.mediaSegmentActions, action);
      await prefs.set(UserPreferences.stillWatchingBehavior, behavior);
      client.items.segments = [
        segmentJson(id: 'outro', type: 'Outro', startMs: 3000, endMs: 7000),
      ];
      final queue = manager.queueService;
      queue.setQueue([
        nextUpEpisode('ep1'),
        nextUpEpisode('ep2'),
        nextUpEpisode('ep3'),
      ], startIndex: 2 - transitions);
      while (queue.repeatMode != repeat) {
        manager.toggleRepeat();
      }
      await mountRoutedPlayer(tester);
      for (var index = 3 - transitions; index <= 2; index++) {
        queue.jumpTo(index);
        manager.reportReadyEpisodeTransition();
        await tester.pumpAndSettle();
      }
      manager.state.setDuration(const Duration(seconds: 7));
      manager.state.setPosition(credits);
      await tester.pumpAndSettle();
    }

    Future<void> answer(WidgetTester tester, bool keepWatching) async {
      Navigator.of(tester.element(find.byType(StillWatchingDialog)))
          .pop(keepWatching);
      await tester.pumpAndSettle();
    }

    int count(String event) =>
        manager.transport.where((e) => e == event).length;

    void desktopTest(String name, Future<void> Function(WidgetTester) body) {
      testWidgets(
        name,
        body,
        variant: TargetPlatformVariant.only(TargetPlatform.windows),
      );
    }

    for (final (repeat, to) in [
      (RepeatMode.repeatAll, 0),
      (RepeatMode.repeatOne, 2),
    ]) {
      desktopTest('$repeat advances only after Continue', (tester) async {
        await reachCredits(tester, repeat);
        final queue = manager.queueService;
        final target = queue.occurrenceIdentityAt(to);

        expect(find.byType(StillWatchingDialog), findsOneWidget);
        expect(count('pause'), 1);
        expect(manager.suppressAutoNext, isTrue);
        expect(manager.finishedNextInQueueCalls, 0);

        await answer(tester, true);

        expect(manager.finishedNextInQueueCalls, 1);
        expect(queue.currentOccurrenceIdentity, same(target));
        expect(count('resume'), 0);
        expect(manager.suppressAutoNext, isFalse);
        await tester.pumpWidget(const SizedBox());
      });
    }

    for (final held in [false, true]) {
      desktopTest(
        'repeat off during credits leaves autoplay to EOF (held=$held)',
        (tester) async {
          await reachCredits(tester, RepeatMode.repeatAll);
          final queue = manager.queueService;
          final entry = queue.currentOccurrenceIdentity;
          queue.addItems([nextUpEpisode('ep4')]);
          manager.heldEnd = held;
          while (queue.repeatMode != RepeatMode.none) {
            manager.toggleRepeat();
          }
          await tester.pump();
          final releases = manager.releases;
          expect(client.userLibrary.markedPlayed, isEmpty);
          await answer(tester, true);
          expect(queue.currentOccurrenceIdentity, same(entry));
          expect(manager.finishedNextInQueueCalls, 0);
          expect(manager.finishedStopCalls, 0);
          expect(manager.releases - releases, held ? 1 : 0);
          expect(manager.seeks, held ? isEmpty : [const Duration(seconds: 7)]);
          expect(count('resume'), held ? 0 : 1);
          expect(client.userLibrary.markedPlayed, hasLength(1));
          await tester.pumpWidget(const SizedBox());
        },
      );
    }

    desktopTest('below the threshold it advances without asking', (
      tester,
    ) async {
      await reachCredits(tester, RepeatMode.repeatAll, transitions: 1);

      expect(find.byType(StillWatchingDialog), findsNothing);
      expect(manager.finishedNextInQueueCalls, 1);
      await tester.pumpWidget(const SizedBox());
    });

    desktopTest('disabled, it advances without asking', (tester) async {
      await reachCredits(
        tester,
        RepeatMode.repeatAll,
        behavior: StillWatchingBehavior.disabled,
      );

      expect(find.byType(StillWatchingDialog), findsNothing);
      expect(manager.finishedNextInQueueCalls, 1);
      await tester.pumpWidget(const SizedBox());
    });

    desktopTest('a manual skip does not ask', (tester) async {
      await reachCredits(
        tester,
        RepeatMode.repeatAll,
        action: 'outro:askToSkip',
      );

      await tester.sendKeyEvent(LogicalKeyboardKey.keyS);
      await tester.pumpAndSettle();

      expect(find.byType(StillWatchingDialog), findsNothing);
      expect(manager.finishedNextInQueueCalls, 1);
      await tester.pumpWidget(const SizedBox());
    });

    desktopTest('Stop leaves the player without advancing', (tester) async {
      await reachCredits(tester, RepeatMode.repeatAll);

      await answer(tester, false);

      expect(manager.finishedNextInQueueCalls, 0);
      expect(manager.finishedStopCalls, 1);
      expect(count('resume'), 0);
      expect(find.byType(VideoPlayerScreen), findsNothing);
      await tester.pumpWidget(const SizedBox());
    });

    desktopTest('more position updates ask only once', (tester) async {
      await reachCredits(tester, RepeatMode.repeatAll);

      for (final position in [
        const Duration(milliseconds: 2500),
        credits,
        const Duration(milliseconds: 6900),
      ]) {
        manager.state.setPosition(position);
        await tester.pump();
      }
      await tester.pumpAndSettle();

      expect(find.byType(StillWatchingDialog), findsOneWidget);
      expect(find.byType(NextUpOverlay), findsNothing);
      expect(manager.finishedNextInQueueCalls, 0);
      await answer(tester, true);
      expect(manager.finishedNextInQueueCalls, 1);
      await tester.pumpWidget(const SizedBox());
    });

    desktopTest('a queue edit behind the prompt keeps the end held', (
      tester,
    ) async {
      await reachCredits(tester, RepeatMode.repeatAll);

      manager.toggleShuffle();
      await tester.pump();

      expect(manager.suppressAutoNext, isTrue);
      expect(manager.finishedNextInQueueCalls, 0);
      await answer(tester, true);
      expect(manager.finishedNextInQueueCalls, 1);
      await tester.pumpWidget(const SizedBox());
    });

    for (final keepWatching in [true, false]) {
      desktopTest(
        'a move to another entry cancels the advance (continue=$keepWatching)',
        (tester) async {
          await reachCredits(tester, RepeatMode.repeatAll);

          manager.queueService.jumpTo(1);
          await tester.pump();
          await answer(tester, keepWatching);

          expect(manager.finishedNextInQueueCalls, 0);
          expect(manager.finishedStopCalls, 0);
          expect(count('resume'), 0);
          expect(manager.suppressAutoNext, isFalse);
          expect(manager.queueService.currentIndex, 1);
          await tester.pumpWidget(const SizedBox());
        },
      );
    }

    for (final (name, to) in [
      ('a rewind', const Duration(milliseconds: 500)),
      ('a rewind to zero', Duration.zero),
    ]) {
      desktopTest('$name behind the prompt resumes instead of advancing', (
        tester,
      ) async {
        await reachCredits(tester, RepeatMode.repeatAll);
        final entry = manager.queueService.currentOccurrenceIdentity;

        await manager.seekTo(to);
        manager.state.setPosition(to);
        await tester.pump();
        await answer(tester, true);

        expect(manager.finishedNextInQueueCalls, 0);
        expect(count('resume'), 1);
        expect(client.userLibrary.markedPlayed, isEmpty);
        expect(manager.suppressAutoNext, isFalse);
        expect(manager.queueService.currentOccurrenceIdentity, same(entry));
        await tester.pumpWidget(const SizedBox());
      });
    }

    desktopTest('a player reporting zero without a seek still advances', (
      tester,
    ) async {
      await reachCredits(tester, RepeatMode.repeatAll);

      manager.state.setPosition(Duration.zero);
      await tester.pump();
      await answer(tester, true);

      expect(manager.finishedNextInQueueCalls, 1);
      expect(count('resume'), 0);
      await tester.pumpWidget(const SizedBox());
    });

    for (final keepWatching in [true, false]) {
      desktopTest('the answer cannot advance or finish replaced playback '
          '(continue=$keepWatching)', (tester) async {
        await reachCredits(tester, RepeatMode.repeatAll);

        manager.replacements++;
        await answer(tester, keepWatching);

        expect(manager.finishedNextInQueueCalls, 0);
        expect(manager.finishedStopCalls, 0);
        expect(count('resume'), 0);
        expect(manager.suppressAutoNext, isFalse);
        await tester.pumpWidget(const SizedBox());
      });
    }

    desktopTest('closing the player drops the pending advance and its hold', (
      tester,
    ) async {
      await reachCredits(tester, RepeatMode.repeatAll);

      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();

      expect(manager.suppressAutoNext, isFalse);
      expect(manager.finishedNextInQueueCalls, 0);
    });
  });

  testWidgets('an automatic credits skip leaves the last episode finished', (
    tester,
  ) async {
    final prefs = GetIt.instance<UserPreferences>();
    await prefs.set(UserPreferences.mediaSegmentActions, 'outro:skip');
    client.items.segments = [
      segmentJson(id: 'outro', type: 'Outro', startMs: 3000, endMs: 4000),
    ];
    final raw = <String, dynamic>{'Id': 'ep1', 'Type': 'Episode'};
    manager.queueService.setQueue([
      AggregatedItem(id: 'ep1', serverId: 'server', rawData: raw),
    ]);
    await mountRoutedPlayer(tester);
    // The credits run to the end.
    manager.state.setDuration(const Duration(seconds: 4));
    manager.state.setPosition(const Duration(milliseconds: 3500));
    await tester.pumpAndSettle();

    // Nothing follows it, so the player leaves rather than seeking past, and
    // the stop it sends says the episode was played to the end.
    expect(manager.seeks, isEmpty);
    expect(manager.finishedStopCalls, 1);
    expect(manager.stopCalls, 0);
    expect(client.userLibrary.markedPlayed, ['ep1']);
    expect((raw['UserData'] as Map)['Played'], isTrue);
    expect(find.byType(VideoPlayerScreen), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Skip on the credits of the last episode leaves it finished', (
    tester,
  ) async {
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('window_manager'),
      (call) async {
        if (call.method == 'isFullScreen' || call.method == 'isVisible') {
          return true;
        }
        return call.method.startsWith('is') ? false : null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('window_manager'),
        null,
      ),
    );
    // Long enough to be offered: shorter credits play on without asking.
    client.items.segments = [
      segmentJson(id: 'outro', type: 'Outro', startMs: 3000, endMs: 7000),
    ];
    final raw = <String, dynamic>{'Id': 'ep1', 'Type': 'Episode'};
    manager.queueService.setQueue([
      AggregatedItem(id: 'ep1', serverId: 'server', rawData: raw),
    ]);
    await mountRoutedPlayer(tester);
    manager.state.setDuration(const Duration(seconds: 7));
    manager.state.setPosition(const Duration(milliseconds: 3500));
    await tester.pump();
    await tester.pump();
    expect(find.textContaining('Skip'), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.keyS);
    await tester.pumpAndSettle();
    expect(manager.seeks, isEmpty);
    expect(manager.finishedStopCalls, 1);
    expect(manager.stopCalls, 0);
    expect(client.userLibrary.markedPlayed, ['ep1']);
    expect((raw['UserData'] as Map)['Played'], isTrue);
    expect(find.byType(VideoPlayerScreen), findsNothing);
    await tester.pumpWidget(const SizedBox());
  }, variant: TargetPlatformVariant.only(TargetPlatform.windows));

  group('TV Next Up during outro', () {
    setUp(() {
      PlatformDetection.setTvMode(true);
      PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    });

    tearDown(() {
      PlatformDetection.setTvMode(false);
      PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
    });

    testWidgets(
      'closing Next Up during outro on TV marks the episode watched and exits finished',
      (tester) async {
        final prefs = GetIt.instance<UserPreferences>();
        await prefs.set(UserPreferences.replaceSkipOutroWithNextUp, true);
        await prefs.set(UserPreferences.nextUpTimeout, 0);
        client.items.segments = [
          segmentJson(id: 'outro', type: 'Outro', startMs: 3000, endMs: 10000),
        ];
        final ep1Raw = <String, dynamic>{
          'Id': 'ep1',
          'Type': 'Episode',
          'SeriesId': 'series1',
          'Name': 'Episode 1',
        };
        final ep2Raw = <String, dynamic>{
          'Id': 'ep2',
          'Type': 'Episode',
          'SeriesId': 'series1',
          'Name': 'Episode 2',
          'IndexNumber': 2,
          'ParentIndexNumber': 1,
        };
        manager.queueService.setQueue([
          AggregatedItem(id: 'ep1', serverId: 'server', rawData: ep1Raw),
          AggregatedItem(id: 'ep2', serverId: 'server', rawData: ep2Raw),
        ]);
        await mountRoutedPlayer(tester);
        manager.state.setDuration(const Duration(seconds: 10));
        manager.state.setPosition(const Duration(milliseconds: 3500));
        await tester.pump();
        await tester.pump();

        expect(find.byType(NextUpOverlay), findsOneWidget);

        await tester.tap(
          find.descendant(
            of: find.byType(NextUpOverlay),
            matching: find.byIcon(Icons.close_rounded),
          ),
        );
        await tester.pumpAndSettle();

        expect(manager.finishedStopCalls, 1);
        expect(manager.stopCalls, 0);
        expect(client.userLibrary.markedPlayed, ['ep1']);
        expect((ep1Raw['UserData'] as Map)['Played'], isTrue);
        expect((ep1Raw['UserData'] as Map)['PlaybackPositionTicks'], 0);
        expect(find.byType(VideoPlayerScreen), findsNothing);
        await tester.pumpWidget(const SizedBox());
      },
      variant: TargetPlatformVariant.only(TargetPlatform.android),
    );

    testWidgets(
      'playing next from Next Up during outro marks the episode watched and advances finished',
      (tester) async {
        final prefs = GetIt.instance<UserPreferences>();
        await prefs.set(UserPreferences.replaceSkipOutroWithNextUp, true);
        await prefs.set(UserPreferences.nextUpTimeout, 0);
        client.items.segments = [
          segmentJson(id: 'outro', type: 'Outro', startMs: 3000, endMs: 10000),
        ];
        final ep1Raw = <String, dynamic>{
          'Id': 'ep1',
          'Type': 'Episode',
          'SeriesId': 'series1',
          'Name': 'Episode 1',
        };
        final ep2Raw = <String, dynamic>{
          'Id': 'ep2',
          'Type': 'Episode',
          'SeriesId': 'series1',
          'Name': 'Episode 2',
          'IndexNumber': 2,
          'ParentIndexNumber': 1,
        };
        manager.queueService.setQueue([
          AggregatedItem(id: 'ep1', serverId: 'server', rawData: ep1Raw),
          AggregatedItem(id: 'ep2', serverId: 'server', rawData: ep2Raw),
        ]);
        await mountRoutedPlayer(tester);
        manager.state.setDuration(const Duration(seconds: 10));
        manager.state.setPosition(const Duration(milliseconds: 3500));
        await tester.pump();
        await tester.pump();

        expect(find.byType(NextUpOverlay), findsOneWidget);

        await tester.sendKeyEvent(LogicalKeyboardKey.select);
        await tester.pumpAndSettle();

        expect(manager.finishedNextInQueueCalls, 1);
        expect(client.userLibrary.markedPlayed, ['ep1']);
        expect((ep1Raw['UserData'] as Map)['Played'], isTrue);
        await tester.pumpWidget(const SizedBox());
      },
      variant: TargetPlatformVariant.only(TargetPlatform.android),
    );

    testWidgets(
      'intercepted Next Up play during outro does not mark the episode watched until committed',
      (tester) async {
        final prefs = GetIt.instance<UserPreferences>();
        await prefs.set(UserPreferences.replaceSkipOutroWithNextUp, true);
        await prefs.set(UserPreferences.nextUpTimeout, 0);
        client.items.segments = [
          segmentJson(id: 'outro', type: 'Outro', startMs: 3000, endMs: 10000),
        ];
        final ep1Raw = <String, dynamic>{
          'Id': 'ep1',
          'Type': 'Episode',
          'SeriesId': 'series1',
          'Name': 'Episode 1',
        };
        final ep2Raw = <String, dynamic>{
          'Id': 'ep2',
          'Type': 'Episode',
          'SeriesId': 'series1',
          'Name': 'Episode 2',
          'IndexNumber': 2,
          'ParentIndexNumber': 1,
        };
        manager.blockNextAdvance = true;
        manager.queueService.setQueue([
          AggregatedItem(id: 'ep1', serverId: 'server', rawData: ep1Raw),
          AggregatedItem(id: 'ep2', serverId: 'server', rawData: ep2Raw),
        ]);
        await mountRoutedPlayer(tester);
        manager.state.setDuration(const Duration(seconds: 10));
        manager.state.setPosition(const Duration(milliseconds: 3500));
        await tester.pump();
        await tester.pump();

        expect(find.byType(NextUpOverlay), findsOneWidget);

        await tester.sendKeyEvent(LogicalKeyboardKey.select);
        await tester.pumpAndSettle();

        expect(manager.finishedNextInQueueCalls, 1);
        expect(client.userLibrary.markedPlayed, isEmpty);
        expect(ep1Raw['UserData'], isNull);
        await tester.pumpWidget(const SizedBox());
      },
      variant: TargetPlatformVariant.only(TargetPlatform.android),
    );
  });

  // Issue #1688: a resume that takes longer than the hide delay to start
  // playing left the controls up until a key was pressed.
  testWidgets('controls hide after a start slower than the hide delay', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: const VideoPlayerScreen(),
      ),
    );
    await tester.pump();
    expect(find.byType(Slider), findsOneWidget);

    await tester.pump(const Duration(seconds: 10));
    expect(
      find.byType(Slider),
      findsOneWidget,
      reason: 'nothing is playing yet, so the controls stay',
    );

    manager.state.setPlaying(true);
    await tester.pump();
    await tester.pump(const Duration(seconds: 10));
    expect(find.byType(Slider), findsNothing);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('controls stay up while a dialog covers the player', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: const VideoPlayerScreen(),
      ),
    );
    await tester.pump();
    manager.state.setPlaying(true);
    await tester.pump();

    final player = tester.element(find.byType(VideoPlayerScreen));
    showDialog<void>(context: player, builder: (_) => const SizedBox());
    await tester.pump();
    await tester.pump(const Duration(seconds: 10));
    expect(find.byType(Slider), findsOneWidget);

    Navigator.of(player).pop();
    await tester.pump();
    await tester.pump(const Duration(seconds: 10));
    expect(find.byType(Slider), findsNothing);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('chapters open as a row on the one playing, and seek', (
    tester,
  ) async {
    manager.queueService.setQueue([
      const AggregatedItem(
        id: 'movie',
        serverId: 'server',
        rawData: {
          'Id': 'movie',
          'RunTimeTicks': 6000000000,
          'Chapters': [
            {'Name': 'Opening', 'StartPositionTicks': 0},
            {
              'Name': 'Heist',
              'StartPositionTicks': 1200000000,
              'ImageTag': 'abc',
            },
            {
              'Name': 'Escape through the asteroid field with the cruiser behind',
              'StartPositionTicks': 3600000000,
            },
          ],
        },
      ),
    ]);
    await mountPlayer(tester);
    manager.state.setPosition(const Duration(minutes: 3));
    await tester.tap(find.byIcon(Icons.bookmark_outline_rounded));
    await tester.pumpAndSettle();

    final row = tester.widget<ListView>(
      find.descendant(of: find.byType(Dialog), matching: find.byType(ListView)),
    );
    expect(row.scrollDirection, Axis.horizontal);
    expect(Focus.of(tester.element(find.text('Heist'))).hasFocus, isTrue);
    expect(tester.widget<MarqueeText>(find.byType(MarqueeText)).text, 'Heist');
    expect(find.text('2:00'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (w) =>
            w is Image &&
            w.image is NetworkImage &&
            (w.image as NetworkImage).url ==
                'https://server/movie/chapter/1?tag=abc',
      ),
      findsOneWidget,
    );

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump(const Duration(milliseconds: 300));
    expect(
      tester.widget<MarqueeText>(find.byType(MarqueeText)).text,
      startsWith('Escape'),
      reason: 'only the focused card scrolls its name',
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsNothing);
    expect(manager.seeks.last, const Duration(minutes: 6));

    await tester.pumpWidget(const SizedBox());
  });

  Future<void> playWithHideDelay(WidgetTester tester, int milliseconds) async {
    await GetIt.instance<UserPreferences>().set(
      UserPreferences.controlsHideDelay,
      milliseconds,
    );
    await mountPlayer(tester);
    manager.state.setPlaying(true);
    await tester.pump();
  }

  testWidgets('the controls stay up for the delay set in settings', (
    tester,
  ) async {
    await playWithHideDelay(tester, 3000);

    await tester.pump(const Duration(milliseconds: 2500));
    expect(find.byType(Slider), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(Slider), findsNothing);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a short hide delay clears the controls sooner', (tester) async {
    await playWithHideDelay(tester, 1000);

    await tester.pump(const Duration(milliseconds: 1500));
    expect(find.byType(Slider), findsNothing);

    await tester.pumpWidget(const SizedBox());
  });

  group('OSD lock', () {
    final unlockPill = find.text('Long press to unlock');

    setUp(
      () => GetIt.instance<UserPreferences>().set(
        UserPreferences.osdLockEnabled,
        true,
      ),
    );

    // Issue #2378: the controls hiding on their own locked the player.
    testWidgets('the controls hide without locking', (tester) async {
      await playWithHideDelay(tester, 1000);

      await tester.pump(const Duration(milliseconds: 1500));
      expect(find.byType(Slider), findsNothing);
      expect(unlockPill, findsNothing);

      await tester.tapAt(const Offset(400, 300));
      await tester.pump(kDoubleTapTimeout + const Duration(milliseconds: 50));
      expect(find.byType(Slider), findsOneWidget);

      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('the lock button locks and one long press unlocks', (
      tester,
    ) async {
      await playWithHideDelay(tester, 1000);

      await tester.tap(find.byIcon(Icons.lock_outline));
      await tester.pump();
      expect(find.byType(Slider), findsNothing);
      expect(unlockPill, findsOneWidget);

      await tester.tapAt(const Offset(400, 300));
      await tester.pump(const Duration(seconds: 3));
      expect(find.byType(Slider), findsNothing, reason: 'a tap stays blocked');
      expect(unlockPill, findsOneWidget);

      await tester.longPress(unlockPill);
      await tester.pump();
      expect(find.byType(Slider), findsOneWidget);
      expect(unlockPill, findsNothing);

      await tester.pumpWidget(const SizedBox());
    });
  });

  group('dimming the controls in HDR', () {
    Future<ColorFilter?> controlsFilter(
      WidgetTester tester, {
      required int dimming,
      String range = 'HDR10',
      StreamPlayMethod method = StreamPlayMethod.directPlay,
    }) async {
      await GetIt.instance<UserPreferences>().set(
        UserPreferences.hdrControlsDimming,
        dimming,
      );
      manager.resolution = StreamResolutionResult(
        streamUrl: 'http://server/stream',
        mediaSourceId: 'source',
        playMethod: method,
        videoRangeType: range,
      );
      await mountPlayer(tester);
      final filters = find.ancestor(
        of: find.byType(Slider),
        matching: find.byType(ColorFiltered),
      );
      final filter = filters.evaluate().isEmpty
          ? null
          : tester.widget<ColorFiltered>(filters.first).colorFilter;
      await tester.pumpWidget(const SizedBox());
      return filter;
    }

    testWidgets('HDR dims the controls by the set amount', (tester) async {
      expect(
        await controlsFilter(tester, dimming: 50),
        const ColorFilter.mode(
          Color.fromARGB(255, 128, 128, 128),
          BlendMode.modulate,
        ),
      );
    });

    testWidgets('SDR leaves the controls alone', (tester) async {
      expect(await controlsFilter(tester, dimming: 50, range: 'SDR'), isNull);
    });

    testWidgets('nothing dims with the setting off', (tester) async {
      expect(await controlsFilter(tester, dimming: 0), isNull);
    });

    testWidgets('a transcode reaches the screen as SDR, so nothing dims', (
      tester,
    ) async {
      expect(
        await controlsFilter(
          tester,
          dimming: 50,
          method: StreamPlayMethod.transcode,
        ),
        isNull,
      );
    });
  });

  testWidgets('the clock tick rebuilds the seek bar, not the whole player', (
    tester,
  ) async {
    await mountPlayer(tester);
    manager.state.setDuration(const Duration(minutes: 10));
    await tester.pump();

    final rebuilt = <Type>[];
    debugOnRebuildDirtyWidget = (element, _) {
      rebuilt.add(element.widget.runtimeType);
    };
    try {
      await tester.pump(const Duration(seconds: 3));
    } finally {
      debugOnRebuildDirtyWidget = null;
    }

    expect(rebuilt, isNot(contains(VideoPlayerScreen)));
    expect(rebuilt, contains(ValueListenableBuilder<int>));

    await tester.pumpWidget(const SizedBox());
  });

  // Issue #1751: the unlock prompt sits at the end of the top bar, where the
  // lock button was, instead of over the middle of the picture.
  for (final direction in TextDirection.values) {
    testWidgets('locking puts the unlock prompt at the top end in $direction', (
      tester,
    ) async {
      await GetIt.instance<UserPreferences>().set(
        UserPreferences.osdLockEnabled,
        true,
      );
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: const [Locale('en')],
          builder: (context, child) =>
              Directionality(textDirection: direction, child: child!),
          home: const VideoPlayerScreen(),
        ),
      );
      await tester.pump();

      // The player holds a single tap until its double-tap timeout runs out.
      await tester.tap(find.byIcon(Icons.lock_outline));
      await tester.pump(const Duration(milliseconds: 500));

      final prompt = tester.getRect(find.text('Long press to unlock'));
      final screen = tester.getRect(find.byType(VideoPlayerScreen));
      expect(prompt.top, lessThan(screen.height / 4));
      if (direction == TextDirection.ltr) {
        expect(prompt.left, greaterThan(screen.width / 2));
      } else {
        expect(prompt.right, lessThan(screen.width / 2));
      }

      await tester.pumpWidget(const SizedBox());
    });
  }

  // Issue #1804: the double-tap skip held every OSD button back until its
  // timeout ran out.
  testWidgets('a mobile OSD button answers its tap at once', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: const VideoPlayerScreen(),
      ),
    );
    await tester.pump();

    await tester.tap(find.byIcon(Icons.audiotrack_outlined));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    expect(find.text('Audio Track'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('keeps the audio button in a Watch Party', (tester) async {
    GetIt.instance.registerSingleton<SiloWatchPartyManager>(_InParty(manager));
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: const VideoPlayerScreen(),
      ),
    );
    await tester.pump();

    expect(find.byIcon(Icons.audiotrack_outlined), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a mobile surface tap still waits out a double-tap skip', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: const VideoPlayerScreen(),
      ),
    );
    await tester.pump();
    expect(find.byType(Slider), findsOneWidget);

    await tester.tapAt(const Offset(100, 300));
    await tester.pump(const Duration(milliseconds: 100));
    expect(
      find.byType(Slider),
      findsOneWidget,
      reason: 'a second tap could still make it a skip',
    );
    await tester.pump(kDoubleTapTimeout);
    expect(find.byType(Slider), findsNothing);

    await tester.tapAt(const Offset(700, 300));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tapAt(const Offset(700, 300));
    await tester.pump();
    expect(find.text('30 seconds'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    expect(
      find.byType(Slider),
      findsNothing,
      reason: 'a double tap leaves the controls as they were',
    );

    await tester.pumpWidget(const SizedBox());
  });

  group('an iOS player left in the background', () {
    Future<void> background(WidgetTester tester) async {
      for (final state in [
        AppLifecycleState.inactive,
        AppLifecycleState.hidden,
        AppLifecycleState.paused,
      ]) {
        tester.binding.handleAppLifecycleStateChanged(state);
      }
      await tester.pump();
    }

    Future<void> foreground(WidgetTester tester) async {
      for (final state in [
        AppLifecycleState.hidden,
        AppLifecycleState.inactive,
        AppLifecycleState.resumed,
      ]) {
        tester.binding.handleAppLifecycleStateChanged(state);
      }
      // Coming back through hidden asks for picture in picture again, which
      // waits a moment before giving up.
      await tester.pump(const Duration(milliseconds: 300));
    }

    Future<void> playing(WidgetTester tester, {required bool paused}) async {
      await mountRoutedPlayer(tester);
      manager.state.setDuration(const Duration(minutes: 40));
      manager.state.setPosition(const Duration(minutes: 12));
      manager.state.setPlaying(!paused);
      await tester.pump();
    }

    testWidgets('closes once it has sat paused for a while', (tester) async {
      await playing(tester, paused: true);
      await background(tester);

      await tester.pump(const Duration(seconds: 14));
      expect(manager.stopCalls, 0, reason: 'a quick app switch keeps it');
      await tester.pump(const Duration(seconds: 2));
      expect(manager.stopCalls, 1);

      await foreground(tester);
      await tester.pumpAndSettle();
      expect(find.byType(VideoPlayerScreen), findsNothing);
    }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));

    testWidgets('leaves playing video alone', (tester) async {
      await playing(tester, paused: false);
      await background(tester);

      await tester.pump(const Duration(seconds: 20));
      expect(manager.stopCalls, 0);
      await foreground(tester);
      await tester.pumpWidget(const SizedBox());
    }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));
  });

  testWidgets('a quick seek doesn\'t carry over to the next queued item', (
    tester,
  ) async {
    const repeated = AggregatedItem(
      id: 'same',
      serverId: 'fixture',
      rawData: {'Id': 'same', 'Type': 'Movie'},
    );
    manager.queueService.setQueue([repeated, repeated]);
    await mountPlayer(tester);
    manager.state.setDuration(const Duration(hours: 2));
    manager.state.setPosition(const Duration(minutes: 30));
    manager.state.setPlaying(true);
    await tester.pump();
    await tester.pump(const Duration(seconds: 10));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump(const Duration(milliseconds: 100));
    expect(manager.seeks.last, const Duration(minutes: 30, seconds: 30));
    manager.queueService.jumpTo(1);
    manager.state.setPosition(Duration.zero);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(manager.seeks.last, const Duration(seconds: 30));
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('quick skips each move a full step', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: const VideoPlayerScreen(),
      ),
    );
    manager.state.setDuration(const Duration(hours: 2));
    manager.state.setPosition(const Duration(minutes: 30));
    manager.state.setPlaying(true);
    await tester.pump();
    await tester.pump(const Duration(seconds: 10));

    // The fake player never reports where a seek landed, like a real one in
    // the moment after it.
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump(const Duration(milliseconds: 300));
    }
    expect(manager.seeks, const [
      Duration(minutes: 30, seconds: 30),
      Duration(minutes: 31),
      Duration(minutes: 31, seconds: 30),
    ]);

    manager.state.setPosition(const Duration(minutes: 31, seconds: 30));
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.pump();
    expect(manager.seeks.last, const Duration(minutes: 31, seconds: 20));

    // A seek that never lands stops counting after a moment.
    await tester.pump(const Duration(seconds: 3));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(manager.seeks.last, const Duration(minutes: 32));

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a sideways swipe seeks only with the controls hidden', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: const VideoPlayerScreen(),
      ),
    );
    manager.state.setDuration(const Duration(hours: 2));
    manager.state.setPosition(const Duration(minutes: 30));
    manager.state.setPlaying(true);
    await tester.pump();

    expect(find.byType(Slider), findsOneWidget);
    await tester.timedDragFrom(
      const Offset(200, 300),
      const Offset(240, 0),
      const Duration(milliseconds: 300),
    );
    await tester.pump();
    expect(manager.seeks, isEmpty, reason: 'the seek bar is up');

    await tester.pump(const Duration(seconds: 10));
    expect(find.byType(Slider), findsNothing);

    final finger = await tester.startGesture(const Offset(200, 300));
    await finger.moveBy(const Offset(40, 0));
    await tester.pump();
    // A sweep across the 800 wide screen covers a twelfth of two hours.
    await finger.moveBy(const Offset(200, 0));
    await tester.pump();
    expect(find.text('32:30 / 2:00:00   +2:30'), findsOneWidget);
    expect(manager.seeks, isEmpty, reason: 'the seek waits for the release');

    await finger.moveBy(const Offset(-300, 0));
    await tester.pump();
    expect(find.text('28:45 / 2:00:00   -1:15'), findsOneWidget);

    await finger.up();
    await tester.pump();
    expect(manager.seeks, [const Duration(minutes: 28, seconds: 45)]);
    expect(find.textContaining('2:00:00'), findsNothing);
    expect(find.byType(Slider), findsNothing);

    // Lets the commit stop waiting for the player to land.
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpWidget(const SizedBox());
  });

  // Issue #1804: the button also waited out the debounce meant for a
  // buffering blip after a pause the viewer asked for.
  testWidgets('a pause the viewer asked for shows play at once', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: const VideoPlayerScreen(),
      ),
    );
    await tester.pump();
    // The playing stream delivers after the first frame, so the rebuild
    // lands on the second.
    Future<void> setPlaying(bool playing) async {
      manager.state.setPlaying(playing);
      await tester.pump();
      await tester.pump();
    }

    await setPlaying(true);
    expect(find.byIcon(Icons.pause_rounded), findsOneWidget);

    await setPlaying(false);
    expect(
      find.byIcon(Icons.pause_rounded),
      findsOneWidget,
      reason: 'a drop nobody asked for waits in case it is a blip',
    );
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.byIcon(Icons.pause_rounded), findsNothing);

    await setPlaying(true);
    await manager.pause();
    await setPlaying(false);
    expect(find.byIcon(Icons.pause_rounded), findsNothing);
    expect(find.byIcon(Icons.play_arrow_rounded), findsWidgets);

    // An engine that reports its own intent is believed over the manager.
    await manager.resume();
    await setPlaying(true);
    manager.state.setPlayWhenReady(false);
    await setPlaying(false);
    expect(find.byIcon(Icons.pause_rounded), findsNothing);

    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a cast from the player plays the version on screen', (
    tester,
  ) async {
    final cast = GetIt.instance<CastService>() as _Cast;
    manager.queueService.setQueue([
      const AggregatedItem(
        id: 'movie',
        serverId: 'server',
        rawData: {'Id': 'movie', 'Type': 'Movie'},
      ),
    ]);
    manager.resolution = StreamResolutionResult(
      streamUrl: 'http://server/stream',
      mediaSourceId: 'version-4k',
      playMethod: StreamPlayMethod.directPlay,
    );
    manager.subtitleIndex = 3;
    await mountPlayer(tester);
    manager.state.setDuration(const Duration(minutes: 10));
    manager.state.setPosition(const Duration(seconds: 20));
    manager.state.setPlaying(true);
    await tester.pump();

    await tester.tap(find.byIcon(Icons.cast));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Living Room'));
    await tester.pump();
    manager.state.setPlaying(false);
    await tester.pumpAndSettle();

    final selection = cast.selections.single;
    expect(selection.item.id, 'movie');
    expect(selection.mediaSourceId, 'version-4k');
    expect(selection.pinMediaSource, isFalse);
    expect(selection.subtitleStreamIndex, 3);
    expect(selection.startPositionTicks, 20 * 10000000);

    await tester.pumpWidget(const SizedBox());
  });

  // Issue #1869: after a cast took over, the player's controls still drove
  // the paused copy on the phone.
  testWidgets('once cast, the controls drive the receiver', (tester) async {
    final cast = GetIt.instance<CastService>() as _Cast;
    manager.queueService.setQueue([
      const AggregatedItem(
        id: 'movie',
        serverId: 'server',
        rawData: {'Id': 'movie', 'Type': 'Movie'},
      ),
    ]);
    await mountPlayer(tester);
    manager.state.setDuration(const Duration(minutes: 10));
    manager.state.setPosition(const Duration(seconds: 20));
    manager.state.setPlaying(true);
    await tester.pump();

    await tester.tap(find.byIcon(Icons.cast));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Living Room'));
    await tester.pump();
    expect(manager.transport, ['pause'], reason: 'the phone hands off');
    expect(cast.selections.single.startPositionTicks, 20 * 10000000);
    manager.state.setPlaying(false);
    await tester.pumpAndSettle();
    expect(find.text('Casting to Google Cast'), findsOneWidget);

    cast.remoteStateNotifier.value = 'playing';
    cast.remotePositionNotifier.value = 60 * 10000000;
    await tester.pump();
    await tester.tap(find.byIcon(Icons.pause_rounded));
    await tester.pump();
    expect(cast.calls, ['pause']);

    cast.remoteStateNotifier.value = 'paused';
    await tester.pump();
    await tester.tap(find.byIcon(Icons.play_arrow_rounded).first);
    await tester.pump();
    expect(cast.calls, ['pause', 'play']);

    await tester.tapAt(const Offset(700, 300));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tapAt(const Offset(700, 300));
    await tester.pump();
    expect(cast.calls.last, 'seek 90s', reason: 'skips start from the cast');

    cast.activeKindNotifier.value = null;
    await tester.pumpAndSettle();
    expect(find.text('Casting to Google Cast'), findsNothing);
    expect(manager.hasTransportInterceptor, isFalse);

    await tester.pumpWidget(const SizedBox());
  });

  // Issue #985: a click plays or pauses at once and a double-click toggles
  // fullscreen, putting back what its first click did to playback.
  testWidgets('desktop click pauses and double-click toggles fullscreen', (
    tester,
  ) async {
    final calls = <MethodCall>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('window_manager'),
      (call) async {
        calls.add(call);
        if (call.method == 'isVisible') return true;
        return call.method.startsWith('is') ? false : null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        const MethodChannel('window_manager'),
        null,
      ),
    );

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: const VideoPlayerScreen(),
      ),
    );
    manager.state.setPlaying(true);
    await tester.pump();
    await tester.pump(const Duration(seconds: 10));
    expect(find.byType(Slider), findsNothing);

    await tester.tapAt(const Offset(100, 300));
    await tester.pump();
    expect(manager.transport, ['pause']);
    expect(find.byType(Slider), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    expect(calls.where((c) => c.method == 'setFullScreen'), isEmpty);

    manager.transport.clear();
    await tester.tapAt(const Offset(100, 300));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tapAt(const Offset(100, 300));
    await tester.pumpAndSettle();
    expect(manager.transport, ['pause', 'resume']);
    expect(
      calls.where((c) => c.method == 'setFullScreen').map((c) => c.arguments),
      [
        {'isFullScreen': true},
      ],
    );

    await tester.pumpWidget(const SizedBox());
  }, variant: TargetPlatformVariant.only(TargetPlatform.windows));

  // Issue #1305: off TV the transport sits where the paused description card
  // goes, so the card waits for the controls, which still hide while paused.
  group('play buttons', () {
    double playButtonY(WidgetTester tester) =>
        tester.getCenter(find.byIcon(Icons.play_arrow_rounded)).dy;

    testWidgets('sit in the middle of the video by default', (tester) async {
      await mountPlayer(tester);
      final height = tester.view.physicalSize.height / tester.view.devicePixelRatio;
      expect(find.byIcon(Icons.play_arrow_rounded), findsOneWidget);
      expect(playButtonY(tester), closeTo(height / 2, height * 0.1));
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('dock into the bottom bar when set to', (tester) async {
      await GetIt.instance<UserPreferences>().set(
        UserPreferences.playerTransportPosition,
        PlayerTransportPosition.docked,
      );
      await mountPlayer(tester);
      final height = tester.view.physicalSize.height / tester.view.devicePixelRatio;
      expect(find.byIcon(Icons.play_arrow_rounded), findsOneWidget);
      expect(playButtonY(tester), greaterThan(height * 0.75));
      await tester.pumpWidget(const SizedBox());
    });
  });

  group('paused description card', () {
    Future<void> pumpPlayer(WidgetTester tester) async {
      await GetIt.instance<UserPreferences>().set(
        UserPreferences.showDescriptionOnPause,
        true,
      );
      manager.queueService.setQueue([
        {'Name': 'Movie', 'Overview': 'A quiet story.'},
      ]);
      manager.bringup = const PlaybackBringupState(
        phase: PlaybackBringupPhase.ready,
      );
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: const [Locale('en')],
          home: const VideoPlayerScreen(),
        ),
      );
      await tester.pump();
    }

    double cardOpacity(WidgetTester tester) => tester
        .widget<AnimatedOpacity>(
          find
              .ancestor(
                of: find.text('A quiet story.'),
                matching: find.byType(AnimatedOpacity),
              )
              .first,
        )
        .opacity;

    testWidgets('waits for the controls to hide', (tester) async {
      await pumpPlayer(tester);
      expect(find.byType(Slider), findsOneWidget);
      expect(cardOpacity(tester), 0);

      await tester.pump(const Duration(seconds: 10));
      expect(find.byType(Slider), findsNothing);
      expect(cardOpacity(tester), 1);

      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('waits for the controls to hide on a TV too', (tester) async {
      PlatformDetection.setTvMode(true);
      addTearDown(() => PlatformDetection.setTvMode(false));
      await pumpPlayer(tester);
      expect(cardOpacity(tester), 0);

      await tester.pump(const Duration(seconds: 10));
      expect(cardOpacity(tester), 1);
      expect(find.text('PAUSED'), findsOneWidget);

      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('keeps its size whatever the text scale', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await pumpPlayer(tester);
      await tester.pump(const Duration(seconds: 10));

      final paused = tester.widget<RichText>(
        find.descendant(
          of: find.text('PAUSED'),
          matching: find.byType(RichText),
        ),
      );
      expect(paused.textScaler, TextScaler.noScaling);

      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('shows as soon as playback pauses', (tester) async {
      await pumpPlayer(tester);
      manager.state.setPlaying(true);
      await tester.pump();
      await tester.pump();
      expect(find.byType(Slider), findsOneWidget);

      // A drop the viewer didn't ask for reads as a pause after 200 ms.
      manager.state.setPlaying(false);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byType(Slider), findsNothing);
      expect(cardOpacity(tester), 1);

      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('stays away while the video loads or buffers', (tester) async {
      await pumpPlayer(tester);
      await tester.pump(const Duration(seconds: 10));
      expect(cardOpacity(tester), 1);

      Future<void> setBuffering(bool buffering) async {
        manager.state.setBuffering(buffering);
        await tester.pump();
        await tester.pump();
      }

      await setBuffering(true);
      expect(cardOpacity(tester), 0);
      await setBuffering(false);
      expect(cardOpacity(tester), 1);

      // A seek while paused buffers too, and the card stays up through it.
      await manager.pause();
      await setBuffering(true);
      expect(cardOpacity(tester), 1);

      manager.beginPlaybackPreparation();
      await tester.pump();
      await tester.pump();
      expect(cardOpacity(tester), 0);

      await tester.pumpWidget(const SizedBox());
    });
  });

  // Issue #1305: with the controls hidden, a keyboard seek only shows how far
  // it went.
  testWidgets('arrow keys seek without bringing the controls up', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: const VideoPlayerScreen(),
      ),
    );
    manager.state.setPlaying(true);
    await tester.pump();
    await tester.pump(const Duration(seconds: 10));
    expect(find.byType(Slider), findsNothing);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(find.byType(Slider), findsNothing);
    expect(find.text('30 seconds'), findsOneWidget);

    await tester.pump(const Duration(seconds: 1));
    expect(find.text('30 seconds'), findsNothing);

    await tester.pumpWidget(const SizedBox());
  }, variant: TargetPlatformVariant.only(TargetPlatform.windows));

  // Issue #2111: the remote's own subtitle and audio buttons open those menus,
  // and a second press closes them.
  group('remote subtitle and audio buttons', () {
    setUp(() => PlatformDetection.setTvMode(true));
    tearDown(() => PlatformDetection.setTvMode(false));

    Future<void> mountEpisode(
      WidgetTester tester,
      List<Map<String, Object>> streams,
    ) async {
      manager.queueService.setQueue([
        AggregatedItem(
          id: 'ep1',
          serverId: 'server',
          rawData: {'Id': 'ep1', 'Type': 'Episode', 'MediaStreams': streams},
        ),
      ]);
      await mountPlayer(tester);
    }

    testWidgets('open their menus and close them again', (tester) async {
      await mountEpisode(tester, [
        {'Type': 'Audio', 'Index': 1},
        {'Type': 'Subtitle', 'Index': 2},
      ]);

      await tester.sendKeyEvent(LogicalKeyboardKey.closedCaptionToggle);
      await tester.pumpAndSettle();
      expect(find.text('Subtitle Track'), findsOneWidget);

      await tester.sendKeyEvent(LogicalKeyboardKey.closedCaptionToggle);
      await tester.pumpAndSettle();
      expect(find.text('Subtitle Track'), findsNothing);

      // The test keyboard has no physical key for it, so any stands in.
      await tester.sendKeyEvent(
        LogicalKeyboardKey.mediaAudioTrack,
        physicalKey: PhysicalKeyboardKey.f12,
      );
      await tester.pumpAndSettle();
      expect(find.text('Audio Track'), findsOneWidget);

      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('the subtitle one does nothing with no subtitles', (
      tester,
    ) async {
      await mountEpisode(tester, [
        {'Type': 'Audio', 'Index': 1},
      ]);

      await tester.sendKeyEvent(LogicalKeyboardKey.closedCaptionToggle);
      await tester.pumpAndSettle();
      expect(find.text('Subtitle Track'), findsNothing);

      await tester.pumpWidget(const SizedBox());
    });
  });

  // Issue #1335: S, or Enter while the skip button shows, skips the intro.
  for (final key in [LogicalKeyboardKey.keyS, LogicalKeyboardKey.enter]) {
    testWidgets('${key.keyLabel} skips the intro on offer', (tester) async {
      client.items.segments = [
        segmentJson(id: 'intro', type: 'Intro', startMs: 0, endMs: 90000),
      ];
      manager.queueService.setQueue([
        AggregatedItem(
          id: 'ep1',
          serverId: 'server',
          rawData: const {'Id': 'ep1', 'Type': 'Episode'},
        ),
      ]);
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: const [Locale('en')],
          home: const VideoPlayerScreen(),
        ),
      );
      manager.state.setPlaying(true);
      await tester.pump();
      await tester.pump(const Duration(seconds: 10));
      expect(find.byType(Slider), findsNothing);

      manager.state.setPosition(const Duration(seconds: 5));
      await tester.pump();
      await tester.pump();
      expect(find.textContaining('Skip'), findsOneWidget);

      await tester.sendKeyEvent(key);
      await tester.pump();
      expect(manager.seeks, [const Duration(seconds: 90)]);
      expect(manager.transport, isEmpty);

      await tester.pumpWidget(const SizedBox());
    }, variant: TargetPlatformVariant.only(TargetPlatform.windows));
  }

  // With nothing queued after it, skipping the credits closed the player even
  // when they end well before the file does, so a scene after them was never
  // shown.
  testWidgets('an automatic credits skip plays what follows the credits', (
    tester,
  ) async {
    await GetIt.instance<UserPreferences>().set(
      UserPreferences.mediaSegmentActions,
      'outro:skip',
    );
    client.items.segments = [
      segmentJson(id: 'credits', type: 'Outro', startMs: 3000, endMs: 4000),
      segmentJson(id: 'end', type: 'Outro', startMs: 12000, endMs: 15000),
    ];
    manager.queueService.setQueue([
      AggregatedItem(
        id: 'ep1',
        serverId: 'server',
        rawData: <String, dynamic>{'Id': 'ep1', 'Type': 'Episode'},
      ),
    ]);
    await mountRoutedPlayer(tester);
    manager.state.setDuration(const Duration(seconds: 20));

    manager.state.setPosition(const Duration(milliseconds: 3500));
    await tester.pump();
    expect(manager.seeks, [const Duration(seconds: 4)]);
    expect(manager.stopCalls, 0);
    expect(find.byType(VideoPlayerScreen), findsOneWidget);

    // Credits that end 5 seconds before the end still close the player.
    manager.state.setPosition(const Duration(milliseconds: 12500));
    await tester.pumpAndSettle();
    expect(manager.seeks, [const Duration(seconds: 4)]);
    expect(find.byType(VideoPlayerScreen), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Skip on the credits plays what follows them', (tester) async {
    PlatformDetection.setTvMode(true);
    addTearDown(() => PlatformDetection.setTvMode(false));
    client.items.segments = [
      segmentJson(id: 'credits', type: 'Outro', startMs: 3000, endMs: 6000),
    ];
    manager.queueService.setQueue([
      AggregatedItem(
        id: 'ep1',
        serverId: 'server',
        rawData: <String, dynamic>{'Id': 'ep1', 'Type': 'Episode'},
      ),
    ]);
    await mountRoutedPlayer(tester);
    manager.state.setDuration(const Duration(seconds: 12));

    manager.state.setPosition(const Duration(milliseconds: 3500));
    await tester.pump();
    await tester.pump();
    expect(find.byType(SkipSegmentOverlay), findsOneWidget);

    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.pumpAndSettle();
    expect(manager.seeks, [const Duration(seconds: 6)]);
    expect(manager.stopCalls, 0);
    expect(find.byType(VideoPlayerScreen), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  group('Quick Subtitle Toggle', () {
    // Plays with English and French subtitles and the controls hidden.
    Future<void> playWithSubtitles(WidgetTester tester) async {
      final prefs = GetIt.instance<UserPreferences>();
      await prefs.set(UserPreferences.defaultSubtitleLanguage, 'fre');
      manager.resolution = StreamResolutionResult(
        streamUrl: 'http://server/stream',
        mediaSourceId: 'source',
        playMethod: StreamPlayMethod.directPlay,
        mediaStreams: const [
          {
            'Type': 'Subtitle',
            'Index': 3,
            'Language': 'eng',
            'DisplayTitle': 'English',
          },
          {
            'Type': 'Subtitle',
            'Index': 4,
            'Language': 'fre',
            'DisplayTitle': 'French',
          },
        ],
      );
      await mountPlayer(tester);
      manager.state.setPlaying(true);
      await tester.pump();
      await tester.pump(const Duration(seconds: 10));
      expect(find.byType(Slider), findsNothing);
    }

    Future<void> press(WidgetTester tester, LogicalKeyboardKey key) async {
      await tester.sendKeyEvent(key);
      await tester.pump();
    }

    testWidgets('on TV, Up toggles subtitles without the controls', (
      tester,
    ) async {
      PlatformDetection.setTvMode(true);
      addTearDown(() => PlatformDetection.setTvMode(false));
      await GetIt.instance<UserPreferences>().set(
        UserPreferences.quickSubtitleToggle,
        true,
      );
      await playWithSubtitles(tester);

      await press(tester, LogicalKeyboardKey.arrowUp);
      expect(manager.subtitleChanges, [4]);
      expect(find.text('Subtitles: French'), findsOneWidget);

      await press(tester, LogicalKeyboardKey.arrowUp);
      expect(find.text('Subtitles: Off'), findsOneWidget);

      // Coming back on brings the track that was turned off.
      manager.subtitleIndex = 3;
      await press(tester, LogicalKeyboardKey.arrowUp);
      await press(tester, LogicalKeyboardKey.arrowUp);
      expect(manager.subtitleChanges, [4, -1, -1, 3]);
      expect(find.byType(Slider), findsNothing);

      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('a duplicate occurrence uses its default subtitle track', (
      tester,
    ) async {
      PlatformDetection.setTvMode(true);
      PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
      addTearDown(() {
        PlatformDetection.setTvMode(false);
        PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
      });
      await GetIt.instance<UserPreferences>().set(
        UserPreferences.quickSubtitleToggle,
        true,
      );
      final entry = playlistEntry('a');
      manager.queueService.setQueue([entry, entry]);
      manager.subtitleIndex = 3;
      await playWithSubtitles(tester);
      await press(tester, LogicalKeyboardKey.arrowUp);
      manager.queueService.jumpTo(1);
      await tester.pump();
      await press(tester, LogicalKeyboardKey.arrowUp);
      expect(manager.subtitleChanges, [-1, 4]);
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('a shuffle or repeat change keeps the track Up turned off', (
      tester,
    ) async {
      PlatformDetection.setTvMode(true);
      PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
      addTearDown(() {
        PlatformDetection.setTvMode(false);
        PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
      });
      await GetIt.instance<UserPreferences>().set(
        UserPreferences.quickSubtitleToggle,
        true,
      );
      manager.queueService.setQueue([playlistEntry('a'), playlistEntry('b')]);
      manager.subtitleIndex = 3;
      await playWithSubtitles(tester);

      await press(tester, LogicalKeyboardKey.arrowUp);
      expect(manager.subtitleChanges, [-1]);
      manager.toggleShuffle();
      manager.toggleRepeat();
      await tester.pump();
      await tester.pump();
      await press(tester, LogicalKeyboardKey.arrowUp);
      await tester.pump();
      // The English track comes back, not the French default.
      expect(manager.subtitleChanges, [-1, 3]);

      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('on TV with the setting off, Up still shows the controls', (
      tester,
    ) async {
      PlatformDetection.setTvMode(true);
      addTearDown(() => PlatformDetection.setTvMode(false));
      await playWithSubtitles(tester);

      await press(tester, LogicalKeyboardKey.arrowUp);
      expect(find.byType(Slider), findsOneWidget);
      expect(manager.subtitleChanges, isEmpty);
      // Focusing the seek bar retries a moment later.
      await tester.pump(const Duration(seconds: 1));

      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('a short CC press toggles and holding CC opens the picker', (
      tester,
    ) async {
      PlatformDetection.setTvMode(true);
      addTearDown(() => PlatformDetection.setTvMode(false));
      await GetIt.instance<UserPreferences>().set(
        UserPreferences.quickSubtitleToggle,
        true,
      );
      await playWithSubtitles(tester);

      await press(tester, LogicalKeyboardKey.closedCaptionToggle);
      expect(manager.subtitleChanges, [4]);

      await tester.sendKeyDownEvent(LogicalKeyboardKey.closedCaptionToggle);
      await tester.pump(const Duration(milliseconds: 500));
      await tester.sendKeyUpEvent(LogicalKeyboardKey.closedCaptionToggle);
      await tester.pumpAndSettle();
      expect(manager.subtitleChanges, [4]);
      expect(find.byType(Dialog), findsOneWidget);

      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('with the setting off, C turns subtitles off as before', (
      tester,
    ) async {
      await playWithSubtitles(tester);
      manager.subtitleIndex = 3;

      await press(tester, LogicalKeyboardKey.keyC);
      expect(manager.subtitleChanges, [-1]);
      expect(find.byType(Slider), findsOneWidget);
      expect(find.text('Subtitles: Off'), findsNothing);

      await tester.pumpWidget(const SizedBox());
    });
  });
}
