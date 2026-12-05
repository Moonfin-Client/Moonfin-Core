import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/data/services/plugin_sync_service.dart';
import 'package:moonfin/preference/home_rows.dart';
import 'package:moonfin/preference/home_section_config.dart';
import 'package:moonfin/preference/preference_constants.dart';
import 'package:moonfin/preference/seerr_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:server_core/server_core.dart' hide ImageType;
import 'package:shared_preferences/shared_preferences.dart';

class _MockClient extends Mock implements MediaServerClient {}

class _MockSessionRepository extends Mock implements SessionRepository {}

/// Serves the resolved profile a test sets and keeps the last one pushed.
class _Adapter implements HttpClientAdapter {
  Map<String, dynamic> resolvedProfile = {};
  Map<String, dynamic>? pushedProfile;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final path = options.uri.path;
    Object? body;
    if (path.endsWith('/Moonfin/Ping')) {
      body = {'installed': true, 'settingsSyncEnabled': true};
    } else if (path.contains('/Moonfin/Settings/Resolved/')) {
      body = resolvedProfile;
    } else if (path.contains('/Moonfin/Settings/Profile/')) {
      if (options.method == 'POST') {
        pushedProfile = Map<String, dynamic>.from(
          (options.data as Map)['profile'] as Map,
        );
      }
      body = {};
    }
    if (body == null) return ResponseBody.fromString('', 404);
    return ResponseBody.fromString(
      jsonEncode(body),
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

HomeSectionConfig _row(HomeSectionType type) => HomeSectionConfig(type: type);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _Adapter adapter;
  late UserPreferences prefs;
  late PluginSyncService service;
  late _MockClient client;

  Future<void> start(Map<String, Object> saved) async {
    SharedPreferences.setMockInitialValues({
      'pref_last_server_id': 'srv1',
      'pref_last_user_id': 'user1',
      ...saved,
    });
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);

    final session = _MockSessionRepository();
    when(() => session.activeUserId).thenReturn('user1');
    GetIt.instance.registerSingleton<SeerrPreferences>(
      SeerrPreferences(store, session),
    );

    client = _MockClient();
    when(() => client.baseUrl).thenReturn('http://plugin.test');
    when(() => client.accessToken).thenReturn('token');
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    when(() => client.deviceInfo).thenReturn(
      const DeviceInfo(
        id: 'dev1',
        name: 'test',
        appName: 'moonfin',
        appVersion: '0.0.0',
      ),
    );

    adapter = _Adapter();
    final dio = Dio()..httpClientAdapter = adapter;
    service = PluginSyncService(prefs, store, dio: dio);
    await prefs.set(UserPreferences.pluginSyncEnabled, true);
    expect(await service.refreshAvailability(client), isTrue);
    GetIt.instance.registerSingleton<MediaServerClient>(client);
  }

  tearDown(() async {
    await GetIt.instance.reset();
  });

  Future<void> pull(Map<String, dynamic> profile) async {
    adapter.resolvedProfile = profile;
    await service.handleServerEvent(client, {'type': 'settingsUpdated'});
  }

  const carouselWithClassicResume = HomeRowsSettings(
    allType: HomeRowKind.carousel,
    allDetails: true,
    rows: {
      'builtin:resume': HomeRowEntry(
        type: HomeRowKind.classic,
        details: false,
        imageType: ImageType.thumb,
      ),
    },
  );

