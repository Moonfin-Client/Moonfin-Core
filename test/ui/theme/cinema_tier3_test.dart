import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/ui/widgets/library_row.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/ui/navigation/route_lifecycle_observer.dart';
import 'package:moonfin/ui/screens/browse/library_focus_anchor.dart';
import 'package:moonfin/ui/widgets/cinema_empty_state.dart';
import 'package:moonfin/ui/widgets/focus/cinema_focus_region.dart';
import 'package:moonfin/ui/widgets/focus/hub_focus_memory.dart';
import 'package:moonfin/ui/widgets/focus/locked_focus_row.dart';
import 'package:moonfin/ui/widgets/skeleton/skeleton_home_row.dart';
import 'package:moonfin/ui/widgets/skeleton/skeleton_detail_screen.dart';
import 'package:moonfin/ui/widgets/skeleton/skeleton_library_grid.dart';
import 'package:moonfin/ui/widgets/skeleton/skeleton_shimmer.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:shared_preferences/shared_preferences.dart';

Widget _app(Widget child, {bool reduced = false, bool accessible = false, double scale = 1}) =>
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: MediaQuery(
        data: MediaQueryData(size: const Size(800, 600), disableAnimations: reduced,
          accessibleNavigation: accessible, textScaler: TextScaler.linear(scale)),
        child: Scaffold(body: child),
      ),
    );

