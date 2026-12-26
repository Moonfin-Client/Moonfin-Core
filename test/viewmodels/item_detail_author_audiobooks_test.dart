import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/repositories/item_mutation_repository.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Client extends Mock implements MediaServerClient {}

class _Tmdb extends Mock implements TmdbRepository {}

class _PluginSyncService extends Mock implements PluginSyncService {}

/// A server where each artist has items of several types, answering an item
/// query with the ones of the types asked for.
class _ItemsApi extends Fake implements ItemsApi {
  static const Map<String, List<Map<String, dynamic>>> _byArtist = {
    'author': [
      {'Id': 'book-1', 'Type': 'AudioBook', 'Name': 'The Lighthouse Keeper'},
      {'Id': 'book-2', 'Type': 'AudioBook', 'Name': 'The Salt Road'},
    ],
    'chapters': [
      {
        'Id': 'chapter-3',
        'Type': 'AudioBook',
        'Name': 'Chapter 3',
        'Album': 'Winter Harbor',
        'IndexNumber': 3,
        'Path': '/books/Ada Vale/Winter Harbor/03.mp3',
      },
      {
        'Id': 'chapter-2',
        'Type': 'AudioBook',
        'Name': 'Chapter 2',
        'Album': 'Winter Harbor',
        'IndexNumber': 2,
        'Path': '/books/Ada Vale/Winter Harbor/02.mp3',
      },
      {
        'Id': 'chapter-1',
        'Type': 'AudioBook',
        'Name': 'Chapter 1',
        'Album': 'Winter Harbor',
        'IndexNumber': 1,
        'Path': '/books/Ada Vale/Winter Harbor/01.mp3',
        'UserData': <String, dynamic>{'Played': true},
      },
      {
        'Id': 'book-2',
        'Type': 'AudioBook',
        'Name': 'The Salt Road',
        'Album': 'The Salt Road',
        'Path': '/books/Ada Vale/The Salt Road/The Salt Road.m4b',
      },
    ],
    'series': [
      {
        'Id': 'tide-2',
        'Type': 'AudioBook',
        'Name': 'High Tide',
        'Album': 'Tide',
        'Path': r'D:\Books\Ada Vale\High Tide\High Tide.m4b',
      },
      {
        'Id': 'tide-1',
        'Type': 'AudioBook',
        'Name': 'Low Tide',
        'Album': 'Tide',
        'Path': r'D:\Books\Ada Vale\Low Tide\Low Tide.m4b',
      },
      {'Id': 'tide-4', 'Type': 'AudioBook', 'Name': 'Rip Tide', 'Album': 'Tide'},
      {'Id': 'tide-3', 'Type': 'AudioBook', 'Name': 'Neap Tide', 'Album': 'Tide'},
    ],
    'band': [
      {'Id': 'album-1', 'Type': 'MusicAlbum', 'Name': 'First'},
      {'Id': 'song-1', 'Type': 'Audio', 'Name': 'One'},
      {'Id': 'song-2', 'Type': 'Audio', 'Name': 'Two'},
    ],
  };

  @override
  Future<Map<String, dynamic>> getItem(
    String itemId, {
    String? fields,
    String? mediaSourceId,
  }) async => {'Id': itemId, 'Name': itemId, 'Type': 'MusicArtist'};

  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName != #getItems) {
      return super.noSuchMethod(invocation);
    }
    final named = invocation.namedArguments;
    final artist = (named[#artistIds] as List<String>).single;
    final types = named[#includeItemTypes] as List<String>;
    return Future.value({
      'Items': [
        for (final item in _byArtist[artist]!)
          if (types.contains(item['Type'])) item,
      ],
    });
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    await GetIt.instance.reset();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
    final pluginSync = _PluginSyncService();
    when(() => pluginSync.seerrAvailable).thenReturn(false);
    GetIt.instance.registerSingleton<PluginSyncService>(pluginSync);
  });

  tearDown(GetIt.instance.reset);

  Future<ItemDetailViewModel> open(String artistId) async {
    final client = _Client();
    when(() => client.itemsApi).thenReturn(_ItemsApi());
    when(() => client.baseUrl).thenReturn('http://server');
    final tmdb = _Tmdb();
    final vm = ItemDetailViewModel(
      itemId: artistId,
      client: client,
      mutations: ItemMutationRepository(client),
      mdbListRepository: MdbListRepository(client, tmdb),
      tmdbRepository: tmdb,
    );
    await vm.load();
    for (var i = 0; i < 100 && vm.tracks.isEmpty; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }
    return vm;
  }

  test("an author's page lists their audiobooks and has them to play", () async {
    final vm = await open('author');

    expect(vm.albums.map((i) => i.id), ['book-1', 'book-2']);
    expect(vm.tracks.map((i) => i.id), ['book-1', 'book-2']);
  });

  test('a book in a file per chapter is one card that opens where it was left', () async {
    final vm = await open('chapters');

    expect(vm.albums.map((i) => i.id), ['chapter-2', 'book-2']);
    expect(vm.albums.map((i) => i.name), ['Winter Harbor', 'The Salt Road']);
    expect(vm.tracks, hasLength(4));
    expect(areAudiobooks(vm.albums), isTrue);
  });

  test('books sharing an album name stay a card each unless they share a folder', () async {
    final vm = await open('series');

    expect(vm.albums.map((i) => i.name), [
      'High Tide',
      'Low Tide',
      'Rip Tide',
      'Neap Tide',
    ]);
  });

  test("a music artist's page keeps its albums and songs apart", () async {
    final vm = await open('band');

    expect(vm.albums.map((i) => i.id), ['album-1']);
    expect(vm.tracks.map((i) => i.id), ['song-1', 'song-2']);
    expect(areAudiobooks(vm.albums), isFalse);
  });
}
