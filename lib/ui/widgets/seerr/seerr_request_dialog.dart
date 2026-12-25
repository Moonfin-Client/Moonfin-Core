import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../data/services/seerr/seerr_api_models.dart';
import '../../../data/viewmodels/seerr_media_detail_view_model.dart';
import '../../../l10n/app_localizations.dart';
import '../../../util/focus/input_mode_tracker.dart';
import '../bounded_network_image.dart';
import '../focus/focusable_wrapper.dart';
import '../status_pill.dart';
import 'seerr_advanced_request_options.dart';
import 'seerr_quota_row.dart';
import 'seerr_request_action.dart';
import 'seerr_status_dot.dart';
import 'seerr_status_pill.dart';
import 'seerr_tv_controls.dart';
import '../track_selector_dialog.dart';

/// Whether the sheet can offer a choice of track. Nothing to switch between
/// unless the viewer is allowed to ask for both, and offering one they cant
/// request would only fail on submit.
bool _hasQualityToggle(SeerrMediaDetailViewModel vm, bool qualityToggle) =>
    qualityToggle && vm.canRequest && vm.canRequest4k;

/// Opens the request sheet for one quality track, titled for what is being
/// asked for.
///
/// With [qualityToggle] the sheet carries a quality switch, and [is4k] is only
/// where it starts. A title already in the library gets a button per track
/// instead, so it has no use for the switch.
void showSeerrRequestDialog({
  required BuildContext context,
  required SeerrMediaDetailViewModel vm,
  required bool is4k,
  bool qualityToggle = false,
  int? season,
  bool isContinuing = false,
}) {
  final s = vm.state;
  final l10n = AppLocalizations.of(context);
  final type = s.isTv ? l10n.series : l10n.movie;
  showStyledPlayerDialog<void>(
    context,
    // With a switch on the sheet the title stays neutral, since either track
    // can end up being the one asked for. Without one it has to say which.
    title: is4k && !_hasQualityToggle(vm, qualityToggle)
        ? l10n.requestSeriesOrMovie4k(type)
        : l10n.requestSeriesOrMovie(type),
    subtitle: s.displayTitle,
    maxWidth: s.isTv ? 620 : 440,
    opaque: true,
    builder: (_) => SeerrRequestDialog(
      vm: vm,
      isTv: s.isTv,
      is4k: is4k,
      qualityToggle: qualityToggle,
      seasons: s.tv?.seasons ?? const [],
      numberOfSeasons: s.numberOfSeasons ?? 0,
      season: season,
      isContinuing: isContinuing,
    ),
  );
}

/// Opens the request sheet on one season of a show that's only in Seerr, with
/// the quality switch on it. Season 0 opens it on the whole show.
void showSeerrSeasonRequestDialog(
  BuildContext context,
  SeerrMediaDetailViewModel vm,
  int season,
) => showSeerrRequestDialog(
  context: context,
  vm: vm,
  is4k: false,
  qualityToggle: true,
  season: season > 0 ? season : null,
);

/// Picks what to request before submitting it: which seasons for a series, and
/// the server and profile overrides for the viewers allowed to set them.
class SeerrRequestDialog extends StatefulWidget {
  final SeerrMediaDetailViewModel vm;
  final bool isTv;
  final bool is4k;
  final bool qualityToggle;
  final List<SeerrSeason> seasons;
  final int numberOfSeasons;
  final bool isContinuing;

  /// Opens with just this season ticked, for a viewer who asked for one rather
  /// than for the whole run.
  final int? season;

  const SeerrRequestDialog({
    super.key,
    required this.vm,
    required this.isTv,
    required this.is4k,
    this.qualityToggle = false,
    required this.seasons,
    required this.numberOfSeasons,
    this.season,
    this.isContinuing = false,
  });

  @override
  State<SeerrRequestDialog> createState() => _SeerrRequestDialogState();
}

class _SeerrRequestDialogState extends State<SeerrRequestDialog> {
  /// The viewer asked for the whole run. Kept apart from the picks, so it holds
  /// when the switch lands on a track with other seasons left, and the request
  /// can say "all" for Seerr to work out. A sheet opened on one season never
  /// starts there, even when that's the only season left.
  late bool _allSeasons = widget.season == null;
  late bool _is4k = widget.is4k;
  bool _submitting = false;

