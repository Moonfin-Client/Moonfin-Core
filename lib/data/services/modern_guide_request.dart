import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';

import '../../preference/user_preferences.dart';

/// Ticks when a Guide button or link is used, for a Modern Live TV screen that
/// is already open and would otherwise stay on its current tab.
final modernGuideRequests = ValueNotifier<int>(0);

/// Call before opening the guide from anything labelled Guide. Classic ignores
/// it.
void requestModernGuideTab() {
  if (!GetIt.instance.isRegistered<UserPreferences>()) return;
  unawaited(
    GetIt.instance<UserPreferences>().set(
      UserPreferences.liveTvModernLastTab,
      'guide',
    ),
  );
  modernGuideRequests.value++;
}
