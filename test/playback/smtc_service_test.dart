import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/playback/smtc_service.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';

// Issue #2846: Windows only sends media keys to a background app that has a
// session in the System Media Transport Controls.

class _RecordingManager extends PlaybackManager {
  final calls = <String>[];

  @override
  Future<void> resume() async => calls.add('resume');

  @override
  Future<void> pause() async => calls.add('pause');

  @override
  Future<void> stop({bool userInitiated = true}) async => calls.add('stop');

  @override
  Future<void> next() async => calls.add('next');

  @override
  Future<void> previous() async => calls.add('previous');

  @override
  Future<void> seekTo(Duration position) async =>
      calls.add('seek ${position.inMilliseconds}');
}

class _FakeClient extends Fake implements MediaServerClient {}

class _FakeClientFactory extends Fake implements MediaServerClientFactory {
  @override
  MediaServerClient? getClientIfExists(String serverId) => _FakeClient();
}

const _episode = AggregatedItem(
  id: 'episode',
  serverId: 'server',
  rawData: {'Type': 'Episode', 'Name': 'Pilot', 'SeriesName': 'The Show'},
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('moonfin/media_controls');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  late _RecordingManager manager;
  late List<MethodCall> sent;

  setUp(() {
    sent = [];
    messenger.setMockMethodCallHandler(channel, (call) async {
      sent.add(call);
      return null;
    });
    manager = _RecordingManager();
    SmtcService(manager, _FakeClientFactory()).start();
  });

  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  Future<void> press(String method, [Object? arguments]) =>
      messenger.handlePlatformMessage(
        channel.name,
        const StandardMethodCodec().encodeMethodCall(
          MethodCall(method, arguments),
        ),
        (_) {},
      );

  test(
    'the session shows the item once and closes when nothing is playing',
    () async {
      manager.queueService.setQueue([_episode]);
      manager.state.setPlaying(true);
      await pumpEventQueue();

      expect(sent.map((call) => call.method), [
        'setMetadata',
        'setPlayback',
        'setPlayback',
      ]);
      expect(sent.first.arguments, {
        'title': 'Pilot',
        'artist': 'The Show',
        'album': '',
        'artUrl': '',
        'audio': false,
      });
      expect((sent.last.arguments as Map)['playing'], true);

      sent.clear();
      manager.queueService.clear();
      await pumpEventQueue();
      expect(sent.map((call) => call.method), ['clear']);
    },
  );

  test('a press reaches the player', () async {
    for (final method in ['play', 'pause', 'stop', 'next', 'previous']) {
      await press(method);
    }
    await press('seek', 90000);
    await press('seek', -1);

    expect(manager.calls, [
      'resume',
      'pause',
      'stop',
      'next',
      'previous',
      'seek 90000',
    ]);
  });
}
