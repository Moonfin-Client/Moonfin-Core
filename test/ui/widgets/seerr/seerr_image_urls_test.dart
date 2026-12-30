import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/detail/item_detail_screen.dart';
import 'package:moonfin/ui/screens/detail/nouveau/discovery/nouveau_discovery_card.dart';
import 'package:moonfin/ui/screens/detail/nouveau/person/nouveau_filmography_card.dart';
import 'package:moonfin/ui/screens/detail/nouveau/shared/nouveau_poster_card.dart';
import 'package:moonfin/ui/widgets/media_card.dart';
import 'package:moonfin/ui/widgets/seerr/seerr_image_urls.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _ImageApi extends Mock implements ImageApi {}

void main() {
  const fullPath = 'https://silo.test/poster.jpg';

  test('a bare path goes on the base and a full address stays as it is', () {
    expect(seerrImageUrl(seerrPosterBase, '/p.jpg'), '$seerrPosterBase/p.jpg');
    for (final url in [fullPath, 'http://silo.test/poster.jpg']) {
      expect(seerrImageUrl(seerrPosterBase, url), url);
    }
  });

  group('posters', () {
    late UserPreferences prefs;
    final imageApi = _ImageApi();

    setUp(() async {
      await GetIt.instance.reset();
      SharedPreferences.setMockInitialValues({});
      final store = PreferenceStore();
      await store.init();
      prefs = UserPreferences(store);
      GetIt.instance.registerSingleton<UserPreferences>(prefs);
    });
    tearDown(() => GetIt.instance.reset());

    final cards = <String, (String, Widget Function(AggregatedItem))>{
      'similar row': (
        seerrPosterBase,
        (item) =>
            DetailSimilarRow(items: [item], imageApi: imageApi, prefs: prefs),
      ),
      'seasons row': (
        seerrPosterBase,
        (item) =>
            DetailSeasonsRow(seasons: [item], imageApi: imageApi, prefs: prefs),
      ),
      'Nouveau discovery card': (
        seerrPosterLargeBase,
        (item) => NouveauDiscoveryCard(
          item: item,
          imageApi: imageApi,
          prefs: prefs,
          width: 160,
          isFocused: false,
        ),
      ),
      'Nouveau filmography card': (
        seerrPosterLargeBase,
        (item) => NouveauFilmographyCard(
          item: item,
          imageApi: imageApi,
          prefs: prefs,
          width: 160,
          height: 240,
          isFocused: false,
        ),
      ),
    };

    for (final MapEntry(key: name, value: (base, build)) in cards.entries) {
      testWidgets('the $name loads bare paths and full addresses', (
        tester,
      ) async {
        for (final (path, url) in [
          ('/poster.jpg', '$base/poster.jpg'),
          (fullPath, fullPath),
        ]) {
          await tester.pumpWidget(
            MaterialApp(
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: Scaffold(
                body: Column(
                  children: [
                    build(
                      AggregatedItem(
                        id: '603',
                        serverId: 'seerr',
                        rawData: {
                          'Name': 'Title',
                          'Type': 'Movie',
                          'PosterPath': path,
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
          expect(
            tester.allWidgets
                .map(
                  (widget) => switch (widget) {
                    MediaCard(:final imageUrl) => imageUrl,
                    NouveauPosterCard(:final imageUrl) => imageUrl,
                    _ => null,
                  },
                )
                .nonNulls,
            [url],
          );
        }
      });
    }
  });
}
