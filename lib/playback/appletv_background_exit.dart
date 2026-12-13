import 'package:flutter/widgets.dart';

/// Closes an Apple TV video player as soon as the app enters the background
/// (sleep, power off, Home, or app switch) so playback stops and the server
/// session closes before tvOS suspends the process.
///
/// Ignores `inactive` (Control Center, Siri, AirPlay sheets) and `hidden`,
/// acting only on `paused` (UIKit `didEnterBackground`), and fires at most
/// once per background trip.
class AppleTvBackgroundExit {
  AppleTvBackgroundExit({required this.mayClose, required this.close});

  /// Nothing still needs the player (not PiP, SyncPlay, Watch Party, Cast, or
  /// already exiting).
  final bool Function() mayClose;
  final VoidCallback close;

  bool _closedForCurrentBackground = false;

  void onLifecycleChanged(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.paused:
        if (_closedForCurrentBackground || !mayClose()) return;
        _closedForCurrentBackground = true;
        close();
      case AppLifecycleState.resumed:
        _closedForCurrentBackground = false;
      case AppLifecycleState.inactive:
      case AppLifecycleState.hidden:
      case AppLifecycleState.detached:
        break;
    }
  }
}
