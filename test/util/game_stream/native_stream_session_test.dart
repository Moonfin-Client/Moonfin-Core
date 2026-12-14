import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/util/game_stream/native_stream_session.dart';

const _webRtcChannel = MethodChannel('FlutterWebRTC.Method');
const _textureId = 7;

/// A station that never answers: the signaling socket stays connecting.
class _SilentStation extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) => _SilentHttpClient();
}

class _SilentHttpClient extends Fake implements HttpClient {
  @override
  Future<HttpClientRequest> openUrl(String method, Uri url) =>
      Completer<HttpClientRequest>().future;
}

void main() {
  final messenger =
      TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
  HttpOverrides.global = _SilentStation();

  late Completer<Object?> creation;
  late int creations;
  late List<Object?> released;

  setUp(() {
    creation = Completer<Object?>();
    creations = 0;
    released = [];
    messenger.setMockMethodCallHandler(_webRtcChannel, (call) async {
      switch (call.method) {
        case 'createVideoRenderer':
          creations++;
          return creation.future;
        case 'videoRendererDispose':
          released.add((call.arguments as Map)['textureId']);
      }
      return null;
    });
    const events = EventChannel('FlutterWebRTC/Texture$_textureId');
    messenger.setMockStreamHandler(
      events,
      MockStreamHandler.inline(onListen: (_, _) {}),
    );
    addTearDown(() {
      messenger.setMockMethodCallHandler(_webRtcChannel, null);
      messenger.setMockStreamHandler(events, null);
    });
  });

  for (final duringCreation in [true, false]) {
    test('disposing ${duringCreation ? 'while the renderer is created' : 'a '
        'started session'} releases the renderer once', () async {
      final session = NativeStreamSession('http://room.test/s1/');
      final errors = <Object>[];
      void run(Future<void> work) =>
          unawaited(work.then((_) {}, onError: errors.add));

      run(session.start());
      await pumpEventQueue();
      expect(creations, 1);

      if (!duringCreation) {
        creation.complete({'textureId': _textureId});
        await pumpEventQueue();
      }
      expect(released, isEmpty);
      run(session.dispose());
      await pumpEventQueue();
      if (duringCreation) {
        creation.complete({'textureId': _textureId});
        await pumpEventQueue();
      }

      // Compared together, so a failure shows the leak and the error.
      expect(
        {'released': released, 'errors': errors},
        {
          'released': [_textureId],
          'errors': isEmpty,
        },
      );
    });
  }
}
