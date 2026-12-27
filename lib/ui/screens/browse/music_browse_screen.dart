import '../../widgets/offline_aware_image.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:moonfin_design/moonfin_design.dart';
import 'package:server_core/server_core.dart';

import '../../../data/models/aggregated_item.dart';
import '../../../data/services/row_data_source.dart';
import '../../../data/viewmodels/music_browse_view_model.dart';
import '../../../preference/user_preferences.dart';
import '../../../ui/mixins/focus_state_mixin.dart';
import '../../../util/focus/dpad_keys.dart';
import '../../../util/platform_detection.dart';
import '../../../util/safe_side_padding.dart';
import '../../navigation/destinations.dart';
import '../../widgets/focus/focusable_toolbar_button.dart';
import '../../widgets/focus/request_initial_focus.dart';
import '../../widgets/music/music_navigation.dart';
import '../../widgets/navigation_layout.dart';
import '../../widgets/settings/settings_preview_scope.dart';
import '../../../l10n/app_localizations.dart';
import '../../util/home_row_title_localizer.dart';
import '../../widgets/overlay_sheet.dart';
import '../../widgets/skeleton/skeleton_music_browse.dart';
import 'browse_backdrop.dart';
import 'library_page_state.dart';

Color get _navyBackground => AppColorScheme.background;

double get _horizontalPadding => PlatformDetection.useMobileUi ? 20.0 : 60.0;
double get _cardSize => PlatformDetection.useMobileUi
    ? 112.0
    : (PlatformDetection.isTV ? 168.0 : 148.0);
const _cardSpacing = 12.0;

/// The Classic music library: rows under a Jump Back In card, with category
/// chips on phones and TV and a category rail on desktop.
class MusicBrowseScreen extends StatefulWidget {
  final String libraryId;

  const MusicBrowseScreen({super.key, required this.libraryId});

  @override
  State<MusicBrowseScreen> createState() => _MusicBrowseScreenState();
}

class _MusicBrowseScreenState extends State<MusicBrowseScreen>
    with KeptNavbarFocus<MusicBrowseScreen> {
  late final MusicBrowseViewModel _vm;
  final _prefs = GetIt.instance<UserPreferences>();
  final _backdrop = BrowseBackdropController();
  bool _initialBackdropApplied = false;
  late final bool _inPreview = inSettingsPreview(context);

  @override
  void initState() {
    super.initState();
    _vm = MusicBrowseViewModel(
      libraryId: widget.libraryId,
      dataSource: GetIt.instance<RowDataSource>(),
      client: GetIt.instance<MediaServerClient>(),
    );
    _vm.addListener(_onChanged);
    _vm.load();
    if (!_inPreview) _backdrop.share(inherit: false);
    _prefs.addListener(_onChanged);
  }

  @override
  void dispose() {
    _backdrop.dispose();
    _vm.removeListener(_onChanged);
    _prefs.removeListener(_onChanged);
    _vm.dispose();
    super.dispose();
  }

  void _onChanged() {
    if (!mounted) return;
    // Seed the backdrop from this library's own featured item once it loads,
    // instead of inheriting whatever the previous screen left in the shared
    // service. Focus and hover take over from here.
    if (!_initialBackdropApplied) {
      final featured = _vm.featuredItem;
      if (featured != null) {
        _initialBackdropApplied = true;
        _backdrop.show(featured);
      }
    }
    setState(() {});
    if (!_vm.isLoading) landOnContent();
  }

  void _onItemFocused(AggregatedItem item) {
    _vm.focusedItem.value = item;
    _backdrop.show(item);
  }

  void _onItemTap(AggregatedItem item) {
    openMusicItem(context, item);
  }

  void _showFilterDialog(BuildContext context) {
    OverlaySheetController.show<void>(
      context,
      builder: (sheetContext) => MusicRowVisibilityDialog(
        libraryName: _vm.libraryName,
        onChanged: () => _vm.load(),
      ),
    );
  }

  VoidCallback? _seeAllForRow(String rowId) {
    final route = musicSeeAllRoute(widget.libraryId, rowId);
    if (route == null) return null;
    final target = route;
    return () => context.push(target);
  }

  @override
  Widget build(BuildContext context) => RequestInitialFocus(
    targetNode: landsFocusOnContent
        ? initialContentNode
        : null,
    child: _buildContent(context),
  );

  /// [page] beside the app's navbar when the library pages keep it.
  Widget _besideNavbar(BuildContext context, Widget page) =>
      keepsNavbarInLibraries(context)
      ? keptNavbarLayer(
          context,
          activeRoute: Destinations.musicLibrary(widget.libraryId),
          builder: (_) => page,
        )
      : page;

  Widget _buildContent(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isMobile = PlatformDetection.useMobileUi;
    final isDesktop = PlatformDetection.useDesktopUi;
    final hideBackdrops = _prefs.get(UserPreferences.hideBackdropsInLibraries);
    return Scaffold(
      backgroundColor: _navyBackground,
      body: Stack(
        children: [
          Positioned.fill(
            child: BrowseBackdrop(
              url: _backdrop,
              enabled: !isMobile && !hideBackdrops,
              shadeAlpha: 140,
            ),
          ),
          _besideNavbar(context, Row(
            children: [
              if (isDesktop)
                MusicCategoryRail(
                  libraryId: widget.libraryId,
                  libraryName: _vm.libraryName,
                ),
              Expanded(
                child: Column(
            children: [
              _MusicHeader(
                libraryName: _vm.libraryName,
                vm: _vm,
                onFilterTap: () => _showFilterDialog(context),
                besideNavbar: keepsNavbarInLibraries(context),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: keptBody(_vm.isLoading
                    ? const SkeletonMusicBrowse()
                    : RefreshIndicator(
                        onRefresh: _vm.refresh,
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final screenHeight = MediaQuery.of(context).size.height;
                            final bottomPadding = screenHeight > 0 ? screenHeight / 2 : 400.0;
                            return ListView.builder(
                              padding: EdgeInsets.only(top: 24, bottom: bottomPadding),
                              itemCount: _vm.rows.length + 1,
                              itemBuilder: (context, index) {
                                if (index == 0) {
                                  final featured = _vm.featuredItem;
                                  return Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      if (featured != null)
                                        _MusicHero(
                                          key: ValueKey('hero_${featured.id}'),
                                          item: featured,
                                          imageUrl: _vm.getMusicImageUrl(featured),
                                          subtitle: _vm.getMusicSubtitle(featured),
                                          onFocused: () => _onItemFocused(featured),
                                          onHover: () => _backdrop.show(featured),
                                        ),
                                      if (!isDesktop)
                                        MusicCategoryBar(
                                          key: const ValueKey('category_bar'),
                                          libraryId: widget.libraryId,
                                          onNavigateLeft:
                                              keptNavbarIsLeft(context)
                                              ? NavigationLayout.focusNavbar
                                              : null,
                                        ),
                                    ],
                                  );
                                }
                                final row = _vm.rows[index - 1];
                                return _MusicItemRow(
                                  key: ValueKey(row.id),
                                  title: localizeHomeRowTitle(
                                    row: row,
                                    l10n: l10n,
                                  ),
                                  items: row.items,
                                  imageApi: _vm.imageApi,
                                  getSubtitle: _vm.getMusicSubtitle,
                                  getImageUrl: _vm.getMusicImageUrl,
                                  onFocused: _onItemFocused,
                                  onHovered: _backdrop.show,
                                  onTap: _onItemTap,
                                  onLoadMore: () => _vm.loadMoreForRow(index - 1),
                                  onSeeAll: _seeAllForRow(row.id),
                                );
                              },
                            );
                          },
                        ),
                      )),
              ),
            ],
          ),
              ),
            ],
          )),
        ],
      ),
    );
  }
}

