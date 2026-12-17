import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/models/upcoming_episode_info.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/widgets/playback/next_up_overlay.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() async {
    await GetIt.instance.reset();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
    ThemeRegistry.setActiveById(ThemeRegistry.moonfinId);
  });

  tearDown(() async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
    await GetIt.instance.reset();
  });

  Future<void> pump(WidgetTester tester, VoidCallback onTimeout) async {
    final now = DateTime.now();
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Stack(
          children: [
            NextUpOverlay.airDate(
              airDate: UpcomingEpisodeInfo(
                seasonNumber: 2,
                episodeNumber: 4,
                airDate: DateTime(now.year, now.month, now.day + 3, 21),
              ),
              airDateTitle: 'Woe\'s Hollow',
              timeoutMs: 7000,
              onDismiss: () {},
              onTimeout: onTimeout,
            ),
          ],
        ),
      ),
    );
  }

  void leaveApp(WidgetTester tester) {
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
  }

  void returnToApp(WidgetTester tester) {
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
  }

  testWidgets(
    'on a TV the countdown waits while the app is in the background',
    (tester) async {
      PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
      var timeouts = 0;
      await pump(tester, () => timeouts++);

      await tester.pump(const Duration(seconds: 2));
      leaveApp(tester);
      addTearDown(() => returnToApp(tester));
      await tester.pump(const Duration(seconds: 30));
      expect(timeouts, 0);

      returnToApp(tester);
      await tester.pump(const Duration(milliseconds: 4900));
      expect(timeouts, 0);
      await tester.pump(const Duration(milliseconds: 200));
      expect(timeouts, 1);
    },
  );

  testWidgets('on a TV the countdown stops as soon as Home is pressed', (
    tester,
  ) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    var timeouts = 0;
    await pump(tester, () => timeouts++);

    await tester.pump(const Duration(seconds: 2));
    // Android reports inactive first and hidden a moment later.
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    addTearDown(
      () => tester.binding.handleAppLifecycleStateChanged(
        AppLifecycleState.resumed,
      ),
    );
    await tester.pump(const Duration(seconds: 10));
    expect(timeouts, 0);
  });

  testWidgets('off a TV the countdown keeps running in the background', (
    tester,
  ) async {
    var timeouts = 0;
    await pump(tester, () => timeouts++);

    await tester.pump(const Duration(seconds: 2));
    leaveApp(tester);
    addTearDown(() => returnToApp(tester));
    await tester.pump(const Duration(seconds: 6));
    expect(timeouts, 1);
  });
}
