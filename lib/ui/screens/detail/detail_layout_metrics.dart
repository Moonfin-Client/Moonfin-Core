/// The geometry the detail screens and their loading skeleton both depend on.
///
/// The skeleton has to land where the content will land, so anything deciding
/// a hero inset, a poster size or which form factor a style draws for belongs
/// here rather than in one of the two and copied into the other.
///
/// The helpers that read a preference take an optional one, because the
/// skeleton can be built before any is registered and they fall back to the
/// defaults rather than throwing.
library;

import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../../../preference/preference_constants.dart';
import '../../../preference/user_preferences.dart';
import '../../../util/platform_detection.dart';
import '../../widgets/top_toolbar.dart';
import 'nouveau/shared/nouveau_spacing.dart';

const double _kCompactBreakpoint = 600.0;

UserPreferences? _resolvePrefs(UserPreferences? prefs) =>
    prefs ??
    (GetIt.instance.isRegistered<UserPreferences>()
        ? GetIt.instance<UserPreferences>()
        : null);

double detailDesktopScale({UserPreferences? prefs}) =>
    _resolvePrefs(prefs)?.get(UserPreferences.desktopUiScale).scaleFactor ??
    1.0;

/// Cards on a details page never grow on focus, whatever the card focus
/// expansion setting says. Home, the libraries, search and Seerr still follow
/// it.
const bool detailCardFocusExpansion = false;

/// The room a details row leaves above and below its cards. Cards there never
/// grow, so it only has to fit the focus ring around them.
const double detailRowRingRoom = 5;

/// The gap between a details row's heading and the ring room over its cards,
/// the same as Home leaves under a row title with focus expansion off.
const double detailRowHeadingGap = 8;

/// The gap between one row of a details page and the next row's heading, the
/// same in every style.
double detailRowGap({required bool landscape}) => landscape ? 28 : 22;

/// A bottom navbar leaves the hero as much room as a left one does, so the
/// three way preference collapses to the one question the layouts ask.
bool _navbarIsTop({UserPreferences? prefs}) =>
    (_resolvePrefs(prefs)?.get(UserPreferences.navbarPosition) ??
        NavbarPosition.top) ==
    NavbarPosition.top;

bool detailIsCompact(BuildContext context) =>
    !PlatformDetection.isTV &&
    (PlatformDetection.useMobileUi ||
        MediaQuery.sizeOf(context).width < _kCompactBreakpoint);

/// Whether the Classic style draws its two column header. A phone held
/// sideways gets the desktop header once it's wide enough to fit one.
bool useDesktopDetailLayout(BuildContext context) {
  final size = MediaQuery.sizeOf(context);
  final isLandscape = size.width > size.height;
  return !detailIsCompact(context) ||
      (PlatformDetection.useMobileUi && isLandscape && size.width >= 700);
}

/// Whether Modern and Spotlight draw their landscape layout. Both treat a TV
/// and a desktop as landscape whatever the window shape says, so this isn't
/// the same question as `width > height`.
bool detailUsesLandscapeLayout(BuildContext context) =>
    PlatformDetection.isTV ||
    PlatformDetection.useDesktopUi ||
    MediaQuery.orientationOf(context) == Orientation.landscape;

/// A phone held upright can show the whole backdrop under the toolbar, fading
/// into the page below it, instead of zooming it to fill the screen. On a
/// phone shaped screen that picture ends about where the title starts.
class DetailBackdropFit extends StatelessWidget {
  final Widget child;
  final UserPreferences prefs;

  /// Overrides this screen's shape and the saved setting, for the settings
  /// preview, which always draws a phone upright and may be trying a value.
  final bool? fits;

  const DetailBackdropFit({
    super.key,
    required this.child,
    required this.prefs,
    this.fits,
  });

