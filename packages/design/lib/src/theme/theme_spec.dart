import 'package:flutter/material.dart';

@immutable
class ThemeColorTokens {
  final Color background;
  final Color onBackground;
  final Color surface;
  final Color onSurface;
  final Color surfaceVariant;
  final Color scrim;
  final Color accent;
  final Color onAccent;
  final Color buttonNormal;
  final Color buttonFocused;
  final Color buttonDisabled;
  final Color buttonActive;
  final Color onButtonNormal;
  final Color onButtonFocused;
  final Color onButtonDisabled;
  final Color inputBackground;
  final Color inputFocused;
  final Color inputBorder;
  final Color inputBorderFocused;
  final Color rangeTrack;
  final Color rangeProgress;
  final Color rangeThumb;
  final Color seekbarBuffered;
  final Color badgeBackground;
  final Color onBadge;
  final Color badgeUnplayed;
  final Color badgeWatched;
  final Color recordingActive;
  final Color recordingScheduled;
  final Color? error;

  /// Fill for Material `Card` surfaces. Optional so themes and theme-store
  /// JSON that leave it out keep the grey they have always had.
  final Color? _card;

  Color get card => _card ?? const Color(0xFF202020);

  final Color? _accentSecondary;

  /// The second highlight color. Themes that leave it out use [accent].
  Color get accentSecondary => _accentSecondary ?? accent;

  const ThemeColorTokens({
    required this.background,
    required this.onBackground,
    required this.surface,
    required this.onSurface,
    required this.surfaceVariant,
    required this.scrim,
    required this.accent,
    required this.onAccent,
    required this.buttonNormal,
    required this.buttonFocused,
    required this.buttonDisabled,
    required this.buttonActive,
    required this.onButtonNormal,
    required this.onButtonFocused,
    required this.onButtonDisabled,
    required this.inputBackground,
    required this.inputFocused,
    required this.inputBorder,
    required this.inputBorderFocused,
    required this.rangeTrack,
    required this.rangeProgress,
    required this.rangeThumb,
    required this.seekbarBuffered,
    required this.badgeBackground,
    required this.onBadge,
    required this.badgeUnplayed,
    required this.badgeWatched,
    required this.recordingActive,
    required this.recordingScheduled,
    this.error,
    Color? card,
    Color? accentSecondary,
  })  : _card = card,
        _accentSecondary = accentSecondary;

  factory ThemeColorTokens.fromJson(Map<String, dynamic> json) {
    Color c(String key) => _parseColor(json[key], key);
    return ThemeColorTokens(
      background: c('background'),
      onBackground: c('onBackground'),
      surface: c('surface'),
      onSurface: c('onSurface'),
      surfaceVariant: c('surfaceVariant'),
      scrim: c('scrim'),
      accent: c('accent'),
      onAccent: c('onAccent'),
      buttonNormal: c('buttonNormal'),
      buttonFocused: c('buttonFocused'),
      buttonDisabled: c('buttonDisabled'),
      buttonActive: c('buttonActive'),
      onButtonNormal: c('onButtonNormal'),
      onButtonFocused: c('onButtonFocused'),
      onButtonDisabled: c('onButtonDisabled'),
      inputBackground: c('inputBackground'),
      inputFocused: c('inputFocused'),
      inputBorder: c('inputBorder'),
      inputBorderFocused: c('inputBorderFocused'),
      rangeTrack: c('rangeTrack'),
      rangeProgress: c('rangeProgress'),
      rangeThumb: c('rangeThumb'),
      seekbarBuffered: c('seekbarBuffered'),
      badgeBackground: c('badgeBackground'),
      onBadge: c('onBadge'),
      badgeUnplayed: c('badgeUnplayed'),
      badgeWatched: c('badgeWatched'),
      recordingActive: c('recordingActive'),
      recordingScheduled: c('recordingScheduled'),
      error: tryParseThemeColor(json['error']),
      card: tryParseThemeColor(json['card']),
      accentSecondary: tryParseThemeColor(json['accentSecondary']),
    );
  }

