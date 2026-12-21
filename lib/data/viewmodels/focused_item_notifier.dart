import 'package:flutter/foundation.dart';

import '../../preference/user_preferences.dart';
import '../models/aggregated_item.dart';
import '../repositories/mdblist_repository.dart';

typedef FocusedItem = ({AggregatedItem? item, Map<String, double> ratings});

/// The item a page's header describes and its ratings. Its own notifier, so
/// moving between cards leaves the cards alone.
class FocusedItemNotifier extends ValueNotifier<FocusedItem> {
  FocusedItemNotifier(this._prefs, this._mdbList)
    : super((item: null, ratings: const {}));

  final UserPreferences _prefs;
  final MdbListRepository _mdbList;
  bool _disposed = false;

  Future<void> show(AggregatedItem? item) async {
    if (_disposed) return;
    value = (item: item, ratings: const {});
    if (item == null || !_prefs.get(UserPreferences.enableAdditionalRatings)) {
      return;
    }
    final ratings = await _mdbList.getRatingsForItem(
      item,
      episodeRatingsEnabled: _prefs.canFetchEpisodeRatings,
    );
    if (_disposed || ratings == null || ratings.isEmpty) return;
    if (value.item?.id == item.id) value = (item: item, ratings: ratings);
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
