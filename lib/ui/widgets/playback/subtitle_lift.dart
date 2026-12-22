import 'dart:async';

import 'package:flutter/material.dart';
import 'package:playback_core/playback_core.dart';

import '../../screens/playback/hdr_overlay_capture.dart';

/// Keeps the subtitles above a player's bottom controls for as long as it's in
/// the tree. Draws nothing.
class SubtitleLift extends StatefulWidget {
  const SubtitleLift({
    super.key,
    required this.backend,
    required this.controls,
    this.pictureBottomInset = 0,
  });

  final PlayerBackend? backend;

  /// The key of the controls along the bottom.
  final GlobalKey controls;

  /// How far above the bottom of the screen the video ends.
  final double pictureBottomInset;

  @override
  State<SubtitleLift> createState() => _SubtitleLiftState();
}

class _SubtitleLiftState extends State<SubtitleLift> {
  double _share = 0;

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
    final controls = widget.controls.currentContext;
    final rect = controls == null ? null : physicalRect(controls);
    if (rect == null) return;
    final view = View.of(context).physicalSize;
    final bottom =
        view.height -
        widget.pictureBottomInset * MediaQuery.devicePixelRatioOf(context);
    if (bottom <= 0) return;
    final share = ((bottom - rect.top) / bottom).clamp(0.0, 1.0);
    if (share == _share) return;
    _share = share;
    unawaited(
      widget.backend?.setSubtitleClearance(
        share,
        aspectRatio: view.width / bottom,
      ),
    );
  }

  @override
  void didUpdateWidget(SubtitleLift oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (identical(oldWidget.backend, widget.backend)) return;
    unawaited(oldWidget.backend?.setSubtitleClearance(0));
    _share = 0;
  }

  @override
  void dispose() {
    unawaited(widget.backend?.setSubtitleClearance(0));
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
