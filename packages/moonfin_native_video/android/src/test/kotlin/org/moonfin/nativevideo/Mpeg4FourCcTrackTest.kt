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
import org.junit.Assert.assertArrayEquals
import org.junit.Assert.assertEquals
import org.junit.Assert.assertSame
import org.junit.Assert.assertTrue
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config

@RunWith(RobolectricTestRunner::class)
@Config(sdk = [28], manifest = Config.NONE)
class Mpeg4FourCcTrackTest {

    private val vol = byteArrayOf(0, 0, 1, 0xB0.toByte(), 1, 0, 0, 1, 0xB5.toByte(), 0, 0, 1, 0x20)

    private val unknownVideo = Format.Builder().setSampleMimeType(MimeTypes.VIDEO_UNKNOWN).build()

    /** A 40-byte BITMAPINFOHEADER with [fourCc], then [extra]. */
    private fun codecPrivate(fourCc: String, extra: ByteArray = ByteArray(0)): ByteArray {
        val header = ByteArray(40)
        fourCc.toByteArray(Charsets.US_ASCII).copyInto(header, 16)
        return header + extra
    }

    @Test
    fun `MPEG-4 Part 2 FourCCs are tagged as MPEG-4`() {
        for (fourCc in MPEG4_PART2_FOURCCS.flatMap { listOf(it, it.lowercase()) }) {
            val format = mpeg4FourCcFormat(unknownVideo, codecPrivate(fourCc))
            assertEquals(fourCc, MimeTypes.VIDEO_MP4V, format.sampleMimeType)
        }
    }

    @Test
    fun `other FourCCs are left alone`() {
        for (fourCc in listOf("WVC1", "MP43", "3VID", "DIV1")) {
            assertSame(fourCc, unknownVideo, mpeg4FourCcFormat(unknownVideo, codecPrivate(fourCc, vol)))
        }
    }

    @Test
    fun `the VOL header is passed on from the first start code`() {
        for (extra in listOf(vol, byteArrayOf(9, 9, 9, 9) + vol)) {
            val format = mpeg4FourCcFormat(unknownVideo, codecPrivate("DIVX", extra))
            assertArrayEquals(vol, format.initializationData.single())
        }
    }

    @Test
    fun `codec data without a VOL header is not passed on`() {
        val vosOnly = byteArrayOf(0, 0, 1, 0xB0.toByte(), 0xF5.toByte(), 0, 0, 1, 0xB2.toByte(), 0x58)
        for (private in listOf(
            codecPrivate("XVID", vosOnly),
            codecPrivate("XVID", ByteArray(4)),
            codecPrivate("XVID").copyOf(24),
        )) {
            assertTrue(mpeg4FourCcFormat(unknownVideo, private).initializationData.isEmpty())
        }
    }

    @Test
    fun `the extractor outputs a DIVX MKV as MPEG-4 with its VOL header`() {
        val bytes = javaClass.getResourceAsStream("/mkv/divx-fourcc-global-header.mkv")!!.readBytes()
        val formats = mutableListOf<Format>()
        val extractor = MoonfinMatroskaExtractor(
            DefaultSubtitleParserFactory(),
            AssHandler(AssRenderType.OVERLAY_CANVAS),
            AssDialogueQueue(),
        )
        extractor.init(object : ExtractorOutput {
            override fun track(id: Int, type: Int): TrackOutput =
                object : TrackOutput by DiscardingTrackOutput() {
                    override fun format(format: Format) {
                        formats += format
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

        val video = formats.single { MimeTypes.isVideo(it.sampleMimeType) }
        assertEquals(MimeTypes.VIDEO_MP4V, video.sampleMimeType)
        assertArrayEquals(byteArrayOf(0, 0, 1), video.initializationData.single().copyOf(3))
    }
}
