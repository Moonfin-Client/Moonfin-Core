import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../data/repositories/poster_badge_repository.dart';
import '../../preference/user_preferences.dart';
import 'poster_badge_flags.dart';

/// The labels the admin's rules put in one corner of an item's poster, stacked away
/// from the corner. Draws nothing until they arrive, and nothing at all for an item
/// without any there.
class PosterBadges extends StatelessWidget {
  final String itemId;

  /// Scales with the surrounding card so the pills do not dominate on TV.
  final double scale;

  /// Applied only when a badge draws, so a card without one keeps its spacing.
  final EdgeInsetsGeometry padding;

  final PosterBadgeCorner corner;

  const PosterBadges({
    super.key,
    required this.itemId,
    this.scale = 1.0,
    this.padding = EdgeInsets.zero,
    this.corner = PosterBadgeCorner.topLeft,
  });

  @override
  Widget build(BuildContext context) => _PosterBadgesLoader(
    itemId: itemId,
    builder: (badges) {
      final column = _cornerColumn(badges, corner, scale);
      return column == null
          ? const SizedBox.shrink()
          : Padding(padding: padding, child: column);
    },
  );
}

/// The labels [corner] draws, first one nearest the corner.
List<PosterBadge> _shownIn(List<PosterBadge> badges, PosterBadgeCorner corner) =>
    // The admin orders the rules, so the first ones win the corner.
    badges
        // A label with no text and an icon this app doesnt know would be an
        // empty pill, from a server newer than the app.
        .where(
          (badge) => badge.corner == corner && PosterBadgePill.canDraw(badge),
        )
        .take(GetIt.instance<PosterBadgeRepository>().maxPerCorner)
        .toList();

/// Null when the corner has nothing to draw.
Widget? _cornerColumn(
  List<PosterBadge> badges,
  PosterBadgeCorner corner,
  double scale,
) {
  final shown = _shownIn(badges, corner);
  if (shown.isEmpty) return null;

  final right =
      corner == PosterBadgeCorner.topRight ||
      corner == PosterBadgeCorner.bottomRight;
  final bottom =
      corner == PosterBadgeCorner.bottomLeft ||
      corner == PosterBadgeCorner.bottomRight;

  return Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: right
        ? CrossAxisAlignment.end
        : CrossAxisAlignment.start,
    // A bottom corner stacks upwards, so the first label sits in the corner.
    verticalDirection: bottom ? VerticalDirection.up : VerticalDirection.down,
    children: [
      for (var i = 0; i < shown.length; i++) ...[
        if (i > 0) SizedBox(height: 4 * scale),
        PosterBadgePill(badge: shown[i], scale: scale),
      ],
    ],
  );
}

/// Looks an item's labels up and hands them to [builder] once it has any.
class _PosterBadgesLoader extends StatefulWidget {
  final String itemId;
  final Widget Function(List<PosterBadge> badges) builder;

  const _PosterBadgesLoader({required this.itemId, required this.builder});

  @override
  State<_PosterBadgesLoader> createState() => _PosterBadgesLoaderState();
}

class _PosterBadgesLoaderState extends State<_PosterBadgesLoader> {
  List<PosterBadge> _badges = const [];

  /// Asked from build rather than initState, so a card drawn while labels were off
  /// still loads them once the person turns them back on.
  bool _requested = false;

  PosterBadgeRepository? _repository;

  @override
  void initState() {
    super.initState();
    if (GetIt.instance.isRegistered<PosterBadgeRepository>()) {
      _repository = GetIt.instance<PosterBadgeRepository>()
        ..rulesListeners.add(_onRulesChanged);
    }
  }

  @override
  void dispose() {
    _repository?.rulesListeners.remove(_onRulesChanged);
    super.dispose();
  }

  /// The admin changed the rules. The current labels stay until the new ones arrive.
  void _onRulesChanged() {
    if (!mounted) return;
    setState(() => _requested = false);
  }

  @override
  void didUpdateWidget(_PosterBadgesLoader oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Cards are recycled while scrolling, so a new item in the same slot has to drop the
    // previous item's badges.
    if (oldWidget.itemId != widget.itemId) {
      _badges = const [];
      _requested = false;
    }
  }

