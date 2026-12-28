import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/services/item_handoff.dart';
import 'package:moonfin/data/services/user_data_sync.dart';
import 'package:server_core/server_core.dart';

class _Client extends Mock implements MediaServerClient {}

class _ItemsApi extends Mock implements ItemsApi {}

// Home's carousel panel fetches the whole item of the card the focus rests on
// and hands it to the item page opened from that card, so pressing OK doesn't
// ask the server for the same item again.
void main() {
  late _Client client;
  late _ItemsApi itemsApi;
  late DateTime now;
  late UserDataSync sync;
  late ItemHandoff handoff;

  // Trimmed from a local Jellyfin server's answer for a film with a trailer
  // file beside it and no other extras.
  final film = <String, dynamic>{
    'Id': 'a1b2c3',
    'Name': 'Detour',
    'Type': 'Movie',
    'SpecialFeatureCount': 0,
    'LocalTrailerCount': 1,
    'UserData': {'Played': false, 'PlaybackPositionTicks': 0},
  };

  setUp(() {
    client = _Client();
    itemsApi = _ItemsApi();
    when(() => client.itemsApi).thenReturn(itemsApi);
    when(() => itemsApi.getItem('a1b2c3')).thenAnswer((_) async => film);
    now = DateTime(2026, 12, 28, 12);
    sync = UserDataSync();
    handoff = ItemHandoff(now: () => now, sync: sync);
  });

  Future<void> fetchFilm() =>
      handoff.fetch(client, serverId: 'server-1', itemId: 'a1b2c3');

  test('the item page gets the fetched item once', () async {
    await fetchFilm();

    expect(handoff.take(serverId: 'server-1', itemId: 'a1b2c3'), film);
    expect(handoff.take(serverId: 'server-1', itemId: 'a1b2c3'), isNull);
  });

  test('fetches with the same call the item page makes', () async {
    await fetchFilm();

    verify(() => itemsApi.getItem('a1b2c3')).called(1);
  });

  test('a copy older than the limit is not handed over', () async {
    await fetchFilm();
    now = now.add(ItemHandoff.maxAge + const Duration(seconds: 1));

    expect(handoff.take(serverId: 'server-1', itemId: 'a1b2c3'), isNull);
  });

  test('a copy whose watched state changed since is not handed over',
      () async {
    await fetchFilm();
    sync.publish('a1b2c3', {'Played': true});

    expect(handoff.take(serverId: 'server-1', itemId: 'a1b2c3'), isNull);
  });

  test('a copy from before a user switch is not handed over', () async {
    await fetchFilm();
    sync.reset();

    expect(handoff.take(serverId: 'server-1', itemId: 'a1b2c3'), isNull);
  });

  test('another server never gets the copy', () async {
    await fetchFilm();

    expect(handoff.take(serverId: 'server-2', itemId: 'a1b2c3'), isNull);
  });
}
