import '../../../data/models/aggregated_item.dart';
import '../../../l10n/app_localizations.dart';

/// The kinds of extras in the order a details page lists them.
const extraCategoriesOrder = [
  'additionalParts',
  'extras',
  'behindTheScenes',
  'deletedScenes',
  'featurettes',
  'interviews',
  'scenes',
  'shorts',
  'trailers',
];

/// One kind of extras: its key from [extraCategoriesOrder], its heading and
/// the extras of that kind.
typedef ExtrasGroup = ({String key, String label, List<AggregatedItem> items});

String getExtraCategory(AggregatedItem item) {
  if (item.rawData['__moonfinAdditionalPart'] == true) return 'additionalParts';
  final extraType = item.rawData['ExtraType'] as String?;
  if (extraType == null) return 'extras';
  switch (extraType) {
    case 'BehindTheScenes':
      return 'behindTheScenes';
    case 'DeletedScene':
      return 'deletedScenes';
    case 'Featurette':
      return 'featurettes';
    case 'Interview':
      return 'interviews';
    case 'Scene':
      return 'scenes';
    case 'Short':
      return 'shorts';
    case 'Trailer':
      return 'trailers';
    default:
      return 'extras';
  }
}

String _extraCategoryLabel(String key, AppLocalizations l10n) {
  switch (key) {
    case 'additionalParts':
      return l10n.additionalParts;
    case 'behindTheScenes':
      return l10n.behindTheScenes;
    case 'deletedScenes':
      return l10n.deletedScenes;
    case 'featurettes':
      return l10n.featurettes;
    case 'interviews':
      return l10n.interviews;
    case 'scenes':
      return l10n.scenes;
    case 'shorts':
      return l10n.shorts;
    case 'trailers':
      return l10n.trailers;
    case 'extras':
    default:
      return l10n.extras;
  }
}

/// [extras] grouped by kind in [extraCategoriesOrder], leaving out the kinds
/// with none.
List<ExtrasGroup> groupExtras(
  List<AggregatedItem> extras,
  AppLocalizations l10n,
) {
  final byKey = <String, List<AggregatedItem>>{};
  for (final extra in extras) {
    byKey.putIfAbsent(getExtraCategory(extra), () => []).add(extra);
  }
  return [
    for (final key in extraCategoriesOrder)
      if (byKey[key] case final items?)
        (key: key, label: _extraCategoryLabel(key, l10n), items: items),
  ];
}
