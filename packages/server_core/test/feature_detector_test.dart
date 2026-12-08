import 'package:server_core/server_core.dart';
import 'package:test/test.dart';

FeatureDetector _detector(ServerType type, String version) =>
    FeatureDetector(serverType: type, serverVersion: version);

FeatureDetector _for(ServerType type) =>
    FeatureDetector(serverType: type, serverVersion: '');

void main() {
  group('supportsQuickConnectWebLink', () {
    test('is on from Jellyfin 10.9', () {
      expect(_detector(ServerType.jellyfin, '10.9.0').supportsQuickConnectWebLink, isTrue);
      expect(_detector(ServerType.jellyfin, '10.11.0').supportsQuickConnectWebLink, isTrue);
      expect(_detector(ServerType.jellyfin, '11.0.0').supportsQuickConnectWebLink, isTrue);
    });

    test('is off before 10.9, where the page has no prefill', () {
      expect(_detector(ServerType.jellyfin, '10.8.13').supportsQuickConnectWebLink, isFalse);
      expect(_detector(ServerType.jellyfin, '9.9.9').supportsQuickConnectWebLink, isFalse);
    });

    test('counts a version that does not parse as recent enough', () {
      expect(_detector(ServerType.jellyfin, '').supportsQuickConnectWebLink, isTrue);
      expect(_detector(ServerType.jellyfin, 'unknown').supportsQuickConnectWebLink, isTrue);
    });

    test('is off for Emby, which has no Quick Connect', () {
      expect(_detector(ServerType.emby, '4.8.0.0').supportsQuickConnectWebLink, isFalse);
    });
  });

  test('only Jellyfin 10.9 and later skip AV1 when it cannot encode it', () {
    expect(
      _detector(ServerType.jellyfin, '10.9.0').skipsDisabledAv1Encoding,
      isTrue,
    );
    expect(
      _detector(ServerType.jellyfin, '10.8.13').skipsDisabledAv1Encoding,
      isFalse,
    );
    expect(
      _detector(ServerType.emby, '4.9.5.0').skipsDisabledAv1Encoding,
      isFalse,
    );
    // Unlike the other checks, an unknown version counts as too old.
    expect(
      _detector(ServerType.jellyfin, '').skipsDisabledAv1Encoding,
      isFalse,
    );
    expect(
      _detector(ServerType.jellyfin, 'unknown').skipsDisabledAv1Encoding,
      isFalse,
    );
  });

  test('Jellyfin keeps its existing flags', () {
    final f = _for(ServerType.jellyfin);
    expect(f.supportsSyncPlay, isTrue);
    expect(f.supportsTrickplay, isTrue);
    expect(f.supportsLyrics, isTrue);
    expect(f.supportsMediaSegments, isTrue);
    expect(f.supportsSkipSegments, isTrue);
    expect(f.supportsQuickConnect, isTrue);
    expect(f.supportsClientLog, isTrue);
    expect(f.supportsBifTrickplay, isFalse);
    expect(f.supportsJellyseerr, isTrue);
  });

  test('Emby keeps its existing flags', () {
    final f = _for(ServerType.emby);
    expect(f.supportsSyncPlay, isFalse);
    expect(f.supportsTrickplay, isFalse);
    expect(f.supportsLyrics, isFalse);
    expect(f.supportsMediaSegments, isFalse);
    expect(f.supportsSkipSegments, isTrue);
    expect(f.supportsQuickConnect, isFalse);
    expect(f.supportsClientLog, isFalse);
    expect(f.supportsBifTrickplay, isTrue);
    expect(f.supportsJellyseerr, isTrue);
  });

  test('the new flags stay on for Jellyfin and Emby', () {
    for (final type in [ServerType.jellyfin, ServerType.emby]) {
      final f = _for(type);
      expect(f.supportsLiveTv, isTrue, reason: '$type');
      expect(f.supportsMusic, isTrue, reason: '$type');
      expect(f.supportsPlaylists, isTrue, reason: '$type');
      expect(f.supportsInstantMix, isTrue, reason: '$type');
      expect(f.supportsAdmin, isTrue, reason: '$type');
      expect(f.supportsMoonfinPlugin, isTrue, reason: '$type');
      expect(f.supportsFullMoonfinPlugin, isTrue, reason: '$type');
      expect(f.supportsRetroGames, isTrue, reason: '$type');
      expect(f.supportsRemoteControl, isTrue, reason: '$type');
      expect(f.supportsLatestItemsExcludes, isTrue, reason: '$type');
    }
  });

  test('Plex has its own markers, Moonbase for Plex and no admin panel', () {
    final f = _for(ServerType.plex);
    expect(f.supportsSkipSegments, isTrue);
    expect(f.supportsLiveTv, isTrue);
    expect(f.supportsMusic, isTrue);
    expect(f.supportsAdmin, isFalse);
    expect(f.supportsMoonfinPlugin, isTrue);
    expect(f.supportsFullMoonfinPlugin, isFalse);
    expect(f.supportsRetroGames, isTrue);
  });

  test('Silo has Moonbase for Silo, not the full plugin', () {
    expect(_for(ServerType.silo).supportsMoonfinPlugin, isTrue);
  });

  test('Silo never offers these', () {
    final f = _for(ServerType.silo);
    expect(f.supportsLiveTv, isFalse);
    expect(f.supportsMusic, isFalse);
    expect(f.supportsLyrics, isFalse);
    expect(f.supportsPlaylists, isFalse);
    expect(f.supportsInstantMix, isFalse);
    expect(f.supportsAdmin, isFalse);
    expect(f.supportsFullMoonfinPlugin, isFalse);
    expect(f.supportsRetroGames, isFalse);
    expect(f.supportsRemoteControl, isFalse);
    expect(f.supportsSyncPlay, isFalse);
    expect(f.supportsBifTrickplay, isFalse);
    expect(f.supportsLatestItemsExcludes, isFalse);
  });

  test('Silo features left out stay off', () {
    expect(_for(ServerType.silo).supportsClientLog, isFalse);
  });

  test('Silo features Moonfin supports', () {
    final f = _for(ServerType.silo);
    expect(f.supportsQuickConnect, isTrue);
    expect(f.supportsMediaSegments, isTrue);
    expect(f.supportsSkipSegments, isTrue);
    expect(f.supportsTrickplay, isTrue);
  });

  test('Silo offers the request screens through its own requests', () {
    expect(_for(ServerType.silo).supportsJellyseerr, isTrue);
  });

  // Each flag answers what the server-type check it replaced did, in the
  // order Jellyfin, Emby, Plex, Silo.
  group('flags that replaced server-type checks', () {
    const types = [
      ServerType.jellyfin,
      ServerType.emby,
      ServerType.plex,
      ServerType.silo,
    ];
    final cases = <String, (bool Function(FeatureDetector), List<bool>)>{
      'supportsPersonalRatings': (
        (f) => f.supportsPersonalRatings,
        [true, true, false, true],
      ),
      'supportsFractionalRatings': (
        (f) => f.supportsFractionalRatings,
        [true, true, false, false],
      ),
      'supportsPersonFavorites': (
        (f) => f.supportsPersonFavorites,
        [true, true, false, false],
      ),
      'supportsRemoteTrailers': (
        (f) => f.supportsRemoteTrailers,
        [true, true, false, true],
      ),
      'supportsTranscodedDownloads': (
        (f) => f.supportsTranscodedDownloads,
        [true, true, false, true],
      ),
      'supportsUhdFilter': (
        (f) => f.supportsUhdFilter,
        [true, false, true, true],
      ),
      'supportsExtraLibraryFilters': (
        (f) => f.supportsExtraLibraryFilters,
        [true, true, false, true],
      ),
      'supportsUnreleasedSeriesFilter': (
        (f) => f.supportsUnreleasedSeriesFilter,
        [true, false, false, false],
      ),
      'supportsGuideCategoryFilters': (
        (f) => f.supportsGuideCategoryFilters,
        [true, true, false, true],
      ),
      'collectionsNeedPermission': (
        (f) => f.collectionsNeedPermission,
        [true, false, false, false],
      ),
      'supportsAchievements': (
        (f) => f.supportsAchievements,
        [true, false, false, false],
      ),
      'supportsPluginSettingsStream': (
        (f) => f.supportsPluginSettingsStream,
        [true, false, true, false],
      ),
      'supportsPushNotifications': (
        (f) => f.supportsPushNotifications,
        [true, true, true, false],
      ),
      'supportsMoonbaseInstall': (
        (f) => f.supportsMoonbaseInstall,
        [true, false, false, false],
      ),
      'supportsHevcEncodingSetting': (
        (f) => f.supportsHevcEncodingSetting,
        [true, false, false, false],
      ),
      'supportsBandwidthTest': (
        (f) => f.supportsBandwidthTest,
        [true, true, true, false],
      ),
      'supportsBookProgressReports': (
        (f) => f.supportsBookProgressReports,
        [true, false, false, false],
      ),
      'supportsArtworkUpload': (
        (f) => f.supportsArtworkUpload,
        [true, true, true, false],
      ),
      'supportsArtworkDelete': (
        (f) => f.supportsArtworkDelete,
        [true, true, false, false],
      ),
    };
    for (final MapEntry(key: name, value: (flag, expected)) in cases.entries) {
      test(name, () {
        expect([for (final type in types) flag(_for(type))], expected);
      });
    }
  });

  group('per-item-type rating and favorite support', () {
    test('Silo rates only movies and shows', () {
      final silo = _for(ServerType.silo);
      expect(silo.supportsPersonalRatingFor('Movie'), isTrue);
      expect(silo.supportsPersonalRatingFor('Series'), isTrue);
      expect(silo.supportsPersonalRatingFor('Season'), isFalse);
      expect(silo.supportsPersonalRatingFor('Episode'), isFalse);
      expect(silo.supportsPersonalRatingFor('BoxSet'), isFalse);
      expect(silo.supportsPersonalRatingFor(null), isFalse);
    });

    test('Silo favorites movies, shows, and episodes, not seasons, people, or collections', () {
      final silo = _for(ServerType.silo);
      expect(silo.supportsFavoriteFor('Movie'), isTrue);
      expect(silo.supportsFavoriteFor('Series'), isTrue);
      expect(silo.supportsFavoriteFor('Episode'), isTrue);
      expect(silo.supportsFavoriteFor('Season'), isFalse);
      expect(silo.supportsFavoriteFor('Person'), isFalse);
      expect(silo.supportsFavoriteFor('BoxSet'), isFalse);
    });

    test('Jellyfin and Emby rate and favorite all media types including seasons and collections', () {
      for (final type in [ServerType.jellyfin, ServerType.emby]) {
        final f = _for(type);
        for (final kind in ['Movie', 'Series', 'Season', 'Episode', 'BoxSet']) {
          expect(f.supportsPersonalRatingFor(kind), isTrue, reason: '$type $kind');
          expect(f.supportsFavoriteFor(kind), isTrue, reason: '$type $kind');
        }
        expect(f.supportsFavoriteFor('Person'), isTrue, reason: '$type Person');
      }
    });

    test('Plex never supports personal ratings and skips person favorites', () {
      final plex = _for(ServerType.plex);
      expect(plex.supportsPersonalRatingFor('Movie'), isFalse);
      expect(plex.supportsPersonalRatingFor('Series'), isFalse);
      expect(plex.supportsFavoriteFor('Movie'), isTrue);
      expect(plex.supportsFavoriteFor('Season'), isTrue);
      expect(plex.supportsFavoriteFor('Person'), isFalse);
    });
  });
}
