import 'package:playback_core/playback_core.dart';

import '../l10n/app_localizations.dart';

/// Builds the audio or subtitle entries for the native Apple TV player menu.
/// Subtitle entries also carry what system remotes need to list the track.
List<Map<String, dynamic>> appleTvTrackOptions(
  List<Map<String, dynamic>> streams,
  int? selectedIndex, {
  required bool audio,
}) {
  final options = <Map<String, dynamic>>[];
  for (final s in streams) {
    final index = (s['Index'] as int?) ?? -1;
    final displayTitle = s['DisplayTitle'] as String?;
    final title = s['Title'] as String?;
    final language = s['Language'] as String?;
    final codec = s['Codec'] as String?;
    final label = displayTitle ?? title ?? language ?? 'Track';
    final String subtitle;
    if (audio) {
      subtitle = [
        if (language != null && displayTitle != null) language,
        if (codec != null) codec.toUpperCase(),
        if (s['Channels'] != null) '${s['Channels']}ch',
      ].join(' · ');
    } else {
      final subtitleType =
          ((codec == null || codec.isEmpty) ? 'Unknown' : codec).toUpperCase();
      final deliveryMethod = (s['DeliveryMethod'] as String?)
          ?.trim()
          .toLowerCase();
      final location = s['IsExternal'] == true
          ? 'External'
          : (deliveryMethod == 'embed' ? 'Embedded' : 'Internal');
      subtitle = '$subtitleType · $location';
    }
    options.add({
      'index': index,
      'label': label,
      'subtitle': subtitle,
      'selected': index == selectedIndex,
      if (!audio) ...{
        'language': ?language,
        'forced': s['IsForced'] == true,
        'hearingImpaired': s['IsHearingImpaired'] == true,
      },
    });
  }
  return options;
}

/// The native menu hands back a plain index. Captions found inside the video
/// have none, so their rows carry their id above this one, clear of every
/// stream the server lists.
const appleTvCaptionBase = 100000;

List<Map<String, dynamic>> appleTvCaptionOptions(
  List<EmbeddedCaptionTrack> captions,
  int? selectedId,
  AppLocalizations l10n,
) => [
  for (final track in captions)
    {
      'index': appleTvCaptionBase + track.id,
      'label': track.label,
      'subtitle': track.language ?? l10n.embedded,
      'selected': track.id == selectedId,
    },
];
