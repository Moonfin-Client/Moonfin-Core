import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/repositories/seerr_repository.dart';
import 'package:moonfin/data/services/seerr/seerr_api_models.dart';
import 'package:moonfin/data/viewmodels/seerr_media_detail_view_model.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/ui/widgets/seerr/seerr_request_dialog.dart';
import 'package:moonfin/ui/widgets/seerr/seerr_quota_row.dart';
import 'package:moonfin/ui/widgets/seerr/seerr_tv_controls.dart';
import 'package:moonfin/util/platform_detection.dart';

/// A Seerr server with one five season series on it.
class _FakeSeerr extends Fake implements SeerrRepository {
  _FakeSeerr({
    this.seasons = const [],
    this.requests = const [],
    this.quota,
  });

  /// What Seerr reports for the seasons it already has.
  final List<SeerrSeasonAvailability> seasons;
  final List<SeerrRequest> requests;
  final FutureOr<SeerrQuota>? quota;

  bool requested = false;
  bool? requestedAll;
  List<int>? requestedSeasons;

  SeerrTvDetails get _details => SeerrTvDetails(
    id: 66732,
    name: 'Stranger Things',
    numberOfSeasons: 5,
    externalIds: const SeerrExternalIds(tvdbId: 305288),
    mediaInfo: SeerrMediaInfo(
      status: 4,
      seasons: seasons,
      requests: requests,
    ),
  );

  @override
  Future<void> ensureInitialized({bool force = false}) async {}

  @override
  Future<Map<String, dynamic>> getPublicSettings() async => const {};

  @override
  Future<SeerrUser> getCurrentUser() async => SeerrUser(
    id: 1,
    permissions: SeerrPermission.request | SeerrPermission.request4k,
  );

  @override
  Future<SeerrQuota> getUserQuota(int userId) async =>
      quota ?? (throw StateError('no quota'));

  @override
  Future<(SeerrTvDetails, bool)> getTvDetailsWithWatchlist(int tmdbId) async =>
      (_details, false);

  @override
  Future<SeerrTvDetails> getTvDetails(int tmdbId) async => _details;

  @override
  Future<SeerrRequest> createRequest({
    required int mediaId,
    required String mediaType,
    List<int>? seasons,
    bool allSeasons = false,
    bool is4k = false,
    int? profileId,
    String? rootFolder,
    int? serverId,
    int? tvdbId,
  }) async {
    requested = true;
    requestedAll = allSeasons;
    requestedSeasons = seasons;
    return const SeerrRequest(
      id: 1,
      status: SeerrRequest.statusPending,
      type: 'tv',
      is4k: false,
    );
  }
}

/// No saved server, profile or folder choices, which the real preferences
/// report as empty strings.
class _FakePrefs implements SeerrPreferences {
  @override
  dynamic noSuchMethod(Invocation invocation) => '';
}

/// View models a test already closed, so the tear-down doesn't close them
/// twice.
final _closed = <SeerrMediaDetailViewModel>{};

/// Closes the sheet and its view model before the test ends, for one whose
/// title is on its way and keeps a poll running.
Future<void> _close(WidgetTester tester, SeerrMediaDetailViewModel vm) async {
  await tester.pumpWidget(const SizedBox.shrink());
  vm.dispose();
  _closed.add(vm);
}

