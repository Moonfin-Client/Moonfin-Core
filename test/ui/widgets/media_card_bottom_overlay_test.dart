import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/repositories/poster_badge_repository.dart';
import 'package:moonfin/data/utils/merged_copies.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/widgets/media_badge.dart';
import 'package:moonfin/ui/widgets/media_card.dart';
import 'package:moonfin/ui/widgets/merged_copy_picker.dart';
import 'package:moonfin/ui/widgets/poster_badges.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Badges extends Mock implements PosterBadgeRepository {}

void main() {
  late _Badges badges;
  late List<PosterBadge> labels;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    badges = _Badges();
    when(() => badges.maxPerCorner).thenReturn(2);
    when(() => badges.rulesListeners).thenReturn({});
    when(() => badges.defaultLook).thenReturn(ValueNotifier(null));
    labels = const [
      PosterBadge(
        label: '4K',
        color: '#2563EB',
        corner: PosterBadgeCorner.bottomLeft,
      ),
      PosterBadge(
        label: 'HDR',
        color: '#2563EB',
        corner: PosterBadgeCorner.bottomRight,
      ),
    ];
    when(() => badges.peek(any())).thenAnswer((_) => labels);
    GetIt.instance
      ..registerSingleton<UserPreferences>(UserPreferences(store))
      ..registerSingleton<PosterBadgeRepository>(badges);
  });

  tearDown(() => GetIt.instance.reset());

  final item = AggregatedItem(
    id: 'm1',
    serverId: 'a',
    rawData: {'Id': 'm1', 'Name': 'Glass Orchard', 'Type': 'Movie', 'ProviderIds': {'Tmdb': '4242'}},
  );

  Future<void> pump(
    WidgetTester tester, {
    required double width,
    required double aspectRatio,
    String serverName = 'Attic',
    double textScale = 1,
    bool merged = false,
  }) => tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(textScaler: TextScaler.linear(textScale)),
        child: child!,
      ),
      home: Scaffold(
        body: Align(
          alignment: Alignment.topLeft,
          child: Builder(
            builder: (context) => MediaCard(
              title: 'Glass Orchard',
              showLabel: false,
              width: width,
              aspectRatio: aspectRatio,
              posterBadgeItemId: 'm1',
              isFavorite: true,
              playedPercentage: 40,
              bottomOverlay: merged ? BottomOverlay.left : BottomOverlay.full,
              imageOverlays: serverOverlays(
                context,
                merged
                    ? foldCopies([
                        item,
                        AggregatedItem(
                          id: 'm2',
                          serverId: 'b',
                          rawData: {...item.rawData, 'Id': 'm2'},
                        ),
                      ]).single
                    : item,
                serverName,
                hasProgressBar: true,
              ),
            ),
          ),
        ),
      ),
    ),
  );

  Rect name(WidgetTester tester) => tester.getRect(
    find
        .ancestor(of: find.text('Attic'), matching: find.byType(DecoratedBox))
        .first,
  );
  Rect heart(WidgetTester tester) =>
      tester.getRect(find.byType(MediaFavoriteBadge));

  testWidgets('on a poster the bottom labels start above the server name', (
    tester,
  ) async {
    await pump(tester, width: 100, aspectRatio: 2 / 3);

    final label = tester.getRect(find.text('4K'));
    expect(label.bottom, lessThan(name(tester).top));
    expect(label.top, greaterThan(heart(tester).bottom));
  });

  testWidgets('larger text keeps the labels above the server name', (
    tester,
  ) async {
    await pump(tester, width: 160, aspectRatio: 2 / 3, textScale: 2);

    expect(
      tester.getRect(find.text('4K')).bottom,
      lessThan(name(tester).top),
    );
  });

  testWidgets('a stack too tall for the room above gives way whole', (
    tester,
  ) async {
    labels = [
      for (final label in ['4K', 'HDR', 'MULTI'])
        PosterBadge(
          label: label,
          color: '#2563EB',
          size: 'xlarge',
          corner: PosterBadgeCorner.bottomLeft,
        ),
    ];
    when(() => badges.maxPerCorner).thenReturn(3);
    await pump(tester, width: 90, aspectRatio: 2 / 3);
    expect(find.text('4K'), findsNothing);

    await pump(tester, width: 160, aspectRatio: 2 / 3);
    expect(
      tester.getRect(find.text('MULTI')).top,
      greaterThan(heart(tester).bottom),
    );
  });

  testWidgets('on a short card a long server name covers no label', (
    tester,
  ) async {
    // A Classic row's landscape card on a TV.
    await pump(
      tester,
      width: 70.4 * 16 / 9,
      aspectRatio: 16 / 9,
      serverName: 'The very long name of the attic server',
    );

    final badge = tester.getRect(
      find
          .ancestor(
            of: find.textContaining('attic server'),
            matching: find.byType(DecoratedBox),
          )
          .first,
    );
    expect(badge.top, greaterThan(heart(tester).bottom));
    // The heart leaves no room for the left label, and the right one fits.
    expect(find.text('4K'), findsNothing);
    final right = tester.getRect(find.text('HDR'));
    expect(right.top, greaterThan(0));
    expect(right.bottom, lessThan(badge.top));
  });

  testWidgets('a server count leaves the right corner alone', (tester) async {
    await pump(
      tester,
      width: 70.4 * 16 / 9,
      aspectRatio: 16 / 9,
      merged: true,
    );

    expect(find.text('4K'), findsNothing);
    final right = tester.getRect(find.text('HDR'));
    expect(
      right.overlaps(tester.getRect(find.byIcon(Icons.dns_rounded))),
      isFalse,
    );
    expect(right.top, greaterThan(28));
  });

  testWidgets('raised labels never reach the ones in the corner above', (
    tester,
  ) async {
    labels = const [
      PosterBadge(
        label: 'VFQ',
        color: '#2563EB',
        corner: PosterBadgeCorner.topRight,
      ),
      PosterBadge(
        label: 'MULTI',
        color: '#2563EB',
        corner: PosterBadgeCorner.topRight,
      ),
      PosterBadge(
        label: 'HDR',
        color: '#2563EB',
        corner: PosterBadgeCorner.bottomRight,
      ),
    ];
    for (final height in [90.0, 100.0, 110.0, 120.0, 150.0]) {
      await pump(tester, width: height * 16 / 9, aspectRatio: 16 / 9);
      if (find.text('HDR').evaluate().isEmpty) continue;
      expect(
        tester.getRect(find.text('HDR')).top,
        greaterThan(tester.getRect(find.text('MULTI')).bottom),
        reason: 'at $height px high',
      );
    }
    // The last and tallest has room for both.
    expect(find.text('HDR'), findsOneWidget);
  });
}