  Future<void> _load() async {
    final itemId = widget.itemId;
    if (itemId.isEmpty ||
        !GetIt.instance.isRegistered<PosterBadgeRepository>()) {
      return;
    }

    final repository = GetIt.instance<PosterBadgeRepository>();

    final cached = repository.peek(itemId);
    if (cached != null) {
      _badges = cached;
      return;
    }

    final badges = await repository.getForItem(itemId);
    // The card may show another item by now.
    if (!mounted || itemId != widget.itemId) return;
    // Nothing before and nothing now, so no rebuild. After a rule change the old
    // labels have to go even when the new answer is none.
    if (badges.isEmpty && _badges.isEmpty) return;

    setState(() => _badges = badges);
  }

  @override
  Widget build(BuildContext context) {
    if (!GetIt.instance.isRegistered<UserPreferences>() ||
        !GetIt.instance<UserPreferences>().get(UserPreferences.showPosterLabels)) {
      return const SizedBox.shrink();
    }

    if (!_requested) {
      _requested = true;
      // Sets the badges straight away when they are already known, before the
      // lines below read them.
      _load();
    }

    if (_badges.isEmpty) return const SizedBox.shrink();
    return widget.builder(_badges);
  }
}

/// How much of a card's bottom edge a badge of its own takes.
enum BottomOverlay {
  none,

  /// A small badge in the left corner.
  left,

  /// A badge that can reach across to the right corner.
  full,
}

/// The other three corners, for a card whose top-left already holds its own column of
/// badges. Fills the card, so it goes in a [Positioned.fill].
class PosterBadgeCorners extends StatelessWidget {
  final String itemId;
  final double scale;

  /// Where the top-right labels start, below the card's watched tick when it has one.
  final double top;

  /// Where the bottom labels start, above the card's progress bar when it has one.
  final double bottom;

  /// The labels of a corner the card's own badge takes start above it, or on
  /// a card too short for that, give way.
  final BottomOverlay bottomOverlay;

  const PosterBadgeCorners({
    super.key,
    required this.itemId,
    this.scale = 1.0,
    this.top = 6,
    this.bottom = 6,
    this.bottomOverlay = BottomOverlay.none,
  });

  /// The room the favorite heart takes at the top left, under the labels there.
  static const _heart = 34.0;

  /// The height of the card's own badge with the gap above it. The count badge
  /// has a fixed height, and the server's name grows with the text size.
  static double _takenHeight(TextScaler text) =>
      math.max(26, text.scale(10) * 1.4 + 10);

  /// About how tall the labels in [corner] stack.
  double _stackHeight(
    List<PosterBadge> badges,
    PosterBadgeCorner corner,
    TextScaler text,
  ) => _shownIn(badges, corner).fold(0, (height, badge) {
    final size = scale * (PosterBadgePill._sizes[badge.size] ?? 1.0);
    return height + text.scale(10 * size) * 1.4 + 4 * size + 4 * scale;
  });

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: _PosterBadgesLoader(
        itemId: itemId,
        builder: (badges) {
          if (bottomOverlay == BottomOverlay.none) {
            return _corners(badges, bottomLeft: bottom, bottomRight: bottom);
          }
          final text = MediaQuery.textScalerOf(context);
          final raised = bottom + _takenHeight(text);
          double stack(PosterBadgeCorner corner) =>
              _stackHeight(badges, corner, text);
          final leftNeeds =
              _heart +
              stack(PosterBadgeCorner.topLeft) +
              stack(PosterBadgeCorner.bottomLeft) +
              raised;
          final rightNeeds =
              top +
              stack(PosterBadgeCorner.topRight) +
              stack(PosterBadgeCorner.bottomRight) +
              raised;
          return LayoutBuilder(
            builder: (context, constraints) => _corners(
              badges,
              bottomLeft: constraints.maxHeight >= leftNeeds ? raised : null,
              bottomRight: bottomOverlay == BottomOverlay.left
                  ? bottom
                  : (constraints.maxHeight >= rightNeeds ? raised : null),
            ),
          );
        },
      ),
    );
  }

  /// Leaves out the labels of a bottom corner whose place is null.
  Widget _corners(
    List<PosterBadge> badges, {
    required double? bottomLeft,
    required double? bottomRight,
  }) => Stack(
    children: [
      for (final (corner, top, bottom) in [
        (PosterBadgeCorner.topRight, this.top, null),
        if (bottomLeft != null) (PosterBadgeCorner.bottomLeft, null, bottomLeft),
        if (bottomRight != null)
          (PosterBadgeCorner.bottomRight, null, bottomRight),
      ])
        if (_cornerColumn(badges, corner, scale) case final column?)
          Positioned(
            top: top,
            bottom: bottom,
            left: 6,
            right: 6,
            child: column,
          ),
    ],
  );
}

