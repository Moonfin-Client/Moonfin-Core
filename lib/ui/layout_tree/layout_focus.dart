import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import '../widgets/focus/hub_focus_memory.dart';
import 'screen_layout.dart';

/// What a block tells the focus engine about itself.
abstract interface class LayoutFocusTarget {
  /// Whether it has something to focus right now.
  bool get canFocus;

  /// Where it is on screen, or null before it's laid out.
  Rect? get rect;

  /// Takes focus, arriving while moving [from] that way, or with no
  /// direction for a first focus. [origin] is where focus left from.
  void focus(TraversalDirection? from, Rect? origin);
}

/// Moves D-pad focus between the blocks of a layout tree. Arrows move between
/// siblings along a container's direction. At a container's edge focus climbs
/// to the nearest container that has a sibling in that direction. Each
/// container remembers the child focus was last in. A theme can't name a
/// focus target, so every block it places can be reached.
class LayoutFocusEngine {
  LayoutFocusEngine(this.root, {required this.memoryKey}) {
    void index(LayoutContainer parent) {
      for (var i = 0; i < parent.children.length; i++) {
        final child = parent.children[i];
        _parents[child] = (parent, i);
        switch (child) {
          case LayoutBlock(:final id):
            _blocks[id] = child;
          case LayoutContainer():
            index(child);
        }
      }
    }

    index(root);
  }

  final LayoutContainer root;

  /// Prefix of this page's keys in [HubFocusMemory].
  final String memoryKey;

  final targets = <String, LayoutFocusTarget>{};
  final _parents = <LayoutNode, (LayoutContainer, int)>{};
  final _blocks = <String, LayoutBlock>{};

  /// Moves focus out of the block [blockId] towards [direction]. False when
  /// nothing in the tree lies that way, so the page can hand focus to the
  /// app's nav.
  bool move(
    String blockId,
    TraversalDirection direction, {
    Rect? origin,
    TextDirection textDirection = TextDirection.ltr,
  }) {
    LayoutNode? node = _blocks[blockId];
    if (node == null) return false;
    while (true) {
      final link = _parents[node];
      if (link == null) return false;
      final (parent, index) = link;
      for (final i in _siblings(parent, index, direction, textDirection)) {
        if (_enter(parent.children[i], direction, origin)) return true;
      }
      node = parent;
    }
  }

  /// Records that focus is now in [blockId], for every container around it.
  void noteFocused(String blockId) {
    LayoutNode? node = _blocks[blockId];
    while (node != null) {
      final link = _parents[node];
      if (link == null) return;
      final (parent, _) = link;
      HubFocusMemory.set(_memoryFor(parent), node.slot);
      node = parent;
    }
  }

  /// Drops what this page's containers remembered.
  void forget() {
    void visit(LayoutContainer container) {
      HubFocusMemory.clear(_memoryFor(container));
      for (final child in container.children) {
        if (child is LayoutContainer) visit(child);
      }
    }

    visit(root);
  }

  String _memoryFor(LayoutContainer container) =>
      '$memoryKey|${container.path}';

  /// The indexes of [parent]'s children that lie towards [direction] from
  /// the child at [index], nearest first.
  Iterable<int> _siblings(
    LayoutContainer parent,
    int index,
    TraversalDirection direction,
    TextDirection textDirection,
  ) sync* {
    final count = parent.children.length;
    final vertical =
        direction == TraversalDirection.up ||
        direction == TraversalDirection.down;
    final rtl = textDirection == TextDirection.rtl;
    // Along a line, a step forward is down, or right in left to right text.
    final forward = vertical
        ? direction == TraversalDirection.down
        : (direction == TraversalDirection.right) != rtl;
    final step = forward ? 1 : -1;
    switch (parent.type) {
      case LayoutContainerType.column ||
          LayoutContainerType.row ||
          LayoutContainerType.rail:
        if (vertical != (parent.type == LayoutContainerType.column)) return;
        for (var i = index + step; i >= 0 && i < count; i += step) {
          yield i;
        }
      case LayoutContainerType.grid:
        final columns = parent.columns;
        final row = index ~/ columns;
        final column = index % columns;
        if (!vertical) {
          for (var c = column + step; c >= 0 && c < columns; c += step) {
            final i = row * columns + c;
            if (i < count) yield i;
          }
          return;
        }
        final rows = (count + columns - 1) ~/ columns;
        for (var r = row + step; r >= 0 && r < rows; r += step) {
          final cells =
              [
                for (var c = 0; c < columns; c++)
                  if (r * columns + c < count) r * columns + c,
              ]..sort(
                (a, b) => ((a % columns) - column).abs().compareTo(
                  ((b % columns) - column).abs(),
                ),
              );
          yield* cells;
        }
      case LayoutContainerType.overlay:
        return;
    }
  }

