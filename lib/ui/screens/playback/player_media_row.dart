import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../l10n/app_localizations.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/episode_spoilers.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../widgets/adaptive/sf_symbol.dart';
import '../../widgets/anime_marker_badge.dart';
import '../../widgets/offline_aware_image.dart';
import 'episode_browser.dart';

const _rowGap = 10.0;
const _thumbWidth = 160.0;
const _thumbHeight = 90.0;

/// The height a [PlayerMediaRow] takes in a list, the gap under it included.
const playerMediaRowExtent = 120.0 + _rowGap;

/// A card in the player's Episodes and Playback queue lists. Without
/// [onSelect] it can still take focus, so a remote can scroll a list it can't
/// act on.
class PlayerMediaRow extends StatefulWidget {
  const PlayerMediaRow({
    super.key,
    required this.item,
    required this.imageUrl,
    required this.isPlaying,
    required this.showOverview,
    required this.focusNode,
    required this.onSelect,
    this.contextLabel,
    this.autofocus = false,
  });

  final AggregatedItem item;
  final String? imageUrl;
  final bool isPlaying;
  final bool showOverview;
  final FocusNode focusNode;
  final VoidCallback? onSelect;

  /// The line over the title, the season and episode when left out.
  final String? contextLabel;
  final bool autofocus;

  @override
  State<PlayerMediaRow> createState() => _PlayerMediaRowState();
}

class _PlayerMediaRowState extends State<PlayerMediaRow> {
  bool _focused = false;
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final prefs = GetIt.instance<UserPreferences>();
    final focusColor = Color(prefs.get(UserPreferences.focusColor).colorValue);
    final accent = AppColorScheme.accent;
    final highlighted = _focused || _hovered;
    final item = widget.item;
    final overview = hidesEpisodeSpoilers(item, prefs) ? null : item.overview;
    final onSelect = widget.onSelect;

    return Semantics(
      button: true,
      selected: widget.isPlaying,
      enabled: onSelect != null,
      child: Padding(
        padding: const EdgeInsets.only(bottom: _rowGap),
        child: MouseRegion(
          cursor: onSelect == null
              ? SystemMouseCursors.basic
              : SystemMouseCursors.click,
          onEnter: (_) => setState(() => _hovered = true),
          onExit: (_) => setState(() => _hovered = false),
          child: Focus(
            focusNode: widget.focusNode,
            autofocus: widget.autofocus,
            onFocusChange: (focused) => setState(() => _focused = focused),
            onKeyEvent: (_, event) {
              if (onSelect == null || !isActivateKey(event)) {
                return KeyEventResult.ignored;
              }
              onSelect();
              return KeyEventResult.handled;
            },
            child: GestureDetector(
              onTap: onSelect,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 120),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: highlighted
                      ? Colors.white.withValues(alpha: 0.14)
                      : widget.isPlaying
                      ? accent.withValues(alpha: 0.18)
                      : Colors.white.withValues(alpha: 0.05),
                  borderRadius: AppRadius.circular(12),
                  // Only the row with the remote gets a border, so it can't be
                  // mistaken for the playing one when the two colors match.
                  border: Border.all(
                    color: highlighted ? focusColor : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _thumb(accent),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.contextLabel ??
                                episodeBrowserLine(l10n, item),
                            style: const TextStyle(
                              color: Colors.white54,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            item.name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          AnimeMarkerBadge(
                            seriesId: item.seriesId,
                            episodeId: item.id,
                            scale: 0.8,
                            padding: const EdgeInsets.only(top: 4),
                          ),
                          if (widget.showOverview &&
                              overview != null &&
                              overview.isNotEmpty)
                            Flexible(
                              child: Padding(
                                padding: const EdgeInsets.only(top: 4),
                                child: Text(
                                  overview,
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12.5,
                                    height: 1.3,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _thumb(Color accent) {
    final imageUrl = widget.imageUrl;
    final progress = episodeProgress(widget.item);
    return ClipRRect(
      borderRadius: AppRadius.circular(8),
      child: SizedBox(
        width: _thumbWidth,
        height: _thumbHeight,
        child: Stack(
          fit: StackFit.expand,
          children: [
            ColoredBox(color: Colors.white.withValues(alpha: 0.06)),
            if (imageUrl != null)
              OfflineAwareImage(
                imageUrl: imageUrl,
                fit: BoxFit.cover,
                errorWidget: (_, _, _) => const SizedBox.shrink(),
              )
            else
              const Center(
                child: AdaptiveIcon(
                  Icons.movie,
                  color: Colors.white24,
                  size: 32,
                ),
              ),
            if (progress > 0)
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 3,
                  backgroundColor: Colors.black38,
                  valueColor: AlwaysStoppedAnimation<Color>(accent),
                ),
              ),
            if (widget.item.isPlayed)
              Positioned(
                top: 6,
                right: 6,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: accent,
                    shape: BoxShape.circle,
                  ),
                  child: const Padding(
                    padding: EdgeInsets.all(3),
                    child: AdaptiveIcon(
                      Icons.check,
                      color: Colors.white,
                      size: 14,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
