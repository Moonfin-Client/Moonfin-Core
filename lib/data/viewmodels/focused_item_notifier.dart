import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

import '../../preference/user_preferences.dart';
import '../models/aggregated_item.dart';
import '../repositories/mdblist_repository.dart';

typedef FocusedItem = ({AggregatedItem? item, Map<String, double> ratings});

/// The item a page's header describes and its ratings. Its own notifier, so
/// moving between cards leaves the cards alone.
class FocusedItemNotifier extends ValueNotifier<FocusedItem> {
  /// [resolveClient] is the server a title without a TMDB id is looked up
  /// on, the active one unless the page's items are on a server of their own.
  FocusedItemNotifier(
    this._prefs,
    this._mdbList, {
    MediaServerClient? resolveClient,
  }) : _resolveClient = resolveClient,
       super((item: null, ratings: const {}));

  final UserPreferences _prefs;
  final MdbListRepository _mdbList;
  final MediaServerClient? _resolveClient;
  bool _disposed = false;

  Future<void> show(AggregatedItem? item) async {
    if (_disposed) return;
    value = (item: item, ratings: const {});
    if (item == null || !_prefs.get(UserPreferences.enableAdditionalRatings)) {
      return;
    }
    final ratings = await _mdbList.getRatingsForItem(
      item,
      resolveClient: _resolveClient,
      episodeRatingsEnabled: _prefs.canFetchEpisodeRatings,
    );
    if (_disposed || ratings == null || ratings.isEmpty) return;
    // A Seerr title's id is its TMDB id, which a server's own id can share.
    final shown = value.item;
    if (shown?.id == item.id && shown?.serverId == item.serverId) {
      value = (item: item, ratings: ratings);
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
