import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/models/upcoming_episode_info.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/widgets/playback/next_up_overlay.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late int timeouts;

  setUp(() async {
    timeouts = 0;
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
  });

  tearDown(() async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
    await GetIt.instance.reset();
  });

  Future<void> pumpCard(WidgetTester tester) => tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Stack(
        children: [
          NextUpOverlay.airDate(
            airDate: UpcomingEpisodeInfo(
              seasonNumber: 2,
              episodeNumber: 4,
              airDate: DateTime.now().add(const Duration(days: 3)),
            ),
            airDateTitle: 'Next episode',
            timeoutMs: 7000,
            onDismiss: () {},
            onTimeout: () => timeouts++,
          ),
        ],
      ),
    ),
  );

  void go(WidgetTester tester, List<AppLifecycleState> states) =>
      states.forEach(tester.binding.handleAppLifecycleStateChanged);

  testWidgets('on a TV the countdown stops at Home and picks up on return', (
    tester,
  ) async {
    await pumpCard(tester);

    await tester.pump(const Duration(seconds: 2));
    go(tester, [AppLifecycleState.inactive]);
    await tester.pump(const Duration(seconds: 10));
    go(tester, [AppLifecycleState.hidden]);
    await tester.pump(const Duration(seconds: 30));
    expect(timeouts, 0);

    go(tester, [AppLifecycleState.inactive, AppLifecycleState.resumed]);
    await tester.pump(const Duration(milliseconds: 4900));
    expect(timeouts, 0);
    await tester.pump(const Duration(milliseconds: 200));
    expect(timeouts, 1);
  });

  // A system panel leaves the app inactive while the video keeps playing, so
  // the card can come up under one.
  testWidgets('on a TV a card that came up under a panel stops at Home', (
    tester,
  ) async {
    go(tester, [AppLifecycleState.inactive]);
    await pumpCard(tester);

    go(tester, [AppLifecycleState.hidden]);
    await tester.pump(const Duration(seconds: 30));
    expect(timeouts, 0);
  });

  testWidgets('on a TV a card that came up under a panel leaves no timer', (
    tester,
  ) async {
    go(tester, [AppLifecycleState.inactive]);
    await pumpCard(tester);
    go(tester, [AppLifecycleState.resumed]);

    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 10));
    expect(timeouts, 0);
  });

  testWidgets('off a TV the countdown keeps running in the background', (
    tester,
  ) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    await pumpCard(tester);

    go(tester, [AppLifecycleState.inactive, AppLifecycleState.hidden]);
    await tester.pump(const Duration(seconds: 8));
    expect(timeouts, 1);
  });
}