  /// The seasons picked, whichever track they are open on. A pick the current
  /// track has no use for is kept for the other one.
  late final Set<int> _selectedSeasons = widget.season == null
      ? _seasonNumbers.toSet()
      : {widget.season!};
  late final SeerrAdvancedRequestController _advanced;

  /// Whether the sheet is on its first step, picking which of Sonarr's series
  /// this is. Only a series TMDB has no TVDB id for starts there.
  late bool _matching = widget.isTv && widget.vm.needsSeriesMatch;

  /// Sonarr's matches for the series, null while they load. Empty means none
  /// of Sonarr's results had a TVDB id, which leaves nothing to request.
  List<SeerrSonarrSeries>? _matches;
  int? _tvdbId;

  /// Sonarr is there but the lookup failed, so the step offers a retry rather
  /// than a request Seerr would drop. Seerr also fails the lookup when Sonarr
  /// finds no series at all, so this is the usual no-match case too.
  bool _lookupFailed = false;

  /// The card a remote lands on in the match step: the first match, or the
  /// one already picked when coming back from the request.
  final FocusNode _matchFocus = FocusNode(debugLabel: 'seerrSeriesMatch');
  final FocusNode _nextFocus = FocusNode(debugLabel: 'seerrSeriesMatchNext');

  /// The track being asked for, so flipping the switch redraws the sheet
  /// against the one the request will actually go out on.
  SeerrQualityStatus get _quality => widget.vm.state.quality(is4k: _is4k);

  @override
  void initState() {
    super.initState();
    _advanced = SeerrAdvancedRequestController(
      isTv: widget.isTv,
      isAnime: widget.vm.state.isAnime,
      is4k: _is4k,
    );
    _applySavedPreferences(resetSelection: false);
    if (widget.vm.canRequestAdvanced) {
      _advanced.load();
    }
    widget.vm.loadQuota();
    widget.vm.addListener(_onVmChanged);
    if (_matching) _loadMatches();
  }

  /// When there is no Sonarr to ask, the sheet goes on to the request as it
  /// would without the step. That covers Silo and a Seerr with no Sonarr. A
  /// lookup that found nothing or failed stays on the step, since Seerr would
  /// drop the request the moment it tried to send it to Sonarr.
  Future<void> _loadMatches() async {
    if (_lookupFailed) setState(() => _lookupFailed = false);
    final List<SeerrSonarrSeries>? matches;
    try {
      matches = await widget.vm.lookupSeriesMatches();
    } catch (_) {
      if (!mounted) return;
      setState(() => _lookupFailed = true);
      _focusMatch();
      return;
    }
    if (!mounted) return;
    setState(() {
      if (matches == null) {
        _matching = false;
      } else {
        // Seerr's own modal shows the first six, which is where the right one
        // lands.
        _matches = matches.take(6).toList();
      }
    });
    _focusMatch();
  }

