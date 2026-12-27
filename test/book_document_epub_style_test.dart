import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/services/book_document_service.dart';

Uint8List _buildEpub() {
  final archive = Archive();
  void add(String name, String text) {
    final bytes = utf8.encode(text);
    archive.addFile(ArchiveFile(name, bytes.length, bytes));
  }

  add('META-INF/container.xml', '''
<?xml version="1.0"?>
<container><rootfiles>
<rootfile full-path="content.opf" media-type="application/oebps-package+xml"/>
</rootfiles></container>''');
  add('content.opf', '''
<?xml version="1.0"?>
<package><manifest>
<item id="one" href="one.xhtml" media-type="application/xhtml+xml"/>
</manifest><spine><itemref idref="one"/></spine></package>''');
  add('one.xhtml', '<html><body><p>Text</p></body></html>');
  return Uint8List.fromList(ZipEncoder().encode(archive));
}

void main() {
  const style = BookDocumentStyle(
    fontFamilyCss: 'Literata, serif',
    lineHeight: 1.95,
    justify: true,
  );

  test('the reader style sets the font, spacing and alignment', () {
    final html = BookDocumentService.extractEpubChapterHtml(
      _buildEpub(),
      style: style,
    ).single;

    expect(html, contains('font-family: Literata, serif !important'));
    expect(html, contains('line-height: 1.95 !important'));
    expect(html, contains('text-align: justify'));
  });

  test("the Book font keeps the book's own typography but not its size", () {
    final html = BookDocumentService.extractEpubChapterHtml(
      _buildEpub(),
      style: const BookDocumentStyle(
        fontFamilyCss: 'inherit',
        fontSizePx: 24,
        lineHeight: 1.95,
        justify: true,
        publisher: true,
      ),
    ).single;

    expect(html, isNot(contains('font-family:')));
    expect(html, isNot(contains('line-height:')));
    expect(html, isNot(contains('text-align:')));
    expect(html, contains('font-size: 24px !important'));
  });
}
