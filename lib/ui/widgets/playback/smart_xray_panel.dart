import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../l10n/app_localizations.dart';
import '../../../playback/smart_xray_controller.dart';
import '../../../playback/smart_xray_display.dart';
import '../../../util/focus/key_event_utils.dart';
import '../../../util/playback_time_label.dart';

/// The Smart X-Ray side panel. It only paints what the plugin returned; the
/// server owns every analysis and image-source decision.
class SmartXRayPanel extends StatefulWidget {
  const SmartXRayPanel({super.key, required this.controller});

  final SmartXRayController controller;

  @override
  State<SmartXRayPanel> createState() => _SmartXRayPanelState();
}

class _SmartXRayPanelState extends State<SmartXRayPanel> {
  final _scrollController = ScrollController();
  final _focusNode = FocusNode(debugLabel: 'smart-xray-panel');

  @override
  void initState() {
    super.initState();
    // The overlay sits inside the player's focus scope. Taking focus makes the
    // D-pad scroll the list, while unhandled keys (Space, left/right, Back)
    // still bubble to the player's existing key handler.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final l10n = AppLocalizations.of(context);
        return Focus(
          focusNode: _focusNode,
          onKeyEvent: arrowScrollHandler(_scrollController),
          child: LayoutBuilder(
            builder: (context, constraints) {
              // In the player's overlay the height is bounded by the screen
              // and the space above the OSD. The fallback keeps a standalone
              // panel usable in tests.
              final height = constraints.hasBoundedHeight
                  ? constraints.maxHeight
                  : 520.0;
              final result = widget.controller.result;
              return SizedBox(
                height: height,
                child: result == null
                    ? _buildNoResult(context, l10n)
                    : _buildResult(context, l10n, result),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildNoResult(BuildContext context, AppLocalizations l10n) {
    final controller = widget.controller;
    final error = controller.error;
    final loading = error == null;
    final message = _errorMessage(l10n, error);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.spaceXl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (loading)
              const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white70,
                ),
              )
            else
              Icon(
                error.isUnavailable
                    ? Icons.person_search_outlined
                    : Icons.error_outline_rounded,
                size: 32,
                color: Colors.white54,
              ),
            const SizedBox(height: AppSpacing.spaceMd),
            Text(
              loading ? l10n.smartXRayLoading : message!,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.78),
                fontSize: AppTypography.fontSizeSm,
                height: 1.35,
              ),
            ),
            if (!loading) ...[
              const SizedBox(height: AppSpacing.spaceLg),
              OutlinedButton.icon(
                onPressed: () => unawaited(controller.retry()),
                icon: const Icon(Icons.refresh_rounded, size: 18),
                label: Text(l10n.tryAgain),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: ThemeRegistry.active.borders.chipBorder,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildResult(
    BuildContext context,
    AppLocalizations l10n,
    SmartXRayResult result,
  ) {
    final controller = widget.controller;
    final error = controller.error;
    final relations = SmartXRaySceneRelations.fromEntries(result.entries);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (controller.isLoading)
          const LinearProgressIndicator(
            minHeight: 2,
            backgroundColor: Colors.transparent,
            color: Colors.white54,
          ),
        _buildHeader(l10n, result),
        if (error != null && !error.isUnavailable) _buildRefreshNote(l10n),
        Expanded(
          child: result.entries.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.spaceXl),
                    child: Text(
                      l10n.smartXRayNoCast,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.62),
                        fontSize: AppTypography.fontSizeSm,
                      ),
                    ),
                  ),
                )
              : _buildList(l10n, result, relations),
        ),
        if (result.tmdb) _buildTmdbNote(l10n),
      ],
    );
  }

  Widget _buildHeader(AppLocalizations l10n, SmartXRayResult result) {
    final title = result.inScene
        ? l10n.smartXRayInScene
        : l10n.smartXRayGeneralCast;
    final meta = <String>[];
    if (result.inScene && result.hasSceneInterval) {
      meta.add(
        '${formatPlaybackDuration(Duration(milliseconds: result.startMs!))}'
        ' – '
        '${formatPlaybackDuration(Duration(milliseconds: result.endMs!))}',
      );
    } else {
      meta.add(l10n.smartXRayNoScene);
    }
    final language = smartXRayLanguageCode(result.language);
    if (language.isNotEmpty) {
      meta.add(l10n.smartXRayAudio(language.toUpperCase()));
    }
    final edition = result.edition?.trim() ?? '';
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.spaceXl,
        AppSpacing.spaceMd,
        AppSpacing.spaceXl,
        AppSpacing.spaceSm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: AppTypography.fontSizeMd,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (result.estimated)
                _SmartXRayBadge(
                  label: l10n.smartXRayEstimatedScene,
                  color: Colors.amberAccent,
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.spaceXs),
          Text(
            meta.join(' · '),
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.62),
              fontSize: AppTypography.fontSizeXs,
              height: 1.3,
            ),
          ),
          if (edition.isNotEmpty) ...[
            const SizedBox(height: 2),
            Text(
              l10n.smartXRayEdition(edition),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.42),
                fontSize: AppTypography.fontSizeXs,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildRefreshNote(AppLocalizations l10n) {
    return Container(
      margin: const EdgeInsets.fromLTRB(
        AppSpacing.spaceLg,
        0,
        AppSpacing.spaceLg,
        AppSpacing.spaceSm,
      ),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.spaceMd,
        AppSpacing.spaceXs,
        AppSpacing.spaceXs,
        AppSpacing.spaceXs,
      ),
      decoration: BoxDecoration(
        color: Colors.amberAccent.withValues(alpha: 0.1),
        borderRadius: AppRadius.circular(10),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.sync_problem_rounded,
            size: 16,
            color: Colors.amberAccent,
          ),
          const SizedBox(width: AppSpacing.spaceSm),
          Expanded(
            child: Text(
              l10n.smartXRayRefreshFailed,
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.76),
                fontSize: AppTypography.fontSizeXs,
                height: 1.25,
              ),
            ),
          ),
          TextButton(
            onPressed: () => unawaited(widget.controller.retry()),
            style: TextButton.styleFrom(
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              minimumSize: const Size(0, 32),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              visualDensity: VisualDensity.compact,
            ),
            child: Text(
              l10n.tryAgain,
              style: const TextStyle(fontSize: AppTypography.fontSizeXs),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildList(
    AppLocalizations l10n,
    SmartXRayResult result,
    SmartXRaySceneRelations relations,
  ) {
    // The rows take no focus themselves; the panel's focus node scrolls the
    // list with a D-pad. Back bubbles to the player and closes this overlay.
    return ScrollConfiguration(
      behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false),
      child: RawScrollbar(
        controller: _scrollController,
        thumbVisibility: true,
        thickness: 3,
        radius: const Radius.circular(2),
        thumbColor: Colors.white30,
        crossAxisMargin: 5,
        minThumbLength: 24,
        padding: EdgeInsets.zero,
        child: ListView.separated(
          controller: _scrollController,
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.spaceLg,
            AppSpacing.spaceXs,
            AppSpacing.spaceLg,
            AppSpacing.spaceLg,
          ),
          itemCount: result.entries.length,
          separatorBuilder: (_, _) =>
              const SizedBox(height: AppSpacing.spaceSm),
          itemBuilder: (context, index) => _SmartXRayEntryCard(
            entry: result.entries[index],
            result: result,
            relations: relations,
            controller: widget.controller,
            l10n: l10n,
          ),
        ),
      ),
    );
  }

  Widget _buildTmdbNote(AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.spaceXl,
        AppSpacing.spaceSm,
        AppSpacing.spaceXl,
        AppSpacing.spaceLg,
      ),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Tooltip(
            message: 'TMDB',
            child: InkWell(
              onTap: () => unawaited(
                launchUrl(
                  Uri.parse('https://www.themoviedb.org/'),
                  mode: LaunchMode.externalApplication,
                ),
              ),
              borderRadius: BorderRadius.circular(6),
              child: Semantics(
                button: true,
                label: 'TMDB',
                child: Image.asset(
                  'assets/icons/ratings/tmdb.png',
                  width: 28,
                  height: 28,
                ),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.spaceMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.smartXRayTmdbRequired,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.56),
                    fontSize: 10.5,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.smartXRayTmdbHint,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.4),
                    fontSize: 10.5,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static String? _errorMessage(
    AppLocalizations l10n,
    SmartXRayException? error,
  ) {
    if (error == null) return null;
    if (error.isUnavailable) return l10n.smartXRayUnavailable;
    return switch (error.kind) {
      SmartXRayErrorKind.network ||
      SmartXRayErrorKind.timeout ||
      SmartXRayErrorKind.server ||
      SmartXRayErrorKind.cancelled => l10n.smartXRayConnectionError,
      _ => l10n.smartXRayRequestError,
    };
  }
}

