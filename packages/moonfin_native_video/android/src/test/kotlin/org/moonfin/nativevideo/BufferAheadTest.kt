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
