import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/media_bar_slide_item.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin/ui/theme/cinema_typography.dart';
import 'package:moonfin/ui/widgets/focus/cinema_card_motion.dart';
import 'package:moonfin/ui/widgets/media_card.dart';
import 'package:moonfin/ui/widgets/mediabar/cinema_hero_motion.dart';
import 'package:moonfin/ui/widgets/mediabar/makd_classic.dart';
import 'package:moonfin/ui/widgets/mediabar/media_bar_layout.dart';
import 'package:moonfin_design/moonfin_design.dart';

void main() {
  tearDown(() => ThemeRegistry.setActiveById(ThemeRegistry.moonfinId));

  test('Han titles have a smaller size and more breathing room', () {
    const base = TextStyle(fontSize: 40, height: 1);
    final latin = cinemaTitleStyle(base, 'Cinema')!;
    final han = cinemaTitleStyle(base, '电影 Cinema')!;
    expect(latin.fontSize, 40);
    expect(latin.fontWeight, FontWeight.w600);
    expect(latin.letterSpacing, lessThan(0));
    expect(han.fontSize, lessThan(latin.fontSize!));
    expect(han.height, greaterThan(latin.height!));
    expect(han.letterSpacing, 0);
  });

  test('only immediate rail and grid neighbors shift away', () {
    const focus = Rect.fromLTWH(110, 210, 100, 180);
    expect(cinemaNeighborOffset(const Rect.fromLTWH(0, 210, 100, 180), focus),
        const Offset(-5, 0));
    expect(cinemaNeighborOffset(const Rect.fromLTWH(220, 210, 100, 180), focus),
        const Offset(5, 0));
    expect(cinemaNeighborOffset(const Rect.fromLTWH(110, 10, 100, 180), focus),
        const Offset(0, -4));
    expect(cinemaNeighborOffset(const Rect.fromLTWH(110, 410, 100, 180), focus),
        const Offset(0, 4));
    expect(cinemaNeighborOffset(const Rect.fromLTWH(330, 210, 100, 180), focus),
        Offset.zero);
    expect(cinemaNeighborOffset(const Rect.fromLTWH(220, 410, 100, 180), focus),
        Offset.zero);
  });

  testWidgets('neighbors reset on reduced motion and focus loss', (tester) async {
    Future<void> host({bool active = false, bool reduced = false}) =>
        tester.pumpWidget(MaterialApp(home: MediaQuery(
          data: MediaQueryData(disableAnimations: reduced),
          child: Scaffold(body: Row(children: [
            for (var i = 0; i < 3; i++) ...[
              CinemaCardMotion(
                active: active && i == 1,
                child: SizedBox(key: ValueKey('neighbor-$i'), width: 100, height: 180),
              ),
              const SizedBox(width: 10),
            ],
          ])),
        )));
    await host();
    await tester.pumpAndSettle();
    final first = tester.getTopLeft(find.byKey(const ValueKey('neighbor-0')));
    final last = tester.getTopLeft(find.byKey(const ValueKey('neighbor-2')));
    await host(active: true);
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(find.byKey(const ValueKey('neighbor-0'))), first + const Offset(-5, 0));
    expect(tester.getTopLeft(find.byKey(const ValueKey('neighbor-2'))), last + const Offset(5, 0));
    await host(active: true, reduced: true);
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(find.byKey(const ValueKey('neighbor-0'))), first);
    await host();
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(find.byKey(const ValueKey('neighbor-2'))), last);
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
  });

  testWidgets('hero camera freezes, resumes, and obeys reduced motion', (tester) async {
    Animation<double>? zoom;
    Future<void> host({bool paused = false, bool reduced = false}) =>
        tester.pumpWidget(MediaQuery(
          data: MediaQueryData(disableAnimations: reduced),
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: CinemaHeroMotion(
              paused: paused,
              builder: (animation) {
                zoom = animation;
                return const SizedBox(width: 200, height: 100);
              },
            ),
          ),
        ));
    await host();
    await tester.pump(const Duration(seconds: 2));
    final moving = zoom!.value;
    expect(moving, greaterThan(1.025));
    await host(paused: true);
    await tester.pump(const Duration(seconds: 2));
    expect(zoom!.value, moving);
    await host();
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(zoom!.value, greaterThan(moving));
    await host(reduced: true);
    expect(zoom!.value, 1);
    await tester.pump(const Duration(seconds: 1));
    expect(zoom!.value, 1);
    expect(tester.binding.transientCallbackCount, 0);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Resume and progress keep the same play action; other layouts keep Play',
      (tester) async {
    const slide = MediaBarSlideItem(itemId: 'a', serverId: 's', title: 'A',
        runtime: Duration(minutes: 100), playbackPosition: Duration(minutes: 25));
    MakdButton? pressed;
    for (final cinema in [false, true]) {
      await tester.pumpWidget(MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: Center(child: MediaBarTreeButtons(
          item: slide, isFavorite: false, focused: null,
          kinds: cinema ? const [MakdButton.play, MakdButton.info] : null,
          onPressed: (kind) => pressed = kind,
        ))),
      ));
      expect(find.text(cinema ? 'Resume' : 'Play'), findsOneWidget);
      expect(find.byType(LinearProgressIndicator), cinema ? findsOneWidget : findsNothing);
      if (cinema) {
        expect(tester.widget<LinearProgressIndicator>(find.byType(LinearProgressIndicator)).value, .25);
        await tester.tap(find.text('Resume'));
        expect(pressed, MakdButton.play);
      }
    }
  });

  testWidgets('only Cinema cards use spring motion and honor reduced motion',
      (tester) async {
    for (final cinema in [false, true]) {
      for (final reduced in [false, true]) {
        await tester.pumpWidget(MaterialApp(home: MediaQuery(
          data: MediaQueryData(disableAnimations: reduced),
          child: Scaffold(body: Center(child: MediaCard(
            width: 100, title: 'A', showLabel: false,
            cinemaMotion: cinema, externalIsFocused: true,
          ))),
        )));
        final scale = tester.widget<AnimatedScale>(find.byType(AnimatedScale).first);
        if (cinema) {
          expect(scale.curve, Curves.easeOutBack);
          expect(scale.duration, reduced ? Duration.zero : const Duration(milliseconds: 280));
          expect(scale.scale, reduced ? 1 : 1.04);
        }
        expect(find.byType(CinemaCardMotion), cinema ? findsOneWidget : findsNothing);
        await tester.pumpAndSettle();
      }
    }
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
  });

  testWidgets('Cinema page transitions fade/slide and skip motion when requested',
      (tester) async {
    for (final id in [ThemeRegistry.moonfinId, ThemeRegistry.cinemaId]) {
      for (final reduced in [false, true]) {
        final theme = AppTheme.buildTheme(ThemeRegistry.resolveById(id));
        await tester.pumpWidget(MaterialApp(home: MediaQuery(
          data: MediaQueryData(disableAnimations: reduced),
          child: Builder(builder: (context) => theme.pageTransitionsTheme.buildTransitions(
            MaterialPageRoute<void>(builder: (_) => const SizedBox()), context,
            const AlwaysStoppedAnimation<double>(.5),
            const AlwaysStoppedAnimation<double>(0), const Text('Page'),
          )),
        )));
        final pageSlide = find.ancestor(of: find.text('Page'), matching: find.byType(SlideTransition));
        if (id == ThemeRegistry.cinemaId) {
          expect(pageSlide, reduced ? findsNothing : findsOneWidget);
        } else {
          expect(pageSlide, findsNothing);
        }
      }
    }
  });
}
