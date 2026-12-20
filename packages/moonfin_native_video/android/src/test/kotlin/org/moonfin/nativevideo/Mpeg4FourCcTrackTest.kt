package org.moonfin.nativevideo

import androidx.media3.common.C
import androidx.media3.common.DataReader
import androidx.media3.common.Format
import androidx.media3.common.MimeTypes
import androidx.media3.common.util.ParsableByteArray
import androidx.media3.extractor.DefaultExtractorInput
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
import org.junit.Assert.assertNull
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

    /** A 40-byte BITMAPINFOHEADER with [fourCc] and [biSize], then [extra]. */
    private fun codecPrivate(fourCc: String, extra: ByteArray = ByteArray(0), biSize: Int = 40): ByteArray {
        val header = ByteArray(40)
        for (i in 0 until 4) header[i] = (biSize shr (8 * i)).toByte()
        fourCc.toByteArray(Charsets.US_ASCII).copyInto(header, 16)
        return header + extra
    }

    @Test
    fun `a DIVX track becomes MPEG-4 with its VOL header`() {
        val format = mpeg4FourCcFormat(unknownVideo, codecPrivate("DIVX", vol))!!

        assertEquals(MimeTypes.VIDEO_MP4V, format.sampleMimeType)
        assertEquals(1, format.initializationData.size)
        assertArrayEquals(vol, format.initializationData[0])
    }

    @Test
    fun `the other MPEG-4 Part 2 FourCCs are retagged too`() {
        for (fourCc in listOf("XVID", "xvid", "DX50", "dx50", "divx", "FMP4", "fmp4", "XVIX", "MP4V", "M4S2")) {
            val format = mpeg4FourCcFormat(unknownVideo, codecPrivate(fourCc))
            assertEquals(fourCc, MimeTypes.VIDEO_MP4V, format?.sampleMimeType)
        }
    }

    @Test
    fun `extra data is read from byte 40 whatever biSize says`() {
        val private = codecPrivate("XVID", vol, biSize = 40 + vol.size)
        val format = mpeg4FourCcFormat(unknownVideo, private)!!

        assertArrayEquals(vol, format.initializationData.single())
    }

    @Test
    fun `extra data without an MPEG-4 header is not passed on`() {
        val format = mpeg4FourCcFormat(unknownVideo, codecPrivate("DIVX", byteArrayOf(0, 0, 0, 0)))!!

        assertEquals(MimeTypes.VIDEO_MP4V, format.sampleMimeType)
        assertTrue(format.initializationData.isEmpty())
    }

    @Test
    fun `extra data with a VOS but no VOL is not passed on`() {
        val vosOnly = byteArrayOf(0, 0, 1, 0xB0.toByte(), 0xF5.toByte(), 0, 0, 1, 0xB2.toByte(), 0x58)
        val format = mpeg4FourCcFormat(unknownVideo, codecPrivate("XVID", vosOnly))!!

        assertTrue(format.initializationData.isEmpty())
    }

    @Test
    fun `header bytes before the first start code are dropped`() {
        val format = mpeg4FourCcFormat(unknownVideo, codecPrivate("DIVX", byteArrayOf(9, 9, 9, 9) + vol, biSize = 44))!!

        assertArrayEquals(vol, format.initializationData.single())
    }

    @Test
    fun `a CodecPrivate cut after the FourCC is still retagged`() {
        val format = mpeg4FourCcFormat(unknownVideo, codecPrivate("DIVX").copyOf(24))!!

        assertEquals(MimeTypes.VIDEO_MP4V, format.sampleMimeType)
        assertTrue(format.initializationData.isEmpty())
    }

    @Test
    fun `other FourCCs and short CodecPrivate are left alone`() {
        assertNull(mpeg4FourCcFormat(unknownVideo, codecPrivate("WVC1", vol)))
        assertNull(mpeg4FourCcFormat(unknownVideo, codecPrivate("MP43")))
        assertNull(mpeg4FourCcFormat(unknownVideo, codecPrivate("3VID", vol)))
        assertNull(mpeg4FourCcFormat(unknownVideo, codecPrivate("DIV1", vol)))
        assertNull(mpeg4FourCcFormat(unknownVideo, codecPrivate("DIVX").copyOf(19)))
        assertNull(mpeg4FourCcFormat(unknownVideo, null))
    }

    @Test
    fun `the extractor outputs a global header DIVX MKV as MPEG-4 with its VOL`() {
        val video = extractVideoFormat("divx-fourcc-global-header.mkv")

        assertEquals(MimeTypes.VIDEO_MP4V, video.sampleMimeType)
        val csd = video.initializationData.single()
        assertTrue(csd.size > 4 && csd[0] == 0.toByte() && csd[1] == 0.toByte() && csd[2] == 1.toByte())
    }

    @Test
    fun `the extractor outputs an XVID MKV as MPEG-4`() {
        assertEquals(MimeTypes.VIDEO_MP4V, extractVideoFormat("xvid-fourcc.mkv").sampleMimeType)
    }

    private fun extractVideoFormat(name: String): Format {
        val bytes = javaClass.getResourceAsStream("/mkv/$name")!!.readBytes()
        val output = FormatCapturingOutput()
        val extractor = MoonfinMatroskaExtractor(
            DefaultSubtitleParserFactory(),
            AssHandler(AssRenderType.OVERLAY_CANVAS),
            AssDialogueQueue(),
        )
        extractor.init(output)
        val positionHolder = PositionHolder()
        var input = DefaultExtractorInput(reader(bytes, 0), 0, bytes.size.toLong())
        while (true) {
            when (extractor.read(input, positionHolder)) {
                Extractor.RESULT_END_OF_INPUT -> break
                Extractor.RESULT_SEEK -> {
                    val position = positionHolder.position
                    input = DefaultExtractorInput(reader(bytes, position.toInt()), position, bytes.size.toLong())
                }
            }
        }
        return output.formats.single { MimeTypes.isVideo(it.sampleMimeType) || it.sampleMimeType == MimeTypes.VIDEO_UNKNOWN }
    }

    private fun reader(bytes: ByteArray, start: Int) = object : DataReader {
        private var position = start

        override fun read(buffer: ByteArray, offset: Int, length: Int): Int {
            if (position >= bytes.size) return C.RESULT_END_OF_INPUT
            val count = minOf(length, bytes.size - position)
            bytes.copyInto(buffer, offset, position, position + count)
            position += count
            return count
        }
    }

    private class FormatCapturingOutput : ExtractorOutput {
        val formats = mutableListOf<Format>()

        override fun track(id: Int, type: Int): TrackOutput = object : TrackOutput {
            override fun format(format: Format) {
                formats += format
            }

            override fun sampleData(
                input: DataReader,
                length: Int,
                allowEndOfInput: Boolean,
                sampleDataPart: Int,
            ): Int {
                val skipped = input.read(ByteArray(length), 0, length)
                return if (skipped == C.RESULT_END_OF_INPUT && allowEndOfInput) C.RESULT_END_OF_INPUT else skipped
            }

            override fun sampleData(data: ParsableByteArray, length: Int, sampleDataPart: Int) {
                data.skipBytes(length)
            }

            override fun sampleMetadata(
                timeUs: Long,
                flags: Int,
                size: Int,
                offset: Int,
                cryptoData: TrackOutput.CryptoData?,
            ) = Unit
        }

        override fun endTracks() = Unit

        override fun seekMap(seekMap: SeekMap) = Unit
    }
}
