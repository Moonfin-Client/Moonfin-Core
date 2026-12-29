import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/widgets/music/music_widgets.dart';

void main() {
  testWidgets('tiles of different heights line up along the top', (
    tester,
  ) async {
    const artist = SizedBox(height: 100);
    const album = SizedBox(height: 120);
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: MusicGrid(columns: 2, children: [artist, album]),
      ),
    );

    expect(
      tester.getTopLeft(find.byWidget(artist)).dy,
      tester.getTopLeft(find.byWidget(album)).dy,
    );
  });
}
