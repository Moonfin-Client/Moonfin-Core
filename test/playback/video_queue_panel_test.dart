import 'dart:async';

import 'package:get_it/get_it.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/ui/screens/playback/player_media_row.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/ui/screens/playback/video_queue_panel.dart';
import 'package:playback_core/playback_core.dart';

AggregatedItem movie(String id, String name) => AggregatedItem(
  id: id,
  serverId: 'fixture',
  rawData: {'Id': id, 'Name': name, 'Type': 'Movie'},
);

Widget host(
  QueueService queue, {
  Future<void> Function(int)? select,
  Future<void> Function()? next,
  Future<void> Function()? previous,
  bool Function()? canNavigate,
  Listenable? navigationChanges,
  String? Function(dynamic)? imageUrlForItem,
  bool showOverview = true,
  void Function(String)? onError,
  Future<bool> Function(int)? selectResult,
}) => MaterialApp(
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  supportedLocales: AppLocalizations.supportedLocales,
  locale: const Locale('en'),
  home: Scaffold(
    body: SizedBox(
      height: 420,
      child: VideoQueuePanel(
        queue: queue,
        imageUrlForItem: imageUrlForItem,
        showOverview: showOverview,
        canNavigate: canNavigate,
        navigationChanges: navigationChanges,
        onError: onError,
        onSelect: selectResult ?? (i) async { await select?.call(i); return true; },
        onNext: () async { await next?.call(); return true; },
        onPrevious: () async { await previous?.call(); return true; },
      ),
    ),
  ),
);

