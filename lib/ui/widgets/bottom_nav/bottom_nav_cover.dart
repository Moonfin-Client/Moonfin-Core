import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

/// Where the bottom navbar's panes sit on screen, in window coordinates, so
/// buttons floating over the page can keep clear of them.
///
/// Panes report from paint and land after the frame, one frame behind a
/// moving bar.
class BottomNavCover extends ChangeNotifier {
  final Map<Object, Rect> _rects = {};
  bool _disposed = false;

  Iterable<Rect> get rects => _rects.values;

  void report(Object owner, Rect? rect) {
    if (_disposed || _rects[owner] == rect) return;
    if (rect == null) {
      _rects.remove(owner);
    } else {
      _rects[owner] = rect;
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}

/// Hands [cover] to the panes below it, and to the page, while [active].
class BottomNavCoverScope extends InheritedWidget {
  final BottomNavCover cover;
  final bool active;

  const BottomNavCoverScope({
    super.key,
    required this.cover,
    required this.active,
    required super.child,
  });

  static BottomNavCover? maybeOf(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<BottomNavCoverScope>();
    return scope != null && scope.active ? scope.cover : null;
  }

  @override
  bool updateShouldNotify(BottomNavCoverScope oldWidget) =>
      cover != oldWidget.cover || active != oldWidget.active;
}

/// Reports where [child] paints to the nearest active [BottomNavCover].
class BottomNavCoverReporter extends StatelessWidget {
  final Widget child;

  const BottomNavCoverReporter({super.key, required this.child});

  @override
  Widget build(BuildContext context) =>
      _CoverReporter(cover: BottomNavCoverScope.maybeOf(context), child: child);
}

class _CoverReporter extends SingleChildRenderObjectWidget {
  final BottomNavCover? cover;

  const _CoverReporter({required this.cover, super.child});

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderCoverReporter(cover);

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderCoverReporter renderObject,
  ) {
    renderObject.cover = cover;
  }
}

class _RenderCoverReporter extends RenderProxyBox {
  _RenderCoverReporter(this._cover);

  BottomNavCover? _cover;
  Rect? _reported;

  set cover(BottomNavCover? value) {
    if (identical(value, _cover)) return;
    _withdraw();
    _cover = value;
    markNeedsPaint();
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    super.paint(context, offset);
    final cover = _cover;
    if (cover == null) return;
    final rect = size.isEmpty ? null : localToGlobal(Offset.zero) & size;
    if (rect == _reported) return;
    _reported = rect;
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (attached && identical(cover, _cover) && _reported == rect) {
        cover.report(this, rect);
      }
    });
  }

  @override
  void detach() {
    _withdraw();
    super.detach();
  }

  void _withdraw() {
    final cover = _cover;
    _reported = null;
    if (cover == null) return;
    SchedulerBinding.instance.addPostFrameCallback(
      (_) => cover.report(this, null),
    );
  }
}