  bool _enter(LayoutNode node, TraversalDirection? from, Rect? origin) {
    switch (node) {
      case LayoutBlock(:final id):
        final target = targets[id];
        if (target == null || !target.canFocus) return false;
        target.focus(from, origin);
        return true;
      case LayoutContainer(:final children):
        final remembered = HubFocusMemory.peek(_memoryFor(node));
        final order = _entryOrder(node, from, origin);
        if (remembered != null) {
          final i = order.indexWhere((c) => children[c].slot == remembered);
          if (i > 0) order.insert(0, order.removeAt(i));
        }
        for (final i in order) {
          if (_enter(children[i], from, origin)) return true;
        }
        return false;
    }
  }

  /// [container]'s children in the order to try them when focus arrives:
  /// nearest to where it came from, or reading order without a direction.
  List<int> _entryOrder(
    LayoutContainer container,
    TraversalDirection? from,
    Rect? origin,
  ) {
    final order = [for (var i = 0; i < container.children.length; i++) i];
    if (from == null || origin == null) return order;
    final rects = [for (final child in container.children) _rectOf(child)];
    (int, double) score(int i) {
      final r = rects[i];
      if (r == null) return (1 << 30, 0);
      final along = _distanceAlong(origin, r, from);
      final cross =
          from == TraversalDirection.up || from == TraversalDirection.down
          ? _gap(r.left, r.right, origin.left, origin.right)
          : _gap(r.top, r.bottom, origin.top, origin.bottom);
      // Children within a band of each other along the way count as level,
      // so the one most nearly in line wins among them.
      return ((along.clamp(0, double.infinity) / 32).round(), cross);
    }

    final scores = {for (final i in order) i: score(i)};
    order.sort((a, b) {
      final (aAlong, aCross) = scores[a]!;
      final (bAlong, bCross) = scores[b]!;
      final byAlong = aAlong.compareTo(bAlong);
      if (byAlong != 0) return byAlong;
      final byCross = aCross.compareTo(bCross);
      return byCross != 0 ? byCross : a.compareTo(b);
    });
    return order;
  }

  /// How far apart two spans are, zero when they overlap.
  static double _gap(double aStart, double aEnd, double bStart, double bEnd) {
    if (aEnd < bStart) return bStart - aEnd;
    if (bEnd < aStart) return aStart - bEnd;
    return 0;
  }

  /// The area the focusable blocks under [node] cover.
  Rect? _rectOf(LayoutNode node) {
    switch (node) {
      case LayoutBlock(:final id):
        final target = targets[id];
        return target != null && target.canFocus ? target.rect : null;
      case LayoutContainer(:final children):
        Rect? out;
        for (final child in children) {
          final r = _rectOf(child);
          if (r != null) out = out == null ? r : out.expandToInclude(r);
        }
        return out;
    }
  }
}

/// How far [rect] lies past [origin] moving towards [direction]. It's below
/// zero when [rect] starts before [origin]'s edge on that side.
double _distanceAlong(Rect origin, Rect rect, TraversalDirection direction) =>
    switch (direction) {
      TraversalDirection.up => origin.top - rect.bottom,
      TraversalDirection.down => rect.top - origin.bottom,
      TraversalDirection.left => origin.left - rect.right,
      TraversalDirection.right => rect.left - origin.right,
    };

/// Where [node] is on screen, or null when it isn't built.
Rect? focusRect(FocusNode? node) =>
    node?.context?.mounted == true ? node!.rect : null;

