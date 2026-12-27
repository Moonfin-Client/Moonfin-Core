import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:moonfin/auth/models/user.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/repositories/item_mutation_repository.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/widgets/focus/context_action.dart';

class _MockClient extends Mock implements MediaServerClient {}

class _MockMutations extends Mock implements ItemMutationRepository {}

final _episode = AggregatedItem(
  id: 'episode-1',
  serverId: 'server-1',
  rawData: const {
    'Id': 'episode-1',
    'Type': 'Episode',
    'Name': 'Pilot',
    'SeasonId': 'season-1',
    'SeriesId': 'series-1',
  },
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();

    final client = _MockClient();
    when(() => client.serverType).thenReturn(ServerType.jellyfin);

    final users = UserRepository();
    users.setCurrentUser(
      PrivateUser(
        id: 'u1',
        name: 'Test',
        serverId: 'server-1',
        accessToken: 'token',
        lastUsed: DateTime(2026),
      ),
    );

    GetIt.instance.registerSingleton<MediaServerClient>(client);
    GetIt.instance.registerSingleton<UserRepository>(users);
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
    GetIt.instance.registerSingleton<ItemMutationRepository>(_MockMutations());
  });

  tearDown(() => GetIt.instance.reset());

  Future<List<String>> labelsOn(WidgetTester tester, String location) async {
    late List<ItemContextAction> actions;
    Widget page(BuildContext context) {
      actions = contextActionsFor(context, _episode);
      return const SizedBox.shrink();
    }

    final router = GoRouter(
      initialLocation: location,
      routes: [
        GoRoute(path: '/home', builder: (context, _) => page(context)),
        GoRoute(path: '/item/:itemId', builder: (context, _) => page(context)),
      ],
    );
    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    );
    return [for (final a in actions) a.label];
  }

  testWidgets('away from the show both links are offered', (tester) async {
    final labels = await labelsOn(tester, '/home');
    expect(labels, containsAll(['Go to Season', 'Go to Series']));
  });

  testWidgets('the season page leaves out Go to Season', (tester) async {
    final labels = await labelsOn(tester, '/item/season-1');
    expect(labels, isNot(contains('Go to Season')));
    expect(labels, contains('Go to Series'));
  });

  testWidgets('the show page leaves out Go to Series', (tester) async {
    final labels = await labelsOn(tester, '/item/series-1?serverId=server-1');
    expect(labels, contains('Go to Season'));
    expect(labels, isNot(contains('Go to Series')));
  });

  testWidgets('another season page still offers this episode\'s season', (
    tester,
  ) async {
    final labels = await labelsOn(tester, '/item/season-2');
    expect(labels, containsAll(['Go to Season', 'Go to Series']));
  });
}
