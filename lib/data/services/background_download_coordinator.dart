import 'dart:async';
import 'dart:convert';

import 'package:background_downloader/background_downloader.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../../l10n/current_app_localizations.dart';
import '../../preference/user_preferences.dart';
import '../../util/platform_detection.dart';
import 'storage_path_service.dart';

/// App-lifetime owner of the background_downloader [FileDownloader] singleton.
///
/// [FileDownloader] is a process singleton whose group callbacks must be
/// registered exactly once, before `start()`, or events delivered while the
/// app was suspended are lost. DownloadService, by contrast, is torn down and
/// re-created on every server switch, so it can't own that lifecycle itself.
/// This coordinator initializes the plugin once and routes task events to
/// whichever DownloadService is currently attached, buffering events that
/// arrive while none is (e.g. downloads finishing during app startup before
/// a server becomes active).
class BackgroundDownloadCoordinator {
  BackgroundDownloadCoordinator(this._prefs);

  /// Group for media file downloads. Side assets (posters, subtitles) are
  /// downloaded with dio and never reach the plugin.
  static const String mediaGroup = 'moonfinMedia';

  static bool get isSupported =>
      !kIsWeb && !PlatformDetection.isAppleTV;

  Future<void>? _initFuture;
  int? _configuredMaxConcurrentDownloads;
  List<ClientCertificateMaterial> _clientCertificates = const [];

  final UserPreferences _prefs;

  void Function(TaskStatusUpdate update)? _statusHandler;
  void Function(TaskProgressUpdate update)? _progressHandler;
  final List<TaskUpdate> _buffered = [];

  /// Initializes and starts the plugin. Safe to call multiple times because
  /// only the first call does work. No-op on platforms the plugin doesn't
  /// support.
  Future<void> ensureInitialized() {
    if (!isSupported) return Future.value();
    return _initFuture ??= _initialize();
  }

  int get _maxConcurrentDownloads =>
      _prefs.effectiveDownloadConcurrentCount;

  /// Applies a changed concurrency preference to the native task scheduler.
  /// [DownloadService] also applies this limit itself, so the same cap covers
  /// the legacy engine and any tasks started before the plugin receives this
  /// updated configuration.
  Future<void> configureMaximumConcurrentDownloads() async {
    if (!isSupported) return;
    await ensureInitialized();
    final maxConcurrent = _maxConcurrentDownloads;
    if (_configuredMaxConcurrentDownloads == maxConcurrent) return;
    await FileDownloader().configure(
      globalConfig: [(Config.holdingQueue, (maxConcurrent, null, null))],
    );
    _configuredMaxConcurrentDownloads = maxConcurrent;
  }

  /// The desktop engine downloads from an isolate that builds its own
  /// HttpClient, so it needs the client certificates handed to it.
  Future<void> applyClientCertificates(
    List<ClientCertificateMaterial> certificates,
  ) async {
    _clientCertificates = certificates;
    if (_initFuture == null || !PlatformDetection.isDesktop) return;
    await _initFuture;
    await FileDownloader().configure(desktopConfig: _mtlsConfig());
  }

  List<(String, Object)> _mtlsConfig() => [
    (Config.mTLS, false),
    for (final c in _clientCertificates)
      (
        Config.mTLS,
        MTLSConfig(
          host: c.host,
          certificateBytes: utf8.encode(c.chainPem),
          privateKeyBytes: utf8.encode(c.keyPem),
        ),
      ),
  ];

  /// Whether this platform stages plugin downloads in a directory Moonfin
  /// chooses. iOS URLSession stages inside the app container and finalizes
  /// with a same-volume rename, so it needs no override.
  static bool get _usesConfiguredStaging =>
      PlatformDetection.isDesktop || PlatformDetection.isAndroid;

  /// Points the plugin's staging directory at
  /// [StoragePathService.stagingDirName] inside the current offline root, so
  /// the staged file shares the destination volume and the completing move is
  /// a rename instead of a cross-volume copy.
  ///
  /// Call after the download location changes. No-op before the first
  /// [ensureInitialized], which applies the current root itself. Tasks
  /// already running keep the staging path they started with.
  Future<void> applyStagingDirectory() async {
    if (_initFuture == null) return;
    await _initFuture;
    final stagingPath = await _resolveStagingPath();
    if (stagingPath == null) return;
    await FileDownloader().configure(
      androidConfig: [(Config.tempFilePath, stagingPath)],
      desktopConfig: [(Config.tempFilePath, stagingPath)],
    );
  }

