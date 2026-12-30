import 'dart:async';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:media_kit/media_kit.dart';
import 'package:moonfin/playback/mpv_client_certificate.dart';
import 'package:moonfin/playback/mpv_player_registry.dart';
import 'package:moonfin/playback/multiview/multiview_player.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:playback_core/playback_core.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Paths extends PathProviderPlatform with MockPlatformInterfaceMixin {
  _Paths(this.root);

  final Directory root;

  @override
  Future<String?> getApplicationSupportPath() async => root.path;
}

class _Native extends Fake implements NativePlayer {
  final properties = <String, String>{};

  /// Holds the next certificate setup until completed.
  Completer<void>? certificateHold;

  @override
  bool isVideoControllerAttached = false;

  @override
  Future<String> getProperty(
    String property, {
    bool waitForInitialization = true,
  }) async => '';

  @override
  Future<void> setProperty(
    String property,
    String value, {
    bool waitForInitialization = true,
  }) async {
    if (property == 'tls-verify') {
      final hold = certificateHold;
      certificateHold = null;
      await hold?.future;
    }
    properties[property] = value;
  }
}

class _Streams extends Fake implements PlayerStream {
  final positions = StreamController<Duration>.broadcast(sync: true);
  final completions = StreamController<bool>.broadcast(sync: true);
  final errors = StreamController<String>.broadcast(sync: true);

  @override
  Stream<Duration> get position => positions.stream;
  @override
  Stream<bool> get completed => completions.stream;
  @override
  Stream<String> get error => errors.stream;
}

class _Player extends Fake implements Player {
  final native = _Native();
  final opened = <Media>[];

  /// The certificate file mpv had when each stream was opened.
  final certificates = <String?>[];

  /// Every volume, with what mute was when it was set.
  final volumes = <(double, String?)>[];
  var stops = 0;
  var disposals = 0;

  @override
  PlatformPlayer get platform => native;
  @override
  final _Streams stream = _Streams();
  @override
  Future<void> setPlaylistMode(PlaylistMode playlistMode) async {}
  @override
  Future<void> setVolume(double volume) async =>
      volumes.add((volume, native.properties['mute']));
  @override
  Future<void> open(Playable playable, {bool play = true}) async {
    opened.add(playable as Media);
    certificates.add(native.properties['tls-cert-file']);
  }

  @override
  Future<void> stop() async => stops++;
  @override
  Future<void> dispose() async => disposals++;
}

