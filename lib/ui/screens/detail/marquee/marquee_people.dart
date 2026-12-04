import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:server_core/server_core.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../preference/preference_constants.dart';
import '../../../../preference/user_preferences.dart';
import '../../../navigation/destinations.dart';
import '../../../widgets/focus/locked_focus_row.dart';
import '../../../widgets/navigation_layout.dart';
import '../../../widgets/offline_aware_image.dart';
import '../../../widgets/seerr/seerr_image_urls.dart';
import 'marquee_layout.dart';
import 'marquee_rows.dart';
import 'marquee_theme.dart';

/// Opens [person]'s page: the library's, or Seerr's for a TMDB person.
void openMarqueePerson(
  BuildContext context,
  Map<String, dynamic> person,
  String? serverId,
) {
  final id = person['Id']?.toString();
  if (id == null) return;
  context.push(
    serverId == 'seerr'
        ? Destinations.seerrPerson(id)
        : Destinations.item(id, serverId: serverId),
  );
}

String? _photoUrl(Map<String, dynamic> person, ImageApi api, double size) {
  final id = person['Id']?.toString();
  final tag = person['PrimaryImageTag'] as String?;
  if (id != null && tag != null) {
    return api.getPrimaryImageUrl(id, maxHeight: (size * 2).round(), tag: tag);
  }
  final path = person['ProfilePath'] as String?;
  return path == null || path.isEmpty
      ? null
      : seerrImageUrl(seerrProfileBase, path);
}

/// What a person did: their role, or their job for the crew.
String? _roleOf(Map<String, dynamic> person, AppLocalizations l10n) {
  final role = (person['Role'] as String?)?.trim();
  if (role != null && role.isNotEmpty) return role;
  final type = (person['Type'] as String?)?.trim();
  if (type == null || type.isEmpty) return null;
  // The server's PersonKind, named as the metadata editor names it.
  return switch (type) {
    'Actor' => l10n.adminMetadataPersonKindActor,
    'Director' => l10n.adminMetadataPersonKindDirector,
    'Composer' => l10n.adminMetadataPersonKindComposer,
    'Writer' => l10n.adminMetadataPersonKindWriter,
    'GuestStar' => l10n.adminMetadataPersonKindGuestStar,
    'Producer' => l10n.adminMetadataPersonKindProducer,
    'Conductor' => l10n.adminMetadataPersonKindConductor,
    'Lyricist' => l10n.adminMetadataPersonKindLyricist,
    'Arranger' => l10n.adminMetadataPersonKindArranger,
    'Engineer' => l10n.adminMetadataPersonKindEngineer,
    'Mixer' => l10n.adminMetadataPersonKindMixer,
    'Remixer' => l10n.adminMetadataPersonKindRemixer,
    'Creator' => l10n.adminMetadataPersonKindCreator,
    'Artist' => l10n.adminMetadataPersonKindArtist,
    'AlbumArtist' => l10n.adminMetadataPersonKindAlbumArtist,
    'Author' => l10n.adminMetadataPersonKindAuthor,
    'Illustrator' => l10n.adminMetadataPersonKindIllustrator,
    'Penciller' => l10n.adminMetadataPersonKindPenciller,
    'Inker' => l10n.adminMetadataPersonKindInker,
    'Colorist' => l10n.adminMetadataPersonKindColorist,
    'Letterer' => l10n.adminMetadataPersonKindLetterer,
    'CoverArtist' => l10n.adminMetadataPersonKindCoverArtist,
    'Editor' => l10n.adminMetadataPersonKindEditor,
    'Translator' => l10n.adminMetadataPersonKindTranslator,
    'Narrator' => l10n.adminMetadataPersonKindNarrator,
    _ => type,
  };
}

/// A round photo with the name and role under it.
class _PersonTile extends StatelessWidget {
  final Map<String, dynamic> person;
  final ImageApi imageApi;
  final MarqueeMetrics metrics;
  final bool focused;
  final VoidCallback onTap;

