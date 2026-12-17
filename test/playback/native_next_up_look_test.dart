import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/playback/native_next_up_look.dart';
import 'package:moonfin_design/moonfin_design.dart';

void main() {
  tearDown(() {
    ThemeRegistry.setActiveById(ThemeRegistry.moonfinId);
    GlassSettings.tier = GlassTier.solid;
  });

  Future<Map<String, Object?>> look(
    WidgetTester tester, {
    String? font,
    double ratio = 3,
  }) async {
    late Map<String, Object?> result;
    await tester.pumpWidget(
      MaterialApp(
        theme: ThemeData(
          platform: TargetPlatform.iOS,
          fontFamily: font,
          fontFamilyFallback: const ['NotoSans'],
        ),
        home: Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(context).copyWith(devicePixelRatio: ratio),
            child: Builder(
              builder: (context) {
                result = nativeNextUpLook(context, centered: true);
                return const SizedBox();
              },
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return result;
  }

  testWidgets('names the font Flutter really draws', (tester) async {
    expect((await look(tester))['font'], 'NotoSans');
    expect((await look(tester, font: 'Rajdhani'))['font'], 'Rajdhani');
  });

  testWidgets('carries how far the canvas is scaled up', (tester) async {
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    expect((await look(tester, ratio: 3))['scale'], 1.5);
  });

  testWidgets('takes borders and corners from the theme', (tester) async {
    ThemeRegistry.setActiveById(ThemeRegistry.moonfinId);
    expect((await look(tester))['square'], false);

    ThemeRegistry.setActiveById(ThemeRegistry.eightbitHeroId);
    final pixel = await look(tester);
    final border = ThemeRegistry.active.borders.focusBorder;
    expect(pixel['square'], true);
    expect(pixel['focusBorder'], {
      'color': border.color.toARGB32(),
      'width': border.width,
    });
  });

  testWidgets('only blurs on the tiers that do', (tester) async {
    ThemeRegistry.setActiveById(ThemeRegistry.glassId);
    GlassSettings.tier = GlassTier.liquid;
    final liquid = await look(tester);
    GlassSettings.tier = GlassTier.sheen;
    final sheen = await look(tester);

    expect((liquid['blurs'], liquid['rim']), (true, true));
    expect((sheen['blurs'], sheen['rim']), (false, true));
    expect(sheen['fill'], isNot(liquid['fill']));
  });
}
