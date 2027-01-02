import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:moonfin/ui/screens/detail/cinema/cinema_episode_row.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/detail/detail_layout_metrics.dart';
import 'package:moonfin/ui/screens/detail/minimalist/widgets/minimalist_episode_card.dart';
import 'package:moonfin/ui/screens/detail/minimalist/widgets/minimalist_episodes_section.dart';
import 'package:moonfin/ui/widgets/focus/hub_focus_memory.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _ImageApi extends Mock implements ImageApi {}

class _ViewModel extends Mock implements ItemDetailViewModel {}

AggregatedItem _episode(int number) => AggregatedItem(
  id: 'ep-$number',
  serverId: 'srv1',
  rawData: {
    'Id': 'ep-$number',
    'Name': 'Episode $number',
    'Type': 'Episode',
    'ParentIndexNumber': 1,
    'IndexNumber': number,
    'Overview': 'Something happens in episode $number.',
  },
);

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
    // A season's own page, so no season tab takes a share of the height.
    when(() => vm.item).thenReturn(
      AggregatedItem(
        id: 'season',
        serverId: 'srv1',
        rawData: {'Id': 'season', 'Type': 'Season'},
      ),
    );
    when(() => vm.nextUp).thenReturn(null);
    when(() => vm.imageApi).thenReturn(_ImageApi());
    when(() => vm.isSeerrOnly).thenReturn(false);
    when(() => vm.episodes)
        .thenReturn([for (var i = 1; i <= 8; i++) _episode(i)]);
  });

  tearDown(() => GetIt.instance.reset());

  Future<void> pumpRail(
    WidgetTester tester, {
    double? maxHeight,
    bool landscape = true,
    bool fixedHeight = false,
    bool details = false,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Scaffold(
          body: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: landscape ? 800 : 371,
              child: MinimalistEpisodesSection(
                viewModel: vm,
                prefs: prefs,
                landscape: landscape,
                maxHeight: maxHeight,
                fixedHeight: fixedHeight,
                details: details,
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('Cinema uses episode rows and switching back restores cards',
      (tester) async {
    addTearDown(() => ThemeRegistry.setActiveById(ThemeRegistry.moonfinId));
    final episodes = [for (var i = 1; i <= 8; i++) _episode(i)];
    when(() => vm.episodes).thenReturn(episodes);
    when(() => vm.seasonsOf(episodes)).thenReturn([1]);
    for (final episode in episodes) {
      when(() => vm.seasonOf(episode)).thenReturn(1);
    }
    registerFallbackValue(_episode(1));
    when(() => vm.compareEpisodes(any(), any())).thenAnswer((invocation) {
      final a = invocation.positionalArguments[0] as AggregatedItem;
      final b = invocation.positionalArguments[1] as AggregatedItem;
      return a.indexNumber!.compareTo(b.indexNumber!);
    });
    ThemeRegistry.setActiveById(ThemeRegistry.cinemaId);
    await pumpRail(tester, landscape: false, details: true);
    expect(find.byType(CinemaEpisodeRow), findsWidgets);
    expect(find.byType(MinimalistEpisodeCard), findsNothing);
    expect(tester.takeException(), isNull);

    ThemeRegistry.setActiveById(ThemeRegistry.moonfinId);
    await pumpRail(tester, landscape: false, details: true);
    expect(find.byType(CinemaEpisodeRow), findsNothing);
    expect(find.byType(MinimalistEpisodeCard), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  MinimalistEpisodeCard card(WidgetTester tester) =>
      tester.widget(find.byType(MinimalistEpisodeCard).first);

  double railHeight(WidgetTester tester) =>
      tester.getSize(find.byType(MinimalistEpisodesSection)).height;

  testWidgets("Minimalist cards carry no details until they're turned on", (
    tester,
  ) async {
    for (final landscape in [true, false]) {
      for (final maxHeight in [null, 200.0, 2000.0]) {
        await pumpRail(
          tester,
          maxHeight: maxHeight,
          landscape: landscape,
          fixedHeight: true,
        );
        expect(card(tester).description, isNull);
        expect(card(tester).showDetails, isFalse);
      }
    }
    await pumpRail(tester, landscape: false, fixedHeight: true);
    expect(
      card(tester).width,
      lessThanOrEqualTo(minimalistEpisodeRailCompact.maxWidth),
    );
  });

  testWidgets('descriptions add to the rail rather than shrink the cards', (
    tester,
  ) async {
    await prefs.set(UserPreferences.hideDetailsMediaDescriptionEpisode, true);
    await pumpRail(tester, maxHeight: 200, details: true);
    final width = card(tester).width;
    final height = railHeight(tester);
    expect(card(tester).description, isNull);
    expect(card(tester).showDetails, isTrue);

    await prefs.set(UserPreferences.hideDetailsMediaDescriptionEpisode, false);
    await pumpRail(tester, maxHeight: 200, details: true);
    expect(card(tester).description, isNotNull);
    expect(card(tester).width, width);
    expect(railHeight(tester), greaterThan(height));
  });

  testWidgets('a fixed height rail shrinks its stills to make room for the '
      'descriptions', (tester) async {
    await pumpRail(tester, maxHeight: 200, details: true);
    final width = card(tester).width;

    await pumpRail(tester, maxHeight: 200, fixedHeight: true, details: true);
    expect(card(tester).description, isNotNull);
    expect(card(tester).showDetails, isTrue);
    expect(card(tester).width, lessThan(width));
    expect(railHeight(tester), lessThanOrEqualTo(200));
  });

  testWidgets('a fixed height rail too short for even its smallest described '
      'card drops the descriptions and keeps its stills', (tester) async {
    await pumpRail(tester, maxHeight: 140, fixedHeight: true);
    final width = card(tester).width;

    await pumpRail(tester, maxHeight: 140, fixedHeight: true, details: true);
    expect(card(tester).description, isNull);
    expect(card(tester).showDetails, isTrue);
    expect(card(tester).width, width);
    expect(railHeight(tester), lessThanOrEqualTo(140));

    await pumpRail(tester, maxHeight: 2000, fixedHeight: true, details: true);
    expect(card(tester).description, isNotNull);
  });

  testWidgets('a phone rail with descriptions has wider cards', (
    tester,
  ) async {
    await pumpRail(tester, landscape: false);
    final plain = card(tester).width;

    await pumpRail(tester, landscape: false, details: true);
    expect(card(tester).description, isNotNull);
    expect(card(tester).width, greaterThan(plain));
  });
}
