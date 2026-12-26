import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show DateUtils;
import 'package:server_core/server_core.dart';

import '../models/aggregated_item.dart';

/// The Home row of titles Moonbase counts down to leaving the library.
const leavingSoonRowId = 'leaving_soon';

/// A title this close to leaving is flagged as urgent.
const leavingSoonUrgentDays = 7;

/// The longest reason a deletion request carries.
const leavingSoonReasonLimit = 1000;

/// [reason] trimmed and cut to [leavingSoonReasonLimit] characters.
String clampLeavingSoonReason(String reason) {
  final text = reason.trim();
  if (text.length <= leavingSoonReasonLimit) return text;
  // Not through a surrogate pair, which would send half an emoji.
  var end = leavingSoonReasonLimit;
  final last = text.codeUnitAt(end - 1);
  if (last >= 0xD800 && last <= 0xDBFF) end--;
  return text.substring(0, end).trimRight();
}

/// Calendar days from today until [leavingAt], both in local time, never below
/// zero. A title leaving tomorrow at 00:30 is a day away even at 23:30 today.
int leavingSoonDaysLeft(DateTime leavingAt, {DateTime? now}) {
  final today = DateUtils.dateOnly((now ?? DateTime.now()).toLocal());
  final day = DateUtils.dateOnly(leavingAt.toLocal());
  // Rounded so a daylight saving change doesn't shorten a day to 23 hours.
  return max(0, (day.difference(today).inHours / 24).round());
}

/// Where this user's own deletion request for a title stands.
enum LeavingSoonRequestStatus {
  /// Waiting for an admin.
  pending,

  /// An admin approved it and set the day the title goes.
  scheduled,

  /// An admin said no.
  rejected,

  /// Withdrawn, finished or failed: nothing to tell the viewer.
  other;

  static LeavingSoonRequestStatus parse(Object? value) =>
      switch (value is String ? value.trim().toLowerCase() : null) {
        'pending' => pending,
        'scheduled' => scheduled,
        'rejected' => rejected,
        _ => other,
      };
}

/// The caller's own deletion request for one title, as `requestState`.
@immutable
class LeavingSoonRequestState {
  final LeavingSoonRequestStatus status;

  /// The day an admin set for the title to go, only on a scheduled request.
  final DateTime? deleteAt;

  const LeavingSoonRequestState({required this.status, this.deleteAt});

  /// Null when [json] isn't an object, which is how a server says "no request".
  static LeavingSoonRequestState? tryParse(Object? json) {
    if (json is! Map) return null;
    final status = LeavingSoonRequestStatus.parse(json['status']);
    return LeavingSoonRequestState(
      status: status,
      deleteAt: status == LeavingSoonRequestStatus.scheduled
          ? parseServerDate(json['deleteAt'])
          : null,
    );
  }
}

/// What Moonbase says about one title: whether it is leaving, what this user
/// may do about it, and where their own deletion request stands.
@immutable
class LeavingSoonStatus {
  final bool leaving;
  final DateTime? leavingAt;
  final bool canKeep;
  final bool canRequestDelete;
  final LeavingSoonRequestState? requestState;

  const LeavingSoonStatus({
    this.leaving = false,
    this.leavingAt,
    this.canKeep = false,
    this.canRequestDelete = false,
    this.requestState,
  });

  factory LeavingSoonStatus.fromJson(Map<String, dynamic> json) {
    final leaving = json['leaving'] == true;
    return LeavingSoonStatus(
      leaving: leaving,
      leavingAt: leaving ? parseServerDate(json['leavingAt']) : null,
      canKeep: leaving && json['canKeep'] == true,
      // Older plugins leave both out.
      canRequestDelete: json['canRequestDelete'] == true,
      requestState: LeavingSoonRequestState.tryParse(json['requestState']),
    );
  }

  /// This status after a Keep: the countdown is over, the request is as it was.
  LeavingSoonStatus kept() => LeavingSoonStatus(
    canRequestDelete: canRequestDelete,
    requestState: requestState,
  );

  /// This status after a deletion request went through. The server's own
  /// [state] when it sent one, pending otherwise.
  LeavingSoonStatus requested(LeavingSoonRequestState? state) =>
      LeavingSoonStatus(
        leaving: leaving,
        leavingAt: leavingAt,
        canKeep: canKeep,
        requestState:
            state ??
            const LeavingSoonRequestState(
              status: LeavingSoonRequestStatus.pending,
            ),
      );

  /// This status with only Keep taken away: what the details page falls back
  /// to when the server says the title isn't the viewer's to keep any more.
  LeavingSoonStatus notKeepable() => LeavingSoonStatus(
    leaving: leaving,
    leavingAt: leavingAt,
    canRequestDelete: canRequestDelete,
    requestState: requestState,
  );
}

/// How a deletion request went: the HTTP status, Moonbase's reason if it gave
/// one, and the request as it stands now.
@immutable
class LeavingSoonRequestResult {
  final bool success;

  /// Null when the server was never reached.
  final int? statusCode;
  final String? error;
  final LeavingSoonRequestState? state;

  const LeavingSoonRequestResult({
    required this.success,
    this.statusCode,
    this.error,
    this.state,
  });

  /// Reads Moonbase's `{ success, error, requestState }` reply.
  factory LeavingSoonRequestResult.fromReply(int? statusCode, Object? data) {
    final ok = statusCode != null && statusCode >= 200 && statusCode < 300;
    final map = data is Map ? data : null;
    final error = map?['error'];
    return LeavingSoonRequestResult(
      success: ok && map?['success'] == true,
      statusCode: statusCode,
      error: error is String && error.trim().isNotEmpty ? error.trim() : null,
      state: LeavingSoonRequestState.tryParse(map?['requestState']),
    );
  }

  /// The title isn't visible to this user (404), requests are off (403) or an
  /// admin already scheduled it from someone else's request (409), so what the
  /// details page shows is out of date.
  bool get staleStatus =>
      statusCode == 403 || statusCode == 404 || statusCode == 409;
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