StreamResolutionResult _stream(
  String host, {
  Map<String, String> headers = const {},
}) => StreamResolutionResult(
  streamUrl: 'http://$host/live',
  mediaSourceId: host,
  playMethod: StreamPlayMethod.directStream,
  requestHeaders: headers,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('only a position that moved counts as a picture', () async {
    const first = Duration(milliseconds: 40);
    const second = Duration(milliseconds: 80);
    expect(
      await MpvMultiviewPlayer.picturePositions(
        Stream.fromIterable([
          Duration.zero,
          Duration.zero,
          first,
          first,
          second,
          Duration.zero,
        ]),
      ).toList(),
      [first, second],
    );
  });

  test(
    'a certificate file another tile may be reading is left alone',
    () async {
      final dir = await Directory.systemTemp.createTemp('pem');
      addTearDown(() => dir.delete(recursive: true));
      final file = File('${dir.path}/host.crt');
      await Future.wait([
        for (var i = 0; i < 4; i++) writePemFile(file, 'one'),
      ]);
      expect(await file.readAsString(), 'one');

      final written = DateTime(2020);
      await file.setLastModified(written);
      await writePemFile(file, 'one');
      expect(await file.lastModified(), written);

      await writePemFile(file, 'two');
      expect(await file.readAsString(), 'two');
    },
  );

  group('MpvMultiviewPlayer', () {
    late _Player mpv;
    late MpvMultiviewPlayer player;
    late List<MultiviewPlayerEvent> events;

    List<String> opened() => [for (final media in mpv.opened) media.uri];

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      final store = PreferenceStore();
      await store.init();
      final prefs = UserPreferences(store);
      addTearDown(prefs.dispose);
      mpv = _Player();
      MpvPlayerRegistry.instance.track(mpv);
      player = MpvMultiviewPlayer(prefs, player: mpv);
      addTearDown(player.dispose);
      events = [];
      player.events.listen(events.add);
    });

    /// Opens a stream and runs [overtake] while its certificate is being set
    /// up.
    Future<void> openThen(Future<void> Function() overtake) async {
      final hold = mpv.native.certificateHold = Completer<void>();
      final first = player.open(_stream('first'));
      await pumpEventQueue();
      expect(mpv.native.certificateHold, isNull, reason: 'setup has begun');
      final next = overtake();
      await pumpEventQueue();
      hold.complete();
      await first;
      await next;
    }

    test('opens a stream with the headers it needs', () async {
      await player.open(_stream('first', headers: {'X-Test': 'yes'}));
      await player.open(_stream('second'));
      expect(opened(), ['http://first/live', 'http://second/live']);
      expect(mpv.opened.first.httpHeaders, {'X-Test': 'yes'});
      expect(mpv.opened.last.httpHeaders, isNull);
    });

    test('an open overtaken by a newer one never starts', () async {
      await openThen(() => player.open(_stream('second')));
      expect(opened(), ['http://second/live']);
    });

    test('an open overtaken by a stop never starts', () async {
      await openThen(player.stop);
      expect(mpv.stops, 1);
      expect(opened(), isEmpty);
    });

    test('an open overtaken by a dispose never starts', () async {
      await openThen(player.dispose);
      expect(mpv.disposals, 1);
      expect(opened(), isEmpty);
    });

    test('each stream opens with the certificate of its own host', () async {
      final root = await Directory.systemTemp.createTemp('multiview');
      final paths = PathProviderPlatform.instance;
      PathProviderPlatform.instance = _Paths(root);
      setClientCertificates([
        const ClientCertificateMaterial(
          host: 'first',
          chainPem: 'chain',
          keyPem: 'key',
        ),
      ]);
      addTearDown(() async {
        setClientCertificates([]);
        PathProviderPlatform.instance = paths;
        await root.delete(recursive: true);
      });

      await player.open(_stream('first'));
      expect(await File(mpv.certificates.single!).readAsString(), 'chain');
      final key = mpv.native.properties['tls-key-file']!;
      expect(await File(key).readAsString(), 'key');

      // The first host's setup is the slower one here, and must not put its
      // certificate back for the second.
      await openThen(() => player.open(_stream('second')));
      expect(opened(), ['http://first/live', 'http://second/live']);
      expect(mpv.certificates.last, isEmpty);
      expect(mpv.native.properties['tls-cert-file'], isEmpty);
      expect(mpv.native.properties['tls-key-file'], isEmpty);
    });

    test('only an open stream reports anything', () async {
      void report() {
        mpv.stream.positions
          ..add(const Duration(seconds: 1))
          ..add(const Duration(seconds: 2));
        mpv.stream.completions.add(true);
        mpv.stream.errors.add('Failed to open http://first/live.');
      }

      report();
      await pumpEventQueue();
      expect(events, isEmpty);

      await player.open(_stream('first'));
      report();
      await pumpEventQueue();
      expect(events, [
        MultiviewPlayerEvent.progress,
        MultiviewPlayerEvent.progress,
        MultiviewPlayerEvent.failed,
        MultiviewPlayerEvent.failed,
      ]);

      events.clear();
      await player.stop();
      report();
      await pumpEventQueue();
      expect(events, isEmpty);

      await player.open(_stream('second'));
      await player.dispose();
      report();
      await pumpEventQueue();
      expect(events, isEmpty);
    });

    test('an error mpv plays through is not a failure', () async {
      await player.open(_stream('first'));
      mpv.stream.errors.add('Error decoding audio.');
      mpv.stream.completions.add(false);
      await pumpEventQueue();
      expect(events, isEmpty);
    });

    test('starts silent, and volume 0 is silent again', () async {
      await player.open(_stream('first'));
      expect(mpv.native.properties['mute'], 'yes');

      await player.setVolume(60);
      // Set before the sound comes on, so it never starts too loud.
      expect(mpv.volumes, [(60.0, 'yes')]);
      expect(mpv.native.properties['mute'], 'no');

      await player.setVolume(0);
      expect(mpv.native.properties['mute'], 'yes');
      expect(mpv.volumes, hasLength(1));
    });
  });
}
