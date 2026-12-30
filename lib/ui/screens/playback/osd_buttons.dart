import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:playback_core/playback_core.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/models/trickplay_preview_layout.dart';
import '../../../l10n/app_localizations.dart';
import '../../../preference/button_layout.dart';
import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/platform_detection.dart';

/// The buttons around the playback controls, the ones a user can switch off.
/// Play, pause, seek and track skip are absent on purpose, the player always
/// keeps those.
///
/// Ids are what gets stored, so renaming one drops whatever the user had
/// switched off for it.
enum OsdButton {
  syncPlay('syncPlay'),
  favorite('favorite'),
  speed('speed'),
  chapters('chapters'),
  episodes('episodes'),
  queue('queue'),
  subtitles('subtitles'),
  audio('audio'),
  smartXRay('smartXRay'),
  castAndCrew('castAndCrew'),
  cast('cast'),
  // Follows the cast switch and sits beside it in the row, so it gets no
  // switch of its own.
  castControls('castControls'),
  volume('volume'),
  quality('quality'),
  zoom('zoom'),
  orientation('orientation'),
  info('info'),
  pictureInPicture('pictureInPicture'),
  fullscreen('fullscreen'),
  floatOnTop('floatOnTop');

  const OsdButton(this.id);

  final String id;

  /// Whether this device can put the button on screen at all. A button that
  /// never gets drawn here isn't worth offering a switch for.
  bool get isOffered => switch (this) {
    OsdButton.castControls => false,
    // The native Apple player builds its own button row in Swift and does not
    // know this control yet. The Flutter player still draws it where it is
    // selected, but the customization list must not offer a dead switch.
    OsdButton.smartXRay =>
      !PlatformDetection.isIOS &&
          !PlatformDetection.isMacOS &&
          !PlatformDetection.isAppleTV,
    OsdButton.cast => !PlatformDetection.isTV,
    OsdButton.volume => PlatformDetection.useDesktopUi,
    OsdButton.orientation => PlatformDetection.isMobile,
    // The browser floats the video in a window of its own. Desktop apps have
    // the mini player bar instead.
    OsdButton.pictureInPicture => PlatformDetection.isWeb,
    OsdButton.fullscreen => PlatformDetection.useDesktopUi,
    OsdButton.floatOnTop =>
      PlatformDetection.useDesktopUi && !PlatformDetection.isWeb,
    _ => true,
  };

  IconData get icon => switch (this) {
    OsdButton.syncPlay => Icons.groups_rounded,
    OsdButton.favorite => Icons.favorite_border,
    OsdButton.speed => Icons.speed_rounded,
    OsdButton.chapters => Icons.bookmark_outline_rounded,
    OsdButton.episodes => Icons.video_library_outlined,
    OsdButton.queue => Icons.playlist_play_rounded,
    OsdButton.subtitles => Icons.subtitles_outlined,
    OsdButton.audio => Icons.audiotrack_outlined,
    OsdButton.smartXRay => Icons.person_search_rounded,
    OsdButton.castAndCrew => Icons.people_outline_rounded,
    OsdButton.cast => Icons.cast,
    OsdButton.castControls => Icons.cast_connected,
    OsdButton.volume => Icons.volume_up_rounded,
    OsdButton.quality => Icons.video_settings_outlined,
    OsdButton.zoom => Icons.zoom_out_map,
    OsdButton.orientation => Icons.screen_rotation_outlined,
    OsdButton.info => Icons.info_outline_rounded,
    OsdButton.pictureInPicture => Icons.picture_in_picture_alt_rounded,
    OsdButton.fullscreen => Icons.fullscreen_rounded,
    OsdButton.floatOnTop => Icons.push_pin_outlined,
  };

  String label(AppLocalizations l10n) => switch (this) {
    OsdButton.syncPlay => l10n.watchParties,
    OsdButton.favorite => l10n.favorite,
    OsdButton.speed => l10n.playerTooltipPlaybackSpeed,
    OsdButton.chapters => l10n.chapters,
    OsdButton.episodes => l10n.episodes,
    OsdButton.queue => l10n.playerQueue,
    OsdButton.subtitles => l10n.subtitles,
    OsdButton.audio => l10n.audio,
    OsdButton.smartXRay => l10n.smartXRay,
    OsdButton.castAndCrew => l10n.castAndCrew,
    OsdButton.cast => l10n.cast,
    OsdButton.castControls => l10n.playerTooltipCastControls,
    OsdButton.volume => l10n.playerTooltipVolume,
    OsdButton.quality => l10n.playerTooltipPlaybackQuality,
    OsdButton.zoom => l10n.playerZoomMode,
    OsdButton.orientation => l10n.orientationLock,
    OsdButton.info => l10n.playbackInformation,
    OsdButton.pictureInPicture => l10n.playerTooltipPictureInPicture,
    OsdButton.fullscreen => l10n.fullscreen,
    OsdButton.floatOnTop => l10n.playerTooltipFloatOnTop,
  };
}

/// The buttons the row should draw, in the order the user put them in.
///
/// The Apple style player is native and builds its own row, so it gets handed
/// the arrangement as ids rather than reading the preferences itself. Subtitles
/// and audio lead there until the user arranges the buttons.
List<String> visibleOsdButtonIds(UserPreferences prefs) {
  final hidden = osdButtonLayout.hidden(prefs);
  final arranged = prefs.get(osdButtonLayout.orderPreference).isNotEmpty;
  return [
    for (final button in osdButtonLayout.ordered(
      arranged
          ? OsdButton.values
          : {OsdButton.subtitles, OsdButton.audio, ...OsdButton.values}.toList(),
      (button) => button.id,
      prefs,
    ))
      if (button.isOffered && !hidden.contains(button.id)) button.id,
  ];
}

