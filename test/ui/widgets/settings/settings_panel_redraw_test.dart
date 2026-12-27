import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/ui/widgets/baked_gradient.dart';
import 'package:moonfin/ui/widgets/settings/settings_panel.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin_design/moonfin_design.dart';

class _Narrow extends StatelessWidget {
  const _Narrow();

  @override
  Widget build(BuildContext context) => const Text('settings');
}

class _FullScreen extends _Narrow with FullScreenSettingsContent {
  const _FullScreen();
}

void main() {
  late BuildContext screen;
  late int builds;

  setUp(() {
    builds = 0;
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
  });
  tearDown(
    () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
  );

  Future<void> openOver(WidgetTester tester, Widget content) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) {
            screen = context;
            builds++;
            return const SizedBox.expand();
          },
        ),
      ),
    );
    SettingsPanel.open(screen, content);
    await tester.pumpAndSettle();
    expect(find.text('settings'), findsOneWidget);
    builds = 0;
  }

  Future<void> change(WidgetTester tester) async {
    SettingsPanel.rebuildWhenVisible(screen);
    await tester.pump();
  }

  Future<void> close(WidgetTester tester) async {
    Navigator.of(tester.element(find.text('settings')), rootNavigator: true)
        .pop();
    await tester.pumpAndSettle();
  }

  testWidgets('the screen under full-screen Settings rebuilds once, when '
      'Settings closes', (tester) async {
    await openOver(tester, const _FullScreen());
    await change(tester);
    await change(tester);
    expect(builds, 0);

    await close(tester);
    expect(builds, 1);

    await change(tester);
    expect(builds, 2);
  });

  testWidgets('the screen beside a narrow panel rebuilds right away', (
    tester,
  ) async {
    await openOver(tester, const _Narrow());
    await change(tester);
    expect(builds, 1);
    await close(tester);
  });

  for (final (tier, light) in [
    (GlassTier.sheen, findsOneWidget),
    (GlassTier.frost, findsNothing),
  ]) {
    testWidgets('full-screen Settings draws no ${tier.name} pane or edge', (
      tester,
    ) async {
      ThemeRegistry.setActiveById(ThemeRegistry.glassId);
      GlassSettings.tier = tier;
      GlassSettings.usePackageRenderer = tier == GlassTier.frost;
      addTearDown(() {
        ThemeRegistry.setActiveById(ThemeRegistry.moonfinId);
        GlassSettings.tier = GlassTier.solid;
        GlassSettings.usePackageRenderer = false;
      });
      await openOver(tester, const _FullScreen());
      expect(find.byType(GlassSurface), findsNothing);
      expect(find.byType(BakedGradient), light);
      expect(
        find.byWidgetPredicate(
          (widget) =>
              widget is DecoratedBox &&
              widget.position == DecorationPosition.foreground,
        ),
        findsNothing,
      );
      await close(tester);
    });
  }
}
