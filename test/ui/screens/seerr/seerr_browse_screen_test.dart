import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/repositories/seerr_repository.dart';
import 'package:moonfin/data/services/seerr/seerr_api_models.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/seerr/seerr_browse_screen.dart';
import 'package:moonfin/ui/widgets/media_card.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Repo implements SeerrRepository {
  _Repo({required this.dated});

  final bool dated;

  @override
  dynamic noSuchMethod(Invocation invocation) {
    switch (invocation.memberName) {
      case #ensureInitialized:
        return Future<void>.value();
      case #discoverMovies:
        return Future.value(
          SeerrDiscoverPage(
            page: 1,
            totalPages: 1,
            results: [
              for (var id = 1; id <= 12; id++)
                SeerrDiscoverItem(
                  id: id,
                  mediaType: 'movie',
                  title: 'Movie $id',
                  releaseDate: dated ? '2020-01-01' : null,
                  voteAverage: dated ? 7.5 : null,
                ),
            ],
          ),
        );
      default:
        return Future<Never>.error(
          UnsupportedError('${invocation.memberName}'),
        );
    }
  }
}

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues(const {});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
  });

  tearDown(GetIt.instance.reset);

  for (final dated in [true, false]) {
    testWidgets(
      'cards ${dated ? 'with' : 'without'} a second line fit their cells',
      (tester) async {
        GetIt.instance.registerSingletonAsync<SeerrRepository>(
          () async => _Repo(dated: dated),
        );
        tester.view.physicalSize = const Size(412, 892);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(
          const MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: SeerrBrowseScreen(),
          ),
        );
        await tester.pumpAndSettle();

        // An overflow fails the test by itself.
        expect(find.byType(MediaCard), findsWidgets);
      },
    );
  }
}
