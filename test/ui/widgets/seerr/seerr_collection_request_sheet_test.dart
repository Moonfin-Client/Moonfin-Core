import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/data/repositories/seerr_repository.dart';
import 'package:moonfin/data/services/seerr/seerr_api_models.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/ui/widgets/offline_aware_image.dart';
import 'package:moonfin/ui/widgets/seerr/seerr_collection_request_sheet.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Seerr extends Mock implements SeerrRepository {}

class _FakeRequest extends Fake implements SeerrRequest {}

class _SessionRepository extends Mock implements SessionRepository {}

/// The selection switches whose knob sits at [side]: the end when on.
Finder switchesAt(AlignmentDirectional side) => find.byWidgetPredicate(
  (w) => w is AnimatedAlign && w.alignment == side,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _Seerr seerr;
  SeerrCollectionRequestResult? result;

  setUp(() async {
    await GetIt.instance.reset();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<SeerrPreferences>(
      SeerrPreferences(store, _SessionRepository()),
    );
    result = null;
    seerr = _Seerr();
    when(() => seerr.getUserQuota(any())).thenThrow(Exception('no quota'));
    GetIt.instance.registerLazySingletonAsync<SeerrRepository>(
      () async => seerr,
    );
  });

  tearDown(() => GetIt.instance.reset());

  Future<void> pumpSheet(
    WidgetTester tester, {
    required bool has4k,
    int permissions = SeerrPermission.request | SeerrPermission.request4k,
    List<SeerrDiscoverItem> parts = const [
      SeerrDiscoverItem(
        id: 1,
        mediaType: 'movie',
        title: 'One',
        releaseDate: '2006-06-08',
        posterPath: '/one.jpg',
      ),
      SeerrDiscoverItem(id: 2, mediaType: 'movie', title: 'Two'),
    ],
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SeerrCollectionRequestSheet(
            collection: SeerrCollection(
              id: 10,
              name: 'The Saga',
              parts: parts,
            ),
            user: SeerrUser(id: 1, permissions: permissions),
            has4k: has4k,
            onResult: (value) => result = value,
          ),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('each movie shows its poster and year', (tester) async {
    await pumpSheet(tester, has4k: false);

    expect(find.text('One'), findsOneWidget);
    expect(find.text('2006'), findsOneWidget);
    expect(
      tester
          .widget<OfflineAwareImage>(find.byType(OfflineAwareImage))
          .imageUrl,
      endsWith('/one.jpg'),
    );
    // A movie without one keeps the space, so the titles stay lined up.
    expect(find.byIcon(Icons.movie_outlined), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('One')).dx,
      tester.getTopLeft(find.text('Two')).dx,
    );
  });

  testWidgets('each movie says where it stands', (tester) async {
    await pumpSheet(tester, has4k: false);
    expect(find.text('Not Requested'), findsNWidgets(2));
    expect(find.text('Request 2 movies'), findsOneWidget);

    await tester.tap(find.text('One'));
    await tester.pump();
    expect(find.text('Request 1 movies'), findsOneWidget);
  });

  testWidgets('with only 4K left, Select All still takes the focus', (
    tester,
  ) async {
    PlatformDetection.setTvMode(true);
    addTearDown(() => PlatformDetection.setTvMode(false));
    await pumpSheet(
      tester,
      has4k: true,
      parts: const [
        SeerrDiscoverItem(
          id: 1,
          mediaType: 'movie',
          title: 'One',
          mediaInfo: SeerrMediaInfo(status: SeerrMediaStatus.processing),
        ),
      ],
    );
    await tester.pumpAndSettle();

    expect(
      Focus.of(tester.element(find.text('Select All (0)'))),
      primaryFocus,
    );
  });

  testWidgets('a remote walks every movie, then the buttons', (tester) async {
    await pumpSheet(
      tester,
      has4k: false,
      parts: [
        for (var n = 1; n <= 12; n++)
          SeerrDiscoverItem(id: n, mediaType: 'movie', title: 'Movie $n'),
      ],
    );
    bool focused(Finder text) => Focus.of(tester.element(text)) == primaryFocus;
    Future<void> press(LogicalKeyboardKey key) async {
      await tester.sendKeyEvent(key);
      await tester.pumpAndSettle();
    }

    // Where the sheet starts a remote.
    Focus.of(tester.element(find.text('Select All (12)'))).requestFocus();
    await tester.pumpAndSettle();
    final list = find.byType(SingleChildScrollView);
    for (var n = 1; n <= 12; n++) {
      await press(LogicalKeyboardKey.arrowDown);
      final title = find.text('Movie $n');
      expect(focused(title), isTrue, reason: 'down to $n');
      final row = tester.getRect(title);
      final box = tester.getRect(list);
      expect(row.top, greaterThanOrEqualTo(box.top), reason: '$n');
      expect(row.bottom, lessThanOrEqualTo(box.bottom), reason: '$n');
    }
    await press(LogicalKeyboardKey.arrowDown);
    expect(
      focused(find.text('Cancel')) || focused(find.text('Request 12 movies')),
      isTrue,
    );
    await press(LogicalKeyboardKey.arrowUp);
    expect(focused(find.text('Movie 12')), isTrue);
  });

  testWidgets('closing it mid-request still reports what was asked', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1280, 900);
    addTearDown(tester.view.reset);
    final answer = Completer<SeerrRequest>();
    final asked = <int>[];
    when(
      () => seerr.createRequest(
        mediaId: any(named: 'mediaId'),
        mediaType: any(named: 'mediaType'),
        is4k: any(named: 'is4k'),
        profileId: any(named: 'profileId'),
        rootFolder: any(named: 'rootFolder'),
        serverId: any(named: 'serverId'),
      ),
    ).thenAnswer((invocation) {
      asked.add(invocation.namedArguments[#mediaId] as int);
      return answer.future;
    });
    await pumpSheet(tester, has4k: false);

    await tester.tap(find.text('Request 2 movies'));
    await tester.pump();
    await tester.pump();
    // The progress label has to stay inside the button.
    expect(tester.takeException(), isNull);
    expect(find.textContaining('Requesting 1 of 2'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    answer.complete(_FakeRequest());
    for (var i = 0; i < 5; i++) {
      await tester.pump();
    }

    expect(asked, [1, 2]);
    expect(result?.requested, 2);
    expect(result?.total, 2);
  });

  testWidgets('Select All stays put while the movies are sent', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1280, 900);
    addTearDown(tester.view.reset);
    final answer = Completer<SeerrRequest>();
    when(
      () => seerr.createRequest(
        mediaId: any(named: 'mediaId'),
        mediaType: any(named: 'mediaType'),
        is4k: any(named: 'is4k'),
        profileId: any(named: 'profileId'),
        rootFolder: any(named: 'rootFolder'),
        serverId: any(named: 'serverId'),
      ),
    ).thenAnswer((_) => answer.future);
    await pumpSheet(tester, has4k: false);

    await tester.tap(find.text('Request 2 movies'));
    await tester.pump();
    await tester.pump();
    expect(find.textContaining('Requesting 1 of 2'), findsOneWidget);

    await tester.tap(find.text('Select All (2)'));
    await tester.pump();

    // Select All and both movies keep their switch on.
    expect(switchesAt(AlignmentDirectional.centerEnd), findsNWidgets(3));
    expect(switchesAt(AlignmentDirectional.centerStart), findsNothing);
    expect(find.textContaining('Requesting 1 of 2'), findsOneWidget);

    answer.complete(_FakeRequest());
    await tester.pumpAndSettle();
    expect(result?.requested, 2);
    expect(result?.total, 2);
  });

  testWidgets('every movie goes out with the options that were confirmed', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(1280, 900);
    addTearDown(tester.view.reset);
    const server = SeerrServiceServer(
      id: 7,
      name: 'Radarr',
      isDefault: true,
      activeProfileId: 4,
      activeDirectory: '/movies',
    );
    final servers = Completer<List<SeerrServiceServer>>();
    when(() => seerr.getRadarrServers()).thenAnswer((_) => servers.future);
    when(() => seerr.getRadarrServerDetails(7)).thenAnswer(
      (_) async => const SeerrServiceServerDetails(
        server: server,
        profiles: [SeerrQualityProfile(id: 4, name: 'HD')],
        rootFolders: [SeerrRootFolder(id: 1, path: '/movies')],
      ),
    );
    final answer = Completer<SeerrRequest>();
    final options = <(Object?, Object?, Object?)>[];
    when(
      () => seerr.createRequest(
        mediaId: any(named: 'mediaId'),
        mediaType: any(named: 'mediaType'),
        is4k: any(named: 'is4k'),
        profileId: any(named: 'profileId'),
        rootFolder: any(named: 'rootFolder'),
        serverId: any(named: 'serverId'),
      ),
    ).thenAnswer((invocation) {
      final named = invocation.namedArguments;
      options.add((named[#profileId], named[#rootFolder], named[#serverId]));
      return answer.future;
    });
    await pumpSheet(
      tester,
      has4k: false,
      permissions: SeerrPermission.request | SeerrPermission.requestAdvanced,
    );

    await tester.tap(find.text('Request 2 movies'));
    await tester.pump();
    await tester.pump();
    expect(options, hasLength(1));

    // The server's own options arrive while the first movie is on its way.
    servers.complete([server]);
    await tester.pump();
    await tester.pump();
    answer.complete(_FakeRequest());
    for (var i = 0; i < 5; i++) {
      await tester.pump();
    }

    expect(options, hasLength(2));
    expect(options.last, options.first);
  });

  testWidgets('fits a phone', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(360, 640);
    addTearDown(tester.view.reset);
    await pumpSheet(tester, has4k: true);
    expect(tester.takeException(), isNull);
    expect(find.text('Not Requested'), findsNWidgets(2));
  });

  testWidgets('the 4K switch only shows where Seerr has a 4K server', (
    tester,
  ) async {
    await pumpSheet(tester, has4k: false);
    expect(find.byIcon(Icons.toggle_off), findsNothing);

    await pumpSheet(tester, has4k: true);
    expect(find.byIcon(Icons.toggle_off), findsOneWidget);
  });
}
