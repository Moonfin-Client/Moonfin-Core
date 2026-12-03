import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../l10n/app_localizations.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../widgets/adaptive/sf_symbol.dart';
import '../../widgets/anime_marker_badge.dart';
import '../../widgets/offline_aware_image.dart';
import 'episode_browser.dart';

const _rowGap = 10.0;

/// Shared landscape card from the player's Episodes chooser.
class PlayerMediaRow extends StatefulWidget {
  const PlayerMediaRow({
    super.key,
    this.autofocus = false,
    this.focusableWhenDisabled = false,
    this.contextLabel,
    this.title,
    this.showPlayingIndicator = false,
    this.showMarkers = true,
    this.thumbnailWidth = 160,
    this.cacheManager,
    required this.item,
    required this.imageUrl,
    required this.isPlaying,
    required this.showOverview,
    required this.focusNode,
    required this.onSelect,
  });

  final AggregatedItem item;
  final String? imageUrl;
  final BaseCacheManager? cacheManager;
  final bool isPlaying;
  final bool showOverview;
  final FocusNode focusNode;
  final VoidCallback? onSelect;
  final bool autofocus;
  /// Queue-only read-only browsing; disabled Episode rows keep their default.
  final bool focusableWhenDisabled;
  final String? contextLabel;
  final String? title;
  final bool showPlayingIndicator;
  final bool showMarkers;
  final double thumbnailWidth;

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
    final episode = widget.item;
    final overview = episode.overview;

    return Semantics(
      selected: widget.isPlaying,
      button: true,
      enabled: widget.onSelect != null,
      child: Padding(
        padding: const EdgeInsets.only(bottom: _rowGap),
        child: MouseRegion(
          cursor: widget.onSelect == null
              ? SystemMouseCursors.basic
              : SystemMouseCursors.click,
          onEnter: (_) => setState(() => _hovered = true),
          onExit: (_) => setState(() => _hovered = false),
          child: Focus(
            focusNode: widget.focusNode,
            autofocus: widget.autofocus,
            canRequestFocus: widget.onSelect != null || widget.focusableWhenDisabled,
            onFocusChange: (focused) => setState(() => _focused = focused),
            onKeyEvent: (_, event) {
              if (!isActivateKey(event) || widget.onSelect == null) {
                return KeyEventResult.ignored;
              }
              widget.onSelect?.call();
              return KeyEventResult.handled;
            },
            child: GestureDetector(
              onTap: widget.onSelect,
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
                                episodeBrowserLine(l10n, episode),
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
                            widget.title ?? episode.name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          if (widget.showMarkers)
                            AnimeMarkerBadge(
                              seriesId: episode.seriesId,
                              episodeId: episode.id,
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
        width: widget.thumbnailWidth,
        height: widget.thumbnailWidth * 9 / 16,
        child: Stack(
          fit: StackFit.expand,
          children: [
            ColoredBox(color: Colors.white.withValues(alpha: 0.06)),
            if (imageUrl != null)
              OfflineAwareImage(
                imageUrl: imageUrl,
                cacheManager: widget.cacheManager,
                fit: BoxFit.cover,
                errorWidget: (_, _, _) => const Center(
                  child: Icon(Icons.movie, color: Colors.white24, size: 32),
                ),
                placeholder: (_, _) => const Center(
                  child: Icon(Icons.movie, color: Colors.white24, size: 32),
                ),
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
            if (widget.showPlayingIndicator && widget.isPlaying)
              Positioned(
                right: 6,
                bottom: 8,
                child: Tooltip(
                  message: AppLocalizations.of(context).nowPlaying,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: accent,
                      borderRadius: AppRadius.circular(6),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(4),
                      child: Icon(
                        Icons.play_arrow,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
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
