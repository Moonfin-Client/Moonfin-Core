import 'dart:convert';
import 'dart:io';

import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../preference/user_preferences.dart';
import '../../util/app_distribution.dart';

enum DesktopUpdateCheckStatus {
  updateAvailable,
  upToDate,
  checkFailed,
  unsupportedPlatform,
  managedByStore,
  disabledByPreference,
  rateLimited,
  alreadyNotified,
}

class DesktopUpdateCheckResult {
  final DesktopUpdateCheckStatus status;
  final DesktopUpdateInfo? update;

  const DesktopUpdateCheckResult({required this.status, this.update});
}

class DesktopUpdateInfo {
  final String version;

  /// Direct download link for the matching release asset, or the releases page
  /// when there is no single asset to pick (e.g. Linux).
  final Uri downloadUri;
  final String releaseNotesUrl;

  const DesktopUpdateInfo({
    required this.version,
    required this.downloadUri,
    required this.releaseNotesUrl,
  });
}

class AppUpdateService {
  AppUpdateService(this._store, this._userPreferences);

  static const _latestReleaseHost = 'api.github.com';

  /// DuoFin releases only. Never point this at the upstream Moonfin repo, or
  /// an update would install Moonfin over DuoFin.
  static const _latestReleasePath =
      '/repos/1738cordless/duofin/releases/latest';
  static const _releasesUrl = 'https://github.com/1738cordless/duofin/releases';
  static const _checkCooldown = Duration(hours: 24);

  static const _lastCheckMsKey = 'app_update_last_check_ms';
  static const _lastNotifiedVersionKey = 'app_update_last_notified_version';

  /// Installers that deliver their own updates. The distribution channel only
  /// records which artifact a build came from, and stores that redistribute the
  /// sideload APK unchanged (the Amazon Appstore does) would otherwise offer a
  /// GitHub download they can never install.
  static const _storeInstallerPackages = <String>{
    'com.android.vending',
    'com.amazon.venezia',
    'com.sec.android.app.samsungapps',
    'com.huawei.appmarket',
    'com.xiaomi.mipicks',
    'org.fdroid.fdroid',
    'org.fdroid.basic',
    'com.looker.droidify',
    'com.machiav3lli.fdroid',
  };

  static bool isStoreInstaller(String? installer) {
    return _storeInstallerPackages.contains(
      installer?.trim().toLowerCase() ?? '',
    );
  }

  final PreferenceStore _store;
  final UserPreferences _userPreferences;

  Future<DesktopUpdateInfo?> checkForUpdateIfDue() async {
    final result = await _checkForUpdate(
      enforceCooldown: true,
      respectNotificationPreference: true,
      suppressIfAlreadyNotified: true,
    );
    return result.update;
  }

  Future<DesktopUpdateInfo?> checkForUpdateNow() async {
    final result = await checkForUpdateNowDetailed();
    return result.update;
  }

  Future<DesktopUpdateCheckResult> checkForUpdateNowDetailed() {
    return _checkForUpdate(
      enforceCooldown: false,
      respectNotificationPreference: false,
      suppressIfAlreadyNotified: false,
    );
  }

