import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/services/jellyfin_language_tag.dart';

void main() {
  test('leaves languages Jellyfin matches by themselves alone', () {
    expect(jellyfinLanguageTag(const Locale('de')), 'de');
    expect(jellyfinLanguageTag(const Locale('pt', 'BR')), 'pt-BR');
  });

  test('maps Chinese onto the three codes Jellyfin has', () {
    expect(jellyfinLanguageTag(const Locale('zh')), 'zh-CN');
    expect(
      jellyfinLanguageTag(const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hans')),
      'zh-CN',
    );
    expect(
      jellyfinLanguageTag(const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant')),
      'zh-TW',
    );
    expect(jellyfinLanguageTag(const Locale('zh', 'TW')), 'zh-TW');
    expect(jellyfinLanguageTag(const Locale('zh', 'HK')), 'zh-HK');
  });

  test('maps Cantonese onto the Chinese codes', () {
    expect(jellyfinLanguageTag(const Locale('yue')), 'zh-HK');
    expect(jellyfinLanguageTag(const Locale('yue', 'HK')), 'zh-HK');
    expect(jellyfinLanguageTag(const Locale('yue', 'CN')), 'zh-CN');
  });
}
