import 'dart:async';

import 'package:custom_tv_text_field/custom_tv_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/services/leaving_soon.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/widgets/leaving_soon_request_dialog.dart';
import 'package:moonfin/ui/widgets/seerr/seerr_text_field.dart';
import 'package:moonfin/ui/widgets/seerr/seerr_tv_controls.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late List<String> sent;
  late List<Completer<LeavingSoonRequestResult?>> replies;
  LeavingSoonRequestResult? answer;
  var closed = false;

  setUp(() async {
    await GetIt.instance.reset();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
    sent = [];
    replies = [];
    answer = null;
    closed = false;
  });

  tearDown(() => GetIt.instance.reset());

  final send = find.widgetWithText(SeerrDialogButton, 'Request deletion');

  Future<void> openDialog(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () async {
              answer = await showRequestDeletionDialog(
                context,
                title: 'Movie',
                send: (reason) {
                  sent.add(reason);
                  replies.add(Completer());
                  return replies.last.future;
                },
              );
              closed = true;
            },
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  testWidgets('a failed request keeps the dialog and the reason typed', (
    tester,
  ) async {
    await openDialog(tester);
    await tester.tap(send);
    expect(sent, isEmpty, reason: 'a reason is required');

    await tester.enterText(find.byType(TextField), ' Nobody watches it ');
    await tester.pump();
    await tester.tap(send);
    await tester.pump();
    expect(sent, ['Nobody watches it']);

    // Nothing closes it while the request is out.
    await tester.tap(find.text('Cancel'));
    await tester.binding.handlePopRoute();
    await tester.pump(const Duration(seconds: 1));
    expect(closed, isFalse);

    replies.last.complete(const LeavingSoonRequestResult(success: false));
    await tester.pumpAndSettle();
    expect(closed, isFalse);
    expect(find.text("The request didn't go through. Try again."), findsOne);
    expect(find.text(' Nobody watches it '), findsOne);

    await tester.tap(send);
    await tester.pump();
    replies.last.complete(
      const LeavingSoonRequestResult(success: true, statusCode: 200),
    );
    await tester.pumpAndSettle();
    expect(sent, hasLength(2));
    expect(closed, isTrue);
    expect(answer?.success, isTrue);
  });

  testWidgets('a title that can no longer be asked about closes it', (
    tester,
  ) async {
    await openDialog(tester);
    await tester.enterText(find.byType(TextField), 'Nobody watches it');
    await tester.pump();
    await tester.tap(send);
    await tester.pump();
    replies.last.complete(
      const LeavingSoonRequestResult(
        success: false,
        statusCode: 409,
        error: 'Already scheduled',
      ),
    );
    await tester.pumpAndSettle();
    expect(closed, isTrue);
    expect(answer?.error, 'Already scheduled');
  });

  testWidgets('the TV keyboard stays shut while the request is out', (
    tester,
  ) async {
    PlatformDetection.setTvMode(true);
    addTearDown(() => PlatformDetection.setTvMode(false));
    await openDialog(tester);
    tester
            .widget<SeerrTextField>(find.byType(SeerrTextField))
            .controller
            .text =
        'Nobody watches it';
    await tester.pump();
    await tester.tap(send);
    await tester.pump();
    expect(sent, hasLength(1));

    await tester.tap(find.byType(SeerrTextField), warnIfMissed: false);
    await tester.pump(const Duration(seconds: 1));
    expect(CustomTVTextField.isKeyboardVisibleNotifier.value, isFalse);

    replies.last.complete(
      const LeavingSoonRequestResult(success: true, statusCode: 200),
    );
    await tester.pumpAndSettle();
    expect(closed, isTrue);
    expect(answer?.success, isTrue);
  });
}
