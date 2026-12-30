import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/viewmodels/live_tv_guide_view_model.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/livetv/guide/guide_group_picker.dart';
import 'package:moonfin/ui/screens/livetv/guide/guide_search_sheet.dart';
import 'package:server_core/server_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _MockClient extends Mock implements MediaServerClient {}

class _MockLiveTvApi extends Mock implements LiveTvApi {}

class _MockImageApi extends Mock implements ImageApi {}

void main() {
  late LiveTvGuideViewModel vm;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    if (!GetIt.instance.isRegistered<UserPreferences>()) {
      GetIt.instance.registerSingleton(UserPreferences(store));
    }

    final client = _MockClient();
    final liveTv = _MockLiveTvApi();
    final images = _MockImageApi();
    when(() => client.serverType).thenReturn(ServerType.plex);
    when(() => client.liveTvApi).thenReturn(liveTv);
    when(() => client.imageApi).thenReturn(images);
    when(() => client.userId).thenReturn('u');
    when(
      () => images.getPrimaryImageUrl(
        any(),
        maxWidth: any(named: 'maxWidth'),
        maxHeight: any(named: 'maxHeight'),
        tag: any(named: 'tag'),
      ),
    ).thenReturn('');
    when(
      () => liveTv.getChannels(
        sortBy: any(named: 'sortBy'),
        sortOrder: any(named: 'sortOrder'),
        fields: any(named: 'fields'),
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        userId: any(named: 'userId'),
        addCurrentProgram: any(named: 'addCurrentProgram'),
      ),
    ).thenAnswer(
      (_) async => {
        'Items': [
          {
            'Id': '1',
            'Name': 'ESPN',
            'ChannelNumber': '101',
            'ChannelGroups': ['US | Sports'],
            'SourceId': 'iptv:p1',
            'SourceName': 'Dispatcharr',
          },
          {
            'Id': '2',
            'Name': 'CNN',
            'ChannelNumber': '102',
            'ChannelGroups': ['US | News'],
            'SourceId': 'plex:dvr:2',
            'SourceName': 'Plex Tuner',
          },
        ],
      },
    );
    final now = DateTime.now().toUtc();
    when(
      () => liveTv.getGuide(
        startDate: any(named: 'startDate'),
        endDate: any(named: 'endDate'),
        channelIds: any(named: 'channelIds'),
        isMovie: any(named: 'isMovie'),
        isSeries: any(named: 'isSeries'),
        isSports: any(named: 'isSports'),
        isNews: any(named: 'isNews'),
        isKids: any(named: 'isKids'),
        fields: any(named: 'fields'),
        enableTotalRecordCount: any(named: 'enableTotalRecordCount'),
        enableImages: any(named: 'enableImages'),
        enableUserData: any(named: 'enableUserData'),
        userId: any(named: 'userId'),
      ),
    ).thenAnswer(
      (_) async => {
        'Items': [
          {
            'Id': 'p1',
            'ChannelId': '1',
            'Name': 'SportsCenter',
            'StartDate': now.subtract(const Duration(minutes: 5)).toIso8601String(),
            'EndDate': now.add(const Duration(hours: 1)).toIso8601String(),
          },
        ],
      },
    );
    vm = LiveTvGuideViewModel(client);
    await vm.load();
  });

  tearDown(() async {
    vm.dispose();
  });

  Widget host(Widget child) => MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(body: child),
  );

  testWidgets('group picker filters groups and selects one', (tester) async {
    await tester.pumpWidget(
      host(
        Builder(
          builder: (context) => ElevatedButton(
            onPressed: () => showGuideGroupPicker(
              context: context,
              viewModel: vm,
            ),
            child: const Text('Open Picker'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open Picker'));
    await tester.pumpAndSettle();

    expect(find.text('US | Sports'), findsOneWidget);
    expect(find.text('US | News'), findsOneWidget);
    expect(find.textContaining('Dispatcharr'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'sports');
    await tester.pumpAndSettle();
    expect(find.text('US | Sports'), findsOneWidget);
    expect(find.text('US | News'), findsNothing);

    await tester.tap(find.text('US | Sports'));
    await tester.pumpAndSettle();
    expect(vm.selectedGroup, 'US | Sports');
    expect(vm.filteredChannels.map((c) => c.id), ['1']);
  });

  testWidgets('search sheet returns channels and live programs', (tester) async {
    String? watched;
    await tester.pumpWidget(
      host(
        Builder(
          builder: (context) => ElevatedButton(
            onPressed: () => showGuideSearchSheet(
              context: context,
              viewModel: vm,
              use24HourClock: false,
              onWatchChannel: (id) => watched = id,
              onSelectProgram: (_) {},
            ),
            child: const Text('Open Search'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Open Search'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'sport');
    await tester.pumpAndSettle();
    expect(find.text('101  ESPN'), findsOneWidget);
    expect(find.text('ESPN'), findsOneWidget);
    expect(find.text('SportsCenter'), findsOneWidget);
    expect(find.text('LIVE'), findsOneWidget);

    await tester.tap(find.textContaining('101'));
    await tester.pumpAndSettle();
    expect(watched, '1');
  });
}