class _SmartXRayEntryCard extends StatelessWidget {
  const _SmartXRayEntryCard({
    required this.entry,
    required this.result,
    required this.relations,
    required this.controller,
    required this.l10n,
  });

  final SmartXRayEntry entry;
  final SmartXRayResult result;
  final SmartXRaySceneRelations relations;
  final SmartXRayController controller;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final actorName = entry.name.trim().isEmpty ? '—' : entry.name.trim();
    final role = entry.displayRole.trim();
    final characterName = entry.characterName.trim();
    final aliases = entry.characterAliases;
    final originals = smartXRayOriginalVoices(entry);
    final dubs = smartXRayDubVoices(entry, result.language);
    final actorPortrait = entry.imageId != null && entry.imageId!.isNotEmpty;
    final characterPortrait = entry.hasCharacterPortrait;
    final initials = _initials(actorName);

    final Future<Uint8List?>? mainPortrait = characterPortrait
        ? controller.loadCharacterPortrait(entry)
        : actorPortrait
        ? controller.loadActorPortrait(entry)
        : null;
    final Future<Uint8List?>? smallActorPortrait =
        characterPortrait && actorPortrait
        ? controller.loadActorPortrait(entry)
        : null;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.spaceMd),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.055),
        borderRadius: AppRadius.circular(14),
        border: Border.fromBorderSide(ThemeRegistry.active.borders.chipBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPortraits(
            initials: initials,
            mainPortrait: mainPortrait,
            smallActorPortrait: smallActorPortrait,
            mainIsCharacter: characterPortrait,
          ),
          const SizedBox(width: AppSpacing.spaceMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  actorName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: AppTypography.fontSizeMd,
                    fontWeight: FontWeight.w600,
                    height: 1.2,
                  ),
                ),
                if (role.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    role,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.78),
                      fontSize: AppTypography.fontSizeSm,
                      height: 1.3,
                    ),
                  ),
                ],
                if (characterName.isNotEmpty && characterName != role) ...[
                  const SizedBox(height: 2),
                  Text(
                    l10n.smartXRayCharacter(characterName),
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.54),
                      fontSize: AppTypography.fontSizeXs,
                      height: 1.3,
                    ),
                  ),
                ],
                if (aliases.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    l10n.smartXRayAliases(aliases.join(', ')),
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.54),
                      fontSize: AppTypography.fontSizeXs,
                      height: 1.3,
                    ),
                  ),
                ],
                _buildBadges(),
                if (originals.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.spaceSm),
                  _buildVoiceGroup(l10n.smartXRayOriginalVoice, originals),
                ],
                if (dubs.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.spaceXs),
                  _buildVoiceGroup(l10n.smartXRayDubVoice, dubs),
                ],
                if (entry.source.trim().isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.spaceSm),
                  _buildSource(),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPortraits({
    required String initials,
    required Future<Uint8List?>? mainPortrait,
    required Future<Uint8List?>? smallActorPortrait,
    required bool mainIsCharacter,
  }) {
    return SizedBox(
      width: 84,
      height: 112,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          _SmartXRayPortrait(
            future: mainPortrait,
            initials: initials,
            width: 80,
            height: 108,
            semanticLabel: mainIsCharacter
                ? l10n.smartXRayCharacterPortrait
                : l10n.smartXRayActorPortrait,
          ),
          if (smallActorPortrait != null)
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: AppColorScheme.surface,
                  shape: BoxShape.circle,
                ),
                child: _SmartXRayPortrait(
                  future: smallActorPortrait,
                  initials: initials,
                  width: 32,
                  height: 32,
                  circular: true,
                  semanticLabel: l10n.smartXRayActorPortrait,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBadges() {
    final badges = <Widget>[
      if (entry.masked) _SmartXRayBadge(label: l10n.smartXRayMasked),
      if (entry.twinGroup != null) _SmartXRayBadge(label: l10n.smartXRayTwin),
      if (relations.hasMultipleRoles(entry))
        _SmartXRayBadge(label: l10n.smartXRayMultipleRoles),
      if (relations.hasMultipleActors(entry))
        _SmartXRayBadge(label: l10n.smartXRayMultipleActors),
      if (entry.assignmentIsEstimated)
        _SmartXRayBadge(
          label: l10n.smartXRayAssignmentEstimated,
          color: Colors.amberAccent,
        )
      else if (entry.assignmentCertainty ==
          SmartXRayAssignmentCertainty.confirmed)
        _SmartXRayBadge(
          label: l10n.smartXRayAssignmentConfirmed,
          color: AppColorScheme.accent,
        ),
    ];
    if (badges.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.spaceSm),
      child: Wrap(spacing: 6, runSpacing: 6, children: badges),
    );
  }

  Widget _buildVoiceGroup(String label, List<SmartXRayVoice> voices) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final voice in voices)
          Padding(
            padding: const EdgeInsets.only(bottom: 2),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(minWidth: 104),
                  child: Text(
                    label,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.52),
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      height: 1.55,
                    ),
                  ),
                ),
                Expanded(
                  child: Text.rich(
                    TextSpan(
                      children: [
                        if (smartXRayLanguageCode(voice.language).isNotEmpty)
                          TextSpan(
                            text:
                                '${smartXRayLanguageCode(voice.language).toUpperCase()}  ',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.42),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        TextSpan(text: voice.name),
                      ],
                    ),
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.86),
                      fontSize: AppTypography.fontSizeXs,
                      height: 1.45,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildSource() {
    final source = entry.source.trim();
    final confidence = entry.confidence;
    var text = '${l10n.smartXRaySource}: $source';
    if (confidence != null && confidence.isFinite) {
      if (source.startsWith('Lokaler Gesichtsabgleich')) {
        text += ' · ${l10n.smartXRaySimilarity(confidence.toStringAsFixed(2))}';
      } else {
        final percent = (confidence.clamp(0.0, 1.0) * 100).round();
        text += ' · ${l10n.smartXRayMatch('$percent%')}';
      }
    }
    return Text(
      text,
      style: TextStyle(
        color: Colors.white.withValues(alpha: 0.4),
        fontSize: 11,
        height: 1.3,
      ),
    );
  }

  static String _initials(String name) {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '?';
    return parts
        .take(2)
        .map((part) => part.characters.first.toUpperCase())
        .join();
  }
}

