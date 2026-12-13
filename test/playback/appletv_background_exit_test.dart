import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/playback/appletv_background_exit.dart';

void main() {
  late bool allowed;
  late int closes;
  late AppleTvBackgroundExit exit;

  setUp(() {
    allowed = true;
    closes = 0;
    exit = AppleTvBackgroundExit(mayClose: () => allowed, close: () => closes++);
  });

  void go(List<AppLifecycleState> states) {
    for (final state in states) {
      exit.onLifecycleChanged(state);
    }
  }

  test('closes immediately on paused when allowed', () {
    go([
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ]);
    expect(closes, 1);
  });

  test('does not close on inactive or hidden alone', () {
    go([AppLifecycleState.inactive, AppLifecycleState.hidden]);
    expect(closes, 0);
  });

  test('does not close when mayClose is false', () {
    allowed = false;
    go([
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ]);
    expect(closes, 0);
  });

  test('fires at most once per background trip', () {
    go([AppLifecycleState.paused, AppLifecycleState.paused]);
    expect(closes, 1);
  });

  test('resets on resumed so a later background trip closes again', () {
    go([AppLifecycleState.paused]);
    expect(closes, 1);
    go([
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]);
    go([AppLifecycleState.paused]);
    expect(closes, 2);
  });
}
