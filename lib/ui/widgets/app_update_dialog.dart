import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:path_provider/path_provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../data/services/android_apk_installer.dart';
import '../../data/services/app_update_service.dart';
import '../../l10n/app_localizations.dart';
import '../../util/platform_detection.dart';
import 'track_selector_dialog.dart';

/// Checks for an update and shows the dialog or an appropriate snackbar.
Future<void> checkAndShowUpdateResult(BuildContext context) async {
  final result = await GetIt.instance<AppUpdateService>()
      .checkForUpdateNowDetailed();
  if (!context.mounted) return;

  final update = result.update;
  if (update != null) {
    await showAppUpdateDialog(context, update);
    return;
  }

  final l10n = AppLocalizations.of(context);
  final message = switch (result.status) {
    DesktopUpdateCheckStatus.upToDate => l10n.youAreUpToDate,
    DesktopUpdateCheckStatus.checkFailed => l10n.couldNotCheckForUpdates,
    DesktopUpdateCheckStatus.unsupportedPlatform =>
      l10n.updateChecksNotSupported,
    DesktopUpdateCheckStatus.managedByStore => l10n.updateChecksNotSupported,
    DesktopUpdateCheckStatus.disabledByPreference =>
      l10n.updateNotificationsDisabled,
    DesktopUpdateCheckStatus.rateLimited => l10n.pleaseWaitBeforeChecking,
    DesktopUpdateCheckStatus.alreadyNotified => l10n.latestUpdateAlreadyShown,
    DesktopUpdateCheckStatus.updateAvailable => l10n.updateAvailable,
  };
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message), duration: const Duration(seconds: 4)),
  );
}

Future<void> showAppUpdateDialog(
  BuildContext context,
  DesktopUpdateInfo update,
) async {
  final l10n = AppLocalizations.of(context);

  final choice = await showStyledPlayerDialog<String>(
    context,
    title: l10n.updateAvailableTitle(update.version),
    showCancel: true,
    builder: (ctx) => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (!PlatformDetection.isTV)
          _UpdateOption(
            icon: Icons.download_rounded,
            label: l10n.download,
            value: 'download',
            autofocus: true,
          ),
        _UpdateOption(
          icon: Icons.article_outlined,
          label: l10n.readReleaseNotes,
          value: 'notes',
          autofocus: PlatformDetection.isTV,
        ),
      ],
    ),
  );

  if (choice == null || !context.mounted) return;

  if (choice == 'download') {
    await startUpdateDownload(context, update);
    return;
  }

  final uri = Uri.parse(update.releaseNotesUrl);
  await launchUrl(uri, mode: LaunchMode.externalApplication);
}

/// Starts the install path for this platform.
///
/// Android downloads the APK and hands it to the system installer so updates
/// are a normal in-app flow. Windows downloads the DuoFin installer, starts
/// it, and exits so the installer can replace files. Everything else opens
/// the asset in the system browser, as before.
Future<void> startUpdateDownload(
  BuildContext context,
  DesktopUpdateInfo update,
) async {
  if (!update.downloadUri.isScheme('https')) {
    await launchUrl(update.downloadUri, mode: LaunchMode.externalApplication);
    return;
  }
  if (Platform.isAndroid) {
    await _downloadAndInstallAndroidUpdate(context, update);
    return;
  }
  if (Platform.isWindows) {
    await _downloadAndInstallWindowsUpdate(context, update);
    return;
  }
  await launchUrl(update.downloadUri, mode: LaunchMode.externalApplication);
}

Future<void> _showInstallPermissionDialog(
  BuildContext context,
  String title,
  String message,
) async {
  final l10n = AppLocalizations.of(context);
  final openSettings = await showStyledPlayerDialog<bool>(
    context,
    title: title,
    showCancel: true,
    builder: (ctx) => Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            message,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 16),
          _UpdateOption(
            icon: Icons.settings_outlined,
            label: l10n.install,
            value: 'settings',
            popValue: true,
            autofocus: true,
          ),
        ],
      ),
    ),
  );
  if (openSettings == true) {
    await AndroidApkInstaller.openInstallSettings();
  }
}

Future<void> _downloadAndInstallAndroidUpdate(
  BuildContext context,
  DesktopUpdateInfo update,
) async {
  final l10n = AppLocalizations.of(context);
  if (!AndroidApkInstaller.isSupported) {
    await launchUrl(update.downloadUri, mode: LaunchMode.externalApplication);
    return;
  }

  final canInstall = await AndroidApkInstaller.canRequestPackageInstalls();
  if (!canInstall) {
    if (!context.mounted) return;
    await _showInstallPermissionDialog(
      context,
      l10n.updateInstallPermissionTitle,
      l10n.updateInstallPermissionMessage,
    );
    return;
  }

  if (!context.mounted) return;
  await _downloadAndInstall(
    context,
    update,
    fileName: 'duofin_update.apk',
    install: (path) => AndroidApkInstaller.installApk(path),
    failureMessage: l10n.updateInstallFailed,
    exitAfterInstall: false,
  );
}

Future<void> _downloadAndInstallWindowsUpdate(
  BuildContext context,
  DesktopUpdateInfo update,
) async {
  final l10n = AppLocalizations.of(context);
  await _downloadAndInstall(
    context,
    update,
    fileName: 'duofin_updater.exe',
    install: (path) async {
      await Process.start(path, [], mode: ProcessStartMode.detached);
      return true;
    },
    failureMessage: l10n.updateDownloadFailed,
    exitAfterInstall: true,
  );
}

