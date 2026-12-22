import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/repositories/seerr_repository.dart';
import 'package:moonfin/data/services/seerr/seerr_api_models.dart';
import 'package:moonfin/data/viewmodels/seerr_media_detail_view_model.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/widgets/seerr/seerr_report_issue_dialog.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The form gets its seasons handed in and these tests never send a report, so
/// nothing is asked of the server.
class _FakeSeerr extends Fake implements SeerrRepository {}

class _FakePrefs extends Fake implements SeerrPreferences {}

Future<void> _pumpForm(WidgetTester tester, List<SeerrSeason> seasons) async {
  final vm = SeerrMediaDetailViewModel(_FakeSeerr(), _FakePrefs());
  addTearDown(vm.dispose);
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: SeerrReportIssueDialog(
          vm: vm,
          isTv: true,
          seasons: seasons,
          numberOfSeasons: seasons.length,
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  // The season picker reads the viewer's look from these.
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
  });

  tearDown(() => GetIt.instance.reset());

  const firstSeason = SeerrSeason(seasonNumber: 1, episodeCount: 8);
  const emptySeason = SeerrSeason(seasonNumber: 2, episodeCount: 0);

  testWidgets('a season with no episodes yet leaves the form on All Seasons', (
    tester,
  ) async {
    await _pumpForm(tester, const [firstSeason, emptySeason]);

    expect(find.text('All Seasons'), findsOneWidget);
    expect(find.text('Season 1'), findsNothing);
  });

  testWidgets('a season with no episodes yet can be picked for a report', (
    tester,
  ) async {
    await _pumpForm(tester, const [firstSeason, emptySeason]);

    // The row's own label, whichever season it stands on.
    await tester.tap(find.text('Season'));
    await tester.pumpAndSettle();
    expect(find.text('Season 1'), findsWidgets);
    expect(find.text('Season 2'), findsOneWidget);

    await tester.tap(find.text('Season 2'));
    await tester.pumpAndSettle();
    expect(find.text('Season 2'), findsOneWidget);
    expect(find.text('All Seasons'), findsNothing);
  });

  testWidgets('a series with one season opens on that season', (tester) async {
    await _pumpForm(tester, const [firstSeason]);

    expect(find.text('Season 1'), findsOneWidget);
    expect(find.text('All Seasons'), findsNothing);
  });
}
