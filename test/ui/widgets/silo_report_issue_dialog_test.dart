import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/viewmodels/item_detail_view_model.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/ui/widgets/silo_report_issue_dialog.dart';
import 'package:server_silo/server_silo.dart';

class _MockViewModel extends Mock implements ItemDetailViewModel {}

void main() {
  final l10n = lookupAppLocalizations(const Locale('en'));
  late _MockViewModel vm;
  late List<String> ids;

  setUp(() {
    vm = _MockViewModel();
    ids = [];
    when(() => vm.siloIssueCategories).thenReturn(['video', 'other']);
    when(() => vm.siloIssueGoesToTracker(any())).thenReturn(false);
    when(
      () => vm.submitSiloIssue(
        submissionId: any(named: 'submissionId'),
        category: any(named: 'category'),
        description: any(named: 'description'),
      ),
    ).thenAnswer((call) async {
      ids.add(call.namedArguments[#submissionId] as String);
      throw const SiloIssueReportError(SiloIssueReportFailure.quota);
    });
  });

  testWidgets('a refusal stays up until the description changes, and sending '
      'the same report again keeps its id', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: SiloReportIssueDialog(vm: vm)),
      ),
    );
    final field = find.byType(TextField);
    await tester.enterText(field, 'Out of sync');
    await tester.tap(find.text(l10n.submitReport));
    await tester.pump();
    expect(find.text(l10n.issueReportQuota), findsOneWidget);

    tester.widget<TextField>(field).controller!.selection =
        const TextSelection.collapsed(offset: 3);
    await tester.pump();
    expect(find.text(l10n.issueReportQuota), findsOneWidget);

    await tester.tap(find.text(l10n.submitReport));
    await tester.pump();
    expect(ids, hasLength(2));
    expect(ids.last, ids.first);

    await tester.enterText(field, 'Out of sync by a second');
    await tester.pump();
    expect(find.text(l10n.issueReportQuota), findsNothing);
  });

  testWidgets('the tracker notice follows the picked category', (
    tester,
  ) async {
    when(() => vm.siloIssueGoesToTracker('video')).thenReturn(true);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: SiloReportIssueDialog(vm: vm)),
      ),
    );
    expect(find.text(l10n.issueReportSharedWithTracker), findsOneWidget);

    await tester.tap(find.text(l10n.other));
    await tester.pump();
    expect(find.text(l10n.issueReportPrivate), findsOneWidget);
  });
}
