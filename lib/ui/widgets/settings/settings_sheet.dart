import 'package:flutter/gestures.dart' show kMinFlingVelocity;
import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../l10n/app_localizations.dart';
import '../scroll_gutter.dart';

/// The settings on a phone, on a sheet that slides up and down over the live
/// preview with a finger on its bar or [header], and stays where it's let go.
/// Let down too low for a list, it shows [lowered] instead.
class SettingsSheet extends StatefulWidget {
  /// How tall the sheet is. The owner keeps it, so what's behind the sheet can
  /// move along with it.
  final AnimationController height;
  final double maxHeight;

  /// Kept clear under the content, for the home indicator or the keyboard.
  final double bottomInset;
  final Widget header;
  final Widget body;
  final Widget lowered;

  /// The sheet came to rest at this height.
  final ValueChanged<double> onRest;

  const SettingsSheet({
    super.key,
    required this.height,
    required this.maxHeight,
    required this.bottomInset,
    required this.header,
    required this.body,
    required this.lowered,
    required this.onRest,
  });

  static const barHeight = 30.0;

  /// The header, the categories and a row of the list need this much.
  static const listHeight = 230.0;

  static double minHeight(double bottomInset) => barHeight + bottomInset;

  @override
  State<SettingsSheet> createState() => _SettingsSheetState();
}

class _SettingsSheetState extends State<SettingsSheet> {
  /// Where a tap on the bar brings a lowered sheet back up to.
  late double _raised = widget.height.value;

  double get _min => SettingsSheet.minHeight(widget.bottomInset);
  double get _height => widget.height.value.clamp(_min, widget.maxHeight);

  void _onDrag(DragUpdateDetails details) {
    widget.height.value = (_height - details.delta.dy).clamp(
      _min,
      widget.maxHeight,
    );
  }

  Future<void> _onRelease(DragEndDetails details) async {
    final velocity = -details.velocity.pixelsPerSecond.dy;
    if (velocity.abs() > kMinFlingVelocity) {
      await widget.height
          .animateWith(
            BoundedFrictionSimulation(
              0.02,
              _height,
              velocity,
              _min,
              widget.maxHeight,
            ),
          )
          .orCancel
          // A new touch took the sheet over.
          .onError<TickerCanceled>((_, _) {});
    }
    if (mounted && !widget.height.isAnimating) _rest(_height);
  }

  void _rest(double height) {
    if (height >= SettingsSheet.listHeight) _raised = height;
    widget.onRest(height);
  }

  void _toggle() {
    final lower = _height >= SettingsSheet.listHeight;
    if (lower) _raised = _height;
    final raised = _raised < SettingsSheet.listHeight
        ? widget.maxHeight / 2
        : _raised;
    widget.height.animateTo(
      lower ? _min : raised,
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
    );
  }

  Widget _draggable({required Widget child, VoidCallback? onTap}) =>
      GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        onVerticalDragDown: (_) => widget.height.stop(),
        onVerticalDragUpdate: _onDrag,
        onVerticalDragEnd: _onRelease,
        child: child,
      );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final raised = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _draggable(child: widget.header),
        Expanded(child: widget.body),
      ],
    );
    final lowered = _draggable(child: widget.lowered);
    return AnimatedBuilder(
      animation: widget.height,
      builder: (context, _) {
        final height = _height;
        final showsList = height >= SettingsSheet.listHeight;
        final room =
            (showsList ? height : SettingsSheet.listHeight) -
            SettingsSheet.barHeight;
        return SizedBox(
          height: height,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(
                button: true,
                label: showsList ? l10n.settingsHide : l10n.settingsShow,
                child: _draggable(
                  onTap: _toggle,
                  child: SizedBox(
                    height: SettingsSheet.barHeight,
                    child: Center(
                      child: Container(
                        width: 44,
                        height: 5,
                        decoration: BoxDecoration(
                          color: AppColorScheme.onSurface.withValues(
                            alpha: 0.4,
                          ),
                          borderRadius: AppRadius.circular(3),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: ScrollGutterSafeArea(
                  top: false,
                  bottom: false,
                  child: Stack(
                    children: [
                      // Kept while the sheet is down, so the list comes back
                      // where it was.
                      Offstage(
                        offstage: !showsList,
                        child: ExcludeFocus(
                          excluding: !showsList,
                          child: OverflowBox(
                            alignment: Alignment.topCenter,
                            minHeight: room,
                            maxHeight: room,
                            child: raised,
                          ),
                        ),
                      ),
                      if (!showsList)
                        Positioned.fill(
                          child: ClipRect(
                            child: OverflowBox(
                              alignment: Alignment.topCenter,
                              maxHeight: double.infinity,
                              child: lowered,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