void main() {
  setUp(() {
    ThemeRegistry.setActiveById(ThemeRegistry.cinemaId);
    HubFocusMemory.clearAll();
  });
  tearDown(() async {
    ThemeRegistry.setActiveById(ThemeRegistry.moonfinId);
    HubFocusMemory.clearAll();
    await GetIt.instance.reset();
  });

  test('rail identities include server, survive reorder, and clamp removal', () {
    HubFocusMemory.set('cinema_home_resume', 2);
    HubFocusMemory.rememberCinemaItem('cinema_home_resume', ('b', '1'));
    expect(HubFocusMemory.cinemaIndex('cinema_home_resume', [('b', '1'), ('a', '1')]), 0);
    expect(HubFocusMemory.cinemaIndex('cinema_home_resume', [('a', '1')]), 0);
    expect(HubFocusMemory.cinemaIndex('cinema_home_resume', []), 0);
    HubFocusMemory.rememberCinemaRail('account:home', 'resume');
    expect(HubFocusMemory.cinemaRail('account:home'), 'resume');
    expect(HubFocusMemory.cinemaRail('other:home'), isNull);
    expect(HubFocusMemory.getForHub('home_resume', 10), 0);
    HubFocusMemory.clearAll();
    expect(HubFocusMemory.cinemaRail('account:home'), isNull);
  });

  test('library anchor carries its lazy viewport offset and resolves identity', () {
    const a = AggregatedItem(id: '1', serverId: 'a', rawData: {});
    const b = AggregatedItem(id: '1', serverId: 'b', rawData: {});
    final anchor = LibraryFocusAnchor(b, 8, scrollOffset: 950);
    expect(anchor.resolve([b, a]), 0);
    expect(anchor.resolve([a]), 0);
    expect(anchor.resolve([]), isNull);
    expect(anchor.scrollOffset, 950);
  });

  for (final id in ThemeRegistry.builtInIds) {
    testWidgets('$id rail refresh preserves the expected focus policy', (tester) async {
      ThemeRegistry.setActiveById(id);
      final key = GlobalKey<LockedFocusRowState<String>>();
      Widget row(List<String> items) => _app(LockedFocusRow<String>(
        key: key, hubKey: 'rail', items: items, itemKey: (item, _) => item,
        itemExtent: 100, height: 100,
        itemBuilder: (_, item, _, _) => Text(item),
      ));
      await tester.pumpWidget(row(['A', 'B', 'C']));
      key.currentState!.requestFocusAt(1);
      await tester.pump();
      await tester.pumpWidget(row(['B', 'A', 'C']));
      expect(key.currentState!.focusedIndex, id == ThemeRegistry.cinemaId ? 0 : 1);
      expect(key.currentState!.hasFocusedItem, isTrue);
      await tester.pumpWidget(const SizedBox.shrink());
    });

    for (final reduced in [false, true]) {
      testWidgets('$id skeleton uses its own motion with reduced=$reduced', (tester) async {
        ThemeRegistry.setActiveById(id);
        await tester.pumpWidget(_app(const SkeletonShimmer(
          child: SkeletonShimmer(child: SkeletonBox(width: 100, height: 100)),
        ), reduced: reduced));
        final cinema = id == ThemeRegistry.cinemaId;
        final root = find.byType(SkeletonShimmer).first;
        expect(find.descendant(of: root, matching: find.byType(ShaderMask)),
          cinema && !reduced ? findsOneWidget : findsNothing);
        expect(find.descendant(of: root, matching: find.byType(FadeTransition)),
          cinema ? findsNothing : findsOneWidget);
        if (cinema && reduced) {
          await tester.pump(const Duration(seconds: 2));
          expect(tester.binding.hasScheduledFrame, isFalse);
        }
        await tester.pumpWidget(const SizedBox.shrink());
      });
    }
  }

  testWidgets('home, library and detail skeletons become static for accessible navigation', (tester) async {
    for (final skeleton in <Widget>[
      const SkeletonHomeRow(cardWidth: 120, imageHeight: 180),
      const SkeletonLibraryGrid(cardWidth: 120),
      const DetailScreenSkeleton(style: DetailScreenStyle.minimalist),
    ]) {
      await tester.pumpWidget(_app(skeleton, accessible: true));
      expect(find.byType(SkeletonBox), findsWidgets);
      final root = find.byType(SkeletonShimmer).first;
      expect(find.descendant(of: root, matching: find.byType(ShaderMask)), findsNothing);
      expect(find.descendant(of: root, matching: find.byType(FadeTransition)), findsNothing);
      expect(tester.takeException(), isNull);
    }
  });

  testWidgets('loading LibraryRow uses Cinema cards and other themes keep their spinner', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
    for (final id in ThemeRegistry.builtInIds) {
      ThemeRegistry.setActiveById(id);
      await tester.pumpWidget(_app(const LibraryRow(
        title: 'Continue Watching', isLoading: true, children: [],
      ), reduced: true));
      expect(find.byType(SkeletonHomeRow), id == ThemeRegistry.cinemaId ? findsOneWidget : findsNothing);
      expect(find.byType(CircularProgressIndicator), id == ThemeRegistry.cinemaId ? findsNothing : findsOneWidget);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    }
  });

  testWidgets('empty state fits narrow layouts and large text, keeping retry usable', (tester) async {
    var retries = 0;
    await tester.pumpWidget(_app(SizedBox(
      width: 240, height: 220,
      child: CinemaEmptyState(
        title: 'No results for a long title 电影',
        message: 'Try another search.', icon: Icons.search_off_outlined,
        action: TextButton(onPressed: () => retries++, child: const Text('Retry')),
      ),
    ), scale: 2));
    expect(tester.takeException(), isNull);
    await tester.ensureVisible(find.text('Retry'));
    await tester.tap(find.text('Retry'));
    expect(retries, 1);
  });

  testWidgets('detail/grouped library region restores the last surviving target', (tester) async {
    final navigator = GlobalKey<NavigatorState>();
    final first = FocusNode();
    final last = FocusNode();
    addTearDown(first.dispose);
    addTearDown(last.dispose);
    await tester.pumpWidget(MaterialApp(
      navigatorKey: navigator, navigatorObservers: [routeLifecycleObserver],
      home: CinemaFocusRegion(child: Scaffold(body: Column(children: [
        TextButton(focusNode: first, onPressed: () {}, child: const Text('Play')),
        TextButton(focusNode: last, onPressed: () {}, child: const Text('Episode')),
      ]))),
    ));
    last.requestFocus();
    await tester.pump();
    navigator.currentState!.push(MaterialPageRoute<void>(builder: (_) =>
      const Scaffold(body: TextField(autofocus: true))));
    await tester.pumpAndSettle();
    navigator.currentState!.pop();
    await tester.pumpAndSettle();
    expect(last.hasPrimaryFocus, isTrue);
    await tester.pumpWidget(const SizedBox.shrink());
  });

  testWidgets('platform clicks default off, require Cinema, and leave keys handled by content', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    final prefs = UserPreferences(store);
    GetIt.instance.registerSingleton<UserPreferences>(prefs);
    final calls = <MethodCall>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'SystemSound.play') calls.add(call);
      return null;
    });
    addTearDown(() => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform, null));
    final node = FocusNode();
    addTearDown(node.dispose);
    var handled = 0;
    await tester.pumpWidget(MaterialApp(
      home: CinemaFocusRegion(child: Focus(
        focusNode: node, onKeyEvent: (_, event) {
          if (event is KeyDownEvent) handled++;
          return KeyEventResult.handled;
        }, child: const SizedBox()),
      ),
    ));
    node.requestFocus();
    await tester.pump();
    expect(prefs.get(UserPreferences.cinemaSoundFeedback), isFalse);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    expect(calls, isEmpty);
    await prefs.set(UserPreferences.cinemaSoundFeedback, true);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pump();
    expect(calls, hasLength(1));
    expect(handled, 2);
    ThemeRegistry.setActiveById(ThemeRegistry.moonfinId);
    await tester.pump(const Duration(milliseconds: 100));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    expect(calls, hasLength(1));
    await tester.pumpWidget(const SizedBox.shrink());
  });
}
