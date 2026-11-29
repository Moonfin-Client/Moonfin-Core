import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../data/repositories/anime_marker_repository.dart';
import '../../data/repositories/poster_badge_repository.dart';
import '../../l10n/app_localizations.dart';
import 'poster_badges.dart';

/// A badge for an episode card, shown only when there is something worth flagging:
/// filler, mixed canon and filler, or a recap. Anything else draws nothing at all, so a
/// mixed library of anime and ordinary shows is untouched outside the anime that matched.
class AnimeMarkerBadge extends StatefulWidget {
  final String? seriesId;
  final String episodeId;

  /// Scales with the surrounding card so the pills do not dominate on TV.
  final double scale;

  /// Applied only when a pill actually draws, so a card with no marker keeps the
  /// spacing it had before.
  final EdgeInsetsGeometry padding;

  /// The placement this badge stands in. A badge whose slot the server did not pick
  /// draws nothing, which lets one card offer several slots and let the server choose.
  final AnimeMarkerPlacement? slot;

  /// Solid pills with white text, for when the badge sits over artwork.
  final bool filled;

  /// Drawn whether or not a pill resolves, so a card can keep something in the corner
  /// while the marker is still on its way.
  final Widget? leading;

  const AnimeMarkerBadge({
    super.key,
    required this.seriesId,
    required this.episodeId,
    this.scale = 1.0,
    this.padding = EdgeInsets.zero,
    this.slot,
    this.filled = false,
    this.leading,
  });

  @override
  State<AnimeMarkerBadge> createState() => _AnimeMarkerBadgeState();
}

class _AnimeMarkerBadgeState extends State<AnimeMarkerBadge> {
  AnimeEpisodeMarker? _marker;
  bool _pending = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(AnimeMarkerBadge oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Episode cards are recycled while scrolling, so a new episode in the same widget
    // slot has to drop the previous episode's pill.
    if (oldWidget.episodeId != widget.episodeId ||
        oldWidget.seriesId != widget.seriesId) {
      _marker = null;
      _pending = false;
      _load();
    }
  }

  Future<void> _load() async {
    final seriesId = widget.seriesId;
    if (seriesId == null || seriesId.isEmpty) return;
    if (!GetIt.instance.isRegistered<AnimeMarkerRepository>()) return;

    final repository = GetIt.instance<AnimeMarkerRepository>();

    final cached = repository.peek(
      seriesId: seriesId,
      episodeId: widget.episodeId,
    );
    if (cached != null) {
      _marker = cached;
      return;
    }

    // Already looked up and this episode carries no marker, or the plugin isnt there.
    if (repository.isResolved(seriesId)) {
      _pending = repository.isPending(seriesId);
      return;
    }

    await repository.getForSeries(seriesId);
    if (!mounted) return;

    // Read back through peek so id normalisation stays in the repository.
    final resolved = repository.peek(
      seriesId: seriesId,
      episodeId: widget.episodeId,
    );
    if (resolved == null) {
      if (repository.isPending(seriesId)) {
        setState(() => _pending = true);
      }
      return;
    }

    setState(() => _marker = resolved);
  }

