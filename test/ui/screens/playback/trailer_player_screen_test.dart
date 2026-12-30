import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/services/log_service.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/services/youtube_stream_resolver.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/playback/trailer_player_screen.dart';
import 'package:moonfin/ui/screensaver/screensaver_controller.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';
// ignore: depend_on_referenced_packages
import 'package:webview_flutter_platform_interface/webview_flutter_platform_interface.dart';

const _previewPlayer = MethodChannel('moonfin/appletv_preview');
const _previewEvents = MethodChannel('moonfin/appletv_preview_events');

class _FakeClientFactory extends Fake implements MediaServerClientFactory {}

/// Makes no web view, so the embedded player gives up at once.
class _NoWebView extends WebViewPlatform {}

class _RegionBlocked implements HttpClientAdapter {
  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async => ResponseBody.fromString(
    '{"playabilityStatus":{"status":"UNPLAYABLE","reason":"Video not available"}}',
    200,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
    },
  );

  @override
  void close({bool force = false}) {}
}

void main() {
  late LogService logs;
  late List<String> opened;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    final prefs = UserPreferences(store);
    await prefs.set(UserPreferences.diagnosticLoggingEnabled, true);
    logs = LogService(
      prefs,
      _FakeClientFactory(),
      const DeviceInfo(
        id: 'dev-1',
        name: 'Test Device',
        appName: 'Moonfin',
        appVersion: '0.0.0',
      ),
    );
    final manager = PlaybackManager();
    GetIt.instance
      ..registerSingleton<UserPreferences>(prefs)
      ..registerSingleton<LogService>(logs)
      ..registerSingleton<PlaybackManager>(manager)
      ..registerSingleton<ScreensaverController>(
        ScreensaverController(prefs, manager),
      );
    WebViewPlatform.instance = _NoWebView();
    YouTubeStreamResolver.setDioForTesting(
      Dio()..httpClientAdapter = _RegionBlocked(),
    );
    opened = [];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      ..setMockMethodCallHandler(_previewEvents, (_) async => null)
      ..setMockMethodCallHandler(_previewPlayer, (call) async {
        if (call.method != 'open') return null;
        opened.add((call.arguments as Map)['url'] as String);
        return {'textureId': 1};
      });
  });

  tearDown(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      ..setMockMethodCallHandler(_previewEvents, null)
      ..setMockMethodCallHandler(_previewPlayer, null);
    YouTubeStreamResolver.setDioForTesting(Dio());
    await GetIt.instance.reset();
  });

  Future<void> pumpTrailer(WidgetTester tester, Widget screen) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: screen,
      ),
    );
    await tester.pumpAndSettle();
  }

  for (final (address, screen) in const [
    ('video id', TrailerPlayerScreen(videoId: 'uDcQbk78CSw')),
    (
      'YouTube link',
      TrailerPlayerScreen(trailerUrl: 'https://youtu.be/uDcQbk78CSw'),
    ),
  ]) {
    testWidgets("a $address YouTube won't play shows an error and logs why", (
      tester,
    ) async {
      await pumpTrailer(tester, screen);

      expect(find.text('Unable to load trailer stream.'), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsNothing);
      expect(opened, isEmpty);
      expect(
        logs.entries
            .map((entry) => entry.message)
            .where((message) => message.contains('uDcQbk78CSw')),
        [
          'YouTube gave no stream for trailer uDcQbk78CSw: '
              'VISIONOS UNPLAYABLE Video not available, '
              'ANDROID UNPLAYABLE Video not available',
        ],
      );
    }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));
  }

  testWidgets('a trailer from elsewhere still opens as it is', (tester) async {
    await pumpTrailer(
      tester,
      const TrailerPlayerScreen(trailerUrl: 'https://example.com/trailer.mp4'),
    );

    expect(opened, ['https://example.com/trailer.mp4']);
    expect(find.text('Unable to load trailer stream.'), findsNothing);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));
}
