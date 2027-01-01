package org.moonfin.nativevideo

import androidx.media3.common.Format
import androidx.media3.common.MimeTypes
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
        val output = MkvOutput()
        val extractor = MoonfinMatroskaExtractor(
            DefaultSubtitleParserFactory(),
            AssHandler(AssRenderType.OVERLAY_CANVAS),
            AssDialogueQueue(),
        )
        extractor.init(output)
        extractor.readToEnd(bytes)

        val video = output.formats.single { MimeTypes.isVideo(it.sampleMimeType) }
        assertEquals(MimeTypes.VIDEO_MP4V, video.sampleMimeType)
        assertArrayEquals(byteArrayOf(0, 0, 1), video.initializationData.single().copyOf(3))
    }
}