/// Whether the Playback queue button shows. Only a playlist's items carry a
/// PlaylistItemId, and a queue sent by Play On is marked when it starts.
bool isQueueButtonVisible(
  UserPreferences prefs,
  QueueService queue, {
  bool offline = false,
}) =>
    !offline &&
    !osdButtonLayout.hidden(prefs).contains(OsdButton.queue.id) &&
    queue.items.any(_isPlaylistEntry);

bool _isPlaylistEntry(dynamic item) {
  final data = item is AggregatedItem ? item.rawData : item;
  return data is Map &&
      (data['PlaylistItemId'] != null || data['__moonfinRemoteQueue'] == true);
}

final osdButtonLayout = ButtonLayout(
  hiddenTv: UserPreferences.hiddenOsdButtonsTv,
  hiddenMobile: UserPreferences.hiddenOsdButtonsMobile,
  hiddenDesktop: UserPreferences.hiddenOsdButtonsDesktop,
  orderTv: UserPreferences.osdButtonOrderTv,
  orderMobile: UserPreferences.osdButtonOrderMobile,
  orderDesktop: UserPreferences.osdButtonOrderDesktop,
);

IconData osdZoomIcon(ZoomMode mode) => switch (mode) {
  ZoomMode.fit => Icons.fit_screen_rounded,
  ZoomMode.autoCrop => Icons.crop_rounded,
  ZoomMode.stretch => Icons.open_in_full_rounded,
};

String zoomModeLabel(AppLocalizations l10n, ZoomMode mode) => switch (mode) {
  ZoomMode.fit => l10n.fit,
  ZoomMode.autoCrop => l10n.autoCrop,
  ZoomMode.stretch => l10n.stretch,
};

/// The size of the buttons along the bottom of the controls, a docked
/// transport's included, before the UI scale.
({double icon, double extent}) osdRowButtonSize({required bool landscape}) =>
    landscape ? (icon: 28.0, extent: 56.0) : (icon: 24.0, extent: 48.0);

enum OsdTransportButton { previous, seekBack, playPause, seekForward, next }

typedef OsdTransportBuilder =
    Widget Function(OsdTransportButton button, double iconSize, double extent);

/// The transport in the middle of the picture, with play centered and the
/// seeks and skips spreading out from it.
Widget osdCenterTransport(double scale, OsdTransportBuilder build) {
  Widget side(Alignment alignment, List<Widget> buttons) => Expanded(
    child: Align(
      alignment: alignment,
      child: Row(mainAxisSize: MainAxisSize.min, children: buttons),
    ),
  );
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      side(Alignment.centerRight, [
        build(OsdTransportButton.previous, 40 * scale, 72 * scale),
        build(OsdTransportButton.seekBack, 46 * scale, 78 * scale),
      ]),
      build(OsdTransportButton.playPause, 64 * scale, 92 * scale),
      side(Alignment.centerLeft, [
        build(OsdTransportButton.seekForward, 46 * scale, 78 * scale),
        build(OsdTransportButton.next, 40 * scale, 72 * scale),
      ]),
    ],
  );
}

/// The transport docked at the start of the bottom row, sized like the
/// buttons beside it.
Widget osdDockedTransport({
  required bool landscape,
  required double scale,
  required OsdTransportBuilder build,
}) {
  final size = osdRowButtonSize(landscape: landscape);
  Widget button(OsdTransportButton button) =>
      build(button, size.icon * scale, size.extent * scale);
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        button(OsdTransportButton.previous),
        const SizedBox(width: 4),
        button(OsdTransportButton.seekBack),
        const SizedBox(width: 8),
        button(OsdTransportButton.playPause),
        const SizedBox(width: 8),
        button(OsdTransportButton.seekForward),
        const SizedBox(width: 4),
        button(OsdTransportButton.next),
      ],
    ),
  );
}

/// The extra buttons spread along the row when they all fit in landscape,
/// packed to the start on a TV, and scrolling sideways when they don't.
Widget osdButtonRow({
  required List<Widget> buttons,
  required double extent,
  required bool landscape,
}) {
  final estimatedWidth = buttons.length * (extent + 8);
  return LayoutBuilder(
    builder: (context, constraints) {
      if (landscape && estimatedWidth <= constraints.maxWidth) {
        return SizedBox(
          height: extent,
          child: Row(
            mainAxisAlignment: PlatformDetection.isTV
                ? MainAxisAlignment.start
                : MainAxisAlignment.spaceEvenly,
            children: buttons,
          ),
        );
      }
      return SizedBox(
        height: extent,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              for (final button in buttons)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: button,
                ),
            ],
          ),
        ),
      );
    },
  );
}

/// The seek bar's look. A TV whitens the thumb while the bar has focus.
SliderThemeData osdSeekBarTheme({required bool thumbFocused}) =>
    SliderThemeData(
      trackHeight: 4,
      thumbShape: const RoundSliderThumbShape(
        enabledThumbRadius: TrickplayPreviewLayout.seekThumbRadius,
      ),
      overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
      activeTrackColor: AppColorScheme.rangeProgress,
      secondaryActiveTrackColor: AppColorScheme.seekbarBuffered,
      inactiveTrackColor: AppColorScheme.rangeTrack,
      thumbColor: PlatformDetection.isTV && thumbFocused
          ? Colors.white
          : AppColorScheme.rangeThumb,
      overlayColor: AppColorScheme.rangeThumb.withValues(alpha: 0.2),
    );