Future<SeerrMediaDetailViewModel> _pumpDialog(
  WidgetTester tester,
  _FakeSeerr seerr, {
  int? season,
  bool qualityToggle = false,
  int count = 5,
  List<SeerrSeason>? seasons,
}) async {
  final vm = SeerrMediaDetailViewModel(seerr, _FakePrefs());
  await vm.load('66732', 'tv');
  addTearDown(() {
    if (!_closed.remove(vm)) vm.dispose();
  });
  await tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: Navigator(
          onGenerateRoute: (_) => MaterialPageRoute<void>(
            builder: (_) => SeerrRequestDialog(
              vm: vm,
              isTv: true,
              is4k: false,
              qualityToggle: qualityToggle,
              seasons: seasons ?? [
                for (var n = 0; n <= count; n++)
                  SeerrSeason(seasonNumber: n, episodeCount: n.isOdd ? 8 : 9),
              ],
              numberOfSeasons: seasons?.length ?? count,
              season: season,
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return vm;
}

/// Two seasons out and a third with [episodes] in it, null for unknown.
List<SeerrSeason> _thirdSeasonWith(int? episodes) => [
  const SeerrSeason(seasonNumber: 1, episodeCount: 8),
  const SeerrSeason(seasonNumber: 2, episodeCount: 8),
  SeerrSeason(seasonNumber: 3, episodeCount: episodes),
];

/// The rows shown ticked, with the one for the whole run left out.
List<String> _ticked(WidgetTester tester) => [
  for (var season = 1; season <= 5; season++)
    if (_isTicked(tester, 'Season $season')) 'S$season',
];

bool _allTicked(WidgetTester tester) => _isTicked(tester, 'All Seasons');

bool _isTicked(WidgetTester tester, String label) =>
    _switch(tester, label).value;

Finder _row(String label) =>
    find.ancestor(of: find.text(label), matching: find.byType(Row));

SeerrSelectionSwitch _switch(WidgetTester tester, String label) =>
    tester.widget<SeerrSelectionSwitch>(
      find.descendant(
        of: _row(label),
        matching: find.byType(SeerrSelectionSwitch),
      ),
    );

Future<void> _tap(WidgetTester tester, String text) async {
  await tester.tap(find.text(text));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('opens with every season shown and ticked', (tester) async {
    final seerr = _FakeSeerr();
    await _pumpDialog(tester, seerr);

    expect(_allTicked(tester), isTrue);
    expect(_ticked(tester), ['S1', 'S2', 'S3', 'S4', 'S5']);

    await _tap(tester, 'Submit Request');
    expect(seerr.requestedAll, isTrue);
    expect(seerr.requestedSeasons, isNull);
  });

  testWidgets('unticking a season keeps the others', (tester) async {
    final seerr = _FakeSeerr();
    await _pumpDialog(tester, seerr);

    await _tap(tester, 'Season 2');
    expect(_allTicked(tester), isFalse);
    expect(_ticked(tester), ['S1', 'S3', 'S4', 'S5']);

    await _tap(tester, 'Submit Request');
    expect(seerr.requestedAll, isFalse);
    expect(seerr.requestedSeasons, [1, 3, 4, 5]);
  });

  testWidgets('ticking the last season left ticks them all again', (
    tester,
  ) async {
    await _pumpDialog(tester, _FakeSeerr());

    await _tap(tester, 'Season 2');
    await _tap(tester, 'Season 2');
    expect(_allTicked(tester), isTrue);
    expect(_ticked(tester), hasLength(5));
  });

  testWidgets('nothing can be sent with every season unticked', (tester) async {
    final seerr = _FakeSeerr();
    await _pumpDialog(tester, seerr);

    await _tap(tester, 'All Seasons');
    expect(_ticked(tester), isEmpty);
    final submit = tester.widget<SeerrDialogButton>(
      find.widgetWithText(SeerrDialogButton, 'Submit Request'),
    );
    expect(submit.onPressed, isNull);

    await _tap(tester, 'Season 4');
    await _tap(tester, 'Submit Request');
    expect(seerr.requestedSeasons, [4]);
  });

  testWidgets('a season the library has is neither ticked nor offered', (
    tester,
  ) async {
    final seerr = _FakeSeerr(
      seasons: const [SeerrSeasonAvailability(seasonNumber: 1, status: 5)],
    );
    await _pumpDialog(tester, seerr);

    expect(_allTicked(tester), isTrue);
    expect(_ticked(tester), ['S2', 'S3', 'S4', 'S5']);

    await _tap(tester, 'Season 1');
    expect(_allTicked(tester), isTrue);
    expect(_ticked(tester), ['S2', 'S3', 'S4', 'S5']);
    expect(_switch(tester, 'Season 1').enabled, isFalse);

    await _tap(tester, 'Season 5');
    await _tap(tester, 'Submit Request');
    expect(seerr.requestedSeasons, [2, 3, 4]);
  });

  testWidgets('each season shows its episodes and where it stands', (
    tester,
  ) async {
    SeerrRequest request(int season, int status) => SeerrRequest(
      id: season,
      status: status,
      type: 'tv',
      is4k: false,
      seasons: [SeerrSeasonRequest(id: season, seasonNumber: season, status: status)],
    );
    await _pumpDialog(
      tester,
      _FakeSeerr(
        seasons: const [
          SeerrSeasonAvailability(seasonNumber: 1, status: 5),
          SeerrSeasonAvailability(seasonNumber: 2, status: 7),
        ],
        requests: [
          request(3, SeerrRequest.statusPending),
          // Came in once and is gone since, so it can be asked for again.
          request(4, SeerrRequest.statusCompleted),
        ],
      ),
    );

    for (final (label, count, status) in [
      ('Season 1', '8', 'Available'),
      ('Season 2', '9', 'Deleted'),
      ('Season 3', '8', 'Pending'),
      ('Season 4', '9', 'Not Requested'),
      ('Season 5', '8', 'Not Requested'),
    ]) {
      for (final text in [count, status]) {
        expect(
          find.descendant(of: _row(label), matching: find.text(text)),
          findsOneWidget,
          reason: '$label shows $text',
        );
      }
    }
    expect(_ticked(tester), ['S2', 'S4', 'S5']);
  });

  testWidgets('a season Seerr is already processing is shown, not offered', (
    tester,
  ) async {
    final seerr = _FakeSeerr(
      seasons: const [
        SeerrSeasonAvailability(
          seasonNumber: 5,
          status: SeerrMediaStatus.processing,
        ),
      ],
    );
    final vm = await _pumpDialog(tester, seerr);

    expect(_ticked(tester), ['S1', 'S2', 'S3', 'S4']);
    expect(_switch(tester, 'Season 5').enabled, isFalse);
    expect(
      find.descendant(of: _row('Season 5'), matching: find.text('Requested')),
      findsOneWidget,
    );

    await _tap(tester, 'Season 4');
    await _tap(tester, 'Submit Request');
    expect(seerr.requestedSeasons, [1, 2, 3]);
    await _close(tester, vm);
  });

  testWidgets('opened on one season, only that one is ticked', (tester) async {
    await _pumpDialog(tester, _FakeSeerr(), season: 3);

    expect(_allTicked(tester), isFalse);
    expect(_ticked(tester), ['S3']);
  });

  testWidgets('a season with no episodes yet is neither listed nor sent', (
    tester,
  ) async {
    final seerr = _FakeSeerr();
    await _pumpDialog(tester, seerr, seasons: _thirdSeasonWith(0));
    expect(find.text('Season 2'), findsOneWidget);
    expect(find.text('Season 3'), findsNothing);

    await _tap(tester, 'Season 1');
    await _tap(tester, 'Submit Request');
    expect(seerr.requestedSeasons, [2]);
  });

  testWidgets('a season with an unknown episode count is still listed', (
    tester,
  ) async {
    await _pumpDialog(tester, _FakeSeerr(), seasons: _thirdSeasonWith(null));

    expect(_isTicked(tester, 'Season 3'), isTrue);
  });

  testWidgets('opened on a season with no episodes yet, that one is sent', (
    tester,
  ) async {
    final seerr = _FakeSeerr();
    await _pumpDialog(
      tester,
      seerr,
      seasons: _thirdSeasonWith(0),
      season: 3,
    );
    expect(_isTicked(tester, 'Season 1'), isFalse);
    expect(_isTicked(tester, 'Season 2'), isFalse);
    expect(_isTicked(tester, 'Season 3'), isTrue);

    await _tap(tester, 'Submit Request');
    expect(seerr.requestedSeasons, [3]);
  });

  testWidgets('a season with no episodes yet is still named with the others', (
    tester,
  ) async {
    final seerr = _FakeSeerr();
    await _pumpDialog(
      tester,
      seerr,
      seasons: _thirdSeasonWith(0),
      season: 3,
    );
    await _tap(tester, 'Season 1');
    await _tap(tester, 'Season 2');
    expect(_isTicked(tester, 'Season 3'), isTrue);

    // Seerr drops a season with no episodes when asked for all of them.
    await _tap(tester, 'Submit Request');
    expect(seerr.requestedSeasons, [1, 2, 3]);
    expect(seerr.requestedAll, isFalse);
  });

  testWidgets('All Seasons keeps the empty season a sheet opened on', (
    tester,
  ) async {
    final seerr = _FakeSeerr();
    await _pumpDialog(
      tester,
      seerr,
      seasons: [
        ..._thirdSeasonWith(0),
        const SeerrSeason(seasonNumber: 4, episodeCount: 0),
      ],
      season: 3,
    );
    expect(find.text('Season 4'), findsNothing);

    await _tap(tester, 'All Seasons');
    await _tap(tester, 'Submit Request');
    expect(seerr.requestedSeasons, [1, 2, 3]);
    expect(seerr.requestedAll, isFalse);
  });

  testWidgets('a series with no episodes at all is still asked for whole', (
    tester,
  ) async {
    final seerr = _FakeSeerr();
    await _pumpDialog(
      tester,
      seerr,
      seasons: const [SeerrSeason(seasonNumber: 1, episodeCount: 0)],
    );

    await _tap(tester, 'Submit Request');
    expect(seerr.requestedAll, isTrue);
    expect(seerr.requestedSeasons, isNull);
  });

  testWidgets('opened on a season with episodes, the rest makes it all', (
    tester,
  ) async {
    final seerr = _FakeSeerr();
    await _pumpDialog(
      tester,
      seerr,
      seasons: _thirdSeasonWith(8),
      season: 3,
    );
    await _tap(tester, 'Season 1');
    await _tap(tester, 'Season 2');

    await _tap(tester, 'Submit Request');
    expect(seerr.requestedAll, isTrue);
    expect(seerr.requestedSeasons, isNull);
  });

  testWidgets('opened on the only season left, 4K keeps to that season', (
    tester,
  ) async {
    final seerr = _FakeSeerr(
      seasons: const [
        SeerrSeasonAvailability(seasonNumber: 1, status: 5),
        SeerrSeasonAvailability(seasonNumber: 2, status: 5),
        SeerrSeasonAvailability(seasonNumber: 3, status: 5),
        SeerrSeasonAvailability(seasonNumber: 4, status: 5),
      ],
    );
    await _pumpDialog(tester, seerr, season: 5, qualityToggle: true);
    expect(_allTicked(tester), isTrue);

    await tester.tap(find.byType(SeerrToggleRow).first);
    await tester.pumpAndSettle();
    expect(_allTicked(tester), isFalse);
    expect(_ticked(tester), ['S5']);

    await _tap(tester, 'Submit Request');
    expect(seerr.requestedAll, isFalse);
    expect(seerr.requestedSeasons, [5]);
  });

  testWidgets('ticked again, the season a sheet opened on stays the only one', (
    tester,
  ) async {
    final seerr = _FakeSeerr(
      seasons: [
        for (var n = 1; n <= 4; n++)
          SeerrSeasonAvailability(seasonNumber: n, status: 5),
      ],
    );
    await _pumpDialog(tester, seerr, season: 5, qualityToggle: true);
    await _tap(tester, 'Season 5');
    await _tap(tester, 'Season 5');

    await tester.tap(find.byType(SeerrToggleRow).first);
    await tester.pumpAndSettle();
    expect(_ticked(tester), ['S5']);
  });

  testWidgets('a pick 4K has no use for is back with the HD track', (
    tester,
  ) async {
    await _pumpDialog(
      tester,
      _FakeSeerr(
        seasons: const [SeerrSeasonAvailability(seasonNumber: 1, status4k: 5)],
      ),
      qualityToggle: true,
    );
    await _tap(tester, 'Season 5');
    expect(_ticked(tester), ['S1', 'S2', 'S3', 'S4']);

    await tester.tap(find.byType(SeerrToggleRow).first);
    await tester.pumpAndSettle();
    await _tap(tester, 'Season 2');
    expect(_ticked(tester), ['S3', 'S4']);

    await tester.tap(find.byType(SeerrToggleRow).first);
    await tester.pumpAndSettle();
    expect(_ticked(tester), ['S1', 'S3', 'S4']);
  });

  testWidgets('a season unticked on 4K keeps those only HD has open', (
    tester,
  ) async {
    await _pumpDialog(
      tester,
      _FakeSeerr(
        seasons: const [
          SeerrSeasonAvailability(seasonNumber: 1, status4k: 5),
          SeerrSeasonAvailability(seasonNumber: 2, status4k: 5),
        ],
      ),
      qualityToggle: true,
    );
    await tester.tap(find.byType(SeerrToggleRow).first);
    await tester.pumpAndSettle();
    await _tap(tester, 'Season 4');
    expect(_ticked(tester), ['S3', 'S5']);

    await tester.tap(find.byType(SeerrToggleRow).first);
    await tester.pumpAndSettle();
    expect(_ticked(tester), ['S1', 'S2', 'S3', 'S5']);
  });

  testWidgets('a season left out on HD stays out after 4K is all ticked', (
    tester,
  ) async {
    final seerr = _FakeSeerr(
      seasons: const [SeerrSeasonAvailability(seasonNumber: 5, status4k: 5)],
    );
    await _pumpDialog(tester, seerr, qualityToggle: true);
    await _tap(tester, 'Season 5');

    await tester.tap(find.byType(SeerrToggleRow).first);
    await tester.pumpAndSettle();
    await _tap(tester, 'Season 2');
    await _tap(tester, 'Season 2');
    expect(_allTicked(tester), isTrue);

    await tester.tap(find.byType(SeerrToggleRow).first);
    await tester.pumpAndSettle();
    expect(_allTicked(tester), isFalse);
    expect(_ticked(tester), ['S1', 'S2', 'S3', 'S4']);
    await _tap(tester, 'Submit Request');
    expect(seerr.requestedAll, isFalse);
    expect(seerr.requestedSeasons, [1, 2, 3, 4]);
  });

  testWidgets('All Seasons off on 4K keeps a pick only HD can ask for', (
    tester,
  ) async {
    await _pumpDialog(
      tester,
      _FakeSeerr(
        seasons: const [
          SeerrSeasonAvailability(seasonNumber: 4, status4k: 5),
          SeerrSeasonAvailability(seasonNumber: 5, status4k: 5),
        ],
      ),
      qualityToggle: true,
    );
    await _tap(tester, 'Season 4');

    await tester.tap(find.byType(SeerrToggleRow).first);
    await tester.pumpAndSettle();
    await _tap(tester, 'All Seasons');
    expect(_ticked(tester), isEmpty);

    await tester.tap(find.byType(SeerrToggleRow).first);
    await tester.pumpAndSettle();
    expect(_ticked(tester), ['S5']);
  });

  testWidgets('a track with no season left has nothing to send', (
    tester,
  ) async {
    await _pumpDialog(
      tester,
      _FakeSeerr(
        seasons: [
          for (var n = 1; n <= 5; n++)
            SeerrSeasonAvailability(seasonNumber: n, status4k: 5),
        ],
      ),
      qualityToggle: true,
    );
    expect(_ticked(tester), hasLength(5));

    await tester.tap(find.byType(SeerrToggleRow).first);
    await tester.pumpAndSettle();
    expect(_allTicked(tester), isFalse);
    expect(_switch(tester, 'All Seasons').enabled, isFalse);
    expect(
      tester
          .widget<SeerrDialogButton>(
            find.widgetWithText(SeerrDialogButton, 'Submit Request'),
          )
          .onPressed,
      isNull,
    );
  });

  testWidgets('switching to 4K ticks what that track can still ask for', (
    tester,
  ) async {
    await _pumpDialog(
      tester,
      _FakeSeerr(
        seasons: const [SeerrSeasonAvailability(seasonNumber: 1, status: 5)],
      ),
      qualityToggle: true,
    );
    expect(_ticked(tester), hasLength(4));

    await tester.tap(find.byType(SeerrToggleRow).first);
    await tester.pumpAndSettle();
    expect(_allTicked(tester), isTrue);
    expect(_ticked(tester), ['S1', 'S2', 'S3', 'S4', 'S5']);
  });

  testWidgets('fits a phone', (tester) async {
    tester.view.physicalSize = const Size(360, 700);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await _pumpDialog(tester, _FakeSeerr());

    expect(tester.takeException(), isNull);
    expect(find.text('8 episodes'), findsNWidgets(3));
    final name = tester.renderObject<RenderParagraph>(find.text('Season 2'));
    expect(name.didExceedMaxLines, isFalse);
    expect(name.size.width, greaterThanOrEqualTo(name.getMaxIntrinsicWidth(99)));
  });

  testWidgets('a remote walks every season, then the buttons', (tester) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    addTearDown(
      () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
    );
    await _pumpDialog(tester, _FakeSeerr(), count: 20);
    bool focused(Finder text) =>
        Focus.of(tester.element(text)) == primaryFocus;
    Future<void> press(LogicalKeyboardKey key) async {
      await tester.sendKeyEvent(key);
      await tester.pumpAndSettle();
    }

    // Where the sheet starts a remote.
    Focus.of(tester.element(find.text('All Seasons'))).requestFocus();
    await tester.pumpAndSettle();
    final list = find.byType(SingleChildScrollView);
    for (var season = 1; season <= 20; season++) {
      await press(LogicalKeyboardKey.arrowDown);
      final name = find.text('Season $season');
      expect(focused(name), isTrue, reason: 'down to $season');
      final row = tester.getRect(name);
      final box = tester.getRect(list);
      expect(row.top, greaterThanOrEqualTo(box.top), reason: '$season');
      expect(row.bottom, lessThanOrEqualTo(box.bottom), reason: '$season');
    }
    await press(LogicalKeyboardKey.arrowDown);
    expect(
      focused(find.text('Cancel')) || focused(find.text('Submit Request')),
      isTrue,
    );
    await press(LogicalKeyboardKey.arrowUp);
    expect(focused(find.text('Season 20')), isTrue);
  });

  testWidgets('a quota that comes in late leaves the focus on a button', (
    tester,
  ) async {
    final quota = Completer<SeerrQuota>();
    await _pumpDialog(tester, _FakeSeerr(quota: quota.future));
    final cancel = Focus.of(tester.element(find.text('Cancel')))
      ..requestFocus();
    await tester.pumpAndSettle();
    expect(primaryFocus, cancel);

    quota.complete(
      const SeerrQuota(tv: SeerrQuotaDetail(limit: 9, used: 0, remaining: 9)),
    );
    await tester.pumpAndSettle();
    expect(find.byType(SeerrQuotaRow), findsOneWidget);
    expect(primaryFocus, cancel);
    expect(Focus.of(tester.element(find.text('Cancel'))), cancel);
  });

  testWidgets('the quota stays in view under a long run', (tester) async {
    await _pumpDialog(
      tester,
      _FakeSeerr(
        quota: const SeerrQuota(
          tv: SeerrQuotaDetail(limit: 4, used: 0, remaining: 4),
        ),
      ),
      count: 20,
    );
    expect(find.byType(SeerrQuotaRow).hitTestable(), findsOneWidget);
  });

  testWidgets('unticking seasons brings a request back under the quota', (
    tester,
  ) async {
    final seerr = _FakeSeerr(
      quota: const SeerrQuota(
        tv: SeerrQuotaDetail(limit: 4, used: 0, remaining: 4),
      ),
    );
    await _pumpDialog(tester, seerr);

    await _tap(tester, 'Submit Request');
    expect(seerr.requested, isFalse);

    await _tap(tester, 'Season 5');
    await _tap(tester, 'Submit Request');
    expect(seerr.requestedSeasons, [1, 2, 3, 4]);
  });
}