  Future<DesktopUpdateCheckResult> _checkForUpdate({
    required bool enforceCooldown,
    required bool respectNotificationPreference,
    required bool suppressIfAlreadyNotified,
  }) async {
    if (!AppDistribution.supportsInAppUpdates) {
      return const DesktopUpdateCheckResult(
        status: DesktopUpdateCheckStatus.unsupportedPlatform,
      );
    }

    if (await _isStoreInstalled()) {
      return const DesktopUpdateCheckResult(
        status: DesktopUpdateCheckStatus.managedByStore,
      );
    }

    if (respectNotificationPreference) {
      final notificationsEnabled = _userPreferences.get(
        UserPreferences.updateNotificationsEnabled,
      );
      if (!notificationsEnabled) {
        return const DesktopUpdateCheckResult(
          status: DesktopUpdateCheckStatus.disabledByPreference,
        );
      }
    }

    final now = DateTime.now().toUtc();
    final lastCheckMs = _store.getInt(_lastCheckMsKey);
    if (enforceCooldown && lastCheckMs != null && lastCheckMs > 0) {
      final lastCheckAt = DateTime.fromMillisecondsSinceEpoch(
        lastCheckMs,
        isUtc: true,
      );
      if (now.difference(lastCheckAt) < _checkCooldown) {
        return const DesktopUpdateCheckResult(
          status: DesktopUpdateCheckStatus.rateLimited,
        );
      }
    }

    await _store.setInt(_lastCheckMsKey, now.millisecondsSinceEpoch);

    final release = await _fetchLatestRelease();
    if (release == null) {
      return const DesktopUpdateCheckResult(
        status: DesktopUpdateCheckStatus.checkFailed,
      );
    }

    final currentVersion = await _currentAppVersion();
    if (!_isNewerVersion(release.version, currentVersion)) {
      return const DesktopUpdateCheckResult(
        status: DesktopUpdateCheckStatus.upToDate,
      );
    }

    final lastNotified = _store.getString(_lastNotifiedVersionKey);
    if (suppressIfAlreadyNotified &&
        _normalizeVersion(lastNotified) == _normalizeVersion(release.version)) {
      return const DesktopUpdateCheckResult(
        status: DesktopUpdateCheckStatus.alreadyNotified,
      );
    }

    await _store.setString(_lastNotifiedVersionKey, release.version);

    final asset = _selectAsset(release.assets);
    return DesktopUpdateCheckResult(
      status: DesktopUpdateCheckStatus.updateAvailable,
      update: DesktopUpdateInfo(
        version: release.version,
        downloadUri: asset != null
            ? Uri.parse(asset.downloadUrl)
            : Uri.parse(release.releaseNotesUrl),
        releaseNotesUrl: release.releaseNotesUrl,
      ),
    );
  }

  /// Whether a store installed this copy. Only the Android APK channel can end
  /// up store-installed while still carrying the in-app updater.
  Future<bool> _isStoreInstalled() async {
    if (AppDistribution.channel != DistributionChannel.apk) return false;

    try {
      final packageInfo = await PackageInfo.fromPlatform();
      return isStoreInstaller(packageInfo.installerStore);
    } catch (_) {
      return false;
    }
  }

  Future<String> _currentAppVersion() async {
    try {
      final packageInfo = await PackageInfo.fromPlatform();
      final version = packageInfo.version.trim();
      if (version.isNotEmpty) {
        return version;
      }
    } catch (_) {}
    return '0.0.0';
  }

  Future<_LatestRelease?> _fetchLatestRelease() async {
    final client = HttpClient()
      ..userAgent = 'DuoFinUpdateChecker/1.0'
      ..connectionTimeout = const Duration(seconds: 10);

    try {
      final request = await client.getUrl(
        Uri.https(_latestReleaseHost, _latestReleasePath),
      );
      request.headers.set(
        HttpHeaders.acceptHeader,
        'application/vnd.github+json',
      );

      final response = await request.close().timeout(
        const Duration(seconds: 10),
      );
      if (response.statusCode < 200 || response.statusCode >= 300) {
        await response.drain<void>();
        return null;
      }

      final body = await response.transform(utf8.decoder).join();
      final decoded = jsonDecode(body);
      if (decoded is! Map<String, dynamic>) {
        return null;
      }

      final tagName = decoded['tag_name']?.toString();
      if (tagName == null || tagName.trim().isEmpty) {
        return null;
      }

      final htmlUrl = decoded['html_url']?.toString() ?? '$_releasesUrl/latest';

      final assetsJson = decoded['assets'];
      final assets = <_ReleaseAsset>[];
      if (assetsJson is List) {
        for (final asset in assetsJson) {
          if (asset is! Map) {
            continue;
          }
          final name = asset['name']?.toString();
          final downloadUrl = asset['browser_download_url']?.toString();
          if (name == null ||
              name.isEmpty ||
              downloadUrl == null ||
              downloadUrl.isEmpty) {
            continue;
          }
          assets.add(_ReleaseAsset(name: name, downloadUrl: downloadUrl));
        }
      }

      return _LatestRelease(
        version: tagName,
        assets: assets,
        releaseNotesUrl: htmlUrl,
      );
    } catch (_) {
      return null;
    } finally {
      client.close(force: true);
    }
  }

  /// Asset to download for this build's channel.
  ///
  /// Only DuoFin-named assets are ever considered for an installable package:
  /// a release may carry extra files, and an upstream Moonfin-named asset must
  /// never be picked for an automatic install.
  _ReleaseAsset? _selectAsset(List<_ReleaseAsset> assets) {
    final isArm64 = Platform.version.toLowerCase().contains('windows_arm64');
    final chosen = selectAssetName(
      assets.map((asset) => asset.name),
      channel: AppDistribution.channel,
      isArm64: isArm64,
    );
    if (chosen == null) return null;
    for (final asset in assets) {
      if (asset.name == chosen) return asset;
    }
    return null;
  }

