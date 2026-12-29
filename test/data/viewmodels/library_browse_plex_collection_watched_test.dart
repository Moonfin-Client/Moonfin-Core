import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/services/user_data_sync.dart';
import 'package:moonfin/data/viewmodels/library_browse_view_model.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:server_core/server_core.dart';
import 'package:server_plex/src/api/plex_items_api.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Client extends Fake implements MediaServerClient {
  _Client(this.itemsApi);
  @override
  final ItemsApi itemsApi;
  @override
  String get baseUrl => 'http://fixture.invalid';
  @override
  String? get userId => 'fixture';
  @override
  ServerType get serverType => ServerType.plex;
}

class _Mdb extends Fake implements MdbListRepository {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  tearDown(userDataSync.reset);

  test('a Plex collection marked watched keeps its tick once the grid asks '
      'the server again', () async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    // The collections with something unwatched in them, by their tag.
    final unwatched = {'9001', '9002'};
    final paths = <String>[];
    final dio = Dio()
      ..interceptors.add(
        InterceptorsWrapper(
          onRequest: (o, h) {
            paths.add(o.path);
            final byId = o.path.startsWith('/library/metadata/');
            h.resolve(
              Response(
                requestOptions: o,
                data: {
                  'MediaContainer': o.path.endsWith('/collection')
                      ? {
                          'size': unwatched.length,
                          'Directory': [
                            for (final tag in unwatched) {'key': tag},
                          ],
                        }
                      : {
                          'totalSize': 2,
                          'Metadata': [
                            for (final id in [1, 2])
                              {
                                'ratingKey': '$id',
                                'type': 'collection',
                                'subtype': 'movie',
                                'title': 'Collection $id',
                                'childCount': 3,
                                'index': 9000 + id,
                                if (byId) 'librarySectionID': 1,
                              },
                          ],
                        },
                },
              ),
            );
          },
        ),
      );
    final vm = LibraryBrowseViewModel(
      libraryId: 'section-1',
      includeItemTypes: const ['BoxSet'],
      client: _Client(PlexItemsApi(dio)),
      prefs: UserPreferences(store),
      mdbListRepository: _Mdb(),
    );
    addTearDown(vm.dispose);
    List<bool> ticks() => [for (final item in vm.items) item.isPlayed];

    await vm.load();
    expect(ticks(), [false, false]);

    unwatched.remove('9001');
    userDataSync.publish('1', {'Played': true});
    expect(ticks(), [true, false]);

    paths.clear();
    await vm.syncUserDataIfStale();
    expect(ticks(), [true, false]);
    expect(paths, ['/library/metadata/1,2', '/library/sections/1/collection']);
  });
}
