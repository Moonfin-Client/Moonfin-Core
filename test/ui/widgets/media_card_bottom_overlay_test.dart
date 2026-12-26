import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/repositories/poster_badge_repository.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/widgets/media_badge.dart';
import 'package:moonfin/ui/widgets/media_card.dart';
import 'package:moonfin/ui/widgets/merged_copy_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Badges extends Mock implements PosterBadgeRepository {}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    final badges = _Badges();
    when(() => badges.maxPerCorner).thenReturn(2);
    when(() => badges.rulesListeners).thenReturn({});
    when(() => badges.defaultLook).thenReturn(ValueNotifier(null));
    when(() => badges.peek(any())).thenReturn(const [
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
    ]);
    GetIt.instance
      ..registerSingleton<UserPreferences>(UserPreferences(store))
      ..registerSingleton<PosterBadgeRepository>(badges);
  });

  tearDown(() => GetIt.instance.reset());

  const item = AggregatedItem(
    id: 'm1',
    serverId: 'a',
    rawData: {'Id': 'm1', 'Name': 'Glass Orchard', 'Type': 'Movie'},
  );

  Future<void> pump(
    WidgetTester tester, {
    required double width,
    required double aspectRatio,
  }) => tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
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
              overlayOccupiesBottom: true,
              imageOverlays: serverOverlays(
                context,
                item,
                'Attic',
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

  testWidgets('on a short card nothing is pushed onto the heart or off the '
      'top', (tester) async {
    // A Classic row's landscape card on a TV.
    await pump(tester, width: 70.4 * 16 / 9, aspectRatio: 16 / 9);

    expect(find.text('4K'), findsNothing);
    expect(name(tester).top, greaterThan(heart(tester).bottom));
    final right = tester.getRect(find.text('HDR'));
    expect(right.top, greaterThan(0));
    expect(right.overlaps(name(tester)), isFalse);
  });
}
