import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/auth/whos_watching_guard.dart';
import 'package:moonfin/preference/preference_constants.dart';

void main() {
  late DateTime now;
  late WhosWatchingGuard guard;

  setUp(() {
    now = DateTime(2026, 12, 13, 20);
    guard = WhosWatchingGuard(clock: () => now);
  });

  test('coming back without going away reports nothing', () {
    expect(guard.markBack(), isNull);
  });

  test('reports how long the app was away, then clears', () {
    guard.markAway();
    now = now.add(const Duration(minutes: 42));
    expect(guard.markBack(), const Duration(minutes: 42));
    expect(guard.markBack(), isNull);
  });

  test('the first mark wins', () {
    guard.markAway();
    now = now.add(const Duration(minutes: 10));
    guard.markAway();
    now = now.add(const Duration(minutes: 10));
    expect(guard.markBack(), const Duration(minutes: 20));
  });

  test('off never asks', () {
    expect(
      WhosWatchingGuard.shouldAsk(
        WhosWatchingTimeout.off,
        const Duration(days: 3),
      ),
      isFalse,
    );
  });

  test('asks once the timeout is reached, not before', () {
    expect(
      WhosWatchingGuard.shouldAsk(
        WhosWatchingTimeout.m30,
        const Duration(minutes: 29, seconds: 59),
      ),
      isFalse,
    );
    expect(
      WhosWatchingGuard.shouldAsk(
        WhosWatchingTimeout.m30,
        const Duration(minutes: 30),
      ),
      isTrue,
    );
    expect(
      WhosWatchingGuard.shouldAsk(
        WhosWatchingTimeout.h1,
        const Duration(hours: 4),
      ),
      isTrue,
    );
  });
}