  Map<String, dynamic> toJson() => {
        'background': _encodeColor(background),
        'onBackground': _encodeColor(onBackground),
        'surface': _encodeColor(surface),
        'onSurface': _encodeColor(onSurface),
        'surfaceVariant': _encodeColor(surfaceVariant),
        'scrim': _encodeColor(scrim),
        'accent': _encodeColor(accent),
        'onAccent': _encodeColor(onAccent),
        'buttonNormal': _encodeColor(buttonNormal),
        'buttonFocused': _encodeColor(buttonFocused),
        'buttonDisabled': _encodeColor(buttonDisabled),
        'buttonActive': _encodeColor(buttonActive),
        'onButtonNormal': _encodeColor(onButtonNormal),
        'onButtonFocused': _encodeColor(onButtonFocused),
        'onButtonDisabled': _encodeColor(onButtonDisabled),
        'inputBackground': _encodeColor(inputBackground),
        'inputFocused': _encodeColor(inputFocused),
        'inputBorder': _encodeColor(inputBorder),
        'inputBorderFocused': _encodeColor(inputBorderFocused),
        'rangeTrack': _encodeColor(rangeTrack),
        'rangeProgress': _encodeColor(rangeProgress),
        'rangeThumb': _encodeColor(rangeThumb),
        'seekbarBuffered': _encodeColor(seekbarBuffered),
        'badgeBackground': _encodeColor(badgeBackground),
        'onBadge': _encodeColor(onBadge),
        'badgeUnplayed': _encodeColor(badgeUnplayed),
        'badgeWatched': _encodeColor(badgeWatched),
        'recordingActive': _encodeColor(recordingActive),
        'recordingScheduled': _encodeColor(recordingScheduled),
        if (error != null) 'error': _encodeColor(error!),
        if (_card != null) 'card': _encodeColor(_card),
        if (_accentSecondary != null)
          'accentSecondary': _encodeColor(_accentSecondary),
      };

  ThemeColorTokens copyWith({
    Color? background,
    Color? onBackground,
    Color? surface,
    Color? onSurface,
    Color? surfaceVariant,
    Color? scrim,
    Color? accent,
    Color? onAccent,
    Color? buttonNormal,
    Color? buttonFocused,
    Color? buttonDisabled,
    Color? buttonActive,
    Color? onButtonNormal,
    Color? onButtonFocused,
    Color? onButtonDisabled,
    Color? inputBackground,
    Color? inputFocused,
    Color? inputBorder,
    Color? inputBorderFocused,
    Color? rangeTrack,
    Color? rangeProgress,
    Color? rangeThumb,
    Color? seekbarBuffered,
    Color? badgeBackground,
    Color? onBadge,
    Color? badgeUnplayed,
    Color? badgeWatched,
    Color? recordingActive,
    Color? recordingScheduled,
    Color? error,
    Color? card,
    Color? accentSecondary,
  }) {
    return ThemeColorTokens(
      background: background ?? this.background,
      onBackground: onBackground ?? this.onBackground,
      surface: surface ?? this.surface,
      onSurface: onSurface ?? this.onSurface,
      surfaceVariant: surfaceVariant ?? this.surfaceVariant,
      scrim: scrim ?? this.scrim,
      accent: accent ?? this.accent,
      onAccent: onAccent ?? this.onAccent,
      buttonNormal: buttonNormal ?? this.buttonNormal,
      buttonFocused: buttonFocused ?? this.buttonFocused,
      buttonDisabled: buttonDisabled ?? this.buttonDisabled,
      buttonActive: buttonActive ?? this.buttonActive,
      onButtonNormal: onButtonNormal ?? this.onButtonNormal,
      onButtonFocused: onButtonFocused ?? this.onButtonFocused,
      onButtonDisabled: onButtonDisabled ?? this.onButtonDisabled,
      inputBackground: inputBackground ?? this.inputBackground,
      inputFocused: inputFocused ?? this.inputFocused,
      inputBorder: inputBorder ?? this.inputBorder,
      inputBorderFocused: inputBorderFocused ?? this.inputBorderFocused,
      rangeTrack: rangeTrack ?? this.rangeTrack,
      rangeProgress: rangeProgress ?? this.rangeProgress,
      rangeThumb: rangeThumb ?? this.rangeThumb,
      seekbarBuffered: seekbarBuffered ?? this.seekbarBuffered,
      badgeBackground: badgeBackground ?? this.badgeBackground,
      onBadge: onBadge ?? this.onBadge,
      badgeUnplayed: badgeUnplayed ?? this.badgeUnplayed,
      badgeWatched: badgeWatched ?? this.badgeWatched,
      recordingActive: recordingActive ?? this.recordingActive,
      recordingScheduled: recordingScheduled ?? this.recordingScheduled,
      error: error ?? this.error,
      card: card ?? _card,
      accentSecondary: accentSecondary ?? _accentSecondary,
    );
  }
}

