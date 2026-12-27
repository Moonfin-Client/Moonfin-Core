import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/models/home_row.dart';
import 'package:moonfin/preference/home_rows.dart';
import 'package:moonfin/preference/home_section_config.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/home/home_row_card_image.dart';
import 'package:moonfin/ui/screens/home/home_row_look.dart';
import 'package:moonfin/util/game_library.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Rows that cover every special case the row types have: plain media rows,
/// both My Media rows, wide-logo rows, audio rows and a game row.
final upgradeTestRows = <HomeRow>[
  const HomeRow(id: 'libraryTiles', title: 'My Media', rowType: HomeRowType.libraryTiles),
  const HomeRow(id: 'libraryTilesSmall', title: 'My Media (small)', rowType: HomeRowType.libraryTilesSmall),
  const HomeRow(id: 'resume', title: 'Continue Watching', rowType: HomeRowType.resume),
  const HomeRow(id: 'nextUp', title: 'Next Up', rowType: HomeRowType.nextUp),
  const HomeRow(id: 'latestMedia_lib1', title: 'Recently Added Movies', rowType: HomeRowType.latestMedia),
  const HomeRow(id: 'resumeAudio', title: 'Resume Audio', rowType: HomeRowType.resumeAudio),
  const HomeRow(id: 'audioAlbums', title: 'Albums', rowType: HomeRowType.audioAlbums, isAudio: true),
  const HomeRow(id: 'latestMedia_music', title: 'Recently Added Music', rowType: HomeRowType.latestMedia, isAudio: true),
  const HomeRow(id: 'seerr_studios', title: 'Studios', rowType: HomeRowType.pluginDynamic),
  const HomeRow(id: 'studios', title: 'Studios', rowType: HomeRowType.studios),
  const HomeRow(id: 'mdblist_watching_now', title: 'Watching Now', rowType: HomeRowType.pluginDynamic),
  HomeRow(
    id: 'games',
    title: 'Games',
    rowType: HomeRowType.latestMedia,
    items: [
      AggregatedItem(
        id: 'g1',
        serverId: 's1',
        rawData: const {'Id': 'g1', 'Type': 'Game', 'GameLibraryId': 'lib', 'GameFileName': 'a.n64'},
      ),
    ],
  ),
];

bool _legacyWideArtworkRow(HomeRow row) =>
    isSeerrFilterRow(row) ||
    row.id == 'mdblist_watching_now' ||
    (row.rowType == HomeRowType.studios && row.id == 'studios');

bool _isMyMedia(HomeRow row) =>
    row.rowType == HomeRowType.libraryTiles ||
    row.rowType == HomeRowType.libraryTilesSmall;

/// How Home drew each row before per-row types, copied from upstream main at
/// 1993cc964. The new code must give the same answers for every saved state a
/// user can upgrade with.
class LegacyHomeLook {
  LegacyHomeLook(this.prefs);
  final UserPreferences prefs;

  HomeRowsStyle get style => prefs.get(UserPreferences.homeRowsStyle);

  bool modern(HomeRow row) =>
      style.usesModernCards && !_legacyWideArtworkRow(row) && !isGameHomeRow(row);

  bool carousel(HomeRow row) =>
      style == HomeRowsStyle.carousel && modern(row) && !row.isAudio && !_isMyMedia(row);

  bool myMediaStatic(HomeRow row) =>
      modern(row) && _isMyMedia(row) && !prefs.get(UserPreferences.modernCardsOnMyMediaRow);

  /// The ratings and overview under a widened card.
  bool cardDetails(HomeRow row) => modern(row) && !carousel(row) && !myMediaStatic(row);

  bool get band =>
      !PlatformDetection.useMobileUi &&
      !style.usesModernCards &&
      prefs.get(UserPreferences.homeRowInfoOverlay);

  bool get pageModern => style.usesModernCards;

  ImageType imageType(HomeRow row) {
    if (row.isAudio) return ImageType.poster;
    if (isSeerrFilterRow(row)) return ImageType.thumb;
    if (prefs.get(UserPreferences.homeRowsUniversalOverride)) {
      return prefs.get(UserPreferences.homeRowsUniversalImageType);
    }
    final section = homeRowSection(row, prefs);
    if (section == null) return ImageType.poster;
    return prefs.get(UserPreferences.homeRowImageType(section.type));
  }
}

