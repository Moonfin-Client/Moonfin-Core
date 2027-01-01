import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/database/offline_database.dart';
import 'package:moonfin/data/providers/offline_providers.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/downloads/saved_show_screen.dart';
import 'package:moonfin/ui/screens/downloads/widgets/saved_media_row.dart';
import 'package:moonfin/ui/widgets/settings/settings_panel.dart';
import 'package:moonfin/ui/widgets/sliding_pill_tabs.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:shared_preferences/shared_preferences.dart';

DownloadedItem _episode(
  String id, {
  required int season,
  required int episode,
  String name = '',
  int bytes = 1000,
}) => DownloadedItem(
  itemId: id,
  serverId: 's1',
  type: 'Episode',
  name: name.isEmpty ? id : name,
  localFilePath: '/tmp/$id.mkv',
  metadataJson: '{}',
  downloadStatus: 2,
  downloadProgress: 1.0,
  fileSizeBytes: bytes,
  playbackPositionTicks: 0,
  progressSynced: true,
  qualityPreset: 'original',
  downloadSource: 'manual',
  seriesId: 'bb',
  seasonId: 'bb-s$season',
  seriesName: 'Breaking Bad',
  seasonName: 'Season $season',
  indexNumber: episode,
  parentIndexNumber: season,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    await GetIt.instance.reset();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
  });

  tearDown(() async {
    PlatformDetection.setTvMode(false);
    await GetIt.instance.reset();
  });

  Future<void> pumpShow(
    WidgetTester tester,
    List<DownloadedItem> episodes, {
    Stream<List<DownloadedItem>>? changes,
  }) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          downloadedEpisodesProvider(
            'bb',
          ).overrideWith((_) => changes ?? Stream.value(episodes)),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const SavedShowScreen(seriesId: 'bb', title: 'Breaking Bad'),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('episodes group into seasons and the first season shows', (
    tester,
  ) async {
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));
    await pumpShow(tester, [
      _episode('e1', season: 1, episode: 1, name: 'Pilot'),
      _episode('e2', season: 1, episode: 2, name: "Cat's in the Bag..."),
      _episode('e3', season: 2, episode: 1, name: 'Seven Thirty-Seven'),
    ]);

    expect(find.text(l10n.seasonNumber(1)), findsOneWidget);
    expect(find.text(l10n.seasonNumber(2)), findsOneWidget);

    // Only the selected season's episodes are listed.
    expect(find.byType(SavedMediaRow), findsNWidgets(2));
    expect(find.text('Pilot'), findsOneWidget);
    expect(find.text('Seven Thirty-Seven'), findsNothing);
  });

  testWidgets('switching season swaps the episode list', (tester) async {
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));
    await pumpShow(tester, [
      _episode('e1', season: 1, episode: 1, name: 'Pilot'),
      _episode('e3', season: 2, episode: 1, name: 'Seven Thirty-Seven'),
    ]);

    await tester.tap(find.text(l10n.seasonNumber(2)));
    await tester.pumpAndSettle();

    expect(find.text('Seven Thirty-Seven'), findsOneWidget);
    expect(find.text('Pilot'), findsNothing);
  });

  testWidgets('the open season stays open as others come and go', (
    tester,
  ) async {
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));
    final first = _episode('e1', season: 1, episode: 1);
    final second = _episode('e2', season: 2, episode: 1);
    final third = _episode('e3', season: 3, episode: 1);
    final changes = StreamController<List<DownloadedItem>>();
    addTearDown(changes.close);
    String openSeason() {
      final tabs = tester.widget<SlidingPillTabs>(find.byType(SlidingPillTabs));
      return tabs.labels[tabs.selectedIndex];
    }

    changes.add([second]);
    await pumpShow(tester, const [], changes: changes.stream);

    changes.add([first, second, third]);
    await tester.pumpAndSettle();
    expect(openSeason(), l10n.seasonNumber(2));

    changes.add([second, third]);
    await tester.pumpAndSettle();
    expect(openSeason(), l10n.seasonNumber(2));

    // With the open season gone, the one after it takes over.
    changes.add([first, third]);
    await tester.pumpAndSettle();
    expect(openSeason(), l10n.seasonNumber(3));
  });

  testWidgets('a show with one season shows no season tabs', (tester) async {
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));
    await pumpShow(tester, [
      _episode('e1', season: 1, episode: 1, name: 'Pilot'),
      _episode('e2', season: 1, episode: 2, name: "Cat's in the Bag..."),
    ]);

    expect(find.text(l10n.seasonNumber(1)), findsNothing);
    expect(find.byType(SavedMediaRow), findsNWidgets(2));
  });

  testWidgets('season zero reads as Specials', (tester) async {
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));
    await pumpShow(tester, [
      _episode('e0', season: 0, episode: 1, name: 'Minisode'),
      _episode('e1', season: 1, episode: 1, name: 'Pilot'),
    ]);

    expect(find.text(l10n.specials), findsOneWidget);
  });

  testWidgets('the header counts every saved episode, not just this season', (
    tester,
  ) async {
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));
    await pumpShow(tester, [
      _episode('e1', season: 1, episode: 1),
      _episode('e2', season: 1, episode: 2),
      _episode('e3', season: 2, episode: 1),
    ]);

    expect(
      find.textContaining(l10n.episodeCount(3)),
      findsOneWidget,
      reason: 'the show header summarises the whole show',
    );
  });

  testWidgets('an episode inside its show drops the redundant show name', (
    tester,
  ) async {
    await pumpShow(tester, [
      _episode('e1', season: 1, episode: 1, name: 'Pilot'),
    ]);

    // The show name is already the heading here.
    expect(find.text('S1:E1 • Original'), findsOneWidget);
    expect(find.text('Breaking Bad • S1:E1'), findsNothing);
  });

  // The episode row that holds focus, read off its title.
  String? focusedEpisode() {
    final row = FocusManager.instance.primaryFocus?.context
        ?.findAncestorWidgetOfExactType<SavedMediaRow>();
    return row?.title;
  }

  testWidgets('on TV up and down reach the first episode', (tester) async {
    PlatformDetection.setTvMode(true);
    await pumpShow(tester, [
      _episode('e1', season: 1, episode: 1, name: 'Pilot'),
      _episode('e2', season: 1, episode: 2, name: 'Second'),
      _episode('e3', season: 2, episode: 1, name: 'Seven Thirty-Seven'),
    ]);
    // Initial focus retries on a short timer until the row attaches.
    await tester.pump(const Duration(seconds: 1));
    expect(focusedEpisode(), 'Pilot');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(focusedEpisode(), 'Second');

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(focusedEpisode(), 'Pilot');

    // Up to the season tabs, then Down back to episode 1.
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
    await tester.pumpAndSettle();
    expect(focusedEpisode(), isNull);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(focusedEpisode(), 'Pilot');
  });

  // Opens the show the way the Downloads list does.
  Future<void> openFromList(
    WidgetTester tester,
    List<DownloadedItem> episodes,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          downloadedEpisodesProvider(
            'bb',
          ).overrideWith((_) => Stream.value(episodes)),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          // The list doesn't load the episodes, so the show opens while they
          // are still being read and must not close itself.
          home: Builder(
            builder: (context) => TextButton(
              autofocus: true,
              onPressed: () => context.pushSettingsScreen(
                const SavedShowScreen(seriesId: 'bb', title: 'Breaking Bad'),
                autofocus: false,
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    // Initial focus retries on a short timer until the row attaches.
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Pilot'), findsOneWidget);
  }

  testWidgets('on TV the first episode takes focus on open', (tester) async {
    PlatformDetection.setTvMode(true);
    await openFromList(tester, [
      _episode('e1', season: 1, episode: 1, name: 'Pilot'),
    ]);

    expect(focusedEpisode(), 'Pilot');
  });

  testWidgets('off TV no control in the show starts out focused', (
    tester,
  ) async {
    await openFromList(tester, [
      _episode('e1', season: 1, episode: 1, name: 'Pilot'),
      _episode('e2', season: 1, episode: 2, name: 'Second'),
    ]);

    // A focused control draws a ring or a white fill, which looks stuck under
    // a mouse. The back arrow and the last row's menu button both used to.
    final focused = FocusManager.instance.primaryFocus;
    final insideShow =
        focused?.context?.findAncestorWidgetOfExactType<SavedShowScreen>() !=
        null;
    expect(
      insideShow && focused is! FocusScopeNode,
      isFalse,
      reason: 'focused: ${focused?.debugLabel}',
    );
  });
}