@immutable
class ThemeBorderTokens {
  final BorderSide cardBorder;
  final BorderSide chipBorder;
  final BorderSide focusBorder;
  final BorderRadius cardRadius;
  final BorderRadius chipRadius;
  final Color chipBackground;
  final List<BoxShadow> focusGlow;

  /// Optional border drawn on the right edge of sidebars / navbars.
  /// `null` means no edge border (default for Moonfin).
  final BorderSide? navBorder;

  const ThemeBorderTokens({
    required this.cardBorder,
    required this.chipBorder,
    required this.focusBorder,
    required this.cardRadius,
    required this.chipRadius,
    required this.chipBackground,
    required this.focusGlow,
    this.navBorder,
  });

  factory ThemeBorderTokens.fromJson(Map<String, dynamic> json) {
    return ThemeBorderTokens(
      cardBorder: _parseBorderSide(json['cardBorder'], 'cardBorder'),
      chipBorder: _parseBorderSide(json['chipBorder'], 'chipBorder'),
      focusBorder: _parseBorderSide(json['focusBorder'], 'focusBorder'),
      cardRadius: _parseBorderRadius(json['cardRadius'], 'cardRadius'),
      chipRadius: _parseBorderRadius(json['chipRadius'], 'chipRadius'),
      chipBackground: _parseColor(json['chipBackground'], 'chipBackground'),
      focusGlow: _optional(
        () => _parseShadowList(json['focusGlow'], 'focusGlow'),
        const <BoxShadow>[],
      ),
      navBorder: json.containsKey('navBorder')
          ? _optional(() => _parseBorderSide(json['navBorder'], 'navBorder'), null)
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'cardBorder': _encodeBorderSide(cardBorder),
        'chipBorder': _encodeBorderSide(chipBorder),
        'focusBorder': _encodeBorderSide(focusBorder),
        'cardRadius': _encodeBorderRadius(cardRadius),
        'chipRadius': _encodeBorderRadius(chipRadius),
        'chipBackground': _encodeColor(chipBackground),
        'focusGlow': focusGlow.map(_encodeShadow).toList(),
        if (navBorder != null) 'navBorder': _encodeBorderSide(navBorder!),
      };
}

@immutable
class ThemeSemanticTokens {
  final Color statusAvailable;
  final Color statusRequested;
  final Color statusPending;
  final Color statusDownloading;
  final Color statusError;
  final Color mediaTypeBadgeMovie;
  final Color mediaTypeBadgeShow;

  const ThemeSemanticTokens({
    required this.statusAvailable,
    required this.statusRequested,
    required this.statusPending,
    required this.statusDownloading,
    this.statusError = const Color(0xFFEF4444),
    required this.mediaTypeBadgeMovie,
    required this.mediaTypeBadgeShow,
  });

  static const ThemeSemanticTokens defaults = ThemeSemanticTokens(
    statusAvailable: Color(0xFF22C55E),
    statusRequested: Color(0xFF9333EA),
    statusPending: Color(0xFFEAB308),
    statusDownloading: Color(0xFF6366F1),
    statusError: Color(0xFFEF4444),
    mediaTypeBadgeMovie: Color(0xFF3B82F6),
    mediaTypeBadgeShow: Color(0xFF8B5CF6),
  );

  /// Every key falls back to [defaults] on its own, so one bad color never
  /// drops the theme.
  factory ThemeSemanticTokens.fromJson(Map<String, dynamic> json) {
    Color c(String key, Color fallback) =>
        tryParseThemeColor(json[key]) ?? fallback;
    return ThemeSemanticTokens(
      statusAvailable: c('statusAvailable', defaults.statusAvailable),
      statusRequested: c('statusRequested', defaults.statusRequested),
      statusPending: c('statusPending', defaults.statusPending),
      statusDownloading: c('statusDownloading', defaults.statusDownloading),
      statusError: c('statusError', defaults.statusError),
      mediaTypeBadgeMovie: c('mediaTypeBadgeMovie', defaults.mediaTypeBadgeMovie),
      mediaTypeBadgeShow: c('mediaTypeBadgeShow', defaults.mediaTypeBadgeShow),
    );
  }

