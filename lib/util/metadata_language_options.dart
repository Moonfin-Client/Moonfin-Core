import '../l10n/app_localizations.dart';
import 'language_codes.dart';

/// The Metadata language choices: the server's, the app's interface
/// language, then the app's languages by their ISO 639-1 code, which is what
/// Jellyfin's metadata providers take.
Map<String, String> metadataLanguageOptions(AppLocalizations l10n) {
  final iso3ToIso1 = {
    for (final entry in kIso6391To6392.entries) entry.value: entry.key,
  };
  return {
    '': l10n.metadataLanguageServer,
    'app': l10n.metadataLanguageApp,
    for (final entry in supportedLanguageOptions.entries)
      ?iso3ToIso1[entry.key]: entry.value,
  };
}
