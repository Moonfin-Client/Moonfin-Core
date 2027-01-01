import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/services/recent_searches_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('each person has their own recent searches', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final store = PreferenceStore();
    await store.init();
    String? user = 'ana';
    final recents = RecentSearchesStore(store, activeUserId: () => user);

    await recents.add('alien');
    user = 'ben';
    expect(recents.recent, isEmpty);
    await recents.add('brazil');
    await recents.clear();

    user = 'ana';
    expect(recents.recent, ['alien']);
    await recents.remove(' ALIEN ');
    expect(recents.recent, isEmpty);
  });

  test('the same user id on another server is someone else', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final store = PreferenceStore();
    await store.init();
    var server = 'home';
    final recents = RecentSearchesStore(
      store,
      activeServerId: () => server,
      activeUserId: () => 'ana',
    );

    await recents.add('alien');
    server = 'copy';
    expect(recents.recent, isEmpty);
    await recents.clear();
    server = 'home';
    expect(recents.recent, ['alien']);
  });

  test('an opened title takes the place of the letters typed for it', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final store = PreferenceStore();
    await store.init();
    final recents = RecentSearchesStore(store);

    await recents.add('alien');
    await recents.add('du');
    await recents.add('Dune', replacing: 'du');
    expect(recents.recent, ['Dune', 'alien']);

    // The whole title typed is still that title.
    await recents.add('Alien', replacing: 'alien');
    expect(recents.recent, ['Alien', 'Dune']);
  });
}
