import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../l10n/app_localizations.dart';

/// Parsed Reclaimerr Leaving Soon / Candidate metadata carried on a Home item's
/// `rawData` map.
class ReclaimerrItemInfo {
  const ReclaimerrItemInfo({
    required this.status,
    this.deleteAt,
    this.daysRemaining,
    this.sourceType,
    this.ruleName,
    this.reason,
    this.scope,
    this.sizeBytes,
  });

  /// `"scheduled"` when a deletion countdown exists, otherwise `"candidate"`.
  final String status;
  final DateTime? deleteAt;
  final int? daysRemaining;
  final String? sourceType;
  final String? ruleName;
  final String? reason;
  final String? scope;
  final int? sizeBytes;

  bool get isScheduled => status == 'scheduled' || daysRemaining != null;

  bool get isUrgent => daysRemaining != null && daysRemaining! <= 3;

  bool get isWarning =>
      daysRemaining != null && daysRemaining! > 3 && daysRemaining! <= 14;

  static ReclaimerrItemInfo? fromRaw(
    Map<String, dynamic> raw, {
    DateTime? nowUtc,
  }) {
    final statusRaw = raw['ReclaimerrStatus']?.toString().trim();
    final deleteAtRaw = raw['ReclaimerrDeleteAt']?.toString().trim();
    final daysRaw = raw['ReclaimerrDaysRemaining'];

    if ((statusRaw == null || statusRaw.isEmpty) &&
        (deleteAtRaw == null || deleteAtRaw.isEmpty) &&
        daysRaw == null) {
      return null;
    }

    final deleteAt =
        deleteAtRaw != null && deleteAtRaw.isNotEmpty
            ? DateTime.tryParse(deleteAtRaw)?.toUtc()
            : null;

    int? daysRemaining;
    if (deleteAt != null) {
      final now = (nowUtc ?? DateTime.now().toUtc()).toUtc();
      final deleteDay = DateTime.utc(deleteAt.year, deleteAt.month, deleteAt.day);
      final nowDay = DateTime.utc(now.year, now.month, now.day);
      final diff = deleteDay.difference(nowDay).inDays;
      daysRemaining = diff < 0 ? 0 : diff;
    } else if (daysRaw is int) {
      daysRemaining = daysRaw < 0 ? 0 : daysRaw;
    } else if (daysRaw is num) {
      final d = daysRaw.toInt();
      daysRemaining = d < 0 ? 0 : d;
    } else if (daysRaw is String) {
      final parsed = int.tryParse(daysRaw);
      if (parsed != null) daysRemaining = parsed < 0 ? 0 : parsed;
    }

    final normalizedStatus =
        (statusRaw != null && statusRaw.isNotEmpty)
            ? statusRaw.toLowerCase()
            : (daysRemaining != null ? 'scheduled' : 'candidate');

    final sizeRaw = raw['ReclaimerrSizeBytes'];
    int? sizeBytes;
    if (sizeRaw is int) {
      sizeBytes = sizeRaw;
    } else if (sizeRaw is num) {
      sizeBytes = sizeRaw.toInt();
    }

    String? trimOrNull(Object? value) {
      final s = value?.toString().trim();
      return s == null || s.isEmpty ? null : s;
    }

    return ReclaimerrItemInfo(
      status: normalizedStatus,
      deleteAt: deleteAt,
      daysRemaining: daysRemaining,
      sourceType: trimOrNull(raw['ReclaimerrSource']),
      ruleName: trimOrNull(raw['ReclaimerrRuleName']),
      reason: trimOrNull(raw['ReclaimerrReason']),
      scope: trimOrNull(raw['ReclaimerrScope']),
      sizeBytes: sizeBytes,
    );
  }

  String label(AppLocalizations l10n) {
    final days = daysRemaining;
    if (days != null) {
      if (days <= 0) return l10n.reclaimerrLeavingToday;
      return l10n.reclaimerrLeavesInDays(days);
    }
    return l10n.reclaimerrCandidate;
  }

  /// Concise secondary line showing the matching rule or season/episode scope
  /// when Reclaimerr provided one.
  String? subtitleHint() {
    final parts = <String>[];
    if (scope != null &&
        scope != 'movie' &&
        scope != 'series' &&
        scope != 'show') {
      parts.add(scope!);
    }
    if (ruleName != null) {
      parts.add(ruleName!);
    } else if (reason != null) {
      parts.add(reason!);
    }
    return parts.isEmpty ? null : parts.join(' • ');
  }

  Color get badgeColor {
    if (isUrgent) return const Color(0xE6D32F2F);
    if (isWarning) return const Color(0xE6E65100);
    if (daysRemaining != null) return const Color(0xE6B26A00);
    return const Color(0xE66A4C93);
  }

  IconData get badgeIcon =>
      daysRemaining != null ? Icons.schedule : Icons.auto_delete_outlined;
}

/// Poster badge pill showing a Reclaimerr deletion countdown or Candidate tag.
class ReclaimerrBadge extends StatelessWidget {
  const ReclaimerrBadge({super.key, required this.info});

  final ReclaimerrItemInfo info;

  /// Returns a [Positioned] overlay placed directly inside a card's [Stack]
  /// along the bottom-left edge so it stays clear of top-corner badges.
  static Widget overlay({
    required ReclaimerrItemInfo info,
    bool hasProgressBar = false,
  }) => Positioned(
    left: 6,
    right: 6,
    bottom: hasProgressBar ? 12 : 6,
    child: Align(
      alignment: Alignment.bottomLeft,
      child: ReclaimerrBadge(info: info),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: info.badgeColor,
        borderRadius: AppRadius.circular(5),
        boxShadow: const [
          BoxShadow(
            color: Color(0x66000000),
            blurRadius: 4,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(info.badgeIcon, size: 12, color: Colors.white),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              info.label(l10n),
              maxLines: 1,
              softWrap: false,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.2,
                height: 1.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
