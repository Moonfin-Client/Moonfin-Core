import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/widgets/add_to_collection_dialog.dart';

class _MockItemsApi extends Mock implements ItemsApi {}

class _MockClient extends Mock implements MediaServerClient {}

class _MockClientFactory extends Mock implements MediaServerClientFactory {}

void main() {
  tearDown(() => GetIt.instance.reset());

  testWidgets('a smart collection is not offered', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
    final client = _MockClient();
    final itemsApi = _MockItemsApi();
    when(() => client.itemsApi).thenReturn(itemsApi);
    when(
      () => itemsApi.getItems(
        includeItemTypes: any(named: 'includeItemTypes'),
        recursive: any(named: 'recursive'),
        sortBy: any(named: 'sortBy'),
        sortOrder: any(named: 'sortOrder'),
      ),
    ).thenAnswer(
      (_) async => {
        'Items': <Map<String, dynamic>>[
          {'Id': '10', 'Name': 'Smart Picks', 'IsSmart': true},
          {'Id': '11', 'Name': 'Manual Picks'},
        ],
      },
    );
    GetIt.instance.registerSingleton<MediaServerClient>(client);
    GetIt.instance.registerSingleton<MediaServerClientFactory>(
      _MockClientFactory(),
    );

    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: AddToCollectionDialog(itemIds: ['1'])),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Manual Picks'), findsOneWidget);
    expect(find.text('Smart Picks'), findsNothing);
  });
}
