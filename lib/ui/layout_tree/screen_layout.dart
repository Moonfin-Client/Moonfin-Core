import 'package:flutter/widgets.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../preference/user_preferences.dart';
import '../../util/platform_detection.dart';

/// The containers a theme's layout tree is built from. None of them takes
/// focus. Focus moves between the blocks inside them, along their direction.
enum LayoutContainerType { column, row, grid, rail, overlay }

/// Space between a container's children.
enum LayoutGap {
  none(0),
  small(8),
  medium(16),
  large(28);

  const LayoutGap(this.points);
  final double points;
}

/// What a container draws behind its children.
enum LayoutSurface { none, card }

/// One node of a layout tree. [path] is where it sits in the tree as the
/// theme wrote it, such as `0.2.1`, so it stays the same when empty blocks
/// drop out around it.
sealed class LayoutNode {
  const LayoutNode({required this.path, this.flex = 1, this.align});

  final String path;

  /// Its share of a row's width.
  final int flex;

  /// Where it sits in the space its parent gives it. An overlay uses both
  /// directions, every other container only the horizontal one.
  final AlignmentDirectional? align;

  /// Its index among its parent's children as the theme wrote them.
  int get slot => int.parse(path.substring(path.lastIndexOf('.') + 1));
}

/// A part of the screen the app draws and owns, named by its id.
final class LayoutBlock extends LayoutNode {
  const LayoutBlock({
    required this.id,
    required super.path,
    super.flex,
    super.align,
    this.options = const {},
  });

  final String id;

  /// The block's own options the theme set, such as a backdrop's scrim, by
  /// name. Only values its screen's catalog allows get here.
  final Map<String, String> options;
}

final class LayoutContainer extends LayoutNode {
  const LayoutContainer({
    required this.type,
    required this.children,
    required super.path,
    super.flex,
    super.align,
    this.gap = LayoutGap.medium,
    this.columns = 2,
    this.itemWidth = 0.4,
    this.height,
    this.surface = LayoutSurface.none,
    this.look,
  });

  final LayoutContainerType type;
  final List<LayoutNode> children;
  final LayoutGap gap;

  /// How many cells a grid puts in each line.
  final int columns;

  /// How wide each item of a rail is, as a share of the rail's width.
  final double itemWidth;

  /// The least an overlay is tall, as a share of the screen's height.
  final double? height;

  final LayoutSurface surface;

  /// The built-in bar whose pieces, spacing and frame the tree draws with,
  /// such as `makd`. Only the top box of a screen that has looks takes one.
  final String? look;

  LayoutContainer withChildren(List<LayoutNode> children) => LayoutContainer(
    type: type,
    children: children,
    path: path,
    flex: flex,
    align: align,
    gap: gap,
    columns: columns,
    itemWidth: itemWidth,
    height: height,
    surface: surface,
    look: look,
  );

  /// This container with blocks [ids] added after its children.
  LayoutContainer withBlocks(List<String> ids) => ids.isEmpty
      ? this
      : withChildren([
          ...children,
          for (var i = 0; i < ids.length; i++)
            LayoutBlock(id: ids[i], path: '$path.${children.length + i}'),
        ]);

  /// Every block in the tree, in reading order.
  Iterable<LayoutBlock> get blocks sync* {
    for (final child in children) {
      switch (child) {
        case LayoutBlock():
          yield child;
        case LayoutContainer():
          yield* child.blocks;
      }
    }
  }

  Set<String> get blockIds => {for (final b in blocks) b.id};

  /// The block [id] anywhere in the tree, or null when it isn't placed.
  LayoutBlock? block(String id) => blocks.where((b) => b.id == id).firstOrNull;
}