void main() {
  for (final enabled in [false, true]) {
    testWidgets('shared Episode-style rows retain default focus policy enabled=$enabled', (tester) async {
      final node = FocusNode();
      addTearDown(node.dispose);
      var calls = 0;
      await tester.pumpWidget(MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: const [Locale('en')],
        home: Scaffold(body: PlayerMediaRow(
          item: movie('episode', 'Episode row'), imageUrl: null,
          isPlaying: false, showOverview: false, focusNode: node,
          onSelect: enabled ? () { calls++; } : null,
        )),
      ));
      node.requestFocus();
      await tester.pump();
      expect(node.hasFocus, enabled);
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      expect(calls, enabled ? 1 : 0);
    });
  }

  testWidgets('read-only queue supports D-pad browsing without activation', (tester) async {
    final queue = QueueService()..setQueue(List.generate(50, (i) => movie('$i', 'Row $i')));
    addTearDown(queue.dispose);
    var calls = 0;
    await tester.pumpWidget(host(queue, canNavigate: () => false, select: (_) async { calls++; }));
    await tester.pumpAndSettle();
    expect(Focus.of(tester.element(find.text('Row 0'))).hasFocus, isTrue);
    for (var i = 0; i < 10; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
    }
    expect(find.text('Row 10'), findsOneWidget);
    expect(Focus.of(tester.element(find.text('Row 10'))).hasFocus, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.tap(find.text('Row 10'));
    await tester.pumpAndSettle();
    expect(calls, 0);
    expect(queue.currentIndex, 0);
  });


  testWidgets('startup failure after cursor commit permits retry of that current occurrence', (tester) async {
    final queue = QueueService();
    addTearDown(queue.dispose);
    queue.setQueue([movie('a', 'A'), movie('b', 'B')]);
    var calls = 0;
    await tester.pumpWidget(host(queue, select: (index) async {
      calls++;
      queue.jumpTo(index);
      if (calls == 1) throw StateError('fixture startup failed');
    }));
    await tester.tap(find.byKey(const ValueKey('queue-item-1')));
    await tester.pumpAndSettle();
    expect(queue.currentIndex, 1);
    await tester.tap(find.byKey(const ValueKey('queue-item-1')));
    await tester.pumpAndSettle();
    expect(calls, 2);
  });

  testWidgets('handled failures report safe diagnostics and contain hook failures', (tester) async {
    final queue = QueueService();
    addTearDown(queue.dispose);
    queue.setQueue([movie('a', 'A'), movie('b', 'B')]);
    final messages = <String>[];
    await tester.pumpWidget(host(queue, select: (_) async {
      throw StateError('https://private.invalid/?X-Plex-Token=fixture-secret');
    }, onError: (message) {
      messages.add(message);
      throw StateError('fixture logger failure');
    }));
    await tester.tap(find.byKey(const ValueKey('queue-item-1')));
    await tester.pumpAndSettle();
    expect(messages, hasLength(1));
    expect(messages.single, contains('select'));
    expect(messages.single, contains('StateError'));
    expect(messages.single, isNot(contains('fixture-secret')));
    expect(messages.single, isNot(contains('private.invalid')));
    expect(tester.takeException(), isNull);
  });

  testWidgets('rejected navigation is quiet and does not become a playback failure', (tester) async {
    final queue = QueueService();
    addTearDown(queue.dispose);
    queue.setQueue([movie('a', 'A'), movie('b', 'B')]);
    var diagnostics = 0;
    await tester.pumpWidget(host(queue, selectResult: (_) async => false,
      onError: (_) => diagnostics++));
    await tester.tap(find.byKey(const ValueKey('queue-item-1')));
    await tester.pumpAndSettle();
    expect(queue.currentIndex, 0);
    expect(diagnostics, 0);
    expect(find.text('Error'), findsNothing);
  });

  testWidgets('late failure cannot attach retry state to a replacement queue', (tester) async {
    final queue = QueueService();
    addTearDown(queue.dispose);
    final gate = Completer<void>();
    var calls = 0;
    queue.setQueue([movie('a', 'A'), movie('b', 'B')]);
    await tester.pumpWidget(host(queue, select: (index) async {
      calls++;
      queue.jumpTo(index);
      await gate.future;
    }));
    await tester.tap(find.byKey(const ValueKey('queue-item-1')));
    await tester.pump();
    queue.setQueue([movie('new', 'New')]);
    gate.completeError(StateError('fixture old request failure'));
    await tester.pumpAndSettle();
    expect(find.text('Error'), findsNothing);
    await tester.tap(find.byKey(const ValueKey('queue-item-0')));
    await tester.pumpAndSettle();
    expect(calls, 1);
  });

  testWidgets('failure retry entitlement does not follow an identical-object duplicate', (tester) async {
    final queue = QueueService();
    addTearDown(queue.dispose);
    final repeated = movie('same', 'Same');
    queue.setQueue([repeated, repeated]);
    var calls = 0;
    await tester.pumpWidget(host(queue, select: (index) async {
      calls++;
      queue.jumpTo(index);
      throw StateError('fixture failed occurrence');
    }));
    await tester.tap(find.byKey(const ValueKey('queue-item-1')));
    await tester.pumpAndSettle();
    queue.jumpTo(0);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('queue-item-0')));
    await tester.pumpAndSettle();
    expect(calls, 1);
  });

  setUp(() async {
    await GetIt.instance.reset();
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    GetIt.instance.registerSingleton<UserPreferences>(UserPreferences(store));
  });
  tearDown(() => GetIt.instance.reset());
  testWidgets('unknown media does not acquire a misleading movie label', (
    tester,
  ) async {
    final queue = QueueService()
      ..setQueue([
        const AggregatedItem(id: 'unknown', serverId: 'fixture', rawData: {}),
      ]);
    addTearDown(queue.dispose);
    await tester.pumpWidget(host(queue));
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<PlayerMediaRow>(find.byKey(const ValueKey('queue-item-0')))
          .contextLabel,
      isEmpty,
    );
  });
  testWidgets(
    'card metadata and missing artwork degrade without losing queue actions',
    (tester) async {
      final film = AggregatedItem(
        id: 'f',
        serverId: 'fixture',
        rawData: {
          'Name': 'Fixture Movie',
          'Type': 'Movie',
          'ProductionYear': 2026,
          'OfficialRating': 'PG',
          'Overview': 'A fixture overview.',
        },
      );
      final queue = QueueService()..setQueue([film, movie('missing', '')]);
      addTearDown(queue.dispose);
      await tester.pumpWidget(
        host(
          queue,
          imageUrlForItem: (_) => throw StateError('offline fixture'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Movie · 2026 · PG'), findsOneWidget);
      expect(find.text('A fixture overview.'), findsOneWidget);
      expect(
        tester
            .widget<PlayerMediaRow>(find.byKey(const ValueKey('queue-item-1')))
            .title,
        isNotEmpty,
      );
      expect(find.byType(ClipRRect), findsNWidgets(2));
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(host(queue, showOverview: false));
      await tester.pumpAndSettle();
      expect(find.text('A fixture overview.'), findsNothing);
    },
  );

  testWidgets('keyboard focus does not change the playing occurrence marker', (
    tester,
  ) async {
    final queue = QueueService()
      ..setQueue([movie('a', 'First'), movie('b', 'Second')]);
    addTearDown(queue.dispose);
    await tester.pumpWidget(host(queue));
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(Focus.of(tester.element(find.text('Second'))).hasFocus, isTrue);
    expect(
      tester
          .widget<PlayerMediaRow>(find.byKey(const ValueKey('queue-item-0')))
          .isPlaying,
      isTrue,
    );
    expect(
      tester
          .widget<PlayerMediaRow>(find.byKey(const ValueKey('queue-item-1')))
          .isPlaying,
      isFalse,
    );
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('queue-item-0')),
        matching: find.byTooltip('Now Playing'),
      ),
      findsOneWidget,
    );
    expect(queue.currentIndex, 0);
  });

  testWidgets(
    'narrow touch layouts retain landscape art and readable bounded cards',
    (tester) async {
      tester.view.physicalSize = const Size(360, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final queue = QueueService()
        ..setQueue([
          movie('a', 'A very long movie title that must not overflow the card'),
          movie('b', 'Second'),
        ]);
      addTearDown(queue.dispose);
      var selected = -1;
      await tester.pumpWidget(
        host(
          queue,
          select: (i) async {
            selected = i;
          },
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('queue-item-1')));
      await tester.pumpAndSettle();
      expect(selected, 1);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'queue media cards provide landscape placeholders and a playing marker',
    (tester) async {
      final queue = QueueService()
        ..setQueue([movie('a', 'First'), movie('b', 'Second')]);
      addTearDown(queue.dispose);
      await tester.pumpWidget(host(queue));
      await tester.pumpAndSettle();
      expect(find.byType(ClipRRect), findsNWidgets(2));
      expect(find.byTooltip('Now Playing'), findsOneWidget);
      expect(find.text('1 / 2'), findsOneWidget);
      for (final thumb in find.byType(ClipRRect).evaluate()) {
        final size = tester.getSize(find.byWidget(thumb.widget));
        expect(size.width / size.height, closeTo(16 / 9, 0.01));
      }
    },
  );
  testWidgets('short queues fit their content instead of filling the dialog', (
    tester,
  ) async {
    final queue = QueueService()
      ..setQueue([movie('a', 'First'), movie('b', 'Second')]);
    addTearDown(queue.dispose);
    await tester.pumpWidget(host(queue));
    await tester.pumpAndSettle();
    expect(tester.getSize(find.byType(ListView)).height, lessThan(300));
  });
  testWidgets('pending keyboard navigation retains row focus', (tester) async {
    final queue = QueueService()
      ..setQueue([movie('a', 'First'), movie('b', 'Second')]);
    addTearDown(queue.dispose);
    final gate = Completer<void>();
    await tester.pumpWidget(
      host(
        queue,
        select: (index) async {
          await gate.future;
          queue.jumpTo(index);
        },
      ),
    );
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pumpAndSettle();
    expect(Focus.of(tester.element(find.text('Second'))).hasFocus, isTrue);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    expect(Focus.of(tester.element(find.text('Second'))).hasFocus, isTrue);
    gate.complete();
    await tester.pumpAndSettle();
    expect(Focus.of(tester.element(find.text('Second'))).hasFocus, isTrue);
  });
  testWidgets(
    'empty and single queues keep explicit boundary controls disabled',
    (tester) async {
      final queue = QueueService();
      addTearDown(queue.dispose);
      await tester.pumpWidget(host(queue));
      await tester.pumpAndSettle();
      expect(find.text('Queue is empty'), findsOneWidget);
      queue.setQueue([movie('one', 'Only item')]);
      await tester.pumpAndSettle();
      expect(find.text('Only item'), findsOneWidget);
      for (final label in ['Previous queue item', 'Next queue item']) {
        expect(
          tester
              .widget<IconButton>(
                find.byWidgetPredicate(
                  (w) => w is IconButton && w.tooltip == label,
                ),
              )
              .onPressed,
          isNull,
        );
      }
    },
  );
  testWidgets(
    'closing a panel during pending navigation does not set state after disposal',
    (tester) async {
      final queue = QueueService()
        ..setQueue([movie('a', 'First'), movie('b', 'Second')]);
      addTearDown(queue.dispose);
      final gate = Completer<void>();
      await tester.pumpWidget(host(queue, select: (i) => gate.future));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('queue-item-1')));
      await tester.pump();
      await tester.pumpWidget(const SizedBox());
      gate.complete();
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'coordinated playback can show the queue without allowing local navigation',
    (tester) async {
      final queue = QueueService()
        ..setQueue([movie('a', 'First'), movie('b', 'Second')]);
      addTearDown(queue.dispose);
      final allowed = ValueNotifier(false);
      addTearDown(allowed.dispose);
      var calls = 0;
      await tester.pumpWidget(
        host(
          queue,
          canNavigate: () => allowed.value,
          navigationChanges: allowed,
          next: () async {
            calls++;
          },
          select: (i) async {
            calls++;
          },
        ),
      );
      await tester.pumpAndSettle();
      final next = find.byWidgetPredicate(
        (w) => w is IconButton && w.tooltip == 'Next queue item',
      );
      expect(tester.widget<IconButton>(next).onPressed, isNull);
      expect(
        tester
            .widget<PlayerMediaRow>(find.byKey(const ValueKey('queue-item-1')))
            .onSelect,
        isNull,
      );
      expect(find.text('Second'), findsOneWidget);
      final disabledSemantics = find.descendant(
        of: find.byKey(const ValueKey('queue-item-1')),
        matching: find.byWidgetPredicate(
          (w) => w is Semantics && w.properties.button == true,
        ),
      );
      expect(
        tester.widget<Semantics>(disabledSemantics).properties.enabled,
        isFalse,
      );
      allowed.value = true;
      await tester.pumpAndSettle();
      await tester.tap(next);
      await tester.pumpAndSettle();
      expect(calls, 1);
    },
  );

  testWidgets(
    'opens a long queue at the current episode and supports D-pad selection',
    (tester) async {
      final queue = QueueService()
        ..setQueue(
          List.generate(
            200,
            (i) => AggregatedItem(
              id: 'e-$i',
              serverId: 'fixture',
              rawData: {
                'Id': 'e-$i',
                'Name': 'Episode $i',
                'Type': 'Episode',
                'SeriesName': 'Fixture Series',
                'ParentIndexNumber': 2,
                'IndexNumber': 3,
              },
            ),
          ),
          startIndex: 80,
        );
      addTearDown(queue.dispose);
      final selected = <int>[];
      await tester.pumpWidget(
        host(
          queue,
          select: (index) async {
            selected.add(index);
            queue.jumpTo(index);
          },
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Episode 80'), findsOneWidget);
      expect(find.text('Fixture Series · S2 E3'), findsWidgets);
      expect(
        find.byType(PlayerMediaRow).evaluate().length,
        lessThan(queue.length),
      );
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(selected, [81]);
      expect(queue.currentIndex, 81);
    },
  );
  testWidgets('a playback failure is contained and permits retry', (
    tester,
  ) async {
    final queue = QueueService()
      ..setQueue([movie('a', 'First'), movie('b', 'Second')]);
    addTearDown(queue.dispose);
    var attempts = 0;
    await tester.pumpWidget(
      host(
        queue,
        select: (index) async {
          if (attempts++ == 0) throw StateError('fixture failure');
          queue.jumpTo(index);
        },
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('queue-item-1')));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Error'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('queue-item-1')));
    await tester.pumpAndSettle();
    expect(queue.currentIndex, 1);
    expect(find.text('Error'), findsNothing);
  });
  testWidgets('explicit queue controls follow first and last boundaries', (
    tester,
  ) async {
    final queue = QueueService()
      ..setQueue([movie('a', 'First'), movie('b', 'Second')]);
    addTearDown(queue.dispose);
    await tester.pumpWidget(
      host(
        queue,
        next: () async {
          queue.next();
        },
        previous: () async {
          queue.previous();
        },
      ),
    );
    await tester.pumpAndSettle();
    IconButton button(String label) => tester.widget<IconButton>(
      find.byWidgetPredicate((w) => w is IconButton && w.tooltip == label),
    );
    expect(button('Previous queue item').onPressed, isNull);
    expect(button('Next queue item').onPressed, isNotNull);
    await tester.tap(find.byTooltip('Next queue item'));
    await tester.pumpAndSettle();
    expect(queue.currentIndex, 1);
    expect(button('Next queue item').onPressed, isNull);
    expect(button('Previous queue item').onPressed, isNotNull);
    await tester.tap(find.byTooltip('Previous queue item'));
    await tester.pumpAndSettle();
    expect(queue.currentIndex, 0);
  });
  testWidgets(
    'selects the requested duplicate occurrence once while navigation is pending',
    (tester) async {
      final repeated = movie('same', 'Repeat film');
      final original = [repeated, movie('other', 'Other film'), repeated];
      final queue = QueueService()..setQueue(original);
      addTearDown(queue.dispose);
      final pending = Completer<void>();
      final selected = <int>[];
      await tester.pumpWidget(
        host(
          queue,
          select: (index) async {
            selected.add(index);
            await pending.future;
            queue.jumpTo(index);
          },
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('queue-item-2')));
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('queue-item-2')));
      await tester.pump();
      expect(selected, [2]);
      expect(queue.items, orderedEquals(original));
      pending.complete();
      await tester.pumpAndSettle();
      expect(queue.currentIndex, 2);
      expect(queue.items, orderedEquals(original));
    },
  );
  testWidgets(
    'queue shows ordered duplicate occurrences and reacts to current index',
    (tester) async {
      final repeated = movie('same', 'Repeat film');
      final queue = QueueService()
        ..setQueue([repeated, movie('other', 'Other film'), repeated]);
      addTearDown(queue.dispose);
      await tester.pumpWidget(host(queue));
      await tester.pumpAndSettle();
      expect(find.text('Repeat film'), findsNWidgets(2));
      PlayerMediaRow tile(int i) =>
          tester.widget<PlayerMediaRow>(find.byKey(ValueKey('queue-item-$i')));
      expect(tile(0).isPlaying, isTrue);
      expect(tile(2).isPlaying, isFalse);
      queue.jumpTo(2);
      await tester.pumpAndSettle();
      expect(tile(0).isPlaying, isFalse);
      expect(tile(2).isPlaying, isTrue);
    },
  );
}
