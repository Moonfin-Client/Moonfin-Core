import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/playback/smart_xray_controller.dart';
import 'package:moonfin/ui/widgets/playback/smart_xray_panel.dart';
import 'package:server_core/server_core.dart';

class _PanelApi implements SmartXRayApi {
  _PanelApi(this.onScene);

  Future<SmartXRayResult> Function(int positionMs, String? language) onScene;
  int calls = 0;

  @override
  Future<SmartXRayResult> getScene({
    required String itemId,
    required int positionMs,
    String? language,
  }) {
    calls++;
    return onScene(positionMs, language);
  }

  @override
  Future<Uint8List> getCharacterImage({
    required String itemId,
    required String key,
  }) => Future.error(StateError('not used'));

  @override
  Future<Uint8List> getPersonImage({
    required String personId,
    int? maxHeight,
  }) => Future.error(StateError('not used'));
}

const _mira = SmartXRayEntry(
  key: 'mira',
  name: 'Mira',
  role: 'Navigatorin',
  actorId: 'mira-actor',
  characterId: 'mira',
  assignmentCertainty: SmartXRayAssignmentCertainty.confirmed,
);

SmartXRayResult _richScene({bool tmdb = false}) => SmartXRayResult(
  itemId: 'item-1',
  inScene: true,
  startMs: 2000,
  endMs: 9000,
  language: 'de',
  edition: 'Synthetische Testfassung',
  estimated: true,
  tmdb: tmdb,
  entries: const [
    SmartXRayEntry(
      key: 'night-moth-estimate',
      name: 'Demo Darsteller A',
      role: 'Nachtfalter',
      characterId: 'night-moth',
      characterName: 'Nachtfalter',
      characterAliases: ['Nachtfalter / Elias Vance', 'Der Nachtfalter'],
      actorId: 'demo-mask-a',
      masked: true,
      twinGroup: 'demo-twins',
      assignmentCertainty: SmartXRayAssignmentCertainty.estimated,
      source: 'Demo-Zeitachse',
      confidence: 1.0,
      originalVoices: [
        SmartXRayVoice(
          name: 'Demo Originalstimme EN',
          language: 'en',
          original: true,
        ),
        SmartXRayVoice(
          name: 'Demo Originalstimme JP',
          language: 'ja',
          original: true,
        ),
      ],
      dubVoices: [
        SmartXRayVoice(name: 'Demo Synchronstimme DE A', language: 'deu'),
        SmartXRayVoice(name: 'Demo Synchronstimme DE B', language: 'de'),
        SmartXRayVoice(name: 'Demo Synchronstimme EN', language: 'eng'),
      ],
    ),
    SmartXRayEntry(
      key: 'night-moth-confirmed',
      name: 'Demo Darsteller B',
      role: 'Nachtfalter',
      characterId: 'night-moth',
      characterName: 'Nachtfalter',
      actorId: 'demo-mask-b',
      assignmentCertainty: SmartXRayAssignmentCertainty.confirmed,
    ),
    SmartXRayEntry(
      key: 'vega',
      name: 'Demo Darstellerin C',
      role: 'Vega',
      characterId: 'vega',
      actorId: 'demo-multi-c',
      assignmentCertainty: SmartXRayAssignmentCertainty.confirmed,
    ),
    SmartXRayEntry(
      key: 'narrator',
      name: 'Demo Darstellerin C',
      role: 'Erzählerin',
      characterId: 'narrator',
      actorId: 'demo-multi-c',
      assignmentCertainty: SmartXRayAssignmentCertainty.confirmed,
    ),
  ],
);

