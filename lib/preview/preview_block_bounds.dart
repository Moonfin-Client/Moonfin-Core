import 'package:flutter/widgets.dart';

/// Marks [child] as the block [id] of [screen]'s layout tree while it's
/// mounted, so the theme editor can be told where it landed. It adds no
/// render object, so the block lays out as it would without it.
class PreviewBlockBounds extends StatefulWidget {
  const PreviewBlockBounds({
    super.key,
    required this.screen,
    required this.id,
    required this.child,
  });

  /// The theme screen whose tree placed it, so a page the viewer opened from
  /// inside the app isn't outlined as the screen being arranged.
  final String screen;
  final String id;
  final Widget child;

  @override
  State<PreviewBlockBounds> createState() => _PreviewBlockBoundsState();
}

final _mounted = <_PreviewBlockBoundsState>{};

class _PreviewBlockBoundsState extends State<PreviewBlockBounds> {
  ModalRoute<Object?>? _route;

  @override
  void initState() {
    super.initState();
    _mounted.add(this);
  }

  @override
  void dispose() {
    _mounted.remove(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _route = ModalRoute.of(context);
    return widget.child;
  }

  /// Where the block sits in the view, or null when it has no size yet or
  /// its route is covered, as Home is under a title's page.
  Rect? get _rect {
    if (!(_route?.isCurrent ?? true)) return null;
    final box = context.findRenderObject();
    if (box is! RenderBox ||
        !box.attached ||
        !box.hasSize ||
        box.size.isEmpty) {
      return null;
    }
    return MatrixUtils.transformRect(
      box.getTransformTo(null),
      Offset.zero & box.size,
    );
  }
}

/// Every block on screen with its screen and rect, `[x, y, width, height]`
/// in logical pixels from the view's top left, rounded to whole numbers.
List<Map<String, Object>> previewBlockRects() => [
  for (final block in _mounted)
    if (block._rect case final rect?)
      {
        'screen': block.widget.screen,
        'id': block.widget.id,
        'rect': [
          for (final v in [rect.left, rect.top, rect.width, rect.height])
            v.round(),
        ],
      },
];
