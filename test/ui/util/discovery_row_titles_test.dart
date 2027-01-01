import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/data/models/home_row.dart';
import 'package:moonfin/data/services/seerr/seerr_discover_sliders.dart';
import 'package:moonfin/l10n/app_localizations_en.dart';
import 'package:moonfin/l10n/current_app_localizations.dart';
import 'package:moonfin/preference/home_section_config.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/settings/home_sections_screen.dart';
import 'package:moonfin/ui/util/discovery_row_titles.dart';
import 'package:moonfin/ui/util/home_row_title_localizer.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Session extends Fake implements SessionRepository {
  @override
  String activeUserId = 'a';
}

// Stand-ins for translations that will arrive through Weblate.
class _Translated extends AppLocalizationsEn {
  @override
  String get settingsFamilySection => 'Family and parental controls';
  @override
  String get watchlist => 'Follow';
  @override
  String get discoveryRowFamily => 'Família';
  @override
  String get discoveryRowWatchlist => 'Lista para ver';
  @override
  String get popularSeries => 'Séries populares';
  @override
  String get discoveryRowDocumentaries => 'Documentários';
  @override
  String get discoveryRowKidsShows => 'Séries infantis';
  @override
  String get discoveryRowComedy => 'Comédia';
  @override
  String get discoveryRowMostAnticipatedShows => 'Séries mais aguardadas';
  @override
  String discoveryRowProviderMovies(String provider) => 'Filmes · $provider';
  @override
  String discoveryRowPopularOn(String provider) => 'Em destaque · $provider';
}

HomeRow _row(HomeSectionConfig config) => HomeRow(
  id: config.stableId,
  title: config.pluginDisplayText!,
  rowType: HomeRowType.pluginDynamic,
);

