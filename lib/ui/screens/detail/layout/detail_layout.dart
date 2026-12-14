import '../../../../preference/detail_section_layout.dart';
import '../../../../preference/preference_constants.dart';
import '../../../../preference/user_preferences.dart';
import '../../../layout_tree/layout_scrim.dart';
import '../../../layout_tree/screen_layout.dart';
import '../detail_screen_picker.dart';

const _focusableBlocks = [
  'overview',
  'actions',
  'tracks',
  'facts',
  'episodes',
  'collection',
  'cast',
  'extras',
  'chapters',
  'collections',
  'similar',
  'reviews',
  'seerrFacts',
  'seerrTags',
  'streaming',
  'seerrCollection',
  'seerrRows',
];

/// The blocks a theme can place on the details screen.
const detailsLayoutBlocks = LayoutBlockCatalog(
  ids: {'backdrop', 'poster', 'title', 'info', ..._focusableBlocks},
  focusable: {..._focusableBlocks},
  required: {'actions'},
  options: {
    'backdrop': {'scrim': layoutScrims, 'position': layoutPositions},
  },
  // The backdrop and poster are artwork a theme may leave out. Everything
  // else is content.
  appendOrder: ['title', 'info', ..._focusableBlocks],
);

const _personFocusableBlocks = [
  'overview',
  'actions',
  'filmography',
  'appearances',
  'crew',
];

/// The blocks a theme can place on a person's page.
const personLayoutBlocks = LayoutBlockCatalog(
  ids: {'backdrop', 'poster', 'title', 'info', ..._personFocusableBlocks},
  focusable: {..._personFocusableBlocks},
  required: <String>{},
  options: {
    'backdrop': {'scrim': layoutScrims, 'position': layoutPositions},
  },
  appendOrder: ['title', 'info', ..._personFocusableBlocks],
);

/// Blocks that fill an overlay instead of sizing it.
const detailsFillBlocks = {'backdrop'};

/// Narrower than this, the actions block stacks the circles under a full
/// width Play.
const detailsNarrowActions = 520.0;

final detailsScreen = ThemeScreen('details', detailsLayoutBlocks);
final personScreen = ThemeScreen('person', personLayoutBlocks);

/// The tree the details screen is laid out by, or null for the picked
/// details style. It needs the viewer to have taken the theme's layouts, and
/// Kids Mode keeps its own simpler page.
LayoutContainer? activeDetailsLayout(UserPreferences prefs) =>
    prefs.get(UserPreferences.kidsModeEnabled)
    ? null
    : detailsScreen.activeFor(prefs);

/// The tree a person's page is laid out by, on the same terms as
/// [activeDetailsLayout].
LayoutContainer? activePersonLayout(UserPreferences prefs) =>
    prefs.get(UserPreferences.kidsModeEnabled)
    ? null
    : personScreen.activeFor(prefs);

/// The style whose sections and settings the details page follows. A tree
/// draws Stage's parts, so its settings are Stage's.
DetailScreenStyle detailSettingsStyle(UserPreferences prefs) =>
    activeDetailsLayout(prefs) != null
    ? DetailScreenStyle.stage
    : prefs.get(UserPreferences.detailScreenStyle);

/// Themes don't replace playlists, so the picked style decides who draws them.
bool showsModernTabs(UserPreferences prefs) =>
    pickDetailScreen(
      type: 'Playlist',
      style: prefs.get(UserPreferences.detailScreenStyle),
    ) ==
    DetailScreen.modern;

/// Whether one of the theme's trees draws [section] where the style its
/// settings follow doesn't.
bool detailSectionInTree(DetailSection section, UserPreferences prefs) =>
    (activeDetailsLayout(prefs) != null &&
        (section == DetailSection.reviews ||
            section == DetailSection.seerrCollection)) ||
    (activePersonLayout(prefs) != null && section.isPersonSection);

/// Whether the details settings list [section]. With a details tree on, the
/// picked style still draws music, books and playlists, so its sections stay
/// listed, even the ones a tree page ignores.
bool detailSectionOffered(DetailSection section, UserPreferences prefs) {
  if (section.isAvailableIn(detailSettingsStyle(prefs))) return true;
  if (activeDetailsLayout(prefs) != null &&
      section.isAvailableIn(prefs.get(UserPreferences.detailScreenStyle))) {
    return true;
  }
  return detailSectionInTree(section, prefs);
}
