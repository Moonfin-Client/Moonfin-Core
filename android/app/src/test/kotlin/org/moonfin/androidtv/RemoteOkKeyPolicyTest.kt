package org.moonfin.androidtv

import android.view.KeyEvent
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class RemoteOkKeyPolicyTest {
    @Test
    fun `keypad enter is remapped on a TV`() {
        assertTrue(RemoteOkKeyPolicy.shouldRemap(KeyEvent.KEYCODE_NUMPAD_ENTER, isTelevision = true))
    }

    @Test
    fun `keypad enter is left alone off a TV`() {
        assertFalse(RemoteOkKeyPolicy.shouldRemap(KeyEvent.KEYCODE_NUMPAD_ENTER, isTelevision = false))
    }

    @Test
    fun `other keys are left alone on a TV`() {
        assertFalse(RemoteOkKeyPolicy.shouldRemap(KeyEvent.KEYCODE_DPAD_CENTER, isTelevision = true))
        assertFalse(RemoteOkKeyPolicy.shouldRemap(KeyEvent.KEYCODE_ENTER, isTelevision = true))
        assertFalse(RemoteOkKeyPolicy.shouldRemap(KeyEvent.KEYCODE_BUTTON_A, isTelevision = true))
    }
}
