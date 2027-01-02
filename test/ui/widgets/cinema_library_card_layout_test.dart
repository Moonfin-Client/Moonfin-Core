import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/theme/app_theme.dart';
import 'package:moonfin/ui/widgets/media_card.dart';
import 'package:moonfin_design/moonfin_design.dart';

void main() {
  setUp(() => ThemeRegistry.setActiveById(ThemeRegistry.cinemaId));
  tearDown(() => ThemeRegistry.setActiveById(ThemeRegistry.moonfinId));

  for (final width in [100.0, 211.2]) {
    for (final scale in [1.0, 1.5]) {
      for (final hasSubtitle in [false, true]) {
        testWidgets(
          'Cinema card fits width=$width scale=$scale subtitle=$hasSubtitle',
          (tester) async {
            await tester.binding.setSurfaceSize(const Size(1920, 1080));
            addTearDown(() => tester.binding.setSurfaceSize(null));

            for (final ratio in [2 / 3, 1.0, 16 / 9]) {
              for (final expansion in [false, true]) {
                late double cellHeight;
                late double labelHeight;
                await tester.pumpWidget(
                  MaterialApp(
                    theme: AppTheme.buildTheme(
                      ThemeRegistry.resolveById(ThemeRegistry.cinemaId),
                    ),
                    home: MediaQuery(
                      data: MediaQueryData(
                        size: const Size(1920, 1080),
                        textScaler: TextScaler.linear(scale),
                      ),
                      child: Scaffold(
                        body: Builder(
                          builder: (context) {
                            labelHeight = MediaCard.labelHeight(
                              context,
                              hasSubtitle: hasSubtitle,
                            );
                            cellHeight = width / ratio + labelHeight;
                            return Align(
                              alignment: Alignment.topLeft,
                              child: SizedBox(
                                width: width,
                                height: cellHeight,
                                child: MediaCard(
                                  title: '007：你死我活 A long movie title',
                                  subtitle: hasSubtitle ? '2027 • 2h 15m' : null,
                                  width: double.infinity,
                                  aspectRatio: ratio,
                                  cinemaLibrary: true,
                                  cardFocusExpansion: expansion,
                                  externalIsFocused: false,
                                  onTap: () {},
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                );
                await tester.pump();
                expect(tester.takeException(), isNull);
                expect(
                  tester.getSize(find.byType(MediaCard)).height,
                  closeTo(cellHeight, 0.001),
                );
                // Without focus clearance, the artwork and labels exactly
                // fill the cell. Clearance may only reduce the artwork.
                final artwork = tester.getRect(find.byType(AspectRatio).first);
                final cell = tester.getRect(find.byType(MediaCard));
                expect(
                  artwork.bottom + labelHeight,
                  lessThanOrEqualTo(cell.bottom + 0.001),
                );
                if (!expansion) {
                  expect(
                    artwork.bottom + labelHeight,
                    closeTo(cell.bottom, 0.001),
                  );
                }
              }
            }
          },
        );
      }
    }
  }
}
