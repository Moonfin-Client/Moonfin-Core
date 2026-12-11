package org.moonfin.androidtv

import android.view.KeyEvent

/**
 * Some Fire TV remotes (the Fire TV Stick 4K Max's, for one) send OK as the
 * keypad Enter key, which Flutter reports as numpadEnter. Many screens only
 * take select or enter as OK, so the button works on some widgets and not on
 * others. On a TV the press is passed on as d-pad center instead, to the game
 * paths and Flutter alike. The scan code is cleared too, so Flutter takes the
 * physical key from the new keycode.
 */
internal object RemoteOkKeyPolicy {
    fun shouldRemap(keyCode: Int, isTelevision: Boolean): Boolean =
        isTelevision && keyCode == KeyEvent.KEYCODE_NUMPAD_ENTER

    fun remap(event: KeyEvent, isTelevision: Boolean): KeyEvent {
        if (!shouldRemap(event.keyCode, isTelevision)) return event
        return KeyEvent(
            event.downTime,
            event.eventTime,
            event.action,
            KeyEvent.KEYCODE_DPAD_CENTER,
            event.repeatCount,
            event.metaState,
            event.deviceId,
            0,
            event.flags,
            event.source,
        )
    }
}
