import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/services/server_messages_service.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/ui/widgets/server_messages_dialog.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late GoRouter router;
  late int closed;
  late bool finished;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<ServerMessagesService>(
      ServerMessagesService(store),
    );
    closed = 0;
    finished = false;
  });

  tearDown(() async {
    await GetIt.instance.reset();
  });

  Future<void> openOverFirstPage(WidgetTester tester) async {
    router = GoRouter(
      initialLocation: '/first',
      routes: [
        GoRoute(
          path: '/first',
          builder: (context, state) => const Scaffold(body: Text('first')),
        ),
        GoRoute(
          path: '/second',
          builder: (context, state) => const Scaffold(body: Text('second')),
        ),
      ],
    );
    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    );
    await tester.pumpAndSettle();

    final context = router.routerDelegate.navigatorKey.currentContext!;
    showServerMessagesDialog(
      context,
      onClosed: () => closed++,
    ).whenComplete(() => finished = true);
    await tester.pumpAndSettle();
    expect(isServerMessagesDialogOpen, isTrue);
  }

  testWidgets('closing the window counts as closed', (tester) async {
    await openOverFirstPage(tester);

    router.routerDelegate.navigatorKey.currentState!.pop();
    await tester.pumpAndSettle();

    expect(closed, 1);
    expect(finished, isTrue);
    expect(isServerMessagesDialogOpen, isFalse);
  });

  testWidgets('a window removed with the page under it does not count as '
      'closed', (tester) async {
    await openOverFirstPage(tester);

    router.go('/second');
    await tester.pumpAndSettle();

    expect(find.text('second'), findsOneWidget);
    expect(finished, isTrue);
    expect(closed, 0);
    expect(isServerMessagesDialogOpen, isFalse);
  });
}
