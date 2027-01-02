import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show DateUtils;
import 'package:server_core/server_core.dart';

import '../models/aggregated_item.dart';

/// The Home row of titles Moonbase counts down to leaving the library.
const leavingSoonRowId = 'leaving_soon';

/// A title this close to leaving is flagged as urgent.
const leavingSoonUrgentDays = 7;

/// Calendar days from today until [leavingAt], both in local time, never below
/// zero. A title leaving tomorrow at 00:30 is a day away even at 23:30 today.
int leavingSoonDaysLeft(DateTime leavingAt, {DateTime? now}) {
  final today = DateUtils.dateOnly((now ?? DateTime.now()).toLocal());
  final day = DateUtils.dateOnly(leavingAt.toLocal());
  // Rounded so a daylight saving change doesn't shorten a day to 23 hours.
  return max(0, (day.difference(today).inHours / 24).round());
}

/// What Moonbase says about one title: whether it is leaving, and whether this
/// user may keep it.
@immutable
class LeavingSoonStatus {
  final bool leaving;
  final DateTime? leavingAt;
  final bool canKeep;

  const LeavingSoonStatus({
    this.leaving = false,
    this.leavingAt,
    this.canKeep = false,
  });

  factory LeavingSoonStatus.fromJson(Map<String, dynamic> json) {
    final leaving = json['leaving'] == true;
    return LeavingSoonStatus(
      leaving: leaving,
      leavingAt: leaving ? parseServerDate(json['leavingAt']) : null,
      canKeep: leaving && json['canKeep'] == true,
    );
  }
}

/// How a Keep went: the HTTP status and the reason Moonbase gave, if any.
@immutable
class LeavingSoonKeepResult {
  final bool success;

  /// Null when the server was never reached.
  final int? statusCode;

  /// The server's own message, null when it gave none.
  final String? error;

  const LeavingSoonKeepResult({
    required this.success,
    this.statusCode,
    this.error,
  });

  /// Reads Moonbase's `{ success, keptUntil, error }` reply.
  factory LeavingSoonKeepResult.fromReply(int? statusCode, Object? data) {
    final ok = statusCode != null && statusCode >= 200 && statusCode < 300;
    final error = data is Map ? data['error'] : null;
    return LeavingSoonKeepResult(
      success: ok && data is Map && data['success'] == true,
      statusCode: statusCode,
      error: error is String && error.trim().isNotEmpty ? error.trim() : null,
    );
  }

  /// The title isn't this user's to keep (403) or isn't leaving any more
  /// (404), so what the details page shows is out of date.
  bool get staleStatus => statusCode == 403 || statusCode == 404;
}

/// The cards of a Leaving Soon answer, in the server's order, each carrying
/// its date as `LeavingAt` for the badge. A card with no schedule entry has
/// no date and shows no badge.
List<AggregatedItem> mapLeavingSoonRow(
  Map<String, dynamic> body, {
  required String serverId,
}) {
  if (body['success'] == false) return const [];
  // Servers write GUIDs with and without dashes, in either case.
  String key(Object? id) => '$id'.replaceAll('-', '').toLowerCase();
  final leavingAt = <String, Object?>{
    for (final entry
        in (body['schedule'] as List? ?? const []).whereType<Map>())
      key(entry['itemId']): entry['leavingAt'],
  };
  final items = <AggregatedItem>[];
  for (final raw in (body['items'] as List? ?? const []).whereType<Map>()) {
    final data = Map<String, dynamic>.from(raw);
    final id = data['Id']?.toString();
    if (id == null || id.isEmpty) continue;
    data['LeavingAt'] = leavingAt[key(id)];
    items.add(AggregatedItem(id: id, serverId: serverId, rawData: data));
  }
  return items;
}
