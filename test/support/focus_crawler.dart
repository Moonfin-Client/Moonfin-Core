/// Crawls a TV screen's D-pad focus the way a remote would.
///
/// Starting from the screen's initial focus, it presses every arrow from every
/// node it reaches, a breadth first walk over focus states, and reports:
///
/// * a press that leaves nothing focused,
/// * a focused node drawn off screen,
/// * a target node no sequence of arrows reaches.
///
/// An arrow that leaves focus where it was is pressed up to three times more,
/// for rows that move a highlight inside one node, like four sort pills. Each
/// node is revisited with `requestFocus` before its presses, or by its key
/// path when it was swapped out, and the reported key sequence is the path
/// the walk first found it by.
library;

import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/util/platform_detection.dart';
import 'package:moonfin/util/tv_ui_scale.dart';
import 'package:moonfin_design/moonfin_design.dart';

const _arrows = [
  LogicalKeyboardKey.arrowUp,
  LogicalKeyboardKey.arrowDown,
  LogicalKeyboardKey.arrowLeft,
  LogicalKeyboardKey.arrowRight,
];

/// The most distinct nodes a walk visits, which keeps long rows from running
/// away.
const _maxNodes = 80;

/// A 1080p Android TV at density two: a 960x540 view that the app lays out on
/// the [kTvDesignWidth] canvas through [tvAppBuilder].
void useTvView(WidgetTester tester) {
  PlatformDetection.setInterfaceLayout(InterfaceLayout.tv);
  tester.view.physicalSize = const Size(960, 540);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  addTearDown(
    () => PlatformDetection.setInterfaceLayout(InterfaceLayout.automatic),
  );
}

/// `MaterialApp.builder` as app.dart wraps routes on a TV: the design canvas
/// and the active theme's text scale.
Widget tvAppBuilder(BuildContext context, Widget? child) => TvUiScale(
  child: MediaQuery(
    data: MediaQuery.of(
      context,
    ).copyWith(textScaler: TextScaler.linear(ThemeRegistry.active.textScale)),
    child: child ?? const SizedBox.shrink(),
  ),
);

/// Lets focus moves, their scrolls and any lazily built rows land, without
/// waiting on animations that never settle.
Future<void> settleFocus(WidgetTester tester) async {
  // A reveal scheduled after layout starts its ticker on the following
  // frame. Give it that first tick before advancing the animation clock.
  await tester.pump();
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 350));
  await tester.pump();
}

