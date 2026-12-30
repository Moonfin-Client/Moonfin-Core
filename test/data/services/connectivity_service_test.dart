import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moonfin/data/services/connectivity_service.dart';
import 'package:server_core/server_core.dart';
import 'package:server_emby/server_emby.dart';
import 'package:server_silo/server_silo.dart';

class _MockConnectivity extends Mock implements Connectivity {}

class _MockMediaServerClient extends Mock implements MediaServerClient {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late HttpServer server;
  late _MockConnectivity connectivity;
  var failuresLeft = 0;
  var probes = 0;
  var answer = HttpStatus.ok;

  // How long the server takes to answer. Null never answers, like a link that
  // reports up but routes nowhere.
  Duration? answerDelay = Duration.zero;

  // A ping body labelled json. Empty means no body, as in every other case.
  var pingBody = '';

  var paths = <String>[];

  setUp(() async {
    // The test binding answers every request with a 400, and the probe has to
    // reach the server on the loopback for these to mean anything.
    HttpOverrides.global = null;
    await GetIt.instance.reset();
    failuresLeft = 0;
    probes = 0;
    answer = HttpStatus.ok;
    answerDelay = Duration.zero;
    pingBody = '';
    paths = [];
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    server.listen((request) async {
      probes++;
      paths.add(request.uri.path);
      final delay = answerDelay;
      if (delay == null) return;
      if (delay > Duration.zero) await Future<void>.delayed(delay);
      request.response.statusCode = failuresLeft > 0
          ? HttpStatus.serviceUnavailable
          : answer;
      if (failuresLeft > 0) failuresLeft--;
      if (pingBody.isNotEmpty) {
        request.response.headers.contentType = ContentType.json;
        request.response.write(pingBody);
      }
      await request.response.close();
    });

    // The probe asks the client's own ping. Emby's is the one that meets a
    // 401 from a remote server and a plain text body.
    final baseUrl = 'http://${server.address.address}:${server.port}';
    final client = _MockMediaServerClient();
    when(() => client.serverType).thenReturn(ServerType.jellyfin);
    when(() => client.systemApi)
        .thenReturn(EmbySystemApi(Dio(BaseOptions(baseUrl: baseUrl))));
    GetIt.instance.registerSingleton<MediaServerClient>(client);

    connectivity = _MockConnectivity();
    when(
      () => connectivity.onConnectivityChanged,
    ).thenAnswer((_) => const Stream.empty());
  });

  tearDown(() async {
    await server.close(force: true);
    await GetIt.instance.reset();
  });

  ConnectivityService serviceOnline({
    required bool online,
    Duration troubleGap = const Duration(seconds: 15),
    Duration resumeGap = const Duration(seconds: 30),
  }) {
    when(() => connectivity.checkConnectivity()).thenAnswer(
      (_) async => [online ? ConnectivityResult.wifi : ConnectivityResult.none],
    );
    return ConnectivityService(
      connectivity: connectivity,
      retryBase: const Duration(milliseconds: 50),
      troubleGap: troubleGap,
      resumeGap: resumeGap,
      troubleDelay: Duration.zero,
    );
  }

  // Startup would otherwise wait out both pings before the downloads catalog.
  test('a server that never answers counts as down once the budget runs out',
      () async {
    answerDelay = null;
    final service = serviceOnline(online: true);
    addTearDown(service.dispose);

    final watch = Stopwatch()..start();
    await service.recheckNow(budget: const Duration(milliseconds: 200));
    expect(watch.elapsed, lessThan(const Duration(seconds: 1)));
    expect(service.canReachServer, isFalse);

    // Let the probe that is still waiting fail before the service goes away.
    await server.close(force: true);
    await service.recheckNow();
    expect(service.canReachServer, isFalse);
  });

  // The budget only decides for now: a slow server that does answer is back
  // as soon as its answer lands, not cut off on every retry.
  test('a slow server that answers after the budget is reachable again',
      () async {
    answerDelay = const Duration(milliseconds: 500);
    final service = serviceOnline(online: true);
    addTearDown(service.dispose);

    await service.recheckNow(budget: const Duration(milliseconds: 100));
    expect(service.canReachServer, isFalse);

    await Future<void>.delayed(const Duration(milliseconds: 1500));
    expect(service.canReachServer, isTrue);
    expect(probes, 1);
  });

  // The probe the server client's arrival starts has usually just answered,
  // and asking again behind the session's first requests could run past the
  // budget on a server that is fine.
  test('startup trusts an answer from a moment ago', () async {
    final service = serviceOnline(online: true);
    addTearDown(service.dispose);

    await service.recheckNow();
    expect(probes, 1);

    await service.recheckNow(budget: const Duration(milliseconds: 100));
    expect(probes, 1);
    expect(service.canReachServer, isTrue);
  });