/// D-pad focus for a page laid out by a tree. Each focusable block holds its
/// stops from top to bottom. An arrow first moves to the nearest part of the
/// block in line with focus, then on through the tree.
mixin LayoutTreeFocus<T extends StatefulWidget> on State<T> {
  /// The tree as the theme wrote it. What its containers remember goes with
  /// the page.
  LayoutContainer get focusTree;

  /// Where focus goes on entering the stop [node] stands for.
  FocusNode stopEntry(FocusNode node) => node;

  /// Focuses [stop] and brings it into view.
  void focusStop(FocusNode stop);

  /// Focus leaving the tree towards [direction] with nothing in it that way.
  /// True when the page sent it somewhere else, such as the app's nav.
  bool leaveTree(TraversalDirection direction) => false;

  late final _memoryKey = 'layout-tree-${identityHashCode(this)}';
  Map<String, List<FocusNode>> _stops = const {};
  final _blockNodes = <String, FocusNode>{};
  LayoutFocusEngine? _engine;

  @override
  void dispose() {
    LayoutFocusEngine(focusTree, memoryKey: _memoryKey).forget();
    for (final node in _blockNodes.values) {
      node.dispose();
    }
    super.dispose();
  }

  /// Points focus at the blocks drawn now, [present], with each focusable
  /// block's [stops].
  void wireBlocks(Set<String> present, Map<String, List<FocusNode>> stops) {
    _stops = stops;
    _engine =
        LayoutFocusEngine(
            pruneLayout(focusTree, present),
            memoryKey: _memoryKey,
          )
          ..targets.addAll({
            for (final id in stops.keys) id: _BlockTarget(this, id),
          });
  }

  /// [child] as the focusable block [id].
  Widget focusBlock(String id, Widget child) {
    final node = _blockNodes.putIfAbsent(
      id,
      () => FocusNode(
        debugLabel: 'layout-block-$id',
        canRequestFocus: false,
        skipTraversal: true,
      ),
    );
    return Focus(
      focusNode: node,
      onFocusChange: (has) {
        if (has) _engine?.noteFocused(id);
      },
      onKeyEvent: (_, event) => _onBlockKey(id, node, event),
      child: child,
    );
  }

  /// The block that holds stop [node].
  String? blockOf(FocusNode node) {
    for (final MapEntry(:key, :value) in _stops.entries) {
      if (value.contains(node)) return key;
    }
    return null;
  }

  /// Moves focus out of block [id] towards [direction]. False when focus
  /// stays where it is.
  bool leaveBlock(String id, TraversalDirection direction, {Rect? origin}) {
    final moved = _engine?.move(
      id,
      direction,
      origin: origin ?? focusRect(FocusManager.instance.primaryFocus),
      textDirection: Directionality.of(context),
    );
    return moved == true || leaveTree(direction);
  }

  /// Moves focus [by] stops on from [node], or out of its block past the
  /// first or last stop.
  void stepStop(FocusNode node, int by) {
    final id = blockOf(node);
    if (id == null) return;
    final live = _live(id);
    final i = live.indexOf(node);
    if (i >= 0 && i + by >= 0 && i + by < live.length) {
      return focusStop(live[i + by]);
    }
    leaveBlock(
      id,
      by < 0 ? TraversalDirection.up : TraversalDirection.down,
      origin: focusRect(stopEntry(node)),
    );
  }

  /// The stops of block [id] that can take focus right now.
  List<FocusNode> _live(String id) => [
    for (final node in _stops[id] ?? const <FocusNode>[])
      if (stopEntry(node).context?.mounted == true && node.canRequestFocus)
        node,
  ];

  /// Focus arriving in block [id] towards [from], or with no direction.
  void _enter(String id, TraversalDirection? from, Rect? origin) {
    final live = _live(id);
    if (live.isEmpty) return;
    final FocusNode target;
    if (from == TraversalDirection.up) {
      target = live.last;
    } else if (origin != null &&
        (from == TraversalDirection.left || from == TraversalDirection.right)) {
      double off(FocusNode n) =>
          (stopEntry(n).rect.center.dy - origin.center.dy).abs();
      target = live.reduce((a, b) => off(b) < off(a) ? b : a);
    } else {
      target = live.first;
    }
    focusStop(target);
  }

  KeyEventResult _onBlockKey(String id, FocusNode block, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final direction = switch (event.logicalKey) {
      LogicalKeyboardKey.arrowUp => TraversalDirection.up,
      LogicalKeyboardKey.arrowDown => TraversalDirection.down,
      LogicalKeyboardKey.arrowLeft => TraversalDirection.left,
      LogicalKeyboardKey.arrowRight => TraversalDirection.right,
      _ => null,
    };
    final from = FocusManager.instance.primaryFocus;
    if (direction == null || from == null || from.context == null) {
      return KeyEventResult.ignored;
    }
    final next = _inBlock(block, from, direction);
    if (next != null) {
      FocusTraversalPolicy.defaultTraversalRequestFocusCallback(
        next,
        alignmentPolicy:
            direction == TraversalDirection.up ||
                direction == TraversalDirection.left
            ? ScrollPositionAlignmentPolicy.keepVisibleAtStart
            : ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
      );
    } else {
      leaveBlock(id, direction);
    }
    return KeyEventResult.handled;
  }

  /// The nearest part of [block] in line with [from] towards [direction],
  /// such as the next card along a row.
  FocusNode? _inBlock(
    FocusNode block,
    FocusNode from,
    TraversalDirection direction,
  ) {
    final o = from.rect;
    final vertical =
        direction == TraversalDirection.up ||
        direction == TraversalDirection.down;
    FocusNode? best;
    double? bestGap;
    for (final node in block.traversalDescendants) {
      if (node == from ||
          node is FocusScopeNode ||
          node.context?.mounted != true) {
        continue;
      }
      final r = node.rect;
      final inLine = vertical
          ? r.left < o.right && r.right > o.left
          : r.top < o.bottom && r.bottom > o.top;
      final d = _distanceAlong(o, r, direction);
      if (inLine && d >= -1 && (bestGap == null || d < bestGap)) {
        best = node;
        bestGap = d;
      }
    }
    return best;
  }
}

class _BlockTarget implements LayoutFocusTarget {
  _BlockTarget(this._page, this._id);

  final LayoutTreeFocus _page;
  final String _id;

  @override
  bool get canFocus => _page._live(_id).isNotEmpty;

  @override
  Rect? get rect => focusRect(_page._blockNodes[_id]);

  @override
  void focus(TraversalDirection? from, Rect? origin) =>
      _page._enter(_id, from, origin);
}
