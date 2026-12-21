import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/detail/minimalist/widgets/minimalist_episodes_section.dart';
import 'package:moonfin/ui/screens/detail/open_season_page.dart';
import 'package:moonfin/ui/widgets/focus/hub_focus_memory.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _ImageApi extends Mock implements ImageApi {}

class _ViewModel extends Mock implements ItemDetailViewModel {}

AggregatedItem _item(String id, String type, Map<String, Object> data) =>
    AggregatedItem(
      id: id,
      serverId: 'srv1',
      rawData: {'Id': id, 'Type': type, ...data},
    );

AggregatedItem _episode(int season, int number) =>
    _item('ep-$season-$number', 'Episode', {
      'Name': 'Episode $season.$number',
      'ParentIndexNumber': season,
      'IndexNumber': number,
      'SeasonId': 'season-$season',
    });

AggregatedItem _season(int number) =>
    _item('season-$number', 'Season', {'IndexNumber': number});

void main() {
  late UserPreferences prefs;
  late _ViewModel vm;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    GetIt.instance.registerSingleton<UserPreferences>(prefs);
    HubFocusMemory.clearAll();
    vm = _ViewModel();
    when(() => vm.item).thenReturn(_item('show', 'Series', {}));
    when(() => vm.nextUp).thenReturn(null);
    when(() => vm.imageApi).thenReturn(_ImageApi());
    when(() => vm.isSeerrOnly).thenReturn(false);
    when(() => vm.seriesEpisodes).thenReturn([
      for (final season in [1, 2])
        for (var i = 1; i <= 4; i++) _episode(season, i),
    ]);
    when(() => vm.seasons).thenReturn([_season(1), _season(2)]);
  });

  tearDown(() => GetIt.instance.reset());

  Future<void> pumpAt(WidgetTester tester, Widget home) async {
    final router = GoRouter(
      routes: [
        GoRoute(path: '/', builder: (_, _) => home),
        GoRoute(
          path: '/item/:id',
          builder: (_, state) => Text('page ${state.pathParameters['id']}'),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    );
    await tester.pump();
  }

  Future<void> openSeason(WidgetTester tester, int number) async {
    await pumpAt(
      tester,
      Builder(
        builder: (context) => TextButton(
          onPressed: () => openSeasonPage(context, vm, number),
          child: const Text('open'),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  group('openSeasonPage', () {
    testWidgets("opens the season from the show's seasons", (tester) async {
      await openSeason(tester, 2);
      expect(find.text('page season-2'), findsOneWidget);
    });

    testWidgets("falls back to an episode when the seasons aren't loaded", (
      tester,
    ) async {
      when(() => vm.seasons).thenReturn([]);
      await openSeason(tester, 2);
      expect(find.text('page season-2'), findsOneWidget);
    });

    testWidgets("stays put on that season's own page", (tester) async {
      when(() => vm.item).thenReturn(_season(2));
      when(() => vm.episodes).thenReturn([_episode(2, 1)]);
      await openSeason(tester, 2);
      expect(find.text('open'), findsOneWidget);
    });
  });

  group('the Minimalist season tabs', () {
    late FocusNode node;

    setUp(() => node = FocusNode());
    tearDown(() => node.dispose());

    Future<void> pumpSection(WidgetTester tester) => pumpAt(
      tester,
      MinimalistEpisodesSection(
        viewModel: vm,
        prefs: prefs,
        landscape: true,
        episodesFocusNode: node,
      ),
    );

    testWidgets('Select opens the season page', (tester) async {
      await pumpSection(tester);
      node.requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.select);
      await tester.pumpAndSettle();
      expect(find.text('page season-1'), findsOneWidget);
    });

    testWidgets('a tap on the current season opens its page', (tester) async {
      await pumpSection(tester);
      await tester.tap(find.text('Season 1'));
      await tester.pumpAndSettle();
      expect(find.text('page season-1'), findsOneWidget);
    });

    testWidgets('a show with one season keeps its tab, which Up from the rail '
        'reaches and Select opens', (tester) async {
      when(() => vm.seriesEpisodes)
          .thenReturn([for (var i = 1; i <= 4; i++) _episode(1, i)]);
      when(() => vm.seasons).thenReturn([_season(1)]);
      await pumpSection(tester);
      expect(find.text('Season 1'), findsOneWidget);

      node.requestFocus();
      await tester.pump();
      expect(node.hasFocus, isTrue, reason: 'the rail is still the way in');

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pump();
      expect(node.hasFocus, isFalse);
      await tester.sendKeyEvent(LogicalKeyboardKey.select);
      await tester.pumpAndSettle();
      expect(find.text('page season-1'), findsOneWidget);
    });

    testWidgets("a season's own page has no tab to lead back to it", (
      tester,
    ) async {
      when(() => vm.item).thenReturn(_season(1));
      when(() => vm.episodes)
          .thenReturn([for (var i = 1; i <= 4; i++) _episode(1, i)]);
      await pumpSection(tester);
      expect(find.text('Season 1'), findsNothing);
      expect(find.text('Episode 1.1'), findsOneWidget);
    });
  });
}
