import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/layout_tree/layout_tree_view.dart';
import 'package:moonfin/ui/layout_tree/screen_layout.dart';
import 'package:moonfin/ui/screens/detail/layout/detail_layout.dart';
import 'package:moonfin/ui/widgets/mediabar/media_bar_layout.dart';

LayoutContainer _tree(Object json) =>
    parseScreenLayout(json, detailsLayoutBlocks).root!;

Widget _box(String id, double height) =>
    SizedBox(key: ValueKey(id), height: height);

Future<void> _pump(WidgetTester tester, Widget child) async {
  tester.view.physicalSize = const Size(1920, 1080);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(body: SingleChildScrollView(child: child)),
    ),
  );
}

void main() {
  test('pruneLayout drops missing blocks and the containers they empty', () {
    final root = _tree({
      'type': 'column',
      'children': [
        'actions',
        {
          'type': 'row',
          'children': ['cast', 'similar'],
        },
        {
          'type': 'column',
          'children': [
            {
              'type': 'row',
              'children': ['extras'],
            },
          ],
        },
      ],
    });
    final pruned = pruneLayout(root, {'actions', 'similar'});
    expect(pruned.blocks.map((b) => b.id), ['actions', 'similar']);
    expect(pruned.children, hasLength(2));
    expect(
      (pruned.children[1] as LayoutContainer).children.single.path,
      '0.1.1',
    );
    expect(pruneLayout(root, const {}).children, isEmpty);
  });

  testWidgets('a row shares its width by flex', (tester) async {
    await _pump(
      tester,
      LayoutTreeView(
        root: _tree({
          'type': 'column',
          'children': [
            {
              'type': 'row',
              'gap': 'none',
              'children': [
                {'block': 'poster', 'flex': 1},
                {'block': 'actions', 'flex': 3},
              ],
            },
          ],
        }),
        blocks: {'poster': _box('poster', 10), 'actions': _box('actions', 10)},
      ),
    );
    expect(tester.getSize(find.byKey(const ValueKey('poster'))).width, 480);
    expect(tester.getSize(find.byKey(const ValueKey('actions'))).width, 1440);
  });

  testWidgets('a cell is cut only where it meets a neighbor', (tester) async {
    for (final type in ['row', 'rail']) {
      await _pump(
        tester,
        LayoutTreeView(
          root: _tree({
            'type': 'column',
            'children': [
              'actions',
              {
                'type': type,
                'children': ['cast', 'similar', 'extras'],
              },
            ],
          }),
          blocks: {
            for (final id in ['actions', 'cast', 'similar', 'extras'])
              id: _box(id, 40),
          },
        ),
      );
      final clippers = tester
          .widgetList<ClipRect>(find.byType(ClipRect))
          .map((c) => c.clipper)
          .whereType<LineCellClipper>()
          .map((c) => (c.leading, c.trailing, c.room))
          .toList();
      // Half the default medium gap each side, so neighbors never overlap.
      expect(clippers, [(false, true, 8), (true, true, 8), (true, false, 8)]);
    }

    const rtl = LineCellClipper(
      leading: true,
      trailing: false,
      textDirection: TextDirection.rtl,
    );
    final clip = rtl.getClip(const Size(100, 50));
    expect(clip.right, 116);
    expect(clip.left, lessThan(-1000));
  });

  testWidgets('a grid puts its children in lines', (tester) async {
    await _pump(
      tester,
      LayoutTreeView(
        root: _tree({
          'type': 'column',
          'children': [
            {
              'type': 'grid',
              'gap': 'none',
              'columns': 2,
              'children': ['actions', 'cast', 'similar'],
            },
          ],
        }),
        blocks: {
          'actions': _box('actions', 50),
          'cast': _box('cast', 50),
          'similar': _box('similar', 50),
        },
      ),
    );
    expect(
      tester.getTopLeft(find.byKey(const ValueKey('cast'))),
      const Offset(960, 0),
    );
    expect(
      tester.getTopLeft(find.byKey(const ValueKey('similar'))),
      const Offset(0, 50),
    );
  });

  testWidgets('an overlay sizes to its tallest layer and fills behind it', (
    tester,
  ) async {
    await _pump(
      tester,
      LayoutTreeView(
        root: _tree({
          'type': 'column',
          'children': [
            {
              'type': 'overlay',
              'gap': 'large',
              'children': [
                'backdrop',
                {'block': 'actions', 'align': 'bottomStart'},
              ],
            },
          ],
        }),
        blocks: {
          'backdrop': const SizedBox.expand(key: ValueKey('backdrop')),
          'actions': const SizedBox(
            key: ValueKey('actions'),
            width: 100,
            height: 40,
          ),
        },
        fill: detailsFillBlocks,
      ),
    );
    final backdrop = tester.getRect(find.byKey(const ValueKey('backdrop')));
    expect(backdrop, const Rect.fromLTWH(0, 0, 1920, 40 + 2 * 28));
    expect(
      tester.getTopLeft(find.byKey(const ValueKey('actions'))),
      const Offset(28, 28),
    );
  });

  testWidgets('the top overlay keeps clear of its insets, but bleed blocks '
      'run to its edges', (tester) async {
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final root = parseScreenLayout({
      'type': 'overlay',
      'gap': 'small',
      'children': [
        'backdrop',
        'arrows',
        {'block': 'logo', 'align': 'topStart'},
        {'block': 'dots', 'align': 'bottomEnd'},
      ],
    }, mediaBarLayoutBlocks).root!;
    await tester.pumpWidget(
      MaterialApp(
        home: Align(
          alignment: Alignment.topLeft,
          child: SizedBox(
            height: 600,
            child: LayoutTreeView(
              root: root,
              blocks: {
                'backdrop': const SizedBox.expand(key: ValueKey('backdrop')),
                'arrows': const SizedBox.expand(key: ValueKey('arrows')),
                'logo': const SizedBox(
                  key: ValueKey('logo'),
                  width: 50,
                  height: 20,
                ),
                'dots': const SizedBox(
                  key: ValueKey('dots'),
                  width: 30,
                  height: 10,
                ),
              },
              fill: const {'backdrop', 'arrows'},
              bleed: const {'backdrop'},
              rootInsets: const EdgeInsets.fromLTRB(100, 40, 60, 20),
            ),
          ),
        ),
      ),
    );
    expect(
      tester.getRect(find.byKey(const ValueKey('backdrop'))),
      const Rect.fromLTWH(0, 0, 1920, 600),
    );
    expect(
      tester.getRect(find.byKey(const ValueKey('arrows'))),
      const Rect.fromLTRB(100, 40, 1920 - 60, 600 - 20),
    );
    expect(
      tester.getTopLeft(find.byKey(const ValueKey('logo'))),
      const Offset(100 + 8, 40 + 8),
    );
    expect(
      tester.getBottomRight(find.byKey(const ValueKey('dots'))),
      const Offset(1920 - 60 - 8, 600 - 20 - 8),
    );
  });

  testWidgets('a card container is drawn by the card builder', (tester) async {
    await _pump(
      tester,
      LayoutTreeView(
        root: _tree({
          'type': 'column',
          'children': [
            {
              'type': 'row',
              'surface': 'card',
              'children': ['title', 'actions'],
            },
          ],
        }),
        blocks: {'title': _box('title', 10), 'actions': _box('actions', 10)},
        card: (child) => Container(key: const ValueKey('card'), child: child),
      ),
    );
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('card')),
        matching: find.byKey(const ValueKey('title')),
      ),
      findsOneWidget,
    );
    expect(find.byKey(const ValueKey('card')), findsOneWidget);
  });

  testWidgets('an overlay is at least its share of the screen tall', (
    tester,
  ) async {
    await _pump(
      tester,
      LayoutTreeView(
        root: _tree({
          'type': 'column',
          'children': [
            {
              'type': 'overlay',
              'height': 0.5,
              'gap': 'none',
              'children': [
                'backdrop',
                {'block': 'actions', 'align': 'bottomEnd'},
              ],
            },
          ],
        }),
        blocks: {
          'backdrop': const SizedBox.expand(key: ValueKey('backdrop')),
          'actions': const SizedBox(
            key: ValueKey('actions'),
            width: 100,
            height: 40,
          ),
        },
        fill: detailsFillBlocks,
      ),
    );
    expect(tester.getSize(find.byKey(const ValueKey('backdrop'))).height, 540);
    expect(
      tester.getBottomRight(find.byKey(const ValueKey('actions'))),
      const Offset(1920, 540),
    );
  });

  testWidgets('a rail scrolls a focused item into view on its own', (
    tester,
  ) async {
    final nodes = [for (var i = 0; i < 4; i++) FocusNode()];
    addTearDown(() {
      for (final n in nodes) {
        n.dispose();
      }
    });
    final ids = ['cast', 'similar', 'extras', 'collections'];
    await _pump(
      tester,
      LayoutTreeView(
        root: _tree({
          'type': 'column',
          'children': [
            {'type': 'rail', 'itemWidth': 0.6, 'gap': 'none', 'children': ids},
            'actions',
          ],
        }),
        blocks: {
          for (var i = 0; i < 4; i++)
            ids[i]: Focus(
              focusNode: nodes[i],
              child: SizedBox(key: ValueKey(ids[i]), height: 100),
            ),
          'actions': _box('actions', 10),
        },
      ),
    );
    final page = tester.getTopLeft(find.byKey(const ValueKey('actions')));
    nodes[3].requestFocus();
    await tester.pumpAndSettle();
    final last = tester.getRect(find.byKey(const ValueKey('collections')));
    expect(last.right, closeTo(1920, 0.5));
    expect(tester.getTopLeft(find.byKey(const ValueKey('actions'))), page);
  });

  testWidgets('dragging a row of cards past its end moves the rail', (
    tester,
  ) async {
    Widget cards(String id) => SizedBox(
      key: ValueKey(id),
      height: 100,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [for (var i = 0; i < 20; i++) const SizedBox(width: 100)],
      ),
    );
    await _pump(
      tester,
      LayoutTreeView(
        root: _tree({
          'type': 'column',
          'children': [
            {
              'type': 'rail',
              'itemWidth': 0.6,
              'gap': 'none',
              'children': ['cast', 'similar'],
            },
            'actions',
          ],
        }),
        blocks: {
          'cast': cards('cast'),
          'similar': cards('similar'),
          'actions': _box('actions', 10),
        },
      ),
    );
    final before = tester.getTopLeft(find.byKey(const ValueKey('similar')));
    await tester.drag(
      find.byKey(const ValueKey('cast')),
      const Offset(-200, 0),
    );
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(find.byKey(const ValueKey('similar'))), before);
    await tester.drag(
      find.byKey(const ValueKey('cast')),
      const Offset(-3000, 0),
    );
    await tester.pumpAndSettle();
    final after = tester.getTopLeft(find.byKey(const ValueKey('similar')));
    expect(after.dx, lessThan(before.dx));

    final drag = await tester.startGesture(
      tester.getCenter(find.byKey(const ValueKey('similar'))),
    );
    await drag.moveBy(const Offset(70, 0));
    await drag.moveBy(const Offset(50, 0));
    await tester.pump();
    final edge = tester.getTopLeft(find.byKey(const ValueKey('similar')));
    await drag.moveBy(const Offset(100, 0));
    await tester.pump();
    await drag.up();
    await tester.pumpAndSettle();
    final back = tester.getTopLeft(find.byKey(const ValueKey('similar')));
    expect(back.dx - edge.dx, closeTo(100, 0.5));
  }, variant: TargetPlatformVariant({
    TargetPlatform.android,
    TargetPlatform.iOS,
  }));

  testWidgets('every tree in the good fixture lays out', (tester) async {
    final details =
        (jsonDecode(
              File(
                'packages/design/test/fixtures/themes/good/fixture_v2_screens.theme.json',
              ).readAsStringSync(),
            ) as Map<String, dynamic>)['screens']['details']
            as Map<String, dynamic>;
    for (final scope in ['global', 'tv', 'desktop']) {
      final root = _tree(details[scope] as Object);
      await _pump(
        tester,
        LayoutTreeView(
          root: root,
          blocks: {
            for (final b in root.blocks)
              b.id: b.id == 'backdrop'
                  ? const SizedBox.expand()
                  : SizedBox(height: 40, child: Text(b.id)),
          },
          fill: detailsFillBlocks,
        ),
      );
      expect(tester.takeException(), isNull, reason: scope);
      for (final b in root.blocks.where((b) => b.id != 'backdrop')) {
        expect(find.text(b.id), findsOneWidget, reason: '$scope ${b.id}');
      }
    }
  });
}