  // An account switch hands over a server nobody has asked yet, and startup
  // opens before that server's probe is back.
  void registerDeadServer() {
    final dead = _MockMediaServerClient();
    when(() => dead.serverType).thenReturn(ServerType.jellyfin);
    when(() => dead.systemApi).thenReturn(
      EmbySystemApi(Dio(BaseOptions(baseUrl: 'http://127.0.0.1:1'))),
    );
    GetIt.instance
      ..unregister<MediaServerClient>()
      ..registerSingleton<MediaServerClient>(dead);
  }

  test('startup asks again after a switch to another server', () async {
    final service = serviceOnline(online: true);
    addTearDown(service.dispose);

    await service.onServerClientReady('a');
    expect(service.canReachServer, isTrue);

    registerDeadServer();
    unawaited(service.onServerClientReady('b'));
    await service.recheckNow(budget: const Duration(seconds: 1));
    expect(service.canReachServer, isFalse);
  });

  test('a late answer from the last server doesn\'t stand in for the next',
      () async {
    answerDelay = const Duration(milliseconds: 300);
    final service = serviceOnline(online: true);
    addTearDown(service.dispose);

    final first = service.onServerClientReady('a');
    registerDeadServer();
    unawaited(service.onServerClientReady('b'));
    await first;
    await service.recheckNow(budget: const Duration(seconds: 1));
    expect(service.canReachServer, isFalse);
  });

  // Startup's token check pinging into the void is the same verdict, and
  // taking it keeps the session's next requests off the dead link.
  test('an unanswered ping marks the server down until a retry answers',
      () async {
    final service = serviceOnline(online: true);
    addTearDown(service.dispose);

    service.reportServerUnanswered();
    expect(service.canReachServer, isFalse);
    expect(probes, 0);

    await Future<void>.delayed(const Duration(milliseconds: 400));
    expect(service.canReachServer, isTrue);
    expect(probes, 1);
  });

  // Nothing else re-asks while the verdict stands, so a lost probe has to be
  // retried on its own.
  test('keeps probing until the server answers', () async {
    failuresLeft = 2;
    final service = serviceOnline(online: true);
    addTearDown(service.dispose);

    await service.recheckNow();
    expect(service.canReachServer, isFalse);

    await Future<void>.delayed(const Duration(milliseconds: 400));
    expect(service.canReachServer, isTrue);
    expect(probes, 3);
  });

  // A pooled connection the server already dropped fails the same way a server
  // that went away does, and one of those used to send the whole app to the
  // downloads catalog.
  test('one lost probe does not send the app offline', () async {
    failuresLeft = 1;
    final service = serviceOnline(online: true);
    addTearDown(service.dispose);

    await service.recheckNow();

    expect(service.canReachServer, isTrue);
    expect(probes, 2);
  });

  // Startup, a network flip and the retry can all ask at once. Two probes would
  // each open a connection and each read the verdict from before either
  // answered, which reported the server unreachable twice over.
  test('overlapping probes share one request', () async {
    final service = serviceOnline(online: true);
    addTearDown(service.dispose);

    await Future.wait([
      service.recheckNow(),
      service.recheckNow(),
      service.recheckNow(),
    ]);

    expect(probes, 1);
    expect(service.canReachServer, isTrue);
  });

  test('a ping turned down for its missing token still counts', () async {
    answer = HttpStatus.unauthorized;
    final service = serviceOnline(online: true);
    addTearDown(service.dispose);

    await service.recheckNow();

    expect(service.canReachServer, isTrue);
    expect(probes, 1);
  });

  // A proxy can label Emby's plain text ping as json. Decoding it used to fail
  // the probe and send every browse call to the downloads catalog.
  test('a ping body that is not json still counts as reachable', () async {
    pingBody = 'Emby Server';
    final service = serviceOnline(online: true);
    addTearDown(service.dispose);

    await service.recheckNow();

    expect(service.canReachServer, isTrue);
    expect(probes, 1);
  });

  // Jellyfin always answers the ping, so a 404 is an address that isn't the
  // server anymore, and a 502 is a proxy with nothing behind it.
  test('any other refusal still counts as down', () async {
    for (final status in [HttpStatus.notFound, HttpStatus.badGateway]) {
      answer = status;
      final service = serviceOnline(online: true);

      await service.recheckNow();

      expect(service.canReachServer, isFalse, reason: '$status');
      service.dispose();
    }
  });

  test('asks the server type its own route', () async {
    final service = serviceOnline(online: true);
    addTearDown(service.dispose);

    await service.recheckNow();
    expect(paths, ['/System/Ping']);

    // Silo has no /System/Ping, so its public identity read stands in.
    final silo = SiloMediaServerClient(
      baseUrl: 'http://${server.address.address}:${server.port}',
      deviceInfo: const DeviceInfo(
        id: 'device',
        name: 'Test Mac',
        appName: 'Moonfin',
        appVersion: '1.0.0',
      ),
    );
    GetIt.instance
      ..unregister<MediaServerClient>()
      ..registerSingleton<MediaServerClient>(silo);
    paths.clear();

    await service.recheckNow();
    expect(paths, ['/api/v2/system/identity']);
    expect(service.canReachServer, isTrue);
  });

