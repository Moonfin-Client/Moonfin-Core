import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/screensaver/screensaver_view.dart';
import 'package:moonfin/ui/widgets/offline_aware_image.dart';

import '../../support/artwork_fixture.dart';

void main() {
  testWidgets('a slide zooms without a layer of its own to shake', (
    tester,
  ) async {
    CachedNetworkImageProvider.defaultCacheManager = FakeArtworkCacheManager(
      File('assets/images/logo_and_text.png'),
    );
    addTearDown(PaintingBinding.instance.imageCache.clear);
    await tester.runAsync(() async {
      await tester.pumpWidget(
        const Directionality(
          textDirection: TextDirection.ltr,
          child: ScreensaverSlide(url: 'http://server/backdrop'),
        ),
      );
      for (var i = 0; i < 100 && tester.any(find.byType(ColoredBox)); i++) {
        await Future<void>.delayed(const Duration(milliseconds: 20));
        await tester.pump();
      }
    });
    await tester.pump(const Duration(seconds: 15));

    final zoom = tester.widget<ScaleTransition>(find.byType(ScaleTransition));
    expect(zoom.scale.value, closeTo(1.05, 0.02));
    // The one at the root scales to the screen's pixels.
    expect(tester.layers.whereType<TransformLayer>(), hasLength(1));
  });

  testWidgets('a slide loads ahead of what the app behind it asks for', (
    tester,
  ) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: ScreensaverSlide(url: ''),
      ),
    );

    final image = tester.widget<OfflineAwareImage>(
      find.byType(OfflineAwareImage),
    );
    expect(image.priority, ImageFetchPriority.high);
  });
}