  const _PersonTile({
    required this.person,
    required this.imageApi,
    required this.metrics,
    required this.focused,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final m = metrics;
    final size = m.personPhoto;
    final url = _photoUrl(person, imageApi, size);
    final name = person['Name'] as String? ?? '';
    final role = _roleOf(person, AppLocalizations.of(context));
    final initials = name.isEmpty ? '' : name.characters.first.toUpperCase();
    final photo = AnimatedScale(
      scale: focused ? 1.05 : 1,
      duration: const Duration(milliseconds: 150),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: MarqueeTheme.pixel ? BoxShape.rectangle : BoxShape.circle,
          color: MarqueeTheme.placeholder,
        ),
        // Over the photo, which fills the circle and would hide it.
        foregroundDecoration: focused
            ? BoxDecoration(
                shape: MarqueeTheme.pixel
                    ? BoxShape.rectangle
                    : BoxShape.circle,
                border: Border.all(color: MarqueeTheme.focusRing, width: 3),
              )
            : null,
        clipBehavior: Clip.antiAlias,
        alignment: Alignment.center,
        child: url == null
            ? Text(
                initials,
                style: TextStyle(
                  fontSize: size * 0.35,
                  fontWeight: FontWeight.w700,
                  color: MarqueeTheme.muted,
                ),
              )
            : OfflineAwareImage(
                imageUrl: url,
                width: size,
                height: size,
                fit: BoxFit.cover,
                // Faces sit in the upper part of a portrait photo.
                alignment: const Alignment(0, -0.4),
                errorWidget: (_, _, _) => const SizedBox.shrink(),
              ),
      ),
    );
    final font = m.isTv ? 11.0 : 13.0 * m.scale;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: SizedBox(
          width: size + 24 * m.scale,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              photo,
              SizedBox(height: 8 * m.scale),
              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: font,
                  fontWeight: FontWeight.w600,
                  color: MarqueeTheme.text,
                ),
              ),
              if (role != null)
                Text(
                  role,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: font - 1, color: MarqueeTheme.faint),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A titled group of people: a row that scrolls sideways, on every layout.
class MarqueePeopleGroup extends StatelessWidget {
  final String title;
  final int? count;
  final List<Map<String, dynamic>> people;
  final ImageApi imageApi;
  final String? serverId;
  final MarqueeMetrics metrics;
  final FocusNode node;
  final String hubKey;
  final bool Function(bool isUp) onVertical;

  const MarqueePeopleGroup({
    super.key,
    required this.title,
    required this.people,
    required this.imageApi,
    required this.serverId,
    required this.metrics,
    required this.node,
    required this.hubKey,
    required this.onVertical,
    this.count,
  });

  @override
  Widget build(BuildContext context) {
    if (people.isEmpty) return const SizedBox.shrink();
    final m = metrics;
    final tileWidth = m.personPhoto + 24 * m.scale;
    final gap = (m.isTv ? 4.0 : 6.0) * m.scale;
    final height = m.personPhoto * 1.05 + 52 * m.scale;
    final sidebar =
        GetIt.instance<UserPreferences>().get(UserPreferences.navbarPosition) ==
        NavbarPosition.left;
    return MarqueeScrollHost(
      builder: (context, scroll) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: EdgeInsets.only(right: m.side),
          child: MarqueeRowTitle(
            title: title,
            count: count,
            metrics: m,
            controller: scroll,
          ),
        ),
        SizedBox(height: (m.isTv ? 10 : 12) * m.scale),
        SizedBox(
          height: height,
          child: LockedFocusRow<Map<String, dynamic>>(
            items: people,
            controller: scroll,
            hubKey: hubKey,
            focusNode: node,
            height: height,
            itemExtent: tileWidth,
            itemSpacing: gap,
            // Ends at the page margin, like the card rows.
            padding: EdgeInsets.only(top: 4, right: m.side),
            clipBehavior: Clip.none,
            onTap: (_, person) => openMarqueePerson(context, person, serverId),
            onVerticalNavigation: onVertical,
            onLeftEdge: sidebar
                ? () => NavigationLayout.focusNavbarNotifier.value?.call()
                : null,
            itemBuilder: (context, person, index, focused) => Align(
              alignment: AlignmentDirectional.topStart,
              child: _PersonTile(
                person: person,
                imageApi: imageApi,
                metrics: m,
                focused: focused,
                onTap: () => openMarqueePerson(context, person, serverId),
              ),
            ),
          ),
        ),
      ],
      ),
    );
  }
}
