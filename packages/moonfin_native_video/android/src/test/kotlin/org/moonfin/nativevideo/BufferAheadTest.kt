package org.moonfin.nativevideo

import android.net.Uri
import androidx.annotation.OptIn
import androidx.media3.common.C
import androidx.media3.common.util.UnstableApi
import androidx.media3.database.StandaloneDatabaseProvider
import androidx.media3.datasource.ByteArrayDataSource
import androidx.media3.datasource.DataSource
import androidx.media3.datasource.DataSpec
import androidx.media3.datasource.cache.CacheDataSource
import androidx.media3.datasource.cache.CacheWriter
import androidx.media3.datasource.cache.ContentMetadataMutations
import androidx.media3.datasource.cache.NoOpCacheEvictor
import androidx.media3.datasource.cache.SimpleCache
import java.io.File
import java.io.IOException
import java.nio.file.Files
import java.util.concurrent.atomic.AtomicInteger
import kotlin.random.Random
import org.junit.Assert.assertArrayEquals
import org.junit.Assert.assertEquals
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.RobolectricTestRunner
import org.robolectric.RuntimeEnvironment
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

    @Test
    fun smallReadsComeBackIntact() {
        val data = Random(17).nextBytes((24 * mb).toInt())
        val dir = Files.createTempDirectory("ring").toFile()
        val uri = Uri.parse("https://example.com/v.mkv")
        // Smaller than the file, so the ring wraps under the window.
        val source = BufferAheadSource(
            { ByteArrayDataSource(data) }, dir, uri, BufferAheadPlan.WHOLE, 40_000, 0, storageCap = { 17 * mb },
        )
        try {
            val reader = source.createDataSource()
            reader.open(DataSpec(uri))
            val out = ByteArray(data.size)
            val sizes = Random(3)
            var at = 0
            while (at < out.size) {
                // Like Matroska: mostly a few bytes, sometimes a frame.
                val want = if (sizes.nextInt(8) == 0) sizes.nextInt(1, 200_000) else sizes.nextInt(1, 16)
                val read = reader.read(out, at, minOf(want, out.size - at))
                if (read == C.RESULT_END_OF_INPUT) break
                at += read
            }
            assertEquals(out.size, at)
            assertArrayEquals(data, out)
            assertEquals(C.RESULT_END_OF_INPUT, reader.read(ByteArray(1), 0, 1))
            reader.close()
        } finally {
            source.close()
            dir.deleteRecursively()
        }
    }

    @Test
    fun downloadErrorsAreRetriedUnderTheReader() {
        val data = Random(19).nextBytes((24 * mb).toInt())
        val opens = AtomicInteger()
        val dir = Files.createTempDirectory("ring").toFile()
        val uri = Uri.parse("https://example.com/v.mkv")
        val upstream = DataSource.Factory {
            when (opens.incrementAndGet()) {
                // The connection drops 5 MB in, then the first reconnect fails.
                1 -> FailingAfter(ByteArrayDataSource(data), 5 * mb)
                2 -> FailingAfter(ByteArrayDataSource(data), 0)
                else -> ByteArrayDataSource(data)
            }
        }
        val source = BufferAheadSource(upstream, dir, uri, BufferAheadPlan.WHOLE, 40_000, 0, storageCap = { 64 * mb })
        try {
            val reader = source.createDataSource()
            reader.open(DataSpec(uri))
            assertArrayEquals(data, readAll(reader, data.size))
            reader.close()
            assertEquals(3, opens.get())
            assertEquals(1, dir.listFiles()!!.size)
        } finally {
            source.close()
            dir.deleteRecursively()
        }
    }

    @Test
    fun aDownloadThatKeepsFailingSurfacesAfterTheTimeout() {
        val data = Random(23).nextBytes((4 * mb).toInt())
        val dir = Files.createTempDirectory("ring").toFile()
        val uri = Uri.parse("https://example.com/v.mkv")
        val first = FailingAfter(ByteArrayDataSource(data), mb)
        val spec = DataSpec(uri)
        first.open(spec)
        val ring = BufferAheadRing(
            File(dir, "ring.bin"), 4 * mb, first, spec, data.size.toLong(),
            { FailingAfter(ByteArrayDataSource(data), 0) },
            errorTimeoutMs = 1_500,
        )
        try {
            val buffer = ByteArray(mb.toInt())
            var at = 0L
            while (at < mb) at += ring.read(at, buffer, 0, buffer.size)
            val start = System.nanoTime()
            val failure = runCatching { ring.read(at, buffer, 0, buffer.size) }.exceptionOrNull()
            val waitedMs = (System.nanoTime() - start) / 1_000_000
            assertEquals(FailingAfter.Dropped::class.java, failure?.javaClass)
            assertEquals(true, waitedMs >= 1_000)
        } finally {
            ring.close()
            dir.deleteRecursively()
        }
    }

    @Test
    fun aReplacementRingIsSizedWithoutTheOldOne() {
        val data = Random(29).nextBytes((40 * mb).toInt())
        val dir = Files.createTempDirectory("ring").toFile()
        val uri = Uri.parse("https://example.com/v.mkv")
        // A share of what's free, which the old ring's file would shrink.
        val source = BufferAheadSource(
            { ByteArrayDataSource(data) }, dir, uri, BufferAheadPlan.WHOLE, 40_000, 0,
            storageCap = { 60 * mb - dir.listFiles().orEmpty().sumOf { it.length() } },
        )
        try {
            val reader = source.createDataSource()
            reader.open(DataSpec(uri))
            readAll(reader, data.size)
            reader.close()
            assertEquals(40 * mb, source.ringCapacity())

            // The start has been overwritten, so this needs a new ring.
            reader.open(DataSpec(uri))
            assertEquals(40 * mb, source.ringCapacity())
            assertArrayEquals(data.copyOfRange(0, mb.toInt()), readAll(reader, mb.toInt()))
            reader.close()
        } finally {
            source.close()
            dir.deleteRecursively()
        }
    }

    /** Throws once [limit] bytes have been read. */
    private class FailingAfter(private val inner: DataSource, private val limit: Long) : DataSource by inner {
        class Dropped : IOException("connection dropped")

        private var read = 0L

        override fun open(dataSpec: DataSpec): Long {
            if (limit == 0L) throw Dropped()
            return inner.open(dataSpec)
        }

        override fun read(buffer: ByteArray, offset: Int, length: Int): Int {
            if (read >= limit) throw Dropped()
            val n = inner.read(buffer, offset, minOf(length.toLong(), limit - read).toInt())
            if (n > 0) read += n
            return n
        }
    }

    @Test
    fun aSeekInterruptLeavesTheRingReadable() {
        val data = Random(13).nextBytes((40 * mb).toInt())
        val opens = AtomicInteger()
        val dir = Files.createTempDirectory("ring").toFile()
        val uri = Uri.parse("https://example.com/v.mkv")
        val source = BufferAheadSource(
            { opens.incrementAndGet(); ByteArrayDataSource(data) },
            dir, uri, BufferAheadPlan.WHOLE, 40_000, 0, storageCap = { 20 * mb },
        )
        try {
            val reader = source.createDataSource()
            reader.open(DataSpec(uri))
            readAll(reader, (3 * mb).toInt())
            // Media3 interrupts its loader thread to cancel a load on a seek.
            Thread.currentThread().interrupt()
            runCatching { reader.read(ByteArray(64 * 1024), 0, 64 * 1024) }
            Thread.interrupted()
            reader.close()

            val at = 2 * mb
            reader.open(DataSpec.Builder().setUri(uri).setPosition(at).build())
            assertArrayEquals(data.copyOfRange(at.toInt(), (8 * mb).toInt()), readAll(reader, (6 * mb).toInt()))
            reader.close()
            assertEquals(1, opens.get())
        } finally {
            Thread.interrupted()
            source.close()
            dir.deleteRecursively()
        }
    }

    @Test
    fun reportsTheRingFillAheadOfTheReader() {
        val data = Random(11).nextBytes((40 * mb).toInt())
        val dir = Files.createTempDirectory("ring").toFile()
        val uri = Uri.parse("https://example.com/v.mkv")
        val source = BufferAheadSource(
            { ByteArrayDataSource(data) }, dir, uri, BufferAheadPlan.WHOLE, 40_000, 0, storageCap = { 20 * mb },
        )
        try {
            assertEquals(0, source.ringCapacity())
            assertEquals(0, source.ringAheadBytes())
            val reader = source.createDataSource()
            reader.open(DataSpec(uri))
            assertEquals(20 * mb, source.ringCapacity())
            // A paused reader: the download fills the whole ring and stops.
            awaitAhead(source, 20 * mb)
            readAll(reader, (5 * mb).toInt())
            // Reading frees room, and the download takes it back.
            awaitAhead(source, 20 * mb)
            reader.close()

            source.close()
            assertEquals(0, source.ringCapacity())
            assertEquals(0, source.ringAheadBytes())
        } finally {
            source.close()
            dir.deleteRecursively()
        }
    }

    private fun awaitAhead(source: BufferAheadSource, bytes: Long) {
        val deadline = System.currentTimeMillis() + 10_000
        while (source.ringAheadBytes() != bytes && System.currentTimeMillis() < deadline) Thread.sleep(10)
        assertEquals(bytes, source.ringAheadBytes())
    }

    @Test
    fun ringStartsAbovePrefetchCache() {
        val data = Random(9).nextBytes((40 * mb).toInt())
        val uri = Uri.parse("https://example.com/v.mkv")
        val upstream = DataSource.Factory { ByteArrayDataSource(data) }
        val root = Files.createTempDirectory("prefetch").toFile()
        val cache = SimpleCache(
            File(root, "cache"),
            NoOpCacheEvictor(),
            StandaloneDatabaseProvider(RuntimeEnvironment.getApplication()),
        )
        val key = "file"
        // What a startup prefetch leaves behind: the length, the header and an index at the end.
        cache.applyContentMetadataMutations(
            key,
            ContentMetadataMutations().also { ContentMetadataMutations.setContentLength(it, data.size.toLong()) },
        )
        val writer = CacheDataSource.Factory().setCache(cache).setUpstreamDataSourceFactory(upstream)
            .setCacheKeyFactory { key }
        for (start in listOf(0L, data.size - mb)) {
            CacheWriter(writer.createDataSourceForDownloading(), DataSpec(uri, start, mb), null, null).cache()
        }
        val ringDir = File(root, "ring")
        try {
            // Under the cache the ring only ever sees bounded opens, so it never starts.
            val under = BufferAheadSource(upstream, ringDir, uri, BufferAheadPlan.WHOLE, 40_000, 0, storageCap = { 100 * mb })
            val below = StartupPrefetch.readThrough(cache, key, under).createDataSource()
            below.open(DataSpec(uri))
            assertArrayEquals(data.copyOfRange(0, (3 * mb).toInt()), readAll(below, (3 * mb).toInt()))
            assertEquals(0, ringDir.listFiles().orEmpty().size)
            below.close()
            under.close()

            val above = BufferAheadSource(
                StartupPrefetch.readThrough(cache, key, upstream),
                ringDir, uri, BufferAheadPlan.WHOLE, 40_000, 0, storageCap = { 100 * mb },
            )
            val reader = above.createDataSource()
            assertEquals(data.size.toLong(), reader.open(DataSpec(uri)))
            assertEquals(1, ringDir.listFiles()!!.size)
            assertArrayEquals(data, readAll(reader, data.size))
            reader.close()
            above.close()
        } finally {
            cache.release()
            root.deleteRecursively()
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
