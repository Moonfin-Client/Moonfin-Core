import 'dart:async';

import 'package:clock/clock.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:media_kit/media_kit.dart';
import 'package:moonfin/data/database/offline_database.dart';
import 'package:moonfin/playback/mpv_player_registry.dart';
import 'package:moonfin/util/app_exit.dart';

import '../support/multiview_fakes.dart';

class _HangingPlayer extends Fake implements Player {
  @override
  Future<void> dispose() => Completer<void>().future;
}

class _Database extends Fake implements OfflineDatabase {
  DateTime? closed;

  @override
  Future<void> close() async => closed = clock.now();
}

void main() {
  tearDown(GetIt.instance.reset);

  test('with a server and a player that hang, an exit still sends every stop '
      'and closes the database in time', () {
    fakeAsync((async) {
      final database = _Database();
      GetIt.instance.registerSingleton<OfflineDatabase>(database);
      MpvPlayerRegistry.instance.track(_HangingPlayer());
      final h = MultiviewHarness();
      h.server
        ..progressHold = Completer<void>()
        ..stopHold = Completer<void>();
      h.controller
        ..add(channel('1'))
        ..add(channel('2'));
      // Long enough for each tile to have a progress report under way.
      async.elapse(const Duration(seconds: 6));
      for (final player in h.players) {
        player.stopHold = Completer<void>();
      }

      final start = clock.now();
      unawaited(AppExit.prepareForExit());
      // What a desktop window waits.
      async.elapse(const Duration(seconds: 5));
      expect(h.server.log, containsAll(['stop 1#1', 'stop 2#2']));
      expect(database.closed, isNotNull);
      expect(
        database.closed!.difference(start),
        lessThan(const Duration(seconds: 5)),
      );
    });
  });
}