class _MusicHeader extends StatelessWidget {
  final String libraryName;
  final MusicBrowseViewModel vm;
  final VoidCallback onFilterTap;

  /// Beside the app's navbar the header goes back instead of Home, and leaves
  /// that to the top bar, or on TV to the remote and Home to the bar.
  final bool besideNavbar;

  const _MusicHeader({
    required this.libraryName,
    required this.vm,
    required this.onFilterTap,
    this.besideNavbar = false,
  });

  String? _getHeaderSubtitle(AggregatedItem item, MusicBrowseViewModel vm) {
    final sub = vm.getMusicSubtitle(item);
    final year = item.productionYear;
    if (item.type == 'MusicAlbum' || item.type == 'Audio') {
      if (sub.isNotEmpty && year != null) {
        return '$sub ($year)';
      } else if (sub.isNotEmpty) {
        return sub;
      } else if (year != null) {
        return '$year';
      }
      return null;
    }
    if (sub.isNotEmpty) return sub;
    if (year != null) return '$year';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final topPad = MediaQuery.of(context).padding.top;
    return Padding(
      padding: withSafeSides(
        context,
        EdgeInsets.fromLTRB(
          _horizontalPadding,
          topPad + 8,
          _horizontalPadding,
          4,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // The desktop rail already shows the library title.
          if (!PlatformDetection.useDesktopUi) ...[
            Center(
              child: Text(
                libraryName,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w300,
                  color: AppColorScheme.onSurface,
                ),
              ),
            ),
            const SizedBox(height: 6),
          ],
          Row(
            children: [
              if (headerShowsHome(context))
                FocusableToolbarButton(
                  icon: besideNavbar ? Icons.arrow_back : Icons.home,
                  size: 52,
                  iconSize: 28,
                  variant: ToolbarButtonVariant.translucent,
                  scaleOnFocus:
                      GetIt.instance<UserPreferences>().get(
                        UserPreferences.cardFocusExpansion,
                      )
                      ? 1.05
                      : 1.0,
                  onTap: besideNavbar
                      ? context.popOrHome
                      : () => context.go(Destinations.home),
                ),
              if (headerShowsHome(context)) const SizedBox(width: 12),
              FocusableToolbarButton(
                icon: Icons.filter_alt,
                size: 52,
                iconSize: 28,
                variant: ToolbarButtonVariant.translucent,
                scaleOnFocus:
                    GetIt.instance<UserPreferences>().get(
                      UserPreferences.cardFocusExpansion,
                    )
                    ? 1.05
                    : 1.0,
                onTap: onFilterTap,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: SizedBox(
                  height: 56,
                  child: ValueListenableBuilder(
                    valueListenable: vm.focusedItem,
                    builder: (context, focusedItem, _) {
                      if (focusedItem == null) {
                        return const SizedBox.shrink();
                      }
                      final subtitle = _getHeaderSubtitle(focusedItem, vm);
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            focusedItem.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              height: 1.1,
                              color: AppColorScheme.onSurface,
                            ),
                          ),
                          if (subtitle != null)
                            Text(
                              subtitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 14,
                                height: 1.1,
                                color: AppColorScheme.onSurface.withAlpha(179),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Featured/resume hero at the top of the library: large album art, name and
/// subtitle, with a Play affordance. Focusable for D-pad; tapping (or Play)
/// opens the item detail, which already owns playback.
class _MusicHero extends StatefulWidget {
  final AggregatedItem item;
  final String? imageUrl;
  final String subtitle;
  final VoidCallback onFocused;
  final VoidCallback? onHover;

  const _MusicHero({
    super.key,
    required this.item,
    required this.imageUrl,
    required this.subtitle,
    required this.onFocused,
    this.onHover,
  });

  @override
  State<_MusicHero> createState() => _MusicHeroState();
}

class _MusicHeroState extends State<_MusicHero> with FocusStateMixin {
  void _open({bool play = true}) {
    openMusicItem(context, widget.item, autoPlay: play);
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = PlatformDetection.useMobileUi;
    final height = isMobile ? 108.0 : (PlatformDetection.isTV ? 220.0 : 168.0);
    final activeTheme = ThemeRegistry.active;
    final edgeGlow = activeTheme.edgeGlow;
    final focusColor = this.focusColor;

    return Padding(
      padding: withSafeSides(
        context,
        EdgeInsets.fromLTRB(
          _horizontalPadding,
          isMobile ? 4 : 8,
          _horizontalPadding,
          isMobile ? 8 : 12,
        ),
      ),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) {
          setHovered(true);
          widget.onHover?.call();
        },
        onExit: (_) => setHovered(false),
        child: Focus(
          onFocusChange: (hasFocus) {
            setFocused(hasFocus);
            if (hasFocus) widget.onFocused();
          },
          onKeyEvent: (_, event) {
            if (isActivateKey(event)) {
              _open();
              return KeyEventResult.handled;
            }
            return KeyEventResult.ignored;
          },
          child: GestureDetector(
            onTap: () => _open(),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              height: height,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                borderRadius: AppRadius.circular(16),
                color: AppColorScheme.onSurface.withAlpha(showFocusBorder ? 38 : 18),
                border: showFocusBorder
                    ? Border.fromBorderSide(
                        activeTheme.borders.focusBorder.copyWith(
                          color: focusColor,
                          width: 2.4,
                        ),
                      )
                    : null,
                boxShadow: showFocusBorder && !edgeGlow
                    ? [
                        BoxShadow(
                          color: AppColorScheme.accent.withAlpha(120),
                          blurRadius: 18,
                          spreadRadius: 1,
                        ),
                      ]
                    : null,
              ),
              child: Row(
                children: [
                  AspectRatio(
                    aspectRatio: 1,
                    child: widget.imageUrl != null
                        ? OfflineAwareImage(
                            imageUrl: widget.imageUrl!,
                            fit: BoxFit.cover,
                            errorWidget: (_, _, _) => _heroArtPlaceholder(),
                          )
                        : _heroArtPlaceholder(),
                  ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: isMobile ? 14 : 24,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'JUMP BACK IN',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.2,
                              color: AppColorScheme.accent,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            widget.item.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: isMobile ? 18 : 24,
                              fontWeight: FontWeight.w800,
                              color: AppColorScheme.onSurface,
                            ),
                          ),
                          if (widget.subtitle.isNotEmpty) ...[
                            const SizedBox(height: 2),
                            Text(
                              widget.subtitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: isMobile ? 13 : 15,
                                color: AppColorScheme.onSurface.withAlpha(179),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(right: isMobile ? 14 : 24),
                    child: GestureDetector(
                      onTap: () => _open(play: true),
                      child: Container(
                        width: isMobile ? 40 : 52,
                        height: isMobile ? 40 : 52,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColorScheme.accent,
                        ),
                        child: Icon(
                          Icons.play_arrow_rounded,
                          color: AppColorScheme.onAccent,
                          size: isMobile ? 26 : 32,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _heroArtPlaceholder() => Container(
    color: AppColorScheme.onSurface.withAlpha(20),
    child: Center(
      child: Icon(
        Icons.album,
        size: 40,
        color: AppColorScheme.onSurface.withAlpha(51),
      ),
    ),
  );
}

/// One entry of a category bar or rail.
typedef _CategoryEntry = ({
  String id,
  IconData icon,
  String label,
  bool selected,
  VoidCallback onTap,
});

/// The categories as bar or rail entries. With [nav] they lead with
/// Overview and pick the category showing.
List<_CategoryEntry> _categoryEntries(
  BuildContext context,
  String libraryId,
  MusicCategoryNav? nav,
) {
  final categories = musicCategories(context, libraryId);
  return [
    if (nav != null)
      (
        id: 'overview',
        icon: Icons.space_dashboard_outlined,
        label: AppLocalizations.of(context).overview,
        selected: false,
        onTap: nav.onOverview,
      ),
    for (var i = 0; i < categories.length; i++)
      (
        id: MusicCategoryKind.values[i].name,
        icon: categories[i].icon,
        label: categories[i].label,
        selected: nav?.current == MusicCategoryKind.values[i],
        onTap: nav == null
            ? () => context.push(categories[i].route)
            : nav.current == MusicCategoryKind.values[i]
            ? nav.onCurrent
            : () => nav.onSelect(MusicCategoryKind.values[i]),
      ),
  ];
}

/// Horizontal category chips (mobile / TV) under the hero, or along the top
/// of a category screen when [nav] drives them.
class MusicCategoryBar extends StatefulWidget {
  final String libraryId;
  final MusicCategoryNav? nav;
  final EdgeInsets? padding;
  final VoidCallback? onNavigateUp;
  final VoidCallback? onNavigateDown;
  final VoidCallback? onNavigateLeft;

  const MusicCategoryBar({
    super.key,
    required this.libraryId,
    this.nav,
    this.padding,
    this.onNavigateUp,
    this.onNavigateDown,
    this.onNavigateLeft,
  });

  @override
  State<MusicCategoryBar> createState() => _MusicCategoryBarState();
}

class _MusicCategoryBarState extends State<MusicCategoryBar>
    with AutomaticKeepAliveClientMixin {
  final _scrollController = ScrollController();
  final _selectedKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    // A category screen opens with the chip of the category showing in view.
    if (widget.nav != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final selected = _selectedKey.currentContext;
        if (mounted && selected != null) {
          Scrollable.ensureVisible(selected, alignment: 0.5);
        }
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  bool get wantKeepAlive => true;

  void _ensureVisible(bool isFirst) {
    if (!mounted) return;
    Scrollable.ensureVisible(
      context,
      alignment: 0.5,
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeInOut,
    );
    if (isFirst && _scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final nav = widget.nav;
    final entries = _categoryEntries(context, widget.libraryId, nav);
    // Few enough to build at once, so the chip of the category showing is
    // always there to scroll to.
    return SizedBox(
      height: 56,
      child: SingleChildScrollView(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        padding:
            widget.padding ??
            withSafeSides(
              context,
              EdgeInsets.fromLTRB(_horizontalPadding, 6, _horizontalPadding, 8),
            ),
        child: Row(
          children: [
            for (var i = 0; i < entries.length; i++) ...[
              if (i > 0) const SizedBox(width: 10),
              MusicCategoryButton(
                key: entries[i].selected ? _selectedKey : null,
                icon: entries[i].icon,
                label: entries[i].label,
                selected: entries[i].selected,
                focusNode: nav?.focusNode(entries[i].id),
                isFirst: i == 0,
                isLast: i == entries.length - 1,
                onFocused: () => _ensureVisible(i == 0),
                onTap: entries[i].onTap,
                onNavigateUp: widget.onNavigateUp,
                onNavigateDown: widget.onNavigateDown,
                onNavigateLeft: i == 0 ? widget.onNavigateLeft : null,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Vertical category rail shown on the left of the desktop layout, and of a
/// category screen when [nav] drives it.
class MusicCategoryRail extends StatelessWidget {
  final String libraryId;
  final String libraryName;
  final MusicCategoryNav? nav;

  /// Room over the rail for the app's top navbar.
  final double topPadding;
  final VoidCallback? onNavigateUp;
  final VoidCallback? onNavigateLeft;
  final VoidCallback? onNavigateRight;

  const MusicCategoryRail({
    super.key,
    required this.libraryId,
    required this.libraryName,
    this.nav,
    this.topPadding = 0,
    this.onNavigateUp,
    this.onNavigateLeft,
    this.onNavigateRight,
  });

  @override
  Widget build(BuildContext context) {
    final entries = _categoryEntries(context, libraryId, nav);
    final title = libraryName.isEmpty
        ? AppLocalizations.of(context).music
        : libraryName;
    return Container(
      width: 244,
      color: AppColorScheme.onSurface.withAlpha(12),
      child: SafeArea(
        right: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(28, 24 + topPadding, 20, 18),
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                  color: AppColorScheme.onSurface,
                ),
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: entries.length,
                separatorBuilder: (_, _) => const SizedBox(height: 4),
                itemBuilder: (context, i) {
                  final entry = entries[i];
                  return MusicCategoryButton(
                    icon: entry.icon,
                    label: entry.label,
                    vertical: true,
                    selected: entry.selected,
                    focusNode: nav?.focusNode(entry.id),
                    onTap: entry.onTap,
                    onNavigateUp: i == 0 ? onNavigateUp : null,
                    onNavigateDown: nav != null && i == entries.length - 1
                        ? () {}
                        : null,
                    onNavigateLeft: onNavigateLeft,
                    onNavigateRight: onNavigateRight,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A focusable category control rendered either as a horizontal pill (chip
/// bar) or a full-width tile (desktop rail). The category showing is tinted
/// with the accent.
class MusicCategoryButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final VoidCallback? onFocused;
  final bool isFirst;
  final bool isLast;
  final bool vertical;
  final bool selected;
  final FocusNode? focusNode;
  final VoidCallback? onNavigateUp;
  final VoidCallback? onNavigateDown;
  final VoidCallback? onNavigateLeft;
  final VoidCallback? onNavigateRight;

  const MusicCategoryButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.onFocused,
    this.isFirst = false,
    this.isLast = false,
    this.vertical = false,
    this.selected = false,
    this.focusNode,
    this.onNavigateUp,
    this.onNavigateDown,
    this.onNavigateLeft,
    this.onNavigateRight,
  });

  @override
  State<MusicCategoryButton> createState() => _CategoryButtonState();
}

class _CategoryButtonState extends State<MusicCategoryButton>
    with FocusStateMixin {
  @override
  Widget build(BuildContext context) {
    final edgeGlow = AppColorScheme.edgeGlow;
    final active = showFocusBorder;
    final selected = widget.selected && !active;
    final fg = active
        ? AppColorScheme.onAccent
        : selected
        ? AppColorScheme.accent
        : AppColorScheme.onSurface.withAlpha(220);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setHovered(true),
      onExit: (_) => setHovered(false),
      child: Focus(
        focusNode: widget.focusNode,
        onFocusChange: (hasFocus) {
          setFocused(hasFocus);
          if (hasFocus) widget.onFocused?.call();
        },
        onKeyEvent: (_, event) {
          if (isActivateKey(event)) {
            widget.onTap();
            return KeyEventResult.handled;
          }
          if (event.isActionable) {
            final key = event.logicalKey;
            final edge = key.isUpKey
                ? widget.onNavigateUp
                : key.isDownKey
                ? widget.onNavigateDown
                : key.isLeftKey
                ? widget.onNavigateLeft
                : key.isRightKey
                ? widget.onNavigateRight
                : null;
            if (edge != null) {
              edge();
              return KeyEventResult.handled;
            }
          }
          if (event.isActionable && !widget.vertical) {
            if (widget.isFirst && event.logicalKey.isLeftKey) {
              return KeyEventResult.handled;
            }
            if (widget.isLast && event.logicalKey.isRightKey) {
              return KeyEventResult.handled;
            }
          }
          return KeyEventResult.ignored;
        },
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: EdgeInsets.symmetric(
              horizontal: widget.vertical ? 16 : 18,
              vertical: widget.vertical ? 12 : 10,
            ),
            decoration: BoxDecoration(
              color: active
                  ? AppColorScheme.accent
                  : selected
                  ? AppColorScheme.accent.withValues(alpha: 0.16)
                  : (widget.vertical
                        ? Colors.transparent
                        : AppColorScheme.onSurface.withAlpha(22)),
              borderRadius: AppRadius.circular(widget.vertical ? 12 : 22),
              boxShadow: active && !edgeGlow
                  ? [
                      BoxShadow(
                        color: AppColorScheme.accent.withAlpha(120),
                        blurRadius: 14,
                        spreadRadius: 1,
                      ),
                    ]
                  : null,
            ),
            child: Row(
              mainAxisSize: widget.vertical ? MainAxisSize.max : MainAxisSize.min,
              children: [
                Icon(widget.icon, size: 20, color: fg),
                const SizedBox(width: 10),
                Flexible(
                  child: Text(
                    widget.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: fg,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MusicItemRow extends StatefulWidget {
  final String title;
  final List<AggregatedItem> items;
  final ImageApi imageApi;
  final String Function(AggregatedItem) getSubtitle;
  final String? Function(AggregatedItem) getImageUrl;
  final ValueChanged<AggregatedItem> onFocused;
  final ValueChanged<AggregatedItem>? onHovered;
  final ValueChanged<AggregatedItem> onTap;
  final VoidCallback? onLoadMore;
  final VoidCallback? onSeeAll;

  const _MusicItemRow({
    super.key,
    required this.title,
    required this.items,
    required this.imageApi,
    required this.getSubtitle,
    required this.getImageUrl,
    required this.onFocused,
    this.onHovered,
    required this.onTap,
    this.onLoadMore,
    this.onSeeAll,
  });

  @override
  State<_MusicItemRow> createState() => _MusicItemRowState();
}

class _MusicItemRowState extends State<_MusicItemRow> with AutomaticKeepAliveClientMixin {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  bool get wantKeepAlive => true;

  void _onCardFocused(AggregatedItem item, bool isFirst) {
    widget.onFocused(item);
    if (mounted) {
      Scrollable.ensureVisible(
        context,
        alignment: 0.5,
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeInOut,
      );
      if (isFirst && _scrollController.hasClients) {
        _scrollController.animateTo(
          0,
          duration: const Duration(milliseconds: 240),
          curve: Curves.easeInOut,
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    if (widget.items.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: withSafeSides(
            context,
            EdgeInsets.fromLTRB(_horizontalPadding, 16, _horizontalPadding, 8),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  widget.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColorScheme.onSurface,
                  ),
                ),
              ),
              if (widget.onSeeAll != null)
                MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: widget.onSeeAll,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 12),
                      child: Text(
                        '${AppLocalizations.of(context).seeAll} ›',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColorScheme.accent,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        SizedBox(
          height: _cardSize + 72,
          child: ListView.separated(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            padding: withSafeSides(
              context,
              EdgeInsets.fromLTRB(_horizontalPadding, 6, _horizontalPadding, 12),
            ),
            itemCount: widget.items.length,
            separatorBuilder: (_, _) => const SizedBox(width: _cardSpacing),
            itemBuilder: (_, i) {
              final item = widget.items[i];
              final isFirst = i == 0;
              return _MusicSquareCard(
                title: item.name,
                subtitle: widget.getSubtitle(item),
                imageUrl: widget.getImageUrl(item),
                isCircular:
                    item.type == 'MusicArtist' || item.type == 'AlbumArtist',
                onFocus: () {
                  _onCardFocused(item, isFirst);
                  if (i >= widget.items.length - 8) {
                    widget.onLoadMore?.call();
                  }
                },
                onHover: () => widget.onHovered?.call(item),
                onTap: () => widget.onTap(item),
                isFirst: isFirst,
                isLast: i == widget.items.length - 1,
              );
            },
          ),
        ),
      ],
    );
  }
}

class _MusicSquareCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final String? imageUrl;
  final VoidCallback? onFocus;
  final VoidCallback? onHover;
  final VoidCallback? onTap;
  final bool isFirst;
  final bool isLast;
  final bool isCircular;

  const _MusicSquareCard({
    required this.title,
    required this.subtitle,
    this.imageUrl,
    this.onFocus,
    this.onHover,
    this.onTap,
    this.isFirst = false,
    this.isLast = false,
    this.isCircular = false,
  });

  @override
  State<_MusicSquareCard> createState() => _MusicSquareCardState();
}

class _MusicSquareCardState extends State<_MusicSquareCard>
    with FocusStateMixin {
  @override
  Widget build(BuildContext context) {
    final cardExpansion = GetIt.instance<UserPreferences>().get(
      UserPreferences.cardFocusExpansion,
    );
    final activeTheme = ThemeRegistry.active;
    final edgeGlow = activeTheme.edgeGlow;
    final focusColor = this.focusColor;

    final showGlow = showFocusBorder && !edgeGlow;
    final imgRadius = widget.isCircular ? _cardSize / 2 : 12.0;
    final ringRadius = widget.isCircular ? _cardSize / 2 : 15.0;

    return SizedBox(
      width: _cardSize,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) {
          setHovered(true);
          widget.onHover?.call();
        },
        onExit: (_) => setHovered(false),
        child: Focus(
          onFocusChange: (hasFocus) {
            setFocused(hasFocus);
            if (hasFocus) widget.onFocus?.call();
          },
          onKeyEvent: (_, event) {
            if (isActivateKey(event)) {
              widget.onTap?.call();
              return KeyEventResult.handled;
            }
            if (event.isActionable) {
              if (widget.isFirst && event.logicalKey.isLeftKey) {
                // Left goes on to a kept navbar along the left edge.
                return keptNavbarIsLeft(context)
                    ? KeyEventResult.ignored
                    : KeyEventResult.handled;
              }
              if (widget.isLast && event.logicalKey.isRightKey) {
                return KeyEventResult.handled;
              }
            }
            return KeyEventResult.ignored;
          },
          child: GestureDetector(
            onTap: widget.onTap,
            child: Padding(
              padding: const EdgeInsets.only(top: 6, bottom: 6),
              child: AnimatedScale(
                scale: cardExpansion && showFocusBorder ? 1.08 : 1.0,
                duration: const Duration(milliseconds: 150),
                child: Column(
                  crossAxisAlignment: widget.isCircular
                      ? CrossAxisAlignment.center
                      : CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        if (showGlow)
                          Positioned(
                            top: -3.5,
                            bottom: -3.5,
                            left: -3.5,
                            right: -3.5,
                            child: IgnorePointer(
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: AppRadius.circular(ringRadius),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColorScheme.accent.withAlpha(150),
                                      blurRadius: 16,
                                      spreadRadius: 1.4,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ClipRRect(
                          borderRadius: AppRadius.circular(imgRadius),
                          child: Container(
                            width: _cardSize,
                            height: _cardSize,
                            color: AppColorScheme.onSurface.withAlpha(
                              focused ? 36 : 15,
                            ),
                            child: widget.imageUrl != null
                                ? OfflineAwareImage(
                                    imageUrl: widget.imageUrl!,
                                    fit: BoxFit.cover,
                                    errorWidget: (_, _, _) => _albumPlaceholder(),
                                  )
                                : _albumPlaceholder(),
                          ),
                        ),
                        if (showFocusBorder)
                          Positioned(
                            top: -3.5,
                            bottom: -3.5,
                            left: -3.5,
                            right: -3.5,
                            child: IgnorePointer(
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: AppRadius.circular(ringRadius),
                                  border: Border.fromBorderSide(
                                    activeTheme.borders.focusBorder.copyWith(
                                      color: focusColor,
                                      width: edgeGlow ? 3.0 : 2.4,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      widget.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        height: 1.1,
                        color: AppColorScheme.onSurface,
                      ),
                    ),
                    Text(
                      widget.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11,
                        height: 1.1,
                        color: AppColorScheme.onSurface.withAlpha(128),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _albumPlaceholder() {
    return Center(
      child: Icon(
        Icons.album,
        size: 48,
        color: AppColorScheme.onSurface.withAlpha(51),
      ),
    );
  }
}

class MusicRowVisibilityDialog extends StatefulWidget {
  final String libraryName;
  final VoidCallback onChanged;

  const MusicRowVisibilityDialog({
    super.key,
    required this.libraryName,
    required this.onChanged,
  });

  @override
  State<MusicRowVisibilityDialog> createState() => _MusicRowVisibilityDialogState();
}

class _MusicRowVisibilityDialogState extends State<MusicRowVisibilityDialog> {
  final _prefs = GetIt.instance<UserPreferences>();
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final surfaceColor = AppColorScheme.surface.withValues(alpha: 0.92);
    final onSurface = AppColorScheme.onSurface;
    final accent = AppColorScheme.accent;
    final dividerColor = onSurface.withValues(alpha: 0.12);
    final dialogWidth = (MediaQuery.sizeOf(context).width - 32).clamp(280.0, 380.0);

    final sortOpt = _prefs.get(UserPreferences.audioSortOption);

    final showLatest = _prefs.get(UserPreferences.displayAudioLatest);
    final showLastPlayed = _prefs.get(UserPreferences.displayAudioLastPlayed);
    final showFavorites = _prefs.get(UserPreferences.displayAudioFavorites);
    final showPlaylists = _prefs.get(UserPreferences.displayAudioPlaylists);
    final showAlbumArtists = _prefs.get(UserPreferences.displayAudioAlbumArtists);
    final showArtists = _prefs.get(UserPreferences.displayAudioArtists);
    final showAlbums = _prefs.get(UserPreferences.displayAudioAlbums);

    return Dialog(
      backgroundColor: surfaceColor,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.circular(20),
        side: ThemeRegistry.active.borders.chipBorder.copyWith(
          color: onSurface.withValues(alpha: 0.18),
        ),
      ),
      child: SizedBox(
        width: dialogWidth,
        child: ListView(
          controller: _scrollController,
          shrinkWrap: true,
          padding: const EdgeInsets.symmetric(vertical: 20),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Text(
                l10n.sortAndFilter,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: onSurface,
                ),
              ),
            ),
            Divider(color: dividerColor),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Text(
                'Sort By',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: accent,
                ),
              ),
            ),
            _DialogCheckboxTile(
              label: 'Name',
              checked: sortOpt == 'name',
              isRadio: true,
              autofocus: true,
              onFocused: () {
                if (_scrollController.hasClients) {
                  _scrollController.animateTo(
                    0.0,
                    duration: const Duration(milliseconds: 150),
                    curve: Curves.easeOut,
                  );
                }
              },
              onChanged: (val) async {
                if (val) {
                  await _prefs.set(UserPreferences.audioSortOption, 'name');
                  setState(() {});
                  widget.onChanged();
                }
              },
            ),
            _DialogCheckboxTile(
              label: 'Release Year',
              checked: sortOpt == 'release_year',
              isRadio: true,
              onChanged: (val) async {
                if (val) {
                  await _prefs.set(UserPreferences.audioSortOption, 'release_year');
                  setState(() {});
                  widget.onChanged();
                }
              },
            ),
            _DialogCheckboxTile(
              label: 'Date Added to Library',
              checked: sortOpt == 'date_added',
              isRadio: true,
              onChanged: (val) async {
                if (val) {
                  await _prefs.set(UserPreferences.audioSortOption, 'date_added');
                  setState(() {});
                  widget.onChanged();
                }
              },
            ),
            Divider(color: dividerColor),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Text(
                'Row Visibility',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: accent,
                ),
              ),
            ),
            _DialogCheckboxTile(
              label: l10n.latestLibraryName(widget.libraryName),
              checked: showLatest,
              onChanged: (val) async {
                await _prefs.set(UserPreferences.displayAudioLatest, val);
                setState(() {});
                widget.onChanged();
              },
            ),
            _DialogCheckboxTile(
              label: l10n.lastPlayed,
              checked: showLastPlayed,
              onChanged: (val) async {
                await _prefs.set(UserPreferences.displayAudioLastPlayed, val);
                setState(() {});
                widget.onChanged();
              },
            ),
            _DialogCheckboxTile(
              label: l10n.favorites,
              checked: showFavorites,
              onChanged: (val) async {
                await _prefs.set(UserPreferences.displayAudioFavorites, val);
                setState(() {});
                widget.onChanged();
              },
            ),
            _DialogCheckboxTile(
              label: l10n.playlists,
              checked: showPlaylists,
              onChanged: (val) async {
                await _prefs.set(UserPreferences.displayAudioPlaylists, val);
                setState(() {});
                widget.onChanged();
              },
            ),
            _DialogCheckboxTile(
              label: l10n.albumArtists,
              checked: showAlbumArtists,
              onChanged: (val) async {
                await _prefs.set(UserPreferences.displayAudioAlbumArtists, val);
                setState(() {});
                widget.onChanged();
              },
            ),
            _DialogCheckboxTile(
              label: l10n.artists,
              checked: showArtists,
              onChanged: (val) async {
                await _prefs.set(UserPreferences.displayAudioArtists, val);
                setState(() {});
                widget.onChanged();
              },
            ),
            _DialogCheckboxTile(
              label: l10n.albums,
              checked: showAlbums,
              onChanged: (val) async {
                await _prefs.set(UserPreferences.displayAudioAlbums, val);
                setState(() {});
                widget.onChanged();
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _DialogCheckboxTile extends StatefulWidget {
  final String label;
  final bool checked;
  final ValueChanged<bool> onChanged;
  final bool autofocus;
  final bool isRadio;
  final VoidCallback? onFocused;

  const _DialogCheckboxTile({
    required this.label,
    required this.checked,
    required this.onChanged,
    this.autofocus = false,
    this.isRadio = false,
    this.onFocused,
  });

  @override
  State<_DialogCheckboxTile> createState() => _DialogCheckboxTileState();
}

class _DialogCheckboxTileState extends State<_DialogCheckboxTile> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final onSurface = AppColorScheme.onSurface;
    final accent = AppColorScheme.accent;
    final focusColor = Color(
      GetIt.instance<UserPreferences>()
          .get(UserPreferences.focusColor)
          .colorValue,
    );

    return Focus(
      autofocus: widget.autofocus,
      onFocusChange: (f) {
        setState(() => _focused = f);
        if (f && widget.onFocused != null) {
          widget.onFocused!();
        }
      },
      onKeyEvent: (node, event) {
        if (isActivateKey(event)) {
          widget.onChanged(!widget.checked);
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: GestureDetector(
        onTap: () => widget.onChanged(!widget.checked),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: _focused ? onSurface.withAlpha(36) : Colors.transparent,
            borderRadius: AppRadius.circular(8),
            border: _focused
                ? Border.fromBorderSide(
                    ThemeRegistry.active.borders.focusBorder.copyWith(
                      color: focusColor,
                      width: 1.8,
                    ),
                  )
                : null,
          ),
          child: Row(
            children: [
              Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  shape: widget.isRadio ? BoxShape.circle : BoxShape.rectangle,
                  borderRadius: widget.isRadio ? null : AppRadius.circular(4),
                  border: Border.fromBorderSide(
                    ThemeRegistry.active.borders.chipBorder.copyWith(
                      color: widget.checked ? accent : onSurface.withAlpha(128),
                      width: 2,
                    ),
                  ),
                  color: widget.checked ? accent : Colors.transparent,
                ),
                child: widget.checked
                    ? Center(
                        child: widget.isRadio
                            ? Container(
                                width: 8,
                                height: 8,
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.black,
                                ),
                              )
                            : const Icon(
                                Icons.check,
                                size: 14,
                                color: Colors.black,
                              ),
                      )
                    : null,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  widget.label,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: _focused ? FontWeight.w600 : FontWeight.normal,
                    color: widget.checked ? onSurface : onSurface.withAlpha(179),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
