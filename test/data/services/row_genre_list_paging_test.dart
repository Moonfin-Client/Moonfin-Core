import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/services/row_data_source.dart';
import 'package:server_core/server_core.dart';

class _Client extends Mock implements MediaServerClient {}

/// Lists [count] genres in pages, each with one title except the [empty] ones.
class _GenreItems extends Fake implements ItemsApi {
  _GenreItems(this.count, {this.empty = const {}});

  final int count;
  final Set<String> empty;
  final pages = <int>[];
  var artworkRequests = 0;

  @override
  dynamic noSuchMethod(Invocation invocation) {
    final args = invocation.namedArguments;
    if (invocation.memberName == #getGenres) {
      final start = args[#startIndex] as int? ?? 0;
      pages.add(start);
      final genres = [
        for (var i = 0; i < count; i++)
          {'Id': 'g$i', 'Name': 'g$i', 'Type': 'Genre'},
      ];
      return Future<Map<String, dynamic>>.value({
        'Items': genres.skip(start).take(args[#limit] as int).toList(),
        'TotalRecordCount': count,
      });
    }
    artworkRequests++;
    final bare = empty.contains((args[#genreIds] as List).single);
    return Future<Map<String, dynamic>>.value({
      'Items': [
        if (!bare) {'Id': 'm', 'Name': 'm', 'Type': 'Movie'},
      ],
      'TotalRecordCount': bare ? 0 : 1,
    });
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<List<String>> pagedToTheEnd(_GenreItems api) async {
    final client = _Client();
    when(() => client.itemsApi).thenReturn(api);
    final source = RowDataSource(client);
    var row = await source.loadGenres('srv');
    for (var i = 0; i < 10 && row.hasMore; i++) {
      final (items, total) = await source.loadMore(row: row, serverId: 'srv');
      row = row.copyWith(items: items, totalCount: total);
    }
    return [for (final item in row.items) item.id];
  }

  test('the genre list pages past thirty to its last genre', () async {
    final api = _GenreItems(40);

    expect(await pagedToTheEnd(api), [for (var i = 0; i < 40; i++) 'g$i']);
    expect(api.pages, [0, 15, 30]);
    expect(api.artworkRequests, 40);
  });

  test("genres with nothing to show don't end the list early", () async {
    final api = _GenreItems(40, empty: {'g3', 'g20'});

    expect(await pagedToTheEnd(api), [
      for (var i = 0; i < 40; i++)
        if (i != 3 && i != 20) 'g$i',
    ]);
    expect(api.pages, [0, 15, 30]);
  });

  test('a list that fits its first page asks for nothing more', () async {
    final full = _GenreItems(15);
    final short = _GenreItems(15, empty: {'g3'});

    expect(await pagedToTheEnd(full), hasLength(15));
    expect(await pagedToTheEnd(short), hasLength(14));
    expect(full.pages, [0]);
    expect(short.pages, [0]);
  });
}