/// A saved state: null leaves the key out, any other value is stored as is,
/// including values no build ever wrote.
typedef SavedState = ({
  Object? style,
  Object? overlay,
  Object? myMediaSwitch,
  Object? imageType,
  Object? universal,
});

const _styleValues = <Object?>[null, 'v1', 'v2', 'carousel', 'grid', ''];
const _boolValues = <Object?>[null, true, false];
const _imageTypeValues = <Object?>[null, 'poster', 'thumb', 'banner', 'square'];

Iterable<SavedState> allSavedStates() sync* {
  for (final style in _styleValues) {
    for (final overlay in _boolValues) {
      for (final myMediaSwitch in _boolValues) {
        for (final imageType in _imageTypeValues) {
          for (final universal in _boolValues) {
            yield (
              style: style,
              overlay: overlay,
              myMediaSwitch: myMediaSwitch,
              imageType: imageType,
              universal: universal,
            );
          }
        }
      }
    }
  }
}

final allSavedStateCount =
    _styleValues.length * 9 * _imageTypeValues.length * _boolValues.length;

const testScope = 'srv1_user1';

/// The saved values for [state]. [scoped] puts them under the server and
/// user keys, with different values on the bare keys that the scoped ones
/// have to win over.
Map<String, Object> savedValues(SavedState state, {required bool scoped, String scope = testScope}) {
  final values = <String, Object>{};
  String key(String bare) => scoped ? '${bare}_$scope' : bare;
  void put(String bare, Object? value) {
    if (value != null) values[key(bare)] = value;
  }

  if (scoped) {
    values['pref_home_rows_style'] = 'carousel';
    values['pref_home_row_info_overlay'] = true;
    values['pref_modern_cards_my_media'] = true;
  }
  put('pref_home_rows_style', state.style);
  put('pref_home_row_info_overlay', state.overlay);
  put('pref_modern_cards_my_media', state.myMediaSwitch);
  put('homeRowsUniversalOverride', state.universal);
  if (state.universal != null) put('homeRowsUniversalImageType', 'banner');
  // Only some rows, so rows without a saved type are covered too.
  for (final section in [
    HomeSectionType.resume,
    HomeSectionType.nextUp,
    HomeSectionType.libraryTilesSmall,
    HomeSectionType.studios,
  ]) {
    put('homeRowImageType_${section.serializedName}', state.imageType);
  }
  return values;
}

/// Stores [state] the way the app saves it and starts the app on it.
Future<UserPreferences> preferencesFor(SavedState state, {required bool scoped}) async {
  final values = savedValues(state, scoped: scoped);
  if (scoped) {
    values['pref_last_server_id'] = 'srv1';
    values['pref_last_user_id'] = 'user1';
  }
  SharedPreferences.setMockInitialValues(values);
  final store = PreferenceStore();
  await store.init();
  return UserPreferences(store);
}

/// What the old code drew for [prefs], read before the new code writes
/// anything.
typedef LegacyAnswers = Map<String, Object>;

LegacyAnswers legacyAnswers(UserPreferences prefs) {
  final legacy = LegacyHomeLook(prefs);
  return {
    for (final row in upgradeTestRows) ...{
      '${row.id} modern': legacy.modern(row),
      '${row.id} carousel': legacy.carousel(row),
      '${row.id} myMediaStatic': legacy.myMediaStatic(row),
      '${row.id} cardDetails': legacy.cardDetails(row),
      '${row.id} spacing': legacy.pageModern,
      '${row.id} band': legacy.band,
      // Classic cards are the only ones that show the image type.
      if (!legacy.modern(row)) '${row.id} imageType': legacy.imageType(row),
    },
  };
}

LegacyAnswers newAnswers(UserPreferences prefs, LegacyAnswers legacy) {
  return {
    for (final row in upgradeTestRows) ...{
      '${row.id} modern': isHomeRowModern(row, prefs),
      '${row.id} carousel': isHomeRowCarousel(row, prefs),
      '${row.id} myMediaStatic': HomeRowLook.of(row, prefs).cards == HomeRowCards.modernStill,
      '${row.id} cardDetails':
          HomeRowLook.of(row, prefs).details == HomeRowDetails.underCard,
      '${row.id} spacing': HomeRowLook.of(row, prefs).modernSpacing,
      '${row.id} band': HomeRowLook.of(row, prefs).details == HomeRowDetails.topBand,
      if (legacy.containsKey('${row.id} imageType'))
        '${row.id} imageType': homeRowImageTypeForRow(row, prefs),
    },
  };
}

