import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/auth/models/server.dart';
import 'package:moonfin/auth/repositories/session_repository.dart';
import 'package:moonfin/auth/store/authentication_store.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/data/services/media_server_client_factory.dart';
import 'package:moonfin/data/utils/merged_copies.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/widgets/merged_copy_picker.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _AuthStore extends Mock implements AuthenticationStore {}

class _Session extends Mock implements SessionRepository {}

class _Factory extends Mock implements MediaServerClientFactory {}

Server _server(String id) => Server(
  id: id,
  name: 'Server $id',
  address: 'http://$id',
  version: '10.11.0',
  serverType: ServerType.jellyfin,
  dateAdded: DateTime(2026),
);

AggregatedItem _movie(String id, String serverId) => AggregatedItem(
  id: id,
  serverId: serverId,
  rawData: {
    'Id': id,
    'Name': 'Glass Orchard',
    'Type': 'Movie',
    'ProviderIds': {'Tmdb': '4242'},
  },
);

void main() {
  late _Session session;

  setUp(() async {
    await GetIt.instance.reset();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
    final auth = _AuthStore();
    when(auth.getServers).thenReturn([_server('a'), _server('b')]);
    GetIt.instance.registerSingleton<AuthenticationStore>(auth);
    session = _Session();
    GetIt.instance.registerSingleton<SessionRepository>(session);
    // No client, so the picker lists each copy without its details.
    final factory = _Factory();
    when(() => factory.getClientIfExists(any())).thenReturn(null);
    GetIt.instance.registerSingleton<MediaServerClientFactory>(factory);
  });

  tearDown(() async {
    forgetOpenedCopies();
    await GetIt.instance.reset();
  });

  Future<void> openCard(
    WidgetTester tester, {
    void Function(AggregatedItem copy)? open,
  }) async {
    final card = foldCopies([_movie('m1', 'a'), _movie('m2', 'b')]).single;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => openPickedCopy(context, card, open ?? (_) {}),
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  Finder markOf(String serverName) => find.descendant(
    of: find
        .ancestor(
          of: find.text(serverName),
          // Each option is a private row widget.
          matching: find.byWidgetPredicate(
            (widget) => widget.runtimeType.toString() == '_TrackRow',
          ),
        )
        .first,
    matching: find.byIcon(Icons.check_circle),
  );

  testWidgets('the signed-in server’s copy comes marked', (tester) async {
    when(() => session.activeServerId).thenReturn('b');

    await openCard(tester);

    expect(markOf('Server b'), findsOneWidget);
    expect(markOf('Server a'), findsNothing);
    // Closed, so the next test's picker isn't refused as a second one.
    Navigator.of(tester.element(find.text('Server a'))).pop();
    await tester.pumpAndSettle();
  });

  testWidgets('a pick made after the account changed opens nothing', (
    tester,
  ) async {
    when(() => session.activeServerId).thenReturn('b');
    when(() => session.accountSelectionGeneration).thenReturn(1);
    final opened = <AggregatedItem>[];

    await openCard(tester, open: opened.add);
    when(() => session.accountSelectionGeneration).thenReturn(2);
    await tester.tap(find.text('Server a'));
    await tester.pumpAndSettle();

    expect(opened, isEmpty);
    expect(openedCopiesOf('a', 'm1'), isEmpty);
  });

  testWidgets('a pick opens that copy and remembers the others', (
    tester,
  ) async {
    when(() => session.activeServerId).thenReturn('b');
    when(() => session.accountSelectionGeneration).thenReturn(1);
    final opened = <AggregatedItem>[];

    await openCard(tester, open: opened.add);
    await tester.tap(find.text('Server a'));
    await tester.pumpAndSettle();

    expect(opened.map((copy) => copy.id), ['m1']);
    expect(openedCopiesOf('a', 'm1').map((copy) => copy.id), ['m1', 'm2']);
  });
}
