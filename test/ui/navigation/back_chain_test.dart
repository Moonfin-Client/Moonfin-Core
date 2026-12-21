import 'package:flutter_test/flutter_test.dart';
import 'package:moonfin/ui/navigation/back_chain.dart';

const popRoute = BackPress.popRoute();
const key = BackPress.key();
const androidGoBack = BackPress.key(androidGoBack: true);
const remote = BackPress.key(fromRemote: true);

void main() {
  group('both sources', () {
    test('a top-level screen with nothing open leaves the app', () {
      expect(nextBackStep(const BackState(), popRoute), BackStep.leaveApp);
      expect(nextBackStep(const BackState(), key), BackStep.leaveApp);
    });

    test('in-place closers come before the route, in order', () {
      const all = BackState(
        isTV: true,
        screensaverVisible: true,
        timesUp: true,
        keyboardOpen: true,
        sheetOpen: true,
        hasInterceptors: true,
        canPop: true,
      );
      for (final press in [popRoute, key]) {
        expect(nextBackStep(all, press), BackStep.dismissScreensaver);
        expect(
          nextBackStep(
            const BackState(timesUp: true, keyboardOpen: true),
            press,
          ),
          BackStep.swallow,
        );
        expect(
          nextBackStep(
            const BackState(keyboardOpen: true, sheetOpen: true),
            press,
          ),
          BackStep.closeKeyboard,
        );
        expect(
          nextBackStep(
            const BackState(sheetOpen: true, hasInterceptors: true),
            press,
          ),
          BackStep.closeSheet,
        );
        expect(
          nextBackStep(const BackState(hasInterceptors: true), press),
          BackStep.runInterceptors,
        );
      }
    });

    test('the screensaver only takes Back on TV', () {
      expect(
        nextBackStep(const BackState(screensaverVisible: true), popRoute),
        BackStep.leaveApp,
      );
    });

    test('declined interceptors fall through to what comes next', () {
      const state = BackState(hasInterceptors: true, canPop: true);
      expect(
        nextBackStep(state, popRoute, skipInterceptors: true),
        BackStep.passThrough,
      );
      expect(
        nextBackStep(state, key, skipInterceptors: true),
        BackStep.schedulePop,
      );
      expect(
        nextBackStep(const BackState(hasInterceptors: true), popRoute,
            skipInterceptors: true),
        BackStep.leaveApp,
      );
    });

    test('a stackless page goes home', () {
      expect(
        nextBackStep(const BackState(stackless: true), popRoute),
        BackStep.leaveStacklessPage,
      );
      expect(
        nextBackStep(const BackState(stackless: true), key),
        BackStep.leaveStacklessPage,
      );
    });
  });

  group('popRoute', () {
    test('a pending dialog mark swallows the follow-up pop', () {
      expect(
        nextBackStep(const BackState(suppressorPending: true), popRoute),
        BackStep.consumeSuppressedPop,
      );
      expect(
        nextBackStep(const BackState(suppressorPending: true), key),
        BackStep.leaveApp,
      );
    });

    test('player routes, a missing navigator and a poppable router pass '
        'through', () {
      expect(
        nextBackStep(
          const BackState(playerRoute: true, pagelessOnTop: true),
          popRoute,
        ),
        BackStep.passThrough,
      );
      expect(
        nextBackStep(const BackState(hasNavigator: false), popRoute),
        BackStep.passThrough,
      );
      expect(
        nextBackStep(const BackState(canPop: true), popRoute),
        BackStep.passThrough,
      );
    });

    test('a pageless route on top pops before the router', () {
      expect(
        nextBackStep(
          const BackState(pagelessOnTop: true, canPop: true),
          popRoute,
        ),
        BackStep.popPageless,
      );
    });

    test('a stackless page goes home even with the exit dialog up', () {
      expect(
        nextBackStep(
          const BackState(stackless: true, exitDialogShowing: true),
          popRoute,
        ),
        BackStep.leaveStacklessPage,
      );
      expect(
        nextBackStep(const BackState(exitDialogShowing: true), popRoute),
        BackStep.swallow,
      );
    });
  });

  group('key', () {
    test('backspace while editing goes to the field', () {
      expect(
        nextBackStep(
          const BackState(editingText: true, keyboardOpen: true),
          const BackPress.key(isBackspace: true),
        ),
        BackStep.passThrough,
      );
    });

    test('a remote press closes a phone keyboard before the sheet', () {
      expect(
        nextBackStep(
          const BackState(
            editingText: true,
            phoneKeyboardInset: true,
            sheetOpen: true,
          ),
          remote,
        ),
        BackStep.unfocusPhoneKeyboard,
      );
    });

    test('a popup comes before a route that reads the key', () {
      expect(
        nextBackStep(
          const BackState(popupOpen: true, routeReadsBackKey: true),
          key,
        ),
        BackStep.popPopup,
      );
      expect(
        nextBackStep(
          const BackState(
            popupOpen: true,
            focusInsidePopup: true,
            routeReadsBackKey: true,
          ),
          key,
        ),
        BackStep.passThrough,
      );
      expect(
        nextBackStep(const BackState(routeReadsBackKey: true), key),
        BackStep.passThrough,
      );
    });

    test('a poppable router pops on the next frame, except on Android Back',
        () {
      expect(
        nextBackStep(const BackState(canPop: true), key),
        BackStep.schedulePop,
      );
      expect(
        nextBackStep(const BackState(canPop: true), androidGoBack),
        BackStep.swallow,
      );
    });

    test('at the top, the exit dialog, a remote and Android Back never '
        'offer to leave', () {
      expect(
        nextBackStep(const BackState(exitDialogShowing: true), key),
        BackStep.swallow,
      );
      expect(nextBackStep(const BackState(), remote), BackStep.swallow);
      expect(
        nextBackStep(const BackState(stackless: true), remote),
        BackStep.swallow,
      );
      expect(nextBackStep(const BackState(), androidGoBack), BackStep.swallow);
    });
  });

  group('order details', () {
    test('popRoute: time\'s up, then the dialog mark, then the keyboard', () {
      expect(
        nextBackStep(
          const BackState(timesUp: true, suppressorPending: true),
          popRoute,
        ),
        BackStep.swallow,
      );
      expect(
        nextBackStep(
          const BackState(
            suppressorPending: true,
            keyboardOpen: true,
            sheetOpen: true,
          ),
          popRoute,
        ),
        BackStep.consumeSuppressedPop,
      );
    });

    test('key: time\'s up wins over backspace while editing', () {
      expect(
        nextBackStep(
          const BackState(timesUp: true, editingText: true),
          const BackPress.key(isBackspace: true),
        ),
        BackStep.swallow,
      );
    });

    test('key: backspace outside a field is a normal Back', () {
      expect(
        nextBackStep(const BackState(canPop: true),
            const BackPress.key(isBackspace: true)),
        BackStep.schedulePop,
      );
    });

    test('key: the exit dialog and Android Back win over a stackless page',
        () {
      expect(
        nextBackStep(
          const BackState(stackless: true, exitDialogShowing: true),
          key,
        ),
        BackStep.swallow,
      );
      expect(
        nextBackStep(const BackState(stackless: true), androidGoBack),
        BackStep.swallow,
      );
    });

    test('key: Android Back closes a popup that lost focus', () {
      expect(
        nextBackStep(const BackState(popupOpen: true), androidGoBack),
        BackStep.popPopup,
      );
    });

    test('key: a remote can still pop', () {
      expect(
        nextBackStep(const BackState(canPop: true), remote),
        BackStep.schedulePop,
      );
    });

    test('each source ignores the other source\'s route checks', () {
      for (final state in const [
        BackState(playerRoute: true),
        BackState(hasNavigator: false),
        BackState(pagelessOnTop: true),
      ]) {
        expect(nextBackStep(state, key), BackStep.leaveApp);
      }
      for (final state in const [
        BackState(popupOpen: true),
        BackState(routeReadsBackKey: true),
      ]) {
        expect(nextBackStep(state, popRoute), BackStep.leaveApp);
      }
    });

    test('declined interceptors fall through per source', () {
      const state = BackState(hasInterceptors: true);
      expect(
        nextBackStep(state, key, skipInterceptors: true),
        BackStep.leaveApp,
      );
      expect(
        nextBackStep(state, androidGoBack, skipInterceptors: true),
        BackStep.swallow,
      );
    });
  });
}
