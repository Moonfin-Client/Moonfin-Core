import 'dart:io';

import 'package:cronet_http/cronet_http.dart';
import 'package:http/http.dart' as http;
import 'package:jni/jni.dart' show JThrowable;
import 'package:server_core/server_core.dart';

import 'native_read_adapter.dart';

// Embedded Android builds use Cronet unless explicitly rolled back.
const _enabled = bool.fromEnvironment(
  'MOONFIN_NATIVE_HTTP',
  defaultValue: bool.fromEnvironment('cronetHttpNoPlay'),
);

void installNativeTransport(bool Function(Uri) isConfigured) {
  if (!_enabled || !Platform.isAndroid) return;
  nativeServerTransport = NativeServerTransport(
    isConfigured: isConfigured,
    create: () {
      final client = createCronetClient();
      return client == null ? null : NativeReadAdapter(client);
    },
  );
}

http.Client? createCronetClient() {
  try {
    final engine = CronetEngine.build(
      cacheMode: CacheMode.disabled,
      enableHttp2: true,
      enableQuic: true,
      userAgent: serverUserAgent,
    );
    return CronetClient.fromCronetEngine(engine, closeEngine: true);
  } on JThrowable catch (error) {
    // Provider selection happens synchronously, before send. Never catch a
    // request failure here, including a failure to establish trust.
    if (!error.message.contains(
          'All available Cronet providers are disabled',
        ) &&
        !error.message.contains('Unable to find any Cronet provider')) {
      rethrow;
    }
    error.release();
    return null;
  }
}
