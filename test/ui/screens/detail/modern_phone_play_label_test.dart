import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/repositories/offline_repository.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/detail/item_detail_screen.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _ViewModel extends Mock implements ItemDetailViewModel {}

class _Sync extends Mock implements PluginSyncService {}

class _SeerrPrefs extends Mock implements SeerrPreferences {}

class _Users extends Mock implements UserRepository {}

class _Offline extends Mock implements OfflineRepository {}

class _Playback extends Mock implements PlaybackManager {}

class _Queue extends Mock implements QueueService {}

// A phone held sideways shows Play as a circle beside the others, and touch
// never focuses it, so its label has to sit underneath like theirs.
void main() {
  setUp(() async {
    await GetIt.instance.reset();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));

    final sync = _Sync();
    when(() => sync.seerrAvailable).thenReturn(false);
    GetIt.instance.registerSingleton<PluginSyncService>(sync);

    final seerrPrefs = _SeerrPrefs();
    when(() => seerrPrefs.showRequestStatus).thenReturn(false);
    GetIt.instance.registerSingleton<SeerrPreferences>(seerrPrefs);

    final users = _Users();
    when(() => users.currentUserStream).thenAnswer((_) => const Stream.empty());
    GetIt.instance.registerSingleton<UserRepository>(users);

    final offline = _Offline();
    when(() => offline.getItem(any())).thenAnswer((_) async => null);
    GetIt.instance.registerSingleton<OfflineRepository>(offline);

    final queue = _Queue();
    final playback = _Playback();
    when(() => playback.queueService).thenReturn(queue);
    GetIt.instance.registerSingleton<PlaybackManager>(playback);
  });

  tearDown(() async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
    await GetIt.instance.reset();
  });

  Widget buttons(
    _ViewModel vm,
    bool labelsUnderCircles, {
    bool fullWidthPrimary = false,
    int? maxVisible,
    String? label,
    Locale locale = const Locale('en'),
  }) => MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: [locale],
    home: Scaffold(
      body: SingleChildScrollView(
        child: DetailActionButtons(
          viewModel: vm,
          itemId: 'movie-1',
          onSelectedMediaSourceChanged: (_) {},
          modernStyle: true,
          labelsUnderCircles: labelsUnderCircles,
          fullWidthPrimary: fullWidthPrimary,
          maxVisibleButtonsOverride: maxVisible,
          collectionsLabel: label,
          onCollectionsPressed: label == null ? null : () {},
        ),
      ),
    ),
  );

  Future<_ViewModel> pumpButtons(
    WidgetTester tester, {
    bool labelsUnderCircles = false,
    bool fullWidthPrimary = false,
    bool actionsSettled = true,
    int? maxVisible,
    String? label,
    Locale locale = const Locale('en'),
    String type = 'Movie',
  }) async {
    final vm = _ViewModel();
    when(() => vm.item).thenReturn(
      AggregatedItem(
        id: 'movie-1',
        serverId: 'server-1',
        rawData: {'Id': 'movie-1', 'Type': type},
      ),
    );
    when(() => vm.isSeerrOnly).thenReturn(false);
    when(() => vm.supportsPersonFavorites).thenReturn(true);
    when(() => vm.canOpenSeerrPersonPage).thenReturn(false);
    when(() => vm.supportsPersonalRating).thenReturn(false);
    when(() => vm.actionsSettled).thenReturn(actionsSettled);
    when(() => vm.searchesYouTubeForTrailer).thenReturn(false);
    when(() => vm.features).thenReturn(const []);

    await tester.pumpWidget(
      buttons(
        vm,
        labelsUnderCircles,
        fullWidthPrimary: fullWidthPrimary,
        maxVisible: maxVisible,
        label: label,
        locale: locale,
      ),
    );
    return vm;
  }

  testWidgets('Play keeps its label under it on a phone in landscape', (
    tester,
  ) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    await pumpButtons(tester);

    final play = find.byIcon(Icons.play_arrow);
    expect(play, findsOneWidget);
    expect(find.text('Play'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('Play')).dy,
      greaterThan(tester.getBottomLeft(play).dy),
    );
  });

  BoxDecoration nearestDecoration(WidgetTester tester, Finder of) {
    final box = find
        .ancestor(
          of: of,
          matching: find.byWidgetPredicate(
            (w) =>
                (w is AnimatedContainer && w.decoration is BoxDecoration) ||
                (w is Container && w.decoration is BoxDecoration),
          ),
        )
        .first;
    final widget = tester.widget(box);
    return (widget is AnimatedContainer
            ? widget.decoration
            : (widget as Container).decoration)!
        as BoxDecoration;
  }

  // A Play filled with the accent reads as focused when the accent is white,
  // beside the circle that really is, so until it has focus it looks like the
  // circles. Both the labeled pill and the full-width one Stage uses.
  for (final fullWidthPrimary in [false, true]) {
    testWidgets('Play without focus matches the circles '
        '(${fullWidthPrimary ? 'full width' : 'labeled pill'})', (
      tester,
    ) async {
      PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
      await pumpButtons(
        tester,
        labelsUnderCircles: true,
        fullWidthPrimary: fullWidthPrimary,
      );

      final play = nearestDecoration(tester, find.text('Play'));
      final circle = nearestDecoration(tester, find.byIcon(Icons.cast));
      expect(play.color, circle.color);
      expect(play.border!.top.color, circle.border!.top.color);
    });
  }

  // A phone shows no focus, so its Play keeps the accent fill.
  testWidgets('Play on a phone keeps the accent fill', (tester) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    await pumpButtons(tester, fullWidthPrimary: true);

    final play = nearestDecoration(tester, find.text('Play'));
    expect(play.color, AppColorScheme.accent);
  });

  Rect playPill(WidgetTester tester) => tester.getRect(
    find
        .ancestor(of: find.text('Play'), matching: find.byType(Container))
        .first,
  );

  testWidgets('a long Play label stays inside the full-width pill', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(90, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
    await pumpButtons(tester, fullWidthPrimary: true);

    expect(
      playPill(tester).right - tester.getRect(find.text('Play')).right,
      greaterThanOrEqualTo(16),
    );
  });

  // The row waits for the late lookups so a button doesn't pop in after the
  // rest, and nothing in it can be pressed or focused while it's invisible.
  testWidgets('the row stays hidden and untappable until its actions settle', (
    tester,
  ) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    await pumpButtons(tester, actionsSettled: false);

    final row = find.byType(DetailActionButtons);
    final opacity = tester.widget<AnimatedOpacity>(
      find.descendant(of: row, matching: find.byType(AnimatedOpacity)).first,
    );
    expect(opacity.opacity, 0);
    final ignore = tester.widget<IgnorePointer>(
      find.descendant(of: row, matching: find.byType(IgnorePointer)).first,
    );
    expect(ignore.ignoring, isTrue);
    // Still laid out, so the content below doesn't move when it fades in.
    expect(find.byIcon(Icons.play_arrow), findsOneWidget);
  });

  // Tiles are the 66-wide boxes with content. The padding ones are empty.
  List<Rect> tileRects(WidgetTester tester) => tester
      .widgetList<SizedBox>(
        find.byWidgetPredicate(
          (w) => w is SizedBox && w.width == 66 && w.child != null,
        ),
      )
      .map((w) => tester.getRect(find.byWidget(w)))
      .toList();

  // The revealed tiles share the collapsed row's columns, so a short last line
  // lines up under them instead of spreading its few tiles to both edges.
  Future<void> expectRevealedColumns(
    WidgetTester tester,
    int maxVisible,
  ) async {
    tester.view.physicalSize = const Size(393 * 3, 852 * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    await pumpButtons(tester, fullWidthPrimary: true, maxVisible: maxVisible);
    await tester.tap(find.byIcon(Icons.expand_more));
    await tester.pumpAndSettle();

    final rows = <double, List<double>>{};
    for (final r in tileRects(tester)) {
      // Tiles on one line share a top, and one with a longer label ends lower.
      rows.putIfAbsent(r.top.roundToDouble(), () => []).add(r.center.dx);
    }
    final lines = (rows.keys.toList()..sort()).map((k) => rows[k]!).toList();
    final columns = lines.first..sort();
    expect(lines.length, greaterThan(1));
    for (final line in lines.skip(1)) {
      // No revealed line may hold more tiles than the row above has columns.
      expect(line.length, lessThanOrEqualTo(columns.length));
      line.sort();
      for (var i = 0; i < line.length; i++) {
        expect(line[i], moreOrLessEquals(columns[i]));
      }
    }
    // The case under test: some revealed line is shorter than the first.
    expect(lines.skip(1).any((l) => l.length < columns.length), isTrue);
  }

  testWidgets('a short revealed line keeps the columns above it', (
    tester,
  ) async {
    await expectRevealedColumns(tester, 3);
  });

  // With one circle visible, the row above has two columns but a revealed line
  // has room for five tiles: the revealed lines still break at two.
  testWidgets('revealed lines break at the columns above, not the width', (
    tester,
  ) async {
    await expectRevealedColumns(tester, 2);
  });

  testWidgets('with every button on screen, Play sits above the row that '
      'scrolls', (tester) async {
    const width = 240.0;
    tester.view.physicalSize = const Size(width, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    await GetIt.instance<UserPreferences>().set(
      UserPreferences.detailButtonsMaxVisible,
      -1,
    );
    await pumpButtons(tester, fullWidthPrimary: true);
    await tester.pump();

    final play = playPill(tester);
    expect(play.width, width);
    final tiles = tileRects(tester);
    expect(tiles.map((r) => r.top).toSet().length, 1);
    expect(tiles.first.top, greaterThan(play.bottom));
    expect(tiles.last.right, greaterThan(width));

    await tester.drag(find.byIcon(Icons.cast), const Offset(-1000, 0));
    await tester.pumpAndSettle();
    expect(tileRects(tester).last.right, lessThan(width));
  });

  // The label and how it was laid out, before any shrinking.
  (RenderParagraph, {int lines, double oneLine}) laidOut(
    WidgetTester tester,
    String label,
  ) {
    final text = tester.renderObject<RenderParagraph>(
      find.text(label, findRichText: true),
    );
    final lineHeight = text.getMaxIntrinsicHeight(double.infinity);
    return (
      text,
      lines: (text.size.height / lineHeight).round(),
      oneLine: text.getMaxIntrinsicWidth(double.infinity),
    );
  }

  // The tile with [label] is the taller one, so centered it would sit higher
  // than the tiles on its line.
  void expectLevel(WidgetTester tester, String label) {
    final tiles = tileRects(tester);
    final center = tester.getCenter(find.text(label));
    final tile = tiles.singleWhere((r) => r.contains(center));
    final line = tiles.where(
      (r) => r.top < tile.bottom && r.bottom > tile.top,
    );
    expect(line.map((r) => r.height).toSet().length, greaterThan(1));
    expect(line.map((r) => r.top).toSet(), {tile.top});
  }

  // Portrait puts the tiles under Play. Sideways they share its line.
  for (final landscape in [false, true]) {
    testWidgets('a long label takes a second line and the circles stay level '
        '(${landscape ? 'landscape' : 'portrait'})', (tester) async {
      // "Add to Playlist" in Catalan.
      const label = 'Afegeix a la llista de reproducció';
      tester.view.physicalSize = landscape
          ? const Size(852, 393)
          : const Size(393, 852);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
      await pumpButtons(
        tester,
        fullWidthPrimary: !landscape,
        maxVisible: landscape ? 20 : 3,
        label: label,
      );
      if (landscape) {
        expect(
          tester.getCenter(find.byIcon(Icons.play_arrow)).dy,
          tester.getCenter(find.byIcon(Icons.cast)).dy,
        );
      }

      final (text, :lines, :oneLine) = laidOut(tester, label);
      expect(lines, 2);
      // About half as wide, so it's painted about twice as big.
      expect(text.size.width, lessThan(oneLine * 0.65));
      expectLevel(tester, label);
    });
  }

  testWidgets("a person's circles stay level", (tester) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    const german = Locale('de');
    await pumpButtons(tester, locale: german, type: 'Person');
    expectLevel(tester, lookupAppLocalizations(german).favorite);
  });

  for (final (label, expected, why) in [
    ('プレイリストに追加', 2, 'breaks without spaces'),
    ('A to Z.', 1, 'fits one line with a little shrinking'),
    ('Unwatchedness', 1, 'is one word'),
  ]) {
    testWidgets('a label that $why takes $expected', (tester) async {
      PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
      await pumpButtons(tester, maxVisible: 20, label: label);
      final (_, :lines, :oneLine) = laidOut(tester, label);
      expect(oneLine, greaterThan(66));
      expect(lines, expected);
    });
  }

  // OK on a remote mustn't press an invisible Play, and Play still gets the
  // initial focus once the row shows.
  testWidgets('Play takes focus only once the row settles', (tester) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
    final vm = await pumpButtons(tester, actionsSettled: false);
    await tester.pump();

    bool playFocused() {
      // With nothing focused the route's scope holds focus, and it wraps
      // every button.
      final node = FocusManager.instance.primaryFocus;
      final focused = node?.context;
      if (node is FocusScopeNode || focused == null) return false;
      return find
          .descendant(
            of: find.byElementPredicate((e) => e == focused),
            matching: find.byIcon(Icons.play_arrow),
          )
          .evaluate()
          .isNotEmpty;
    }

    expect(playFocused(), isFalse);

    when(() => vm.actionsSettled).thenReturn(true);
    await tester.pumpWidget(buttons(vm, false));
    await tester.pump();
    expect(playFocused(), isTrue);
  });
}