  // Eased stops, so the picture melts into the page rather than ending on a line
  static const _fade = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0x00FFFFFF),
      Color(0xFFFFFFFF),
      Color(0xFFFFFFFF),
      Color(0xD9FFFFFF),
      Color(0x80FFFFFF),
      Color(0x26FFFFFF),
      Color(0x00FFFFFF),
    ],
    stops: [0, 0.15, 0.6, 0.68, 0.8, 0.92, 1.0],
  );

  @override
  Widget build(BuildContext context) {
    final fits =
        this.fits ??
        (PlatformDetection.useMobileUi &&
            !detailUsesLandscapeLayout(context) &&
            prefs.get(UserPreferences.detailsBackdropSize) ==
                UserPreferences.detailsBackdropFit);
    if (!fits) return child;
    return Padding(
      padding: EdgeInsets.only(
        top: MediaQuery.paddingOf(context).top +
            TopToolbar.baseHeightFor(context),
      ),
      child: Align(
        alignment: Alignment.topCenter,
        child: AspectRatio(
          aspectRatio: 16 / 9,
          child: ShaderMask(
            blendMode: BlendMode.dstIn,
            shaderCallback: _fade.createShader,
            child: child,
          ),
        ),
      ),
    );
  }
}

/// The Classic poster, which is the only detail style that has one.
Size classicDetailPosterSize(BuildContext context, {UserPreferences? prefs}) {
  if (!useDesktopDetailLayout(context)) {
    return const Size(120, 180);
  }
  final scale = detailDesktopScale(prefs: prefs);
  return Size(165.0 * scale, 248.0 * scale);
}

/// The gap Modern and Spotlight portrait reserve above the hero so the
/// backdrop shows through the top of the page.
double detailPortraitBackdropGap(Size size, double topInset) =>
    size.height * 0.26 + topInset;

double nouveauHeroScale(Size size) {
  if (size.height > size.width) {
    return (size.width / 430.0).clamp(0.84, 1.0);
  }
  return (size.width / 1920.0).clamp(0.90, 1.08);
}

/// How far down the Nouveau landscape hero starts.
///
/// The designed inset is a share of a desktop screen, so on a 540 tall TV it
/// takes a third of the viewport and leaves the action row no room. Cap it at
/// a fifth of the screen, with the toolbar it sits under as the floor. Taller
/// screens keep the inset they had.
double nouveauHeroTop(BuildContext context, {UserPreferences? prefs}) {
  final navbarIsTop = _navbarIsTop(prefs: prefs);

  final size = MediaQuery.sizeOf(context);
  final scale = nouveauHeroScale(size);

  final designed = navbarIsTop
      ? (212.0 * scale).clamp(190.0, 232.0)
      : (152.0 * scale).clamp(136.0, 166.0);

  return math.min(
    designed,
    math.max(
      navbarIsTop ? TopToolbar.baseHeightFor(context) : 0.0,
      size.height * 0.20,
    ),
  );
}

/// The Nouveau portrait hero is a tall box with its text pinned to the bottom,
/// so the backdrop fills everything above it. A tablet gives it more room than
/// a phone.
double nouveauHeroMinHeight(Size size) {
  final isPhonePortrait = size.height > size.width && size.width < 600;
  return isPhonePortrait
      ? (size.height * 0.60).clamp(500.0, 610.0)
      : (size.height * 0.74).clamp(560.0, 720.0);
}

/// The horizontal inset either side of the Nouveau landscape hero.
double nouveauHorizontalInset(Size size) => PlatformDetection.isTV
    ? 56.0
    : (size.width * 0.046).clamp(56.0, 96.0);

/// The Stage poster's width. Beside the details it takes a share of the
/// screen's height, and above them on a phone a share of its width.
double stagePosterWidth(Size size, {required bool landscape}) => landscape
    ? (size.height * 0.36).clamp(140.0, 300.0)
    : (size.width * 0.46).clamp(150.0, 230.0);

