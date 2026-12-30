import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/playback/smart_xray_controller.dart';
import 'package:server_core/server_core.dart';

class SceneCall {
  const SceneCall(this.itemId, this.positionMs, this.language);

  final String itemId;
  final int positionMs;
  final String? language;
}

class FakeSmartXRayApi implements SmartXRayApi {
  FakeSmartXRayApi({
    required this.onScene,
    this.characterImage,
    this.personImage,
  });

  Future<SmartXRayResult> Function(
    String itemId,
    int positionMs,
    String? language,
  )
  onScene;
  Future<Uint8List> Function(String itemId, String key)? characterImage;
  Future<Uint8List> Function(String personId, int? maxHeight)? personImage;

  final sceneCalls = <SceneCall>[];
  final characterCalls = <(String, String)>[];
  final personCalls = <(String, int?)>[];

  @override
  Future<SmartXRayResult> getScene({
    required String itemId,
    required int positionMs,
    String? language,
  }) {
    sceneCalls.add(SceneCall(itemId, positionMs, language));
    return onScene(itemId, positionMs, language);
  }

  @override
  Future<Uint8List> getCharacterImage({
    required String itemId,
    required String key,
  }) {
    characterCalls.add((itemId, key));
    final handler = characterImage;
    if (handler == null) return Future.error(StateError('unexpected portrait'));
    return handler(itemId, key);
  }

  @override
  Future<Uint8List> getPersonImage({required String personId, int? maxHeight}) {
    personCalls.add((personId, maxHeight));
    final handler = personImage;
    if (handler == null) return Future.error(StateError('unexpected portrait'));
    return handler(personId, maxHeight);
  }
}

SmartXRayEntry testEntry({
  String key = 'mira',
  String name = 'Mira',
  String role = 'Navigatorin',
  String actorId = 'actor-mira',
  String characterId = 'mira',
  bool masked = false,
  String? twinGroup,
  SmartXRayAssignmentCertainty assignment =
      SmartXRayAssignmentCertainty.confirmed,
  String? imageId,
  String? characterImageId,
}) => SmartXRayEntry(
  key: key,
  name: name,
  role: role,
  actorId: actorId,
  characterId: characterId,
  masked: masked,
  twinGroup: twinGroup,
  assignmentCertainty: assignment,
  imageId: imageId,
  characterImageId: characterImageId,
);

SmartXRayResult testScene({
  String itemId = 'item-1',
  bool inScene = true,
  int startMs = 2000,
  int endMs = 12000,
  String? language = 'de',
  List<SmartXRayEntry>? entries,
  bool estimated = false,
  bool tmdb = false,
}) => SmartXRayResult(
  itemId: itemId,
  inScene: inScene,
  startMs: inScene ? startMs : null,
  endMs: inScene ? endMs : null,
  language: language,
  entries: entries ?? [testEntry()],
  estimated: estimated,
  tmdb: tmdb,
  edition: 'Testfassung',
);

SmartXRayPlaybackInfo testInfo({
  String itemId = 'item-1',
  String? mediaSourceId = 'source-1',
  int positionMs = 5000,
  int durationMs = 60000,
  int? audioStreamIndex = 1,
  String? audioLanguage = 'deu',
}) => SmartXRayPlaybackInfo(
  itemId: itemId,
  mediaSourceId: mediaSourceId,
  positionMs: positionMs,
  durationMs: durationMs,
  audioStreamIndex: audioStreamIndex,
  audioLanguage: audioLanguage,
);

