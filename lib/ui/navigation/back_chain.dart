/// How a Back press reached the app.
class BackPress {
  /// Back from the platform, through `WidgetsBindingObserver.didPopRoute`.
  const BackPress.popRoute()
      : isKey = false,
        isBackspace = false,
        fromRemote = false,
        androidGoBack = false;

  /// A Back key down seen by the hardware keyboard handler.
  const BackPress.key({
    this.isBackspace = false,
    this.fromRemote = false,
    this.androidGoBack = false,
  }) : isKey = true;

  final bool isKey;
  final bool isBackspace;

  /// Sent by a server-driven remote, which can navigate but not quit the app.
  final bool fromRemote;

  /// Android's Back key, which the system follows with its own popRoute.
  final bool androidGoBack;
}

/// What the app is showing, as far as Back cares.
class BackState {
  const BackState({
    this.isTV = false,
    this.screensaverVisible = false,
    this.timesUp = false,
    this.suppressorPending = false,
    this.editingText = false,
    this.keyboardOpen = false,
    this.phoneKeyboardInset = false,
    this.sheetOpen = false,
    this.hasInterceptors = false,
    this.playerRoute = false,
    this.routeReadsBackKey = false,
    this.hasNavigator = true,
    this.pagelessOnTop = false,
    this.popupOpen = false,
    this.focusInsidePopup = false,
    this.canPop = false,
    this.stackless = false,
    this.exitDialogShowing = false,
  });

  final bool isTV;
  final bool screensaverVisible;
  final bool timesUp;
  final bool suppressorPending;
  final bool editingText;
  final bool keyboardOpen;
  final bool phoneKeyboardInset;
  final bool sheetOpen;
  final bool hasInterceptors;
  final bool playerRoute;
  final bool routeReadsBackKey;
  final bool hasNavigator;
  final bool pagelessOnTop;
  final bool popupOpen;
  final bool focusInsidePopup;
  final bool canPop;
  final bool stackless;
  final bool exitDialogShowing;
}

enum BackStep {
  dismissScreensaver,
  swallow,
  consumeSuppressedPop,

  /// Return false so the Navigator pops or the focused widget reads the key.
  passThrough,
  closeKeyboard,
  unfocusPhoneKeyboard,
  closeSheet,

  /// Run the inline interceptors; if they all decline, take the next step
  /// with [BackState.hasInterceptors] treated as false.
  runInterceptors,
  popPageless,
  popPopup,
  schedulePop,
  leaveStacklessPage,
  leaveApp,
}

/// The first thing Back does from [state], in priority order.
BackStep nextBackStep(
  BackState state,
  BackPress press, {
  bool skipInterceptors = false,
}) {
  if (state.isTV && state.screensaverVisible) {
    return BackStep.dismissScreensaver;
  }
  if (state.timesUp) return BackStep.swallow;
  if (!press.isKey && state.suppressorPending) {
    return BackStep.consumeSuppressedPop;
  }
  if (press.isBackspace && state.editingText) return BackStep.passThrough;
  if (state.keyboardOpen) return BackStep.closeKeyboard;
  if (press.fromRemote && state.editingText && state.phoneKeyboardInset) {
    return BackStep.unfocusPhoneKeyboard;
  }
  if (state.sheetOpen) return BackStep.closeSheet;
  if (state.hasInterceptors && !skipInterceptors) {
    return BackStep.runInterceptors;
  }
  return press.isKey ? _keyStep(state, press) : _popRouteStep(state);
}

BackStep _popRouteStep(BackState state) {
  if (state.playerRoute) return BackStep.passThrough;
  if (!state.hasNavigator) return BackStep.passThrough;
  if (state.pagelessOnTop) return BackStep.popPageless;
  if (state.canPop) return BackStep.passThrough;
  if (state.stackless) return BackStep.leaveStacklessPage;
  if (state.exitDialogShowing) return BackStep.swallow;
  return BackStep.leaveApp;
}

BackStep _keyStep(BackState state, BackPress press) {
  if (state.popupOpen) {
    // A popup holding focus closes itself through the focus tree.
    return state.focusInsidePopup ? BackStep.passThrough : BackStep.popPopup;
  }
  if (state.routeReadsBackKey) return BackStep.passThrough;
  if (state.canPop) {
    return press.androidGoBack ? BackStep.swallow : BackStep.schedulePop;
  }
  if (state.exitDialogShowing) return BackStep.swallow;
  if (press.fromRemote) return BackStep.swallow;
  if (press.androidGoBack) return BackStep.swallow;
  if (state.stackless) return BackStep.leaveStacklessPage;
  return BackStep.leaveApp;
}
