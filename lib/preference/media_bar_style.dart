import '../l10n/app_localizations.dart';
import 'user_preferences.dart';

/// The Media Bar Modes, named as the preference stores and syncs them, with
/// what each one draws.
enum MediaBarStyle {
  moonfin,
  makd,
  bookshelf,
  gallery,
  banner,
  aya,
  off;

  /// An unknown or missing value is Moonfin.
  static MediaBarStyle of(String? mode) =>
      values.byName(UserPreferences.normalizeMediaBarMode(mode));

  /// Banner already leaves the first row on screen, so only the other styles
  /// let it peek over the bar.
  bool get allowsRowPeek =>
      this != MediaBarStyle.off && this != MediaBarStyle.banner;

  bool get drawsRatings => switch (this) {
    MediaBarStyle.moonfin ||
    MediaBarStyle.makd ||
    MediaBarStyle.gallery ||
    MediaBarStyle.banner => true,
    MediaBarStyle.bookshelf || MediaBarStyle.aya || MediaBarStyle.off => false,
  };

  String label(AppLocalizations l10n) => switch (this) {
    MediaBarStyle.moonfin => l10n.mediaBarModeMoonfin,
    MediaBarStyle.makd => l10n.mediaBarModeMakd,
    MediaBarStyle.bookshelf => l10n.mediaBarModeBookshelf,
    MediaBarStyle.gallery => l10n.mediaBarModeGallery,
    MediaBarStyle.banner => l10n.mediaBarModeBanner,
    MediaBarStyle.aya => l10n.mediaBarModeAya,
    MediaBarStyle.off => l10n.mediaBarModeOff,
  };
}
