import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/playback/external_player_service.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/navigation/destinations.dart';
import 'package:moonfin/ui/screens/playback/external_player_host_screen.dart';
import 'package:playback_core/playback_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _externalPlayer = MethodChannel('moonfin/external_player');

class _FakeResolver extends Fake implements MediaStreamResolver {
  Map<String, dynamic>? profile;

  @override
  Future<StreamResolutionResult> resolve(
    dynamic mediaItem, {
    Map<String, dynamic>? deviceProfile,
    int? maxStreamingBitrate,
    int? audioStreamIndex,
    int? subtitleStreamIndex,
    int? startTimeTicks,
    String? mediaSourceId,
    bool pinMediaSource = false,
    bool enableDirectPlay = true,
    bool enableDirectStream = true,
    bool enableTranscoding = true,
  }) async {
    profile = deviceProfile;
    return const StreamResolutionResult(
      streamUrl: 'http://provider/film.mkv',
      mediaSourceId: 'film',
      playMethod: StreamPlayMethod.directPlay,
    );
  }
}

class _FakePlayerService extends Fake implements PlayerService {
  @override
  dynamic noSuchMethod(Invocation invocation) => Future<void>.value();
}

void main() {
  testWidgets('the external player gets the file, and only a disc is refused '
      'on its behalf', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    final resolver = _FakeResolver();
    final manager = PlaybackManager()
      ..queueService.setQueue(const [
        AggregatedItem(
          id: 'film',
          serverId: 'server',
          rawData: {'Name': 'Film', 'Type': 'Movie'},
        ),
      ]);
    GetIt.instance
      ..registerSingleton<UserPreferences>(UserPreferences(store))
      ..registerSingleton<PlaybackManager>(manager)
      ..registerSingleton<ExternalPlayerService>(const ExternalPlayerService())
      ..registerSingleton<MediaStreamResolver>(resolver)
      ..registerSingleton<PlayerService>(_FakePlayerService());
    addTearDown(GetIt.instance.reset);

    final opened = <String>[];
    final messenger = tester.binding.defaultBinaryMessenger
      ..setMockMethodCallHandler(_externalPlayer, (call) async {
        opened.add((call.arguments as Map)['url'] as String);
        return {'completed': false};
      });
    addTearDown(
      () => messenger.setMockMethodCallHandler(_externalPlayer, null),
    );

    final router = GoRouter(
      initialLocation: Destinations.externalPlayer,
      routes: [
        GoRoute(
          path: Destinations.externalPlayer,
          builder: (_, _) => const ExternalPlayerHostScreen(),
        ),
        for (final path in [Destinations.home, Destinations.videoPlayer])
          GoRoute(path: path, builder: (_, _) => const SizedBox()),
      ],
    );
    addTearDown(router.dispose);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpWidget(
      MaterialApp.router(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    );
    await tester.pumpAndSettle();

    expect(opened, ['http://provider/film.mkv']);

    final directPlay = resolver.profile!['DirectPlayProfiles'] as List;
    // Silo needs the codecs by name.
    expect('${directPlay.first['VideoCodec']}'.split(','), contains('mpeg4'));

    final anyCodec = directPlay.last as Map;
    expect(anyCodec.keys, ['Type', 'Container']);
    final containers = '${anyCodec['Container']}'.split(',');
    expect(containers, containsAll(['mkv', 'avi', 'flv', 'strm']));
    // Emby's names for disc folders and ISOs, and Jellyfin's for an ISO.
    for (final disc in ['dvd', 'bluray', 'iso', 'mpeg']) {
      expect(containers, isNot(contains(disc)));
    }

    final limits = [
      for (final profile in resolver.profile!['CodecProfiles'] as List)
        if (profile['Type'] == 'Video')
          for (final condition in profile['Conditions'] as List)
            '${condition['Property']} ${condition['Condition']} '
                '${condition['Value']}',
    ];
    expect(limits, everyElement('VideoProfile NotEquals none'));
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));
}
