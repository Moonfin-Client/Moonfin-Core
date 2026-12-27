import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../auth/repositories/session_repository.dart';
import '../../auth/store/authentication_store.dart';
import '../../data/models/aggregated_item.dart';
import '../../data/services/media_server_client_factory.dart';
import '../../data/utils/merged_copies.dart';
import '../../l10n/app_localizations.dart';
import '../../util/media_source_summary.dart';
import '../theme/app_theme_controller.dart';
import 'media_badge.dart';
import 'poster_badges.dart' show BottomOverlay;
import 'track_selector_dialog.dart';

const _detailsTimeout = Duration(seconds: 4);

// Set while a picker loads its details, so a second press can't stack another.
var _picking = false;

/// The name [serverId] was signed in under, or the id when it's unknown.
String mergedServerName(String serverId) =>
    GetIt.instance<AuthenticationStore>()
        .getServers()
        .where((server) => server.id == serverId)
        .firstOrNull
        ?.name ??
    serverId;

/// Which account is signed in, to tell whether it changed while a picker was
/// open. Null while it is changing, or in tests without a session.
int? _accountGeneration() => GetIt.instance.isRegistered<SessionRepository>()
    ? GetIt.instance<SessionRepository>().accountSelectionGeneration
    : null;

/// Opens [item], first asking which copy when several servers hold it. [open]
/// gets the picked copy, or [item] itself when it has no others.
Future<void> openPickedCopy(
  BuildContext context,
  AggregatedItem item,
  void Function(AggregatedItem copy) open,
) async {
  final copies = copiesOf(item);
  if (copies.length < 2) {
    open(item);
    return;
  }
  final homeId = GetIt.instance.isRegistered<SessionRepository>()
      ? GetIt.instance<SessionRepository>().activeServerId
      : null;
  final picked = await pickCopy(
    context,
    copies,
    current: copies.where((copy) => copy.serverId == homeId).firstOrNull,
  );
  if (picked == null || !context.mounted) return;
  // So the detail page of whichever copy opens can switch to the others.
  rememberOpenedCopies(copies);
  open(picked);
}

/// Asks which of [copies] to open, showing each server's name, its video,
/// audio and size, and how far it was watched there. [current] is marked, as
/// the one already open or the one to pick by default. Null when the dialog
/// is dismissed, while another picker is still loading, or when the account
/// changed meanwhile, since the copies belong to the old one.
Future<AggregatedItem?> pickCopy(
  BuildContext context,
  List<AggregatedItem> copies, {
  AggregatedItem? current,
}) async {
  if (_picking) return null;
  _picking = true;
  final generation = _accountGeneration();
  try {
    final details = await Future.wait(copies.map(_detailsOf));
    if (!context.mounted) return null;
    final l10n = AppLocalizations.of(context);
    final selected = current == null
        ? -1
        : copies.indexWhere(
            (copy) =>
                copy.serverId == current.serverId && copy.id == current.id,
          );
    final picked = await TrackSelectorDialog.show(
      context,
      title: l10n.selectServer,
      options: [
        for (final (index, copy) in copies.indexed)
          _optionFor(copy, details[index], l10n),
      ],
      selectedIndex: selected < 0 ? null : selected,
    );
    if (picked == null || _accountGeneration() != generation) return null;
    return copies[picked];
  } finally {
    _picking = false;
  }
}

Future<Map<String, dynamic>?> _detailsOf(AggregatedItem copy) async {
  final client = GetIt.instance<MediaServerClientFactory>().getClientIfExists(
    copy.serverId,
  );
  if (client == null) return null;
  try {
    return await client.itemsApi
        .getItem(copy.id, fields: 'MediaSources')
        .timeout(_detailsTimeout);
  } catch (_) {
    return null;
  }
}

