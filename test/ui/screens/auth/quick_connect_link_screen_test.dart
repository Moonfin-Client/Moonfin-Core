import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin/auth/repositories/user_repository.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/ui/screens/auth/quick_connect_link_screen.dart';
import 'package:server_core/server_core.dart';

class _Auth extends Fake implements AuthApi {
  _Auth(this.answer);

  final bool answer;
  final codes = <String>[];

  @override
  Future<bool> authorizeQuickConnect(String code, {String? userId}) async {
    codes.add(code);
    return answer;
  }
}

class _Client extends Fake implements MediaServerClient {
  _Client(this.authApi);

  @override
  final AuthApi authApi;

  @override
  ServerType get serverType => ServerType.jellyfin;
}

void main() {
  tearDown(() => GetIt.instance.reset());

  Future<_Auth> pump(WidgetTester tester, {bool answer = true}) async {
    final auth = _Auth(answer);
    GetIt.instance
      ..registerSingleton<MediaServerClient>(_Client(auth))
      ..registerSingleton<UserRepository>(UserRepository());
    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: QuickConnectApproval(code: '123456'),
      ),
    );
    await tester.pumpAndSettle();
    return auth;
  }

  testWidgets('opening the link approves nothing by itself', (tester) async {
    final auth = await pump(tester);
    expect(find.text('123 456'), findsOneWidget);
    expect(auth.codes, isEmpty);
  });

  testWidgets('Authorize signs the device in once', (tester) async {
    final auth = await pump(tester);
    await tester.tap(find.text('Authorize'));
    await tester.pumpAndSettle();
    expect(auth.codes, ['123456']);
    expect(find.text('Quick Connect request authorized.'), findsOneWidget);
    expect(find.text('Authorize'), findsNothing);
  });

  testWidgets('a code the server refuses says so', (tester) async {
    await pump(tester, answer: false);
    await tester.tap(find.text('Authorize'));
    await tester.pumpAndSettle();
    expect(
      find.text('Quick Connect code is invalid or expired.'),
      findsOneWidget,
    );
  });
}
