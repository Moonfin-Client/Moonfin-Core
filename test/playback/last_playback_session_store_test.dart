import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/playback/last_playback_session_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _key = 'last_playback_session';

LastPlaybackSession _session(String? artUri) => LastPlaybackSession(
  serverId: 's1',
  itemIds: const ['a', 'b'],
  index: 1,
  positionMs: 4000,
  title: 'Track',
  artUri: artUri,
);

Future<String> _stored() async =>
    (await SharedPreferences.getInstance()).getString(_key)!;

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test("an artwork address with the server token in it isn't saved", () async {
    await LastPlaybackSessionStore().save(
      _session('http://server:8096/Items/a/Images/Primary?api_key=secret'),
    );

    expect(await _stored(), isNot(contains('secret')));
    final loaded = await LastPlaybackSessionStore().load();
    expect(loaded?.currentItemId, 'b');
    expect(loaded?.positionMs, 4000);
    expect(loaded?.artUri, isNull);
  });

  test("the artwork provider's address is kept", () async {
    const art = 'content://org.moonfin.androidtv.artwork/img?u=http%3A%2F%2Fs';
    await LastPlaybackSessionStore().save(_session(art));

    expect((await LastPlaybackSessionStore().load())?.artUri, art);
  });

  test('a session saved with the token loses it and keeps the rest', () async {
    SharedPreferences.setMockInitialValues({
      _key: jsonEncode(
        _session('http://server:8096/Items/a/Images/Primary?api_key=secret')
            .toJson(),
      ),
    });

    await LastPlaybackSessionStore().dropStoredToken();

    expect(await _stored(), isNot(contains('secret')));
    expect((await LastPlaybackSessionStore().load())?.itemIds, ['a', 'b']);
  });
}
