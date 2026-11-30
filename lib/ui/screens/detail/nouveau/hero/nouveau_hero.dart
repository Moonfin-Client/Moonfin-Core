import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../../../../data/models/aggregated_item.dart';
import '../../../../../data/viewmodels/item_detail_view_model.dart';
import '../../../../../data/viewmodels/seerr_media_detail_view_model.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../../../preference/detail_metadata_layout.dart';
import '../../../../../preference/detail_section_layout.dart';
import '../../../../../preference/user_preferences.dart';
import '../../../../../util/date_format_util.dart';
import '../../../../../util/overview_text.dart';
import '../../../../../util/playback_time_label.dart';
import '../../../../widgets/logo_view.dart';
import '../../../../widgets/navigation_layout.dart';
import '../../../../widgets/offline_aware_image.dart';
import '../../../../widgets/rating_display.dart';
import '../../../../widgets/seerr/seerr_item_status.dart';
import '../../../../widgets/live_tv/incomplete_recording.dart';
import '../../../../widgets/seerr/seerr_status_dot.dart';
import '../../../../widgets/seerr/seerr_status_pill.dart';
import '../../detail_layout_metrics.dart';
import 'nouveau_track_summary.dart';
import '../../item_detail_screen.dart';

/// The width the hero's text column can take.
double nouveauHeroMaxWidth(Size size) {
  if (size.height > size.width && size.width < 600) return size.width;
  if (size.width < 700) return size.width * 0.90;
  return (size.width * 0.36).clamp(540.0, 680.0);
}

/// The time of day [runtime] from now ends at, in the viewer's clock format.
String formatEndTime(BuildContext context, Duration runtime) =>
    MaterialLocalizations.of(context).formatTimeOfDay(
      TimeOfDay.fromDateTime(DateTime.now().add(runtime)),
      alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
    );

/// The one gap between the stacked lines of a [NouveauHero.dense] hero.
const double nouveauDenseHeroGap = 14;

/// What the page's vertical focus chain needs from the block at its top.
abstract interface class NouveauHeaderFocus {
  bool get canFocusBottom;
  bool get hasFocusWithin;
  bool focusBottom();
}

class NouveauHero extends StatefulWidget {
  final AggregatedItem item;
  final ItemDetailViewModel viewModel;
  final UserPreferences prefs;

  /// A hidden logo falls back to the title text.
  final DetailSectionVisibility visibility;
  final String? selectedMediaSourceId;
  final ValueChanged<String?> onSelectedMediaSourceChanged;
  final FocusNode? initialFocusNode;
  final bool autoPlay;
  final bool actionsExpanded;
  final ValueChanged<bool> onActionsExpandedChanged;
  final GlobalKey<DetailActionButtonsState> actionButtonsKey;
  final bool Function()? onNavigateDown;

  /// Drawn between the overview and the action buttons, full width.
  final Widget? aboveActions;

  /// Where Up from the buttons and Down from the overview go when
  /// [aboveActions] is set.
  final FocusNode? aboveActionsFocusNode;

  /// Where Up from the top of the hero goes instead of the navbar.
  final FocusNode? upFocusNode;

  /// Drawn in full under the logo, in place of a season's name beside it.
  final String? titleBelowLogo;

  /// Keeps the hero one height from one item to the next: two lines for the
  /// title under the logo, a line for the technical badges even when there
  /// are none (a series never has any, and keeps its status line instead),
  /// and three for the overview, so whatever sits under the hero stays put
  /// when [item] changes.
  final bool steadyHeight;

  /// Adds an episode's or a film's end time to its metadata, the way a
  /// season has one.
  final bool showEndTime;

  /// See [DetailActionButtons.showPlaybackProgress].
  final bool showPlaybackProgress;

  /// Shown alone in the badge line as plain text, in place of the status
  /// and the other badges.
  final String? badgeLabel;

  /// Replaces [item]'s overview.
  final String? overviewText;

  /// Points the action buttons at another item than [item].
  final ItemDetailViewModel? actionsViewModel;

  /// Fits a short screen, a TV's above all: a smaller logo, one line for the
  /// title under it, two for the overview, no empty genre line, and the
  /// metadata, the ratings and the technical badges on a single line.
  final bool dense;

  /// See [DetailActionButtons.claimFocus].
  final bool claimActionsFocus;

  /// False drops the genre line and the status and availability badges, for
  /// an item whose show has its own page for those.
  final bool showGenresAndStatus;

  /// False drops the technical badges (resolution, codecs, size).
  final bool showTechnicalDetails;

  /// Shows the tracks that will play, the resolution and the size, and where.
  /// [NouveauTrackSummaryPlace.withMetadata] takes the technical badges'
  /// place, whatever their setting.
  final NouveauTrackSummaryPlace? trackSummary;

  /// The gap above the action buttons when nothing sits between them and the
  /// overview.
  final double? overviewToActionsGap;

  /// On a phone held upright: the logo first, the genres under it,
  /// everything centered, the overview justified, and the buttons under the
  /// primary one filling their row.
  final bool centeredOnPhone;

  /// Puts the genre line under the logo instead of above it, on a wide
  /// screen. [centeredOnPhone] does it on a phone.
  final bool genresBelowLogo;

  const NouveauHero({
    super.key,
    required this.item,
    required this.viewModel,
    required this.prefs,
    this.visibility = DetailSectionVisibility.all,
    required this.selectedMediaSourceId,
    required this.onSelectedMediaSourceChanged,
    required this.initialFocusNode,
    required this.autoPlay,
    required this.actionsExpanded,
    required this.onActionsExpandedChanged,
    required this.actionButtonsKey,
    this.onNavigateDown,
    this.aboveActions,
    this.aboveActionsFocusNode,
    this.upFocusNode,
    this.titleBelowLogo,
    this.steadyHeight = false,
    this.showEndTime = false,
    this.showPlaybackProgress = true,
    this.badgeLabel,
    this.overviewText,
    this.actionsViewModel,
    this.dense = false,
    this.claimActionsFocus = true,
    this.showGenresAndStatus = true,
    this.showTechnicalDetails = true,
    this.trackSummary,
    this.overviewToActionsGap,
    this.centeredOnPhone = false,
    this.genresBelowLogo = false,
  });

  @override
  State<NouveauHero> createState() => NouveauHeroState();
}