  /// Cancel is the only control while the matches load, so the dialog has
  /// already put a remote's focus there and autofocus on a card would come too
  /// late. The card is focused by hand instead. A touch leaves focus alone, so
  /// no card looks picked before anything was.
  void _focusMatch() {
    if (!_matching || InputModeTracker.of(context) != InputMode.keyboard) {
      return;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_matching) return;
      // With no match the only control left is Close, and after a failed
      // lookup it is Retry. Either holds the node Next would.
      final noMatch = _lookupFailed || (_matches?.isEmpty ?? false);
      (noMatch ? _nextFocus : _matchFocus).requestFocus();
    });
  }

  /// Picks a match. A remote then moves on to Next, which otherwise sits a
  /// press below every card left in the list.
  void _pickMatch(int tvdbId) {
    setState(() => _tvdbId = tvdbId);
    if (InputModeTracker.of(context) != InputMode.keyboard) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _matching) _nextFocus.requestFocus();
    });
  }

  void _backToMatches() {
    setState(() => _matching = true);
    _focusMatch();
  }

  @override
  void dispose() {
    widget.vm.removeListener(_onVmChanged);
    _advanced.dispose();
    _matchFocus.dispose();
    _nextFocus.dispose();
    super.dispose();
  }

  void _onVmChanged() {
    if (mounted) setState(() {});
  }

  /// The advanced options only fill a blank selection, so flipping the switch
  /// has to clear the old track's server, profile and folder first. Without
  /// that a 4K request would go out addressed to the HD server. Opening the
  /// sheet keeps whatever is already there, since nothing has been picked yet.
  void _applySavedPreferences({bool resetSelection = true}) {
    final vm = widget.vm;
    final is4k = _is4k;
    _advanced.applySavedPreferences(
      serverId: is4k ? vm.saved4kServerId : vm.savedServerId,
      profileId: is4k ? vm.saved4kProfileId : vm.savedProfileId,
      rootFolderId: is4k ? vm.saved4kRootFolderId : vm.savedRootFolderId,
      resetSelection: resetSelection,
      is4k: is4k,
    );
  }

  SeerrQuotaDetail? get _quotaDetail {
    final quota = widget.vm.state.quota;
    if (quota == null) return null;
    return widget.isTv ? quota.tv : quota.movie;
  }

  late final List<int> _seasonNumbers = seerrSeasonNumbersOf(
    widget.seasons,
    widget.numberOfSeasons,
    skipEmpty: true,
    opened: widget.season,
  );

  /// The seasons this track can still ask for.
  Set<int> get _openSeasons =>
      _seasonNumbers.toSet().difference(_quality.unavailableOrRequestedSeasons);

  /// The seasons shown ticked.
  Set<int> get _tickedSeasons => _selectedSeasons.intersection(_openSeasons);

  bool _isWholeRun(Set<int> seasons) {
    final open = _openSeasons;
    return open.isNotEmpty && seasons.containsAll(open);
  }

  /// Only ever changes the one season. It asks for the whole run again once
  /// every season is picked, not just those open on this track, since the other
  /// track may have one that was left out.
  void _toggleSeason(int season, bool ticked) => setState(() {
    if (ticked) {
      _selectedSeasons.add(season);
    } else {
      _selectedSeasons.remove(season);
    }
    _allSeasons = _selectedSeasons.containsAll(_seasonNumbers);
  });

  /// Turning it off only clears what this track can ask for, so a season
  /// picked for the other track stays picked there.
  void _toggleAllSeasons(bool ticked) => setState(() {
    _allSeasons = ticked;
    if (ticked) {
      _selectedSeasons.addAll(_seasonNumbers);
    } else {
      _selectedSeasons.removeAll(_openSeasons);
    }
  });

  /// Whether the whole run can be asked for. With no season left, only a
  /// continuing series can, ahead of its next season. A server that sends no
  /// seasons leaves it to Seerr.
  bool get _canAskAll =>
      _openSeasons.isNotEmpty || widget.isContinuing || _seasonNumbers.isEmpty;

  /// Whether the sheet has anything to ask for.
  bool get _hasSelection =>
      !widget.isTv ||
      _tickedSeasons.isNotEmpty ||
      (_allSeasons && _canAskAll);

  int get _seasonsNeeded {
    if (!widget.isTv) return 0;
    final ticked = _tickedSeasons.length;
    return _allSeasons && ticked == 0 ? 1 : ticked;
  }

  /// Whether the season the sheet opened on is ticked and has no episodes yet.
  /// Asking for all of them would drop it, so it has to be named.
  bool get _openedOnEmptySeason =>
      _tickedSeasons.contains(widget.season) &&
      widget.seasons.any(
        (s) => s.seasonNumber == widget.season && s.episodeCount == 0,
      );

  bool get _quotaBlocked {
    final detail = _quotaDetail;
    if (detail == null || detail.isUnlimited) return false;
    if (detail.restricted) return true;
    final remaining = detail.remaining;
    if (remaining == null) return false;
    // TV quota counts seasons, movie quota counts one movie per request.
    final needed = widget.isTv ? _seasonsNeeded : 1;
    return needed > remaining;
  }

  void _submit() {
    if (_submitting || _quotaBlocked || !_hasSelection) {
      return;
    }

    List<int>? seasons;
    final allSeasons = _allSeasons && !_openedOnEmptySeason;
    if (widget.isTv && !allSeasons) {
      seasons = _tickedSeasons.toList()..sort();
    }

    _submitting = true;

    widget.vm.submitRequest(
      is4k: _is4k,
      seasons: seasons,
      allSeasons: widget.isTv && allSeasons,
      profileId: _advanced.effectiveProfileId,
      rootFolder: _advanced.effectiveRootFolderPath,
      serverId: _advanced.effectiveServerId,
      tvdbId: _tvdbId,
    );

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (_matching) return _buildMatchStep(l10n);
    final quotaRow = _buildQuotaRow(l10n);

    final showToggle = _hasQualityToggle(widget.vm, widget.qualityToggle);
    final children = <Widget>[?_buildChosenMatch()];
    if (widget.isTv && widget.isContinuing && _quality.isFullyAvailable) {
      final green = seerrStatusColor(SeerrMediaStatus.available);
      children.add(
        Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: green.withValues(alpha: 0.15),
            borderRadius: AppRadius.circular(8),
            border: Border.all(color: green.withValues(alpha: 0.4)),
          ),
          child: Row(
            children: [
              Icon(Icons.autorenew, color: green, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  l10n.seerrSeriesContinuing,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }
    if (showToggle) {
      children.add(
        SeerrToggleRow(
          title: l10n.uhd4k,
          value: _is4k,
          autofocus: true,
          onChanged: (v) => setState(() {
            _is4k = v;
            _applySavedPreferences();
          }),
        ),
      );
    }
    if (widget.isTv) {
      children.add(const SizedBox(height: 4));
      children.add(_buildSeasonTable(l10n, autofocus: !showToggle));
    }
    if (widget.vm.canRequestAdvanced) {
      children.add(const SizedBox(height: 8));
      children.add(SeerrAdvancedRequestOptions(controller: _advanced));
    }

    // The buttons are pinned, so a long run never pushes them out of reach, and
    // so is the quota, which can be why they are off. One scroll view holds all
    // the rest: the remote favours what shares a scroll view with the focus, so
    // a list scrolling on its own would be skipped.
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Flexible(
          child: SingleChildScrollView(
            // Apart from the match step's, or it would open scrolled as far.
            key: const ValueKey('seerrRequestForm'),
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: children,
            ),
          ),
        ),
        if (quotaRow != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 4, 24, 4),
            child: quotaRow,
          ),
        Padding(
          // The quota can come in late above it, and a remote's focus on a
          // button has to survive that.
          key: const ValueKey('seerrRequestActions'),
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 4),
          child: _buildActions(
            // After a match was picked this steps back to the picker, the way
            // Seerr's own modal does.
            SeerrDialogButton(
              label: _tvdbId != null ? l10n.back : l10n.cancel,
              outlined: true,
              onPressed: _submitting
                  ? null
                  : _tvdbId != null
                  ? _backToMatches
                  : () => Navigator.of(context).pop(),
            ),
            SeerrDialogButton(
              label: l10n.submitRequest,
              primary: true,
              primaryColor: const Color(0xFF6366F1),
              busy: _submitting,
              onPressed: _quotaBlocked || _submitting || !_hasSelection
                  ? null
                  : _submit,
            ),
          ),
        ),
      ],
    );
  }

  /// The match step: Sonarr's series above, with Cancel and Next pinned below
  /// them so Next stays in reach however long the list runs.
  Widget _buildMatchStep(AppLocalizations l10n) {
    final matches = _matches;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Flexible(
          child: SingleChildScrollView(
            key: const ValueKey('seerrSeriesMatch'),
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_lookupFailed)
                  Text(
                    l10n.seerrSeriesMatchFailed,
                    style: const TextStyle(color: Colors.white70, fontSize: 14),
                  )
                else if (matches == null)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (matches.isEmpty)
                  Text(
                    l10n.seerrSeriesNoMatch,
                    style: const TextStyle(color: Colors.white70, fontSize: 14),
                  )
                else ...[
                  Text(
                    l10n.seerrSeriesMatchDescription,
                    style: const TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  const SizedBox(height: 12),
                  for (final (i, match) in matches.indexed)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: _SeerrSeriesMatchCard(
                        match: match,
                        selected: match.tvdbId == _tvdbId,
                        focusNode:
                            (_tvdbId == null ? i == 0 : match.tvdbId == _tvdbId)
                            ? _matchFocus
                            : null,
                        onSelect: () => _pickMatch(match.tvdbId),
                      ),
                    ),
                ],
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 4),
          child: _lookupFailed
              ? _buildActions(
                  SeerrDialogButton(
                    label: l10n.close,
                    outlined: true,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  SeerrDialogButton(
                    label: l10n.retry,
                    focusNode: _nextFocus,
                    primary: true,
                    primaryColor: const Color(0xFF6366F1),
                    onPressed: _loadMatches,
                  ),
                )
              : matches != null && matches.isEmpty
              ? SeerrDialogButton(
                  label: l10n.close,
                  focusNode: _nextFocus,
                  onPressed: () => Navigator.of(context).pop(),
                )
              : _buildActions(
                  SeerrDialogButton(
                    label: l10n.cancel,
                    outlined: true,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  SeerrDialogButton(
                    label: l10n.next,
                    focusNode: _nextFocus,
                    primary: true,
                    primaryColor: const Color(0xFF6366F1),
                    onPressed: _tvdbId == null
                        ? null
                        : () => setState(() => _matching = false),
                  ),
                ),
        ),
      ],
    );
  }

  /// The series picked in the match step, so the request says which one it is
  /// for. Selecting it goes back to the picker.
  Widget? _buildChosenMatch() {
    final tvdbId = _tvdbId;
    if (tvdbId == null) return null;
    final match = _matches?.where((m) => m.tvdbId == tvdbId).firstOrNull;
    if (match == null) return null;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: _SeerrSeriesMatchCard(
        match: match,
        selected: true,
        onSelect: _submitting ? null : _backToMatches,
      ),
    );
  }

  Widget? _buildQuotaRow(AppLocalizations l10n) {
    final detail = _quotaDetail;
    if (detail == null || detail.isUnlimited) return null;
    final limit = detail.limit ?? 0;
    final remaining = detail.remaining ?? 0;
    final blocked = _quotaBlocked;
    final label = blocked
        ? l10n.requestErrorQuota
        : widget.isTv
        ? l10n.seasonQuotaRemaining(remaining, limit)
        : l10n.movieQuotaRemaining(remaining, limit);
    return SeerrQuotaRow(label: label, blocked: blocked);
  }

  bool get _wide => MediaQuery.sizeOf(context).width >= 600;

  /// The sheet's two buttons: at the end of a wide sheet, sharing a narrow one.
  Widget _buildActions(Widget back, Widget forward) => Row(
    mainAxisAlignment: MainAxisAlignment.end,
    children: _wide
        ? [
            SizedBox(width: 140, child: back),
            const SizedBox(width: 12),
            SizedBox(width: 220, child: forward),
          ]
        : [
            Expanded(flex: 2, child: back),
            const SizedBox(width: 12),
            Expanded(flex: 3, child: forward),
          ],
  );

  /// The seasons as Seerr's own modal lists them, a switch in front of each
  /// and one above for the whole run.
  Widget _buildSeasonTable(AppLocalizations l10n, {required bool autofocus}) {
    final open = _openSeasons;
    final ticked = _tickedSeasons;
    final statuses = _quality.seasonStatus;
    final episodes = {
      for (final s in widget.seasons) s.seasonNumber: s.episodeCount,
    };
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.03),
        borderRadius: AppRadius.circular(12),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ColoredBox(
            color: Colors.white.withValues(alpha: 0.06),
            child: _SeasonRow(
              label: l10n.allSeasons,
              episodes: _wide ? l10n.episodes : null,
              trailing: _wide ? Text(l10n.status, style: _headerStyle) : null,
              style: _headerStyle,
              // Also on when the picks happen to be every season left.
              selected: (_allSeasons && _canAskAll) || _isWholeRun(ticked),
              // A pointer has no use for it, and the outline would stay on.
              autofocus:
                  autofocus &&
                  InputModeTracker.of(context) == InputMode.keyboard,
              onChanged: _canAskAll ? _toggleAllSeasons : null,
            ),
          ),
          for (final season in _seasonNumbers) ...[
            const Divider(color: Colors.white12, height: 1),
            _SeasonRow(
              label: l10n.seasonNumber(season),
              episodes: switch (episodes[season]) {
                null => null,
                final count when _wide => '$count',
                final count => l10n.episodeCount(count),
              },
              trailing: _seasonPill(
                statuses[season],
                open: open.contains(season),
                l10n: l10n,
              ),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
              selected: ticked.contains(season),
              onChanged: open.contains(season)
                  ? (v) => _toggleSeason(season, v)
                  : null,
            ),
          ],
        ],
      ),
    );
  }

  static const _headerStyle = TextStyle(
    color: Colors.white70,
    fontSize: 13,
    fontWeight: FontWeight.w600,
  );

  /// Where a season stands. One that can be asked for never reads as here or
  /// on its way, which an old completed request would otherwise say of a
  /// season that has since been removed.
  Widget _seasonPill(
    int? status, {
    required bool open,
    required AppLocalizations l10n,
  }) {
    final shown = open && status != SeerrMediaStatus.deleted
        ? SeerrMediaStatus.unknown
        : status ?? SeerrMediaStatus.unknown;
    return StatusPill(
      label: seerrMediaStatusLabel(shown, l10n),
      color: shown > SeerrMediaStatus.unknown
          ? seerrStatusColor(shown)
          : AppColors.seerrNotRequested,
    );
  }
}

