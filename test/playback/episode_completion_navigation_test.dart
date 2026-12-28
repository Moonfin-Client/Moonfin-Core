import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/playback/episode_completion_navigation.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/ui/navigation/destinations.dart';

const _ep1 = AggregatedItem(
  id: 'ep-1',
  serverId: 'srv-1',
  rawData: {'Id': 'ep-1', 'Type': 'Episode'},
);

const _ep2 = AggregatedItem(
  id: 'ep-2',
  serverId: 'srv-1',
  rawData: {'Id': 'ep-2', 'Type': 'Episode'},
);

const _movie = AggregatedItem(
  id: 'mov-1',
  serverId: 'srv-1',
  rawData: {'Id': 'mov-1', 'Type': 'Movie'},
);

void main() {
  group('resolveEpisodeCompletionTarget', () {
    test(
      'returns nextItem when completed, autoplay is off, behavior is nextEpisode, and both are distinct episodes',
      () {
        final target = resolveEpisodeCompletionTarget(
          autoplayNextEpisode: false,
          behavior: EpisodeCompletionBehavior.nextEpisode,
          currentItem: _ep1,
          nextItem: _ep2,
          completed: true,
        );

        expect(target, same(_ep2));
      },
    );

    test('returns null when playback did not complete (manual back exit)', () {
      expect(
        resolveEpisodeCompletionTarget(
          autoplayNextEpisode: false,
          behavior: EpisodeCompletionBehavior.nextEpisode,
          currentItem: _ep1,
          nextItem: _ep2,
          completed: false,
        ),
        isNull,
      );
    });

    test('returns null when autoplayNextEpisode is enabled', () {
      expect(
        resolveEpisodeCompletionTarget(
          autoplayNextEpisode: true,
          behavior: EpisodeCompletionBehavior.nextEpisode,
          currentItem: _ep1,
          nextItem: _ep2,
          completed: true,
        ),
        isNull,
      );
    });

    test('returns null when behavior is episodeDetails', () {
      expect(
        resolveEpisodeCompletionTarget(
          autoplayNextEpisode: false,
          behavior: EpisodeCompletionBehavior.episodeDetails,
          currentItem: _ep1,
          nextItem: _ep2,
          completed: true,
        ),
        isNull,
      );
    });

    test('returns null when currentItem is not an Episode AggregatedItem', () {
      const untyped = AggregatedItem(
        id: 'ep-1',
        serverId: 'srv-1',
        rawData: {'Id': 'ep-1'},
      );
      for (final current in <Object?>[
        null,
        _movie,
        untyped,
        const <String, dynamic>{'Id': 'ep-1', 'Type': 'Episode'},
        'ep-1',
      ]) {
        expect(
          resolveEpisodeCompletionTarget(
            autoplayNextEpisode: false,
            behavior: EpisodeCompletionBehavior.nextEpisode,
            currentItem: current,
            nextItem: _ep2,
            completed: true,
          ),
          isNull,
          reason: 'currentItem=$current should yield null',
        );
      }
    });

    test(
      'returns null when nextItem is missing, non-Episode, non-AggregatedItem, empty id, or same id as current',
      () {
        const emptyIdEp = AggregatedItem(
          id: '',
          serverId: 'srv-1',
          rawData: {'Id': '', 'Type': 'Episode'},
        );
        const sameIdEp = AggregatedItem(
          id: 'ep-1',
          serverId: 'srv-1',
          rawData: {'Id': 'ep-1', 'Type': 'Episode'},
        );
        const virtualUnairedEp = AggregatedItem(
          id: 'ep-3',
          serverId: 'srv-1',
          rawData: {
            'Id': 'ep-3',
            'Type': 'Episode',
            'LocationType': 'Virtual',
          },
        );
        for (final next in <Object?>[
          null,
          _movie,
          const <String, dynamic>{'Id': 'ep-2', 'Type': 'Episode'},
          'ep-2',
          emptyIdEp,
          sameIdEp,
          virtualUnairedEp,
        ]) {
          expect(
            resolveEpisodeCompletionTarget(
              autoplayNextEpisode: false,
              behavior: EpisodeCompletionBehavior.nextEpisode,
              currentItem: _ep1,
              nextItem: next,
              completed: true,
            ),
            isNull,
            reason: 'nextItem=$next should yield null',
          );
        }
        expect(
          resolveEpisodeCompletionTarget(
            autoplayNextEpisode: false,
            behavior: EpisodeCompletionBehavior.nextEpisode,
            currentItem: _ep1,
            nextItem: const AggregatedItem(
              id: 'ep-1',
              serverId: 'srv-2',
              rawData: {'Id': 'ep-1', 'Type': 'Episode'},
            ),
            completed: true,
          ),
          isNotNull,
          reason: 'same id on a different server is a distinct episode',
        );
      },
    );
  });

  group('exitPlayerRoute', () {
    testWidgets('simply pops back to the previous route when nextEpisode is null', (
      tester,
    ) async {
      final router = _buildRouter(
        onExit: (context) => exitPlayerRoute(
          context,
          finishedEpisode: _ep1,
          nextEpisode: null,
        ),
      );
      addTearDown(router.dispose);

      await tester.pumpWidget(MaterialApp.router(routerConfig: router));
      router.push(Destinations.item(_ep1.id, serverId: _ep1.serverId));
      await tester.pumpAndSettle();
      router.push(Destinations.videoPlayer);
      await tester.pumpAndSettle();
      expect(find.text('player'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('exit-player')));
      await tester.pumpAndSettle();
      expect(find.text('item:ep-1|server:srv-1'), findsOneWidget);

      router.pop();
      await tester.pumpAndSettle();
      expect(find.text('home'), findsOneWidget);
    });

    testWidgets(
      'replaces completed episode detail route (with query params) with next episode',
      (tester) async {
        final router = _buildRouter(
          onExit: (context) => exitPlayerRoute(
            context,
            finishedEpisode: _ep1,
            nextEpisode: _ep2,
          ),
        );
        addTearDown(router.dispose);

        await tester.pumpWidget(MaterialApp.router(routerConfig: router));
        router.push(Destinations.item('series-1', serverId: 'srv-1'));
        await tester.pumpAndSettle();
        router.push(Destinations.item(_ep1.id, serverId: _ep1.serverId));
        await tester.pumpAndSettle();
        router.push(Destinations.videoPlayer);
        await tester.pumpAndSettle();
        expect(find.text('player'), findsOneWidget);

        await tester.tap(find.byKey(const ValueKey('exit-player')));
        await tester.pumpAndSettle();
        expect(find.text('item:ep-2|server:srv-1'), findsOneWidget);

        // Back returns to the parent series route instead of stacking ep-1.
        router.pop();
        await tester.pumpAndSettle();
        expect(find.text('item:series-1|server:srv-1'), findsOneWidget);
      },
    );

    testWidgets(
      'replaces completed episode detail route (without query params) with next episode',
      (tester) async {
        final router = _buildRouter(
          onExit: (context) => exitPlayerRoute(
            context,
            finishedEpisode: _ep1,
            nextEpisode: _ep2,
          ),
        );
        addTearDown(router.dispose);

        await tester.pumpWidget(MaterialApp.router(routerConfig: router));
        router.push('/item/${_ep1.id}');
        await tester.pumpAndSettle();
        router.push(Destinations.videoPlayer);
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const ValueKey('exit-player')));
        await tester.pumpAndSettle();
        expect(find.text('item:ep-2|server:srv-1'), findsOneWidget);

        // Back returns directly to home instead of the completed ep-1 route.
        router.pop();
        await tester.pumpAndSettle();
        expect(find.text('home'), findsOneWidget);
      },
    );

    testWidgets(
      'pushes next episode on top of /home when player was launched from home',
      (tester) async {
        final router = _buildRouter(
          onExit: (context) => exitPlayerRoute(
            context,
            finishedEpisode: _ep1,
            nextEpisode: _ep2,
          ),
        );
        addTearDown(router.dispose);

        await tester.pumpWidget(MaterialApp.router(routerConfig: router));
        router.push(Destinations.videoPlayer);
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const ValueKey('exit-player')));
        await tester.pumpAndSettle();
        expect(find.text('item:ep-2|server:srv-1'), findsOneWidget);

        router.pop();
        await tester.pumpAndSettle();
        expect(find.text('home'), findsOneWidget);
      },
    );

    testWidgets(
      'pushes next episode on top of a different item route (e.g. series detail)',
      (tester) async {
        final router = _buildRouter(
          onExit: (context) => exitPlayerRoute(
            context,
            finishedEpisode: _ep1,
            nextEpisode: _ep2,
          ),
        );
        addTearDown(router.dispose);

        await tester.pumpWidget(MaterialApp.router(routerConfig: router));
        router.push(Destinations.item('series-1', serverId: 'srv-1'));
        await tester.pumpAndSettle();
        router.push(Destinations.videoPlayer);
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const ValueKey('exit-player')));
        await tester.pumpAndSettle();
        expect(find.text('item:ep-2|server:srv-1'), findsOneWidget);

        router.pop();
        await tester.pumpAndSettle();
        expect(find.text('item:series-1|server:srv-1'), findsOneWidget);
      },
    );

    testWidgets(
      'preserves seasonContext when navigating to an inlined special',
      (tester) async {
        const regularEp = AggregatedItem(
          id: 'ep-reg',
          serverId: 'srv-1',
          rawData: {
            'Id': 'ep-reg',
            'Type': 'Episode',
            'ParentIndexNumber': 2,
            'SeasonId': 'season-2',
          },
        );
        const special1 = AggregatedItem(
          id: 'ep-sp1',
          serverId: 'srv-1',
          rawData: {
            'Id': 'ep-sp1',
            'Type': 'Episode',
            'ParentIndexNumber': 0,
            'SeasonId': 'season-0',
          },
        );
        const special2 = AggregatedItem(
          id: 'ep-sp2',
          serverId: 'srv-1',
          rawData: {
            'Id': 'ep-sp2',
            'Type': 'Episode',
            'ParentIndexNumber': 0,
            'SeasonId': 'season-0',
          },
        );

        var finished = regularEp;
        var next = special1;
        final router = _buildRouter(
          onExit: (context) => exitPlayerRoute(
            context,
            finishedEpisode: finished,
            nextEpisode: next,
          ),
        );
        addTearDown(router.dispose);

        await tester.pumpWidget(MaterialApp.router(routerConfig: router));
        router.push(Destinations.item(regularEp.id, serverId: regularEp.serverId));
        await tester.pumpAndSettle();
        router.push(Destinations.videoPlayer);
        await tester.pumpAndSettle();

        // Regular episode -> inlined special inherits finishedEpisode.seasonId.
        await tester.tap(find.byKey(const ValueKey('exit-player')));
        await tester.pumpAndSettle();
        expect(
          find.text('item:ep-sp1|server:srv-1|season:season-2'),
          findsOneWidget,
        );

        // Inlined special -> next inlined special preserves underlying seasonContext.
        finished = special1;
        next = special2;
        router.push(Destinations.videoPlayer);
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const ValueKey('exit-player')));
        await tester.pumpAndSettle();
        expect(
          find.text('item:ep-sp2|server:srv-1|season:season-2'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'navigates without popping twice when alreadyPopped is true',
      (tester) async {
        final router = _buildRouter(
          onExit: (context) {
            context.pop();
            exitPlayerRoute(
              context,
              finishedEpisode: _ep1,
              nextEpisode: _ep2,
              alreadyPopped: true,
            );
          },
        );
        addTearDown(router.dispose);

        await tester.pumpWidget(MaterialApp.router(routerConfig: router));
        router.push(Destinations.item('series-1', serverId: 'srv-1'));
        await tester.pumpAndSettle();
        router.push(Destinations.item(_ep1.id, serverId: _ep1.serverId));
        await tester.pumpAndSettle();
        router.push(Destinations.videoPlayer);
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const ValueKey('exit-player')));
        await tester.pumpAndSettle();
        expect(find.text('item:ep-2|server:srv-1'), findsOneWidget);

        router.pop();
        await tester.pumpAndSettle();
        expect(find.text('item:series-1|server:srv-1'), findsOneWidget);
      },
    );

    test(
      'regularSeasonIdFromQueue finds regular season for consecutive specials and returns null for Specials-only queue',
      () {
        const sp1 = AggregatedItem(
          id: 'sp-1',
          serverId: 'srv-1',
          rawData: {
            'Id': 'sp-1',
            'Type': 'Episode',
            'SeriesId': 'ser-1',
            'ParentIndexNumber': 0,
            'SeasonId': 'season-0',
          },
        );
        const sp2 = AggregatedItem(
          id: 'sp-2',
          serverId: 'srv-1',
          rawData: {
            'Id': 'sp-2',
            'Type': 'Episode',
            'SeriesId': 'ser-1',
            'ParentIndexNumber': 0,
            'SeasonId': 'season-0',
          },
        );
        const reg = AggregatedItem(
          id: 'ep-1',
          serverId: 'srv-1',
          rawData: {
            'Id': 'ep-1',
            'Type': 'Episode',
            'SeriesId': 'ser-1',
            'ParentIndexNumber': 2,
            'SeasonId': 'season-2',
          },
        );

        expect(
          regularSeasonIdFromQueue([sp1, sp2, reg], seriesId: 'ser-1'),
          'season-2',
        );
        expect(
          regularSeasonIdFromQueue([sp1, sp2], seriesId: 'ser-1'),
          isNull,
        );
      },
    );

    testWidgets(
      'preserves fallbackSeasonContext between consecutive specials launched from a season page',
      (tester) async {
        const sp1 = AggregatedItem(
          id: 'ep-sp1',
          serverId: 'srv-1',
          rawData: {
            'Id': 'ep-sp1',
            'Type': 'Episode',
            'SeriesId': 'ser-1',
            'ParentIndexNumber': 0,
            'SeasonId': 'season-0',
          },
        );
        const sp2 = AggregatedItem(
          id: 'ep-sp2',
          serverId: 'srv-1',
          rawData: {
            'Id': 'ep-sp2',
            'Type': 'Episode',
            'SeriesId': 'ser-1',
            'ParentIndexNumber': 0,
            'SeasonId': 'season-0',
          },
        );
        final router = _buildRouter(
          onExit: (context) => exitPlayerRoute(
            context,
            finishedEpisode: sp1,
            nextEpisode: sp2,
            fallbackSeasonContext: 'season-2',
          ),
        );
        addTearDown(router.dispose);

        await tester.pumpWidget(MaterialApp.router(routerConfig: router));
        router.push(Destinations.item('season-2', serverId: 'srv-1'));
        await tester.pumpAndSettle();
        router.push(Destinations.videoPlayer);
        await tester.pumpAndSettle();

        await tester.tap(find.byKey(const ValueKey('exit-player')));
        await tester.pumpAndSettle();
        expect(
          find.text('item:ep-sp2|server:srv-1|season:season-2'),
          findsOneWidget,
        );
      },
    );

    testWidgets(
      'navigateAfterPlayerPopped navigates on matching revealed route and skips when replaced',
      (tester) async {
        final router = _buildRouter(onExit: (_) {});
        addTearDown(router.dispose);

        await tester.pumpWidget(MaterialApp.router(routerConfig: router));
        router.push(Destinations.item(_ep1.id, serverId: _ep1.serverId));
        await tester.pumpAndSettle();
        router.push(Destinations.videoPlayer);
        await tester.pumpAndSettle();

        // System Back reveals /item/ep-1 -> navigates to ep-2.
        router.pop();
        await tester.pumpAndSettle();
        navigateAfterPlayerPopped(
          router,
          expectedUnderlyingPath: Destinations.item(_ep1.id),
          finishedEpisode: _ep1,
          nextEpisode: _ep2,
        );
        await tester.pumpAndSettle();
        expect(find.text('item:ep-2|server:srv-1'), findsOneWidget);

        // Notification replaces route to /home -> does not overwrite with ep-2
        // and clears any pending suppression flag.
        markEpisodeCompletionNavigationPending();
        router.go(Destinations.home);
        await tester.pumpAndSettle();
        navigateAfterPlayerPopped(
          router,
          expectedUnderlyingPath: Destinations.item(_ep1.id),
          finishedEpisode: _ep1,
          nextEpisode: _ep2,
        );
        await tester.pumpAndSettle();
        expect(find.text('home'), findsOneWidget);
        expect(consumeEpisodeCompletionNavigation(), isFalse);
      },
    );

    testWidgets(
      'markEpisodeCompletionNavigationPending suppresses detail lastPlayed redirect before post-frame navigation',
      (tester) async {
        const ep3 = AggregatedItem(
          id: 'ep-3',
          serverId: 'srv-1',
          rawData: {'Id': 'ep-3', 'Type': 'Episode'},
        );
        final router = _buildRouter(onExit: (_) {});
        addTearDown(router.dispose);

        await tester.pumpWidget(MaterialApp.router(routerConfig: router));
        router.push(Destinations.item(_ep1.id, serverId: _ep1.serverId));
        await tester.pumpAndSettle();
        router.push(Destinations.videoPlayer);
        await tester.pumpAndSettle();

        // System Back pops player after advancing E1 -> E2: didPop marks pending
        // synchronously before DetailActionButtons resumes on a microtask.
        markEpisodeCompletionNavigationPending();
        router.pop();
        expect(consumeEpisodeCompletionNavigation(), isTrue);
        await tester.pumpAndSettle();

        navigateAfterPlayerPopped(
          router,
          expectedUnderlyingPath: Destinations.item(_ep1.id),
          finishedEpisode: _ep2,
          nextEpisode: ep3,
        );
        await tester.pumpAndSettle();
        expect(find.text('item:ep-3|server:srv-1'), findsOneWidget);
      },
    );
  });
}

GoRouter _buildRouter({
  required void Function(BuildContext context) onExit,
}) {
  return GoRouter(
    initialLocation: Destinations.home,
    routes: [
      GoRoute(
        path: Destinations.home,
        builder: (_, _) => const Scaffold(body: Text('home')),
      ),
      GoRoute(
        path: '/item/:itemId',
        builder: (_, state) {
          final itemId = state.pathParameters['itemId'] ?? '';
          final serverId = state.uri.queryParameters['serverId'] ?? '';
          final season = state.uri.queryParameters['seasonContext'];
          final suffix = season == null || season.isEmpty
              ? ''
              : '|season:$season';
          return Scaffold(body: Text('item:$itemId|server:$serverId$suffix'));
        },
      ),
      GoRoute(
        path: Destinations.videoPlayer,
        builder: (context, _) => Scaffold(
          body: Column(
            children: [
              const Text('player'),
              FilledButton(
                key: const ValueKey('exit-player'),
                onPressed: () => onExit(context),
                child: const Text('exit'),
              ),
            ],
          ),
        ),
      ),
    ],
  );
}
