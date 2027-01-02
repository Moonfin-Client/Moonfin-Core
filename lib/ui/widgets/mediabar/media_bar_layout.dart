import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../data/models/media_bar_slide_item.dart';
import '../../../l10n/app_localizations.dart';
import '../../../preference/media_bar_style.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/platform_detection.dart';
import '../../layout_tree/layout_scrim.dart';
import '../../layout_tree/screen_layout.dart';
import 'makd_classic.dart';

/// The blocks a theme can place in the media bar.
const mediaBarLayoutBlocks = LayoutBlockCatalog(
  ids: {
    'backdrop',
    'logo',
    'release',
    'info',
    'ratings',
    'overview',
    'buttons',
    'dots',
    'arrows',
  },
  // The bar is one focus stop, and its buttons take the arrow keys inside it.
  focusable: {},
  required: {'logo'},
  // A theme may leave out anything but the logo, and nothing comes back.
  appendOrder: [],
  root: LayoutContainerType.overlay,
  looks: {'moonfin', 'makd', 'aya', 'banner'},
  options: {
    'backdrop': {
      'scrim': layoutScrims,
      'image': {'backdrop', 'thumb', 'banner'},
      'position': layoutPositions,
    },
    'dots': {
      'style': {'dots', 'bars'},
    },
    'arrows': {
      'style': {'edges', 'pair'},
    },
  },
);

final mediaBarScreen = ThemeScreen('mediaBar', mediaBarLayoutBlocks);

/// The tree the media bar is drawn by, or null for the picked Media Bar
/// Mode. It needs the viewer to have taken the theme's media bar layout, and
/// the bar to be on.
LayoutContainer? activeMediaBarLayout(UserPreferences prefs) =>
    UserPreferences.isMediaBarModeEnabled(prefs.effectiveMediaBarMode) &&
    prefs.get(UserPreferences.themeMediaBarLayout)
    ? mediaBarScreen.active
    : null;

/// The art the bar's tree asks for in place of each title's backdrop, thumb
/// or banner, or null for the backdrop.
String? mediaBarArtImage(UserPreferences prefs) =>
    activeMediaBarLayout(prefs)?.block('backdrop')?.options['image'];

/// The Media Bar Mode the bar is drawn as. A theme's tree is sized, timed and
/// peeked as the bar its look names, or as Moonfin without one. Home asks for
/// the [effective] mode, which Kids Mode turns off.
MediaBarStyle drawnMediaBarStyle(
  UserPreferences prefs, {
  bool effective = false,
}) => switch (activeMediaBarLayout(prefs)) {
  final tree? => MediaBarStyle.of(tree.look),
  null => MediaBarStyle.of(
    effective
        ? prefs.effectiveMediaBarMode
        : prefs.get(UserPreferences.mediaBarMode),
  ),
};

/// [drawnMediaBarStyle] under the name the preference stores.
String drawnMediaBarMode(UserPreferences prefs, {bool effective = false}) =>
    drawnMediaBarStyle(prefs, effective: effective).name;

/// Whether the bar as it's drawn can play a trailer. One plays over the whole
/// bar, so a theme's tree that draws the art smaller than the bar has none.
/// Banner and Bookshelf never play one, and MakD and Aya don't on a phone.
bool mediaBarPlaysTrailers(UserPreferences prefs) {
  final tree = activeMediaBarLayout(prefs);
  final backdrop = tree?.block('backdrop');
  if (backdrop != null && !tree!.children.contains(backdrop)) return false;
  return switch (drawnMediaBarStyle(prefs)) {
    MediaBarStyle.banner || MediaBarStyle.bookshelf => false,
    MediaBarStyle.makd || MediaBarStyle.aya => !PlatformDetection.useMobileUi,
    MediaBarStyle.moonfin || MediaBarStyle.gallery || MediaBarStyle.off => true,
  };
}

/// Info, Play and Favorite in the theme's button colors. The remote moves
/// between them with Left and Right, so [focused] is the one it's on.
class MediaBarTreeButtons extends StatelessWidget {
  const MediaBarTreeButtons({
    super.key,
    required this.item,
    required this.isFavorite,
    required this.focused,
    required this.onPressed,
    this.kinds,
  });

  final MediaBarSlideItem item;
  final bool isFavorite;
  final List<MakdButton>? kinds;
  final MakdButton? focused;
  final ValueChanged<MakdButton> onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 12,
      children: [
        for (final kind in kinds ?? makdButtonsFor(item))
          _TreeButton(
            focused: focused == kind,
            onTap: () => onPressed(kind),
            icon: switch (kind) {
              MakdButton.info => Icons.info_outline,
              MakdButton.play => Icons.play_arrow,
              MakdButton.favorite =>
                isFavorite ? Icons.favorite : Icons.favorite_border,
            },
            cinema: kinds != null,
            progress: kinds != null && kind == MakdButton.play
                ? item.playbackProgress
                : null,
            label: switch (kind) {
              MakdButton.play => kinds != null && item.canResume
                  ? l10n.resume : l10n.play,
              MakdButton.info when kinds != null => l10n.details,
              _ => null,
            },
          ),
      ],
    );
  }
}

class _TreeButton extends StatefulWidget {
  const _TreeButton({
    required this.focused,
    required this.onTap,
    required this.icon,
    this.label,
    this.progress,
    required this.cinema,
  });

  final bool focused;
  final VoidCallback onTap;
  final IconData icon;
  final String? label;
  final double? progress;
  final bool cinema;

  @override
  State<_TreeButton> createState() => _TreeButtonState();
}

class _TreeButtonState extends State<_TreeButton> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final lit = widget.focused || _hover;
    final fill = lit
        ? AppColorScheme.buttonFocused
        : AppColorScheme.buttonNormal;
    final ink = lit
        ? AppColorScheme.onButtonFocused
        : AppColorScheme.onButtonNormal;
    final label = widget.label;
    final radius = label == null ? 24.0 : 12.0;
    final content = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 6,
      children: [
        Icon(widget.icon, size: 24, color: ink),
        if (label != null)
          Text(
            label,
            style: Theme.of(context).textTheme.titleSmall
                ?.copyWith(color: ink, fontWeight: FontWeight.w700),
          ),
      ],
    );
    final progress = widget.progress;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: widget.cinema && MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : const Duration(milliseconds: 150),
          curve: widget.cinema ? Curves.easeOut : Curves.linear,
          height: 48,
          width: label == null ? 48 : null,
          padding: label == null
              ? null
              : const EdgeInsets.symmetric(horizontal: 18),
          decoration: BoxDecoration(
            color: fill,
            borderRadius: AppRadius.circular(radius),
            border: widget.focused
                ? Border.fromBorderSide(
                    ThemeRegistry.active.borders.focusBorder,
                  )
                : null,
          ),
          child: progress == null
              ? content
              : Stack(
                  alignment: Alignment.center,
                  children: [
                    content,
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 4,
                      child: LinearProgressIndicator(
                        value: progress,
                        semanticsValue: '${(progress * 100).round()}%',
                        minHeight: 2,
                        color: ink,
                        backgroundColor: ink.withValues(alpha: 0.2),
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
