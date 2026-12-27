import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/data/models/live_tv_recording_state.dart';
import 'package:moonfin/data/models/recording_group.dart';
import 'package:moonfin/data/viewmodels/recordings_view_model.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/navigation/destinations.dart';
import 'package:moonfin/ui/screens/livetv/live_tv_recordings_screen.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockClient extends Mock implements MediaServerClient {}

class _MockLiveTvApi extends Mock implements LiveTvApi {}

class _FakeImageApi extends Fake implements ImageApi {
  @override
  String getThumbImageUrl(String id, {int? maxWidth, String? tag}) =>
      'thumb $id $tag';

  @override
  String getBackdropImageUrl(
    String id, {
    int? maxWidth,
    int? index,
    String? tag,
  }) => 'backdrop $id $tag';

  @override
  String getPrimaryImageUrl(
    String id, {
    int? maxWidth,
    int? maxHeight,
    String? tag,
  }) => 'primary $id $tag';
}

final _newest = DateTime.utc(2026, 12, 26);

/// A recording made [age] hours before the newest.
Map<String, dynamic> _json(
  String id, {
  String? show,
  String? showName,
  int age = 0,
  Map<String, dynamic> extra = const {},
}) => {
  'Id': id,
  'Name': 'Name $id',
  'SeriesId': ?show,
  'SeriesName': ?showName,
  'DateCreated': _newest.subtract(Duration(hours: age)).toIso8601String(),
  ...extra,
};

RecordingItem _item(
  String id, {
  String? show,
  String? showName,
  Map<String, dynamic> extra = const {},
}) => RecordingItem.fromJson(
  _json(id, show: show, showName: showName, extra: extra),
);

/// Each card as its id, or as `show[ids]` for a stack.
List<String> _cards(List<RecordingEntry> entries) => [
  for (final entry in entries)
    switch (entry) {
      SingleRecording(:final item) => item.id,
      RecordingGroup(:final name, :final items) =>
        '$name[${items.map((i) => i.id).join(',')}]',
    },
];

