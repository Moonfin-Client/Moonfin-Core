import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:custom_tv_text_field/custom_tv_text_field.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin_design/moonfin_design.dart'
    show AppColorScheme, ThemeRegistry, ThemeSpec;
import 'package:moonfin/auth/models/user.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/models/aggregated_library.dart';
import 'package:moonfin/data/models/calendar_entry.dart';
import 'package:moonfin/data/models/home_row.dart';
import 'package:moonfin/data/models/media_bar_slide_item.dart';
import 'package:moonfin/data/models/media_segment.dart';
import 'package:moonfin/data/repositories/calendar_repository.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/services/background_service.dart';
import 'package:moonfin/data/services/connectivity_service.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/services/row_data_source.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/saved_media_presence.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/playback/subtitle_fonts.dart';
import 'package:moonfin/preference/home_section_config.dart';
import 'package:moonfin/preference/detail_metadata_layout.dart';
import 'package:moonfin/preference/detail_section_layout.dart';
import 'package:moonfin/preference/home_rows.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/layout_tree/layout_tree_view.dart';
import 'package:moonfin/ui/screens/browse/book_category_screen.dart';
import 'package:moonfin/ui/screens/browse/classic_book_browse_screen.dart';
import 'package:moonfin/ui/screens/browse/immersive_music_screen.dart';
import 'package:moonfin/ui/screens/browse/library_browse_screen.dart';
import 'package:moonfin/ui/screens/browse/library_header_styles.dart';
import 'package:moonfin/ui/screens/browse/music_browse_screen.dart';
import 'package:moonfin/ui/screens/browse/quick_access_music_screen.dart';
import 'package:moonfin/ui/screens/browse/reading_room_book_screen.dart';
import 'package:moonfin/ui/screens/calendar/calendar_agenda_view.dart';
import 'package:moonfin/ui/screens/calendar/calendar_common.dart';
import 'package:moonfin/ui/screens/calendar/calendar_controller.dart';
import 'package:moonfin/ui/screens/calendar/calendar_countdown_view.dart';
import 'package:moonfin/ui/screens/calendar/calendar_month_screen.dart';
import 'package:moonfin/ui/screens/detail/detail_buttons.dart';
import 'package:moonfin/ui/screens/home/home_backdrop.dart';
import 'package:moonfin/ui/screens/home/home_row_card_image.dart';
import 'package:moonfin/ui/screens/home/home_view_model.dart';
import 'package:moonfin/ui/screens/playback/osd_buttons.dart';
import 'package:moonfin/ui/screens/settings/live_preview/preview_row_samples.dart';
import 'package:moonfin/ui/screens/settings/live_preview/preview_row_options_home.dart';
import 'package:moonfin/ui/screens/settings/live_preview/settings_live_preview.dart';
import 'package:moonfin/ui/screens/settings/subtitle_customization_screen.dart';
import 'package:moonfin/ui/screens/setup/setup_wizard_previews.dart';
import 'package:moonfin/ui/screensaver/screensaver_gradient_backdrops.dart';
import 'package:moonfin/ui/theme/oled_mode_tuning.dart';
import 'package:moonfin/ui/theme/vibrance.dart';
import 'package:moonfin/ui/widgets/bounded_network_image.dart';
import 'package:moonfin/ui/widgets/fullscreen_backdrop_switcher.dart';
import 'package:moonfin/ui/widgets/info_area.dart';
import 'package:moonfin/ui/widgets/carousel_panel.dart';
import 'package:moonfin/ui/widgets/media_badge.dart';
import 'package:moonfin/ui/widgets/media_card.dart';
import 'package:moonfin/ui/widgets/mediabar/media_bar_new_release_label.dart';
import 'package:moonfin/ui/widgets/modern_row.dart';
import 'package:moonfin/ui/widgets/nav_styles/nav_button_style.dart';
import 'package:moonfin/ui/widgets/nav_styles/reel_nav.dart';
import 'package:moonfin/ui/widgets/playback/loading_animation_widget.dart';
import 'package:moonfin/ui/widgets/playback/next_up_overlay.dart';
import 'package:moonfin/ui/widgets/playback/playback_time_row.dart';
import 'package:moonfin/ui/widgets/playback/player_loading_overlay.dart';
import 'package:moonfin/ui/widgets/playback/skip_segment_overlay.dart';
import 'package:moonfin/ui/widgets/playback/trickplay.dart';
import 'package:moonfin/ui/widgets/rating_display.dart';
import 'package:moonfin/ui/widgets/seasonal/seasonal_effects.dart';
import 'package:moonfin/ui/widgets/settings/preference_tiles.dart';
import 'package:moonfin/ui/widgets/settings/settings_panel.dart';
import 'package:moonfin/ui/widgets/settings/settings_preview_scope.dart';
import 'package:moonfin/ui/widgets/settings/settings_section_header.dart';
import 'package:moonfin/ui/widgets/sliding_pill_tabs.dart';
import 'package:moonfin/ui/widgets/user_avatar_image.dart';
import 'package:moonfin/util/overlay_color_palette.dart';
import 'package:moonfin/util/device_hinge.dart';
import 'package:moonfin/ui/widgets/bottom_nav/bottom_nav_tab.dart';
import 'package:moonfin/ui/widgets/navigation_layout.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:playback_core/playback_core.dart'
    show PlaybackManager, QueueService;
import 'package:server_core/server_core.dart'
    show ImageApi, ItemsApi, MediaServerClient, ServerType;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../support/preview_screen.dart';

HomeSectionConfig _row(HomeSectionType type) => HomeSectionConfig(type: type);

class _Users extends Mock implements UserRepository {}

class _Saved extends Mock implements SavedMediaPresence {}

class _Client extends Mock implements MediaServerClient {}

class _Images extends Mock implements ImageApi {}

class _Sync extends Mock implements PluginSyncService {}

class _Calendar extends Mock implements CalendarRepository {}

class _Factory extends Mock implements MediaServerClientFactory {}

class _MdbList extends Mock implements MdbListRepository {}

class _Backdrops extends Mock implements BackgroundService {}

class _Item extends Fake implements AggregatedItem {}

class _Rows extends Mock implements RowDataSource {}

class _Playback extends Mock implements PlaybackManager {}

class _Home extends Mock implements HomeViewModel {}

class _Connectivity extends Mock implements ConnectivityService {}

/// Two films in a library called Films, whatever the call asks for.
class _Items implements ItemsApi {
  @override
  dynamic noSuchMethod(Invocation invocation) => switch (invocation.memberName) {
    #getItems => Future.value(<String, dynamic>{
      'Items': [
        for (final name in ['First Film', 'Second Film'])
          {'Id': name, 'Name': name, 'Type': 'Movie', 'ServerId': 'server'},
      ],
      'TotalRecordCount': 2,
    }),
    #getItem => Future.value(<String, dynamic>{
      'Name': 'Films',
      'CollectionType': 'movies',
    }),
    _ => super.noSuchMethod(invocation),
  };
}

/// Items with no artwork URLs, so images fall back to drawn placeholders and
/// nothing touches the network. [backdrops] gives each one a backdrop address
/// that loads nothing, for counting where the backdrop is drawn.
List<MediaBarSlideItem> _fakeItems({bool backdrops = false}) => [
  for (var i = 0; i < 4; i++)
    MediaBarSlideItem(
      itemId: 'item$i',
      serverId: 'server',
      backdropUrl: backdrops ? 'http://server/backdrop$i.jpg' : null,
      title: 'Sample Title $i',
      overview: 'An overview long enough to wrap over a couple of lines.',
      officialRating: 'PG-13',
      year: 2020 + i,
      genres: const ['Action', 'Drama'],
      runtime: const Duration(hours: 1, minutes: 52),
      communityRating: 7.8,
    ),
];

/// Every source the ratings editor offers, for trying them all at once.
const _allRatingSources =
    'personal,tomatoes,tomatoes_audience,imdb,tmdb,metacritic,metacriticuser,'
    'trakt,letterboxd,myanimelist,rogerebert,stars';

/// Classic for every row, with the details band where Home showed it by
/// default before rows had their own type: on TV.
HomeRowsSettings _classicRows() => HomeRowsSettings(
  allType: HomeRowKind.classic,
  allDetails: PlatformDetection.isTV,
);

