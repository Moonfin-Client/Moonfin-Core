import 'package:flutter/material.dart';
import 'package:moonfin_design/moonfin_design.dart';

import '../../widgets/status_pill.dart';

/// The next air date pill on a details screen, in the accent colour.
class UpcomingEpisodeBadge extends StatelessWidget {
  const UpcomingEpisodeBadge({
    super.key,
    required this.text,
    this.fontSize = StatusPill.size,
  });

  final String text;

  final double fontSize;

  @override
  Widget build(BuildContext context) => StatusPill(
    label: text,
    color: AppColorScheme.accent,
    fontSize: fontSize,
    icon: Icons.event_available,
  );
}