  group('pulling', () {
    test(
      'a profile from before homeRowTypes is worked out from its old fields',
      () async {
        await start({});
        await pull({
          'homeRowsStyle': 'v1',
          'homeRowInfoOverlay': false,
          'modernCardsOnMyMediaRow': true,
          'homeRowImageTypes': 'nextup:thumb,latestmedia:banner',
        });

        final rows = prefs.homeRowsSettings;
        expect(rows.allType, HomeRowKind.classic);
        expect(rows.allDetails, isFalse);
        expect(rows.followsAll(_row(HomeSectionType.nextUp)), isTrue);
        expect(rows.imageTypeFor(_row(HomeSectionType.nextUp)), ImageType.thumb);
        expect(
          rows.imageTypeFor(_row(HomeSectionType.latestMedia)),
          ImageType.banner,
        );
        expect(rows.imageTypeFor(_row(HomeSectionType.resume)), ImageType.poster);
      },
    );

    test('an old Modern profile with Modern cards off on My Media keeps its '
        'still thumbnails', () async {
      await start({});
      await pull({'homeRowsStyle': 'v2', 'modernCardsOnMyMediaRow': false});

      final rows = prefs.homeRowsSettings;
      expect(rows.allType, HomeRowKind.modern);
      for (final section in homeRowsMyMediaSections) {
        expect(rows.kindFor(_row(section)), HomeRowKind.classic);
      }
    });

    test('homeRowTypes wins when the old fields still match it', () async {
      await start({});
      await pull({
        'homeRowTypes': carouselWithClassicResume.encode(),
        'homeRowsStyle': 'carousel',
        'homeRowInfoOverlay': true,
        'modernCardsOnMyMediaRow': true,
      });

      expect(prefs.homeRowsSettings, carouselWithClassicResume);
    });

    test("an older app's style change goes on All rows and keeps the rows' "
        'own types', () async {
      await start({});
      await pull({
        'homeRowTypes': carouselWithClassicResume.encode(),
        'homeRowsStyle': 'v1',
        'homeRowInfoOverlay': true,
        'modernCardsOnMyMediaRow': true,
      });

      final rows = prefs.homeRowsSettings;
      expect(rows.allType, HomeRowKind.classic);
      expect(rows.allDetails, isTrue);
      expect(
        rows.entryFor(_row(HomeSectionType.resume)),
        carouselWithClassicResume.entryFor(_row(HomeSectionType.resume)),
      );
    });

    test(
      "a server that doesn't keep homeRowTypes can't undo a row's own type",
      () async {
        await start({});
        await prefs.setHomeRows(carouselWithClassicResume);
        // What a plugin without the field hands back: our own old fields.
        await service.pushSettings(client, force: true);
        final echoed = Map<String, dynamic>.from(adapter.pushedProfile!)
          ..remove('homeRowTypes');

        await pull(echoed);

        expect(prefs.homeRowsSettings, carouselWithClassicResume);
      },
    );

    test('a profile with nothing about Home rows leaves the style unset, '
        'so the setup wizard still asks', () async {
      await start({});
      await pull({'showClock': true});

      expect(prefs.containsPreference(UserPreferences.homeRowsStyle), isFalse);
    });

    test(
      'a homeRowTypes this app can\'t read keeps the rows\' own choices',
      () async {
        await start({});
        await prefs.setHomeRows(carouselWithClassicResume);

        for (final unreadable in ['', '{"all":{"type":"spotlight"}}']) {
          await pull({'homeRowTypes': unreadable});
          expect(prefs.homeRowsSettings, carouselWithClassicResume);
        }
      },
    );

    test('a row that no longer has an image type drops its old one, so '
        'pushes stop sending it', () async {
      await start({
        'homeRowImageType_resume_srv1_user1': ImageType.banner.name,
      });
      final resumeImageType = UserPreferences.homeRowImageType(
        HomeSectionType.resume,
      );
      expect(prefs.containsPreference(resumeImageType), isTrue);
      await pull({
        'homeRowTypes': const HomeRowsSettings(
          allType: HomeRowKind.modern,
          allDetails: true,
        ).encode(),
      });

      expect(prefs.containsPreference(resumeImageType), isFalse);
    });

    test('the old fields follow what was pulled', () async {
      await start({});
      await pull({'homeRowTypes': carouselWithClassicResume.encode()});

      expect(prefs.get(UserPreferences.homeRowsStyle), HomeRowsStyle.carousel);
      expect(
        prefs.get(UserPreferences.homeRowImageType(HomeSectionType.resume)),
        ImageType.thumb,
      );
    });
  });