const _modernRows = HomeRowsSettings(
  allType: HomeRowKind.modern,
  allDetails: true,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'pref_last_server_id': 'http://server',
      'pref_last_user_id': 'user',
    });
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<PreferenceStore>(store);
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
  });

  tearDown(() async {
    SetupPreviewData.debugOverride = null;
    SetupPreviewData.libraries.value = const [];
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
    debugDefaultTargetPlatformOverride = null;
    await GetIt.instance.reset();
  });

  Widget host(SettingsPreviewController controller, Widget child) {
    return MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: SettingsPreviewScope(controller: controller, child: child),
      ),
    );
  }

  test('focus picks the scene a setting changes and keeps it for others', () {
    final controller = SettingsPreviewController();
    expect(controller.scene, SettingsPreviewScene.home);

    controller.focus(
      const SettingsPreviewEntry(title: 'Zoom', prefKey: 'player_zoom_mode'),
    );
    expect(controller.scene, SettingsPreviewScene.player);

    // Nothing on screen depends on this one, so the player stays up.
    controller.focus(
      const SettingsPreviewEntry(title: 'Auto Login', prefKey: 'auto_login'),
    );
    expect(controller.scene, SettingsPreviewScene.player);

    controller.showScene(SettingsPreviewScene.details);
    expect(controller.scene, SettingsPreviewScene.details);

    controller.focus(
      const SettingsPreviewEntry(
        title: 'Keyboard Style',
        prefKey: 'pref_keyboard_style',
      ),
    );
    expect(controller.scene, SettingsPreviewScene.search);
  });

  group('focus moves', () {
    late List<String?> redraws;

    SettingsPreviewController listen() {
      final controller = SettingsPreviewController();
      redraws = [];
      controller.addListener(() {
        redraws.add(controller.focused?.title);
        controller.markDrawn();
      });
      return controller;
    }

    void focus(
      SettingsPreviewController controller,
      String title, {
      String? key,
    }) => controller.focus(SettingsPreviewEntry(title: title, prefKey: key));

    test('quick moves redraw once, when focus rests', () {
      fakeAsync((async) {
        final controller = listen();
        for (final title in ['A', 'B', 'C', 'D']) {
          focus(controller, title);
          async.elapse(const Duration(milliseconds: 150));
        }
        expect(redraws, isEmpty);
        expect(controller.focused?.title, 'D');

        async.elapse(SettingsPreviewController.focusRest);
        expect(redraws, ['D']);
        controller.dispose();
      });
    });

    test('moving between settings the preview looks the same for leaves it '
        'alone', () {
      fakeAsync((async) {
        final controller = listen();
        void rest(String title, {String? key}) {
          focus(controller, title, key: key);
          async.elapse(SettingsPreviewController.focusRest);
        }

        rest('Auto Login', key: 'auto_login');
        rest('Server', key: 'server');
        expect(redraws, ['Auto Login']);

        rest('Card Size', key: 'poster_size');
        rest('Clock', key: 'pref_clock_behavior');
        expect(redraws, ['Auto Login', 'Card Size', 'Clock']);
        controller.dispose();
      });
    });

    test('a tried option still redraws at once during quick moves', () {
      fakeAsync((async) {
        final controller = listen();
        focus(controller, 'A');
        focus(controller, 'B');
        expect(redraws, isEmpty);

        controller.tryValue('player_zoom_mode', 'fit');
        expect(redraws, ['B']);
        controller.dispose();
      });
    });

    test('closing Settings cancels a redraw that is waiting', () {
      fakeAsync((async) {
        final controller = listen();
        focus(controller, 'A');
        focus(controller, 'B');
        controller.dispose();

        expect(async.pendingTimers, isEmpty);
        async.elapse(SettingsPreviewController.focusRest);
        expect(redraws, isEmpty);
      });
    });

    testWidgets('the inspector follows every move while the preview waits', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
      usePreviewScreenOf(InterfaceLayout.tv);
      SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
      final controller = SettingsPreviewController();
      addTearDown(controller.dispose);
      var previewValueBuilds = 0;
      await tester.pumpWidget(
        host(
          controller,
          SizedBox(
            width: 480,
            height: 640,
            child: Column(
              children: [
                // Reads a preference the way the widgets in the preview do.
                Builder(
                  builder: (context) {
                    previewValue(context, UserPreferences.posterSize);
                    previewValueBuilds++;
                    return const SizedBox.shrink();
                  },
                ),
                const Expanded(child: SettingsLivePreview()),
                const SettingsPreviewInspector(),
              ],
            ),
          ),
        ),
      );

      controller.focus(
        const SettingsPreviewEntry(title: 'Card Size', prefKey: 'poster_size'),
        path: const ['Appearance', 'Cards'],
      );
      await tester.pump(SettingsPreviewController.focusRest);
      final afterFirstMove = previewValueBuilds;

      for (final (title, key) in [
        ('Zoom', 'player_zoom_mode'),
        ('Skip Back', 'skipBackLength'),
      ]) {
        controller.focus(
          SettingsPreviewEntry(title: title, prefKey: key),
          path: ['Player', 'Under $title'],
        );
        await tester.pump(const Duration(milliseconds: 150));
        expect(find.text(title), findsOneWidget);
        expect(find.text('Player › Under $title'), findsOneWidget);
        expect(find.byType(SettingsPlayerPreview), findsNothing);
        expect(previewValueBuilds, afterFirstMove);
      }

      await tester.pump(SettingsPreviewController.focusRest);
      expect(find.byType(SettingsPlayerPreview), findsOneWidget);
      expect(previewValueBuilds, afterFirstMove + 1);
      debugDefaultTargetPlatformOverride = null;
    });
  });

  test('rating, details and button settings show on the scene they change', () {
    final expected = <String, SettingsPreviewScene>{
      for (final (settings, scene) in [
        (UserPreferences.detailsRatings, SettingsPreviewScene.details),
        (UserPreferences.homeRowsRatings, SettingsPreviewScene.home),
        (UserPreferences.mediaBarRatings, SettingsPreviewScene.home),
      ])
        for (final pref in settings.all)
          if (pref != settings.episodeRatings) pref.key: scene,
      for (final pref in [
        UserPreferences.navbarColor,
        UserPreferences.navbarOpacity,
        UserPreferences.mediaBarOverlayColor,
        UserPreferences.mediaBarOverlayOpacity,
      ])
        pref.key: SettingsPreviewScene.home,
      for (final pref in [
        UserPreferences.detailsBackdropEnabled,
        UserPreferences.detailsBackdropSize,
        UserPreferences.detailsBackgroundBlurAmount,
        UserPreferences.detailShowTechnicalDetails,
        UserPreferences.detailExpandedTabs,
        UserPreferences.detailButtonsMaxVisible,
        detailButtonLayout.orderTv!,
        detailButtonLayout.orderMobile!,
        detailButtonLayout.orderDesktop!,
        detailMetadataLayout.orderTv!,
        detailMetadataLayout.orderMobile!,
        detailMetadataLayout.orderDesktop!,
        detailButtonLayout.hiddenTv,
        detailButtonLayout.hiddenMobile,
        detailButtonLayout.hiddenDesktop,
        detailMetadataLayout.hiddenTv,
        detailMetadataLayout.hiddenMobile,
        detailMetadataLayout.hiddenDesktop,
        detailSectionLayout.hiddenTv,
        detailSectionLayout.hiddenMobile,
        detailSectionLayout.hiddenDesktop,
        UserPreferences.detailOriginalTitleMode,
      ])
        pref.key: SettingsPreviewScene.details,
      for (final pref in <Preference<dynamic>>[
        UserPreferences.oledMode,
        UserPreferences.browsingBackgroundBlurAmount,
        UserPreferences.syncPlayEnabled,
        UserPreferences.mediaBarItemCount,
        UserPreferences.mediaBarNewReleaseBanner,
        UserPreferences.mediaBarNewReleaseKinds,
        UserPreferences.mediaBarNewMovieDetail,
        UserPreferences.genresRowItemFilter,
        UserPreferences.nextUpMaxDays,
        UserPreferences.hideWatchedInRecentRows,
        UserPreferences.recentlyReleasedSeriesType,
        UserPreferences.rewatchSortBy,
        UserPreferences.rewatchIncludeMovies,
        UserPreferences.rewatchIncludeShows,
        UserPreferences.rewatchIncludeCollections,
        UserPreferences.sinceYouWatchedSource,
        UserPreferences.sinceYouWatchedSourceType,
        UserPreferences.sinceYouWatchedSourceItem,
        UserPreferences.sinceYouWatchedNumRows,
        UserPreferences.sinceYouWatchedIncludeWatched,
        UserPreferences.seasonalRowCountry,
        UserPreferences.seasonalRowAllYear,
        UserPreferences.seasonalRowHiddenHolidays,
      ])
        pref.key: SettingsPreviewScene.home,
    };
    expected.forEach(
      (key, scene) => expect(
        SettingsPreviewController.sceneForKey(key),
        scene,
        reason: key,
      ),
    );
    // Episode ratings only change episodes, which no preview draws.
    for (final settings in [
      UserPreferences.detailsRatings,
      UserPreferences.homeRowsRatings,
    ]) {
      expect(
        SettingsPreviewController.sceneForKey(settings.episodeRatings!.key),
        isNull,
      );
    }
  });

  test('navbar, row, loading, trickplay and screensaver settings have a scene', () {
    for (final pref in [
      UserPreferences.showShuffleButton,
      UserPreferences.showGenresButton,
      UserPreferences.showFavoritesButton,
      UserPreferences.showLiveTvButton,
      UserPreferences.showSyncPlayButton,
      UserPreferences.showDownloadsButton,
      UserPreferences.showLibrariesInToolbar,
      UserPreferences.showLibrariesIndividually,
      UserPreferences.showSeerrButton,
      UserPreferences.showServerMessagesButton,
      UserPreferences.showFriendsButton,
      UserPreferences.fullScreenRows,
      UserPreferences.screensaverEnabled,
      UserPreferences.screensaverDimming,
      UserPreferences.screensaverLibraryIds,
      UserPreferences.screensaverRequireRating,
    ]) {
      expect(
        SettingsPreviewController.sceneForKey(pref.key),
        SettingsPreviewScene.home,
        reason: pref.key,
      );
    }
    for (final key in [
      UserPreferences.topNavbarStyle.key,
      UserPreferences.sidebarStyle.key,
    ]) {
      expect(
        SettingsPreviewController.sceneForKey(key),
        SettingsPreviewScene.home,
        reason: key,
      );
    }
    for (final key in [
      UserPreferences.loadingAnimationImage.key,
      UserPreferences.loadingAnimationSize.key,
      UserPreferences.loadingAnimationPosition.key,
      UserPreferences.loadingAnimationSpeed.key,
      UserPreferences.showLoadingAnimationText.key,
      UserPreferences.trickPlayMode.key,
      UserPreferences.trickPlayPreviewScalePercent.key,
      UserPreferences.trickPlayVerticalPositionPercent.key,
      UserPreferences.trickPlayFollowScrubPosition.key,
      UserPreferences.trickPlayPauseWhileScrubbing.key,
      UserPreferences.mediaSegmentCountdown.key,
      UserPreferences.nextUpTimeout.key,
      UserPreferences.showNextAirDate.key,
      UserPreferences.replaceSkipOutroWithNextUp.key,
    ]) {
      expect(
        SettingsPreviewController.sceneForKey(key),
        SettingsPreviewScene.player,
        reason: key,
      );
    }
  });

  group('the settings path', () {
    Widget screen(List<Widget> children) => Builder(
      builder: (context) => Scaffold(body: ListView(children: children)),
    );

    Widget link(String title, Widget Function() opens, {List<String>? path}) =>
        Builder(
          builder: (context) => SettingsPreviewReporter(
            describe: () => SettingsPreviewEntry(title: title),
            child: ListTile(
              title: Text(title),
              onTap: () => context.pushSettingsScreen(
                opens(),
                previewPath: path,
              ),
            ),
          ),
        );

    Widget setting(String title) => SettingsPreviewReporter(
      describe: () => SettingsPreviewEntry(title: title, prefKey: title),
      child: ListTile(title: Text(title), onTap: () {}),
    );

    Future<void> pumpCategory(
      WidgetTester tester,
      SettingsPreviewController controller,
      String category,
      Widget page,
    ) => tester.pumpWidget(
      host(
        controller,
        Navigator(
          onGenerateRoute: (_) => MaterialPageRoute<void>(
            builder: (_) => SettingsPreviewPath(path: [category], child: page),
          ),
        ),
      ),
    );

    testWidgets('names the category, the screens opened and the section', (
      tester,
    ) async {
      final controller = SettingsPreviewController();
      await pumpCategory(
        tester,
        controller,
        'Appearance',
        screen([
          link(
            'Home Screen',
            () => screen([
              const SettingsSectionHeader('Navbar'),
              setting('Show Shuffle Button'),
              const SettingsSectionHeader('Show Genres Button'),
              setting('Show Genres Button'),
            ]),
          ),
        ]),
      );

      await tester.tap(find.text('Home Screen'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Show Shuffle Button'));
      expect(controller.focusedPath, ['Appearance', 'Home Screen', 'Navbar']);

      // A header that only repeats the setting's name says nothing new.
      await tester.tap(find.text('Show Genres Button').last);
      expect(controller.focusedPath, ['Appearance', 'Home Screen']);
      controller.dispose();
    });

    testWidgets('finds a header the list has scrolled out of memory', (
      tester,
    ) async {
      final controller = SettingsPreviewController();
      await pumpCategory(
        tester,
        controller,
        'General',
        screen([
          const SettingsSectionHeader('Clock'),
          for (var i = 0; i < 60; i++) setting('Setting $i'),
        ]),
      );
      await tester.scrollUntilVisible(find.text('Setting 59'), 400);
      expect(find.text('Clock'), findsNothing);

      await tester.tap(find.text('Setting 59'));
      expect(controller.focusedPath, ['General', 'Clock']);
      controller.dispose();
    });

    testWidgets('a screen opened from search keeps its real place', (
      tester,
    ) async {
      final controller = SettingsPreviewController();
      await pumpCategory(
        tester,
        controller,
        'Account',
        screen([
          link(
            '24-Hour Clock',
            () => screen([
              const SettingsSectionHeader('Clock'),
              setting('Use 24-Hour Clock'),
            ]),
            path: const ['General'],
          ),
        ]),
      );

      await tester.tap(find.text('24-Hour Clock'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Use 24-Hour Clock'));
      expect(controller.focusedPath, ['General', 'Clock']);
      controller.dispose();
    });

    testWidgets('the inspector shows the path in place of the description', (
      tester,
    ) async {
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: '24-Hour Clock',
            prefKey: 'pref_use_24_hour_clock',
            description: 'Shows the time in 24-hour format',
          ),
          path: const ['General', 'Clock'],
        );
      await tester.pumpWidget(
        host(controller, const SettingsPreviewInspector()),
      );
      expect(find.text('General › Clock'), findsOneWidget);
      expect(find.text('Shows the time in 24-hour format'), findsNothing);

      // A category has no path, so it keeps its description.
      controller.focus(
        const SettingsPreviewEntry(
          title: 'General',
          description: 'Language, clock and startup',
        ),
      );
      await tester.pump();
      expect(find.text('Language, clock and startup'), findsOneWidget);
      controller.dispose();
    });
  });

  group('the scene pills on a TV', () {
    late AppLocalizations l10n;

    setUp(() {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
      l10n = lookupAppLocalizations(const Locale('en'));
    });

    Future<FocusNode> pumpScenes(
      WidgetTester tester,
      SettingsPreviewController controller, {
      required double width,
      required double scale,
      VoidCallback? onExitStart,
      TextDirection direction = TextDirection.ltr,
    }) async {
      final node = FocusNode();
      addTearDown(node.dispose);
      await tester.pumpWidget(
        host(
          controller,
          Builder(
            builder: (context) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.linear(scale)),
              child: Align(
                alignment: Alignment.topLeft,
                child: SizedBox(
                  width: width,
                  // The preview rebuilds the strip as the scene changes.
                  child: ListenableBuilder(
                    listenable: controller,
                    builder: (context, _) => Directionality(
                      textDirection: direction,
                      child: SettingsPreviewScenes(
                        controller: controller,
                        focusNode: node,
                        onExitStart: onExitStart,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      // The strip measures its labels a frame after it's built.
      await tester.pump();
      await tester.pump();
      expect(tester.takeException(), isNull);
      return node;
    }

    Rect scene(WidgetTester tester, SettingsPreviewScene scene) =>
        tester.getRect(find.text(settingsPreviewSceneName(l10n, scene)));

    // 622 is what the TV layout leaves the preview column.
    for (final scale in DesktopUiScale.values) {
      testWidgets('the strip stays in its row beside the label at UI scale '
          '${scale.name}', (tester) async {
        await pumpScenes(
          tester,
          SettingsPreviewController(),
          width: 622,
          scale: scale.scaleFactor,
        );
        final strip = tester.getRect(find.byType(SlidingPillTabs));
        final row = tester.getRect(find.byType(SingleChildScrollView));
        final label = tester.getRect(
          find.text(l10n.settingsLivePreview.toUpperCase()),
        );
        expect(label.right, lessThanOrEqualTo(strip.left));
        expect(strip.right, lessThanOrEqualTo(622));
        expect(scene(tester, SettingsPreviewScene.home).left,
            greaterThanOrEqualTo(row.left));
        debugDefaultTargetPlatformOverride = null;
      });
    }

    testWidgets('scenes too wide for the row scroll with the first in view', (
      tester,
    ) async {
      await pumpScenes(
        tester,
        SettingsPreviewController(),
        width: 300,
        scale: 1,
      );
      final row = tester.getRect(find.byType(SingleChildScrollView));
      final first = scene(tester, SettingsPreviewScene.home);
      expect(first.left, greaterThanOrEqualTo(row.left));
      expect(first.right, lessThanOrEqualTo(row.right));
      expect(
        scene(tester, SettingsPreviewScene.search).right,
        greaterThan(row.right),
      );
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('Left and Right switch scenes and Left off the first leaves', (
      tester,
    ) async {
      final controller = SettingsPreviewController();
      var left = 0;
      final node = await pumpScenes(
        tester,
        controller,
        width: 622,
        scale: 1,
        onExitStart: () => left++,
      );
      node.requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(controller.scene, SettingsPreviewScene.details);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.pump();
      expect(controller.scene, SettingsPreviewScene.home);
      expect(left, 0);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      expect(left, 1);

      // Focus back on a setting hands the preview back to it.
      controller.showScene(SettingsPreviewScene.player);
      controller.focus(
        const SettingsPreviewEntry(title: 'Card Size', prefKey: 'poster_size'),
      );
      expect(controller.scene, SettingsPreviewScene.home);
      debugDefaultTargetPlatformOverride = null;
      controller.dispose();
    });

    testWidgets('right to left, Right off the first scene leaves', (
      tester,
    ) async {
      final controller = SettingsPreviewController();
      var exits = 0;
      final node = await pumpScenes(
        tester,
        controller,
        width: 622,
        scale: 1,
        onExitStart: () => exits++,
        direction: TextDirection.rtl,
      );
      node.requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.pump();
      expect(controller.scene, SettingsPreviewScene.details);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(controller.scene, SettingsPreviewScene.home);
      expect(exits, 0);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      expect(exits, 1);
      debugDefaultTargetPlatformOverride = null;
      controller.dispose();
    });
  });

  testWidgets('a tried option stands in for the saved value', (tester) async {
    await GetIt.instance<UserPreferences>().set(
      UserPreferences.navbarPosition,
      NavbarPosition.top,
    );
    final controller = SettingsPreviewController();
    late BuildContext context;
    await tester.pumpWidget(
      host(
        controller,
        Builder(
          builder: (c) {
            context = c;
            return const SizedBox();
          },
        ),
      ),
    );

    expect(
      previewValue(context, UserPreferences.navbarPosition),
      NavbarPosition.top,
    );
    controller.tryValue('pref_navbar_position', NavbarPosition.left);
    expect(
      previewValue(context, UserPreferences.navbarPosition),
      NavbarPosition.left,
    );
    controller.clearTry('pref_navbar_position');
    expect(
      previewValue(context, UserPreferences.navbarPosition),
      NavbarPosition.top,
    );
  });

  for (final layout in [
    InterfaceLayout.tv,
    InterfaceLayout.desktop,
    InterfaceLayout.phone,
  ]) {
    testWidgets('every scene lays out on $layout', (tester) async {
      debugDefaultTargetPlatformOverride = layout == InterfaceLayout.desktop
          ? TargetPlatform.linux
          : TargetPlatform.android;
      PlatformDetection.setInterfaceLayout(layout);
      usePreviewScreenOf(layout);
      SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
      final controller = SettingsPreviewController();

      Future<void> pump() async {
        await tester.pumpWidget(
          host(
            controller,
            const SizedBox(
              width: 480,
              height: 640,
              child: Column(
                children: [
                  Expanded(child: SettingsLivePreview()),
                  SettingsPreviewInspector(),
                ],
              ),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 300));
        expect(tester.takeException(), isNull);
      }

      for (final scene in settingsPreviewScenes) {
        controller.showScene(scene);
        await pump();
      }

      for (final position in NavbarPosition.values) {
        controller.tryValue('pref_navbar_position', position);
        controller.tryValue('pref_navbar_always_expanded', true);
        controller.tryValue('navbarColor', 'dark_red');
        controller.tryValue('navbarOpacity', 100);
        controller.showScene(SettingsPreviewScene.home);
        await pump();
      }
      controller.tryValue('pref_navbar_position', NavbarPosition.top);
      for (final style in TopNavbarStyle.values) {
        controller.tryValue('pref_top_navbar_style', style);
        await pump();
        expect(
          find.byType(TablineTabLabel),
          style == TopNavbarStyle.tabline ? findsWidgets : findsNothing,
          reason: '$style',
        );
        expect(
          find.byIcon(Icons.keyboard_arrow_down_rounded),
          style == TopNavbarStyle.atlas ? findsWidgets : findsNothing,
          reason: '$style',
        );
      }
      controller.tryValue('pref_navbar_position', NavbarPosition.left);
      for (final style in SidebarStyle.values) {
        controller.tryValue('pref_sidebar_style', style);
        await pump();
        expect(
          find.byType(ReelNav),
          style == SidebarStyle.reel ? findsOneWidget : findsNothing,
          reason: '$style',
        );
        expect(
          find.byIcon(Icons.apps_rounded),
          style == SidebarStyle.mosaic ? findsOneWidget : findsNothing,
          reason: '$style',
        );
      }
      controller
        ..clearTry('pref_top_navbar_style')
        ..clearTry('pref_sidebar_style')
        ..tryValue('pref_navbar_position', NavbarPosition.values.last);
      for (final size in PosterSize.values) {
        controller.tryValue('poster_size', size);
        await pump();
      }
      controller.focus(
        const SettingsPreviewEntry(
          title: 'Labels',
          prefKey: 'mediaBarShowRatingLabels',
        ),
      );
      controller
        ..tryValue('mediaBarOverlayColor', 'dark_red')
        ..tryValue('mediaBarEnableAdditionalRatings', true)
        ..tryValue('mediaBarEnabledRatings', _allRatingSources)
        ..tryValue('mediaBarShowRatingLabels', true)
        ..tryValue('mediaBarShowRatingBadges', true);
      for (final mode in UserPreferences.mediaBarModeValues) {
        controller.tryValue('mediaBarMode', mode);
        await pump();
      }
      controller.focus(
        const SettingsPreviewEntry(
          title: 'Badges',
          prefKey: 'homeRowsShowRatingBadges',
        ),
      );
      controller
        ..tryValue('homeRowsEnableAdditionalRatings', true)
        ..tryValue('homeRowsEnabledRatings', _allRatingSources)
        ..tryValue('homeRowsShowRatingLabels', true);
      for (final style in HomeRowsStyle.values) {
        controller.tryValue('pref_home_rows_style', style);
        await pump();
      }
      for (final style in DetailScreenStyle.values) {
        controller.tryValue('pref_detail_screen_style', style);
        controller.tryValue('pref_hide_details_media_description', true);
        controller.showScene(SettingsPreviewScene.details);
        await pump();
      }
      // Each of the shared fixture's details trees, as the theme's global one.
      final fixture =
          jsonDecode(
                File(
                  'packages/design/test/fixtures/themes/good/'
                  'fixture_v2_screens.theme.json',
                ).readAsStringSync(),
              )
              as Map<String, dynamic>;
      final trees = fixture['screens']['details'] as Map<String, dynamic>;
      addTearDown(() => ThemeRegistry.setActiveById(ThemeRegistry.moonfinId));
      controller.tryValue('pref_theme_screen_layouts', true);
      for (final tree in ['global', 'tv', 'desktop']) {
        ThemeRegistry.setActiveSpec(
          ThemeSpec.fromJson({
            ...fixture,
            'screens': {
              'details': {'global': trees[tree]},
            },
          }),
        );
        controller.showScene(SettingsPreviewScene.details);
        await pump();
        expect(find.byType(LayoutTreeView), findsOneWidget);
      }
      ThemeRegistry.setActiveById(ThemeRegistry.moonfinId);
      controller.clearTry('pref_theme_screen_layouts');
      controller
        ..tryValue('enableAdditionalRatings', true)
        ..tryValue('enabledRatings', _allRatingSources)
        ..tryValue('pref_detail_show_technical_details', true)
        ..tryValue('pref_detail_expanded_tabs', false)
        ..tryValue(
          'pref_details_backdrop_size',
          UserPreferences.detailsBackdropFit,
        );
      for (final style in DetailScreenStyle.values) {
        controller.tryValue('pref_detail_screen_style', style);
        for (final (limit, amount) in [(-1, 0), (1, 25), (4, 10), (0, 10)]) {
          controller
            ..tryValue('detailButtonsMaxVisible', limit)
            ..tryValue('detailsBackgroundBlurAmount', amount)
            ..tryValue('pref_show_details_backdrop', limit != 1)
            ..showScene(SettingsPreviewScene.details);
          await pump();
        }
      }
      for (final key in [
        'media_segment_actions',
        'pref_media_segment_countdown',
        'next_up_behavior',
        'next_up_timeout',
        'pref_show_next_air_date',
        'replace_skip_outro_with_next_up',
        'trickplay_pause_while_scrubbing',
        'showDescriptionOnPause',
        null,
      ]) {
        controller.focus(SettingsPreviewEntry(title: 'Player', prefKey: key));
        for (final zoom in ZoomMode.values) {
          controller.tryValue('player_zoom_mode', zoom);
          controller.showScene(SettingsPreviewScene.player);
          await pump();
        }
      }
      for (final position in LoadingAnimationPosition.values) {
        controller
          ..focus(
            const SettingsPreviewEntry(
              title: 'Position',
              prefKey: 'loading_animation_position',
            ),
          )
          ..tryValue('loading_animation_position', position);
        await pump();
      }
      for (final mode in TrickplayMode.values) {
        controller
          ..focus(
            const SettingsPreviewEntry(
              title: 'Trick Play',
              prefKey: 'trickplay_mode',
            ),
          )
          ..tryValue('trickplay_mode', mode);
        await pump();
      }
      controller
        ..focus(
          const SettingsPreviewEntry(
            title: 'Component',
            prefKey: 'pref_screensaver_component',
          ),
        )
        ..tryValue('pref_screensaver_enabled', true)
        ..tryValue('pref_home_rows_fullscreen', true);
      for (final backdrop in ScreensaverBackdrop.values) {
        for (final component in ScreensaverComponent.values) {
          controller
            ..tryValue('pref_screensaver_backdrop', backdrop)
            ..tryValue('pref_screensaver_component', component)
            ..tryValue(
              'pref_screensaver_movement',
              component == ScreensaverComponent.clock
                  ? ScreensaverMovement.fast
                  : ScreensaverMovement.staticCorner,
            );
          await pump();
        }
      }
      if (layout == InterfaceLayout.tv) {
        for (final style in KeyboardStyle.values) {
          controller.tryValue('pref_keyboard_style', style);
          controller.showScene(SettingsPreviewScene.search);
          await pump();
        }
      }
      debugDefaultTargetPlatformOverride = null;
    });
  }

  testWidgets('a picker previews the option in focus until it closes', (
    tester,
  ) async {
    await GetIt.instance<UserPreferences>().set(
      UserPreferences.navbarPosition,
      NavbarPosition.top,
    );
    final controller = SettingsPreviewController();
    await tester.pumpWidget(
      host(
        controller,
        EnumPreferenceTile<NavbarPosition>(
          preference: UserPreferences.navbarPosition,
          title: 'Navigation Style',
          labelOf: (value) => value.name,
        ),
      ),
    );

    await tester.tap(find.text('Navigation Style'));
    await tester.pumpAndSettle();
    // The current option takes focus when the picker opens.
    expect(controller.tryingValue('pref_navbar_position'), NavbarPosition.top);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(controller.tryingValue('pref_navbar_position'), NavbarPosition.left);
    expect(controller.tryingIndex('pref_navbar_position'), 1);

    await tester.tap(find.text('left').last);
    await tester.pumpAndSettle();
    expect(controller.isTrying('pref_navbar_position'), isFalse);
    expect(
      GetIt.instance<UserPreferences>().get(UserPreferences.navbarPosition),
      NavbarPosition.left,
    );
  });

  testWidgets('a tried OLED Mode colors the artwork before it\'s saved', (
    tester,
  ) async {
    SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
    final controller = SettingsPreviewController();
    addTearDown(controller.dispose);
    await tester.pumpWidget(host(controller, const SettingsLivePreview()));
    ColorFilter? look() =>
        tester.widget<VibranceScope>(find.byType(VibranceScope)).filter;
    expect(look(), isNull);

    controller.tryValue(UserPreferences.oledMode.key, OledMode.vivid);
    await tester.pump();
    expect(look(), Vibrance.filterFor(OledMode.vivid.tuning));

    controller.clearTry(UserPreferences.oledMode.key);
    await tester.pump();
    expect(look(), isNull);
  });

  testWidgets('the new release settings label a title of the kind picked', (
    tester,
  ) async {
    MediaBarSlideItem titled(String id, String type) => MediaBarSlideItem(
      itemId: id,
      serverId: 'server',
      title: id,
      itemType: type,
    );
    SetupPreviewData.debugOverride = ValueNotifier([
      titled('Show', 'Series'),
      titled('Film', 'Movie'),
    ]);
    final prefs = GetIt.instance<UserPreferences>();
    await prefs.set(UserPreferences.mediaBarNewReleaseBanner, true);
    final controller = SettingsPreviewController()
      ..focus(
        SettingsPreviewEntry(
          title: 'Labels',
          prefKey: UserPreferences.mediaBarNewReleaseKinds.key,
        ),
      );
    addTearDown(controller.dispose);
    MediaBarNewRelease? label() => tester
        .widgetList<MediaBarNewReleaseLine>(find.byType(MediaBarNewReleaseLine))
        .firstOrNull
        ?.release
        .kind;
    Future<void> pick(String kinds) async {
      await prefs.set(UserPreferences.mediaBarNewReleaseKinds, kinds);
      await tester.pumpWidget(host(controller, const SettingsLivePreview()));
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.takeException(), isNull);
    }

    await pick('newSeries,newMovie');
    expect(label(), MediaBarNewRelease.newSeries);
    await pick('newMovie');
    expect(label(), MediaBarNewRelease.newMovie);
    await pick('');
    expect(label(), isNull);
  });

  testWidgets('focusing a tile tells the preview about it', (tester) async {
    final controller = SettingsPreviewController();
    await tester.pumpWidget(
      host(
        controller,
        SwitchPreferenceTile(
          preference: UserPreferences.showShuffleButton,
          title: 'Show Shuffle Button',
          subtitle: 'Shows shuffle in the navbar',
        ),
      ),
    );
    await tester.tap(find.text('Show Shuffle Button'));
    await tester.pump();
    expect(controller.focused?.title, 'Show Shuffle Button');
    expect(controller.focused?.prefKey, 'pref_show_shuffle_button');
    controller.dispose();
  });

  testWidgets('the inspector marks the saved choice while another is tried', (
    tester,
  ) async {
    final controller = SettingsPreviewController();
    controller.focus(
      SettingsPreviewEntry(
        title: 'Card Size',
        prefKey: 'poster_size',
        description: 'How big posters are',
        options: const ['Small', 'Medium', 'Large'],
        currentIndex: () => 1,
      ),
    );
    controller.tryValue('poster_size', PosterSize.large, index: 2);
    await tester.pumpWidget(host(controller, const SettingsPreviewInspector()));

    expect(find.text('Card Size'), findsOneWidget);
    expect(find.text('Large'), findsOneWidget);
    expect(find.text('SAVED'), findsOneWidget);
    expect(find.text('Shows on the Home preview'), findsOneWidget);
    controller.dispose();
  });

  /// The ring around the focused Modern card, the only 3 wide border drawn.
  final focusRing = find.byWidgetPredicate((widget) {
    if (widget is! DecoratedBox) return false;
    final decoration = widget.decoration;
    return decoration is BoxDecoration &&
        decoration.border is Border &&
        (decoration.border! as Border).top.width == 3.0;
  });

  Rect globalRect(RenderBox box) =>
      MatrixUtils.transformRect(box.getTransformTo(null), Offset.zero & box.size);

  /// Every box that clips on the way up from [finder], the stage among them,
  /// holds all of it.
  void expectUnclipped(WidgetTester tester, Finder finder, {String? reason}) {
    final rect = globalRect(tester.renderObject<RenderBox>(finder));
    var clips = 0;
    for (RenderObject? node = tester.renderObject(finder).parent;
        node != null;
        node = node.parent) {
      if (node is! RenderBox ||
          !(node is RenderClipRect ||
              node is RenderClipRRect ||
              node is RenderClipPath ||
              node is RenderAbstractViewport)) {
        continue;
      }
      final clip = globalRect(node);
      clips++;
      expect(
        rect.left >= clip.left - 0.01 &&
            rect.top >= clip.top - 0.01 &&
            rect.right <= clip.right + 0.01 &&
            rect.bottom <= clip.bottom + 0.01,
        isTrue,
        reason: '${reason ?? ''} $rect cut by ${node.runtimeType} $clip',
      );
    }
    expect(clips, greaterThan(0));
  }

  for (final layout in [
    InterfaceLayout.tv,
    InterfaceLayout.desktop,
    InterfaceLayout.phone,
  ]) {
    testWidgets('on $layout the focused card keeps its ring inside the stage', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = layout == InterfaceLayout.desktop
          ? TargetPlatform.linux
          : TargetPlatform.android;
      PlatformDetection.setInterfaceLayout(layout);
      SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
      final controller = SettingsPreviewController()
        ..tryValue('pref_home_rows_style', HomeRowsStyle.v2);
      Future<void> pump() async {
        await tester.pumpWidget(
          host(
            controller,
            const SizedBox(
              width: 960,
              height: 600,
              child: SettingsLivePreview(),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 300));
        expect(tester.takeException(), isNull);
      }

      // The ratings settings draw the rows on their own, Home draws them
      // under each navbar this device has.
      controller.focus(
        const SettingsPreviewEntry(
          title: 'Badges',
          prefKey: 'homeRowsShowRatingBadges',
        ),
      );
      await pump();
      expect(focusRing, findsOneWidget);
      expectUnclipped(tester, focusRing, reason: 'ratings');

      controller.focus(
        const SettingsPreviewEntry(
          title: 'Row Type',
          prefKey: 'pref_home_rows_style',
        ),
      );
      for (final position in [
        NavbarPosition.top,
        NavbarPosition.left,
        if (layout == InterfaceLayout.phone) NavbarPosition.bottom,
      ]) {
        controller.tryValue('pref_navbar_position', position);
        await pump();
        expect(focusRing, findsOneWidget, reason: '$position');
        expectUnclipped(tester, focusRing, reason: '$position');
      }
      debugDefaultTargetPlatformOverride = null;
    });
  }

  group('on desktop', () {
    late AppLocalizations l10n;

    setUp(() {
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
      SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
      l10n = lookupAppLocalizations(const Locale('en'));
    });

    Future<void> pumpPreview(
      WidgetTester tester,
      SettingsPreviewController controller,
    ) async {
      await tester.pumpWidget(
        host(
          controller,
          const SizedBox(width: 960, height: 600, child: SettingsLivePreview()),
        ),
      );
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.takeException(), isNull);
    }

    testWidgets('a tried navbar color draws on the navbar', (tester) async {
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(title: 'Color', prefKey: 'navbarColor'),
        )
        ..tryValue('pref_navbar_position', NavbarPosition.top)
        ..tryValue('navbarColor', 'dark_red')
        ..tryValue('navbarOpacity', 80);
      await pumpPreview(tester, controller);

      final tried = OverlayColorPalette.resolveColor(
        'dark_red',
      ).withValues(alpha: 0.8);
      bool paints(Widget widget) =>
          widget is Container &&
          (widget.decoration as BoxDecoration?)?.color == tried;
      expect(find.byWidgetPredicate(paints), findsOneWidget);

      controller.clearTry('navbarColor');
      await pumpPreview(tester, controller);
      expect(find.byWidgetPredicate(paints), findsNothing);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('a tried focus color rings the focused card', (tester) async {
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(title: 'Focus', prefKey: 'focus_color'),
        )
        ..tryValue('pref_home_rows_style', HomeRowsStyle.v2)
        ..tryValue('focus_color', AppTheme.purple);
      await pumpPreview(tester, controller);
      expect(controller.scene, SettingsPreviewScene.home);

      bool rings(Widget widget) {
        final decoration = widget is DecoratedBox ? widget.decoration : null;
        return decoration is BoxDecoration &&
            decoration.border?.top.color == Color(AppTheme.purple.colorValue);
      }

      expect(find.byWidgetPredicate(rings), findsOneWidget);

      // Classic rows hold their first card in focus for Focus Color too.
      controller.tryValue('pref_home_rows_style', HomeRowsStyle.v1);
      await pumpPreview(tester, controller);
      expect(find.byWidgetPredicate(rings), findsOneWidget);

      controller.clearTry('focus_color');
      await pumpPreview(tester, controller);
      expect(find.byWidgetPredicate(rings), findsNothing);

      controller.focus(
        const SettingsPreviewEntry(
          title: 'Clock',
          prefKey: 'pref_clock_behavior',
        ),
      );
      controller.tryValue('focus_color', AppTheme.purple);
      await pumpPreview(tester, controller);
      expect(find.byWidgetPredicate(rings), findsNothing);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('Peek Home Rows lifts the first row over the bar', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Peek Home Rows',
            prefKey: 'mediaBarRowPeek',
          ),
        )
        ..tryValue('mediaBarMode', UserPreferences.mediaBarModeMoonfin)
        ..tryValue('mediaBarRowPeek', false);
      await pumpPreview(tester, controller);
      expect(controller.scene, SettingsPreviewScene.home);
      expect(find.text(l10n.continueWatching), findsNothing);

      controller.tryValue('mediaBarRowPeek', true);
      await pumpPreview(tester, controller);
      expect(find.text(l10n.continueWatching), findsOneWidget);

      // Banner keeps its own row under the card and has no room for a
      // peeking one, as on Home.
      controller.tryValue('mediaBarMode', UserPreferences.mediaBarModeBanner);
      await pumpPreview(tester, controller);
      final banner = tester.widgetList(find.text(l10n.continueWatching)).length;
      controller.tryValue('mediaBarRowPeek', false);
      await pumpPreview(tester, controller);
      expect(
        tester.widgetList(find.text(l10n.continueWatching)).length,
        banner,
      );
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('Info Overlay puts the band over Classic rows on desktop', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
      await GetIt.instance<UserPreferences>().set(
        UserPreferences.homeRowsStyle,
        HomeRowsStyle.v1,
      );
      // The band draws its title much bigger than the cards do.
      final band = find.byWidgetPredicate(
        (widget) =>
            widget is Text &&
            widget.data == _fakeItems().first.title &&
            widget.style!.fontSize! > 20,
      );
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Clock',
            prefKey: 'pref_clock_behavior',
          ),
        )
        ..tryValue('pref_home_row_info_overlay', false);
      await pumpPreview(tester, controller);
      expect(band, findsNothing);

      controller.tryValue('pref_home_row_info_overlay', true);
      await pumpPreview(tester, controller);
      expect(band, findsOneWidget);
      debugDefaultTargetPlatformOverride = null;
    });

    test('the Home row and card settings show on Home', () {
      for (final key in [
        UserPreferences.homeSectionsJson.key,
        homeRowsPreviewKey(_row(HomeSectionType.resume), 'imageType'),
        homeRowsPreviewKey(null, 'type'),
        UserPreferences.favoritesRowSortBy.key,
        UserPreferences.studiosRowSortOrder.key,
        UserPreferences.hideHomeWatchProgress.key,
        UserPreferences.watchedIndicatorBehavior.key,
        UserPreferences.classicHomeRowsPadding.key,
        UserPreferences.mediaBarRowPeek.key,
      ]) {
        expect(
          SettingsPreviewController.sceneForKey(key),
          SettingsPreviewScene.home,
          reason: key,
        );
      }
    });

    testWidgets('each surface draws its own rating settings', (tester) async {
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Labels',
            prefKey: 'mediaBarShowRatingLabels',
          ),
        )
        ..tryValue('mediaBarMode', UserPreferences.mediaBarModeMoonfin)
        ..tryValue('mediaBarEnableAdditionalRatings', true)
        ..tryValue('mediaBarEnabledRatings', 'letterboxd,imdb')
        ..tryValue('mediaBarShowRatingLabels', true);
      await pumpPreview(tester, controller);

      expect(find.byType(RatingsRow), findsOneWidget);
      expect(find.text('3.9/5'), findsOneWidget);
      expect(find.text('87%'), findsNothing);
      // The media bar never shows the viewer's own rating.
      expect(find.text('9'), findsNothing);
      expect(
        tester.getTopLeft(find.text(l10n.letterboxd)).dx,
        lessThan(tester.getTopLeft(find.text(l10n.imdb)).dx),
      );

      controller.tryValue('mediaBarShowRatingLabels', false);
      await pumpPreview(tester, controller);
      expect(find.text(l10n.letterboxd), findsNothing);

      // With the extra ratings off only the server's own ones are left, and
      // of those only the checked ones.
      controller
        ..clearTry('mediaBarEnableAdditionalRatings')
        ..tryValue('mediaBarEnabledRatings', 'letterboxd,tomatoes');
      await pumpPreview(tester, controller);
      expect(find.text('87%'), findsOneWidget);
      expect(find.text('3.9/5'), findsNothing);

      controller.tryValue('mediaBarEnabledRatings', 'letterboxd,imdb');
      await pumpPreview(tester, controller);
      expect(find.text('87%'), findsNothing);

      controller
        ..focus(
          const SettingsPreviewEntry(
            title: 'Badges',
            prefKey: 'homeRowsShowRatingBadges',
          ),
        )
        ..tryValue('pref_home_rows_style', HomeRowsStyle.v2);
      await pumpPreview(tester, controller);
      expect(find.byType(RatingsRow), findsOneWidget);
      expect(find.text('9'), findsOneWidget);

      controller
        ..focus(
          const SettingsPreviewEntry(
            title: 'Sources',
            prefKey: 'enabledRatings',
          ),
        )
        ..tryValue('pref_detail_screen_style', DetailScreenStyle.modern);
      await pumpPreview(tester, controller);
      expect(controller.scene, SettingsPreviewScene.details);
      expect(find.byType(RatingsRow), findsOneWidget);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets("the theme's details tree draws while its switch is on", (
      tester,
    ) async {
      ThemeRegistry.setActiveSpec(
        ThemeSpec.fromJson({
          ...ThemeRegistry.resolveById(ThemeRegistry.moonfinId).toStoredJson(),
          'id': 'tree_preview',
          'screens': {
            'details': {
              'global': {
                'type': 'column',
                'children': ['actions', 'cast'],
              },
            },
          },
        }),
      );
      addTearDown(() => ThemeRegistry.setActiveById(ThemeRegistry.moonfinId));
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Layout',
            prefKey: 'pref_theme_screen_layouts',
          ),
        )
        ..tryValue('pref_detail_screen_style', DetailScreenStyle.classic)
        ..tryValue('pref_theme_screen_layouts', true);
      await pumpPreview(tester, controller);
      expect(find.byType(LayoutTreeView), findsOneWidget);
      expect(find.text(l10n.castAndCrew), findsOneWidget);

      controller.tryValue('pref_theme_screen_layouts', false);
      await pumpPreview(tester, controller);
      expect(find.byType(LayoutTreeView), findsNothing);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('the details buttons follow their order, switches and count', (
      tester,
    ) async {
      final prefs = GetIt.instance<UserPreferences>();
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Buttons',
            prefKey: 'detailButtonsMaxVisible',
          ),
        )
        ..tryValue('pref_detail_screen_style', DetailScreenStyle.classic)
        ..tryValue('detailButtonsMaxVisible', 0);
      await pumpPreview(tester, controller);
      expect(find.text(l10n.audio), findsOneWidget);
      expect(find.text(l10n.addToPlaylist), findsNothing);
      expect(find.text(l10n.more), findsOneWidget);

      controller.tryValue('detailButtonsMaxVisible', -1);
      await pumpPreview(tester, controller);
      expect(find.text(l10n.addToPlaylist), findsOneWidget);
      expect(find.text(l10n.more), findsNothing);

      controller.tryValue('detailButtonsMaxVisible', 1);
      await pumpPreview(tester, controller);
      expect(find.text(l10n.play), findsOneWidget);
      expect(find.text(l10n.audio), findsNothing);
      expect(find.text(l10n.more), findsOneWidget);

      await prefs.set(detailButtonLayout.orderPreference, 'favorite,audio');
      await prefs.set(detailButtonLayout.hiddenPreference, 'subtitles');
      controller.tryValue('detailButtonsMaxVisible', -1);
      await pumpPreview(tester, controller);
      expect(find.text(l10n.subtitles), findsNothing);
      expect(
        tester.getTopLeft(find.text(l10n.favorite)).dx,
        lessThan(tester.getTopLeft(find.text(l10n.audio)).dx),
      );

      // A value being tried wins over the saved one.
      controller.tryValue(detailButtonLayout.hiddenPreference.key, '');
      await pumpPreview(tester, controller);
      expect(find.text(l10n.subtitles), findsOneWidget);

      // Stage fits Play and three more whatever the number says.
      controller.tryValue('pref_detail_screen_style', DetailScreenStyle.stage);
      await pumpPreview(tester, controller);
      expect(find.byIcon(Icons.more_horiz_rounded), findsOneWidget);
      debugDefaultTargetPlatformOverride = null;
    });

    Finder asset(String name) => find.byWidgetPredicate(
      (widget) =>
          widget is Image &&
          widget.image is AssetImage &&
          (widget.image as AssetImage).assetName == name,
    );

    testWidgets('the navbar draws every button its switches turn on', (
      tester,
    ) async {
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Genres',
            prefKey: 'pref_show_genres_button',
          ),
        )
        ..tryValue('pref_navbar_position', NavbarPosition.top);
      await pumpPreview(tester, controller);
      expect(asset('assets/icons/genres.png'), findsOneWidget);
      expect(asset('assets/icons/clapperboard.png'), findsOneWidget);
      expect(find.byIcon(Icons.live_tv_rounded), findsNothing);
      expect(find.byIcon(Icons.groups_rounded), findsNothing);

      // Live TV waits for a Live TV library, as the real button does.
      controller.tryValue('pref_show_live_tv_button', true);
      await pumpPreview(tester, controller);
      expect(find.byIcon(Icons.live_tv_rounded), findsNothing);

      SetupPreviewData.libraries.value = [
        for (final (name, type) in [('Films', 'movies'), ('TV', 'livetv')])
          AggregatedLibrary(
            id: name,
            name: name,
            collectionType: type,
            serverId: 'server',
          ),
      ];
      controller
        ..tryValue('pref_show_genres_button', false)
        ..tryValue('pref_syncplay_enabled', true)
        ..tryValue('pref_show_syncplay_button', true)
        ..tryValue('pref_show_libraries_individually', true);
      await pumpPreview(tester, controller);
      expect(asset('assets/icons/genres.png'), findsNothing);
      expect(asset('assets/icons/clapperboard.png'), findsNothing);

      // Laid out in the real navbar's order.
      final order = [
        Icons.home_rounded,
        Icons.search_rounded,
        Symbols.featured_seasonal_and_gifts_rounded,
        Icons.favorite_rounded,
        Icons.live_tv_rounded,
        Icons.groups_rounded,
        Icons.movie_rounded,
        Icons.settings_rounded,
      ].map((icon) => tester.getCenter(find.byIcon(icon)).dx).toList();
      for (var i = 1; i < order.length; i++) {
        expect(order[i], greaterThan(order[i - 1]));
      }

      // Messages shows with its switch though the server has none right now.
      // Friends still needs the server's friends feature, and Downloads
      // something saved, as on the real bar.
      controller
        ..tryValue('pref_show_downloads_button', true)
        ..tryValue('pref_show_server_messages_button', true)
        ..tryValue('pref_show_friends_button', true)
        ..tryValue('pref_show_libraries_in_toolbar', false);
      await pumpPreview(tester, controller);
      expect(find.byIcon(Icons.info_outline_rounded), findsOneWidget);
      expect(find.byIcon(Icons.people_alt_rounded), findsNothing);
      expect(find.byIcon(Icons.download_for_offline), findsNothing);
      expect(find.byIcon(Icons.movie_rounded), findsNothing);

      final saved = _Saved();
      when(() => saved.hasSavedMedia).thenReturn(true);
      GetIt.instance.registerSingleton<SavedMediaPresence>(saved);
      controller.tryValue('pref_show_downloads_button', true);
      await pumpPreview(tester, controller);
      expect(find.byIcon(Icons.download_for_offline), findsOneWidget);

      controller
        ..tryValue('pref_show_downloads_button', false)
        ..tryValue('pref_show_server_messages_button', false);
      await pumpPreview(tester, controller);
      expect(find.byIcon(Icons.download_for_offline), findsNothing);
      expect(find.byIcon(Icons.info_outline_rounded), findsNothing);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('Expanded Rows leaves nothing peeking below the first row', (
      tester,
    ) async {
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Expanded Rows',
            prefKey: 'pref_home_rows_fullscreen',
          ),
        );
      await pumpPreview(tester, controller);
      expect(find.text(l10n.continueWatching), findsOneWidget);
      expect(find.text(l10n.recentlyAdded), findsOneWidget);

      controller.tryValue('pref_home_rows_fullscreen', true);
      await pumpPreview(tester, controller);
      expect(find.text(l10n.continueWatching), findsOneWidget);
      expect(find.text(l10n.recentlyAdded), findsNothing);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('Modern rows hold the first card in focus and Classic don\'t', (
      tester,
    ) async {
      await GetIt.instance<UserPreferences>().set(
        UserPreferences.homeRowsStyle,
        HomeRowsStyle.v1,
      );
      await GetIt.instance<UserPreferences>().set(
        UserPreferences.homeRowInfoOverlay,
        false,
      );
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Row Type',
            prefKey: 'pref_home_rows_style',
          ),
        );
      await pumpPreview(tester, controller);
      expect(focusRing, findsNothing);

      // Modern tried in the picker grows the first card with its details.
      controller.tryValue('pref_home_rows_style', HomeRowsStyle.v2);
      for (final position in [NavbarPosition.top, NavbarPosition.left]) {
        controller.tryValue('pref_navbar_position', position);
        await pumpPreview(tester, controller);
        expect(focusRing, findsOneWidget, reason: '$position');
        expect(find.byType(RatingsRow), findsOneWidget, reason: '$position');
        expect(
          find.text(_fakeItems().first.overview!),
          findsOneWidget,
          reason: '$position',
        );
      }

      // Canceling the picker goes back to the saved Classic rows.
      controller.clearTry('pref_home_rows_style');
      await pumpPreview(tester, controller);
      expect(focusRing, findsNothing);
      expect(find.byType(RatingsRow), findsNothing);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('Hide Media Description hides the focused card\'s description', (
      tester,
    ) async {
      final prefs = GetIt.instance<UserPreferences>();
      await prefs.setHomeRows(_modernRows);
      expect(
        SettingsPreviewController.sceneForKey(
          UserPreferences.hideHomeMediaDescription.key,
        ),
        SettingsPreviewScene.home,
      );
      final controller = SettingsPreviewController()
        ..showScene(SettingsPreviewScene.details)
        ..focus(
          const SettingsPreviewEntry(
            title: 'Hide Media Description',
            prefKey: 'pref_hide_home_media_description',
          ),
        );
      final overview = find.text(_fakeItems().first.overview!);
      await pumpPreview(tester, controller);
      expect(controller.scene, SettingsPreviewScene.home);
      expect(focusRing, findsOneWidget);
      expect(overview, findsOneWidget);

      // A switch saves at once, and the preview follows the saved value.
      await prefs.set(UserPreferences.hideHomeMediaDescription, true);
      await pumpPreview(tester, controller);
      expect(overview, findsNothing);
      expect(find.byType(RatingsRow), findsOneWidget);

      await prefs.set(UserPreferences.hideHomeMediaDescription, false);
      await pumpPreview(tester, controller);
      expect(overview, findsOneWidget);

      // A value being tried stands in the same way.
      controller.tryValue('pref_hide_home_media_description', true);
      await pumpPreview(tester, controller);
      expect(overview, findsNothing);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('the navbar shows the user\'s own avatar', (tester) async {
      final users = _Users();
      when(() => users.currentUser).thenReturn(
        PrivateUser(
          id: 'user',
          name: 'moonfin',
          serverId: 'server',
          accessToken: 'token',
          lastUsed: DateTime(2026),
        ),
      );
      GetIt.instance.registerSingleton<UserRepository>(users);
      final controller = SettingsPreviewController()
        ..tryValue('pref_navbar_position', NavbarPosition.top);

      await pumpPreview(tester, controller);
      expect(tester.widget<UserAvatarImage>(find.byType(UserAvatarImage)).url,
          isNull);
      // With no picture to show, the letter stands in.
      expect(find.text('M'), findsOneWidget);

      final client = _Client();
      final images = _Images();
      when(() => client.imageApi).thenReturn(images);
      when(
        () => images.getUserImageUrl('user'),
      ).thenReturn('http://server/Users/user/Images/Primary');
      GetIt.instance.registerSingleton<MediaServerClient>(client);
      controller.showScene(SettingsPreviewScene.home);
      await pumpPreview(tester, controller);
      expect(
        tester.widget<UserAvatarImage>(find.byType(UserAvatarImage)).url,
        'http://server/Users/user/Images/Primary',
      );
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('the loading animation settings show the player starting up', (
      tester,
    ) async {
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Image',
            prefKey: 'loading_animation_image',
          ),
        )
        ..tryValue('loading_animation_image', LoadingAnimationImage.spinner)
        ..tryValue('loading_animation_size', LoadingAnimationSize.large);
      await pumpPreview(tester, controller);
      expect(controller.scene, SettingsPreviewScene.player);
      expect(find.byType(StockSpinnerAnimation), findsOneWidget);
      final overlay = tester.widget<PlayerLoadingOverlay>(
        find.byType(PlayerLoadingOverlay),
      );
      expect(overlay.customSize, LoadingAnimationSize.large);
      expect(find.text('LOADING STREAM...'), findsOneWidget);

      controller.tryValue('show_loading_animation_text', false);
      await pumpPreview(tester, controller);
      expect(find.text('LOADING STREAM...'), findsNothing);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('the trickplay settings show the player mid-seek', (
      tester,
    ) async {
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(title: 'Scale', prefKey: 'trickplay_mode'),
        )
        ..tryValue('trickplay_mode', TrickplayMode.single)
        ..tryValue('trickplay_preview_scale_percent', 20)
        ..tryValue('trickplay_vertical_position_percent', 0);
      await pumpPreview(tester, controller);
      expect(find.byType(Trickplay), findsOneWidget);
      final small = tester.getRect(find.byType(Trickplay));
      // It sits above the seek bar, which runs level with its time.
      expect(small.bottom, lessThan(tester.getCenter(find.text('2:31')).dy));

      controller.tryValue('trickplay_preview_scale_percent', 50);
      await pumpPreview(tester, controller);
      expect(
        tester.getSize(find.byType(Trickplay)).width,
        greaterThan(small.width),
      );

      controller.tryValue('trickplay_mode', TrickplayMode.disabled);
      await pumpPreview(tester, controller);
      expect(find.byType(Trickplay), findsNothing);

      controller.tryValue('trickplay_mode', TrickplayMode.full);
      await pumpPreview(tester, controller);
      expect(tester.widget<Trickplay>(find.byType(Trickplay)).fillFrame, true);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('the theme preview plays its sample title as itself', (
      tester,
    ) async {
      SetupPreviewData.debugOverride = ValueNotifier(
        _fakeItems(backdrops: true),
      );
      final controller = SettingsPreviewController()
        ..tryValue('trickplay_mode', TrickplayMode.single);
      final stills = find.descendant(
        of: find.byType(Trickplay),
        matching: find.byType(BoundedNetworkImage),
      );
      for (final asItem in [false, true]) {
        await tester.pumpWidget(
          host(
            controller,
            SizedBox(
              width: 960,
              height: 600,
              child: SettingsPlayerPreview(
                focusedKey: 'trickplay_mode',
                asItem: asItem,
              ),
            ),
          ),
        );
        await tester.pump(const Duration(milliseconds: 300));
        expect(tester.takeException(), isNull);
        expect(find.textContaining('S1:E3'), asItem ? findsNothing : findsOne);
        expect(find.text('Sample Title 0'), findsOne);
        expect(stills, asItem ? findsWidgets : findsNothing);
      }
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('the skip button draws the countdown being tried', (
      tester,
    ) async {
      final key = UserPreferences.mediaSegmentCountdown.key;
      final controller = SettingsPreviewController()
        ..focus(SettingsPreviewEntry(title: 'Countdown', prefKey: key))
        // The countdown still shows on an intro that skips itself.
        ..tryValue('media_segment_actions', 'intro:skip,outro:askToSkip')
        ..tryValue(key, MediaSegmentCountdown.both);
      await pumpPreview(tester, controller);
      expect(controller.scene, SettingsPreviewScene.player);
      final skip = find.byType(SkipSegmentOverlay);
      final ring = find.descendant(
        of: skip,
        matching: find.byType(CircularProgressIndicator),
      );
      expect(
        tester.widget<SkipSegmentOverlay>(skip).segment.type,
        MediaSegmentType.intro,
      );
      // 0:42 into an intro that ends at 1:30, with the seconds in the ring.
      expect(
        find.descendant(of: skip, matching: find.text('48')),
        findsOneWidget,
      );

      controller.tryValue(key, MediaSegmentCountdown.timer);
      await pumpPreview(tester, controller);
      expect(find.text(l10n.endsIn(':48')), findsOneWidget);
      expect(ring, findsNothing);

      controller.tryValue(key, MediaSegmentCountdown.progressBar);
      await pumpPreview(tester, controller);
      expect(find.text(l10n.endsIn(':48')), findsNothing);
      expect(ring, findsOneWidget);

      controller.tryValue(key, MediaSegmentCountdown.none);
      await pumpPreview(tester, controller);
      expect(ring, findsNothing);
      expect(find.text(l10n.endsIn(':48')), findsNothing);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('Next Up Timeout shows the card counting down from it', (
      tester,
    ) async {
      final key = UserPreferences.nextUpTimeout.key;
      final controller = SettingsPreviewController()
        ..focus(SettingsPreviewEntry(title: 'Timeout', prefKey: key))
        ..tryValue('pref_media_segment_countdown', MediaSegmentCountdown.timer)
        ..tryValue(key, 15000);
      await pumpPreview(tester, controller);
      final card = tester.widget<NextUpOverlay>(find.byType(NextUpOverlay));
      expect(card.nextItem, isNotNull);
      expect(card.countsDown, isFalse);
      expect(find.text(l10n.endsIn(':15')), findsOneWidget);
      // The player hides its controls when the card comes up.
      expect(find.byIcon(Icons.pause_rounded), findsNothing);
      // It holds where it starts instead of running out.
      await tester.pump(const Duration(seconds: 5));
      expect(find.text(l10n.endsIn(':15')), findsOneWidget);

      controller.tryValue(key, 0);
      await pumpPreview(tester, controller);
      expect(find.byType(NextUpOverlay), findsOneWidget);
      expect(find.textContaining(l10n.endsIn('')), findsNothing);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets(
      'Show Next Air Date draws the air date card, and none when off',
      (tester) async {
        final key = UserPreferences.showNextAirDate.key;
        final controller = SettingsPreviewController()
          ..focus(SettingsPreviewEntry(title: 'Air Date', prefKey: key))
          ..tryValue(key, true);
        await pumpPreview(tester, controller);
        final card = tester.widget<NextUpOverlay>(find.byType(NextUpOverlay));
        expect(card.airDate, isNotNull);
        expect(card.nextItem, isNull);
        expect(find.byIcon(Icons.pause_rounded), findsNothing);

        controller.tryValue(key, false);
        await pumpPreview(tester, controller);
        expect(find.byType(NextUpOverlay), findsNothing);
        expect(find.byIcon(Icons.pause_rounded), findsOneWidget);

        controller
          ..tryValue(key, true)
          ..tryValue('next_up_behavior', NextUpBehavior.disabled);
        await pumpPreview(tester, controller);
        expect(find.byType(NextUpOverlay), findsNothing);
        debugDefaultTargetPlatformOverride = null;
      },
    );

    testWidgets(
      'Replace Skip Outro puts the Up Next card in the button\'s place',
      (tester) async {
        final key = UserPreferences.replaceSkipOutroWithNextUp.key;
        final controller = SettingsPreviewController()
          ..focus(SettingsPreviewEntry(title: 'Replace', prefKey: key))
          ..tryValue(key, false);
        await pumpPreview(tester, controller);
        final skip = find.byType(SkipSegmentOverlay);
        expect(
          tester.widget<SkipSegmentOverlay>(skip).segment.type,
          MediaSegmentType.outro,
        );
        expect(find.byType(NextUpOverlay), findsNothing);

        controller.tryValue(key, true);
        await pumpPreview(tester, controller);
        expect(skip, findsNothing);
        expect(find.byType(NextUpOverlay), findsOneWidget);

        // With Next Up off there's no card to put there.
        controller.tryValue('next_up_behavior', NextUpBehavior.disabled);
        await pumpPreview(tester, controller);
        expect(skip, findsOneWidget);
        expect(find.byType(NextUpOverlay), findsNothing);
        debugDefaultTargetPlatformOverride = null;
      },
    );

    testWidgets('Pause While Scrubbing shows whether a scrub pauses', (
      tester,
    ) async {
      final key = UserPreferences.trickPlayPauseWhileScrubbing.key;
      final controller = SettingsPreviewController()
        ..focus(SettingsPreviewEntry(title: 'Pause', prefKey: key))
        ..tryValue('trickplay_mode', TrickplayMode.single)
        ..tryValue(key, true);
      await pumpPreview(tester, controller);
      expect(find.byType(Trickplay), findsOneWidget);
      expect(find.byIcon(Icons.play_arrow_rounded), findsOneWidget);
      expect(find.byIcon(Icons.pause_rounded), findsNothing);

      controller.tryValue(key, false);
      await pumpPreview(tester, controller);
      expect(find.byIcon(Icons.pause_rounded), findsOneWidget);

      // Without trickplay the player never pauses a scrub.
      controller
        ..tryValue(key, true)
        ..tryValue('trickplay_mode', TrickplayMode.disabled);
      await pumpPreview(tester, controller);
      expect(find.byIcon(Icons.pause_rounded), findsOneWidget);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('the screensaver settings show it over Home', (tester) async {
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Backdrop',
            prefKey: 'pref_screensaver_backdrop',
          ),
        )
        ..tryValue('pref_screensaver_enabled', true)
        ..tryValue('pref_screensaver_backdrop', ScreensaverBackdrop.aurora);
      await pumpPreview(tester, controller);
      expect(controller.scene, SettingsPreviewScene.home);
      expect(find.byType(SettingsScreensaverPreview), findsOneWidget);
      expect(find.byType(AnimatedGradientBackdrop), findsOneWidget);

      // With the screensaver off nothing comes on over Home.
      controller.tryValue('pref_screensaver_enabled', false);
      await pumpPreview(tester, controller);
      expect(find.byType(SettingsScreensaverPreview), findsNothing);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('a saved switch or slider redraws the preview at once', (
      tester,
    ) async {
      final prefs = GetIt.instance<UserPreferences>();
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Show Text',
            prefKey: 'show_loading_animation_text',
          ),
        );
      addTearDown(controller.dispose);
      await pumpPreview(tester, controller);
      expect(find.text('LOADING STREAM...'), findsOneWidget);

      // Saved the way a switch saves it, with nothing tried and focus left
      // where it was.
      await prefs.set(UserPreferences.showLoadingAnimationText, false);
      await tester.pump();
      expect(find.text('LOADING STREAM...'), findsNothing);

      await prefs.set(UserPreferences.screensaverEnabled, true);
      controller.focus(
        const SettingsPreviewEntry(
          title: 'Dimming',
          prefKey: 'pref_screensaver_dimming',
        ),
      );
      await pumpPreview(tester, controller);
      final dimmed = find.byWidgetPredicate(
        (widget) =>
            widget is ColoredBox &&
            widget.color == Colors.black.withValues(alpha: 0.5),
      );
      expect(dimmed, findsNothing);

      await prefs.set(UserPreferences.screensaverDimming, 50);
      await tester.pump();
      expect(dimmed, findsOneWidget);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('Home draws its backdrop in the style tried or saved', (
      tester,
    ) async {
      for (final key in [
        UserPreferences.homeBackdropEnabled.key,
        UserPreferences.homeBackdropStyle.key,
      ]) {
        expect(
          SettingsPreviewController.sceneForKey(key),
          SettingsPreviewScene.home,
        );
      }
      final prefs = GetIt.instance<UserPreferences>();
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Home Screen Backdrop',
            prefKey: 'pref_home_backdrop_style',
          ),
        );
      addTearDown(controller.dispose);
      await pumpPreview(tester, controller);
      String? drawn() {
        final backdrop = find.byType(HomeBackdrop);
        return backdrop.evaluate().isEmpty
            ? null
            : tester.widget<HomeBackdrop>(backdrop).style;
      }

      expect(drawn(), UserPreferences.homeBackdropFullScreen);
      for (final style in [
        UserPreferences.homeBackdropCorner,
        UserPreferences.homeBackdropTop,
      ]) {
        controller.tryValue('pref_home_backdrop_style', style);
        await tester.pump();
        expect(drawn(), style);
      }
      controller.tryValue(
        'pref_home_backdrop_style',
        UserPreferences.homeBackdropOff,
      );
      await tester.pump();
      expect(drawn(), isNull);

      // Saving Off turns the switch off too, and a style tried from there
      // still shows before it's saved.
      controller.clearTry('pref_home_backdrop_style');
      await prefs.set(
        UserPreferences.homeBackdropStyle,
        UserPreferences.homeBackdropOff,
      );
      await prefs.set(UserPreferences.homeBackdropEnabled, false);
      await tester.pump();
      expect(drawn(), isNull);
      controller.tryValue(
        'pref_home_backdrop_style',
        UserPreferences.homeBackdropCorner,
      );
      await tester.pump();
      expect(drawn(), UserPreferences.homeBackdropCorner);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('the details backdrop switch takes the picture away in every '
        'style', (tester) async {
      final prefs = GetIt.instance<UserPreferences>();
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Details Screen Backdrop',
            prefKey: 'pref_show_details_backdrop',
          ),
        );
      addTearDown(controller.dispose);
      SetupPreviewData.debugOverride = ValueNotifier(
        _fakeItems(backdrops: true),
      );
      final pictures = find.byWidgetPredicate(
        (widget) =>
            widget is BoundedNetworkImage &&
            widget.imageUrl.startsWith('http://server/backdrop'),
      );
      for (final style in DetailScreenStyle.values) {
        controller.tryValue('pref_detail_screen_style', style);
        await prefs.set(UserPreferences.detailsBackdropEnabled, true);
        await pumpPreview(tester, controller);
        final shown = pictures.evaluate().length;

        await prefs.set(UserPreferences.detailsBackdropEnabled, false);
        await tester.pump();
        expect(pictures.evaluate().length, lessThan(shown), reason: style.name);
      }
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('the sidebar stays a rail whatever Always Expand says', (
      tester,
    ) async {
      final controller = SettingsPreviewController()
        ..tryValue('pref_navbar_position', NavbarPosition.left)
        ..tryValue('pref_navbar_always_expanded', true);
      await pumpPreview(tester, controller);
      expect(
        find.byIcon(Symbols.featured_seasonal_and_gifts_rounded),
        findsOneWidget,
      );
      expect(find.text(l10n.shufflePickSurprise), findsNothing);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('expanded labels and the user\'s libraries stay in the bar', (
      tester,
    ) async {
      SetupPreviewData.libraries.value = [
        for (final (name, type) in [
          ('Films', 'movies'),
          ('Series', 'tvshows'),
          ('Tunes', 'music'),
          ('Reading', 'books'),
          ('Home Videos', 'homevideos'),
          ('Playlists', 'playlists'),
        ])
          AggregatedLibrary(
            id: name,
            name: name,
            collectionType: type,
            serverId: 'server',
          ),
      ];
      final controller = SettingsPreviewController()
        ..tryValue('pref_navbar_position', NavbarPosition.top)
        ..tryValue('pref_clock_behavior', ClockBehavior.always)
        ..tryValue('pref_show_libraries_individually', true)
        ..tryValue('pref_navbar_always_expanded', true);
      await pumpPreview(tester, controller);

      // Every library, not one stand-in per kind of title.
      expect(find.text('Films'), findsOneWidget);
      expect(find.text('Tunes'), findsOneWidget);
      expect(find.byIcon(Icons.music_note_rounded), findsOneWidget);
      expect(find.text(l10n.movies), findsNothing);

      // Too many to fit, so the pill keeps clear of the avatar and the clock
      // and clips the rest, as the real bar scrolls them.
      final pill = tester.getRect(
        find
            .ancestor(
              of: find.byIcon(Icons.home_rounded),
              matching: find.byType(SingleChildScrollView),
            )
            .first,
      );
      final clock = find.byWidgetPredicate(
        (widget) =>
            widget is Text &&
            RegExp(r'^\d{1,2}:\d{2}').hasMatch(widget.data ?? ''),
      );
      final avatar = tester.getRect(find.byType(UserAvatarImage));
      expect(pill.left, greaterThan(avatar.right));
      // The same room on both sides, as the real bar keeps it, so the pill
      // stays centered.
      expect(
        pill.left - avatar.left,
        closeTo(tester.getRect(clock).right - pill.right, 0.5),
      );
      expect(
        tester.getRect(find.text('Playlists')).right,
        greaterThan(pill.right),
      );
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('following the scrub moves the thumbnail off center', (
      tester,
    ) async {
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Follow',
            prefKey: 'trickplay_follow_scrub_position',
          ),
        )
        ..tryValue('trickplay_mode', TrickplayMode.single)
        ..tryValue('trickplay_follow_scrub_position', true);
      await pumpPreview(tester, controller);
      final following = tester.getCenter(find.byType(Trickplay)).dx;

      controller.tryValue('trickplay_follow_scrub_position', false);
      await pumpPreview(tester, controller);
      expect(following, lessThan(tester.getCenter(find.byType(Trickplay)).dx));
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('the details metadata line follows its settings', (
      tester,
    ) async {
      final prefs = GetIt.instance<UserPreferences>();
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Technical',
            prefKey: 'pref_detail_show_technical_details',
          ),
        )
        ..tryValue('pref_detail_screen_style', DetailScreenStyle.modern)
        ..tryValue('pref_detail_show_technical_details', true);
      await pumpPreview(tester, controller);
      expect(find.text('4K'), findsOneWidget);

      controller.tryValue('pref_detail_show_technical_details', false);
      await pumpPreview(tester, controller);
      expect(find.text('4K'), findsNothing);

      await prefs.set(detailMetadataLayout.orderPreference, 'genres,year');
      await pumpPreview(tester, controller);
      expect(
        tester.getTopLeft(find.text('Action · Drama')).dx,
        lessThan(tester.getTopLeft(find.text('2020')).dx),
      );

      await prefs.set(detailMetadataLayout.hiddenPreference, 'year');
      await pumpPreview(tester, controller);
      expect(find.text('2020'), findsNothing);

      // A value being tried wins over the saved one.
      controller.tryValue(detailMetadataLayout.hiddenPreference.key, '');
      await pumpPreview(tester, controller);
      expect(find.text('2020'), findsOneWidget);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('the viewer\'s own score reads in the rating style tried', (
      tester,
    ) async {
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Personal Rating Style',
            prefKey: 'pref_personal_rating_style',
          ),
        )
        ..tryValue('pref_detail_screen_style', DetailScreenStyle.modern);
      await pumpPreview(tester, controller);
      expect(controller.scene, SettingsPreviewScene.details);
      expect(find.text('9'), findsOneWidget);

      controller.tryValue(
        'pref_personal_rating_style',
        PersonalRatingStyle.stars,
      );
      await pumpPreview(tester, controller);
      expect(find.text('4.5/5'), findsOneWidget);
      expect(find.text('9'), findsNothing);

      controller.clearTry('pref_personal_rating_style');
      await pumpPreview(tester, controller);
      expect(find.text('9'), findsOneWidget);
      debugDefaultTargetPlatformOverride = null;
    });
  });

  for (final scale in DesktopUiScale.values) {
    testWidgets('Home grows with the UI scale the way the real one does at '
        '${scale.name}', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
      SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
      final prefs = GetIt.instance<UserPreferences>();
      await prefs.set(UserPreferences.desktopUiScale, scale);
      await prefs.setHomeRows(_classicRows());
      await tester.pumpWidget(
        host(
          SettingsPreviewController(),
          Builder(
            builder: (context) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.linear(scale.scaleFactor)),
              child: const SizedBox(
                width: 960,
                height: 600,
                child: SettingsLivePreview(),
              ),
            ),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.takeException(), isNull);

      Finder sizedTo(double height) => find.byWidgetPredicate(
        (widget) => widget is SizedBox && widget.height == height,
      );
      // The classic info band and the poster cards under it.
      expect(
        sizedTo(
          InfoArea.fixedHeight(
            isMobile: false,
            desktopScale: scale.scaleFactor,
          ),
        ),
        findsOneWidget,
      );
      expect(sizedTo(150.0 * (0.8 * scale.scaleFactor)), findsWidgets);
      debugDefaultTargetPlatformOverride = null;
    });
  }

  testWidgets('Home grows with the UI scale a picker tries', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    await GetIt.instance<UserPreferences>().setHomeRows(_classicRows());
    SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
    final controller = SettingsPreviewController()
      ..tryValue('pref_home_rows_style', HomeRowsStyle.v1)
      ..focus(
        const SettingsPreviewEntry(
          title: 'UI Scale',
          prefKey: 'pref_desktop_ui_scale',
        ),
      );
    Future<void> pump() async {
      await tester.pumpWidget(
        host(
          controller,
          const SizedBox(width: 960, height: 600, child: SettingsLivePreview()),
        ),
      );
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.takeException(), isNull);
    }

    Finder sizedTo(double height) => find.byWidgetPredicate(
      (widget) => widget is SizedBox && widget.height == height,
    );
    double textScale() => MediaQuery.textScalerOf(
      tester.element(find.text(_fakeItems().first.title).first),
    ).scale(1);

    await pump();
    expect(controller.scene, SettingsPreviewScene.home);
    expect(sizedTo(InfoArea.fixedHeight(isMobile: false)), findsOneWidget);
    expect(textScale(), 1);

    const tried = DesktopUiScale.extraLarge;
    controller.tryValue('pref_desktop_ui_scale', tried);
    await pump();
    expect(
      sizedTo(
        InfoArea.fixedHeight(isMobile: false, desktopScale: tried.scaleFactor),
      ),
      findsOneWidget,
    );
    expect(sizedTo(150.0 * (0.8 * tried.scaleFactor)), findsWidgets);
    expect(textScale(), closeTo(tried.scaleFactor, 1e-9));
    expect(
      GetIt.instance<UserPreferences>().get(UserPreferences.desktopUiScale),
      DesktopUiScale.medium,
    );

    controller.clearTry('pref_desktop_ui_scale');
    await pump();
    expect(sizedTo(InfoArea.fixedHeight(isMobile: false)), findsOneWidget);
    expect(textScale(), 1);
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('Modern posters match the real Home at a tried card size', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
    final controller = SettingsPreviewController()
      ..tryValue('pref_home_rows_style', HomeRowsStyle.v2)
      ..tryValue('pref_desktop_ui_scale', DesktopUiScale.large)
      ..focus(
        const SettingsPreviewEntry(title: 'Card Size', prefKey: 'poster_size'),
      )
      ..tryValue('poster_size', PosterSize.extraLarge);
    await tester.pumpWidget(
      host(
        controller,
        const SizedBox(width: 960, height: 600, child: SettingsLivePreview()),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));
    expect(tester.takeException(), isNull);

    final height = modernImageHeight(
      PosterSize.extraLarge,
      homeRowPlatformScale(DesktopUiScale.large.scaleFactor),
    );
    expect(
      find.byWidgetPredicate((w) => w is SizedBox && w.height == height),
      findsWidgets,
    );
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('Classic sample rows draw the image type picked for each row', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
    final controller = SettingsPreviewController()
      ..tryValue('pref_home_rows_style', HomeRowsStyle.v1)
      ..focus(
        const SettingsPreviewEntry(title: 'Card Size', prefKey: 'poster_size'),
      );
    Future<void> pump() async {
      await tester.pumpWidget(
        host(
          controller,
          const SizedBox(width: 960, height: 600, child: SettingsLivePreview()),
        ),
      );
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.takeException(), isNull);
    }

    final thumbHeight =
        PosterSize.medium.landscapeHeight *
        homeRowPlatformScale(DesktopUiScale.medium.scaleFactor);
    final thumbs = find.byWidgetPredicate(
      (w) =>
          w is SizedBox &&
          w.height == thumbHeight &&
          w.width == thumbHeight * (16 / 9),
    );

    // Every row draws posters until one is set to something else.
    await pump();
    expect(thumbs, findsNothing);

    controller.tryValue(
      UserPreferences.homeRowImageType(HomeSectionType.resume).key,
      ImageType.thumb,
    );
    await pump();
    expect(thumbs, findsWidgets);
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('a phone keeps the focused card\'s details inside the row', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    usePreviewScreenOf(InterfaceLayout.phone);
    SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
    final controller = SettingsPreviewController()
      ..tryValue('pref_home_rows_style', HomeRowsStyle.v2)
      ..focus(
        const SettingsPreviewEntry(title: 'Card Size', prefKey: 'poster_size'),
      );
    await tester.pumpWidget(
      host(
        controller,
        const SizedBox(width: 390, height: 844, child: SettingsLivePreview()),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));
    expect(tester.takeException(), isNull);

    // The 390 wide screen less the row's 16 leading and 20 trailing inset.
    expect(
      find.byWidgetPredicate((w) => w is Positioned && w.width == 354),
      findsWidgets,
    );
    expect(
      find.byWidgetPredicate(
        (w) => w is Positioned && w.width != null && w.width! > 354,
      ),
      findsNothing,
    );
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('the paused description shows with the controls away', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
    final controller = SettingsPreviewController()
      ..focus(
        const SettingsPreviewEntry(
          title: 'Show Description on Pause',
          prefKey: 'showDescriptionOnPause',
        ),
      )
      ..tryValue('showDescriptionOnPause', true);
    Future<void> pump() async {
      await tester.pumpWidget(
        host(
          controller,
          const SizedBox(width: 960, height: 600, child: SettingsLivePreview()),
        ),
      );
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.takeException(), isNull);
    }

    final controls = find.byWidgetPredicate(
      (w) => w.runtimeType.toString() == '_PlayerControls',
    );

    await pump();
    expect(find.text('PAUSED'), findsOneWidget);
    expect(controls, findsNothing);

    controller.tryValue('showDescriptionOnPause', false);
    await pump();
    expect(find.text('PAUSED'), findsNothing);
    expect(controls, findsOneWidget);
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('the classic info band clips text still at an older scale', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
    await GetIt.instance<UserPreferences>().set(
      UserPreferences.homeRowsStyle,
      HomeRowsStyle.v1,
    );
    // The saved scale is Medium while the text is still drawn far larger,
    // the way it is for a frame right after the scale is turned down.
    await tester.pumpWidget(
      host(
        SettingsPreviewController(),
        Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(textScaler: const TextScaler.linear(2)),
            child: const SizedBox(
              width: 960,
              height: 600,
              child: SettingsLivePreview(),
            ),
          ),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));
    expect(tester.takeException(), isNull);
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('a TV\'s Classic rows keep their info band and its description '
      'follows Hide Media Description', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    await GetIt.instance<UserPreferences>().setHomeRows(_classicRows());
    SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
    final controller = SettingsPreviewController()
      ..tryValue('pref_home_rows_style', HomeRowsStyle.v1)
      ..focus(
        const SettingsPreviewEntry(
          title: 'Hide Media Description',
          prefKey: 'pref_hide_home_media_description',
        ),
      );
    Future<void> pump() async {
      await tester.pumpWidget(
        host(
          controller,
          const SizedBox(width: 960, height: 600, child: SettingsLivePreview()),
        ),
      );
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.takeException(), isNull);
    }

    final overview = find.text(_fakeItems().first.overview!);
    await pump();
    expect(focusRing, findsNothing);
    expect(overview, findsOneWidget);

    controller.tryValue('pref_hide_home_media_description', true);
    await pump();
    expect(overview, findsNothing);
    expect(find.text(_fakeItems().first.title), findsWidgets);
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('the bottom navbar takes its tabs from the button switches', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
    final controller = SettingsPreviewController()
      ..focus(
        const SettingsPreviewEntry(
          title: 'Favorites',
          prefKey: 'pref_show_favorites_button',
        ),
      )
      ..tryValue('pref_navbar_position', NavbarPosition.bottom);
    Future<void> pump() async {
      await tester.pumpWidget(
        host(
          controller,
          const SizedBox(width: 390, height: 844, child: SettingsLivePreview()),
        ),
      );
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.takeException(), isNull);
    }

    Finder genres() => find.byWidgetPredicate(
      (widget) =>
          widget is Image &&
          widget.image is AssetImage &&
          (widget.image as AssetImage).assetName == 'assets/icons/genres.png',
    );

    await pump();
    expect(find.byIcon(Icons.favorite_border_rounded), findsOneWidget);
    expect(genres(), findsNothing);

    // Favorites off frees its slot for the next tab in line.
    controller.tryValue('pref_show_favorites_button', false);
    await pump();
    expect(find.byIcon(Icons.favorite_border_rounded), findsNothing);
    expect(genres(), findsOneWidget);
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('Expanded Rows is a TV and desktop setting', (tester) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
    final controller = SettingsPreviewController()
      ..tryValue('pref_navbar_position', NavbarPosition.top)
      ..tryValue('pref_home_rows_fullscreen', true);
    await tester.pumpWidget(
      host(
        controller,
        const SizedBox(width: 390, height: 844, child: SettingsLivePreview()),
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));
    expect(
      find.text(lookupAppLocalizations(const Locale('en')).recentlyAdded),
      findsOneWidget,
    );
    debugDefaultTargetPlatformOverride = null;
  });

  test('player button, time slot and subtitle settings show on the player', () {
    for (final key in [
      osdButtonLayout.orderTv!.key,
      osdButtonLayout.orderMobile!.key,
      osdButtonLayout.orderDesktop!.key,
      osdButtonLayout.hiddenTv.key,
      osdButtonLayout.hiddenMobile.key,
      osdButtonLayout.hiddenDesktop.key,
      UserPreferences.playerTransportPosition.key,
      UserPreferences.playbackTimeAboveLeft.key,
      UserPreferences.playbackTimeAboveCenter.key,
      UserPreferences.playbackTimeAboveRight.key,
      UserPreferences.playbackTimeBelowLeft.key,
      UserPreferences.playbackTimeBelowCenter.key,
      UserPreferences.playbackTimeBelowRight.key,
      UserPreferences.subtitlesTextColor.key,
      UserPreferences.subtitleTextStrokeColor.key,
      UserPreferences.subtitlesBackgroundColor.key,
      UserPreferences.subtitlesTextSize.key,
      UserPreferences.subtitlesTextWeight.key,
      UserPreferences.subtitlesOffsetPosition.key,
      UserPreferences.secondarySubtitleSizeAdjustment.key,
      UserPreferences.secondarySubtitleOffsetPosition.key,
      UserPreferences.secondarySubtitleTextColor.key,
      UserPreferences.subtitlesHdrSeparate.key,
      UserPreferences.subtitlesHdrTextColor.key,
      UserPreferences.subtitlesHdrTextStrokeColor.key,
      UserPreferences.subtitlesHdrBackgroundColor.key,
      UserPreferences.subtitlesHdrTextSize.key,
      UserPreferences.subtitlesHdrTextWeight.key,
      UserPreferences.subtitlesHdrOffsetPosition.key,
      UserPreferences.subtitlesUseEmbeddedStyles.key,
      UserPreferences.subtitlesUseEmbeddedFontSizes.key,
    ]) {
      expect(
        SettingsPreviewController.sceneForKey(key),
        SettingsPreviewScene.player,
        reason: key,
      );
    }
    // The music player keeps its own label, which no preview draws.
    expect(
      SettingsPreviewController.sceneForKey(
        UserPreferences.musicPlaybackTimeDisplay.key,
      ),
      isNull,
    );
  });

  testWidgets('a TV lays every scene out on the canvas the TV app uses', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
    const canvas = Size(1150, 1150 * 1080 / 1920);
    final laidOutAt = find.byWidgetPredicate(
      (widget) =>
          widget is SizedBox &&
          widget.width == canvas.width &&
          widget.height == canvas.height,
    );
    final controller = SettingsPreviewController();
    Future<void> pump() async {
      await tester.pumpWidget(
        host(
          controller,
          const SizedBox(width: 960, height: 600, child: SettingsLivePreview()),
        ),
      );
      // The preview waits for focus to rest, then fades to the scene.
      await tester.pump(SettingsPreviewController.focusRest);
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.takeException(), isNull);
    }

    for (final scene in settingsPreviewScenes) {
      controller.showScene(scene);
      await pump();
      expect(laidOutAt, findsOneWidget, reason: '$scene');
    }
    // Home's variants, the screensaver over it and every details style too.
    for (final key in [
      'mediaBarMode',
      'homeRowsShowRatingBadges',
      'pref_bottom_navbar_style',
    ]) {
      controller.focus(SettingsPreviewEntry(title: key, prefKey: key));
      await pump();
      expect(laidOutAt, findsOneWidget, reason: key);
    }
    controller
      ..tryValue('pref_screensaver_enabled', true)
      ..focus(
        const SettingsPreviewEntry(
          title: 'Backdrop',
          prefKey: 'pref_screensaver_backdrop',
        ),
      );
    await pump();
    expect(find.byType(SettingsScreensaverPreview), findsOneWidget);
    expect(laidOutAt, findsOneWidget);
    for (final style in DetailScreenStyle.values) {
      controller
        ..tryValue('pref_detail_screen_style', style)
        ..showScene(SettingsPreviewScene.details);
      await pump();
      expect(laidOutAt, findsOneWidget, reason: '$style');
    }
    for (final style in KeyboardStyle.values) {
      controller
        ..tryValue('pref_keyboard_style', style)
        ..showScene(SettingsPreviewScene.search);
      await pump();
      expect(laidOutAt, findsOneWidget, reason: '$style');
    }
    debugDefaultTargetPlatformOverride = null;
  });

  testWidgets('the sidebar floats over Home and Search keeps its field', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
    final l10n = lookupAppLocalizations(const Locale('en'));
    final controller = SettingsPreviewController();
    Future<void> pump() async {
      await tester.pumpWidget(
        host(
          controller,
          const SizedBox(width: 960, height: 600, child: SettingsLivePreview()),
        ),
      );
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.takeException(), isNull);
    }

    double rowsLeft(NavbarPosition position) {
      controller
        ..tryValue('pref_navbar_position', position)
        ..showScene(SettingsPreviewScene.home);
      return tester.getTopLeft(find.text(l10n.continueWatching)).dx;
    }

    controller.tryValue('pref_navbar_position', NavbarPosition.top);
    await pump();
    final underTopBar = rowsLeft(NavbarPosition.top);
    await pump();
    rowsLeft(NavbarPosition.left);
    await pump();
    // Home's rows start 56 in beside the rail against 16 under a TV's top
    // bar, rather than after the rail's whole width.
    final scale =
        tester
            .getRect(
              find.byWidgetPredicate(
                (widget) => widget is SizedBox && widget.width == 1150,
              ),
            )
            .width /
        1150;
    expect(
      tester.getTopLeft(find.text(l10n.continueWatching)).dx - underTopBar,
      closeTo(40 * scale, 0.5),
    );

    // The docked keyboard opens under the field rather than in its place, and
    // its action key searches.
    controller
      ..tryValue('pref_keyboard_style', KeyboardStyle.docked)
      ..showScene(SettingsPreviewScene.search);
    await pump();
    expect(find.text('Spri'), findsOneWidget);
    expect(
      find.ancestor(
        of: find.text('Spri'),
        matching: find.byType(CustomKeyboard),
      ),
      findsNothing,
    );
    expect(
      find.descendant(
        of: find.byType(CustomKeyboard),
        matching: find.text(l10n.search),
      ),
      findsOneWidget,
    );
    debugDefaultTargetPlatformOverride = null;
  });

  group('the player scene', () {
    late AppLocalizations l10n;
    late UserPreferences prefs;

    /// The height of the canvas every TV lays out on.
    const tvHeight = 1150 * 1080 / 1920;

    setUp(() {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
      SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
      l10n = lookupAppLocalizations(const Locale('en'));
      prefs = GetIt.instance<UserPreferences>();
    });

    Future<void> pumpPlayer(
      WidgetTester tester,
      SettingsPreviewController controller,
    ) async {
      await tester.pumpWidget(
        host(
          controller,
          const SizedBox(width: 960, height: 600, child: SettingsLivePreview()),
        ),
      );
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.takeException(), isNull);
    }

    Finder line(String word) => find.byWidgetPredicate(
      (widget) => widget is RichText && widget.text.toPlainText().contains(word),
    );

    TextStyle lineStyle(WidgetTester tester, String word) =>
        tester.widget<RichText>(line(word)).text.style!;

    TextStyle? wordStyle(WidgetTester tester, String word) {
      TextStyle? found;
      tester.widget<RichText>(line(word)).text.visitChildren((span) {
        if (span is TextSpan && span.text == word) {
          found = span.style;
          return false;
        }
        return true;
      });
      return found;
    }

    testWidgets('a TV draws the buttons Player Buttons keeps, in its order', (
      tester,
    ) async {
      // A TV device, not just its layout, which a phone can pick too.
      PlatformDetection.setTvMode(true);
      addTearDown(() => PlatformDetection.setTvMode(false));
      final controller = SettingsPreviewController()
        ..focus(
          SettingsPreviewEntry(
            title: 'Player Buttons',
            prefKey: osdButtonLayout.orderPreference.key,
          ),
        );
      addTearDown(controller.dispose);
      await pumpPlayer(tester, controller);
      expect(controller.scene, SettingsPreviewScene.player);

      double x(Finder finder) => tester.getCenter(finder).dx;
      final row = [
        find.byIcon(Icons.favorite_border),
        find.text('1.0x'),
        find.byIcon(Icons.bookmark_outline_rounded),
        find.byIcon(Icons.video_library_outlined),
        find.byIcon(Icons.subtitles_outlined),
        find.byIcon(Icons.audiotrack_outlined),
        find.byIcon(Icons.people_outline_rounded),
        find.byIcon(Icons.video_settings_outlined),
        find.byIcon(Icons.fit_screen_rounded),
        find.byIcon(Icons.info_outline_rounded),
      ];
      for (var i = 1; i < row.length; i++) {
        expect(x(row[i]), greaterThan(x(row[i - 1])));
      }
      // SyncPlay waits for a group, and a TV has no back arrow and can't
      // cast, rotate, float or go fullscreen.
      for (final icon in [
        Icons.groups_rounded,
        Icons.cast,
        Icons.volume_up_rounded,
        Icons.screen_rotation_outlined,
        Icons.fullscreen_rounded,
        Icons.push_pin_outlined,
        Icons.arrow_back,
      ]) {
        expect(find.byIcon(icon), findsNothing, reason: '$icon');
      }
      // The transport docks at the start of the same row.
      final previous = find.byIcon(Icons.skip_previous_rounded);
      expect(previous, findsOneWidget);
      expect(x(previous), lessThan(x(row.first)));
      expect(
        tester.getCenter(previous).dy,
        closeTo(tester.getCenter(row.first).dy, 0.5),
      );

      // The editor saves each change as it's made, and the preview follows.
      await prefs.set(UserPreferences.hiddenOsdButtonsTv, 'audio,zoom');
      await prefs.set(UserPreferences.osdButtonOrderTv, 'info,favorite');
      await tester.pump();
      expect(find.byIcon(Icons.audiotrack_outlined), findsNothing);
      expect(find.byIcon(Icons.fit_screen_rounded), findsNothing);
      expect(
        x(find.byIcon(Icons.info_outline_rounded)),
        lessThan(x(find.byIcon(Icons.favorite_border))),
      );
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('a desktop transport sits on screen or docks in the row', (
      tester,
    ) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Transport',
            prefKey: 'pref_player_transport_position',
          ),
        );
      await pumpPlayer(tester, controller);
      expect(controller.scene, SettingsPreviewScene.player);
      final previous = find.byIcon(Icons.skip_previous_rounded);
      expect(
        tester.getCenter(previous).dy,
        lessThan(tester.getRect(find.byType(Slider)).top),
      );
      for (final icon in [
        Icons.arrow_back,
        Icons.picture_in_picture_alt_rounded,
        Icons.cast,
        Icons.volume_up_rounded,
        Icons.fullscreen_rounded,
        Icons.push_pin_outlined,
      ]) {
        expect(find.byIcon(icon), findsOneWidget, reason: '$icon');
      }

      controller.tryValue(
        'pref_player_transport_position',
        PlayerTransportPosition.docked,
      );
      await pumpPlayer(tester, controller);
      expect(
        tester.getCenter(previous).dy,
        greaterThan(tester.getRect(find.byType(Slider)).bottom),
      );
      expect(
        tester.getCenter(previous).dx,
        lessThan(tester.getCenter(find.byIcon(Icons.favorite_border)).dx),
      );
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('the time slots sit around the seek bar where they\'re put', (
      tester,
    ) async {
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Above Left',
            prefKey: 'playback_time_above_left',
          ),
        )
        ..tryValue('playback_time_above_left', PlaybackTimeSlot.elapsed)
        ..tryValue('playback_time_above_right', PlaybackTimeSlot.none)
        ..tryValue('playback_time_below_left', PlaybackTimeSlot.none)
        ..tryValue('playback_time_below_center', PlaybackTimeSlot.timeRemaining);
      await pumpPlayer(tester, controller);
      expect(controller.scene, SettingsPreviewScene.player);

      final bar = tester.getRect(find.byType(Slider));
      // 4:12 into the 10:04 sample, which leaves 5:52.
      final elapsed = tester.getRect(find.text('4:12'));
      expect(elapsed.bottom, lessThan(bar.center.dy));
      expect(elapsed.left, lessThan(bar.center.dx));
      expect(
        tester
            .widget<PlaybackTimeRow>(
              find.ancestor(
                of: find.text('4:12'),
                matching: find.byType(PlaybackTimeRow),
              ),
            )
            .bold,
        isTrue,
      );
      final remaining = tester.getRect(find.text('-5:52'));
      expect(remaining.top, greaterThan(bar.center.dy));
      expect(remaining.center.dx, closeTo(bar.center.dx, 1));
      expect(
        tester.getRect(find.text('10:04')).left,
        greaterThan(bar.center.dx),
      );

      // With every slot above the bar empty, its row goes too.
      controller.tryValue('playback_time_above_left', PlaybackTimeSlot.none);
      await pumpPlayer(tester, controller);
      expect(find.byType(PlaybackTimeRow), findsOneWidget);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('the subtitle line wears the look being saved or tried', (
      tester,
    ) async {
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Size',
            prefKey: 'subtitles_text_size',
          ),
        )
        ..tryValue('playback_engine_preference', PlaybackEnginePreference.media3)
        ..tryValue('subtitles_text_size', 32.0)
        ..tryValue('subtitles_text_color', 0xFFFFFF00)
        ..tryValue('subtitles_background_color', 0x80000000)
        ..tryValue('subtitles_text_stroke_color', 0xFF0000FF)
        ..tryValue('subtitles_text_weight', 700)
        ..tryValue('subtitles_offset_position', 0.1);
      await pumpPlayer(tester, controller);
      expect(controller.scene, SettingsPreviewScene.player);
      // The controls stay down, so nothing covers the line.
      expect(find.byType(Slider), findsNothing);

      final style = lineStyle(tester, 'hear');
      expect(style.fontSize, closeTo(32 / 24 * 0.06 * tvHeight, 0.001));
      expect(style.color, const Color(0xFFFFFF00));
      expect(style.backgroundColor, const Color(0x80000000));
      expect(style.fontWeight, FontWeight.bold);
      expect(style.shadows, isNotEmpty);
      expect(style.shadows!.first.color, const Color(0xFF0000FF));
      expect(
        tester
            .widget<Positioned>(
              find
                  .ancestor(of: line('hear'), matching: find.byType(Positioned))
                  .first,
            )
            .bottom,
        closeTo(0.1 * tvHeight, 0.001),
      );

      // The sample's italics are its own styling, which Media3 drops when
      // embedded styles are off.
      expect(wordStyle(tester, 'hear')?.fontStyle, FontStyle.italic);
      controller.tryValue('subtitles_use_embedded_styles', false);
      await pumpPlayer(tester, controller);
      expect(wordStyle(tester, 'hear')?.fontStyle, isNull);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('the subtitle line sits on the picture, not a letterbox bar', (
      tester,
    ) async {
      BoxFit pictureFit() => tester
          .widget<FittedBox>(
            find
                .ancestor(
                  of: find.byWidgetPredicate(
                    (w) => w is SizedBox && w.width == 2390,
                  ),
                  matching: find.byType(FittedBox),
                )
                .first,
          )
          .fit;
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Stroke',
            prefKey: 'subtitles_stroke_width',
          ),
        )
        ..tryValue('player_zoom_mode', ZoomMode.fit);
      await pumpPlayer(tester, controller);
      expect(pictureFit(), BoxFit.cover);

      // Away from the subtitle look the wide film keeps its bars.
      controller.focus(
        const SettingsPreviewEntry(title: 'Zoom', prefKey: 'player_zoom_mode'),
      );
      await pumpPlayer(tester, controller);
      expect(pictureFit(), BoxFit.contain);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('an HDR setting shows the HDR look while it has focus', (
      tester,
    ) async {
      final controller = SettingsPreviewController()
        ..tryValue('playback_engine_preference', PlaybackEnginePreference.media3)
        ..tryValue('subtitles_hdr_separate', true)
        ..tryValue('subtitles_hdr_text_size', 36.0)
        ..focus(
          const SettingsPreviewEntry(
            title: 'Fill',
            prefKey: 'subtitles_hdr_text_color',
          ),
        );
      await pumpPlayer(tester, controller);
      // Grey unless changed, since white glares in HDR.
      expect(lineStyle(tester, 'hear').color, const Color(0xFF808080));
      expect(
        lineStyle(tester, 'hear').fontSize,
        closeTo(36 / 24 * 0.06 * tvHeight, 0.001),
      );

      controller.focus(
        const SettingsPreviewEntry(
          title: 'Fill',
          prefKey: 'subtitles_text_color',
        ),
      );
      await pumpPlayer(tester, controller);
      expect(lineStyle(tester, 'hear').color, const Color(0xFFFFFFFF));

      // With one look for both, HDR wears the normal one.
      controller
        ..tryValue('subtitles_hdr_separate', false)
        ..focus(
          const SettingsPreviewEntry(
            title: 'Separate',
            prefKey: 'subtitles_hdr_separate',
          ),
        );
      await pumpPlayer(tester, controller);
      expect(lineStyle(tester, 'hear').color, const Color(0xFFFFFFFF));
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('the secondary line stacks above with its own adjustments', (
      tester,
    ) async {
      final controller = SettingsPreviewController()
        ..tryValue('playback_engine_preference', PlaybackEnginePreference.media3)
        ..tryValue('pref_secondary_subtitles_enabled', true)
        ..tryValue('pref_secondary_subtitle_language', 'spa')
        ..tryValue('secondary_subtitle_size_adjustment', -25.0)
        ..tryValue('secondary_subtitle_text_color', 0xFF00FFFF)
        ..focus(
          const SettingsPreviewEntry(
            title: 'Secondary',
            prefKey: 'pref_secondary_subtitles_enabled',
          ),
        );
      await pumpPlayer(tester, controller);
      expect(controller.scene, SettingsPreviewScene.player);
      final primary = lineStyle(tester, 'hear');
      final secondary = lineStyle(tester, 'oíste');
      expect(secondary.fontSize, closeTo(primary.fontSize! * 0.75, 0.001));
      expect(secondary.color, const Color(0xFF00FFFF));
      double gap() =>
          tester.getRect(line('hear')).top - tester.getRect(line('oíste')).bottom;
      final close = gap();
      expect(close, greaterThan(0));

      controller.tryValue('secondary_subtitle_offset_adjustment', 0.06);
      await pumpPlayer(tester, controller);
      expect(gap(), greaterThan(close));

      controller.tryValue('pref_secondary_subtitles_enabled', false);
      await pumpPlayer(tester, controller);
      expect(line('oíste'), findsNothing);
      debugDefaultTargetPlatformOverride = null;
    });

    for (final layout in [
      InterfaceLayout.tv,
      InterfaceLayout.desktop,
      InterfaceLayout.phone,
    ]) {
      testWidgets('on $layout the subtitle clears the seek bar while the '
          'controls show', (tester) async {
        if (layout == InterfaceLayout.desktop) {
          debugDefaultTargetPlatformOverride = TargetPlatform.linux;
        }
        PlatformDetection.setInterfaceLayout(layout);
        final controller = SettingsPreviewController()
          ..tryValue(
            'playback_engine_preference',
            PlaybackEnginePreference.media3,
          )
          ..tryValue('subtitles_offset_position', 0.1)
          ..focus(
            const SettingsPreviewEntry(
              title: 'Zoom',
              prefKey: 'player_zoom_mode',
            ),
          );
        await pumpPlayer(tester, controller);
        expect(find.byType(Slider), findsOneWidget);

        final text = line('hear');
        double bottom() => tester
            .widget<Positioned>(
              find.ancestor(of: text, matching: find.byType(Positioned)).first,
            )
            .bottom!;
        // The canvas is scaled to fit the preview, so gaps are measured in
        // its own units.
        double gapTo(Finder finder) =>
            (tester.getRect(finder).top - tester.getRect(text).bottom) /
            (tester.getRect(text).width / tester.getSize(text).width);
        final height = tester
            .getSize(find.ancestor(of: text, matching: find.byType(Stack)).first)
            .height;
        final endsAt = find.byWidgetPredicate(
          (widget) => widget is PlaybackTimeRow && widget.bold,
        );
        expect(endsAt, findsOneWidget);
        expect(gapTo(endsAt), closeTo(8, 0.01));
        expect(gapTo(find.byType(Slider)), greaterThan(8));
        final lifted = bottom();
        expect(lifted, greaterThan(0.1 * height));

        // With nothing above the bar it sits just over the bar.
        controller.tryValue('playback_time_above_right', PlaybackTimeSlot.none);
        await pumpPlayer(tester, controller);
        expect(endsAt, findsNothing);
        expect(gapTo(find.byType(Slider)), closeTo(8, 0.01));

        // An offset already higher than that is kept.
        controller
          ..clearTry('playback_time_above_right')
          ..tryValue('subtitles_offset_position', 0.36);
        await pumpPlayer(tester, controller);
        expect(bottom(), closeTo(math.max(0.36 * height, lifted), 0.001));

        // With the controls down the line keeps its own offset.
        controller
          ..tryValue('subtitles_offset_position', 0.1)
          ..focus(
            const SettingsPreviewEntry(
              title: 'Size',
              prefKey: 'subtitles_text_size',
            ),
          );
        await pumpPlayer(tester, controller);
        expect(find.byType(Slider), findsNothing);
        expect(bottom(), closeTo(0.1 * height, 0.001));
        debugDefaultTargetPlatformOverride = null;
      });
    }

    testWidgets('the subtitle look screen reports its tiles and tries colors', (
      tester,
    ) async {
      final controller = SettingsPreviewController();
      await tester.pumpWidget(
        host(controller, const SubtitleCustomizationScreen()),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text(l10n.subtitleSize));
      await tester.pump();
      expect(controller.focused?.prefKey, 'subtitles_text_size');
      expect(controller.scene, SettingsPreviewScene.player);

      await tester.tap(find.text(l10n.textFillColor));
      await tester.pumpAndSettle();
      expect(controller.focused?.prefKey, 'subtitles_text_color');
      // The saved white takes focus as the picker opens.
      expect(controller.tryingValue('subtitles_text_color'), 0xFFFFFFFF);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(controller.tryingValue('subtitles_text_color'), 0xFFCCCCCC);

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pumpAndSettle();
      expect(controller.isTrying('subtitles_text_color'), isFalse);
      expect(prefs.get(UserPreferences.subtitlesTextColor), 0xFFFFFFFF);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('the line follows the stroke width and shadow', (
      tester,
    ) async {
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Text Shadow',
            prefKey: 'subtitles_shadow',
          ),
        );
      addTearDown(controller.dispose);
      await pumpPlayer(tester, controller);
      final plain = lineStyle(tester, 'hear').shadows!;

      controller
        ..tryValue('subtitles_shadow', true)
        ..tryValue('subtitles_stroke_width', 200);
      await pumpPlayer(tester, controller);
      final styled = lineStyle(tester, 'hear').shadows!;
      expect(styled.first.color.a, closeTo(0.8, 0.01));
      // The outline reaches twice as far, with more copies so it stays solid.
      double reach(Iterable<Shadow> shadows) => shadows
          .map((s) => math.max(s.offset.dx.abs(), s.offset.dy.abs()))
          .reduce(math.max);
      expect(reach(styled.skip(1)), closeTo(reach(plain) * 2, 0.001));
      expect(styled.length - 1, greaterThan(plain.length));
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('a font is only saved once it has downloaded', (tester) async {
      final roboto = File('assets/fonts/Roboto-Regular.ttf').readAsBytesSync();
      var portal = true;
      final previous = SubtitleFonts.instance;
      SubtitleFonts.instance = SubtitleFonts(
        directory: () async => null,
        client: MockClient(
          (_) async => portal
              ? http.Response('<html>Sign in</html>', 200)
              : http.Response.bytes(roboto, 200),
        ),
      );
      addTearDown(() => SubtitleFonts.instance = previous);
      await tester.pumpWidget(
        host(SettingsPreviewController(), const SubtitleCustomizationScreen()),
      );
      await tester.pumpAndSettle();

      Future<void> pick() async {
        await tester.ensureVisible(find.text(l10n.subtitleFont));
        await tester.pumpAndSettle();
        await tester.tap(find.text(l10n.subtitleFont));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Fira Sans'));
        await tester.runAsync(() => SubtitleFonts.instance.load('Fira Sans'));
        await tester.pumpAndSettle();
      }

      await pick();
      expect(
        find.text(l10n.subtitleFontDownloadFailed('Fira Sans')),
        findsOneWidget,
      );
      expect(prefs.get(UserPreferences.subtitlesFont), '');

      portal = false;
      await pick();
      expect(prefs.get(UserPreferences.subtitlesFont), 'Fira Sans');
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('Bold Text switches the weight', (tester) async {
      await tester.pumpWidget(
        host(SettingsPreviewController(), const SubtitleCustomizationScreen()),
      );
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text(l10n.subtitleBold));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.subtitleBold));
      await tester.pumpAndSettle();
      expect(prefs.get(UserPreferences.subtitlesTextWeight), 700);
      await tester.tap(find.text(l10n.subtitleBold));
      await tester.pumpAndSettle();
      expect(prefs.get(UserPreferences.subtitlesTextWeight), 400);
      debugDefaultTargetPlatformOverride = null;
    });
  });

  group('the calendar scene', () {
    late _Sync sync;
    late _Calendar calendar;

    setUp(() {
      registerFallbackValue(DateTime(2026));
      registerFallbackValue(<String>{});
      sync = _Sync();
      when(() => sync.pluginAvailable).thenReturn(true);
      when(() => sync.seerrAvailable).thenReturn(false);
      when(() => sync.calendarAvailable).thenReturn(true);
      when(() => sync.calendarRemindersAvailable).thenReturn(false);
      when(() => sync.calendarDaysBack).thenReturn(14);
      when(() => sync.calendarDaysAhead).thenReturn(90);
      GetIt.instance.registerSingleton<PluginSyncService>(sync);

      final now = DateTime.now();
      calendar = _Calendar();
      when(
        () => calendar.load(
          start: any(named: 'start'),
          end: any(named: 'end'),
          unmonitored: any(named: 'unmonitored'),
          refresh: any(named: 'refresh'),
        ),
      ).thenAnswer(
        (_) async => CalendarResult([
          CalendarEntry(
            key: 'aired',
            kind: CalendarEntryKind.episode,
            release: CalendarRelease.airing,
            date: now.subtract(const Duration(days: 2)),
            hasTime: true,
            title: 'Aired Show',
            seasonNumber: 1,
            episodeNumber: 4,
            hasFile: true,
            itemId: 'series',
            episodeId: 'episode',
          ),
          CalendarEntry(
            key: 'next',
            kind: CalendarEntryKind.episode,
            release: CalendarRelease.airing,
            date: now.add(const Duration(days: 2)),
            hasTime: true,
            title: 'Upcoming Show',
            episodeTitle: 'The Next One',
            seasonNumber: 2,
            episodeNumber: 1,
          ),
          CalendarEntry(
            key: 'later',
            kind: CalendarEntryKind.episode,
            release: CalendarRelease.airing,
            date: now.add(const Duration(days: 3)),
            hasTime: true,
            title: 'Later Show',
            seasonNumber: 1,
            episodeNumber: 2,
          ),
        ]),
      );
      // Only the aired show is one the user follows.
      when(() => calendar.seriesProgress(any())).thenAnswer(
        (_) async => {'series': const CalendarSeriesProgress(favorite: true)},
      );
      GetIt.instance.registerSingleton<CalendarRepository>(calendar);
    });

    test('its settings show on it, and ones it never draws stay put', () {
      for (final key in [
        UserPreferences.calendarStyle.key,
        UserPreferences.calendarWeekStart.key,
        UserPreferences.calendarScope.key,
        UserPreferences.calendarShowBadges.key,
        UserPreferences.calendarColorBy.key,
        UserPreferences.calendarImageType.key,
        UserPreferences.calendarSpoilerSafe.key,
        UserPreferences.calendarReminders.key,
      ]) {
        expect(
          SettingsPreviewController.sceneForKey(key),
          SettingsPreviewScene.calendar,
          reason: key,
        );
      }
      // The release types are shared with the Upcoming Movies row, and the
      // select action only acts on a press.
      for (final key in [
        UserPreferences.radarrCalendarShowCinema.key,
        UserPreferences.calendarSelectAction.key,
      ]) {
        expect(SettingsPreviewController.sceneForKey(key), isNull, reason: key);
      }
      expect(
        SettingsPreviewController.sceneForKey(
          UserPreferences.showCalendarButton.key,
        ),
        SettingsPreviewScene.home,
      );
    });

    test('the chip waits on the server offering the calendar', () {
      expect(settingsPreviewScenes, contains(SettingsPreviewScene.calendar));
      when(() => sync.calendarAvailable).thenReturn(false);
      expect(
        settingsPreviewScenes,
        isNot(contains(SettingsPreviewScene.calendar)),
      );
    });

    for (final layout in [
      InterfaceLayout.tv,
      InterfaceLayout.desktop,
      InterfaceLayout.phone,
    ]) {
      testWidgets('draws the style a picker tries on $layout', (tester) async {
        debugDefaultTargetPlatformOverride = layout == InterfaceLayout.desktop
            ? TargetPlatform.linux
            : TargetPlatform.android;
        PlatformDetection.setInterfaceLayout(layout);
        // A phone's top bar asks the player for its height, so the bottom bar
        // keeps that out of the test.
        if (layout == InterfaceLayout.phone) {
          await GetIt.instance<UserPreferences>().set(
            UserPreferences.navbarPosition,
            NavbarPosition.bottom,
          );
        }
        SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
        // The test font's glyphs are a full em wide, so the calendar's header
        // chips only run out of room here. Anything else still fails.
        final onError = FlutterError.onError;
        FlutterError.onError = (details) {
          if (!details.exceptionAsString().contains('overflowed')) {
            onError?.call(details);
          }
        };
        final controller = SettingsPreviewController();
        await tester.pumpWidget(
          host(
            controller,
            const SizedBox(
              width: 480,
              height: 640,
              child: SettingsLivePreview(),
            ),
          ),
        );
        controller.focus(
          const SettingsPreviewEntry(
            title: 'Style',
            prefKey: 'pref_calendar_style',
          ),
        );
        // The load starts once focus rests and the next frame draws it.
        await tester.pump(SettingsPreviewController.focusRest);
        await tester.pump(const Duration(milliseconds: 300));
        expect(find.byType(CalendarAgendaView), findsOneWidget);
        expect(find.text('Upcoming Show'), findsWidgets);

        for (final position in NavbarPosition.values) {
          controller
            ..tryValue('pref_navbar_position', position)
            ..tryValue('pref_calendar_style', CalendarStyle.countdown);
          await tester.pump(const Duration(milliseconds: 300));
          expect(find.byType(CalendarCountdownView), findsOneWidget);
          expect(find.byType(CalendarAgendaView), findsNothing);
          expect(tester.takeException(), isNull);
        }

        controller.clearTry('pref_calendar_style');
        await tester.pump(const Duration(milliseconds: 300));
        expect(find.byType(CalendarAgendaView), findsOneWidget);
        await tester.pumpWidget(const SizedBox());
        FlutterError.onError = onError;
        debugDefaultTargetPlatformOverride = null;
      });
    }

    /// The test font draws every glyph a full em wide, so the header's tab
    /// chips run out of room sideways. A vertical overflow still fails.
    void ignoreSidewaysOverflow() {
      final onError = FlutterError.onError;
      FlutterError.onError = (details) {
        final message = details.exceptionAsString();
        if (!message.contains('overflowed') ||
            !(message.contains('on the right') ||
                message.contains('on the left'))) {
          onError?.call(details);
        }
      };
      addTearDown(() => FlutterError.onError = onError);
    }

    testWidgets('a tablet or an open folding phone keeps the phone calendar '
        'in the small frame', (tester) async {
      PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
      await GetIt.instance<UserPreferences>().set(
        UserPreferences.navbarPosition,
        NavbarPosition.bottom,
      );
      SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);
      addTearDown(() => DeviceHinge.debugStatus = HingeStatus.unknown);
      ignoreSidewaysOverflow();
      Finder named(String type) =>
          find.byWidgetPredicate((w) => w.runtimeType.toString() == type);

      for (final (size, hinge) in [
        (const Size(1194, 834), HingeStatus.unknown),
        (const Size(669, 951), HingeStatus.partiallyOpen),
      ]) {
        tester.view.physicalSize = size;
        DeviceHinge.debugStatus = hinge;
        final controller = SettingsPreviewController();
        await tester.pumpWidget(
          host(
            controller,
            const SizedBox(
              width: 480,
              height: 640,
              child: SettingsLivePreview(),
            ),
          ),
        );
        controller.focus(
          const SettingsPreviewEntry(
            title: 'Style',
            prefKey: 'pref_calendar_style',
          ),
        );
        await tester.pump(SettingsPreviewController.focusRest);
        await tester.pump(const Duration(milliseconds: 300));
        expect(find.text('Upcoming Show'), findsWidgets, reason: '$size');
        expect(named('_Preview'), findsNothing, reason: '$size');

        controller.focus(
          const SettingsPreviewEntry(
            title: 'Week',
            prefKey: 'pref_calendar_week_start',
          ),
        );
        await tester.pump(SettingsPreviewController.focusRest);
        await tester.pump(const Duration(milliseconds: 300));
        expect(named('_MobileCell'), findsWidgets, reason: '$size');
        expect(named('_WideCell'), findsNothing, reason: '$size');
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox());
      }
    });

    testWidgets('half open, the picked entry fits the upper half at large '
        'text', (tester) async {
      PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
      await GetIt.instance<UserPreferences>().set(
        UserPreferences.navbarPosition,
        NavbarPosition.bottom,
      );
      tester.view.physicalSize = const Size(669, 951);
      tester.view.devicePixelRatio = 1.0;
      tester.platformDispatcher.textScaleFactorTestValue = 2.0;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      DeviceHinge.debugStatus = HingeStatus.partiallyOpen;
      addTearDown(() => DeviceHinge.debugStatus = HingeStatus.unknown);
      ignoreSidewaysOverflow();
      final controller = CalendarController();
      addTearDown(controller.dispose);
      unawaited(controller.load());

      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: CalendarAgendaView(controller: controller)),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.text('Upcoming Show'), findsWidgets);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    });

    Future<void> settle(WidgetTester tester) async {
      // One frame starts the load and the next draws what it found.
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
    }

    /// Runs [body] with the desktop preview up, [style] saved and [prefKey]
    /// in focus.
    Future<void> withCalendar(
      WidgetTester tester,
      String prefKey,
      Future<void> Function(SettingsPreviewController controller) body, {
      CalendarStyle style = CalendarStyle.agenda,
    }) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.linux;
      PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
      SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
      await GetIt.instance<UserPreferences>().set(
        UserPreferences.calendarStyle,
        style,
      );
      // The test font's glyphs are a full em wide, so the calendar's header
      // chips only run out of room here. Anything else still fails.
      final onError = FlutterError.onError;
      FlutterError.onError = (details) {
        if (!details.exceptionAsString().contains('overflowed')) {
          onError?.call(details);
        }
      };
      final controller = SettingsPreviewController();
      await tester.pumpWidget(
        host(
          controller,
          const SizedBox(width: 480, height: 640, child: SettingsLivePreview()),
        ),
      );
      controller.focus(SettingsPreviewEntry(title: prefKey, prefKey: prefKey));
      await tester.pump(SettingsPreviewController.focusRest);
      await settle(tester);
      expect(controller.scene, SettingsPreviewScene.calendar);
      await body(controller);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
      FlutterError.onError = onError;
      debugDefaultTargetPlatformOverride = null;
    }

    testWidgets('samples stand in for a calendar that can\'t load', (
      tester,
    ) async {
      final l10n = lookupAppLocalizations(const Locale('en'));
      when(() => sync.seerrAvailable).thenReturn(true);
      when(
        () => calendar.load(
          start: any(named: 'start'),
          end: any(named: 'end'),
          unmonitored: any(named: 'unmonitored'),
          refresh: any(named: 'refresh'),
        ),
      ).thenAnswer(
        (_) async =>
            const CalendarResult([], problem: CalendarProblem.needsAdminSeerr),
      );
      final prefs = GetIt.instance<UserPreferences>();
      final special = find.textContaining(
        l10n.seasonEpisodeLabel(0, 2),
        skipOffstage: false,
      );
      final unmonitored = find.textContaining(
        l10n.seasonEpisodeLabel(1, 5),
        skipOffstage: false,
      );
      await withCalendar(tester, 'pref_calendar_specials', (controller) async {
        expect(find.text(l10n.retry), findsNothing);
        expect(special, findsNothing);
        await prefs.set(UserPreferences.calendarShowSpecials, true);
        await settle(tester);
        expect(special, findsWidgets);

        // Only a title nothing is fetching gets the request button, so its
        // setting brings one in.
        expect(unmonitored, findsNothing);
        controller.focus(
          const SettingsPreviewEntry(
            title: 'Request',
            prefKey: 'pref_calendar_request_button',
          ),
        );
        await settle(tester);
        await settle(tester);
        expect(unmonitored, findsWidgets);
        expect(find.text(l10n.request), findsOneWidget);
      });
    });

    testWidgets('a tried scope filters the list before it\'s saved', (
      tester,
    ) async {
      final l10n = lookupAppLocalizations(const Locale('en'));
      await withCalendar(tester, 'pref_calendar_scope', (controller) async {
        expect(find.text('Upcoming Show'), findsWidgets);

        controller.tryValue('pref_calendar_scope', CalendarScope.myShows);
        await settle(tester);
        expect(find.text('Upcoming Show'), findsNothing);
        expect(find.text(l10n.calendarNothingUpcoming), findsOneWidget);
        expect(
          GetIt.instance<UserPreferences>().get(UserPreferences.calendarScope),
          CalendarScope.everything,
        );

        controller.clearTry('pref_calendar_scope');
        await settle(tester);
        expect(find.text('Upcoming Show'), findsWidgets);
      });
    });

    testWidgets('a tried Color By colors the calendar before it\'s saved', (
      tester,
    ) async {
      // A film still to come takes the film color by type and the accent by
      // status, so the two can be told apart.
      when(
        () => calendar.load(
          start: any(named: 'start'),
          end: any(named: 'end'),
          unmonitored: any(named: 'unmonitored'),
          refresh: any(named: 'refresh'),
        ),
      ).thenAnswer(
        (_) async => CalendarResult([
          CalendarEntry(
            key: 'film',
            kind: CalendarEntryKind.movie,
            release: CalendarRelease.digital,
            date: DateTime.now().add(const Duration(days: 2)),
            hasTime: false,
            title: 'Upcoming Film',
          ),
        ]),
      );
      Finder kicker(Color color) => find.byWidgetPredicate(
        (widget) => widget is Text && widget.style?.color == color,
      );
      await withCalendar(tester, 'pref_calendar_color_by', (controller) async {
        expect(find.text('Upcoming Film'), findsWidgets);
        expect(kicker(calendarMovieColor), findsOneWidget);
        expect(kicker(AppColorScheme.accent), findsNothing);

        controller.tryValue('pref_calendar_color_by', CalendarColorBy.status);
        await settle(tester);
        expect(kicker(calendarMovieColor), findsNothing);
        expect(kicker(AppColorScheme.accent), findsOneWidget);
      });
    });

    testWidgets('a tried Image Type shapes the week\'s cards before it\'s '
        'saved', (tester) async {
      Finder art(double aspectRatio) => find.byWidgetPredicate(
        (widget) => widget is CalendarArt && widget.aspectRatio == aspectRatio,
      );
      await withCalendar(tester, 'pref_calendar_image_type', (
        controller,
      ) async {
        expect(find.text('Later Show'), findsOneWidget);
        expect(art(2 / 3), findsOneWidget);

        controller.tryValue(
          'pref_calendar_image_type',
          CalendarImageType.thumb,
        );
        await settle(tester);
        expect(art(2 / 3), findsNothing);
        expect(art(16 / 9), findsNWidgets(2));
      }, style: CalendarStyle.countdown);
    });

    testWidgets('Week Start draws the month grid from the day tried', (
      tester,
    ) async {
      double left(String day) => tester.getTopLeft(find.text(day)).dx;
      await withCalendar(tester, 'pref_calendar_week_start', (
        controller,
      ) async {
        expect(find.byType(CalendarMonthScreen), findsOneWidget);
        // Auto in English starts on Sunday.
        expect(left('Sun'), lessThan(left('Mon')));

        controller.tryValue(
          'pref_calendar_week_start',
          CalendarWeekStart.monday,
        );
        await settle(tester);
        expect(left('Mon'), lessThan(left('Sun')));

        controller.clearTry('pref_calendar_week_start');
        await settle(tester);
        expect(left('Sun'), lessThan(left('Mon')));
      });
    });
  });

  group('the library scene', () {
    AggregatedLibrary library(String id, String type) => AggregatedLibrary(
      id: id,
      name: id,
      collectionType: type,
      serverId: 'server',
    );

    late _Backdrops backdrops;

    setUp(() {
      registerFallbackValue(BlurContext.browsing);
      registerFallbackValue(_Item());
      final client = _Client();
      when(() => client.itemsApi).thenReturn(_Items());
      when(() => client.imageApi).thenReturn(_Images());
      when(() => client.baseUrl).thenReturn('http://server');
      when(() => client.userId).thenReturn('user');
      when(() => client.serverType).thenReturn(ServerType.jellyfin);
      final factory = _Factory();
      when(() => factory.clientForServerOrActive(any())).thenReturn(client);
      backdrops = _Backdrops();
      when(() => backdrops.backdropUrlsFor(any())).thenReturn(const []);
      GetIt.instance
        ..registerSingleton<MediaServerClientFactory>(factory)
        ..registerSingleton<MdbListRepository>(_MdbList())
        ..registerSingleton<BackgroundService>(backdrops);
    });

    test('its settings show on it', () {
      for (final key in [
        UserPreferences.libraryStyle.key,
        UserPreferences.groupItemsIntoCollections.key,
        UserPreferences.showMediaDetailsOnLibraryPage.key,
        UserPreferences.libraryCardTitles.key,
        UserPreferences.useDetailedSubHeadings.key,
        UserPreferences.hideBackdropsInLibraries.key,
        UserPreferences.hideLibraryWatchProgress.key,
        UserPreferences.hideLibraryUnwatchedCount.key,
        UserPreferences.keepNavbarInLibraries.key,
        UserPreferences.musicLibraryStyle.key,
        UserPreferences.bookLibraryStyle.key,
      ]) {
        expect(
          SettingsPreviewController.sceneForKey(key),
          SettingsPreviewScene.library,
          reason: key,
        );
      }
    });

    test('the chip waits on a video, music or book library', () {
      SetupPreviewData.libraries.value = [library('photos', 'homevideos')];
      expect(settingsPreviewScenes, isNot(contains(SettingsPreviewScene.library)));
      SetupPreviewData.libraries.value = [library('books', 'books')];
      expect(settingsPreviewScenes.last, SettingsPreviewScene.library);
      SetupPreviewData.libraries.value = [library('music', 'music')];
      expect(settingsPreviewScenes.last, SettingsPreviewScene.library);
      SetupPreviewData.libraries.value = [
        library('music', 'music'),
        library('shows', 'tvshows'),
      ];
      expect(settingsPreviewScenes.last, SettingsPreviewScene.library);
    });

    /// Focuses [prefKey] beside a Movies library and [other], with the
    /// services the music and book screens read, and checks each tried style
    /// draws its own screen in place of the video library.
    Future<SettingsPreviewController> expectStylesDrawn(
      WidgetTester tester,
      AggregatedLibrary other,
      String prefKey,
      List<(Object, Type)> styles,
    ) async {
      PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
      SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
      SetupPreviewData.libraries.value = [library('films', 'movies'), other];
      final playback = _Playback();
      when(() => playback.queueService).thenReturn(QueueService());
      GetIt.instance
        ..registerSingleton<PlaybackManager>(playback)
        ..registerSingleton<RowDataSource>(_Rows())
        ..registerSingleton<MediaServerClient>(
          GetIt.instance<MediaServerClientFactory>().clientForServerOrActive(
            null,
          ),
        );
      final controller = SettingsPreviewController();
      await tester.pumpWidget(
        host(
          controller,
          const SizedBox(width: 480, height: 640, child: SettingsLivePreview()),
        ),
      );
      controller.focus(SettingsPreviewEntry(title: prefKey, prefKey: prefKey));
      for (final (style, screen) in styles) {
        controller.tryValue(prefKey, style);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        expect(find.byType(screen), findsOneWidget, reason: '$style');
        expect(find.byType(LibraryBrowseScreen), findsNothing);
        expect(tester.takeException(), isNull);
      }
      return controller;
    }

    testWidgets('Book Library Style draws the book library in the style a '
        'picker tries', (tester) async {
      await expectStylesDrawn(
        tester,
        library('shelf', 'books'),
        'pref_book_library_style',
        [
          (BookLibraryStyle.classic, ClassicBookBrowseScreen),
          (BookLibraryStyle.readingRoom, ReadingRoomBookScreen),
          (BookLibraryStyle.bookstore, BookCategoryScreen),
        ],
      );
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('Music Library Style draws the music library in the style a '
        'picker tries and leaves the app backdrop alone', (tester) async {
      final controller = await expectStylesDrawn(
        tester,
        library('tunes', 'music'),
        'pref_music_library_style',
        [
          (MusicLibraryStyle.classic, MusicBrowseScreen),
          (MusicLibraryStyle.quickAccess, QuickAccessMusicScreen),
          (MusicLibraryStyle.immersive, ImmersiveMusicScreen),
        ],
      );
      verifyNever(
        () => backdrops.setBackground(any(), context: any(named: 'context')),
      );

      // Any other library setting goes back to the video library.
      controller.focus(
        const SettingsPreviewEntry(
          title: 'Video Library Style',
          prefKey: 'pref_library_style',
        ),
      );
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byType(LibraryBrowseScreen), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('draws the first video library in the style a picker tries', (
      tester,
    ) async {
      PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
      SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
      SetupPreviewData.libraries.value = [
        library('music', 'music'),
        library('films', 'movies'),
        library('shows', 'tvshows'),
      ];
      final controller = SettingsPreviewController();
      await tester.pumpWidget(
        host(
          controller,
          const SizedBox(width: 480, height: 640, child: SettingsLivePreview()),
        ),
      );
      controller.focus(
        const SettingsPreviewEntry(
          title: 'Video Library Style',
          prefKey: 'pref_library_style',
        ),
      );
      await tester.pump(SettingsPreviewController.focusRest);
      await tester.pump(const Duration(milliseconds: 300));
      LibraryBrowseScreen screen() =>
          tester.widget<LibraryBrowseScreen>(find.byType(LibraryBrowseScreen));
      expect(screen().libraryId, 'films');
      expect(screen().previewStyle, LibraryStyle.classic);

      for (final style in LibraryStyle.values) {
        controller.tryValue('pref_library_style', style);
        await tester.pump(const Duration(milliseconds: 300));
        expect(screen().previewStyle, style);
        expect(tester.takeException(), isNull);
      }
      // The first film stands in for the focused card, and its backdrop is
      // worked out without setting the app's own.
      expect(find.text('First Film'), findsWidgets);
      verify(() => backdrops.backdropUrlsFor(any())).called(greaterThan(0));
      verifyNever(
        () => backdrops.setBackground(any(), context: any(named: 'context')),
      );
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('Keep Navigation Bar in Libraries draws the navbar over the '
        'video library, and only once', (tester) async {
      PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
      SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
      SetupPreviewData.libraries.value = [library('films', 'movies')];
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Keep Navigation Bar in Libraries',
            prefKey: 'pref_keep_navbar_in_libraries',
          ),
        );
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        host(
          controller,
          const SizedBox(width: 480, height: 640, child: SettingsLivePreview()),
        ),
      );
      await tester.pump(SettingsPreviewController.focusRest);
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byType(LibraryBrowseScreen), findsOneWidget);
      expect(find.byIcon(Icons.home_rounded), findsNothing);

      await GetIt.instance<UserPreferences>().set(
        UserPreferences.keepNavbarInLibraries,
        true,
      );
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byType(LibraryBrowseScreen), findsOneWidget);
      // The preview draws its own navbar, and the library none of its own.
      expect(find.byIcon(Icons.home_rounded), findsOneWidget);
      expect(find.byType(NavigationLayout), findsNothing);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    });

    for (final layout in [InterfaceLayout.desktop, InterfaceLayout.phone]) {
      for (final position in [
        NavbarPosition.top,
        NavbarPosition.left,
        if (layout == InterfaceLayout.phone) NavbarPosition.bottom,
      ]) {
        testWidgets('a kept video library on ${layout.name} with the navbar '
            '${position.name} draws one Back, in the top bar or else in the '
            'page', (tester) async {
          debugDefaultTargetPlatformOverride = layout == InterfaceLayout.desktop
              ? TargetPlatform.linux
              : TargetPlatform.android;
          PlatformDetection.setInterfaceLayout(layout);
          usePreviewScreenOf(layout);
          SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
          SetupPreviewData.libraries.value = [library('films', 'movies')];
          final prefs = GetIt.instance<UserPreferences>();
          await prefs.set(UserPreferences.navbarPosition, position);
          await prefs.set(UserPreferences.keepNavbarInLibraries, true);
          final controller = SettingsPreviewController()
            ..focus(
              const SettingsPreviewEntry(
                title: 'Keep Navigation Bar in Libraries',
                prefKey: 'pref_keep_navbar_in_libraries',
              ),
            );
          addTearDown(controller.dispose);
          await tester.pumpWidget(
            host(
              controller,
              SizedBox(
                width: layout == InterfaceLayout.phone ? 390 : 480,
                height: layout == InterfaceLayout.phone ? 844 : 640,
                child: const SettingsLivePreview(),
              ),
            ),
          );
          await tester.pump(SettingsPreviewController.focusRest);
          await tester.pump(const Duration(milliseconds: 300));
          expect(find.byType(LibraryBrowseScreen), findsOneWidget);
          expect(find.byType(NavigationLayout), findsNothing);
          expect(find.byIcon(Icons.arrow_back), findsOneWidget);
          expect(
            find.descendant(
              of: find.byType(LibraryBrowseScreen),
              matching: find.byIcon(Icons.arrow_back),
            ),
            position == NavbarPosition.top ? findsNothing : findsOneWidget,
          );
          if (position == NavbarPosition.top) {
            // One navbar.
            expect(find.byIcon(Icons.home_rounded), findsOneWidget);
          }
          expect(tester.takeException(), isNull);
          await tester.pumpWidget(const SizedBox());
          debugDefaultTargetPlatformOverride = null;
        });
      }
    }

    for (final layout in [InterfaceLayout.desktop, InterfaceLayout.phone]) {
      testWidgets('a kept Classic music library on ${layout.name} draws one '
          'Back, in the top bar', (tester) async {
        debugDefaultTargetPlatformOverride = layout == InterfaceLayout.desktop
            ? TargetPlatform.linux
            : TargetPlatform.android;
        PlatformDetection.setInterfaceLayout(layout);
        usePreviewScreenOf(layout);
        SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
        SetupPreviewData.libraries.value = [
          library('films', 'movies'),
          library('tunes', 'music'),
        ];
        final playback = _Playback();
        when(() => playback.queueService).thenReturn(QueueService());
        GetIt.instance
          ..registerSingleton<PlaybackManager>(playback)
          ..registerSingleton<RowDataSource>(_Rows())
          ..registerSingleton<MediaServerClient>(
            GetIt.instance<MediaServerClientFactory>().clientForServerOrActive(
              null,
            ),
          );
        final prefs = GetIt.instance<UserPreferences>();
        await prefs.set(UserPreferences.navbarPosition, NavbarPosition.top);
        await prefs.set(UserPreferences.keepNavbarInLibraries, true);
        await prefs.set(
          UserPreferences.musicLibraryStyle,
          MusicLibraryStyle.classic,
        );
        final controller = SettingsPreviewController()
          ..focus(
            const SettingsPreviewEntry(
              title: 'Music Library Style',
              prefKey: 'pref_music_library_style',
            ),
          );
        addTearDown(controller.dispose);
        await tester.pumpWidget(
          host(
            controller,
            SizedBox(
              width: layout == InterfaceLayout.phone ? 390 : 480,
              height: layout == InterfaceLayout.phone ? 844 : 640,
              child: const SettingsLivePreview(),
            ),
          ),
        );
        await tester.pump(SettingsPreviewController.focusRest);
        await tester.pump(const Duration(milliseconds: 300));
        expect(find.byType(MusicBrowseScreen), findsOneWidget);
        expect(find.byIcon(Icons.arrow_back), findsOneWidget);
        expect(
          find.descendant(
            of: find.byType(MusicBrowseScreen),
            matching: find.byIcon(Icons.arrow_back),
          ),
          findsNothing,
        );
        expect(find.byIcon(Icons.home_rounded), findsOneWidget);
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox());
        debugDefaultTargetPlatformOverride = null;
      });
    }

    for (final style in BottomNavbarStyle.values) {
      testWidgets('on a phone a kept library\'s Docked bar clears the '
          '${style.name} bottom navbar the preview draws', (tester) async {
        debugDefaultTargetPlatformOverride = TargetPlatform.android;
        PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
        usePreviewScreenOf(InterfaceLayout.phone);
        SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
        SetupPreviewData.libraries.value = [library('films', 'movies')];
        final prefs = GetIt.instance<UserPreferences>();
        await prefs.set(UserPreferences.navbarPosition, NavbarPosition.bottom);
        await prefs.set(UserPreferences.bottomNavbarStyle, style);
        await prefs.set(UserPreferences.libraryStyle, LibraryStyle.docked);
        await prefs.set(UserPreferences.keepNavbarInLibraries, true);
        final controller = SettingsPreviewController()
          ..focus(
            const SettingsPreviewEntry(
              title: 'Keep Navigation Bar in Libraries',
              prefKey: 'pref_keep_navbar_in_libraries',
            ),
          );
        addTearDown(controller.dispose);
        await tester.pumpWidget(
          host(
            controller,
            const SizedBox(
              width: 390,
              height: 844,
              child: SettingsLivePreview(),
            ),
          ),
        );
        await tester.pump(SettingsPreviewController.focusRest);
        await tester.pump(const Duration(milliseconds: 300));
        final bar = tester.getRect(find.byType(DockedLibraryBar));
        final tabs = tester.getRect(find.byType(BottomNavTabCell).first);
        expect(bar.bottom, lessThanOrEqualTo(tabs.top));
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(const SizedBox());
        debugDefaultTargetPlatformOverride = null;
      });
    }

    testWidgets('Classic music sits under the navbar only with Keep '
        'Navigation Bar in Libraries on', (tester) async {
      await expectStylesDrawn(
        tester,
        library('tunes', 'music'),
        'pref_music_library_style',
        [(MusicLibraryStyle.classic, MusicBrowseScreen)],
      );
      expect(find.byIcon(Icons.home_rounded), findsNothing);

      await GetIt.instance<UserPreferences>().set(
        UserPreferences.keepNavbarInLibraries,
        true,
      );
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byType(MusicBrowseScreen), findsOneWidget);
      expect(find.byIcon(Icons.home_rounded), findsOneWidget);
      expect(find.byType(NavigationLayout), findsNothing);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('Original Title and Unwatched Count show on the first card', (
      tester,
    ) async {
      PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
      SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
      SetupPreviewData.libraries.value = [library('films', 'movies')];
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Show Original Title',
            prefKey: 'pref_library_original_title_mode',
          ),
        );
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        host(
          controller,
          const SizedBox(width: 480, height: 640, child: SettingsLivePreview()),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('First Film (Original)'), findsNothing);
      controller.tryValue(
        'pref_library_original_title_mode',
        OriginalTitleDisplay.parentheses,
      );
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('First Film (Original)'), findsWidgets);
      expect(find.text('Second Film (Original)'), findsNothing);

      controller.focus(
        const SettingsPreviewEntry(
          title: 'Hide Unwatched Count',
          prefKey: 'pref_hide_library_unwatched_count',
        ),
      );
      await tester.pump(const Duration(milliseconds: 600));
      expect(find.byType(MediaUnplayedBadge), findsOneWidget);
      await GetIt.instance<UserPreferences>().set(
        UserPreferences.hideLibraryUnwatchedCount,
        true,
      );
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byType(MediaUnplayedBadge), findsNothing);
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('hiding library backdrops takes the backdrop away', (
      tester,
    ) async {
      PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
      SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
      SetupPreviewData.libraries.value = [library('films', 'movies')];
      when(() => backdrops.backdropUrlsFor(any()))
          .thenReturn(const ['http://server/backdrop.jpg']);
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Hide Backdrops in Libraries',
            prefKey: 'pref_hide_backdrops_in_libraries',
          ),
        );
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        host(
          controller,
          const SizedBox(width: 480, height: 640, child: SettingsLivePreview()),
        ),
      );
      await tester.pump(SettingsPreviewController.focusRest);
      await tester.pump(const Duration(milliseconds: 300));
      final backdrop = find.byType(FullscreenBackdropSwitcher);
      expect(backdrop, findsOneWidget);

      await GetIt.instance<UserPreferences>().set(
        UserPreferences.hideBackdropsInLibraries,
        true,
      );
      await tester.pump();
      expect(backdrop, findsNothing);
      await tester.pumpWidget(const SizedBox());
    });
  });

  testWidgets('the seasonal settings draw their effect over Home and pause '
      'the one behind Settings meanwhile', (tester) async {
    expect(
      SettingsPreviewController.sceneForKey(UserPreferences.seasonalSurprise.key),
      SettingsPreviewScene.home,
    );
    expect(
      SettingsPreviewController.sceneForKey(UserPreferences.seasonalDensity.key),
      SettingsPreviewScene.home,
    );
    // The follower follows focus, which the preview doesn't have.
    expect(
      SettingsPreviewController.sceneForKey(UserPreferences.seasonalFollower.key),
      isNull,
    );

    SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
    final controller = SettingsPreviewController();
    await tester.pumpWidget(
      host(
        controller,
        const SizedBox(width: 480, height: 640, child: SettingsLivePreview()),
      ),
    );
    expect(find.byType(SeasonalEffectsHost), findsNothing);

    controller
      ..focus(
        SettingsPreviewEntry(
          title: 'Seasonal Effect',
          prefKey: UserPreferences.seasonalSurprise.key,
        ),
      )
      ..tryValue(UserPreferences.seasonalSurprise.key, UserPreferences.seasonalSnow)
      ..tryValue(
        UserPreferences.seasonalDensity.key,
        UserPreferences.seasonalDensityHeavy,
      );
    await tester.pump(const Duration(milliseconds: 300));
    final effect = tester.widget<SeasonalEffectsHost>(
      find.byType(SeasonalEffectsHost),
    );
    expect(effect.effect, UserPreferences.seasonalSnow);
    expect(effect.density, UserPreferences.seasonalDensityHeavy);
    expect(seasonalPreviewsRunning.value, 1);

    // It holds still while keys are pressed, and runs again after.
    bool running() => tester
        .widget<TickerMode>(
          find
              .ancestor(
                of: find.byType(SeasonalEffectsHost),
                matching: find.byType(TickerMode),
              )
              .first,
        )
        .enabled;
    expect(running(), isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(running(), isFalse);
    await tester.pump(const Duration(milliseconds: 800));
    expect(running(), isTrue);

    // Any other setting takes the effect away and lets Home's run again.
    controller.focus(
      const SettingsPreviewEntry(title: 'Clock', prefKey: 'pref_clock_behavior'),
    );
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(SeasonalEffectsHost), findsNothing);
    expect(seasonalPreviewsRunning.value, 0);
    await tester.pumpWidget(const SizedBox());
  });

  group('the Row Options rows', () {
    AggregatedItem item(String name, String type) => AggregatedItem(
      id: name,
      serverId: 'server',
      rawData: {'Id': name, 'Name': name, 'Type': type},
    );

    final albums = [
      for (final name in ['Abyss', 'Bloom', 'Crest']) item(name, 'MusicAlbum'),
    ];
    final boxSets = [
      for (final name in ['Sci-Fi', 'Animation']) item(name, 'BoxSet'),
    ];
    final genres = HomeRow(
      id: 'genres',
      title: 'Genres',
      rowType: HomeRowType.genres,
      items: [item('Comedy', 'Genre')],
    );

    /// Home Rows with [on] switched on in that order.
    Future<void> homeRows(List<HomeSectionType> on) =>
        GetIt.instance<UserPreferences>().set(
          UserPreferences.homeSectionsJson,
          HomeSectionConfig.toJsonString([
            for (final (order, type) in on.indexed)
              HomeSectionConfig(type: type, order: order),
          ]),
        );

    /// Home behind Settings, holding [rows].
    _Home home(List<HomeRow> rows) {
      final home = _Home();
      when(() => home.rows).thenReturn(rows);
      when(() => home.isLoading).thenReturn(false);
      when(() => home.imageApiForServer(any())).thenReturn(_Images());
      GetIt.instance.registerSingleton<HomeViewModel>(home);
      return home;
    }

    /// Rows that load from [load], counting the calls in [asked].
    void serve(
      SettingsPreviewController controller,
      Future<HomeRow> Function(PreviewRowQuery query) load, {
      List<PreviewRowQuery>? asked,
    }) => PreviewRowSamples.debugSet(
      controller,
      PreviewRowSamples(
        load: (query) {
          asked?.add(query);
          return load(query);
        },
      ),
    );

    HomeRow audioRow(List<AggregatedItem> items) => HomeRow(
      id: 'audioAlbums',
      title: 'Albums',
      rowType: HomeRowType.audioAlbums,
      items: items,
      isAudio: true,
    );

    Future<void> show(
      WidgetTester tester,
      SettingsPreviewController controller,
    ) async {
      await tester.pumpWidget(
        host(
          controller,
          const SizedBox(
            width: 960,
            height: 760,
            child: Column(
              children: [
                Expanded(child: SettingsLivePreview()),
                SettingsPreviewInspector(),
              ],
            ),
          ),
        ),
      );
      // The settle delay, the load and the swap a frame later.
      for (var i = 0; i < 4; i++) {
        await tester.pump(const Duration(milliseconds: 200));
      }
      expect(tester.takeException(), isNull);
    }

    MediaCard card(WidgetTester tester, String title) =>
        tester.widget<MediaCard>(find.widgetWithText(MediaCard, title));

    void tv() {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
      SetupPreviewData.debugOverride = ValueNotifier(_fakeItems());
      // The InfoArea looks for the item's logo on its server.
      final client = _Client();
      when(() => client.imageApi).thenReturn(_Images());
      final factory = _Factory();
      when(() => factory.getClientIfExists(any())).thenReturn(client);
      when(() => factory.getActiveClient()).thenReturn(client);
      GetIt.instance.registerSingleton<MediaServerClientFactory>(factory);
    }

    testWidgets(
      'an audio setting shows Home with the D-pad on the Albums row',
      (tester) async {
        tv();
        final prefs = GetIt.instance<UserPreferences>();
        await prefs.setHomeRows(_classicRows());
        await prefs.set(UserPreferences.displayAudioRows, true);
        await prefs.set(UserPreferences.displayGenresRows, true);
        await homeRows([HomeSectionType.audioAlbums, HomeSectionType.genres]);
        home([genres]);
        final controller = SettingsPreviewController()
          ..focus(
            const SettingsPreviewEntry(
              title: 'Audio Rows Sorting',
              prefKey: 'pref_audio_rows_sort_by',
            ),
          );
        addTearDown(controller.dispose);
        serve(controller, (_) async => audioRow(albums));
        await show(tester, controller);

        // The first album is focused, square like every audio card, and the
        // InfoArea above the row describes it.
        expect(card(tester, 'Abyss').externalIsFocused, isTrue);
        expect(card(tester, 'Abyss').aspectRatio, 1.0);
        expect(card(tester, 'Bloom').externalIsFocused, isFalse);
        expect(
          tester.widget<InfoArea>(find.byType(InfoArea)).item?.name,
          'Abyss',
        );
        // Genres comes next on Home, drawn without a real card.
        expect(find.text('Comedy'), findsOneWidget);
        expect(find.widgetWithText(MediaCard, 'Comedy'), findsNothing);
        await tester.pumpWidget(const SizedBox());
        debugDefaultTargetPlatformOverride = null;
      },
    );

    testWidgets(
      'Modern widens a focused collection to 16:9 and keeps audio square',
      (tester) async {
        tv();
        final prefs = GetIt.instance<UserPreferences>();
        await prefs.setHomeRows(_modernRows);
        await prefs.set(UserPreferences.displayAudioRows, true);
        await prefs.set(UserPreferences.displayCollectionsRows, true);
        await homeRows([
          HomeSectionType.collections,
          HomeSectionType.audioAlbums,
        ]);
        home(const []);
        final controller = SettingsPreviewController()
          ..focus(
            const SettingsPreviewEntry(
              title: 'Collections Row Sorting',
              prefKey: 'pref_collections_row_sort_by',
            ),
          );
        addTearDown(controller.dispose);
        serve(
          controller,
          (query) async => query.section == HomeSectionType.collections
              ? HomeRow(
                  id: 'collections',
                  title: 'Collections',
                  rowType: HomeRowType.collections,
                  items: boxSets,
                )
              : audioRow(albums),
        );
        await show(tester, controller);
        final focused = card(tester, 'Sci-Fi');
        expect(focused.externalIsFocused, isTrue);
        expect(focused.aspectRatio, closeTo(16 / 9, 0.001));
        expect(card(tester, 'Animation').aspectRatio, closeTo(2 / 3, 0.001));
        expect(find.text('Abyss'), findsOneWidget);

        controller.focus(
          const SettingsPreviewEntry(
            title: 'Audio Rows Sorting',
            prefKey: 'pref_audio_rows_sort_by',
          ),
        );
        await show(tester, controller);
        expect(card(tester, 'Abyss').externalIsFocused, isTrue);
        expect(card(tester, 'Abyss').aspectRatio, 1.0);
        await tester.pumpWidget(const SizedBox());
        debugDefaultTargetPlatformOverride = null;
      },
    );

    testWidgets(
      'a section off in Home Rows leaves Home as it is and says why',
      (tester) async {
        tv();
        await GetIt.instance<UserPreferences>().set(
          UserPreferences.displayAudioRows,
          true,
        );
        await homeRows([HomeSectionType.genres]);
        home([genres]);
        final asked = <PreviewRowQuery>[];
        final controller = SettingsPreviewController()
          ..focus(
            const SettingsPreviewEntry(
              title: 'Display Audio Rows',
              prefKey: 'pref_display_audio_rows',
            ),
          );
        addTearDown(controller.dispose);
        serve(controller, (_) async => audioRow(albums), asked: asked);
        await show(tester, controller);
        final l10n = await AppLocalizations.delegate.load(const Locale('en'));
        // It names the group on the Rows screen the audio rows are in.
        expect(
          find.text(
            'Albums, Artists and Audio Playlists are all turned off. To show '
            'one, go to Rows, open General under Disabled, and turn it on.',
          ),
          findsOneWidget,
        );
        // The inspector says what the setting needs, not that it shows.
        expect(
          find.text('Turn on a row in Rows, under Disabled'),
          findsOneWidget,
        );
        expect(find.byType(MediaCard), findsNothing);
        expect(asked, isEmpty);

        // Rows only lists the audio rows once the switch is on, so the switch
        // comes first.
        controller.tryValue('pref_display_audio_rows', false);
        await show(tester, controller);
        expect(
          find.text(
            l10n.settingsPreviewAudioRowsOffInHomeRowsSwitchOff(
              l10n.displayAudioRows,
              l10n.general,
              l10n.disabled,
            ),
          ),
          findsOneWidget,
        );
        expect(
          find.text(
            l10n.settingsPreviewNeedsSwitchAndRow(l10n.displayAudioRows),
          ),
          findsOneWidget,
        );
        await tester.pumpWidget(const SizedBox());
        debugDefaultTargetPlatformOverride = null;
      },
    );

    testWidgets('Home reloading behind Settings leaves the rows below alone', (
      tester,
    ) async {
      tv();
      final prefs = GetIt.instance<UserPreferences>();
      await prefs.set(UserPreferences.displayAudioRows, true);
      await prefs.set(UserPreferences.displayGenresRows, true);
      await homeRows([HomeSectionType.audioAlbums, HomeSectionType.genres]);
      final viewModel = home([genres]);
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Audio Rows Sorting',
            prefKey: 'pref_audio_rows_sort_by',
          ),
        );
      addTearDown(controller.dispose);
      serve(controller, (_) async => audioRow(albums));
      await show(tester, controller);
      expect(find.text('Comedy'), findsOneWidget);

      // A Row Options change sends Home back to loading placeholders.
      when(() => viewModel.rows).thenReturn([
        const HomeRow(
          id: 'genres',
          title: 'Genres',
          rowType: HomeRowType.genres,
          isLoading: true,
        ),
      ]);
      controller.tryValue(
        'pref_audio_rows_sort_order',
        SortDirection.descending,
      );
      await show(tester, controller);
      expect(find.text('Comedy'), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets(
      'a tried sort keeps the old row up until the new one has loaded',
      (tester) async {
        tv();
        final prefs = GetIt.instance<UserPreferences>();
        await prefs.setHomeRows(_classicRows());
        await prefs.set(UserPreferences.displayAudioRows, true);
        await homeRows([HomeSectionType.audioAlbums]);
        home(const []);
        final newest = Completer<HomeRow>();
        final controller = SettingsPreviewController()
          ..focus(
            const SettingsPreviewEntry(
              title: 'Audio Rows Sorting',
              prefKey: 'pref_audio_rows_sort_by',
            ),
          );
        addTearDown(controller.dispose);
        serve(
          controller,
          (query) => query.sortBy == LibrarySortBy.dateAdded
              ? newest.future
              : Future.value(audioRow(albums)),
        );
        await show(tester, controller);
        expect(card(tester, 'Abyss').externalIsFocused, isTrue);

        controller.tryValue('pref_audio_rows_sort_by', LibrarySortBy.dateAdded);
        await show(tester, controller);
        // Still loading: the row on screen is the one for the saved sort.
        expect(card(tester, 'Abyss').externalIsFocused, isTrue);

        newest.complete(audioRow(albums.reversed.toList()));
        await show(tester, controller);
        // Every card moves at once, focus going to the new first one.
        expect(card(tester, 'Crest').externalIsFocused, isTrue);
        expect(card(tester, 'Abyss').externalIsFocused, isFalse);
        expect(
          tester.getTopLeft(find.widgetWithText(MediaCard, 'Bloom')).dx,
          lessThan(
            tester.getTopLeft(find.widgetWithText(MediaCard, 'Abyss')).dx,
          ),
        );
        await tester.pumpWidget(const SizedBox());
        debugDefaultTargetPlatformOverride = null;
      },
    );

    testWidgets(
      "nothing loads while the rows aren't shown or the server is out of reach",
      (tester) async {
        tv();
        final prefs = GetIt.instance<UserPreferences>();
        await prefs.set(UserPreferences.displayAudioRows, true);
        await homeRows([HomeSectionType.audioAlbums]);
        home(const []);
        final asked = <PreviewRowQuery>[];
        final controller = SettingsPreviewController()
          ..focus(
            const SettingsPreviewEntry(
              title: 'Clock',
              prefKey: 'pref_clock_behavior',
            ),
          );
        addTearDown(controller.dispose);
        serve(controller, (_) async => audioRow(albums), asked: asked);
        await show(tester, controller);
        expect(asked, isEmpty);

        final connectivity = _Connectivity();
        when(() => connectivity.canReachServer).thenReturn(false);
        GetIt.instance.registerSingleton<ConnectivityService>(connectivity);
        controller.focus(
          const SettingsPreviewEntry(
            title: 'Audio Rows Sorting',
            prefKey: 'pref_audio_rows_sort_by',
          ),
        );
        await show(tester, controller);
        expect(asked, isEmpty);
        expect(find.byType(MediaCard), findsNothing);
        await tester.pumpWidget(const SizedBox());
        debugDefaultTargetPlatformOverride = null;
      },
    );

    testWidgets('a sort saved without trying it shows its own order', (
      tester,
    ) async {
      tv();
      final prefs = GetIt.instance<UserPreferences>();
      await prefs.setHomeRows(_classicRows());
      await prefs.set(UserPreferences.displayAudioRows, true);
      await homeRows([HomeSectionType.audioAlbums]);
      // Home loaded the albums by name.
      home([audioRow(albums)]);
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Audio Rows Sorting',
            prefKey: 'pref_audio_rows_sort_by',
          ),
        );
      addTearDown(controller.dispose);
      serve(
        controller,
        (query) async => audioRow(
          query.sortBy == LibrarySortBy.dateAdded
              ? albums.reversed.toList()
              : albums,
        ),
      );
      await show(tester, controller);
      expect(card(tester, 'Abyss').externalIsFocused, isTrue);

      // A tap on a phone saves the option it picks without trying it first,
      // so Home's rows, loaded by name, are no answer for the new sort.
      await prefs.set(UserPreferences.audioRowsSortBy, LibrarySortBy.dateAdded);
      await show(tester, controller);
      expect(card(tester, 'Crest').externalIsFocused, isTrue);
      await tester.pumpWidget(const SizedBox());
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('the focused row waits for every audio row of a new sort', (
      tester,
    ) async {
      tv();
      final prefs = GetIt.instance<UserPreferences>();
      await prefs.setHomeRows(_classicRows());
      await prefs.set(UserPreferences.displayAudioRows, true);
      await homeRows([
        HomeSectionType.audioAlbums,
        HomeSectionType.audioArtists,
      ]);
      home(const []);
      final artists = [item('Zed', 'MusicArtist')];
      final albumsLoaded = Completer<HomeRow>();
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Audio Rows Sorting',
            prefKey: 'pref_audio_rows_sort_by',
          ),
        );
      addTearDown(controller.dispose);
      serve(
        controller,
        (query) => query.section == HomeSectionType.audioAlbums
            ? albumsLoaded.future
            : Future.value(
                HomeRow(
                  id: 'audioArtists',
                  title: 'Artists',
                  rowType: HomeRowType.audioArtists,
                  items: artists,
                  isAudio: true,
                ),
              ),
      );
      await show(tester, controller);
      // Artists came back first, but Albums comes first on Home, so nothing
      // is focused until it's in.
      expect(find.byType(MediaCard), findsNothing);

      albumsLoaded.complete(audioRow(albums));
      await show(tester, controller);
      expect(card(tester, 'Abyss').externalIsFocused, isTrue);
      expect(find.text('Zed'), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
      debugDefaultTargetPlatformOverride = null;
    });

    AggregatedItem watched(String name, Map<String, Object> userData) =>
        AggregatedItem(
          id: name,
          serverId: 'server',
          rawData: {
            'Id': name,
            'Name': name,
            'Type': 'Movie',
            'UserData': userData,
          },
        );

    testWidgets('a card setting shows Home from the first row it changes', (
      tester,
    ) async {
      tv();
      final prefs = GetIt.instance<UserPreferences>();
      await prefs.setHomeRows(_classicRows());
      await prefs.set(UserPreferences.displayGenresRows, true);
      await homeRows([HomeSectionType.genres, HomeSectionType.resume]);
      home([
        genres,
        HomeRow(
          id: 'resume',
          title: 'Continue Watching',
          rowType: HomeRowType.resume,
          items: [
            watched('Dune', {'PlayedPercentage': 40}),
          ],
        ),
      ]);
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Hide Watch Progress',
            prefKey: 'pref_hide_home_watch_progress',
          ),
        );
      addTearDown(controller.dispose);
      serve(controller, (_) async => throw StateError('Home has every row'));
      await show(tester, controller);

      // Genres comes first on Home, but the row with progress is the one
      // brought into focus.
      expect(card(tester, 'Dune').externalIsFocused, isTrue);
      expect(card(tester, 'Dune').playedPercentage, 40);
      expect(find.text('Comedy'), findsNothing);

      await prefs.set(UserPreferences.hideHomeWatchProgress, true);
      await show(tester, controller);
      expect(card(tester, 'Dune').playedPercentage, isNull);
      await tester.pumpWidget(const SizedBox());
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('a row setting brings its row into focus and follows Home '
        'reloading with it', (tester) async {
      tv();
      final prefs = GetIt.instance<UserPreferences>();
      await prefs.setHomeRows(_classicRows());
      await homeRows([HomeSectionType.resume, HomeSectionType.rewatch]);
      HomeRow rewatch(String name) => HomeRow(
        id: 'rewatch',
        title: 'Watch Again',
        rowType: HomeRowType.latestMedia,
        items: [item(name, 'Movie')],
      );
      final resume = HomeRow(
        id: 'resume',
        title: 'Continue Watching',
        rowType: HomeRowType.resume,
        items: [item('Dune', 'Movie')],
      );
      final viewModel = home([resume, rewatch('Alien')]);
      final heard = <VoidCallback>[];
      when(() => viewModel.addListener(any())).thenAnswer(
        (call) => heard.add(call.positionalArguments.first as VoidCallback),
      );
      void homeChanged() {
        for (final listener in heard) {
          listener();
        }
      }

      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Include Movies',
            prefKey: 'pref_rewatch_include_movies',
          ),
        );
      addTearDown(controller.dispose);
      serve(controller, (_) async => throw StateError('Home has every row'));
      await show(tester, controller);
      expect(card(tester, 'Alien').externalIsFocused, isTrue);

      // Saving it reloads Home, and the new rows only draw once it's done. The
      // preview can draw in between, with Home's old rows still there.
      await prefs.set(UserPreferences.rewatchIncludeMovies, false);
      await show(tester, controller);
      when(() => viewModel.isLoading).thenReturn(true);
      homeChanged();
      await show(tester, controller);
      expect(card(tester, 'Alien').externalIsFocused, isTrue);

      // Home says it's done with a merged Continue Watching still on its way.
      when(() => viewModel.isLoading).thenReturn(false);
      when(() => viewModel.rows).thenReturn([
        const HomeRow(
          id: 'resume',
          title: 'Continue Watching',
          rowType: HomeRowType.resume,
          isLoading: true,
        ),
        rewatch('Lost'),
      ]);
      homeChanged();
      await show(tester, controller);
      expect(card(tester, 'Alien').externalIsFocused, isTrue);

      when(() => viewModel.rows).thenReturn([resume, rewatch('Lost')]);
      homeChanged();
      for (var i = 0; i < 4; i++) {
        await tester.pump(const Duration(milliseconds: 200));
      }
      expect(card(tester, 'Lost').externalIsFocused, isTrue);
      await tester.pumpWidget(const SizedBox());
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('Recently Released Series Type brings up the shows row', (
      tester,
    ) async {
      tv();
      final prefs = GetIt.instance<UserPreferences>();
      await prefs.setHomeRows(_classicRows());
      await homeRows([HomeSectionType.recentlyReleased]);
      HomeRow released(String library, AggregatedItem item) => HomeRow(
        id: 'recently_released_$library',
        title: 'Recently Released $library',
        rowType: HomeRowType.recentlyReleased,
        items: [item],
      );
      home([
        released('movies', item('Dune', 'Movie')),
        released('shows', item('Lost', 'Series')),
      ]);
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Series Type',
            prefKey: 'recently_released_series_type',
          ),
        );
      addTearDown(controller.dispose);
      serve(controller, (_) async => throw StateError('Home has every row'));
      await show(tester, controller);
      expect(card(tester, 'Lost').externalIsFocused, isTrue);
      await tester.pumpWidget(const SizedBox());
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('Watched Indicators picks a row with a check mark and a count '
        'on screen', (tester) async {
      tv();
      final prefs = GetIt.instance<UserPreferences>();
      await prefs.setHomeRows(_classicRows());
      await homeRows([HomeSectionType.resume, HomeSectionType.nextUp]);
      home([
        HomeRow(
          id: 'resume',
          title: 'Continue Watching',
          rowType: HomeRowType.resume,
          items: [
            for (var i = 0; i < 12; i++) item('Plain $i', 'Movie'),
            watched('Far Off', {'Played': true}),
          ],
        ),
        HomeRow(
          id: 'nextUp',
          title: 'Next Up',
          rowType: HomeRowType.nextUp,
          items: [
            watched('Seen', {'Played': true}),
            watched('Started', {'UnplayedItemCount': 3}),
          ],
        ),
      ]);
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Watched Indicators',
            prefKey: 'pref_watched_indicator_behavior',
          ),
        );
      addTearDown(controller.dispose);
      serve(controller, (_) async => throw StateError('Home has every row'));
      await show(tester, controller);
      expect(card(tester, 'Seen').externalIsFocused, isTrue);
      await tester.pumpWidget(const SizedBox());
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('Watching on MDBList draws no labels under its cards, as on '
        'Home', (tester) async {
      tv();
      await GetIt.instance<UserPreferences>().setHomeRows(_modernRows);
      await homeRows([HomeSectionType.mdblistWatchingNow]);
      home([
        HomeRow(
          id: 'mdblist_watching_now',
          title: 'Watching on MDBList',
          rowType: HomeRowType.pluginDynamic,
          items: [item('Scene', 'Movie')],
        ),
      ]);
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Row Padding',
            prefKey: 'pref_modern_home_rows_padding',
          ),
        );
      addTearDown(controller.dispose);
      serve(controller, (_) async => throw StateError('Home has every row'));
      await show(tester, controller);

      expect(find.byType(MediaCard), findsOneWidget);
      expect(find.text('Scene'), findsNothing);
      await tester.pumpWidget(const SizedBox());
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('a phone grows the first Modern card the way a tap does', (
      tester,
    ) async {
      tv();
      PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
      usePreviewScreenOf(InterfaceLayout.phone);
      final prefs = GetIt.instance<UserPreferences>();
      await prefs.setHomeRows(_modernRows);
      await prefs.set(UserPreferences.posterSize, PosterSize.extraLarge);
      await homeRows([HomeSectionType.resume]);
      home([
        HomeRow(
          id: 'resume',
          title: 'Continue Watching',
          rowType: HomeRowType.resume,
          items: [watched('Dune', {}), watched('Arrival', {})],
        ),
      ]);
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Row Padding',
            prefKey: 'pref_modern_home_rows_padding',
          ),
        );
      addTearDown(controller.dispose);
      serve(controller, (_) async => throw StateError('Home has every row'));
      await show(tester, controller);

      // Grown at Extra Large the card would be wider than the phone, so it
      // stops at the row's width as on Home.
      final dune = card(tester, 'Dune');
      expect(dune.externalIsFocused, isTrue);
      expect(dune.width, setupPreviewSize().width - 32);
      expect(dune.aspectRatio, greaterThan(1));
      expect(card(tester, 'Arrival').externalIsFocused, isFalse);

      // A phone's Classic cards never show focus.
      await prefs.setHomeRows(_classicRows());
      await show(tester, controller);
      expect(
        tester
            .widgetList<MediaCard>(find.byType(MediaCard))
            .where((card) => card.externalIsFocused == true),
        isEmpty,
      );
      expect(find.text('Dune'), findsOneWidget);
      await tester.pumpWidget(const SizedBox());
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('a row\'s image type being tried draws on that row', (
      tester,
    ) async {
      tv();
      final prefs = GetIt.instance<UserPreferences>();
      await prefs.setHomeRows(_classicRows());
      await homeRows([HomeSectionType.resume]);
      home([
        HomeRow(
          id: 'resume',
          title: 'Continue Watching',
          rowType: HomeRowType.resume,
          items: [watched('Dune', const {})],
        ),
      ]);
      final key = homeRowsPreviewKey(_row(HomeSectionType.resume), 'imageType');
      HomeRowsSettings trying(ImageType type) => prefs.homeRowsSettings
          .withRow(_row(HomeSectionType.resume), HomeRowEntry(imageType: type));
      final controller = SettingsPreviewController()
        ..focus(SettingsPreviewEntry(title: 'Image Type', prefKey: key))
        ..tryValue(key, trying(ImageType.poster));
      addTearDown(controller.dispose);
      expect(controller.scene, SettingsPreviewScene.home);
      serve(controller, (_) async => throw StateError('Home has every row'));
      await show(tester, controller);
      expect(card(tester, 'Dune').aspectRatio, lessThan(1));

      controller.tryValue(key, trying(ImageType.thumb));
      await show(tester, controller);
      expect(card(tester, 'Dune').aspectRatio, greaterThan(1));
      await tester.pumpWidget(const SizedBox());
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('a Recently Added row type being tried brings that row '
        'into focus and draws it as Carousel', (tester) async {
      tv();
      final prefs = GetIt.instance<UserPreferences>();
      await prefs.setHomeRows(_classicRows());
      await homeRows([HomeSectionType.resume, HomeSectionType.latestMedia]);
      home([
        HomeRow(
          id: 'resume',
          title: 'Continue Watching',
          rowType: HomeRowType.resume,
          items: [watched('Dune', const {})],
        ),
        // Recently Added makes a row for each library from one section.
        HomeRow(
          id: 'latest_movies',
          title: 'Recently Added in Movies',
          rowType: HomeRowType.latestMedia,
          items: [item('Arrival', 'Movie')],
        ),
        HomeRow(
          id: 'latest_shows',
          title: 'Recently Added in Shows',
          rowType: HomeRowType.latestMedia,
          items: [item('Severance', 'Series')],
        ),
      ]);
      final key = homeRowsPreviewKey(_row(HomeSectionType.latestMedia), 'type');
      final controller = SettingsPreviewController()
        ..focus(SettingsPreviewEntry(title: 'Row Type', prefKey: key))
        ..tryValue(
          key,
          prefs.homeRowsSettings.withRow(
            _row(HomeSectionType.latestMedia),
            const HomeRowEntry(type: HomeRowKind.carousel),
          ),
        );
      addTearDown(controller.dispose);
      expect(controller.scene, SettingsPreviewScene.home);
      serve(controller, (_) async => throw StateError('Home has every row'));
      await show(tester, controller);

      // The first Recently Added row is in focus, both Recently Added rows
      // draw as Carousel with a panel for their first card, and the row
      // above is out of view.
      expect(
        tester
            .widgetList<CarouselPanel>(find.byType(CarouselPanel))
            .map((panel) => panel.item.name),
        ['Arrival', 'Severance'],
      );
      expect(find.widgetWithText(MediaCard, 'Arrival'), findsNothing);
      expect(find.text('Dune'), findsNothing);

      // A Continue Watching type leaves Recently Added on Classic.
      controller.tryValue(
        key,
        prefs.homeRowsSettings.withRow(
          _row(HomeSectionType.resume),
          const HomeRowEntry(type: HomeRowKind.carousel),
        ),
      );
      await show(tester, controller);
      // A focused Classic card scrolls its title, so the title shows twice.
      expect(
        tester
            .widget<MediaCard>(find.widgetWithText(MediaCard, 'Arrival').first)
            .externalIsFocused,
        isTrue,
      );
      expect(find.byType(CarouselPanel), findsNothing);
      await tester.pumpWidget(const SizedBox());
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('a Favorites sort being tried loads the favorites in it', (
      tester,
    ) async {
      tv();
      final prefs = GetIt.instance<UserPreferences>();
      await prefs.setHomeRows(_classicRows());
      await prefs.set(UserPreferences.displayFavoritesRows, true);
      await homeRows([HomeSectionType.favoriteMovies]);
      home(const []);
      final controller = SettingsPreviewController()
        ..focus(
          const SettingsPreviewEntry(
            title: 'Favorites Sort',
            prefKey: 'pref_favorites_row_sort_by',
          ),
        )
        ..tryValue('pref_favorites_row_sort_by', LibrarySortBy.dateAdded);
      addTearDown(controller.dispose);
      final asked = <PreviewRowQuery>[];
      serve(
        controller,
        (query) async => HomeRow(
          id: 'favoriteMovies',
          title: 'Favorite Movies',
          rowType: HomeRowType.favorites,
          items: [item('Sorted by ${query.sortBy.name}', 'Movie')],
        ),
        asked: asked,
      );
      await show(tester, controller);
      expect(asked.single.section, HomeSectionType.favoriteMovies);
      expect(asked.single.sortBy, LibrarySortBy.dateAdded);
      // Without artwork the card writes its title over the art and under it.
      final sorted = find.widgetWithText(MediaCard, 'Sorted by dateAdded');
      expect(tester.widget<MediaCard>(sorted.first).externalIsFocused, isTrue);
      await tester.pumpWidget(const SizedBox());
      debugDefaultTargetPlatformOverride = null;
    });
  });
}
