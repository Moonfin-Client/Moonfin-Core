import 'package:server_core/server_core.dart';

import '../offline/offline_errors.dart';
import '../offline/offline_image_api.dart';
import '../offline/offline_items_api.dart';
import '../offline/offline_stub_apis.dart';
import '../repositories/offline_repository.dart';
import '../services/pending_rating_store.dart';
import '../services/storage_path_service.dart';
import 'sample_catalog.dart';

/// A host that never resolves, so nothing the sample server builds a URL for
/// leaves the browser. The preview's request guard refuses it outright.
const sampleServerAddress = 'https://sample.moonfin.invalid';
const sampleUserId = 'moonfin-sample-viewer';
const sampleUserName = 'Sample Viewer';

/// The theme preview's server: the sample library through the offline APIs,
/// a Live TV guide around the current time, and a ping that always answers.
/// Anything else fails the way an unreachable server does.
class SampleMediaServerClient implements MediaServerClient {
  SampleMediaServerClient(
    this.catalog, {
    required this.deviceInfo,
    required StoragePathService storagePath,
    required PendingRatingStore pendingRatings,
    required OfflineRepository offlineRepo,
    DateTime Function()? clock,
  }) : itemsApi = OfflineItemsApi(catalog, storagePath),
       imageApi = OfflineImageApi(catalog, SampleImageApi(catalog)),
       userViewsApi = SampleUserViewsApi(catalog),
       userLibraryApi = OfflineUserLibraryApi(
         catalog,
         pendingRatings: pendingRatings,
         offlineRepo: offlineRepo,
       ),
       liveTvApi = SampleLiveTvApi(catalog, clock: clock);

  final SampleCatalog catalog;

  @override
  final DeviceInfo deviceInfo;
  @override
  final ItemsApi itemsApi;
  @override
  final ImageApi imageApi;
  @override
  final UserViewsApi userViewsApi;
  @override
  final UserLibraryApi userLibraryApi;
  @override
  final LiveTvApi liveTvApi;
  @override
  final SystemApi systemApi = const SampleSystemApi();
  @override
  final UsersApi usersApi = const SampleUsersApi();
  @override
  final DisplayPreferencesApi displayPreferencesApi =
      const OfflineDisplayPreferencesApi();

  static const _unavailable = _UnavailableApi();

  @override
  ServerType get serverType => ServerType.jellyfin;
  @override
  String baseUrl = sampleServerAddress;
  @override
  String? accessToken = 'sample';
  @override
  String? userId = sampleUserId;

  @override
  TrickplayApi? get trickplayApi => null;
  @override
  SyncPlayApi? get syncPlayApi => null;
  @override
  EmbyAdminApi? get embyAdminApi => null;
  @override
  ClientLogApi? get clientLogApi => null;
  @override
  GamesApi? get gamesApi => null;

  @override
  AuthApi get authApi => _unavailable;
  @override
  PlaybackApi get playbackApi => _unavailable;
  @override
  SessionApi get sessionApi => _unavailable;
  @override
  InstantMixApi get instantMixApi => _unavailable;
  @override
  AdminSystemApi get adminSystemApi => _unavailable;
  @override
  AdminUsersApi get adminUsersApi => _unavailable;
  @override
  AdminLibraryApi get adminLibraryApi => _unavailable;
  @override
  AdminEnvironmentApi get adminEnvironmentApi => _unavailable;
  @override
  AdminTasksApi get adminTasksApi => _unavailable;
  @override
  AdminPluginsApi get adminPluginsApi => _unavailable;
  @override
  AdminDevicesApi get adminDevicesApi => _unavailable;
  @override
  AdminApiKeysApi get adminApiKeysApi => _unavailable;
  @override
  AdminBackupApi get adminBackupApi => _unavailable;
  @override
  AdminLiveTvApi get adminLiveTvApi => _unavailable;
  @override
  AdminItemsApi get adminItemsApi => _unavailable;

  @override
  void dispose() {}
}

/// Every call fails the way a request to an unreachable server does.
class _UnavailableApi
    implements
        AuthApi,
        PlaybackApi,
        SessionApi,
        InstantMixApi,
        AdminSystemApi,
        AdminUsersApi,
        AdminLibraryApi,
        AdminEnvironmentApi,
        AdminTasksApi,
        AdminPluginsApi,
        AdminDevicesApi,
        AdminApiKeysApi,
        AdminBackupApi,
        AdminLiveTvApi,
        AdminItemsApi {
  const _UnavailableApi();

  @override
  dynamic noSuchMethod(Invocation invocation) => Future<Never>.error(
    offlineUnavailable(invocation.memberName.toString()),
  );
}

/// Images the library names for ids the downloads catalog doesn't hold, such
/// as libraries and channels. Anything else has no image.
class SampleImageApi implements ImageApi {
  const SampleImageApi(this._catalog);

  final SampleCatalog _catalog;

  String _image(String itemId, String type, {int index = 0}) =>
      _catalog.imageUrl(itemId, type, index: index) ?? '';

  @override
  String getPrimaryImageUrl(
    String itemId, {
    int? maxWidth,
    int? maxHeight,
    String? tag,
  }) => _image(itemId, 'Primary');

  @override
  String getBackdropImageUrl(
    String itemId, {
    int? maxWidth,
    int? index,
    String? tag,
  }) => _image(itemId, 'Backdrop', index: index ?? 0);

  @override
  String getLogoImageUrl(String itemId, {int? maxWidth, String? tag}) =>
      _image(itemId, 'Logo');

