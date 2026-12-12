import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'home_section_config.dart';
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
/// themselves, kept under each row's [HomeSectionConfig.stableId] so plugin
/// rows can choose too. Stored as one JSON value and synced as `homeRowTypes`.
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
  final Map<String, HomeRowEntry> rows;

  static const allKey = 'all';

  /// All rows alone, for rows that always follow them.
  HomeRowsSettings get allRowsOnly => rows.isEmpty
      ? this
      : HomeRowsSettings(
          allType: allType,
          allDetails: allDetails,
          allImageType: allImageType,
        );

  HomeRowEntry entryFor(HomeSectionConfig? section) =>
      rows[section?.stableId] ?? const HomeRowEntry();

  bool followsAll(HomeSectionConfig section) => entryFor(section).type == null;

  HomeRowKind kindFor(HomeSectionConfig? section) =>
      _drawable(section?.type, entryFor(section).type ?? allType);

  /// The type [section] gets while it follows All rows.
  HomeRowKind followedKindFor(HomeSectionConfig section) =>
      _drawable(section.type, allType);

  /// Music, My Media and wide artwork rows can't draw Carousel, so they draw
  /// Modern.
  static HomeRowKind _drawable(HomeSectionType? section, HomeRowKind kind) =>
      kind == HomeRowKind.carousel &&
          (homeRowsSectionSkipsCarousel(section) ||
              homeRowsWideArtworkSections.contains(section))
      ? HomeRowKind.modern
      : kind;

  bool detailsFor(HomeSectionConfig? section) {
    final entry = entryFor(section);
    if (entry.type == null) return allDetails;
    // Music and My Media have no Details switch, so a type of their own
    // shows none. HomeRowLook still gives their Modern cards the short
    // info they always had.
    if (homeRowsSectionSkipsCarousel(section?.type)) return false;
    return entry.details ?? allDetails;
  }

  ImageType imageTypeFor(HomeSectionConfig section) =>
      entryFor(section).imageType ??
      allImageType ??
      homeRowsDefaultImageType(section.type);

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
  HomeRowsSettings withRow(HomeSectionConfig section, HomeRowEntry entry) {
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
      newRows.remove(section.stableId);
    } else {
      newRows[section.stableId] = entry;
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
    final rows = <String, HomeRowEntry>{
      // The universal type replaced every row's own type.
      if (universal == null)
        for (final entry in old.rowImageTypes.entries)
          HomeSectionConfig(type: entry.key).stableId: HomeRowEntry(
            imageType: entry.value,
          ),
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
      final section = HomeSectionConfig(type: entry.key);
      if (entry.value == result.imageTypeFor(section)) continue;
      final row = result.entryFor(section);
      result = result.withRow(
        section,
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
    for (final type in homeRowsMyMediaSections) {
      final section = HomeSectionConfig(type: type);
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

  /// Whether some of [sections] get their padding from the other kind's
  /// slider: a Classic row on a Modern or Carousel Home, or the other way
  /// round. My Media set to Classic keeps Modern spacing there.
  bool mixesSpacing(Iterable<HomeSectionConfig> sections) {
    final allModern = allType != HomeRowKind.classic;
    return sections.any((section) {
      final classicSpacing =
          kindFor(section) == HomeRowKind.classic &&
          !(allModern && homeRowsMyMediaSections.contains(section.type));
      return classicSpacing == allModern;
    });
  }

  /// The My Media switch older apps read.
  bool get legacyModernCardsOnMyMedia =>
      kindFor(const HomeSectionConfig(type: HomeSectionType.libraryTilesSmall)) !=
      HomeRowKind.classic;

  String encode() => jsonEncode({
    allKey: {
      'type': allType.name,
      'details': allDetails,
      'imageType': ?allImageType?.name,
    },
    for (final entry in rows.entries)
      if (!entry.value.isEmpty) entry.key: entry.value.toJson(),
  });

  /// Null when [value] isn't a stored or synced homeRows value, or names no
  /// type for All rows. Rows this app doesn't know are kept, so a newer
  /// client's rows survive, and unknown values are skipped.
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
    final rows = <String, HomeRowEntry>{};
    for (final MapEntry(:key, :value) in json.entries) {
      if (key is! String || key == allKey) continue;
      final row = HomeRowEntry.fromJson(value);
      if (!row.isEmpty) rows[key] = row;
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