class NouveauHeroState extends State<NouveauHero>
    implements NouveauHeaderFocus {
  FocusNode? _lastFocusedAction;
  FocusNode? _primaryHeroAction;

  final FocusNode _overviewFocusNode = FocusNode(
    debugLabel: 'nouveauHeroOverview',
  );

  bool _overviewFocusable = false;

  bool _isPhonePortrait(Size size) {
    return size.height > size.width && size.width < 600;
  }

  double _scaleFor(Size size) {
    if (size.width < 700) {
      return (size.width / 430.0).clamp(0.84, 1.0);
    }

    return (size.width / 1920.0).clamp(0.90, 1.08);
  }

  bool _isInsideHero(FocusNode? node) {
    final nodeContext = node?.context;

    if (nodeContext == null) {
      return false;
    }

    return nodeContext.findAncestorStateOfType<NouveauHeroState>() == this;
  }

  bool _isCurrentActionNode(FocusNode? node) {
    if (node == null || !node.canRequestFocus) {
      return false;
    }

    final nodeContext = node.context;

    if (nodeContext == null) {
      return false;
    }

    final currentActionButtonsState = widget.actionButtonsKey.currentState;

    if (currentActionButtonsState == null) {
      return false;
    }

    final actionButtonsState = nodeContext
        .findAncestorStateOfType<DetailActionButtonsState>();

    if (!identical(actionButtonsState, currentActionButtonsState)) {
      return false;
    }

    final renderObject = nodeContext.findRenderObject();

    if (renderObject == null || !renderObject.attached) {
      return false;
    }

    if (renderObject is RenderBox && !renderObject.hasSize) {
      return false;
    }

    return true;
  }

  bool _requestActionFocus(FocusNode? node) {
    if (!_isCurrentActionNode(node)) {
      return false;
    }

    node!.requestFocus();

    return true;
  }

  /// Focuses the overview when it is long enough to scroll.
  bool focusOverview() {
    if (!_overviewFocusable || !_overviewFocusNode.canRequestFocus) {
      return false;
    }

    _overviewFocusNode.requestFocus();

    return true;
  }

  static bool _requestIfAttached(FocusNode? node) {
    if (node == null || node.context?.mounted != true ||
        !node.canRequestFocus) {
      return false;
    }

    node.requestFocus();

    return true;
  }

  @override
  bool focusBottom() {
    final last = _lastFocusedAction;

    if (_requestActionFocus(last)) {
      return true;
    }

    if (last != null) {
      _lastFocusedAction = null;
    }

    return _requestActionFocus(_primaryHeroAction);
  }

  @override
  bool get canFocusBottom {
    return _isCurrentActionNode(_lastFocusedAction) ||
        _isCurrentActionNode(_primaryHeroAction);
  }

  @override
  bool get hasFocusWithin {
    return _isInsideHero(FocusManager.instance.primaryFocus);
  }

  void _rememberFocusedAction() {
    final node = FocusManager.instance.primaryFocus;

    if (node == null ||
        node == _overviewFocusNode ||
        !_isInsideHero(node) ||
        !_isCurrentActionNode(node)) {
      return;
    }

    _lastFocusedAction = node;
  }

  void _handleOverviewFocusableChanged(bool focusable) {
    if (!mounted || _overviewFocusable == focusable) {
      return;
    }

    setState(() {
      _overviewFocusable = focusable;
    });
  }

  @override
  void initState() {
    super.initState();

    _primaryHeroAction = widget.initialFocusNode;

    FocusManager.instance.addListener(_rememberFocusedAction);
  }

  @override
  void didUpdateWidget(covariant NouveauHero oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.initialFocusNode != oldWidget.initialFocusNode) {
      _lastFocusedAction = null;
      _primaryHeroAction = widget.initialFocusNode;
    }

    if (widget.item.id != oldWidget.item.id) {
      _lastFocusedAction = null;
      _primaryHeroAction = widget.initialFocusNode;
    }
  }

  @override
  void dispose() {
    FocusManager.instance.removeListener(_rememberFocusedAction);
    _overviewFocusNode.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var item = widget.item;
    final viewModel = widget.viewModel;
    final textTheme = Theme.of(context).textTheme;

    final size = MediaQuery.sizeOf(context);
    final scale = _scaleFor(size);

    final isPhonePortrait = _isPhonePortrait(size);
    final isCompact = size.width < 700;

    final foreground = AppColorScheme.onSurface;

    final isEpisode = item.type == 'Episode';
    final isSeason = item.type == 'Season';

    final shouldUseSeriesLogo = isEpisode || isSeason;

    final logoTag =
        item.logoImageTag ??
        (shouldUseSeriesLogo ? item.seriesLogoImageTag : null);

    final logoId = logoTag == null
        ? null
        : item.logoImageTag != null
        ? item.id
        : item.seriesId;

    final series = item.type == 'BookSeries' ? item : null;
    item = viewModel.seriesFeaturedBook ?? item;

    final overview = cleanOverview(
      (widget.overviewText ?? item.overview)?.trim(),
    );

    final hideOverview = hidesMediaDescription(
      itemType: item.type,
      prefs: widget.prefs,
      isSeerr: viewModel.isSeerrOnly,
    );

    final hiddenMetadata = detailMetadataLayout.hidden(widget.prefs);

    final showGenres =
        widget.showGenresAndStatus &&
        !hiddenMetadata.contains(DetailMetadataItem.genres.id);
    final genres = showGenres
        ? item.genres
            .take(3)
            .map((genre) => genre.trim())
            .where((genre) => genre.isNotEmpty)
            .join('  •  ')
            .toUpperCase()
        : '';

    final genreRowHeight = isPhonePortrait
        ? 13.5
        : (14.5 * scale).clamp(13.0, 15.5);

    // On phones the genres stay up top and the rest of the hero sits down by
    // the first row under it
    final genreBottomSpacing = isPhonePortrait
        ? 64.0
        : widget.dense
        ? nouveauDenseHeroGap
        : (17.0 * scale).clamp(14.0, 19.0);

    final reserveGenreRow =
        widget.showGenresAndStatus &&
        !widget.dense &&
        genres.isEmpty &&
        (item.type == 'Episode' || item.type == 'Season');

    final metadata = _metadataContent(context, item, scale);

    final ratingsRow = RatingsRow.forDetailScreen(
      item: item,
      extraRatings: widget.viewModel.ratings,
      prefs: widget.prefs,
      centered: isPhonePortrait && widget.centeredOnPhone,
    );

    // An invisible row of one rating, so a steady hero keeps the ratings line
    // for an item that has none. Nothing when ratings are off.
    final ratingsPlaceholder = widget.steadyHeight
        ? RatingsRow.forDetailScreen(
            item: AggregatedItem(
              id: item.id,
              serverId: item.serverId,
              rawData: const {'CommunityRating': 5.0},
            ),
            extraRatings: const {},
            prefs: widget.prefs,
          )
        : null;

    final technicalDetails = switch (widget.trackSummary) {
      NouveauTrackSummaryPlace.withMetadata => [?_trackSummary()],
      NouveauTrackSummaryPlace.underActions => const <Widget>[],
      _ when !widget.showTechnicalDetails => const <Widget>[],
      _ => _technicalDetailsContent(item, scale),
    };

    final showStatus =
        widget.showGenresAndStatus &&
        !hiddenMetadata.contains(DetailMetadataItem.status.id);
    final status = showStatus ? _normalizedSeriesStatus(item) : null;

    final showSeerr =
        widget.showGenresAndStatus &&
        !hiddenMetadata.contains(DetailMetadataItem.seerrAvailability.id);
    final seerrStatus = showSeerr ? seerrItemStatus(viewModel) : null;

    final l10n = AppLocalizations.of(context);

    final hasNoteworthySeerr =
        seerrStatus != null &&
        seerrStatusTracks(
          seerrStatus,
          l10n,
        ).any((track) => seerrStatusIsNoteworthy(track.$1));

    final seerrPills = hasNoteworthySeerr
        ? _nouveauSeerrPills(context, seerrStatus, scale)
        : const <Widget>[];

    final showUpcoming = !hiddenMetadata.contains(DetailMetadataItem.upcomingEpisodeDate.id);
    final upcomingText = showUpcoming &&
            item.type == 'Series' &&
            viewModel.upcomingEpisode != null
        ? viewModel.upcomingEpisode!.format(context)
        : null;

    final hasBadges = widget.badgeLabel != null || status != null || seerrPills.isNotEmpty || upcomingText != null;

    final heroMaxWidth = nouveauHeroMaxWidth(size);

    final descriptionMaxWidth = isPhonePortrait
        ? size.width
        : isCompact
        ? heroMaxWidth
        : (heroMaxWidth * 0.90).clamp(490.0, 590.0);

    // Badges are not prose, so they run past the reading measure. The
    // landscape hero owns the full width, with the backdrop behind it rather
    // than artwork beside it.
    final ratingsMaxWidth = isPhonePortrait
        ? size.width
        : (size.width - nouveauHorizontalInset(size) * 2).clamp(
            heroMaxWidth,
            double.infinity,
          );

    final logoMaxWidth = isPhonePortrait
        ? (size.width - 40) * 0.72
        : isCompact
        ? heroMaxWidth * 0.73
        : (480.0 * scale).clamp(432.0, 520.0);

    final logoMaxHeight = isPhonePortrait
        ? 82.0
        : widget.dense
        ? 56.0
        : (106.0 * scale).clamp(92.0, 114.0);

    final titleStyle = textTheme.displaySmall?.copyWith(
      color: foreground,
      fontSize: isPhonePortrait ? 32 : (41.0 * scale).clamp(35.0, 44.0),
      fontWeight: FontWeight.w700,
      letterSpacing: isPhonePortrait ? -0.6 : -0.9,
      height: 1.02,
    );

    final overviewStyle = TextStyle(
      color: foreground.withValues(alpha: 0.87),
      fontSize: isPhonePortrait ? 15.5 : (18.0 * scale).clamp(16.0, 19.0),
      fontWeight: FontWeight.w400,
      height: isPhonePortrait ? 1.42 : 1.36,
      letterSpacing: -0.10,
    );

    final logoUrl =
        widget.visibility.shows(DetailSection.logo) &&
            logoTag != null &&
            logoId != null
        ? viewModel.imageApi.getLogoImageUrl(
            logoId,
            maxWidth: logoMaxWidth.round(),
            tag: logoTag,
          )
        : null;

    // With the item's own title under the logo, a missing logo falls back to
    // the show's name, not the same title twice.
    final itemName =
        series?.name ??
        (widget.titleBelowLogo != null ? item.seriesName : null) ??
        item.name;

    final centeredPhone = isPhonePortrait && widget.centeredOnPhone;

    final branding = _NouveauBranding(
      title: itemName,
      logoUrl: logoUrl,
      companionTitle: widget.titleBelowLogo == null && isSeason
          ? item.name
          : null,
      titleStyle: titleStyle,
      maxWidth: logoMaxWidth,
      maxHeight: logoMaxHeight,
      alignment: isPhonePortrait
          ? (centeredPhone ? Alignment.bottomCenter : Alignment.bottomLeft)
          : Alignment.centerLeft,
    );

    final titleBelowLogo = widget.titleBelowLogo;
    final titleBelowLogoStyle = textTheme.headlineSmall?.copyWith(
      color: foreground,
      fontSize: isPhonePortrait ? 20 : (22.0 * scale).clamp(20.0, 24.0),
      fontWeight: FontWeight.w700,
      height: 1.15,
    );
    final brandingBlock = titleBelowLogo == null
        ? branding
        : Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: centeredPhone
                ? CrossAxisAlignment.center
                : CrossAxisAlignment.start,
            children: [
              branding,
              SizedBox(
                height: widget.dense
                    ? nouveauDenseHeroGap
                    : (14.0 * scale).clamp(12.0, 16.0),
              ),
              // Two lines kept whatever the title, like the overview, so the
              // hero does not change height from one item to the next. A short
              // title sits on the bottom line, next to the info under it.
              SizedBox(
                width: heroMaxWidth,
                height: widget.steadyHeight
                    ? MediaQuery.textScalerOf(
                            context,
                          ).scale(titleBelowLogoStyle!.fontSize!) *
                          titleBelowLogoStyle.height! *
                          (widget.dense ? 1 : 2)
                    : null,
                child: Align(
                  alignment: centeredPhone
                      ? Alignment.bottomCenter
                      : Alignment.bottomLeft,
                  child: Text(
                    titleBelowLogo,
                    textAlign: centeredPhone ? TextAlign.center : null,
                    maxLines: widget.dense ? 1 : 2,
                    overflow: TextOverflow.ellipsis,
                    style: titleBelowLogoStyle,
                  ),
                ),
              ),
            ],
          );

    final actions = DetailActionButtons(
      key: widget.actionButtonsKey,
      viewModel: widget.actionsViewModel ?? viewModel,
      itemId: widget.actionsViewModel?.itemId ?? item.id,
      selectedMediaSourceId: widget.selectedMediaSourceId,
      onSelectedMediaSourceChanged: widget.onSelectedMediaSourceChanged,
      tvPlayFocusNode: widget.initialFocusNode,
      autoPlay: widget.autoPlay,
      modernStyle: true,
      nouveauStyle: true,
      fullWidthPrimary: isPhonePortrait,
      actionsExpanded: widget.actionsExpanded,
      onActionsExpandedChanged: widget.onActionsExpandedChanged,
      showPlaybackProgress: widget.showPlaybackProgress,
      claimFocus: widget.claimActionsFocus,
      fillPhoneRow: widget.centeredOnPhone,
      showTrackSummary:
          widget.trackSummary == NouveauTrackSummaryPlace.afterActions,
      upTarget:
          widget.aboveActionsFocusNode ??
          (_overviewFocusable && !hideOverview
              ? _overviewFocusNode
              : widget.upFocusNode),
    );

    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: (_, event) {
        if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
          return KeyEventResult.ignored;
        }

        final key = event.logicalKey;
        final primaryFocus = FocusManager.instance.primaryFocus;

        if (key == LogicalKeyboardKey.arrowUp &&
            primaryFocus == _overviewFocusNode) {
          if (_requestIfAttached(widget.upFocusNode)) {
            return KeyEventResult.handled;
          }

          final focusNavbar = NavigationLayout.focusNavbarNotifier.value;

          if (focusNavbar != null) {
            focusNavbar();
            return KeyEventResult.handled;
          }

          return KeyEventResult.ignored;
        }

        if (key == LogicalKeyboardKey.arrowDown) {
          if (primaryFocus == _overviewFocusNode) {
            if (_requestIfAttached(widget.aboveActionsFocusNode)) {
              return KeyEventResult.handled;
            }

            return focusBottom()
                ? KeyEventResult.handled
                : KeyEventResult.ignored;
          }

          final callback = widget.onNavigateDown;

          if (callback == null) {
            return KeyEventResult.ignored;
          }

          return callback() ? KeyEventResult.handled : KeyEventResult.ignored;
        }

        return KeyEventResult.ignored;
      },
      child: Align(
        alignment: Alignment.topLeft,
        child: isPhonePortrait
            ? ConstrainedBox(
                constraints: BoxConstraints(maxWidth: heroMaxWidth),
                child: _buildPhoneContent(
                  context: context,
                  branding: brandingBlock,
                  metadata: metadata,
                  ratingsRow: ratingsRow,
                  status: status,
                  upcomingText: upcomingText,
                  seerrPills: seerrPills,
                  hasBadges: hasBadges,
                  genres: genres,
                  genreRowHeight: genreRowHeight,
                  genreBottomSpacing: genreBottomSpacing,
                  reserveGenreRow: reserveGenreRow,
                  overview: overview,
                  hideOverview: hideOverview,
                  descriptionMaxWidth: descriptionMaxWidth,
                  overviewStyle: overviewStyle,
                  technicalDetails: technicalDetails,
                  actions: actions,
                ),
              )
            : _buildStandardContent(
                context: context,
                branding: brandingBlock,
                metadata: metadata,
                ratingsRow: ratingsRow,
                status: status,
                upcomingText: upcomingText,
                seerrPills: seerrPills,
                hasBadges: hasBadges,
                genres: genres,
                genreRowHeight: genreRowHeight,
                genreBottomSpacing: genreBottomSpacing,
                reserveGenreRow: reserveGenreRow,
                overview: overview,
                hideOverview: hideOverview,
                descriptionMaxWidth: descriptionMaxWidth,
                heroMaxWidth: heroMaxWidth,
                ratingsMaxWidth: ratingsMaxWidth,
                ratingsPlaceholder: ratingsPlaceholder,
                overviewStyle: overviewStyle,
                technicalDetails: technicalDetails,
                actions: actions,
                scale: scale,
              ),
      ),
    );
  }

  Widget _incompleteLine() =>
      IncompleteRecordingDetailLine(itemId: widget.viewModel.item?.id ?? '');

  Widget _buildPhoneContent({
    required BuildContext context,
    required Widget branding,
    required List<Widget> metadata,
    required Widget? ratingsRow,
    required String? status,
    required String? upcomingText,
    required List<Widget> seerrPills,
    required bool hasBadges,
    required String genres,
    required double genreRowHeight,
    required double genreBottomSpacing,
    required bool reserveGenreRow,
    required String overview,
    required bool hideOverview,
    required double descriptionMaxWidth,
    required TextStyle overviewStyle,
    required List<Widget> technicalDetails,
    required Widget actions,
  }) {
    final foreground = AppColorScheme.onSurface;
    final centered = widget.centeredOnPhone;
    final wrapAlignment = centered ? WrapAlignment.center : WrapAlignment.start;
    final genreLine = Text(
      genres,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      textAlign: centered ? TextAlign.center : null,
      style: TextStyle(
        color: foreground.withValues(alpha: 0.64),
        fontSize: genreRowHeight,
        fontWeight: FontWeight.w700,
        letterSpacing: 1.4,
        height: 1.0,
      ),
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: centered
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        if (!centered && genres.isNotEmpty) ...[
          genreLine,
          SizedBox(height: genreBottomSpacing),
        ],

        if (!centered && reserveGenreRow)
          SizedBox(height: genreRowHeight + genreBottomSpacing),

        // Drawn smaller than the room it takes, resting on the bottom of it,
        // so it sits right on the info row and nothing under it moves
        Transform.scale(
          scale: 0.75,
          alignment: centered ? Alignment.bottomCenter : Alignment.bottomLeft,
          child: branding,
        ),

        // Centered, the genres follow the logo instead of leading.
        if (centered && genres.isNotEmpty) ...[
          const SizedBox(height: 12),
          genreLine,
          const SizedBox(height: 4),
        ],

        const SizedBox(height: 8),

        if (hasBadges) ...[
          _badgeRow(
            context,
            status: status,
            upcomingText: upcomingText,
            seerrPills: seerrPills,
            scale: 0.92,
          ),
          const SizedBox(height: 12),
        ],

        if (metadata.isNotEmpty)
          Wrap(
            alignment: wrapAlignment,
            spacing: 6,
            runSpacing: 5,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: metadata,
          ),

        _incompleteLine(),

        if (ratingsRow != null) ...[
          const SizedBox(height: 12),
          ratingsRow,
        ],

        if (technicalDetails.isNotEmpty) ...[
          const SizedBox(height: 14),
          Wrap(
            alignment: wrapAlignment,
            spacing: 6,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: technicalDetails,
          ),
        ],

        if (overview.isNotEmpty && !hideOverview) ...[
          const SizedBox(height: 18),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: descriptionMaxWidth),
            child: _NouveauOverview(
              text: overview,
              maxLines: 3,
              textAlign: centered ? TextAlign.justify : null,
              style: overviewStyle,
              focusNode: _overviewFocusNode,
              onFocusableChanged: _handleOverviewFocusableChanged,
            ),
          ),
        ],

        const SizedBox(height: 24),

        if (widget.aboveActions != null) ...[
          widget.aboveActions!,
          const SizedBox(height: 16),
        ],

        SizedBox(width: double.infinity, child: actions),
        ..._summaryUnderActions(),
      ],
    );
  }

  Widget _buildStandardContent({
    required BuildContext context,
    required Widget branding,
    required List<Widget> metadata,
    required Widget? ratingsRow,
    required String? status,
    required String? upcomingText,
    required List<Widget> seerrPills,
    required bool hasBadges,
    required String genres,
    required double genreRowHeight,
    required double genreBottomSpacing,
    required bool reserveGenreRow,
    required String overview,
    required bool hideOverview,
    required double descriptionMaxWidth,
    required double heroMaxWidth,
    required double ratingsMaxWidth,
    required Widget? ratingsPlaceholder,
    required TextStyle overviewStyle,
    required List<Widget> technicalDetails,
    required Widget actions,
    required double scale,
  }) {
    final foreground = AppColorScheme.onSurface;
    final steadySeries = widget.steadyHeight && widget.item.type == 'Series';
    // Dense, the line under the badge already holds the gap before the info.
    final badgeGap = widget.dense
        ? nouveauDenseHeroGap
        : (14.0 * scale).clamp(12.0, 15.0);

    final genreLine = genres.isEmpty
        ? (reserveGenreRow ? SizedBox(height: genreRowHeight) : null)
        : Text(
            genres,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: foreground.withValues(alpha: 0.64),
              fontSize: genreRowHeight,
              fontWeight: FontWeight.w700,
              letterSpacing: (1.7 * scale).clamp(1.4, 1.9),
              height: 1.0,
            ),
          );
    final genresUnderLogo = widget.genresBelowLogo && genreLine != null;

    final textContent = ConstrainedBox(
      constraints: BoxConstraints(maxWidth: heroMaxWidth),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!widget.genresBelowLogo && genreLine != null) ...[
            genreLine,
            SizedBox(height: genreBottomSpacing),
          ],

          branding,

          // Under the logo, the genres sit as close to the info as the
          // other lines do.
          if (genresUnderLogo) ...[
            SizedBox(
              height: widget.dense
                  ? nouveauDenseHeroGap
                  : (20.0 * scale).clamp(16.0, 22.0),
            ),
            genreLine,
          ],

          SizedBox(
            height: widget.dense
                ? nouveauDenseHeroGap
                : genresUnderLogo
                ? (13.0 * scale).clamp(11.0, 15.0)
                : widget.titleBelowLogo == null
                ? (28.0 * scale).clamp(24.0, 30.0)
                : (12.0 * scale).clamp(10.0, 13.0),
          ),

          if (hasBadges && !steadySeries) ...[
            _badgeRow(
              context,
              status: status,
              upcomingText: upcomingText,
              seerrPills: seerrPills,
              scale: scale,
            ),
            SizedBox(height: (14.0 * scale).clamp(12.0, 15.0)),
          ],

          // A steady series keeps its badge line even with nothing in it,
          // for a [NouveauHero.badgeLabel] that comes and goes.
          if (steadySeries)
            ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: _statusBadgeHeight(scale) + badgeGap,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (hasBadges) ...[
                    _badgeRow(
                      context,
                      status: status,
                      upcomingText: upcomingText,
                      seerrPills: seerrPills,
                      scale: scale,
                    ),
                    SizedBox(height: badgeGap),
                  ],
                ],
              ),
            ),

          if (metadata.isNotEmpty && (!widget.dense || steadySeries))
            Wrap(
              spacing: (7.0 * scale).clamp(6.0, 8.0),
              runSpacing: (6.0 * scale).clamp(5.0, 7.0),
              crossAxisAlignment: WrapCrossAlignment.center,
              children: metadata,
            ),

          _incompleteLine(),
        ],
      ),
    );

    final belowRatings = ConstrainedBox(
      constraints: BoxConstraints(maxWidth: heroMaxWidth),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // A steady hero puts them on the ratings line instead.
          if (!widget.steadyHeight && technicalDetails.isNotEmpty) ...[
            SizedBox(height: (15.0 * scale).clamp(13.0, 17.0)),
            Wrap(
              spacing: (7.0 * scale).clamp(6.0, 8.0),
              runSpacing: (7.0 * scale).clamp(6.0, 8.0),
              crossAxisAlignment: WrapCrossAlignment.center,
              children: technicalDetails,
            ),
          ],

          if (widget.steadyHeight && !hideOverview) ...[
            SizedBox(
              height: widget.dense ? 10 : (22.0 * scale).clamp(19.0, 24.0),
            ),
            SizedBox(
              width: descriptionMaxWidth,
              height: _heldOverviewHeight(
                context,
                overviewStyle,
                lines: widget.dense ? 2 : 3,
              ),
              child: overview.isEmpty
                  ? null
                  : _NouveauOverview(
                      key: ValueKey<String>(overview),
                      text: overview,
                      maxLines: widget.dense ? 2 : 3,
                      style: overviewStyle,
                      focusNode: _overviewFocusNode,
                      onFocusableChanged: _handleOverviewFocusableChanged,
                    ),
            ),
          ] else if (overview.isNotEmpty && !hideOverview) ...[
            SizedBox(height: (22.0 * scale).clamp(19.0, 24.0)),
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: descriptionMaxWidth),
              child: _NouveauOverview(
                text: overview,
                maxLines: 3,
                style: overviewStyle,
                focusNode: _overviewFocusNode,
                onFocusableChanged: _handleOverviewFocusableChanged,
              ),
            ),
          ],
        ],
      ),
    );

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        textContent,
        if (widget.dense && steadySeries) ...[
          // A show's ratings can be many, so they get a line of their own.
          if (ratingsRow != null || ratingsPlaceholder != null) ...[
            SizedBox(height: (13.0 * scale).clamp(11.0, 15.0)),
            ConstrainedBox(
              constraints: BoxConstraints(maxWidth: ratingsMaxWidth),
              child: Stack(
                children: [
                  if (ratingsPlaceholder != null)
                    Visibility.maintain(
                      visible: false,
                      child: ExcludeSemantics(child: ratingsPlaceholder),
                    ),
                  ?ratingsRow,
                ],
              ),
            ),
          ],
        ] else if (widget.dense) ...[
          // The metadata, the ratings and the badges as one line that keeps
          // its height. Whatever does not fit is cut, badges first.
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: ratingsMaxWidth),
            child: Stack(
              children: [
                if (ratingsPlaceholder != null)
                  Visibility.maintain(
                    visible: false,
                    child: ExcludeSemantics(child: ratingsPlaceholder),
                  ),
                SizedBox(
                  width: double.infinity,
                  height: _technicalBadgeHeight(context, scale),
                ),
                Positioned.fill(
                  child: Wrap(
                    clipBehavior: Clip.hardEdge,
                    spacing: (7.0 * scale).clamp(6.0, 8.0),
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      ...metadata,
                      if (metadata.isNotEmpty &&
                          (ratingsRow != null || technicalDetails.isNotEmpty))
                        SizedBox(width: (10.0 * scale).clamp(8.0, 12.0)),
                      ?ratingsRow,
                      if (ratingsRow != null && technicalDetails.isNotEmpty)
                        SizedBox(width: (10.0 * scale).clamp(8.0, 12.0)),
                      ...technicalDetails,
                    ],
                  ),
                ),
              ],
            ),
          ),
        ] else if (widget.steadyHeight && !steadySeries) ...[
          SizedBox(height: (13.0 * scale).clamp(11.0, 15.0)),
          // The ratings, then the technical badges, on one line that keeps
          // its height whether either is there or not. Badges past the line
          // are cut rather than pushing everything below down.
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: ratingsMaxWidth),
            child: Stack(
              alignment: AlignmentDirectional.centerStart,
              children: [
                if (ratingsPlaceholder != null)
                  Visibility.maintain(
                    visible: false,
                    child: ExcludeSemantics(child: ratingsPlaceholder),
                  ),
                SizedBox(height: _technicalBadgeHeight(context, scale)),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ?ratingsRow,
                    if (ratingsRow != null && technicalDetails.isNotEmpty)
                      SizedBox(width: (14.0 * scale).clamp(12.0, 16.0)),
                    if (technicalDetails.isNotEmpty)
                      Flexible(
                        child: ClipRect(
                          child: SizedBox(
                            height: _technicalBadgeHeight(context, scale),
                            child: Wrap(
                              spacing: (7.0 * scale).clamp(6.0, 8.0),
                              runSpacing: (7.0 * scale).clamp(6.0, 8.0),
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: technicalDetails,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ] else if (ratingsRow != null || ratingsPlaceholder != null) ...[
          SizedBox(height: (13.0 * scale).clamp(11.0, 15.0)),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: ratingsMaxWidth),
            child: ratingsPlaceholder == null
                ? ratingsRow
                : Stack(
                    children: [
                      Visibility.maintain(
                        visible: false,
                        child: ExcludeSemantics(child: ratingsPlaceholder),
                      ),
                      ?ratingsRow,
                    ],
                  ),
          ),
        ],
        belowRatings,
        if (widget.aboveActions != null) ...[
          SizedBox(
            height: widget.dense ? 12 : (32.0 * scale).clamp(26.0, 34.0),
          ),
          widget.aboveActions!,
          SizedBox(
            height: widget.dense ? 8 : (12.0 * scale).clamp(10.0, 14.0),
          ),
        ] else
          SizedBox(
            height:
                widget.overviewToActionsGap ?? (36.0 * scale).clamp(30.0, 38.0),
          ),
        actions,
        ..._summaryUnderActions(),
      ],
    );
  }

  List<Widget> _summaryUnderActions() => [
    if (widget.trackSummary == NouveauTrackSummaryPlace.underActions)
      if (_trackSummary() case final summary?) ...[
        const SizedBox(height: 16),
        summary,
      ],
  ];

  /// The action buttons work out which tracks will play, so their summary
  /// shows up a frame after them.
  Widget? _trackSummary() {
    final actions = widget.actionButtonsKey.currentState;
    if (actions == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && widget.actionButtonsKey.currentState != null) {
          setState(() {});
        }
      });
      return null;
    }
    return actions.trackSummary(context);
  }

  /// What [_technicalBadge] measures: its text, its padding and its border.
  double _technicalBadgeHeight(BuildContext context, double scale) {
    final fontSize = MediaQuery.textScalerOf(
      context,
    ).scale((12.5 * scale).clamp(11.5, 13.5));

    return fontSize + (5.0 * scale).clamp(4.5, 6.0) * 2 + 2 + 1;
  }

  double _heldOverviewHeight(
    BuildContext context,
    TextStyle style, {
    int lines = 3,
  }) {
    final fontSize = MediaQuery.textScalerOf(context).scale(style.fontSize!);

    return fontSize * (style.height ?? 1.2) * lines;
  }

  List<Widget> _technicalDetailsContent(AggregatedItem item, double scale) {
    final showTechnicalDetails = widget.prefs.get(
      UserPreferences.detailShowTechnicalDetails,
    );

    if (!showTechnicalDetails) {
      return const [];
    }

    final selectedSource = selectedMediaSourceForItem(
      item,
      widget.selectedMediaSourceId,
    );

    final tech = technicalDetailsFor(item, selectedSource);

    final values = <Widget>[];

    for (final badge in tech.badges) {
      final value = badge.trim();

      if (value.isEmpty) {
        continue;
      }

      values.add(_technicalBadge(value, scale));
    }

    final formattedSize = tech.formattedSize?.trim();

    if (formattedSize != null && formattedSize.isNotEmpty) {
      values.add(_technicalBadge(formattedSize, scale));
    }

    return values;
  }

  Widget _technicalBadge(String text, double scale) {
    final foreground = AppColorScheme.onSurface;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: foreground.withValues(alpha: 0.035),
        borderRadius: AppRadius.circular((6.0 * scale).clamp(5.0, 7.0)),
        border: Border.all(color: foreground.withValues(alpha: 0.10)),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: (10.0 * scale).clamp(9.0, 11.0),
          vertical: (5.0 * scale).clamp(4.5, 6.0),
        ),
        child: Text(
          text,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: foreground.withValues(alpha: 0.70),
            fontSize: (12.5 * scale).clamp(11.5, 13.5),
            fontWeight: FontWeight.w600,
            height: 1.0,
            letterSpacing: 0.1,
          ),
        ),
      ),
    );
  }

  String? _normalizedSeriesStatus(AggregatedItem item) {
    if (item.type != 'Series') {
      return null;
    }

    final status = item.status?.trim();

    if (status == null || status.isEmpty) {
      return null;
    }

    return switch (status.toLowerCase()) {
      'continuing' => 'continuing',
      'ended' => 'ended',
      _ => null,
    };
  }

  Duration? _seasonRuntime() {
    final episodes = widget.viewModel.episodes;

    if (episodes.isEmpty) {
      return null;
    }

    var total = Duration.zero;
    var hasRuntime = false;

    for (final episode in episodes) {
      final runtime = episode.runtime;

      if (runtime == null || runtime <= Duration.zero) {
        continue;
      }

      total += runtime;
      hasRuntime = true;
    }

    return hasRuntime ? total : null;
  }

  Duration? _effectiveRuntime(AggregatedItem item) {
    if (item.type == 'Season') {
      return _seasonRuntime() ?? item.runtime;
    }

    return item.runtime;
  }

  String _seasonEndTime(BuildContext context, Duration runtime) =>
      formatEndTime(context, runtime);

  List<Widget> _metadataContent(
    BuildContext context,
    AggregatedItem item,
    double scale,
  ) {
    final l10n = AppLocalizations.of(context);
    final foreground = AppColorScheme.onSurface;

    final style = TextStyle(
      color: foreground.withValues(alpha: 0.66),
      fontSize: (16.0 * scale).clamp(14.0, 17.0),
      fontWeight: FontWeight.w500,
      height: 1.1,
    );

    final values = <Widget>[];

    void addSeparator() {
      if (values.isEmpty) {
        return;
      }

      values.add(
        Text(
          '·',
          style: style.copyWith(color: foreground.withValues(alpha: 0.40)),
        ),
      );
    }

    void addText(String? value) {
      if (value == null || value.trim().isEmpty) {
        return;
      }

      addSeparator();
      values.add(Text(value, style: style));
    }

    final showFullDate = widget.prefs.get(UserPreferences.detailShowFullDate);
    final locale = Localizations.localeOf(context).toString();
    final hidden = detailMetadataLayout.hidden(widget.prefs);
    final runtime = _effectiveRuntime(item);

    // Status, upcoming and Seerr have their own badge row on this hero, so
    // only the items that share this line take part in the ordering.
    final ordered = detailMetadataLayout.ordered(
      const [
        DetailMetadataItem.year,
        DetailMetadataItem.parentalRating,
        DetailMetadataItem.runtimeAndSeasons,
      ],
      (entry) => entry.id,
      widget.prefs,
    );

    for (final entry in ordered) {
      if (hidden.contains(entry.id)) continue;
      switch (entry) {
        case DetailMetadataItem.year:
          addText(
            formatDetailReleaseDate(
              item,
              showFullDate: showFullDate,
              locale: locale,
            ),
          );
        case DetailMetadataItem.parentalRating:
          if (item.officialRating?.trim().isNotEmpty ?? false) {
            addText(item.officialRating);
          }
        case DetailMetadataItem.runtimeAndSeasons:
          if (item.type == 'Series' && item.childCount != null) {
            addText(l10n.seasonCount(item.childCount!));
          }

          if (item.type == 'Season') {
            final episodeCount = widget.viewModel.episodes.isNotEmpty
                ? widget.viewModel.episodes.length
                : (item.childCount ?? 0);

            if (episodeCount > 0) {
              addText(l10n.episodeCount(episodeCount));
            }
          }

          if (item.type == 'Episode') {
            final season = item.parentIndexNumber;
            final episode = item.indexNumber;

            if (season != null && episode != null) {
              addText(l10n.seasonEpisodeLabel(season, episode));
            }
          }

          if (runtime != null &&
              runtime > Duration.zero &&
              item.type != 'Series') {
            addText(formatRuntimeShort(runtime));

            if (item.type == 'Season') {
              addText(l10n.endsAt(_seasonEndTime(context, runtime)));
            }

            if ((item.type == 'Episode' || item.type == 'Movie') &&
                widget.showEndTime) {
              // Part way through, it ends when what is left of it does.
              final left = runtime - (item.playbackPosition ?? Duration.zero);
              addText(
                l10n.endsAt(
                  _seasonEndTime(
                    context,
                    left > Duration.zero ? left : runtime,
                  ),
                ),
              );
            }
          }
        default:
          break;
      }
    }

    return values;
  }

  Widget _badgeRow(
    BuildContext context, {
    required String? status,
    required String? upcomingText,
    required List<Widget> seerrPills,
    required double scale,
  }) {
    final badgeLabel = widget.badgeLabel;
    if (badgeLabel != null) return _labelBadge(badgeLabel, scale);
    final badges = <Widget>[];
    if (status != null) {
      badges.add(_statusBadge(context, status, scale));
    }
    if (upcomingText != null) {
      badges.add(_upcomingEpisodeBadge(context, upcomingText, scale));
    }
    for (var index = 0; index < seerrPills.length; index++) {
      badges.add(
        _NouveauBadgeEntrance(
          key: ValueKey<String>('nouveau-seerr-badge-$index'),
          child: seerrPills[index],
        ),
      );
    }
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < badges.length; i++) ...[
            if (i > 0) SizedBox(width: (9.0 * scale).clamp(8.0, 10.0)),
            badges[i],
          ],
        ],
      ),
    );
  }

  Widget _upcomingEpisodeBadge(BuildContext context, String text, double scale) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColorScheme.accent.withValues(alpha: 0.15),
        borderRadius: AppRadius.circular((6.0 * scale).clamp(5.0, 7.0)),
        border: Border.all(color: AppColorScheme.accent.withValues(alpha: 0.40)),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: (10.0 * scale).clamp(9.0, 11.0),
          vertical: (5.0 * scale).clamp(4.5, 6.0),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.event_available,
              size: (13.0 * scale).clamp(12.0, 14.0),
              color: AppColorScheme.accent,
            ),
            SizedBox(width: (4.0 * scale).clamp(3.0, 5.0)),
            Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColorScheme.accent,
                fontSize: (12.5 * scale).clamp(11.5, 13.5),
                fontWeight: FontWeight.w600,
                height: 1.0,
                letterSpacing: 0.1,
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _nouveauSeerrPills(
    BuildContext context,
    SeerrMediaDetailState state,
    double scale,
  ) {
    final l10n = AppLocalizations.of(context);

    return [
      for (final track in seerrStatusTracks(state, l10n))
        if (seerrStatusIsNoteworthy(track.$1))
          _nouveauSeerrPill(track.$1, track.$2, l10n, scale),
    ];
  }

  Widget _nouveauSeerrPill(
    SeerrQualityStatus track,
    String? qualityLabel,
    AppLocalizations l10n,
    double scale,
  ) {
    final text = qualityLabel == null
        ? seerrStatusLabel(track, l10n)
        : '$qualityLabel · ${seerrStatusLabel(track, l10n)}';

    final effectiveStatus = track.status > SeerrMediaStatus.unknown
        ? track.status
        : track.hasExistingRequest
        ? SeerrMediaStatus.processing
        : SeerrMediaStatus.unknown;

    final color = seerrStatusColor(effectiveStatus);

    final height = (30.0 * scale).clamp(27.0, 32.0);

    return Container(
      height: height,
      padding: EdgeInsets.symmetric(
        horizontal: (11.0 * scale).clamp(9.0, 12.0),
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        border: Border.fromBorderSide(
          ThemeRegistry.active.borders.chipBorder.copyWith(
            color: color.withValues(alpha: 0.90),
          ),
        ),
        borderRadius: AppRadius.circular((6.0 * scale).clamp(5.0, 7.0)),
      ),
      child: Center(
        child: Text(
          text,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.w600,
            fontSize: (13.0 * scale).clamp(11.5, 14.0),
            height: 1.0,
          ),
        ),
      ),
    );
  }

  double _statusBadgeHeight(double scale) => (30.0 * scale).clamp(27.0, 32.0);

  /// Plain text in the status pill's room, so swapping one for the other
  /// moves nothing.
  Widget _labelBadge(String label, double scale) {
    return SizedBox(
      height: _statusBadgeHeight(scale),
      child: Align(
        alignment: Alignment.centerLeft,
        widthFactor: 1,
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: AppColorScheme.onSurface,
            fontWeight: FontWeight.w600,
            fontSize: (17.0 * scale).clamp(15.0, 18.0),
            height: 1.0,
          ),
        ),
      ),
    );
  }

  Widget _statusBadge(BuildContext context, String status, double scale) {
    final l10n = AppLocalizations.of(context);

    final color = status == 'ended'
        ? const Color(0xFFB71C1C)
        : const Color(0xFF2E7D32);

    final label = status == 'ended' ? l10n.ended : l10n.continuing;

    return Container(
      height: _statusBadgeHeight(scale),
      padding: EdgeInsets.symmetric(
        horizontal: (11.0 * scale).clamp(9.0, 12.0),
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: AppRadius.circular((6.0 * scale).clamp(5.0, 7.0)),
      ),
      child: Center(
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            fontSize: (13.0 * scale).clamp(11.5, 14.0),
            height: 1.0,
          ),
        ),
      ),
    );
  }

}

