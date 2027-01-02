import '../l10n/app_localizations.dart';
import '../ui/widgets/keyboard_shortcuts/keyboard_shortcut_reference.dart';
import '../util/platform_detection.dart';

/// Every word the native Apple player shows on its own, keyed by the names it
/// knows them by. The rest reaches it inside the metadata, already localized.
Map<String, String> nativePlayerStrings(AppLocalizations l10n) => {
  'endsIn': l10n.endsIn('{time}'),
  'upNext': l10n.upNext,
  'stillWatchingTitle': l10n.stillWatching,
  'stillWatchingBody': l10n.stillWatchingContent,
  'stillWatchingContinue': l10n.stillWatchingContinue,
  'stillWatchingStop': l10n.stillWatchingStop,
  'fetchingSubtitles': l10n.fetchingSubtitles,
  'paused': l10n.paused,
  'prev': l10n.playerTooltipPrevious,
  'skipBack': l10n.playerTooltipSeekBack,
  'play': l10n.play,
  'pause': l10n.pause,
  'skipForward': l10n.playerTooltipSeekForward,
  'next': l10n.next,
  'speed': l10n.playerTooltipPlaybackSpeed,
  'sleepTimer': l10n.audiobookSleepTimer,
  'chapters': l10n.chapters,
  'episodes': l10n.episodes,
  'queue': l10n.playerQueue,
  'subtitles': l10n.subtitles,
  'audio': l10n.audio,
  'cast': l10n.castAndCrew,
  'castDevices': l10n.cast,
  'quality': l10n.quality,
  'auto': l10n.auto,
  'zoom': l10n.playerZoomMode,
  'info': l10n.playbackInformation,
  'channels': l10n.channels,
  'guide': l10n.guide,
  'favorite': l10n.trackActionAddToFavorites,
  'unfavorite': l10n.trackActionRemoveFromFavorites,
  'syncplay': l10n.syncPlay,
  'goLive': l10n.liveTvJumpToLive,
  'live': l10n.liveBadge,
  'record': l10n.record,
  'cancelRecording': l10n.cancelRecordingAction,
  'orientationLock': l10n.playerTooltipLockLandscape,
  'orientationUnlock': l10n.playerTooltipUnlockOrientation,
  'longPressToUnlock': l10n.longPressToUnlock,
  'more': l10n.more,
  'volume': l10n.playerTooltipVolume,
  'mute': l10n.mute,
  'unmute': l10n.unmute,
  'fullscreen': l10n.playerTooltipEnterFullscreen,
  'exitFullscreen': l10n.playerTooltipExitFullscreen,
  'floatOnTop': l10n.playerTooltipFloatOnTop,
  'exitFloatOnTop': l10n.playerTooltipExitFloatOnTop,
  'minimize': l10n.playerTooltipMinimize,
  'close': l10n.close,
  'cancel': l10n.cancel,
  'downloadSubtitles': l10n.downloadSubtitles,
  'noSubtitlesFound': l10n.noSubtitlesFound,
  'leaveGroup': l10n.syncPlayLeaveGroup,
  'ignoreWait': l10n.syncPlayIgnoreWait,
  'showStats': l10n.showPlaybackStats,
  'hideStats': l10n.hidePlaybackStats,
  'statsNetwork': l10n.playbackStatsNetworkActivity,
  'statsBuffer': l10n.playbackStatsBufferHealth,
  'statsRebuffers': l10n.playbackStatsRebuffers,
  'bitrate': l10n.bitrate,
  'shortcuts': l10n.keyboardShortcutsTitle,
};

/// The keys the player answers to, as info panel sections. Only the Mac has
/// a keyboard to list them for.
List<Map<String, dynamic>> nativePlayerShortcuts(AppLocalizations l10n) => [
  if (PlatformDetection.isMacOS)
    for (final section in keyboardShortcutSections(
      l10n,
      context: KeyboardShortcutContext.player,
    ))
      {
        'title': section.title,
        'rows': [
          for (final shortcut in section.shortcuts)
            {'label': shortcut.action, 'value': shortcut.keys.join('   ')},
        ],
      },
];
