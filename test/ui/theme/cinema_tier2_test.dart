import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/ui/screens/detail/cinema/cinema_episode_row.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin/ui/widgets/adaptive/adaptive_list_section.dart';
import 'package:moonfin/ui/widgets/playback/chapter_marker_track.dart';
import 'package:moonfin/ui/widgets/playback/trickplay.dart';
import 'package:moonfin/ui/widgets/profile_carousel.dart';
import 'package:moonfin/ui/widgets/settings/clean_settings_typography.dart';
import 'package:moonfin/ui/widgets/sliding_pill_tabs.dart';
import 'package:moonfin_design/moonfin_design.dart';

const _episode = AggregatedItem(id: 'e', serverId: 's', rawData: {
  'Name': 'A long episode title 电影',
  'Type': 'Episode',
  'IndexNumber': 2,
  'IndexNumberEnd': 3,
  'RunTimeTicks': 18000000000,
  'UserData': {'PlayedPercentage': 150.0},
});

Widget _app(Widget child, {double scale = 1, bool reduced = false}) => MaterialApp(
  theme: AppTheme.buildTheme(ThemeRegistry.active),
  home: MediaQuery(
    data: MediaQueryData(textScaler: TextScaler.linear(scale),
        disableAnimations: reduced),
    child: Scaffold(body: child),
  ),
);

void main() {
  setUp(() => ThemeRegistry.setActiveById(ThemeRegistry.cinemaId));
  tearDown(() => ThemeRegistry.setActiveById(ThemeRegistry.moonfinId));

  for (final width in [280.0, 620.0]) {
    for (final scale in [1.0, 2.0]) {
      testWidgets('episode row fits $width at scale $scale and keeps actions',
          (tester) async {
        var opened = 0;
        var menus = 0;
        await tester.pumpWidget(_app(
          Align(
            alignment: Alignment.topLeft,
            child: Builder(builder: (context) => SizedBox(
              width: width,
              height: CinemaEpisodeRow.height(context, width),
              child: CinemaEpisodeRow(
                episode: _episode,
                imageUrl: null,
                description: 'A long overview that wraps onto multiple lines.',
                onTap: () => opened++,
                onLongPress: () => menus++,
              ),
            )),
          ),
          scale: scale,
        ));
        expect(tester.takeException(), isNull);
        expect(find.text('2-3 · A long episode title 电影'), findsOneWidget);
        expect(tester.widget<LinearProgressIndicator>(
            find.byType(LinearProgressIndicator)).value, 1);
        await tester.tap(find.byType(InkWell));
        expect(opened, 1);
        await tester.longPress(find.byType(InkWell));
        expect(menus, 1);
      });
    }
  }

  testWidgets('episode row retains caller keyboard handling', (tester) async {
    final node = FocusNode();
    addTearDown(node.dispose);
    var handled = 0;
    await tester.pumpWidget(_app(CinemaEpisodeRow(
      episode: _episode, imageUrl: null, focusNode: node, onTap: () {},
      onKeyEvent: (_, event) {
        if (event is KeyDownEvent && event.logicalKey == LogicalKeyboardKey.arrowUp) {
          handled++;
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
    )));
    node.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    expect(handled, 1);
  });

  for (final id in ThemeRegistry.builtInIds) {
    testWidgets('$id keeps its secondary page presentation', (tester) async {
      ThemeRegistry.setActiveById(id);
      final cinema = id == ThemeRegistry.cinemaId;
      late ThemeData settings;
      await tester.pumpWidget(_app(Builder(builder: (context) =>
        withCleanSettingsTypography(context, Builder(builder: (context) {
          settings = Theme.of(context);
          return adaptiveListSection(children: const [ListTile(title: Text('Account'))]);
        })),
      )));
      expect(find.text('Account'), findsOneWidget);
      expect(settings.textTheme.bodyLarge?.fontFamily, cinema
          ? AppTheme.buildTheme(ThemeRegistry.active).textTheme.bodyLarge?.fontFamily
          : kCleanSettingsFontFamily);
      if (cinema) {
        expect(settings.scaffoldBackgroundColor, AppColorScheme.background);
        expect(settings.listTileTheme.tileColor, AppColorScheme.surface);
      }
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('Cinema season pills and profiles skip animation when reduced',
      (tester) async {
    await tester.pumpWidget(_app(Column(children: [
      SlidingPillTabs(labels: const ['Season 1', 'Season 2'],
          selectedIndex: 0, onChanged: (_) {}),
      const ProfileDots(count: 3, selected: 1),
    ]), reduced: true));
    await tester.pump();
    for (final animation in tester.widgetList<AnimatedContainer>(
        find.descendant(of: find.byType(ProfileDots), matching: find.byType(AnimatedContainer)))) {
      expect(animation.duration, Duration.zero);
    }
    for (final animation in tester.widgetList<AnimatedPositioned>(
        find.descendant(of: find.byType(SlidingPillTabs), matching: find.byType(AnimatedPositioned)))) {
      expect(animation.duration, Duration.zero);
    }
  });

  testWidgets('reduced-motion profile strip reveals selection immediately',
      (tester) async {
    final entries = [
      for (var i = 0; i < 8; i++) ProfileEntry(id: '$i', name: 'User $i'),
    ];
    Widget strip(int selected) => _app(Align(
      alignment: Alignment.topLeft,
      child: SizedBox(width: 180, child: ProfileStrip(
        entries: entries, selected: selected, onSelected: (_) {},
      )),
    ), reduced: true);
    await tester.pumpWidget(strip(0));
    await tester.pump();
    await tester.pumpWidget(strip(7));
    await tester.pump();
    final scroll = tester.state<ScrollableState>(find.descendant(
      of: find.byType(ProfileStrip), matching: find.byType(Scrollable),
    )).position;
    expect(scroll.pixels, scroll.maxScrollExtent);
    expect(scroll.isScrollingNotifier.value, isFalse);
    expect(tester.takeException(), isNull);
  });

  testWidgets('trickplay keeps supplied content and chapter marks ignore input',
      (tester) async {
    await tester.pumpWidget(_app(Column(children: [
      Trickplay(tileWidth: 160, tileHeight: 90, timeLabel: '12:34',
          content: (_) => const ColoredBox(color: Colors.blue)),
      const ChapterMarkerTrack(positionsMs: [100, 500], durationMs: 1000,
          color: Colors.amber),
    ])));
    expect(find.text('12:34'), findsOneWidget);
    expect(find.descendant(of: find.byType(ChapterMarkerTrack),
        matching: find.byType(IgnorePointer)), findsOneWidget);
    await tester.pumpWidget(_app(const ChapterMarkerTrack(
        positionsMs: [], durationMs: 0)));
    expect(find.descendant(of: find.byType(ChapterMarkerTrack),
        matching: find.byType(CustomPaint)), findsNothing);
  });
}
