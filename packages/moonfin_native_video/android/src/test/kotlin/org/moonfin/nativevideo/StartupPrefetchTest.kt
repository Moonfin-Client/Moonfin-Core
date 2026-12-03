package org.moonfin.nativevideo

import android.net.Uri
import androidx.annotation.OptIn
import androidx.media3.common.util.UnstableApi
import java.io.ByteArrayOutputStream
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNotEquals
import org.junit.Assert.assertNotNull
import org.junit.Assert.assertNull
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config

@OptIn(UnstableApi::class)
@RunWith(RobolectricTestRunner::class)
@Config(sdk = [28], manifest = Config.NONE)
class StartupPrefetchTest {
    private val mb = 1024L * 1024
    private val media = 3 * mb

    @Test
    fun matroskaTakesTheCuesThenTheHeaderFontsAndFirstSeconds() {
        val mkv = matroskaWithFonts()

        val ranges = StartupLayout.rangesFor(mkv.probe, 100 * mb, media)

        assertEquals(
            listOf(mkv.cues until mkv.cues + 8 * mb, mkv.probe.size.toLong() until mkv.attachmentsEnd + media),
            ranges,
        )
    }

    @Test
    fun anIndexFetchOfAMatroskaStopsAtTheFirstCluster() {
        val mkv = matroskaWithFonts()

        val ranges = StartupLayout.rangesFor(mkv.probe, 100 * mb, 0)

        assertEquals(
            listOf(mkv.cues until mkv.cues + 8 * mb, mkv.probe.size.toLong() until mkv.attachmentsEnd),
            ranges,
        )
    }

    @Test
    fun mp4WithTheMoovAtTheEndTakesTheTailAndTheFirstSeconds() {
        val mdatSize = 50 * mb
        val probe = box("ftyp", 16) + uint(mdatSize, 4) + "mdat".toByteArray() + ByteArray(64)
        val mdatEnd = 16 + mdatSize
        val length = mdatEnd + 3 * mb

        val ranges = StartupLayout.rangesFor(probe, length, media)

        assertEquals(listOf(mdatEnd until length, probe.size.toLong() until 24 + media), ranges)
    }

    @Test
    fun mp4WithTheMoovFirstTakesItAndTheFirstSecondsInOneRun() {
        val moovSize = 5 * mb
        val probe = box("ftyp", 16) + uint(moovSize, 4) + "moov".toByteArray() + ByteArray(64)

        val ranges = StartupLayout.rangesFor(probe, 900 * mb, media)

        assertEquals(listOf(probe.size.toLong() until 16 + moovSize + media), ranges)
    }

    @Test
    fun anIndexFetchOfAnMp4TakesOnlyItsMoov() {
        val moovSize = 5 * mb
        val front = box("ftyp", 16) + uint(moovSize, 4) + "moov".toByteArray() + ByteArray(64)
        assertEquals(listOf(front.size.toLong() until 16 + moovSize), StartupLayout.rangesFor(front, 900 * mb, 0))

        val mdatEnd = 16 + 50 * mb
        val tail = box("ftyp", 16) + uint(50 * mb, 4) + "mdat".toByteArray() + ByteArray(64)
        assertEquals(listOf(mdatEnd until mdatEnd + 3 * mb), StartupLayout.rangesFor(tail, mdatEnd + 3 * mb, 0))
    }

    @Test
    fun playExtendsAnIndexFetchOfTheSameFileAndReplacesAnyOther() {
        assertEquals(StartupPrefetch.Plan.REPLACE, StartupPrefetch.plan(null, false, "a", indexOnly = true))
        assertEquals(StartupPrefetch.Plan.SKIP, StartupPrefetch.plan("a", false, "a", indexOnly = true))
        assertEquals(StartupPrefetch.Plan.EXTEND, StartupPrefetch.plan("a", false, "a", indexOnly = false))
        assertEquals(StartupPrefetch.Plan.SKIP, StartupPrefetch.plan("a", true, "a", indexOnly = false))
        assertEquals(StartupPrefetch.Plan.SKIP, StartupPrefetch.plan("a", true, "a", indexOnly = true))
        assertEquals(StartupPrefetch.Plan.REPLACE, StartupPrefetch.plan("a", true, "b", indexOnly = true))
    }

    @Test
    fun anUnknownContainerTakesJustTheStart() {
        val probe = ByteArray(1000) { 0x47 }
        assertEquals(listOf(1000L until media), StartupLayout.rangesFor(probe, 900 * mb, media))
    }

    @Test
    fun everyTokenAndSpellingOfOneFileSharesAKey() {
        val a = StartupPrefetch.keyFor(Uri.parse("https://j1.example/Videos/abc/stream?MediaSourceId=abc&Static=true&ApiKey=one"))
        val b = StartupPrefetch.keyFor(Uri.parse("https://j1.example/videos/abc/stream.mkv?static=true&mediaSourceId=abc&api_key=two"))
        assertNotNull(a)
        assertEquals(a, b)
    }

    @Test
    fun transcodesAndOtherServersGetNoKey() {
        assertNull(StartupPrefetch.keyFor(Uri.parse("https://j1.example/Videos/abc/stream?MediaSourceId=abc&ApiKey=x")))
        assertNull(StartupPrefetch.keyFor(Uri.parse("https://j1.example/videos/abc/master.m3u8?MediaSourceId=abc")))
        val here = StartupPrefetch.keyFor(Uri.parse("https://a.example/Videos/abc/stream?MediaSourceId=abc&Static=true"))
        val there = StartupPrefetch.keyFor(Uri.parse("https://b.example/Videos/abc/stream?MediaSourceId=abc&Static=true"))
        assertNotEquals(here, there)
    }

    private class Matroska(val probe: ByteArray, val cues: Long, val attachmentsEnd: Long)

    private fun matroskaWithFonts(): Matroska {
        val out = ByteArrayOutputStream()
        out.write(ebml(0x1A45DFA3, bytes(0x42, 0x86, 0x81, 0x01)))
        out.write(bytes(0x18, 0x53, 0x80, 0x67, 0x01, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF, 0xFF))
        val segmentData = out.size().toLong()
        val cuesOffset = 90 * mb
        val seek = ebml(0x4DBB, ebml(0x53AB, bytes(0x1C, 0x53, 0xBB, 0x6B)) + ebml(0x53AC, uint(cuesOffset, 4)))
        out.write(ebml(0x114D9B74, seek))
        // Only the Attachments header fits in the probe, its 2 MB of fonts don't.
        out.write(bytes(0x19, 0x41, 0xA4, 0x69, 0x10, 0x20, 0x00, 0x00))
        val attachmentsEnd = out.size() + 2 * mb
        return Matroska(out.toByteArray(), segmentData + cuesOffset, attachmentsEnd)
    }

    private fun bytes(vararg values: Int) = ByteArray(values.size) { values[it].toByte() }

    private fun uint(value: Long, length: Int) = ByteArray(length) { (value shr (8 * (length - 1 - it))).toByte() }

    private fun box(type: String, size: Int) = uint(size.toLong(), 4) + type.toByteArray() + ByteArray(size - 8)

    private fun ebml(id: Int, data: ByteArray): ByteArray {
        val idBytes = when {
            id > 0xFFFFFF -> uint(id.toLong(), 4)
            id > 0xFFFF -> uint(id.toLong(), 3)
            id > 0xFF -> uint(id.toLong(), 2)
            else -> uint(id.toLong(), 1)
        }
        return idBytes + bytes(0x01) + uint(data.size.toLong(), 7) + data
    }
}