class _NouveauBadgeEntrance extends StatefulWidget {
  final Widget child;

  const _NouveauBadgeEntrance({super.key, required this.child});

  @override
  State<_NouveauBadgeEntrance> createState() =>
      _NouveauBadgeEntranceState();
}

class _NouveauBadgeEntranceState extends State<_NouveauBadgeEntrance>
    with SingleTickerProviderStateMixin {
  static const Duration _duration = Duration(milliseconds: 220);

  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: _duration);

    final curved = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );

    _opacity = Tween<double>(begin: 0, end: 1).animate(curved);

    _slide = Tween<Offset>(
      begin: const Offset(0, 0.12),
      end: Offset.zero,
    ).animate(curved);

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}

class _NouveauOverview extends StatefulWidget {
  final String text;
  final int maxLines;
  final TextStyle style;
  final FocusNode focusNode;
  final ValueChanged<bool> onFocusableChanged;
  final TextAlign? textAlign;

  const _NouveauOverview({
    super.key,
    required this.text,
    required this.maxLines,
    required this.style,
    required this.focusNode,
    required this.onFocusableChanged,
    this.textAlign,
  });

  @override
  State<_NouveauOverview> createState() => _NouveauOverviewState();
}

class _NouveauOverviewState extends State<_NouveauOverview> {
  bool _focused = false;
  bool _hovered = false;
  bool? _lastReportedFocusable;

