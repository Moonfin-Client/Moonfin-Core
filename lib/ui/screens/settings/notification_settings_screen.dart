import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../data/repositories/seerr_repository.dart';
import '../../../data/repositories/user_views_repository.dart';
import '../../../data/services/local_notification_bootstrap.dart';
import '../../../data/services/plugin_sync_service.dart';
import '../../../data/services/push_messaging_service.dart';
import '../../../data/services/seerr/seerr_api_models.dart';
import '../../../data/services/server_messages_service.dart';
import '../../../l10n/app_localizations.dart';
import '../../../preference/seerr_preferences.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/platform_detection.dart';
import '../../../util/signed_in_server_features.dart';
import '../../widgets/adaptive/adaptive_list_section.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../../widgets/settings/clean_settings_typography.dart';
import '../../widgets/settings/preference_tiles.dart';
import '../../widgets/settings/settings_panel.dart';
import '../../widgets/settings/settings_section_header.dart';
import '../notifications/notification_history_screen.dart';
import 'settings_app_bar.dart';

/// Libraries new media can come from, so music and books aren't offered.
const _newMediaLibraryTypes = {'movies', 'tvshows', 'mixed', ''};

/// Quiet hours start and end on the half hour, which a remote can pick from a
/// list as easily as a finger.
final _quietHourTimes = [
  for (var minutes = 0; minutes < 24 * 60; minutes += 30)
    '${(minutes ~/ 60).toString().padLeft(2, '0')}:'
        '${(minutes % 60).toString().padLeft(2, '0')}',
];

