import 'package:collection/collection.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../../../data/viewmodels/item_detail_view_model.dart';
import '../../navigation/destinations.dart';

/// Opens season [number] of the show on screen. The season's own item gives
/// its id when the seasons are loaded, otherwise one of its episodes does.
/// Does nothing on that season's own page.
void openSeasonPage(BuildContext context, ItemDetailViewModel vm, int? number) {
  if (number == null) return;
  final season = vm.seasons.firstWhereOrNull((s) => s.indexNumber == number);
  final episodes = vm.item?.type == 'Season' ? vm.episodes : vm.seriesEpisodes;
  final episode = episodes.firstWhereOrNull(
    (e) => e.parentIndexNumber == number,
  );
  final id = season?.id ?? episode?.seasonId;
  if (id == null || id == vm.item?.id) return;
  context.push(
    Destinations.item(id, serverId: season?.serverId ?? episode?.serverId),
  );
}