  Map<String, dynamic> toJson() => {
        'statusAvailable': _encodeColor(statusAvailable),
        'statusRequested': _encodeColor(statusRequested),
        'statusPending': _encodeColor(statusPending),
        'statusDownloading': _encodeColor(statusDownloading),
        'statusError': _encodeColor(statusError),
        'mediaTypeBadgeMovie': _encodeColor(mediaTypeBadgeMovie),
        'mediaTypeBadgeShow': _encodeColor(mediaTypeBadgeShow),
      };
}

@immutable
class ThemeBookTokens {
  final Color background;
  final Color accent;
  final Color mutedText;
  final Color primaryText;
  final Color sectionTitle;
  final Color divider;
  final Color placeholder;
  final Color shadow;
  final Color gradientTop;
  final Color gradientBottom;
  final Color inactiveChip;
  final List<Color> placeholderPalette;

  const ThemeBookTokens({
    required this.background,
    required this.accent,
    required this.mutedText,
    required this.primaryText,
    required this.sectionTitle,
    required this.divider,
    required this.placeholder,
    required this.shadow,
    required this.gradientTop,
    required this.gradientBottom,
    required this.inactiveChip,
    required this.placeholderPalette,
  });

  static const ThemeBookTokens defaults = ThemeBookTokens(
    background: Color(0xFF0F182A),
    accent: Color(0xFF32B9E8),
    mutedText: Color(0xFF9EDBFF),
    primaryText: Color(0xFFDCEFFF),
    sectionTitle: Color(0xFFFFE6C3),
    divider: Color(0x223E5F82),
    placeholder: Color(0xFF2C77B7),
    shadow: Color(0x24000000),
    gradientTop: Color(0xFF18263D),
    gradientBottom: Color(0xFF0B1424),
    inactiveChip: Color(0x556388A8),
    placeholderPalette: <Color>[
      Color(0xFF1A5C9A),
      Color(0xFF2E7D32),
      Color(0xFF6A1B9A),
      Color(0xFF00695C),
      Color(0xFFC62828),
      Color(0xFF4527A0),
      Color(0xFF558B2F),
      Color(0xFF283593),
      Color(0xFF4E342E),
      Color(0xFF00838F),
    ],
  );

  /// Every key falls back to [defaults] on its own, so one bad color never
  /// drops the theme.
  factory ThemeBookTokens.fromJson(Map<String, dynamic> json) {
    Color c(String key, Color fallback) =>
        tryParseThemeColor(json[key]) ?? fallback;
    final palette = json['placeholderPalette'];
    final parsedPalette = palette is List
        ? palette.map(tryParseThemeColor).whereType<Color>().toList(growable: false)
        : const <Color>[];

    return ThemeBookTokens(
      background: c('background', defaults.background),
      accent: c('accent', defaults.accent),
      mutedText: c('mutedText', defaults.mutedText),
      primaryText: c('primaryText', defaults.primaryText),
      sectionTitle: c('sectionTitle', defaults.sectionTitle),
      divider: c('divider', defaults.divider),
      placeholder: c('placeholder', defaults.placeholder),
      shadow: c('shadow', defaults.shadow),
      gradientTop: c('gradientTop', defaults.gradientTop),
      gradientBottom: c('gradientBottom', defaults.gradientBottom),
      inactiveChip: c('inactiveChip', defaults.inactiveChip),
      placeholderPalette: parsedPalette.isEmpty || parsedPalette.length > 16
          ? defaults.placeholderPalette
          : parsedPalette,
    );
  }

  Map<String, dynamic> toJson() => {
        'background': _encodeColor(background),
        'accent': _encodeColor(accent),
        'mutedText': _encodeColor(mutedText),
        'primaryText': _encodeColor(primaryText),
        'sectionTitle': _encodeColor(sectionTitle),
        'divider': _encodeColor(divider),
        'placeholder': _encodeColor(placeholder),
        'shadow': _encodeColor(shadow),
        'gradientTop': _encodeColor(gradientTop),
        'gradientBottom': _encodeColor(gradientBottom),
        'inactiveChip': _encodeColor(inactiveChip),
        'placeholderPalette': placeholderPalette.map(_encodeColor).toList(),
      };
}

/// How the top bar, sidebar and bottom bar are filled.
enum ThemeNavSurface { solid, translucent, transparent, glass }

/// What a focused card draws around itself.
enum ThemeCardFocusEffect { ring, glow }

@immutable
class ThemeSpec {
  /// The newest format this client reads. Version 2 is a strict superset of 1.
  static const int currentSchemaVersion = 2;

  /// The id rule every theme validator applies.
  static final _idPattern = RegExp(r'^[a-z0-9_-]{2,40}$');

  final String id;
  final String displayName;