/// Labels drawn without asking the server, for the settings preview.
class PosterBadgeSample extends StatelessWidget {
  final List<PosterBadge> badges;
  final double scale;

  const PosterBadgeSample({super.key, required this.badges, this.scale = 1.0});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < badges.length; i++) ...[
          if (i > 0) SizedBox(height: 4 * scale),
          PosterBadgePill(badge: badges[i], scale: scale),
        ],
      ],
    );
  }
}

/// Drawn in the admin's style and colour. Kept in step with labelBadgeCss in the
/// Moonbase admin page, so its preview matches the apps.
class PosterBadgePill extends StatelessWidget {
  /// The server's own default, for a colour that doesnt parse.
  static const _fallbackColor = Color(0xFF2563EB);

  /// The icons the server can send, by their Material name. Kept in step with
  /// PosterBadgeMatcher.Icons in Moonbase. An unknown name draws no icon.
  static const _icons = <String, IconData>{
    'contrast': Icons.contrast,
    'hdr_on': Icons.hdr_on,
    'high_quality': Icons.high_quality,
    'movie': Icons.movie,
    'theaters': Icons.theaters,
    'aspect_ratio': Icons.aspect_ratio,
    'surround_sound': Icons.surround_sound,
    'speaker': Icons.speaker,
    'graphic_eq': Icons.graphic_eq,
    'album': Icons.album,
    'translate': Icons.translate,
    'subtitles': Icons.subtitles,
    'record_voice_over': Icons.record_voice_over,
    'star': Icons.star,
    'check_circle': Icons.check_circle,
    'person': Icons.person,
    'family_restroom': Icons.family_restroom,
    'child_care': Icons.child_care,
    'escalator_warning': Icons.escalator_warning,
    '18_up_rating': Icons.eighteen_up_rating,
    'warning': Icons.warning,
  };

  static const _sizes = {
    'small': 0.8,
    'medium': 1.0,
    'large': 1.25,
    'xlarge': 1.5,
  };

  final PosterBadge badge;
  final double scale;

  const PosterBadgePill({super.key, required this.badge, required this.scale});

  /// The icon or flag before the text, null for none or a name this app doesnt
  /// know. Read out for a label without text, since there is nothing else to read.
  static Widget? _iconFor(String name, double fontSize, Color color, bool hasText) {
    if (name.startsWith('flag-')) {
      final code = _flagCode(name);
      if (code == null) return null;
      return ClipRRect(
        borderRadius: BorderRadius.circular(2),
        child: _flagImage(code, fontSize),
      );
    }

    final glyph = _icons[name];
    if (glyph == null) return null;
    return Icon(
      glyph,
      size: fontSize * 1.25,
      color: color,
      semanticLabel: hasText ? null : name.replaceAll('_', ' '),
    );
  }

  /// Whether the label has text or an icon this app knows, so it isnt drawn as
  /// an empty pill.
  static bool canDraw(PosterBadge badge) =>
      badge.label.trim().isNotEmpty ||
      _icons.containsKey(badge.icon) ||
      _flagCode(badge.icon) != null;

  /// The flag's code when this app has its image, else null.
  static String? _flagCode(String icon) {
    if (!icon.startsWith('flag-')) return null;
    final code = icon.substring(5);
    return posterBadgeFlags.contains(code) ? code : null;
  }

  static Widget _flagImage(String code, double height) => SvgPicture.asset(
    'assets/icons/flags/$code.svg',
    width: height * 4 / 3,
    height: height,
    fit: BoxFit.cover,
    excludeFromSemantics: true,
  );

  static Color? _parseColor(String hex) {
    final value = int.tryParse(hex.replaceFirst('#', ''), radix: 16);
    if (hex.length != 7 || value == null) return null;
    return Color(0xFF000000 | value);
  }