/// [root] without the blocks missing from [present], and without the
/// containers that leaves empty. The top container always stays.
LayoutContainer pruneLayout(LayoutContainer root, Set<String> present) {
  LayoutNode? keep(LayoutNode node) => switch (node) {
    LayoutBlock(:final id) => present.contains(id) ? node : null,
    LayoutContainer(:final children) => () {
      final kept = [for (final child in children) ?keep(child)];
      return kept.isEmpty ? null : node.withChildren(kept);
    }(),
  };
  return root.withChildren([for (final child in root.children) ?keep(child)]);
}

/// The blocks one screen offers a layout tree.
class LayoutBlockCatalog {
  const LayoutBlockCatalog({
    required this.ids,
    required this.focusable,
    required this.required,
    required this.appendOrder,
    this.root = LayoutContainerType.column,
    this.options = const {},
    this.looks = const {},
  });

  final Set<String> ids;

  /// Blocks that can hold focus, which an overlay may only have one of.
  final Set<String> focusable;

  /// Blocks a tree has to place.
  final Set<String> required;

  /// The content blocks, in the order the app adds the ones a theme's tree
  /// leaves out, since a theme never hides content.
  final List<String> appendOrder;

  /// The container a tree has to start with. A screen that scrolls starts
  /// with a column, a fixed box like the media bar with an overlay.
  final LayoutContainerType root;

  /// Each block's own options and the values each one takes.
  final Map<String, Map<String, Set<String>>> options;

  /// The looks the tree's top box can take.
  final Set<String> looks;
}

/// The limits on a tree. The theme editor's validator keeps the same ones.
const layoutMaxDepth = 6;
const layoutMaxChildren = 24;
const layoutMaxNodes = 64;

const layoutAlignments = <String, AlignmentDirectional>{
  'topStart': AlignmentDirectional.topStart,
  'top': AlignmentDirectional.topCenter,
  'topEnd': AlignmentDirectional.topEnd,
  'start': AlignmentDirectional.centerStart,
  'center': AlignmentDirectional.center,
  'end': AlignmentDirectional.centerEnd,
  'bottomStart': AlignmentDirectional.bottomStart,
  'bottom': AlignmentDirectional.bottomCenter,
  'bottomEnd': AlignmentDirectional.bottomEnd,
};

class LayoutParseResult {
  const LayoutParseResult(this.root, this.errors);

  /// The tree, or null when it breaks a rule.
  final LayoutContainer? root;
  final List<String> errors;
}

