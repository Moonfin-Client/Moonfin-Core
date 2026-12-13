import '../../../data/models/aggregated_item.dart';
import '../../../l10n/app_localizations.dart';
import '../../../util/date_format_util.dart';

/// A person's dates for the line under their name: when they were born,
/// then when they died or else how old they are. Empty with neither date.
List<String> personDateParts(
  AggregatedItem person,
  AppLocalizations l10n, {
  required String locale,
  DateTime? now,
}) {
  String format(DateTime d) => formatMediumDate(d, locale: locale);
  final birth = person.premiereDate;
  final death = person.endDate;
  final age = birth == null || death != null
      ? null
      : _ageAt(birth, now ?? DateTime.now());
  return [
    if (birth != null) l10n.born(format(birth)),
    if (death != null) l10n.died(format(death)),
    if (age != null && age > 0) l10n.age(age),
  ];
}

/// Whole years from [birth] to [at].
int _ageAt(DateTime birth, DateTime at) {
  var age = at.year - birth.year;
  if (at.month < birth.month ||
      (at.month == birth.month && at.day < birth.day)) {
    age--;
  }
  return age;
}
