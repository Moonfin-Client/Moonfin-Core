import 'dart:async';

import 'package:flutter/material.dart';

import '../../screens/playback/hdr_overlay_capture.dart';

/// Keeps the subtitles above a player's bottom controls, and inside a picture
/// that's zoomed, for as long as it's in the tree. Draws nothing.
class SubtitleLift extends StatefulWidget {
  const SubtitleLift({
    super.key,
    required this.setClearance,
    required this.controls,
    this.pictureBottomInset = 0,
  });

  /// The player's `setSubtitleClearance`.
  final Future<void> Function(double share, {double aspectRatio})? setClearance;

  /// The key of the controls along the bottom, or null while they're hidden.
  final GlobalKey? controls;

  /// How far above the bottom of the screen the video ends.
  final double pictureBottomInset;

  @override
  State<SubtitleLift> createState() => _SubtitleLiftState();
}

class _SubtitleLiftState extends State<SubtitleLift> {
  ({double share, double aspectRatio})? _sent;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(_follow);
  }

  // Rides frames that happen anyway, so it never schedules one of its own.
  void _follow(Duration _) {
    if (!mounted) return;
    _measure();
    WidgetsBinding.instance.addPostFrameCallback(_follow);
  }

  void _measure() {
    final controls = widget.controls?.currentContext;
    final rect = controls == null ? null : physicalRect(controls);
    final view = View.of(context).physicalSize;
    final bottom =
        view.height -
        widget.pictureBottomInset * MediaQuery.devicePixelRatioOf(context);
    if (bottom <= 0) return;
    final share = rect == null
        ? 0.0
        : ((bottom - rect.top) / bottom).clamp(0.0, 1.0);
    final clearance = (share: share, aspectRatio: view.width / bottom);
    if (clearance == _sent) return;
    _sent = clearance;
    unawaited(
      widget.setClearance?.call(share, aspectRatio: clearance.aspectRatio),
    );
  }

  @override
  void didUpdateWidget(SubtitleLift oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.setClearance == widget.setClearance) return;
    unawaited(oldWidget.setClearance?.call(0));
    _sent = null;
  }

  @override
  void dispose() {
    unawaited(widget.setClearance?.call(0));
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