  /// Optional description shown under the theme name in the
  /// picker. `null` for built-in themes (they use localized subtitles).
  final String? description;

  /// Optional credit line, at most 80 characters in valid themes.
  final String? author;

  final ThemeColorTokens colors;
  final ThemeBorderTokens borders;
  final ThemeSemanticTokens semantic;
  final ThemeBookTokens book;

  /// Optional font family name, one the app bundles. `null` or any other
  /// name falls back to the platform default.
  final String? fontFamily;

  /// Optional font for body text. `null` means body text uses [fontFamily].
  final String? bodyFontFamily;

  /// Text glow shadows applied to styled text elements (clock, labels, etc.).
  /// Empty list means no glow (default for Moonfin).
  final List<Shadow> textGlow;

  /// Ordered list of colors cycled through nav icon slots.
  /// Empty list means no colour cycling — icons use their inherited colour.
  final List<Color> navColorCycle;

  /// How the nav bars are filled. A version 1 theme with
  /// `transparentNavbarSurface: true` reads as [ThemeNavSurface.transparent].
  final ThemeNavSurface navSurface;

  /// When `true`, surfaces render the Apple "Liquid Glass" treatment — a
  /// drifting gradient backdrop plus real frosted-material panels — instead of
  /// flat fills. Widgets check this via `AppColorScheme.isGlass`.
  final bool isGlass;

  /// When `true`, surfaces render retro pixel-art chrome (blocky bevels,
  /// stair-step / zero-radius corners, and hard offset drop-shadows) instead
  /// of smooth glass or flat fills. Widgets check this via
  /// `AppColorScheme.isPixel`. Mutually exclusive with [isGlass].
  final bool isPixel;

  /// Screen titles and row headings use the accent color.
  final bool accentTitles;

  /// Nav bars, rails, panels and the focused card get an accent edge glow.
  final bool edgeGlow;

  /// Info panels use an accent outline instead of a tint fill.
  final bool outlinePanels;

  /// How much a focused card grows, 1.0 to 1.15. `null` keeps the app default.
  final double? cardFocusScale;

  final ThemeCardFocusEffect cardFocusEffect;

  /// The theme's `layout` object as written, scopes and keys unchecked.
  final Map<String, dynamic>? layout;

  /// The theme's `screens` object as written: a layout tree per screen and
  /// form factor. The app checks each tree against its own blocks.
  final Map<String, dynamic>? screens;

  /// The JSON this spec was parsed from, unknown keys included, so a re-save
  /// keeps fields this client doesn't read. `null` for specs built in code.
  final Map<String, dynamic>? sourceJson;

  const ThemeSpec({
    required this.id,
    required this.displayName,
    this.description,
    this.author,
    required this.colors,
    required this.borders,
    this.semantic = ThemeSemanticTokens.defaults,
    this.book = ThemeBookTokens.defaults,
    this.fontFamily,
    this.bodyFontFamily,
    this.textGlow = const [],
    this.navColorCycle = const [],
    bool transparentNavbarSurface = false,
    ThemeNavSurface? navSurface,
    this.isGlass = false,
    this.isPixel = false,
    this.accentTitles = false,
    this.edgeGlow = false,
    this.outlinePanels = false,
    this.cardFocusScale,
    this.cardFocusEffect = ThemeCardFocusEffect.ring,
    this.layout,
    this.screens,
    this.sourceJson,
  }) : navSurface = navSurface ??
            (transparentNavbarSurface
                ? ThemeNavSurface.transparent
                : ThemeNavSurface.solid);

  /// Whether the theme asks for see-through bars, clear or glass. It's also
  /// how 3.1 apps read a version 1 copy.
  bool get transparentNavbarSurface =>
      navSurface == ThemeNavSurface.transparent ||
      navSurface == ThemeNavSurface.glass;

  /// The pixel face draws far larger and wider than others at a given size,
  /// so all text shrinks to 60 percent wherever a theme uses it.
  double get textScale =>
      fontFamily == 'EightBitHero' || bodyFontFamily == 'EightBitHero'
          ? 0.6
          : 1.0;

