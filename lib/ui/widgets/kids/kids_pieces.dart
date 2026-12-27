import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:server_core/server_core.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/platform_detection.dart';
import '../../navigation/destinations.dart';
import '../focus/focusable_wrapper.dart';
import '../offline_aware_image.dart';
import '../top_toolbar.dart';

/// The room a Kids Mode screen leaves for the nav. A phone's top bar or
/// sidebar button sits above the content, and a TV or desktop sidebar beside it.
EdgeInsets kidsNavRoom(BuildContext context, UserPreferences prefs) {
  final position = prefs.get(UserPreferences.navbarPosition);
  if (PlatformDetection.useMobileUi) {
    return EdgeInsets.only(
      top: switch (position) {
        NavbarPosition.top => TopToolbar.heightFor(context) + 16,
        NavbarPosition.left => 64,
        NavbarPosition.bottom => 16,
      },
    );
  }
  return switch (position) {
    NavbarPosition.left => const EdgeInsets.only(top: 30, left: 72),
    NavbarPosition.top => const EdgeInsets.only(top: 80),
    NavbarPosition.bottom => const EdgeInsets.only(top: 30),
  };
}

/// The night sky colors of the Kids Mode screens, the same in every theme.
abstract final class KidsColors {
  static const background = Color(0xFF161936);
  static const panel = Color(0xFF23285A);
  static const key = Color(0xFF2E3470);
  static const text = Colors.white;
  static const muted = Color(0xFFB8BCE6);
  static const accent = Color(0xFFFFC933);
  static const onAccent = Color(0xFF161936);
  static const play = Color(0xFF2459C2);
  static const pink = Color(0xFFFF9CC6);

  static const rings = [
    Color(0xFF7DB9FF),
    Color(0xFFFF8A65),
    Color(0xFFFFC933),
    pink,
    Color(0xFFB79CFF),
    Color(0xFF5FD3A8),
  ];
}

/// A show or movie as a big round picture in a colored ring, with its name
/// under it. Picking it opens the item.
class KidsFace extends StatefulWidget {
  final AggregatedItem show;
  final ImageApi imageApi;
  final double size;
  final Color ring;
  final IconData placeholder;
  final FocusNode? focusNode;
  final double fontSize;
  final VoidCallback? onNavigateDown;
  final VoidCallback? onNavigateRight;

  const KidsFace({
    super.key,
    required this.show,
    required this.imageApi,
    required this.size,
    required this.ring,
    required this.placeholder,
    required this.focusNode,
    required this.fontSize,
    this.onNavigateDown,
    this.onNavigateRight,
  });

  @override
  State<KidsFace> createState() => _KidsFaceState();
}

class _KidsFaceState extends State<KidsFace> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final show = widget.show;
    final size = widget.size;
    void open() => context.push(Destinations.item(show.id));

    return GestureDetector(
      onTap: open,
      child: Column(
        children: [
          // The theme's thin focus line gets lost against the colored rings,
          // so the focused face also turns its ring white and grows.
          AnimatedScale(
            scale: _focused ? 1.1 : 1,
            duration: const Duration(milliseconds: 150),
            child: FocusableWrapper(
              focusNode: widget.focusNode,
              onSelect: open,
              onNavigateDown: widget.onNavigateDown,
              onNavigateRight: widget.onNavigateRight,
              onFocusChange: (focused) => setState(() => _focused = focused),
              borderRadius: size / 2,
              disableScale: true,
              focusColor: Colors.white,
              autoScroll: true,
              semanticLabel: show.name,
              child: kidsFacePicture(
                show,
                widget.imageApi,
                size,
                _focused ? Colors.white : widget.ring,
                _focused ? 7 : 5,
                widget.placeholder,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            show.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: widget.fontSize,
              fontWeight: FontWeight.w800,
              color: KidsColors.text,
            ),
          ),
        ],
      ),
    );
  }
}

/// A big rounded button with a picture and a word, scaled by [k] from the
/// 1280 by 720 kids layouts.
class KidsPill extends StatelessWidget {
  final double k;
  final String label;
  final Widget leading;
  final VoidCallback onSelect;
  final VoidCallback onDown;
  final FocusNode? focusNode;

  const KidsPill({
    super.key,
    required this.k,
    required this.label,
    required this.leading,
    required this.onSelect,
    required this.onDown,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    // Down is explicit because the default traversal can replay its history
    // after a trip to the toolbar and leave focus where it was.
    return FocusableWrapper(
      focusNode: focusNode,
      onSelect: onSelect,
      onNavigateDown: onDown,
      borderRadius: 32 * k,
      disableScale: true,
      focusColor: Colors.white,
      highlightOnHover: true,
      autoScroll: true,
      semanticLabel: label,
      child: Container(
        height: 64 * k,
        padding: EdgeInsets.only(left: 12 * k, right: 28 * k),
        decoration: BoxDecoration(
          color: KidsColors.panel,
          borderRadius: BorderRadius.circular(32 * k),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 10 * k,
          children: [
            leading,
            Text(label, style: kidsBold(22 * k, KidsColors.text)),
          ],
        ),
      ),
    );
  }
}

TextStyle kidsBold(double size, Color color) => TextStyle(
  fontSize: size,
  fontWeight: FontWeight.w700,
  height: 1.1,
  color: color,
);

Widget kidsCircle(double size, Color color, Widget child) => Container(
  width: size,
  height: size,
  alignment: Alignment.center,
  decoration: BoxDecoration(color: color, shape: BoxShape.circle),
  child: child,
);

Widget kidsRoundPicture(String url, double size, Color ring, double border) =>
    Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: KidsColors.panel,
        border: Border.all(color: ring, width: border),
      ),
      child: ClipOval(
        child: OfflineAwareImage(imageUrl: url, fit: BoxFit.cover),
      ),
    );

/// [item]'s round picture in a [ring], or [placeholder] when it has none.
Widget kidsFacePicture(
  AggregatedItem item,
  ImageApi imageApi,
  double size,
  Color ring,
  double border,
  IconData placeholder,
) {
  final tag = item.primaryImageTag;
  return Container(
    width: size,
    height: size,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      border: Border.all(color: ring, width: border),
      color: KidsColors.panel,
    ),
    child: ClipOval(
      child: tag == null
          ? Icon(placeholder, size: size * 0.4, color: KidsColors.muted)
          : OfflineAwareImage(
              imageUrl: imageApi.getPrimaryImageUrl(
                item.id,
                maxHeight: (size * 2).round(),
                tag: tag,
              ),
              fit: BoxFit.cover,
            ),
    ),
  );
}

/// How far into [item] the child got, as a thick accent bar.
Widget kidsProgressBar(AggregatedItem item, double height) {
  final runtime = item.runTimeTicks ?? 0;
  final done = runtime <= 0
      ? 0.0
      : ((item.playbackPositionTicks ?? 0) / runtime).clamp(0.0, 1.0);
  final radius = BorderRadius.circular(height / 2);
  return Container(
    height: height,
    alignment: Alignment.centerLeft,
    decoration: BoxDecoration(
      color: KidsColors.background.withValues(alpha: 0.85),
      borderRadius: radius,
    ),
    child: FractionallySizedBox(
      widthFactor: done,
      heightFactor: 1,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: KidsColors.accent,
          borderRadius: radius,
        ),
      ),
    ),
  );
}