  @override
  Widget build(BuildContext context) {
    // Standing in a slot the server did not choose. Any leading widget still belongs on
    // screen, only the pills move elsewhere.
    if (widget.slot != null &&
        GetIt.instance.isRegistered<AnimeMarkerRepository>() &&
        GetIt.instance<AnimeMarkerRepository>().placement != widget.slot) {
      return widget.leading ?? const SizedBox.shrink();
    }

    final l10n = AppLocalizations.of(context);
    final scale = widget.scale;
    final marker = _marker;

    if (marker == null || !marker.isNoteworthy) {
      // The server knows this show but hasnt fetched its table yet, so the markers really
      // are coming. A series that matched nothing isnt pending and stays quiet.
      if (_pending) {
        return Padding(
          padding: widget.padding,
          child: _Pill(
            label: l10n.animeMarkerPending,
            color: const Color(0xFF8B949E),
            scale: scale,
            filled: widget.filled,
            itemId: widget.episodeId,
          ),
        );
      }

      return widget.leading ?? const SizedBox.shrink();
    }

    final pills = <Widget>[
      if (marker.kind case final kind?)
        switch (kind) {
          AnimeEpisodeKind.filler => _Pill(
            label: l10n.animeMarkerFiller,
            color: const Color(0xFFE53935),
            scale: scale,
            filled: widget.filled,
            itemId: widget.episodeId,
          ),
          AnimeEpisodeKind.mixed => _Pill(
            label: l10n.animeMarkerMixed,
            color: const Color(0xFFD29922),
            scale: scale,
            filled: widget.filled,
            itemId: widget.episodeId,
          ),
          AnimeEpisodeKind.animeCanon => _Pill(
            label: l10n.animeMarkerAnimeCanon,
            color: const Color(0xFF3FB950),
            scale: scale,
            filled: widget.filled,
            itemId: widget.episodeId,
          ),
          AnimeEpisodeKind.mangaCanon => _Pill(
            label: l10n.animeMarkerMangaCanon,
            color: const Color(0xFF58A6FF),
            scale: scale,
            filled: widget.filled,
            itemId: widget.episodeId,
          ),
        },
      if (marker.recap)
        _Pill(
          label: l10n.animeMarkerRecap,
          color: const Color(0xFFFFA726),
          scale: scale,
          filled: widget.filled,
          itemId: widget.episodeId,
        ),
      if (marker.audio case final audio?)
        animeAudioPill(
          l10n,
          audio,
          scale,
          filled: widget.filled,
          itemId: widget.episodeId,
        ),
    ];

    return Padding(
      padding: widget.padding,
      child: Wrap(
        spacing: 4 * scale,
        runSpacing: 2 * scale,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [?widget.leading, ...pills],
      ),
    );
  }
}

/// The subbed/dubbed pill, shared by the episode badge and the season badge.
/// [itemId] is the item whose poster the pill sits on, so a filled pill can take
/// the look of the poster labels beside it.
Widget animeAudioPill(
  AppLocalizations l10n,
  AnimeAudioKind audio,
  double scale, {
  bool filled = false,
  String? itemId,
}) {
  final short =
      GetIt.instance<AnimeMarkerRepository>().labelStyle ==
      AnimeAudioLabelStyle.short;

  return switch (audio) {
    AnimeAudioKind.subbed => _Pill(
      label: short ? l10n.animeMarkerSubbedShort : l10n.animeMarkerSubbed,
      color: const Color(0xFF1F6FEB),
      scale: scale,
      filled: filled,
      itemId: itemId,
    ),
    AnimeAudioKind.dubbed => _Pill(
      label: short ? l10n.animeMarkerDubbedShort : l10n.animeMarkerDubbed,
      color: const Color(0xFF238636),
      scale: scale,
      filled: filled,
      itemId: itemId,
    ),
    AnimeAudioKind.subbedAndDubbed => _Pill(
      label: short
          ? l10n.animeMarkerSubbedAndDubbedShort
          : l10n.animeMarkerSubbedAndDubbed,
      color: const Color(0xFF8957E5),
      scale: scale,
      filled: filled,
      itemId: itemId,
    ),
  };
}

/// A subbed/dubbed pill for a whole season, for the season list.
///
/// Shows nothing unless every episode in the season agreed, so a season holding both a
/// dub and a sub stays blank.
class AnimeSeasonAudioBadge extends StatefulWidget {
  final String? seriesId;
  final String seasonId;
  final double scale;

  /// Applied only when the pill draws, so a season without one keeps the spacing of
  /// its poster labels.
  final EdgeInsetsGeometry padding;

