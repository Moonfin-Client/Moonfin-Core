import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/services/user_data_sync.dart';
import 'package:moonfin/data/services/websocket_message_parser.dart';
import 'package:server_core/server_core.dart';

class _MockClient extends Mock implements MediaServerClient {}

class _MockItemsApi extends Mock implements ItemsApi {}

/// An items API that reads one item at a time and narrows a refresh (Silo):
/// only `changed` is worth asking about again.
class _ScopedItemsApi extends Mock implements ItemsApi, UserDataRefreshScope {
  @override
  List<String> userDataMayHaveChanged(Iterable<String> itemIds) => [
    for (final id in itemIds)
      if (id == 'changed') id,
  ];
}

AggregatedItem _episode({
  String id = 'ep1',
  bool played = false,
  int position = 0,
}) => AggregatedItem(
  id: id,
  serverId: 'srv',
  rawData: {
    'Id': id,
    'Name': 'An episode',
    'Type': 'Episode',
    'UserData': {'Played': played, 'PlaybackPositionTicks': position},
  },
);

AggregatedItem _series({String id = 'series-1', int unplayed = 8}) =>
    AggregatedItem(
      id: id,
      serverId: 'srv',
      rawData: {
        'Id': id,
        'Name': 'A series',
        'Type': 'Series',
        'UserData': {'Played': false, 'UnplayedItemCount': unplayed},
      },
    );

