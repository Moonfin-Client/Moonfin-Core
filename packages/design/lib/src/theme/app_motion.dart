import 'package:flutter/animation.dart';

/// Shared motion durations and easing curves across DuoFin.
///
/// Centralizes animation timing so focus rings, navigation transitions, panels,
/// and scrolling share one crisp, responsive feel.
class AppMotion {
  const AppMotion();

  /// Micro-interactions (toggles, chips, subtle hover states).
  static const Duration micro = Duration(milliseconds: 110);

  /// Focus highlights, button scales, and tab indicators.
  static const Duration fast = Duration(milliseconds: 150);

  /// Panels, drawers, sheets, and row scrolls.
  static const Duration normal = Duration(milliseconds: 200);

  /// Route / page transitions.
  static const Duration page = Duration(milliseconds: 210);

  /// Standard snappy deceleration for entrances, focus moves, and scrolling.
  static const Curve enterCurve = Curves.easeOutCubic;

  /// Clean acceleration for exits and dismissals.
  static const Curve exitCurve = Curves.easeInCubic;

  /// Smooth symmetrical easing when both endpoints matter.
  static const Curve standardCurve = Curves.fastOutSlowIn;
}
