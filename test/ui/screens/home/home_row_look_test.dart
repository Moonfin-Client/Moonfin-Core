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
          HomeSectionType.audioAlbums,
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
}
