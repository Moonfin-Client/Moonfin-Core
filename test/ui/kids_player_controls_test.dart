import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/ui/screens/playback/kids_player_controls.dart';

void main() {
  late List<String> pressed;
  late FocusNode playFocus;
  late FocusNode homeFocus;

  setUp(() {
    pressed = [];
    playFocus = FocusNode();
    homeFocus = FocusNode();
  });

  tearDown(() {
    playFocus.dispose();
    homeFocus.dispose();
  });

  Future<void> pump(
    WidgetTester tester, {
    double progress = 0.2,
    bool withWords = true,
    bool withUpNext = true,
    bool withLanguage = false,
  }) async {
    tester.view.physicalSize = const Size(1280, 720);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: KidsPlayerControls(
            showName: 'Bluey',
            episodeName: 'Keepy Uppy',
            tick: ValueNotifier(0),
            progress: () => progress,
            isPlaying: true,
            playFocusNode: playFocus,
            homeFocusNode: homeFocus,
            onHome: () => pressed.add('home'),
            onPlayPause: () => pressed.add('play'),
            onBack: () => pressed.add('back'),
            onForward: () => pressed.add('forward'),
            onToggleWords: withWords ? () => pressed.add('words') : null,
            languageName: withLanguage ? 'Español' : null,
            onNextLanguage: withLanguage ? () => pressed.add('language') : null,
            upNext: withUpNext
                ? KidsUpNext(
                    title: 'Daddy Robot',
                    number: 8,
                    onPlay: () => pressed.add('next'),
                  )
                : null,
          ),
        ),
      ),
    );
  }

  testWidgets('each button does its own thing', (tester) async {
    await pump(tester);
    await tester.tap(find.text('Home'));
    await tester.tap(find.byIcon(Icons.fast_rewind_rounded));
    await tester.tap(find.byIcon(Icons.pause_rounded));
    await tester.tap(find.byIcon(Icons.fast_forward_rounded));
    await tester.tap(find.text('Words on screen'));
    await tester.tap(find.text('Daddy Robot'));
    expect(pressed, ['home', 'back', 'play', 'forward', 'words', 'next']);
  });

  testWidgets('the remote presses the focused button', (tester) async {
    await pump(tester);
    playFocus.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    expect(pressed, ['play']);
  });

  testWidgets('up and down move between the two rows', (tester) async {
    await pump(tester);
    playFocus.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pump();
    expect(homeFocus.hasFocus, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(playFocus.hasFocus, isTrue);
  });

  testWidgets('left and right walk the bottom row and stop at its ends', (
    tester,
  ) async {
    await pump(tester);
    playFocus.requestFocus();
    await tester.pump();
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.pump();
    }
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    for (var i = 0; i < 5; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
    }
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    expect(pressed, ['words', 'next']);
  });

  testWidgets('the language button sits right of Home and moves on', (
    tester,
  ) async {
    await pump(tester, withLanguage: true);
    expect(find.text('Español'), findsOneWidget);
    homeFocus.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.select);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(playFocus.hasFocus, isTrue);
    expect(pressed, ['language']);
  });

  testWidgets('no words to show and no next episode leave them out', (
    tester,
  ) async {
    await pump(tester, withWords: false, withUpNext: false);
    expect(find.text('Words on screen'), findsNothing);
    expect(find.text('Daddy Robot'), findsNothing);
  });

  testWidgets('the bar says almost done only near the end', (tester) async {
    await pump(tester, progress: 0.3);
    expect(find.text('Almost done!'), findsNothing);
    await pump(tester, progress: 0.8);
    expect(find.text('Almost done!'), findsOneWidget);
  });
}