  /// Same spec with a different colour palette. Used by the OLED Mode
  /// derivation, which only ever rewrites [colors].
  ThemeSpec withColors(ThemeColorTokens colors) => ThemeSpec(
        id: id,
        displayName: displayName,
        description: description,
        author: author,
        colors: colors,
        borders: borders,
        semantic: semantic,
        book: book,
        fontFamily: fontFamily,
        bodyFontFamily: bodyFontFamily,
        textGlow: textGlow,
        navColorCycle: navColorCycle,
        navSurface: navSurface,
        isGlass: isGlass,
        isPixel: isPixel,
        accentTitles: accentTitles,
        edgeGlow: edgeGlow,
        outlinePanels: outlinePanels,
        cardFocusScale: cardFocusScale,
        cardFocusEffect: cardFocusEffect,
        layout: layout,
        screens: screens,
        sourceJson: sourceJson,
      );

  /// The JSON to store for this theme: the parsed source when there is one.
  Map<String, dynamic> toStoredJson() => sourceJson ?? toJson();

  /// Parses a version 1 or 2 theme. Missing or bad required fields throw a
  /// [ThemeSpecParseException]. A bad optional field falls back to its default.
  factory ThemeSpec.fromJson(Map<String, dynamic> json) {
    final version = json['schemaVersion'] ?? 1;
    if (version is! num ||
        version != version.truncate() ||
        version < 1 ||
        version > currentSchemaVersion) {
      throw ThemeSpecParseException(
        'Unsupported theme schemaVersion: $version. '
        'This client supports 1 to $currentSchemaVersion.',
      );
    }
    final id = json['id'];
    if (id is! String || !_idPattern.hasMatch(id)) {
      throw const ThemeSpecParseException(
        'Theme "id" must be 2 to 40 lowercase letters, digits, _ or -.',
      );
    }
    final displayName = json['displayName'];
    if (displayName is! String || displayName.isEmpty) {
      throw const ThemeSpecParseException(
        'Theme "displayName" must be a non-empty string.',
      );
    }
    final colorsJson = json['colors'];
    final bordersJson = json['borders'];
    final semanticJson = json['semantic'];
    final bookJson = json['book'];
    if (colorsJson is! Map || bordersJson is! Map) {
      throw const ThemeSpecParseException(
        'Theme must contain "colors" and "borders" objects.',
      );
    }
    String? text(Object? raw) =>
        raw is String && raw.trim().isNotEmpty ? raw.trim() : null;
    bool flag(String key) => json[key] == true;
    final card = json['card'];
    final focusScale = card is Map ? card['focusScale'] : null;
    final focusEffect = card is Map ? card['focusEffect'] : null;
    final layout = json['layout'];
    final screens = json['screens'];
    return ThemeSpec(
      id: id,
      displayName: displayName,
      description: text(json['description']),
      author: text(json['author']),
      colors: ThemeColorTokens.fromJson(colorsJson.cast<String, dynamic>()),
      borders: ThemeBorderTokens.fromJson(bordersJson.cast<String, dynamic>()),
      semantic: semanticJson is Map
          ? ThemeSemanticTokens.fromJson(semanticJson.cast<String, dynamic>())
          : ThemeSemanticTokens.defaults,
      book: bookJson is Map
          ? ThemeBookTokens.fromJson(bookJson.cast<String, dynamic>())
          : ThemeBookTokens.defaults,
      fontFamily: text(json['fontFamily']),
      bodyFontFamily: text(json['bodyFontFamily']),
      textGlow: _optional(() => _parseTextShadowList(json['textGlow']), const []),
      navColorCycle:
          _optional(() => _parseColorList(json['navColorCycle']), const []),
      transparentNavbarSurface: flag('transparentNavbarSurface'),
      navSurface: ThemeNavSurface.values
          .where((v) => v.name == json['navSurface'])
          .firstOrNull,
      isGlass: flag('isGlass'),
      isPixel: flag('isPixel'),
      accentTitles: flag('accentTitles'),
      edgeGlow: flag('edgeGlow'),
      outlinePanels: flag('outlinePanels'),
      cardFocusScale: focusScale is num && focusScale >= 1.0 && focusScale <= 1.15
          ? focusScale.toDouble()
          : null,
      cardFocusEffect: focusEffect == 'glow'
          ? ThemeCardFocusEffect.glow
          : ThemeCardFocusEffect.ring,
      layout: layout is Map ? layout.cast<String, dynamic>() : null,
      screens: screens is Map ? screens.cast<String, dynamic>() : null,
      sourceJson: json,
    );
  }

