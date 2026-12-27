/// Bare language codes Jellyfin only has a translation for under a region
/// or another code.
const _jellyfinCodes = {
  'bg': 'bg-BG',
  'en': 'en-US',
  'lt': 'lt-LT',
  'sl': 'sl-SI',
  'tl': 'fil',
};

/// The `Accept-Language` value for the BCP-47 [tag]: the tag itself, then
/// the culture code Jellyfin ships that language under when it differs.
String jellyfinAcceptLanguage(String tag) {
  final fallback = _jellyfinCode(tag);
  return fallback == tag ? tag : '$tag, $fallback;q=0.9';
}

String _jellyfinCode(String tag) {
  final parts = tag.split(RegExp('[-_]'));
  final language = parts.first.toLowerCase();
  final script = parts.skip(1).where((p) => p.length == 4).firstOrNull;
  final region = parts.skip(1).where((p) => p.length != 4).firstOrNull;

  if (language == 'zh' || language == 'yue') {
    return switch (region?.toUpperCase()) {
      'CN' || 'SG' => 'zh-CN',
      'HK' || 'MO' => 'zh-HK',
      'TW' => 'zh-TW',
      _ when language == 'yue' => 'zh-HK',
      _ when script?.toLowerCase() == 'hant' => 'zh-TW',
      _ => 'zh-CN',
    };
  }
  if (parts.length == 1) return _jellyfinCodes[language] ?? tag;
  return tag;
}