/// Every upgrade case for the platform the calling file set up.
void runUpgradeCases(
  String platform, {
  required HomeRowKind defaultType,
  required bool defaultDetails,
}) {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Upgrading into per-row types on $platform', () {
    test('a fresh install gets this platform\'s defaults', () async {
      final prefs = await preferencesFor(
        (style: null, overlay: null, myMediaSwitch: null, imageType: null, universal: null),
        scoped: false,
      );
      final rows = prefs.homeRowsSettings;
      expect(rows.allType, defaultType);
      expect(rows.allDetails, defaultDetails);
      expect(rows.allImageType, isNull);
      // Modern cards were off on My Media by default, which kept its still
      // thumbnails.
      expect(
        rows.rows.keys.toSet(),
        defaultType == HomeRowKind.classic
            ? isEmpty
            : {
                for (final type in homeRowsMyMediaSections)
                  HomeSectionConfig(type: type).stableId,
              },
      );
    });

    for (final scoped in [false, true]) {
      test('every saved style, overlay, My Media switch and image type looks '
          'the same${scoped ? ' (per server and user)' : ''}', () async {
        var cases = 0;
        for (final state in allSavedStates()) {
          // Moving over writes homeRows and leaves the old keys as they
          // were, so they still say what the old code drew.
          final prefs = await preferencesFor(state, scoped: scoped);
          final legacy = legacyAnswers(prefs);
          expect(newAnswers(prefs, legacy), legacy, reason: '$state');
          cases++;
        }
        expect(cases, allSavedStateCount);
      });
    }

    test('starting the app writes homeRows once per account and never the old '
        'style', () async {
      for (final state in allSavedStates()) {
        await preferencesFor(state, scoped: true);
        final shared = await SharedPreferences.getInstance();
        final stored = shared.getString('pref_home_rows_$testScope');
        expect(stored, isNotNull, reason: '$state');
        expect(HomeRowsSettings.decode(stored!), isNotNull, reason: '$state');
        // Only the value it had, or the bare one it adopted. The setup
        // wizard asks about rows while nothing is saved there.
        expect(
          shared.getString('pref_home_rows_style_$testScope'),
          state.style ?? 'carousel',
          reason: '$state',
        );
      }
    });

    test('starting the app again changes nothing', () async {
      for (final state in allSavedStates().take(60)) {
        final first = await preferencesFor(state, scoped: true);
        final firstAnswers = newAnswers(first, legacyAnswers(first));
        final shared = await SharedPreferences.getInstance();
        final before = {for (final k in shared.getKeys()) k: shared.get(k)};
        final store = PreferenceStore();
        await store.init();
        final again = UserPreferences(store);
        final after = {for (final k in shared.getKeys()) k: shared.get(k)};
        expect(after, before, reason: '$state');
        expect(newAnswers(again, firstAnswers), firstAnswers, reason: '$state');
      }
    });

    test('every other stored account is moved over from its own values', () async {
      const other = 'srv2_user2';
      for (final state in allSavedStates().where((s) => s.universal == null)) {
        final values = {
          ...savedValues(state, scoped: true, scope: other),
          'pref_last_server_id': 'srv1',
          'pref_last_user_id': 'user1',
        };
        values.remove('pref_home_rows_style');
        values.remove('pref_home_row_info_overlay');
        values.remove('pref_modern_cards_my_media');
        SharedPreferences.setMockInitialValues(values);
        final store = PreferenceStore();
        await store.init();
        final prefs = UserPreferences(store);
        await prefs.migrateHomeRows(['srv1_user1', other]);
        final shared = await SharedPreferences.getInstance();
        final moved = HomeRowsSettings.decode(shared.getString('pref_home_rows_$other')!);

        // The same values as the active account give the same settings.
        final sameValues = {
          ...savedValues(state, scoped: true),
          'pref_last_server_id': 'srv1',
          'pref_last_user_id': 'user1',
        };
        sameValues.remove('pref_home_rows_style');
        sameValues.remove('pref_home_row_info_overlay');
        sameValues.remove('pref_modern_cards_my_media');
        SharedPreferences.setMockInitialValues(sameValues);
        final store2 = PreferenceStore();
        await store2.init();
        expect(moved, UserPreferences(store2).homeRowsSettings, reason: '$state');
      }
    });
  });
}
