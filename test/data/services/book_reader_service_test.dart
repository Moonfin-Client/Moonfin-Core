import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/services/book_reader_service.dart';

AggregatedItem _book(Map<String, dynamic> raw) =>
    AggregatedItem(id: 'b1', serverId: 's1', rawData: {'Type': 'Book', ...raw});

void main() {
  test('a # in a file path is part of the name, not a URI fragment', () {
    final item = _book({'Path': '/comics/Batman #12.cbz'});

    expect(BookReaderService.detectExtension(item), 'cbz');
    expect(BookReaderService.fileName(item), 'Batman #12.cbz');
  });

  test('the file name comes from a Windows path too', () {
    final item = _book({'Path': r'D:\Books\Dune.epub'});

    expect(BookReaderService.fileName(item), 'Dune.epub');
    expect(BookReaderService.detectExtension(item), 'epub');
  });

  group('newerServerPageIndex', () {
    AggregatedItem progress(int ticks, [String? lastPlayed]) => _book({
      'UserData': {
        'PlaybackPositionTicks': ticks,
        'LastPlayedDate': ?lastPlayed,
      },
    });
    final localSave = DateTime.utc(2026, 10, 17, 12);

    test('reads the page index on the jellyfin-web scale', () {
      expect(BookReaderService.newerServerPageIndex(progress(30000)), 3);
    });

    test('a book with no server position has no server page', () {
      expect(BookReaderService.newerServerPageIndex(progress(0)), isNull);
    });

    test('a later save on another device wins, even going backwards', () {
      final item = progress(20000, '2026-10-17T12:05:00.0000000Z');

      expect(
        BookReaderService.newerServerPageIndex(item, localSavedAt: localSave),
        2,
      );
    });

    test("this device's later save wins over an older server position", () {
      final item = progress(90000, '2026-10-17T11:55:00.0000000Z');

      expect(
        BookReaderService.newerServerPageIndex(item, localSavedAt: localSave),
        isNull,
      );
    });

    test('an undated server position loses to a dated local save', () {
      expect(
        BookReaderService.newerServerPageIndex(
          progress(90000),
          localSavedAt: localSave,
        ),
        isNull,
      );
    });
  });

  group('EPUB progress', () {
    AggregatedItem progress(int ticks, [String? lastPlayed]) => _book({
      'UserData': {
        'PlaybackPositionTicks': ticks,
        'LastPlayedDate': ?lastPlayed,
      },
    });
    final localSave = DateTime.utc(2026, 10, 17, 12);

    test('ticks are the fraction of one second, clamped', () {
      expect(BookReaderService.epubTicks(0), 0);
      expect(BookReaderService.epubTicks(0.25), 2500000);
      expect(BookReaderService.epubTicks(1), 10000000);
      expect(BookReaderService.epubTicks(1.4), 10000000);
      expect(BookReaderService.epubTicks(-0.2), 0);
    });

    test('a saved location comes back through epub.js percentages', () {
      // epub.js reports location / total and restores ceil(total * fraction).
      for (final total in [1, 7, 300, 1023, 4096, 25000]) {
        for (var location = 0; location <= total; location++) {
          final ticks = BookReaderService.epubTicks(location / total);
          final restored = (total * ticks / BookReaderService.epubTicksPerBook)
              .ceil();
          expect(restored, location, reason: '$location of $total');
        }
      }
    });

    test('reads the server fraction when there is no local place', () {
      expect(
        BookReaderService.newerServerEpubFraction(progress(2500000)),
        0.25,
      );
      expect(BookReaderService.newerServerEpubFraction(progress(0)), isNull);
    });

    test('a server position past the end reads as the end', () {
      expect(BookReaderService.newerServerEpubFraction(progress(12000000)), 1);
    });

    test('a later save on another device wins', () {
      final item = progress(4000000, '2026-10-17T12:05:00.0000000Z');

      expect(
        BookReaderService.newerServerEpubFraction(
          item,
          localTicks: 6000000,
          localSavedAt: localSave,
        ),
        0.4,
      );
    });

    test('the position this device reported keeps its exact place', () {
      // The report itself stamps the server a moment after the local save.
      final item = progress(6000000, '2026-10-17T12:00:01.0000000Z');

      expect(
        BookReaderService.newerServerEpubFraction(
          item,
          localTicks: 6000000,
          localSavedAt: localSave,
        ),
        isNull,
      );
    });

    test("this device's later save wins over an older server position", () {
      final item = progress(4000000, '2026-10-17T11:55:00.0000000Z');

      expect(
        BookReaderService.newerServerEpubFraction(
          item,
          localTicks: 6000000,
          localSavedAt: localSave,
        ),
        isNull,
      );
    });
  });

  test('falls back to the item name when there is no path', () {
    final item = _book({'Path': '  ', 'Name': 'Dune'});

    expect(BookReaderService.fileName(item), 'Dune');
    expect(BookReaderService.detectExtension(item), isNull);
  });

  test('a dot in a title is no format, so the container decides', () {
    final item = _book({'Name': 'Saga Vol. 2', 'Container': 'cbz'});

    expect(BookReaderService.detectExtension(item), 'cbz');
  });

  test('a title that ends in a real format still names it', () {
    expect(BookReaderService.detectExtension(_book({'Name': 'Dune.epub'})), 'epub');
  });

  test('comic pages sort by number and skip macOS resource forks', () {
    final names = [
      '__MACOSX/Issue 1/._page2.jpg',
      'Issue 1/page10.jpg',
      'Issue 1/.thumb.png',
      'Issue 1/Page2.JPG',
      'Issue 1/page1.png',
      'Issue 1/ComicInfo.xml',
    ].where(BookReaderService.isComicPageName).toList()
      ..sort(BookReaderService.compareComicPageNames);

    expect(names, ['Issue 1/page1.png', 'Issue 1/Page2.JPG', 'Issue 1/page10.jpg']);
  });

  group('ComicInfo.xml', () {
    test('manga read right to left, double pages and page shapes', () {
      final info = BookReaderService.parseComicInfo('''
<?xml version="1.0"?>
<ComicInfo>
  <Series>Test</Series>
  <Manga>YesAndRightToLeft</Manga>
  <Pages>
    <Page Image="0" Type="FrontCover" ImageWidth="800" ImageHeight="1200" />
    <Page Image="3" DoublePage="True" ImageWidth="1600" ImageHeight="1200"/>
  </Pages>
</ComicInfo>''')!;

      expect(info.rightToLeft, isTrue);
      expect(info.doublePages, {3});
      expect(info.aspects[0], closeTo(0.667, 0.001));
      expect(info.aspects[3], closeTo(1.333, 0.001));
    });

    test('a manga flag alone is no reading direction', () {
      expect(
        BookReaderService.parseComicInfo(
          '<ComicInfo><Manga>Yes</Manga></ComicInfo>',
        ),
        isNull,
      );
    });
  });

  test('spreads keep the cover and wide pages alone', () {
    expect(BookReaderService.comicSpreads(7, (_) => false), [
      (0, null),
      (1, 2),
      (3, 4),
      (5, 6),
    ]);
    // Page 3 is drawn across both sides, so 2 has no partner after it.
    expect(BookReaderService.comicSpreads(7, (i) => i == 3), [
      (0, null),
      (1, 2),
      (3, null),
      (4, 5),
      (6, null),
    ]);
  });

  group('nextIssue', () {
    AggregatedItem issue(
      String id,
      String name, {
      int? index,
      String? series,
    }) => AggregatedItem(
      id: id,
      serverId: 's1',
      rawData: {
        'Type': 'Book',
        'Name': name,
        'Path': '/comics/$name.cbz',
        'IndexNumber': ?index,
        'SeriesName': ?series,
      },
    );

    test('goes by number, then by name with numbers as numbers', () {
      final books = [
        issue('c', 'Saga 10'),
        issue('a', 'Saga 2'),
        issue('b', 'Saga 9'),
      ];
      expect(BookReaderService.nextIssue(books[1], books)?.id, 'b');
      expect(BookReaderService.nextIssue(books[2], books)?.id, 'c');
      expect(BookReaderService.nextIssue(books[0], books), isNull);

      final numbered = [
        issue('x', 'Zeta', index: 1),
        issue('y', 'Alpha', index: 2),
      ];
      expect(BookReaderService.nextIssue(numbered[0], numbered)?.id, 'y');
    });

    test('skips other series and books that aren\'t comics', () {
      final current = issue('a', 'Saga 1', series: 'Saga');
      final books = [
        current,
        issue('b', 'Saga 1 Artbook', series: 'Saga Extras'),
        AggregatedItem(
          id: 'p',
          serverId: 's1',
          rawData: {
            'Type': 'Book',
            'Name': 'Saga 1.5',
            'Path': '/c/Saga 1.5.pdf',
          },
        ),
        issue('c', 'Saga 2', series: 'Saga'),
      ];
      expect(BookReaderService.nextIssue(current, books)?.id, 'c');
    });
  });
}
