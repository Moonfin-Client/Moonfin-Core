import 'package:flutter_test/flutter_test.dart';
import 'package:jellyfin_preference/jellyfin_preference.dart';
import 'package:moonfin/data/models/aggregated_item.dart';
import 'package:moonfin/preference/detail_section_layout.dart';
import 'package:moonfin/preference/user_preferences.dart';
import 'package:moonfin/util/overview_text.dart';
import 'package:shared_preferences/shared_preferences.dart';

AggregatedItem _item(String type, {String? overview, String? tagline}) =>
    AggregatedItem(
      id: 'x',
      serverId: 's',
      rawData: {
        'Id': 'x',
        'Name': 'X',
        'Type': type,
        'Overview': ?overview,
        'Taglines': [?tagline],
      },
    );

void main() {
  late UserPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final store = PreferenceStore();
    await store.init();
    prefs = UserPreferences(store);
  });

  group('detailOverview', () {
    test('cleans the markup out of the text', () {
      expect(
        detailOverview(
          _item('Movie', overview: '<p>A <b>bold</b> plan.</p>'),
          prefs,
        ),
        'A bold plan.',
      );
    });

    test('an empty overview is none', () {
      expect(detailOverview(_item('Movie', overview: '  '), prefs), isNull);
      expect(detailOverview(_item('Movie'), prefs), isNull);
    });

    test(
      "an episode the viewer hid has none, unless it's from Seerr",
      () async {
        await prefs.set(
          UserPreferences.hideDetailsMediaDescriptionEpisode,
          true,
        );
        final episode = _item('Episode', overview: 'Spoilers.');
        expect(detailOverview(episode, prefs), isNull);
        expect(detailOverview(episode, prefs, isSeerr: true), 'Spoilers.');
        expect(
          detailOverview(_item('Series', overview: 'A show.'), prefs),
          'A show.',
        );
      },
    );
  });

  group('detailTagline', () {
    test('trims the tagline', () {
      expect(
        detailTagline(
          _item('Movie', tagline: '  Run.  '),
          DetailSectionVisibility.all,
        ),
        'Run.',
      );
    });

    test('a blank or missing tagline is none', () {
      expect(
        detailTagline(
          _item('Movie', tagline: ' '),
          DetailSectionVisibility.all,
        ),
        isNull,
      );
      expect(
        detailTagline(_item('Movie'), DetailSectionVisibility.all),
        isNull,
      );
    });

    test('none while the Tagline section is off', () {
      expect(
        detailTagline(
          _item('Movie', tagline: 'Run.'),
          DetailSectionVisibility({DetailSection.tagline.id}),
        ),
        isNull,
      );
    });
  });

  group('detailBiography', () {
    test('cleans the markup out of the text', () {
      expect(
        detailBiography(
          _item('Person', overview: '<p>Born in <i>Ohio</i> &amp; raised.</p>'),
          DetailSectionVisibility.all,
        ),
        'Born in Ohio & raised.',
      );
    });

    test('none when blank or while the Biography section is off', () {
      expect(
        detailBiography(
          _item('Person', overview: ' <br> '),
          DetailSectionVisibility.all,
        ),
        isNull,
      );
      expect(
        detailBiography(
          _item('Person', overview: 'A life.'),
          DetailSectionVisibility({DetailSection.biography.id}),
        ),
        isNull,
      );
    });
  });
}
