import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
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
  test(
    'Plex synthetic metadata activates existing shared playlist browser',
    () async {
      SharedPreferences.setMockInitialValues({});
      final store = PreferenceStore();
      await store.init();
      final requests = <RequestOptions>[];
      final dio = Dio()
        ..interceptors.add(
          InterceptorsWrapper(
            onRequest: (o, h) {
              requests.add(o);
              expect(o.path, isIn(['/playlists', '/playlists/11/items']));
              h.resolve(
                Response(
                  requestOptions: o,
                  data: {
                    'MediaContainer': {
                      'totalSize': 1,
                      'Metadata': o.path == '/playlists'
                          ? [
                              {
                                'ratingKey': '11',
                                'title': 'Fixture playlist',
                                'type': 'playlist',
                                'playlistType': 'video',
                              },
                            ]
                          : [
                              {
                                'ratingKey': '21',
                                'title': 'Fixture movie',
                                'type': 'movie',
                              },
                              {
                                'ratingKey': '22',
                                'title': 'Fixture episode',
                                'type': 'episode',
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
        libraryId: 'plex-playlists',
        client: _Client(PlexItemsApi(dio)),
        prefs: UserPreferences(store),
        mdbListRepository: _Mdb(),
      );
      addTearDown(vm.dispose);
      await vm.load();
      expect(vm.isPlaylistBrowse, isTrue);
      expect(vm.items.map((i) => i.type), ['Playlist']);
      expect(vm.items.single.name, 'Fixture playlist');
      expect(requests, isNotEmpty);
      expect(requests.map((r) => r.path), [
        '/playlists',
        '/playlists/11/items',
      ]);
      expect(vm.categoryForPlaylist(vm.items.single), 'Video');
    },
  );
}
