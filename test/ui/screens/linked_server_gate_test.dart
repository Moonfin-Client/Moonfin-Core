import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/auth/models/server.dart';
import 'package:moonfin/ui/screens/linked_server_gate.dart';
import 'package:server_core/server_core.dart';

Server _server(String id, String address) => Server(
  id: id,
  name: id,
  address: address,
  version: '',
  serverType: ServerType.jellyfin,
  dateAdded: DateTime(2026),
  dateLastAccessed: DateTime(2026),
);

void main() {
  final servers = [
    _server('a', 'https://media.example.com/a'),
    _server('b', 'https://media.example.com/b/'),
    _server('emby', 'https://emby.example.com/emby'),
  ];

  test('servers on one host are told apart by their path', () {
    expect(savedServerAt('https://media.example.com/b', servers)?.id, 'b');
    expect(savedServerAt('https://Media.example.com/a/', servers)?.id, 'a');
    expect(savedServerAt('https://media.example.com/c', servers), isNull);
  });

  test("an Emby invite finds its server behind a proxy's path", () {
    final emby = [
      _server('other', 'https://media.example.com/other/emby'),
      _server('media', 'https://media.example.com/media/emby'),
    ];
    expect(savedServerAt('https://media.example.com/media', emby)?.id, 'media');
  });

  test('an address without a path matches on the host alone', () {
    expect(savedServerAt('https://emby.example.com', servers)?.id, 'emby');
    expect(savedServerAt('https://emby.example.com:8920', servers), isNull);
    expect(savedServerAt(null, servers), isNull);
  });
}
