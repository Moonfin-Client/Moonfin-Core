import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/widgets/playback/subtitle_lift.dart';
import 'package:playback_core/playback_core.dart';

class _Backend extends Fake implements PlayerBackend {
  final shares = <double>[];
  double? aspectRatio;

  @override
  Future<void> setSubtitleClearance(
    double share, {
    double aspectRatio = 16 / 9,
  }) async {
    shares.add(share);
    this.aspectRatio = aspectRatio;
  }
}

void main() {
  final controls = GlobalKey();

  // The test view is 800 by 600.
  Widget player(
    PlayerBackend? backend, {
    double height = 150,
    double pictureBottomInset = 0,
    bool shown = true,
  }) => Directionality(
    textDirection: TextDirection.ltr,
    child: MediaQuery.fromView(
      view: WidgetsBinding.instance.platformDispatcher.views.first,
      child: Stack(
        children: [
          if (backend != null) ...[
            if (shown)
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: SizedBox(key: controls, height: height),
              ),
            SubtitleLift(
              setClearance: backend.setSubtitleClearance,
              controls: controls,
              pictureBottomInset: pictureBottomInset,
            ),
          ],
        ],
      ),
    ),
  );

  testWidgets('follows the controls and puts the subtitles back after them', (
    tester,
  ) async {
    final backend = _Backend();
    await tester.pumpWidget(player(backend));
    expect(backend.shares, [0.25]);
    expect(backend.aspectRatio, 800 / 600);

    await tester.pumpWidget(player(backend));
    await tester.pumpWidget(player(backend, height: 300));
    expect(backend.shares, [0.25, 0.5]);

    await tester.pumpWidget(player(null));
    expect(backend.shares.last, 0);
  });

  testWidgets('leaves subtitles alone when the video ends above the controls', (
    tester,
  ) async {
    final backend = _Backend();
    await tester.pumpWidget(player(backend, pictureBottomInset: 300));
    expect(backend.shares, [0]);
  });

  testWidgets('says what shape the player has while its controls are hidden', (
    tester,
  ) async {
    final backend = _Backend();
    await tester.pumpWidget(player(backend));
    await tester.pumpWidget(player(backend, shown: false));
    expect(backend.shares, [0.25, 0]);
    expect(backend.aspectRatio, 800 / 600);

    tester.view.physicalSize = const Size(2400, 1200);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(player(backend, shown: false));
    expect(backend.shares, [0.25, 0, 0]);
    expect(backend.aspectRatio, 2);
  });

  testWidgets('hands over to the next player', (tester) async {
    final first = _Backend();
    final second = _Backend();
    await tester.pumpWidget(player(first));
    await tester.pumpWidget(player(second));
    expect(first.shares, [0.25, 0]);
    expect(second.shares, [0.25]);
  });
}