  const AnimeSeasonAudioBadge({
    super.key,
    required this.seriesId,
    required this.seasonId,
    this.scale = 1.0,
    this.padding = EdgeInsets.zero,
  });

  @override
  State<AnimeSeasonAudioBadge> createState() => _AnimeSeasonAudioBadgeState();
}

class _AnimeSeasonAudioBadgeState extends State<AnimeSeasonAudioBadge> {
  AnimeAudioKind? _audio;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(AnimeSeasonAudioBadge oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.seasonId != widget.seasonId ||
        oldWidget.seriesId != widget.seriesId) {
      _audio = null;
      _load();
    }
  }

  Future<void> _load() async {
    final seriesId = widget.seriesId;
    if (seriesId == null || seriesId.isEmpty) return;
    if (!GetIt.instance.isRegistered<AnimeMarkerRepository>()) return;

    final repository = GetIt.instance<AnimeMarkerRepository>();

    final cached = repository.peekSeason(
      seriesId: seriesId,
      seasonId: widget.seasonId,
    );
    if (cached != null) {
      _audio = cached;
      return;
    }

    if (repository.isResolved(seriesId)) return;

    await repository.getForSeries(seriesId);
    if (!mounted) return;

    final resolved = repository.peekSeason(
      seriesId: seriesId,
      seasonId: widget.seasonId,
    );
    if (resolved == null) return;

    setState(() => _audio = resolved);
  }

  @override
  Widget build(BuildContext context) {
    final audio = _audio;
    if (audio == null) return const SizedBox.shrink();

    return Padding(
      padding: widget.padding,
      child: animeAudioPill(
        AppLocalizations.of(context),
        audio,
        widget.scale,
        filled: true,
        itemId: widget.seasonId,
      ),
    );
  }
}

/// A subbed/dubbed pill for a standalone item, for movie cards and home screen rows.
class AnimeItemAudioBadge extends StatefulWidget {
  final String itemId;
  final double scale;
  final EdgeInsetsGeometry padding;

  /// Solid fill, for when the pill sits on top of artwork.
  final bool filled;

  const AnimeItemAudioBadge({
    super.key,
    required this.itemId,
    this.scale = 1.0,
    this.padding = EdgeInsets.zero,
    this.filled = true,
  });

  @override
  State<AnimeItemAudioBadge> createState() => _AnimeItemAudioBadgeState();
}

class _AnimeItemAudioBadgeState extends State<AnimeItemAudioBadge> {
  AnimeAudioKind? _audio;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(AnimeItemAudioBadge oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.itemId != widget.itemId) {
      _audio = null;
      _load();
    }
  }

  Future<void> _load() async {
    if (widget.itemId.isEmpty) return;
    if (!GetIt.instance.isRegistered<AnimeMarkerRepository>()) return;

    final repository = GetIt.instance<AnimeMarkerRepository>();

    if (repository.isItemResolved(widget.itemId)) {
      _audio = repository.peekItem(widget.itemId);
      return;
    }

    final resolved = await repository.getForItem(widget.itemId);
    if (!mounted || resolved == null) return;

    setState(() => _audio = resolved);
  }

  @override
  Widget build(BuildContext context) {
    final audio = _audio;
    if (audio == null) return const SizedBox.shrink();

    return Padding(
      padding: widget.padding,
      child: animeAudioPill(
        AppLocalizations.of(context),
        audio,
        widget.scale,
        filled: widget.filled,
        itemId: widget.itemId,
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  final String label;
  final Color color;
  final double scale;

  /// Whether the pill sits over artwork rather than on a plain background. While the
  /// admin has the pills follow the poster labels, both are drawn in the labels' look;
  /// with the original look, it picks between the solid and the outlined pill.
  final bool filled;

  /// The item the pill belongs to, whose poster labels it takes its look from.
  final String? itemId;

  const _Pill({
    required this.label,
    required this.color,
    required this.scale,
    this.filled = false,
    this.itemId,
  });

  String get _hex =>
      '#${(color.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0')}';

  @override
  Widget build(BuildContext context) {
    final getIt = GetIt.instance;
    final look = getIt.isRegistered<AnimeMarkerRepository>()
        ? getIt<AnimeMarkerRepository>().posterLook
        : AnimePosterLook.labels;

    if (look == AnimePosterLook.labels &&
        getIt.isRegistered<PosterBadgeRepository>()) {
      return _LabelLookPill(
        label: label,
        color: _hex,
        scale: scale,
        itemId: itemId,
      );
    }
    if (filled) {
      return look == AnimePosterLook.original
          ? _OriginalPosterPill(label: label, color: color, scale: scale)
          : PosterBadgePill(
              badge: PosterBadge(label: label, color: _hex),
              scale: scale,
            );
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6 * scale, vertical: 2 * scale),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.18),
        borderRadius: AppRadius.circular(4 * scale),
        border: Border.all(color: color.withValues(alpha: 0.7), width: 1),
      ),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          color: color,
          fontSize: 10 * scale,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

