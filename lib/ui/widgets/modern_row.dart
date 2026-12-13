import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../preference/preference_constants.dart';
import '../../preference/user_preferences.dart';
import '../../util/focus/input_mode_tracker.dart';
import '../../util/overview_text.dart';
import '../../util/platform_detection.dart';
import 'focus/row_glide.dart';
import 'rating_display.dart';
import 'selector_builder.dart';

/// A Modern poster is the same height as a classic portrait card at the same
/// card size.
double modernImageHeight(PosterSize posterSize, double platformScale) =>
    posterSize.portraitHeight * platformScale;

/// Room under a Modern poster that hasn't grown, for its title and one line.
/// A phone keeps only this under a row until a tap grows one of its cards.
const double modernLabelBudget = 50.0;

/// Room under a Modern poster for the title, the metadata line, the ratings
/// and three lines of overview. A phone gets no room from the lowest padding
/// step, so its budget alone has to fit a tapped card.
double modernMetadataBudget(UserPreferences prefs, RatingSettings ratings) {
  final ratingsPadding = prefs.get(ratings.additionalRatings) ? 8.0 : 0.0;
  return (PlatformDetection.useMobileUi ? 150.0 : 175.0) + ratingsPadding;
}

/// How far a grown card's ratings and overview can run before the row ends.
/// Focus parks a card at the leading edge, but the last few cards can't
/// scroll that far, so they get less room. A [hovered] card stays where it
/// is. Off TV it's never wider than twice the card, so lines stay readable on
/// a wide window. A TV canvas is narrow enough to keep the whole row.
double modernDetailsWidth({
  required ScrollController controller,
  required int index,
  required int itemCount,
  required double itemExtent,
  required double itemSpacing,
  required double focusedWidth,
  required double maxWidth,
  required double leadingInset,
  required double trailingInset,
  bool hovered = false,
}) {
  final cap = PlatformDetection.isTV
      ? maxWidth
      : math.min(maxWidth, focusedWidth * 2);
  if (!controller.hasClients || !controller.position.hasViewportDimension) {
    return cap;
  }
  final viewport = controller.position.viewportDimension;
  final stride = itemExtent + itemSpacing;
  final contentWidth = leadingInset +
      itemCount * stride -
      itemSpacing +
      (focusedWidth - itemExtent) +
      trailingInset;
  final maxOffset = (contentWidth - viewport).clamp(0.0, double.infinity);
  final cardStart = leadingInset + index * stride;
  final offset = hovered ? controller.offset : cardStart.clamp(0.0, maxOffset);
  return (viewport - (cardStart - offset) - trailingInset).clamp(0.0, cap);
}

/// Which Modern card is grown: by touch, by mouse, or by focus. The first two
/// are notifiers rather than widget state so a press or a hover only rebuilds
/// the two cards that changed. Each card watches [listenable] through
/// a selector and rebuilds when its own answer flips.
class ModernCardExpansion {
  final pressedKey = ValueNotifier<String?>(null);
  final hoveredKey = ValueNotifier<String?>(null);
  late final Listenable listenable = Listenable.merge([
    pressedKey,
    hoveredKey,
  ]);

  bool isExpanded(
    String key, {
    required bool isFocused,
    required bool isTouch,
    bool pointerLive = false,
  }) {
    if (isTouch) return pressedKey.value == key;
    if (hoverElsewhere(key, pointerLive: pointerLive)) return false;
    return hoveredKey.value == key || isFocused;
  }

  /// Whether a pointer in use is on some other card. That card takes the
  /// growth from a focused one, or both would show their details over each
  /// other.
  bool hoverElsewhere(String key, {required bool pointerLive}) {
    final hovered = hoveredKey.value;
    return pointerLive && hovered != null && hovered != key;
  }

  /// A tap on a touch screen grows the card, and a second tap opens it.
  /// Returns whether this tap should open it.
  bool tapToOpen(String key) {
    if (pressedKey.value == key) {
      pressedKey.value = null;
      return true;
    }
    pressedKey.value = key;
    hoveredKey.value = null;
    return false;
  }