  @override
  String getBannerImageUrl(String itemId, {int? maxWidth, String? tag}) =>
      _image(itemId, 'Banner');

  @override
  String getThumbImageUrl(String itemId, {int? maxWidth, String? tag}) =>
      _image(itemId, 'Thumb');

  @override
  String getChapterImageUrl(
    String itemId, {
    required int index,
    int? maxWidth,
    String? tag,
  }) => '';

  @override
  String getUserImageUrl(String userId) => '';

  @override
  String getTrickplayTileImageUrl(
    String itemId, {
    required int width,
    required int index,
    String? mediaSourceId,
  }) => '';
}

/// The library's own views, under the offline view ids the catalog scopes by.
class SampleUserViewsApi implements UserViewsApi {
  const SampleUserViewsApi(this._catalog);

  final SampleCatalog _catalog;

  @override
  Future<Map<String, dynamic>> getUserViews({
    bool includeHidden = false,
  }) async => {
    'Items': _catalog.views,
    'TotalRecordCount': _catalog.views.length,
  };
}

class SampleSystemApi implements SystemApi {
  const SampleSystemApi();

  static const _info = {
    'Id': sampleServerId,
    'ServerName': 'Moonfin Sample Library',
    'Version': '10.11.0',
    'ProductName': 'Jellyfin Server',
    'StartupWizardCompleted': true,
  };

  @override
  Future<Map<String, dynamic>> getPublicSystemInfo() async => _info;

  @override
  Future<Map<String, dynamic>> getSystemInfo() async => _info;

  @override
  Future<bool> ping() async => true;
}

/// The sample viewer: no schedule, no access window and the server's default
/// configuration.
class SampleUsersApi implements UsersApi {
  const SampleUsersApi();

  @override
  Future<ServerUser> getCurrentUser() async => const ServerUser(
    id: sampleUserId,
    name: sampleUserName,
    serverId: sampleServerId,
  );

  @override
  Future<List<AccessSchedule>?> getAccessSchedules(String userId) async =>
      const [];

  @override
  Future<AccessWindow?> getAccessWindow() async => null;

  @override
  Future<UserConfiguration> getUserConfiguration() async =>
      const UserConfiguration();

  @override
  Future<void> updateUserConfiguration(UserConfiguration config) =>
      Future.error(offlineUnavailable('/Users/Configuration'));

  @override
  Future<UserImageUpload?> userImageUpload(String userId) async => null;

  @override
  Future<void> uploadUserImage(
    String userId, {
    required List<int> bytes,
    required String contentType,
  }) => Future.error(offlineUnavailable('/Users/$userId/Images/Primary'));

  @override
  Future<void> deleteUserImage(String userId) =>
      Future.error(offlineUnavailable('/Users/$userId/Images/Primary'));
}

/// The library's channels with a guide built around the current time.
/// Recordings and timers are empty, and scheduling one fails.
class SampleLiveTvApi extends NoLiveTvApi {
  SampleLiveTvApi(this._catalog, {DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  final SampleCatalog _catalog;
  final DateTime Function() _clock;

  static Map<String, dynamic> _page(List<Map<String, dynamic>> items) => {
    'Items': items,
    'TotalRecordCount': items.length,
    'StartIndex': 0,
  };

  @override
  Future<Map<String, dynamic>> getChannels({
    int? startIndex,
    int? limit,
    String? sortBy,
    String? sortOrder,
    String? fields,
    bool? enableTotalRecordCount,
    String? userId,
    bool? addCurrentProgram,
  }) async {
    final start = startIndex ?? 0;
    final all = _catalog.channels;
    final page = all.skip(start).take(limit ?? all.length).toList();
    return {..._page(page), 'TotalRecordCount': all.length, 'StartIndex': start};
  }

  @override
  Future<Map<String, dynamic>> getGuide({
    DateTime? startDate,
    DateTime? endDate,
    List<String>? channelIds,
    bool? isMovie,
    bool? isSeries,
    bool? isSports,
    bool? isNews,
    bool? isKids,
    String? fields,
    bool? enableTotalRecordCount,
    bool? enableImages,
    bool? enableUserData,
    String? userId,
  }) async {
    final wanted = channelIds?.toSet();
    return _page([
      for (final program in _catalog.programsAt(_clock()))
        if ((wanted == null || wanted.contains(program['ChannelId'])) &&
            (startDate == null ||
                DateTime.parse(program['EndDate'] as String).isAfter(startDate)) &&
            (endDate == null ||
                DateTime.parse(program['StartDate'] as String).isBefore(endDate)) &&
            (isMovie != true || program['IsMovie'] == true) &&
            (isSeries != true || program['IsSeries'] == true) &&
            (isSports != true || program['IsSports'] == true) &&
            (isNews != true || program['IsNews'] == true) &&
            (isKids != true || program['IsKids'] == true))
          program,
    ]);
  }

  @override
  Future<Map<String, dynamic>> getRecommendedPrograms({
    int? limit,
    bool? isAiring,
  }) async {
    final now = _clock();
    final airing = [
      for (final program in _catalog.programsAt(now))
        if (DateTime.parse(program['StartDate'] as String).isBefore(now) &&
            DateTime.parse(program['EndDate'] as String).isAfter(now))
          program,
    ];
    return _page(airing.take(limit ?? airing.length).toList());
  }

  @override
  Future<Map<String, dynamic>> getProgram(
    String programId, {
    String? userId,
  }) async {
    for (final program in _catalog.programsAt(_clock())) {
      if (program['Id'] == programId) return program;
    }
    throw offlineNotFound('/LiveTv/Programs/$programId');
  }
}
