import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../../../l10n/app_localizations.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import 'loading_animation_widget.dart';

/// The loading animation where the viewer's settings put it on the screen.
class PlacedPlayerLoadingOverlay extends StatelessWidget {
  const PlacedPlayerLoadingOverlay({super.key, this.label, this.showText});

  final String? label;

  /// Null leaves it to the viewer's setting.
  final bool? showText;

  @override
  Widget build(BuildContext context) {
    final prefs = GetIt.instance<UserPreferences>();
    final position = prefs.get(UserPreferences.loadingAnimationPosition);
    if (position == LoadingAnimationPosition.bouncing) {
      return BouncingPositionWrapper(
        speed: prefs.get(UserPreferences.loadingAnimationSpeed),
        safePadding: const EdgeInsets.all(40.0),
        builder: (context, movingLeft) => PlayerLoadingOverlay(
          label: label,
          customShowText: showText,
          flipHorizontal: movingLeft,
        ),
      );
    }
    return Align(
      alignment: position.alignment,
      child: Padding(
        padding: position.safePadding,
        child: PlayerLoadingOverlay(label: label, customShowText: showText),
      ),
    );
  }
}

/// What shows through the native player until it has a picture.
class NativePlayerLoadingOverlay extends StatelessWidget {
  const NativePlayerLoadingOverlay({
    super.key,
    required this.preparing,
    required this.awaitingPicture,
  });

  final bool preparing;
  final ValueListenable<bool>? awaitingPicture;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([awaitingPicture]),
    builder: (context, _) => preparing || awaitingPicture?.value == true
        ? PlacedPlayerLoadingOverlay(
            label: AppLocalizations.of(context).playerLoadingStream,
          )
        : const SizedBox.expand(),
  );
}

/// What shows while playback holds for a sound device that takes no sound. The
/// text always shows, since nothing else says why the picture stands still.
class SoundDeviceWaitOverlay extends StatelessWidget {
  const SoundDeviceWaitOverlay({super.key, required this.waiting});

  final ValueListenable<bool>? waiting;

  @override
  Widget build(BuildContext context) {
    final waiting = this.waiting;
    if (waiting == null) return const SizedBox.shrink();
    return IgnorePointer(
      child: ValueListenableBuilder(
        valueListenable: waiting,
        builder: (context, waits, _) => waits
            ? PlacedPlayerLoadingOverlay(
                label: AppLocalizations.of(context).playerWaitingForSoundDevice,
                showText: true,
              )
            : const SizedBox.shrink(),
      ),
    );
  }
}

class PlayerLoadingOverlay extends StatefulWidget {
  const PlayerLoadingOverlay({
    super.key,
    this.label,
    this.customImage,
    this.customSize,
    this.customPosition,
    this.customShowText,
    this.customSpeed,
    this.flipHorizontal,
  });

  final String? label;
  final LoadingAnimationImage? customImage;
  final LoadingAnimationSize? customSize;
  final LoadingAnimationPosition? customPosition;
  final bool? customShowText;
  final LoadingAnimationSpeed? customSpeed;
  final bool? flipHorizontal;

  @override
  State<PlayerLoadingOverlay> createState() => _PlayerLoadingOverlayState();
}

class _PlayerLoadingOverlayState extends State<PlayerLoadingOverlay>
    with SingleTickerProviderStateMixin {
  static const _labelGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFFAA5CC3), Color(0xFF00A4DC)],
  );

  late final AnimationController _labelController;
  late final Animation<double> _labelOpacity;
  late final Animation<double> _labelScale;

  @override
  void initState() {
    super.initState();
    _labelController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    final pulseCurve = CurvedAnimation(
      parent: _labelController,
      curve: Curves.easeInOut,
    );
    _labelOpacity = Tween<double>(begin: 0.4, end: 1.0).animate(pulseCurve);
    _labelScale = Tween<double>(begin: 0.98, end: 1.0).animate(pulseCurve);
  }

  @override
  void dispose() {
    _labelController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final prefs = GetIt.instance.isRegistered<UserPreferences>()
        ? GetIt.instance<UserPreferences>()
        : null;

    final image = widget.customImage ??
        prefs?.get(UserPreferences.loadingAnimationImage) ??
        LoadingAnimationImage.moonfinLogo;

    final sizePref = widget.customSize ??
        prefs?.get(UserPreferences.loadingAnimationSize) ??
        LoadingAnimationSize.medium;

    final effectivePosition = widget.customPosition ??
        prefs?.get(UserPreferences.loadingAnimationPosition) ??
        LoadingAnimationPosition.middle;

    final showText = widget.customShowText ??
        prefs?.get(UserPreferences.showLoadingAnimationText) ??
        true;

    final effectiveSpeed = widget.customSpeed ??
        prefs?.get(UserPreferences.loadingAnimationSpeed) ??
        LoadingAnimationSpeed.fast;

    final label = widget.label?.trim();
    final hasLabel = showText && label != null && label.isNotEmpty;
    final uppercaseLabel = hasLabel ? label.toUpperCase() : null;

    if (image == LoadingAnimationImage.none && !hasLabel) {
      return const SizedBox.shrink();
    }

    final spacing = sizePref.labelSpacing;
    final fontSize = sizePref.labelFontSize;
    final letterSpacing = sizePref.labelLetterSpacing;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        if (image != LoadingAnimationImage.none)
          // Repaints every frame, so it gets a layer of its own.
          RepaintBoundary(
            child: LoadingAnimationWidget(
              image: image,
              size: sizePref.pixelSize,
              position: effectivePosition,
              flipHorizontal: widget.flipHorizontal,
              speed: effectiveSpeed,
            ),
          ),
        if (hasLabel) ...[
          if (image != LoadingAnimationImage.none) SizedBox(height: spacing),
          FadeTransition(
            opacity: _labelOpacity,
            child: ScaleTransition(
              scale: _labelScale,
              child: ShaderMask(
                blendMode: BlendMode.srcIn,
                shaderCallback: (bounds) {
                  return _labelGradient.createShader(bounds);
                },
                child: Text(
                  uppercaseLabel!,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: fontSize,
                    fontWeight: FontWeight.w700,
                    letterSpacing: letterSpacing,
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