  bool _isOverflowing(BuildContext context, double maxWidth) {
    if (!maxWidth.isFinite || maxWidth <= 0) {
      return false;
    }

    final painter = TextPainter(
      text: TextSpan(text: widget.text, style: widget.style),
      maxLines: widget.maxLines,
      ellipsis: '…',
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
    )..layout(maxWidth: maxWidth);

    return painter.didExceedMaxLines;
  }

  void _reportFocusable(bool focusable) {
    if (_lastReportedFocusable == focusable) {
      return;
    }

    _lastReportedFocusable = focusable;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }

      widget.onFocusableChanged(focusable);
    });
  }

  void _setFocused(bool focused) {
    if (!mounted || _focused == focused) {
      return;
    }

    setState(() {
      _focused = focused;
    });
  }

  void _setHovered(bool hovered) {
    if (!mounted || _hovered == hovered) {
      return;
    }

    setState(() {
      _hovered = hovered;
    });
  }

  Future<void> _showFullOverview() async {
    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        final theme = Theme.of(dialogContext);
        final foreground = AppColorScheme.onSurface;
        final size = MediaQuery.sizeOf(dialogContext);

        return Dialog(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: 720,
              maxHeight: size.height * 0.72,
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(28, 18, 18, 28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Align(
                    alignment: Alignment.centerRight,
                    child: CloseButton(
                      onPressed: () {
                        Navigator.of(dialogContext).pop();
                      },
                    ),
                  ),
                  Flexible(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        widget.text,
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: foreground.withValues(alpha: 0.92),
                          height: 1.5,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final foreground = AppColorScheme.onSurface;

    return LayoutBuilder(
      builder: (context, constraints) {
        const horizontalPadding = 10.0;

        final textWidth = constraints.maxWidth.isFinite
            ? (constraints.maxWidth - horizontalPadding * 2)
                  .clamp(0.0, double.infinity)
                  .toDouble()
            : constraints.maxWidth;

        final overflowing = _isOverflowing(context, textWidth);

        _reportFocusable(overflowing);

        return Focus(
          focusNode: widget.focusNode,
          canRequestFocus: overflowing,
          skipTraversal: !overflowing,
          onFocusChange: _setFocused,
          onKeyEvent: (_, event) {
            if (!overflowing ||
                (event is! KeyDownEvent && event is! KeyRepeatEvent)) {
              return KeyEventResult.ignored;
            }

            final key = event.logicalKey;

            // Left leaves the page the same way the action buttons below do.
            // Right stays put, because the overview spans the column and there
            // is nothing to its right.
            if (key == LogicalKeyboardKey.arrowLeft) {
              return NavigationLayout.focusNavbar()
                  ? KeyEventResult.handled
                  : KeyEventResult.ignored;
            }

            if (key == LogicalKeyboardKey.arrowRight) {
              return KeyEventResult.handled;
            }

            if (event is KeyDownEvent &&
                (key == LogicalKeyboardKey.enter ||
                    key == LogicalKeyboardKey.select ||
                    key == LogicalKeyboardKey.space)) {
              _showFullOverview();

              return KeyEventResult.handled;
            }

            return KeyEventResult.ignored;
          },
          child: MouseRegion(
            cursor: overflowing ? SystemMouseCursors.click : MouseCursor.defer,
            onEnter: overflowing ? (_) => _setHovered(true) : null,
            onExit: overflowing ? (_) => _setHovered(false) : null,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: overflowing ? _showFullOverview : null,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  Text(
                    widget.text,
                    maxLines: widget.maxLines,
                    overflow: TextOverflow.ellipsis,
                    textAlign: widget.textAlign,
                    style: widget.style,
                  ),
                  if (_focused || _hovered)
                    Positioned.fill(
                      left: -10,
                      right: -10,
                      top: -7,
                      bottom: -7,
                      child: IgnorePointer(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: foreground.withValues(alpha: 0.92),
                              width: 1.5,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _NouveauBranding extends StatefulWidget {
  final String title;
  final String? logoUrl;
  final String? companionTitle;
  final TextStyle? titleStyle;
  final double maxWidth;
  final double maxHeight;
  final Alignment alignment;

  const _NouveauBranding({
    required this.title,
    required this.logoUrl,
    required this.companionTitle,
    required this.titleStyle,
    required this.maxWidth,
    required this.maxHeight,
    required this.alignment,
  });

  @override
  State<_NouveauBranding> createState() => _NouveauBrandingState();
}

class _NouveauBrandingState extends State<_NouveauBranding> {
  ImageStream? _stream;
  ImageStreamListener? _listener;
  String? _watchedUrl;

  bool _hasWatchedUrl = false;

  _NouveauBrandingMode _mode = _NouveauBrandingMode.pending;

  bool _animateLogo = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    _watchLogo();
  }

  @override
  void didUpdateWidget(covariant _NouveauBranding oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.logoUrl != oldWidget.logoUrl) {
      _watchLogo();
    }
  }

  void _watchLogo() {
    final url = widget.logoUrl;

    if (_hasWatchedUrl && url == _watchedUrl) {
      return;
    }

    _hasWatchedUrl = true;
    _watchedUrl = url;

    if (url == null || url.isEmpty) {
      _removeListener();

      _mode = _NouveauBrandingMode.fallback;
      _animateLogo = false;

      return;
    }

    _removeListener();

    _mode = _NouveauBrandingMode.pending;
    _animateLogo = false;

    final stream = offlineAwareImageProvider(
      url,
    ).resolve(createLocalImageConfiguration(context));

    var resolvingSynchronously = true;

    final listener = ImageStreamListener(
      (_, synchronousCall) {
        if (!mounted) {
          return;
        }

        if (synchronousCall) {
          _mode = _NouveauBrandingMode.logo;
          _animateLogo = false;

          return;
        }

        setState(() {
          _mode = _NouveauBrandingMode.logo;
          _animateLogo = true;
        });
      },
      onError: (_, _) {
        if (!mounted) {
          return;
        }

        if (resolvingSynchronously) {
          _mode = _NouveauBrandingMode.fallback;
          _animateLogo = false;

          return;
        }

        setState(() {
          _mode = _NouveauBrandingMode.fallback;
          _animateLogo = false;
        });
      },
    );

    stream.addListener(listener);

    resolvingSynchronously = false;

    _stream = stream;
    _listener = listener;
  }

  void _removeListener() {
    if (_stream != null && _listener != null) {
      _stream!.removeListener(_listener!);
    }

    _stream = null;
    _listener = null;
  }

  Widget _buildLogo() {
    final companionTitle = widget.companionTitle;

    if (companionTitle == null || companionTitle.trim().isEmpty) {
      return Align(
        alignment: widget.alignment,
        child: LogoView(
          imageUrl: widget.logoUrl,
          maxHeight: widget.maxHeight,
          maxWidth: widget.maxWidth,
        ),
      );
    }

    final logoWidth = widget.maxWidth * 0.42;
    final logoHeight = widget.maxHeight * 0.76;

    return Align(
      alignment: widget.alignment,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: logoWidth,
            height: widget.maxHeight,
            child: Align(
              alignment: widget.alignment,
              child: LogoView(
                imageUrl: widget.logoUrl,
                maxHeight: logoHeight,
                maxWidth: logoWidth,
              ),
            ),
          ),
          const SizedBox(width: 18),
          Flexible(
            child: Text(
              companionTitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: widget.titleStyle,
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _removeListener();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.maxHeight,
      width: widget.maxWidth,
      child: AnimatedSwitcher(
        duration: _animateLogo
            ? const Duration(milliseconds: 220)
            : Duration.zero,
        switchInCurve: Curves.linear,
        switchOutCurve: Curves.linear,
        transitionBuilder: (child, animation) {
          return FadeTransition(opacity: animation, child: child);
        },
        child: switch (_mode) {
          _NouveauBrandingMode.logo => KeyedSubtree(
            key: const ValueKey('nouveau-logo'),
            child: _buildLogo(),
          ),
          _NouveauBrandingMode.fallback => Align(
            key: const ValueKey('nouveau-title'),
            alignment: widget.alignment,
            child: Text(
              widget.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: widget.titleStyle,
            ),
          ),
          _NouveauBrandingMode.pending => const SizedBox(
            key: ValueKey('nouveau-branding-pending'),
          ),
        },
      ),
    );
  }
}

enum _NouveauBrandingMode { pending, logo, fallback }
