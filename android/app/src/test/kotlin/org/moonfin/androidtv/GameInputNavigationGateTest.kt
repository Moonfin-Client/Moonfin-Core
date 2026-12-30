package org.moonfin.androidtv

import android.view.KeyEvent
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class GameInputNavigationGateTest {
    private val router = GameInputRouter(
        object : GameInputRouter.Callbacks {
            override fun onEmulatorButton(label: String, pressed: Boolean, device: Map<String, String>?) {}
            override fun onEmulatorKeyboard(keyCode: Int) {}
            override fun onNavigate(axis: String, direction: String) {}
        },
    )

    private fun blocked(
        key: Int,
        fromPad: Boolean,
        navigationEnabled: Boolean = false,
        gameActive: Boolean = false,
    ) = router.blocksNavigationFor(
        gameActive = gameActive,
        navigationEnabled = navigationEnabled,
        isGamepadButton = key == 1,
        isDpad = key == 2,
        fromPad = fromPad,
    )

    @Test
    fun `with navigation off a pad's buttons and d-pad are both blocked`() {
        assertTrue("a pad button", blocked(key = 1, fromPad = true))
        assertTrue("a pad's d-pad", blocked(key = 2, fromPad = true))
    }

    @Test
    fun `a remote's d-pad still reaches the UI`() {
        assertFalse(blocked(key = 2, fromPad = false))
    }

    @Test
    fun `navigation on and an active game both let keys through`() {
        assertFalse(blocked(key = 2, fromPad = true, navigationEnabled = true))
        assertFalse(blocked(key = 2, fromPad = true, gameActive = true))
    }

    @Test
    fun `a pad's d-pad centre is gated with the rest of its d-pad`() {
        // Some pads send their confirm as DPAD_CENTER; with navigation off it
        // mustn't select either.
        for (key in listOf(
            KeyEvent.KEYCODE_DPAD_UP,
            KeyEvent.KEYCODE_DPAD_DOWN,
            KeyEvent.KEYCODE_DPAD_LEFT,
            KeyEvent.KEYCODE_DPAD_RIGHT,
            KeyEvent.KEYCODE_DPAD_CENTER,
        )) {
            assertTrue("key $key", router.isPadNavigationKey(key))
        }
        assertFalse(router.isPadNavigationKey(KeyEvent.KEYCODE_BACK))
    }
}
