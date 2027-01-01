import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

/// Where the bottom navbar's panes sit, relative to the [BottomNavCoverScope]
/// that holds this, so buttons floating over the page can keep clear of them.
///
/// Panes report from paint and land after the frame, one frame behind a
/// moving bar.
class BottomNavCover extends ChangeNotifier {
  final Map<Object, Rect> _rects = {};
  bool _disposed = false;
  RenderBox? _origin;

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
/// Panes measure from this widget's top left.
class BottomNavCoverScope extends StatelessWidget {
  final BottomNavCover cover;
  final bool active;
  final Widget child;

  const BottomNavCoverScope({
    super.key,
    required this.cover,
    required this.active,
    required this.child,
  });

  static BottomNavCover? maybeOf(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<_CoverInherited>();
    return scope != null && scope.active ? scope.cover : null;
  }

  @override
  Widget build(BuildContext context) => _CoverInherited(
    cover: cover,
    active: active,
    child: _CoverOrigin(cover: cover, child: child),
  );
}

class _CoverInherited extends InheritedWidget {
  final BottomNavCover cover;
  final bool active;

  const _CoverInherited({
    required this.cover,
    required this.active,
    required super.child,
  });

  @override
  bool updateShouldNotify(_CoverInherited oldWidget) =>
      cover != oldWidget.cover || active != oldWidget.active;
}

class _CoverOrigin extends SingleChildRenderObjectWidget {
  final BottomNavCover cover;

  const _CoverOrigin({required this.cover, super.child});

  @override
  RenderObject createRenderObject(BuildContext context) =>
      _RenderCoverOrigin(cover);

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderCoverOrigin renderObject,
  ) {
    renderObject.cover = cover;
  }
}

class _RenderCoverOrigin extends RenderProxyBox {
  _RenderCoverOrigin(this._cover);

  BottomNavCover _cover;

  set cover(BottomNavCover value) {
    if (identical(value, _cover)) return;
    if (identical(_cover._origin, this)) _cover._origin = null;
    _cover = value;
    if (attached) _cover._origin = this;
  }

  @override
  void attach(PipelineOwner owner) {
    super.attach(owner);
    _cover._origin = this;
  }

  @override
  void detach() {
    if (identical(_cover._origin, this)) _cover._origin = null;
    super.detach();
  }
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
    final rect = size.isEmpty
        ? null
        : localToGlobal(Offset.zero, ancestor: cover._origin) & size;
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
