import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/layout_tree/layout_focus.dart';
import 'package:moonfin/ui/layout_tree/screen_layout.dart';

class _Target implements LayoutFocusTarget {
  _Target(this.id, this.rect, this.log);

  final String id;
  final List<String> log;
  @override
  Rect? rect;
  @override
  bool canFocus = true;

  @override
  void focus(TraversalDirection? from, Rect? origin) => log.add(id);
}

const _catalog = LayoutBlockCatalog(
  ids: {'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i', 'art'},
  focusable: {'a', 'b', 'c', 'd', 'e', 'f', 'g', 'h', 'i'},
  required: {},
  appendOrder: [],
);

void main() {
  // column
  //   row: a | column(b, c)
  //   d
  //   grid(2): e f / g
  //   rail: h i
  //   overlay: art, which takes no focus
  final root = parseScreenLayout({
    'type': 'column',
    'children': [
      {
        'type': 'row',
        'children': [
          'a',
          {
            'type': 'column',
            'children': ['b', 'c'],
          },
        ],
      },
      'd',
      {
        'type': 'grid',
        'children': ['e', 'f', 'g'],
      },
      {
        'type': 'rail',
        'children': ['h', 'i'],
      },
      {
        'type': 'overlay',
        'children': ['art'],
      },
    ],
  }, _catalog).root!;

  const rects = {
    'a': Rect.fromLTWH(0, 0, 200, 300),
    'b': Rect.fromLTWH(240, 0, 600, 100),
    'c': Rect.fromLTWH(240, 140, 600, 160),
    'd': Rect.fromLTWH(0, 340, 840, 100),
    'e': Rect.fromLTWH(0, 480, 400, 100),
    'f': Rect.fromLTWH(440, 480, 400, 100),
    'g': Rect.fromLTWH(0, 620, 400, 100),
    'h': Rect.fromLTWH(0, 760, 400, 100),
    'i': Rect.fromLTWH(440, 760, 400, 100),
  };

  late LayoutFocusEngine engine;
  late List<String> log;
  late Map<String, _Target> targets;
  var run = 0;

  setUp(() {
    log = [];
    engine = LayoutFocusEngine(root, memoryKey: 'layout-focus-test-${run++}');
    targets = {
      for (final MapEntry(:key, :value) in rects.entries)
        key: _Target(key, value, log),
    };
    engine.targets.addAll(targets);
  });

  tearDown(() => engine.forget());

  String? move(String from, TraversalDirection d, {TextDirection? text}) {
    log.clear();
    final moved = engine.move(
      from,
      d,
      origin: rects[from],
      textDirection: text ?? TextDirection.ltr,
    );
    return moved ? log.single : null;
  }

  test('arrows move along a container and climb at its edge', () {
    expect(move('b', TraversalDirection.down), 'c');
    expect(move('c', TraversalDirection.down), 'd');
    expect(move('a', TraversalDirection.down), 'd');
    expect(move('d', TraversalDirection.down), 'e');
    expect(move('a', TraversalDirection.right), 'b');
    expect(move('c', TraversalDirection.left), 'a');
    expect(move('h', TraversalDirection.right), 'i');
  });

  test('nothing that way is a miss, for the page to hand to its nav', () {
    expect(move('a', TraversalDirection.up), isNull);
    expect(move('a', TraversalDirection.left), isNull);
    expect(move('i', TraversalDirection.right), isNull);
    expect(move('i', TraversalDirection.down), isNull);
  });

  test('a first entry lands nearest to where focus came from', () {
    // Up from d into the row: a and the column of b and c are level and both
    // in line with d, so reading order picks a.
    expect(move('d', TraversalDirection.up), 'a');
    // Right from a into the column: b is the nearer in line.
    expect(move('a', TraversalDirection.right), 'b');
    // Left from f: e is in line, g isn't.
    expect(move('f', TraversalDirection.left), 'e');
  });

  test('coming back lands on the child focus was last in', () {
    engine.noteFocused('c');
    expect(move('d', TraversalDirection.up), 'c');
    engine.noteFocused('b');
    expect(move('d', TraversalDirection.up), 'b');
    engine.forget();
    expect(move('d', TraversalDirection.up), 'a');
  });

  test('a block with nothing to focus is skipped', () {
    targets['d']!.canFocus = false;
    expect(move('c', TraversalDirection.down), 'e');
    targets['e']!.canFocus = false;
    targets['f']!.canFocus = false;
    targets['g']!.canFocus = false;
    expect(move('c', TraversalDirection.down), 'h');
  });

  test('a grid moves in both directions, nearest column first', () {
    expect(move('e', TraversalDirection.right), 'f');
    expect(move('e', TraversalDirection.down), 'g');
    expect(move('f', TraversalDirection.down), 'g');
    expect(move('g', TraversalDirection.up), 'e');
    expect(move('g', TraversalDirection.right), isNull);
  });

  test('left and right swap in right to left text', () {
    expect(move('i', TraversalDirection.left, text: TextDirection.rtl), isNull);
    expect(move('i', TraversalDirection.right, text: TextDirection.rtl), 'h');
    expect(move('b', TraversalDirection.right, text: TextDirection.rtl), 'a');
  });

  test('every focusable block can be reached and left', () {
    // A walk over arrows from a, the way a remote would go.
    final seen = {'a'};
    final queue = ['a'];
    while (queue.isNotEmpty) {
      final from = queue.removeLast();
      for (final d in TraversalDirection.values) {
        final to = move(from, d);
        if (to != null && seen.add(to)) queue.add(to);
      }
    }
    expect(seen, rects.keys.toSet());
  });
}
