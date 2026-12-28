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
import 'package:moonfin/l10n/app_localizations_en.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/detail/episode_seasons.dart';
import 'package:moonfin/ui/screens/detail/item_detail_screen.dart';
import 'package:moonfin/ui/screens/detail/minimalist/widgets/minimalist_episodes_section.dart';
import 'package:moonfin/ui/screens/detail/nouveau/episodes/nouveau_episodes_section.dart';
import 'package:moonfin/ui/screens/detail/nouveau/episodes/nouveau_season_selector.dart';
import 'package:moonfin/ui/screens/detail/open_season_page.dart';
import 'package:moonfin/ui/widgets/focus/hub_focus_memory.dart';
import 'package:moonfin/ui/widgets/focus/locked_focus_row.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _ImageApi extends Mock implements ImageApi {}

class _SeerrPreferences extends Mock implements SeerrPreferences {}

class _ViewModel extends Mock implements ItemDetailViewModel {}

AggregatedItem _item(String id, String type, Map<String, Object?> data) =>
    AggregatedItem(
      id: id,
      serverId: 'srv1',
      rawData: {'Id': id, 'Type': type, 'Name': id, ...data},
    );

AggregatedItem _episode(
  String id, {
  String? seasonId,
  String? seasonName,
  int? season,
  int? n,
}) =>
    _item(id, 'Episode', {
      'SeasonId': seasonId,
      'SeasonName': seasonName,
      'ParentIndexNumber': season,
      'IndexNumber': n,
    });

const _unknown = ItemDetailViewModel.unknownSeason;