Future<void> _downloadAndInstall(
  BuildContext context,
  DesktopUpdateInfo update, {
  required String fileName,
  required Future<bool> Function(String path) install,
  required String failureMessage,
  required bool exitAfterInstall,
}) async {
  final l10n = AppLocalizations.of(context);
  final valueNotifier = ValueNotifier<double>(0.0);
  final errorNotifier = ValueNotifier<String?>(null);
  BuildContext? progressContext;

  unawaited(
    showStyledPlayerDialog<void>(
      context,
      title: l10n.updating,
      barrierDismissible: false,
      builder: (dialogContext) {
        progressContext = dialogContext;
        return PopScope(
          canPop: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            child: AnimatedBuilder(
              animation: Listenable.merge([valueNotifier, errorNotifier]),
              builder: (context, child) {
                final error = errorNotifier.value;
                if (error != null) {
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        error,
                        style: const TextStyle(
                          color: Colors.redAccent,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Align(
                        alignment: Alignment.bottomRight,
                        child: TextButton(
                          onPressed: () => Navigator.of(dialogContext).pop(),
                          child: Text(
                            l10n.close,
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  );
                }

                final progress = valueNotifier.value;
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    LinearProgressIndicator(
                      value: progress,
                      backgroundColor: Colors.white24,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Colors.blueAccent,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '${(progress * 100).toStringAsFixed(0)}%',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        );
      },
    ),
  );

  try {
    final tempDir = await getTemporaryDirectory();
    final updatesDir = Directory(
      '${tempDir.path}${Platform.pathSeparator}updates',
    );
    if (!await updatesDir.exists()) {
      await updatesDir.create(recursive: true);
    }
    final file = File('${updatesDir.path}${Platform.pathSeparator}$fileName');
    if (await file.exists()) {
      await file.delete();
    }

    await _downloadToFile(
      update.downloadUri,
      file,
      onProgress: (value) => valueNotifier.value = value,
    );

    final installed = await install(file.path);
    if (!installed) {
      errorNotifier.value = failureMessage;
      return;
    }
    if (progressContext != null && progressContext!.mounted) {
      Navigator.of(progressContext!).pop();
    }
    if (exitAfterInstall) {
      exit(0);
    }
  } catch (e) {
    debugPrint('In-app update failed: $e');
    errorNotifier.value = l10n.updateDownloadFailed;
  }
}

Future<void> _downloadToFile(
  Uri uri,
  File file, {
  required ValueChanged<double> onProgress,
}) async {
  final client = HttpClient()..connectionTimeout = const Duration(seconds: 15);
  try {
    final request = await client.getUrl(uri);
    final response = await request.close();
    if (response.statusCode != 200) {
      throw Exception('Server returned status code ${response.statusCode}');
    }

    final contentLength = response.contentLength;
    var downloaded = 0;
    final sink = file.openWrite();
    try {
      await for (final chunk in response) {
        sink.add(chunk);
        downloaded += chunk.length;
        if (contentLength > 0) {
          onProgress(downloaded / contentLength);
        }
      }
      await sink.flush();
      await sink.close();
    } catch (_) {
      await sink.close();
      rethrow;
    }
  } finally {
    client.close();
  }
}

class _UpdateOption extends StatefulWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool autofocus;
  final bool popValue;

  const _UpdateOption({
    required this.icon,
    required this.label,
    required this.value,
    this.autofocus = false,
    this.popValue = false,
  });

  @override
  State<_UpdateOption> createState() => _UpdateOptionState();
}

class _UpdateOptionState extends State<_UpdateOption> {
  final FocusNode _focusNode = FocusNode();
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChanged);
    if (widget.autofocus) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _focusNode.requestFocus();
      });
    }
  }

  void _onFocusChanged() {
    if (!mounted) return;
    setState(() => _focused = _focusNode.hasFocus);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChanged);
    _focusNode.dispose();
    super.dispose();
  }

  bool _isActivateKey(LogicalKeyboardKey key) =>
      key == LogicalKeyboardKey.enter ||
      key == LogicalKeyboardKey.select ||
      key == LogicalKeyboardKey.gameButtonA;

  @override
  Widget build(BuildContext context) {
    final ring = Theme.of(context).colorScheme.primary;
    return Focus(
      focusNode: _focusNode,
      onKeyEvent: (_, event) {
        if (event is KeyDownEvent && _isActivateKey(event.logicalKey)) {
          _activate();
          return KeyEventResult.handled;
        }
        if (event is KeyUpEvent && _isActivateKey(event.logicalKey)) {
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: GestureDetector(
        onTap: _activate,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
          decoration: BoxDecoration(
            color: _focused ? ring.withValues(alpha: 0.16) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _focused
                  ? ring.withValues(alpha: 0.85)
                  : Colors.transparent,
              width: 1.5,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                Icon(
                  widget.icon,
                  size: 22,
                  color: _focused ? Colors.white : Colors.white70,
                ),
                const SizedBox(width: 16),
                Text(
                  widget.label,
                  style: const TextStyle(fontSize: 15, color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _activate() {
    Navigator.of(context).pop(widget.popValue ? true : widget.value);
  }
}