  /// The release-asset name [selectAssetName] picks, exposed so tests can
  /// cover the Moonfin/Moonfin filter and platform selection without network.
  static String? selectAssetName(
    Iterable<String> assetNames, {
    required DistributionChannel channel,
    bool isArm64 = false,
  }) {
    final names = assetNames.toList(growable: false);
    final candidates = names
        .where((name) => !name.toLowerCase().contains('moonfin'))
        .toList(growable: false);
    if (candidates.isEmpty) return null;

    String? firstWhere(
      String extension, {
      String? requireSubstring,
      String? extraSubstring,
      String? excludeSubstring,
    }) {
      for (final name in candidates) {
        final lower = name.toLowerCase();
        if (!lower.endsWith(extension)) continue;
        if (requireSubstring != null && !lower.contains(requireSubstring)) {
          continue;
        }
        if (extraSubstring != null && !lower.contains(extraSubstring)) {
          continue;
        }
        if (excludeSubstring != null && lower.contains(excludeSubstring)) {
          continue;
        }
        return name;
      }
      return null;
    }

    String? firstByExtension(List<String> extensions) {
      for (final extension in extensions) {
        for (final name in candidates) {
          if (name.toLowerCase().endsWith(extension)) return name;
        }
      }
      return null;
    }

    switch (channel) {
      case DistributionChannel.apk:
        return firstWhere(
              '.apk',
              requireSubstring: 'duofin',
              excludeSubstring: 'beta',
            ) ??
            firstWhere('.apk', excludeSubstring: 'beta') ??
            firstByExtension(const ['.apk']);
      case DistributionChannel.macosDmg:
        return firstWhere('.dmg', requireSubstring: 'duofin') ??
            firstByExtension(const ['.dmg']);
      case DistributionChannel.windows:
        if (isArm64) {
          return firstWhere(
                '.exe',
                requireSubstring: 'duofin',
                extraSubstring: 'arm64',
              ) ??
              firstWhere('.exe', extraSubstring: 'arm64') ??
              firstByExtension(const ['.exe']);
        }
        return firstWhere(
              '.exe',
              requireSubstring: 'duofin',
              excludeSubstring: 'arm64',
            ) ??
            firstWhere(
              '.exe',
              extraSubstring: 'duofin',
              excludeSubstring: 'arm64',
            ) ??
            firstByExtension(const ['.exe']);
      default:
        return null;
    }
  }

  bool _isNewerVersion(String candidate, String current) {
    final candidateParts = _parseSemverCore(candidate);
    final currentParts = _parseSemverCore(current);
    final maxLength = candidateParts.length > currentParts.length
        ? candidateParts.length
        : currentParts.length;

    for (var i = 0; i < maxLength; i++) {
      final left = i < candidateParts.length ? candidateParts[i] : 0;
      final right = i < currentParts.length ? currentParts[i] : 0;
      if (left > right) {
        return true;
      }
      if (left < right) {
        return false;
      }
    }
    return false;
  }

  List<int> _parseSemverCore(String raw) {
    final normalized = _normalizeVersion(raw);
    if (normalized.isEmpty) {
      return const [0, 0, 0];
    }

    final core = normalized.split('-').first.split('+').first;
    final pieces = core.split('.');
    final numbers = <int>[];
    for (final piece in pieces) {
      final value = int.tryParse(piece.replaceAll(RegExp(r'[^0-9]'), ''));
      numbers.add(value ?? 0);
    }
    while (numbers.length < 3) {
      numbers.add(0);
    }
    return numbers;
  }

  String _normalizeVersion(String? raw) {
    if (raw == null) {
      return '';
    }
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      return '';
    }
    if (trimmed.startsWith('v') || trimmed.startsWith('V')) {
      return trimmed.substring(1);
    }
    return trimmed;
  }
}

class _LatestRelease {
  final String version;
  final List<_ReleaseAsset> assets;
  final String releaseNotesUrl;

  const _LatestRelease({
    required this.version,
    required this.assets,
    required this.releaseNotesUrl,
  });
}

class _ReleaseAsset {
  final String name;
  final String downloadUrl;

  const _ReleaseAsset({required this.name, required this.downloadUrl});
}
