import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/repositories/poster_badge_repository.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/widgets/media_card.dart';
import 'package:moonfin/ui/widgets/poster_badge_flags.dart';
import 'package:moonfin/ui/widgets/media_badge.dart';
import 'package:moonfin/ui/widgets/poster_badges.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _OnPaint extends CustomPainter {
  _OnPaint(this.onPaint);

  final VoidCallback onPaint;

  @override
  void paint(Canvas canvas, Size size) => onPaint();

  @override
  bool shouldRepaint(_OnPaint oldDelegate) => true;
}

class _MockRepository extends Mock implements PosterBadgeRepository {}

Future<void> _pump(WidgetTester tester, PosterBadge badge) => tester.pumpWidget(
  MaterialApp(
    home: Scaffold(
      // No width limit, like the top-left column of a card.
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            child: PosterBadgeSample(badges: [badge]),
          ),
        ],
      ),
    ),
  ),
);

void main() {
  testWidgets('a label with an icon draws both', (tester) async {
    await _pump(tester, const PosterBadge(label: 'MULTI', color: '#2563EB', icon: 'translate'));
    expect(find.text('MULTI'), findsOneWidget);
    expect(find.byIcon(Icons.translate), findsOneWidget);
  });

  testWidgets('a label with no text is its icon, named for screen readers', (tester) async {
    await _pump(tester, const PosterBadge(label: '', color: '#2563EB', icon: 'surround_sound'));
    expect(find.byType(Text), findsNothing);
    expect(find.bySemanticsLabel('surround sound'), findsOneWidget);
  });

  testWidgets('an icon the app does not know is left out', (tester) async {
    await _pump(tester, const PosterBadge(label: 'VFQ', color: '#2563EB', icon: 'dolby'));
    expect(find.text('VFQ'), findsOneWidget);
    expect(find.byType(Icon), findsNothing);

    // With no text either, there is nothing to draw: no empty pill.
    await _pump(tester, const PosterBadge(label: '', color: '#2563EB', icon: 'dolby'));
    expect(tester.getSize(find.byType(PosterBadgeSample)), Size.zero);
  });

  testWidgets('a flag stands in for the icon, alone or with text', (tester) async {
    await _pump(tester, const PosterBadge(label: 'VFQ', color: '#2563EB', icon: 'flag-ca'));
    expect(find.text('VFQ'), findsOneWidget);
    expect(find.byType(SvgPicture), findsOneWidget);

    await _pump(tester, const PosterBadge(label: '', color: '#2563EB', icon: 'flag-fr'));
    expect(find.byType(Text), findsNothing);
    expect(find.bySemanticsLabel('flag FR'), findsOneWidget);

    await _pump(tester, const PosterBadge(label: 'X', color: '#2563EB', icon: 'flag-zz'));
    expect(find.byType(SvgPicture), findsNothing);
  });

  testWidgets('a flag alone has no pill and is as tall as a text label', (tester) async {
    await _pump(tester, const PosterBadge(label: '4K', color: '#2563EB'));
    final textHeight = tester.getSize(find.byType(PosterBadgeSample)).height;

    await _pump(tester, const PosterBadge(label: '', color: '#2563EB', icon: 'flag-es-ct'));
    expect(tester.getSize(find.byType(PosterBadgeSample)).height, moreOrLessEquals(textHeight, epsilon: 0.01));

    // No padding, so its left edge sits where the other labels start.
    final flag = tester.getTopLeft(find.byType(SvgPicture));
    expect(flag.dx, tester.getTopLeft(find.byType(PosterBadgeSample)).dx);
    expect(find.bySemanticsLabel('flag ES-CT'), findsOneWidget);
  });

  testWidgets('every flag is bundled and draws', (tester) async {
    for (final code in posterBadgeFlags) {
      final file = File('assets/icons/flags/$code.svg');
      expect(file.existsSync(), isTrue, reason: '$code.svg is missing');
      await tester.runAsync(
        () => vg.loadPicture(SvgStringLoader(file.readAsStringSync()), null),
      );
    }
  });

  testWidgets('bottom-right labels sit above what the card puts there', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues(const {});
    final store = PreferenceStore();
    await store.init();
    final repository = _MockRepository();
    when(() => repository.rulesListeners).thenReturn({});
    when(() => repository.maxPerCorner).thenReturn(3);
    when(() => repository.peek('ep')).thenReturn(const [
      PosterBadge(
        label: '4K',
        color: '#2563EB',
        corner: PosterBadgeCorner.bottomRight,
      ),
    ]);
    GetIt.instance
      ..registerSingleton<UserPreferences>(UserPreferences(store))
      ..registerSingleton<PosterBadgeRepository>(repository);
    addTearDown(GetIt.instance.reset);

    const owner = ValueKey('owner');
    Future<void> pump(Widget? bottomRight) => tester.pumpWidget(
      MaterialApp(
        home: Center(
          child: SizedBox(
            width: 200,
            height: 120,
            child: PosterBadgeCorners(itemId: 'ep', bottomRight: bottomRight),
          ),
        ),
      ),
    );

    await pump(null);
    final alone = tester.getRect(find.byType(PosterBadgePill));

    await pump(const SizedBox(key: owner, width: 40, height: 40));
    final pill = tester.getRect(find.byType(PosterBadgePill));
    final below = tester.getRect(find.byKey(owner));
    expect(below.bottomRight, alone.bottomRight);
    expect(pill.bottom, below.top);
    expect(pill.right, alone.right);

    // Nothing drawn there leaves the label where it always was.
    await pump(const SizedBox.shrink());
    expect(tester.getRect(find.byType(PosterBadgePill)), alone);

    // Short of room, both shrink to stay below the watched tick. With too
    // little for that, the owner picture goes and the labels keep their size.
    Future<Rect> shortCard(double height, Widget bottomRight) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Center(
            child: SizedBox(
              width: 150,
              height: height,
              child: PosterBadgeCorners(
                itemId: 'ep',
                top: 40,
                bottom: 44,
                bottomRight: bottomRight,
              ),
            ),
          ),
        ),
      );
      return tester.getRect(find.byType(PosterBadgePill));
    }

    var painted = false;
    final picture = CustomPaint(
      key: owner,
      size: const Size(40, 40),
      painter: _OnPaint(() => painted = true),
    );
    final shrunk = await shortCard(120, picture);
    expect(painted, isTrue);
    expect(shrunk.height, lessThan(alone.height));
    final cardTop = tester.getRect(find.byType(PosterBadgeCorners)).top;
    expect(shrunk.top, greaterThanOrEqualTo(cardTop + 40 - 0.01));

    for (final height in [84.0, 100.0]) {
      final labelsOnly = await shortCard(height, const SizedBox.shrink());
      expect(labelsOnly.height, moreOrLessEquals(alone.height));
      painted = false;
      expect(await shortCard(height, picture), labelsOnly);
      expect(painted, isFalse);
    }

    // A media card stacks its own badge the same way.
    await tester.pumpWidget(
      const MaterialApp(
        home: Center(
          child: MediaCard(
            aspectRatio: 16 / 9,
            width: 200,
            posterBadgeItemId: 'ep',
            bottomRightBadge: SizedBox(key: owner, width: 40, height: 40),
          ),
        ),
      ),
    );
    expect(
      tester.getRect(find.byType(PosterBadgePill)).bottom,
      lessThanOrEqualTo(tester.getRect(find.byKey(owner)).top),
    );

    // On a small watched card the stack shrinks to stay below the tick.
    when(() => repository.peek('ep')).thenReturn([
      for (final label in ['4K', 'HDR'])
        PosterBadge(
          label: label,
          color: '#2563EB',
          corner: PosterBadgeCorner.bottomRight,
        ),
    ]);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpWidget(
      const MaterialApp(
        home: Center(
          child: MediaCard(
            aspectRatio: 16 / 9,
            width: 168,
            isPlayed: true,
            itemType: 'Episode',
            posterBadgeItemId: 'ep',
            bottomRightBadge: SizedBox(key: owner, width: 34, height: 38),
          ),
        ),
      ),
    );
    expect(find.byType(PosterBadgePill), findsNWidgets(2));
    final tick = tester.getRect(find.byType(MediaWatchedBadge));
    for (final label in ['4K', 'HDR']) {
      expect(
        tester.getRect(find.text(label)).top,
        greaterThanOrEqualTo(tick.bottom),
      );
    }
  });
}
