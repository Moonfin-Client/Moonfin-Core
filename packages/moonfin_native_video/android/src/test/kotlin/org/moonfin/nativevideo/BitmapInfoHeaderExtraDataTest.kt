package org.moonfin.nativevideo

import org.junit.Assert.assertArrayEquals
import org.junit.Assert.assertNull
import org.junit.Test

class BitmapInfoHeaderExtraDataTest {

    private fun codecPrivate(headerSize: Int, totalHeaderBytes: Int, extra: ByteArray): ByteArray {
        val header = ByteArray(totalHeaderBytes)
        header[0] = (headerSize and 0xFF).toByte()
        header[1] = ((headerSize shr 8) and 0xFF).toByte()
        return header + extra
    }

    private val vol = byteArrayOf(0, 0, 1, 0xB0.toByte(), 1, 0, 0, 1, 0x20)

    @Test
    fun `returns the VOL header after the BITMAPINFOHEADER`() {
        assertArrayEquals(vol, bitmapInfoHeaderExtraData(codecPrivate(40, 40, vol)))
    }

    @Test
    fun `uses the size the header declares`() {
        val extended = codecPrivate(44, 44, vol)
        assertArrayEquals(vol, bitmapInfoHeaderExtraData(extended))
    }

    @Test
    fun `a bare header has no extra data`() {
        assertNull(bitmapInfoHeaderExtraData(codecPrivate(40, 40, ByteArray(0))))
    }

    @Test
    fun `missing, short or malformed CodecPrivate gives nothing`() {
        assertNull(bitmapInfoHeaderExtraData(null))
        assertNull(bitmapInfoHeaderExtraData(ByteArray(12)))
        assertNull(bitmapInfoHeaderExtraData(codecPrivate(12, 40, vol)))
        assertNull(bitmapInfoHeaderExtraData(codecPrivate(4000, 40, vol)))
    }
}
