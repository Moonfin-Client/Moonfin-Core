import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/models/home_row.dart';
import 'package:moonfin/preference/home_rows.dart';
import 'package:moonfin/preference/home_section_config.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/home/home_row_look.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:shared_preferences/shared_preferences.dart';

HomeSectionConfig _row(HomeSectionType type) => HomeSectionConfig(type: type);

void main() {
  late UserPreferences prefs;

  setUp(() async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    // Rows read their type from the section they come from.
    await prefs.setHomeSectionsConfig(const [
      HomeSectionConfig(
        type: HomeSectionType.audioAlbums,
        enabled: true,
        order: 0,
      ),
      HomeSectionConfig(
        type: HomeSectionType.resumeAudio,
        enabled: true,
        order: 1,
      ),
    ]);
  });

  tearDown(() {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
  });

  HomeRowLook lookOf(HomeRow row, HomeRowsSettings rows) =>
      HomeRowLook.of(row, prefs, settings: rows);

  const albums = HomeRow(
    id: 'audioAlbums',
    title: 'Albums',
    rowType: HomeRowType.audioAlbums,
    isAudio: true,
  );
  const continueListening = HomeRow(
    id: 'resumeAudio',
    title: 'Continue Listening',
    rowType: HomeRowType.resumeAudio,
  );

  test('a music row set to Classic shows no details, as it has no switch '
      'for them', () {
    final rows =
        const HomeRowsSettings(
          allType: HomeRowKind.modern,
          allDetails: true,
        ).withRow(
          _row(HomeSectionType.audioAlbums),
          const HomeRowEntry(type: HomeRowKind.classic),
        );

    expect(lookOf(albums, rows).cards, HomeRowCards.classic);
    expect(lookOf(albums, rows).details, HomeRowDetails.off);
  });

  test('a music row following a Classic Home keeps the band it had', () {
    const rows = HomeRowsSettings(
      allType: HomeRowKind.classic,
      allDetails: true,
    );

    expect(lookOf(albums, rows).details, HomeRowDetails.topBand);
  });

  test('Continue Listening keeps the Carousel panel it always had', () {
    const rows = HomeRowsSettings(
      allType: HomeRowKind.carousel,
      allDetails: true,
    );

    expect(
      lookOf(continueListening, rows).details,
      HomeRowDetails.panelUnderRow,
    );
  });

  test('a row finds its section again after the saved rows change', () async {
    const calendar = HomeRow(
      id: 'merged_calendar',
      title: 'Calendar',
      rowType: HomeRowType.pluginDynamic,
    );
    await prefs.setHomeSectionsConfig(const [
      HomeSectionConfig(type: HomeSectionType.radarrCalendar, enabled: true),
      HomeSectionConfig(type: HomeSectionType.sonarrCalendar, enabled: true),
    ]);
    expect(homeRowSection(calendar, prefs)?.type, HomeSectionType.radarrCalendar);

    // The merged calendar comes from Sonarr's section once Radarr's is off.
    await prefs.setHomeSectionsConfig(const [
      HomeSectionConfig(type: HomeSectionType.radarrCalendar, enabled: false),
      HomeSectionConfig(type: HomeSectionType.sonarrCalendar, enabled: true),
    ]);
    expect(homeRowSection(calendar, prefs)?.type, HomeSectionType.sonarrCalendar);
  });

  test('a row that follows All rows ignores its own saved look', () {
    final rows =
        const HomeRowsSettings(
          allType: HomeRowKind.modern,
          allDetails: true,
        ).withRow(
          _row(HomeSectionType.resumeAudio),
          const HomeRowEntry(type: HomeRowKind.classic),
        );

    expect(lookOf(continueListening, rows).cards, HomeRowCards.classic);
    expect(
      lookOf(
        continueListening.copyWith(followsAllRows: true),
        rows,
      ).cards,
      HomeRowCards.modern,
    );
  });

  test('only Modern cards with Details off keep just their labels', () {
    expect(HomeRowLook.modern(details: false).labelsOnly, isTrue);
    expect(HomeRowLook.carousel(details: false).labelsOnly, isTrue);
    expect(HomeRowLook.modern(details: true).labelsOnly, isFalse);
    expect(HomeRowLook.classic(details: false).labelsOnly, isFalse);
  });
}