  /// Null when staging can't be resolved (e.g. the root is unwritable), so
  /// the plugin falls back to its default staging rather than downloads
  /// breaking outright.
  Future<String?> _resolveStagingPath() async {
    if (!_usesConfiguredStaging) return null;
    try {
      return (await GetIt.instance<StoragePathService>().getStagingDir()).path;
    } catch (_) {
      return null;
    }
  }

  Future<void> _initialize() async {
    final maxConcurrent = _maxConcurrentDownloads;
    // Staged files must share the destination volume so the completing move
    // is a rename (see applyStagingDirectory).
    final stagingPath = await _resolveStagingPath();
    await FileDownloader().configure(
      globalConfig: [
        // Mirrors the app-level scheduler so native tasks cannot exceed the
        // user's selected maximum when the app is suspended or restarted.
        (Config.holdingQueue, (maxConcurrent, null, null)),
      ],
      androidConfig: [
        // Long downloads (notably server transcodes, which can't pause and
        // resume) must escape WorkManager's 9-minute background work limit.
        (Config.runInForeground, Config.always),
        // Fallback staging choice. tempFilePath takes precedence when set.
        (Config.useCacheDir, Config.whenAble),
        if (stagingPath != null) (Config.tempFilePath, stagingPath),
      ],
      iOSConfig: [
        // Transcoded downloads run at server encode speed and can exceed the
        // default 4h background URLSession resource timeout.
        (Config.resourceTimeout, const Duration(hours: 8)),
        // The documents volume is the download destination on iOS, so the
        // plugin's own check measures the right filesystem there. Desktop and
        // Android are covered by the preflight in DownloadService instead.
        (Config.checkAvailableSpace, 512),
      ],
      desktopConfig: [
        // Matches the legacy engine's accept-any-certificate behavior for
        // dev servers. The plugin refuses this in release mode, where bad-cert
        // servers instead fall back to the legacy engine.
        if (kDebugMode) (Config.bypassTLSCertificateValidation, true),
        if (stagingPath != null) (Config.tempFilePath, stagingPath),
        ..._mtlsConfig(),
      ],
    );
    _configuredMaxConcurrentDownloads = maxConcurrent;

    // Read once at start-up: a language change applies to the plugin's
    // notifications from the next launch.
    final l10n = currentAppLocalizations();
    FileDownloader().configureNotificationForGroup(
      mediaGroup,
      running: TaskNotification(
        l10n.downloadNotificationRunning,
        // The plugin replaces its own tokens when it posts the notification.
        // iOS posts one banner when the transfer starts and never updates
        // it, and fills the progress tokens with blanks, so it only gets
        // the name.
        PlatformDetection.isIOS
            ? '{displayName}'
            : l10n.downloadNotificationTransfer(
                '{displayName}',
                '{progress}',
                '{timeRemaining}',
              ),
      ),
      complete: null,
      error: TaskNotification(
        l10n.downloadNotificationFailedTitle,
        '{displayName}',
      ),
      // One notification per running transfer, capped by the concurrency
      // limit. A group notification would be a single card, but the plugin
      // only refreshes it on status changes and its bar counts finished
      // tasks rather than bytes, so a lone episode sits at 0% until done.
      progressBar: true,
    );

    // Group callbacks take precedence over the global updates stream inside
    // the plugin. 9.6.0's transfer manager registers its own callback for a
    // group the moment its first task record is written and only chains to
    // a callback that already exists, so a stream listener stops hearing
    // from the group after the first update. Registering here, before
    // start(), makes ours the one it chains to.
    FileDownloader().registerCallbacks(
      group: mediaGroup,
      taskStatusCallback: _route,
      taskProgressCallback: _route,
    );

    await FileDownloader().start(
      // The plugin would revive tasks killed with the app five seconds in,
      // blind to whether the rest of the file still fits. DownloadService
      // checks first and calls [rescheduleKilledTasks] for the survivors.
      doRescheduleKilledTasks: false,
      autoCleanDatabase: true,
    );
  }

  /// Tasks the native engine still holds, across groups.
  Future<Set<Task>> nativeTasks() async =>
      (await FileDownloader().allTasks(allGroups: true)).toSet();

