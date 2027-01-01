import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/l10n/app_localizations_en.dart';
import 'package:moonfin/util/time_left_label.dart';

void main() {
  const second = 10000000;
  const minute = 60 * second;

  String? label({int? runtime, int? position}) => timeLeftLabel(
    AppLocalizationsEn(),
    AggregatedItem(
      id: 'i',
      serverId: 's',
      rawData: {
        'Type': 'Movie',
        'RunTimeTicks': ?runtime,
        'UserData': {'PlaybackPositionTicks': ?position},
      },
    ),
  );

  test('counts down from the runtime, rounding the last minute up', () {
    expect(label(runtime: 45 * minute, position: 22 * minute), '23m left');
    expect(label(runtime: 150 * minute, position: 30 * minute), '2h left');
    expect(label(runtime: 150 * minute, position: 85 * minute), '1h 5m left');
    expect(
      label(runtime: 45 * minute, position: 45 * minute - 10 * second),
      '1m left',
    );
    // Part of a second still counts as time left.
    expect(
      label(runtime: 45 * minute, position: 44 * minute - second ~/ 2),
      '2m left',
    );
    expect(
      label(runtime: 45 * minute, position: 44 * minute),
      '1m left',
    );
    expect(
      label(runtime: 45 * minute, position: 45 * minute - second ~/ 2),
      '1m left',
    );
  });

  test('has nothing to say without a resume point or a runtime', () {
    expect(label(runtime: 45 * minute), isNull);
    expect(label(runtime: 45 * minute, position: 0), isNull);
    expect(label(runtime: 45 * minute, position: 45 * minute), isNull);
    expect(label(position: 10 * minute), isNull);
    expect(label(runtime: 0, position: 10 * minute), isNull);
  });

  test('goes ahead of the rest of a card line', () {
    expect(withTimeLeft('S2:E4 - Title', '23m left'), '23m left • S2:E4 - Title');
    expect(withTimeLeft('', '23m left'), '23m left');
    expect(withTimeLeft(null, '23m left'), '23m left');
    expect(withTimeLeft('S2:E4 - Title', null), 'S2:E4 - Title');
  });
}
