import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/widgets/local_search_field.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late TextEditingController controller;
  late FocusNode focusNode;
  late List<String> reported;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
    PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
    controller = TextEditingController();
    focusNode = FocusNode();
    reported = [];
  });

  tearDown(() async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
    controller.dispose();
    focusNode.dispose();
    await GetIt.instance.reset();
  });

  Future<void> pumpField(
    WidgetTester tester, {
    TextEditingController? withController,
  }) => tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: LocalSearchField(
          controller: withController ?? controller,
          focusNode: focusNode,
          onChanged: reported.add,
        ),
      ),
    ),
  );

  // The Apple TV keyboard hands its text over in one piece once Done is
  // pressed, so that one change is the whole search.
  testWidgets('the first change to the text is reported', (tester) async {
    await pumpField(tester);

    controller.text = 'alto';

    expect(reported, ['alto']);
  });

  testWidgets('text the field opened with is not reported again', (
    tester,
  ) async {
    controller.text = 'alto';
    await pumpField(tester);

    controller.selection = const TextSelection.collapsed(offset: 4);
    expect(reported, isEmpty);

    controller.text = 'altov';
    expect(reported, ['altov']);
  });

  testWidgets('the first change after the controller is swapped is reported', (
    tester,
  ) async {
    await pumpField(tester);
    controller.text = 'alto';
    final replacement = TextEditingController();
    addTearDown(replacement.dispose);
    await pumpField(tester, withController: replacement);

    replacement.text = 'alto';

    expect(reported, ['alto', 'alto']);
  });

  for (final width in [111.0, 144.0, 152.0]) {
    testWidgets('a compact phone field of width $width leaves room for the query and Clear', (tester) async {
      PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
      controller.text = 'Channel 4';
      await tester.pumpWidget(MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: width,
              child: LocalSearchField(controller: controller, focusNode: focusNode, compact: true),
            ),
          ),
        ),
      ));

      expect(tester.getSize(find.byType(EditableText)).width, greaterThanOrEqualTo(48));
      expect(find.byIcon(Icons.search), width == 152 ? findsOneWidget : findsNothing);
      final clear = find.byTooltip('Clear');
      expect(tester.getSize(clear).shortestSide, greaterThanOrEqualTo(kMinInteractiveDimension));
      await tester.tap(clear);
      await tester.pump();
      expect(controller.text, isEmpty);
      expect(tester.getSize(find.byType(EditableText)).width, greaterThanOrEqualTo(48));
      final container = InputDecorator.containerOf(tester.element(find.byType(EditableText)));
      expect(container!.size.height, greaterThanOrEqualTo(kMinInteractiveDimension));
    });
  }

  testWidgets('a touch outside the phone field closes the keyboard', (
    tester,
  ) async {
    PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
    await pumpField(tester);
    await tester.enterText(find.byType(TextField), 'alto');
    await tester.pump();

    // Clear belongs to the field, so it leaves the keyboard up.
    await tester.tap(find.byIcon(Icons.close));
    await tester.pump();
    expect(controller.text, isEmpty);
    expect(tester.testTextInput.isVisible, isTrue);

    await tester.tapAt(const Offset(400, 500));
    await tester.pump();
    expect(tester.testTextInput.isVisible, isFalse);
  });
}