  void clearPointer() {
    pressedKey.value = null;
    hoveredKey.value = null;
  }

  void dispose() {
    pressedKey.dispose();
    hoveredKey.dispose();
  }
}

/// A gliding card fades its poster off the backdrop while it grows, and fades
/// its details in once there's room for them.
double modernPosterOpacity(double open) => 1 - _smoothstep(0.1, 0.55, open);

const double modernDetailsStart = 0.72;

double modernDetailsOpacity(double open) =>
    _smoothstep(modernDetailsStart, 1, open);

double _smoothstep(double from, double to, double x) {
  final t = ((x - from) / (to - from)).clamp(0.0, 1.0);
  return t * t * (3 - 2 * t);
}

/// Rebuilds a Modern card as the row's glide or a mouse hover grows it, and
/// hands [builder] how far it has grown and whether it shows as focused. A
/// hover only counts while the mouse is in use, so cards that glide under a
/// parked pointer don't grow. While it is in use, the hovered card is the only
/// one grown.
class ModernGlideBuilder extends StatelessWidget {
  const ModernGlideBuilder({
    super.key,
    required this.glide,
    required this.expansion,
    required this.cardKey,
    required this.index,
    required this.isFocused,
    required this.prefs,
    required this.builder,
  });

  final RowGlide glide;
  final ModernCardExpansion expansion;
  final String cardKey;
  final int index;
  final bool isFocused;
  final UserPreferences prefs;
  final Widget Function(BuildContext context, double open, bool highlighted)
      builder;

