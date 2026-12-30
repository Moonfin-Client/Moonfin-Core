import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:xml/xml.dart';

import 'iptv_models.dart';

/// Reads an XMLTV guide, gzipped or not. A plain function over bytes, so it
/// can run in an isolate.
IptvXmltvCatalog parseXmltvBytes(Uint8List bytes) {
  var data = bytes;
  if (data.length > 2 && data[0] == 0x1f && data[1] == 0x8b) {
    data = Uint8List.fromList(GZipDecoder().decodeBytes(data));
  }
  final text = utf8.decode(data, allowMalformed: true);
  final XmlDocument document;
  try {
    document = XmlDocument.parse(text);
  } on XmlException {
    return const IptvXmltvCatalog();
  }

  final nameToId = <String, String>{};
  for (final channel in document.findAllElements('channel')) {
    final id = channel.getAttribute('id');
    if (id == null || id.isEmpty) continue;
    for (final name in channel.findElements('display-name')) {
      final normalized = normalizeIptvName(name.innerText);
      if (normalized.isNotEmpty) nameToId.putIfAbsent(normalized, () => id);
    }
  }

  final programs = <String, List<IptvParsedProgram>>{};
  var counter = 0;
  for (final element in document.findAllElements('programme')) {
    final channel = element.getAttribute('channel');
    final start = parseXmltvTime(element.getAttribute('start'));
    final stop = parseXmltvTime(element.getAttribute('stop'));
    if (channel == null || start == null || stop == null) continue;
    final title = _text(element, 'title');
    if (title == null) continue;

    final categories = [
      for (final c in element.findElements('category')) c.innerText.toLowerCase(),
    ];
    bool has(List<String> words) =>
        categories.any((c) => words.any((w) => c.contains(w)));

    final episode = _episodeNumber(element);
    final isMovie = has(['movie', 'film']);
    final ratingValue = element
        .findElements('rating')
        .expand((r) => r.findElements('value'))
        .firstOrNull;

    programs
        .putIfAbsent(channel, () => [])
        .add(
          IptvParsedProgram(
            id: '${channel}_${start.millisecondsSinceEpoch ~/ 1000}_${counter++}',
            channelKey: channel,
            title: title,
            subtitle: _text(element, 'sub-title'),
            overview: _text(element, 'desc'),
            startUtc: start,
            endUtc: stop,
            iconUrl: element.findElements('icon').firstOrNull?.getAttribute('src'),
            isMovie: isMovie,
            isSeries: !isMovie && (episode != null || has(['series', 'episode'])),
            isSports: categories.any(isSportsCategoryText),
            isNews: has(['news']),
            isKids: has(['kid', 'child', 'cartoon', 'animation']),
            isPremiere: element.findElements('premiere').isNotEmpty,
            isRepeat: element.findElements('previously-shown').isNotEmpty,
            season: episode?.$1,
            episode: episode?.$2,
            rating: ratingValue?.innerText.trim(),
          ),
        );
  }
  for (final list in programs.values) {
    list.sort((a, b) => a.startUtc.compareTo(b.startUtc));
  }
  return IptvXmltvCatalog(
    programsByChannelId: programs,
    channelIdByDisplayName: nameToId,
  );
}

String? _text(XmlElement parent, String tag) {
  final value = parent.findElements(tag).firstOrNull?.innerText.trim();
  return value == null || value.isEmpty ? null : value;
}

/// XMLTV's `xmltv_ns` numbering is zero based, as `season.episode.part`.
(int?, int?)? _episodeNumber(XmlElement programme) {
  for (final element in programme.findElements('episode-num')) {
    if (element.getAttribute('system') != 'xmltv_ns') continue;
    final parts = element.innerText.split('.');
    int? read(int index) {
      if (index >= parts.length) return null;
      final head = parts[index].split('/').first.trim();
      final value = int.tryParse(head);
      return value == null ? null : value + 1;
    }

    final season = read(0);
    final episode = read(1);
    if (season != null || episode != null) return (season, episode);
  }
  return null;
}

final _timePattern = RegExp(
  r'^(\d{4})(\d{2})(\d{2})(\d{2})?(\d{2})?(\d{2})?\s*([+-]\d{4}|Z)?$',
);

/// `20260911180000 +0200`, `20260911180000Z` or with no zone (taken as UTC).
DateTime? parseXmltvTime(String? raw) {
  if (raw == null) return null;
  final match = _timePattern.firstMatch(raw.trim());
  if (match == null) return null;
  int part(int i) => int.tryParse(match.group(i) ?? '') ?? 0;
  var time = DateTime.utc(
    part(1),
    part(2),
    part(3),
    part(4),
    part(5),
    part(6),
  );
  final zone = match.group(7);
  if (zone != null && zone != 'Z') {
    final sign = zone.startsWith('-') ? -1 : 1;
    final hours = int.parse(zone.substring(1, 3));
    final minutes = int.parse(zone.substring(3, 5));
    time = time.subtract(Duration(minutes: sign * (hours * 60 + minutes)));
  }
  return time;
}
