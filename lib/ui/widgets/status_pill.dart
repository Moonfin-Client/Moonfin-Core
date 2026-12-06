import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../l10n/app_localizations.dart';

/// A status beside a line of text: a series' status, a Seerr status, the
/// next episode. One look and one size everywhere it shows up: a solid
/// rounded pill.
class StatusPill extends StatelessWidget {
  const StatusPill({
    super.key,
    required this.label,
    required this.color,
    this.fontSize = size,
    this.icon,
  });

  /// One size for every pill, whatever the text around it.
  static const double size = AppTypography.fontSizeXs;

  final String label;
  final Color color;

  /// Drawn before the label, in the label's colour.
  final IconData? icon;

  /// [size], times the UI scale on a screen that scales everything by it.
  /// Padding and corners follow it.
  final double fontSize;

  /// Black or white, whichever has more contrast with [fill]. Contrast with
  /// black is (L + 0.05) / 0.05 and with white 1.05 / (L + 0.05), so black
  /// wins once (L + 0.05)² reaches 0.0525. Flutter's brightness estimate
  /// put white on slate, grey, red and the accent, below 4.5:1.
  static Color textOn(Color fill) {
    final l = fill.computeLuminance();
    return (l + 0.05) * (l + 0.05) >= 0.0525
        ? AppColors.black
        : AppColors.white;
  }

  @override
  Widget build(BuildContext context) {
    final textColor = textOn(color);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: fontSize * 0.6,
        vertical: fontSize * 0.2,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: AppRadius.circular(fontSize * 0.4),
      ),
      // One text, icon included, so a long label still ends in an ellipsis
      // and the pill works in a Row that gives it no width limit.
      child: Text.rich(
        TextSpan(
          children: [
            if (icon != null)
              WidgetSpan(
                alignment: PlaceholderAlignment.middle,
                child: Padding(
                  padding: EdgeInsets.only(right: fontSize * 0.35),
                  child: Icon(icon, size: fontSize * 1.15, color: textColor),
                ),
              ),
            TextSpan(text: label),
          ],
        ),
        maxLines: 1,
        softWrap: false,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: textColor,
          fontSize: fontSize,
          fontWeight: FontWeight.w700,
          letterSpacing: fontSize * 0.05,
          height: 1.2,
        ),
      ),
    );
  }
}

/// A series' status as the server names it.
enum SeriesStatus {
  continuing,
  ended,
  unreleased;

  /// The server's value, read case-insensitively. Anything it doesn't name
  /// is still airing. Null when there is none.
  static SeriesStatus? of(String? raw) {
    final value = raw?.trim().toLowerCase();
    if (value == null || value.isEmpty) return null;
    return switch (value) {
      'ended' => ended,
      'unreleased' => unreleased,
      _ => continuing,
    };
  }

  String label(AppLocalizations l10n) => switch (this) {
    continuing => l10n.continuing,
    ended => l10n.ended,
    unreleased => l10n.seriesStatusUnreleased,
  };

  Color get color => switch (this) {
    continuing => AppColors.seriesContinuing,
    // Neutral: a show that ended isn't a problem.
    ended => AppColors.seriesEnded,
    unreleased => AppColorScheme.statusPending,
  };
}

/// A series' status, as a [StatusPill]. Nothing when the server gives none.
class SeriesStatusPill extends StatelessWidget {
  const SeriesStatusPill({
    super.key,
    required this.status,
    this.fontSize = StatusPill.size,
  });

  /// The server's value, such as "Continuing".
  final String? status;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final known = SeriesStatus.of(status);
    if (known == null) return const SizedBox.shrink();
    return StatusPill(
      label: known.label(AppLocalizations.of(context)),
      color: known.color,
      fontSize: fontSize,
    );
  }
}
