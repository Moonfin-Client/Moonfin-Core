package org.moonfin.nativevideo

import androidx.media3.common.ParserException
import androidx.media3.extractor.DefaultExtractorsFactory
import androidx.media3.extractor.Extractor
import androidx.media3.extractor.text.DefaultSubtitleParserFactory
import io.github.peerless2012.ass.media.AssHandler
import io.github.peerless2012.ass.media.type.AssRenderType
import java.io.EOFException
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNotNull
import org.junit.Assert.assertThrows
import org.junit.Assert.assertTrue
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config

@RunWith(RobolectricTestRunner::class)
@Config(sdk = [28], manifest = Config.NONE)
class TrailingDataTolerantExtractorTest {

    private val clean =
        javaClass.getResourceAsStream("/mkv/divx-fourcc-global-header.mkv")!!.readBytes()

    private val trailing = byteArrayOf(0x0d, 0x0a, 0x2e, 0x0d, 0x0a)

    /** The MKV extractor with everything the player wraps around it. */
    private fun mkvExtractor(output: MkvOutput): Extractor =
        DoviCompatExtractorsFactory(
            DefaultExtractorsFactory().withMoonfinMkvSupport(
                DefaultSubtitleParserFactory(),
                AssHandler(AssRenderType.OVERLAY_CANVAS),
                AssDialogueQueue(),
            ),
            mode = { DoviCompatMode.CONVERT },
            stripDolbyVision = { false },
            converter = DoviRpu,
            videoDecoderReady = { false },
            onReport = {},
        ).createExtractors()
            .single { it.underlyingImplementation is MoonfinMatroskaExtractor }
            .also { it.init(output) }

    private fun samplesOf(bytes: ByteArray) =
        MkvOutput().also { mkvExtractor(it).readToEnd(bytes) }.samples

    @Test
    fun `bytes after the Segment end the file like a clean end`() {
        val expected = samplesOf(clean)
        assertTrue(expected.isNotEmpty())
        // Only the second one starts like an element.
        for (extra in listOf(trailing, trailing.copyOfRange(2, 5), ByteArray(5))) {
            assertEquals(expected, samplesOf(clean + extra))
        }
    }

    @Test
    fun `a seek still ends at the bytes after the Segment`() {
        val bytes = clean + trailing
        val output = MkvOutput()
        val extractor = mkvExtractor(output)
        extractor.readToEnd(bytes)
        output.samples.clear()

        val start = output.seekMap.getSeekPoints(0).first.position
        extractor.seek(start, 0)
        extractor.readToEnd(bytes, start)
        assertEquals(samplesOf(clean), output.samples)
    }

    @Test
    fun `a file cut short inside its Segment still fails`() {
        assertThrows(EOFException::class.java) { samplesOf(clean.copyOf(clean.size - 5)) }
    }

    @Test
    fun `a zero byte inside the Segment still fails`() {
        val bytes = clean + ByteArray(5)
        // Byte 51 is the last one of the Segment's size, so this adds the first zero to it.
        bytes[51]++
        assertThrows(IllegalStateException::class.java) { samplesOf(bytes) }
    }

    @Test
    fun `a second MKV joined onto the first still fails`() {
        assertThrows(ParserException::class.java) { samplesOf(clean + clean) }
    }

    @Test
    fun `a Segment of unknown size never counts as over`() {
        // The Segment's size is in bytes 44 to 51. 0x80 is a size of 0, and the
        // others have every bit set in 1 to 8 bytes.
        val unknownSizes = listOf(byteArrayOf(0x80.toByte())) + (1..8).map { width ->
            ByteArray(width) { 0xFF.toByte() }.also { it[0] = (0xFF shr (width - 1)).toByte() }
        }
        for (size in unknownSizes) {
            val bytes = clean.copyOf(44) + size + clean.copyOfRange(52, clean.size) + trailing
            assertThrows(EOFException::class.java) { samplesOf(bytes) }
        }
    }

    @Test
    fun `Dolby Vision block additions still reach the converter`() {
        val inner = mkvExtractor(MkvOutput()).underlyingImplementation as MoonfinMatroskaExtractor
        assertNotNull(inner.doviBlockAdditionalListener)
    }
}
