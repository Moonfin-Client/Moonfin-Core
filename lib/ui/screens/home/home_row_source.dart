import 'package:flutter/foundation.dart';
import 'package:server_core/server_core.dart';

import '../../../data/models/home_row.dart';

/// The rows a [HomeRowList] draws: Home's own, or Seerr Discover's.
abstract interface class HomeRowSource implements Listenable {
  List<HomeRow> get rows;
  bool get isLoading;

  Future<void> refresh({
    bool preserveExisting = true,
    bool newMediaBar = false,
  });
  Future<void> loadMoreForRow(int rowIndex);
  ImageApi imageApiForServer(String serverId);

  /// Each signed-in server's name by the server id its cards carry, empty
  /// unless several of them share these rows.
  Map<String, String> get serverNames;

  /// Rows held back until the list scrolls near them.
  bool get hasDeferredSections;
  void loadSectionsNear(Iterable<HomeRow> nearRows);
}
