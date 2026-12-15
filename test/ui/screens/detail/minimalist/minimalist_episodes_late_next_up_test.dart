import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/detail/minimalist/widgets/minimalist_episodes_section.dart';
import 'package:moonfin/ui/widgets/focus/hub_focus_memory.dart';
import 'package:moonfin/ui/widgets/focus/locked_focus_row.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _ImageApi extends Mock implements ImageApi {}

class _ViewModel extends Mock implements ItemDetailViewModel {}

AggregatedItem _episode(int season, int number) => AggregatedItem(
  id: 'ep-$season-$number',
  serverId: 'srv1',
  rawData: {
    'Id': 'ep-$season-$number',
    'Name': 'Episode $season.$number',
    'Type': 'Episode',
    'ParentIndexNumber': season,
    'IndexNumber': number,
  },
);

void main() {
  late UserPreferences prefs;
  late _ViewModel vm;
  late FocusNode node;
  AggregatedItem? nextUp;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    GetIt.instance.registerSingleton<UserPreferences>(prefs);
    HubFocusMemory.clearAll();
    nextUp = null;
    node = FocusNode();
    vm = _ViewModel();
    when(() => vm.item).thenReturn(
      AggregatedItem(
        id: 'show',
        serverId: 'srv1',
        rawData: {'Id': 'show', 'Type': 'Series'},
      ),
    );
    when(() => vm.nextUp).thenAnswer((_) => nextUp);
    when(() => vm.imageApi).thenReturn(_ImageApi());
    when(() => vm.isSeerrOnly).thenReturn(false);
  });

  tearDown(() async {
    node.dispose();
    await GetIt.instance.reset();
  });

  // Built again, as the page does when the view model reports next up.
  Future<void> pumpRail(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Scaffold(
          body: MinimalistEpisodesSection(
            viewModel: vm,
            prefs: prefs,
            landscape: true,
            episodesFocusNode: node,
          ),
        ),
      ),
    );
    await tester.pump();
  }

  LockedFocusRowState<AggregatedItem> rail(WidgetTester tester) =>
      tester.state(find.byType(LockedFocusRow<AggregatedItem>));

  double railOffset(WidgetTester tester) => tester
      .state<ScrollableState>(
        find.descendant(
          of: find.byType(LockedFocusRow<AggregatedItem>),
          matching: find.byType(Scrollable),
        ),
      )
      .position
      .pixels;

  testWidgets('a next up that arrives after the rail was built moves it '
      'there, and focus coming in lands on it', (tester) async {
    when(() => vm.seriesEpisodes)
        .thenReturn([for (var i = 1; i <= 12; i++) _episode(1, i)]);
    await pumpRail(tester);
    expect(railOffset(tester), 0);

    nextUp = _episode(1, 5);
    await pumpRail(tester);
    expect(railOffset(tester), greaterThan(0));
    expect(node.hasFocus, isFalse);

    node.requestFocus();
    await tester.pump();
    expect(node.hasFocus, isTrue);
    expect(rail(tester).focusedIndex, 4);
  });

  testWidgets('a viewer already in a rail without tabs keeps their place '
      'when next up arrives', (tester) async {
    when(() => vm.seriesEpisodes)
        .thenReturn([for (var i = 1; i <= 12; i++) _episode(1, i)]);
    await pumpRail(tester);
    node.requestFocus();
    await tester.pump();

    nextUp = _episode(1, 5);
    await pumpRail(tester);
    expect(railOffset(tester), 0);
    expect(rail(tester).focusedIndex, 0);
  });

  testWidgets('a viewer already in the rail keeps its season when next up '
      'arrives in another', (tester) async {
    when(() => vm.seriesEpisodes).thenReturn([
      for (final season in [1, 2])
        for (var i = 1; i <= 8; i++) _episode(season, i),
    ]);
    await pumpRail(tester);
    rail(tester).requestFocusFromMemory();
    await tester.pump();

    nextUp = _episode(2, 5);
    await pumpRail(tester);
    final items = tester
        .widget<LockedFocusRow<AggregatedItem>>(
          find.byType(LockedFocusRow<AggregatedItem>),
        )
        .items;
    expect(items.first.id, 'ep-1-1');
    expect(railOffset(tester), 0);
  });
}