  /// Restarts tasks whose records outlived their native task. Records
  /// deleted beforehand stay dead.
  Future<void> rescheduleKilledTasks() async {
    if (!isSupported) return;
    try {
      if (PlatformDetection.isDesktop) {
        await _restartDesktopTasks();
      } else {
        await FileDownloader().rescheduleKilledTasks();
      }
    } catch (_) {}
  }

  /// Desktop transfers die with the app. A task paused on the way out, or one
  /// whose last attempt failed partway, has resume data and continues from its
  /// temp file. The rest start over, as the plugin's own reschedule does.
  Future<void> _restartDesktopTasks() async {
    final downloader = FileDownloader();
    final native = await nativeTasks();
    final records = await downloader.database.allRecords(group: mediaGroup);
    for (final record in records) {
      final task = record.task;
      if (task is! DownloadTask) continue;
      final restart = switch (record.status) {
        TaskStatus.paused => true,
        TaskStatus.enqueued ||
        TaskStatus.running ||
        TaskStatus.waitingToRetry => !native.contains(task),
        _ => false,
      };
      if (!restart || await downloader.resume(task)) continue;
      await downloader.database.deleteRecordWithId(task.taskId);
      await downloader.enqueue(task);
    }
  }

  /// Pauses the running media tasks that can resume, so the plugin saves their
  /// resume data before a desktop app quits. Desktop transfers run inside the
  /// app's process, and one killed mid-transfer starts over from byte 0.
  Future<void> pauseForExit() async {
    if (!PlatformDetection.isDesktop || _initFuture == null) return;
    try {
      final downloader = FileDownloader();
      final tasks = (await downloader.allTasks(group: mediaGroup))
          .whereType<DownloadTask>()
          .where((task) => task.allowPause);
      final pausing = <String>{};
      await Future.wait(
        tasks.map((task) async {
          // A task only knows it can resume once the server answers, so one
          // still waiting in the queue is left alone and starts fresh next
          // launch.
          final canResume = await downloader
              .taskCanResume(task)
              .timeout(
                const Duration(milliseconds: 300),
                onTimeout: () => false,
              );
          if (canResume && await downloader.pause(task)) {
            pausing.add(task.taskId);
          }
        }),
      );
      // The plugin stores the resume data before it marks the record paused.
      final deadline = DateTime.now().add(const Duration(seconds: 3));
      while (pausing.isNotEmpty && DateTime.now().isBefore(deadline)) {
        final records = await downloader.database.allRecords(group: mediaGroup);
        pausing.retainAll({
          for (final r in records)
            if (r.status == TaskStatus.running) r.taskId,
        });
        if (pausing.isNotEmpty) {
          await Future<void>.delayed(const Duration(milliseconds: 100));
        }
      }
    } catch (_) {}
  }

  void _route(TaskUpdate update) {
    if (update.task.group != mediaGroup) return;
    switch (update) {
      case TaskStatusUpdate():
        final handler = _statusHandler;
        if (handler == null) {
          _buffered.add(update);
        } else {
          handler(update);
        }
      case TaskProgressUpdate():
        // Progress is transient, so it's only delivered to a live handler.
        _progressHandler?.call(update);
    }
  }

  /// Routes media task events to [statusHandler]/[progressHandler] and replays
  /// any buffered status updates. Last attach wins: a previous handler pair is
  /// silently replaced, so a replaced DownloadService can't keep receiving
  /// events.
  void attach({
    required void Function(TaskStatusUpdate update) statusHandler,
    required void Function(TaskProgressUpdate update) progressHandler,
  }) {
    _statusHandler = statusHandler;
    _progressHandler = progressHandler;
    if (_buffered.isEmpty) return;
    final pending = List<TaskUpdate>.from(_buffered);
    _buffered.clear();
    for (final update in pending) {
      if (update is TaskStatusUpdate) statusHandler(update);
    }
  }

  /// Detaches the given handlers if they are still the active pair. Doesn't
  /// cancel any native tasks: in-flight downloads keep running and their
  /// events are buffered for the next attach.
  void detach({required void Function(TaskStatusUpdate update) statusHandler}) {
    if (_statusHandler == statusHandler) {
      _statusHandler = null;
      _progressHandler = null;
    }
  }
}