/// The anime pill over artwork in its own original look, for admins who keep it:
/// solid in its tone with white capitals and a soft shadow.
class _OriginalPosterPill extends StatelessWidget {
  final String label;
  final Color color;
  final double scale;

  const _OriginalPosterPill({
    required this.label,
    required this.color,
    required this.scale,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6 * scale, vertical: 2 * scale),
      decoration: BoxDecoration(
        color: color,
        borderRadius: AppRadius.circular(4 * scale),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withValues(alpha: 0.35),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          color: Colors.white,
          fontSize: 10 * scale,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

/// An anime pill over artwork, drawn as a poster label in the look of the labels
/// beside it. In order: the label on the same poster, the admin's default look when
/// the server sends it, the look most labels have had so far, and last the solid one.
class _LabelLookPill extends StatefulWidget {
  final String label;
  final String color;
  final double scale;
  final String? itemId;

  const _LabelLookPill({
    required this.label,
    required this.color,
    required this.scale,
    required this.itemId,
  });

  @override
  State<_LabelLookPill> createState() => _LabelLookPillState();
}

class _LabelLookPillState extends State<_LabelLookPill> {
  final _labels = GetIt.instance<PosterBadgeRepository>();
  PosterBadgeLook? _neighbor;

  @override
  void initState() {
    super.initState();
    _labels.rulesChanged.addListener(_load);
    _load();
  }

  @override
  void didUpdateWidget(_LabelLookPill oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Cards are recycled while scrolling, so a new item drops the old look.
    if (oldWidget.itemId != widget.itemId) {
      _neighbor = null;
      _load();
    }
  }

  @override
  void dispose() {
    _labels.rulesChanged.removeListener(_load);
    super.dispose();
  }

  Future<void> _load() async {
    final itemId = widget.itemId;
    if (itemId == null || itemId.isEmpty) return;

    final known = _labels.neighborLook(itemId);
    if (known != null || _labels.peek(itemId) != null) {
      if (mounted && known != _neighbor) setState(() => _neighbor = known);
      return;
    }
    // Shares the request the poster's own labels make, so it costs nothing extra.
    await _labels.getForItem(itemId);
    if (!mounted || itemId != widget.itemId) return;
    final look = _labels.neighborLook(itemId);
    if (look != _neighbor) setState(() => _neighbor = look);
  }

  @override
  Widget build(BuildContext context) {
    if (_labels.defaultLook.value == null) unawaited(_labels.checkAvailable());
    return ListenableBuilder(
      listenable: Listenable.merge([_labels.defaultLook, _labels.commonLook]),
      builder: (context, _) {
        final look =
            _neighbor ??
            _labels.defaultLook.value ??
            _labels.commonLook.value ??
            const PosterBadgeLook();
        return PosterBadgePill(
          badge: look.badge(widget.label, widget.color),
          scale: widget.scale,
        );
      },
    );
  }
}
