import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/playback/live_captions.dart';
import 'package:playback_core/playback_core.dart';

class _Backend extends Fake implements PlayerBackend {
  _Backend(this.calls);

  final List<String> calls;

  @override
  List<EmbeddedCaptionTrack> embeddedCaptionTracks = const [];

  final tracksChanged = StreamController<void>.broadcast(sync: true);

  @override
  Stream<void> get tracksChangedStream => tracksChanged.stream;

  @override
  Future<void> setEmbeddedCaptionTrack(int id) async => calls.add('caption $id');
}

class _Manager extends Fake implements PlaybackManager {
  final calls = <String>[];

  @override
  late _Backend backend = _Backend(calls);

  final backendChanged = StreamController<PlayerBackend>.broadcast(sync: true);

  @override
  Stream<PlayerBackend> get backendChangedStream => backendChanged.stream;

  final bringup = StreamController<PlaybackBringupState>.broadcast(sync: true);

  @override
  Stream<PlaybackBringupState> get bringupStateStream => bringup.stream;

  void openStream() => bringup.add(
    const PlaybackBringupState(phase: PlaybackBringupPhase.opening),
  );

  @override
  StreamResolutionResult? get currentResolution => null;

  @override
  int? subtitleStreamIndex;

  @override
  Future<void> disableSubtitles() async {
    calls.add('off');
    subtitleStreamIndex = -1;
  }
}

List<EmbeddedCaptionTrack> _tracks({bool wanted = false}) =>
    EmbeddedCaptionTrack.listFromWire([
      {'id': 1, 'label': 'English'},
      {'id': 2, 'label': 'Spanish', 'isDefault': wanted},
    ]);

void main() {
  const settled = Duration(seconds: 1);
  late _Manager manager;
  late LiveCaptions captions;
  late int changes;

  // Listening from setUp would leave the wait before a caption outside the
  // tester's clock.
  void captionsTest(String description, WidgetTesterCallback body) =>
      testWidgets(description, (tester) async {
        manager = _Manager();
        changes = 0;
        captions = LiveCaptions(manager)..listen(() => changes++);
        await body(tester);
      });

  void report(List<EmbeddedCaptionTrack> tracks) {
    manager.backend.embeddedCaptionTracks = tracks;
    manager.backend.tracksChanged.add(null);
  }

  captionsTest('stay off until something asks for them', (tester) async {
    report(_tracks());
    await tester.pump(settled);

    expect(captions.activeId, isNull);
    expect(manager.calls, isEmpty);
  });

  captionsTest('start with the one the device asks for', (tester) async {
    report(_tracks(wanted: true));
    await tester.pump(settled);

    expect(captions.activeId, 2);
    expect(manager.calls, ['caption 2']);
  });

  captionsTest('leave a server subtitle alone', (tester) async {
    manager.subtitleStreamIndex = 100;
    report(_tracks(wanted: true));
    await tester.pump(settled);

    expect(captions.activeId, isNull);
    expect(manager.calls, isEmpty);
  });

  captionsTest('turn a server subtitle off when one is picked', (tester) async {
    manager.subtitleStreamIndex = 100;
    report(_tracks());
    captions.pick(1);
    await tester.pump(settled);

    expect(manager.calls, ['off', 'caption 1']);
  });

  captionsTest('come back on the next channel', (tester) async {
    report(_tracks());
    captions.pick(1);
    await tester.pump(settled);
    manager.openStream();
    report(const []);
    report(_tracks());
    await tester.pump(settled);

    expect(manager.calls, ['caption 1', 'caption 1']);
  });

  captionsTest('stay off on the next channel once turned off', (tester) async {
    report(_tracks(wanted: true));
    captions.pick(null);
    manager.openStream();
    report(_tracks(wanted: true));
    await tester.pump(settled);

    expect(manager.calls, isEmpty);
  });

  captionsTest('let the next channel keep its server subtitle only while '
      'nothing was picked', (tester) async {
    expect(captions.picked, isFalse);
    captions.pick(null);
    expect(captions.picked, isTrue);
    captions.release();
    expect(captions.picked, isFalse);
  });

  captionsTest('come back when the same channel starts over', (tester) async {
    report(_tracks());
    captions.pick(1);
    await tester.pump(settled);
    manager.openStream();
    report(_tracks());
    await tester.pump(settled);

    expect(manager.calls, ['caption 1', 'caption 1']);
  });

  captionsTest('wait while a server subtitle is on', (tester) async {
    report(_tracks());
    captions.pick(1);
    await tester.pump(settled);
    manager.subtitleStreamIndex = 2;
    manager.openStream();
    report(_tracks());
    await tester.pump(settled);
    expect(manager.calls, ['caption 1']);

    manager.subtitleStreamIndex = -1;
    manager.openStream();
    report(_tracks());
    await tester.pump(settled);
    expect(manager.calls, ['caption 1', 'caption 1']);
  });

  captionsTest('tell only the last one listening', (tester) async {
    var later = 0;
    captions.listen(() => later++);
    report(_tracks());

    expect(changes, 0);
    expect(later, 1);
  });

  captionsTest('follow the manager to another backend', (tester) async {
    final first = manager.backend;
    manager.backend = _Backend(manager.calls);
    manager.backendChanged.add(manager.backend);
    first.tracksChanged.add(null);
    expect(changes, 0);
    expect(captions.hasChoices, isFalse);

    report(_tracks(wanted: true));
    await tester.pump(settled);
    expect(changes, 1);
    expect(captions.hasChoices, isTrue);
    expect(manager.calls, ['caption 2']);
  });

  captionsTest('do nothing after the player closed', (tester) async {
    report(_tracks(wanted: true));
    captions.dispose();
    report(_tracks(wanted: true));
    await tester.pump(settled);

    expect(changes, 1);
    expect(manager.calls, isEmpty);
  });
}
