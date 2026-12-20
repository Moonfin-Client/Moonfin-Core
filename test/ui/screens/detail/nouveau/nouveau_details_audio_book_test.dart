import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/detail/nouveau/details/nouveau_details_section.dart';
import 'package:playback_core/playback_core.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockViewModel extends Mock implements ItemDetailViewModel {}

class _MockPlaybackManager extends Mock implements PlaybackManager {}

class _MockQueueService extends Mock implements QueueService {}

class _RecordingPlaybackApi extends Fake implements PlaybackApi {
  final List<String> requestedItemIds = [];

  @override
  Future<Map<String, dynamic>> getPlaybackInfo(
    String itemId, {
    Map<String, dynamic>? requestBody,
    String? userId,
    int? startTimeTicks,
    bool waitForMediaProbe = false,
  }) async {
    requestedItemIds.add(itemId);
    return <String, dynamic>{
      'PlaySessionId': 'ps-audio-book',
      'MediaSources': <Map<String, dynamic>>[
        <String, dynamic>{
          'Id': 'src-1',
          'Container': 'm4b',
          'SupportsDirectPlay': false,
          'SupportsDirectStream': false,
          'SupportsTranscoding': true,
          'TranscodingReasons': <String>['AudioCodecNotSupported'],
          'MediaStreams': <Map<String, dynamic>>[
            <String, dynamic>{
              'Type': 'Audio',
              'Codec': 'aac',
              'DisplayTitle': 'AAC Stereo',
              'Index': 0,
            },
          ],
        },
      ],
    };
  }
}

class _FakeClient extends Fake implements MediaServerClient {
  _FakeClient(this.playbackApi);

  @override
  final PlaybackApi playbackApi;
  @override
  String? get userId => 'u1';
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _RecordingPlaybackApi playbackApi;
  late _MockViewModel vm;

  setUp(() async {
    await GetIt.instance.reset();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));

    playbackApi = _RecordingPlaybackApi();
    GetIt.instance.registerSingleton<MediaServerClient>(
      _FakeClient(playbackApi),
    );
    GetIt.instance.registerSingleton<MediaServerClientFactory>(
      MediaServerClientFactory(
        deviceInfo: const DeviceInfo(
          id: 'device',
          name: 'Device',
          appName: 'Moonfin',
          appVersion: '1.0.0',
        ),
      ),
    );

    final playbackManager = _MockPlaybackManager();
    final queueService = _MockQueueService();
    when(() => playbackManager.queueService).thenReturn(queueService);
    when(() => playbackManager.backend).thenReturn(null);
    when(() => queueService.currentItem).thenReturn(null);
    GetIt.instance.registerSingleton<PlaybackManager>(playbackManager);

    vm = _MockViewModel();
    when(() => vm.seerr).thenReturn(null);
    when(() => vm.selectedAudioIndex).thenReturn(null);
    when(() => vm.selectedSubtitleIndex).thenReturn(null);
    when(() => vm.episodes).thenReturn(const []);
    when(() => vm.seasons).thenReturn(const []);
  });

  tearDown(() => GetIt.instance.reset());

  Future<void> pumpSection(
    WidgetTester tester,
    AggregatedItem item, {
    Map<String, dynamic>? selectedMediaSource,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: SingleChildScrollView(
            child: NouveauDetailsSection(
              item: item,
              viewModel: vm,
              selectedMediaSource: selectedMediaSource,
              contentInsets: EdgeInsets.zero,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets(
    'requests PlaybackInfo and renders media details for audio Book items',
    (tester) async {
      const source = <String, dynamic>{
        'Id': 'src-1',
        'Container': 'm4b',
        'Path': '/audiobooks/dune.m4b',
        'MediaStreams': <Map<String, dynamic>>[
          <String, dynamic>{
            'Type': 'Audio',
            'Codec': 'aac',
            'DisplayTitle': 'AAC Stereo',
            'Index': 0,
          },
        ],
      };
      const audioBook = AggregatedItem(
        id: 'book-audio-1',
        serverId: '',
        rawData: <String, dynamic>{
          'Id': 'book-audio-1',
          'Name': 'Dune',
          'Type': 'Book',
          'MediaType': 'Audio',
          'MediaSources': <Map<String, dynamic>>[source],
        },
      );

      await pumpSection(tester, audioBook, selectedMediaSource: source);

      expect(playbackApi.requestedItemIds, ['book-audio-1']);
      expect(find.textContaining('AAC Stereo'), findsOneWidget);
      expect(find.text('Audio codec is not supported.'), findsOneWidget);
    },
  );

  testWidgets('skips PlaybackInfo for readable Book items', (tester) async {
    const source = <String, dynamic>{
      'Id': 'src-book-1',
      'Container': 'epub',
      'Path': '/books/dune.epub',
      'MediaStreams': <Map<String, dynamic>>[
        <String, dynamic>{
          'Type': 'Audio',
          'Codec': 'aac',
          'DisplayTitle': 'AAC Stereo',
          'Index': 0,
        },
      ],
    };
    const readableBook = AggregatedItem(
      id: 'book-epub-1',
      serverId: '',
      rawData: <String, dynamic>{
        'Id': 'book-epub-1',
        'Name': 'Dune',
        'Type': 'Book',
        'Path': '/books/dune.epub',
        'MediaSources': <Map<String, dynamic>>[source],
      },
    );

    await pumpSection(tester, readableBook, selectedMediaSource: source);

    expect(playbackApi.requestedItemIds, isEmpty);
  });
}
