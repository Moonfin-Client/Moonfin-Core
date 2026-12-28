import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:flutter_driver/driver_extension.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:moonfin/data/preview/sample_catalog.dart';
import 'package:moonfin/main.dart' as app;
import 'package:moonfin/preview/preview_mode.dart';
import 'package:moonfin/preview/preview_session.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Moonfin on the sample library in web/preview, with Flutter Driver commands
/// for screenshots and taps. PROFILE is `desktop`, `tv` or `mobile`:
///
///     flutter run -d linux -t test_driver/sample_app.dart --dart-define=PROFILE=tv
const _profile = String.fromEnvironment('PROFILE', defaultValue: 'desktop');

Future<void> main() async {
  // The sample session signs out every saved server, so the real keyring,
  // preferences and files have to stay out of its reach.
  FlutterSecureStorage.setMockInitialValues({});
  SharedPreferences.setMockInitialValues({});
  final files = Directory('${Directory.systemTemp.path}/moonfin_sample')
    ..createSync();
  PathProviderPlatform.instance = _TempPaths(files.path);
  PreviewMode.activate({'profile': _profile, 'source': 'sample'});
  await PreviewMode.isolatePreferences();

  final library = await _serve('web/preview');
  loadSampleCatalog = () => SampleCatalog.load(library.resolve('library.json'));

  // enableFlutterDriverExtension brings its own binding, which can't sit next
  // to ScrollSensitivityBinding. Late, because it needs the app's binding.
  late final driver = FlutterDriverExtension(null, false, false);
  registerExtension(
    'ext.flutter.driver',
    (_, params) async =>
        ServiceExtensionResponse.result(jsonEncode(await driver.call(params))),
  );

  app.main();
}

Future<Uri> _serve(String folder) async {
  final root = Directory(folder).absolute.uri;
  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
  server.listen((request) async {
    final file = File.fromUri(root.resolve(request.uri.path.substring(1)));
    if (file.path.startsWith(root.toFilePath()) && file.existsSync()) {
      await request.response.addStream(file.openRead());
    } else {
      request.response.statusCode = HttpStatus.notFound;
    }
    await request.response.close();
  });
  return Uri.parse('http://127.0.0.1:${server.port}/');
}

class _TempPaths extends PathProviderPlatform {
  _TempPaths(this._root);

  final String _root;

  @override
  Future<String?> getTemporaryPath() async => _root;
  @override
  Future<String?> getApplicationSupportPath() async => _root;
  @override
  Future<String?> getApplicationDocumentsPath() async => _root;
  @override
  Future<String?> getApplicationCachePath() async => _root;
}
