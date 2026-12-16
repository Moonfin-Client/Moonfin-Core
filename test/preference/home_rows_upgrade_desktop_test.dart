import 'package:moonfin/preference/home_rows.dart';
import 'package:moonfin/util/platform_detection.dart';

import 'home_rows_upgrade_cases.dart';

// Defaults are read once per test file, so the desktop layout gets a file of
// its own. Its default is Modern.
// Needs its own test process: the layout is set for the whole file and the
// defaults it reads are kept in statics, so a bundle would hand both on.
void main() {
  PlatformDetection.setInterfaceLayout(InterfaceLayout.desktop);
  runUpgradeCases('desktop', defaultType: HomeRowKind.modern, defaultDetails: true);
}