void main() {
  late DateTime now;
  late SmartXRayController controller;
  late FakeSmartXRayApi api;

  setUp(() {
    now = DateTime.utc(2026, 1, 1, 12);
    controller = SmartXRayController(clock: () => now);
    api = FakeSmartXRayApi(onScene: (_, _, _) async => testScene());
  });

  tearDown(() => controller.dispose());

  test(
    'a successful probe offers the button and does not poll again',
    () async {
      await controller.ensureAvailable(api: api, info: testInfo());

      expect(api.sceneCalls, hasLength(1));
      expect(controller.availability, SmartXRayAvailability.available);
      expect(controller.availability.offersButton, isTrue);
      expect(controller.result?.inScene, isTrue);

      await controller.ensureAvailable(
        api: api,
        info: testInfo(positionMs: 6000),
      );
      await controller.update(
        api: api,
        info: testInfo(positionMs: 7000),
        open: false,
      );
      expect(api.sceneCalls, hasLength(1));
    },
  );

  test(
    'the first request uses the playing item, media position and language',
    () async {
      await controller.ensureAvailable(
        api: api,
        info: testInfo(
          itemId: 'episode-9',
          positionMs: 5000,
          audioLanguage: 'eng',
          audioStreamIndex: 2,
        ),
      );

      final call = api.sceneCalls.single;
      expect(call.itemId, 'episode-9');
      expect(call.positionMs, 5000);
      expect(call.language, 'eng');
    },
  );

  test('a scene is reused inside its server interval', () async {
    await controller.update(
      api: api,
      info: testInfo(positionMs: 5000),
      open: true,
    );
    expect(api.sceneCalls, hasLength(1));

    now = now.add(const Duration(seconds: 20));
    await controller.update(
      api: api,
      info: testInfo(positionMs: 11000),
      open: true,
    );
    await controller.update(
      api: api,
      info: testInfo(positionMs: 11999),
      open: true,
    );
    expect(api.sceneCalls, hasLength(1));
    expect(controller.result?.startMs, 2000);
  });

  test('an out-of-scene answer reloads at its supplied boundary', () async {
    final belowThreshold = SmartXRayResult(
      itemId: 'item-1',
      inScene: false,
      startMs: 1000,
      endMs: 5000,
      language: 'de',
      entries: [testEntry(key: 'all', name: 'All')],
    );
    api.onScene = (_, positionMs, _) async => positionMs >= 5000
        ? testScene(
            startMs: 5000,
            endMs: 9000,
            entries: [testEntry(key: 'kai')],
          )
        : belowThreshold;

    await controller.update(
      api: api,
      info: testInfo(positionMs: 2000),
      open: true,
    );
    expect(controller.result?.inScene, isFalse);
    now = now.add(const Duration(seconds: 20));
    await controller.update(
      api: api,
      info: testInfo(positionMs: 4999),
      open: true,
    );
    expect(api.sceneCalls, hasLength(1));

    await controller.update(
      api: api,
      info: testInfo(positionMs: 5000),
      open: true,
    );
    expect(api.sceneCalls, hasLength(2));
    expect(controller.result?.inScene, isTrue);
    expect(controller.result?.entries.single.key, 'kai');
  });

  test('crossing the exclusive end of a scene reloads once', () async {
    api.onScene = (_, positionMs, _) async => positionMs >= 12000
        ? testScene(
            startMs: 12000,
            endMs: 22000,
            entries: [testEntry(key: 'kai', name: 'Kai')],
          )
        : testScene();
    await controller.update(
      api: api,
      info: testInfo(positionMs: 11999),
      open: true,
    );
    expect(api.sceneCalls, hasLength(1));

    await controller.update(
      api: api,
      info: testInfo(positionMs: 12000),
      open: true,
    );
    expect(api.sceneCalls, hasLength(2));
    expect(api.sceneCalls.last.positionMs, 12000);
    expect(controller.result?.entries.single.key, 'kai');
  });

  test('a seek outside the cached interval reloads immediately', () async {
    api.onScene = (_, positionMs, _) async => positionMs >= 30000
        ? testScene(
            startMs: 30000,
            endMs: 35000,
            entries: [testEntry(key: 'kai')],
          )
        : testScene();
    await controller.update(
      api: api,
      info: testInfo(positionMs: 5000),
      open: true,
    );

    await controller.update(
      api: api,
      info: testInfo(positionMs: 32000),
      open: true,
    );
    expect(api.sceneCalls, hasLength(2));
    expect(controller.result?.startMs, 30000);
  });

  test('a jump back to a still-fresh scene is served from cache', () async {
    api.onScene = (_, positionMs, _) async => positionMs >= 20000
        ? testScene(
            startMs: 20000,
            endMs: 30000,
            entries: [testEntry(key: 'kai')],
          )
        : testScene();
    await controller.update(
      api: api,
      info: testInfo(positionMs: 5000),
      open: true,
    );
    await controller.update(
      api: api,
      info: testInfo(positionMs: 25000),
      open: true,
    );
    expect(api.sceneCalls, hasLength(2));

    await controller.update(
      api: api,
      info: testInfo(positionMs: 6000),
      open: true,
    );
    expect(api.sceneCalls, hasLength(2));
    expect(controller.result?.entries.single.key, 'mira');
  });

  test('audio track changes reload even inside the same scene', () async {
    api.onScene = (_, _, language) async =>
        testScene(language: language == 'eng' ? 'en' : 'de');
    await controller.update(
      api: api,
      info: testInfo(audioLanguage: 'deu'),
      open: true,
    );
    expect(api.sceneCalls, hasLength(1));

    await controller.update(
      api: api,
      info: testInfo(
        audioLanguage: 'eng',
        audioStreamIndex: 2,
        positionMs: 6000,
      ),
      open: true,
    );
    expect(api.sceneCalls, hasLength(2));
    expect(api.sceneCalls.last.language, 'eng');
    expect(controller.result?.language, 'en');
  });

  test('a language change without a new stream index also reloads', () async {
    await controller.update(
      api: api,
      info: testInfo(audioLanguage: 'deu'),
      open: true,
    );
    await controller.update(
      api: api,
      info: testInfo(audioLanguage: 'eng'),
      open: true,
    );
    expect(api.sceneCalls, hasLength(2));
    expect(api.sceneCalls.last.language, 'eng');
  });

  test('a media version change invalidates the scene cache', () async {
    await controller.update(
      api: api,
      info: testInfo(mediaSourceId: 'theatrical'),
      open: true,
    );
    await controller.update(
      api: api,
      info: testInfo(mediaSourceId: 'extended'),
      open: true,
    );
    expect(api.sceneCalls, hasLength(2));
  });

  test(
    'general cast is revalidated after its TTL so a scene can take over',
    () async {
      var calls = 0;
      api.onScene = (_, _, _) async {
        calls++;
        return calls == 1
            ? testScene(
                inScene: false,
                entries: [testEntry(key: 'all', name: 'All')],
              )
            : testScene(
                startMs: 5000,
                endMs: 9000,
                entries: [testEntry(key: 'kai')],
              );
      };
      await controller.update(
        api: api,
        info: testInfo(positionMs: 1000),
        open: true,
      );
      expect(controller.result?.inScene, isFalse);
      expect(api.sceneCalls, hasLength(1));

      now = now.add(const Duration(seconds: 5));
      await controller.update(
        api: api,
        info: testInfo(positionMs: 3000),
        open: true,
      );
      expect(api.sceneCalls, hasLength(1));

      now = now.add(const Duration(seconds: 4));
      await controller.update(
        api: api,
        info: testInfo(positionMs: 6000),
        open: true,
      );
      expect(api.sceneCalls, hasLength(2));
      expect(controller.result?.inScene, isTrue);
      expect(controller.result?.entries.single.key, 'kai');
    },
  );

  test('a scene cache entry expires after the short TTL', () async {
    await controller.update(
      api: api,
      info: testInfo(positionMs: 5000),
      open: true,
    );
    now = now.add(const Duration(minutes: 4));
    await controller.update(
      api: api,
      info: testInfo(positionMs: 6000),
      open: true,
    );
    expect(api.sceneCalls, hasLength(1));

    now = now.add(const Duration(minutes: 2));
    await controller.update(
      api: api,
      info: testInfo(positionMs: 7000),
      open: true,
    );
    expect(api.sceneCalls, hasLength(2));
  });

  test('closing the panel stops automatic requests', () async {
    await controller.update(
      api: api,
      info: testInfo(positionMs: 5000),
      open: true,
    );
    controller.close();
    now = now.add(const Duration(minutes: 10));
    await controller.update(
      api: api,
      info: testInfo(positionMs: 50000),
      open: false,
    );
    expect(api.sceneCalls, hasLength(1));

    await controller.update(
      api: api,
      info: testInfo(positionMs: 50000),
      open: true,
    );
    expect(api.sceneCalls, hasLength(2));
  });

  test(
    'a reply for an old audio track cannot overwrite the current one',
    () async {
      final oldReply = Completer<SmartXRayResult>();
      final newReply = Completer<SmartXRayResult>();
      api.onScene = (_, _, language) =>
          language == 'eng' ? newReply.future : oldReply.future;

      final first = controller.update(
        api: api,
        info: testInfo(audioLanguage: 'deu'),
        open: true,
      );
      await Future<void>.delayed(Duration.zero);
      final second = controller.update(
        api: api,
        info: testInfo(
          audioLanguage: 'eng',
          audioStreamIndex: 2,
          positionMs: 6000,
        ),
        open: true,
      );
      await Future<void>.delayed(Duration.zero);
      expect(api.sceneCalls, hasLength(2));

      oldReply.complete(testScene(language: 'de'));
      await first;
      expect(controller.result, isNull);
      expect(controller.isLoading, isTrue);

      newReply.complete(testScene(language: 'en'));
      await second;
      expect(controller.result?.language, 'en');
      expect(controller.isLoading, isFalse);
    },
  );

  test(
    'a missing plugin stays hidden and is retried only by request',
    () async {
      api.onScene = (_, _, _) async => throw const SmartXRayException(
        SmartXRayErrorKind.notFound,
        statusCode: 404,
      );
      await controller.ensureAvailable(api: api, info: testInfo());

      expect(controller.availability, SmartXRayAvailability.unavailable);
      expect(controller.availability.offersButton, isFalse);
      expect(controller.error?.kind, SmartXRayErrorKind.notFound);
      expect(api.sceneCalls, hasLength(1));

      // Opening cannot happen through the hidden button, but a track change or
      // a race must not start polling either.
      await controller.update(api: api, info: testInfo(), open: true);
      await controller.update(
        api: api,
        info: testInfo(positionMs: 9000),
        open: true,
      );
      expect(api.sceneCalls, hasLength(1));
      expect(controller.error?.kind, SmartXRayErrorKind.notFound);
    },
  );

  test('manual retry can discover a plugin installed meanwhile', () async {
    var calls = 0;
    api.onScene = (_, _, _) async {
      calls++;
      if (calls == 1) {
        throw const SmartXRayException(
          SmartXRayErrorKind.notFound,
          statusCode: 404,
        );
      }
      return testScene();
    };
    await controller.ensureAvailable(api: api, info: testInfo());
    await controller.update(api: api, info: testInfo(), open: true);
    expect(controller.availability, SmartXRayAvailability.unavailable);

    await controller.retry();
    expect(api.sceneCalls, hasLength(2));
    expect(controller.availability, SmartXRayAvailability.available);
    expect(controller.result?.inScene, isTrue);
  });

  test(
    'a network failure offers the button and opening retries at once',
    () async {
      var calls = 0;
      api.onScene = (_, _, _) async {
        calls++;
        if (calls == 1) {
          throw const SmartXRayException(SmartXRayErrorKind.network);
        }
        return testScene();
      };
      await controller.ensureAvailable(api: api, info: testInfo());
      expect(controller.availability, SmartXRayAvailability.retryable);
      expect(controller.availability.offersButton, isTrue);
      expect(controller.error?.kind, SmartXRayErrorKind.network);
      expect(api.sceneCalls, hasLength(1));

      await controller.update(api: api, info: testInfo(), open: true);
      expect(api.sceneCalls, hasLength(2));
      expect(controller.availability, SmartXRayAvailability.available);
      expect(controller.error, isNull);
    },
  );

  test(
    'a failed refresh keeps data that still applies and retries later',
    () async {
      var calls = 0;
      api.onScene = (_, _, _) async {
        calls++;
        if (calls == 1) return testScene(inScene: false);
        throw const SmartXRayException(SmartXRayErrorKind.timeout);
      };
      await controller.update(
        api: api,
        info: testInfo(positionMs: 1000),
        open: true,
      );
      final fallback = controller.result;
      expect(fallback?.inScene, isFalse);

      now = now.add(const Duration(seconds: 9));
      await controller.update(
        api: api,
        info: testInfo(positionMs: 3000),
        open: true,
      );
      expect(api.sceneCalls, hasLength(2));
      expect(controller.status, SmartXRayStatus.ready);
      expect(controller.result, same(fallback));
      expect(controller.error?.kind, SmartXRayErrorKind.timeout);

      now = now.add(const Duration(seconds: 11));
      await controller.update(
        api: api,
        info: testInfo(positionMs: 4000),
        open: true,
      );
      expect(api.sceneCalls, hasLength(3));
    },
  );

  test('positions beyond the runtime are clamped to the runtime', () async {
    await controller.ensureAvailable(
      api: api,
      info: testInfo(positionMs: 70000, durationMs: 60000),
    );
    expect(api.sceneCalls.single.positionMs, 60000);

    await controller.update(
      api: api,
      info: testInfo(itemId: 'item-2', positionMs: -10, durationMs: 60000),
      open: true,
    );
    expect(api.sceneCalls.last.positionMs, 0);
  });

  test(
    'portraits are lazy, cached, authenticated API calls and fail soft',
    () async {
      final person = Uint8List.fromList([1, 2, 3]);
      final character = Uint8List.fromList([4, 5, 6]);
      api.personImage = (_, _) async => person;
      api.characterImage = (_, _) async => character;
      api.onScene = (_, _, _) async => testScene(
        entries: [
          testEntry(
            key: 'night-moth',
            imageId: 'person-1',
            characterImageId: 'local',
          ),
        ],
      );
      await controller.update(api: api, info: testInfo(), open: true);
      final entry = controller.result!.entries.single;

      expect(controller.loadActorPortrait(entry), isNotNull);
      expect(await controller.loadActorPortrait(entry), person);
      expect(await controller.loadActorPortrait(entry), person);
      expect(api.personCalls, [('person-1', 180)]);

      expect(await controller.loadCharacterPortrait(entry), character);
      expect(await controller.loadCharacterPortrait(entry), character);
      expect(api.characterCalls, [('item-1', 'night-moth')]);

      final withoutPortrait = testEntry(key: 'none');
      expect(await controller.loadActorPortrait(withoutPortrait), isNull);
      expect(await controller.loadCharacterPortrait(withoutPortrait), isNull);
      expect(api.personCalls, hasLength(1));
      expect(api.characterCalls, hasLength(1));
    },
  );

  test('a failed portrait only declines to paint the picture', () async {
    api.personImage = (_, _) async => throw StateError('gone');
    await controller.update(api: api, info: testInfo(), open: true);
    final entry = SmartXRayEntry(
      key: 'mira',
      name: 'Mira',
      imageId: 'person-1',
    );
    expect(await controller.loadActorPortrait(entry), isNull);
  });

  test(
    'images from an earlier API are not reused after a server change',
    () async {
      var generation = 0;
      api.personImage = (_, _) async => Uint8List.fromList([++generation]);
      await controller.ensureAvailable(api: api, info: testInfo());
      final first = SmartXRayEntry(key: 'a', name: 'A', imageId: 'person-1');
      expect(await controller.loadActorPortrait(first), [1]);

      final secondApi = FakeSmartXRayApi(
        onScene: (_, _, _) async => testScene(),
      )..personImage = (_, _) async => Uint8List.fromList([9]);
      await controller.ensureAvailable(api: secondApi, info: testInfo());
      expect(await controller.loadActorPortrait(first), [9]);
    },
  );
}
