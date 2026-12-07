import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/l10n/app_localizations_en.dart';
import 'package:moonfin/ui/screens/home/home_view_model.dart';
import 'package:moonfin/ui/widgets/reclaimerr_badge.dart';

void main() {
  final l10n = AppLocalizationsEn();
  final fixedNow = DateTime.utc(2026, 12, 7, 12, 0, 0);

  group('ReclaimerrItemInfo', () {
    test('returns null when no Reclaimerr metadata is present', () {
      expect(ReclaimerrItemInfo.fromRaw(const {'Id': '1', 'Name': 'Movie'}), isNull);
    });

    test('computes live days remaining from ReclaimerrDeleteAt', () {
      final info = ReclaimerrItemInfo.fromRaw(
        const {
          'ReclaimerrStatus': 'scheduled',
          'ReclaimerrDeleteAt': '2026-12-12T02:00:00Z',
          'ReclaimerrRuleName': 'Unwatched 90 days',
          'ReclaimerrScope': 'S02',
        },
        nowUtc: fixedNow,
      );

      expect(info, isNotNull);
      expect(info!.isScheduled, isTrue);
      expect(info.daysRemaining, 5);
      expect(info.isWarning, isTrue);
      expect(info.isUrgent, isFalse);
      expect(info.label(l10n), 'Leaves in 5d');
      expect(info.subtitleHint(), 'S02 • Unwatched 90 days');
    });

    test('marks same-day or overdue deletions as Leaving today and urgent', () {
      final info = ReclaimerrItemInfo.fromRaw(
        const {
          'ReclaimerrStatus': 'scheduled',
          'ReclaimerrDeleteAt': '2026-12-07T23:00:00Z',
        },
        nowUtc: fixedNow,
      );

      expect(info, isNotNull);
      expect(info!.daysRemaining, 0);
      expect(info.isUrgent, isTrue);
      expect(info.label(l10n), 'Leaving today');
    });

    test('renders unscheduled rule-matched items as Candidate', () {
      final info = ReclaimerrItemInfo.fromRaw(
        const {
          'ReclaimerrStatus': 'candidate',
          'ReclaimerrRuleName': 'Low rating',
          'ReclaimerrScope': 'movie',
        },
        nowUtc: fixedNow,
      );

      expect(info, isNotNull);
      expect(info!.isScheduled, isFalse);
      expect(info.daysRemaining, isNull);
      expect(info.label(l10n), 'Candidate');
      expect(info.subtitleHint(), 'Low rating');
    });
  });

  group('HomeViewModel.mapLeavingSoonResponse', () {
    test('maps valid items and drops entries without Id', () {
      final mapped = HomeViewModel.mapLeavingSoonResponse(
        {
          'items': [
            {
              'Id': 'abc',
              'Name': 'Dune',
              'Type': 'Movie',
              'ReclaimerrStatus': 'scheduled',
              'ReclaimerrDaysRemaining': 3,
            },
            {'Name': 'Missing Id'},
          ],
        },
        serverId: 'https://jf.example',
      );

      expect(mapped, hasLength(1));
      expect(mapped.first.id, 'abc');
      expect(mapped.first.serverId, 'https://jf.example');
      expect(mapped.first.rawData['ReclaimerrDaysRemaining'], 3);
    });
  });
}
