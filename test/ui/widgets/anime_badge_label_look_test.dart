import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/repositories/anime_marker_repository.dart';
import 'package:moonfin/data/repositories/poster_badge_repository.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/widgets/anime_marker_badge.dart';
import 'package:moonfin/ui/widgets/poster_badges.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Client extends Mock implements MediaServerClient {}

void main() {
  late PosterBadgeRepository labels;
  late UserPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    final client = _Client();
    labels = PosterBadgeRepository(client);
    GetIt.instance
      ..registerSingleton<UserPreferences>(prefs)
      ..registerSingleton<PosterBadgeRepository>(labels)
      ..registerSingleton<AnimeMarkerRepository>(AnimeMarkerRepository(client));
  });

  tearDown(() async {
    await GetIt.instance.reset();
  });

  Future<void> pumpPill(WidgetTester tester, {required bool filled}) =>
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
              ),
            ),
          ),
        ),
      );

  const dark = {
    'defaults': {
      'style': 'dark',
      'opacity': 80,
      'size': 'small',
      'shape': 'pill',
    },
  };

  testWidgets('a pill over artwork takes the label look once it arrives', (
    tester,
  ) async {
    await pumpPill(tester, filled: true);
    // An older server sends no look, so the pill keeps its own.
    expect(find.byType(PosterBadgePill), findsNothing);
    expect(find.text('DUBBED'), findsOneWidget);

    labels.readLook(dark);
    await tester.pump();

    final badge = tester
        .widget<PosterBadgePill>(find.byType(PosterBadgePill))
        .badge;
    expect(badge.style, 'dark');
    expect(badge.opacity, 80);
    expect(badge.size, 'small');
    expect(badge.shape, 'pill');
    expect(badge.color, '#238636');
    expect(badge.label, 'Dubbed');
  });

  testWidgets('a pill on a plain background stays outlined', (tester) async {
    labels.readLook(dark);
    await pumpPill(tester, filled: false);
    expect(find.byType(PosterBadgePill), findsNothing);
    expect(find.text('DUBBED'), findsOneWidget);
  });

  testWidgets('a pill over artwork keeps its own look with labels off', (
    tester,
  ) async {
    await tester.runAsync(
      () => prefs.set(UserPreferences.showPosterLabels, false),
    );
    labels.readLook(dark);
    await pumpPill(tester, filled: true);
    expect(find.byType(PosterBadgePill), findsNothing);
    expect(find.text('DUBBED'), findsOneWidget);
  });

  test('the look is read from an answer and kept while it is unchanged', () {
    labels.readLook({'enabled': true});
    expect(labels.defaultLook.value, isNull);

    var changes = 0;
    labels.defaultLook.addListener(() => changes++);
    labels.readLook({
      'defaults': {'style': 'glass'},
    });
    labels.readLook({
      'defaults': {'style': 'glass'},
    });
    expect(changes, 1);
    // Gaps take the server's own defaults.
    final look = labels.defaultLook.value!;
    expect(look.style, 'glass');
    expect(look.opacity, 100);
    expect(look.size, 'medium');
    expect(look.shape, 'rounded');

    labels.readLook(dark);
    expect(changes, 2);
    expect(labels.defaultLook.value!.style, 'dark');
  });
}
