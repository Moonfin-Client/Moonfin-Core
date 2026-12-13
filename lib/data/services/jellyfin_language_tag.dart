import 'dart:ui';

/// The `Accept-Language` value Jellyfin matches [locale] against. Jellyfin
/// only has Chinese under `zh-CN`, `zh-TW` and `zh-HK`, so Chinese and
/// Cantonese locales are mapped onto those.
String jellyfinLanguageTag(Locale locale) {
  final language = locale.languageCode;
  final country = locale.countryCode;
  if (language == 'yue') return country == 'CN' ? 'zh-CN' : 'zh-HK';
  if (language != 'zh') return locale.toLanguageTag();
  if (country == 'HK' || country == 'MO') return 'zh-HK';
  if (country == 'TW' || locale.scriptCode == 'Hant') return 'zh-TW';
  return 'zh-CN';
}
