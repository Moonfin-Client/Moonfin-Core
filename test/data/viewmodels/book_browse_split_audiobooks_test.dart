import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/services/row_data_source.dart';
import 'package:moonfin/data/viewmodels/book_browse_view_model.dart';
import 'package:moonfin/data/viewmodels/classic_book_browse_view_model.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Client extends Mock implements MediaServerClient {}

class _ImageApi extends Mock implements ImageApi {}

Map<String, dynamic> _file(String id, String name, String album, int? number) =>
    {
      'Id': id,
      'Name': name,
      'Type': 'AudioBook',
      'Album': album,
      'IndexNumber': ?number,
      'Path': '/books/Ada Vale/$album/$id.mp3',
      'RunTimeTicks': 1200000000,
    };

/// A library answering every item query with the same files.
class _ItemsApi extends Fake implements ItemsApi {
  static final _items = [
    _file('chapter-2', 'Chapter 2', 'Winter Harbor', 2),
    _file('chapter-1', 'Chapter 1', 'Winter Harbor', 1),
    _file('salt-road', 'The Salt Road', 'The Salt Road', null),
  ];

  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName != #getItems) {
      return Future.value(<String, dynamic>{});
    }
    final named = invocation.namedArguments;
    final filtered = named[#filters] != null || named[#isFavorite] == true;
    final start = named[#startIndex] as int? ?? 0;
    return Future.value({
      'Items': filtered ? const [] : _items.skip(start).toList(),
      'TotalRecordCount': filtered ? 0 : _items.length,
    });
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
  });

  tearDown(GetIt.instance.reset);

  late _Client client;

  setUp(() {
    client = _Client();
    when(() => client.baseUrl).thenReturn('http://server');
    when(() => client.userId).thenReturn('user-1');
    when(() => client.itemsApi).thenReturn(_ItemsApi());
    when(() => client.imageApi).thenReturn(_ImageApi());
  });

  test('a book in a file per chapter is one title in the library', () async {
    final vm = BookBrowseViewModel(
      libraryId: 'library',
      dataSource: RowDataSource(client),
      client: client,
      collectionType: 'audiobooks',
    );

    await vm.load();
    await vm.loadMorePane();

    expect(vm.titleCount, 2);
    expect(vm.paneItems.map((item) => item.id), ['chapter-1', 'salt-road']);
    expect(vm.paneItems.first.name, 'Winter Harbor');
    expect(vm.paneItems.first.runtime, const Duration(minutes: 4));
  });

  test('the Classic layout counts and lists it as one title too', () async {
    final vm = ClassicBookBrowseViewModel(
      libraryId: 'library',
      dataSource: RowDataSource(client),
      client: client,
      collectionType: 'audiobooks',
    );

    await vm.load();

    expect(vm.titleCount, 2);
    expect(vm.audiobookCount, 2);
    final all = vm.rows.last.items;
    expect(all.map((item) => item.name), ['Winter Harbor', 'The Salt Road']);
  });
}
