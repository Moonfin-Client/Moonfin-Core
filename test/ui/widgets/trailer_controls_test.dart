import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/playback/prismatic_preview_player.dart';
import 'package:moonfin/ui/widgets/player_volume_control.dart';
import 'package:moonfin/ui/widgets/trailer_controls.dart';
import 'package:prismatic_engine/mock.dart';
import 'package:prismatic_engine/prismatic_engine.dart';

import '../../util/media_segment_fakes.dart';

void main() {
  late PrismaticController engine;
  late PrismaticPreviewPlayer player;

  double volume(WidgetTester tester) => tester
      .widget<PlayerVolumeControl>(find.byType(PlayerVolumeControl))
      .volume;

  double opacity(WidgetTester tester) =>
      tester.widget<AnimatedOpacity>(find.byType(AnimatedOpacity)).opacity;

  Future<void> show(WidgetTester tester, [PrismaticMockEngine? mock]) async {
    engine = PrismaticController(mock ?? PrismaticMockEngine());
    player = PrismaticPreviewPlayer(await testPrefs(), engine: engine);
    engine.open(const LocalMediaSource('trailer.mp4'));
    await player.resume();
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Scaffold(body: TrailerControls(player: player)),
      ),
    );
    await tester.pump();
  }

  Future<void> close(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    final closing = player.dispose();
    await tester.pump(const Duration(seconds: 1));
    await closing;
  }

  testWidgets('the keys pause, seek and change the volume', (tester) async {
    await show(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    expect(engine.isPaused, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    expect(engine.isPaused, isFalse);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    expect(engine.position, const Duration(seconds: 10));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    expect(engine.position, const Duration(seconds: 5));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
    expect(engine.position, Duration.zero);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(volume(tester), closeTo(0.95, 0.001));
    await tester.sendKeyEvent(LogicalKeyboardKey.keyM);
    await tester.pump();
    expect(volume(tester), 0);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyM);
    await tester.pump();
    expect(volume(tester), closeTo(0.95, 0.001));
    await close(tester);
  }, variant: TargetPlatformVariant.desktop());

  testWidgets('the captions stay above them while they show', (tester) async {
    final mock = PrismaticMockEngine();
    await show(tester, mock);
    expect(mock.subtitleClearance, 0);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    await tester.pump();
    expect(mock.subtitleClearance, greaterThan(0));
    await tester.pump(const Duration(seconds: 4));
    expect(mock.subtitleClearance, 0);
    await close(tester);
  });

  testWidgets('they hide while it plays and stay while it is paused', (
    tester,
  ) async {
    await show(tester);
    expect(opacity(tester), 0);
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: Offset.zero);
    await mouse.moveTo(const Offset(200, 200));
    await tester.pump();
    expect(opacity(tester), 1);
    expect(
      tester.getSize(find.byType(Slider).first).height,
      lessThan(100),
      reason: 'the bar must leave the picture free',
    );
    await tester.pump(const Duration(seconds: 4));
    expect(opacity(tester), 0);

    await tester.sendKeyEvent(LogicalKeyboardKey.space);
    await tester.pump(const Duration(seconds: 4));
    expect(opacity(tester), 1);
    await mouse.removePointer();
    await close(tester);
  }, variant: TargetPlatformVariant.desktop());

  testWidgets('a tap shows and hides them on a phone', (tester) async {
    await show(tester);
    await tester.tapAt(const Offset(200, 200));
    await tester.pump();
    expect(opacity(tester), 1);
    expect(find.byType(PlayerVolumeControl), findsNothing);
    await tester.tapAt(const Offset(200, 200));
    await tester.pump();
    expect(opacity(tester), 0);

    await tester.tapAt(const Offset(200, 200));
    await tester.pump();
    await tester.tap(find.byType(IconButton));
    await tester.pump();
    expect(engine.isPaused, isTrue);
    await tester.tapAt(const Offset(200, 200));
    await tester.pump(const Duration(seconds: 4));
    expect(opacity(tester), 1, reason: 'a paused trailer keeps them');
    await close(tester);
  }, variant: TargetPlatformVariant.mobile());
}
