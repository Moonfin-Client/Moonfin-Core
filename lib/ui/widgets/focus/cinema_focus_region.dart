import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../preference/user_preferences.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../navigation/route_lifecycle_observer.dart';

/// Retains a mounted page's focus target while a child route covers it.
/// Grid/rail identity restoration still owns targets rebuilt by a refresh.
class CinemaFocusRegion extends StatefulWidget {
  const CinemaFocusRegion({super.key, required this.child, this.restoreFocus = true});

  final Widget child;
  final bool restoreFocus;

  @override
  State<CinemaFocusRegion> createState() => _CinemaFocusRegionState();
}

class _CinemaFocusRegionState extends State<CinemaFocusRegion> with RouteAware {
  final _region = FocusNode(debugLabel: 'cinemaPage', canRequestFocus: false);
  FocusNode? _lastFocused;
  FocusNode? _returnTarget;
  ModalRoute<dynamic>? _route;
  DateTime? _lastClick;
  int _generation = 0;

  @override
  void initState() {
    super.initState();
    FocusManager.instance.addListener(_remember);
    FocusManager.instance.addEarlyKeyEventHandler(_onKey);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route == _route) return;
    routeLifecycleObserver.unsubscribe(this);
    _route = route;
    if (route != null) routeLifecycleObserver.subscribe(this, route);
  }

  bool _contains(FocusNode? node) =>
      node != null && node.ancestors.contains(_region);

  void _remember() {
    if (!ThemeRegistry.cinemaPresentation || _route?.isCurrent != true) return;
    final node = FocusManager.instance.primaryFocus;
    if (_contains(node) && node is! FocusScopeNode) _lastFocused = node;
  }

  KeyEventResult _onKey(KeyEvent event) {
    if (!ThemeRegistry.cinemaPresentation ||
        _route?.isCurrent != true ||
        !_contains(FocusManager.instance.primaryFocus) ||
        event is! KeyDownEvent ||
        !(event.logicalKey.isDirectional || event.logicalKey.isSelectKey) ||
        !GetIt.instance.isRegistered<UserPreferences>() ||
        !GetIt.instance<UserPreferences>().get(UserPreferences.cinemaSoundFeedback)) {
      return KeyEventResult.ignored;
    }
    final now = DateTime.now();
    if (_lastClick == null || now.difference(_lastClick!) >= const Duration(milliseconds: 90)) {
      _lastClick = now;
      unawaited(_click());
    }
    return KeyEventResult.ignored;
  }

  Future<void> _click() async {
    try {
      await SystemSound.play(SystemSoundType.click);
    } on MissingPluginException {
      // Unsupported hosts keep navigation silent.
    } on PlatformException {
      // Platform feedback is best effort and must never block navigation.
    }
  }

  @override
  void didPushNext() {
    _generation++;
    _returnTarget = _lastFocused;
  }

  @override
  void didPopNext() {
    final generation = ++_generation;
    final target = _returnTarget;
    _returnTarget = null;
    if (!ThemeRegistry.cinemaPresentation || !widget.restoreFocus) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || generation != _generation ||
          !ThemeRegistry.cinemaPresentation || _route?.isCurrent != true) return;
      final node = target;
      if (node == null || !_contains(node) ||
          node.context?.mounted != true || !node.canRequestFocus) return;
      node.requestFocus();
      unawaited(Scrollable.ensureVisible(
        node.context!,
        duration: Duration.zero,
        alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
      ));
    });
  }

  @override
  void dispose() {
    routeLifecycleObserver.unsubscribe(this);
    FocusManager.instance.removeListener(_remember);
    FocusManager.instance.removeEarlyKeyEventHandler(_onKey);
    _region.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ThemeRegistry.cinemaPresentation
      ? Focus(focusNode: _region, skipTraversal: true, child: widget.child)
      : widget.child;
}
