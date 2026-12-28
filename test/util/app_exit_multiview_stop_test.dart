import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin/data/database/offline_database.dart';
import 'package:moonfin/util/app_exit.dart';

import '../support/multiview_fakes.dart';

class _Database extends Fake implements OfflineDatabase {
  _Database(this.onClose);

  final void Function() onClose;

  @override
  Future<void> close() async => onClose();
}

// An exit runs once per process, so this has a file of its own.
void main() {
  tearDown(GetIt.instance.reset);

  test(
    'a tile whose player hangs has sent its stop before the exit is done',
    () {
      fakeAsync((async) {
        final h = MultiviewHarness();
        final sent = <String>[];
        GetIt.instance.registerSingleton<OfflineDatabase>(
          _Database(() => sent.addAll(h.server.log)),
        );
        h.controller.add(channel('1'));
        async.elapse(const Duration(seconds: 1));
        h.playerOf(0).stopHold = Completer<void>();

        unawaited(AppExit.prepareForExit());
        async.elapse(const Duration(seconds: 5));
        expect(sent, contains('stop 1#1'));
      });
    },
  );
}