/// Reads one tree and checks it. The theme editor's validator gives the same
/// errors. [where] is the tree's path in the theme, for the error messages.
LayoutParseResult parseScreenLayout(
  Object? json,
  LayoutBlockCatalog catalog, {
  String where = 'tree',
}) {
  final errors = <String>[];
  final seen = <String>{};
  var nodes = 0;
  final optionKeys = {
    for (final options in catalog.options.values) ...options.keys,
  };

  bool hasFocusable(LayoutNode node) => switch (node) {
    LayoutBlock(:final id) => catalog.focusable.contains(id),
    LayoutContainer(:final children) => children.any(hasFocusable),
  };

  int? whole(Map json, String key, int min, int max, String at) {
    if (!json.containsKey(key)) return null;
    final v = json[key];
    if (v is num && v == v.truncate() && v >= min && v <= max) return v.toInt();
    errors.add('$at.$key must be a whole number from $min to $max');
    return null;
  }

  double? share(Map json, String key, double min, double max, String at) {
    if (!json.containsKey(key)) return null;
    final v = json[key];
    if (v is num && v >= min && v <= max) return v.toDouble();
    errors.add('$at.$key must be a number from $min to $max');
    return null;
  }

  T? oneOf<T>(Map<String, T> choices, Object? name, String what) {
    final found = choices[name];
    if (found == null) {
      errors.add('$what must be one of ${choices.keys.join(', ')}');
    }
    return found;
  }

  LayoutNode? read(
    Object? raw,
    String path,
    String at,
    int depth,
    bool inRail,
  ) {
    if (++nodes > layoutMaxNodes) {
      if (nodes == layoutMaxNodes + 1) {
        errors.add('$where has more than $layoutMaxNodes nodes');
      }
      return null;
    }
    if (depth > layoutMaxDepth) {
      errors.add('$at is nested deeper than $layoutMaxDepth levels');
      return null;
    }
    final Map node;
    if (raw is String) {
      node = {'block': raw};
    } else if (raw is Map) {
      node = raw;
    } else {
      errors.add('$at must be a block id or an object');
      return null;
    }

    T named<T extends Enum>(String key, List<T> values, T fallback) =>
        node.containsKey(key)
        ? oneOf(values.asNameMap(), node[key], '$at.$key') ?? fallback
        : fallback;

    final flex = whole(node, 'flex', 1, 12, at) ?? 1;
    final align = node.containsKey('align')
        ? oneOf(layoutAlignments, node['align'], '$at.align')
        : null;

    final look = node['look'];
    if (node.containsKey('look')) {
      if (path != '0' || catalog.looks.isEmpty) {
        errors.add('$at.look only applies to the top box of a media bar tree');
      } else if (!catalog.looks.contains(look)) {
        errors.add('$at.look must be one of ${catalog.looks.join(', ')}');
      }
    }

    final block = node['block'];
    if (node.containsKey('block')) {
      if (node.containsKey('type')) {
        errors.add('$at has both a block and a type');
        return null;
      }
      if (block is! String || !catalog.ids.contains(block)) {
        errors.add('$at.block "$block" is not a block this screen has');
        return null;
      }
      if (!seen.add(block)) {
        errors.add('$at.block "$block" is placed more than once');
        return null;
      }
      final own = catalog.options[block] ?? const {};
      final options = <String, String>{};
      for (final key in optionKeys) {
        if (!node.containsKey(key)) continue;
        final values = own[key];
        if (values == null) {
          final owners = [
            for (final MapEntry(key: id, :value) in catalog.options.entries)
              if (value.containsKey(key)) id,
          ];
          errors.add('$at.$key only applies to ${owners.join(', ')}');
        } else if (!values.contains(node[key])) {
          errors.add('$at.$key must be one of ${values.join(', ')}');
        } else {
          options[key] = node[key] as String;
        }
      }
      return LayoutBlock(
        id: block,
        path: path,
        flex: flex,
        align: align,
        options: options,
      );
    }

    final type = oneOf(
      LayoutContainerType.values.asNameMap(),
      node['type'],
      '$at.type',
    );
    if (type == null) return null;
    if (type == LayoutContainerType.rail && inRail) {
      errors.add('$at is a rail inside a rail');
      return null;
    }
    for (final (key, owner) in const [
      ('columns', LayoutContainerType.grid),
      ('itemWidth', LayoutContainerType.rail),
      ('height', LayoutContainerType.overlay),
    ]) {
      if (node.containsKey(key) && type != owner) {
        errors.add('$at.$key only applies to a ${owner.name}');
      }
    }
    final gap = named('gap', LayoutGap.values, LayoutGap.medium);
    final columns = type == LayoutContainerType.grid
        ? whole(node, 'columns', 2, 6, at) ?? 2
        : 2;
    final itemWidth = type == LayoutContainerType.rail
        ? share(node, 'itemWidth', 0.15, 1, at) ?? 0.4
        : 0.4;
    final height = type == LayoutContainerType.overlay
        ? share(node, 'height', 0.2, 1, at)
        : null;
    final surface = named('surface', LayoutSurface.values, LayoutSurface.none);

    final rawChildren = node['children'];
    if (rawChildren is! List || rawChildren.isEmpty) {
      errors.add('$at.children must be a list with at least one node');
      return null;
    }
    if (rawChildren.length > layoutMaxChildren) {
      errors.add('$at.children has more than $layoutMaxChildren nodes');
      return null;
    }
    final children = <LayoutNode>[];
    for (var i = 0; i < rawChildren.length; i++) {
      final child = read(
        rawChildren[i],
        '$path.$i',
        '$at.children[$i]',
        depth + 1,
        inRail || type == LayoutContainerType.rail,
      );
      if (child != null) children.add(child);
    }
    if (type == LayoutContainerType.overlay &&
        children.where(hasFocusable).length > 1) {
      errors.add('$at holds more than one part that takes focus');
    }
    return LayoutContainer(
      type: type,
      children: children,
      path: path,
      flex: flex,
      align: align,
      gap: gap,
      columns: columns,
      itemWidth: itemWidth,
      height: height,
      surface: surface,
      look: path == '0' && catalog.looks.contains(look) ? look as String : null,
    );
  }

  final root = read(json, '0', where, 1, false);
  if (root is LayoutBlock) {
    errors.add('$where must be a ${catalog.root.name}');
  } else if (root is LayoutContainer && root.type != catalog.root) {
    errors.add('$where.type must be ${catalog.root.name} at the top of a tree');
  }
  for (final id in catalog.required) {
    if (!seen.contains(id)) errors.add('$where has no "$id" block');
  }
  return LayoutParseResult(
    errors.isEmpty && root is LayoutContainer ? root : null,
    errors,
  );
}