  group('pushing', () {
    test('a row back on its default doesn\'t show an image type saved '
        'before accounts had their own', () async {
      await start({
        'homeRowImageType_resume': ImageType.thumb.name,
        'homeRowImageType_resume_srv1_user1': ImageType.banner.name,
      });
      await prefs.setHomeRows(
        const HomeRowsSettings(allType: HomeRowKind.classic, allDetails: true),
      );

      expect(
        prefs.get(UserPreferences.homeRowImageType(HomeSectionType.resume)),
        homeRowsDefaultImageType(HomeSectionType.resume),
      );
    });

    test('a row with an image type of its own turns the universal one off '
        'for older apps', () async {
      await start({
        'homeRowsUniversalOverride': true,
        'homeRowsUniversalImageType': ImageType.banner.name,
      });
      await prefs.setHomeRows(
        const HomeRowsSettings(
          allType: HomeRowKind.classic,
          allDetails: true,
          allImageType: ImageType.banner,
        ).withRow(
          _row(HomeSectionType.resume),
          const HomeRowEntry(
            type: HomeRowKind.classic,
            imageType: ImageType.poster,
          ),
        ),
      );

      expect(prefs.get(UserPreferences.homeRowsUniversalOverride), isFalse);
      expect(
        prefs.get(UserPreferences.homeRowImageType(HomeSectionType.resume)),
        ImageType.poster,
      );
      expect(
        prefs.get(UserPreferences.homeRowImageType(HomeSectionType.nextUp)),
        ImageType.banner,
      );
    });

    test('sends homeRowTypes and the old fields worked out from it', () async {
      await start({});
      await prefs.setHomeRows(
        const HomeRowsSettings(
          allType: HomeRowKind.classic,
          allDetails: true,
          rows: {
            'builtin:nextup': HomeRowEntry(imageType: ImageType.banner),
            'builtin:resume': HomeRowEntry(
              type: HomeRowKind.carousel,
              details: true,
            ),
          },
        ),
      );

      await service.pushSettings(client, force: true);
      final pushed = adapter.pushedProfile!;

      expect(
        HomeRowsSettings.decode(pushed['homeRowTypes'] as String),
        prefs.homeRowsSettings,
      );
      expect(pushed['homeRowsStyle'], 'v1');
      expect(pushed['homeRowInfoOverlay'], isTrue);
      expect(pushed['modernCardsOnMyMediaRow'], isFalse);
      expect(pushed['homeRowImageTypes'], contains('nextup:banner'));
    });

    test(
      'Carousel without details goes out as Modern for older apps',
      () async {
        await start({});
        await prefs.setHomeRows(
          const HomeRowsSettings(
            allType: HomeRowKind.carousel,
            allDetails: false,
          ),
        );

        await service.pushSettings(client, force: true);

        expect(adapter.pushedProfile!['homeRowsStyle'], 'v2');
      },
    );

    test('an account not moved over yet sends only the old fields', () async {
      await start({});
      await prefs.removePreference(UserPreferences.homeRows);

      await service.pushSettings(client, force: true);

      expect(adapter.pushedProfile!.containsKey('homeRowTypes'), isFalse);
      expect(adapter.pushedProfile!['homeRowsStyle'], isNotNull);
    });
  });

  group('older writers', () {
    test(
      'a theme or the setup wizard setting the old style changes All rows',
      () async {
        await start({});
        await prefs.setHomeRows(carouselWithClassicResume);

        await prefs.set(UserPreferences.homeRowsStyle, HomeRowsStyle.v2);

        final rows = prefs.homeRowsSettings;
        expect(rows.allType, HomeRowKind.modern);
        expect(
          rows.entryFor(_row(HomeSectionType.resume)),
          carouselWithClassicResume.entryFor(_row(HomeSectionType.resume)),
        );
      },
    );

    test("setting the style it already works out to changes nothing", () async {
      await start({});
      const carouselNoDetails = HomeRowsSettings(
        allType: HomeRowKind.carousel,
        allDetails: false,
      );
      await prefs.setHomeRows(carouselNoDetails);

      await prefs.set(UserPreferences.homeRowsStyle, HomeRowsStyle.v2);

      expect(prefs.homeRowsSettings, carouselNoDetails);
    });

    test('a theme layout restore brings back every row', () async {
      await start({});
      await prefs.setHomeRows(carouselWithClassicResume);

      await service.applyThemeLayout({'homeRowsStyle': 'v1'});
      expect(prefs.homeRowsSettings.allType, HomeRowKind.classic);

      await service.restoreThemeLayout();
      expect(prefs.homeRowsSettings, carouselWithClassicResume);
    });
  });
}
