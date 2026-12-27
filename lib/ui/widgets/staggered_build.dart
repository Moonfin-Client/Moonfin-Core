import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

import '../../util/platform_detection.dart';

/// On a TV, shows [placeholder] until its turn comes, then builds [builder].
///
/// A whole row of cards takes a TV several frames' worth of time to build, so
/// building it in one go stalls the scroll that brings it in. Everything
/// waiting shares one queue that builds [perFrame] of them a frame.
class StaggeredBuild extends StatefulWidget {
  const StaggeredBuild({
    super.key,
    this.stagger = true,
    this.placeholder = const SizedBox.shrink(),
    required this.builder,
  });

  @visibleForTesting
  static const perFrame = 3;

  /// Whether to wait at all. Only the first build reads it.
  final bool stagger;
  final Widget placeholder;
  final WidgetBuilder builder;

  @override
  State<StaggeredBuild> createState() => _StaggeredBuildState();
}

class _StaggeredBuildState extends State<StaggeredBuild> {
  static final _waiting = <_StaggeredBuildState>{};
  static bool _frameRequested = false;

  late bool _ready = !widget.stagger || !PlatformDetection.isTV;

  static void _requestFrame() {
    if (_frameRequested || _waiting.isEmpty) return;
    _frameRequested = true;
    SchedulerBinding.instance.scheduleFrameCallback((_) {
      _frameRequested = false;
      for (final state in _waiting.take(StaggeredBuild.perFrame).toList()) {
        _waiting.remove(state);
        state._build();
      }
      _requestFrame();
    });
  }

  void _build() => setState(() => _ready = true);

  @override
  void initState() {
    super.initState();
    if (_ready) return;
    _waiting.add(this);
    _requestFrame();
  }

  @override
  void dispose() {
    _waiting.remove(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      _ready ? widget.builder(context) : widget.placeholder;
}
