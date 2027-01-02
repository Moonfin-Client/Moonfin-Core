import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../data/services/socket_handler.dart';
import '../../data/services/remote_command_queue.dart';
import '../../data/services/remote_volume_sender.dart';
import '../../l10n/app_localizations.dart';
import '../../util/platform_detection.dart';
import '../util/error_message.dart';
import 'adaptive/adaptive_dialog.dart';
import 'adaptive/adaptive_slider.dart';
import 'bounded_network_image.dart';
import 'overlay_sheet.dart';
import 'remote_search_sheet.dart';
import 'remote_navigation_pad.dart';
import 'seerr/seerr_text_field.dart';

// The media notification can ask for the sheet while it is already open, or
// before the route has built it.
bool _remoteControlOpening = false;
State? _openRemoteControlSheet;

void showRemoteControlDialog(
  BuildContext context, {
  String? initialSessionId,
}) {
  if (_remoteControlOpening || (_openRemoteControlSheet?.mounted ?? false)) {
    return;
  }
  _remoteControlOpening = true;
  showFocusRestoringModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => _RemoteControlSheet(initialSessionId: initialSessionId),
  ).whenComplete(() => _remoteControlOpening = false);
}

class _RemoteControlSheet extends StatefulWidget {
  const _RemoteControlSheet({this.initialSessionId});

  final String? initialSessionId;

  @override
  State<_RemoteControlSheet> createState() => _RemoteControlSheetState();
}

