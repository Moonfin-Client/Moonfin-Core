import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/services/iptv/iptv_models.dart';
import 'package:moonfin/data/services/iptv/xmltv_parser.dart';

const _guide = '''<?xml version="1.0" encoding="UTF-8"?>
<tv>
  <channel id="espn.us"><display-name>ESPN HD</display-name></channel>
  <channel id="cnn.us"><display-name>CNN</display-name></channel>
  <programme start="20260911180000 +0200" stop="20260911190000 +0200" channel="espn.us">
    <title>SportsCenter</title>
    <desc>The headlines.</desc>
    <category>Sports</category>
    <icon src="http://img/sc.png"/>
  </programme>
  <programme start="20260911190000 +0200" stop="20260911200000 +0200" channel="espn.us">
    <title>Big Game</title>
    <sub-title>Round Two</sub-title>
    <category>Sports</category>
    <episode-num system="xmltv_ns">2.4.0/1</episode-num>
    <premiere/>
    <rating system="MPAA"><value>TV-14</value></rating>
  </programme>
  <programme start="20260911170000Z" stop="20260911180000Z" channel="cnn.us">
    <title>Evening News</title>
    <category>News</category>
    <previously-shown/>
  </programme>
  <programme start="20260911200000" stop="20260911220000" channel="cnn.us">
    <title>A Movie</title>
    <category>Movie</category>
  </programme>
  <programme start="bad" stop="20260911220000" channel="cnn.us">
    <title>Skipped</title>
  </programme>
</tv>''';

void main() {
  test('reads programs with their times, genres and details', () {
    final catalog = parseXmltvBytes(Uint8List.fromList(utf8.encode(_guide)));
    final espn = catalog.programsByChannelId['espn.us']!;
    expect(espn.map((p) => p.title), ['SportsCenter', 'Big Game']);
    // +0200 is two hours ahead of UTC.
    expect(espn.first.startUtc, DateTime.utc(2026, 9, 11, 16));
    expect(espn.first.endUtc, DateTime.utc(2026, 9, 11, 17));
    expect(espn.first.isSports, isTrue);
    expect(espn.first.overview, 'The headlines.');
    expect(espn.first.iconUrl, 'http://img/sc.png');

    final game = espn.last;
    expect(game.subtitle, 'Round Two');
    expect(game.season, 3);
    expect(game.episode, 5);
    expect(game.isSeries, isTrue);
    expect(game.isPremiere, isTrue);
    expect(game.rating, 'TV-14');

    final cnn = catalog.programsByChannelId['cnn.us']!;
    expect(cnn.map((p) => p.title), ['Evening News', 'A Movie']);
    expect(cnn.first.startUtc, DateTime.utc(2026, 9, 11, 17));
    expect(cnn.first.isNews, isTrue);
    expect(cnn.first.isRepeat, isTrue);
    // No zone means UTC.
    expect(cnn.last.startUtc, DateTime.utc(2026, 9, 11, 20));
    expect(cnn.last.isMovie, isTrue);
    expect(cnn.last.isSeries, isFalse);
  });

  test('a gzipped guide reads the same', () {
    final zipped = GZipEncoder().encode(utf8.encode(_guide));
    final catalog = parseXmltvBytes(Uint8List.fromList(zipped));
    expect(catalog.programsByChannelId['espn.us'], hasLength(2));
  });

  test('channels can be found by name when a playlist names no guide id', () {
    final catalog = parseXmltvBytes(Uint8List.fromList(utf8.encode(_guide)));
    expect(catalog.channelIdByDisplayName[normalizeIptvName('ESPN')], 'espn.us');
    expect(catalog.channelIdByDisplayName[normalizeIptvName('cnn hd')], 'cnn.us');
  });

  test('something that is not XML is an empty guide', () {
    final catalog = parseXmltvBytes(Uint8List.fromList(utf8.encode('nope')));
    expect(catalog.programsByChannelId, isEmpty);
  });

  test('parseXmltvTime handles the formats guides use', () {
    expect(parseXmltvTime('20260911180000 -0500'), DateTime.utc(2026, 9, 11, 23));
    expect(parseXmltvTime('20260911180000Z'), DateTime.utc(2026, 9, 11, 18));
    expect(parseXmltvTime('202609111800'), DateTime.utc(2026, 9, 11, 18));
    expect(parseXmltvTime(null), isNull);
    expect(parseXmltvTime('garbage'), isNull);
  });

  test('detects expanded XMLTV sports categories without false positives', () {
    const sportsXml = '''<?xml version="1.0" encoding="UTF-8"?>
<tv>
  <channel id="ch1"><display-name>Ch 1</display-name></channel>
  <programme start="20260911180000Z" stop="20260911190000Z" channel="ch1">
    <title>Match 1</title><category>Football</category>
  </programme>
  <programme start="20260911190000Z" stop="20260911200000Z" channel="ch1">
    <title>Match 2</title><category>Basketball</category>
  </programme>
  <programme start="20260911200000Z" stop="20260911210000Z" channel="ch1">
    <title>Fight Night</title><category>UFC</category>
  </programme>
  <programme start="20260911210000Z" stop="20260911220000Z" channel="ch1">
    <title>Game 7</title><category>NHL</category>
  </programme>
  <programme start="20260911220000Z" stop="20260911230000Z" channel="ch1">
    <title>Grand Prix</title><category>Formula 1</category>
  </programme>
  <programme start="20260911230000Z" stop="20260912000000Z" channel="ch1">
    <title>Late News</title><category>News</category>
  </programme>
  <programme start="20260912000000Z" stop="20260912020000Z" channel="ch1">
    <title>Blockbuster</title><category>Movie</category>
  </programme>
  <programme start="20260912020000Z" stop="20260912030000Z" channel="ch1">
    <title>Prestige Show</title><category>Drama</category>
  </programme>
</tv>''';
    final catalog = parseXmltvBytes(Uint8List.fromList(utf8.encode(sportsXml)));
    final byTitle = {
      for (final p in catalog.programsByChannelId['ch1']!) p.title: p.isSports,
    };
    expect(byTitle['Match 1'], isTrue);
    expect(byTitle['Match 2'], isTrue);
    expect(byTitle['Fight Night'], isTrue);
    expect(byTitle['Game 7'], isTrue);
    expect(byTitle['Grand Prix'], isTrue);
    expect(byTitle['Late News'], isFalse);
    expect(byTitle['Blockbuster'], isFalse);
    expect(byTitle['Prestige Show'], isFalse);
  });
}
