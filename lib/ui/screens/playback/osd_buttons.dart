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
          : {
              OsdButton.subtitles,
              OsdButton.audio,
              ...OsdButton.values,
            }.toList(),
      (button) => button.id,
      prefs,
    ))
      if (button.isOffered && !hidden.contains(button.id)) button.id,
  ];
}

/// Whether the Playback queue button shows. Only a playlist's items carry a
/// PlaylistItemId, so that alone marks a playlist queue.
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
  return data is Map && data['PlaylistItemId'] != null;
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
/// transport's included, before the UI scale. Adapts cleanly for 4:3 and
/// compact handheld viewports so controls never cramp or overflow.
({double icon, double extent}) osdRowButtonSize({
  required bool landscape,
  bool compact = false,
}) {
  if (compact) return (icon: 22.0, extent: 42.0);
  return landscape ? (icon: 26.0, extent: 50.0) : (icon: 24.0, extent: 46.0);
}

enum OsdTransportButton { previous, seekBack, playPause, seekForward, next }

typedef OsdTransportBuilder = Widget Function(
  OsdTransportButton button,
  double iconSize,
  double extent,
);

/// The transport in the middle of the picture, with play centered and the
/// seeks and skips spreading out from it.
Widget osdCenterTransport(
  double scale,
  OsdTransportBuilder build, {
  bool compact = false,
}) {
  Widget side(Alignment alignment, List<Widget> buttons) => Expanded(
    child: Align(
      alignment: alignment,
      child: Row(mainAxisSize: MainAxisSize.min, children: buttons),
    ),
  );
  final prevIcon = (compact ? 30.0 : 38.0) * scale;
  final prevExtent = (compact ? 52.0 : 66.0) * scale;
  final seekIcon = (compact ? 34.0 : 44.0) * scale;
  final seekExtent = (compact ? 58.0 : 74.0) * scale;
  final playIcon = (compact ? 48.0 : 60.0) * scale;
  final playExtent = (compact ? 70.0 : 86.0) * scale;
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      side(Alignment.centerRight, [
        build(OsdTransportButton.previous, prevIcon, prevExtent),
        build(OsdTransportButton.seekBack, seekIcon, seekExtent),
      ]),
      build(OsdTransportButton.playPause, playIcon, playExtent),
      side(Alignment.centerLeft, [
        build(OsdTransportButton.seekForward, seekIcon, seekExtent),
        build(OsdTransportButton.next, prevIcon, prevExtent),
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
  bool compact = false,
}) {
  final size = osdRowButtonSize(landscape: landscape, compact: compact);
  Widget button(OsdTransportButton button) =>
      build(button, size.icon * scale, size.extent * scale);
  return Padding(
    padding: EdgeInsets.symmetric(vertical: compact ? 4 : 8),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        button(OsdTransportButton.previous),
        SizedBox(width: compact ? 2 : 4),
        button(OsdTransportButton.seekBack),
        SizedBox(width: compact ? 4 : 6),
        button(OsdTransportButton.playPause),
        SizedBox(width: compact ? 4 : 6),
        button(OsdTransportButton.seekForward),
        SizedBox(width: compact ? 2 : 4),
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

/// The seek bar's look. Thicker and crisper when focused so controller
/// scrubbing is unmistakable on both 4:3 and 16:9 displays.
SliderThemeData osdSeekBarTheme({required bool thumbFocused}) =>
    SliderThemeData(
      trackHeight: thumbFocused ? 6.0 : 4.5,
      thumbShape: RoundSliderThumbShape(
        enabledThumbRadius: thumbFocused
            ? TrickplayPreviewLayout.seekThumbRadius + 2.0
            : TrickplayPreviewLayout.seekThumbRadius,
      ),
      overlayShape: RoundSliderOverlayShape(
        overlayRadius: thumbFocused ? 16 : 12,
      ),
      activeTrackColor: AppColorScheme.accent,
      secondaryActiveTrackColor: Colors.white.withValues(alpha: 0.28),
      inactiveTrackColor: Colors.white.withValues(alpha: 0.16),
      thumbColor: thumbFocused ? Colors.white : AppColorScheme.accent,
      overlayColor: AppColorScheme.accent.withValues(alpha: 0.26),
    );
