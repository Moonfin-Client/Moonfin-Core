import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/playback/smart_xray_display.dart';
import 'package:server_core/server_core.dart';

void main() {
  group('SmartXRayResult', () {
    test('parses the complete scene payload', () {
      final result = SmartXRayResult.fromJson({
        'itemId': '0123456789abcdef0123456789abcdef',
        'inScene': true,
        'startMs': 2000,
        'endMs': 9000,
        'language': 'de',
        'edition': 'Demo, 40 Sekunden',
        'estimated': true,
        'tmdb': true,
        'entries': [
          {
            'key': 'night-moth-estimate',
            'name': 'Demo Darsteller A',
            'role': 'Nachtfalter',
            'characterId': 'night-moth',
            'characterName': 'Nachtfalter',
            'characterAliases': [
              'Nachtfalter / Elias Vance',
              'Der Nachtfalter',
            ],
            'masked': true,
            'twinGroup': 'demo-twins',
            'actorId': 'demo-mask-a',
            'assignmentCertainty': 'estimated',
            'source': 'Demo-Zeitachse',
            'confidence': 0.97,
            'imageId': 'person-id',
            'characterImageId': 'local',
            'originalVoice': 'Demo Originalsprecher',
            'dubVoice': 'Demo Synchronstimme DE',
            'originalSource': 'Demo-Originalcast',
            'dubSource': 'Demo-Synchroncast DE',
            'originalVoices': [
              {
                'language': 'en',
                'name': 'Demo Originalsprecher',
                'original': true,
                'source': 'Demo-Originalcast',
              },
            ],
            'dubVoices': [
              {
                'language': 'de',
                'name': 'Demo Synchronstimme DE',
                'original': false,
                'source': 'Demo-Synchroncast DE',
              },
            ],
          },
        ],
      });

      expect(result.inScene, isTrue);
      expect(result.hasSceneInterval, isTrue);
      expect(result.containsPosition(2000), isTrue);
      expect(result.containsPosition(8999), isTrue);
      expect(result.containsPosition(9000), isFalse);
      expect(result.estimated, isTrue);
      expect(result.tmdb, isTrue);
      expect(result.edition, 'Demo, 40 Sekunden');
      final entry = result.entries.single;
      expect(entry.name, 'Demo Darsteller A');
      expect(entry.role, 'Nachtfalter');
      expect(entry.masked, isTrue);
      expect(entry.twinGroup, 'demo-twins');
      expect(entry.actorId, 'demo-mask-a');
      expect(entry.characterAliases, [
        'Nachtfalter / Elias Vance',
        'Der Nachtfalter',
      ]);
      expect(entry.assignmentCertainty, SmartXRayAssignmentCertainty.estimated);
      expect(entry.assignmentIsEstimated, isTrue);
      expect(entry.imageId, 'person-id');
      expect(entry.characterImageId, 'local');
      expect(entry.hasCharacterPortrait, isTrue);
      expect(entry.confidence, 0.97);
      expect(entry.originalVoices.single.language, 'en');
      expect(entry.originalVoices.single.original, isTrue);
      expect(entry.dubVoices.single.name, 'Demo Synchronstimme DE');
    });

    test('accepts the legacy singular voice fields and numeric strings', () {
      final entry = SmartXRayEntry.fromJson({
        'key': 'mira',
        'name': 'Mira',
        'role': 'Navigatorin',
        'originalVoice': 'Ena Hoshi',
        'originalSource': 'Demo-Originalabspann',
        'dubVoice': 'Lea Winter',
        'dubSource': 'Demo-Abspann DE',
        'confidence': '1',
        'characterName': 'Mira',
        'characterAliases': [
          {'name': 'Navigatorin Mira'},
          'Mira',
          '',
        ],
      });

      expect(entry.assignmentCertainty, SmartXRayAssignmentCertainty.unknown);
      expect(entry.assignmentIsEstimated, isFalse);
      expect(entry.confidence, 1.0);
      expect(entry.characterAliases, ['Navigatorin Mira', 'Mira']);
      expect(smartXRayOriginalVoices(entry).single.name, 'Ena Hoshi');
      expect(
        smartXRayOriginalVoices(entry).single.source,
        'Demo-Originalabspann',
      );
      final dubs = smartXRayDubVoices(entry, 'de');
      expect(dubs.single.name, 'Lea Winter');
      expect(dubs.single.language, 'de');
      expect(dubs.single.original, isFalse);
    });

    test('a masked legacy assignment without a certainty is estimated', () {
      final entry = SmartXRayEntry.fromJson({
        'key': 'moth',
        'name': 'A',
        'role': 'Nachtfalter',
        'masked': true,
      });
      expect(entry.assignmentIsEstimated, isTrue);
      expect(entry.assignmentCertainty, SmartXRayAssignmentCertainty.unknown);
    });

    test('the top-level estimated flag is not the assignment flag', () {
      final result = SmartXRayResult.fromJson({
        'itemId': 'item',
        'inScene': true,
        'startMs': 0,
        'endMs': 1000,
        'estimated': true,
        'entries': [
          {'key': 'a', 'name': 'A', 'assignmentCertainty': 'confirmed'},
        ],
      });
      expect(result.estimated, isTrue);
      expect(result.entries.single.assignmentIsEstimated, isFalse);
      expect(
        result.entries.single.assignmentCertainty,
        SmartXRayAssignmentCertainty.confirmed,
      );
    });

    test('malformed entries and missing fields cannot break playback', () {
      final result = SmartXRayResult.fromJson({
        'itemId': 'item',
        'inScene': true,
        'startMs': 5000,
        'endMs': 5000,
        'entries': [
          null,
          'not an object',
          {'name': 'Only a name'},
          {'name': 42, 'imageId': 7, 'characterImageId': 'remote'},
        ],
      });
      expect(result.entries, hasLength(2));
      expect(result.entries.first.key, '');
      expect(result.entries.last.name, '42');
      expect(result.entries.last.imageId, '7');
      expect(result.entries.last.hasCharacterPortrait, isFalse);
      expect(result.hasSceneInterval, isFalse);
      expect(result.containsPosition(5000), isFalse);
    });

    test('an out-of-scene response has no usable interval', () {
      final result = SmartXRayResult.fromJson({
        'itemId': 'item',
        'inScene': false,
        'entries': [
          {'key': 'mira', 'name': 'Mira'},
        ],
      });
      expect(result.hasSceneInterval, isFalse);
      expect(result.containsPosition(0), isFalse);
    });

    test('an out-of-scene response can still carry the reload boundary', () {
      final result = SmartXRayResult.fromJson({
        'itemId': 'item',
        'inScene': false,
        'startMs': 1000,
        'endMs': 5000,
        'entries': [
          {'key': 'mira', 'name': 'Mira'},
        ],
      });
      expect(result.inScene, isFalse);
      expect(result.hasSceneInterval, isTrue);
      expect(result.containsPosition(1000), isTrue);
      expect(result.containsPosition(4999), isTrue);
      expect(result.containsPosition(5000), isFalse);
    });

    test('portrait routes only accept the two server-defined sources', () {
      SmartXRayEntry entry(String? source, String key) =>
          SmartXRayEntry(key: key, name: 'A', characterImageId: source);
      expect(entry('local', 'a').hasCharacterPortrait, isTrue);
      expect(entry('tmdb', 'a-b_1').hasCharacterPortrait, isTrue);
      expect(entry('local', '../escape').hasCharacterPortrait, isFalse);
      expect(entry('https://example.test', 'a').hasCharacterPortrait, isFalse);
      expect(entry(null, 'a').hasCharacterPortrait, isFalse);
    });
  });

  group('Smart X-Ray display helpers', () {
    test('normalizes ISO 639-1, ISO 639-2 and regional tags', () {
      expect(smartXRayLanguageCode('de'), 'de');
      expect(smartXRayLanguageCode('deu'), 'de');
      expect(smartXRayLanguageCode('ger-DE'), 'de');
      expect(smartXRayLanguageCode('eng'), 'en');
      expect(smartXRayLanguageCode('jpn'), 'ja');
      expect(smartXRayLanguageCode('und'), '');
      expect(smartXRayLanguageCode('zxx'), '');
      expect(smartXRayLanguageCode(''), '');
      expect(smartXRayLanguageCode(null), '');
      expect(smartXRayLanguageCode('not-a-code'), '');
    });

    test('keeps multiple original voices and multiple matching dub voices', () {
      final entry = SmartXRayEntry(
        key: 'hero',
        name: 'Hero',
        originalVoices: const [
          SmartXRayVoice(name: 'Original A', language: 'en', original: true),
          SmartXRayVoice(name: 'Original B', language: 'ja', original: true),
          SmartXRayVoice(name: 'Original A', language: 'en', original: true),
        ],
        dubVoices: const [
          SmartXRayVoice(name: 'Dub DE 1', language: 'de'),
          SmartXRayVoice(name: 'Dub DE 2', language: 'de'),
          SmartXRayVoice(name: 'Dub EN', language: 'en'),
          SmartXRayVoice(name: 'Dub FR', language: 'fra'),
        ],
      );

      expect(smartXRayOriginalVoices(entry).map((v) => v.name), [
        'Original A',
        'Original B',
      ]);
      expect(smartXRayDubVoices(entry, 'de').map((v) => v.name), [
        'Dub DE 1',
        'Dub DE 2',
      ]);
      expect(smartXRayDubVoices(entry, 'eng').map((v) => v.name), ['Dub EN']);
      expect(smartXRayDubVoices(entry, 'it'), isEmpty);
    });

    test('does not invent a dub voice without a matching catalog claim', () {
      final entry = SmartXRayEntry(
        key: 'hero',
        name: 'Hero',
        dubVoice: 'Legacy DE',
        dubSource: 'Legacy source',
      );
      expect(smartXRayDubVoices(entry, null).single.name, 'Legacy DE');
      expect(smartXRayDubVoices(entry, 'de').single.language, 'de');
      expect(smartXRayDubVoices(entry, 'eng').single.language, 'en');
    });

    test('derives multiple roles and multiple actors from server ids', () {
      final entries = [
        SmartXRayEntry(
          key: 'nova-adult',
          name: 'Ava Synthetic',
          role: 'Nova',
          characterId: 'nova',
          actorId: 'ava',
        ),
        SmartXRayEntry(
          key: 'clank',
          name: 'Ava Synthetic',
          role: 'Clank',
          characterId: 'clank',
          actorId: 'ava',
        ),
        SmartXRayEntry(
          key: 'nova-young',
          name: 'Mia Synthetic',
          role: 'Nova (jung)',
          characterId: 'nova',
          actorId: 'mia',
        ),
        SmartXRayEntry(
          key: 'solo',
          name: 'Solo',
          role: 'Solo',
          characterId: 'solo',
          actorId: 'solo',
        ),
      ];
      final relations = SmartXRaySceneRelations.fromEntries(entries);

      expect(relations.hasMultipleRoles(entries[0]), isTrue);
      expect(relations.hasMultipleRoles(entries[1]), isTrue);
      expect(relations.hasMultipleActors(entries[0]), isTrue);
      expect(relations.hasMultipleActors(entries[2]), isTrue);
      expect(relations.hasMultipleRoles(entries[3]), isFalse);
      expect(relations.hasMultipleActors(entries[3]), isFalse);
    });

    test('does not infer relations when legacy entries lack ids', () {
      final entries = [
        SmartXRayEntry(key: 'a', name: 'Same Name', role: 'Role 1'),
        SmartXRayEntry(key: 'b', name: 'Same Name', role: 'Role 2'),
      ];
      final relations = SmartXRaySceneRelations.fromEntries(entries);
      expect(relations.hasMultipleRoles(entries[0]), isFalse);
      expect(relations.hasMultipleActors(entries[0]), isFalse);
    });
  });
}
