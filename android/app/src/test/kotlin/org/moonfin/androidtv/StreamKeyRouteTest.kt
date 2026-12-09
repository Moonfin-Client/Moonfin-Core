package org.moonfin.androidtv

import org.junit.Assert.assertEquals
import org.junit.Test

class StreamKeyRouteTest {
    @Test
    fun `outside a stream every key takes the app's own path`() {
        for (deviceClass in NativeInputDeviceClass.entries + listOf(null)) {
            assertEquals(StreamKeyRoute.APP, StreamKeyRoute.of(false, deviceClass))
        }
    }

    @Test
    fun `during a stream a pad feeds the gamepad stream`() {
        assertEquals(StreamKeyRoute.PAD, StreamKeyRoute.of(true, NativeInputDeviceClass.GAMEPAD))
    }

    @Test
    fun `during a stream a hardware keyboard goes to Flutter`() {
        assertEquals(StreamKeyRoute.KEYBOARD, StreamKeyRoute.of(true, NativeInputDeviceClass.KEYBOARD))
    }

    @Test
    fun `during a stream the remote keeps the label path the menu needs`() {
        assertEquals(StreamKeyRoute.APP, StreamKeyRoute.of(true, NativeInputDeviceClass.REMOTE))
        assertEquals(StreamKeyRoute.APP, StreamKeyRoute.of(true, null))
    }
}
