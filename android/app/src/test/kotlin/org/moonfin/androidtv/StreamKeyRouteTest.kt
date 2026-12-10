package org.moonfin.androidtv

import org.junit.Assert.assertEquals
import org.junit.Test

class StreamKeyRouteTest {
    @Test
    fun `a hardware keyboard goes to Flutter`() {
        assertEquals(StreamKeyRoute.KEYBOARD, StreamKeyRoute.of(NativeInputDeviceClass.KEYBOARD))
    }

    @Test
    fun `the remote and pads keep the app's own path`() {
        assertEquals(StreamKeyRoute.APP, StreamKeyRoute.of(NativeInputDeviceClass.REMOTE))
        assertEquals(StreamKeyRoute.APP, StreamKeyRoute.of(NativeInputDeviceClass.GAMEPAD))
        assertEquals(StreamKeyRoute.APP, StreamKeyRoute.of(null))
    }
}