void main() {
  final en = AppLocalizationsEn();
  final translated = _Translated();

  test('row titles do not reuse unrelated actions or settings text', () {
    expect(localizeDiscoveryTitle('Family', translated), 'Família');
    expect(localizeDiscoveryTitle('Watchlist', translated), 'Lista para ver');
  });

  test(
    'pickers distinguish identical translations by saved name and source',
    () {
      final configs = [
        for (final (index, name) in [
          'Popular TV',
          'Popular Series',
          'Comedy',
        ].indexed)
          HomeSectionConfig.pluginDynamic(
            serverId: 'server',
            pluginSection: 'list-$index',
            pluginDisplayText: name,
            pluginSource: HomeSectionPluginSource.custom,
          ),
      ];
      final choices = pluginRowChoices(configs, translated, fallback: '');
      expect(choices.keys, configs.map((c) => c.stableId));
      expect(choices.values, [
        'Séries populares (Popular TV)',
        'Séries populares (Popular Series)',
        'Comédia',
      ]);
      expect(
        localizeHomeRowTitle(row: _row(configs.first), l10n: translated),
        'Séries populares',
      );
      expect(pluginRowChoices(configs, en, fallback: '').values, [
        'Popular TV',
        'Popular Series',
        'Comedy',
      ]);

      final sources = distinctDiscoveryChoices({
        'tmdb_popular_tv': translated.popularSeries,
        'list': translated.popularSeries,
      }, (key) => key == 'list' ? 'Popular Series' : 'TMDB');
      expect(sources.values, [
        'Séries populares (TMDB)',
        'Séries populares (Popular Series)',
      ]);
    },
  );

  test('picker suffixes never overwrite names or change IDs', () {
    final titles = {'one': 'Comedy', 'two': 'Comedy', 'three': 'Comedy (TMDB)'};
    final choices = distinctDiscoveryChoices(titles, (_) => 'TMDB');
    expect(choices.keys, titles.keys);
    expect(choices.values.toSet(), hasLength(3));
    expect(choices['three'], titles['three']);
  });

  test('Discover and a cached custom row follow the active account', () async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    final prefs = UserPreferences(store);
    final session = _Session();
    final seerr = SeerrPreferences(store, session);
    GetIt.instance.registerSingleton<UserPreferences>(prefs);
    addTearDown(() => GetIt.instance.unregister<UserPreferences>());
    await prefs.set(UserPreferences.lastServerId, 'server');
    final config = HomeSectionConfig.pluginDynamic(
      serverId: 'server',
      pluginSection: 'list',
      pluginDisplayText: 'Popular Movies',
      pluginSource: HomeSectionPluginSource.custom,
    );
    final row = _row(config);
    final saved = config.toJson();
    Future<void> switchUser(String user) async {
      session.activeUserId = user;
      await prefs.set(UserPreferences.lastUserId, user);
    }

    await switchUser('a');
    await prefs.set(UserPreferences.languageOverride, 'pt-PT');
    await seerr.setMoonfinDisplayName('Discover');
    await switchUser('b');
    await prefs.set(UserPreferences.languageOverride, 'en');
    await seerr.setMoonfinDisplayName('Discover');

    for (final user in ['a', 'b', 'a']) {
      await switchUser(user);
      final l10n = currentAppLocalizations();
      expect(l10n.localeName, user == 'a' ? 'pt_PT' : 'en');
      expect(seerr.labelOrDefault(l10n.seerr), l10n.discover);
      expect(seerr.brand('Seerr'), l10n.discover);
      expect(seerr.moonfinDisplayName, 'Discover');
      expect(localizeHomeRowTitle(row: row, l10n: l10n), l10n.popularMovies);
      expect(
        localizePluginRowTitle(config, l10n, fallback: ''),
        l10n.popularMovies,
      );
    }
    expect(row.title, 'Popular Movies');
    expect(config.toJson(), saved);
    expect(config.stableId, row.id);
    await seerr.setMoonfinDisplayName('My Discover');
    expect(seerr.labelOrDefault('Seerr'), 'My Discover');
    expect(seerr.brand('Open Seerr'), 'Open My Discover');
    await seerr.setMoonfinDisplayName('');
    expect(seerr.labelOrDefault('Seerr'), 'Seerr');
  });

  test('the same Seerr slider follows the locale on Discover and Home', () {
    const slider = SeerrDiscoverSlider(
      id: 21,
      type: SeerrSliderType.movieGenre,
      data: '99',
      title: 'Documentaries',
    );
    for (final server in ['', 'server']) {
      final cfg = seerrSliderSection(slider, serverId: server);
      final row = _row(cfg);
      for (final loading in [true, false]) {
        final shown = row.copyWith(
          isLoading: loading,
          followsAllRows: server.isEmpty,
        );
        expect(
          localizeHomeRowTitle(row: shown, l10n: translated),
          'Documentários',
        );
        expect(localizeHomeRowTitle(row: shown, l10n: en), slider.title);
      }
      expect(
        localizePluginRowTitle(cfg, translated, fallback: ''),
        'Documentários',
      );
      expect(cfg.pluginDisplayText, slider.title);
    }
  });

  test(
    'only complete catalog labels match, never pieces of a private name',
    () {
      String title(String value) => localizeDiscoveryTitle(value, translated);
      expect(title('  COMEDY '), 'Comédia');
      expect(title('Kids’ Shows'), 'Séries infantis');
      expect(title('Prime Video Movies'), 'Filmes · Prime Video');
      expect(title('Most Anticipated Series'), 'Séries mais aguardadas');
      for (final name in [
        'Comedy with friends',
        '  My List  ',
        "Alex’s Movies",
        'Popular on My Server',
        'Comédia',
        '',
      ]) {
        expect(title(name), name);
      }
      expect(
        localizeDiscoveryTitle('Most Anticipated Series', en),
        'Most Anticipated Series',
      );
    },
  );

  test('genre labels translate while playlists, collections and server names stay literal', () {
    for (final source in [
      HomeSectionPluginSource.genres,
      HomeSectionPluginSource.playlists,
      HomeSectionPluginSource.collections,
      HomeSectionPluginSource.server,
    ]) {
      final cfg = HomeSectionConfig.pluginDynamic(
        serverId: 'server',
        pluginSection: 'section',
        pluginSource: source,
        pluginDisplayText: 'Comedy',
      );
      final expected = source == HomeSectionPluginSource.genres
          ? 'Comédia'
          : 'Comedy';
      expect(localizeHomeRowTitle(row: _row(cfg), l10n: translated), expected);
      expect(localizePluginRowTitle(cfg, translated, fallback: ''), expected);
    }
  });

  test('chart names agree in the row picker and on Home', () {
    for (final (type, expected) in [
      (HomeSectionType.mdblistAnticipatedShows, 'Séries mais aguardadas'),
      (HomeSectionType.tmdbNetflix, 'Em destaque · Netflix'),
    ]) {
      final row = HomeRow(
        id: type.serializedName,
        title: externalCharts[type]!.title,
        rowType: HomeRowType.pluginDynamic,
      );
      expect(homeSectionTypeLabel(type, translated), expected);
      expect(localizeHomeRowTitle(row: row, l10n: translated), expected);
      expect(homeSectionTypeLabel(type, en), row.title);
    }
  });
}
