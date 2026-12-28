import 'package:flutter/foundation.dart';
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
import 'package:moonfin/l10n/app_localizations_en.dart';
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

// A label as long as many translations have it.
class _LongLabels extends AppLocalizationsEn {
  _LongLabels([this.favorite = 'Add this to the list of favorites']);

  @override
  final String favorite;
}

class _LongLabelsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _LongLabelsDelegate(this.labels);

  final _LongLabels labels;

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<AppLocalizations> load(Locale locale) =>
      SynchronousFuture(labels);

  @override
  bool shouldReload(_LongLabelsDelegate old) => false;
}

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
    _LongLabels? longLabels,
  }) => MaterialApp(
    // The first delegate of a type wins.
    localizationsDelegates: [
      if (longLabels != null) _LongLabelsDelegate(longLabels),
      ...AppLocalizations.localizationsDelegates,
    ],
    supportedLocales: const [Locale('en')],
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
    _LongLabels? longLabels,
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
    when(() => vm.personAccounts).thenReturn(null);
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
        longLabels: longLabels,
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

  testWidgets('a long Play label stays inside the full-width pill', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(90, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
    await pumpButtons(tester, fullWidthPrimary: true);

    final label = find.text('Play');
    final pill = find.ancestor(of: label, matching: find.byType(Container));
    expect(
      tester.getRect(pill.first).right - tester.getRect(label).right,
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

    // Tiles are the 66-wide boxes with content; the padding ones are empty.
    final tiles = tester
        .widgetList<SizedBox>(
          find.byWidgetPredicate(
            (w) => w is SizedBox && w.width == 66 && w.child != null,
          ),
        )
        .map((w) => tester.getRect(find.byWidget(w)))
        .toList();
    final rows = <double, List<double>>{};
    for (final r in tiles) {
      // Tiles on one line share their top; a longer label ends lower.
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

  RenderParagraph paragraph(WidgetTester tester, Finder text) =>
      tester.renderObject(
        find.descendant(of: text, matching: find.byType(RichText)),
      );

  int lineCount(RenderParagraph text) => text
      .getBoxesForSelection(
        TextSelection(
          baseOffset: 0,
          extentOffset: text.text.toPlainText().length,
        ),
      )
      .map((box) => box.top)
      .toSet()
      .length;

  // How much smaller than its font size the text is painted.
  double shrink(WidgetTester tester, Finder text) =>
      tester.getRect(text).height / tester.getSize(text).height;

  double oneLineShrink(RenderParagraph text) =>
      66 / text.getMaxIntrinsicWidth(double.infinity);

  // Many translations are twice as long as the English, and shrunk to one line
  // they can't be read.
  testWidgets('a long label takes a second line and the circles stay level', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(393 * 3, 852 * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    await pumpButtons(
      tester,
      fullWidthPrimary: true,
      maxVisible: 2,
      longLabels: _LongLabels(),
    );
    await tester.tap(find.byIcon(Icons.expand_more));
    await tester.pumpAndSettle();

    final label = find.text(_LongLabels().favorite);
    final text = paragraph(tester, label);
    expect(lineCount(text), 2);
    expect(shrink(tester, label), greaterThan(oneLineShrink(text) * 1.5));

    // The tile is taller, but its circle is level with one on the same line.
    final tile = find.ancestor(
      of: label,
      matching: find.byWidgetPredicate((w) => w is SizedBox && w.width == 66),
    );
    final top = tester.getRect(tile).top;
    final level = tester
        .widgetList(
          find.byWidgetPredicate(
            (w) => w is SizedBox && w.width == 66 && w.child != null,
          ),
        )
        .map((w) => tester.getRect(find.byWidget(w)))
        .where((r) => r.overlaps(Rect.fromLTRB(0, top, 393, top + 48)));
    expect(level.length, greaterThan(1));
    expect(level.map((r) => r.top).toSet(), {top});
    expect(level.map((r) => r.height).toSet().length, greaterThan(1));
  });

  // Sideways the tiles share their line with Play, and none are folded away.
  testWidgets('the circles stay level on a phone in landscape', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(852 * 3, 393 * 3);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    await pumpButtons(tester, maxVisible: 20, longLabels: _LongLabels());

    expect(find.byIcon(Icons.expand_more), findsNothing);
    final label = find.text(_LongLabels().favorite);
    expect(lineCount(paragraph(tester, label)), 2);
    final tiles = tester
        .widgetList(
          find.byWidgetPredicate(
            (w) => w is SizedBox && w.width == 66 && w.child != null,
          ),
        )
        .map((w) => tester.getRect(find.byWidget(w)));
    expect(tiles.length, greaterThan(2));
    expect(tiles.map((r) => r.top).toSet().length, 1);
    expect(tiles.map((r) => r.height).toSet().length, greaterThan(1));
  });

  testWidgets('a long label with no spaces takes a second line too', (
    tester,
  ) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    // "Add to Playlist" in Japanese.
    final labels = _LongLabels('プレイリストに追加');
    await pumpButtons(tester, maxVisible: 20, longLabels: labels);

    final label = find.text(labels.favorite);
    final text = paragraph(tester, label);
    expect(lineCount(text), 2);
    expect(shrink(tester, label), greaterThan(oneLineShrink(text) * 1.5));
  });

  testWidgets("a person's circles stay level", (tester) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    await pumpButtons(tester, longLabels: _LongLabels(), type: 'Person');

    final tiles = tester
        .widgetList(
          find.byWidgetPredicate(
            (w) => w is SizedBox && w.width == 66 && w.child != null,
          ),
        )
        .map((w) => tester.getRect(find.byWidget(w)));
    expect(tiles.length, greaterThan(1));
    expect(tiles.map((r) => r.top).toSet().length, 1);
    expect(tiles.map((r) => r.height).toSet().length, greaterThan(1));
  });

  testWidgets('a one-word label is never split', (
    tester,
  ) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    await pumpButtons(tester, fullWidthPrimary: true, maxVisible: 3);
    await tester.tap(find.byIcon(Icons.expand_more));
    await tester.pumpAndSettle();

    for (final text in tester.widgetList<Text>(
      find.descendant(
        of: find.byWidgetPredicate((w) => w is SizedBox && w.width == 66),
        matching: find.byType(Text),
      ),
    )) {
      if (text.data!.contains(' ')) continue;
      expect(
        lineCount(paragraph(tester, find.byWidget(text))),
        1,
        reason: text.data,
      );
    }
  });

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
