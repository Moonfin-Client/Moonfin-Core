import '../../../data/models/home_row.dart';
import '../../../preference/home_rows.dart';
import '../../../preference/home_section_config.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/game_library.dart';
import '../../../util/platform_detection.dart';
import 'home_view_model.dart';

/// The cards a Home row draws.
enum HomeRowCards {
  /// The row's image type (poster, thumbnail or banner).
  classic,

  /// Posters that widen into a backdrop on focus.
  modern,

  /// Still thumbnails at the Modern height, for a Classic My Media row in a
  /// Modern or Carousel Home.
  modernStill,
}

/// Where a row shows the focused item's details.
enum HomeRowDetails {
  off,

  /// Ratings and overview under the widened card (Modern).
  underCard,

  /// The panel under the row (Carousel).
  panelUnderRow,

  /// The band at the top of Home (Classic). Phones never show it.
  topBand,
}

/// How one Home row looks. Carousel, Modern and Classic are presets that fill
/// it in, so Home lays out each row from this and never from one style for
/// the whole screen.
class HomeRowLook {
  const HomeRowLook({
    required this.modernSpacing,
    required this.cards,
    required this.details,
  });

  /// Modern's label inset, header and padding, and the row spacing and
  /// focus growth that go with them.
  final bool modernSpacing;
  final HomeRowCards cards;
  final HomeRowDetails details;

  /// Modern cards with only their labels under them, so the room Modern
  /// keeps for the focused card's details isn't there.
  bool get labelsOnly =>
      cards == HomeRowCards.modern && details == HomeRowDetails.off;

  /// Classic: the row's image type, cards that grow on focus, details in the
  /// band at the top.
  static HomeRowLook classic({required bool details}) => HomeRowLook(
    modernSpacing: false,
    cards: HomeRowCards.classic,
    details: details && !PlatformDetection.useMobileUi
        ? HomeRowDetails.topBand
        : HomeRowDetails.off,
  );

  /// Modern: posters that widen on focus, details under the card.
  static HomeRowLook modern({required bool details}) => HomeRowLook(
    modernSpacing: true,
    cards: HomeRowCards.modern,
    details: details ? HomeRowDetails.underCard : HomeRowDetails.off,
  );

  /// Carousel: Modern's cards with the details in a panel under the row.
  static HomeRowLook carousel({required bool details}) => HomeRowLook(
    modernSpacing: true,
    cards: HomeRowCards.modern,
    details: details ? HomeRowDetails.panelUnderRow : HomeRowDetails.off,
  );

  /// The look [kind] gives a row with [details] on or off.
  static HomeRowLook preset(HomeRowKind kind, {required bool details}) =>
      switch (kind) {
        HomeRowKind.carousel => carousel(details: details),
        HomeRowKind.modern => modern(details: details),
        HomeRowKind.classic => classic(details: details),
      };

  /// All rows' look, for what isn't one row: the page around the rows,
  /// Home before its rows load, and Seerr Discover.
  static HomeRowLook forAll(HomeRowsSettings settings) =>
      preset(settings.allType, details: settings.allDetails);

  /// [row]'s look from its own type and details, or All rows' where it
  /// follows them. [settings] stands in for the saved ones, as the settings
  /// preview does.
  static HomeRowLook of(
    HomeRow row,
    UserPreferences prefs, {
    HomeRowsSettings? settings,
  }) {
    final rows = homeRowsSettingsFor(row, settings ?? prefs.homeRowsSettings);
    final section = homeRowSection(row, prefs);
    final kind = rows.kindFor(section);
    final details = rows.detailsFor(section);
    final myMedia =
        row.rowType == HomeRowType.libraryTiles ||
        row.rowType == HomeRowType.libraryTilesSmall;
    if (kind == HomeRowKind.classic) {
      // My Media keeps the still thumbnails it had with Modern cards off.
      if (myMedia && rows.allType != HomeRowKind.classic) {
        return const HomeRowLook(
          modernSpacing: true,
          cards: HomeRowCards.modernStill,
          details: HomeRowDetails.off,
        );
      }
      return classic(details: details);
    }
    // Portrait cards would crop wide logo artwork, and game rows draw the
    // game screens' cards, so both keep still Classic cards.
    if (_isWideArtworkRow(row) || isGameHomeRow(row)) {
      return const HomeRowLook(
        modernSpacing: true,
        cards: HomeRowCards.classic,
        details: HomeRowDetails.off,
      );
    }
    if (kind == HomeRowKind.carousel && !row.isAudio && !myMedia) {
      return carousel(details: details);
    }
    // Music and My Media have no panel and no Details switch. They keep the
    // short info under the card they always had.
    return modern(details: details || row.isAudio || myMedia);
  }
}

/// [settings] as [row] reads them, without any row's own choices when it
/// follows All rows.
HomeRowsSettings homeRowsSettingsFor(HomeRow row, HomeRowsSettings settings) =>
    row.followsAllRows ? settings.allRowsOnly : settings;

/// The Home section [row] comes from, which its type and details are kept
/// under.
HomeSectionConfig? homeRowSection(HomeRow row, UserPreferences prefs) {
  final configs = prefs.homeSectionsConfig;
  if (!identical(configs, _cachedConfigs)) {
    _cachedConfigs = configs;
    _cachedSections.clear();
  }
  return _cachedSections.putIfAbsent(
    (row.id, row.rowType),
    () => HomeViewModel.sectionConfigForRow(row, configs),
  );
}

// Home looks rows up many times a frame, and the search walks every section.
// The saved list is a new object whenever it changes, and the search only
// reads a row's id and type.
List<HomeSectionConfig>? _cachedConfigs;
final _cachedSections = <(String, HomeRowType), HomeSectionConfig?>{};

/// Seerr shortcut, genre, studio and network rows, which draw wide filter
/// cards.
bool isSeerrFilterRow(HomeRow row) =>
    row.id == 'seerr_shortcuts' ||
    row.id == 'seerr_movie_genres' ||
    row.id == 'seerr_series_genres' ||
    row.id == 'seerr_studios' ||
    row.id == 'seerr_networks';

/// Rows whose artwork is a wide logo rather than cover art.
bool _isWideArtworkRow(HomeRow row) =>
    isSeerrFilterRow(row) ||
    row.id == 'mdblist_watching_now' ||
    (row.rowType == HomeRowType.studios && row.id == 'studios');