TrackOption _optionFor(
  AggregatedItem copy,
  Map<String, dynamic>? details,
  AppLocalizations l10n,
) {
  final shown = details == null
      ? copy
      : AggregatedItem(id: copy.id, serverId: copy.serverId, rawData: details);
  final source = (details?['MediaSources'] as List?)
      ?.whereType<Map>()
      .firstOrNull
      ?.cast<String, dynamic>();
  final streams = source == null ? const [] : mediaSourceStreams(source);
  String? titleOf(String type) =>
      streams
              .where((stream) => stream['Type'] == type)
              .firstOrNull?['DisplayTitle']
          as String?;
  final size = source?['Size'] as num?;
  final summary = [
    ?titleOf('Video'),
    ?titleOf('Audio'),
    if (size != null) ?formatMediaSourceSize(size.toInt()),
  ];
  final percent = shown.playedPercentage;
  return TrackOption(
    label: mergedServerName(copy.serverId),
    subtitle: summary.isEmpty ? null : summary.join(' · '),
    badges: [
      if (details == null)
        l10n.unavailable
      else if (shown.isPlayed)
        l10n.watched
      else if (percent != null && percent > 0)
        l10n.percentCompleted(percent.round()),
    ],
  );
}

/// The badge on a card whose title several servers hold, saying how many.
List<Widget> mergedServerCountOverlays(
  BuildContext context,
  AggregatedItem item, {
  required bool hasProgressBar,
}) {
  final count = serverCountOf(item);
  if (count < 2) return const [];
  return [
    Positioned(
      left: 6,
      bottom: hasProgressBar ? 16 : 8,
      child: Semantics(
        label: AppLocalizations.of(context).mergedServerCount(count),
        excludeSemantics: true,
        child: _ServerCountBadge(count: count),
      ),
    ),
  ];
}

/// The room [serverOverlays] or [mergedServerCountOverlays] take on a card: a
/// name can reach across it, a count stays in its corner.
BottomOverlay serverOverlayExtent(AggregatedItem item, List<Widget> overlays) =>
    overlays.isEmpty
    ? BottomOverlay.none
    : (serverCountOf(item) > 1 ? BottomOverlay.left : BottomOverlay.full);

/// What a card says about its server: how many hold its title, or
/// [serverName] when only one does. A person's round portrait would clip the
/// name, so it goes without.
List<Widget> serverOverlays(
  BuildContext context,
  AggregatedItem item,
  String? serverName, {
  required bool hasProgressBar,
}) {
  final count = mergedServerCountOverlays(
    context,
    item,
    hasProgressBar: hasProgressBar,
  );
  if (count.isNotEmpty || serverName == null || item.type == 'Person') {
    return count;
  }
  return [
    Positioned(
      left: 6,
      right: 6,
      bottom: hasProgressBar ? 16 : 6,
      child: Align(
        alignment: Alignment.bottomLeft,
        child: _ServerBadge(name: serverName),
      ),
    ),
  ];
}

class _ServerBadge extends StatelessWidget {
  const _ServerBadge({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    context.dependOnInheritedWidgetOfExactType<AppThemeScope>();
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColorScheme.scrim.withValues(alpha: 0.75),
        borderRadius: AppRadius.circular(4),
        boxShadow: kMediaBadgeShadow,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        child: Text(
          name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: AppColorScheme.onBadge,
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _ServerCountBadge extends StatelessWidget {
  final int count;

  const _ServerCountBadge({required this.count});

  @override
  Widget build(BuildContext context) {
    // The colors come from the active theme, so a theme change has to redraw it.
    context.dependOnInheritedWidgetOfExactType<AppThemeScope>();
    const height = 22.0;
    final fg = AppColorScheme.onBadge;
    return Container(
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        color: AppColorScheme.scrim.withValues(alpha: 0.75),
        borderRadius: AppRadius.circular(height / 2),
        border: Border.all(color: fg, width: 1.5),
        boxShadow: kMediaBadgeShadow,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 3,
        children: [
          Icon(Icons.dns_rounded, size: 12, color: fg),
          Text(
            '$count',
            style: TextStyle(
              color: fg,
              fontSize: 11.5,
              fontWeight: FontWeight.bold,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}
