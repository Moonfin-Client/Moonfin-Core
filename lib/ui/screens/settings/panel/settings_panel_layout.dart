part of '../settings_side_panel.dart';

const _panelMargin = EdgeInsets.fromLTRB(28, 24, 28, 24);
const _panelGap = 16.0;
const _sceneBarHeight = SlidingPillTabs.height + 10;

/// Room for the card about the focused setting, at the default text scale.
const _cardHeight = 96.0;

/// The least the preview's screen may have before the scene bar and the card
/// lie over it instead, on a small desktop window.
const _minStageHeight = 140.0;

double _panelWidth(double window) =>
    (window * 0.46).clamp(320.0, 440.0).toDouble();

/// Whether the preview shows [key] on the navbar, which is at the bottom of
/// the screen on a phone that has it there.
bool _drawnInNavbar(String key) =>
    key.toLowerCase().contains('navbar') ||
    key.startsWith('pref_show_libraries_') ||
    (key.startsWith('pref_show_') && key.endsWith('_button'));

/// A sheet of the theme's surface that floats over the live preview. It's solid
/// outside Glass, where the preview's text would show through.
class _FloatingPane extends StatelessWidget {
  final BorderRadius borderRadius;
  final Widget child;

  const _FloatingPane({required this.borderRadius, required this.child});

  @override
  Widget build(BuildContext context) {
    final fill = Color.alphaBlend(
      AppColorScheme.surface,
      AppColorScheme.background.withValues(alpha: 1),
    );
    final radius = AppRadius.circular(borderRadius.topLeft.x).topLeft.x;
    final content = Material(type: MaterialType.transparency, child: child);
    if (AppColorScheme.isPixel ||
        (AppColorScheme.isGlass &&
            (!PlatformDetection.isTV || PlatformDetection.isAppleTV))) {
      return GlassSurface(
        cornerRadius: radius,
        reinforced: true,
        fallbackColor: fill,
        // The preview runs right under it, brighter than the screens glass
        // usually lies over.
        child: AppColorScheme.isPixel
            ? content
            : ClipRRect(
                borderRadius: borderRadius,
                child: ColoredBox(
                  color: fill.withValues(alpha: 0.6),
                  child: content,
                ),
              ),
      );
    }
    final shape = radius == 0 ? BorderRadius.zero : borderRadius;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: fill,
        borderRadius: shape,
        border: Border.all(
          color: AppColorScheme.onSurface.withValues(alpha: 0.14),
        ),
      ),
      child: ClipRRect(borderRadius: shape, child: content),
    );
  }
}

/// Fades [child] away while the settings are hidden and keeps its state.
class _Hideable extends StatelessWidget {
  final bool hidden;
  final Widget child;

  const _Hideable({required this.hidden, required this.child});

  @override
  Widget build(BuildContext context) => ExcludeFocus(
    excluding: hidden,
    child: ExcludeSemantics(
      excluding: hidden,
      child: IgnorePointer(
        ignoring: hidden,
        child: AnimatedOpacity(
          opacity: hidden ? 0 : 1,
          duration: const Duration(milliseconds: 160),
          child: child,
        ),
      ),
    ),
  );
}

/// Hide settings, or Show settings while they're hidden.
class _HideButton extends StatelessWidget {
  final bool hidden;
  final VoidCallback onPressed;
  final FocusNode? focusNode;
  final FocusOnKeyEventCallback? onKeyEvent;

  const _HideButton({
    required this.hidden,
    required this.onPressed,
    this.focusNode,
    this.onKeyEvent,
  });

  static const _padding = 16.0;

  /// The same whichever name it has, so nothing moves as it changes.
  static double widthOf(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return _padding * 2 +
        math.max(
          pillTextWidth(context, l10n.settingsHide, SlidingPillTabs.labelStyle),
          pillTextWidth(context, l10n.settingsShow, SlidingPillTabs.labelStyle),
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final keyboard = InputModeTracker.of(context) == InputMode.keyboard;
    bool focused(Set<WidgetState> states) =>
        keyboard && states.contains(WidgetState.focused);
    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: onKeyEvent,
      child: SizedBox(
        width: widthOf(context),
        height: SlidingPillTabs.height,
        child: OutlinedButton(
          focusNode: focusNode,
          onPressed: onPressed,
          style: ButtonStyle(
            padding: const WidgetStatePropertyAll(EdgeInsets.zero),
            textStyle: WidgetStatePropertyAll(
              Theme.of(context).textTheme.labelLarge
                  ?.merge(SlidingPillTabs.labelStyle),
            ),
            shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(borderRadius: AppRadius.circular(999)),
            ),
            side: WidgetStatePropertyAll(
              BorderSide(
                color: AppColorScheme.onSurface.withValues(alpha: 0.3),
              ),
            ),
            backgroundColor: WidgetStateProperty.resolveWith(
              (states) => focused(states) ? AppColorScheme.buttonFocused : null,
            ),
            foregroundColor: WidgetStateProperty.resolveWith(
              (states) => focused(states)
                  ? AppColorScheme.onButtonFocused
                  : AppColorScheme.onSurface,
            ),
          ),
          child: Text(
            hidden ? l10n.settingsShow : l10n.settingsHide,
            maxLines: 1,
          ),
        ),
      ),
    );
  }
}

/// A round button in a phone's settings header.
class _RoundButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  const _RoundButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) => IconButton(
    tooltip: tooltip,
    onPressed: onPressed,
    icon: Icon(icon),
    iconSize: 22,
    style: IconButton.styleFrom(
      fixedSize: const Size.square(44),
      foregroundColor: AppColorScheme.onSurface,
      backgroundColor: AppColorScheme.onSurface.withValues(alpha: 0.1),
    ),
  );
}
