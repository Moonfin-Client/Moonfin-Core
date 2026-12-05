import 'package:moonfin/preference/home_rows.dart';
import 'package:moonfin/util/platform_detection.dart';

import 'home_rows_upgrade_cases.dart';

// Defaults are read once per test file, so the phone layout gets a file of
// its own. Its default is Classic, and it never shows the top band.
void main() {
  PlatformDetection.setInterfaceLayout(InterfaceLayout.phone);
  runUpgradeCases('phone', defaultType: HomeRowKind.classic, defaultDetails: false);
}