/// Walks focus from the current primary focus, which should be the screen's
/// initial focus, and returns what went wrong, one line each, empty when the
/// screen passed.
///
/// [screen] finds the widget whose focus nodes count. Its traversable nodes on
/// screen at the start are the targets, narrowed by [isTarget].
///
/// Jumping back to a node can leave a screen scrolled or highlighted in a way
/// no remote could, so when [repump] is given, a press that lost focus or
/// focused something off screen is tried again on a fresh screen, from the
/// start with arrows only, and dropped when it doesn't happen there.
///
/// With [arrowsFollowScreen], a Left that lands wholly to the right of where
/// it started, or a Right wholly to the left, goes wrong too.
Future<List<String>> crawlFocus(
  WidgetTester tester, {
  required Finder screen,
  bool Function(FocusNode node)? isTarget,
  Future<void> Function()? repump,
  bool arrowsFollowScreen = false,
}) async {
  final problems = <String>[];
  // Each press that went wrong, with what it said at the time.
  final suspects = <(List<LogicalKeyboardKey>, String)>[];
  final viewport =
      Offset.zero & tester.view.physicalSize / tester.view.devicePixelRatio;
  bool onScreen(FocusNode node) {
    if (!_mounted(node)) return false;
    final rect = node.rect;
    return !rect.isEmpty && rect.overlaps(viewport);
  }

  final screenElement = tester.element(screen);
  bool inScreen(FocusNode node) {
    final context = node.context;
    if (context == null || !context.mounted) return false;
    if (identical(context, screenElement)) return true;
    var found = false;
    context.visitAncestorElements((element) {
      found = identical(element, screenElement);
      return !found;
    });
    return found;
  }

  final targets = FocusManager.instance.rootScope.traversalDescendants
      .where(
        (node) =>
            node is! FocusScopeNode &&
            inScreen(node) &&
            onScreen(node) &&
            (isTarget?.call(node) ?? true),
      )
      .toSet();

  final start = FocusManager.instance.primaryFocus;
  if (_lost(start)) {
    problems.add('nothing is focused when the screen opens');
    return problems;
  }
  if (!onScreen(start!)) {
    problems.add(
      '${_describeFocusNode(start)} is focused off screen at the start',
    );
  }

  // A remote never jumps, so the path directional focus remembers would send
  // the opposite arrow back to where the last press came from, and the node
  // is scrolled into view the way an arrow that lands on it would.
  Future<void> jumpTo(FocusNode node) async {
    final scope = node.nearestScope;
    if (scope != null) {
      FocusTraversalGroup.maybeOfNode(node)?.invalidateScopeData(scope);
    }
    node.requestFocus();
    final context = node.context;
    if (context != null && context.mounted) {
      await Scrollable.ensureVisible(
        context,
        alignmentPolicy: node.rect.top < 0
            ? ScrollPositionAlignmentPolicy.keepVisibleAtStart
            : ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
      );
    }
    await settleFocus(tester);
  }

  /// Puts focus back on [node]. A node that was swapped out since it was
  /// reached, as when a rail closes, or that can't take focus from here, as
  /// with chrome a scrolled page hides, is walked back to along [path] from
  /// the start.
  Future<FocusNode?> goTo(FocusNode node, List<LogicalKeyboardKey> path) async {
    if (FocusManager.instance.primaryFocus == node) return node;
    if (_mounted(node)) {
      await jumpTo(node);
      if (FocusManager.instance.primaryFocus == node) return node;
    }
    if (!_mounted(start)) return null;
    await jumpTo(start);
    for (final key in path) {
      await tester.sendKeyEvent(key);
      await settleFocus(tester);
    }
    final here = FocusManager.instance.primaryFocus;
    return _lost(here) ? null : here;
  }

  final reached = <FocusNode, List<LogicalKeyboardKey>>{start: const []};
  final queue = Queue<FocusNode>()..add(start);
  while (queue.isNotEmpty && reached.length < _maxNodes) {
    final node = queue.removeFirst();
    final path = reached[node]!;
    for (final key in _arrows) {
      final here = await goTo(node, path);
      if (here == null) break;
      // A row that keeps one node while its highlight moves, a locked row or
      // a continue card with a button under it, only lets go on a later press.
      final steps = [...path];
      FocusNode? now;
      for (var press = 0; press < 4 && (press == 0 || now == here); press++) {
        await tester.sendKeyEvent(key);
        await settleFocus(tester);
        steps.add(key);
        now = FocusManager.instance.primaryFocus;
      }
      if (_lost(now)) {
        suspects.add((steps, 'focus is lost after ${_describeKeys(steps)}'));
        continue;
      }
      if (!onScreen(now!)) {
        suspects.add((
          steps,
          '${_describeFocusNode(now)} is focused off screen after '
              '${_describeKeys(steps)}',
        ));
      }
      if (arrowsFollowScreen && now != here && _mounted(here)) {
        final wrongWay = key == LogicalKeyboardKey.arrowLeft
            ? now.rect.left >= here.rect.right - 1
            : key == LogicalKeyboardKey.arrowRight &&
                  now.rect.right <= here.rect.left + 1;
        if (wrongWay) {
          problems.add(
            '${_describeKeys(steps)} moves the wrong way, from '
            '${_describeFocusNode(here)} to ${_describeFocusNode(now)}',
          );
        }
      }
      if (!reached.containsKey(now)) {
        reached[now] = steps;
        queue.add(now);
      }
    }
  }

  if (reached.length < _maxNodes) {
    for (final target in targets.difference(reached.keys.toSet())) {
      // A node swapped out as the screen changed, a rail opening for one, was
      // never there to reach.
      if (!_mounted(target)) continue;
      problems.add('${_describeFocusNode(target)} is never reached');
    }
  }
  for (final (steps, problem) in suspects) {
    if (repump == null) {
      problems.add(problem);
      continue;
    }
    await repump();
    for (final key in steps) {
      await tester.sendKeyEvent(key);
      await settleFocus(tester);
    }
    final now = FocusManager.instance.primaryFocus;
    if (_lost(now) || !onScreen(now!)) problems.add(problem);
  }
  return problems;
}

/// Presses Back from [from], the screen's initial focus, as Android delivers
/// it through the app's pop route, and expects [screen] to be gone. Some
/// screens take the first Back home to where they started, so a second press
/// is allowed.
Future<void> expectBackPops(
  WidgetTester tester,
  Finder screen, {
  FocusNode? from,
}) async {
  if (from != null && _mounted(from)) {
    from.requestFocus();
    await settleFocus(tester);
  }
  for (var press = 0; press < 2 && screen.evaluate().isNotEmpty; press++) {
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
  }
  expect(screen, findsNothing, reason: 'Back should leave the screen');
}

bool _lost(FocusNode? node) => node == null || node is FocusScopeNode;

bool _mounted(FocusNode? node) => node?.context?.mounted ?? false;

String _describeKeys(List<LogicalKeyboardKey> keys) => keys.isEmpty
    ? 'the start'
    : keys.map((k) => k.keyLabel.replaceFirst('Arrow ', '')).join(' > ');

String _describeFocusNode(FocusNode node) {
  final label = node.debugLabel;
  final context = node.context;
  if (context == null || !context.mounted) return '$label (gone)';
  final widget = context.widget;
  final text = find
      .descendant(
        of: find.byElementPredicate((e) => identical(e, context)),
        matching: find.byType(Text),
      )
      .evaluate()
      .map((e) => (e.widget as Text).data)
      .whereType<String>()
      .take(1)
      .firstOrNull;
  return [
    if (label != null && label.isNotEmpty) label,
    widget.runtimeType.toString(),
    if (text != null) '"$text"',
  ].join(' ');
}