class _SmartXRayPortrait extends StatelessWidget {
  const _SmartXRayPortrait({
    required this.future,
    required this.initials,
    required this.width,
    required this.height,
    required this.semanticLabel,
    this.circular = false,
  });

  final Future<Uint8List?>? future;
  final String initials;
  final double width;
  final double height;
  final String semanticLabel;
  final bool circular;

  @override
  Widget build(BuildContext context) {
    final radius = circular ? height / 2 : 12.0;
    final placeholder = _placeholder();
    final content = future == null
        ? placeholder
        : FutureBuilder<Uint8List?>(
            future: future,
            builder: (context, snapshot) {
              final bytes = snapshot.data;
              if (snapshot.connectionState != ConnectionState.done ||
                  bytes == null ||
                  bytes.isEmpty) {
                return placeholder;
              }
              return Image.memory(
                bytes,
                width: width,
                height: height,
                fit: BoxFit.cover,
                gaplessPlayback: true,
                filterQuality: FilterQuality.medium,
                errorBuilder: (_, _, _) => placeholder,
              );
            },
          );
    return Semantics(
      label: semanticLabel,
      image: true,
      child: Tooltip(
        message: semanticLabel,
        waitDuration: const Duration(milliseconds: 500),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(radius),
          child: SizedBox(width: width, height: height, child: content),
        ),
      ),
    );
  }

  Widget _placeholder() {
    return ColoredBox(
      color: Colors.white.withValues(alpha: 0.1),
      child: Center(
        child: Text(
          initials,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.72),
            fontSize: width >= 60
                ? AppTypography.fontSizeXl
                : AppTypography.fontSizeXs,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _SmartXRayBadge extends StatelessWidget {
  const _SmartXRayBadge({required this.label, this.color});

  final String label;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final tint = color ?? Colors.white;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: tint.withValues(alpha: color == null ? 0.1 : 0.14),
        borderRadius: AppRadius.circular(6),
        border: Border.all(
          color: tint.withValues(alpha: color == null ? 0.16 : 0.3),
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color ?? Colors.white.withValues(alpha: 0.74),
          fontSize: 11,
          fontWeight: FontWeight.w600,
          height: 1.15,
        ),
      ),
    );
  }
}
