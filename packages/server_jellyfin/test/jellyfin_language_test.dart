import 'package:server_jellyfin/src/jellyfin_language.dart';
import 'package:test/test.dart';

void main() {
  test('sends codes Jellyfin has a translation for alone', () {
    for (final tag in ['de', 'fr', 'en-GB', 'pt-BR', 'es-419', 'he']) {
      expect(jellyfinAcceptLanguage(tag), tag);
    }
  });

  test('falls back to the region Jellyfin keeps some translations under', () {
    expect(jellyfinAcceptLanguage('en'), 'en, en-US;q=0.9');
    expect(jellyfinAcceptLanguage('bg'), 'bg, bg-BG;q=0.9');
    expect(jellyfinAcceptLanguage('lt'), 'lt, lt-LT;q=0.9');
    expect(jellyfinAcceptLanguage('sl'), 'sl, sl-SI;q=0.9');
  });

  test('falls back from Tagalog to Filipino', () {
    expect(jellyfinAcceptLanguage('tl'), 'tl, fil;q=0.9');
  });

  test('falls back from Chinese to zh-CN, zh-TW and zh-HK', () {
    expect(jellyfinAcceptLanguage('zh'), 'zh, zh-CN;q=0.9');
    expect(jellyfinAcceptLanguage('zh-Hans'), 'zh-Hans, zh-CN;q=0.9');
    expect(jellyfinAcceptLanguage('zh-Hant'), 'zh-Hant, zh-TW;q=0.9');
    expect(jellyfinAcceptLanguage('zh-TW'), 'zh-TW');
    expect(jellyfinAcceptLanguage('zh-Hant-HK'), 'zh-Hant-HK, zh-HK;q=0.9');
  });

  test('falls back from Cantonese to the Chinese codes', () {
    expect(jellyfinAcceptLanguage('yue'), 'yue, zh-HK;q=0.9');
    expect(jellyfinAcceptLanguage('yue-HK'), 'yue-HK, zh-HK;q=0.9');
    expect(jellyfinAcceptLanguage('yue-CN'), 'yue-CN, zh-CN;q=0.9');
  });
}
