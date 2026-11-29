import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

import 'platform_detection.dart';
import 'scroll_sensitivity_binding.dart';

/// Glides to where a mouse wheel notch lands on Linux and Windows, where
/// Flutter jumps there in one frame. Every other platform keeps Flutter's own
/// scroll position.
class WheelScrollController extends ScrollController {
  /// Where a running glide will stop, or null when there isn't one.
  double? get glideTarget {
    final position = positions.singleOrNull;
    return position is _WheelScrollPosition ? position._glide?.target : null;
  }

  @override
  ScrollPosition createScrollPosition(
    ScrollPhysics physics,
    ScrollContext context,
    ScrollPosition? oldPosition,
  ) => PlatformDetection.isLinux || PlatformDetection.isWindows
      ? _WheelScrollPosition(
          physics: physics,
          context: context,
          oldPosition: oldPosition,
        )
      : super.createScrollPosition(physics, context, oldPosition);
}

class _WheelScrollPosition extends ScrollPositionWithSingleContext {
  _WheelScrollPosition({
    required super.physics,
    required super.context,
    super.oldPosition,
  });

  /// Trackpoints and high resolution wheels also report as a mouse, in steps
  /// smaller than this. They're already smooth, so a glide would only add lag.
  static const _smallestNotch = 20.0;

  _Glide? get _glide {
    final current = activity;
    return current is _WheelActivity ? current.glide : null;
  }

  @override
  void correctBy(double correction) {
    super.correctBy(correction);
    // Without this the next frame of a glide would undo the correction.
    _glide?.shift(correction);
  }

  @override
  void pointerScroll(double delta) {
    final glide = _glide;
    final small =
        delta.abs() < _smallestNotch * ScrollSensitivityBinding.current;
    if (delta == 0.0 ||
        SemanticsBinding.instance.disableAnimations ||
        (glide == null && small)) {
      super.pointerScroll(delta);
      return;
    }

    // The same way adds to what's left. Turning back drops it, so the list
    // reverses within about 30 ms. A small step always adds, because it can be
    // the sideways part of a diagonal scroll.
    final adds =
        glide != null && (small || (glide.target - pixels) * delta > 0);
    final target = ((adds ? glide.target : pixels) + delta).clamp(
      minScrollExtent,
      maxScrollExtent,
    );
    if (glide != null) {
      // A new activity would restart the ticker, which holds still for its
      // first frame, so a fast spin would stutter.
      glide.target = target;
    } else {
      beginActivity(
        _WheelActivity(this, _Glide(pixels, target), context.vsync),
      );
    }
    updateUserScrollDirection(
      delta > 0.0 ? ScrollDirection.reverse : ScrollDirection.forward,
    );
  }
}

class _WheelActivity extends DrivenScrollActivity {
  _WheelActivity(
    ScrollActivityDelegate delegate,
    this.glide,
    TickerProvider vsync,
  ) : super.simulation(delegate, glide, vsync: vsync);

  final _Glide glide;

  // Cards still take hover and clicks while the list moves.
  @override
  bool get shouldIgnorePointer => false;
}

/// A critically damped spring. It keeps its speed when [target] moves, so a
/// new notch or a reversal doesn't jolt it.
class _Glide extends Simulation {
  _Glide(this._position, this.target);

  /// Settles one notch in a little over 200 ms. Higher is quicker.
  static const _stiffness = 30.0;

  double target;
  double _position;
  double _velocity = 0.0;
  double _time = 0.0;

  void shift(double correction) {
    _position += correction;
    target += correction;
  }

  @override
  double x(double time) {
    final elapsed = time - _time;
    final left = _position - target;
    final pull = _velocity + _stiffness * left;
    final decay = math.exp(-_stiffness * elapsed);
    final newLeft = (left + pull * elapsed) * decay;
    _velocity = (_velocity - _stiffness * pull * elapsed) * decay;
    _time = time;
    return _position = newLeft.abs() < 0.5 ? target : target + newLeft;
  }

  @override
  double dx(double time) => _velocity;

  @override
  bool isDone(double time) => _position == target;
}