/// The tree a theme gives [screen] on a [profile] device (`tv`, `mobile` or
/// `desktop`), falling back to its `global` tree. Null when the theme has
/// none or it breaks a rule, so the screen keeps its normal style. Content
/// blocks the tree leaves out are added at the end of the top column.
LayoutContainer? themeScreenLayout(
  Map<String, dynamic>? screens,
  String screen,
  String profile,
  LayoutBlockCatalog catalog,
) {
  final selected = _screenTree(screens, screen, profile);
  if (selected == null) return null;
  final (scope, tree) = selected;
  final root = parseScreenLayout(
    tree,
    catalog,
    where: 'screens.$screen.$scope',
  ).root;
  if (root == null) return null;
  final placed = root.blockIds;
  return root.withBlocks([
    for (final id in catalog.appendOrder)
      if (!placed.contains(id)) id,
  ]);
}

(String, Object?)? _screenTree(
  Map<String, dynamic>? screens,
  String screen,
  String profile,
) {
  final trees = screens?[screen];
  if (trees is! Map) return null;
  final scope = trees.containsKey(profile) ? profile : 'global';
  return trees.containsKey(scope) ? (scope, trees[scope]) : null;
}

/// One screen a theme can lay out, by its name in the theme's `screens`.
class ThemeScreen {
  ThemeScreen(this.name, this.catalog);

  final String name;
  final LayoutBlockCatalog catalog;

  Map<String, dynamic>? _screens;
  String? _profile;
  LayoutContainer? _root;

  /// The raw tree selected for this device, without other profiles' overrides.
  Object? treeIn(ThemeSpec theme) =>
      _screenTree(theme.screens, name, PlatformDetection.formFactor)?.$2;

  /// The tree [theme] gives this screen on this device, or null when it has
  /// none.
  LayoutContainer? layoutIn(ThemeSpec theme) => themeScreenLayout(
    theme.screens,
    name,
    PlatformDetection.formFactor,
    catalog,
  );

  /// The active theme's tree. Screens read it on every build, so it's only
  /// parsed again when the theme or the form factor changes.
  LayoutContainer? get active {
    final theme = ThemeRegistry.active;
    final profile = PlatformDetection.formFactor;
    if (!identical(theme.screens, _screens) || profile != _profile) {
      _screens = theme.screens;
      _profile = profile;
      _root = layoutIn(theme);
    }
    return _root;
  }

  /// [active] once the viewer has taken the theme's layouts.
  LayoutContainer? activeFor(UserPreferences prefs) =>
      prefs.get(UserPreferences.themeScreenLayouts) ? active : null;
}
