package org.moonfin.nativevideo

import androidx.media3.common.Format
import androidx.media3.common.MimeTypes
import androidx.media3.exoplayer.audio.AudioSink
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class BitstreamDelayAudioSinkTest {

    private fun shifted(positionUs: Long, delayUs: Long, bitstream: Boolean = true) =
        BitstreamDelayAudioSink.shiftedPositionUs(positionUs, delayUs, bitstream)

    @Test
    fun `a negative delay holds the clock back so video waits for the audio`() {
        assertEquals(9_900_000L, shifted(10_000_000L, -100_000L))
    }

    @Test
    fun `a positive delay runs the clock ahead so audio lags the video`() {
        assertEquals(10_040_000L, shifted(10_000_000L, 40_000L))
    }

    @Test
    fun `decoded pcm is left alone because the delay processor already shifts it`() {
        assertEquals(10_000_000L, shifted(10_000_000L, -100_000L, bitstream = false))
    }

    @Test
    fun `no delay leaves the position untouched`() {
        assertEquals(10_000_000L, shifted(10_000_000L, 0L))
    }

    @Test
    fun `the unset sentinel passes through untouched`() {
        assertEquals(
            AudioSink.CURRENT_POSITION_NOT_SET,
            shifted(AudioSink.CURRENT_POSITION_NOT_SET, -100_000L),
        )
    }

    @Test
    fun `encoded formats count as bitstream and pcm does not`() {
        fun format(mime: String) = Format.Builder().setSampleMimeType(mime).build()
        assertTrue(BitstreamDelayAudioSink.isBitstreamFormat(format(MimeTypes.AUDIO_AC3)))
        assertTrue(BitstreamDelayAudioSink.isBitstreamFormat(format(MimeTypes.AUDIO_E_AC3)))
        assertTrue(BitstreamDelayAudioSink.isBitstreamFormat(format(MimeTypes.AUDIO_DTS)))
        assertFalse(BitstreamDelayAudioSink.isBitstreamFormat(format(MimeTypes.AUDIO_RAW)))
        assertFalse(BitstreamDelayAudioSink.isBitstreamFormat(Format.Builder().build()))
    }
}
