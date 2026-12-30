import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/widgets/bidi_text.dart';
import 'package:moonfin/ui/widgets/marquee_text.dart';

void main() {
  test('a string reads in the direction of its first letter', () {
    expect(textDirectionOf('Dexter: Resurrection'), TextDirection.ltr);
    expect(textDirectionOf('40.64 GB'), TextDirection.ltr);
    expect(textDirectionOf('il/18+'), TextDirection.ltr);
    expect(textDirectionOf('2017'), TextDirection.ltr);
    expect(textDirectionOf('אלכס חולה אהבה'), TextDirection.rtl);
    expect(textDirectionOf('ע1 פ5 - One World'), TextDirection.rtl);
  });

  Future<RenderParagraph> drawn(
    WidgetTester tester,
    TextDirection layout,
    Widget text,
  ) async {
    await tester.pumpWidget(Directionality(textDirection: layout, child: text));
    return tester.renderObject<RenderParagraph>(find.byType(RichText));
  }

  testWidgets('English in a right to left layout reads left to right and '
      'stays on the right', (tester) async {
    final text = await drawn(
      tester,
      TextDirection.rtl,
      const BidiText('One ring to rule them all.'),
    );
    expect(text.textDirection, TextDirection.ltr);
    expect(text.textAlign, TextAlign.right);
  });

  testWidgets('Hebrew in a left to right layout reads right to left and '
      'stays on the left', (tester) async {
    final text = await drawn(
      tester,
      TextDirection.ltr,
      const BidiText('אלכס חולה אהבה'),
    );
    expect(text.textDirection, TextDirection.rtl);
    expect(text.textAlign, TextAlign.left);
  });

  testWidgets('a centered line stays centered', (tester) async {
    final text = await drawn(
      tester,
      TextDirection.rtl,
      const BidiText('Tagline', textAlign: TextAlign.center),
    );
    expect(text.textAlign, TextAlign.center);
  });

  testWidgets('a marquee line that fits follows its own text too', (
    tester,
  ) async {
    final text = await drawn(
      tester,
      TextDirection.rtl,
      const SizedBox(
        width: 400,
        child: MarqueeText(text: 'Dexter', style: TextStyle(fontSize: 14)),
      ),
    );
    expect(text.textDirection, TextDirection.ltr);
    expect(text.textAlign, TextAlign.right);
  });
}