void main() {
  Future<void> pumpPanel(
    WidgetTester tester,
    SmartXRayController controller,
  ) async {
    tester.view.physicalSize = const Size(900, 1800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData.dark(),
        home: Scaffold(
          backgroundColor: Colors.black,
          body: Center(
            child: SizedBox(
              width: 460,
              height: 1500,
              child: SmartXRayPanel(controller: controller),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
  }

  testWidgets('shows the scene, badges, voices and source', (tester) async {
    final api = _PanelApi((_, _) async => _richScene());
    final controller = SmartXRayController();
    addTearDown(controller.dispose);
    await controller.update(
      api: api,
      info: const SmartXRayPlaybackInfo(itemId: 'item-1', positionMs: 5000),
      open: true,
    );
    await pumpPanel(tester, controller);

    expect(find.text('In this scene'), findsOneWidget);
    expect(find.textContaining('0:02 – 0:09'), findsOneWidget);
    expect(find.textContaining('Audio DE'), findsOneWidget);
    expect(
      find.textContaining('Version: Synthetische Testfassung'),
      findsOneWidget,
    );
    expect(find.text('Scene estimated'), findsOneWidget);
    expect(find.text('Demo Darsteller A'), findsOneWidget);
    expect(find.text('Nachtfalter'), findsWidgets);
    expect(
      find.text('Alternate names: Nachtfalter / Elias Vance, Der Nachtfalter'),
      findsOneWidget,
    );
    expect(find.text('Masked'), findsOneWidget);
    expect(find.text('Twin role'), findsOneWidget);
    expect(find.text('Assignment estimated'), findsOneWidget);
    expect(find.text('Assignment confirmed'), findsWidgets);
    expect(find.text('Multiple actors'), findsWidgets);
    expect(find.text('Multiple roles'), findsWidgets);
    expect(find.textContaining('Demo Originalstimme EN'), findsOneWidget);
    expect(find.textContaining('Demo Originalstimme JP'), findsOneWidget);
    expect(find.textContaining('Demo Synchronstimme DE A'), findsOneWidget);
    expect(find.textContaining('Demo Synchronstimme DE B'), findsOneWidget);
    expect(find.textContaining('Demo Synchronstimme EN'), findsNothing);
    expect(
      find.textContaining('Source: Demo-Zeitachse · 100% match'),
      findsOneWidget,
    );
    expect(find.text('Original voice'), findsWidgets);
    expect(find.text('Dub voice'), findsWidgets);
    expect(find.text('Loading cast…'), findsNothing);
  });

  testWidgets('falls back to the general cast without claiming a scene', (
    tester,
  ) async {
    final api = _PanelApi(
      (_, _) async => const SmartXRayResult(
        itemId: 'item-1',
        inScene: false,
        startMs: 0,
        endMs: 60000,
        language: 'de',
        entries: [_mira],
      ),
    );
    final controller = SmartXRayController();
    addTearDown(controller.dispose);
    await controller.update(
      api: api,
      info: const SmartXRayPlaybackInfo(itemId: 'item-1', positionMs: 0),
      open: true,
    );
    await pumpPanel(tester, controller);

    expect(find.text('General cast'), findsOneWidget);
    expect(find.textContaining('No scene assignment'), findsOneWidget);
    expect(find.textContaining('Audio DE'), findsOneWidget);
    expect(find.text('In this scene'), findsNothing);
    expect(find.text('Scene estimated'), findsNothing);
    expect(find.text('Mira'), findsOneWidget);
    expect(find.text('Navigatorin'), findsOneWidget);
  });

  testWidgets('shows an empty cast cleanly', (tester) async {
    final api = _PanelApi(
      (_, _) async =>
          const SmartXRayResult(itemId: 'item-1', inScene: false, entries: []),
    );
    final controller = SmartXRayController();
    addTearDown(controller.dispose);
    await controller.update(
      api: api,
      info: const SmartXRayPlaybackInfo(itemId: 'item-1', positionMs: 0),
      open: true,
    );
    await pumpPanel(tester, controller);

    expect(find.text('General cast'), findsOneWidget);
    expect(find.text('No cast information available.'), findsOneWidget);
  });

  testWidgets('shows loading, then the unavailable message and retries', (
    tester,
  ) async {
    final pending = Completer<SmartXRayResult>();
    final api = _PanelApi((_, _) => pending.future);
    final controller = SmartXRayController();
    addTearDown(controller.dispose);
    final loading = controller.update(
      api: api,
      info: const SmartXRayPlaybackInfo(itemId: 'item-1', positionMs: 5000),
      open: true,
    );
    await pumpPanel(tester, controller);
    expect(find.text('Loading cast…'), findsOneWidget);

    pending.completeError(
      const SmartXRayException(SmartXRayErrorKind.notFound, statusCode: 404),
    );
    await loading;
    await tester.pump();
    expect(
      find.text('Smart X-Ray is not available for this title.'),
      findsOneWidget,
    );
    expect(find.text('Try Again'), findsOneWidget);

    api.onScene = (_, _) async => _richScene();
    await tester.tap(find.text('Try Again'));
    await tester.pump();
    await tester.pump();
    expect(api.calls, 2);
    expect(find.text('In this scene'), findsOneWidget);
  });

  testWidgets(
    'shows the required TMDB attribution only when the server used it',
    (tester) async {
      final api = _PanelApi((_, _) async => _richScene(tmdb: true));
      final controller = SmartXRayController();
      addTearDown(controller.dispose);
      await controller.update(
        api: api,
        info: const SmartXRayPlaybackInfo(itemId: 'item-1', positionMs: 5000),
        open: true,
      );
      await pumpPanel(tester, controller);

      expect(
        find.text(
          'This program uses TMDB and the TMDB APIs but is not endorsed, '
          'certified, or otherwise approved by TMDB.',
        ),
        findsOneWidget,
      );
      expect(
        find.textContaining('Cast and images partly from TMDB'),
        findsOneWidget,
      );
    },
  );
}
