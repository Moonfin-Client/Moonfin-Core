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

  group('supportsItemCollections', () {
    test('is on from Jellyfin 12.0', () {
      expect(_detector(ServerType.jellyfin, '12.0.0').supportsItemCollections, isTrue);
      expect(_detector(ServerType.jellyfin, '12.4.0').supportsItemCollections, isTrue);
    });

    test('is off before 12.0', () {
      expect(_detector(ServerType.jellyfin, '10.11.11').supportsItemCollections, isFalse);
    });

    test('is off for Emby', () {
      expect(_detector(ServerType.emby, '4.10.2.0').supportsItemCollections, isFalse);
    });
  });

  test('only Jellyfin 12 and later keep progress per version', () {
    bool keeps(ServerType type, String version) =>
        _detector(type, version).keepsProgressPerVersion;

    for (final version in ['12.0.0', '12.4.0', '13.0.0']) {
      expect(keeps(ServerType.jellyfin, version), isTrue, reason: version);
    }
    for (final version in ['10.11.11', 'unknown', '']) {
      expect(keeps(ServerType.jellyfin, version), isFalse, reason: version);
    }
    for (final type in [ServerType.emby, ServerType.plex, ServerType.silo]) {
      expect(keeps(type, '12.4.0'), isFalse, reason: '$type');
    }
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
      'removesCollectionItemsTogether': (
        (f) => f.removesCollectionItemsTogether,
        [true, true, false, false],
      ),
      'supportsNestedCollections': (
        (f) => f.supportsNestedCollections,
        [true, true, false, true],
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
    };
    for (final MapEntry(key: name, value: (flag, expected)) in cases.entries) {
      test(name, () {
        expect([for (final type in types) flag(_for(type))], expected);
      });
    }
  });

  test('Silo keeps favorites and ratings on fewer kinds of item', () {
    final silo = _for(ServerType.silo);
    for (final type in ['Movie', 'Series', 'Episode']) {
      expect(silo.supportsFavoriteFor(type), isTrue, reason: type);
    }
    for (final type in ['Season', 'BoxSet', 'Person']) {
      expect(silo.supportsFavoriteFor(type), isFalse, reason: type);
    }
    for (final type in ['Movie', 'Series']) {
      expect(silo.supportsPersonalRatingFor(type), isTrue, reason: type);
    }
    for (final type in ['Season', 'Episode', 'BoxSet']) {
      expect(silo.supportsPersonalRatingFor(type), isFalse, reason: type);
    }

    final jellyfin = _for(ServerType.jellyfin);
    expect(jellyfin.supportsFavoriteFor('Season'), isTrue);
    expect(jellyfin.supportsPersonalRatingFor('Episode'), isTrue);
    expect(_for(ServerType.plex).supportsFavoriteFor('Person'), isFalse);
    expect(
      _for(ServerType.plex).supportsPersonalRatingFor('Movie'),
      isFalse,
    );
  });

  group('supportsLanguageFilters', () {
    test('is on from Jellyfin 12.0', () {
      expect(_detector(ServerType.jellyfin, '12.0.0').supportsLanguageFilters, isTrue);
      expect(_detector(ServerType.jellyfin, '12.4.0').supportsLanguageFilters, isTrue);
    });

    test('is off before 12.0', () {
      expect(_detector(ServerType.jellyfin, '10.11.11').supportsLanguageFilters, isFalse);
    });

    test('stays on for servers that are not Jellyfin', () {
      expect(_detector(ServerType.emby, '4.8.0.0').supportsLanguageFilters, isTrue);
      expect(_for(ServerType.plex).supportsLanguageFilters, isTrue);
      expect(_for(ServerType.silo).supportsLanguageFilters, isTrue);
    });
  });
}