void main() {
  final en = AppLocalizationsEn();
  final specials = _item('specials', 'Season', {'IndexNumber': 0});
  final one = _item('one', 'Season', {'IndexNumber': 1});
  final lost = _item('lost', 'Season', {'Name': 'Season Unknown'});

  final numbered = _episode('numbered', seasonId: 'one', season: 1, n: 1);
  final special = _episode('special', seasonId: 'specials', season: 0, n: 1);
  final looseSpecial = _episode('loose-special', seasonId: 'specials');
  final stray = _episode('stray', seasonId: 'lost');
  final stray2 = _episode('stray-2', seasonId: 'lost');

  late _ViewModel vm;

  setUp(() {
    vm = _ViewModel();
    when(() => vm.item).thenReturn(_item('show', 'Series', {}));
    when(() => vm.nextUp).thenReturn(null);
    when(() => vm.imageApi).thenReturn(_ImageApi());
    when(() => vm.isSeerrOnly).thenReturn(false);
    when(() => vm.seerr).thenReturn(null);
    when(() => vm.episodes).thenReturn(const []);
    when(() => vm.loadAllSeriesEpisodes()).thenAnswer((_) async {});
    when(() => vm.seriesEpisodes)
        .thenReturn([stray, stray2, looseSpecial, special, numbered]);
    when(() => vm.seasons).thenReturn([specials, one, lost]);
  });

  group('an episode belongs to', () {
    test('its own season number when it has one', () {
      expect(vm.seasonOf(numbered), 1);
    });

    test('the season it is filed in when it has none', () {
      expect(vm.seasonOf(looseSpecial), 0);
    });

    test("its neighbours' season while the seasons aren't loaded", () {
      when(() => vm.seasons).thenReturn(const []);
      expect(vm.seasonOf(looseSpecial), 0);
    });

    test("the season whose page this is", () {
      when(() => vm.item).thenReturn(specials);
      when(() => vm.seasons).thenReturn(const []);
      when(() => vm.seriesEpisodes).thenReturn(const []);
      when(() => vm.episodes).thenReturn([looseSpecial]);
      expect(vm.seasonOf(looseSpecial), 0);
    });

    test('no season when nothing places it, not even an unnumbered one', () {
      expect(vm.seasonOf(stray), _unknown);
      for (final id in [null, '', 'gone']) {
        final season = vm.seasonOf(_episode('bare', seasonId: id));
        expect(season, greaterThan(_unknown));
        expect(vm.seasonLabel(en, season), en.other);
        expect(vm.seasonItem(season), isNull);
      }
    });

    test("the season whose page lists it when it names none", () {
      when(() => vm.item).thenReturn(specials);
      when(() => vm.seasons).thenReturn(const []);
      when(() => vm.seriesEpisodes).thenReturn(const []);
      final bare = _episode('bare');
      when(() => vm.episodes).thenReturn([special, bare]);
      expect(vm.seasonsOf([special, bare]), [0]);
    });

    test('a season learned once the seasons arrive', () {
      when(() => vm.seriesEpisodes).thenReturn([looseSpecial]);
      when(() => vm.seasons).thenReturn(const []);
      expect(vm.seasonOf(looseSpecial), greaterThanOrEqualTo(_unknown));
      when(() => vm.seasons).thenReturn([specials]);
      expect(vm.seasonOf(looseSpecial), 0);
    });

    test("the season it is filed in, whatever a neighbour's number says", () {
      when(() => vm.seriesEpisodes).thenReturn([
        _episode('placed', seasonId: 'lost', season: 5),
        stray,
      ]);
      expect(vm.seasonOf(stray), _unknown);
    });

    test("its neighbours' season, not that of a special filed with them", () {
      when(() => vm.seasons).thenReturn(const []);
      when(() => vm.seriesEpisodes).thenReturn([
        _episode('aired-in-one', seasonId: 'one', season: 0),
        numbered,
      ]);
      expect(vm.seasonOf(_episode('loose', seasonId: 'one')), 1);
    });

    test("the season of the episode whose page this is", () {
      when(() => vm.item).thenReturn(numbered);
      when(() => vm.seasons).thenReturn(const []);
      when(() => vm.seriesEpisodes).thenReturn(const []);
      expect(vm.seasonOf(_episode('loose', seasonId: 'one')), 1);
    });

    test('the season its page has after the server corrects the number', () {
      when(() => vm.item).thenReturn(lost);
      when(() => vm.seasons).thenReturn(const []);
      when(() => vm.seriesEpisodes).thenReturn(const []);
      when(() => vm.episodes).thenReturn([stray]);
      expect(vm.seasonOf(stray), _unknown);
      when(() => vm.item)
          .thenReturn(_item('lost', 'Season', {'IndexNumber': 3}));
      expect(vm.seasonOf(stray), 3);
    });
  });

  test('seasons with no number stay apart, each with its own name', () {
    final web = _item('web', 'Season', {'Name': 'Web Shorts'});
    final short = _episode('short', seasonId: 'web');
    when(() => vm.seasons).thenReturn([one, lost, web]);
    when(() => vm.seriesEpisodes).thenReturn([short, numbered, stray]);
    final seasons = vm.seasonsOf(vm.seriesEpisodes);
    expect(
      [for (final n in seasons) vm.seasonLabel(en, n)],
      ['Season 1', 'Season Unknown', 'Web Shorts'],
    );
    expect(vm.seasonItem(vm.seasonOf(short))?.id, 'web');
  });

  test("an episode's page names its unnumbered seasons from the episodes", () {
    final named = _episode('a', seasonId: 'lost', seasonName: 'Season Unknown');
    final other = _episode('b', seasonId: 'web', seasonName: 'Web Shorts');
    when(() => vm.item).thenReturn(named);
    when(() => vm.seasons).thenReturn(const []);
    when(() => vm.seriesEpisodes).thenReturn([named, other]);
    expect(vm.seasonLabel(en, vm.seasonOf(named)), 'Season Unknown');
    expect(vm.seasonLabel(en, vm.seasonOf(other)), 'Web Shorts');
  });

  test('an episode with no number comes first, but last in Specials', () {
    final loose = _episode('loose', seasonId: 'one', season: 1);
    final sorted = [special, looseSpecial, numbered, loose]
      ..sort(vm.compareInSeasons);
    expect(
      sorted.map((e) => e.id),
      ['special', 'loose-special', 'loose', 'numbered'],
    );
  });

  test('the unknown season comes last, in lists and in order', () {
    expect(vm.seasonsOf(vm.seriesEpisodes), [0, 1, _unknown]);
    final sorted = [...vm.seriesEpisodes]..sort(vm.compareInSeasons);
    expect(
      sorted.map((e) => e.id),
      ['special', 'loose-special', 'numbered', 'stray', 'stray-2'],
    );
  });

  test('the unknown season has the server\'s name, else Other', () {
    expect(vm.seasonLabel(en, 0), en.specials);
    expect(vm.seasonLabel(en, 1), 'Season 1');
    expect(vm.seasonLabel(en, _unknown), 'Season Unknown');
    when(() => vm.seasons).thenReturn([_item('x', 'Season', {'Name': ' '})]);
    expect(vm.seasonLabel(en, _unknown), en.other);
  });

  group('on screen', () {
    late UserPreferences prefs;
    late FocusNode node;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      final store = PreferenceStore();
      await store.init();
      prefs = UserPreferences(store);
      GetIt.instance.registerSingleton<UserPreferences>(prefs);
      final seerr = _SeerrPreferences();
      when(() => seerr.showRequestStatus).thenReturn(false);
      GetIt.instance.registerSingleton<SeerrPreferences>(seerr);
      HubFocusMemory.clearAll();
      node = FocusNode();
    });

    tearDown(() async {
      node.dispose();
      await GetIt.instance.reset();
    });

    Future<void> pumpAt(WidgetTester tester, Widget home) async {
      tester.view.physicalSize = const Size(1920, 1080);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final router = GoRouter(
        routes: [
          GoRoute(
            path: '/',
            builder: (_, _) => Scaffold(
              body: SingleChildScrollView(child: home),
            ),
          ),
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
      await tester.pumpAndSettle();
    }

    List<String> railIds(WidgetTester tester) => [
      for (final e
          in tester
              .widget<LockedFocusRow<AggregatedItem>>(
                find.byType(LockedFocusRow<AggregatedItem>),
              )
              .items)
        e.id,
    ];

    Widget minimalist() => MinimalistEpisodesSection(
      viewModel: vm,
      prefs: prefs,
      landscape: true,
      episodesFocusNode: node,
    );

    Widget nouveau({Key? key}) => NouveauEpisodesSection(
      key: key,
      viewModel: vm,
      actionButtonsKey: GlobalKey<DetailActionButtonsState>(),
      prefs: prefs,
    );

    testWidgets('its page opens by the season the server filed it in', (
      tester,
    ) async {
      await pumpAt(
        tester,
        Builder(
          builder: (context) => TextButton(
            onPressed: () => openSeasonPage(context, vm, _unknown),
            child: const Text('open'),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(find.text('page lost'), findsOneWidget);
    });

    testWidgets('a season page opens by an episode that has its id', (
      tester,
    ) async {
      when(() => vm.seasons).thenReturn(const []);
      when(() => vm.seriesEpisodes).thenReturn([
        _episode('no-id', seasonId: '', season: 1),
        numbered,
      ]);
      await pumpAt(
        tester,
        Builder(
          builder: (context) => TextButton(
            onPressed: () => openSeasonPage(context, vm, 1),
            child: const Text('open'),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(find.text('page one'), findsOneWidget);
    });

    testWidgets('Minimalist keeps an unnumbered episode in its place', (
      tester,
    ) async {
      when(() => vm.seriesEpisodes).thenReturn([
        _episode('loose-2', seasonId: 'one', n: 2),
        numbered,
      ]);
      await pumpAt(tester, minimalist());
      expect(railIds(tester), ['numbered', 'loose-2']);
    });

    testWidgets('Minimalist reaches the unknown season with a remote', (
      tester,
    ) async {
      PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
      addTearDown(
        () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
      );
      await pumpAt(tester, minimalist());
      node.requestFocus();
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      expect(railIds(tester), ['stray', 'stray-2']);

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pumpAndSettle();
      final rail = tester.state<LockedFocusRowState<AggregatedItem>>(
        find.byType(LockedFocusRow<AggregatedItem>),
      );
      expect(rail.hasFocusedItem, isTrue);
      expect(rail.focusedIndex, 1);
      expect(
        FocusManager.instance.primaryFocus!.debugLabel,
        startsWith('LockedFocusRow:'),
      );
    });

    testWidgets('Minimalist opens past Specials, with a tab for every '
        'episode', (tester) async {
      await pumpAt(tester, minimalist());
      expect(railIds(tester), ['numbered']);

      await tester.tap(find.text('Specials'));
      await tester.pumpAndSettle();
      expect(railIds(tester), ['special', 'loose-special']);

      await tester.tap(find.text('Season Unknown'));
      await tester.pumpAndSettle();
      expect(railIds(tester), ['stray', 'stray-2']);
    });

    testWidgets('a Specials page shows its unnumbered episodes', (
      tester,
    ) async {
      when(() => vm.item).thenReturn(specials);
      when(() => vm.seasons).thenReturn(const []);
      when(() => vm.seriesEpisodes).thenReturn(const []);
      when(() => vm.episodes).thenReturn([special, looseSpecial]);
      await pumpAt(tester, minimalist());
      expect(railIds(tester), ['special', 'loose-special']);
      expect(find.text('Specials'), findsNothing);
    });

    testWidgets('Nouveau ends its rail on the unknown season, with a tab', (
      tester,
    ) async {
      await pumpAt(tester, nouveau());
      expect(
        railIds(tester),
        ['special', 'loose-special', 'numbered', 'stray', 'stray-2'],
      );
      expect(find.text('Season Unknown'), findsOneWidget);
    });

    int tab(WidgetTester tester) => tester
        .widget<NouveauSeasonSelector>(find.byType(NouveauSeasonSelector))
        .selectedSeasonNumber;

    int start(WidgetTester tester) => HubFocusMemory.peek(
      tester
          .widget<LockedFocusRow<AggregatedItem>>(
            find.byType(LockedFocusRow<AggregatedItem>),
          )
          .hubKey,
    )!;

    testWidgets('Nouveau opens on a special that is up next', (tester) async {
      when(() => vm.nextUp).thenReturn(special);
      await pumpAt(tester, nouveau());
      expect(tab(tester), 0);
      expect(railIds(tester)[start(tester)], 'special');
    });

    testWidgets('Nouveau goes down from its tab to the episode it opened on, '
        'or the first in view once scrolled', (tester) async {
      PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
      addTearDown(
        () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
      );
      // The rail can't scroll far enough to put the last ones on the left.
      when(() => vm.seriesEpisodes).thenReturn([
        for (var n = 1; n <= 10; n++)
          _episode('special-$n', seasonId: 'specials', season: 0, n: n),
        for (var n = 1; n <= 2; n++)
          _episode('one-$n', seasonId: 'one', season: 1, n: n),
      ]);
      final section = GlobalKey<NouveauEpisodesSectionState>();
      await pumpAt(tester, nouveau(key: section));
      section.currentState!.focusTop();
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      final row = tester.state<LockedFocusRowState<AggregatedItem>>(
        find.byType(LockedFocusRow<AggregatedItem>),
      );
      expect(row.focusedItemContext, isNotNull);
      expect(railIds(tester)[row.focusedIndex], 'one-1');
      expect(tab(tester), 1);

      await tester.pumpWidget(const SizedBox.shrink());
      HubFocusMemory.clearAll();
      await pumpAt(tester, nouveau(key: section));
      section.currentState!.focusTop();
      await tester.pumpAndSettle();
      final rail = find.byType(LockedFocusRow<AggregatedItem>);
      final scroll = tester
          .widget<LockedFocusRow<AggregatedItem>>(rail)
          .controller!;
      Future<int> downFrom(double offset) async {
        scroll.jumpTo(offset);
        await tester.pumpAndSettle();
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
        return tester
            .state<LockedFocusRowState<AggregatedItem>>(rail)
            .focusedIndex;
      }

      expect(await downFrom(0), 0);

      // Scrolled back by mouse, it's the one it opened on again.
      section.currentState!.focusTop();
      await tester.pumpAndSettle();
      expect(await downFrom(scroll.initialScrollOffset), 10);
    });

    testWidgets('Nouveau moves past a next up that was just watched', (
      tester,
    ) async {
      final watched = _item('numbered', 'Episode', {
        ...numbered.rawData,
        'UserData': {'Played': true},
      });
      final second = _episode('second', seasonId: 'one', season: 1, n: 2);
      when(() => vm.nextUp).thenReturn(watched);
      when(() => vm.seriesEpisodes).thenReturn([watched, second]);
      await pumpAt(tester, nouveau());
      expect(railIds(tester)[start(tester)], 'second');
    });

    testWidgets('Nouveau opens a season numbered below zero', (tester) async {
      when(() => vm.item).thenReturn(lost);
      when(() => vm.episodes).thenReturn([
        _episode('below-zero', seasonId: 'lost', season: -1),
      ]);
      await pumpAt(tester, nouveau());
      expect(railIds(tester), ['below-zero']);
    });

    testWidgets("Nouveau opens a season's page on an unwatched special in it", (
      tester,
    ) async {
      when(() => vm.item).thenReturn(one);
      when(() => vm.episodes).thenReturn([numbered, special]);
      await pumpAt(tester, nouveau());
      expect(railIds(tester)[start(tester)], 'special');
    });

    testWidgets('Nouveau keeps its tab on the rail when next up comes late', (
      tester,
    ) async {
      late StateSetter rebuild;
      await pumpAt(
        tester,
        StatefulBuilder(
          builder: (_, setState) {
            rebuild = setState;
            return nouveau();
          },
        ),
      );
      when(() => vm.nextUp).thenReturn(special);
      rebuild(() {});
      await tester.pumpAndSettle();
      expect(railIds(tester)[start(tester)], 'numbered');
      expect(tab(tester), 1);
    });

    testWidgets('Nouveau opens past unwatched Specials, tab and rail', (
      tester,
    ) async {
      await pumpAt(tester, nouveau());
      expect(tab(tester), 1);
      expect(railIds(tester)[start(tester)], 'numbered');

      // Nothing but Specials still opens on them.
      await tester.pumpWidget(const SizedBox.shrink());
      HubFocusMemory.clearAll();
      when(() => vm.seriesEpisodes).thenReturn([looseSpecial, special]);
      await pumpAt(tester, nouveau());
      expect(tab(tester), 0);
      expect(start(tester), 0);
    });

    testWidgets('Nouveau shows a show with no season numbers at all', (
      tester,
    ) async {
      when(() => vm.seriesEpisodes).thenReturn([stray, stray2]);
      when(() => vm.seasons).thenReturn([lost]);
      await pumpAt(tester, nouveau());
      expect(railIds(tester), ['stray', 'stray-2']);
    });
  });
}
