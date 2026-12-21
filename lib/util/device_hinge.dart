import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

import 'platform_detection.dart';

/// How far a folding phone is open. The iOS runner sends these by name, so
/// its strings in HingeBridge follow any rename here.
enum HingeStatus { unknown, closed, partiallyOpen, fullyOpen }

/// Whether the system may show the status bar column, as UIKit's
/// UIVerticalBarBehavior. The iOS runner takes these by name.
enum VerticalBarBehavior { automatic, disabled }

/// The side of the screen the system's status bar column runs down.
enum VerticalBarEdge { left, right }

/// The status bar column a folding iPhone shows down one side of the screen.
@immutable
class VerticalBar {
  const VerticalBar({required this.edge, required this.items});

  /// Reads the map the iOS runner sends, or null when there is no column.
  static VerticalBar? fromMap(Object? map) {
    if (map is! Map) return null;
    final edge = switch (map['edge']) {
      'left' => VerticalBarEdge.left,
      'right' => VerticalBarEdge.right,
      _ => null,
    };
    final items = _rect(map['items']);
    if (edge == null || items == null) return null;
    return VerticalBar(edge: edge, items: items);
  }

  /// Where UIKit puts top bar items in a status bar band tall enough for them.
  static Rect? topBarFromMap(Object? map) =>
      map is Map ? _rect(map['topBar']) : null;

  static Rect? _rect(Object? ltrb) {
    if (ltrb is! List || ltrb.length != 4) return null;
    final v = [for (final n in ltrb) (n as num).toDouble()];
    return Rect.fromLTRB(v[0], v[1], v[2], v[3]);
  }

  final VerticalBarEdge edge;

  /// Where UIKit lays out bar items in the column.
  final Rect items;

  @override
  bool operator ==(Object other) =>
      other is VerticalBar && other.edge == edge && other.items == items;

  @override
  int get hashCode => Object.hash(edge, items);
}

/// A folding iPhone's hinge, reported by the iOS runner. Every other device
/// stays [HingeStatus.unknown].
class DeviceHinge {
  DeviceHinge._();

  static const _channel = MethodChannel('com.moonfin/hinge');
  static final _statusByName = HingeStatus.values.asNameMap();
  static final _status = ValueNotifier<HingeStatus>(HingeStatus.unknown);
  static final _verticalBar = ValueNotifier<VerticalBar?>(null);
  static final _topBar = ValueNotifier<Rect?>(null);
  static final Set<Object> _verticalBarDisabledClaims = Set.identity();
  static Timer? _verticalBarRefresh;
  static final _metricsObserver = _MetricsObserver();

  static ValueListenable<HingeStatus> get status => _status;

  /// The status bar column, or null where the system shows none.
  static ValueListenable<VerticalBar?> get verticalBar => _verticalBar;

  /// Where top bar items go in the status bar band, or null with no room.
  static ValueListenable<Rect?> get topBar => _topBar;

  static final Listenable _barChanges = Listenable.merge([
    _verticalBar,
    _topBar,
  ]);

  @visibleForTesting
  static set debugStatus(HingeStatus value) => _status.value = value;

  @visibleForTesting
  static set debugVerticalBar(VerticalBar? value) => _verticalBar.value = value;

  @visibleForTesting
  static set debugTopBar(Rect? value) => _topBar.value = value;

  @visibleForTesting
  static void debugReset() {
    WidgetsBinding.instance.removeObserver(_metricsObserver);
    _verticalBarRefresh?.cancel();
  }

  /// The gap left over the crease between the two halves of a split layout.
  static const creaseGap = 16.0;

  static void init() {
    if (kIsWeb || !PlatformDetection.isIOS) return;
    _channel.setMethodCallHandler((call) async {
      switch (call.method) {
        case 'statusChanged':
          _applyStatusName(call.arguments);
        case 'verticalBarChanged':
          _applyBarMap(call.arguments);
      }
    });
    // The runner may have sent a status before this handler was set.
    _channel
        .invokeMethod<Object?>('getStatus')
        .then(_applyStatusName)
        // A runner built without the bridge has nothing to answer with.
        .onError<MissingPluginException>((_, _) {});
    _fetchVerticalBar();
    WidgetsBinding.instance
      ..removeObserver(_metricsObserver)
      ..addObserver(_metricsObserver);
  }

  /// Asks for the column again once the window settles, since UIKit can move
  /// its items without a trait change.
  static void _scheduleVerticalBarRefresh() {
    _verticalBarRefresh?.cancel();
    _verticalBarRefresh = Timer(
      const Duration(milliseconds: 100),
      _fetchVerticalBar,
    );
  }

  static void _fetchVerticalBar() {
    _channel
        .invokeMethod<Object?>('getVerticalBar')
        .then(_applyBarMap)
        .onError<MissingPluginException>((_, _) {});
    // A reconnected scene starts a new view controller with the column on.
    if (_verticalBarBehavior == VerticalBarBehavior.disabled) {
      _sendVerticalBarBehavior(VerticalBarBehavior.disabled);
    }
  }

