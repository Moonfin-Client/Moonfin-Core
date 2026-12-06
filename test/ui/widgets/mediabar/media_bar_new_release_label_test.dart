import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/media_bar_slide_item.dart';
import 'package:moonfin/data/repositories/media_bar_repository.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/widgets/mediabar/media_bar_new_release_label.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Client extends Mock implements MediaServerClient {}

class _ItemsApi extends Mock implements ItemsApi {}

class _ImageApi extends Mock implements ImageApi {}

class _UserViewsApi extends Mock implements UserViewsApi {}

Widget _wrap(Widget child) => MaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  home: Scaffold(body: child),
);

void main() {
  tearDown(() => GetIt.instance.reset());

  group('MediaBarNewReleaseLine', () {
    testWidgets('renders singular New Episode and seasonEpisodeLabel', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          const MediaBarNewReleaseLine(
            release: MediaBarNewReleaseInfo(
              kind: MediaBarNewRelease.newEpisodes,
              season: 4,
              episode: 3,
              episodeCount: 1,
            ),
          ),
        ),
      );
      expect(find.text('NEW EPISODE'), findsOneWidget);
      expect(find.text('S4 E3'), findsOneWidget);
    });

    testWidgets('renders plural New Episodes and contiguous episode range', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          const MediaBarNewReleaseLine(
            release: MediaBarNewReleaseInfo(
              kind: MediaBarNewRelease.newEpisodes,
              season: 4,
              episode: 3,
              firstEpisode: 1,
              episodeCount: 3,
            ),
          ),
        ),
      );
      expect(find.text('NEW EPISODES'), findsOneWidget);
      expect(find.text('S4 E1–3'), findsOneWidget);
    });

    testWidgets(
      'keeps trailing episode unit inside range for zh_Hant locale',
      (tester) async {
        await tester.pumpWidget(
          const MaterialApp(
            locale: Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: MediaBarNewReleaseLine(
                release: MediaBarNewReleaseInfo(
                  kind: MediaBarNewRelease.newEpisodes,
                  season: 4,
                  episode: 3,
                  firstEpisode: 1,
                  episodeCount: 3,
                ),
              ),
            ),
          ),
        );
        expect(find.text('第4季 第1–3集'), findsOneWidget);
      },
    );

    testWidgets('renders season count for unstarted multi-season series', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          const MediaBarNewReleaseLine(
            release: MediaBarNewReleaseInfo(
              kind: MediaBarNewRelease.newEpisodes,
              season: 2,
              episode: 10,
              episodeCount: 1,
              seasonCount: 2,
            ),
          ),
        ),
      );
      expect(find.text('NEW EPISODES'), findsOneWidget);
      expect(find.text('2 Seasons'), findsOneWidget);
    });

    testWidgets(
      'keeps plural New Episodes for pre-upgrade cached entries missing episodeCount',
      (tester) async {
        final legacy = MediaBarNewReleaseInfo.fromJson(const {
          'kind': 'newEpisodes',
          'season': 2,
          'episode': 5,
        })!;
        await tester.pumpWidget(
          _wrap(MediaBarNewReleaseLine(release: legacy)),
        );
        expect(find.text('NEW EPISODES'), findsOneWidget);
        expect(find.text('S2 E5'), findsOneWidget);
      },
    );
  });

  group('loadNewReleases unstarted multi-season check', () {
    test(
      'annotates unstarted multi-season shows only, keeps kind newEpisodes, and skips single-season shows',
      () async {
        SharedPreferences.setMockInitialValues({});
        final store = PreferenceStore();
        await store.init();
        final prefs = UserPreferences(store);
        await prefs.set(UserPreferences.pluginSyncEnabled, false);
        // Untick New Series to verify unstarted shows never lose their label.
        await prefs.set(
          UserPreferences.mediaBarNewReleaseKinds,
          UserPreferences.mediaBarNewEpisodes,
        );

        final recentDate = DateTime.now()
            .toUtc()
            .subtract(const Duration(days: 2))
            .toIso8601String();
        final requestedCountIds = <List<String>>[];
        final requestedCountFields = <String?>[];

        final items = _ItemsApi();
        when(
          () => items.getItems(
            includeItemTypes: any(named: 'includeItemTypes'),
            ids: any(named: 'ids'),
            sortBy: any(named: 'sortBy'),
            sortOrder: any(named: 'sortOrder'),
            recursive: any(named: 'recursive'),
            collapseBoxSetItems: any(named: 'collapseBoxSetItems'),
            parentId: any(named: 'parentId'),
            startIndex: any(named: 'startIndex'),
            limit: any(named: 'limit'),
            fields: any(named: 'fields'),
            enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
            enableImageTypes: any(named: 'enableImageTypes'),
            minPremiereDate: any(named: 'minPremiereDate'),
            filters: any(named: 'filters'),
          ),
        ).thenAnswer((invocation) async {
          final args = invocation.namedArguments;
          final ids = args[#ids] as List<String>?;
          if (ids != null) {
            requestedCountIds.add(ids);
            requestedCountFields.add(args[#fields] as String?);
            return {
              'Items': [
                {
                  'Id': 'unstarted-multi',
                  'RecursiveItemCount': 20,
                  'UserData': {'Played': false, 'UnplayedItemCount': 20},
                },
                {
                  'Id': 'started-multi',
                  'RecursiveItemCount': 20,
                  'UserData': {'Played': false, 'UnplayedItemCount': 5},
                },
                {
                  'Id': 'in-progress-multi',
                  'RecursiveItemCount': 20,
                  'UserData': {
                    'Played': false,
                    'UnplayedItemCount': 20,
                    'LastPlayedDate': '2026-12-01T12:00:00Z',
                  },
                },
              ],
            };
          }
          final parentId = args[#parentId] as String?;
          return {
            'Items': [
              {
                'Id': '$parentId-ep',
                'Type': 'Episode',
                'SeriesId': parentId,
                'SeasonId': '$parentId-s2',
                'ParentIndexNumber': parentId == 'single-season' ? 1 : 2,
                'IndexNumber': 10,
                'PremiereDate': recentDate,
                'LocationType': 'FileSystem',
              },
            ],
          };
        });

        final client = _Client();
        when(() => client.itemsApi).thenReturn(items);
        when(() => client.imageApi).thenReturn(_ImageApi());
        when(() => client.userViewsApi).thenReturn(_UserViewsApi());
        when(() => client.baseUrl).thenReturn('http://server');
        when(() => client.userId).thenReturn('user');

        final repo = MediaBarRepository(client, prefs);
        GetIt.instance.registerSingleton<MediaBarRepository>(repo);

        final slides = [
          const MediaBarSlideItem(
            itemId: 'unstarted-multi',
            serverId: 'server',
            title: 'Unstarted Multi',
            itemType: 'Series',
            childCount: 2,
          ),
          const MediaBarSlideItem(
            itemId: 'started-multi',
            serverId: 'server',
            title: 'Started Multi',
            itemType: 'Series',
            childCount: 2,
          ),
          const MediaBarSlideItem(
            itemId: 'in-progress-multi',
            serverId: 'server',
            title: 'In Progress Multi',
            itemType: 'Series',
            childCount: 2,
          ),
          const MediaBarSlideItem(
            itemId: 'single-season',
            serverId: 'server',
            title: 'Single Season',
            itemType: 'Series',
            childCount: 1,
          ),
        ];

        final releases = await repo.loadNewReleases(slides);

        // Single batched request with RecursiveItemCount,UserData (for Emby LastPlayedDate).
        expect(requestedCountIds, hasLength(1));
        expect(requestedCountFields, ['RecursiveItemCount,UserData']);
        expect(
          requestedCountIds.single,
          unorderedEquals([
            'unstarted-multi',
            'started-multi',
            'in-progress-multi',
          ]),
        );

        // Unstarted multi-season: gets seasonCount: 2, stays kind: newEpisodes.
        expect(
          releases['unstarted-multi']?.kind,
          MediaBarNewRelease.newEpisodes,
        );
        expect(releases['unstarted-multi']?.seasonCount, 2);

        // Started multi-season: keeps episode label (no seasonCount).
        expect(releases['started-multi']?.seasonCount, isNull);
        expect(releases['started-multi']?.episode, 10);

        // In-progress multi-season (LastPlayedDate set): treated as started.
        expect(releases['in-progress-multi']?.seasonCount, isNull);
        expect(releases['in-progress-multi']?.episode, 10);

        // Single-season: stays visible even with New Series unticked.
        expect(
          releases['single-season']?.kind,
          MediaBarNewRelease.newEpisodes,
        );
        expect(releases['single-season']?.seasonCount, isNull);
        expect(releases['single-season']?.episode, 10);
      },
    );
  });
}
