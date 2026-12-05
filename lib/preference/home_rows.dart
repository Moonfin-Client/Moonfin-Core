import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'preference_constants.dart';

/// The row types a Home row can pick. Each is a preset for the row's look,
/// see `HomeRowLook`.
enum HomeRowKind { carousel, modern, classic }

/// One row's own choices. A null type follows All rows, and a null details
/// or image type takes All rows' value.
class HomeRowEntry {
  const HomeRowEntry({this.type, this.details, this.imageType});

  final HomeRowKind? type;
  final bool? details;
  final ImageType? imageType;

  bool get isEmpty => type == null && details == null && imageType == null;

  Map<String, Object> toJson() => {
    'type': type?.name ?? '',
    'details': ?details,
    'imageType': ?imageType?.name,
  };

  /// Unknown or missing values read as unset, since the admin page and other
  /// clients write this too.
  static HomeRowEntry fromJson(Object? json) {
    if (json is! Map) return const HomeRowEntry();
    final type = json['type'];
    final details = json['details'];
    final imageType = json['imageType'];
    return HomeRowEntry(
      type: type is String ? HomeRowKind.values.asNameMap()[type] : null,
      details: details is bool ? details : null,
      imageType: imageType is String
          ? ImageType.values.asNameMap()[imageType]
          : null,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is HomeRowEntry &&
      other.type == type &&
      other.details == details &&
      other.imageType == imageType;

  @override
  int get hashCode => Object.hash(type, details, imageType);
}

/// Rows that play music. They have no Carousel panel, so Carousel draws them
/// as Modern.
const homeRowsMusicSections = {
  HomeSectionType.audioArtists,
  HomeSectionType.audioAlbums,
  HomeSectionType.audioPlaylists,
};

/// The two My Media rows. Like music they have no Carousel panel.
const homeRowsMyMediaSections = {
  HomeSectionType.libraryTilesSmall,
  HomeSectionType.libraryButtons,
};

/// Whether [section] can only pick Modern or Classic.
bool homeRowsSectionSkipsCarousel(HomeSectionType? section) =>
    homeRowsMusicSections.contains(section) ||
    homeRowsMyMediaSections.contains(section);

/// Rows drawn from wide logo artwork, whose cards stay still in every type.
/// Carousel draws them as Modern, and only Classic shows their details.
const homeRowsWideArtworkSections = {
  HomeSectionType.seerrShortcuts,
  HomeSectionType.seerrMovieGenres,
  HomeSectionType.seerrSeriesGenres,
  HomeSectionType.seerrStudios,
  HomeSectionType.seerrNetworks,
  HomeSectionType.mdblistWatchingNow,
  HomeSectionType.studios,
};

/// The settings Home used before homeRows, as one account saved them. A
/// universal image type is set only when its override was on.
typedef LegacyHomeRows = ({
  HomeRowsStyle style,
  bool overlay,
  bool modernCardsOnMyMedia,
  ImageType? universalImageType,
  Map<HomeSectionType, ImageType> rowImageTypes,
});

/// The image type a row shows when neither it nor All rows picked one.
ImageType homeRowsDefaultImageType(HomeSectionType section) =>
    section == HomeSectionType.libraryTilesSmall
    ? ImageType.thumb
    : ImageType.poster;

/// How every Home row looks: All rows, and the rows that chose for
/// themselves. Stored and synced as one JSON value, `homeRows`.
class HomeRowsSettings {
  const HomeRowsSettings({
    required this.allType,
    required this.allDetails,
    this.allImageType,
    this.rows = const {},
  });

  final HomeRowKind allType;
  final bool allDetails;

  /// Null leaves each row on its own default image type.
  final ImageType? allImageType;
  final Map<HomeSectionType, HomeRowEntry> rows;

  static const allKey = 'all';

  HomeRowEntry entryFor(HomeSectionType section) =>
      rows[section] ?? const HomeRowEntry();

  bool followsAll(HomeSectionType section) => entryFor(section).type == null;

  HomeRowKind kindFor(HomeSectionType? section) => _drawable(
    section,
    (section == null ? null : entryFor(section).type) ?? allType,
  );

  /// The type [section] gets while it follows All rows.
  HomeRowKind followedKindFor(HomeSectionType section) =>
      _drawable(section, allType);

  /// Music, My Media and wide artwork rows can't draw Carousel, so they draw
  /// Modern.
  static HomeRowKind _drawable(HomeSectionType? section, HomeRowKind kind) =>
      kind == HomeRowKind.carousel &&
          (homeRowsSectionSkipsCarousel(section) ||
              homeRowsWideArtworkSections.contains(section))
      ? HomeRowKind.modern
      : kind;

  bool detailsFor(HomeSectionType? section) {
    final entry = section == null ? const HomeRowEntry() : entryFor(section);
    if (entry.type == null) return allDetails;
    // Music and My Media have no Details switch, so a type of their own
    // shows none. HomeRowLook still gives their Modern cards the short
    // info they always had.
    if (homeRowsSectionSkipsCarousel(section)) return false;
    return entry.details ?? allDetails;
  }

  ImageType imageTypeFor(HomeSectionType section) =>
      entryFor(section).imageType ??
      allImageType ??
      homeRowsDefaultImageType(section);

  /// All rows with [type], [details] or [imageType] changed. A new image type
  /// clears the one on every row that follows All rows, so they all show it.
  HomeRowsSettings withAll({
    HomeRowKind? type,
    bool? details,
    ImageType? imageType,
  }) {
    var newRows = rows;
    if (imageType != null) {
      newRows = {
        for (final entry in rows.entries)
          if (entry.value.type != null)
            entry.key: entry.value
          else if (entry.value.details != null)
            entry.key: HomeRowEntry(details: entry.value.details),
      };
    }
    return HomeRowsSettings(
      allType: type ?? allType,
      allDetails: details ?? allDetails,
      allImageType: imageType ?? allImageType,
      rows: newRows,
    );
  }

  /// [section] set to [entry]. Picking a type of its own starts the row with
  /// the details it showed while following.
  HomeRowsSettings withRow(HomeSectionType section, HomeRowEntry entry) {
    final previous = entryFor(section);
    if (entry.type != null && previous.type == null && entry.details == null) {
      entry = HomeRowEntry(
        type: entry.type,
        details: detailsFor(section),
        imageType: entry.imageType,
      );
    }
    final newRows = Map.of(rows);
    if (entry.isEmpty) {
      newRows.remove(section);
    } else {
      newRows[section] = entry;
    }
    return HomeRowsSettings(
      allType: allType,
      allDetails: allDetails,
      allImageType: allImageType,
      rows: newRows,
    );
  }

  /// The single style older apps read, worked out from All rows. Carousel
  /// without details is closest to Modern there.
  HomeRowsStyle get legacyStyle => switch (allType) {
    HomeRowKind.carousel => allDetails ? HomeRowsStyle.carousel : HomeRowsStyle.v2,
    HomeRowKind.modern => HomeRowsStyle.v2,
    HomeRowKind.classic => HomeRowsStyle.v1,
  };

  /// [style] from an older app or a theme, put on All rows. Nothing changes
  /// when it is already the style worked out from them. [overlay] is the Info
  /// Overlay switch, which Classic used for its details.
  HomeRowsSettings withLegacyStyle(HomeRowsStyle style, {required bool overlay}) {
    if (style == legacyStyle) return this;
    return switch (style) {
      HomeRowsStyle.carousel => withAll(type: HomeRowKind.carousel, details: true),
      HomeRowsStyle.v2 => withAll(type: HomeRowKind.modern, details: true),
      HomeRowsStyle.v1 => withAll(type: HomeRowKind.classic, details: overlay),
    };
  }

  /// Home as the old settings drew it. Rows still follow All rows, keeping
  /// any image type picked for them.
  factory HomeRowsSettings.fromLegacy(LegacyHomeRows old) {
    final universal = old.universalImageType;
    final rows = <HomeSectionType, HomeRowEntry>{
      // The universal type replaced every row's own type.
      if (universal == null)
        for (final entry in old.rowImageTypes.entries)
          entry.key: HomeRowEntry(imageType: entry.value),
    };
    final settings = HomeRowsSettings(
      allType: switch (old.style) {
        HomeRowsStyle.carousel => HomeRowKind.carousel,
        HomeRowsStyle.v2 => HomeRowKind.modern,
        HomeRowsStyle.v1 => HomeRowKind.classic,
      },
      allDetails: old.style.usesModernCards ? true : old.overlay,
      allImageType: universal,
      rows: rows,
    );
    return settings._withLegacyMyMedia(old.modernCardsOnMyMedia);
  }

  /// What an older app changed in the old settings, put on these rows. Old
  /// settings that still match what these rows work out to change nothing,
  /// so the choices only homeRows can hold survive.
  HomeRowsSettings withLegacyChanges(LegacyHomeRows old) {
    var result = withLegacyStyle(old.style, overlay: old.overlay);
    if (result.allType == HomeRowKind.classic &&
        result.allDetails != old.overlay) {
      result = result.withAll(details: old.overlay);
    }
    result = result._withLegacyMyMedia(old.modernCardsOnMyMedia);
    final universal = old.universalImageType;
    if (universal != null) {
      if (universal != result.allImageType) {
        result = result.withAll(imageType: universal);
      }
      return result;
    }
    for (final entry in old.rowImageTypes.entries) {
      if (entry.value == result.imageTypeFor(entry.key)) continue;
      final row = result.entryFor(entry.key);
      result = result.withRow(
        entry.key,
        HomeRowEntry(type: row.type, details: row.details, imageType: entry.value),
      );
    }
    return result;
  }

  /// The Modern cards switch for My Media. Turned off in a Modern or
  /// Carousel Home it kept still thumbnails with Modern's spacing, which a
  /// Classic My Media row draws there. It did nothing in a Classic Home.
  HomeRowsSettings _withLegacyMyMedia(bool modernCards) {
    if (allType == HomeRowKind.classic ||
        modernCards == legacyModernCardsOnMyMedia) {
      return this;
    }
    var result = this;
    for (final section in homeRowsMyMediaSections) {
      final row = entryFor(section);
      result = result.withRow(
        section,
        HomeRowEntry(
          type: modernCards ? null : HomeRowKind.classic,
          imageType: row.imageType ?? (modernCards ? null : ImageType.thumb),
        ),
      );
    }
    return result;
  }

  /// The My Media switch older apps read.
  bool get legacyModernCardsOnMyMedia =>
      kindFor(HomeSectionType.libraryTilesSmall) != HomeRowKind.classic;

  String encode() => jsonEncode({
    allKey: {
      'type': allType.name,
      'details': allDetails,
      'imageType': ?allImageType?.name,
    },
    for (final entry in rows.entries)
      if (entry.key != HomeSectionType.none && !entry.value.isEmpty)
        entry.key.serializedName: entry.value.toJson(),
  });

  /// Null when [value] isn't a stored or synced homeRows value, or names no
  /// type for All rows. Unknown rows and values are skipped.
  static HomeRowsSettings? decode(String value) {
    if (value.isEmpty) return null;
    final Object? json;
    try {
      json = jsonDecode(value);
    } on FormatException {
      return null;
    }
    if (json is! Map) return null;
    final all = HomeRowEntry.fromJson(json[allKey]);
    final allType = all.type;
    if (allType == null) return null;
    final rows = <HomeSectionType, HomeRowEntry>{};
    for (final entry in json.entries) {
      if (entry.key == allKey || entry.key is! String) continue;
      final section = HomeSectionType.fromSerialized(entry.key as String);
      if (section == HomeSectionType.none) continue;
      final row = HomeRowEntry.fromJson(entry.value);
      if (!row.isEmpty) rows[section] = row;
    }
    return HomeRowsSettings(
      allType: allType,
      allDetails: all.details ?? true,
      allImageType: all.imageType,
      rows: rows,
    );
  }

  @override
  bool operator ==(Object other) =>
      other is HomeRowsSettings &&
      other.allType == allType &&
      other.allDetails == allDetails &&
      other.allImageType == allImageType &&
      mapEquals(other.rows, rows);

  @override
  int get hashCode => Object.hash(
    allType,
    allDetails,
    allImageType,
    Object.hashAllUnordered(rows.entries.map((e) => Object.hash(e.key, e.value))),
  );
}