  static VerticalBarBehavior get _verticalBarBehavior =>
      _verticalBarDisabledClaims.isEmpty
      ? VerticalBarBehavior.automatic
      : VerticalBarBehavior.disabled;

  /// Sets [owner]'s preference. The column stays disabled while any owner
  /// asks for [VerticalBarBehavior.disabled].
  static void setVerticalBarBehavior(
    Object owner,
    VerticalBarBehavior behavior,
  ) {
    final was = _verticalBarBehavior;
    behavior == VerticalBarBehavior.disabled
        ? _verticalBarDisabledClaims.add(owner)
        : _verticalBarDisabledClaims.remove(owner);
    final now = _verticalBarBehavior;
    if (now == was || kIsWeb || !PlatformDetection.isIOS) return;
    _sendVerticalBarBehavior(now);
  }

  static void _sendVerticalBarBehavior(VerticalBarBehavior behavior) => _channel
      .invokeMethod<void>('setVerticalBarBehavior', behavior.name)
      .onError<MissingPluginException>((_, _) {});

  /// Where Back goes in the top band when there is no column, or null.
  /// Rebuilds the caller when it changes, below a [DeviceHingeScope].
  static Rect? topBarSlot(BuildContext context) {
    if (_barsHidden(context) || _verticalBar.value != null) return null;
    return _topBar.value;
  }

  /// Where buttons go in the status bar column, in window coordinates, or
  /// null. Rebuilds the caller when it changes, below a [DeviceHingeScope].
  static Rect? verticalBarSlot(BuildContext context) =>
      _barsHidden(context) ? null : _verticalBar.value?.items;

  static bool _barsHidden(BuildContext context) {
    context.dependOnInheritedWidgetOfExactType<DeviceHingeScope>();
    return context.dependOnInheritedWidgetOfExactType<NoVerticalBar>() != null;
  }

  static void _applyBarMap(Object? map) {
    _verticalBar.value = VerticalBar.fromMap(map);
    _topBar.value = VerticalBar.topBarFromMap(map);
  }

  static void _applyStatusName(Object? name) {
    _status.value = _statusByName[name] ?? HingeStatus.unknown;
  }

  /// Whether the phone stands half open like a laptop: the upper half is the
  /// screen and the lower half lies flat under the hands. A [State] that asks
  /// mixes in [HingeAware] to rebuild when the answer changes.
  static bool isLaptopPosture(BuildContext context) =>
      laptopFoldY(context) != null;

  /// How far down the screen the fold runs while the phone stands half open
  /// like a laptop, and null otherwise. The fold crosses the middle of the
  /// upright screen.
  static double? laptopFoldY(BuildContext context) {
    if (_status.value != HingeStatus.partiallyOpen) return null;
    final size = MediaQuery.sizeOf(context);
    return size.height > size.width ? size.height / 2 : null;
  }

  /// Lays [upper] out above the fold and [lower] below it. [topOffset] is how
  /// far down the screen this widget starts.
  static Widget splitAtFold(
    BuildContext context, {
    required double topOffset,
    required Widget upper,
    required Widget lower,
  }) {
    final fold = MediaQuery.sizeOf(context).height / 2;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: (fold - topOffset - creaseGap / 2).clamp(
            0.0,
            double.infinity,
          ),
          child: upper,
        ),
        const SizedBox(height: creaseGap),
        Expanded(child: lower),
      ],
    );
  }
}

/// Rebuilds a [State] when the hinge opens, closes or stops half way.
mixin HingeAware<T extends StatefulWidget> on State<T> {
  @override
  void initState() {
    super.initState();
    DeviceHinge.status.addListener(_onHingeChanged);
  }

  @override
  void dispose() {
    DeviceHinge.status.removeListener(_onHingeChanged);
    super.dispose();
  }

  /// Called before the rebuild when the hinge status changes.
  @protected
  void didChangeHinge() {}

  void _onHingeChanged() {
    didChangeHinge();
    setState(() {});
  }
}

/// Rebuilds the widgets below it that read a bar slot when the bars change.
class DeviceHingeScope extends InheritedNotifier<Listenable> {
  DeviceHingeScope({super.key, required super.child})
    : super(notifier: DeviceHinge._barChanges);
}

/// Keeps screens below it, such as a scaled-down preview, out of the bars.
class NoVerticalBar extends InheritedWidget {
  const NoVerticalBar({super.key, required super.child});

  @override
  bool updateShouldNotify(NoVerticalBar oldWidget) => false;
}

class _MetricsObserver with WidgetsBindingObserver {
  @override
  void didChangeMetrics() => DeviceHinge._scheduleVerticalBarRefresh();
}
