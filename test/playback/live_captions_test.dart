import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/playback/live_captions.dart';
import 'package:playback_core/playback_core.dart';

class _Backend extends Fake implements PlayerBackend {
  _Backend(this.calls);

  final List<String> calls;

  @override
  List<EmbeddedCaptionTrack> embeddedCaptionTracks = const [];

  @override
  Future<void> setEmbeddedCaptionTrack(int id) async => calls.add('caption $id');
}

class _Manager extends Fake implements PlaybackManager {
  final calls = <String>[];

  @override
  late final _Backend backend = _Backend(calls);

  @override
  int? subtitleStreamIndex;

  @override
  Future<void> disableSubtitles({bool userInitiated = true}) async {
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

  setUp(() {
    manager = _Manager();
    captions = LiveCaptions(manager);
  });

  void report(List<EmbeddedCaptionTrack> tracks) {
    manager.backend.embeddedCaptionTracks = tracks;
    captions.onTracksChanged();
  }

  testWidgets('stay off until something asks for them', (tester) async {
    report(_tracks());
    await tester.pump(settled);

    expect(captions.activeId, isNull);
    expect(manager.calls, isEmpty);
  });

  testWidgets('start with the one the device asks for', (tester) async {
    report(_tracks(wanted: true));
    await tester.pump(settled);

    expect(captions.activeId, 2);
    expect(manager.calls, ['caption 2']);
  });

  testWidgets('leave a server subtitle alone', (tester) async {
    manager.subtitleStreamIndex = 100;
    report(_tracks(wanted: true));
    await tester.pump(settled);

    expect(captions.activeId, isNull);
    expect(manager.calls, isEmpty);
  });

  testWidgets('turn a server subtitle off when one is picked', (tester) async {
    manager.subtitleStreamIndex = 100;
    report(_tracks());
    captions.pick(1);
    await tester.pump(settled);

    expect(manager.calls, ['off', 'caption 1']);
  });

  testWidgets('come back on the next channel', (tester) async {
    report(_tracks());
    captions.pick(1);
    await tester.pump(settled);
    captions.onNewStream();
    report(const []);
    report(_tracks());
    await tester.pump(settled);

    expect(manager.calls, ['caption 1', 'caption 1']);
  });

  testWidgets('stay off on the next channel once turned off', (tester) async {
    report(_tracks(wanted: true));
    captions.pick(null);
    captions.onNewStream();
    report(_tracks(wanted: true));
    await tester.pump(settled);

    expect(manager.calls, isEmpty);
  });

  testWidgets('let the next channel keep its server subtitle only while '
      'nothing was picked', (tester) async {
    expect(captions.picked, isFalse);
    captions.pick(null);
    expect(captions.picked, isTrue);
    captions.release();
    expect(captions.picked, isFalse);
  });

  testWidgets('do nothing after the player closed', (tester) async {
    report(_tracks(wanted: true));
    captions.dispose();
    await tester.pump(settled);

    expect(manager.calls, isEmpty);
  });
}
