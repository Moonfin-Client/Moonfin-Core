import '../../../../data/models/aggregated_item.dart';
import '../../../../data/services/seerr/seerr_api_models.dart';
import '../../../../data/viewmodels/seerr_media_detail_view_model.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../util/date_format_util.dart';
import '../../../widgets/seerr/seerr_status_pill.dart';

// ---- Person -----------------------------------------------------------------

/// The episodes in [filmography] whose show the person isn't credited on as
/// a whole: their guest appearances.
List<AggregatedItem> marqueeGuestEpisodes(List<AggregatedItem> filmography) {
  final shows = {
    for (final i in filmography)
      if (i.type == 'Series') i.id,
  };
  return [
    for (final i in filmography)
      if (i.type == 'Episode' && !shows.contains(i.seriesId)) i,
  ];
}

/// A person's Seerr credits of [mediaType] ('movie' or 'tv') that the
/// library doesn't hold in full: the library's own rows already show the
/// rest.
List<SeerrDiscoverItem> marqueeSeerrCredits(
  List<SeerrDiscoverItem> credits, {
  required String mediaType,
}) => [
  for (final c in credits)
    if (c.mediaType == mediaType &&
        c.mediaInfo?.status != SeerrMediaStatus.available)
      c,
];

/// The line under a person's name: born, died or age, birthplace. Null with
/// none of them.
String? marqueePersonLine(
  AggregatedItem person,
  AppLocalizations l10n, {
  required String locale,
  required bool birthplace,
  DateTime? now,
}) {
  String format(DateTime d) => formatMediumDate(d, locale: locale);
  final birth = person.premiereDate;
  final death = person.endDate;
  final place = birthplace
      ? person.productionLocations.firstOrNull?.trim()
      : null;
  final age = birth == null || death != null
      ? null
      : _ageAt(birth, now ?? DateTime.now());
  final parts = [
    if (birth != null) l10n.born(format(birth)),
    if (death != null) l10n.died(format(death)),
    if (age != null && age > 0) l10n.age(age),
    if (place != null && place.isNotEmpty) place,
  ];
  return parts.isEmpty ? null : parts.join(' · ');
}

/// Under a title on a person's page: their role in it and its year
/// ("Walter White · 2008"). Null with neither.
String? marqueeRoleLine(AggregatedItem title) {
  final role = title.personRole?.trim();
  final parts = [
    if (role != null && role.isNotEmpty) role,
    if (title.productionYear case final year?) '$year',
  ];
  return parts.isEmpty ? null : parts.join(' · ');
}

int _ageAt(DateTime birth, DateTime at) {
  var age = at.year - birth.year;
  if (at.month < birth.month ||
      (at.month == birth.month && at.day < birth.day)) {
    age--;
  }
  return age;
}

// ---- Seerr-only titles ------------------------------------------------------

/// The track a Seerr title's status speaks for: the 4K one when only it has
/// a request, else HD.
SeerrQualityStatus _track(SeerrMediaDetailState state) =>
    state.uhd.hasExistingRequest && !state.hd.hasExistingRequest
    ? state.uhd
    : state.hd;

/// What a title not in the library says where a library title shows its
/// file: "Not in your library · Requested Nov 28 · Pending". With [pills]
/// the Seerr pill sits there instead, so the line keeps only the date.
List<String> marqueeSeerrStatusParts(
  SeerrMediaDetailState state,
  AppLocalizations l10n, {
  required String locale,
  bool pills = false,
}) {
  final track = _track(state);
  final request =
      track.activeRequests.firstOrNull ?? track.requests.firstOrNull;
  final asked = DateTime.tryParse(request?.createdAt ?? '')?.toLocal();
  final status = seerrStatusLabel(track, l10n);
  return [
    if (!pills) l10n.marqueeNotInLibrary,
    if (asked != null)
      l10n.marqueeRequestedOn(formatShortDate(asked, locale: locale)),
    // "Not requested" says nothing the Request button doesn't.
    if (!pills && status != l10n.notRequestedStatus) status,
  ];
}

/// The ticket's stub on a title not in the library: the quality asked for
/// ("HD", "4K") once requested, else null for the runtime.
String? marqueeSeerrStub(SeerrMediaDetailState? state, AppLocalizations l10n) {
  if (state == null) return null;
  // The same track as the status line, so both name one request.
  final track = _track(state);
  if (!track.hasExistingRequest) return null;
  return identical(track, state.uhd) ? l10n.uhd4k : 'HD';
}

/// Whether [item] isn't out yet, so its kicker says "Coming soon".
bool marqueeComingSoon(AggregatedItem item, {DateTime? now}) {
  final date = item.premiereDate;
  return date != null && date.isAfter(now ?? DateTime.now());
}
