import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart' show Bidi;

/// The direction [text] reads in, going by its first letter and not by the
/// interface's language.
TextDirection textDirectionOf(String text) =>
    Bidi.startsWithRtl(text) ? TextDirection.rtl : TextDirection.ltr;

/// [align] as a side of the screen in a [layout] direction, so text drawn in
/// its own direction still sits where the layout puts it.
TextAlign screenTextAlign(TextAlign? align, TextDirection layout) {
  final rtl = layout == TextDirection.rtl;
  return switch (align ?? TextAlign.start) {
    TextAlign.start => rtl ? TextAlign.right : TextAlign.left,
    TextAlign.end => rtl ? TextAlign.left : TextAlign.right,
    final other => other,
  };
}

/// Text that may not be in the interface's language, such as a title or an
/// overview from the server. It's laid out in the direction it reads in, so
/// its punctuation and its ellipsis land at its end, and it keeps the side of
/// the screen the layout gives it.
class BidiText extends StatelessWidget {
  final String? data;
  final InlineSpan? span;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  const BidiText(
    String this.data, {
    super.key,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
  }) : span = null;

  const BidiText.rich(
    InlineSpan this.span, {
    super.key,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
  }) : data = null;

  @override
  Widget build(BuildContext context) {
    final span = this.span ?? TextSpan(text: data);
    return Text.rich(
      span,
      style: style,
      textDirection: textDirectionOf(span.toPlainText()),
      textAlign: screenTextAlign(
        textAlign ?? DefaultTextStyle.of(context).textAlign,
        Directionality.of(context),
      ),
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}
