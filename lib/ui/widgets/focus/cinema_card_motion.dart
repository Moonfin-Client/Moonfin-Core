import 'package:flutter/material.dart';

/// Immediate neighbors move without relaying out a rail or grid. Bounds are
/// measured on focus changes, never on animation ticks.
Offset cinemaNeighborOffset(Rect card, Rect focused) {
  final delta = card.center - focused.center;
  final sameRow = delta.dy.abs() < focused.height * 0.4;
  final sameColumn = delta.dx.abs() < focused.width * 0.4;
  if (sameRow && delta.dx.abs() > 1 &&
      delta.dx.abs() < (card.width + focused.width) * 0.75) {
    return Offset(delta.dx.sign * 5, 0);
  }
  if (sameColumn && delta.dy.abs() > 1 &&
      delta.dy.abs() < (card.height + focused.height) * 0.75) {
    return Offset(0, delta.dy.sign * 4);
  }
  return Offset.zero;
}

class CinemaCardMotion extends StatefulWidget {
  const CinemaCardMotion({super.key, required this.active, required this.child});
  final bool active;
  final Widget child;

  @override
  State<CinemaCardMotion> createState() => _CinemaCardMotionState();
}

class _CinemaCardMotionState extends State<CinemaCardMotion> {
  static final _cards = <_CinemaCardMotionState>{};
  static _CinemaCardMotionState? _active;
  final _boundsKey = GlobalKey();
  Offset _offset = Offset.zero;
  static bool _scheduled = false;

  Rect? get _bounds {
    final box = _boundsKey.currentContext?.findRenderObject();
    return box is RenderBox && box.attached && box.hasSize
        ? box.localToGlobal(Offset.zero) & box.size
        : null;
  }

  @override
  void initState() {
    super.initState();
    _cards.add(this);
  }

  void _schedule() {
    if (widget.active) {
      _active = this;
    } else if (_active == this) {
      _active = null;
    }
    // A whole rail can mount at once. Coalesce its measurements into one pass.
    if (_scheduled) return;
    _scheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scheduled = false;
      _refresh();
    });
  }

  static void _refresh() {
    final active = _active;
    final focusBounds = active?._bounds;
    for (final card in _cards) {
      if (!card.mounted) continue;
      final bounds = card._bounds;
      final sameRoute = active != null &&
          ModalRoute.of(card.context) == ModalRoute.of(active.context);
      final offset = sameRoute && card != active && bounds != null &&
              focusBounds != null &&
              !MediaQuery.disableAnimationsOf(card.context)
          ? cinemaNeighborOffset(bounds, focusBounds)
          : Offset.zero;
      if (offset != card._offset) card.setState(() => card._offset = offset);
    }
  }

  @override
  void didUpdateWidget(CinemaCardMotion oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.active != widget.active) _schedule();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _schedule();
  }

  @override
  void dispose() {
    _cards.remove(this);
    if (_active == this) {
      _active = null;
      WidgetsBinding.instance.addPostFrameCallback((_) => _refresh());
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduced = MediaQuery.disableAnimationsOf(context);
    return SizedBox(
      key: _boundsKey,
      child: TweenAnimationBuilder<Offset>(
        tween: Tween(end: reduced ? Offset.zero : _offset),
        duration: reduced ? Duration.zero : const Duration(milliseconds: 280),
        curve: Curves.easeOutBack,
        builder: (context, offset, child) =>
            Transform.translate(offset: offset, child: child),
        child: widget.child,
      ),
    );
  }
}
