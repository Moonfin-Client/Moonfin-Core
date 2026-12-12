package org.moonfin.androidtv

/**
 * Where a key goes first while a RomM stream holds the screen. Kept free of
 * Android types so the rule is unit tested without an emulator.
 *
 * - A hardware keyboard's keys go straight to Flutter, whose HardwareKeyboard
 *   handler sends them to the game. Left to the app's router they would turn
 *   into remote labels, so arrows and Enter never reached the game.
 * - Anything else, the TV remote included, keeps the router's label path,
 *   which the screen reads the remote's Back and OK from.
 */
internal enum class StreamKeyRoute {
    KEYBOARD,
    APP;

    companion object {
        /** The route for a device during a session. Outside one, every key is [APP]. */
        fun of(deviceClass: NativeInputDeviceClass?): StreamKeyRoute = when (deviceClass) {
            NativeInputDeviceClass.KEYBOARD -> KEYBOARD
            else -> APP
        }
    }
}