  Map<String, dynamic> toJson() => {
        'schemaVersion': currentSchemaVersion,
        'id': id,
        'displayName': displayName,
        if (description != null) 'description': description,
        if (author != null) 'author': author,
        if (fontFamily != null) 'fontFamily': fontFamily,
        if (bodyFontFamily != null) 'bodyFontFamily': bodyFontFamily,
        if (textGlow.isNotEmpty)
          'textGlow': textGlow.map(_encodeTextShadow).toList(),
        if (navColorCycle.isNotEmpty)
          'navColorCycle': navColorCycle.map(_encodeColor).toList(),
        if (transparentNavbarSurface) 'transparentNavbarSurface': true,
        if (navSurface != ThemeNavSurface.solid) 'navSurface': navSurface.name,
        if (isGlass) 'isGlass': true,
        if (isPixel) 'isPixel': true,
        if (accentTitles) 'accentTitles': true,
        if (edgeGlow) 'edgeGlow': true,
        if (outlinePanels) 'outlinePanels': true,
        if (cardFocusScale != null ||
            cardFocusEffect != ThemeCardFocusEffect.ring)
          'card': {
            if (cardFocusScale != null) 'focusScale': cardFocusScale,
            if (cardFocusEffect != ThemeCardFocusEffect.ring)
              'focusEffect': cardFocusEffect.name,
          },
        if (layout != null) 'layout': layout,
        if (screens != null) 'screens': screens,
        'colors': colors.toJson(),
        'borders': borders.toJson(),
        'semantic': semantic.toJson(),
        'book': book.toJson(),
      };
}

class ThemeSpecParseException implements Exception {
  final String message;
  const ThemeSpecParseException(this.message);
  @override
  String toString() => 'ThemeSpecParseException: $message';
}

/// Reads a `#RGB`, `#RRGGBB` or `#AARRGGBB` color, or returns null.
Color? tryParseThemeColor(Object? value) {
  if (value == null) return null;
  try {
    return _parseColor(value, 'color');
  } on ThemeSpecParseException {
    return null;
  }
}

// --- Internal parsing helpers -----------------------------------------------

/// Runs [parse] for an optional field and falls back when the value is bad.
T _optional<T>(T Function() parse, T fallback) {
  try {
    return parse();
  } catch (_) {
    return fallback;
  }
}

Color _parseColor(Object? value, String field) {
  if (value is! String) {
    throw ThemeSpecParseException('Field "$field" must be a hex color string.');
  }
  var hex = value.trim();
  if (hex.startsWith('#')) hex = hex.substring(1);
  if (hex.length == 3) {
    hex = 'FF${hex[0]}${hex[0]}${hex[1]}${hex[1]}${hex[2]}${hex[2]}';
  } else if (hex.length == 6) {
    hex = 'FF$hex';
  }
  if (hex.length != 8) {
    throw ThemeSpecParseException(
      'Field "$field" has invalid color "$value" (expected #RGB, #RRGGBB or #AARRGGBB).',
    );
  }
  final intVal = int.tryParse(hex, radix: 16);
  if (intVal == null) {
    throw ThemeSpecParseException('Field "$field" has invalid color "$value".');
  }
  return Color(intVal);
}

String _encodeColor(Color c) {
  final a = (c.a * 255).round() & 0xFF;
  final r = (c.r * 255).round() & 0xFF;
  final g = (c.g * 255).round() & 0xFF;
  final b = (c.b * 255).round() & 0xFF;
  String h(int v) => v.toRadixString(16).padLeft(2, '0').toUpperCase();
  return '#${h(a)}${h(r)}${h(g)}${h(b)}';
}

BorderSide _parseBorderSide(Object? value, String field) {
  if (value == null) return BorderSide.none;
  if (value is! Map) {
    throw ThemeSpecParseException('Field "$field" must be an object.');
  }
  final map = value.cast<String, dynamic>();
  final colorRaw = map['color'];
  final color = colorRaw == null
      ? const Color(0x00000000)
      : _parseColor(colorRaw, '$field.color');
  final width = (map['width'] as num?)?.toDouble() ?? 1.0;
  if (width < 0 || width > 16) {
    throw ThemeSpecParseException('Field "$field.width" must be between 0 and 16.');
  }
  return BorderSide(color: color, width: width);
}

Map<String, dynamic> _encodeBorderSide(BorderSide s) => {
      'color': _encodeColor(s.color),
      'width': s.width,
    };

BorderRadius _parseBorderRadius(Object? value, String field) {
  if (value is num) {
    final r = value.toDouble();
    if (r < 0 || r > 9999) {
      throw ThemeSpecParseException('Field "$field" out of range.');
    }
    return BorderRadius.all(Radius.circular(r));
  }
  if (value is Map) {
    final map = value.cast<String, dynamic>();
    final tl = (map['topLeft'] as num?)?.toDouble() ?? 0;
    final tr = (map['topRight'] as num?)?.toDouble() ?? 0;
    final bl = (map['bottomLeft'] as num?)?.toDouble() ?? 0;
    final br = (map['bottomRight'] as num?)?.toDouble() ?? 0;
    return BorderRadius.only(
      topLeft: Radius.circular(tl),
      topRight: Radius.circular(tr),
      bottomLeft: Radius.circular(bl),
      bottomRight: Radius.circular(br),
    );
  }
  throw ThemeSpecParseException(
    'Field "$field" must be a number or an object with corner radii.',
  );
}

Object _encodeBorderRadius(BorderRadius r) {
  final tl = r.topLeft.x;
  if (tl == r.topRight.x && tl == r.bottomLeft.x && tl == r.bottomRight.x) {
    return tl;
  }
  return {
    'topLeft': r.topLeft.x,
    'topRight': r.topRight.x,
    'bottomLeft': r.bottomLeft.x,
    'bottomRight': r.bottomRight.x,
  };
}

List<BoxShadow> _parseShadowList(Object? value, String field) {
  if (value == null) return const [];
  if (value is! List) {
    throw ThemeSpecParseException('"$field" must be a list.');
  }
  if (value.length > 8) {
    throw ThemeSpecParseException('"$field" allows at most 8 shadows.');
  }
  return value.map((e) {
    if (e is! Map) {
      throw ThemeSpecParseException('Each "$field" entry must be an object.');
    }
    final map = e.cast<String, dynamic>();
    final color = _parseColor(map['color'], '$field.color');
    final blur = (map['blurRadius'] as num?)?.toDouble() ?? 0;
    final spread = (map['spreadRadius'] as num?)?.toDouble() ?? 0;
    final ox = (map['offsetX'] as num?)?.toDouble() ?? 0;
    final oy = (map['offsetY'] as num?)?.toDouble() ?? 0;
    if (blur < 0 || blur > 64 || spread < -32 || spread > 32) {
      throw ThemeSpecParseException('"$field" values out of range.');
    }
    return BoxShadow(
      color: color,
      blurRadius: blur,
      spreadRadius: spread,
      offset: Offset(ox, oy),
    );
  }).toList(growable: false);
}

Map<String, dynamic> _encodeShadow(BoxShadow s) => {
      'color': _encodeColor(s.color),
      'blurRadius': s.blurRadius,
      'spreadRadius': s.spreadRadius,
      'offsetX': s.offset.dx,
      'offsetY': s.offset.dy,
    };

List<Shadow> _parseTextShadowList(Object? value) {
  if (value == null) return const [];
  if (value is! List) {
    throw const ThemeSpecParseException('"textGlow" must be a list.');
  }
  if (value.length > 8) {
    throw const ThemeSpecParseException('"textGlow" allows at most 8 shadows.');
  }
  return value.map((e) {
    if (e is! Map) {
      throw const ThemeSpecParseException('Each "textGlow" entry must be an object.');
    }
    final map = e.cast<String, dynamic>();
    final color = _parseColor(map['color'], 'textGlow.color');
    final blur = (map['blurRadius'] as num?)?.toDouble() ?? 0;
    final ox = (map['offsetX'] as num?)?.toDouble() ?? 0;
    final oy = (map['offsetY'] as num?)?.toDouble() ?? 0;
    if (blur < 0 || blur > 64) {
      throw const ThemeSpecParseException('"textGlow.blurRadius" out of range.');
    }
    return Shadow(color: color, blurRadius: blur, offset: Offset(ox, oy));
  }).toList(growable: false);
}

Map<String, dynamic> _encodeTextShadow(Shadow s) => {
      'color': _encodeColor(s.color),
      'blurRadius': s.blurRadius,
      'offsetX': s.offset.dx,
      'offsetY': s.offset.dy,
    };

List<Color> _parseColorList(Object? value) {
  if (value == null) return const [];
  if (value is! List) {
    throw const ThemeSpecParseException('"navColorCycle" must be a list.');
  }
  if (value.length > 16) {
    throw const ThemeSpecParseException('"navColorCycle" allows at most 16 colours.');
  }
  return value.indexed.map((entry) {
    final (i, e) = entry;
    return _parseColor(e, 'navColorCycle[$i]');
  }).toList(growable: false);
}