class _RemoteControlSheetState extends State<_RemoteControlSheet>
    with WidgetsBindingObserver {
  late final SessionApi _sessionApi;
  late final String? _userId;
  RemoteCommandQueue? _navigation;
  bool _suspended = false;
  List<Map<String, dynamic>> _sessions = [];
  bool _loading = true;
  bool _fetching = false;
  String? _error;
  Map<String, dynamic>? _selectedSession;
  bool _busy = false;
  Future<void>? _running;
  double? _seekPosition;
  double? _volume;
  String? _volumeSessionId;
  RemoteVolumeSender? _volumeSender;
  int _volumeRequest = 0;
  bool _volumeDragging = false;
  Timer? _volumeRefreshTimer;
  Timer? _volumeConfirmationTimer;
  Timer? _refreshTimer;
  StreamSubscription<ServerWebSocketMessage>? _socketSub;
  final _searchConnected = ValueNotifier<bool>(true);
  String? _searchSessionId;
  String? _searchDeviceId;
  bool _openingSearch = false;
  bool _appliedInitialSelection = false;

  @override
  void initState() {
    super.initState();
    _remoteControlOpening = false;
    _openRemoteControlSheet = this;
    _sessionApi = GetIt.instance<MediaServerClient>().sessionApi;
    _userId = GetIt.instance<MediaServerClient>().userId;
    WidgetsBinding.instance.addObserver(this);
    _load();
    _refreshTimer = Timer.periodic(
      const Duration(seconds: 5),
      (_) => _refresh(),
    );
    _socketSub = GetIt.instance<SocketHandler>().events.listen((event) {
      switch (event) {
        case SessionEndedMessage(:final sessionId):
          if (_searchSessionId == sessionId) _searchConnected.value = false;
          if (_selectedSession?['Id'] == sessionId) {
            _cancelNavigation();
            _cancelVolume();
            setState(() => _selectedSession = null);
          }
          _refresh();
        case PlayMessage():
        case PlaystateMessage():
        case GeneralCommandMessage():
          _refresh();
        default:
          break;
      }
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _cancelNavigation();
    _cancelVolume();
    _socketSub?.cancel();
    _refreshTimer?.cancel();
    _searchConnected.dispose();
    super.dispose();
  }

  void _cancelNavigation() {
    _navigation?.close();
    _navigation = null;
  }

  void _cancelVolume() {
    _volumeRefreshTimer?.cancel();
    _volumeRefreshTimer = null;
    _volumeConfirmationTimer?.cancel();
    _volumeConfirmationTimer = null;
    _volumeSender?.close();
    _volumeSender = null;
    _volumeRequest++;
    _volume = null;
    _volumeSessionId = null;
    _volumeDragging = false;
  }

  Future<void> _sendVolume(String command, {int? volume}) async {
    final session = _selectedSession;
    final id = session?['Id']?.toString();
    if (_suspended ||
        !_sameAccount ||
        session == null ||
        id == null ||
        !_supportsCommand(session, command)) {
      return;
    }
    final sender = _volumeSender ??= RemoteVolumeSender((name, level) async {
      final current = _selectedSession;
      if (_suspended ||
          !_sameAccount ||
          current == null ||
          current['Id']?.toString() != id ||
          current['DeviceId'] != session['DeviceId'] ||
          !_supportsCommand(current, name)) {
        throw StateError('Remote volume target is unavailable');
      }
      await _sessionApi.sendGeneralCommand(
        id,
        name,
        arguments: level == null ? null : {'Volume': '$level'},
      );
    });
    final request = ++_volumeRequest;
    _volumeRefreshTimer?.cancel();
    _volumeConfirmationTimer?.cancel();
    setState(() {
      _volume = volume?.toDouble();
      _volumeSessionId = id;
      _volumeDragging = false;
    });
    try {
      await sender.add(command, volume: volume);
      if (!mounted || request != _volumeRequest) return;
      if (volume != null) {
        // Older receivers only report every five seconds, so this bounds the
        // optimistic display without delaying or retrying the command. A
        // session that reports no level keeps ours, as it's the only number
        // either side knows.
        _volumeConfirmationTimer = Timer(const Duration(seconds: 6), () {
          if (!mounted || request != _volumeRequest) return;
          if (_selectedSession?['PlayState']?['VolumeLevel'] is num) {
            setState(_cancelVolume);
          } else {
            _volumeRefreshTimer?.cancel();
            _volumeRequest++;
          }
        });
      }
      _scheduleVolumeRefresh(request);
    } catch (error) {
      if (!mounted || request != _volumeRequest) return;
      setState(_cancelVolume);
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.remoteCommandFailed(describeError(error, l10n))),
        ),
      );
    }
  }

  void _scheduleVolumeRefresh(
    int request, {
    Duration delay = const Duration(milliseconds: 300),
  }) {
    _volumeRefreshTimer = Timer(delay, () async {
      if (!mounted || request != _volumeRequest) return;
      await _refresh();
      if (mounted && request == _volumeRequest && _volume != null) {
        _scheduleVolumeRefresh(request, delay: const Duration(seconds: 1));
      }
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.hidden ||
        state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached) {
      _suspended = true;
      _cancelNavigation();
      _cancelVolume();
    } else if (state == AppLifecycleState.resumed) {
      _suspended = false;
      unawaited(_refresh());
    }
  }

  bool get _sameAccount {
    if (!GetIt.instance.isRegistered<MediaServerClient>()) return false;
    final client = GetIt.instance<MediaServerClient>();
    return identical(client.sessionApi, _sessionApi) &&
        client.userId == _userId;
  }

  void _sendNavigation(String command) {
    final session = _selectedSession;
    final id = session?['Id']?.toString();
    if (_openingSearch ||
        _suspended ||
        !_sameAccount ||
        session == null ||
        id == null ||
        !_supportsCommand(session, command)) {
      _cancelNavigation();
      return;
    }
    if (_navigation == null) {
      late final RemoteCommandQueue queue;
      queue = RemoteCommandQueue(
        send: (name) async {
          final current = _selectedSession;
          if (!_sameAccount ||
              current == null ||
              current['Id']?.toString() != id ||
              current['DeviceId'] != session['DeviceId'] ||
              !_supportsCommand(current, name)) {
            _cancelNavigation();
            return;
          }
          await _sessionApi.sendGeneralCommand(id, name);
        },
        onError: (error) {
          if (!mounted || !identical(_navigation, queue)) return;
          // Overflow can fail while a request is still in flight. Keep the
          // closed queue until it settles so a later tap can't overtake it.
          unawaited(
            queue.settled.then((_) {
              if (identical(_navigation, queue)) _navigation = null;
            }),
          );
          final l10n = AppLocalizations.of(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                l10n.remoteCommandFailed(describeError(error, l10n)),
              ),
            ),
          );
        },
      );
      _navigation = queue;
    }
    _navigation!.add(command);
  }

  Future<void> _load() async {
    if (_fetching) return;
    _fetching = true;
    final volumeRequest = _volumeRequest;
    try {
      final client = GetIt.instance<MediaServerClient>();
      if (!_sameAccount) {
        _cancelNavigation();
        _cancelVolume();
        _searchConnected.value = false;
        if (mounted) {
          setState(() {
            _sessions = [];
            _selectedSession = null;
            _loading = false;
          });
        }
        return;
      }
      List<Map<String, dynamic>> strictSessions = const [];
      Object? strictError;
      try {
        strictSessions = await _sessionApi.getSessions(
          controllableByUserId: client.userId,
        );
      } catch (e) {
        strictError = e;
      }

      List<Map<String, dynamic>> fallbackSessions = const [];
      if (strictSessions.isEmpty) {
        try {
          fallbackSessions = await _sessionApi.getSessions();
        } catch (_) {
          // Both failing is an outage, not an empty list.
          if (strictError != null) rethrow;
        }
      }

      final sessions = _mergeUniqueSessions([
        ...strictSessions,
        ...fallbackSessions,
      ]);
      if (!mounted) return;
      if (!_sameAccount) {
        _cancelNavigation();
        _cancelVolume();
        _searchConnected.value = false;
        setState(() {
          _sessions = [];
          _selectedSession = null;
          _loading = false;
        });
        return;
      }
      final selfDeviceId = client.deviceInfo.id;
      final controllable = sessions.where((s) {
        final deviceId = s['DeviceId']?.toString();
        if (deviceId != null && deviceId == selfDeviceId) {
          return false;
        }

        return _isPotentiallyControllable(s);
      }).toList();
      if (_searchSessionId != null) {
        _searchConnected.value =
            identical(client.sessionApi, _sessionApi) &&
            controllable.any(
              (s) =>
                  s['Id']?.toString() == _searchSessionId &&
                  s['DeviceId']?.toString() == _searchDeviceId,
            );
      }
      setState(() {
        _sessions = controllable;
        _loading = false;
        _error = null;
        if (_selectedSession != null) {
          final id = _selectedSession!['Id'];
          final deviceId = _selectedSession!['DeviceId'];
          _selectedSession = controllable
              .cast<Map<String, dynamic>?>()
              .firstWhere(
                (s) => s?['Id'] == id && s?['DeviceId'] == deviceId,
                orElse: () => null,
              );
          if (_selectedSession == null) {
            _cancelNavigation();
            _cancelVolume();
          }
          // A drag held while the session could seek can't be sent now.
          if (_selectedSession == null ||
              !_supportsPlayState(_selectedSession!, 'Seek')) {
            _seekPosition = null;
          }
        }
        if (!_appliedInitialSelection && widget.initialSessionId != null) {
          final initialSession = controllable
              .where((s) => s['Id']?.toString() == widget.initialSessionId)
              .firstOrNull;
          if (initialSession != null) {
            _appliedInitialSelection = true;
            _selectedSession ??= initialSession;
          }
        }
        _reconcileVolume(volumeRequest);
      });
    } catch (e) {
      if (!mounted) return;
      _cancelNavigation();
      _cancelVolume();
      if (_searchSessionId != null) _searchConnected.value = false;
      setState(() {
        _error = describeError(e, AppLocalizations.of(context));
        _loading = false;
      });
    } finally {
      _fetching = false;
    }
  }

  List<Map<String, dynamic>> _mergeUniqueSessions(
    List<Map<String, dynamic>> sessions,
  ) {
    final byId = <String, Map<String, dynamic>>{};
    for (final session in sessions) {
      final id = session['Id']?.toString();
      if (id == null || id.isEmpty) {
        continue;
      }

      byId.putIfAbsent(id, () => session);
    }

    return byId.values.toList();
  }

  bool _isPotentiallyControllable(Map<String, dynamic> session) {
    final supportsRemote = session['SupportsRemoteControl'];
    if (supportsRemote is bool && supportsRemote) {
      return true;
    }

    final supportsMedia = session['SupportsMediaControl'];
    if (supportsMedia is bool && supportsMedia) {
      return true;
    }

    final capabilities = session['Capabilities'];
    final commands =
        session['SupportedCommands'] ??
        (capabilities is Map ? capabilities['SupportedCommands'] : null);
    if (commands is List) {
      return commands.whereType<String>().isNotEmpty;
    }

    return false;
  }

  Future<void> _refresh() async {
    if (_fetching) return;
    await _load();
  }

  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    final done = Completer<void>();
    _running = done.future;
    setState(() => _busy = true);
    try {
      await action();
      await Future.delayed(const Duration(milliseconds: 300));
      await _refresh();
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.remoteCommandFailed(describeError(e, l10n))),
            backgroundColor: Theme.of(context).colorScheme.error,
          ),
        );
      }
    } finally {
      done.complete();
      if (mounted) setState(() => _busy = false);
    }
  }

  /// Waits for the command in flight, so a message written meanwhile is sent
  /// after it rather than dropped.
  Future<void> _whenIdle() async {
    while (_busy && mounted) {
      await _running;
    }
  }

  Future<void> _sendPlayState(String command, {int? seekTicks}) {
    final id = _selectedSession?['Id']?.toString();
    if (id == null) return Future.value();
    return _run(
      () => _sessionApi.sendPlayStateCommand(
        id,
        command,
        seekPositionTicks: seekTicks,
      ),
    );
  }

  Future<void> _showSendMessageDialog() async {
    final id = _selectedSession?['Id']?.toString();
    if (id == null) return;
    final text = await showFocusRestoringDialog<String>(
      context: context,
      builder: (_) => const _MessageComposer(),
    );
    if (!mounted || !_sameAccount || text == null || text.isEmpty) return;
    await _whenIdle();
    if (!mounted || !_sameAccount) return;
    await _run(() => _sessionApi.sendMessage(id, text, timeoutMs: 5000));
  }

  Future<void> _confirmTerminate() async {
    final id = _selectedSession?['Id']?.toString();
    if (id == null) return;
    final l10n = AppLocalizations.of(context);
    final confirmed = await showFocusRestoringDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog.adaptive(
        title: Text(l10n.remoteTerminateSessionTitle),
        content: Text(l10n.remoteTerminateSessionMessage),
        actions: [
          adaptiveDialogAction(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            key: const ValueKey('remote-Terminate-confirm'),
            autofocus: true,
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.remoteTerminateSession),
          ),
        ],
      ),
    );
    if (!mounted || !_sameAccount || confirmed != true) return;
    await _whenIdle();
    if (!mounted || !_sameAccount) return;
    await _run(() => _sessionApi.terminateSession(id));
  }

  /// Sets the volume of a session whose server never reports it, starting
  /// from the middle as nothing better is known.
  void _showVolumeDialog() {
    var volume = 50.0;
    final l10n = AppLocalizations.of(context);
    showFocusRestoringDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setInner) => AlertDialog.adaptive(
          title: Text(l10n.adminSetVolume),
          content: adaptiveSlider(
            value: volume,
            min: 0,
            max: 100,
            divisions: 100,
            label: '${volume.round()}%',
            onChanged: (v) => setInner(() => volume = v),
          ),
          actions: [
            adaptiveDialogAction(
              onPressed: () => Navigator.pop(ctx),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(ctx);
                _sendVolume('SetVolume', volume: volume.round());
              },
              child: Text(l10n.set),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openSearch() async {
    final session = _selectedSession;
    final id = session?['Id']?.toString();
    if (_openingSearch || session == null || id == null) return;
    _openingSearch = true;
    try {
      final navigation = _navigation;
      _cancelNavigation();
      await navigation?.settled;
      if (!mounted ||
          _suspended ||
          !_sameAccount ||
          _selectedSession?['Id']?.toString() != id ||
          _selectedSession?['DeviceId'] != session['DeviceId']) {
        return;
      }
      _searchSessionId = id;
      _searchDeviceId = session['DeviceId']?.toString();
      _searchConnected.value = true;
      await showFocusRestoringModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        builder: (_) => RemoteSearchSheet(
          sessionApi: _sessionApi,
          sessionId: id,
          deviceName:
              session['DeviceName']?.toString() ??
              session['Client']?.toString() ??
              '',
          // Moonfin's receivers replace the phrase. Others may insert text,
          // so leave their SendString as an explicit one-shot send.
          liveUpdates: (session['Client']?.toString() ?? '')
              .toLowerCase()
              .contains('moonfin'),
          connected: _searchConnected,
        ),
      );
    } finally {
      _openingSearch = false;
      _searchSessionId = null;
      _searchDeviceId = null;
    }
  }

  /// A successful command POST doesn't mean Sessions has its new volume yet.
  void _reconcileVolume(int request) {
    final held = _volume;
    if (held == null) return;

    final currentId = _selectedSession?['Id']?.toString();
    if (currentId == null || currentId != _volumeSessionId) {
      _cancelVolume();
      return;
    }
    final reported = _selectedSession?['PlayState']?['VolumeLevel'];
    if (request == _volumeRequest &&
        !_volumeDragging &&
        !(_volumeSender?.isSending ?? false) &&
        reported is num &&
        reported.round() == held.round()) {
      _cancelVolume();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.85,
      minChildSize: 0.3,
      maxChildSize: 0.95,
      builder: (context, scrollController) => Container(
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 10),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: theme.colorScheme.outlineVariant,
                borderRadius: AppRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Row(
                children: [
                  Icon(
                    Icons.settings_remote_rounded,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    l10n.remoteControlTitle,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  if (_busy)
                    const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: _loading
                  ? const Center(child: CircularProgressIndicator())
                  : _error != null
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            l10n.remoteFailedToLoadSessions,
                            style: theme.textTheme.bodySmall,
                          ),
                          const SizedBox(height: 8),
                          TextButton(onPressed: _load, child: Text(l10n.retry)),
                        ],
                      ),
                    )
                  : _sessions.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.devices_other,
                            size: 48,
                            color: theme.colorScheme.outline,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            l10n.remoteNoSessions,
                            style: theme.textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            l10n.remoteStartPlayback,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.outline,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView(
                      controller: scrollController,
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                      children: [
                        ..._sessions.map(_buildSessionTile),
                        if (_selectedSession != null) ...[
                          const SizedBox(height: 16),
                          ..._buildControls(theme),
                        ],
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSessionTile(Map<String, dynamic> session) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final sessionId = session['Id']?.toString();
    final isSelected = _selectedSession?['Id'] == sessionId;
    final userName = session['UserName'] as String? ?? l10n.unknownUser;
    final client = session['Client'] as String? ?? '';
    final device = session['DeviceName'] as String? ?? '';
    final nowPlaying = session['NowPlayingItem'] as Map<String, dynamic>?;
    final playState = session['PlayState'] as Map<String, dynamic>?;
    final isPaused = playState?['IsPaused'] as bool? ?? false;
    final runTimeTicks = (nowPlaying?['RunTimeTicks'] as num?)?.toDouble() ?? 0;
    final positionTicks =
        (playState?['PositionTicks'] as num?)?.toDouble() ?? 0;
    final progress = (nowPlaying != null && runTimeTicks > 0)
        ? (positionTicks / runTimeTicks).clamp(0.0, 1.0)
        : null;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: isSelected
            ? theme.colorScheme.primaryContainer.withValues(alpha: 0.35)
            : theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
        borderRadius: AppRadius.circular(14),
        child: InkWell(
          borderRadius: AppRadius.circular(14),
          onTap: () => setState(() {
            _cancelNavigation();
            _cancelVolume();
            _appliedInitialSelection = true;
            _selectedSession = isSelected ? null : session;
            // Another device has its own volume and position, so what was held
            // for the last one doesn't carry over.
            _volume = null;
            _volumeSessionId = null;
            _seekPosition = null;
          }),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: AppRadius.circular(14),
              border: Border.all(
                color: isSelected
                    ? theme.colorScheme.primary.withValues(alpha: 0.6)
                    : theme.colorScheme.outlineVariant.withValues(alpha: 0.4),
                width: isSelected ? 1.5 : 1,
              ),
            ),
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundColor: theme.colorScheme.primaryContainer,
                      child: Text(
                        userName.isNotEmpty ? userName[0].toUpperCase() : '?',
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: theme.colorScheme.onPrimaryContainer,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  userName,
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              const SizedBox(width: 6),
                              _platformIcon(client, theme),
                            ],
                          ),
                          Text(
                            nowPlaying != null
                                ? (nowPlaying['Name'] as String? ??
                                      l10n.unknownItem)
                                : '$client · $device',
                            style: theme.textTheme.bodySmall,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ],
                      ),
                    ),
                    if (nowPlaying != null)
                      Icon(
                        isPaused
                            ? Icons.pause_circle_filled
                            : Icons.play_circle_filled,
                        size: 20,
                        color: isPaused
                            ? theme.colorScheme.outline
                            : theme.colorScheme.primary,
                      ),
                    if (isSelected)
                      Padding(
                        padding: const EdgeInsets.only(left: 6),
                        child: Icon(
                          Icons.check_circle,
                          size: 18,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                  ],
                ),
                if (progress != null) ...[
                  const SizedBox(height: 6),
                  Padding(
                    padding: const EdgeInsets.only(left: 42),
                    child: ClipRRect(
                      borderRadius: AppRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 3,
                        backgroundColor:
                            theme.colorScheme.surfaceContainerHighest,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildControls(ThemeData theme) {
    final l10n = AppLocalizations.of(context);
    final session = _selectedSession!;
    final nowPlaying = session['NowPlayingItem'] as Map<String, dynamic>?;
    final playState = session['PlayState'] as Map<String, dynamic>?;
    final isPaused = playState?['IsPaused'] as bool? ?? false;
    final isMuted = playState?['IsMuted'] as bool? ?? false;
    final positionTicks = (playState?['PositionTicks'] as num?)?.toInt();
    final runtimeTicks = (nowPlaying?['RunTimeTicks'] as num?)?.toInt();
    final volumeLevel = (playState?['VolumeLevel'] as num?)?.toDouble();
    final supportsSetVolume = _supportsCommand(session, 'SetVolume');
    final navigation = <Widget>[
      if ([
        'MoveUp',
        'MoveDown',
        'MoveLeft',
        'MoveRight',
        'Select',
      ].any((command) => _supportsCommand(session, command)))
        RemoteNavigationPad(
          supports: (command) => _supportsCommand(session, command),
          onCommand: _sendNavigation,
        ),
      Wrap(
        alignment: WrapAlignment.center,
        spacing: 12,
        children: [
          if (_supportsCommand(session, 'Back'))
            TextButton.icon(
              key: const ValueKey('remote-Back'),
              onPressed: () => _sendNavigation('Back'),
              icon: const Icon(Icons.arrow_back_rounded),
              label: Text(l10n.back),
            ),
          if (_supportsCommand(session, 'GoHome'))
            TextButton.icon(
              key: const ValueKey('remote-GoHome'),
              onPressed: () => _sendNavigation('GoHome'),
              icon: const Icon(Icons.home_outlined),
              label: Text(l10n.home),
            ),
          if (_supportsCommand(session, 'GoToSearch') &&
              _supportsCommand(session, 'SendString'))
            TextButton.icon(
              onPressed: _openSearch,
              icon: const Icon(Icons.search),
              label: Text(l10n.search),
            ),
        ],
      ),
    ];

    if (nowPlaying == null) {
      return [
        ...navigation,
        // These receivers use TV system volume independently of playback.
        // General session capabilities alone can't tell system volume apart
        // from a Core client's player-only volume or provide a fresh idle level.
        if (const {
          'moonfin for webos',
          'moonfin for tizen',
        }.contains(session['Client']?.toString().toLowerCase()))
          _buildIdleVolume(session, l10n),
        // A server that never reports volume (Silo) still gets its one-shot
        // setter, receiver or not.
        if (supportsSetVolume &&
            playState?[sessionReportsVolumeKey] == false)
          Center(
            child: _ControlButton(
              key: const ValueKey('remote-SetVolume'),
              icon: Icons.tune_rounded,
              label: l10n.adminSetVolume,
              onTap: _showVolumeDialog,
            ),
          ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 28),
          child: Center(
            child: Column(
              children: [
                Icon(Icons.tv_off, size: 40, color: theme.colorScheme.outline),
                const SizedBox(height: 8),
                Text(
                  l10n.remoteNothingPlaying,
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
        ..._buildSessionActions(
          theme,
          l10n,
          session,
          // A session that lists no playstate commands is offered Stop only
          // while something plays.
          canStop:
              session[sessionPlaystateCommandsKey] is List &&
              _supportsPlayState(session, 'Stop'),
        ),
      ];
    }

    return [
      ...navigation,
      _buildNowPlayingCard(
        theme,
        nowPlaying,
        positionTicks,
        runtimeTicks,
        canSeek: _supportsPlayState(session, 'Seek'),
      ),
      const SizedBox(height: 18),
      ?_buildTransportRow(theme, session, isPaused),
      const SizedBox(height: 18),
      _buildVolumeRow(theme, l10n, isMuted, volumeLevel, supportsSetVolume),
      const SizedBox(height: 14),
      ..._buildSessionActions(
        theme,
        l10n,
        session,
        canStop: _supportsPlayState(session, 'Stop'),
      ),
    ];
  }

  /// Message, Stop and Terminate, the actions that don't need anything to be
  /// playing.
  List<Widget> _buildSessionActions(
    ThemeData theme,
    AppLocalizations l10n,
    Map<String, dynamic> session, {
    required bool canStop,
  }) {
    final canTerminate = session[sessionCanTerminateKey] == true;
    return [
      if (_supportsCommand(session, 'DisplayMessage')) ...[
        Center(
          child: _ControlButton(
            key: const ValueKey('remote-DisplayMessage'),
            icon: Icons.message_outlined,
            label: l10n.adminSendMessage,
            onTap: _busy ? null : _showSendMessageDialog,
          ),
        ),
        const SizedBox(height: 14),
      ],
      if (canStop || canTerminate)
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 12,
          runSpacing: 8,
          children: [
            if (canStop) _buildStopButton(theme, l10n),
            if (canTerminate) _buildTerminateButton(theme, l10n),
          ],
        ),
    ];
  }

  Widget _buildTerminateButton(ThemeData theme, AppLocalizations l10n) {
    return TextButton.icon(
      key: const ValueKey('remote-Terminate'),
      onPressed: _confirmTerminate,
      icon: const Icon(Icons.power_settings_new_rounded, size: 18),
      label: Text(l10n.remoteTerminateSession),
      style: TextButton.styleFrom(
        foregroundColor: theme.colorScheme.error,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.circular(12),
          side: BorderSide(
            color: theme.colorScheme.error.withValues(alpha: 0.4),
          ),
        ),
      ),
    );
  }

  Widget _buildIdleVolume(Map<String, dynamic> session, AppLocalizations l10n) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 16,
      children: [
        if (_supportsCommand(session, 'VolumeDown'))
          IconButton(
            tooltip: l10n.sessionVolumeDown,
            onPressed: () => _sendVolume('VolumeDown'),
            icon: const Icon(Icons.volume_down_rounded),
          ),
        if (_supportsCommand(session, 'ToggleMute'))
          IconButton(
            tooltip: l10n.shortcutMute,
            onPressed: () => _sendVolume('ToggleMute'),
            icon: const Icon(Icons.volume_off_outlined),
          ),
        if (_supportsCommand(session, 'VolumeUp'))
          IconButton(
            tooltip: l10n.sessionVolumeUp,
            onPressed: () => _sendVolume('VolumeUp'),
            icon: const Icon(Icons.volume_up_rounded),
          ),
      ],
    );
  }

  Widget _buildNowPlayingCard(
    ThemeData theme,
    Map<String, dynamic> nowPlaying,
    int? positionTicks,
    int? runtimeTicks, {
    required bool canSeek,
  }) {
    final title = nowPlaying['Name'] as String? ?? '';
    final series = nowPlaying['SeriesName'] as String?;
    final year = (nowPlaying['ProductionYear'] as num?)?.toInt();
    final subtitle = series ?? (year != null ? '$year' : null);
    final posterUrl = _posterUrlFor(nowPlaying);
    final hasSeek =
        positionTicks != null && runtimeTicks != null && runtimeTicks > 0;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.4),
        borderRadius: AppRadius.circular(16),
        border: Border.fromBorderSide(ThemeRegistry.active.borders.chipBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: AppRadius.circular(8),
            child: SizedBox(
              width: 56,
              height: 84,
              child: posterUrl == null
                  ? _posterPlaceholder(theme)
                  : BoundedNetworkImage(
                      imageUrl: posterUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => _posterPlaceholder(theme),
                    ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.outline,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                const SizedBox(height: 10),
                if (hasSeek)
                  _buildSeekBar(
                    theme,
                    positionTicks,
                    runtimeTicks,
                    canSeek: canSeek,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _posterPlaceholder(ThemeData theme) {
    return Container(
      color: theme.colorScheme.surfaceContainerHighest,
      alignment: Alignment.center,
      child: Icon(
        Icons.movie_outlined,
        color: theme.colorScheme.outline,
        size: 24,
      ),
    );
  }

  Widget _buildSeekBar(
    ThemeData theme,
    int positionTicks,
    int runtimeTicks, {
    required bool canSeek,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: 3,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
            padding: EdgeInsets.zero,
          ),
          child: Slider(
            value:
                ((canSeek ? _seekPosition : null) ??
                        positionTicks / runtimeTicks)
                    .clamp(0.0, 1.0),
            onChanged: canSeek
                ? (v) => setState(() => _seekPosition = v)
                : null,
            onChangeEnd: canSeek
                ? (v) {
                    final target = (v * runtimeTicks).round();
                    _seekPosition = null;
                    _sendPlayState('Seek', seekTicks: target);
                  }
                : null,
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _ticksToTime(positionTicks),
              style: theme.textTheme.labelSmall,
            ),
            Text(_ticksToTime(runtimeTicks), style: theme.textTheme.labelSmall),
          ],
        ),
      ],
    );
  }

  /// The transport buttons [session] takes, or null when it takes none.
  Widget? _buildTransportRow(
    ThemeData theme,
    Map<String, dynamic> session,
    bool isPaused,
  ) {
    bool supports(String command) => _supportsPlayState(session, command);
    // A server without a toggle takes pause and resume on their own.
    final playPause = supports('PlayPause')
        ? 'PlayPause'
        : isPaused
        ? (supports('Unpause') ? 'Unpause' : null)
        : (supports('Pause') ? 'Pause' : null);
    final buttons = <Widget>[
      if (supports('PreviousTrack'))
        _TransportButton(
          icon: Icons.skip_previous_rounded,
          onTap: () => _sendPlayState('PreviousTrack'),
        ),
      if (supports('Rewind'))
        _TransportButton(
          icon: Icons.replay_10_rounded,
          onTap: () => _sendPlayState('Rewind'),
        ),
      if (playPause != null)
        _PrimaryTransportButton(
          icon: isPaused ? Icons.play_arrow_rounded : Icons.pause_rounded,
          onTap: () => _sendPlayState(playPause),
        ),
      if (supports('FastForward'))
        _TransportButton(
          icon: Icons.forward_10_rounded,
          onTap: () => _sendPlayState('FastForward'),
        ),
      if (supports('NextTrack'))
        _TransportButton(
          icon: Icons.skip_next_rounded,
          onTap: () => _sendPlayState('NextTrack'),
        ),
    ];
    if (buttons.isEmpty) return null;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (final (i, button) in buttons.indexed) ...[
          if (i > 0) const SizedBox(width: 18),
          button,
        ],
      ],
    );
  }

  Widget _buildVolumeRow(
    ThemeData theme,
    AppLocalizations l10n,
    bool isMuted,
    double? volumeLevel,
    bool supportsSetVolume,
  ) {
    final session = _selectedSession!;
    final mute = isMuted ? 'Unmute' : 'Mute';
    final muteCommand = _supportsCommand(session, mute)
        ? mute
        : _supportsCommand(session, 'ToggleMute')
        ? 'ToggleMute'
        : null;
    // A session whose server never reports volume gets a one-shot setter
    // rather than a slider showing a level nobody knows.
    final setVolumeOnce =
        supportsSetVolume &&
        volumeLevel == null &&
        session['PlayState']?[sessionReportsVolumeKey] == false;
    if (!supportsSetVolume || setVolumeOnce) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (muteCommand != null)
            _ControlButton(
              icon: isMuted
                  ? Icons.volume_off_rounded
                  : Icons.volume_up_rounded,
              label: isMuted ? l10n.unmute : l10n.mute,
              onTap: () => _sendVolume(muteCommand),
            ),
          const SizedBox(width: 8),
          if (_supportsCommand(session, 'VolumeDown'))
            _ControlButton(
              icon: Icons.volume_down_rounded,
              label: l10n.sessionVolumeDown,
              onTap: () => _sendVolume('VolumeDown'),
            ),
          const SizedBox(width: 8),
          if (_supportsCommand(session, 'VolumeUp'))
            _ControlButton(
              icon: Icons.volume_up_rounded,
              label: l10n.sessionVolumeUp,
              onTap: () => _sendVolume('VolumeUp'),
            ),
          if (setVolumeOnce) ...[
            const SizedBox(width: 8),
            _ControlButton(
              key: const ValueKey('remote-SetVolume'),
              icon: Icons.tune_rounded,
              label: l10n.adminSetVolume,
              onTap: _showVolumeDialog,
            ),
          ],
        ],
      );
    }

    final value = (_volume ?? volumeLevel ?? 100).clamp(0.0, 100.0);
    final IconData volumeIcon;
    if (isMuted || value == 0) {
      volumeIcon = Icons.volume_off_rounded;
    } else if (value < 50) {
      volumeIcon = Icons.volume_down_rounded;
    } else {
      volumeIcon = Icons.volume_up_rounded;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: AppRadius.circular(14),
        border: Border.fromBorderSide(ThemeRegistry.active.borders.chipBorder),
      ),
      child: Row(
        children: [
          IconButton(
            visualDensity: VisualDensity.compact,
            icon: Icon(volumeIcon),
            color: theme.colorScheme.onSurfaceVariant,
            tooltip: isMuted ? l10n.unmute : l10n.mute,
            onPressed: muteCommand == null
                ? null
                : () => _sendVolume(muteCommand),
          ),
          Expanded(
            child: SliderTheme(
              data: SliderTheme.of(context).copyWith(
                trackHeight: 3,
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
              ),
              child: Slider(
                min: 0,
                max: 100,
                value: value,
                onChanged: (v) => setState(() {
                  if (!_volumeDragging) {
                    _volumeRequest++;
                    _volumeRefreshTimer?.cancel();
                    _volumeConfirmationTimer?.cancel();
                  }
                  _volume = v;
                  _volumeSessionId = _selectedSession?['Id']?.toString();
                  _volumeDragging = true;
                }),
                onChangeEnd: (v) {
                  _sendVolume('SetVolume', volume: v.round());
                },
              ),
            ),
          ),
          SizedBox(
            width: 36,
            child: Text(
              '${value.round()}%',
              textAlign: TextAlign.end,
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStopButton(ThemeData theme, AppLocalizations l10n) {
    return Center(
      child: TextButton.icon(
        key: const ValueKey('remote-Stop'),
        onPressed: () => _sendPlayState('Stop'),
        icon: const Icon(Icons.stop_rounded, size: 18),
        label: Text(l10n.stop),
        style: TextButton.styleFrom(
          foregroundColor: theme.colorScheme.error,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          shape: RoundedRectangleBorder(
            borderRadius: AppRadius.circular(12),
            side: BorderSide(
              color: theme.colorScheme.error.withValues(alpha: 0.4),
            ),
          ),
        ),
      ),
    );
  }

  String _ticksToTime(int ticks) {
    final duration = Duration(microseconds: ticks ~/ 10);
    final h = duration.inHours;
    final m = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return h > 0 ? '$h:$m:$s' : '$m:$s';
  }

  /// Whether [session] takes the playstate [command]. A server that doesn't
  /// list them ([sessionPlaystateCommandsKey]) is offered every one.
  bool _supportsPlayState(Map<String, dynamic> session, String command) {
    final commands = session[sessionPlaystateCommandsKey];
    return commands is! List || commands.whereType<String>().contains(command);
  }

  bool _supportsCommand(Map<String, dynamic> session, String command) {
    final capabilities = session['Capabilities'];
    final commands =
        session['SupportedCommands'] ??
        (capabilities is Map ? capabilities['SupportedCommands'] : null);
    return commands is List && commands.whereType<String>().contains(command);
  }

  String? _posterUrlFor(Map<String, dynamic> nowPlaying) {
    final client = GetIt.instance<MediaServerClient>();
    final url = nowPlaying[sessionNowPlayingImageUrlKey];
    // Only the signed-in server's own artwork is loaded.
    if (url is String && url.isNotEmpty) {
      return _sameOrigin(url, client.baseUrl) ? url : null;
    }
    final id = nowPlaying['Id']?.toString();
    if (id == null || id.isEmpty) return null;
    return client.imageApi.getPrimaryImageUrl(id, maxHeight: 300);
  }

  static bool _sameOrigin(String url, String baseUrl) {
    final a = Uri.tryParse(url);
    final b = Uri.tryParse(baseUrl);
    return a != null &&
        b != null &&
        a.hasScheme &&
        a.scheme == b.scheme &&
        a.host.toLowerCase() == b.host.toLowerCase() &&
        a.port == b.port;
  }

  Widget _platformIcon(String client, ThemeData theme) {
    final lc = client.toLowerCase();
    final IconData icon;
    if (lc.contains('android tv') ||
        lc.contains('fire tv') ||
        lc.contains('apple tv') ||
        lc.contains('roku')) {
      icon = Icons.tv;
    } else if (lc.contains('android')) {
      icon = Icons.android;
    } else if (lc.contains('ios') ||
        lc.contains('iphone') ||
        lc.contains('ipad') ||
        lc.contains('apple')) {
      icon = Icons.phone_iphone;
    } else if (lc.contains('web') || lc.contains('browser')) {
      icon = Icons.language;
    } else {
      icon = Icons.devices_other;
    }
    return Icon(icon, size: 13, color: theme.colorScheme.onSurfaceVariant);
  }
}

/// Asks for a message to show on another device, and returns its text.
class _MessageComposer extends StatefulWidget {
  const _MessageComposer();

  @override
  State<_MessageComposer> createState() => _MessageComposerState();
}

class _MessageComposerState extends State<_MessageComposer> {
  final _controller = TextEditingController();
  final _tvFocusNode = FocusNode(debugLabel: 'remote-message-text');
  final _sendFocusNode = FocusNode(debugLabel: 'remote-message-send');

  @override
  void initState() {
    super.initState();
    if (PlatformDetection.isTV) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _tvFocusNode.requestFocus();
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _tvFocusNode.dispose();
    _sendFocusNode.dispose();
    super.dispose();
  }

  void _send() => Navigator.pop(context, _controller.text.trim());

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog.adaptive(
      title: Text(l10n.adminSendMessage),
      // On TV the field opens the on-screen keyboard on select and lets the
      // D-pad move on to Send. The keyboard reports a submit when it is
      // dismissed too, so that only moves focus to Send: a draft goes out
      // only when Send is pressed.
      content: PlatformDetection.isTV
          ? SeerrTextField(
              key: const ValueKey('remote-message-text'),
              controller: _controller,
              hint: l10n.adminMessageTextHint,
              focusNode: _tvFocusNode,
              onSubmitted: (_) => _sendFocusNode.requestFocus(),
            )
          : TextField(
              key: const ValueKey('remote-message-text'),
              controller: _controller,
              autofocus: true,
              maxLines: 3,
              decoration: InputDecoration(hintText: l10n.adminMessageTextHint),
            ),
      actions: [
        adaptiveDialogAction(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          key: const ValueKey('remote-message-send'),
          focusNode: _sendFocusNode,
          onPressed: _send,
          child: Text(l10n.send),
        ),
      ],
    );
  }
}

class _ControlButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  const _ControlButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fg = onTap == null
        ? theme.colorScheme.onSurface.withValues(alpha: 0.38)
        : theme.colorScheme.onSurface;
    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 28, color: fg),
            const SizedBox(height: 2),
            Text(label, style: theme.textTheme.labelSmall?.copyWith(color: fg)),
          ],
        ),
      ),
    );
  }
}

class _TransportButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _TransportButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkResponse(
      onTap: onTap,
      radius: 28,
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: Icon(icon, size: 28, color: theme.colorScheme.onSurface),
      ),
    );
  }
}

class _PrimaryTransportButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _PrimaryTransportButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: theme.colorScheme.primary,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Icon(icon, size: 32, color: theme.colorScheme.onPrimary),
        ),
      ),
    );
  }
}
