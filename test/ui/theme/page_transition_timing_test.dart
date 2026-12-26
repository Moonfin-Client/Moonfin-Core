import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/preference/preference_constants.dart' hide AppTheme;
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// How long [animation] takes to reach [status], in steps of 10ms.
Future<int> _millisUntil(
  WidgetTester tester,
  Animation<double> animation,
  AnimationStatus status,
) async {
  var millis = 0;
  while (animation.status != status && millis < 2000) {
    await tester.pump(const Duration(milliseconds: 10));
    millis += 10;
  }
  return millis;
}

void main() {
  late UserPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    GetIt.I.registerSingleton<UserPreferences>(prefs);
  });

  tearDown(GetIt.I.reset);

  // As measured on main: a pop sets the route's closing time from the
  // builder, which is Flutter's 300ms default at every speed, unless the
  // speed changed while the page was open, which retimes it.
  for (final (speed, open) in [
    (PageTransitionSpeed.off, 0),
    (PageTransitionSpeed.fast, 150),
    (PageTransitionSpeed.medium, 300),
    (PageTransitionSpeed.slow, 450),
  ]) {
    for (final changed in [false, true]) {
      final close = changed ? open : 300;
      testWidgets('a page at ${speed.name}${changed ? ' since it opened' : ''} '
          'closes in ${close}ms', (tester) async {
        await prefs.set(
          UserPreferences.pageTransitionSpeed,
          changed ? PageTransitionSpeed.medium : speed,
        );
        final navigator = GlobalKey<NavigatorState>();
        await tester.pumpWidget(
          MaterialApp(
            navigatorKey: navigator,
            theme: AppTheme.buildTheme(ThemeRegistry.active),
            home: const Text('home'),
          ),
        );
        final route = MaterialPageRoute<void>(
          builder: (_) => const Text('page'),
        );
        navigator.currentState!.push(route);
        await tester.pump();
        final opened = await _millisUntil(
          tester,
          route.animation!,
          AnimationStatus.completed,
        );
        if (!changed) {
          // Within a frame, as main retimes it after the first.
          expect(opened, closeTo(open, 20), reason: 'open');
        }
        await prefs.set(UserPreferences.pageTransitionSpeed, speed);
        await tester.pump();

        navigator.currentState!.pop();
        await tester.pump();
        final closed = await _millisUntil(
          tester,
          route.animation!,
          AnimationStatus.dismissed,
        );
        expect(closed, closeTo(close, 20), reason: 'close');
      });
    }
  }
}
