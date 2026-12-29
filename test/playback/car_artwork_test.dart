import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:moonfin/auth/store/credential_store.dart';
import 'package:moonfin/playback/car_artwork.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Credentials extends Fake implements CredentialStore {
  final values = <String, String>{};
  bool writesFail = false;
  bool _unavailable = false;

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
}

void main() {
  final credentials = _Credentials();

  setUpAll(() {
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    PackageInfo.setMockInitialValues(
      appName: 'Moonfin',
      packageName: 'org.moonfin.androidtv',
      version: '1.0.0',
      buildNumber: '1',
      buildSignature: '',
    );
    SharedPreferences.setMockInitialValues({
      'moonfin_art_tokens': '{"http://10.0.0.9:8096":"ApiKey=old"}',
    });
    GetIt.instance.registerSingleton<CredentialStore>(credentials);
  });

  tearDownAll(() async {
    debugDefaultTargetPlatformOverride = null;
    await GetIt.instance.reset();
  });

  test('moves the tokens an earlier build left in shared preferences', () async {
    await CarArtwork.instance.ensureReady();

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.containsKey('moonfin_art_tokens'), isFalse);
    expect(jsonDecode(credentials.values['artwork']!), {
      'http://10.0.0.9:8096': 'ApiKey=old',
    });
  });

  test('keeps the server token out of the wrapped URI', () async {
    await CarArtwork.instance.ensureReady();

    final jellyfin = CarArtwork.instance.wrap(
      'http://10.0.0.7:8096/Items/1/Images/Primary?tag=a&ApiKey=secret&quality=90',
    )!;
    final emby = CarArtwork.instance.wrap(
      'https://emby.example.com/Items/2/Images/Primary?api_key=other',
    )!;

    expect(
      jellyfin.queryParameters['u'],
      'http://10.0.0.7:8096/Items/1/Images/Primary?tag=a&quality=90',
    );
    expect(
      emby.queryParameters['u'],
      'https://emby.example.com/Items/2/Images/Primary',
    );

    await CarArtwork.instance.persistHosts();
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.containsKey('moonfin_art_tokens'), isFalse);
    expect(jsonDecode(credentials.values['artwork']!), {
      'http://10.0.0.9:8096': 'ApiKey=old',
      'http://10.0.0.7:8096': 'ApiKey=secret',
      'https://emby.example.com:443': 'api_key=other',
    });
  });

  test('falls back to shared preferences without secure storage', () async {
    await CarArtwork.instance.ensureReady();
    credentials.writesFail = true;

    CarArtwork.instance.wrap(
      'http://10.0.0.8:8096/Items/3/Images/Primary?ApiKey=third',
    );
    await CarArtwork.instance.persistHosts();

    final prefs = await SharedPreferences.getInstance();
    expect(
      jsonDecode(prefs.getString('moonfin_art_tokens')!),
      containsPair('http://10.0.0.8:8096', 'ApiKey=third'),
    );
  });
}
