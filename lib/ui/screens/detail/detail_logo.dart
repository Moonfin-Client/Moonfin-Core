import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:server_core/server_core.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../preference/detail_section_layout.dart';
import '../../widgets/logo_view.dart';

/// The logo to draw for [item]'s title, or null when it has none or the
/// viewer hid logos. An item whose type is in [seriesLogoFor] borrows its
/// show's logo when it has none of its own.
({String id, String tag})? detailLogoRef(
  AggregatedItem item,
  DetailSectionVisibility sections, {
  Set<String> seriesLogoFor = const {'Episode', 'Season'},
}) {
  if (!sections.shows(DetailSection.logo)) return null;
  if (item.logoImageTag case final tag?) return (id: item.id, tag: tag);
  if (!seriesLogoFor.contains(item.type)) return null;
  final tag = item.seriesLogoImageTag;
  final id = item.seriesId;
  if (tag == null || id == null || id.isEmpty) return null;
  return (id: id, tag: tag);
}

/// The address of [logo], or null when there's none.
String? detailLogoUrl(
  ImageApi imageApi,
  ({String id, String tag})? logo, {
  required int maxWidth,
}) => logo == null
    ? null
    : imageApi.getLogoImageUrl(logo.id, maxWidth: maxWidth, tag: logo.tag);

/// A logo with the widgets of its version [badge] after it, if there is one.
/// On a narrow phone the logo or its title leaves room to read the badge.
class LogoWithBadge extends StatelessWidget {
  final LogoView logo;
  final List<Widget> badge;

  const LogoWithBadge({super.key, required this.logo, required this.badge});

  static const _badgeRoom = 96.0;

  @override
  Widget build(BuildContext context) {
    if (badge.isEmpty) return logo;
    return LayoutBuilder(
      builder: (context, constraints) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: math.min(
                logo.maxWidth,
                constraints.maxWidth - _badgeRoom,
              ),
            ),
            child: logo,
          ),
          ...badge,
        ],
      ),
    );
  }
}
