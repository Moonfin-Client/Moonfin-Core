import 'package:moonfin/preference/home_rows.dart';
import 'package:moonfin/util/platform_detection.dart';

import 'home_rows_upgrade_cases.dart';

// Defaults are read once per test file, so the desktop layout gets a file of
// its own. Its default is Modern.
void main() {
  PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
  runUpgradeCases('desktop', defaultType: HomeRowKind.modern, defaultDetails: true);
}
