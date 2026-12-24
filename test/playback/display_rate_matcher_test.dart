import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/playback/display_rate_matcher.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:playback_core/playback_core.dart';

import '../util/media_segment_fakes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('moonfin/display_rate');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  final film = MediaPayload.of(const {
    'videoFrameRate': 23.976,
    'videoWidth': 1920,
  });

  late UserPreferences prefs;
  late DisplayRateMatcher matcher;
  late List<String> log;
  late List<MethodCall> calls;
  late bool switching;
  late Completer<int> switched;

  setUp(() async {
    prefs = await testPrefs();
    log = [];
    calls = [];
    switching = true;
    switched = Completer();
    matcher = DisplayRateMatcher(prefs, log.add);
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      return switch (call.method) {
        'match' => {
          'width': 1920,
          'height': 1080,
          'refreshRate': 23.976,
          'switching': switching,
        },
        'awaitSwitch' => switched.future,
        _ => null,
      };
    });
  });

  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  Future<void> scaleOnTv() => prefs.set(
    UserPreferences.refreshRateSwitchingBehavior,
    RefreshRateSwitchingBehavior.scaleOnTv,
  );

  test('leaves the display alone while the setting is off', () async {
    await matcher.match(film);
    matcher.stopped();
    expect(calls, isEmpty);
    expect(matcher.status.switchingEnabled, isFalse);
  });

  test('waits for a TV that switches and says which rate it is for', () async {
    await scaleOnTv();
    await prefs.set(UserPreferences.videoStartDelay, 700);
    final matched = matcher.match(film);
    await pumpEventQueue();
    expect(matcher.matchingFps.value, 23.976);
    switched.complete(1600);
    await matched;

    expect(matcher.matchingFps.value, isNull);
    expect(calls.first.arguments, {
      'frameRate': 23.976,
      'width': 1920,
      'height': null,
      'scaleOnTv': true,
    });
    expect(calls.last.arguments, {'startDelayMs': 700});
    expect(matcher.status.displayRefreshRate, 23.976);
    expect(matcher.status.switchingBehavior, 'scaleontv');
    expect(log.last, 'the start waited 1600 ms for the display');
  });

  test("doesn't wait for a TV that's already at the rate", () async {
    await scaleOnTv();
    switching = false;
    await matcher.match(film);
    expect(calls.map((c) => c.method), ['match']);
  });

  test('a display that fails to switch still lets the video start', () async {
    await scaleOnTv();
    final matched = matcher.match(film);
    await pumpEventQueue();
    switched.completeError(PlatformException(code: 'error', message: 'gone'));
    await matched;
    expect(matcher.matchingFps.value, isNull);
    expect(log.last, "the display couldn't be switched: gone");
  });

  group('gives the display back', () {
    setUp(() async {
      await scaleOnTv();
      switching = false;
      await matcher.match(film);
      calls.clear();
    });

    List<Object?> released() => [
      for (final call in calls) (call.arguments as Map)['now'],
    ];

    test('later while the player is up, and at once when it closes', () {
      matcher
        ..viewCame()
        ..stopped();
      expect(released(), [false]);
      matcher.viewLeft();
      expect(released(), [false, true]);
      matcher.stopped();
      expect(released(), hasLength(2));
    });

    test('at once when the video stops with no player up', () {
      matcher
        ..viewCame()
        ..viewLeft();
      expect(released(), isEmpty);
      matcher.stopped();
      expect(released(), [true]);
    });

    test('when the setting is turned off before the next video', () async {
      await prefs.set(
        UserPreferences.refreshRateSwitchingBehavior,
        RefreshRateSwitchingBehavior.disabled,
      );
      await matcher.match(film);
      expect(released(), [true]);
    });
  });
}
