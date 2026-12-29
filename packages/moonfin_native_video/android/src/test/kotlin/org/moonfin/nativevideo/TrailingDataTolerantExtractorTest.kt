package org.moonfin.nativevideo

import android.net.Uri
import androidx.media3.common.Format
import androidx.media3.common.MimeTypes
import androidx.media3.datasource.ByteArrayDataSource
import androidx.media3.datasource.DataSpec
import androidx.media3.extractor.DefaultExtractorInput
import androidx.media3.extractor.DiscardingTrackOutput
import androidx.media3.extractor.Extractor
import androidx.media3.extractor.ExtractorOutput
import androidx.media3.extractor.PositionHolder
import androidx.media3.extractor.SeekMap
import androidx.media3.extractor.TrackOutput
import androidx.media3.extractor.text.DefaultSubtitleParserFactory
import io.github.peerless2012.ass.media.AssHandler
import io.github.peerless2012.ass.media.type.AssRenderType
import java.io.EOFException
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertSame
import org.junit.Assert.assertTrue
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config

@RunWith(RobolectricTestRunner::class)
@Config(sdk = [28], manifest = Config.NONE)
class TrailingDataTolerantExtractorTest {

    // 0.1 s of TrueHD, 120 access units. The extractor sends TrueHD out in
    // groups of 16, so the last 8 units only go out at the end of the input.
    private val clean =
        javaClass.getResourceAsStream("/mkv/truehd-120-frames.mkv")!!.readBytes()

    private fun moonfinExtractor() = MoonfinMatroskaExtractor(
        DefaultSubtitleParserFactory(),
        AssHandler(AssRenderType.OVERLAY_CANVAS),
        AssDialogueQueue(),
    )

    private class Counts(var samples: Int = 0, var sampleBytes: Long = 0, var mimeType: String? = null)

    /** Reads [bytes] to the end like the loader does, and counts what comes out. */
    private fun extract(extractor: Extractor, bytes: ByteArray): Counts {
        val counts = Counts()
        extractor.init(object : ExtractorOutput {
            override fun track(id: Int, type: Int): TrackOutput =
                object : TrackOutput by DiscardingTrackOutput() {
                    override fun format(format: Format) {
                        counts.mimeType = format.sampleMimeType
                    }

                    override fun sampleMetadata(
                        timeUs: Long,
                        flags: Int,
                        size: Int,
                        offset: Int,
                        cryptoData: TrackOutput.CryptoData?,
                    ) {
                        counts.samples++
                        counts.sampleBytes += size
                    }
                }

            override fun endTracks() = Unit

            override fun seekMap(seekMap: SeekMap) = Unit
        })
        val position = PositionHolder()
        do {
            val source = ByteArrayDataSource(bytes)
            source.open(DataSpec(Uri.EMPTY, position.position, -1))
            val input = DefaultExtractorInput(source, position.position, bytes.size.toLong())
            var result: Int
            do {
                result = extractor.read(input, position)
            } while (result == Extractor.RESULT_CONTINUE)
        } while (result == Extractor.RESULT_SEEK)
        return counts
    }

    private fun tolerant() = TrailingDataTolerantExtractor(moonfinExtractor())

    @Test
    fun `the stock reader runs off the end of a file with bytes after its Segment`() {
        val withTrailing = clean + byteArrayOf(0x0d, 0x0a, 0x2e, 0x0d, 0x0a)
        val thrown = runCatching { extract(moonfinExtractor(), withTrailing) }.exceptionOrNull()
        assertTrue("$thrown", thrown is EOFException)
    }

    @Test
    fun `bytes after the Segment end the file like a clean end`() {
        val expected = extract(tolerant(), clean)
        assertEquals(MimeTypes.AUDIO_TRUEHD, expected.mimeType)
        // 7 full groups of 16 plus the last group of 8.
        assertEquals(8, expected.samples)

        for (trailing in listOf(
            byteArrayOf(0x0d, 0x0a, 0x2e, 0x0d, 0x0a),
            byteArrayOf(0x2e, 0x0d, 0x0a, 0x2e, 0x0d, 0x0a),
        )) {
            val actual = extract(tolerant(), clean + trailing)
            assertEquals(expected.samples, actual.samples)
            assertEquals(expected.sampleBytes, actual.sampleBytes)
        }
    }

    @Test
    fun `a file cut short inside its Segment still fails`() {
        val truncated = clean.copyOf(clean.size - 50)
        val thrown = runCatching { extract(tolerant(), truncated) }.exceptionOrNull()
        assertTrue("$thrown", thrown is EOFException)
    }

    @Test
    fun `the Dolby Vision wrapper still reaches the Moonfin extractor`() {
        val inner = moonfinExtractor()
        assertSame(inner, TrailingDataTolerantExtractor(inner).underlyingImplementation)
    }

    @Test
    fun `unknown EBML sizes are recognised at every width`() {
        for (width in 1..8) {
            assertTrue(MoonfinMatroskaExtractor.isUnknownEbmlSize((1L shl (7 * width)) - 1))
        }
        assertFalse(MoonfinMatroskaExtractor.isUnknownEbmlSize(432_382_756L))
    }
}
