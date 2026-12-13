import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:moonfin/data/services/avatar_pack_service.dart';
import 'package:moonfin/data/services/profile_picture_service.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/ui/widgets/avatar_picker.dart';
import 'package:moonfin/ui/widgets/paced_network_image.dart';
import 'package:moonfin/ui/widgets/profile_carousel.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:server_core/server_core.dart';

const _manifest = {
  'version': '1',
  'avatars': [
    {'id': 'avatar-001', 'group': 'people', 'label': 'Black curls'},
    {'id': 'avatar-002', 'group': 'people', 'label': 'Red cap'},
    {'id': 'avatar-141', 'group': 'animals', 'label': 'Fox'},
  ],
};

class _Avatars extends Fake implements AvatarPackService {
  final applied = <String>[];

  @override
  Future<AvatarPack> load() async =>
      AvatarPack.fromJson('http://jf.test', _manifest);

  @override
  Future<void> apply(
    AvatarPack pack,
    String id,
    ProfilePictureService pictures,
    UserImageUpload rules,
  ) async => applied.add(id);
}

class _Pictures extends Fake implements ProfilePictureService {}

void main() {
  late _Avatars avatars;
  late List<String> fetched;
  bool? uploadPhoto;

  setUp(() {
    avatars = _Avatars();
    fetched = [];
    uploadPhoto = null;
    PacedNetworkImage.httpGet = (url, {headers}) async {
      fetched.add('$url');
      return http.Response('', 404);
    };
  });

  tearDown(() {
    PacedNetworkImage.httpGet = http.get;
    PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic);
  });

  Future<void> open(WidgetTester tester, InterfaceLayout layout) async {
    PlatformDetection.setInterfaceLayout(layout);
    late BuildContext context;
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: Builder(
          builder: (c) {
            context = c;
            return const SizedBox();
          },
        ),
      ),
    );
    unawaited(
      showAvatarPicker(
        context,
        avatars: avatars,
        pictures: _Pictures(),
        rules: UserImageUpload.jellyfinAndEmby,
        current: const ProfileEntry(id: 'me', name: 'Me'),
      ).then((value) => uploadPhoto = value),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('desktop: labels are for screen readers only, tabs switch, '
      'and the picked avatar is used', (tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final semantics = tester.ensureSemantics();
    await open(tester, InterfaceLayout.desktop);

    expect(find.byType(Dialog), findsOneWidget);
    expect(
      tester.getSemantics(find.bySemanticsLabel('Black curls')),
      isSemantics(label: 'Black curls', isButton: true, hasTapAction: true),
    );
    expect(find.text('Black curls'), findsNothing);
    expect(find.bySemanticsLabel('Fox'), findsNothing);
    expect(
      fetched,
      contains('http://jf.test/Moonfin/Avatars/avatar-001/Thumb?v=1'),
    );

    final use = find.widgetWithText(FilledButton, 'Use this avatar');
    expect(tester.widget<FilledButton>(use).onPressed, isNull);

    await tester.tap(find.text('Animals'));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Black curls'), findsNothing);
    await tester.tap(find.bySemanticsLabel('Fox'));
    await tester.pumpAndSettle();
    await tester.tap(use);
    await tester.pumpAndSettle();

    expect(avatars.applied, ['avatar-141']);
    expect(find.text('Profile picture updated'), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('TV: starts on the first avatar and OK uses the focused one', (
    tester,
  ) async {
    await open(tester, InterfaceLayout.tv);

    expect(
      FocusManager.instance.primaryFocus?.debugLabel,
      'avatar_picker_first',
    );
    expect(find.text('Upload a photo'), findsNothing);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();

    expect(avatars.applied, ['avatar-002']);
    expect(find.text('Profile picture updated'), findsOneWidget);
  });

  testWidgets('TV: Back closes without changes', (tester) async {
    await open(tester, InterfaceLayout.tv);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    expect(find.text('Choose an avatar'), findsNothing);
    expect(avatars.applied, isEmpty);
    expect(uploadPhoto, isFalse);
  });

  testWidgets('phone: a sheet with four avatars a row', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await open(tester, InterfaceLayout.phone);

    expect(find.byType(BottomSheet), findsOneWidget);
    final grid = tester.widget<GridView>(find.byType(GridView));
    expect(
      (grid.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount)
          .crossAxisCount,
      4,
    );
    expect(find.text('Use this avatar'), findsOneWidget);
  });
}
