import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/playback/multiview/multiview_controller.dart';
import 'package:moonfin/playback/multiview/multiview_player.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

import '../support/multiview_fakes.dart';

class _ThemeMusic implements AudioOwnable {
  final revoked = <RevokeReason>[];

  @override
  AudioProducer get audioProducerId => AudioProducer.themeMusic;

  @override
  Future<void> onAudioRevoked(RevokeReason reason) async => revoked.add(reason);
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
        final h = MultiviewHarness();
        final theme = _ThemeMusic();
        h.arbiter.register(theme);
        unawaited(h.arbiter.acquire(AudioProducer.multiview));
        async.flushMicrotasks();
        expect(theme.revoked, [RevokeReason.exclusive]);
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
  });

  group('server streams', () {
    multiview('a change with every tuner busy releases the old channel before '
        'opening the new one', (async, h) {
      expect(h.server.busy, hasLength(4));
      final before = h.server.log.length;
      h.controller.change(h.controller.tiles[1], channel('5'));
      async.elapse(const Duration(seconds: 1));
      expect(h.server.log.skip(before), [
        'stop 2#2',
        'release 2#2',
        'encoder 2#2',
        'open 5#5',
        'start 5#5',
      ]);
      expect(h.controller.tiles[1].status, MultiviewTileStatus.playing);
      expect(h.players.map((player) => player.opens), [1, 2, 1, 1]);
    });

    multiview('a tile added right after a removal waits for its tuner', (
      async,
      h,
    ) {
      h.controller
        ..remove(h.controller.tiles[0])
        ..add(channel('5'));
      async.elapse(const Duration(seconds: 1));
      expect(h.server.log, isNot(contains('refused 5')));
      expect(h.controller.tiles.last.status, MultiviewTileStatus.playing);
    });

    multiview('surfing on before a tune answers keeps only the last channel', (
      async,
      h,
    ) {
      final hold = h.server.holds['5'] = Completer<void>();
      final tile = h.controller.tiles[0];
      h.controller.change(tile, channel('5'));
      async.elapse(const Duration(seconds: 1));
      h.controller
        ..change(tile, channel('6'))
        ..change(tile, channel('7'));
      hold.complete();
      async.elapse(const Duration(seconds: 1));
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
      async.elapse(const Duration(seconds: 1));
      expect(
        again.controller.tiles.map((tile) => tile.status),
        everyElement(MultiviewTileStatus.playing),
      );
      expect(h.server.busy, hasLength(4));
      expect(h.server.log.where((line) => line.startsWith('refused')), isEmpty);
      again.controller.dispose();
      async.elapse(const Duration(seconds: 1));
    });

    multiview('a directly played channel lets go of the server copy once', (
      async,
      h,
    ) {
      expect(h.server.busy, isEmpty);
      expect(h.server.releases.values, [1, 1]);
    }, count: 2, method: StreamPlayMethod.directPlay);

    multiview('progress is reported for each tile while it plays', (async, h) {
      async.elapse(const Duration(seconds: 5));
      expect(h.server.log, containsAll(['progress 1#1', 'progress 2#2']));
    }, count: 2);
  });

  group('failures', () {
    multiview('one unavailable channel leaves the others playing', (async, h) {
      h.server.failing.add('5');
      h.controller.change(h.controller.tiles[1], channel('5'));
      async.elapse(const Duration(seconds: 5));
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

    multiview('direct play turned off is not asked for', (async, h) {
      expect(h.server.directPlayAsked['1'], [false]);
    }, count: 1, directPlay: false);
  });

  multiview('in the background every tuner is free, and coming back tunes '
      'the same channels', (async, h) {
    unawaited(h.controller.suspend());
    async.elapse(const Duration(seconds: 1));
    expect(h.server.busy, isEmpty);
    expect(h.audible, isEmpty);

    h.controller.resume();
    async.elapse(const Duration(seconds: 1));
    expect(h.server.busy, hasLength(4));
    expect(h.audible, [h.playerOf(0)]);
    expect(h.server.openedChannels.skip(4), ['1', '2', '3', '4']);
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
