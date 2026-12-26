import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/data/services/app_update_service.dart';
import 'package:moonfin/util/app_distribution.dart';

void main() {
  group('DuoFin update asset selection', () {
    test('never picks a Moonfin-named asset', () {
      final picked = AppUpdateService.selectAssetName(
        const [
          'Moonfin_Android_v3.2.0.apk',
          'Moonfin_Windows_v3.2.0.exe',
        ],
        channel: DistributionChannel.apk,
      );
      expect(picked, isNull);

      final win = AppUpdateService.selectAssetName(
        const [
          'Moonfin_Windows_v3.2.0.exe',
          'DuoFin_Windows_v1.0.0.exe',
        ],
        channel: DistributionChannel.windows,
      );
      expect(win, 'DuoFin_Windows_v1.0.0.exe');
    });

    test('prefers the DuoFin Android APK and skips beta builds', () {
      final picked = AppUpdateService.selectAssetName(
        const [
          'DuoFin_Beta_v1.1.0.apk',
          'DuoFin_Android_v1.0.0.apk',
          'checksums.txt',
        ],
        channel: DistributionChannel.apk,
      );
      expect(picked, 'DuoFin_Android_v1.0.0.apk');
    });

    test('selects the matching Windows architecture installer', () {
      const assets = [
        'DuoFin_Windows_v1.0.0.exe',
        'DuoFin_WindowsARM64_v1.0.0.exe',
        'DuoFin_Android_v1.0.0.apk',
      ];
      expect(
        AppUpdateService.selectAssetName(
          assets,
          channel: DistributionChannel.windows,
          isArm64: false,
        ),
        'DuoFin_Windows_v1.0.0.exe',
      );
      expect(
        AppUpdateService.selectAssetName(
          assets,
          channel: DistributionChannel.windows,
          isArm64: true,
        ),
        'DuoFin_WindowsARM64_v1.0.0.exe',
      );
    });
  });
}
