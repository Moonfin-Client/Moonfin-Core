import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/services/recording_owners_service.dart';
import '../../../l10n/app_localizations.dart';
import 'recording_owner_badge.dart';
import 'recording_owner_line.dart';

/// [builder] with who recorded [item], the current user first. Draws nothing
/// until the owners are known, or while [item] is still recording.
class _RecordedBy extends StatelessWidget {
  const _RecordedBy({required this.item, required this.builder});

  final AggregatedItem item;
  final Widget Function(List<RecordingOwner> owners, String text) builder;

  @override
  Widget build(BuildContext context) {
    if (item.rawData['Status'] == 'InProgress' ||
        !GetIt.instance.isRegistered<RecordingOwnersService>()) {
      return const SizedBox.shrink();
    }
    final service = GetIt.instance<RecordingOwnersService>();
    return ListenableBuilder(
      listenable: service,
      builder: (context, _) {
        final all = service.ownersOf(OwnedKind.item, item.id);
        if (all.isEmpty || !ownersCoverServer(item.serverId)) {
          return const SizedBox.shrink();
        }
        final others = service.othersOf(OwnedKind.item, item.id);
        final owners = [...all.where((o) => !others.contains(o)), ...others];
        final l10n = AppLocalizations.of(context);
        final first = owners.first.name;
        return builder(owners, switch (owners.length) {
          1 => l10n.recordedByOne(first),
          2 => l10n.recordedByTwo(first, owners[1].name),
          _ => l10n.recordedByMany(first, owners.length - 1),
        });
      },
    );
  }
}

/// Owner pictures for an episode card. Draws nothing for other items.
class RecordedByBadge extends StatelessWidget {
  const RecordedByBadge({
    super.key,
    required this.item,
    required this.cardWidth,
    this.padding = EdgeInsets.zero,
  });

  final AggregatedItem item;
  final double cardWidth;

  /// Applied only when the pictures draw.
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    if (item.type != 'Episode') return const SizedBox.shrink();
    return _RecordedBy(
      item: item,
      builder: (owners, text) => Semantics(
        label: text,
        child: Padding(
          padding: padding,
          child: RecordingOwnerBadge(
            owners: owners,
            cardWidth: cardWidth,
            highlightCurrentUser: true,
          ),
        ),
      ),
    );
  }
}

/// "Recorded by ..." on a finished recording's own page.
class RecordedByDetailLine extends StatelessWidget {
  const RecordedByDetailLine({super.key, required this.item, this.textAlign});

  final AggregatedItem? item;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    final item = this.item;
    if (item == null || item.isFolder) return const SizedBox.shrink();
    return _RecordedBy(
      item: item,
      builder: (owners, text) => Padding(
        padding: const EdgeInsets.only(top: 8),
        child: RecordingOwnerLine(
          others: owners,
          text: text,
          textAlign: textAlign,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: AppColorScheme.onBackground.withValues(alpha: 0.85),
          ),
        ),
      ),
    );
  }
}
