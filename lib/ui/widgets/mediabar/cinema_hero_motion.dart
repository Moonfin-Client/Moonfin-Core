import 'package:flutter/widgets.dart';

/// A single finite camera move. Hover/focus freezes its current frame; turning
/// reduced motion on immediately restores a still picture and stops the ticker.
class CinemaHeroMotion extends StatefulWidget {
  const CinemaHeroMotion({
    super.key,
    required this.paused,
    required this.builder,
  });

  final bool paused;
  final Widget Function(Animation<double> zoom) builder;

  @override
  State<CinemaHeroMotion> createState() => _CinemaHeroMotionState();
}

class _CinemaHeroMotionState extends State<CinemaHeroMotion>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 10),
  );
  late final _zoom = Tween<double>(begin: 1.025, end: 1.065).animate(_controller);
  late final _pan = Tween<Offset>(
    begin: const Offset(-0.008, 0),
    end: const Offset(0.008, -0.004),
  ).animate(_controller);

  void _sync() {
    if (widget.paused || MediaQuery.disableAnimationsOf(context)) {
      _controller.stop();
    } else if (!_controller.isCompleted) {
      _controller.forward();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  @override
  void didUpdateWidget(CinemaHeroMotion oldWidget) {
    super.didUpdateWidget(oldWidget);
    _sync();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) {
      return widget.builder(const AlwaysStoppedAnimation(1));
    }
    return ClipRect(
      child: SlideTransition(position: _pan, child: widget.builder(_zoom)),
    );
  }
}
