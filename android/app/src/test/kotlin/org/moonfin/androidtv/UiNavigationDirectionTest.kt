package org.moonfin.androidtv

import org.junit.Assert.assertEquals
import org.junit.Test

class UiNavigationDirectionTest {

    @Test
    fun `a pressed hat is a direction`() {
        assertEquals(-1, UiNavigationDirection.of(hat = -1f, stick = 0f))
        assertEquals(1, UiNavigationDirection.of(hat = 1f, stick = 0f))
    }

    @Test
    fun `a stick past the threshold is a direction when the hat is centred`() {
        assertEquals(-1, UiNavigationDirection.of(hat = 0f, stick = -0.8f))
        assertEquals(1, UiNavigationDirection.of(hat = 0f, stick = 0.8f))
    }

    @Test
    fun `a stick short of the threshold is no direction`() {
        assertEquals(0, UiNavigationDirection.of(hat = 0f, stick = 0.3f))
        assertEquals(0, UiNavigationDirection.of(hat = 0f, stick = -0.3f))
    }

    @Test
    fun `the hat beats the stick when they disagree`() {
        assertEquals(1, UiNavigationDirection.of(hat = 1f, stick = -0.9f))
    }

    @Test
    fun `a centred hat and stick are no direction`() {
        assertEquals(0, UiNavigationDirection.of(hat = 0f, stick = 0f))
    }
}
