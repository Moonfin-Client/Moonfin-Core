import 'package:moonfin/preference/home_rows.dart';
import 'package:moonfin/util/platform_detection.dart';

import 'home_rows_upgrade_cases.dart';

// Defaults are read once per test file, so TV gets a file of its own. Its
// default is Carousel.
// Needs its own test process: TV mode is set for the whole file and the
// defaults it reads are kept in statics, so a bundle would hand both on.
void main() {
  PlatformDetection.setTvMode(true);
  runUpgradeCases('TV', defaultType: HomeRowKind.carousel, defaultDetails: true);
}