void main() {
  late UserDataSync sync;

  setUp(() => sync = UserDataSync());
  tearDown(() => sync.dispose());

  group('patching items', () {

    test('an item nothing is known about comes back untouched', () {
      final item = _episode();
      expect(identical(sync.apply(item), item), isTrue);
    });

    test('a published change lands on the item', () {
      sync.publish('ep1', {'Played': true});
      final patched = sync.apply(_episode());
      expect(patched.isPlayed, isTrue);
      expect(patched.name, 'An episode');
    });

    test('server data cannot assign a channel cache key to an episode', () {
      final episode = _episode();
      final unrelatedChannel = serverChannelKey('srv', 'news');
      sync.publish(unrelatedChannel, {'IsFavorite': false});
      sync.publish(episode.id, {'Played': true, 'IsFavorite': true});

      for (final field in [unrelatedChannel, 42]) {
        final serverItem = AggregatedItem(
          id: episode.id,
          serverId: episode.serverId,
          rawData: {...episode.rawData, 'ChannelFavoriteSyncKey': field},
        );
        final updated = sync.apply(serverItem);
        expect(updated.isPlayed, isTrue);
        expect(updated.isFavorite, isTrue);
      }
    });

    test('a patch merges rather than replacing what the item already had', () {
      sync.publish('ep1', {'Played': true});
      final patched = sync.apply(_episode(position: 500));
      expect(patched.isPlayed, isTrue);
      expect(patched.playbackPositionTicks, 500);
    });

    test('an item already in that state keeps its identity', () {
      sync.publish('ep1', {'Played': true});
      final item = _episode(played: true);
      expect(identical(sync.apply(item), item), isTrue);
    });

    test('clearing a field the item never carried is not a change', () {
      sync.publish('ep1', {'Played': false, 'PlayedPercentage': null});
      final item = AggregatedItem(
        id: 'ep1',
        serverId: 'srv',
        rawData: {
          'Id': 'ep1',
          'Type': 'Episode',
          'UserData': {'Played': false},
        },
      );
      expect(identical(sync.apply(item), item), isTrue);
    });

    test('clearing a field the item does carry drops it', () {
      sync.publish('ep1', {'PlayedPercentage': null});
      final item = AggregatedItem(
        id: 'ep1',
        serverId: 'srv',
        rawData: {
          'Id': 'ep1',
          'Type': 'Episode',
          'UserData': {'Played': false, 'PlayedPercentage': 40},
        },
      );
      expect(sync.apply(item).playedPercentage, isNull);
    });

    test('a list nothing changed in keeps its identity', () {
      sync.publish('other', {'Played': true});
      final items = [_episode(), _episode(id: 'ep2')];
      expect(identical(sync.applyAll(items), items), isTrue);
    });

    test('only the changed entry of a list is rebuilt', () {
      sync.publish('ep2', {'Played': true});
      final items = [_episode(), _episode(id: 'ep2')];
      final patched = sync.applyAll(items);
      expect(identical(patched, items), isFalse);
      expect(identical(patched[0], items[0]), isTrue);
      expect(patched[1].isPlayed, isTrue);
    });
  });

  group('notifications', () {
    test('a real change notifies', () {
      var notified = 0;
      sync.addListener(() => notified++);

      sync.publish('ep1', {'Played': true});
      expect(notified, 1);
    });

    test('republishing the same value is not a change', () {
      sync.publish('ep1', {'Played': true});
      var notified = 0;
      sync.addListener(() => notified++);

      sync.publish('ep1', {'Played': true});
      expect(notified, 0);
    });
  });

  group('the socket feed', () {
    test('socket favorites preserve the full watched-state cache', () {
      final events = StreamController<ServerWebSocketMessage>(sync: true);
      addTearDown(events.close);
      sync.bindTo(events.stream, serverId: 'srv');
      void updateEpisodes(int start, int end) {
        events.add(UserDataChangedMessage(userId: 'viewer', userDataList: [
          for (var i = start; i < end; i++)
            {'ItemId': 'ep$i', 'Played': true, 'IsFavorite': false},
        ]));
      }

      final firstEpisodeKey = serverChannelKey('srv', 'ep0');
      updateEpisodes(0, 1001);
      expect(sync.apply(_episode(id: 'ep0')).isPlayed, isTrue);
      expect(sync.favoriteFor(firstEpisodeKey), isFalse);
      updateEpisodes(1001, 2000);
      expect(sync.apply(_episode(id: 'ep0')).isPlayed, isTrue);
      updateEpisodes(2000, 2001);
      expect(sync.apply(_episode(id: 'ep0')).isPlayed, isFalse);
      expect(sync.apply(_episode(id: 'ep1')).isPlayed, isTrue);
      expect(sync.favoriteFor(firstEpisodeKey), isNull);
    });

    test('carries the values the server sent, not just the ids', () {
      final message = WebSocketMessageParser.parseJson({
        'MessageType': 'UserDataChanged',
        'Data': {
          'UserId': 'user-1',
          'UserDataList': [
            {'ItemId': 'ep1', 'Played': true, 'PlaybackPositionTicks': 0},
          ],
        },
      });

      expect(message, isA<UserDataChangedMessage>());
      final userData = message as UserDataChangedMessage;
      expect(userData.itemIds, ['ep1']);
      expect(userData.userDataList.single['Played'], isTrue);
    });

    test('applies what the socket reports', () async {
      final events = StreamController<ServerWebSocketMessage>();
      addTearDown(events.close);
      sync.bindTo(events.stream, userId: 'user-1', serverId: 'a');

      events.add(
        const UserDataChangedMessage(
          userId: 'user-1',
          userDataList: [
            {'ItemId': 'ep1', 'Played': true},
            {'ItemId': 'ch1', 'IsFavorite': true},
          ],
        ),
      );
      await Future<void>.delayed(Duration.zero);

      expect(sync.apply(_episode()).isPlayed, isTrue);
      expect(sync.favoriteFor(serverChannelKey('a', 'ch1')), isTrue);
      expect(sync.favoriteFor(serverChannelKey('b', 'ch1')), isNull);
    });

    test('ignores another account, however the id is punctuated', () async {
      final events = StreamController<ServerWebSocketMessage>();
      addTearDown(events.close);
      sync.bindTo(events.stream, userId: 'AAAAAAAA-BBBB-CCCC-DDDD-EEEEEEEEEEEE');

      events.add(
        const UserDataChangedMessage(
          userId: 'someone-else',
          userDataList: [
            {'ItemId': 'ep1', 'Played': true},
          ],
        ),
      );
      // The same user, written the way Jellyfin sometimes writes it.
      events.add(
        const UserDataChangedMessage(
          userId: 'aaaaaaaabbbbccccddddeeeeeeeeeeee',
          userDataList: [
            {'ItemId': 'ep2', 'Played': true},
          ],
        ),
      );
      await Future<void>.delayed(Duration.zero);

      expect(sync.apply(_episode()).isPlayed, isFalse);
      expect(sync.apply(_episode(id: 'ep2')).isPlayed, isTrue);
    });

    test('the server is allowed to undo an optimistic patch', () async {
      sync.publish('ep1', {'Played': true});
      final events = StreamController<ServerWebSocketMessage>();
      addTearDown(events.close);
      sync.bindTo(events.stream, userId: 'user-1');

      events.add(
        const UserDataChangedMessage(
          userId: 'user-1',
          userDataList: [
            {'ItemId': 'ep1', 'Played': false},
          ],
        ),
      );
      await Future<void>.delayed(Duration.zero);

      expect(sync.apply(_episode()).isPlayed, isFalse);
    });

    AggregatedItem resumable() => AggregatedItem(
      id: 'ep1',
      serverId: 'srv',
      rawData: {
        'Id': 'ep1',
        'Type': 'Episode',
        'UserData': {
          'Played': false,
          'PlaybackPositionTicks': 400,
          'PlayedPercentage': 40,
        },
      },
    );

    test('a partial entry leaves the progress it does not mention', () async {
      final events = StreamController<ServerWebSocketMessage>();
      addTearDown(events.close);
      sync.bindTo(events.stream, userId: 'user-1');

      // What Silo passes on for a favorite event whose read-back failed.
      events.add(
        const UserDataChangedMessage(
          userId: 'user-1',
          userDataList: [
            {'ItemId': 'ep1', 'IsFavorite': true},
          ],
        ),
      );
      await Future<void>.delayed(Duration.zero);

      final patched = sync.apply(resumable());
      expect(patched.isFavorite, isTrue);
      expect(patched.playedPercentage, 40);
      expect(patched.playbackPositionTicks, 400);
    });

    test('a whole record without a percentage clears the old one', () async {
      final events = StreamController<ServerWebSocketMessage>();
      addTearDown(events.close);
      sync.bindTo(events.stream, userId: 'user-1');

      events.add(
        const UserDataChangedMessage(
          userId: 'user-1',
          userDataList: [
            {
              'ItemId': 'ep1',
              'Played': false,
              'PlaybackPositionTicks': 0,
              'IsFavorite': false,
            },
          ],
        ),
      );
      await Future<void>.delayed(Duration.zero);

      final patched = sync.apply(resumable());
      expect(patched.playedPercentage, isNull);
      expect(patched.playbackPositionTicks, 0);
    });
  });

  group('refreshing from the server', () {
    ({_MockClient client, _MockItemsApi itemsApi}) clientReturning(
      List<Map<String, dynamic>> items,
    ) {
      final itemsApi = _MockItemsApi();
      when(
        () => itemsApi.getItems(
          ids: any(named: 'ids'),
          fields: any(named: 'fields'),
          recursive: any(named: 'recursive'),
          limit: any(named: 'limit'),
          enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        ),
      ).thenAnswer((_) async => {'Items': items});
      final client = _MockClient();
      when(() => client.itemsApi).thenReturn(itemsApi);
      return (client: client, itemsApi: itemsApi);
    }

    test('an earlier refresh preserves a confirmed channel favorite', () async {
      final fake = clientReturning([]);
      when(() => fake.client.baseUrl).thenReturn('http://media.test');
      final reply = Completer<Map<String, dynamic>>();
      when(() => fake.itemsApi.getItems(
        ids: any(named: 'ids'), fields: 'UserData', recursive: true,
        limit: 2, enableTotalRecordCount: false,
      )).thenAnswer((_) => reply.future);
      final key = serverChannelKeyFor(fake.client, 'news');
      final refreshing = sync.refreshFromServer(fake.client, ['news', 'sports']);
      sync.requestFavorite(key, true);
      sync.confirmFavorite(key, true);
      // The channel is the oldest cache entry. Pressure from a library refresh
      // must not evict its newer favorite while this earlier read is pending.
      sync.publishAll({
        for (var i = 0; i < 2100; i++) serverChannelKeyFor(fake.client, 'ch$i'): {'IsFavorite': false},
      });
      reply.complete({'Items': [
        for (final id in ['news', 'sports'])
          {'Id': id, 'Type': 'TvChannel', 'UserData': {'IsFavorite': false}},
      ]});
      await refreshing;
      expect(sync.favoriteFor(key), isTrue);
      expect(sync.favoriteFor(serverChannelKeyFor(fake.client, 'sports')), isFalse);
    });

    for (final newerFinishesFirst in [false, true]) {
      test('latest channel favorite read wins (newer finishes first: $newerFinishesFirst)', () async {
        final fake = clientReturning([]);
        when(() => fake.client.baseUrl).thenReturn('http://media.test');
        const ids = ['news'];
        final key = serverChannelKeyFor(fake.client, ids.single);
        sync.publish(key, {'IsFavorite': true});
        final replies = <Completer<Map<String, dynamic>>>[];
        when(() => fake.itemsApi.getItems(
          ids: ids, fields: 'UserData', recursive: true, limit: 1, enableTotalRecordCount: false,
        )).thenAnswer((_) {
          final reply = Completer<Map<String, dynamic>>();
          replies.add(reply);
          return reply.future;
        });
        final reads = [
          sync.refreshFromServer(fake.client, ids),
          sync.refreshFromServer(fake.client, ids),
        ];
        expect(replies, hasLength(2));
        for (final index in newerFinishesFirst ? [1, 0] : [0, 1]) {
          replies[index].complete({'Items': [
            {'Id': ids.single, 'Type': 'TvChannel', 'UserData': {'IsFavorite': index == 1}},
          ]});
          await reads[index];
          expect(sync.favoriteFor(key), newerFinishesFirst || index == 1);
        }
      });
    }

    test('publishes the user data the server returned', () async {
      final fake = clientReturning([
        {
          'Id': 'series-1',
          'UserData': {'UnplayedItemCount': 3, 'Played': false},
        },
      ]);

      await sync.refreshFromServer(fake.client, ['series-1']);

      expect(sync.apply(_series()).unplayedItemCount, 3);
    });

    test('asks for nothing when there are no ids', () async {
      final fake = clientReturning(const []);
      await sync.refreshFromServer(fake.client, const []);
      verifyNever(
        () => fake.itemsApi.getItems(
          ids: any(named: 'ids'),
          fields: any(named: 'fields'),
          recursive: any(named: 'recursive'),
          limit: any(named: 'limit'),
          enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        ),
      );
    });

    test(
      'a server that narrows the refresh is asked only about those',
      () async {
        final itemsApi = _ScopedItemsApi();
        when(
          () => itemsApi.getItems(
            ids: any(named: 'ids'),
            fields: any(named: 'fields'),
            recursive: any(named: 'recursive'),
            limit: any(named: 'limit'),
            enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
          ),
        ).thenAnswer((_) async => {'Items': const []});
        final client = _MockClient();
        when(() => client.itemsApi).thenReturn(itemsApi);

        await sync.refreshFromServer(client, ['a', 'changed', 'b']);
        final asked = verify(
          () => itemsApi.getItems(
            ids: captureAny(named: 'ids'),
            fields: any(named: 'fields'),
            recursive: any(named: 'recursive'),
            limit: any(named: 'limit'),
            enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
          ),
        ).captured;
        expect(asked, [
          ['changed'],
        ]);

        // Nothing worth asking about: no request at all.
        clearInteractions(itemsApi);
        await sync.refreshFromServer(client, ['a', 'b']);
        verifyNever(
          () => itemsApi.getItems(
            ids: any(named: 'ids'),
            fields: any(named: 'fields'),
            recursive: any(named: 'recursive'),
            limit: any(named: 'limit'),
            enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
          ),
        );
      },
    );

    test('a failed request leaves what is known alone', () async {
      sync.publish('ep1', {'Played': true});
      final itemsApi = _MockItemsApi();
      when(
        () => itemsApi.getItems(
          ids: any(named: 'ids'),
          fields: any(named: 'fields'),
          recursive: any(named: 'recursive'),
          limit: any(named: 'limit'),
          enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        ),
      ).thenThrow(Exception('offline'));
      final client = _MockClient();
      when(() => client.itemsApi).thenReturn(itemsApi);

      await sync.refreshFromServer(client, ['ep1']);

      expect(sync.apply(_episode()).isPlayed, isTrue);
    });
  });

  test('reset drops everything so the next account starts clean', () {
    sync.publish('ep1', {'Played': true});
    sync.reset();
    final item = _episode();
    expect(identical(sync.apply(item), item), isTrue);
  });
}