/// How far the Stage page sits in from the leading edge. A left sidebar takes
/// more room than a toolbar along the top.
double stageLeadingInset(
  BuildContext context, {
  required bool landscape,
  UserPreferences? prefs,
}) {
  if (!landscape) return detailIsCompact(context) ? 20.0 : 36.0;
  final sidebar =
      _resolvePrefs(prefs)?.get(UserPreferences.navbarPosition) ==
      NavbarPosition.left;
  return sidebar ? 120.0 : 48.0;
}

/// Where the Stage page starts, clear of the toolbar.
double stageTopInset(BuildContext context) =>
    MediaQuery.paddingOf(context).top + TopToolbar.baseHeightFor(context) + 8;

/// How tall the Premiere backdrop is. It fills the first screen of a TV or
/// a desktop, and the top of a phone's.
double premiereHeroHeight(Size size, {required bool landscape}) => landscape
    ? size.height
    : (size.height * 0.62).clamp(360.0, 640.0);

/// The Minimalist episode rail.
///
/// The rail owns the bottom of the screen, so its card is a share of the room
/// it has rather than a fixed size. The peek is deliberate: half a card at the
/// edge is what says the row runs on past it.
const minimalistEpisodeRail = NouveauRailMetrics(
  gap: 20,
  preferredWidth: 266,
  minWidth: 170,
  maxWidth: 340,
  peek: 0.35,
);

/// The same rail on a phone or a portrait tablet.
const minimalistEpisodeRailCompact = NouveauRailMetrics(
  gap: 14,
  preferredWidth: 150,
  minWidth: 120,
  maxWidth: 200,
  peek: 0.30,
);

/// The compact rail when its cards carry two lines of description, as on
/// Stage, Premiere and the tree. A phone shows one card and the start of the
/// next rather than two too narrow to read.
const describedEpisodeRailCompact = NouveauRailMetrics(
  gap: 14,
  preferredWidth: 180,
  minWidth: 150,
  maxWidth: 260,
  peek: 0.30,
);

/// The narrowest a still is worth drawing at, when a height budget is tight
/// enough to push the card below the rail's own minimum.
const double _kFloorCardWidth = 120;

NouveauRailMetrics _scaledRail(NouveauRailMetrics metrics, double scale) =>
    scale == 1.0
    ? metrics
    : NouveauRailMetrics(
        gap: metrics.gap,
        preferredWidth: metrics.preferredWidth * scale,
        minWidth: metrics.minWidth * scale,
        maxWidth: metrics.maxWidth * scale,
        peek: metrics.peek,
        minVisibleItems: metrics.minVisibleItems,
      );

double minimalistEpisodeRailGap({required bool landscape}) =>
    landscape ? minimalistEpisodeRail.gap : minimalistEpisodeRailCompact.gap;

/// The width of one card in the Minimalist episode rail, given the width the
/// rail has to fill and, where the room below is fixed, the height its still
/// may take.
///
/// The user's scale goes into the card sizes rather than the answer, so the
/// step that works out how many cards fit still sees the size a card is meant
/// to be. The result is whole points because the focus row steps the rail by a
/// width the caller promises, and a card painting a fraction wider than it
/// declared walks the row out of step with its own arithmetic.
double minimalistEpisodeCardWidth(
  double availableWidth, {
  required bool landscape,
  double? maxStillHeight,
  UserPreferences? prefs,
  bool descriptions = false,
}) {
  final metrics = _scaledRail(
    landscape
        ? minimalistEpisodeRail
        : descriptions
        ? describedEpisodeRailCompact
        : minimalistEpisodeRailCompact,
    detailDesktopScale(prefs: prefs),
  );
  final wanted = metrics.itemWidth(availableWidth);
  if (maxStillHeight == null || !maxStillHeight.isFinite) {
    return wanted.roundToDouble();
  }
  // The floor stays put rather than rising with the user's scale, or it would
  // push the card back up through the height it was just brought down to fit.
  final fromBudget = math.max(maxStillHeight * 16 / 9, _kFloorCardWidth);
  return math
      .min(wanted, fromBudget)
      .clamp(_kFloorCardWidth, metrics.maxWidth)
      .roundToDouble();
}
