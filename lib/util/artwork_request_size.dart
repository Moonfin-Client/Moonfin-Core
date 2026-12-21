/// The one place the size to ask the server for is worked out.
///
/// The URL is the disk cache key and the server encodes one file per size it
/// is asked for, so every screen that asks for the same poster at a slightly
/// different width costs a server encode, a download and a cache file of its
/// own. Rounding up in coarse steps means a poster is asked for at one of a
/// handful of widths across the whole app, and a card that grows a few
/// points under a different layout still hits the file already on disk.
library;

import 'platform_detection.dart';
import 'tv_ui_scale.dart';

/// Server requests and decodes both stop scaling here, so a phone that
/// reports 3 asks for and decodes the same 2x image.
const maxArtworkDevicePixelRatio = 2.0;

/// The cap on a TV. TvUiScale lays every TV out on a [kTvDesignWidth] canvas
/// and raises the density to match, so a 4K panel reports about 3.34 and the
/// phone cap would ask for artwork at 60% of the pixels it covers. This lets
/// a 4K panel get the pixels it paints and stops there.
const maxTvArtworkDevicePixelRatio = 3840 / kTvDesignWidth;

/// The highest density artwork scales with on this device: the TV cap on a
/// TV, the phone cap everywhere else. Fixed pixel ceilings that were written
/// for the 2x cap scale with this, so they only grow on a TV.
/// [isTv] defaults to [PlatformDetection.isTV].
double artworkDevicePixelRatioCap({bool? isTv}) =>
    (isTv ?? PlatformDetection.isTV)
    ? maxTvArtworkDevicePixelRatio
    : maxArtworkDevicePixelRatio;

/// [devicePixelRatio] clamped to what artwork requests and decodes scale
/// with on this device. [isTv] defaults to [PlatformDetection.isTV].
double artworkDevicePixelRatio(double devicePixelRatio, {bool? isTv}) =>
    devicePixelRatio.clamp(1.0, artworkDevicePixelRatioCap(isTv: isTv));

/// A pixel ceiling written for the 2x cap ([at2x]), scaled to this display.
/// Stays at [at2x] up to 2x, so phones and 1080p TVs (about 1.67x) keep the
/// old ceiling, and grows only past 2x, up to the TV cap on a 4K TV.
int artworkCeiling(int at2x, double devicePixelRatio, {bool? isTv}) {
  final dpr = artworkDevicePixelRatio(devicePixelRatio, isTv: isTv);
  return (at2x / 2 * (dpr < 2.0 ? 2.0 : dpr)).round();
}

/// [logical] points as pixels on this display, rounded up so nothing painted
/// at this size is ever stretched.
int artworkPhysicalPixels(
  double logical,
  double devicePixelRatio, {
  bool? isTv,
}) {
  final dpr = artworkDevicePixelRatio(devicePixelRatio, isTv: isTv);
  return (logical * dpr).ceil();
}

/// The shape of the box the artwork fills, which picks the step.
enum ArtworkShape {
  /// Two by three posters and square covers. Step 140: 140, 280, 420, 560,
  /// 700, 840.
  poster(140),

  /// Sixteen by nine thumbs, banners and backdrops. Step 240: 240, 480, 720,
  /// 960, 1200, 1440, 1680, 1920.
  landscape(240);

  const ArtworkShape(this.step);

  /// The request widths climb in multiples of this. Both steps are multiples
  /// of the twenty pixel decode step, so the decode is never wider than the
  /// request and the decoder is never asked to upscale.
  final int step;

  /// The shape for a card of this aspect ratio, width over height.
  static ArtworkShape forAspectRatio(double aspectRatio) =>
      aspectRatio > 1.2 ? landscape : poster;
}

/// The width to ask the server for so artwork covers [logicalWidth] points
/// at this display's density, rounded up to the next step for [shape].
int artworkRequestWidth(
  double logicalWidth,
  double devicePixelRatio,
  ArtworkShape shape, {
  bool? isTv,
}) {
  final pixels = artworkPhysicalPixels(
    logicalWidth,
    devicePixelRatio,
    isTv: isTv,
  );
  if (pixels <= 0) return shape.step;
  return ((pixels + shape.step - 1) ~/ shape.step) * shape.step;
}

/// Whether media bar backdrops can follow a wide window here: a desktop not
/// laid out as a TV, whose image cache has room for slides that size.
bool get isBackdropDesktop =>
    PlatformDetection.isDesktop && !PlatformDetection.isTV;

/// The widest a backdrop that fills the screen is asked for and decoded. It's
/// the 1920 all other artwork stops at, except on a desktop, where a wide or 4K
/// monitor paints far more.
int get screenBackdropMaxWidth => isBackdropDesktop ? 2560 : 1920;

/// The width to ask for a backdrop that fills a screen [physicalWidth] pixels
/// wide, in landscape steps from 1280 up to [screenBackdropMaxWidth].
int screenBackdropRequestWidth(double physicalWidth) => artworkRequestWidth(
  physicalWidth,
  1,
  ArtworkShape.landscape,
).clamp(1280, screenBackdropMaxWidth);
