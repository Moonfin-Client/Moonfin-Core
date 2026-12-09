import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../data/models/notification_history_item.dart';
import '../../../data/services/server_messages_service.dart';
import '../../../l10n/app_localizations.dart';
import '../../../util/relative_time_label.dart';
import '../../navigation/app_router.dart';
import '../../navigation/destinations.dart';
import '../../widgets/settings/preference_tiles.dart';
import '../../widgets/server_messages_dialog.dart';

/// The notifications the server sent this user, newest first. Opening it marks
/// them read.
class NotificationHistoryScreen extends StatefulWidget {
  const NotificationHistoryScreen({super.key});

  @override
  State<NotificationHistoryScreen> createState() =>
      _NotificationHistoryScreenState();
}

class _NotificationHistoryScreenState extends State<NotificationHistoryScreen> {
  final _service = GetIt.instance<ServerMessagesService>();

  /// How many at the top were unread when the screen opened, so they still
  /// stand out after the visit marks them read.
  int _unreadOnOpen = 0;

  @override
  void initState() {
    super.initState();
    _unreadOnOpen = _service.notificationUnread;
    unawaited(_load());
  }

  MediaServerClient? get _client =>
      GetIt.instance.isRegistered<MediaServerClient>()
      ? GetIt.instance<MediaServerClient>()
      : null;

  Future<void> _load() async {
    final client = _client;
    if (client == null) return;
    await _service.refreshNotifications(client);
    if (!mounted) return;
    setState(() => _unreadOnOpen = _service.notificationUnread);
    await _service.markNotificationsRead(client);
  }

  void _open(NotificationHistoryItem item) {
    final route = item.route;
    if (route == serverMessagesPushRoute) {
      unawaited(showServerMessagesDialog(context));
      return;
    }
    unawaited(appRouter.push(route));
  }

  IconData _iconFor(String category) => switch (category) {
    'request' || 'requestAutoApproved' => Icons.playlist_add,
    'requestFailed' => Icons.error_outline,
    'requestApproved' || 'requestAvailable' => Icons.library_add_check_outlined,
    'requestDeclined' => Icons.block,
    'stuckDownload' => Icons.hourglass_bottom,
    'issueCreated' ||
    'issueComment' ||
    'issueResolved' ||
    'issueReopened' => Icons.report_problem_outlined,
    'newMedia' || 'newMediaSummary' => Icons.fiber_new_outlined,
    'calendar' => Icons.event,
    'message' => Icons.info_outline,
    'watchParty' => Icons.groups_outlined,
    'recording' || 'recordingFailed' => Icons.fiber_manual_record_outlined,
    _ => Icons.notifications_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ListenableBuilder(
      listenable: _service,
      builder: (context, _) {
        final items = _service.notifications;
        final client = _client;
        return Scaffold(
          appBar: AppBar(
            title: Text(l10n.notificationHistory),
            scrolledUnderElevation: 0,
            // Opened from a tapped notification, the screen can be the only
            // page, so Home stands in for Back.
            leading: Navigator.of(context).canPop()
                ? null
                : IconButton(
                    icon: const Icon(Icons.home),
                    tooltip: l10n.home,
                    onPressed: () => context.go(Destinations.home),
                  ),
            actions: [
              if (items.isNotEmpty && client != null)
                IconButton(
                  icon: const Icon(Icons.delete_sweep_outlined),
                  tooltip: l10n.clear,
                  onPressed: () => _service.clearNotifications(client),
                ),
            ],
          ),
          body: items.isEmpty
              ? Center(
                  child: Text(
                    l10n.notificationHistoryEmpty,
                    style: TextStyle(
                      color: AppColorScheme.onSurface.withValues(alpha: 0.6),
                    ),
                  ),
                )
              : ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final item = items[index];
                    final unread = index < _unreadOnOpen;
                    final when = item.createdAt;
                    final subtitle = [
                      if (item.body.isNotEmpty) item.body,
                      if (when != null) relativeTimeLabel(l10n, when),
                    ].join('\n');
                    return TvFocusHighlight(
                      builder: (context, focused) => ListTile(
                        autofocus: index == 0,
                        leading: Icon(
                          _iconFor(item.category),
                          color: focused
                              ? AppColors.black.withValues(alpha: 0.54)
                              : null,
                        ),
                        title: Text(
                          item.title,
                          style: TextStyle(
                            fontWeight: unread
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: focused
                                ? AppColors.black.withValues(alpha: 0.87)
                                : AppColorScheme.onSurface,
                          ),
                        ),
                        subtitle: subtitle.isEmpty
                            ? null
                            : Text(
                                subtitle,
                                style: TextStyle(
                                  color: focused
                                      ? AppColors.black.withValues(alpha: 0.54)
                                      : AppColorScheme.onSurface.withValues(
                                          alpha: 0.7,
                                        ),
                                ),
                              ),
                        isThreeLine: item.body.isNotEmpty && when != null,
                        onTap: item.route.isEmpty ? null : () => _open(item),
                      ),
                    );
                  },
                ),
        );
      },
    );
  }
}
