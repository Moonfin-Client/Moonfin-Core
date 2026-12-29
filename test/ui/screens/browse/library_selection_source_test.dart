import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/ui/screens/browse/library_selection.dart';
import 'package:moonfin/ui/screens/browse/library_selection_bar.dart';

import 'library_multi_select_harness.dart';

AggregatedItem _item(String id, {String type = 'Movie', String? serverId}) =>
    AggregatedItem(
      id: id,
      serverId: serverId ?? 'a',
      rawData: fakeItem(id, type: type),
    );

/// A page with rows of its own, the way a collection has them.
class _Rows extends SelectionSource {
  _Rows(this.rows);

  List<List<AggregatedItem>> rows;

  /// What [loadRest] adds as one more row, one per call. Null fails the load.
  final later = <List<AggregatedItem>?>[];
  int synced = 0;

  @override
  Object? shownBy = 'by type';

  @override
  List<AggregatedItem> get shownCards => [for (final row in rows) ...row];

  @override
  bool get ready => true;

  @override
  bool get hasMore => later.isNotEmpty;

  @override
  bool get loadingMore => false;

  @override
  int get loadedCount => shownCards.length;

  @override
  Future<void> loadRest() async {
    final row = later.first;
    if (row == null) return;
    later.removeAt(0);
    rows = [...rows, row];
  }

  @override
  Future<void> syncMarked() async => synced++;
}

void main() {
  setUp(() => setUpLibrary(FakeServer('a')));
  tearDown(tearDownLibrary);

  final movies = [
    _item('tmdb:movie:1'),
    _item('m1'),
    _item('9', serverId: 'seerr'),
    _item('m2'),
  ];
  final series = [_item('s1', type: 'Series'), _item('s2', type: 'Series')];
  final other = [_item('e1', type: 'Episode'), _item('b1', type: 'BoxSet')];

  late _Rows source;
  late LibrarySelection selection;
  setUp(() {
    source = _Rows([movies, series, other]);
    selection = LibrarySelection(source);
  });
  tearDown(() => selection.dispose());

  List<String> selected() => [for (final item in selection.items) item.id];

  test('starts from an item, without its place on the page', () {
    selection.start(series[1]);
    expect(selected(), ['s2']);
  });

  test('a range runs on over the rows in the order they show, past titles '
      'only in Seerr and types that can\'t be selected', () {
    selection.start(movies[1]);
    selection.selectThrough(other[1]);
    expect(selected(), ['m1', 'm2', 's1', 's2', 'b1']);

    selection.deselectAll();
    selection.toggle(series[0]);
    selection.selectThrough(movies[1]);
    expect(selected(), ['m1', 'm2', 's1']);
  });

  test('a title only in Seerr is never selected', () async {
    selection.start();
    for (final item in [movies[0], movies[2]]) {
      selection.toggle(item);
      selection.selectThrough(item);
    }
    expect(selected(), isEmpty);

    await selection.selectAll();
    expect(selected(), ['m1', 'm2', 's1', 's2', 'b1']);
    expect(selection.allSelected, isTrue);
    await selection.invert();
    expect(selected(), isEmpty);
  });

  test('a card no longer there doesn\'t start it', () {
    selection.start(_item('gone'));
    expect(selection.active, isFalse);
  });

  test('a title in two rows counts from the card that was used', () {
    source.rows = [
      [movies[1], movies[3]],
      [series[0], movies[1], series[1]],
    ];
    selection.start(movies[1], 3);
    selection.selectThrough(series[1], 4);
    expect(selected(), ['m1', 's2']);
  });

  test('Select All loads the rest, and says when part of it fails', () async {
    source.later.addAll([
      [_item('m3')],
      null,
    ]);
    selection.start();
    expect(await selection.selectAll(), isFalse);
    expect(selected(), contains('m3'));

    source.later.clear();
    expect(await selection.selectAll(), isTrue);
  });

  test('another way of showing the cards drops the selection', () {
    selection.start(movies[1]);
    selection.listChanged();
    expect(selection.count, 1);

    source.shownBy = 'by release';
    selection.listChanged();
    expect(selection.active, isTrue);
    expect(selection.count, 0);
  });

  test('marking fetches the new state and ends the mode', () async {
    selection.start(movies[1]);
    selection.toggle(series[0]);
    final failures = await selection.markAll(played: true);

    expect(failures?.count, 0);
    expect(server.userLibraryApi.sent, ['+m1', '+s1']);
    expect(source.synced, 1);
    expect(selection.active, isFalse);
  });

  testWidgets('in a narrow panel on a TV the bar can leave its button names '
      'out, and a title only in Seerr first keeps every button', (
    tester,
  ) async {
    useLayout(tester, Layout.tv);
    selection.start();
    Future<void> pumpBar({required bool names}) => tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 440,
              child: LibrarySelectionBar(
                selection: selection,
                compact: false,
                gutter: 10,
                namesOnTv: names,
                onLeaveUp: () {},
                onLeaveDown: () {},
                onLeaveLeft: null,
                onItemChanged: () {},
              ),
            ),
          ),
        ),
      ),
    );

    await pumpBar(names: true);
    expect(find.text('Select All'), findsOneWidget);

    await pumpBar(names: false);
    expect(find.text('Select All'), findsNothing);
    final panel = tester.getRect(find.byType(LibrarySelectionBar));
    for (final icon in [
      Icons.close,
      Icons.select_all,
      Icons.flip_to_front,
      Icons.visibility_outlined,
      Icons.visibility_off_outlined,
      Icons.collections_bookmark,
      Icons.playlist_add,
    ]) {
      final button = tester.getRect(barButton(icon));
      expect(button.left, greaterThan(panel.left + 10), reason: '$icon');
      expect(button.right, lessThan(panel.right - 10), reason: '$icon');
    }
    expect(tester.takeException(), isNull);
  });
}
