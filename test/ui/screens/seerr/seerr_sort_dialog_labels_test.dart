import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/repositories/seerr_repository.dart';
import 'package:moonfin/data/services/seerr/seerr_api_models.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/seerr/seerr_browse_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Repo implements SeerrRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      switch (invocation.memberName) {
        #ensureInitialized => Future<void>.value(),
        #discoverMovies ||
        #discoverTv => Future.value(const SeerrDiscoverPage()),
        _ => Future<Never>.error(UnsupportedError('${invocation.memberName}')),
      };
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance
      ..registerSingleton<UserPreferences>(UserPreferences(store))
      ..registerSingletonAsync<SeerrRepository>(() async => _Repo());
    await GetIt.instance.allReady();
  });

  tearDown(GetIt.instance.reset);

  Future<List<String>> openDialog(
    WidgetTester tester,
    String mediaType,
    Locale locale,
  ) async {
    tester.view
      ..physicalSize = const Size(400, 3000)
      ..devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: SeerrBrowseScreen(mediaType: mediaType),
      ),
    );
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.byIcon(Icons.sort));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    return tester
        .widgetList<Text>(
          find.descendant(of: find.byType(Dialog), matching: find.byType(Text)),
        )
        .map((text) => text.data!)
        .toList();
  }

  testWidgets('every option reads right in English', (tester) async {
    expect(await openDialog(tester, 'tv', const Locale('en')), [
      'Sort & Filter',
      'Popularity',
      'Rating',
      'Release Date',
      'Title',
      'Series Status',
      'Returning',
      'Planned',
      'In Production',
      'Ended',
      'Canceled',
      'Pilot',
      'Released',
      'Any',
      '2020s',
      '2010s',
      '2000s',
      '1990s',
      '1980s',
      'Before 1980',
      'Minimum Rating',
      'Any',
      '5+',
      '6+',
      '7+',
      '8+',
      '9+',
      'Minimum Votes',
      'Any',
      '50+',
      '100+',
      '250+',
      '500+',
      '1000+',
      'Runtime',
      'Any',
      'Under 30m',
      '30m to 1h',
      '1h to 2h',
      'Over 2h',
    ]);
  });

  testWidgets('the sort options follow the app language', (tester) async {
    final labels = await openDialog(tester, 'movie', const Locale('de'));

    expect(labels.skip(1).take(5), [
      'Beliebtheit',
      'Bewertung',
      'Veröffentlichungsdatum',
      'Titel',
      'Einnahmen',
    ]);
  });
}
