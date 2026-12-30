import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/viewmodels/live_tv_guide_view_model.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/playback/multiview/multiview_controller.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/livetv/live_tv_multiview_screen.dart';
import 'package:moonfin/ui/screensaver/screensaver_controller.dart';
import 'package:moonfin/ui/widgets/overlay_sheet.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../support/multiview_fakes.dart';

class _Client extends Mock implements MediaServerClient {}

class _Screensaver extends Fake implements ScreensaverController {
  bool multiviewActive = false;

  @override
  void setMultiviewActive(bool active) => multiviewActive = active;
}

void main() {
  group('multiviewLayout', () {
    const landscape = Size(1600, 900);
    const portrait = Size(900, 1600);

    test('fills the screen without overlap for every count', () {
      for (final size in [landscape, portrait]) {
        for (var count = 1; count <= 4; count++) {
          final rects = multiviewLayout(count, size);
          expect(rects, hasLength(count));
          final area = rects.fold(0.0, (sum, r) => sum + r.width * r.height);
          expect(area, closeTo(size.width * size.height, 1));
          for (final a in rects) {
            for (final b in rects) {
              if (identical(a, b)) continue;
              final shared = a.intersect(b);
              expect(shared.width < 0.01 || shared.height < 0.01, isTrue);
            }
          }
        }
      }
    });

    test('two sit side by side, or stacked in portrait', () {
      final wide = multiviewLayout(2, landscape);
      expect(wide[0].top, wide[1].top);
      final tall = multiviewLayout(2, portrait);
      expect(tall[0].left, tall[1].left);
    });

    test('three are one large and two small', () {
      for (final size in [landscape, portrait]) {
        final [large, a, b] = multiviewLayout(3, size);
        expect(a.size, b.size);
        expect(large.width * large.height, greaterThan(2 * a.width * a.height));
      }
    });
  });

  group('screen', () {
    late MultiviewHarness h;
    late _Screensaver screensaver;
    GuideChannel? result;
    var popped = false;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      final store = PreferenceStore();
      await store.init();
      GetIt.instance
        ..registerSingleton<UserPreferences>(UserPreferences(store))
        ..registerSingleton<ScreensaverController>(
          screensaver = _Screensaver(),
        );
      result = null;
      popped = false;
    });

    tearDown(GetIt.instance.reset);

    Future<void> settle(WidgetTester tester) async {
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    /// Opens the screen on channel 1 and adds the rest from the picker.
    Future<void> open(WidgetTester tester, {int count = 2}) async {
      tester.view
        ..physicalSize = const Size(1600, 900)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      h = MultiviewHarness();
      final channels = [
        for (var i = 1; i <= 5; i++) channel('$i'),
        const GuideChannel(
          id: '6',
          name: 'Channel 6',
          number: '6.1',
          rawData: {},
        ),
      ];
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () async {
                result = await Navigator.of(context).push<GuideChannel>(
                  MaterialPageRoute(
                    builder: (_) => LiveTvMultiviewScreen(
                      client: _Client(),
                      channels: channels,
                      initialChannel: channels.first,
                      controller: h.controller,
                    ),
                  ),
                );
                popped = true;
              },
              child: const Text('open'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await settle(tester);
      for (var i = 2; i <= count; i++) {
        if (i > 2) {
          await tester.tap(find.byTooltip('Add channel'));
          await settle(tester);
        }
        await tester.tap(find.text('Channel $i').last);
        await settle(tester);
      }
      expect(h.controller.tiles, hasLength(count));
    }

    /// Lets the screen's timers run out before the test ends.
    Future<void> close(WidgetTester tester) async {
      if (!popped) await tester.binding.handlePopRoute();
      await settle(tester);
      expect(popped, isTrue);
      expect(h.server.busy, isEmpty);
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 10));
    }

    Finder highlighted() => find.byWidgetPredicate(
      (widget) =>
          widget is Container &&
          widget.foregroundDecoration is BoxDecoration &&
          (widget.foregroundDecoration! as BoxDecoration).border!.top.color ==
              AppColorScheme.accent,
    );

    testWidgets('asks for a second channel, and a tap moves sound and border', (
      tester,
    ) async {
      await open(tester);
      expect(highlighted(), findsOneWidget);
      expect(tester.getCenter(highlighted()).dx, lessThan(800));

      await tester.tapAt(const Offset(1200, 300));
      await settle(tester);
      expect(h.audible, [h.playerOf(1)]);
      expect(highlighted(), findsOneWidget);
      expect(tester.getCenter(highlighted()).dx, greaterThan(800));
      await close(tester);
    });

    testWidgets('arrow keys move the selection and Enter opens the actions', (
      tester,
    ) async {
      await open(tester, count: 4);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await settle(tester);
      expect(h.controller.selected, h.controller.tiles[1]);
      expect(h.audible, [h.playerOf(1)]);

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await settle(tester);
      expect(h.controller.selected, h.controller.tiles[3]);

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await settle(tester);
      expect(find.text('Remove'), findsOneWidget);
      // Full, so there is no room to offer another.
      expect(find.text('Add channel'), findsNothing);
      await tester.tap(find.text('Remove'));
      await settle(tester);
      expect(h.controller.tiles.map((tile) => tile.channel.id), [
        '1',
        '2',
        '3',
      ]);
      await close(tester);
    });

    testWidgets('arrow keys stay on the tiles while the buttons show, and Tab '
        'still reaches those', (tester) async {
      await open(tester, count: 4);
      final tiles = h.controller.tiles;
      Future<void> press(LogicalKeyboardKey key, int expected) async {
        await tester.sendKeyEvent(key);
        await tester.pump();
        expect(find.byTooltip('Remove'), findsOneWidget);
        expect(FocusManager.instance.primaryFocus?.debugLabel, 'MultiviewTile');
        expect(tiles.indexOf(h.controller.selected!), expected);
      }

      const down = LogicalKeyboardKey.arrowDown;
      const right = LogicalKeyboardKey.arrowRight;
      const up = LogicalKeyboardKey.arrowUp;
      const left = LogicalKeyboardKey.arrowLeft;
      await press(down, 2);
      await press(right, 3);
      // Nothing lies beyond the edge, not even the buttons.
      await press(down, 3);
      await press(right, 3);
      await press(left, 2);
      await press(up, 0);
      await press(right, 1);
      await press(down, 3);

      bool onButton() =>
          FocusManager.instance.primaryFocus?.context
              ?.findAncestorWidgetOfExactType<IconButton>() !=
          null;
      for (var i = 0; i < 4 && !onButton(); i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.tab);
        await tester.pump();
      }
      expect(onButton(), isTrue);
      // Back on a tile, an arrow key doesn't return to the button.
      await tester.sendKeyEvent(up);
      await tester.pump();
      expect(onButton(), isFalse);
      await tester.sendKeyEvent(down);
      await tester.pump();
      expect(onButton(), isFalse);
      await close(tester);
    });

    testWidgets('a failed tile shows its own error and retries', (
      tester,
    ) async {
      await open(tester);
      h.server.failing.add('5');
      h.controller.change(h.controller.tiles[1], channel('5'));
      // As long as a busy tuner is asked for again.
      for (var i = 0; i < 11; i++) {
        await tester.pump(const Duration(seconds: 1));
      }
      await settle(tester);
      expect(find.text('Failed to play Channel 5'), findsOneWidget);
      expect(h.controller.tiles[0].status, MultiviewTileStatus.playing);

      h.server.failing.clear();
      await tester.tap(find.widgetWithText(TextButton, 'Retry'));
      await settle(tester);
      expect(find.text('Failed to play Channel 5'), findsNothing);
      expect(h.controller.tiles[1].status, MultiviewTileStatus.playing);
      await close(tester);
    });

    testWidgets('fullscreen leaves with the channel once all are released', (
      tester,
    ) async {
      await open(tester);
      await tester.tapAt(const Offset(1200, 300));
      await settle(tester);
      await tester.tap(find.byTooltip('Fullscreen'));
      await settle(tester);
      expect(popped, isTrue);
      expect(result?.id, '2');
      await close(tester);
    });

    testWidgets('a full multiview hands its channel over once a tuner is free, '
        'and Back meanwhile gives the channel up', (tester) async {
      for (final back in [false, true]) {
        popped = false;
        result = null;
        await open(tester, count: 4);
        await tester.tap(find.byTooltip('Fullscreen'));
        await settle(tester);
        expect(h.server.busy, isEmpty);
        expect(popped, isFalse);
        if (back) {
          await tester.binding.handlePopRoute();
          await settle(tester);
          expect(popped, isTrue);
          expect(result, isNull);
        } else {
          await tester.pump(MultiviewTuners.settleTime);
          await settle(tester);
          expect(popped, isTrue);
          expect(result?.id, '1');
        }
        await close(tester);
      }
    });

    testWidgets('Escape in the app waits for the streams, and leaves a dialog '
        'to close itself', (tester) async {
      await open(tester);
      expect(InlineBackInterceptor.wouldHandleBack, isTrue);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await settle(tester);
      expect(InlineBackInterceptor.wouldHandleBack, isFalse);
      await tester.binding.handlePopRoute();
      await settle(tester);

      final hold = h.server.stopHold = Completer<void>();
      expect(InlineBackInterceptor.handleBack(), isTrue);
      await settle(tester);
      expect(popped, isFalse);
      hold.complete();
      await settle(tester);
      expect(popped, isTrue);
      await close(tester);
      expect(InlineBackInterceptor.wouldHandleBack, isFalse);
    });

    testWidgets('a tile the server never answers does not hold the channel '
        'back for good', (tester) async {
      await open(tester);
      final hold = h.server.holds['5'] = Completer<void>();
      h.controller.change(h.controller.tiles[1], channel('5'));
      await settle(tester);
      await tester.tap(find.byTooltip('Fullscreen'));
      await tester.pump(const Duration(seconds: 10));
      expect(popped, isFalse);
      await tester.pump(const Duration(seconds: 16));
      await settle(tester);
      expect(popped, isTrue);
      expect(result?.id, '1');
      hold.complete();
      await close(tester);
    });

    testWidgets('a stop the server never confirms still leaves the tuner its '
        'wait before the channel is handed over', (tester) async {
      await open(tester, count: 4);
      final hold = h.server.stopHold = Completer<void>();
      await tester.tap(find.byTooltip('Fullscreen'));
      await tester.pump();
      // The release is given up after 15 seconds.
      await tester.pump(const Duration(seconds: 15));
      await tester.pump(
        MultiviewTuners.settleTime - const Duration(milliseconds: 500),
      );
      await tester.pump();
      expect(popped, isFalse);
      await settle(tester);
      expect(popped, isTrue);
      expect(result?.id, '1');
      hold.complete();
      await close(tester);
    });

    testWidgets('a dialog opened while leaving closes with the screen', (
      tester,
    ) async {
      await open(tester);
      final hold = h.server.stopHold = Completer<void>();
      await tester.binding.handlePopRoute();
      await tester.pump();
      unawaited(
        showDialog<void>(
          context: tester.element(find.byType(LiveTvMultiviewScreen)),
          builder: (_) => const Text('Shortcuts'),
        ),
      );
      await settle(tester);
      expect(find.text('Shortcuts'), findsOneWidget);
      hold.complete();
      await settle(tester);
      expect(find.text('Shortcuts'), findsNothing);
      expect(popped, isTrue);
      await close(tester);
    });

    testWidgets('a page opened while leaving stays, and leaving goes on after '
        'it', (tester) async {
      for (final fullscreen in [false, true]) {
        popped = false;
        result = null;
        await open(tester);
        expect(screensaver.multiviewActive, isTrue);
        final hold = h.server.stopHold = Completer<void>();
        if (fullscreen) {
          await tester.tap(find.byTooltip('Fullscreen'));
        } else {
          await tester.binding.handlePopRoute();
        }
        await tester.pump();
        final navigator = Navigator.of(
          tester.element(find.byType(LiveTvMultiviewScreen)),
        );
        unawaited(
          navigator.push(
            MaterialPageRoute<void>(builder: (_) => const Text('Watch party')),
          ),
        );
        await settle(tester);
        expect(screensaver.multiviewActive, isTrue);
        hold.complete();
        await settle(tester);
        expect(find.text('Watch party'), findsOneWidget);
        expect(popped, isFalse);
        expect(screensaver.multiviewActive, isFalse);

        navigator.pop();
        await settle(tester);
        expect(popped, isTrue);
        expect(result?.id, fullscreen ? '1' : null);
        await close(tester);
      }
    });

    testWidgets('leaves when other playback takes the sound, but keeps a page '
        'that is on top', (tester) async {
      for (final covered in [false, true]) {
        popped = false;
        await open(tester);
        final navigator = Navigator.of(
          tester.element(find.byType(LiveTvMultiviewScreen)),
        );
        if (covered) {
          unawaited(
            navigator.push(
              MaterialPageRoute<void>(builder: (_) => const Text('Player')),
            ),
          );
        } else {
          // The tile's actions, which have to close too.
          await tester.sendKeyEvent(LogicalKeyboardKey.enter);
        }
        await settle(tester);
        unawaited(h.arbiter.acquire(AudioProducer.mainPlayback));
        await settle(tester);
        expect(h.server.busy, isEmpty);
        expect(popped, !covered);
        if (covered) {
          expect(find.text('Player'), findsOneWidget);
          expect(screensaver.multiviewActive, isFalse);
          navigator.pop();
          await settle(tester);
          expect(popped, isTrue);
        }
        await close(tester);
      }
    });

    testWidgets('Change channel lists the channels not shown yet, with their '
        'numbers', (tester) async {
      await open(tester);
      await tester.tap(find.byTooltip('Change channel'));
      await settle(tester);
      expect(find.text('6.1  Channel 6'), findsOneWidget);
      // Only the name on its own tile.
      expect(find.textContaining('Channel 2'), findsOneWidget);
      await tester.tap(find.text('Channel 3'));
      await settle(tester);
      expect(h.controller.tiles.map((tile) => tile.channel.id), ['3', '2']);
      expect(h.server.busy, hasLength(2));
      await close(tester);
    });

    testWidgets('a remote retries a failed tile from its actions', (
      tester,
    ) async {
      await open(tester);
      h.server.failing.add('5');
      h.controller.change(h.controller.tiles[0], channel('5'));
      // As long as a busy tuner is asked for again.
      for (var i = 0; i < 11; i++) {
        await tester.pump(const Duration(seconds: 1));
      }
      await settle(tester);
      expect(h.controller.tiles[0].status, MultiviewTileStatus.failed);

      h.server.failing.clear();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await settle(tester);
      await tester.tap(find.text('Retry').last);
      await settle(tester);
      expect(h.controller.tiles[0].status, MultiviewTileStatus.playing);
      await close(tester);
    });

    testWidgets('removing the last tile, or Stop on a remote, leaves', (
      tester,
    ) async {
      for (final stop in [false, true]) {
        popped = false;
        result = null;
        await open(tester);
        if (stop) {
          await tester.sendKeyEvent(LogicalKeyboardKey.mediaStop);
        } else {
          await tester.tap(find.byTooltip('Remove'));
          await settle(tester);
          expect(popped, isFalse);
          await tester.tap(find.byTooltip('Remove'));
        }
        await settle(tester);
        expect(popped, isTrue);
        expect(result, isNull);
        await close(tester);
      }
    });

    testWidgets('moving the mouse brings the buttons back', (tester) async {
      await open(tester);
      await tester.pump(const Duration(seconds: 6));
      expect(find.byTooltip('Fullscreen'), findsNothing);
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: const Offset(100, 100));
      await mouse.moveTo(const Offset(200, 200));
      await tester.pump();
      expect(find.byTooltip('Fullscreen'), findsOneWidget);
      await mouse.removePointer();
      await close(tester);
    });

    testWidgets('an arrow key brings the channel names back', (tester) async {
      await open(tester);
      await tester.pump(const Duration(seconds: 6));
      expect(find.text('Channel 1'), findsNothing);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(find.text('Channel 1'), findsOneWidget);
      expect(h.controller.selected, h.controller.tiles[1]);
      expect(FocusManager.instance.primaryFocus?.debugLabel, 'MultiviewTile');
      await close(tester);
    });

    testWidgets('focus goes back to the tile when its button hides', (
      tester,
    ) async {
      await open(tester);
      final button = find.descendant(
        of: find.byTooltip('Fullscreen'),
        matching: find.byIcon(Icons.fullscreen_rounded),
      );
      Focus.of(tester.element(button)).requestFocus();
      await tester.pump();
      await tester.pump(const Duration(seconds: 6));
      await settle(tester);
      expect(find.byTooltip('Fullscreen'), findsNothing);
      expect(FocusManager.instance.primaryFocus?.debugLabel, 'MultiviewTile');
      await close(tester);
    });

    testWidgets(
      'Android frees the tuners in the background, desktop plays on',
      (tester) async {
        await open(tester);
        void cycle(List<AppLifecycleState> states) =>
            states.forEach(tester.binding.handleAppLifecycleStateChanged);
        const away = [
          AppLifecycleState.inactive,
          AppLifecycleState.hidden,
          AppLifecycleState.paused,
        ];
        const back = [
          AppLifecycleState.hidden,
          AppLifecycleState.inactive,
          AppLifecycleState.resumed,
        ];

        debugDefaultTargetPlatformOverride = TargetPlatform.linux;
        cycle(away);
        await tester.pump(const Duration(seconds: 1));
        expect(h.server.busy, hasLength(2));
        cycle(back);

        debugDefaultTargetPlatformOverride = TargetPlatform.android;
        cycle(away);
        await tester.pump(const Duration(seconds: 1));
        expect(h.server.busy, isEmpty);
        cycle(back);
        await settle(tester);
        expect(h.server.busy, hasLength(2));
        debugDefaultTargetPlatformOverride = null;
        await close(tester);
      },
    );
  });
}
