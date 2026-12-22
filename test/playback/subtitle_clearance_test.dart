import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/playback/subtitle_clearance.dart';

void main() {
  double picture(
    double share, {
    double player = 16 / 9,
    required double picture,
    BoxFit fit = BoxFit.contain,
  }) => pictureSubtitleClearance(
    share,
    playerAspectRatio: player,
    pictureAspectRatio: picture,
    fit: fit,
  );

  test('black bars below the picture count as room', () {
    expect(picture(0.25, picture: 16 / 9), closeTo(0.25, 1e-9));
    // A picture that fills three quarters of the height, with bars of an
    // eighth above and below.
    expect(picture(0.25, picture: 64 / 27), closeTo(1 / 6, 1e-9));
    // Upright phone, where the controls don't reach the picture.
    expect(picture(0.25, player: 9 / 19.5, picture: 16 / 9), 0);
    // Bars at the sides change nothing.
    expect(picture(0.25, picture: 4 / 3), closeTo(0.25, 1e-9));
  });

  test('what a zoom cuts off at the bottom is added', () {
    // A third of a 4:3 picture is cut off, half of it at the bottom.
    expect(
      picture(0.25, picture: 4 / 3, fit: BoxFit.cover),
      closeTo((0.25 + 1 / 6) * 3 / 4, 1e-9),
    );
    // Without the controls, only what's cut off counts.
    expect(
      picture(0, picture: 4 / 3, fit: BoxFit.cover),
      closeTo(1 / 8, 1e-9),
    );
    expect(picture(0, picture: 64 / 27, fit: BoxFit.cover), 0);
    expect(picture(0, picture: 64 / 27), 0);
    expect(picture(0.25, picture: 4 / 3, fit: BoxFit.fill), 0.25);
  });
}
