import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/services/cast/cast_service.dart';
import 'package:moonfin/data/services/cast/cast_target.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/ui/navigation/app_router.dart';
import 'package:moonfin/ui/widgets/cast_mini_player.dart';
import 'package:server_core/server_core.dart';

class _CastService extends Mock implements CastService {}

class _Factory extends Mock implements MediaServerClientFactory {}

class _Client extends Mock implements MediaServerClient {}

void main() {
  late ValueNotifier<CastTargetKind?> kind;

  setUp(() async {
    await GetIt.instance.reset();
    kind = ValueNotifier(CastTargetKind.jellyfinSession);
    final cast = _CastService();
    when(() => cast.activeKindNotifier).thenReturn(kind);
    when(() => cast.castItemNotifier).thenReturn(
      ValueNotifier(
        AggregatedItem(
          id: 'm1',
          serverId: 'server',
          rawData: const {
            'Id': 'm1',
            'Name': 'Movie',
            'Type': 'Movie',
            'RunTimeTicks': 72000000000,
            'MediaStreams': [
              {'Type': 'Audio', 'Index': 1, 'DisplayTitle': 'French'},
              {'Type': 'Audio', 'Index': 2, 'DisplayTitle': 'English'},
            ],
          },
        ),
      ),
    );
    when(() => cast.activeTargetNotifier).thenReturn(
      ValueNotifier(
        const CastTarget(
          id: 'session',
          kind: CastTargetKind.jellyfinSession,
          title: 'TV',
          subtitle: '',
        ),
      ),
    );
    when(() => cast.remoteErrorNotifier).thenReturn(ValueNotifier(null));
    when(() => cast.remoteStateNotifier).thenReturn(ValueNotifier('playing'));
    when(() => cast.remotePositionNotifier).thenReturn(ValueNotifier(0));
    when(() => cast.remoteVolumeNotifier).thenReturn(ValueNotifier(null));
    final factory = _Factory();
    when(() => factory.getClientIfExists(any())).thenReturn(_Client());
    GetIt.instance
      ..registerSingleton<CastService>(cast)
      ..registerSingleton<MediaServerClientFactory>(factory);
  });

  tearDown(() => GetIt.instance.reset());

  /// The mini player beside the router's navigator, the way the app places it,
  /// on a screen tall enough for the controls sheet.
  Future<void> pumpMiniPlayer(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        navigatorKey: appRouter.routerDelegate.navigatorKey,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => Overlay(
          initialEntries: [
            OverlayEntry(
              builder: (_) => Column(
                children: [Expanded(child: child!), const CastMiniPlayer()],
              ),
            ),
          ],
        ),
        home: const Scaffold(),
      ),
    );
  }

  final trackSheet = find.byType(DraggableScrollableSheet);
  final controlsSheet = find.textContaining('Controls');

  testWidgets('its sheets open on the navigator and never stack', (
    tester,
  ) async {
    await pumpMiniPlayer(tester);

    await tester.tap(find.byIcon(Icons.audiotrack_outlined));
    await tester.pumpAndSettle();
    expect(trackSheet, findsOneWidget);

    await tester.tap(find.text('Movie'));
    await tester.pumpAndSettle();
    expect(controlsSheet, findsNothing);

    Navigator.of(tester.element(trackSheet)).pop();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Movie'));
    await tester.pumpAndSettle();
    expect(controlsSheet, findsOneWidget);

    await tester.tap(find.byIcon(Icons.audiotrack_outlined));
    await tester.pumpAndSettle();
    expect(trackSheet, findsNothing);

    // The guard is shared by the whole file, so the next test needs it clear.
    Navigator.of(tester.element(controlsSheet)).pop();
    await tester.pumpAndSettle();
  });

  testWidgets('the track sheet closes when its cast ends', (tester) async {
    await pumpMiniPlayer(tester);

    await tester.tap(find.byIcon(Icons.audiotrack_outlined));
    await tester.pumpAndSettle();
    expect(trackSheet, findsOneWidget);

    kind.value = null;
    await tester.pumpAndSettle();
    expect(trackSheet, findsNothing);
  });
}