/// A line of the season table: the switch, what it stands for, how many
/// episodes that is and where it stands. The whole line takes the press, and
/// one that can't be switched is skipped by focus.
class _SeasonRow extends StatelessWidget {
  final String label;
  final String? episodes;
  final Widget? trailing;
  final TextStyle style;
  final bool selected;
  final bool autofocus;
  final ValueChanged<bool>? onChanged;

  const _SeasonRow({
    required this.label,
    required this.episodes,
    required this.trailing,
    required this.style,
    required this.selected,
    this.autofocus = false,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 600;
    final enabled = onChanged != null;
    final count = episodes == null
        ? null
        : Text(
            episodes!,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: wide
                ? style
                : const TextStyle(color: Colors.white60, fontSize: 12),
          );
    final content = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          SeerrSelectionSwitch(value: selected, enabled: enabled),
          const SizedBox(width: 16),
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: style,
                ),
                // Under the name on a phone, where a long status would leave
                // the name no room.
                if (!wide && (trailing != null || count != null))
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [?trailing, ?count],
                    ),
                  ),
              ],
            ),
          ),
          if (wide) ...[
            Expanded(flex: 2, child: count ?? const SizedBox.shrink()),
            Expanded(
              flex: 2,
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: trailing,
              ),
            ),
          ],
        ],
      ),
    );
    if (!enabled) return content;
    return Semantics(
      toggled: selected,
      child: FocusableWrapper(
        autofocus: autofocus,
        onSelect: () => onChanged!(!selected),
        borderRadius: 12,
        disableScale: true,
        child: content,
      ),
    );
  }
}

