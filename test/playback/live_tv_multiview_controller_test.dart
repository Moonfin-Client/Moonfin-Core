import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/playback/multiview/multiview_controller.dart';
import 'package:moonfin/playback/multiview/multiview_player.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../support/multiview_fakes.dart';

class _ThemeMusic implements AudioOwnable {
  final revoked = <RevokeReason>[];
  void Function()? onRevoked;

  @override
  AudioProducer get audioProducerId => AudioProducer.themeMusic;

  @override
  Future<void> onAudioRevoked(RevokeReason reason) async {
    // As long as a fade out takes.
    await Future<void>.delayed(const Duration(milliseconds: 100));
    revoked.add(reason);
    onRevoked?.call();
  }
}

class _SlowOwner implements AudioOwnable {
  @override
  AudioProducer get audioProducerId => AudioProducer.themeMusic;

  @override
  Future<void> onAudioRevoked(RevokeReason reason) =>
      Future<void>.delayed(const Duration(seconds: 1));
}

void main() {
  /// Runs [body] with [count] channels up, then closes everything and checks
  /// that each stream the server opened came back exactly once.
  void multiview(
    String description,
    void Function(FakeAsync async, MultiviewHarness h) body, {
    int count = 4,
    int tuners = 4,
    bool directPlay = true,
    StreamPlayMethod method = StreamPlayMethod.directStream,
  }) {
    test(description, () {
      fakeAsync((async) {
        final h = MultiviewHarness(tuners: tuners, directPlay: directPlay);
        h.server.method = method;
        for (var i = 1; i <= count; i++) {
          h.controller.add(channel('$i'));
        }
        async.elapse(const Duration(seconds: 1));
        body(async, h);

        for (final hold in h.server.holds.values) {
          if (!hold.isCompleted) hold.complete();
        }
        var closed = false;
        unawaited(h.controller.closeAll().then((_) => closed = true));
        async.elapse(const Duration(seconds: 30));
        expect(closed, isTrue);
        expect(h.server.busy, isEmpty, reason: 'leaked a stream');
        expect(h.server.releases.length, h.server.openedChannels.length);
        expect(h.server.releases.values, everyElement(1));
        expect(h.players.map((player) => player.disposals), everyElement(1));
        expect(h.audible, isEmpty);
        h.controller.dispose();
        expect(async.pendingTimers, isEmpty);
      });
    });
  }

  group('tiles', () {
    multiview('four channels play, and a fifth is not added', (async, h) {
      h.controller.add(channel('5'));
      async.elapse(const Duration(seconds: 1));
      expect(h.controller.tiles, hasLength(4));
      expect(
        h.controller.tiles.map((tile) => tile.status),
        everyElement(MultiviewTileStatus.playing),
      );
      expect(h.server.openedChannels, ['1', '2', '3', '4']);
    });

    multiview('a channel already on screen is not opened twice', (async, h) {
      h.controller
        ..add(channel('1'))
        ..change(h.controller.tiles[1], channel('1'));
      async.elapse(const Duration(seconds: 1));
      expect(h.server.openedChannels, ['1', '2']);
    }, count: 2);
  });

  group('sound', () {
    multiview('follows the selected tile and no other', (async, h) {
      expect(h.audible, [h.playerOf(0)]);
      h.controller.select(h.controller.tiles[2]);
      async.flushMicrotasks();
      expect(h.audible, [h.playerOf(2)]);
    });

    multiview('moves on when the selected tile is removed', (async, h) {
      h.controller.remove(h.controller.tiles[0]);
      async.elapse(const Duration(seconds: 1));
      expect(h.audible, [h.playerOf(0)]);
      expect(h.controller.selected!.channel.id, '2');
    });

    multiview('stays off the others while one loads or retries', (async, h) {
      h.server.holds['5'] = Completer<void>();
      h.controller.change(h.controller.tiles[1], channel('5'));
      async.elapse(const Duration(seconds: 1));
      expect(h.controller.tiles[1].status, MultiviewTileStatus.loading);
      expect(h.audible, [h.playerOf(0)]);
      h.playerOf(2).emit(MultiviewPlayerEvent.failed);
      async.elapse(const Duration(seconds: 1));
      expect(h.audible, [h.playerOf(0)]);
    });

    test('is taken from theme music before the first channel opens', () {
      fakeAsync((async) {
        final theme = _ThemeMusic();
        final arbiter = PlaybackArbiter()..register(theme);
        unawaited(arbiter.acquire(AudioProducer.themeMusic));
        async.flushMicrotasks();
        final h = MultiviewHarness(arbiter: arbiter);
        theme.onRevoked = () => h.server.log.add('theme music off');
        h.controller.add(channel('1'));
        async.elapse(const Duration(seconds: 1));
        expect(theme.revoked, [RevokeReason.exclusive]);
        expect(h.server.log.take(2), ['theme music off', 'open 1#1']);
        h.controller.dispose();
        async.elapse(const Duration(seconds: 1));
      });
    });

    multiview('taken by the main player closes every tile', (async, h) {
      var takenOver = false;
      h.controller.onTakenOver = () => takenOver = true;
      unawaited(h.arbiter.acquire(AudioProducer.mainPlayback));
      async.elapse(const Duration(seconds: 1));
      expect(takenOver, isTrue);
      expect(h.server.busy, isEmpty);
    });

    multiview('a tile the server never answers does not hold up the main '
        'player', (async, h) {
      final hold = h.server.holds['2'] = Completer<void>();
      h.controller.add(channel('2'));
      async.elapse(const Duration(seconds: 1));
      var acquired = false;
      unawaited(
        h.arbiter
            .acquire(AudioProducer.mainPlayback)
            .then((_) => acquired = true),
      );
      async.elapse(const Duration(seconds: 6));
      expect(acquired, isTrue);
      expect(h.audible, isEmpty);
      expect(h.server.busy, {'2#2'});
      // The late answer is still given back.
      hold.complete();
      async.elapse(const Duration(seconds: 1));
      expect(h.server.busy, isEmpty);
    }, count: 1);
  });

  group('server streams', () {
    multiview('a change with every tuner busy releases the old channel before '
        'opening the new one', (async, h) {
      expect(h.server.busy, hasLength(4));
      final before = h.server.log.length;
      h.controller.change(h.controller.tiles[1], channel('5'));
      async.elapse(MultiviewTuners.settleTime + const Duration(seconds: 1));
      expect(
        h.server.log
            .skip(before)
            .where((line) => line.contains('#2') || line.contains('#5')),
        ['stop 2#2', 'release 2#2', 'encoder 2#2', 'open 5#5', 'start 5#5'],
      );
      expect(h.controller.tiles[1].status, MultiviewTileStatus.playing);
      expect(h.players.map((player) => player.opens), [1, 2, 1, 1]);
    });

    multiview('a tile added right after a removal waits for its tuner', (
      async,
      h,
    ) {
      h.server.tunerDelay = const Duration(seconds: 2);
      h.controller
        ..remove(h.controller.tiles[0])
        ..add(channel('5'));
      async.elapse(MultiviewTuners.settleTime + const Duration(seconds: 1));
      expect(h.server.log, isNot(contains('refused 5')));
      expect(h.server.openedChannels, ['1', '2', '3', '4', '5']);
      expect(h.controller.tiles.last.channel.id, '5');
      expect(h.controller.tiles.last.status, MultiviewTileStatus.playing);
    });

    multiview(
      'a tuner that is slow to free up is asked for again',
      (async, h) {
        h.server.tunerDelay = const Duration(seconds: 7);
        h.controller.change(h.controller.tiles[1], channel('5'));
        async.elapse(const Duration(seconds: 6));
        expect(h.server.log, contains('refused 5'));
        expect(h.controller.tiles[1].status, MultiviewTileStatus.loading);
        async.elapse(const Duration(seconds: 4));
        expect(h.controller.tiles[1].status, MultiviewTileStatus.playing);
      },
      count: 2,
      tuners: 2,
    );

    multiview('two tiles changed together both let go before either opens', (
      async,
      h,
    ) {
      final hold = h.playerOf(1).stopHold = Completer<void>();
      h.controller
        ..change(h.controller.tiles[0], channel('5'))
        ..change(h.controller.tiles[1], channel('6'));
      async.elapse(const Duration(seconds: 1));
      expect(h.server.openedChannels, ['1', '2']);
      hold.complete();
      async.elapse(const Duration(seconds: 1));
      expect(h.server.openedChannels, ['1', '2', '5', '6']);
    }, count: 2);

    multiview('surfing on before a tune answers keeps only the last channel', (
      async,
      h,
    ) {
      final hold = h.server.holds['5'] = Completer<void>();
      final tile = h.controller.tiles[0];
      h.controller.change(tile, channel('5'));
      async.elapse(MultiviewTuners.settleTime + const Duration(seconds: 1));
      h.controller
        ..change(tile, channel('6'))
        ..change(tile, channel('7'));
      hold.complete();
      async.elapse(MultiviewTuners.settleTime + const Duration(seconds: 1));
      expect(h.server.openedChannels, ['1', '2', '3', '4', '5', '7']);
      expect(h.server.busy, hasLength(4));
      expect(h.server.log, isNot(contains('start 5#5')));
    });

    multiview('a tile closed while its tune is in flight gives it back', (
      async,
      h,
    ) {
      final hold = h.server.holds['2'] = Completer<void>();
      h.controller.add(channel('2'));
      async.elapse(const Duration(seconds: 1));
      h.controller.remove(h.controller.tiles[1]);
      async.elapse(const Duration(seconds: 1));
      expect(h.server.busy, hasLength(2));
      hold.complete();
      async.elapse(const Duration(seconds: 1));
      expect(h.server.busy, {'1#1'});
    }, count: 1);

    multiview('leaving with a tune in flight gives everything back', (
      async,
      h,
    ) {
      h.server.holds['4'] = Completer<void>();
      h.controller.add(channel('4'));
      async.elapse(const Duration(seconds: 1));
    }, count: 3);

    test('leaving before the sound was handed over still finishes', () {
      fakeAsync((async) {
        final arbiter = PlaybackArbiter()..register(_SlowOwner());
        unawaited(arbiter.acquire(AudioProducer.themeMusic));
        async.flushMicrotasks();
        final h = MultiviewHarness(arbiter: arbiter);
        h.controller
          ..add(channel('1'))
          ..add(channel('2'));
        async.flushMicrotasks();
        expect(h.server.openedChannels, isEmpty);

        var closed = false;
        unawaited(h.controller.closeAll().then((_) => closed = true));
        async.elapse(const Duration(seconds: 30));
        expect(closed, isTrue);
        expect(h.server.openedChannels, isEmpty);
        expect(h.players.map((player) => player.disposals), [1, 1]);
      });
    });

    multiview('exit and an immediate return fill every tuner again', (
      async,
      h,
    ) {
      late MultiviewHarness again;
      unawaited(
        h.controller.closeAll().then((_) {
          again = MultiviewHarness(server: h.server);
          for (var i = 1; i <= 4; i++) {
            again.controller.add(channel('$i'));
          }
        }),
      );
      async.elapse(MultiviewTuners.settleTime + const Duration(seconds: 1));
      expect(
        again.controller.tiles.map((tile) => tile.status),
        everyElement(MultiviewTileStatus.playing),
      );
      expect(h.server.busy, hasLength(4));
      expect(h.server.log.where((line) => line.startsWith('refused')), isEmpty);
      again.controller.dispose();
      async.elapse(const Duration(seconds: 1));
    });

    multiview(
      'a directly played channel lets go of the server copy once',
      (async, h) {
        expect(h.server.busy, isEmpty);
        expect(h.server.releases.values, [1, 1]);
      },
      count: 2,
      method: StreamPlayMethod.directPlay,
    );

    multiview('a channel the server passes on keeps its live stream until the '
        'tile closes', (async, h) {
      h.server
        ..method = StreamPlayMethod.directPlay
        ..streamHost = 'http://server';
      h.controller.add(channel('1'));
      async.elapse(const Duration(seconds: 6));
      expect(h.controller.tiles[0].status, MultiviewTileStatus.playing);
      expect(h.server.busy, {'1#1'});
      h.controller.change(h.controller.tiles[0], channel('2'));
      async.elapse(const Duration(seconds: 1));
      expect(h.server.releases, {'1#1': 1});
      expect(h.server.busy, {'2#2'});
    }, count: 0);

    for (final (address, streams, passedOn) in [
      ('http://server/jellyfin', 'http://server/iptv', false),
      ('http://server/jellyfin', 'http://server/jellyfin2/Videos', false),
      ('http://server/jellyfin', 'http://server/jellyfin/Videos', true),
      ('http://server/jellyfin/', 'http://server/jellyfin/Videos', true),
      ('http://server/', 'http://server/Videos', true),
    ]) {
      test('a stream at $streams is ${passedOn ? '' : 'not '}passed on by '
          '$address', () {
        fakeAsync((async) {
          final h = MultiviewHarness(
            server: FakeTvServer()
              ..address = address
              ..method = StreamPlayMethod.directPlay
              ..streamHost = streams,
          );
          h.controller.add(channel('1'));
          async.elapse(const Duration(seconds: 6));
          expect(h.controller.tiles[0].status, MultiviewTileStatus.playing);
          expect(h.server.busy, passedOn ? {'1#1'} : isEmpty);
          h.controller.dispose();
          async.elapse(const Duration(seconds: 1));
          expect(h.server.releases, {'1#1': 1});
        });
      });
    }

    multiview("the stop doesn't wait for the server's copy to close, but the "
        'release does', (async, h) {
      h.server.method = StreamPlayMethod.directPlay;
      final hold = h.server.closeHold = Completer<void>();
      h.controller.add(channel('2'));
      async.elapse(const Duration(seconds: 1));
      var closed = false;
      unawaited(h.controller.closeAll().then((_) => closed = true));
      // An app exit allows two seconds.
      async.elapse(const Duration(milliseconds: 1900));
      expect(h.server.log, contains('stop 2#2'));
      expect(closed, isFalse);
      hold.complete();
      async.elapse(const Duration(milliseconds: 100));
      expect(closed, isTrue);
      expect(h.server.releases['2#2'], 1);
    }, count: 1);

    for (final report in ['start', 'progress']) {
      multiview('a $report report that lands after the stop is followed by '
          'another stop, and the stream is released once', (async, h) {
        final hold = Completer<void>();
        if (report == 'start') {
          h.server.startHold = hold;
          h.controller.add(channel('2'));
        } else {
          h.server.progressHold = hold;
          h.controller.add(channel('2'));
          async.elapse(const Duration(seconds: 5));
        }
        async.elapse(const Duration(seconds: 1));
        h.controller.remove(h.controller.tiles[1]);
        async.elapse(const Duration(seconds: 6));
        expect(h.server.releases['2#2'], 1);
        final before = h.server.log.length;
        hold.complete();
        async.elapse(const Duration(seconds: 1));
        expect(h.server.log.skip(before).where((line) => line.contains('#2')), [
          '$report 2#2',
          'stop 2#2',
        ]);
        expect(h.server.releases['2#2'], 1);
      }, count: 1);
    }

    multiview('a slow start report does not stop a tile that plays on', (
      async,
      h,
    ) {
      final hold = h.server.startHold = Completer<void>();
      h.controller.add(channel('2'));
      async.elapse(const Duration(seconds: 8));
      hold.complete();
      async.elapse(const Duration(seconds: 1));
      expect(h.server.log, isNot(contains('stop 2#2')));
    }, count: 1);

    multiview('a stop the server refuses is logged and not repeated', (
      async,
      h,
    ) {
      h.server.stopFails = true;
      h.controller.remove(h.controller.tiles[1]);
      async.elapse(const Duration(seconds: 10));
      expect(h.server.log.where((line) => line == 'stop 2#2'), hasLength(1));
      expect(h.messages.single, contains('stopping channel 2 failed'));
      h.server.stopFails = false;
    }, count: 2);

    multiview('progress is reported for each tile while it plays', (async, h) {
      async.elapse(const Duration(seconds: 5));
      expect(h.server.log, containsAll(['progress 1#1', 'progress 2#2']));
    }, count: 2);

    multiview('the server hears last of the tile with the sound', (async, h) {
      String lastReport() =>
          h.server.log.lastWhere((line) => line.startsWith('progress'));
      async.elapse(const Duration(seconds: 12));
      expect(lastReport(), 'progress 1#1');
      h.controller.select(h.controller.tiles[1]);
      async.elapse(const Duration(seconds: 6));
      expect(lastReport(), 'progress 2#2');
    }, count: 3);

    multiview('a tile that loses the sound is not reported once more', (
      async,
      h,
    ) {
      final hold = h.server.progressHold = Completer<void>();
      async.elapse(const Duration(seconds: 1));
      h.controller.add(channel('2'));
      // The first tile's report is under way when the second sends its own.
      async.elapse(const Duration(milliseconds: 4500));
      h.server.progressHold = null;
      async.elapse(const Duration(seconds: 1));
      expect(h.server.log, contains('progress 2#2'));
      h.controller.select(h.controller.tiles[1]);
      hold.complete();
      async.elapse(const Duration(milliseconds: 10));
      expect(
        h.server.log.where((line) => line == 'progress 1#1'),
        hasLength(1),
      );
    }, count: 1);

    multiview("the first tile waits for another player's stream, but not "
        'forever', (async, h) {
      final release = Completer<void>();
      unawaited(h.server.tunerUse.waitFor(release.future));
      h.controller.add(channel('1'));
      async.elapse(const Duration(seconds: 6));
      expect(h.server.openedChannels, isEmpty);
      release.complete();
      // Its tuner needs the same time to free up as one of multiview's.
      async.elapse(MultiviewTuners.settleTime - const Duration(seconds: 1));
      expect(h.server.openedChannels, isEmpty);
      async.elapse(const Duration(seconds: 2));
      expect(h.server.openedChannels, ['1']);

      unawaited(h.server.tunerUse.waitFor(Completer<void>().future));
      h.controller.add(channel('2'));
      // The wait for the release is given up after 15 seconds.
      for (var i = 0; i < MultiviewTuners.settleTime.inSeconds + 14; i++) {
        h.playerOf(0).emit(MultiviewPlayerEvent.progress);
        async.elapse(const Duration(seconds: 1));
      }
      expect(h.server.openedChannels, ['1']);
      async.elapse(const Duration(seconds: 2));
      expect(h.server.openedChannels, ['1', '2']);
    }, count: 0);

    multiview("another player's stream counts as held until the server "
        'answers', (async, h) {
      final release = Completer<void>();
      unawaited(h.server.tunerUse.waitFor(release.future));
      for (var i = 0; i < 20; i++) {
        for (final player in h.players) {
          player.emit(MultiviewPlayerEvent.progress);
        }
        async.elapse(const Duration(seconds: 1));
      }
      // Three tiles and that stream take every tuner, so a change waits.
      h.controller.change(h.controller.tiles[1], channel('5'));
      async.elapse(MultiviewTuners.settleTime - const Duration(seconds: 1));
      expect(h.server.openedChannels, ['1', '2', '3']);
      async.elapse(const Duration(seconds: 2));
      expect(h.server.openedChannels, ['1', '2', '3', '5']);

      release.complete();
      async.elapse(const Duration(seconds: 1));
      h.controller.change(h.controller.tiles[1], channel('6'));
      async.elapse(const Duration(seconds: 1));
      expect(h.server.openedChannels.last, '6');
    }, count: 3);
  });

  group('with every tuner in use', () {
    // The fake server takes this long to give a playing stream back.
    const release = Duration(milliseconds: 100);
    const moment = Duration(milliseconds: 1);

    /// Checks that [channels] are asked for [wait] from now and not before.
    void expectOpensAfter(
      FakeAsync async,
      MultiviewHarness h,
      Duration wait,
      List<String> channels,
    ) {
      final before = h.server.openedChannels.length;
      async.elapse(wait - moment);
      expect(h.server.openedChannels.skip(before), isEmpty);
      async.elapse(moment * 2);
      expect(h.server.openedChannels.skip(before), channels);
      expect(h.server.log.where((line) => line.startsWith('refused')), isEmpty);
    }

    multiview('a change waits for the tuner and leaves the others alone', (
      async,
      h,
    ) {
      h.controller.change(h.controller.tiles[1], channel('5'));
      async.elapse(const Duration(seconds: 1));
      expect(h.controller.tiles.map((tile) => tile.status), [
        MultiviewTileStatus.playing,
        MultiviewTileStatus.loading,
        MultiviewTileStatus.playing,
        MultiviewTileStatus.playing,
      ]);
      expectOpensAfter(
        async,
        h,
        release + MultiviewTuners.settleTime - const Duration(seconds: 1),
        ['5'],
      );
      expect(h.controller.tiles[1].status, MultiviewTileStatus.playing);
      expect(h.players.map((player) => player.opens), [1, 2, 1, 1]);
    });

    multiview('a change waits when the channels play directly too', (async, h) {
      // The server's copies are gone, but each player holds a tuner.
      expect(h.server.busy, isEmpty);
      h.controller.change(h.controller.tiles[1], channel('5'));
      expectOpensAfter(async, h, release + MultiviewTuners.settleTime, ['5']);
    }, method: StreamPlayMethod.directPlay);

    multiview('a release the server is slow to confirm still counts', (
      async,
      h,
    ) {
      final hold = h.server.stopHold = Completer<void>();
      h.controller.change(h.controller.tiles[1], channel('5'));
      async.elapse(const Duration(seconds: 8));
      expect(h.server.openedChannels, ['1', '2', '3', '4']);
      hold.complete();
      expectOpensAfter(async, h, MultiviewTuners.settleTime, ['5']);
    });

    multiview('a tile added after a removal waits', (async, h) {
      h.controller
        ..remove(h.controller.tiles[0])
        ..add(channel('5'));
      expectOpensAfter(async, h, release + MultiviewTuners.settleTime, ['5']);
    });

    multiview('recovery waits each time, and so does a retry', (async, h) {
      for (var i = 0; i < 2; i++) {
        h.playerOf(1).emit(MultiviewPlayerEvent.failed);
        expectOpensAfter(async, h, release + MultiviewTuners.settleTime, ['2']);
      }
      h.playerOf(1).emit(MultiviewPlayerEvent.failed);
      async.elapse(release);
      expect(h.controller.tiles[1].status, MultiviewTileStatus.failed);
      h.controller.retry(h.controller.tiles[1]);
      expect(h.controller.tiles[1].status, MultiviewTileStatus.loading);
      expectOpensAfter(async, h, MultiviewTuners.settleTime, ['2']);
    });

    multiview('the fallback to a transcode waits', (async, h) {
      h.autoStart = false;
      h.controller.add(channel('4'));
      async.elapse(const Duration(seconds: 1));
      h.playerOf(3).emit(MultiviewPlayerEvent.failed);
      // A stream that never played is given back without a delay.
      expectOpensAfter(async, h, MultiviewTuners.settleTime, ['4']);
      expect(h.server.directPlayAsked['4'], [true, false]);
    }, count: 3);

    multiview('coming back from the background waits', (async, h) {
      unawaited(h.controller.suspend());
      h.controller.resume();
      expectOpensAfter(async, h, release + MultiviewTuners.settleTime, [
        '1',
        '2',
        '3',
        '4',
      ]);
    });

    for (final finished in [true, false]) {
      multiview('a new multiview waits, with the old one '
          '${finished ? 'closed' : 'still closing'}', (async, h) {
        unawaited(h.controller.closeAll());
        if (finished) async.elapse(release);
        final again = MultiviewHarness(server: h.server);
        again.controller
          ..add(channel('5'))
          ..add(channel('6'));
        expectOpensAfter(
          async,
          h,
          (finished ? Duration.zero : release) + MultiviewTuners.settleTime,
          ['5', '6'],
        );
        again.controller.dispose();
        async.elapse(const Duration(seconds: 1));
      });
    }

    multiview('a new multiview waits for a tune the old one left in flight', (
      async,
      h,
    ) {
      final hold = h.server.holds['4'] = Completer<void>();
      h.controller.add(channel('4'));
      async.elapse(const Duration(seconds: 1));
      unawaited(h.controller.closeAll());
      final again = MultiviewHarness(server: h.server);
      again.controller.add(channel('5'));
      async.elapse(const Duration(seconds: 2));
      expect(h.server.openedChannels, ['1', '2', '3', '4']);
      hold.complete();
      expectOpensAfter(async, h, MultiviewTuners.settleTime, ['5']);
      again.controller.dispose();
      async.elapse(const Duration(seconds: 1));
    }, count: 3);

    multiview('the wait runs from the last of several releases', (async, h) {
      h.controller
        ..remove(h.controller.tiles[0])
        ..add(channel('5'));
      async.elapse(const Duration(seconds: 2));
      h.controller.remove(h.controller.tiles[0]);
      expectOpensAfter(async, h, release + MultiviewTuners.settleTime, ['5']);
    });

    multiview('two tiles changed at once both open after one wait', (async, h) {
      h.controller
        ..change(h.controller.tiles[0], channel('5'))
        ..change(h.controller.tiles[1], channel('6'));
      expectOpensAfter(async, h, release + MultiviewTuners.settleTime, [
        '5',
        '6',
      ]);
    });

    multiview('picks made during the wait do not lengthen it, and only the '
        'last one opens', (async, h) {
      final tile = h.controller.tiles[1];
      h.controller.change(tile, channel('5'));
      async.elapse(const Duration(seconds: 1));
      h.controller.change(tile, channel('6'));
      async.elapse(const Duration(seconds: 1));
      h.controller.change(tile, channel('7'));
      expectOpensAfter(
        async,
        h,
        release + MultiviewTuners.settleTime - const Duration(seconds: 2),
        ['7'],
      );
      async.elapse(const Duration(seconds: 10));
      expect(h.server.openedChannels, ['1', '2', '3', '4', '7']);
    });

    multiview('a tune still in flight counts as a tuner in use', (async, h) {
      h.server.holds['4'] = Completer<void>();
      h.controller.add(channel('4'));
      async.elapse(const Duration(seconds: 1));
      h.controller.change(h.controller.tiles[0], channel('5'));
      expectOpensAfter(async, h, release + MultiviewTuners.settleTime, ['5']);
    }, count: 3);

    multiview('a tile waits for a tune removed in flight once another took the '
        'last tuner', (async, h) {
      final hold = h.server.holds['3'] = Completer<void>();
      h.controller.add(channel('3'));
      async.elapse(const Duration(seconds: 1));
      h.controller
        ..remove(h.controller.tiles[2])
        ..add(channel('5'))
        ..add(channel('6'));
      async.elapse(const Duration(seconds: 2));
      expect(h.server.openedChannels, ['1', '2', '3', '5']);
      hold.complete();
      expectOpensAfter(async, h, MultiviewTuners.settleTime, ['6']);
      expect(h.server.releases, {'3#3': 1});
    }, count: 2);

    multiview('a tile removed during the wait is gone at once', (async, h) {
      final player = h.playerOf(1);
      h.controller.change(h.controller.tiles[1], channel('5'));
      async.elapse(const Duration(seconds: 1));
      h.controller.remove(h.controller.tiles[1]);
      async.flushMicrotasks();
      expect(player.disposals, 1);
      async.elapse(const Duration(seconds: 10));
      expect(h.server.openedChannels, ['1', '2', '3', '4']);
    });

    multiview('going to the background during the wait is not held up', (
      async,
      h,
    ) {
      h.controller.change(h.controller.tiles[1], channel('5'));
      async.elapse(const Duration(seconds: 1));
      var suspended = false;
      unawaited(h.controller.suspend().then((_) => suspended = true));
      async.elapse(release);
      expect(suspended, isTrue);
      expect(h.server.busy, isEmpty);
      async.elapse(const Duration(seconds: 10));
      expect(h.server.openedChannels, ['1', '2', '3', '4']);
    });

    multiview('leaving during the wait is not held up', (async, h) {
      h.controller.change(h.controller.tiles[1], channel('5'));
      async.elapse(const Duration(seconds: 1));
      var closed = false;
      // What an app exit waits for as well.
      unawaited(
        LiveTvMultiviewController.active!.closeAll().then((_) => closed = true),
      );
      async.elapse(release);
      expect(closed, isTrue);
      expect(async.pendingTimers, isEmpty);
      async.elapse(const Duration(seconds: 10));
      expect(h.server.openedChannels, ['1', '2', '3', '4']);
    });
  });

  group('with a tuner to spare there is no wait', () {
    void expectOpensAtOnce(FakeAsync async, MultiviewHarness h, String id) {
      async.elapse(const Duration(milliseconds: 101));
      expect(h.server.openedChannels.last, id);
    }

    multiview('for a change among three', (async, h) {
      h.controller.change(h.controller.tiles[1], channel('5'));
      expectOpensAtOnce(async, h, '5');
    }, count: 3);

    multiview('for a tile added after a removal', (async, h) {
      h.controller
        ..remove(h.controller.tiles[0])
        ..add(channel('5'));
      expectOpensAtOnce(async, h, '5');
    }, count: 3);

    multiview('for a tile added or changed after one was removed before the '
        'server answered it', (async, h) {
      final hold = h.server.holds['2'] = Completer<void>();
      h.controller.add(channel('2'));
      async.elapse(const Duration(seconds: 1));
      h.controller
        ..remove(h.controller.tiles[1])
        ..add(channel('5'));
      expectOpensAtOnce(async, h, '5');
      h.controller.change(h.controller.tiles[0], channel('6'));
      expectOpensAtOnce(async, h, '6');
      expect(h.server.busy, contains('2#2'));
      hold.complete();
      async.elapse(const Duration(seconds: 1));
      expect(h.server.releases['2#2'], 1);
    }, count: 1);

    multiview('for a new multiview', (async, h) {
      unawaited(h.controller.closeAll());
      async.elapse(const Duration(milliseconds: 100));
      final again = MultiviewHarness(server: h.server);
      again.controller.add(channel('5'));
      expectOpensAtOnce(async, h, '5');
      again.controller.dispose();
      async.elapse(const Duration(seconds: 1));
    }, count: 3);

    multiview('when the fourth tile failed and holds no stream', (async, h) {
      h.server.failing.add('4');
      h.controller.add(channel('4'));
      async.elapse(const Duration(seconds: 11));
      expect(h.controller.tiles[3].status, MultiviewTileStatus.failed);
      h.controller.change(h.controller.tiles[0], channel('5'));
      expectOpensAtOnce(async, h, '5');
    }, count: 3);
  });

  group('failures', () {
    multiview('one unavailable channel leaves the others playing', (async, h) {
      h.server.failing.add('5');
      h.controller.change(h.controller.tiles[1], channel('5'));
      // The tuner's wait, and then as long as a busy one is asked for again.
      async.elapse(MultiviewTuners.settleTime + const Duration(seconds: 11));
      expect(h.controller.tiles.map((tile) => tile.status), [
        MultiviewTileStatus.playing,
        MultiviewTileStatus.failed,
        MultiviewTileStatus.playing,
        MultiviewTileStatus.playing,
      ]);
      expect(h.players.map((player) => player.opens), [1, 1, 1, 1]);
      expect(h.server.busy, hasLength(3));

      h.server.failing.clear();
      h.controller.retry(h.controller.tiles[1]);
      async.elapse(const Duration(seconds: 1));
      expect(h.controller.tiles[1].status, MultiviewTileStatus.playing);
    });

    multiview('a stream that will not start falls back to a transcode', (
      async,
      h,
    ) {
      h.autoStart = false;
      h.controller.add(channel('2'));
      async.elapse(const Duration(seconds: 1));
      h.playerOf(1).emit(MultiviewPlayerEvent.failed);
      async.elapse(const Duration(seconds: 1));
      expect(h.server.directPlayAsked['2'], [true, false]);
      expect(h.server.releases['2#2'], 1);
      h.playerOf(1).emit(MultiviewPlayerEvent.progress);
      expect(h.controller.tiles[1].status, MultiviewTileStatus.playing);
    }, count: 1);

    multiview('a server that has no transcode to offer is asked only once', (
      async,
      h,
    ) {
      h.autoStart = false;
      h.server.transcodes = false;
      h.controller.add(channel('2'));
      for (var i = 0; i < 4; i++) {
        async.elapse(const Duration(seconds: 1));
        h.playerOf(1).emit(MultiviewPlayerEvent.failed);
      }
      async.elapse(const Duration(seconds: 1));
      expect(h.server.directPlayAsked['2'], [true, false]);
      expect(h.controller.tiles[1].status, MultiviewTileStatus.failed);
      expect(h.server.busy, {'1#1'});
    }, count: 1);

    multiview('a channel that never shows a picture ends as failed', (
      async,
      h,
    ) {
      h.autoStart = false;
      h.controller.add(channel('2'));
      for (var i = 0; i < 65; i++) {
        h.playerOf(0).emit(MultiviewPlayerEvent.progress);
        async.elapse(const Duration(seconds: 1));
      }
      expect(h.controller.tiles[1].status, MultiviewTileStatus.failed);
      expect(h.server.busy, {'1#1'});
    }, count: 1);

    multiview('an open that hangs ends as failed and gives its stream back', (
      async,
      h,
    ) {
      final player = h.playerOf(1);
      final hold = player.openHold = Completer<void>();
      h.controller.change(h.controller.tiles[1], channel('5'));
      for (var i = 0; i < 65; i++) {
        h.playerOf(0).emit(MultiviewPlayerEvent.progress);
        async.elapse(const Duration(seconds: 1));
      }
      expect(h.controller.tiles[1].status, MultiviewTileStatus.failed);
      expect(h.server.directPlayAsked['5'], [true, false]);
      expect(h.server.busy, {'1#1'});
      hold.complete();
      async.elapse(const Duration(seconds: 1));
      expect(h.controller.tiles[1].status, MultiviewTileStatus.failed);
    }, count: 2);

    multiview('a stream that keeps dying is given up and released', (async, h) {
      for (var i = 0; i < 3; i++) {
        h.playerOf(1).emit(MultiviewPlayerEvent.failed);
        async.elapse(const Duration(seconds: 1));
      }
      expect(h.controller.tiles[1].status, MultiviewTileStatus.failed);
      expect(h.server.busy, hasLength(1));
    }, count: 2);

    multiview('the log names the channel and never the stream', (async, h) {
      h.playerOf(0).emit(MultiviewPlayerEvent.failed);
      async.elapse(const Duration(seconds: 1));
      expect(h.messages.single, contains('channel 1'));
      expect(h.messages.single, isNot(contains('http')));
    }, count: 1);

    multiview(
      'direct play turned off is not asked for',
      (async, h) {
        expect(h.server.directPlayAsked['1'], [false]);
      },
      count: 1,
      directPlay: false,
    );
  });

  multiview('in the background every tuner is free, and coming back tunes '
      'the same channels', (async, h) {
    unawaited(h.controller.suspend());
    async.elapse(const Duration(seconds: 1));
    expect(h.server.busy, isEmpty);
    expect(h.audible, isEmpty);

    h.controller.resume();
    async.elapse(MultiviewTuners.settleTime + const Duration(seconds: 1));
    expect(h.server.busy, hasLength(4));
    expect(h.audible, [h.playerOf(0)]);
    expect(h.server.openedChannels.skip(4), ['1', '2', '3', '4']);
  });

  multiview('nothing opens a stream in the background', (async, h) {
    // Still closing, so the player can report a last event.
    final hold = h.playerOf(0).stopHold = Completer<void>();
    unawaited(h.controller.suspend());
    async.flushMicrotasks();
    h.playerOf(0).emit(MultiviewPlayerEvent.failed);
    h.controller
      ..retry(h.controller.tiles[0])
      ..change(h.controller.tiles[1], channel('5'));
    hold.complete();
    async.elapse(const Duration(seconds: 30));
    expect(h.server.openedChannels, ['1', '2']);
    expect(h.server.busy, isEmpty);

    h.controller.resume();
    async.elapse(const Duration(seconds: 1));
    expect(h.server.openedChannels.skip(2), ['1', '5']);
  }, count: 2);

  // An app on its way out waits two seconds for all of this.
  group('closing gives the stream back within two seconds', () {
    multiview('when a change is already waiting for a player that hangs', (
      async,
      h,
    ) {
      h.playerOf(0).stopHold = Completer<void>();
      h.controller.change(h.controller.tiles[0], channel('5'));
      async.elapse(const Duration(milliseconds: 200));
      expect(h.server.log, isNot(contains('stop 1#1')));

      unawaited(h.controller.closeAll());
      async.elapse(const Duration(seconds: 1));
      expect(h.server.log, contains('stop 1#1'));
      h.playerOf(0).stopHold!.complete();
    }, count: 1);

    multiview('when a channel has no picture yet and its encoder hangs', (
      async,
      h,
    ) {
      h.playerOf(0).autoStart = false;
      h.controller.change(h.controller.tiles[0], channel('5'));
      async.elapse(const Duration(seconds: 1));
      expect(h.server.busy, {'5#2'});
      h.server.encoderHold = Completer<void>();
      h.playerOf(0).stopHold = Completer<void>();

      unawaited(h.controller.closeAll());
      async.elapse(const Duration(milliseconds: 1900));
      expect(h.server.busy, isEmpty);
      h.server.encoderHold!.complete();
      h.playerOf(0).stopHold!.complete();
    }, count: 1);
  });

  group('bitrate', () {
    Future<int?> asked({
      bool directPlay = false,
      int? ceiling,
      int source = 20000000,
    }) async {
      final server = FakeTvServer();
      final streams = MultiviewStreams(
        resolver: server,
        service: server,
        serverId: 'server',
        deviceProfile: ({required forceTranscode}) => {
          'MaxStreamingBitrate': ?ceiling,
        },
        directPlayEnabled: () => directPlay,
        autoBitrate: () async => 40000000,
      );
      final open = await streams.prepare(
        AggregatedItem(
          id: '1',
          serverId: 'server',
          rawData: {
            'MediaSources': [
              {'Bitrate': source},
            ],
          },
        ),
        forceTranscode: false,
      );
      await open();
      return server.bitrateAsked['1'];
    }

    test('four tiles share the measured one', () async {
      expect(await asked(), 10000000);
    });

    test('is raised for a channel that can play directly', () async {
      expect(await asked(directPlay: true), 20000000);
    });

    test(
      'is the whole one if direct play hangs on an unknown bitrate',
      () async {
        expect(await asked(directPlay: true, source: 0), 40000000);
      },
    );

    test('set by the viewer is kept', () async {
      expect(await asked(ceiling: 15000000), 15000000);
    });
  });

  test('is offered on Android, Windows and Linux, for Jellyfin and Emby', () {
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    for (final platform in TargetPlatform.values) {
      debugDefaultTargetPlatformOverride = platform;
      final offered = switch (platform) {
        TargetPlatform.android ||
        TargetPlatform.windows ||
        TargetPlatform.linux => [ServerType.jellyfin, ServerType.emby],
        _ => <ServerType>[],
      };
      expect(
        ServerType.values.where(supportsLiveTvMultiview),
        unorderedEquals(offered),
        reason: platform.name,
      );
    }
  });
}
