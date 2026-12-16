import 'dart:convert';
import 'dart:io';

import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/layout_tree/layout_scrim.dart';
import 'package:moonfin/ui/layout_tree/screen_layout.dart';
import 'package:moonfin/ui/screens/detail/layout/detail_layout.dart';
import 'package:moonfin/ui/widgets/mediabar/media_bar_layout.dart';

// The theme fixtures the design package tests with.
const _fixtures = 'packages/design/test/fixtures/themes';

Map<String, dynamic> _theme(String path) =>
    jsonDecode(File('$_fixtures/$path').readAsStringSync())
        as Map<String, dynamic>;

// An error is about a field when it starts with the field's path.
bool _about(String error, String field) =>
    error == field ||
    [' ', ':', '.', '['].any((c) => error.startsWith('$field$c'));

const _catalogs = {
  'details': detailsLayoutBlocks,
  'person': personLayoutBlocks,
  'mediaBar': mediaBarLayoutBlocks,
};

void main() {
  group('bad fixtures', () {
    final bad =
        Directory('$_fixtures/bad')
            .listSync()
            .whereType<File>()
            .map((f) => f.uri.pathSegments.last)
            .where((n) => n.startsWith('screens_') && n.endsWith('.theme.json'))
            .toList()
          ..sort();

    test('are pinned', () => expect(bad, isNotEmpty));

    for (final name in bad) {
      test('$name is refused on its field', () {
        final stem = name.substring(0, name.length - '.theme.json'.length);
        final field = (_theme('bad/$stem.expect.json')['field']) as String;
        final screens = _theme('bad/$name')['screens'] as Map<String, dynamic>;
        final screen = screens.keys.single;
        final result = parseScreenLayout(
          screens[screen]['global'],
          _catalogs[screen]!,
          where: 'screens.$screen.global',
        );
        expect(result.root, isNull);
        expect(
          result.errors.any((e) => _about(e, field)),
          isTrue,
          reason: result.errors.join('\n'),
        );
      });
    }
  });

  group('the good fixture', () {
    final screens =
        _theme('good/fixture_v2_screens.theme.json')['screens']
            as Map<String, dynamic>;
    final details = screens['details'] as Map<String, dynamic>;

    for (final scope in ['global', 'tv', 'desktop']) {
      test('its $scope tree parses', () {
        final result = parseScreenLayout(details[scope], detailsLayoutBlocks);
        expect(result.errors, isEmpty);
        expect(result.root, isNotNull);
      });
    }

    for (final scope in ['global', 'tv', 'mobile']) {
      test('its mediaBar $scope tree parses', () {
        final result = parseScreenLayout(
          screens['mediaBar'][scope],
          mediaBarLayoutBlocks,
        );
        expect(result.errors, isEmpty);
        expect(result.root!.type, LayoutContainerType.overlay);
      });
    }

    for (final scope in ['global', 'tv']) {
      test('its person $scope tree parses', () {
        final result = parseScreenLayout(
          screens['person'][scope],
          personLayoutBlocks,
        );
        expect(result.errors, isEmpty);
        expect(result.root, isNotNull);
      });
    }

    test('block options and card surfaces come through', () {
      final desktop = parseScreenLayout(
        details['desktop'],
        detailsLayoutBlocks,
      ).root!;
      final hero = desktop.children.first as LayoutContainer;
      expect((hero.children[0] as LayoutBlock).options, {
        'scrim': 'bottom',
        'position': 'top',
      });
      expect((hero.children[1] as LayoutContainer).surface, LayoutSurface.card);

      final tv = parseScreenLayout(
        screens['mediaBar']['tv'],
        mediaBarLayoutBlocks,
      ).root!;
      final byId = {for (final b in tv.blocks) b.id: b.options};
      expect(byId['backdrop'], {
        'scrim': 'start',
        'image': 'thumb',
        'position': 'topEnd',
      });
      expect(byId['dots'], {'style': 'bars'});
      expect(byId['arrows'], {'style': 'pair'});
      expect(byId['logo'], isEmpty);

      final mobile = parseScreenLayout(
        screens['mediaBar']['mobile'],
        mediaBarLayoutBlocks,
      ).root!;
      expect(mobile.block('backdrop')!.options, {'image': 'banner'});
    });

    test('a device takes its own tree, or global', () {
      final tv = themeScreenLayout(
        screens,
        'details',
        'tv',
        detailsLayoutBlocks,
      );
      expect(tv!.children.first, isA<LayoutContainer>());
      final mobile = themeScreenLayout(
        screens,
        'details',
        'mobile',
        detailsLayoutBlocks,
      );
      expect((mobile!.children.first as LayoutBlock).id, 'poster');
    });
  });

  group('the details blocks', () {
    Map<String, Object> tree(String block) => {
      'type': 'column',
      'children': ['actions', block],
    };

    test('Seerr comes as separate blocks, each a focus stop', () {
      for (final id in [
        'reviews',
        'seerrFacts',
        'seerrTags',
        'streaming',
        'seerrCollection',
        'seerrRows',
      ]) {
        final result = parseScreenLayout(tree(id), detailsLayoutBlocks);
        expect(result.errors, isEmpty, reason: id);
        expect(detailsLayoutBlocks.focusable, contains(id));
      }
    });

    test('a single Seerr block is refused', () {
      final result = parseScreenLayout(tree('seerr'), detailsLayoutBlocks);
      expect(result.root, isNull);
    });
  });

  group('the person blocks', () {
    test('a person tree needs nothing in particular', () {
      final result = parseScreenLayout({
        'type': 'column',
        'children': ['title'],
      }, personLayoutBlocks);
      expect(result.errors, isEmpty);
    });

    test('a details block is refused on a person page', () {
      final result = parseScreenLayout({
        'type': 'column',
        'children': ['title', 'episodes'],
      }, personLayoutBlocks);
      expect(result.root, isNull);
    });

    test("the content a tree leaves out goes at the end, artwork doesn't", () {
      final root = themeScreenLayout(
        {
          'person': {
            'global': {
              'type': 'column',
              'children': ['crew', 'title'],
            },
          },
        },
        'person',
        'tv',
        personLayoutBlocks,
      )!;
      expect(root.blocks.map((b) => b.id), [
        'crew',
        'title',
        'info',
        'overview',
        'actions',
        'filmography',
        'appearances',
      ]);
    });
  });

  group('themeScreenLayout', () {
    Map<String, dynamic> screens(Object? tree) => {
      'details': {'global': tree},
    };

    test('is null without a tree or with a broken one', () {
      expect(
        themeScreenLayout(null, 'details', 'tv', detailsLayoutBlocks),
        isNull,
      );
      expect(
        themeScreenLayout(
          screens({
            'type': 'row',
            'children': ['actions'],
          }),
          'details',
          'tv',
          detailsLayoutBlocks,
        ),
        isNull,
      );
    });

    test('adds the content a tree leaves out at the end, but no artwork', () {
      final root = themeScreenLayout(
        screens({
          'type': 'column',
          'children': [
            'actions',
            {
              'type': 'row',
              'children': ['title', 'cast'],
            },
          ],
        }),
        'details',
        'tv',
        detailsLayoutBlocks,
      )!;
      final ids = root.blocks.map((b) => b.id).toList();
      expect(ids.take(3), ['actions', 'title', 'cast']);
      expect(ids.skip(3), [
        for (final id in detailsLayoutBlocks.appendOrder)
          if (!{'actions', 'title', 'cast'}.contains(id)) id,
      ]);
      expect(ids, isNot(contains('backdrop')));
      expect(ids, isNot(contains('poster')));
      // A tree that doesn't place chapters still shows them.
      expect(ids, contains('chapters'));
      expect(root.children[2].path, '0.2');
      expect(root.children.last.slot, root.children.length - 1);
    });
  });

  test('the parser takes block ids as strings or objects', () {
    final result = parseScreenLayout({
      'type': 'column',
      'gap': 'small',
      'children': [
        {'block': 'actions', 'flex': 2, 'align': 'center'},
        {
          'type': 'grid',
          'columns': 3,
          'children': ['cast', 'similar'],
        },
        {
          'type': 'rail',
          'itemWidth': 0.5,
          'children': ['extras'],
        },
        {
          'type': 'overlay',
          'height': 0.4,
          'children': ['backdrop', 'title'],
        },
      ],
    }, detailsLayoutBlocks);
    expect(result.errors, isEmpty);
    final root = result.root!;
    expect(root.gap, LayoutGap.small);
    final actions = root.children[0] as LayoutBlock;
    expect(actions.flex, 2);
    expect(actions.align, layoutAlignments['center']);
    expect((root.children[1] as LayoutContainer).columns, 3);
    expect((root.children[2] as LayoutContainer).itemWidth, 0.5);
    expect((root.children[3] as LayoutContainer).height, 0.4);
    expect(root.children[1].path, '0.1');
    expect((root.children[1] as LayoutContainer).children[1].path, '0.1.1');
  });

  group('the media bar', () {
    test('starts with an overlay and needs only its logo', () {
      final root = themeScreenLayout(
        {
          'mediaBar': {
            'global': {
              'type': 'overlay',
              'children': ['logo'],
            },
          },
        },
        'mediaBar',
        'tv',
        mediaBarLayoutBlocks,
      )!;
      // Nothing it leaves out comes back.
      expect(root.blocks.map((b) => b.id), ['logo']);
    });

    test('a column at the top is refused', () {
      final result = parseScreenLayout(
        {
          'type': 'column',
          'children': ['logo'],
        },
        mediaBarLayoutBlocks,
        where: 'm',
      );
      expect(result.root, isNull);
      expect(result.errors, ['m.type must be overlay at the top of a tree']);
    });

    test('an option only goes on the blocks that have it', () {
      final result = parseScreenLayout(
        {
          'type': 'overlay',
          'children': [
            {'block': 'logo', 'scrim': 'flat'},
            {'block': 'dots', 'style': 'edges'},
            {'block': 'arrows', 'style': 'edges'},
            {'block': 'release', 'position': 'top'},
          ],
        },
        mediaBarLayoutBlocks,
        where: 'm',
      );
      expect(result.errors, [
        'm.children[0].scrim only applies to backdrop',
        'm.children[1].style must be one of dots, bars',
        'm.children[3].position only applies to backdrop',
      ]);
    });
  });

  test('a backdrop position takes the align values', () {
    expect(layoutPositions, layoutAlignments.keys.toSet());
    final backdrop = parseScreenLayout(
      {
        'type': 'overlay',
        'children': [
          {'block': 'backdrop', 'position': 'bottomEnd'},
          'logo',
        ],
      },
      mediaBarLayoutBlocks,
    ).root!.block('backdrop');
    expect(layoutPositionOf(backdrop), AlignmentDirectional.bottomEnd);
    expect(layoutPositionOf(null), isNull);
  });

  test('a tree over the node limit is refused once', () {
    final result = parseScreenLayout({
      'type': 'column',
      'children': [
        'actions',
        for (var i = 0; i < 3; i++)
          {
            'type': 'column',
            'children': [
              for (var j = 0; j < 24; j++) {'type': 'column', 'children': []},
            ],
          },
      ],
    }, detailsLayoutBlocks);
    expect(result.root, isNull);
    expect(
      result.errors.where((e) => e.contains('more than $layoutMaxNodes')),
      hasLength(1),
    );
  });
}
