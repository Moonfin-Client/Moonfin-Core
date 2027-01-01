import 'dart:async';

import 'package:flutter/material.dart' hide RepeatMode;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/playback/player_media_row.dart';
import 'package:moonfin/ui/screens/playback/video_queue_panel.dart';
import 'package:playback_core/playback_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

AggregatedItem movie(String id, String name) => AggregatedItem(
  id: id,
  serverId: 'fixture',
  rawData: {'Id': id, 'Name': name, 'Type': 'Movie'},
);

Widget host(
  QueueService queue, {
  Future<void> Function(int)? select,
  bool Function()? canNavigate,
  Listenable? navigationChanges,
  bool Function()? onShuffle,
  bool Function()? onRepeat,
}) => MaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  locale: const Locale('en'),
  home: Scaffold(
    body: SizedBox(
      height: 420,
      child: VideoQueuePanel(
        queue: queue,
        canNavigate: canNavigate,
        navigationChanges: navigationChanges,
        onShuffle: onShuffle,
        onRepeat: onRepeat,
        onSelect: (index) async => select?.call(index),
      ),
    ),
  ),
);

IconButton stepButton(WidgetTester tester, IconData icon) =>
    tester.widget<IconButton>(find.widgetWithIcon(IconButton, icon));

void main() {
  late QueueService queue;

  setUp(() async {
    await GetIt.instance.reset();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
    queue = QueueService();
  });
  tearDown(() async {
    queue.dispose();
    await GetIt.instance.reset();
  });

  testWidgets(
    'picking a row plays that item and the playing one is left alone',
    (tester) async {
      queue.setQueue([movie('a', 'A'), movie('b', 'B'), movie('c', 'C')]);
      final picked = <int>[];
      await tester.pumpWidget(host(queue, select: (i) async => picked.add(i)));
      await tester.tap(find.text('C'));
      await tester.tap(find.text('A'));
      await tester.pumpAndSettle();
      expect(picked, [2]);
    },
  );

  testWidgets('previous and next step through the queue and stop at its ends', (
    tester,
  ) async {
    queue.setQueue([movie('a', 'A'), movie('b', 'B')]);
    final picked = <int>[];
    await tester.pumpWidget(
      host(
        queue,
        select: (i) async {
          picked.add(i);
          queue.jumpTo(i);
        },
      ),
    );
    expect(stepButton(tester, Icons.skip_previous).onPressed, isNull);
    await tester.tap(find.byTooltip('Next queue item'));
    await tester.pumpAndSettle();
    expect(picked, [1]);
    expect(stepButton(tester, Icons.skip_next).onPressed, isNull);
    await tester.tap(find.byTooltip('Previous queue item'));
    await tester.pumpAndSettle();
    expect(picked, [1, 0]);
  });

  testWidgets('shuffle and repeat buttons only appear when handed a handler', (
    tester,
  ) async {
    queue.setQueue([movie('a', 'A'), movie('b', 'B')]);
    await tester.pumpWidget(host(queue));
    expect(find.byKey(const ValueKey('queue-shuffle')), findsNothing);
    expect(find.byKey(const ValueKey('queue-repeat')), findsNothing);
  });

  testWidgets('shuffle toggles the queue and shows when it is on', (
    tester,
  ) async {
    queue.setQueue([movie('a', 'A'), movie('b', 'B'), movie('c', 'C')]);
    var presses = 0;
    await tester.pumpWidget(
      host(
        queue,
        onShuffle: () {
          presses++;
          queue.toggleShuffle();
          return true;
        },
      ),
    );
    IconButton button() =>
        tester.widget<IconButton>(find.byKey(const ValueKey('queue-shuffle')));
    expect(button().isSelected, isFalse);
    await tester.tap(find.byKey(const ValueKey('queue-shuffle')));
    await tester.pumpAndSettle();
    expect(presses, 1);
    expect(queue.isShuffled, isTrue);
    expect(button().isSelected, isTrue);
    await tester.tap(find.byKey(const ValueKey('queue-shuffle')));
    await tester.pumpAndSettle();
    expect(queue.isShuffled, isFalse);
    expect(button().isSelected, isFalse);
  });

  testWidgets('shuffle needs more than one item', (tester) async {
    queue.setQueue([movie('a', 'A')]);
    await tester.pumpWidget(host(queue, onShuffle: () => true));
    expect(
      tester
          .widget<IconButton>(find.byKey(const ValueKey('queue-shuffle')))
          .onPressed,
      isNull,
    );
  });

  testWidgets('repeat steps through off, all and one with a tooltip each', (
    tester,
  ) async {
    queue.setQueue([movie('a', 'A'), movie('b', 'B')]);
    await tester.pumpWidget(
      host(
        queue,
        onRepeat: () {
          queue.toggleRepeat();
          return true;
        },
      ),
    );
    expect(find.byTooltip('Repeat: off'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('queue-repeat')));
    await tester.pumpAndSettle();
    expect(queue.repeatMode, RepeatMode.repeatAll);
    expect(find.byTooltip('Repeat: all'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('queue-repeat')));
    await tester.pumpAndSettle();
    expect(queue.repeatMode, RepeatMode.repeatOne);
    expect(find.byTooltip('Repeat: one'), findsOneWidget);
    expect(find.byIcon(Icons.repeat_one), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('queue-repeat')));
    await tester.pumpAndSettle();
    expect(queue.repeatMode, RepeatMode.none);
    expect(find.byTooltip('Repeat: off'), findsOneWidget);
  });

  testWidgets('mode buttons are off while the queue cannot be changed', (
    tester,
  ) async {
    queue.setQueue([movie('a', 'A'), movie('b', 'B')]);
    var allowed = true;
    var calls = 0;
    await tester.pumpWidget(
      host(
        queue,
        canNavigate: () => allowed,
        onShuffle: () => ++calls > 0,
        onRepeat: () => ++calls > 0,
      ),
    );
    allowed = false;
    await tester.tap(find.byKey(const ValueKey('queue-shuffle')));
    await tester.tap(find.byKey(const ValueKey('queue-repeat')));
    await tester.pumpAndSettle();
    expect(calls, 0);
    queue.toggleRepeat(); // rebuild with canNavigate now false
    await tester.pumpAndSettle();
    for (final key in ['queue-shuffle', 'queue-repeat']) {
      expect(
        tester.widget<IconButton>(find.byKey(ValueKey(key))).onPressed,
        isNull,
      );
    }
  });

  testWidgets('with repeat all, next wraps to the first item', (tester) async {
    queue
      ..setQueue([movie('a', 'A'), movie('b', 'B')], startIndex: 1)
      ..toggleRepeat();
    expect(queue.repeatMode, RepeatMode.repeatAll);
    final picked = <int>[];
    await tester.pumpWidget(host(queue, select: (i) async => picked.add(i)));
    await tester.tap(find.byTooltip('Next queue item'));
    await tester.pumpAndSettle();
    expect(picked, [0]);
  });

  testWidgets('stepping scrolls the item it starts into view', (tester) async {
    queue
      ..setQueue(List.generate(8, (i) => movie('$i', 'Row $i')), startIndex: 7)
      ..toggleRepeat();
    await tester.pumpWidget(host(queue, select: (_) async {}));
    expect(find.text('Row 0'), findsNothing);
    await tester.tap(find.byTooltip('Next queue item'));
    await tester.pumpAndSettle();
    expect(find.text('Row 0'), findsOneWidget);
  });

  testWidgets('a second press while one is starting is ignored', (
    tester,
  ) async {
    queue.setQueue([movie('a', 'A'), movie('b', 'B'), movie('c', 'C')]);
    final gate = Completer<void>();
    final picked = <int>[];
    await tester.pumpWidget(
      host(
        queue,
        select: (i) async {
          picked.add(i);
          await gate.future;
        },
      ),
    );
    await tester.tap(find.text('B'));
    await tester.pump();
    expect(find.byType(LinearProgressIndicator), findsOneWidget);
    await tester.tap(find.text('C'));
    await tester.pump();
    gate.complete();
    await tester.pumpAndSettle();
    expect(picked, [1]);
  });

  testWidgets('a failed start shows an error and that row can be tried again', (
    tester,
  ) async {
    queue.setQueue([movie('a', 'A'), movie('b', 'B')]);
    var calls = 0;
    await tester.pumpWidget(
      host(
        queue,
        select: (i) async {
          calls++;
          queue.jumpTo(i);
          if (calls == 1) throw StateError('fixture start failed');
        },
      ),
    );
    await tester.tap(find.text('B'));
    await tester.pumpAndSettle();
    expect(find.text('Error'), findsOneWidget);
    expect(queue.currentIndex, 1);
    await tester.tap(find.text('B'));
    await tester.pumpAndSettle();
    expect(calls, 2);
    expect(find.text('Error'), findsNothing);
  });

  testWidgets('the error follows the failed duplicate through mode changes', (
    tester,
  ) async {
    final duplicate = movie('a', 'A');
    queue.setQueue([duplicate, movie('b', 'B'), duplicate]);
    final picked = <int>[];
    await tester.pumpWidget(
      host(
        queue,
        select: (index) async {
          picked.add(index);
          queue.jumpTo(index);
          if (picked.length == 1) throw StateError('fixture');
        },
      ),
    );
    await tester.tap(find.byKey(const ValueKey('queue-item-2')));
    await tester.pumpAndSettle();
    queue.toggleRepeat();
    await tester.pumpAndSettle();
    expect(find.text('Error'), findsOneWidget);
    queue.toggleShuffle();
    await tester.pumpAndSettle();
    expect(queue.currentIndex, 0);
    expect(find.text('Error'), findsOneWidget);
    expect(find.text(' · 1 / 3'), findsOneWidget);
    queue.toggleShuffle();
    await tester.pumpAndSettle();
    expect(queue.currentIndex, 2);
    expect(find.text('Error'), findsOneWidget);
    expect(find.text(' · 3 / 3'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('queue-item-2')));
    await tester.pumpAndSettle();
    expect(picked, [2, 2]);
    expect(find.text('Error'), findsNothing);
  });

  for (final replace in [false, true]) {
    testWidgets(
      'the failed occurrence clears on removal or replacement ($replace)',
      (tester) async {
        final duplicate = movie('b', 'B');
        queue.setQueue([duplicate, duplicate]);
        await tester.pumpWidget(
          host(queue, select: (_) async => throw StateError('fixture')),
        );
        await tester.tap(find.byKey(const ValueKey('queue-item-1')));
        await tester.pumpAndSettle();
        expect(find.text('Error'), findsOneWidget);
        if (replace) {
          queue.setQueue([duplicate, duplicate]);
        } else {
          queue.removeAt(1);
        }
        await tester.pumpAndSettle();
        expect(find.text('Error'), findsNothing);
      },
    );
  }

  testWidgets('a mode button is disabled without a selected entry', (
    tester,
  ) async {
    queue.addItems([movie('a', 'A'), movie('b', 'B')]);
    var changes = 0;
    await tester.pumpWidget(
      host(
        queue,
        onShuffle: () {
          changes++;
          return true;
        },
        onRepeat: () {
          changes++;
          return true;
        },
      ),
    );
    await tester.tap(find.byKey(const ValueKey('queue-shuffle')));
    await tester.tap(find.byKey(const ValueKey('queue-repeat')));
    expect(changes, 0);
  });

  testWidgets('the error remains when entries are appended', (tester) async {
    queue.setQueue([movie('a', 'A'), movie('b', 'B')]);
    await tester.pumpWidget(
      host(queue, select: (_) async => throw StateError('fixture')),
    );
    await tester.tap(find.text('B'));
    await tester.pumpAndSettle();
    expect(find.text('Error'), findsOneWidget);
    queue.addItems([movie('c', 'C')]);
    await tester.pumpAndSettle();
    expect(find.text('Error'), findsOneWidget);
  });

  testWidgets('a queue it can only look at still scrolls with the D-pad', (
    tester,
  ) async {
    queue.setQueue(List.generate(30, (i) => movie('$i', 'Row $i')));
    var calls = 0;
    await tester.pumpWidget(
      host(queue, canNavigate: () => false, select: (_) async => calls++),
    );
    await tester.pumpAndSettle();
    for (var i = 0; i < 8; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
    }
    expect(Focus.of(tester.element(find.text('Row 8'))).hasFocus, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.tap(find.text('Row 8'));
    await tester.pumpAndSettle();
    expect(calls, 0);
    expect(stepButton(tester, Icons.skip_next).onPressed, isNull);
  });

  testWidgets('it becomes read only as soon as a party takes over', (
    tester,
  ) async {
    queue.setQueue([movie('a', 'A'), movie('b', 'B')]);
    final allowed = ValueNotifier(true);
    addTearDown(allowed.dispose);
    var calls = 0;
    await tester.pumpWidget(
      host(
        queue,
        canNavigate: () => allowed.value,
        navigationChanges: allowed,
        select: (_) async => calls++,
      ),
    );
    expect(stepButton(tester, Icons.skip_next).onPressed, isNotNull);
    allowed.value = false;
    await tester.pump();
    expect(stepButton(tester, Icons.skip_next).onPressed, isNull);
    await tester.tap(find.text('B'));
    await tester.pumpAndSettle();
    expect(calls, 0);
  });

  testWidgets('episodes say their show, season and number', (tester) async {
    queue.setQueue([
      AggregatedItem(
        id: 'e',
        serverId: 'fixture',
        rawData: {
          'Id': 'e',
          'Name': 'Pilot',
          'Type': 'Episode',
          'SeriesName': 'The Show',
          'ParentIndexNumber': 1,
          'IndexNumber': 2,
        },
      ),
    ]);
    await tester.pumpWidget(host(queue));
    expect(find.textContaining('The Show'), findsOneWidget);
    expect(find.text('Pilot'), findsOneWidget);
  });

  testWidgets('a short queue sizes to its rows instead of the whole dialog', (
    tester,
  ) async {
    queue.setQueue([movie('a', 'A')]);
    await tester.pumpWidget(host(queue));
    final panel = tester.getSize(
      find
          .descendant(
            of: find.byType(VideoQueuePanel),
            matching: find.byType(Material),
          )
          .first,
    );
    expect(panel.height, lessThan(420));
  });

  testWidgets('a row without an action still takes focus', (tester) async {
    final node = FocusNode();
    addTearDown(node.dispose);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: PlayerMediaRow(
            item: movie('a', 'A'),
            imageUrl: null,
            isPlaying: false,
            showOverview: false,
            focusNode: node,
            onSelect: null,
          ),
        ),
      ),
    );
    node.requestFocus();
    await tester.pump();
    expect(node.hasFocus, isTrue);
  });

  group('mode buttons show every state distinctly', () {
    Icon iconOf(WidgetTester tester, String key) => tester.widget<Icon>(
      find.descendant(
        of: find.byKey(ValueKey(key)),
        matching: find.byType(Icon),
      ),
    );
    bool barShown(String key) =>
        find.byKey(ValueKey('$key-active')).evaluate().isNotEmpty;
    // Material's filled "_on" glyphs drew as solid squares on a Fire TV.
    final filled = {
      Icons.shuffle_on,
      Icons.repeat_on,
      Icons.repeat_one_on,
    }.map((icon) => icon.codePoint).toSet();

    Future<void> pumpModes(WidgetTester tester) async {
      queue.setQueue([for (var i = 0; i < 4; i++) movie('m$i', 'Entry $i')]);
      await tester.pumpWidget(
        host(
          queue,
          onShuffle: () {
            queue.toggleShuffle();
            return true;
          },
          onRepeat: () {
            queue.toggleRepeat();
            return true;
          },
        ),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('repeat off, all and one differ in glyph, colour, bar and label', (
      tester,
    ) async {
      await pumpModes(tester);
      final expected = [
        (Icons.repeat, false, 'Repeat: off'),
        (Icons.repeat, true, 'Repeat: all'),
        (Icons.repeat_one, true, 'Repeat: one'),
      ];
      final looks = <String>{};
      for (final (glyph, active, label) in expected) {
        final shown = iconOf(tester, 'queue-repeat');
        expect(shown.icon, glyph, reason: label);
        expect(filled.contains(shown.icon!.codePoint), isFalse, reason: label);
        expect(barShown('queue-repeat'), active, reason: label);
        expect(find.byTooltip(label), findsOneWidget, reason: label);
        looks.add('${shown.icon!.codePoint}/${shown.color}/$active');
        await tester.tap(find.byKey(const ValueKey('queue-repeat')));
        await tester.pumpAndSettle();
      }
      expect(looks.length, 3, reason: 'every repeat state looks different');
      expect(queue.repeatMode, RepeatMode.none);
    });

    testWidgets('shuffle off and on differ and are labelled', (tester) async {
      await pumpModes(tester);
      final off = iconOf(tester, 'queue-shuffle');
      expect(off.icon, Icons.shuffle);
      expect(barShown('queue-shuffle'), isFalse);
      expect(find.byTooltip('Shuffle: Off'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('queue-shuffle')));
      await tester.pumpAndSettle();

      final on = iconOf(tester, 'queue-shuffle');
      expect(on.icon, Icons.shuffle);
      expect(filled.contains(on.icon!.codePoint), isFalse);
      expect(on.color, isNot(off.color));
      expect(barShown('queue-shuffle'), isTrue);
      expect(find.byTooltip('Shuffle'), findsOneWidget);
    });
  });
}
