import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin/data/models/media_bar_slide_item.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/widgets/mediabar/aya_media_bar.dart';
import 'package:moonfin/ui/widgets/offline_aware_image.dart';

import '../../util/media_segment_fakes.dart' show testPrefs;

Widget _focusedBar() => MaterialApp(
  home: Scaffold(
    body: Focus(
      autofocus: true,
      child: AyaMediaBar(
        items: const [
          MediaBarSlideItem(
            itemId: 'item',
            serverId: 'server',
            title: 'Item',
            backdropUrl: 'https://example.invalid/backdrop.jpg',
          ),
        ],
        activeIndex: 0,
        height: 300,
        padding: EdgeInsets.zero,
        focusExpansionEnabled: true,
      ),
    ),
  ),
);

void main() {
  late UserPreferences prefs;

  setUp(() async {
    await GetIt.instance.reset();
    prefs = await testPrefs();
    GetIt.instance.registerSingleton<UserPreferences>(prefs);
  });

  tearDown(() async {
    await GetIt.instance.reset();
    prefs.dispose();
  });

  testWidgets('the focus border takes the Focus Border Color setting', (
    tester,
  ) async {
    await prefs.set(UserPreferences.focusColor, AppTheme.teal);
    await tester.pumpWidget(_focusedBar());
    await tester.pump();

    final borders = tester
        .widgetList<Container>(find.byType(Container))
        .map((c) => c.decoration)
        .whereType<BoxDecoration>()
        .map((d) => d.border)
        .whereType<Border>();
    expect(borders.single.top.color, Color(AppTheme.teal.colorValue));
  });

  testWidgets('the backdrop holds still while the bar has focus', (
    tester,
  ) async {
    await tester.pumpWidget(_focusedBar());
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    final settled = tester.getRect(find.byType(OfflineAwareImage));

    await tester.pump(const Duration(seconds: 4));
    expect(tester.getRect(find.byType(OfflineAwareImage)), settled);
  });

  testWidgets('a long slideshow keeps its bars on a phone screen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AyaMediaBar(
            items: [
              for (var i = 0; i < 30; i++)
                MediaBarSlideItem(
                  itemId: '$i',
                  serverId: 'server',
                  title: '$i',
                ),
            ],
            activeIndex: 0,
            height: 300,
            padding: EdgeInsets.zero,
            focusExpansionEnabled: false,
          ),
        ),
      ),
    );
    await tester.pump();

    final bars = tester.getRect(find.byType(MediaBarIndicatorBars));
    expect(bars.left, greaterThanOrEqualTo(0));
    expect(bars.right, lessThanOrEqualTo(390));
  });
}
