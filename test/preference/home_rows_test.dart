import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/preference/home_rows.dart';
import 'package:moonfin/preference/home_section_config.dart';
import 'package:moonfin/preference/preference_constants.dart';

void main() {
  const modern = HomeRowsSettings(
    allType: HomeRowKind.modern,
    allDetails: true,
  );

  test('a plugin row keeps a type of its own', () {
    final pixar = HomeSectionConfig.pluginDynamic(
      serverId: 'http://server',
      pluginSection: 'collection',
      pluginAdditionalData: 'pixar',
    );
    final marvel = HomeSectionConfig.pluginDynamic(
      serverId: 'http://server',
      pluginSection: 'collection',
      pluginAdditionalData: 'marvel',
    );
    final rows = HomeRowsSettings.decode(
      modern
          .withRow(pixar, const HomeRowEntry(type: HomeRowKind.classic))
          .encode(),
    )!;

    expect(rows.kindFor(pixar), HomeRowKind.classic);
    expect(rows.kindFor(marvel), HomeRowKind.modern);
  });

  test('built-in rows are kept under their stable ids', () {
    const resume = HomeSectionConfig(type: HomeSectionType.resume);
    final rows = modern.withRow(
      resume,
      const HomeRowEntry(type: HomeRowKind.carousel),
    );

    expect(rows.rows.keys, ['builtin:resume']);
  });

  test("rows this app doesn't know survive a save", () {
    final rows = HomeRowsSettings.decode(
      '{"all":{"type":"modern","details":true},'
      '"future:row":{"type":"classic"}}',
    )!;

    expect(
      HomeRowsSettings.decode(rows.encode())!.rows.keys,
      contains('future:row'),
    );
  });

  test('a Home mixes spacing when a row is spaced unlike All rows', () {
    const resume = HomeSectionConfig(type: HomeSectionType.resume);
    const myMedia = HomeSectionConfig(type: HomeSectionType.libraryTilesSmall);
    const classic = HomeRowEntry(type: HomeRowKind.classic);
    final sections = [resume, myMedia];

    expect(modern.mixesSpacing(sections), isFalse);
    expect(modern.withRow(resume, classic).mixesSpacing(sections), isTrue);
    // My Media set to Classic keeps Modern spacing on a Modern Home.
    expect(modern.withRow(myMedia, classic).mixesSpacing(sections), isFalse);

    const allClassic = HomeRowsSettings(
      allType: HomeRowKind.classic,
      allDetails: true,
    );
    expect(allClassic.mixesSpacing(sections), isFalse);
    expect(
      allClassic
          .withRow(resume, const HomeRowEntry(type: HomeRowKind.carousel))
          .mixesSpacing(sections),
      isTrue,
    );
  });
}
