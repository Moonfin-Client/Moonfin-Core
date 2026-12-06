package org.moonfin.androidtv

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
}
