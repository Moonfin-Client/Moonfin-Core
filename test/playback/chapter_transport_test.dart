import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:playback_core/playback_core.dart';

class _TestBackend extends Fake implements PlayerBackend {
  final List<Duration> seeks = <Duration>[];
  int stopCalls = 0;
  Duration currentPosition = Duration.zero;

  @override
  Duration get position => currentPosition;

  @override
  bool get isPlaying => true;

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
  Future<void> seekTo(Duration position) async {
    seeks.add(position);
    currentPosition = position;
  }

  @override
  Future<void> stop() async {
    stopCalls++;
  }
}

const _chapters = [
  Duration.zero,
  Duration(minutes: 5),
  Duration(minutes: 10),
];

void main() {
  late _TestBackend backend;
  late PlaybackManager manager;

  setUp(() {
    backend = _TestBackend();
    manager = PlaybackManager()..setBackend(backend);
    manager.state.setDuration(const Duration(minutes: 20));
  });

  test('a movie behind an intro still steps to its next chapter', () async {
    manager.queueService.setQueue([
      const {'Id': 'intro', '__moonfinIsPreroll': true},
      const {'Id': 'movie', 'Type': 'Movie'},
    ], startIndex: 1);
    manager.setChapterStarts(_chapters);
    manager.state.setPosition(const Duration(minutes: 2));

    await manager.next();

    expect(backend.seeks, [const Duration(minutes: 5)]);
  });

  group('a movie queued with others skips its chapters', () {
    Future<void> press(
      Future<void> Function() button, {
      required int from,
      required Duration at,
    }) async {
      manager.queueService.setQueue(['a', 'b'], startIndex: from);
      manager.setChapterStarts(_chapters);
      manager.state.setPosition(at);
      // The fake backend can't start the item the queue moves to.
      try {
        await button();
      } catch (_) {}
    }

    test('next goes to the next movie', () async {
      await press(manager.next, from: 0, at: const Duration(minutes: 2));

      expect(manager.queueService.currentIndex, 1);
    });

    test('next runs the last movie to its end', () async {
      await press(manager.next, from: 1, at: const Duration(minutes: 2));

      expect(backend.seeks, [const Duration(minutes: 20)]);
    });

    test('previous restarts it, then goes back one', () async {
      await press(manager.previous, from: 1, at: const Duration(minutes: 7));
      expect(backend.seeks, [Duration.zero]);
      expect(manager.queueService.currentIndex, 1);

      await press(manager.previous, from: 1, at: const Duration(seconds: 2));
      expect(manager.queueService.currentIndex, 0);
    });
  });

  test('previous steps back through chapters', () async {
    manager.queueService.setQueue(['a'], startIndex: 0);
    manager.setChapterStarts(_chapters);
    manager.state.setPosition(const Duration(minutes: 7));

    await manager.previous();

    expect(backend.seeks, [const Duration(minutes: 5)]);
  });

  test('past the last chapter with nothing next it runs to the end', () async {
    manager.queueService.setQueue(['only'], startIndex: 0);
    manager.setChapterStarts(_chapters);
    manager.state.setPosition(const Duration(minutes: 12));

    await manager.next();

    expect(backend.seeks, [const Duration(minutes: 20)]);
    expect(backend.stopCalls, 0);
  });

  // The button is always on screen now, so the chapterless case has to reach
  // the same ending rather than stopping on a dead player.
  test('a lone item with no chapters runs to the end too', () async {
    manager.queueService.setQueue(['only'], startIndex: 0);
    manager.state.setPosition(const Duration(minutes: 12));

    await manager.next();

    expect(backend.seeks, [const Duration(minutes: 20)]);
    expect(backend.stopCalls, 0);
  });

  // Play Next and the media session mean the next item however far into a
  // chapter the position sits.
  test('nextInQueue ignores chapters', () async {
    manager.queueService.setQueue(['only'], startIndex: 0);
    manager.setChapterStarts(_chapters);
    manager.state.setPosition(const Duration(minutes: 2));

    await manager.nextInQueue();

    expect(backend.seeks, [const Duration(minutes: 20)]);
  });

  // A track or quality switch restarts the same item without a queue change,
  // and the chapters have to survive it.
  test('a mid-item restart keeps the chapters', () async {
    manager.queueService.setQueue(['movie'], startIndex: 0);
    manager.setChapterStarts(_chapters);

    try {
      await manager.startQueuedPlayback();
    } catch (_) {}
    backend.seeks.clear();
    manager.state.setPosition(const Duration(minutes: 2));

    await manager.next();

    expect(
      backend.seeks,
      [const Duration(minutes: 5)],
      reason: 'a restart mid item dropped back to queue stepping',
    );
  });

  group('an episode skips its chapters', () {
    const episode = <String, dynamic>{'Id': 'e1', 'Type': 'Episode'};

    test('next goes past them', () async {
      manager.queueService.setQueue([episode], startIndex: 0);
      manager.setChapterStarts(_chapters);
      manager.state.setPosition(const Duration(minutes: 2));

      await manager.next();

      expect(backend.seeks, [const Duration(minutes: 20)]);
    });

    test('previous restarts it', () async {
      manager.queueService.setQueue([episode], startIndex: 0);
      manager.setChapterStarts(_chapters);
      manager.state.setPosition(const Duration(minutes: 7));

      await manager.previous();

      expect(backend.seeks, [Duration.zero]);
    });

    test('when queued as an app item', () async {
      manager.queueService.setQueue([
        AggregatedItem(id: 'e1', serverId: 'server', rawData: episode),
      ], startIndex: 0);
      manager.setChapterStarts(_chapters);
      manager.state.setPosition(const Duration(minutes: 2));

      await manager.next();

      expect(backend.seeks, [const Duration(minutes: 20)]);
    });
  });

  // One manager serves the audio screens too, and they never set chapters.
  test('chapter starts do not outlive the item they were set for', () async {
    manager.queueService.setQueue(['movie'], startIndex: 0);
    manager.setChapterStarts(_chapters);
    manager.state.setPosition(const Duration(minutes: 2));

    // The fake backend can't finish a real start, but the queue has moved
    // on, and that is what the starts are keyed to.
    manager.queueService.setQueue(['song'], startIndex: 0);
    try {
      await manager.playFromQueue(0);
    } catch (_) {}
    backend.seeks.clear();
    manager.state.setPosition(const Duration(minutes: 2));

    await manager.next();

    expect(
      backend.seeks,
      isNot(contains(const Duration(minutes: 5))),
      reason: 'a song stepped to the last movie chapter',
    );
  });
}
