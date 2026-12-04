import 'package:collection/collection.dart';
import 'package:server_core/server_core.dart';

import '../models/aggregated_item.dart';

typedef ComicInfo = ({
  bool rightToLeft,
  Set<int> doublePages,
  Map<int, double> aspects,
});

class BookReaderService {
  static const Set<String> supportedExtensions = {
    'azw',
    'azw3',
    'cb7',
    'cbr',
    'cbt',
    'cbz',
    'epub',
    'mobi',
    'pdf',
    'zip',
  };

  static List<Object?> _directCandidates(AggregatedItem item) => [
        item.rawData['Path'],
        item.rawData['FileName'],
        item.rawData['FilePath'],
        item.rawData['Name'],
        item.name,
      ];

  /// The file name from the first of the same fields [detectExtension] reads.
  static String fileName(AggregatedItem item) {
    final path = _directCandidates(item).whereType<String>().firstWhere(
          (value) => value.trim().isNotEmpty,
          orElse: () => '',
        );
    return path.split('/').last.split('\\').last;
  }

  static String? detectExtension(AggregatedItem item) {
    final candidates = _directCandidates(item);
    for (var i = 0; i < candidates.length; i++) {
      final value = _extractExtension(candidates[i]);
      // The last two are titles, where a dot like "Vol. 2" isn't a format.
      final isTitle = i >= candidates.length - 2;
      if (value != null && (!isTitle || isSupportedExtension(value))) {
        return value;
      }
    }

    final directContainer = _fromContainer(item.rawData['Container']);
    if (directContainer != null) {
      return directContainer;
    }

    for (final source in item.mediaSources) {
      final sourceCandidates = <Object?>[
        source['Path'],
        source['Name'],
        source['FileName'],
        source['FilePath'],
      ];

      for (final candidate in sourceCandidates) {
        final fromValue = _extractExtension(candidate);
        if (fromValue != null) {
          return fromValue;
        }
      }

      final container = _fromContainer(source['Container']);
      if (container != null) {
        return container;
      }
    }

    return null;
  }

  static bool isSupportedExtension(String? extension) {
    return extension != null && supportedExtensions.contains(extension);
  }

  /// Whether a file in a comic archive is a page. macOS zips carry a
  /// `__MACOSX` folder of `._` resource forks named like the pages.
  static bool isComicPageName(String name) {
    final lower = name.toLowerCase().replaceAll('\\', '/');
    if (lower.startsWith('__macosx/') || lower.contains('/__macosx/')) {
      return false;
    }
    if (lower.split('/').last.startsWith('.')) return false;
    return const ['.jpg', '.jpeg', '.png', '.webp', '.gif', '.bmp']
        .any(lower.endsWith);
  }

  /// Page order in a comic archive, with numbers compared as numbers, so
  /// page2 comes before page10.
  static int compareComicPageNames(String a, String b) =>
      compareNatural(a.toLowerCase(), b.toLowerCase());

  /// What a comic's ComicInfo.xml says about reading it: manga read right
  /// to left, the pages drawn as double-page spreads, and page shapes, which
  /// save measuring the images. Null when the file says none of that.
  static ComicInfo? parseComicInfo(String xml) {
    final rtl = RegExp(
      r'<Manga>\s*YesAndRightToLeft\s*</Manga>',
      caseSensitive: false,
    ).hasMatch(xml);
    final doublePages = <int>{};
    final aspects = <int, double>{};
    for (final page in RegExp(r'<Page\b([^>]*)>').allMatches(xml)) {
      final attrs = {
        for (final a in RegExp(r'(\w+)\s*=\s*"([^"]*)"').allMatches(page[1]!))
          a[1]!.toLowerCase(): a[2]!,
      };
      final index = int.tryParse(attrs['image'] ?? '');
      if (index == null || index < 0) continue;
      if (attrs['doublepage']?.toLowerCase() == 'true') doublePages.add(index);
      final width = double.tryParse(attrs['imagewidth'] ?? '');
      final height = double.tryParse(attrs['imageheight'] ?? '');
      if (width != null && height != null && width > 0 && height > 0) {
        aspects[index] = width / height;
      }
    }
    if (!rtl && doublePages.isEmpty && aspects.isEmpty) return null;
    return (rightToLeft: rtl, doublePages: doublePages, aspects: aspects);
  }

