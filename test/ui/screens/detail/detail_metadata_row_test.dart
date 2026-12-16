// Classic, Stage, Premiere, Quick Look and Frost all draw their info line with
// this row. If it went back to a private badge, those five styles would drift
// from the others again (red "Ended", raw server words), and if it stopped
// reading Metadata Row, a pill the viewer turned off would come back. Nothing
// else on the page would show it.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/models/upcoming_episode_info.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/detail_metadata_layout.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/detail/item_detail_screen.dart';
import 'package:moonfin/ui/widgets/status_pill.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _series = AggregatedItem(
  id: 'show',
  serverId: 's',
  rawData: {'Id': 'show', 'Name': 'Show', 'Type': 'Series', 'Status': 'Ended'},
);

Future<void> _pump(
  WidgetTester tester, {
  AggregatedItem item = _series,
  UpcomingEpisodeInfo? upcoming,
}) => tester.pumpWidget(
  MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(
      body: DetailMetadataRow(item: item, upcomingEpisode: upcoming),
    ),
  ),
);

void main() {
  late UserPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    GetIt.instance.registerSingleton<UserPreferences>(prefs);
  });

  tearDown(() => GetIt.instance.reset());

  testWidgets('the series status is the shared pill, in words the app owns', (
    tester,
  ) async {
    await _pump(tester);
    final pill = tester.widget<StatusPill>(find.byType(StatusPill));
    expect(pill.label, 'Ended');
    expect(pill.color, SeriesStatus.ended.color);
  });

  testWidgets('a blank status takes no slot on the line', (tester) async {
    await _pump(
      tester,
      item: const AggregatedItem(
        id: 'show',
        serverId: 's',
        rawData: {'Id': 'show', 'Name': 'Show', 'Type': 'Series', 'Status': ' '},
      ),
    );
    expect(find.byType(SeriesStatusPill), findsNothing);
  });

  testWidgets('a status turned off in Metadata Row stays off', (tester) async {
    await prefs.set(
      detailMetadataLayout.hiddenPreference,
      DetailMetadataItem.status.id,
    );
    await _pump(tester);
    expect(find.byType(StatusPill), findsNothing);
  });

  testWidgets('the next episode is an accent pill with its icon, as tall as the status', (
    tester,
  ) async {
    await _pump(
      tester,
      upcoming: UpcomingEpisodeInfo(
        seasonNumber: 4,
        episodeNumber: 8,
        airDate: DateTime.now().add(const Duration(days: 3)),
      ),
    );
    final pills = find.byType(StatusPill);
    expect(pills, findsNWidgets(2));
    expect(
      tester.widgetList<StatusPill>(pills).last.color,
      AppColorScheme.accent,
    );
    expect(find.byIcon(Icons.event_available), findsOneWidget);
    expect(
      tester.getSize(pills.first).height,
      tester.getSize(pills.last).height,
    );
  });

  testWidgets('a season says how many episodes it has', (tester) async {
    await _pump(
      tester,
      item: const AggregatedItem(
        id: 'season',
        serverId: 's',
        rawData: {
          'Id': 'season',
          'Name': 'Season 1',
          'Type': 'Season',
          'ChildCount': 8,
          'IndexNumber': 1,
        },
      ),
    );
    expect(find.textContaining('8 episodes'), findsOneWidget);
  });

  testWidgets('a title only in Seerr has its runtime but no Ends at', (
    tester,
  ) async {
    AggregatedItem movie(String serverId) => AggregatedItem(
      id: 'movie',
      serverId: serverId,
      rawData: const {
        'Id': 'movie',
        'Name': 'Movie',
        'Type': 'Movie',
        'RunTimeTicks': 90 * 60 * 10000000,
      },
    );

    await _pump(tester, item: movie('s'));
    expect(find.text('1h 30m'), findsOneWidget);
    expect(find.textContaining('Ends at'), findsOneWidget);

    await _pump(tester, item: movie('seerr'));
    expect(find.text('1h 30m'), findsOneWidget);
    expect(find.textContaining('Ends at'), findsNothing);
  });
}
