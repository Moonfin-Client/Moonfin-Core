import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/repositories/item_mutation_repository.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/repositories/seerr_repository.dart';
import 'package:moonfin/data/repositories/tmdb_repository.dart';
import 'package:moonfin/data/services/item_membership_service.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/data/services/seerr/seerr_api_models.dart';
import 'package:moonfin/data/utils/blocked_ratings.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Client extends Mock implements MediaServerClient {}

class _PluginSync extends Mock implements PluginSyncService {}

/// A Seerr server that knows the box as a collection of [parts].
class _Seerr extends Fake implements SeerrRepository {
  List<int> parts = const [];
  int asked = 0;

  @override
  Future<void> ensureInitialized({bool force = false}) async {}

  @override
  Future<SeerrUser> getCurrentUser() async => throw StateError('offline');

  @override
  Future<SeerrCollection> getCollectionDetails(int collectionId) async {
    asked++;
    return SeerrCollection(
      id: collectionId,
      parts: [
        for (final id in parts) SeerrDiscoverItem(id: id, title: 'Film $id'),
      ],
    );
  }
}

class _SeerrPrefs extends Fake implements SeerrPreferences {
  @override
  bool get blockNsfw => false;
}

/// What a test can hold up.
enum _Ask { page, scan, byId, members, remove }

/// A server with one collection, which really loses what is taken out.
class _Collection extends Fake implements ItemsApi {
  _Collection(int count)
    : members = [
        for (var i = 0; i < count; i++) _movie('m${'$i'.padLeft(3, '0')}'),
      ];

  static Map<String, dynamic> _movie(String id) => {
    'Id': id,
    'Name': 'Title $id',
    'Type': 'Movie',
    'UserData': {'Played': false},
  };

  final List<Map<String, dynamic>> members;
  final episodes = <String, List<Map<String, dynamic>>>{};

  /// What was taken out, which the library still has.
  final _outside = <Map<String, dynamic>>[];

  /// Every removal sent, and the titles the server refuses to take out.
  final sent = <List<String>>[];
  final refuses = <String>{};

  /// Titles that are taken out although the answer says otherwise.
  final lies = <String>{};
  void Function()? onRemove;

  /// The start of every page of the collection asked for.
  final pages = <int>[];

  final _held = <_Ask, ({Completer<void> gate, bool late})>{};

  /// Holds the next answer to [ask] until the result completes. The server
  /// does its work at once, or only at the end when it's [late].
  Completer<void> hold(_Ask ask, {bool late = false}) {
    final gate = Completer<void>();
    _held[ask] = (gate: gate, late: late);
    return gate;
  }

  /// Whether a held request came in.
  bool reached(_Ask ask) => !_held.containsKey(ask);

  Future<T> _answer<T>(_Ask ask, T Function() work) async {
    final held = _held.remove(ask);
    if (held == null) return work();
    if (held.late) {
      await held.gate.future;
      return work();
    }
    final answer = work();
    await held.gate.future;
    return answer;
  }

  Map<String, dynamic> _named(String id) =>
      members.firstWhere((m) => m['Id'] == id);

  void add(String id, {int at = 0, String type = 'Movie'}) =>
      members.insert(at, {..._movie(id), 'Type': type});

