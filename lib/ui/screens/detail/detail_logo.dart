import 'package:server_core/server_core.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../preference/detail_section_layout.dart';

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