  /// The pages each two-page spread shows, as the first page and the one
  /// beside it. The cover stands alone like the front of a printed book, and
  /// so does any page [alone] picks, like a wide page drawn across both.
  static List<(int, int?)> comicSpreads(int count, bool Function(int) alone) {
    final spreads = <(int, int?)>[];
    var i = 0;
    while (i < count) {
      if (i == 0 || alone(i) || i + 1 >= count || alone(i + 1)) {
        spreads.add((i, null));
        i++;
      } else {
        spreads.add((i, i + 1));
        i += 2;
      }
    }
    return spreads;
  }

  static const Set<String> comicExtensions = {
    'cbz',
    'cbr',
    'cb7',
    'cbt',
    'zip',
  };

  /// The comic after [current] in its folder, in issue order: by number,
  /// then by name with numbers compared as numbers. When [current] names a
  /// series, only books in that series or with no series count.
  static AggregatedItem? nextIssue(
    AggregatedItem current,
    List<AggregatedItem> siblings,
  ) {
    final series = current.seriesName?.trim() ?? '';
    String sortName(AggregatedItem b) =>
        ((b.rawData['SortName'] as String?) ?? b.name).toLowerCase();
    final issues = [
      for (final b in siblings)
        if (b.id == current.id ||
            (comicExtensions.contains(detectExtension(b)) &&
                (series.isEmpty ||
                    (b.seriesName?.trim() ?? '').isEmpty ||
                    b.seriesName!.trim() == series)))
          b,
    ]..sort((a, b) {
        final ai = a.indexNumber;
        final bi = b.indexNumber;
        if (ai != null && bi != null && ai != bi) return ai.compareTo(bi);
        return compareNatural(sortName(a), sortName(b));
      });
    final i = issues.indexWhere((b) => b.id == current.id);
    return i >= 0 && i + 1 < issues.length ? issues[i + 1] : null;
  }

  /// Comic and PDF positions on the server are the zero-based page index
  /// times this, the same scale jellyfin-web uses.
  static const int ticksPerPage = 10000;

  /// The zero-based page [item]'s server position points at, or null when it
  /// has none or this device saved its own page more recently.
  static int? newerServerPageIndex(
    AggregatedItem item, {
    DateTime? localSavedAt,
  }) {
    final ticks = item.playbackPositionTicks ?? 0;
    if (ticks <= 0 || !_serverSavedLater(item, localSavedAt)) return null;
    return (ticks / ticksPerPage).round();
  }

  /// Jellyfin 12 gives an EPUB a runtime of one second's worth of ticks and
  /// stores the reading position as that share of it.
  static const int epubTicksPerBook = 10000000;

  /// The server position for [fraction] of an EPUB. jellyfin-web floors it
  /// too, and epub.js rounds a percentage up to the next location when it
  /// restores one, so flooring brings back the location that was saved.
  static int epubTicks(double fraction) =>
      (fraction.clamp(0.0, 1.0) * epubTicksPerBook).floor();

  /// The share of the book that EPUB [item]'s server position points at, or
  /// null when it has none, it's the position this device reported last
  /// ([localTicks]), or this device saved its own place more recently.
  static double? newerServerEpubFraction(
    AggregatedItem item, {
    int? localTicks,
    DateTime? localSavedAt,
  }) {
    final ticks = item.playbackPositionTicks ?? 0;
    if (ticks <= 0 ||
        ticks == localTicks ||
        !_serverSavedLater(item, localSavedAt)) {
      return null;
    }
    return (ticks / epubTicksPerBook).clamp(0.0, 1.0);
  }

  static bool _serverSavedLater(AggregatedItem item, DateTime? localSavedAt) {
    final serverSavedAt = item.lastPlayedDate;
    return localSavedAt == null ||
        (serverSavedAt != null && serverSavedAt.isAfter(localSavedAt));
  }

  static List<Uri> buildDownloadUris(MediaServerClient client, AggregatedItem item) {
    if (client.serverType == ServerType.audiobookshelf) {
      final token = client.accessToken;
      return [
        Uri.parse('${client.baseUrl}/api/items/${Uri.encodeComponent(item.id)}/ebook')
            .replace(
              queryParameters: token == null || token.isEmpty
                  ? null
                  : {'token': token},
            ),
      ];
    }
    final itemId = Uri.encodeComponent(item.id);
    final sourceId = _firstMediaSourceId(item);
    final token = client.accessToken;
    final query = <String, String>{
      'MediaSourceId': ?sourceId,
      if (token != null && token.isNotEmpty) client.serverType.tokenQueryParam: token,
    };
    final videoQuery = <String, String>{
      ...query,
      'Static': 'true',
    };

    final candidates = <Uri>[
      Uri.parse('${client.baseUrl}/Items/$itemId/Download').replace(
        queryParameters: query.isEmpty ? null : query,
      ),
      Uri.parse('${client.baseUrl}/Items/$itemId/File').replace(
        queryParameters: query.isEmpty ? null : query,
      ),
      Uri.parse('${client.baseUrl}/Videos/$itemId/stream').replace(
        queryParameters: videoQuery,
      ),
    ];

    final unique = <String>{};
    return candidates.where((uri) => unique.add(uri.toString())).toList(growable: false);
  }