/// One of Sonarr's series in the match step: poster, year, title and the start
/// of the overview, as Seerr's own picker shows them.
class _SeerrSeriesMatchCard extends StatelessWidget {
  final SeerrSonarrSeries match;
  final bool selected;
  final FocusNode? focusNode;
  final VoidCallback? onSelect;

  const _SeerrSeriesMatchCard({
    required this.match,
    required this.selected,
    this.focusNode,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final poster = match.remotePoster;
    final overview = match.overview;
    final year = match.year;
    return Semantics(
      selected: selected,
      child: FocusableWrapper(
        semanticLabel: year != null && year > 0
            ? '${match.title}, $year'
            : match.title,
        focusNode: focusNode,
        onSelect: onSelect,
        borderRadius: 10,
        disableScale: true,
        // Keeps a remote's focus in view as it moves down the list above the
        // pinned buttons.
        autoScroll: true,
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            // A pick shows as the fill and the check, never as an accent
            // border. The focus ring is drawn in the accent, and a remote has
            // to be able to tell the two apart.
            color: selected
                ? AppColorScheme.accent.withValues(alpha: 0.18)
                : Colors.white.withValues(alpha: 0.06),
            borderRadius: AppRadius.circular(10),
            border: Border.all(color: Colors.white12),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: AppRadius.circular(6),
                child: SizedBox(
                  width: 56,
                  height: 84,
                  child: poster == null
                      ? const ColoredBox(
                          color: Colors.white10,
                          child: Icon(Icons.tv, color: Colors.white38),
                        )
                      : BoundedNetworkImage(
                          imageUrl: poster,
                          errorBuilder: (_, _, _) => const ColoredBox(
                            color: Colors.white10,
                            child: Icon(Icons.tv, color: Colors.white38),
                          ),
                        ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (year != null && year > 0)
                      Text(
                        '$year',
                        style: const TextStyle(
                          color: Colors.white54,
                          fontSize: 12,
                        ),
                      ),
                    Text(
                      match.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    if (overview != null && overview.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          overview,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white54,
                            fontSize: 12,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              if (selected) ...[
                const SizedBox(width: 8),
                Icon(
                  Icons.check_circle,
                  color: AppColorScheme.accent,
                  size: 22,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