void main() {
  group('groupRecordings', () {
    test('nothing gives no cards', () {
      expect(groupRecordings(const []), isEmpty);
    });

    test('a show with one recording stays a recording', () {
      expect(_cards(groupRecordings([_item('a', show: 's1')])), ['a']);
    });

    test('a show sits where its newest recording was', () {
      final entries = groupRecordings([
        _item('a', show: 's1', showName: 'One'),
        _item('movie'),
        _item('b', show: 's2', showName: 'Two'),
        _item('c', show: 's1', showName: 'One'),
        _item('d', show: 's2', showName: 'Two'),
        _item('e', show: 's1', showName: 'One'),
      ]);
      expect(_cards(entries), ['One[a,c,e]', 'movie', 'Two[b,d]']);
    });

    test('recordings without a series never group', () {
      final entries = groupRecordings([
        _item('a', showName: 'News'),
        _item('b', showName: 'News'),
        _item('c', show: ''),
        _item('d', show: ''),
      ]);
      expect(_cards(entries), ['a', 'b', 'c', 'd']);
    });

    test('either spelling of a series id is the same show', () {
      final entries = groupRecordings([
        _item('a', show: 'ABCD-12', showName: 'One'),
        _item('b', show: 'abcd12', showName: 'One'),
      ]);
      expect(_cards(entries), ['One[a,b]']);
      expect((entries.single as RecordingGroup).seriesId, 'ABCD-12');
    });

    test('shows that share a name stay apart', () {
      final entries = groupRecordings([
        _item('a', show: 's1', showName: 'Kojak'),
        _item('b', show: 's2', showName: 'Kojak'),
      ]);
      expect(_cards(entries), ['a', 'b']);
    });

    test('a recording listed twice counts once', () {
      final entries = groupRecordings([
        _item('a', show: 's1'),
        _item('a', show: 's1'),
      ]);
      expect(_cards(entries), ['a']);
    });

    test('a show without a series name borrows its newest recording\'s', () {
      final entries = groupRecordings([
        _item('a', show: 's1'),
        _item('b', show: 's1'),
      ]);
      expect((entries.single as RecordingGroup).name, 'Name a');
    });
  });

  group('a show card\'s artwork', () {
    String? urlOf(List<Map<String, dynamic>> extras) {
      final group =
          groupRecordings([
                for (final (i, extra) in extras.indexed)
                  _item('r$i', show: 's1', extra: extra),
              ]).single
              as RecordingGroup;
      return group.imageUrl(_FakeImageApi());
    }

    const own = {
      'ImageTags': {'Primary': 'own'},
    };
    const poster = {'SeriesPrimaryImageTag': 'poster'};
    const backdrop = {
      'ParentBackdropItemId': 's1',
      'ParentBackdropImageTags': ['bd'],
    };

    test('is the show\'s thumb first, from any recording that has it', () {
      expect(
        urlOf([
          {...own, ...backdrop},
          {'ParentThumbItemId': 's1', 'ParentThumbImageTag': 'th'},
        ]),
        'thumb s1 th',
      );
    });

    test('is not a thumb that belongs to something else', () {
      expect(
        urlOf([
          {'ParentThumbItemId': 'season', 'ParentThumbImageTag': 'x', ...own},
          const {},
        ]),
        'primary r0 own',
      );
    });

    test('falls back to backdrop, own image, poster, then none', () {
      expect(
        urlOf([
          {...own, ...poster, ...backdrop},
          const {},
        ]),
        'backdrop s1 bd',
      );
      expect(
        urlOf([
          poster,
          {...own, ...poster},
        ]),
        'primary r1 own',
      );
      expect(urlOf([const {}, poster]), 'primary s1 poster');
      expect(urlOf([const {}, const {}]), isNull);
    });
  });

  late _MockClient client;
  late _MockLiveTvApi liveTv;

  /// Answers every recordings request with [answer], which gets the arguments
  /// by name.
  void serve(
    Map<String, dynamic> Function(Map<Symbol, dynamic> args) answer,
  ) {
    when(
      () => liveTv.getRecordings(
        startIndex: any(named: 'startIndex'),
        limit: any(named: 'limit'),
        fields: any(named: 'fields'),
        enableImages: any(named: 'enableImages'),
        isSeries: any(named: 'isSeries'),
        isMovie: any(named: 'isMovie'),
        isSports: any(named: 'isSports'),
        isKids: any(named: 'isKids'),
      ),
    ).thenAnswer((call) async => answer(call.namedArguments));
  }

  setUp(() {
    client = _MockClient();
    liveTv = _MockLiveTvApi();
    when(() => client.liveTvApi).thenReturn(liveTv);
    when(() => client.imageApi).thenReturn(_FakeImageApi());
    when(() => client.userId).thenReturn('user');
    when(() => liveTv.getTimers()).thenAnswer((_) async => {'Items': []});
    when(() => liveTv.getSeriesTimers()).thenAnswer((_) async => {'Items': []});
  });

  group('loading', () {
    const none = <String, dynamic>{'Items': <dynamic>[]};

    /// Serves [total] recordings of one show, [pageCap] at most per page.
    /// Returns the start of each page asked for.
    List<int> serveShow(int total, {int pageCap = 200, int? failAt}) {
      final starts = <int>[];
      serve((args) {
        if (args[#isSeries] != true) return none;
        final start = args[#startIndex] as int? ?? 0;
        starts.add(start);
        if (failAt != null && start >= failAt) throw Exception('offline');
        final limit = args[#limit] as int;
        final size = limit < pageCap ? limit : pageCap;
        final end = (start + size).clamp(0, total);
        return {
          'Items': [
            for (var i = start; i < end; i++)
              _json('r$i', show: 's1', showName: 'One', age: i),
          ],
          'TotalRecordCount': total,
        };
      });
      return starts;
    }

    Future<RecordingGroup> loadShow() async {
      final vm = RecordingsViewModel(client);
      await vm.load();
      expect(vm.state, RecordingsState.ready);
      return vm.seriesEntries.single as RecordingGroup;
    }

    test('reads every page', () async {
      final starts = serveShow(450);
      final show = await loadShow();
      expect(starts, [0, 200, 400]);
      expect(show.items, hasLength(450));
      expect(show.complete, isTrue);
    });

    test('reads on when the server caps its pages lower', () async {
      final starts = serveShow(250, pageCap: 100);
      final show = await loadShow();
      expect(starts, [0, 100, 200]);
      expect(show.items, hasLength(250));
      expect(show.complete, isTrue);
    });

    test('keeps what it has when a later page fails', () async {
      serveShow(450, failAt: 200);
      final show = await loadShow();
      expect(show.items, hasLength(200));
      expect(show.complete, isFalse);
    });

    test('says rows are missing when a first page fails', () async {
      serve((args) {
        if (args[#isSeries] == true) throw Exception('offline');
        if (args[#isMovie] == true) {
          return {
            'Items': [_json('film', age: 1)],
          };
        }
        return none;
      });
      final vm = RecordingsViewModel(client);
      await vm.load();
      expect(vm.state, RecordingsState.ready);
      expect(vm.rowsMissing, isTrue);
      expect(vm.seriesEntries, isEmpty);
      expect(vm.movieEntries, hasLength(1));

      serveShow(3);
      await vm.load();
      expect(vm.rowsMissing, isFalse);
      expect(vm.seriesEntries, hasLength(1));
    });

    test('says recordings are missing when a later page fails', () async {
      serveShow(450, failAt: 200);
      final vm = RecordingsViewModel(client);
      await vm.load();
      expect(vm.rowsMissing, isTrue);
      expect(vm.seriesEntries, hasLength(1));
    });

    test('an empty page before the total leaves the count out', () async {
      serve(
        (args) => args[#isSeries] == true && args[#startIndex] == null
            ? {
                'Items': [
                  for (var i = 0; i < 3; i++) _json('r$i', show: 's1', age: i),
                ],
                'TotalRecordCount': 5,
              }
            : none,
      );
      final show = await loadShow();
      expect(show.items, hasLength(3));
      expect(show.complete, isFalse);
    });

    test('stops at the cap', () async {
      final starts = serveShow(5000);
      final vm = RecordingsViewModel(client);
      await vm.load();
      final show = vm.seriesEntries.single as RecordingGroup;
      expect(starts, hasLength(10));
      expect(show.items, hasLength(2000));
      expect(show.complete, isFalse);
      // Nothing failed, so there is nothing to retry.
      expect(vm.rowsMissing, isFalse);
    });

    test('stops at the cap when the server caps its pages lower', () async {
      serveShow(5000, pageCap: 150);
      expect((await loadShow()).items, hasLength(2000));
    });

    test('stops when the server ignores the start', () async {
      var asked = 0;
      serve((args) {
        if (args[#isSeries] != true) return none;
        asked++;
        return {
          'Items': [
            for (var i = 0; i < 200; i++)
              _json('r$i', show: 's1', showName: 'One', age: i),
          ],
          'TotalRecordCount': 450,
        };
      });
      final show = await loadShow();
      expect(asked, 2);
      expect(show.items, hasLength(200));
      expect(show.complete, isFalse);
    });

    test('Recent keeps 40 cards after grouping, not before', () async {
      serve(
        (args) => args[#isSeries] == true
            ? {
                'Items': [
                  for (var i = 0; i < 60; i++)
                    _json('busy$i', show: 's0', showName: 'Busy', age: i),
                  for (var i = 1; i <= 50; i++)
                    _json('show$i', show: 's$i', age: 100 + i),
                ],
              }
            : none,
      );
      final vm = RecordingsViewModel(client);
      await vm.load();
      expect(vm.recentEntries, hasLength(40));
      expect((vm.recentEntries.first as RecordingGroup).items, hasLength(60));
      expect(_cards(vm.recentEntries).last, 'show39');
      expect(vm.recentRecordings, hasLength(99));
    });

    test('Movies are newest first whatever order the server sends', () async {
      serve(
        (args) => args[#isMovie] == true
            ? {
                'Items': [_json('old', age: 5), _json('new', age: 1)],
              }
            : none,
      );
      final vm = RecordingsViewModel(client);
      await vm.load();
      expect(_cards(vm.movieEntries), ['new', 'old']);
    });

    test('Recent mixes shows and other recordings by date', () async {
      serve((args) {
        if (args[#isSeries] == true) {
          return {
            'Items': [
              _json('a', show: 's1', showName: 'One', age: 2),
              _json('b', show: 's1', showName: 'One', age: 9),
            ],
          };
        }
        if (args[#isSeries] == false) {
          return {
            'Items': [_json('new', age: 1), _json('old', age: 5)],
          };
        }
        return none;
      });
      final vm = RecordingsViewModel(client);
      await vm.load();
      expect(_cards(vm.recentEntries), ['new', 'One[a,b]', 'old']);
    });
  });

  group('the Recordings screen', () {
    late List<Map<String, dynamic>> recordings;
    late GoRouter router;
    String? opened;

    setUp(() async {
      PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
      SharedPreferences.setMockInitialValues(const {});
      final store = PreferenceStore();
      await store.init();
      GetIt.instance
        ..registerSingleton<PreferenceStore>(store)
        ..registerSingleton<UserPreferences>(UserPreferences(store))
        ..registerSingleton<UserRepository>(UserRepository())
        ..registerSingleton<MediaServerClient>(client);
      opened = null;
      recordings = [
        _json('a', show: 's1', showName: 'Kojak', age: 1),
        _json('b', show: 's1', showName: 'Kojak', age: 2),
        _json('c', show: 's2', showName: 'Columbo', age: 3),
      ];
      serve(
        (args) => args[#isSeries] == true
            ? {'Items': recordings}
            : const {'Items': <dynamic>[]},
      );
    });

    tearDown(() async {
      PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
      await GetIt.instance.reset();
    });

    Future<void> pumpScreen(WidgetTester tester) async {
      tester.view.physicalSize = const Size(1920, 1080);
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.reset);
      router = GoRouter(
        routes: [
          GoRoute(
            path: '/',
            builder: (_, _) => const LiveTvRecordingsScreen(),
          ),
          GoRoute(
            path: Destinations.itemDetail,
            builder: (_, state) {
              opened = state.pathParameters.values.first;
              return const Scaffold();
            },
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        MaterialApp.router(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
        ),
      );
      await tester.pumpAndSettle();
    }

    Future<void> select(WidgetTester tester, String title) async {
      Focus.of(tester.element(find.text(title).first)).requestFocus();
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.select);
      await tester.pumpAndSettle();
    }

    testWidgets('a show card counts, opens the show and keeps focus', (
      tester,
    ) async {
      await pumpScreen(tester);
      expect(find.text('2 recordings'), findsWidgets);

      await select(tester, 'Kojak');
      expect(opened, 's1');

      router.pop();
      await tester.pumpAndSettle();
      final focused = FocusManager.instance.primaryFocus!.context!;
      expect(
        find.descendant(
          of: find.byElementPredicate((e) => e == focused),
          matching: find.text('Kojak'),
        ),
        findsOneWidget,
      );
    });

    for (final movies in [true, false]) {
      testWidgets(
        'shows that failed to load can be read again, '
        '${movies ? 'above the rows that did' : 'with nothing else to show'}',
        (tester) async {
          var offline = true;
          serve((args) {
            if (args[#isSeries] == true) {
              if (offline) throw Exception('offline');
              return {'Items': recordings};
            }
            return {
              'Items': [
                if (movies && args[#isMovie] == true) _json('film', age: 1),
              ],
            };
          });
          await pumpScreen(tester);
          expect(find.text('Failed to load recordings'), findsOneWidget);
          expect(find.text('No recordings found'), findsNothing);
          expect(find.text('Name film'), movies ? findsWidgets : findsNothing);

          offline = false;
          await select(tester, 'Retry');
          expect(find.text('Failed to load recordings'), findsNothing);
          expect(find.text('Kojak'), findsWidgets);
          // A remote still has somewhere to move from.
          await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
          await tester.pumpAndSettle();
          final focused = FocusManager.instance.primaryFocus;
          expect(focused, isNot(isA<FocusScopeNode>()));
          expect(focused?.context?.mounted, isTrue);
        },
      );
    }

    testWidgets('focus stays put when a card that went away is back', (
      tester,
    ) async {
      final start = DateTime.now().toUtc().add(const Duration(hours: 1));
      var timers = ['X', 'A', 'B'];
      when(() => liveTv.getTimers()).thenAnswer(
        (_) async => {
          'Items': [
            for (final id in timers)
              {
                'Id': id,
                'Name': 'Timer $id',
                'StartDate': start.toIso8601String(),
                'EndDate': start
                    .add(const Duration(hours: 1))
                    .toIso8601String(),
              },
          ],
        },
      );
      // The card's own node, so focus left on the page doesn't count.
      bool focused(String title) =>
          Focus.of(tester.element(find.text(title))).hasPrimaryFocus;
      Future<void> show(List<String> ids) async {
        timers = ids;
        notifyLiveTvRecordingsChanged();
        await tester.pumpAndSettle();
      }

      await pumpScreen(tester);
      Focus.of(tester.element(find.text('Timer A'))).requestFocus();
      await tester.pumpAndSettle();
      expect(focused('Timer A'), isTrue);

      await show(['X', 'B']);
      expect(focused('Timer B'), isTrue);

      await show(['A', 'B']);
      expect(focused('Timer B'), isTrue);

      // A card that left in the meantime has no claim on the focused one's key.
      await show(['A']);
      expect(focused('Timer A'), isTrue);
      await show(['B', 'A']);
      expect(focused('Timer A'), isTrue);
    });

    testWidgets('a single recording opens itself', (tester) async {
      await pumpScreen(tester);
      await select(tester, 'Name c');
      expect(opened, 'c');
    });
  });
}
