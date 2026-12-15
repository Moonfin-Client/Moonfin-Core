import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/l10n/app_localizations.dart';
import 'package:moonfin/ui/screens/detail/person_dates.dart';

AggregatedItem _person(Map<String, dynamic> raw) =>
    AggregatedItem(id: 'p', serverId: 's', rawData: raw);

void main() {
  setUpAll(() => initializeDateFormatting('de'));

  final de = lookupAppLocalizations(const Locale('de'));

  test('a living person gets a German birth date and their age', () {
    final living = _person({'PremiereDate': '1956-03-07T00:00:00Z'});
    expect(
      personDateParts(living, de, locale: 'de', now: DateTime(2026, 3, 7)),
      ['Geboren: 7. März 1956', 'Alter: 70'],
    );
    // A day before the birthday, they're still a year younger.
    expect(
      personDateParts(living, de, locale: 'de', now: DateTime(2026, 3, 6)),
      ['Geboren: 7. März 1956', 'Alter: 69'],
    );
  });

  test('a person who died gets both dates and no age', () {
    final gone = _person({
      'PremiereDate': '1924-04-03T00:00:00Z',
      'EndDate': '2004-07-01T00:00:00Z',
    });
    expect(personDateParts(gone, de, locale: 'de'), [
      'Geboren: 3. Apr. 1924',
      'Verstorben: 1. Juli 2004',
    ]);
  });

  test('a person with no dates gets nothing', () {
    expect(personDateParts(_person(const {}), de, locale: 'de'), isEmpty);
  });
}