  @override
  Future<void> removeFromCollection(
    String collectionId,
    List<String> itemIds,
  ) async {
    sent.add(itemIds);
    onRemove?.call();
    final refused = await _answer(_Ask.remove, () {
      if (itemIds.any(refuses.contains)) return 'refused';
      bool goes(Map<String, dynamic> m) => itemIds.contains(m['Id']);
      _outside.addAll(members.where(goes));
      members.removeWhere(goes);
      return itemIds.any(lies.contains) ? 'no answer' : null;
    });
    if (refused != null) throw StateError(refused);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) {
    final named = invocation.namedArguments;
    switch (invocation.memberName) {
      case #getItem:
        return Future<Map<String, dynamic>>.value({
          'Id': 'box',
          'Type': 'BoxSet',
          'Name': 'Box',
          'ProviderIds': {'Tmdb': '10'},
        });
      case #getEpisodes:
        return Future<Map<String, dynamic>>.value({
          'Items': episodes[invocation.positionalArguments.first] ?? const [],
        });
      case #getItems:
        final ids = named[#ids] as List<String>?;
        final start = named[#startIndex] as int? ?? 0;
        if (named[#startIndex] != null) pages.add(start);
        final ask = ids != null
            ? _Ask.byId
            : named[#startIndex] != null
            ? _Ask.page
            : named[#fields] == 'ProviderIds'
            ? _Ask.members
            : _Ask.scan;
        return _answer<Map<String, dynamic>>(ask, () {
          final all = ids == null
              ? members
              : {
                  for (final m in [
                    ...members,
                    ..._outside,
                    for (final list in episodes.values) ...list,
                  ])
                    if (ids.contains(m['Id'])) m['Id']: m,
                }.values;
          return {
            'Items': all
                .skip(start)
                .take(named[#limit] as int? ?? all.length)
                .toList(),
            'TotalRecordCount': all.length,
          };
        });
      default:
        return Future<Map<String, dynamic>>.value(const {'Items': []});
    }
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() => registerFallbackValue(_Client()));

  late _PluginSync plugin;

  /// The orders sent to the server.
  late List<List<String>> orders;

  setUp(() async {
    resetParentalFilterCache();
    await GetIt.instance.reset();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    plugin = _PluginSync();
    orders = [];
    when(() => plugin.seerrAvailable).thenReturn(false);
    when(() => plugin.pluginAvailable).thenReturn(false);
    when(() => plugin.collectionOrderSupported(any())).thenReturn(false);
    GetIt.instance
      ..registerSingleton<UserPreferences>(UserPreferences(store))
      ..registerSingleton<PluginSyncService>(plugin);
  });

  tearDown(() => GetIt.instance.reset());

  ItemDetailViewModel create(
    _Collection box, {
    ServerType type = ServerType.jellyfin,
    String itemId = 'box',
  }) {
    final client = _Client();
    when(() => client.itemsApi).thenReturn(box);
    when(() => client.baseUrl).thenReturn('http://server');
    when(() => client.serverType).thenReturn(type);
    final tmdb = TmdbRepository(client);
    final vm = ItemDetailViewModel(
      itemId: itemId,
      serverId: 'server',
      client: client,
      mutations: ItemMutationRepository(client),
      mdbListRepository: MdbListRepository(client, tmdb),
      tmdbRepository: tmdb,
    );
    addTearDown(vm.dispose);
    return vm;
  }

  Future<ItemDetailViewModel> open(
    _Collection box, {
    ServerType type = ServerType.jellyfin,
  }) async {
    final vm = create(box, type: type);
    await vm.load();
    for (var i = 0; i < 100 && vm.playlistItems.isEmpty; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }
    return vm;
  }

  Iterable<String> ids(List<AggregatedItem> items) => items.map((i) => i.id);

  Future<void> until(bool Function() done) async {
    for (var i = 0; i < 200 && !done(); i++) {
      await Future<void>.delayed(const Duration(milliseconds: 5));
    }
    expect(done(), isTrue, reason: 'took too long');
  }

  /// Long enough for whatever can still land to have done so.
  Future<void> settle() =>
      Future<void>.delayed(const Duration(milliseconds: 100));

  Future<void> removeOne(ItemDetailViewModel vm, String id) =>
      vm.removeFromCollection(
        vm.collectionItems.firstWhere((item) => item.id == id),
      );

  void changed([void Function()? change]) {
    change?.call();
    ItemMembershipService.instance.notifyItemAddedToCollection(
      'server',
      'other',
      const [],
    );
  }

  Future<int> remove(
    ItemDetailViewModel vm,
    Set<String> picked, {
    bool Function()? goesOn,
    bool Function()? sameAccount,
    List<int>? progress,
  }) => vm.removeManyFromCollection(
    [
      for (final item in vm.collectionItems)
        if (picked.contains(item.id)) item,
    ],
    goesOn: goesOn ?? () => true,
    sameAccount: sameAccount ?? () => true,
    onProgress: (done) => progress?.add(done),
  );

  /// Every title the server has, once and in its order.
  void expectWholeGrid(ItemDetailViewModel vm, _Collection box) => expect(
    ids(vm.collectionItems).toList(),
    [for (final member in box.members) member['Id']],
  );

  void useSavedOrder(List<String> order) {
    when(() => plugin.collectionOrderSupported(any())).thenReturn(true);
    when(() => plugin.fetchCustomCollectionOrder(any(), any()))
        .thenAnswer((_) async => order);
    when(() => plugin.saveCustomCollectionOrder(any(), any(), any()))
        .thenAnswer((invocation) async {
          orders.add(invocation.positionalArguments[2] as List<String>);
          return true;
        });
  }

  test('several titles leave in one request, and pages are told once', () async {
    final box = _Collection(5);
    final vm = await open(box);
    final changes = ItemMembershipService.instance.collectionChanges;
    final before = changes.value;

    expect(await remove(vm, {'m000', 'm002'}), 0);

    expect(box.sent, [
      ['m000', 'm002'],
    ]);
    expect(ids(vm.collectionItems), ['m001', 'm003', 'm004']);
    expect(ids(vm.playlistItems), ['m001', 'm003', 'm004']);
    expect(vm.collectionHasMore, isFalse);
    expect(changes.value, before + 1);

    // The page did it itself, so it has nothing to read again.
    box.pages.clear();
    await vm.syncCollectionIfChanged();
    expect(box.pages, isEmpty);
  });

  for (final type in [ServerType.plex, ServerType.silo]) {
    test('on ${type.name} a refused title stays and the rest still go', () async {
      final box = _Collection(5)..refuses.add('m001');
      final vm = await open(box, type: type);
      final progress = <int>[];

      expect(
        await remove(vm, {'m000', 'm001', 'm002'}, progress: progress),
        1,
      );

      expect(box.sent, [
        ['m000'],
        ['m001'],
        ['m002'],
      ]);
      expect(progress, [1, 2, 3]);
      expect(ids(vm.collectionItems), ['m001', 'm003', 'm004']);
    });
  }

  test('a refused request leaves everything in place', () async {
    final box = _Collection(4)..refuses.add('m002');
    final vm = await open(box);
    useSavedOrder(const []);

    expect(await remove(vm, {'m001', 'm002'}), 2);

    expect(ids(vm.collectionItems), ['m000', 'm001', 'm002', 'm003']);
    expect(ids(vm.playlistItems), ['m000', 'm001', 'm002', 'm003']);
    expect(orders, isEmpty);
  });

  test('a title that went although the answer was lost counts as gone',
      () async {
    useSavedOrder(['m002', 'm001', 'm000']);
    final box = _Collection(3)..lies.add('m001');
    final vm = await open(box, type: ServerType.plex);
    final changes = ItemMembershipService.instance.collectionChanges;
    final before = changes.value;

    expect(await remove(vm, {'m001'}), 0);
    expect(ids(vm.collectionItems), ['m000', 'm002']);
    expect(orders, [
      ['m002', 'm000'],
    ]);
    // A library under the page has to hear of it too.
    expect(changes.value, before + 1);
  });

  test('a title that was refused isn\'t told as gone', () async {
    final box = _Collection(3)..refuses.add('m001');
    final vm = await open(box, type: ServerType.plex);
    final changes = ItemMembershipService.instance.collectionChanges;
    final before = changes.value;

    expect(await remove(vm, {'m001'}), 1);
    expect(changes.value, before);
  });

  test('more than a page goes out in pieces and both lists read on where '
      'they were', () async {
    final box = _Collection(130);
    final vm = await open(box);
    await vm.loadMoreCollectionItems();
    expect(vm.collectionItems, hasLength(100));

    final picked = {for (final item in vm.collectionItems.take(70)) item.id};
    expect(await remove(vm, picked), 0);

    expect(box.sent.map((ids) => ids.length), [50, 20]);
    expect(vm.collectionItems, hasLength(30));
    await vm.loadAllCollectionItems();
    while (vm.playlistItems.length < 60) {
      final before = vm.playlistItems.length;
      await vm.loadMorePlaylistItems();
      if (vm.playlistItems.length == before) break;
    }
    final left = [for (final member in box.members) member['Id']];
    expect(left, hasLength(60));
    expect(ids(vm.collectionItems), left);
    expect(ids(vm.playlistItems), left);
    expect(vm.collectionHasMore, isFalse);
  });

  test('the first page counts as loaded once it landed or failed, however '
      'long that takes', () async {
    for (final fails in [false, true]) {
      final box = _Collection(3);
      final page = box.hold(_Ask.page);
      final vm = create(box);
      await vm.load();
      await until(() => vm.actionsSettled);
      expect(vm.collectionLoaded, isFalse);
      fails ? page.completeError(StateError('offline')) : page.complete();
      await until(() => vm.collectionLoaded);
      expect(vm.collectionItems, hasLength(fails ? 0 : 3));
    }
  });

  test('a page left behind by a reload doesn\'t count as the first', () async {
    final box = _Collection(3);
    final old = box.hold(_Ask.page);
    final vm = create(box);
    await vm.load();
    await until(() => box.reached(_Ask.page));
    final page = box.hold(_Ask.page);
    await vm.load();
    await until(() => box.reached(_Ask.page));
    old.complete();
    await settle();
    expect(vm.collectionLoaded, isFalse);
    page.complete();
    await until(() => vm.collectionLoaded);
  });

  test('a collection only in Seerr has no page to wait for', () async {
    GetIt.instance
      ..registerSingletonAsync<SeerrRepository>(() async => _Seerr())
      ..registerSingleton<SeerrPreferences>(_SeerrPrefs());
    final vm = create(_Collection(0), itemId: 'tmdb:collection:10');
    await vm.load();
    expect(vm.error, isNull);
    expect(vm.collectionLoaded, isTrue);
  });

  test('with every loaded title gone the next page follows', () async {
    final box = _Collection(60);
    final vm = await open(box);
    await remove(vm, {for (final item in vm.collectionItems) item.id});
    expect(vm.collectionItems, hasLength(10));
  });

  test('with most of the loaded titles gone the next page follows', () async {
    final box = _Collection(120);
    final vm = await open(box);
    await remove(vm, {
      for (final item in vm.collectionItems.take(45)) item.id,
    });
    await until(() => vm.collectionItems.length == 55);
    await settle();
    expect(box.pages, [0, 5]);
    expect(vm.collectionHasMore, isTrue);
  });

  test('the last title leaves an empty collection', () async {
    final box = _Collection(2);
    final vm = await open(box);
    expect(await remove(vm, {'m000', 'm001'}), 0);
    expect(vm.collectionItems, isEmpty);
    expect(vm.collectionHasMore, isFalse);
    expect(vm.state, ItemDetailState.ready);
  });

  test('the user\'s own order is saved once, without what went', () async {
    useSavedOrder(['m003', 'm002', 'm001', 'm000']);
    final box = _Collection(4)..refuses.add('m002');
    final vm = await open(box, type: ServerType.plex);

    await remove(vm, {'m000', 'm002', 'm003'});

    expect(orders, [
      ['m002', 'm001'],
    ]);
    expect(ids(vm.playlistItems), ['m002', 'm001']);
  });

  test('a show takes its episodes out of the playlist', () async {
    final box = _Collection(1)..add('show', type: 'Series');
    box.episodes['show'] = [
      for (var i = 1; i < 3; i++)
        {'Id': 'e$i', 'Name': 'E$i', 'Type': 'Episode', 'SeriesId': 'show'},
    ];
    final vm = await open(box);
    expect(ids(vm.playlistItems), ['e1', 'e2', 'm000']);

    await remove(vm, {'show'});
    expect(ids(vm.playlistItems), ['m000']);
    expect(vm.nextUp?.id, 'm000');
  });

  test('nothing more goes out once another account signs in', () async {
    useSavedOrder(['m002', 'm001', 'm000']);
    final box = _Collection(3);
    final vm = await open(box, type: ServerType.plex);
    var same = true;
    box.onRemove = () => same = false;

    await remove(vm, {'m000', 'm001', 'm002'}, sameAccount: () => same);

    expect(box.sent, [
      ['m000'],
    ]);
    expect(orders, isEmpty);
  });

  test('a canceled run keeps the rest and still saves the order', () async {
    useSavedOrder(['m002', 'm001', 'm000']);
    final box = _Collection(3);
    final vm = await open(box, type: ServerType.plex);

    final refused = await remove(
      vm,
      {'m000', 'm001', 'm002'},
      goesOn: () => box.sent.isEmpty,
    );

    expect(refused, 0);
    expect(ids(vm.collectionItems), ['m001', 'm002']);
    expect(orders, [
      ['m002', 'm001'],
    ]);
  });

  group('a change made elsewhere', () {
    test('shows without the page loading again', () async {
      final box = _Collection(4);
      final vm = await open(box);
      final states = <ItemDetailState>{};
      vm.addListener(() => states.add(vm.state));

      changed(() {
        box.members.removeWhere((m) => m['Id'] == 'm001');
        box.add('new', at: 1);
      });
      await vm.syncCollectionIfChanged();
      await Future<void>.delayed(const Duration(milliseconds: 20));

      expect(ids(vm.collectionItems), ['m000', 'new', 'm002', 'm003']);
      expect(ids(vm.playlistItems), ['m000', 'new', 'm002', 'm003']);
      expect(states, {ItemDetailState.ready});
    });

    test('keeps the loaded titles that new ones push back', () async {
      final box = _Collection(70);
      final vm = await open(box);
      final before = ids(vm.collectionItems).toList();

      changed(() {
        for (var i = 0; i < 5; i++) {
          box.add('new$i');
        }
      });
      await vm.syncCollectionIfChanged();

      expect(ids(vm.collectionItems), containsAll(before));
      await vm.loadAllCollectionItems();
      expect(ids(vm.collectionItems), box.members.map((m) => m['Id']));
    });
  });

  group('a title only the playlist has loaded', () {
    late _Collection box;
    late ItemDetailViewModel vm;

    setUp(() async {
      box = _Collection(70);
      useSavedOrder([for (final m in box.members.reversed) m['Id'] as String]);
      vm = await open(box);
      expect(ids(vm.collectionItems), isNot(contains('m060')));
      expect(ids(vm.playlistItems), contains('m060'));
    });

    test('leaves it once it was removed elsewhere', () async {
      changed(() => box.members.removeWhere((m) => m['Id'] == 'm060'));
      await vm.syncCollectionIfChanged();
      await settle();
      expect(ids(vm.playlistItems), isNot(contains('m060')));
      expect(vm.flattenedIds, hasLength(69));
      expect(ids(vm.collectionItems), hasLength(50));
      await vm.loadAllCollectionItems();
      expectWholeGrid(vm, box);
    });

    test('takes its episodes along when it\'s a show', () async {
      box = _Collection(70)..add('show', at: 60, type: 'Series');
      box.episodes['show'] = [
        for (var i = 0; i < 3; i++)
          {'Id': 'e$i', 'Name': 'Episode $i', 'Type': 'Episode', 'SeriesId': 'show'},
      ];
      useSavedOrder(['e0', 'e1', 'e2']);
      vm = await open(box);
      expect(ids(vm.collectionItems), isNot(contains('show')));
      expect(ids(vm.playlistItems), containsAll(['e0', 'e1', 'e2']));

      changed(() => box.members.removeWhere((m) => m['Id'] == 'show'));
      await vm.syncCollectionIfChanged();
      await settle();
      expect(vm.flattenedIds!.where((id) => id.startsWith('e')), isEmpty);
      expect(ids(vm.playlistItems), isNot(contains('e0')));
      expect(vm.flattenedIds, hasLength(70));
    });

    test('stays when another one was', () async {
      changed(() => box.members.removeWhere((m) => m['Id'] == 'm003'));
      await vm.syncCollectionIfChanged();
      await settle();
      expect(ids(vm.playlistItems), contains('m060'));
      expect(vm.flattenedIds, hasLength(69));
    });
  });

  group('the user\'s own order after a change made elsewhere', () {
    late List<String> saved;
    late _Collection box;

    setUp(() {
      box = _Collection(70);
      saved = [for (final m in box.members.reversed) m['Id'] as String];
      useSavedOrder(saved);
    });

    test('keeps the place of a title pushed out of the loaded part', () async {
      final vm = await open(box);
      changed(() {
        box.members.removeWhere((m) => m['Id'] == 'm060');
        box.add('new');
      });
      await vm.syncCollectionIfChanged();
      await settle();
      expect(ids(vm.collectionItems), isNot(contains('m049')));

      await removeOne(vm, 'm000');
      expect(orders.last.where((id) => id != 'm060'), [
        ...saved.where((id) => id != 'm060' && id != 'm000'),
        'new',
      ]);
    });

    test('keeps a title that parental controls hide', () async {
      final vm = await open(box);
      changed(() => box._named('m001')['OfficialRating'] = 'R');
      await GetIt.instance<UserPreferences>().set(
        UserPreferences.blockedParentalRatings,
        'R',
      );
      await vm.syncCollectionIfChanged();
      expect(ids(vm.collectionItems), isNot(contains('m001')));

      await removeOne(vm, 'm000');
      expect(orders.last, saved.where((id) => id != 'm000'));
    });

    test('and only what really went counts as removed', () async {
      box
        ..lies.add('m001')
        ..refuses.add('m049');
      final vm = await open(box, type: ServerType.plex);
      box.members.removeWhere((m) => const {'m010', 'm060'}.contains(m['Id']));
      box
        ..add('new1')
        ..add('new2')
        ..add('new3');

      expect(await remove(vm, {'m001', 'm049'}), 1);
      expect(orders.last, contains('m049'));
      expect(orders.last, isNot(contains('m001')));
    });
  });

  group('a removal while the playlist is still read', () {
    late _Collection box;
    final order = ['m003', 'm002', 'm001', 'm000'];

    setUp(() => box = _Collection(4));

    Future<ItemDetailViewModel> start() async {
      final vm = create(box);
      unawaited(vm.load());
      await until(() => vm.collectionItems.isNotEmpty);
      return vm;
    }

    test('stays out of the user\'s own order', () async {
      useSavedOrder(order);
      final scan = box.hold(_Ask.scan);
      final vm = await start();
      await until(() => box.reached(_Ask.scan));

      await removeOne(vm, 'm002');
      scan.complete();
      await until(() => vm.playlistItems.isNotEmpty);

      expect(ids(vm.playlistItems), ['m003', 'm001', 'm000']);
      expect(orders, [
        ['m003', 'm001', 'm000'],
      ]);
    });

    test('stays out of an order that was still on its way', () async {
      useSavedOrder(order);
      final fetched = Completer<List<String>>();
      when(() => plugin.fetchCustomCollectionOrder(any(), any()))
          .thenAnswer((_) => fetched.future);
      final vm = await start();

      await remove(vm, {'m002'});
      fetched.complete(order);
      await until(() => vm.playlistItems.isNotEmpty);

      expect(ids(vm.playlistItems), ['m003', 'm001', 'm000']);
      expect(orders, [
        ['m003', 'm001', 'm000'],
      ]);
    });

    test('takes the episodes of a show out of that order too', () async {
      box
        ..add('show', type: 'Series')
        ..episodes['show'] = [
          {'Id': 'e1', 'Name': 'E1', 'Type': 'Episode', 'SeriesId': 'show'},
        ];
      useSavedOrder(['e1', ...order]);
      final scan = box.hold(_Ask.scan);
      final vm = await start();
      await until(() => box.reached(_Ask.scan));

      await remove(vm, {'show'});
      scan.complete();
      await until(() => vm.playlistItems.isNotEmpty);

      expect(ids(vm.playlistItems), order);
      expect(orders, [order]);
    });

    test('stays out of the server\'s order, also after sorting', () async {
      final scan = box.hold(_Ask.scan);
      final vm = await start();
      await until(() => box.reached(_Ask.scan));

      await removeOne(vm, 'm002');
      scan.complete();
      await until(() => vm.playlistItems.isNotEmpty);
      expect(ids(vm.playlistItems), ['m000', 'm001', 'm003']);

      await vm.setCollectionSort(CollectionSortOption.alphabetical);
      expect(ids(vm.playlistItems), ['m000', 'm001', 'm003']);
    });

    test('that is refused leaves the playlist whole', () async {
      useSavedOrder(order);
      box.refuses.add('m002');
      final scan = box.hold(_Ask.scan);
      final vm = await start();
      await until(() => box.reached(_Ask.scan));
      final removal = box.hold(_Ask.remove);

      final failed = expectLater(removeOne(vm, 'm002'), throwsStateError);
      scan.complete();
      await until(() => vm.playlistItems.isNotEmpty);
      removal.complete();
      await failed;

      expect(ids(vm.playlistItems), order);
      expectWholeGrid(vm, box);
    });
  });

  group('a page of the collection next to a removal', () {
    late _Collection box;
    late ItemDetailViewModel vm;

    setUp(() async {
      box = _Collection(170);
      vm = await open(box);
    });

    test('that the server did first but answers last', () async {
      final removal = box.hold(_Ask.remove);
      final removing = remove(vm, {'m003', 'm004'});
      final loading = vm.loadMoreCollectionItems();
      await settle();
      removal.complete();
      await removing;
      await loading;
      await vm.loadAllCollectionItems();
      expectWholeGrid(vm, box);
    });

    test('that the server does last', () async {
      final removal = box.hold(_Ask.remove, late: true);
      final removing = removeOne(vm, 'm003');
      expect(ids(vm.collectionItems), isNot(contains('m003')));
      final loading = vm.loadMoreCollectionItems();
      await settle();
      removal.complete();
      await removing;
      await loading;
      await vm.loadAllCollectionItems();
      expectWholeGrid(vm, box);
    });

    test('that starts and ends while the page is read', () async {
      final page = box.hold(_Ask.page, late: true);
      final loading = vm.loadMoreCollectionItems();
      await until(() => box.reached(_Ask.page));
      await remove(vm, {'m003'});
      page.complete();
      await loading;
      await vm.loadAllCollectionItems();
      expectWholeGrid(vm, box);
    });

    test('that is refused', () async {
      box.refuses.add('m003');
      final removal = box.hold(_Ask.remove);
      final failed = expectLater(removeOne(vm, 'm003'), throwsStateError);
      expect(ids(vm.collectionItems), isNot(contains('m003')));
      final loading = vm.loadMoreCollectionItems();
      await settle();
      removal.complete();
      await failed;
      expect(ids(vm.collectionItems), contains('m003'));
      await loading;
      await vm.loadAllCollectionItems();
      expectWholeGrid(vm, box);
    });

    test('that takes as many titles as the page brings', () async {
      final page = box.hold(_Ask.page, late: true);
      final loading = vm.loadMoreCollectionItems();
      await until(() => box.reached(_Ask.page));
      await remove(vm, {for (final item in vm.collectionItems) item.id});
      page.complete();
      await loading;
      expect(vm.collectionPagesPending, isTrue);
      await vm.loadAllCollectionItems();
      expectWholeGrid(vm, box);
    });
  });

  test('a title removed while the page updates itself stays away', () async {
    final box = _Collection(4);
    final vm = await open(box);
    final page = box.hold(_Ask.page);
    final removal = box.hold(_Ask.remove, late: true);

    changed(() => box.add('new'));
    final syncing = vm.syncCollectionIfChanged();
    await until(() => box.reached(_Ask.page));
    final removing = removeOne(vm, 'm001');
    page.complete();
    await settle();
    removal.complete();
    await removing;
    await syncing;
    await settle();

    expect(ids(vm.collectionItems), ['new', 'm000', 'm002', 'm003']);
    expect(ids(vm.playlistItems), ['new', 'm000', 'm002', 'm003']);
    expect(vm.collectionHasMore, isFalse);
  });

  group('a title Seerr showed as missing', () {
    late _Seerr seerr;
    late _Collection box;

    setUp(() {
      seerr = _Seerr()..parts = const [1, 2, 3, 4];
      when(() => plugin.seerrAvailable).thenReturn(true);
      GetIt.instance
        ..registerLazySingletonAsync<SeerrRepository>(() async => seerr)
        ..registerSingleton<SeerrPreferences>(_SeerrPrefs());
      box = _Collection(2);
      box._named('m000')['ProviderIds'] = {'Tmdb': '1'};
      box._named('m001')['ProviderIds'] = {'Tmdb': '2'};
    });

    void addThird() => changed(() {
      box.add('m002', at: 2);
      box._named('m002')['ProviderIds'] = {'Tmdb': '3'};
    });

    test('is shown once after it was added', () async {
      final vm = await open(box);
      await until(() => vm.missingCollectionItems.length == 2);

      addThird();
      await vm.syncCollectionIfChanged();
      await settle();
      expect(ids(vm.collectionItems), ['m000', 'm001', 'm002']);
      expect(ids(vm.missingCollectionItems), ['4']);

      // Without a new title there is nothing to ask.
      final asked = seerr.asked;
      changed();
      await vm.syncCollectionIfChanged();
      await settle();
      expect(seerr.asked, asked);
    });

    test('also when it was added while Seerr was still asked', () async {
      final members = box.hold(_Ask.members);
      final vm = await open(box);
      await until(() => box.reached(_Ask.members));

      addThird();
      await vm.syncCollectionIfChanged();
      await settle();
      members.complete();
      await settle();
      expect(ids(vm.missingCollectionItems), ['4']);
    });
  });

  test('a title added while the playlist is first read joins it', () async {
    final box = _Collection(3);
    final vm = create(box);
    final scan = box.hold(_Ask.scan);
    unawaited(vm.load());
    await until(() => box.reached(_Ask.scan) && vm.collectionItems.isNotEmpty);

    changed(() => box.add('new'));
    await vm.syncCollectionIfChanged();
    expect(ids(vm.collectionItems), contains('new'));
    scan.complete();
    await settle();
    expect(ids(vm.playlistItems), ['new', 'm000', 'm001', 'm002']);
  });

  group('the playlist of a collection that got a title', () {
    late _Collection box;
    late ItemDetailViewModel vm;
    late Completer<void> refetch;

    /// Leaves the page while it reads its playlist again.
    setUp(() async {
      box = _Collection(3);
      vm = await open(box);
      refetch = box.hold(_Ask.byId);
      changed(() => box.add('z'));
      await vm.syncCollectionIfChanged();
      await until(() => box.reached(_Ask.byId));
    });

    test('takes the order it was sorted in meanwhile', () async {
      await vm.setCollectionSort(CollectionSortOption.alphabetical);
      refetch.complete();
      await settle();
      expect(ids(vm.playlistItems), ['m000', 'm001', 'm002', 'z']);
      expect(vm.playlistLoadingMore, isFalse);
    });

    test('takes the order it was dragged in meanwhile', () async {
      await vm.reorderCollectionPlaylistItem(0, 2);
      refetch.complete();
      await settle();
      expect(ids(vm.playlistItems), ['m001', 'm002', 'm000', 'z']);
    });

    test('leaves out what was removed meanwhile', () async {
      await remove(vm, {'m001'});
      refetch.complete();
      await settle();
      expect(ids(vm.playlistItems), ['z', 'm000', 'm002']);
    });
  });

  test('a title added next to one removed still joins the playlist', () async {
    final box = _Collection(3);
    final vm = await open(box);
    final scan = box.hold(_Ask.scan);
    changed(() => box.add('new'));
    await vm.syncCollectionIfChanged();
    await until(() => box.reached(_Ask.scan));

    await remove(vm, {'m001'});
    scan.complete();
    await settle();
    expect(ids(vm.playlistItems), ['new', 'm000', 'm002']);
  });

  test('a page of the playlist takes the order that is on now', () async {
    final box = _Collection(120);
    final vm = await open(box);
    await vm.loadMoreCollectionItems();
    final page = box.hold(_Ask.byId);
    final loading = vm.loadMorePlaylistItems();
    await until(() => box.reached(_Ask.byId));

    await remove(vm, {'m000', 'm060'});
    page.complete();
    await loading;
    await vm.loadMorePlaylistItems();
    expect(
      ids(vm.playlistItems),
      [for (final member in box.members) member['Id']],
    );
  });

  test('an episode in the collection itself stays when its show goes',
      () async {
    final box = _Collection(1)..add('show', type: 'Series');
    Map<String, dynamic> episode(String id) => {
      'Id': id,
      'Name': id,
      'Type': 'Episode',
      'SeriesId': 'show',
    };
    box.episodes['show'] = [episode('e1'), episode('e2')];
    box.members.add(episode('e2'));
    final vm = await open(box);
    expect(ids(vm.playlistItems), ['e1', 'e2', 'm000']);

    await remove(vm, {'show'});
    expect(ids(vm.collectionItems), ['m000', 'e2']);
    expect(ids(vm.playlistItems), ['e2', 'm000']);

    await remove(vm, {'e2'});
    expect(ids(vm.playlistItems), ['m000']);
  });
}
