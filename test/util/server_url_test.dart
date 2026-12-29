import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/util/server_url.dart';
import 'package:server_core/server_core.dart';

class _Client extends Fake implements MediaServerClient {
  _Client({this.token = 'tok', this.type = ServerType.jellyfin});

  final String? token;
  final ServerType type;

  @override
  String? get accessToken => token;

  @override
  ServerType get serverType => type;
}

void main() {
  group('normalizeServerBaseUrl', () {
    test('ignores a trailing slash', () {
      expect(
        normalizeServerBaseUrl('https://media.example.com/'),
        normalizeServerBaseUrl('https://media.example.com'),
      );
    });

    test('ignores a web client path suffix', () {
      expect(
        normalizeServerBaseUrl('https://media.example.com/web/index.html'),
        normalizeServerBaseUrl('https://media.example.com'),
      );
      expect(
        normalizeServerBaseUrl('https://media.example.com/web'),
        normalizeServerBaseUrl('https://media.example.com'),
      );
    });

    test('ignores an explicit default port', () {
      expect(
        normalizeServerBaseUrl('https://media.example.com:443'),
        normalizeServerBaseUrl('https://media.example.com'),
      );
      expect(
        normalizeServerBaseUrl('http://media.example.com:80'),
        normalizeServerBaseUrl('http://media.example.com'),
      );
    });

    test('ignores host casing', () {
      expect(
        normalizeServerBaseUrl('https://Media.Example.COM'),
        normalizeServerBaseUrl('https://media.example.com'),
      );
    });

    test('converts internationalized hostnames to IDNA ASCII', () {
      expect(
        normalizeServerBaseUrl('https://éxâmplê.example'),
        'https://xn--xmpl-boa4bm.example',
      );
      expect(
        normalizeServerBaseUrl('éxâmplê.example'),
        'xn--xmpl-boa4bm.example',
      );
      expect(
        normalizeServerBaseUrl('https://media.éxâmplê.example:8443/jellyfin/'),
        'https://media.xn--xmpl-boa4bm.example:8443/jellyfin',
      );
      expect(
        normalizeServerBaseUrl('https://xn--xmpl-boa4bm.example'),
        'https://xn--xmpl-boa4bm.example',
      );
    });

    // Punycode is what the user sees as well as what we store. This one
    // decodes to a Cyrillic lookalike of apple.com, and the address sits on
    // the screen where someone picks which server to sign in to.
    test('leaves a Punycode hostname encoded', () {
      expect(
        normalizeServerBaseUrl('https://xn--80ak6aa92e.com'),
        'https://xn--80ak6aa92e.com',
      );
    });

    test('keeps a reverse proxy path prefix', () {
      expect(
        normalizeServerBaseUrl('https://example.com/jellyfin/'),
        'https://example.com/jellyfin',
      );
    });

    test('keeps a non-default port', () {
      expect(
        normalizeServerBaseUrl('http://192.168.1.5:8096/'),
        'http://192.168.1.5:8096',
      );
    });

    test('keeps the brackets around an IPv6 address', () {
      expect(
        normalizeServerBaseUrl('http://[fd00::2]:8096/'),
        'http://[fd00::2]:8096',
      );
      expect(normalizeServerBaseUrl('[fd00::2]:8096'), '[fd00::2]:8096');
    });

    test('still separates genuinely different servers', () {
      expect(
        normalizeServerBaseUrl('https://media.example.com'),
        isNot(normalizeServerBaseUrl('http://192.168.1.5:8096')),
      );
    });
  });

  group('tokenAuthedUrl', () {
    test('each server reads the token under its own name', () {
      expect(
        tokenAuthedUrl(_Client(), 'http://s/x.jpg'),
        'http://s/x.jpg?ApiKey=tok',
      );
      expect(
        tokenAuthedUrl(_Client(type: ServerType.emby), 'http://s/x.jpg'),
        'http://s/x.jpg?api_key=tok',
      );
    });

    test('joins onto a url that already carries a query', () {
      expect(
        tokenAuthedUrl(_Client(), 'http://s/x.jpg?mediaSourceId=abc'),
        'http://s/x.jpg?mediaSourceId=abc&ApiKey=tok',
      );
    });

    test('leaves a url that already authenticates itself alone', () {
      for (final url in [
        'http://s/x.jpg?ApiKey=zzz',
        'http://s/x.jpg?api_key=zzz',
        'http://s/x.jpg?X-Emby-Token=zzz',
        'http://s/x.jpg?w=1&X-Plex-Token=zzz',
      ]) {
        expect(tokenAuthedUrl(_Client(), url), url);
      }
    });

    test('nothing to add without a token', () {
      expect(tokenAuthedUrl(_Client(token: null), 'http://s/x.jpg'),
          'http://s/x.jpg');
      expect(tokenAuthedUrl(_Client(token: ''), 'http://s/x.jpg'),
          'http://s/x.jpg');
      expect(tokenAuthedUrl(_Client(), null), isNull);
    });

    test('a token with url characters is escaped', () {
      expect(
        tokenAuthedUrl(_Client(token: 'a b/c+d'), 'http://s/x.jpg'),
        'http://s/x.jpg?ApiKey=a+b%2Fc%2Bd',
      );
    });
  });

  group('serverDisplayAddress', () {
    test('preserves a Unicode hostname entered by the user', () {
      expect(
        serverDisplayAddress(
          enteredAddress: 'https://bücher.de',
          resolvedAddress: 'https://xn--bcher-kva.de',
        ),
        'https://bücher.de',
      );
      expect(
        serverDisplayAddress(
          enteredAddress: 'media.bücher.de',
          resolvedAddress: 'https://media.xn--bcher-kva.de:8443/jellyfin',
        ),
        'https://media.bücher.de:8443/jellyfin',
      );
    });

    test('does not decode explicitly entered Punycode', () {
      expect(
        serverDisplayAddress(
          enteredAddress: 'https://xn--80ak6aa92e.com',
          resolvedAddress: 'https://xn--80ak6aa92e.com',
        ),
        isNull,
      );
    });

    test('does not carry an entered hostname across a redirect', () {
      expect(
        serverDisplayAddress(
          enteredAddress: 'https://bücher.de',
          resolvedAddress: 'https://example.com',
        ),
        isNull,
      );
    });

    test('has nothing to keep for a plain ASCII address', () {
      expect(
        serverDisplayAddress(
          enteredAddress: '192.168.1.5:8096',
          resolvedAddress: 'http://192.168.1.5:8096',
        ),
        isNull,
      );
      expect(
        serverDisplayAddress(
          enteredAddress: 'media.example.com',
          resolvedAddress: 'https://media.example.com',
        ),
        isNull,
      );
    });
  });

  group('quickConnectApprovalUrl', () {
    test('points at the web client with the code filled in', () {
      expect(
        quickConnectApprovalUrl('https://media.example.com', '123456'),
        'https://media.example.com/web/#/quickconnect?code=123456',
      );
    });

    test('drops the spaces the screen puts in the code', () {
      expect(
        quickConnectApprovalUrl('https://media.example.com', '123 456'),
        'https://media.example.com/web/#/quickconnect?code=123456',
      );
    });

    test('keeps a reverse proxy base path', () {
      expect(
        quickConnectApprovalUrl('https://example.com/jellyfin/', '123456'),
        'https://example.com/jellyfin/web/#/quickconnect?code=123456',
      );
    });

    test('does not double a web client path already on the address', () {
      expect(
        quickConnectApprovalUrl(
          'https://media.example.com/web/index.html',
          '123456',
        ),
        'https://media.example.com/web/#/quickconnect?code=123456',
      );
    });

    test('keeps a non default port', () {
      expect(
        quickConnectApprovalUrl('http://192.168.1.10:8096', '123456'),
        'http://192.168.1.10:8096/web/#/quickconnect?code=123456',
      );
    });

    test('is null without an address or a code', () {
      expect(quickConnectApprovalUrl('', '123456'), isNull);
      expect(quickConnectApprovalUrl('  ', '123456'), isNull);
      expect(quickConnectApprovalUrl('https://media.example.com', ''), isNull);
      expect(quickConnectApprovalUrl('https://media.example.com', ' '), isNull);
    });
  });

  group('quickConnectMoonbaseUrl', () {
    test('keeps a base path and drops the spaces in the code', () {
      expect(
        quickConnectMoonbaseUrl('https://example.com/jellyfin/', '123 456'),
        'https://example.com/jellyfin/Moonfin/QuickConnect/123456',
      );
    });

    test('is null without an address or a code', () {
      expect(quickConnectMoonbaseUrl('', '123456'), isNull);
      expect(quickConnectMoonbaseUrl('https://media.example.com', ' '), isNull);
    });
  });

  group('withoutTokenParam', () {
    test('takes the token out wherever it sits in the query', () {
      expect(withoutTokenParam('http://s/a.jpg?api_key=k'), 'http://s/a.jpg');
      expect(
        withoutTokenParam('http://s/a.jpg?tag=1&X-Plex-Token=k'),
        'http://s/a.jpg?tag=1',
      );
      expect(
        withoutTokenParam('http://s/a.jpg?ApiKey=k&tag=1#v=2'),
        'http://s/a.jpg?tag=1#v=2',
      );
      expect(
        withoutTokenParam('http://s/a.jpg?tag=1&token=k&w=2'),
        'http://s/a.jpg?tag=1&w=2',
      );
    });

    test('leaves a URL without one alone', () {
      const url = 'http://s/a.jpg?tag=1&mytoken=k&url=%2Fb%3Fapi_key%3Dk';
      expect(withoutTokenParam(url), url);
      expect(tokenParamOf(url), isNull);
    });

    test('tokenParamOf gives the parameter as written', () {
      expect(tokenParamOf('http://s/a.jpg?tag=1&ApiKey=k&w=2'), 'ApiKey=k');
    });
  });
}
