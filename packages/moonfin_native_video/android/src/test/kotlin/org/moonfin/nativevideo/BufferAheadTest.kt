package org.moonfin.nativevideo

import android.net.Uri
import androidx.annotation.OptIn
import androidx.media3.common.C
import androidx.media3.common.util.UnstableApi
import androidx.media3.datasource.ByteArrayDataSource
import androidx.media3.datasource.DataSource
import androidx.media3.datasource.DataSpec
import java.nio.file.Files
import java.util.concurrent.atomic.AtomicInteger
import kotlin.random.Random
import org.junit.Assert.assertArrayEquals
import org.junit.Assert.assertEquals
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config

@OptIn(UnstableApi::class)
@RunWith(RobolectricTestRunner::class)
@Config(sdk = [28], manifest = Config.NONE)
class BufferAheadTest {
    private val mb = 1024L * 1024

    @Test
    fun memoryThatCoversTheChoiceNeedsNoDisk() {
        // 60 s at 1 MB a second is 60 MB, under a 64 MB heap budget.
        assertEquals(0, BufferAheadPlan.diskBytes(60, 7200 * mb, 8 * mb, 64 * mb, 100_000 * mb))
    }

    @Test
    fun diskHoldsWhatMemoryCannot() {
        assertEquals(600 * mb - 64 * mb, BufferAheadPlan.diskBytes(600, 7200 * mb, 8 * mb, 64 * mb, 100_000 * mb))
    }

    @Test
    fun wholeVideoStopsAtTheStorageShare() {
        assertEquals(1000 * mb, BufferAheadPlan.diskBytes(BufferAheadPlan.WHOLE, 7200 * mb, 8 * mb, 64 * mb, 1000 * mb))
    }

    @Test
    fun unknownBitrateOrDefaultStaysInMemory() {
        assertEquals(0, BufferAheadPlan.diskBytes(600, 7200 * mb, 0, 64 * mb, 100_000 * mb))
        assertEquals(0, BufferAheadPlan.diskBytes(0, 7200 * mb, 8 * mb, 64 * mb, 100_000 * mb))
    }

    @Test
    fun streamsThroughAWrappingRingAndRestartsOutsideIt() {
        val data = Random(7).nextBytes((40 * mb).toInt())
        val opens = AtomicInteger()
        val upstream = DataSource.Factory {
            opens.incrementAndGet()
            ByteArrayDataSource(data)
        }
        val dir = Files.createTempDirectory("ring").toFile()
        val uri = Uri.parse("https://example.com/v.mkv")
        val source = BufferAheadSource(
            upstream, dir, uri, BufferAheadPlan.WHOLE, 40_000, 0, storageCap = { 20 * mb },
        )
        try {
            val reader = source.createDataSource()
            assertEquals(data.size.toLong(), reader.open(DataSpec(uri)))
            assertEquals(1, dir.listFiles()!!.size)
            assertArrayEquals(data, readAll(reader, data.size))
            reader.close()

            // Just behind the end is still in the ring, so no new download.
            val back = data.size - mb.toInt()
            reader.open(DataSpec.Builder().setUri(uri).setPosition(back.toLong()).build())
            assertArrayEquals(data.copyOfRange(back, data.size), readAll(reader, data.size - back))
            reader.close()
            assertEquals(1, opens.get())

            // The start was overwritten long ago, so the ring starts over there.
            reader.open(DataSpec(uri))
            assertArrayEquals(data.copyOfRange(0, (5 * mb).toInt()), readAll(reader, (5 * mb).toInt()))
            reader.close()
            assertEquals(2, opens.get())

            source.close()
            assertEquals(0, dir.listFiles()!!.size)
        } finally {
            source.close()
            dir.deleteRecursively()
        }
    }

    private fun readAll(source: DataSource, count: Int): ByteArray {
        val out = ByteArray(count)
        var at = 0
        while (at < count) {
            val read = source.read(out, at, minOf(64 * 1024, count - at))
            if (read == C.RESULT_END_OF_INPUT) break
            at += read
        }
        return out
    }
}