  test('stays offline without retrying when nothing answers', () async {
    failuresLeft = 99;
    final service = serviceOnline(online: false);
    addTearDown(service.dispose);

    await service.recheckNow();
    expect(service.canReachServer, isFalse);

    await Future<void>.delayed(const Duration(milliseconds: 300));
    expect(probes, 2);
  });

  test('reaches a server that answers with no network reported', () async {
    final service = serviceOnline(online: false);
    addTearDown(service.dispose);

    await service.recheckNow();
    expect(service.canReachServer, isTrue);
    expect(probes, 1);
  });

  test('losing only the internet keeps a LAN server reachable', () async {
    final events = StreamController<List<ConnectivityResult>>();
    addTearDown(events.close);
    when(() => connectivity.onConnectivityChanged)
        .thenAnswer((_) => events.stream);
    final service = serviceOnline(online: true)..initialize();
    addTearDown(service.dispose);
    await Future<void>.delayed(const Duration(milliseconds: 100));

    events.add([ConnectivityResult.none]);
    await Future<void>.delayed(const Duration(milliseconds: 100));
    expect(service.canReachServer, isTrue);
    expect(probes, 2);
  });

  // The launch check runs before sign-in registers a client to ping.
  test('sign-in finds the server with no network reported', () async {
    final client = GetIt.instance<MediaServerClient>();
    await GetIt.instance.unregister<MediaServerClient>();
    final service = serviceOnline(online: false);
    addTearDown(service.dispose);
    await service.recheckNow();
    expect(service.canReachServer, isFalse);

    GetIt.instance.registerSingleton<MediaServerClient>(client);
    await service.onServerClientReady('server');
    expect(service.canReachServer, isTrue);
  });

  group('a server that goes down while the network stays up', () {
    Future<ConnectivityService> started({
      Duration troubleGap = const Duration(seconds: 15),
      Duration resumeGap = const Duration(seconds: 30),
    }) async {
      final service = serviceOnline(
        online: true,
        troubleGap: troubleGap,
        resumeGap: resumeGap,
      )..initialize();
      addTearDown(service.dispose);
      await Future<void>.delayed(const Duration(milliseconds: 100));
      expect(service.canReachServer, isTrue);
      probes = 0;
      return service;
    }

    test('a dropped socket probes and marks it down', () async {
      final service = await started();
      answer = HttpStatus.serviceUnavailable;

      service.reportServerTrouble();
      await Future<void>.delayed(const Duration(milliseconds: 30));

      expect(service.canReachServer, isFalse);
    });

    test('the retry marks it reachable once it answers again', () async {
      final service = await started();
      answer = HttpStatus.serviceUnavailable;
      service.reportServerTrouble();
      await Future<void>.delayed(const Duration(milliseconds: 30));
      expect(service.canReachServer, isFalse);

      answer = HttpStatus.ok;
      await Future<void>.delayed(const Duration(milliseconds: 300));

      expect(service.canReachServer, isTrue);
    });

    test('a dropped socket to a server that answers changes nothing', () async {
      final service = await started();

      service.reportServerTrouble();
      await Future<void>.delayed(const Duration(milliseconds: 30));

      expect(service.canReachServer, isTrue);
      expect(probes, 1);
    });

    test('drops close together probe once', () async {
      final service = await started();

      service.reportServerTrouble();
      service.reportServerTrouble();
      await Future<void>.delayed(const Duration(milliseconds: 30));
      service.reportServerTrouble();
      await Future<void>.delayed(const Duration(milliseconds: 30));

      expect(probes, 1);
    });

    test('drops while it already counts as down leave it to the retry',
        () async {
      final service = await started(troubleGap: Duration.zero);
      answer = HttpStatus.serviceUnavailable;
      service.reportServerTrouble();
      await Future<void>.delayed(const Duration(milliseconds: 30));
      final afterProbe = probes;

      service.reportServerTrouble();
      await Future<void>.delayed(const Duration(milliseconds: 10));

      expect(probes, afterProbe);
    });

    test('coming back to the app asks the server again', () async {
      final service = await started();
      answer = HttpStatus.serviceUnavailable;

      service.onAppResumed();
      await Future<void>.delayed(const Duration(milliseconds: 30));

      expect(service.canReachServer, isFalse);
    });

    test('coming back again soon after does not ask again', () async {
      final service = await started();

      service.onAppResumed();
      await Future<void>.delayed(const Duration(milliseconds: 30));
      service.onAppResumed();
      await Future<void>.delayed(const Duration(milliseconds: 30));

      expect(probes, 1);
    });
  });

  test('a switch while a probe runs asks the new server itself', () async {
    final service = serviceOnline(online: true);
    addTearDown(service.dispose);
    await service.onServerClientReady('a');
    expect(service.canReachServer, isTrue);
    probes = 0;

    failuresLeft = 2;
    answerDelay = const Duration(milliseconds: 100);
    final stale = service.recheckNow();
    await Future<void>.delayed(const Duration(milliseconds: 20));
    await service.onServerClientReady('b');
    await stale;

    expect(service.canReachServer, isTrue);
    expect(probes, 3);
  });
}
