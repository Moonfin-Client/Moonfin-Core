import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/services/item_handoff.dart';
import 'package:moonfin/data/services/user_data_sync.dart';
import 'package:moonfin/util/home_refresh_helper.dart';
import 'package:server_core/server_core.dart';

class _Client extends Mock implements MediaServerClient {}

class _ItemsApi extends Mock implements ItemsApi {}

// Home's carousel panel fetches the whole item of the card the focus rests on
// and hands it to the item page opened from that card, so pressing OK doesn't
// ask the server for the same item again. The copy must never show the page
// something older than what the server would answer.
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

  Map<String, dynamic>? openFilm([ItemsApi? through]) => handoff.take(
        through ?? itemsApi,
        serverId: 'server-1',
        itemId: 'a1b2c3',
      );

  test('the item page gets the fetched item once', () async {
    await fetchFilm();

    expect(openFilm(), film);
    expect(openFilm(), isNull);
  });

  test('fetches with the same call the item page makes', () async {
    await fetchFilm();

    verify(() => itemsApi.getItem('a1b2c3')).called(1);
  });

  test('a copy older than the limit is not handed over', () async {
    await fetchFilm();
    now = now.add(ItemHandoff.maxAge + const Duration(seconds: 1));

    expect(openFilm(), isNull);
  });

  test('the age counts from when the request started', () async {
    final answer = Completer<Map<String, dynamic>>();
    when(() => itemsApi.getItem('a1b2c3')).thenAnswer((_) => answer.future);
    final fetching = fetchFilm();
    now = now.add(const Duration(seconds: 25));
    answer.complete(film);
    await fetching;
    now = now.add(const Duration(seconds: 6));

    expect(openFilm(), isNull);
  });

  test('a copy whose watched state changed since is not handed over',
      () async {
    await fetchFilm();
    sync.publish('a1b2c3', {'Played': true});

    expect(openFilm(), isNull);
  });

  test('a change forgotten to keep the watched states bounded still counts',
      () async {
    await fetchFilm();
    sync.publish('a1b2c3', {'Played': true});
    // UserDataSync keeps the last 2,000 changed items, so these push the
    // film's change out and its revision reads as it did before.
    sync.publishAll({
      for (var i = 0; i < 2000; i++) 'other-$i': {'Played': true},
    });
    expect(sync.revisionFor('a1b2c3'), 0);

    expect(openFilm(), isNull);
  });

  test('a copy from before a user switch is not handed over', () async {
    await fetchFilm();
    sync.reset();

    expect(openFilm(), isNull);
  });

  test('another server never gets the copy', () async {
    await fetchFilm();

    expect(
      handoff.take(itemsApi, serverId: 'server-2', itemId: 'a1b2c3'),
      isNull,
    );
  });

  test('a page reading through another connection never gets the copy',
      () async {
    await fetchFilm();
    // Offline the client answers from the downloads through another ItemsApi,
    // and a fallback client belongs to another server.
    final downloads = _ItemsApi();

    expect(openFilm(downloads), isNull);
  });

  test('a copy that arrives after the page opened is not kept', () async {
    final answer = Completer<Map<String, dynamic>>();
    when(() => itemsApi.getItem('a1b2c3')).thenAnswer((_) => answer.future);
    final fetching = fetchFilm();
    expect(openFilm(), isNull);
    answer.complete(film);
    await fetching;

    expect(openFilm(), isNull);
  });

  test('an older request that answers last keeps the newer copy', () async {
    final older = Completer<Map<String, dynamic>>();
    final newer = Completer<Map<String, dynamic>>();
    final answers = [older, newer];
    when(() => itemsApi.getItem('a1b2c3'))
        .thenAnswer((_) => answers.removeAt(0).future);
    final first = fetchFilm();
    final second = fetchFilm();
    final watched = {
      ...film,
      'UserData': {'Played': true, 'PlaybackPositionTicks': 0},
    };
    newer.complete(watched);
    await second;
    older.complete(film);
    await first;

    expect(openFilm(), watched);
  });

  test('a refresh of Home after an edit drops the copy', () async {
    addTearDown(itemHandoff.clear);
    await itemHandoff.fetch(client, serverId: 'server-1', itemId: 'a1b2c3');

    // Called after new artwork, an identify or a metadata refresh.
    refreshHomeRows();

    expect(
      itemHandoff.take(itemsApi, serverId: 'server-1', itemId: 'a1b2c3'),
      isNull,
    );
  });

  test('a copy fetched before the second pass of a refresh is dropped', () {
    fakeAsync((async) {
      addTearDown(itemHandoff.clear);
      // Called after identify or a metadata refresh, while the server is
      // still downloading the new artwork.
      refreshHomeRows(followUp: true);
      itemHandoff.fetch(client, serverId: 'server-1', itemId: 'a1b2c3');
      async.flushMicrotasks();

      async.elapse(const Duration(milliseconds: 2500));

      expect(
        itemHandoff.take(itemsApi, serverId: 'server-1', itemId: 'a1b2c3'),
        isNull,
      );
    });
  });
}
