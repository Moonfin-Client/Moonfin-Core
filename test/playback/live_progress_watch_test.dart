import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/playback/live_progress_watch.dart';

void main() {
  late LiveProgressWatch watch;
  var now = 0;

  bool tick({
    required int positionMs,
    bool? playWhenReady = true,
    bool sawFirstFrame = true,
    int advanceMs = 2000,
  }) {
    now += advanceMs;
    return watch.observe(
      nowMs: now,
      positionMs: positionMs,
      playWhenReady: playWhenReady,
      sawFirstFrame: sawFirstFrame,
    );
  }

  setUp(() {
    watch = LiveProgressWatch();
    now = 0;
  });

  test('a frozen position trips after the window, not before', () {
    expect(tick(positionMs: 5000, advanceMs: 0), isFalse);
    for (var i = 0; i < 6; i++) {
      expect(tick(positionMs: 5000), isFalse, reason: 'at ${now}ms');
    }
    expect(tick(positionMs: 5000), isTrue);
  });

  test('a freeze that lasts is reported again after each further window', () {
    tick(positionMs: 0, advanceMs: 0);
    final reports = <int>[];
    for (var i = 0; i < 21; i++) {
      if (tick(positionMs: 0)) reports.add(now);
    }
    expect(reports, [14000, 28000, 42000]);
  });

  test('a position that only slips back still counts as frozen', () {
    // A sliding playlist drops its oldest segments, which lowers the reported
    // position of a player that is standing still.
    var reported = false;
    for (var i = 0; i < 12; i++) {
      reported |= tick(positionMs: 60000 - (i ~/ 3) * 6000);
    }
    expect(reported, isTrue);
  });

  test('playback that carries on after a jump back never trips', () {
    for (var i = 0; i < 60; i++) {
      expect(tick(positionMs: 100000 + i * 2000 - (i ~/ 3) * 6000), isFalse);
    }
  });

  test('a position that keeps moving never trips', () {
    for (var i = 0; i < 60; i++) {
      expect(tick(positionMs: i * 2000), isFalse);
    }
  });

  test('a viewer pause never trips, and resuming starts a fresh window', () {
    tick(positionMs: 1000, advanceMs: 0);
    for (var i = 0; i < 30; i++) {
      expect(tick(positionMs: 1000, playWhenReady: false), isFalse);
    }
    for (var i = 0; i < 6; i++) {
      expect(tick(positionMs: 1000), isFalse);
    }
    expect(tick(positionMs: 1000), isTrue);
  });

  test('nothing trips before the first frame', () {
    for (var i = 0; i < 30; i++) {
      expect(tick(positionMs: 0, sawFirstFrame: false), isFalse);
    }
  });

  test('a stream that recovers and freezes again trips again', () {
    tick(positionMs: 0, advanceMs: 0);
    for (var i = 0; i < 7; i++) {
      tick(positionMs: 0);
    }
    expect(tick(positionMs: 4000), isFalse);
    for (var i = 0; i < 6; i++) {
      expect(tick(positionMs: 4000), isFalse);
    }
    expect(tick(positionMs: 4000), isTrue);
  });

  test('reset clears a freeze already in progress', () {
    tick(positionMs: 0, advanceMs: 0);
    for (var i = 0; i < 5; i++) {
      tick(positionMs: 0);
    }
    watch.reset();
    expect(tick(positionMs: 0), isFalse);
    for (var i = 0; i < 6; i++) {
      expect(tick(positionMs: 0), isFalse);
    }
    expect(tick(positionMs: 0), isTrue);
  });
}
