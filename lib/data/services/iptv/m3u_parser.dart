import 'dart:convert';

import 'package:crypto/crypto.dart';

import 'iptv_models.dart';

class M3uParseResult {
  final List<IptvParsedChannel> channels;

  /// The guide the playlist names in its header, when it does.
  final String? guideUrl;

  /// The groups in the order they first appear.
  final List<String> groups;

  const M3uParseResult({
    this.channels = const [],
    this.guideUrl,
    this.groups = const [],
  });
}

final _attributePattern = RegExp(r'([A-Za-z0-9_-]+)="([^"]*)"');

/// Reads an M3U playlist. A plain function over a string, so it can run in an
/// isolate.
M3uParseResult parseM3uPlaylist(String content) {
  var text = content;
  if (text.startsWith('\uFEFF')) text = text.substring(1);
  final lines = const LineSplitter().convert(text);

  String? guideUrl;
  final channels = <IptvParsedChannel>[];
  final groupOrder = <String>[];
  final seenIds = <String>{};

  Map<String, String>? pendingAttributes;
  String? pendingName;
  List<String> pendingGroups = const [];

  for (final raw in lines) {
    final line = raw.trim();
    if (line.isEmpty) continue;

    if (line.startsWith('#EXTM3U')) {
      final attributes = _attributes(line);
      guideUrl = _firstGuideUrl(
        _firstNonEmpty([
          attributes['url-tvg'],
          attributes['x-tvg-url'],
          attributes['tvg-url'],
        ]),
      );
      continue;
    }

    if (line.startsWith('#EXTINF')) {
      final comma = _titleComma(line);
      pendingAttributes = _attributes(comma < 0 ? line : line.substring(0, comma));
      pendingName = comma < 0 ? '' : line.substring(comma + 1).trim();
      pendingGroups = _splitGroups(pendingAttributes['group-title']);
      continue;
    }

    // Group markers some playlists put on their own line.
    if (line.startsWith('#EXTGRP:')) {
      final groups = _splitGroups(line.substring('#EXTGRP:'.length));
      if (groups.isNotEmpty) pendingGroups = groups;
      continue;
    }

    if (line.startsWith('#')) continue;

    final attributes = pendingAttributes;
    if (attributes == null) continue;

    final name = _firstNonEmpty([pendingName, attributes['tvg-name']]) ?? line;
    final tvgId = _firstNonEmpty([attributes['tvg-id']]);
    var streamId = tvgId ?? _hash(line);
    if (!seenIds.add(streamId)) {
      // Two channels sharing a guide id still need ids of their own.
      streamId = '$streamId-${_hash(line)}';
      seenIds.add(streamId);
    }
    for (final group in pendingGroups) {
      if (!groupOrder.contains(group)) groupOrder.add(group);
    }
    channels.add(
      IptvParsedChannel(
        streamId: streamId,
        name: name,
        number: _firstNonEmpty([
          attributes['tvg-chno'],
          attributes['channel-number'],
        ]),
        logoUrl: _firstNonEmpty([attributes['tvg-logo']]),
        epgChannelId: tvgId,
        streamUrl: line,
        groups: pendingGroups,
      ),
    );
    pendingAttributes = null;
    pendingName = null;
    pendingGroups = const [];
  }

  return M3uParseResult(
    channels: channels,
    guideUrl: guideUrl,
    groups: groupOrder,
  );
}

/// Where the channel name starts: the first comma that is not inside quotes.
int _titleComma(String line) {
  var inQuotes = false;
  for (var i = 0; i < line.length; i++) {
    final c = line[i];
    if (c == '"') {
      inQuotes = !inQuotes;
    } else if (c == ',' && !inQuotes) {
      return i;
    }
  }
  return -1;
}

Map<String, String> _attributes(String text) => {
  for (final match in _attributePattern.allMatches(text))
    match.group(1)!.toLowerCase(): match.group(2)!.trim(),
};

/// `group-title` can name several groups, separated by semicolons.
List<String> _splitGroups(String? raw) {
  if (raw == null) return const [];
  return [
    for (final part in raw.split(';'))
      if (part.trim().isNotEmpty) part.trim(),
  ];
}

String? _firstNonEmpty(List<String?> values) {
  for (final value in values) {
    if (value != null && value.trim().isNotEmpty) return value.trim();
  }
  return null;
}

String? _firstGuideUrl(String? raw) {
  if (raw == null) return null;
  final parts = [
    for (final part in raw.split(','))
      if (part.trim().isNotEmpty) part.trim(),
  ];
  if (parts.isEmpty) return null;
  return parts.firstWhere(
    (p) => p.startsWith('http://') || p.startsWith('https://'),
    orElse: () => parts.first,
  );
}

String _hash(String value) =>
    sha1.convert(utf8.encode(value)).toString().substring(0, 12);
