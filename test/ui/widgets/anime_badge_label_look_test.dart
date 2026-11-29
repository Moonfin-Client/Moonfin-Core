import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/repositories/anime_marker_repository.dart';
import 'package:moonfin/data/repositories/poster_badge_repository.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/ui/widgets/anime_marker_badge.dart';
import 'package:moonfin/ui/widgets/poster_badges.dart';
import 'package:server_core/server_core.dart';

class _Client extends Mock implements MediaServerClient {}

void main() {
  late PosterBadgeRepository labels;
  late AnimeMarkerRepository markers;

  setUp(() {
    final client = _Client();
    labels = PosterBadgeRepository(client)
      ..available.value = true;
    GetIt.instance
      ..registerSingleton<PosterBadgeRepository>(labels)
      ..registerSingleton<AnimeMarkerRepository>(
        markers = AnimeMarkerRepository(client),
      );
  });

  tearDown(() async {
    await GetIt.instance.reset();
  });

  Future<void> pumpPill(
    WidgetTester tester, {
    required bool filled,
    String? itemId,
  }) =>
      tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) => Center(
              child: animeAudioPill(
                AppLocalizations.of(context),
                AnimeAudioKind.dubbed,
                1.0,
                filled: filled,
                itemId: itemId,
              ),
            ),
          ),
        ),
      );

  PosterBadge drawn(WidgetTester tester) =>
      tester.widget<PosterBadgePill>(find.byType(PosterBadgePill)).badge;

  testWidgets('over artwork the pill wears the admin\'s label look', (
    tester,
  ) async {
    await pumpPill(tester, filled: true);
    // Nothing from the server yet: the plain solid label.
    expect(drawn(tester).style, 'solid');
    expect(drawn(tester).shape, 'rounded');

    labels.defaultLook.value = const PosterBadgeLook(
      style: 'dark',
      opacity: 80,
      size: 'small',
      shape: 'pill',
    );
    await tester.pump();

    final badge = drawn(tester);
    expect(badge.style, 'dark');
    expect(badge.opacity, 80);
    expect(badge.size, 'small');
    expect(badge.shape, 'pill');
    // Its own text and colour stay.
    expect(badge.color.toLowerCase(), '#238636');
  });

  testWidgets('the pill copies the label on the same poster first', (
    tester,
  ) async {
    labels.debugSetBadges('other', const [
      PosterBadge(label: '4K', color: '#FFFFFF', style: 'glass'),
    ]);
    labels.debugSetBadges('item', const [
      PosterBadge(
        label: 'HDR',
        color: '#FFFFFF',
        style: 'outline',
        corner: PosterBadgeCorner.topRight,
      ),
      PosterBadge(
        label: '1080p',
        color: '#FFFFFF',
        style: 'dark',
        shape: 'pill',
        size: 'small',
        opacity: 90,
      ),
    ]);
    // The plugin's default look loses to the label right beside the pill.
    labels.defaultLook.value = const PosterBadgeLook(style: 'light');

    await pumpPill(tester, filled: true, itemId: 'item');
    await tester.pump();

    // The top left label, where the pill stacks, not the first one sent.
    final badge = drawn(tester);
    expect(badge.style, 'dark');
    expect(badge.shape, 'pill');
    expect(badge.size, 'small');
    expect(badge.opacity, 90);
    expect(badge.label, isNot('1080p'));
    expect(badge.color.toLowerCase(), '#238636');
  });

  testWidgets('a poster with no label takes the most common look', (
    tester,
  ) async {
    labels.debugSetBadges('a', const [
      PosterBadge(label: '4K', color: '#FFFFFF', style: 'dark'),
      PosterBadge(label: 'HDR', color: '#FFFFFF', style: 'dark'),
    ]);
    labels.debugSetBadges('b', const [
      PosterBadge(label: 'DV', color: '#FFFFFF', style: 'outline'),
    ]);
    labels.debugSetBadges('bare', const []);

    await pumpPill(tester, filled: true, itemId: 'bare');
    await tester.pump();
    expect(drawn(tester).style, 'dark');
  });

  testWidgets('the admin can keep the original look on posters', (
    tester,
  ) async {
    markers.posterLook = AnimePosterLook.original;
    labels.debugSetBadges('item', const [
      PosterBadge(label: '1080p', color: '#FFFFFF', style: 'dark'),
    ]);
    await pumpPill(tester, filled: true, itemId: 'item');
    await tester.pump();

    expect(find.byType(PosterBadgePill), findsNothing);
    expect(find.text('DUBBED'), findsOneWidget);
  });

  test('the poster look is read from the plugin, following labels by default', () {
    expect(parseAnimePosterLook('original'), AnimePosterLook.original);
    expect(parseAnimePosterLook('labels'), AnimePosterLook.labels);
    expect(parseAnimePosterLook(null), AnimePosterLook.labels);
  });

  testWidgets('beside the episode info the pill follows the labels too', (
    tester,
  ) async {
    labels.debugSetBadges('item', const [
      PosterBadge(label: '1080p', color: '#FFFFFF', style: 'dark', shape: 'pill'),
    ]);
    await pumpPill(tester, filled: false, itemId: 'item');
    await tester.pump();

    expect(drawn(tester).style, 'dark');
    expect(drawn(tester).shape, 'pill');
  });

  testWidgets('with the original look the pill beside the info stays outlined', (
    tester,
  ) async {
    markers.posterLook = AnimePosterLook.original;
    labels.defaultLook.value = const PosterBadgeLook(style: 'dark');
    await pumpPill(tester, filled: false);
    expect(find.byType(PosterBadgePill), findsNothing);
    expect(find.text('DUBBED'), findsOneWidget);
  });

  test('the look is read from the server answer, and left out when missing', () {
    expect(PosterBadgeLook.tryParse(null), isNull);
    expect(
      PosterBadgeLook.tryParse({
        'style': 'glass',
        'opacity': 60,
        'size': 'large',
        'shape': 'square',
      }),
      const PosterBadgeLook(
        style: 'glass',
        opacity: 60,
        size: 'large',
        shape: 'square',
      ),
    );
    // Gaps fall back to the server's own defaults.
    expect(PosterBadgeLook.tryParse({'style': 'dark'}), const PosterBadgeLook(style: 'dark'));
  });
}
