package org.moonfin.androidtv

/**
 * Where a key goes first while a RomM stream holds the screen. Kept free of
 * Android types so the rule is unit tested without an emulator.
 *
 * - A pad's keys feed the `gamepads` plugin's normalized stream.
 * - A hardware keyboard's keys go straight to Flutter, whose HardwareKeyboard
 *   handler sends them to the game (and drives the quit menu while it is
 *   open). Left to the app's router they would turn into remote labels, which
 *   only the menu reads, so arrows and Enter never reached the game.
 * - Anything else, the TV remote included, keeps the router's label path: the
 *   menu is index-driven and needs those labels.
 */
internal enum class StreamKeyRoute {
    PAD,
    KEYBOARD,
    APP;

    companion object {
        /** The route for a device during a session. Outside one, every key is [APP]. */
        fun of(deviceClass: NativeInputDeviceClass?): StreamKeyRoute = when (deviceClass) {
            NativeInputDeviceClass.GAMEPAD -> PAD
            NativeInputDeviceClass.KEYBOARD -> KEYBOARD
            else -> APP
        }
    }
}