/// What the server's alerts tell this user, in one place whether or not the
/// server has Seerr.
class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState
    extends State<NotificationSettingsScreen> {
  final _sync = GetIt.instance<PluginSyncService>();
  final _seerr = GetIt.instance<SeerrPreferences>();
  final _prefs = GetIt.instance<UserPreferences>();
  final _messages = GetIt.instance.isRegistered<ServerMessagesService>()
      ? GetIt.instance<ServerMessagesService>()
      : null;
  final _push =
      PlatformDetection.isMobile &&
          GetIt.instance.isRegistered<PushMessagingService>()
      ? GetIt.instance<PushMessagingService>()
      : null;
  final _firstNode = FocusNode(debugLabel: 'notifications_new_media');

  // Made once, since each one keys on the signed-in user and a tile rebinds
  // whenever it gets a different instance.
  late final _newRequests = _seerr.notifyOnNewRequestsPref;
  late final _libraryAdded = _seerr.notifyOnLibraryAddedPref;
  late final _issues = _seerr.notifyOnIssuesPref;
  late final _newMedia = _seerr.notifyOnNewMediaPref;
  late final _recordings = _seerr.notifyOnRecordingsPref;
  late final _scope = _seerr.newMediaScopePref;
  late final _libraryIds = _seerr.newMediaLibraryIdsPref;
  late final _quietEnabled = _seerr.quietHoursEnabledPref;
  late final _quietStart = _seerr.quietHoursStartPref;
  late final _quietEnd = _seerr.quietHoursEndPref;

  Map<String, String> _libraries = const {};
  bool _canManageRequests = false;
  bool _sendingTest = false;

  // Moonbase for Plex sends no recording notifications.
  bool get _fullPlugin =>
      activeServerSupports((f) => f.supportsFullMoonfinPlugin);

  bool get _seerrShown =>
      _sync.pluginAvailable &&
      _sync.seerrEnabled &&
      _seerr.enabled &&
      (_fullPlugin || _sync.notificationCenter);

  @override
  void initState() {
    super.initState();
    _push?.addListener(_refresh);
    _messages?.addListener(_refresh);
    unawaited(_loadLibraries());
    unawaited(_loadCanManageRequests());
    final client = _client;
    if (client != null) unawaited(_messages?.refreshNotifications(client));
  }

  @override
  void dispose() {
    _push?.removeListener(_refresh);
    _messages?.removeListener(_refresh);
    _firstNode.dispose();
    super.dispose();
  }

  void _refresh() {
    if (mounted) setState(() {});
  }

  MediaServerClient? get _client =>
      GetIt.instance.isRegistered<MediaServerClient>()
      ? GetIt.instance<MediaServerClient>()
      : null;

  Future<void> _loadLibraries() async {
    try {
      final views = await GetIt.instance<UserViewsRepository>()
          .getAllViewsIncludingHidden();
      if (!mounted) return;
      setState(() {
        _libraries = {
          for (final view in views)
            if (_newMediaLibraryTypes.contains(view.collectionType))
              view.id: view.name,
        };
      });
    } catch (_) {}
  }

  Future<void> _loadCanManageRequests() async {
    if (!_seerrShown) return;
    try {
      final repo = await GetIt.instance.getAsync<SeerrRepository>();
      final user = await repo.getCurrentUser();
      if (!mounted) return;
      setState(
        () => _canManageRequests = user.hasPermission(
          SeerrPermission.manageRequests,
        ),
      );
    } catch (_) {}
  }

  /// Sends the one choice that changed, so admin defaults keep applying to the
  /// rest.
  Future<void> _changed(String serverKey, {bool turnedOn = false}) async {
    if (mounted) setState(() {});
    if (turnedOn) await _requestPermission();
    final client = _client;
    if (client == null) return;
    await _sync.pushNotificationPrefs(client, changed: {serverKey});
  }

  Future<void> _requestPermission() async {
    if (!PlatformDetection.isMobile) return;
    try {
      final plugin = LocalNotificationBootstrap.instance.plugin;
      if (PlatformDetection.isAndroid) {
        await plugin
            .resolvePlatformSpecificImplementation<
              AndroidFlutterLocalNotificationsPlugin
            >()
            ?.requestNotificationsPermission();
      } else if (PlatformDetection.isIOS) {
        await plugin
            .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin
            >()
            ?.requestPermissions(alert: true, badge: true, sound: true);
      }
    } catch (_) {}
  }

  Future<void> _sendTest() async {
    final client = _client;
    if (_sendingTest || client == null) return;
    setState(() => _sendingTest = true);
    try {
      final result = await _sync.sendTestNotification(client);
      if (!mounted) return;
      ScaffoldMessenger.maybeOf(context)?.showSnackBar(
        SnackBar(
          content: Text(
            testNotificationMessage(AppLocalizations.of(context), result),
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _sendingTest = false);
    }
  }

  Widget _toggle(
    Preference<bool> preference,
    String serverKey, {
    required String title,
    required String subtitle,
    required IconData icon,
    FocusNode? focusNode,
  }) => SwitchPreferenceTile(
    preference: preference,
    title: title,
    subtitle: subtitle,
    icon: icon,
    focusNode: focusNode,
    onChangedValue: (on) => _changed(serverKey, turnedOn: on),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final center = _sync.notificationCenter;
    final newMediaOn = _prefs.get(_newMedia);
    final quietOn = _prefs.get(_quietEnabled);
    final timeLabels = {
      for (final time in _quietHourTimes)
        time: MaterialLocalizations.of(context).formatTimeOfDay(
          TimeOfDay(
            hour: int.parse(time.substring(0, 2)),
            minute: int.parse(time.substring(3)),
          ),
        ),
    };
    final client = _client;
    final pushOffered =
        client != null && client.features.supportsPushNotifications;

    return withCleanSettingsTypography(
      context,
      RequestInitialFocus(
        targetNode: PlatformDetection.isTV ? _firstNode : null,
        child: Scaffold(
          appBar: buildSettingsAppBar(context, Text(l10n.notificationsTitle)),
          body: FocusScope(
            autofocus: true,
            child: ListView(
              children: [
                SettingsSectionHeader(l10n.notificationsLibrarySection),
                adaptiveListSection(
                  children: [
                    _toggle(
                      _newMedia,
                      'notifyOnNewMedia',
                      title: l10n.seerrNotifyNewMediaTitle,
                      subtitle: l10n.seerrNotifyNewMediaSubtitle,
                      icon: Icons.fiber_new_outlined,
                      focusNode: _firstNode,
                    ),
                    if (center && newMediaOn) ...[
                      EnumPreferenceTile<NewMediaScope>(
                        preference: _scope,
                        title: l10n.notificationsNewEpisodes,
                        description: l10n.notificationsNewEpisodesDescription,
                        icon: Icons.live_tv,
                        labelOf: (v) => switch (v) {
                          NewMediaScope.all => l10n.notificationsNewEpisodesAll,
                          NewMediaScope.watching =>
                            l10n.notificationsNewEpisodesWatching,
                        },
                        onChanged: () => _changed('newMediaScope'),
                      ),
                      if (_libraries.isNotEmpty)
                        MultiSelectPreferenceTile(
                          preference: _libraryIds,
                          title: l10n.libraries,
                          icon: Icons.video_library_outlined,
                          options: _libraries,
                          emptyLabel: l10n.allLibraries,
                          onChanged: () => _changed('newMediaLibraryIds'),
                        ),
                    ],
                    if (center && _fullPlugin)
                      _toggle(
                        _recordings,
                        'notifyOnRecordings',
                        title: l10n.notificationsRecordings,
                        subtitle: l10n.notificationsRecordingsSubtitle,
                        icon: Icons.fiber_manual_record_outlined,
                      ),
                  ],
                ),
                if (_seerrShown) ...[
                  SettingsSectionHeader(_seerr.labelOrDefault(l10n.seerr)),
                  adaptiveListSection(
                    children: [
                      if (_canManageRequests)
                        _toggle(
                          _newRequests,
                          'notifyOnNewRequests',
                          title: l10n.seerrNotifyNewRequestsTitle,
                          subtitle: l10n.seerrNotifyNewRequestsSubtitle,
                          icon: Icons.playlist_add_check,
                        ),
                      _toggle(
                        _libraryAdded,
                        'notifyOnLibraryAdded',
                        title: l10n.seerrNotifyLibraryAddedTitle,
                        subtitle: l10n.seerrNotifyLibraryAddedSubtitle,
                        icon: Icons.library_add_check_outlined,
                      ),
                      _toggle(
                        _issues,
                        'notifyOnIssues',
                        title: l10n.seerrNotifyIssuesTitle,
                        subtitle: l10n.seerrNotifyIssuesSubtitle,
                        icon: Icons.report_problem_outlined,
                      ),
                    ],
                  ),
                ],
                if (center) ...[
                  SettingsSectionHeader(l10n.quietHours),
                  adaptiveListSection(
                    children: [
                      _toggle(
                        _quietEnabled,
                        'quietHoursEnabled',
                        title: l10n.quietHours,
                        subtitle: l10n.quietHoursSubtitle,
                        icon: Icons.bedtime_outlined,
                      ),
                      if (quietOn) ...[
                        StringPickerPreferenceTile(
                          preference: _quietStart,
                          title: l10n.quietHoursStart,
                          icon: Icons.schedule,
                          options: timeLabels,
                          onChanged: () => _changed('quietHoursStart'),
                        ),
                        StringPickerPreferenceTile(
                          preference: _quietEnd,
                          title: l10n.quietHoursEnd,
                          icon: Icons.alarm,
                          options: timeLabels,
                          onChanged: () => _changed('quietHoursEnd'),
                        ),
                      ],
                    ],
                  ),
                ],
                SettingsSectionHeader(l10n.notificationsOtherSection),
                adaptiveListSection(
                  children: [
                    // A profile setting, so the settings sync carries it.
                    SwitchPreferenceTile(
                      preference: UserPreferences.watchPartyAlerts,
                      title: l10n.watchPartyAlerts,
                      subtitle: l10n.watchPartyAlertsSubtitle,
                      icon: Icons.groups_outlined,
                    ),
                    if (center && _messages != null)
                      _ActionTile(
                        icon: Icons.history,
                        title: l10n.notificationHistory,
                        subtitle: l10n.notificationHistoryUnread(
                          _messages.notificationUnread,
                        ),
                        onTap: () => context.pushSettingsScreen(
                          const NotificationHistoryScreen(),
                        ),
                      ),
                    if (pushOffered)
                      _ActionTile(
                        icon: Icons.notification_add_outlined,
                        title: l10n.seerrTestNotification,
                        subtitle: l10n.seerrTestNotificationDesc,
                        busy: _sendingTest,
                        onTap: _sendTest,
                      ),
                  ],
                ),
                if (pushOffered)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    child: Wrap(
                      spacing: 16,
                      runSpacing: 4,
                      children: [
                        _pushStatus(
                          l10n.seerrPushServerStatus,
                          _sync.pushSupported,
                          l10n.enabled,
                          l10n.unavailable,
                        ),
                        if (_push != null)
                          _pushStatus(
                            l10n.seerrPushDeviceStatus,
                            _push.isRegistered,
                            l10n.seerrPushDeviceRegistered,
                            l10n.seerrPushDeviceNotRegistered,
                          ),
                      ],
                    ),
                  ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _pushStatus(String label, bool on, String onText, String offText) {
    final theme = Theme.of(context);
    return Text(
      '$label: ${on ? onText : offText}',
      style: theme.textTheme.bodySmall?.copyWith(
        color: on ? theme.colorScheme.primary : theme.colorScheme.outline,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}

/// What to tell the user after a test send. A plugin that waits for delivery
/// reports each device, an older one only how many it queued for.
String testNotificationMessage(
  AppLocalizations l10n,
  ({
    bool success,
    bool pushEnabled,
    int devicesCount,
    List<({bool ok, bool dead})>? devices,
  })?
  result,
) {
  if (result == null || !result.success) {
    return l10n.seerrTestNotificationFailed;
  }
  if (!result.pushEnabled) return l10n.seerrTestNotificationPushDisabled;
  final devices = result.devices;
  if (devices == null) {
    return l10n.seerrTestNotificationSentBody(result.devicesCount);
  }
  if (devices.isEmpty) return l10n.testNotificationNoDevices;
  final sent = devices.where((d) => d.ok).length;
  final removed = devices.where((d) => !d.ok && d.dead).length;
  final unreachable = devices.length - sent - removed;
  return [
    if (sent > 0) l10n.testNotificationSent(sent),
    if (removed > 0) l10n.testNotificationRemoved(removed),
    if (unreachable > 0) l10n.testNotificationUnreachable(unreachable),
  ].join(' ');
}

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool busy;
  final VoidCallback onTap;

  const _ActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.busy = false,
  });

  @override
  Widget build(BuildContext context) {
    return TvFocusHighlight(
      builder: (context, focused) => ListTile(
        leading: Icon(
          icon,
          color: focused ? AppColors.black.withValues(alpha: 0.54) : null,
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: focused
                ? AppColors.black.withValues(alpha: 0.87)
                : AppColorScheme.onSurface,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            fontSize: 12,
            color: focused
                ? AppColors.black.withValues(alpha: 0.54)
                : AppColorScheme.onSurface.withValues(alpha: 0.7),
          ),
        ),
        trailing: busy
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : null,
        onTap: busy ? null : onTap,
      ),
    );
  }
}
