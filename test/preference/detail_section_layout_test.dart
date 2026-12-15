import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/preference/detail_section_layout.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/detail/layout/detail_layout.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _PluginSync extends Mock implements PluginSyncService {}

void main() {
  tearDown(() => GetIt.instance.reset());

  test('ids are unique, since they are what gets stored', () {
    final ids = DetailSection.values.map((s) => s.id).toList();
    expect(ids.toSet(), hasLength(ids.length));
  });

  test('every Seerr piece has a switch of its own', () {
    final seerr = DetailSection.values
        .where((s) => s.group == DetailSectionGroup.seerr)
        .map((s) => s.id);
    expect(
      seerr,
      containsAll([
        'seerrGenresTags',
        'seerrStats',
        'seerrStreaming',
        'seerrRecommendations',
        'seerrSimilar',
        'seerrCollection',
        'seerrPersonAppearances',
        'seerrPersonCrew',
      ]),
    );
  });

  test('a style only lists what it draws', () {
    expect(
      DetailSection.poster.isAvailableIn(DetailScreenStyle.classic),
      isTrue,
    );
    expect(
      DetailSection.poster.isAvailableIn(DetailScreenStyle.modern),
      isFalse,
    );
    expect(
      DetailSection.mediaInfo.isAvailableIn(DetailScreenStyle.classic),
      isFalse,
    );
    expect(
      DetailSection.mediaInfo.isAvailableIn(DetailScreenStyle.nouveau),
      isTrue,
    );
  });

  test('Minimalist keeps only the Spotlight sections its pages use', () {
    final minimalist = DetailSection.values
        .where((s) => s.isAvailableIn(DetailScreenStyle.minimalist))
        .toSet();
    final spotlight = DetailSection.values
        .where((s) => s.isAvailableIn(DetailScreenStyle.spotlight))
        .toSet();

    expect(spotlight.difference(minimalist), {
      DetailSection.playlistOrder,
      DetailSection.seerrCollection,
      DetailSection.moreEpisodes,
      DetailSection.reviews,
      DetailSection.seerrGenresTags,
      DetailSection.seerrStats,
      DetailSection.seerrStreaming,
      DetailSection.seerrRecommendations,
      DetailSection.seerrSimilar,
    });
    expect(minimalist, contains(DetailSection.versionBadge));
    expect(minimalist, contains(DetailSection.logo));
    expect(minimalist, isNot(contains(DetailSection.poster)));
  });

  test('styles that draw collections without a play order list no switch '
      'for it', () {
    for (final style in [
      DetailScreenStyle.minimalist,
      DetailScreenStyle.stage,
      DetailScreenStyle.premiere,
      DetailScreenStyle.frost,
    ]) {
      expect(
        DetailSection.playlistOrder.isAvailableIn(style),
        isFalse,
        reason: style.name,
      );
    }
    expect(
      DetailSection.playlistOrder.isAvailableIn(DetailScreenStyle.modern),
      isTrue,
    );
  });

  test('Minimalist and Frost draw parent collections directly', () {
    expect(
      DetailSection.collections.styles,
      containsAll([DetailScreenStyle.minimalist, DetailScreenStyle.frost]),
    );
  });

  test('Stage, Premiere and Frost include settings for Modern pages', () {
    for (final style in [
      DetailScreenStyle.stage,
      DetailScreenStyle.premiere,
      DetailScreenStyle.frost,
    ]) {
      expect(
        DetailSection.values.where((section) => section.isAvailableIn(style)),
        containsAll([
          DetailSection.mediaInfo,
          DetailSection.logo,
          DetailSection.collections,
        ]),
        reason: style.name,
      );
    }
  });

  test('Seerr pieces are only offered when Seerr is', () {
    final plugin = _PluginSync();
    when(() => plugin.seerrAvailable).thenReturn(false);
    GetIt.instance.registerSingleton<PluginSyncService>(plugin);

    expect(DetailSection.seerrStats.isOffered, isFalse);
    expect(DetailSection.cast.isOffered, isTrue);

    when(() => plugin.seerrAvailable).thenReturn(true);
    expect(DetailSection.seerrStats.isOffered, isTrue);
  });

  test('reviews are only offered when the plugin serves them', () {
    final plugin = _PluginSync();
    when(() => plugin.tmdbReviewsAvailable).thenReturn(false);
    GetIt.instance.registerSingleton<PluginSyncService>(plugin);

    expect(DetailSection.reviews.isOffered, isFalse);

    when(() => plugin.tmdbReviewsAvailable).thenReturn(true);
    expect(DetailSection.reviews.isOffered, isTrue);
  });

  // Issue #1721: the links open a browser, which a TV doesn't have.
  test('person links are offered everywhere but TV', () {
    expect(DetailSection.personLinks.isOffered, isTrue);

    PlatformDetection.setTvMode(true);
    addTearDown(() => PlatformDetection.setTvMode(false));
    expect(DetailSection.personLinks.isOffered, isFalse);
  });

  test('visibility reads the hidden ids', () {
    const visibility = DetailSectionVisibility({'cast', 'seerrStats'});

    expect(visibility.shows(DetailSection.cast), isFalse);
    expect(visibility.shows(DetailSection.seerrStats), isFalse);
    expect(visibility.shows(DetailSection.crew), isTrue);
    expect(DetailSectionVisibility.all.shows(DetailSection.cast), isTrue);
    expect(
      const DetailSectionVisibility({'a', 'b'}),
      const DetailSectionVisibility({'b', 'a'}),
    );
  });

  test('a details layout keeps the settings for Classic pages', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    final prefs = UserPreferences(store);
    await prefs.set(UserPreferences.themeScreenLayouts, true);
    await prefs.set(
      UserPreferences.detailScreenStyle,
      DetailScreenStyle.classic,
    );
    ThemeRegistry.setActiveSpec(
      ThemeSpec.fromJson({
        ...ThemeRegistry.resolveById(ThemeRegistry.moonfinId).toStoredJson(),
        'screens': {
          'details': {
            'global': {
              'type': 'column',
              'children': ['actions'],
            },
          },
        },
      }),
    );
    addTearDown(() => ThemeRegistry.setActiveById(ThemeRegistry.moonfinId));

    expect(activeDetailsLayout(prefs), isNotNull);
    expect(detailSectionOffered(DetailSection.lyrics, prefs), isTrue);
    expect(showsModernTabs(prefs), isFalse);
  });
}
