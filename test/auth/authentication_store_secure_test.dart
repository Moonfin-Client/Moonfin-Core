import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/auth/models/user.dart';
import 'package:moonfin/auth/store/authentication_store.dart';
import 'package:moonfin/auth/store/credential_store_base.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Credentials implements CredentialStore {
  final values = <String, String>{};
  bool readsFail = false;
  bool writesFail = false;
  bool _unavailable = false;

  @override
  bool get secureStorageUnavailable => _unavailable;

  @override
  bool consumeSecureStorageUnavailable() {
    final value = _unavailable;
    _unavailable = false;
    return value;
  }

  @override
  Future<void> saveToken(String serverId, String token) async {
    if (writesFail) {
      _unavailable = true;
    } else {
      values[serverId] = token;
    }
  }

  @override
  Future<String?> getToken(String serverId) async {
    if (readsFail) {
      _unavailable = true;
      return null;
    }
    return values[serverId];
  }

  @override
  Future<void> deleteToken(String serverId) async => values.remove(serverId);

  @override
  Future<void> clear() async => values.clear();
}

PrivateUser _user(
  String id, {
  String server = 's1',
  String? token,
  String? plexToken,
  String? account,
}) => PrivateUser(
  id: id,
  name: id,
  serverId: server,
  accessToken: token ?? 'tok-$id',
  plexToken: plexToken,
  lastUsed: DateTime.utc(2026, 12, 25),
  siloAccountId: account,
);

const _siloTokens = {'access_token': 'silo-a', 'refresh_token': 'silo-r'};

Future<AuthenticationStore> _open([CredentialStore? credentials]) async {
  final store = AuthenticationStore(credentials);
  await store.init();
  return store;
}

/// What a build that kept tokens in shared preferences leaves behind.
Future<void> _seedOldRecord() async {
  final old = await _open();
  await old.putUser(_user('u1', plexToken: 'plex-u1'));
  await old.putUser(_user('u2'));
  await old.putUser(_user('u3', server: 's2'));
  await old.putUser(_user('p1', server: 'silo', account: '9'));
  await old.putSiloTokens('silo', '9', _siloTokens);
}

Future<String> _prefsRecord() async =>
    (await SharedPreferences.getInstance()).getString(
      'authentication_store_json',
    )!;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('the first launch moves every token out of shared preferences and '
      'keeps everyone signed in', () async {
    await _seedOldRecord();
    final credentials = _Credentials();

    final store = await _open(credentials);

    final record = await _prefsRecord();
    for (final secret in ['tok-', 'plex-u1', 'silo-a', 'silo-r']) {
      expect(record, isNot(contains(secret)));
    }
    expect(record, contains('"u1"'));
    expect(store.getUser('s1', 'u1')?.accessToken, 'tok-u1');

    final next = await _open(credentials);
    expect(next.getUser('s1', 'u1')?.accessToken, 'tok-u1');
    expect(next.getUser('s1', 'u1')?.plexToken, 'plex-u1');
    expect(next.getUser('s1', 'u2')?.accessToken, 'tok-u2');
    expect(next.getUser('s2', 'u3')?.accessToken, 'tok-u3');
    expect(next.getSiloTokens('silo', '9'), _siloTokens);
  });

  test('tokens stay in shared preferences when the secure write fails', () async {
    await _seedOldRecord();
    final credentials = _Credentials()..writesFail = true;

    final store = await _open(credentials);
    await store.putUser(_user('u4'));

    expect(await _prefsRecord(), contains('tok-u1'));
    expect(await _prefsRecord(), contains('tok-u4'));
    expect(credentials.values, isEmpty);
    expect(credentials.consumeSecureStorageUnavailable(), isFalse);
    expect((await _open()).getUser('s1', 'u4')?.accessToken, 'tok-u4');
  });

  test("a start that can't read secure storage never replaces what it "
      'holds', () async {
    await _seedOldRecord();
    final credentials = _Credentials();
    await _open(credentials);
    final stored = Map.of(credentials.values);

    credentials.readsFail = true;
    final blind = await _open(credentials);
    expect(blind.getUser('s1', 'u1')?.accessToken, isEmpty);
    await blind.putUser(blind.getUser('s1', 'u1')!);
    credentials.readsFail = false;
    expect(credentials.values, stored);

    final next = await _open(credentials);
    expect(next.getUser('s1', 'u1')?.accessToken, 'tok-u1');
    expect(next.getSiloTokens('silo', '9'), _siloTokens);
  });

  test('a sign in while secure storage is out of reach is moved on the next '
      'start', () async {
    final credentials = _Credentials()..readsFail = true;
    final blind = await _open(credentials);
    await blind.putUser(_user('u1'));
    expect(await _prefsRecord(), contains('tok-u1'));

    credentials.readsFail = false;
    final next = await _open(credentials);

    expect(await _prefsRecord(), isNot(contains('tok-u1')));
    expect(next.getUser('s1', 'u1')?.accessToken, 'tok-u1');
  });

  test("signing a user out removes that user's secure copy only", () async {
    await _seedOldRecord();
    final credentials = _Credentials();
    final store = await _open(credentials);

    await store.removeUser('s1', 'u1');

    final secure = credentials.values.values.single;
    expect(secure, isNot(contains('tok-u1')));
    expect(secure, isNot(contains('plex-u1')));
    expect(secure, contains('tok-u2'));
    expect(secure, contains('tok-u3'));
    expect(secure, contains('silo-r'));
  });

  test('a Silo account signed out while secure storage was out of reach '
      'stays signed out', () async {
    await _seedOldRecord();
    final credentials = _Credentials();
    await _open(credentials);

    credentials.readsFail = true;
    final blind = await _open(credentials);
    await blind.removeUser('silo', 'p1');
    credentials.readsFail = false;

    final next = await _open(credentials);
    expect(next.getSiloTokens('silo', '9'), isNull);
    expect(credentials.values.values.single, isNot(contains('silo-r')));
    expect(next.getUser('s1', 'u1')?.accessToken, 'tok-u1');
  });

  test('without secure storage the record is kept the way it was', () async {
    await _seedOldRecord();
    final before = await _prefsRecord();

    final store = await _open();
    await store.putUser(store.getUser('s1', 'u1')!);

    expect(await _prefsRecord(), before);
  });
}
