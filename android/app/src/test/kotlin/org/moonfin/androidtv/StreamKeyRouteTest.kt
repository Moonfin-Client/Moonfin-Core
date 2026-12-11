package org.moonfin.androidtv

import org.junit.Assert.assertEquals
import org.junit.Test

class StreamKeyRouteTest {
    @Test
    fun `a pad feeds the gamepad stream`() {
        assertEquals(StreamKeyRoute.PAD, StreamKeyRoute.of(NativeInputDeviceClass.GAMEPAD))
    }

    @Test
    fun `a hardware keyboard goes to Flutter`() {
        assertEquals(StreamKeyRoute.KEYBOARD, StreamKeyRoute.of(NativeInputDeviceClass.KEYBOARD))
    }

    @Test
    fun `the remote keeps the label path the menu needs`() {
        assertEquals(StreamKeyRoute.APP, StreamKeyRoute.of(NativeInputDeviceClass.REMOTE))
        assertEquals(StreamKeyRoute.APP, StreamKeyRoute.of(null))
    }
}