  @override
  Widget build(BuildContext context) {
    final pointerLive = InputModeTracker.pointerIsLive(context);
    final duration =
        prefs.get(UserPreferences.modernCardTransitionSpeed).duration;
    return SelectorBuilder<(bool, bool)>(
      listenable: expansion.hoveredKey,
      select: () => (
        expansion.hoveredKey.value == cardKey,
        expansion.hoverElsewhere(cardKey, pointerLive: pointerLive),
      ),
      builder: (context, state) {
        final (hovered, elsewhere) = state;
        final hoverOpen = hovered && pointerLive;
        return TweenAnimationBuilder<double>(
          tween: Tween(end: hoverOpen ? 1.0 : 0.0),
          duration: duration,
          curve: Curves.easeInOutCubic,
          builder: (context, hover, _) => TweenAnimationBuilder<double>(
            tween: Tween(end: elsewhere ? 0.0 : 1.0),
            duration: duration,
            curve: Curves.easeInOutCubic,
            builder: (context, keep, _) => SelectorBuilder<double>(
              listenable: glide,
              select: () => glide.openness(index),
              builder: (context, open) => builder(
                context,
                math.max(open * keep, hover),
                hoverOpen || (isFocused && !elsewhere),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Builds a grown card's details knowing whether the pointer is on it. The
/// card's selector only rebuilds when it grows or shrinks, so this picks up
/// hover on a card focus already grew, and follows the row's scroll while
/// hovered.
class ModernHoverBuilder extends StatelessWidget {
  const ModernHoverBuilder({
    super.key,
    required this.expansion,
    required this.cardKey,
    required this.controller,
    required this.builder,
  });

  final ModernCardExpansion expansion;
  final String cardKey;
  final ScrollController controller;
  final Widget Function(BuildContext context, bool hovered) builder;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String?>(
      valueListenable: expansion.hoveredKey,
      builder: (context, hoveredKey, _) {
        final hovered = hoveredKey == cardKey;
        return ListenableBuilder(
          // Only a hovered card needs the scroll. hoveredKey is a stand-in so
          // the widget stays the same and the details aren't rebuilt from scratch.
          listenable: hovered ? controller : expansion.hoveredKey,
          builder: (context, _) => builder(context, hovered),
        );
      },
    );
  }
}

/// A Modern card with its details under it, resized with an animation as the
/// card grows and shrinks.
class ModernExpandingCard extends StatelessWidget {
  const ModernExpandingCard({
    super.key,
    required this.card,
    required this.prefs,
    this.details,
    this.open,
  });

  final Widget card;
  final UserPreferences prefs;
  final Widget? details;

  /// How far a gliding card has grown. The glide already sizes the card, so
  /// when this is set the details fade in instead of the size animating.
  final double? open;

  @override
  Widget build(BuildContext context) {
    final details = this.details;
    final open = this.open;
    final detailsOpacity = open == null ? 1.0 : modernDetailsOpacity(open);
    final column = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        card,
        if (details != null) ...[
          const SizedBox(height: 4),
          if (open == null)
            details
          else
            Opacity(
              opacity: detailsOpacity,
              child: Transform.translate(
                offset: Offset(0, 6 * (1 - detailsOpacity)),
                child: details,
              ),
            ),
        ],
      ],
    );
    if (open != null) return column;
    return AnimatedSize(
      duration: prefs.get(UserPreferences.modernCardTransitionSpeed).duration,
      curve: Curves.easeInOutCubic,
      alignment: Alignment.topLeft,
      clipBehavior: Clip.none,
      child: column,
    );
  }
}

/// The ratings and overview under a grown Modern card. The section is only
/// as wide as the card, so on desktop and TV they break out into the rest of
/// the row, up to [detailsWidth]. Phones keep the card width.
class ModernCardDetails extends StatelessWidget {
  const ModernCardDetails({
    super.key,
    required this.prefs,
    required this.ratingSettings,
    required this.cardWidth,
    required this.detailsWidth,
    this.overview,
    this.communityRating,
    this.criticRating,
    this.personalRating,
    this.additionalRatings = const {},
  });

  final UserPreferences prefs;

  /// Home rows read their own ratings settings, other Modern rows the global set.
  final RatingSettings ratingSettings;
  final double cardWidth;
  final double detailsWidth;
  final String? overview;
  final double? communityRating;
  final int? criticRating;
  final double? personalRating;
  final Map<String, double> additionalRatings;

  @override
  Widget build(BuildContext context) {
    final overview = this.overview ?? '';
    final hasAnyRating = communityRating != null ||
        criticRating != null ||
        additionalRatings.isNotEmpty;
    if (!hasAnyRating && overview.isEmpty) {
      return SizedBox(width: cardWidth);
    }

    final baseStyle =
        Theme.of(context).textTheme.bodySmall ?? const TextStyle(fontSize: 12);
    final overviewStyle = baseStyle.copyWith(
      color: AppColorScheme.accentTitles
          ? AppColorScheme.accentSecondary
          : Theme.of(context).colorScheme.onSurface.withAlpha(180),
      shadows: const [Shadow(blurRadius: 4, color: Colors.black54)],
      height: 1.4,
    );

    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (hasAnyRating)
          RatingsRow(
            ratings: additionalRatings,
            communityRating: communityRating,
            criticRating: criticRating,
            personalRating: personalRating,
            enableAdditionalRatings: prefs.get(ratingSettings.additionalRatings),
            enabledRatings: prefs.get(ratingSettings.sources),
            showLabels: prefs.get(ratingSettings.labels),
            showBadges: prefs.get(ratingSettings.badges),
            singleLine: true,
          ),
        if (overview.isNotEmpty &&
            !prefs.get(UserPreferences.hideHomeMediaDescription))
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              cleanOverview(overview),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: overviewStyle,
            ),
          ),
      ],
    );

    return SizedBox(
      width: cardWidth,
      child: PlatformDetection.useMobileUi
          ? details
          : OverflowBox(
              fit: OverflowBoxFit.deferToChild,
              alignment: AlignmentDirectional.topStart,
              // The last card's room can come out a hair under the card
              // width, and a minimum above the maximum breaks the layout.
              minWidth: 0,
              maxWidth: detailsWidth,
              child: details,
            ),
    );
  }
}