  @override
  Widget build(BuildContext context) {
    if (!canDraw(badge)) return const SizedBox.shrink();

    final size = scale * (_sizes[badge.size] ?? 1.0);
    final hasText = badge.label.trim().isNotEmpty;
    final textStyle = TextStyle(
      fontSize: 10 * size,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.5,
    );

    // A flag alone is its own shape, so it gets no fill and no padding. It is as
    // tall as a text label, measured with the same font and text scale, so its
    // edge lines up with the labels around it.
    final flag = hasText ? null : _flagCode(badge.icon);
    if (flag != null) {
      final line = TextPainter(
        text: TextSpan(
          text: 'A',
          style: DefaultTextStyle.of(context).style.merge(textStyle),
        ),
        maxLines: 1,
        textDirection: TextDirection.ltr,
        textScaler: MediaQuery.textScalerOf(context),
      )..layout();
      final flagHeight = line.height + 4 * size;
      line.dispose();

      final flagRadius = switch (badge.shape) {
        'square' => BorderRadius.zero,
        'pill' => AppRadius.circular(5 * size),
        _ => AppRadius.circular(3 * size),
      };
      return Semantics(
        label: 'flag ${flag.toUpperCase()}',
        child: Container(
          foregroundDecoration: BoxDecoration(
            // A faint edge, so a mostly white flag still reads on a light poster.
            border: Border.all(
              color: AppColors.black.withValues(alpha: 0.25),
              width: 0.5,
            ),
            borderRadius: flagRadius,
          ),
          decoration: BoxDecoration(
            borderRadius: flagRadius,
            boxShadow: [
              BoxShadow(
                color: AppColors.black.withValues(alpha: 0.35),
                blurRadius: 4,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: flagRadius,
            child: _flagImage(flag, flagHeight),
          ),
        ),
      );
    }

    final color = _parseColor(badge.color) ?? _fallbackColor;
    final alpha = badge.opacity.clamp(10, 100) / 100;
    final luminance = color.computeLuminance();

    // Opacity fades the fill and the border. The text stays solid so it stays readable.
    final Color background;
    final Color text;
    Border? border;
    switch (badge.style) {
      case 'glass':
        background = color.withValues(alpha: 0.45 * alpha);
        border = Border.all(
          color: Colors.white.withValues(alpha: 0.35 * alpha),
        );
        text = Colors.white;
      case 'outline':
        background = Colors.black.withValues(alpha: 0.55 * alpha);
        border = Border.all(
          color: color.withValues(alpha: alpha),
          width: 1.5,
        );
        text = luminance < 0.05 ? Colors.white : color;
      case 'dark':
        background = const Color(0xFF0C0C10).withValues(alpha: 0.85 * alpha);
        text = luminance < 0.05 ? Colors.white : color;
      case 'light':
        background = Colors.white.withValues(alpha: 0.92 * alpha);
        text = luminance > 0.4 ? const Color(0xFF111111) : color;
      default:
        background = color.withValues(alpha: alpha);
        // The admin can pick any colour, so the text follows it to stay readable.
        text = ThemeData.estimateBrightnessForColor(color) == Brightness.light
            ? Colors.black
            : Colors.white;
    }

    final radius = switch (badge.shape) {
      'pill' => AppRadius.circular(999),
      'square' => BorderRadius.zero,
      _ => AppRadius.circular(4 * size),
    };

    final textColor = _parseColor(badge.textColor) ?? text;
    final fontSize = 10 * size;
    final icon = _iconFor(badge.icon, fontSize, textColor, hasText);

    return Container(
      // An icon alone sits in a squarer pill.
      padding: EdgeInsets.symmetric(
        horizontal: (icon != null && !hasText ? 3 : 6) * size,
        vertical: 2 * size,
      ),
      decoration: BoxDecoration(
        color: background,
        border: border,
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.35),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ?icon,
          if (icon != null && hasText) SizedBox(width: 3 * size),
          // No Flexible: the top-left column of a card gives no width limit.
          if (hasText)
            Text(
              badge.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textStyle.copyWith(color: textColor),
            ),
        ],
      ),
    );
  }
}
