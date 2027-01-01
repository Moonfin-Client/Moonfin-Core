import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/repositories/mdblist_repository.dart';
import 'package:moonfin/data/viewmodels/focused_item_notifier.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MdbList extends Mock implements MdbListRepository {}

class _Client extends Mock implements MediaServerClient {}

void main() {
  late UserPreferences prefs;
  late _MdbList mdbList;

  setUpAll(() {
    registerFallbackValue(
      AggregatedItem(id: 'fallback', serverId: 'server-1', rawData: const {}),
    );
    registerFallbackValue(_Client());
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
    await prefs.set(UserPreferences.enableAdditionalRatings, true);
    mdbList = _MdbList();
  });

  AggregatedItem film(String id, String serverId) => AggregatedItem(
    id: id,
    serverId: serverId,
    rawData: {'Id': id, 'Name': 'Film $id', 'Type': 'Movie'},
  );

  Future<Map<String, double>?> Function() ratingsFor(String serverId) =>
      () => mdbList.getRatingsForItem(
        any(
          that: isA<AggregatedItem>().having(
            (i) => i.serverId,
            'serverId',
            serverId,
          ),
        ),
        resolveClient: any(named: 'resolveClient'),
        episodeRatingsEnabled: any(named: 'episodeRatingsEnabled'),
      );

  test('looks a title up on the server it was given', () async {
    final client = _Client();
    when(ratingsFor('server-2')).thenAnswer((_) async => {'tomatoes': 98.0});
    final focused = FocusedItemNotifier(prefs, mdbList, resolveClient: client);

    await focused.show(film('movie-1', 'server-2'));

    verify(
      () => mdbList.getRatingsForItem(
        any(),
        resolveClient: client,
        episodeRatingsEnabled: any(named: 'episodeRatingsEnabled'),
      ),
    ).called(1);
    expect(focused.value.ratings, {'tomatoes': 98.0});
  });

  test('keeps a late answer for a server\'s title off a Seerr title with the '
      'same id', () async {
    final late = Completer<Map<String, double>?>();
    when(ratingsFor('server-1')).thenAnswer((_) => late.future);
    when(ratingsFor('seerr')).thenAnswer((_) async => null);
    final focused = FocusedItemNotifier(prefs, mdbList);

    final first = focused.show(film('348', 'server-1'));
    await focused.show(film('348', 'seerr'));
    late.complete({'tomatoes': 12.0});
    await first;

    expect(focused.value.item?.serverId, 'seerr');
    expect(focused.value.ratings, isEmpty);
  });
}
