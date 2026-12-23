import 'dart:math' as math;

import 'package:flutter/painting.dart';

/// How much of the picture's own height the bottom [share] of the player
/// covers, for a player that places subtitles by the picture. Black bars take
/// up part of it, and a picture that's cut off at the bottom hides some more.
double pictureSubtitleClearance(
  double share, {
  required double playerAspectRatio,
  required double pictureAspectRatio,
  required BoxFit fit,
}) {
  final ratio = playerAspectRatio / pictureAspectRatio;
  final height = switch (fit) {
    BoxFit.cover => math.max(1.0, ratio),
    BoxFit.fill => 1.0,
    _ => math.min(1.0, ratio),
  };
  return ((share - (1 - height) / 2) / height).clamp(0.0, 1.0);
}

/// How much to enlarge text subtitles for a player that sizes them by the
/// frame alone, so a scope title gets text as large as a 16:9 title does on the
/// same screen.
double textSubtitleFrameScale({
  required double frameAspect,
  required double screenAspect,
}) {
  final reference = math.max(16 / 9, screenAspect);
  return math.max(1.0, frameAspect / reference);
}
