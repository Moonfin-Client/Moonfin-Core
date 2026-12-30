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
import 'package:shared_preferences/shared_preferences.dart';

class _Badges extends Mock implements PosterBadgeRepository {}

AggregatedItem _item(String id, String serverId, {String type = 'Movie'}) =>
    AggregatedItem(
      id: id,
      serverId: serverId,
      rawData: {
        'Id': id,
        'Name': 'Glass Orchard',
        'Type': type,
        'ProviderIds': {'Tmdb': '4242'},
      },
    );

void main() {
  final movie = _item('m1', 'a');
  final merged = foldCopies([_item('m1', 'a'), _item('m2', 'b')]).single;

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
        label: 'VFQ',
        color: '#2563EB',
        corner: PosterBadgeCorner.topRight,
      ),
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

  Future<void> pump(
    WidgetTester tester,
    AggregatedItem item, {
    String? serverName = 'Attic',
    double? played,
    double width = 120,
    double aspectRatio = 2 / 3,
  }) => tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Align(
        alignment: Alignment.topLeft,
        child: Builder(
          builder: (context) => MediaCard(
            showLabel: false,
            width: width,
            aspectRatio: aspectRatio,
            isFavorite: true,
            posterBadgeItemId: item.id,
            playedPercentage: played,
            bottomBadge: serverBadge(context, item, serverName: serverName),
          ),
        ),
      ),
    ),
  );

  Rect name(WidgetTester tester, [String text = 'Attic']) => tester.getRect(
    find
        .ancestor(of: find.text(text), matching: find.byType(DecoratedBox))
        .first,
  );
  Rect count(WidgetTester tester) => tester.getRect(
    find
        .ancestor(
          of: find.byIcon(Icons.dns_rounded),
          matching: find.byType(Container),
        )
        .first,
  );
  Rect label(WidgetTester tester, String text) =>
      tester.getRect(find.text(text));

  testWidgets('a title of one server says its name', (tester) async {
    await pump(tester, movie);
    expect(find.text('Attic'), findsOneWidget);
    expect(find.byIcon(Icons.dns_rounded), findsNothing);
  });

  testWidgets('a title of several servers keeps its count', (tester) async {
    await pump(tester, merged);
    expect(find.byIcon(Icons.dns_rounded), findsOneWidget);
    expect(find.text('Attic'), findsNothing);
  });

  testWidgets('a person goes without', (tester) async {
    await pump(tester, _item('p1', 'a', type: 'Person'));
    expect(find.text('Attic'), findsNothing);
  });

  for (final played in [null, 40.0]) {
    final bar = played == null ? 'without' : 'with';
    testWidgets('$bar a progress bar nothing covers anything', (tester) async {
      await pump(tester, movie, serverName: null, played: played);
      final plain = {
        for (final l in ['VFQ', '4K', 'HDR']) l: label(tester, l),
      };

      for (final (item, badge) in [(movie, name), (merged, count)]) {
        await pump(tester, item, played: played);
        final rect = badge(tester);
        for (final corner in ['4K', 'HDR']) {
          expect(label(tester, corner).bottom, lessThan(rect.top));
          expect(label(tester, corner).top, lessThan(plain[corner]!.top));
        }
        expect(label(tester, 'VFQ'), plain['VFQ']);
        if (played != null) {
          expect(
            rect.bottom,
            lessThan(tester.getRect(find.byType(LinearProgressIndicator)).top),
          );
        }
      }
    });
  }

  testWidgets('a card too short for both drops the bottom labels', (
    tester,
  ) async {
    Future<void> pumpWide(double width, {String? serverName}) => pump(
      tester,
      movie,
      serverName: serverName,
      played: 40,
      width: width,
      aspectRatio: 16 / 9,
    );

    await pumpWide(125, serverName: 'Attic');
    expect(find.text('Attic'), findsOneWidget);
    expect(find.text('VFQ'), findsOneWidget);
    expect(find.text('4K'), findsNothing);
    expect(find.text('HDR'), findsNothing);

    await pumpWide(125);
    expect(find.text('4K'), findsOneWidget);

    await pumpWide(160, serverName: 'Attic');
    final heart = tester.getRect(find.byType(MediaFavoriteBadge));
    for (final corner in ['4K', 'HDR']) {
      expect(label(tester, corner).top, greaterThan(heart.bottom));
    }
  });

  testWidgets('a long name stays inside the card', (tester) async {
    const long = 'The very long name of the attic server';
    await pump(tester, movie, serverName: long);
    expect(name(tester, long).right, lessThanOrEqualTo(120 - 6));
    expect(tester.takeException(), isNull);
  });
}
