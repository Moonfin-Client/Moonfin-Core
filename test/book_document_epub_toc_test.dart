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
<rootfile full-path="OEBPS/content.opf" media-type="application/oebps-package+xml"/>
</rootfiles></container>''');
  add('OEBPS/content.opf', '''
<?xml version="1.0"?>
<package><manifest>
<item id="ncx" href="toc.ncx" media-type="application/x-dtbncx+xml"/>
<item id="cover" href="cover.xhtml" media-type="application/xhtml+xml"/>
<item id="body" href="text/book.xhtml" media-type="application/xhtml+xml"/>
</manifest>
<spine toc="ncx"><itemref idref="cover"/><itemref idref="body"/></spine></package>''');
  add('OEBPS/toc.ncx', '''
<ncx><navMap>
<navPoint id="n1"><navLabel><text>Tom &amp; Jerry&#8217;s Start</text></navLabel>
<content src="text/book.xhtml"/></navPoint>
<navPoint id="n2"><navLabel><text>Part &#x2161;</text></navLabel>
<content src="text/book.xhtml#part2"/>
<navPoint id="n3"><navLabel><text>A &lt;Note&gt; &copy;</text></navLabel>
<content src="text/book.xhtml#note"/></navPoint>
</navPoint>
</navMap></ncx>''');
  add('OEBPS/cover.xhtml', '<html><body><p>Cover</p></body></html>');
  add(
    'OEBPS/text/book.xhtml',
    '<html><body><p>One</p><h2 id="part2">Two</h2><p id="note">N</p></body></html>',
  );
  return Uint8List.fromList(ZipEncoder().encode(archive));
}

void main() {
  test('entries in one chapter file keep the anchor they point at', () {
    final toc = BookDocumentService.extractEpubTocEntries(_buildEpub());

    expect(toc.map((e) => (e.chapterIndex, e.anchor, e.depth)), [
      (1, null, 0),
      (1, 'part2', 0),
      (1, 'note', 1),
    ]);
  });

  test('titles come back with their character references decoded', () {
    final toc = BookDocumentService.extractEpubTocEntries(_buildEpub());

    expect(toc.map((e) => e.title), [
      'Tom & Jerry’s Start',
      'Part Ⅱ',
      'A <Note> &copy;',
    ]);
  });
}
