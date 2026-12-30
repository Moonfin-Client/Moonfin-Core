import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/services/iptv/m3u_parser.dart';

void main() {
  test('reads channels, groups, logos, numbers and the guide address', () {
    final result = parseM3uPlaylist('''
#EXTM3U url-tvg="http://guide.example/epg.xml.gz"
#EXTINF:-1 tvg-id="espn.us" tvg-name="ESPN" tvg-logo="http://logo/espn.png" tvg-chno="101" group-title="US | Sports",ESPN HD
http://host/live/1.ts
#EXTINF:-1 tvg-id="cnn.us" group-title="US | News",CNN
http://host/live/2.ts
#EXTINF:-1 group-title="US | Sports",NFL Network
http://host/live/3.ts
''');
    expect(result.guideUrl, 'http://guide.example/epg.xml.gz');
    expect(result.groups, ['US | Sports', 'US | News']);
    expect(result.channels, hasLength(3));
    final espn = result.channels.first;
    expect(espn.name, 'ESPN HD');
    expect(espn.number, '101');
    expect(espn.logoUrl, 'http://logo/espn.png');
    expect(espn.epgChannelId, 'espn.us');
    expect(espn.streamUrl, 'http://host/live/1.ts');
    expect(espn.groups, ['US | Sports']);
    expect(result.channels.last.epgChannelId, isNull);
  });

  test('a comma inside a quoted attribute does not end the attributes', () {
    final result = parseM3uPlaylist(
      '#EXTM3U\n'
      '#EXTINF:-1 tvg-name="Sports, Live" group-title="A,B",Real Name\n'
      'http://host/1\n',
    );
    expect(result.channels.single.name, 'Real Name');
    expect(result.channels.single.groups, ['A,B']);
  });

  test('a channel in several groups lists each', () {
    final result = parseM3uPlaylist(
      '#EXTM3U\n#EXTINF:-1 group-title="News; Local ;",WXYZ\nhttp://h/1\n',
    );
    expect(result.channels.single.groups, ['News', 'Local']);
    expect(result.groups, ['News', 'Local']);
  });

  test('copes with a byte order mark, CRLF and stray lines', () {
    final result = parseM3uPlaylist(
      '\uFEFF#EXTM3U\r\n#EXTVLCOPT:network-caching=1000\r\n'
      '#EXTINF:-1,One\r\nhttp://h/1\r\n\r\n#EXTINF:-1,Two\r\nhttp://h/2\r\n',
    );
    expect(result.channels.map((c) => c.name), ['One', 'Two']);
  });

  test('channels sharing a guide id still get ids of their own', () {
    final result = parseM3uPlaylist(
      '#EXTM3U\n'
      '#EXTINF:-1 tvg-id="abc",One\nhttp://h/1\n'
      '#EXTINF:-1 tvg-id="abc",Two\nhttp://h/2\n',
    );
    final ids = result.channels.map((c) => c.streamId).toSet();
    expect(ids, hasLength(2));
  });

  test('empty playlists and orphan stream lines yield no channels', () {
    expect(parseM3uPlaylist('').channels, isEmpty);
    expect(parseM3uPlaylist('#EXTM3U\nhttp://h/orphan\n').channels, isEmpty);
  });

  test('comma-separated url-tvg picks the first http(s) guide URL', () {
    final result = parseM3uPlaylist(
      '#EXTM3U url-tvg="ftp://bad.example/a.xml, https://good.example/epg.xml.gz , https://other.example/b.xml"\n',
    );
    expect(result.guideUrl, 'https://good.example/epg.xml.gz');
  });
}
