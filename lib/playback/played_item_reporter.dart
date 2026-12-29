import 'dart:async';

import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:server_core/server_core.dart';

import '../data/models/aggregated_item.dart';
import '../data/repositories/item_mutation_repository.dart';
import '../data/services/log_service.dart';
import '../data/services/media_server_client_factory.dart';
import '../data/services/user_data_sync.dart';

/// Credits skip and EOF can describe the same finish. Keep their write
/// together even when the desktop player hands playback to the mini player.
class PlayedItemReporter {
  final _pending = <(int, String?, String)>{};
  (int, String?, String)? _marked;

  // A slow response for a previous episode must not evict the current one.
  int _request = 0;

  void reset() {
    _request++;
    _marked = null;
  }

  void mark(dynamic item, {String? itemId}) {
    final raw = switch (item) {
      AggregatedItem i => i.rawData,
      Map m => m.cast<String, dynamic>(),
      _ => null,
    };
    final id =
        itemId ??
        (item is AggregatedItem
            ? item.id
            : (raw?['Id'] ?? raw?['id'])?.toString());
    if (id == null || id.isEmpty) return;
    final server = item is AggregatedItem
        ? item.serverId
        : (raw?['ServerId'] ?? raw?['serverId'])?.toString();
    final key = (userDataSync.session, server, id);
    if (_marked == key || !_pending.add(key)) return;

    final request = ++_request;
    unawaited(() async {
      try {
        final getIt = GetIt.instance;
        final client = server != null && server.isNotEmpty
            ? getIt<MediaServerClientFactory>().getClientIfExists(server)
            : null;
        final mutations = ItemMutationRepository(
          client ?? getIt<MediaServerClient>(),
        );
        try {
          await mutations.setPlayed(id, isPlayed: true);
        } on DioException catch (e) {
          // Retry a failed connection once. Never replay a request whose
          // response was lost: the server may have counted the play already.
          if (e.type != DioExceptionType.connectionTimeout) rethrow;
          await Future<void>.delayed(const Duration(seconds: 1));
          if (userDataSync.session != key.$1) return;
          await mutations.setPlayed(id, isPlayed: true);
        }
        if (userDataSync.session != key.$1) return;
        if (request == _request) _marked = key;
        if (raw != null) {
          final existing = raw['UserData'];
          raw['UserData'] = <String, dynamic>{
            if (existing is Map) ...existing.cast<String, dynamic>(),
            'Played': true,
            'PlaybackPositionTicks': 0,
            'PlayedPercentage': null,
          };
        }
      } catch (error) {
        if (GetIt.instance.isRegistered<LogService>()) {
          GetIt.instance<LogService>().log(
            LogCategory.playback,
            'Could not mark the completed video played (${error.runtimeType})',
            level: LogLevel.warning,
          );
        }
      } finally {
        _pending.remove(key);
      }
    }());
  }
}
