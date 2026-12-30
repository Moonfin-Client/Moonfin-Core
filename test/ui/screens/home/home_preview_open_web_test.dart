@TestOn('browser')
library;

import 'dart:async';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:flutter_test/flutter_test.dart';
import 'package:media_kit/media_kit.dart' show Media, Player;
import 'package:media_kit/src/player/web/player/real.dart' show WebPlayer;
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/ui/screens/home/home_preview_open_web.dart';
import 'package:web/web.dart' as web;

class _Backend extends Mock implements WebPlayer {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Player player;
  late web.HTMLVideoElement video;
  late _Backend backend;
  final media = Media('https://example.invalid/preview.mp4');

  setUp(() {
    video = web.HTMLVideoElement()..volume = 0.33;
    backend = _Backend();
    when(() => backend.waitForPlayerInitialization).thenAnswer((_) async {});
    when(() => backend.element).thenReturn(video);
    when(() => backend.disposed).thenReturn(false);
    when(() => backend.open(media, play: false)).thenAnswer((_) async {});
    player = Player(platformPlayer: backend);
  });

  test('a stalled player open still times out before playback', () async {
    final opening = Completer<void>();
    when(() => backend.open(media, play: false))
        .thenAnswer((_) => opening.future);
    await expectLater(
      openPreview(
        player,
        media,
        openTimeout: Duration.zero,
        onAudioBlocked: () => fail('player has not opened'),
      ),
      throwsA(isA<TimeoutException>()),
    );
    opening.complete();
    await Future<void>.delayed(Duration.zero);
    verifyNever(() => backend.element);
  });

  test('muted playback can buffer past the player open timeout', () async {
    final attempts = <bool>[];
    final started = Completer<void>();
    video.setProperty(
      'play'.toJS,
      (() {
        attempts.add(video.muted);
        if (!video.muted) {
          return Future<void>.error(web.DOMException('', 'NotAllowedError'))
              .toJS;
        }
        return started.future.toJS;
      }).toJS,
    );
    var ready = false;
    var blocked = false;
    final open = openPreview(
      player,
      media,
      openTimeout: const Duration(milliseconds: 1),
      onAudioBlocked: () => blocked = true,
    ).then((_) => ready = true);
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(attempts, [false, true]);
    expect(blocked, isTrue);
    expect(ready, isFalse);
    started.complete();
    await open;
    expect(ready, isTrue);
  });

  test('an unsupported format reaches the caller without retrying', () async {
    var attempts = 0;
    final error = web.DOMException('', 'NotSupportedError');
    video.setProperty(
      'play'.toJS,
      (() {
        attempts++;
        return Future<void>.error(error).toJS;
      }).toJS,
    );
    await expectLater(
      openPreview(
        player,
        media,
        openTimeout: const Duration(seconds: 10),
        onAudioBlocked: () => fail('wrong error'),
      ),
      throwsA(same(error)),
    );
    expect(attempts, 1);
  });

  test('a rejected play cannot restart a disposed preview', () async {
    var attempts = 0;
    final error = web.DOMException('', 'NotAllowedError');
    video.setProperty(
      'play'.toJS,
      (() {
        attempts++;
        when(() => backend.disposed).thenReturn(true);
        return Future<void>.error(error).toJS;
      }).toJS,
    );
    await expectLater(
      openPreview(
        player,
        media,
        openTimeout: const Duration(seconds: 10),
        onAudioBlocked: () => fail('obsolete player'),
      ),
      throwsA(same(error)),
    );
    expect(attempts, 1);
  });

  test('zero volume keeps the element muted until audio is allowed', () async {
    await setPreviewVolume(player, 0);
    expect(video.muted, isTrue);
    await setPreviewVolume(player, 21);
    expect(video.muted, isFalse);
    expect(video.volume, closeTo(0.21, 0.001));
  });
}
