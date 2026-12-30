import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/ui/widgets/focus/focusable_wrapper.dart';
import 'package:moonfin/ui/widgets/focus/hub_focus_memory.dart';
import 'package:moonfin/ui/widgets/focus/locked_focus_row.dart';
import 'package:moonfin/ui/widgets/media_card.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:playback_core/playback_core.dart';

class _MockPlayback extends Mock implements PlaybackManager {}

AggregatedItem _item(String id, String type, {String serverId = 'server-1'}) =>
    AggregatedItem(
      id: id,
      serverId: serverId,
      rawData: {'Id': id, 'Type': type, 'Name': id},
    );

void main() {
  late QueueService queue;
  late FocusNode node;
  late GoRouter router;

  setUp(() {
    PlatformDetection.setTvMode(true);
    HubFocusMemory.set('play', 0);
    node = FocusNode();
    queue = QueueService();
    final playback = _MockPlayback();
    when(() => playback.queueService).thenReturn(queue);
    GetIt.instance.registerSingleton<PlaybackManager>(playback);
  });

  tearDown(() async {
    PlatformDetection.setTvMode(false);
    node.dispose();
    await GetIt.instance.reset();
  });

  Future<void> pump(WidgetTester tester, Widget card) async {
    router = GoRouter(
      initialLocation: '/home',
      routes: [
        GoRoute(
          path: '/home',
          builder: (_, _) => Scaffold(body: card),
        ),
        GoRoute(path: '/item/:id', builder: (_, _) => const SizedBox()),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    node.requestFocus();
    await tester.pumpAndSettle();
  }

  String location() => router.state.uri.toString();
  void open(String id) => router.push('/item/$id');

  Widget mediaCard(AggregatedItem item) => MediaCard(
    title: item.name,
    width: 100,
    focusNode: node,
    playItem: item,
    onTap: () => open(item.id),
    onLongPress: () {},
  );

  Widget row(List<AggregatedItem> items) => LockedFocusRow<AggregatedItem>(
    items: items,
    hubKey: 'play',
    itemExtent: 100,
    height: 100,
    focusNode: node,
    onTap: (_, item) => open(item.id),
    itemBuilder: (_, item, _, _) => Text(item.name),
  );

  final cards = <String, Widget Function(AggregatedItem)>{
    'a grid card': mediaCard,
    'a wrapped card': (item) => FocusableWrapper(
      focusNode: node,
      playItem: item,
      onSelect: () => open(item.id),
      child: Text(item.name),
    ),
    'a card in a row': (item) => row([item]),
    'a row of other things': (item) => LockedFocusRow<String>(
      items: const ['one'],
      hubKey: 'play',
      itemExtent: 100,
      height: 100,
      focusNode: node,
      playItemOf: (_) => item,
      onTap: (_, _) => open(item.id),
      itemBuilder: (_, label, _, _) => Text(label),
    ),
  };

  for (final MapEntry(key: name, value: build) in cards.entries) {
    testWidgets('Play on $name starts it and select opens it', (tester) async {
      await pump(tester, build(_item('ep-1', 'Episode')));
      expect(
        await tester.sendKeyEvent(LogicalKeyboardKey.mediaPlayPause),
        isTrue,
      );
      await tester.pumpAndSettle();
      expect(location(), '/item/ep-1?serverId=server-1&autoPlay=true');

      router.pop();
      await tester.pumpAndSettle();
      node.requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.select);
      await tester.pumpAndSettle();
      expect(location(), '/item/ep-1');
    });
  }

  testWidgets('Play follows the focused card of a row', (tester) async {
    await pump(tester, row([_item('m-1', 'Movie'), _item('s-2', 'Series')]));
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
    await tester.sendKeyEvent(LogicalKeyboardKey.mediaPlay);
    await tester.pumpAndSettle();
    expect(location(), '/item/s-2?serverId=server-1&autoPlay=true');
  });

  testWidgets('holding Play starts the title once', (tester) async {
    await pump(tester, mediaCard(_item('m-1', 'Movie')));
    await tester.sendKeyDownEvent(LogicalKeyboardKey.mediaPlayPause);
    expect(
      await tester.sendKeyRepeatEvent(LogicalKeyboardKey.mediaPlayPause),
      isTrue,
    );
    await tester.sendKeyRepeatEvent(LogicalKeyboardKey.mediaPlayPause);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.mediaPlayPause);
    await tester.pumpAndSettle();
    expect(location(), '/item/m-1?serverId=server-1&autoPlay=true');
    router.pop();
    await tester.pumpAndSettle();
    expect(location(), '/home');
  });

  Future<void> expectLeftAlone(WidgetTester tester, AggregatedItem item) async {
    await pump(tester, mediaCard(item));
    expect(
      await tester.sendKeyEvent(LogicalKeyboardKey.mediaPlayPause),
      isFalse,
    );
    await tester.pumpAndSettle();
    expect(location(), '/home');
  }

  testWidgets('music in the player keeps the button', (tester) async {
    queue.setQueue([_item('song', 'Audio')]);
    await expectLeftAlone(tester, _item('m-1', 'Movie'));
  });

  testWidgets('a media key off a TV is left alone', (tester) async {
    PlatformDetection.setTvMode(false);
    await expectLeftAlone(tester, _item('m-1', 'Movie'));
  });

  for (final item in [
    _item('p-1', 'Person'),
    _item('f-1', 'Folder'),
    _item('603', 'Movie', serverId: 'seerr'),
    _item('tmdb:603', 'Movie'),
  ]) {
    testWidgets("${item.type} ${item.id} on ${item.serverId} doesn't start", (
      tester,
    ) async {
      await expectLeftAlone(tester, item);
    });
  }
}