  static Map<String, String> buildAuthHeaders(MediaServerClient client) {
    final token = client.accessToken;
    if (token == null || token.isEmpty) {
      return const {};
    }

    if (client.serverType == ServerType.audiobookshelf) {
      return {'Authorization': 'Bearer $token'};
    }
    return {
      'X-Emby-Token': token,
      'Authorization': 'MediaBrowser Token="$token"',
    };
  }

  static String? _firstMediaSourceId(AggregatedItem item) {
    for (final source in item.mediaSources) {
      final id = source['Id'];
      if (id is String && id.isNotEmpty) {
        return id;
      }
    }
    return null;
  }

  static String? _extractExtension(Object? value) {
    final raw = _normalize(value);
    if (raw == null || raw.isEmpty) {
      return null;
    }

    final slash = raw.lastIndexOf('/');
    final start = slash >= 0 ? slash + 1 : 0;
    final filePart = raw.substring(start);
    final dot = filePart.lastIndexOf('.');
    if (dot < 0 || dot == filePart.length - 1) {
      return null;
    }

    return filePart.substring(dot + 1);
  }

  static String? _fromContainer(Object? value) {
    final container = _normalize(value);
    if (container == null || container.isEmpty) {
      return null;
    }

    final mapped = extensionFromMime(container) ?? container;

    if (supportedExtensions.contains(mapped)) {
      return mapped;
    }

    return _extractExtension(mapped);
  }

  static String? extensionFromMime(String? mime) {
    if (mime == null || mime.isEmpty) {
      return null;
    }

    return switch (mime.toLowerCase()) {
      'application/epub+zip' => 'epub',
      'application/pdf' => 'pdf',
      'application/x-cbr' => 'cbr',
      'application/x-cbz' => 'cbz',
      'application/x-cb7' => 'cb7',
      'application/x-cbt' => 'cbt',
      'application/vnd.comicbook+zip' => 'cbz',
      'application/vnd.comicbook-rar' => 'cbr',
      'application/x-rar-compressed' => 'cbr',
      'application/vnd.rar' => 'cbr',
      'application/x-7z-compressed' => 'cb7',
      'application/x-tar' => 'cbt',
      'application/x-compressed-tar' => 'cbt',
      'application/x-mobipocket-ebook' => 'mobi',
      _ => null,
    };
  }

  static String? extractExtensionFromContentDisposition(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }

    final decodedMatch = RegExp(
      r"filename\*=UTF-8''([^;]+)",
      caseSensitive: false,
    ).firstMatch(value);
    if (decodedMatch != null) {
      final decoded = Uri.decodeComponent(decodedMatch.group(1)!);
      final ext = extractExtensionFromFileName(decoded);
      if (ext != null) {
        return ext;
      }
    }

    final plainMatch = RegExp(
      r'filename="?([^";]+)"?',
      caseSensitive: false,
    ).firstMatch(value);
    if (plainMatch != null) {
      return extractExtensionFromFileName(plainMatch.group(1)!);
    }

    return null;
  }

  static String? extractExtensionFromFileName(String? fileName) {
    if (fileName == null || fileName.trim().isEmpty) {
      return null;
    }

    final clean = _stripUriSuffix(fileName.trim().toLowerCase());
    final dotIndex = clean.lastIndexOf('.');
    if (dotIndex < 0 || dotIndex == clean.length - 1) {
      return null;
    }

    return clean.substring(dotIndex + 1);
  }

  static String _stripUriSuffix(String value) {
    final query = value.indexOf('?');
    final fragment = value.indexOf('#');

    var cut = value.length;
    if (query >= 0 && query < cut) {
      cut = query;
    }
    if (fragment >= 0 && fragment < cut) {
      cut = fragment;
    }

    return value.substring(0, cut);
  }

  static String? _normalize(Object? value) {
    if (value is! String) {
      return null;
    }

    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      return null;
    }

    return trimmed.toLowerCase();
  }
}
