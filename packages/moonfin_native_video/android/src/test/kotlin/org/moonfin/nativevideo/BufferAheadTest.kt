package org.moonfin.nativevideo

import android.net.Uri
import androidx.annotation.OptIn
import androidx.media3.common.C
import androidx.media3.common.util.UnstableApi
import androidx.media3.database.StandaloneDatabaseProvider
import androidx.media3.datasource.ByteArrayDataSource
import androidx.media3.datasource.DataSource
import androidx.media3.datasource.DataSpec
import androidx.media3.datasource.TransferListener
import androidx.media3.datasource.cache.CacheDataSource
import androidx.media3.datasource.cache.CacheWriter
import androidx.media3.datasource.cache.ContentMetadataMutations
import androidx.media3.datasource.cache.NoOpCacheEvictor
import androidx.media3.datasource.cache.SimpleCache
import java.io.File
import java.io.IOException
import java.io.InterruptedIOException
import java.io.RandomAccessFile
import java.nio.file.Files
import java.util.concurrent.CountDownLatch
import java.util.concurrent.TimeUnit
import java.util.Collections
import java.util.concurrent.atomic.AtomicInteger
import kotlin.random.Random
import org.junit.Assert.assertArrayEquals
import org.junit.Assert.assertEquals
import org.junit.Assert.assertNotEquals
import org.junit.Assert.assertTrue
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
        // The failure can't come before the ring exists, so the time since
        // then is at least the timeout.
        val start = System.nanoTime()
        val ring = BufferAheadRing(
            File(dir, "ring.bin"), 4 * mb, first, spec, data.size.toLong(),
            { FailingAfter(ByteArrayDataSource(data), 0) },
            errorTimeoutMs = 1_500,
        )
        try {
            val cursor = ring.first
            val buffer = ByteArray(mb.toInt())
            var at = 0L
            while (at < mb) at += ring.read(cursor, at, buffer, 0, buffer.size)
            val failure = runCatching { ring.read(cursor, at, buffer, 0, buffer.size) }.exceptionOrNull()
            val waitedMs = (System.nanoTime() - start) / 1_000_000
            assertEquals(FailingAfter.Dropped::class.java, failure?.javaClass)
            assertTrue("surfaced after $waitedMs ms", waitedMs >= 1_500)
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
        val opens = AtomicInteger()
        // A share of what's free, which the old ring's file would shrink.
        val source = BufferAheadSource(
            { opens.incrementAndGet(); ByteArrayDataSource(data) }, dir, uri, BufferAheadPlan.WHOLE, 40_000, 0,
            storageCap = { 30 * mb - dir.listFiles().orEmpty().sumOf { it.length() } },
        )
        try {
            val reader = source.createDataSource()
            reader.open(DataSpec(uri))
            readAll(reader, data.size)
            reader.close()
            assertEquals(30 * mb, source.ringCapacity())

            // The file is bigger than the ring, so the start has been
            // overwritten and this needs a new ring.
            reader.open(DataSpec(uri))
            assertEquals(2, opens.get())
            assertEquals(1, dir.listFiles()!!.size)
            assertEquals(30 * mb, source.ringCapacity())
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

            // Only what the prefetch didn't cache may come from the network.
            val fetched = Collections.synchronizedList(mutableListOf<DataSpec>())
            val network = DataSource.Factory {
                val inner = ByteArrayDataSource(data)
                object : DataSource by inner {
                    override fun open(dataSpec: DataSpec): Long {
                        fetched += dataSpec
                        return inner.open(dataSpec)
                    }
                }
            }
            val above = BufferAheadSource(
                StartupPrefetch.readThrough(cache, key, network),
                ringDir, uri, BufferAheadPlan.WHOLE, 40_000, 0, storageCap = { 100 * mb },
            )
            val reader = above.createDataSource()
            assertEquals(data.size.toLong(), reader.open(DataSpec(uri)))
            assertEquals(1, ringDir.listFiles()!!.size)
            assertArrayEquals(data, readAll(reader, data.size))
            reader.close()
            above.close()
            assertTrue(fetched.isNotEmpty())
            for (spec in fetched) {
                val endsAt = if (spec.length == C.LENGTH_UNSET.toLong()) data.size.toLong() else spec.position + spec.length
                assertTrue("fetched ${spec.position} to $endsAt", spec.position >= mb && endsAt <= data.size - mb)
            }
        } finally {
            cache.release()
            root.deleteRecursively()
        }
    }

    @Test
    fun closingStopsADownloadBetweenReads() {
        val dir = Files.createTempDirectory("ring").toFile()
        val uri = Uri.parse("https://example.com/v.mkv")
        val closed = CountDownLatch(1)
        // A byte a millisecond, and deaf to interrupts, like a slow socket.
        val slow = object : DataSource by ByteArrayDataSource(ByteArray((8 * mb).toInt())) {
            override fun read(buffer: ByteArray, offset: Int, length: Int): Int {
                val until = System.nanoTime() + 1_000_000
                while (System.nanoTime() < until) Thread.onSpinWait()
                buffer[offset] = 0
                return 1
            }
            override fun close() = closed.countDown()
        }
        val spec = DataSpec(uri)
        slow.open(spec)
        val ring = BufferAheadRing(File(dir, "ring.bin"), 4 * mb, slow, spec, 8 * mb, { slow })
        try {
            Thread.sleep(50)
            ring.close()
            // Without the check it would finish its 1 MB chunk first: about 17 minutes.
            assertEquals(true, closed.await(2, TimeUnit.SECONDS))
        } finally {
            ring.close()
            dir.deleteRecursively()
        }
    }

    @Test
    fun aFailedFinalWriteIsRetriedInsteadOfEndingShort() {
        // Not a whole number of chunks, so the last chunk meets the end of input.
        val data = Random(31).nextBytes((2.5 * mb).toInt())
        val dir = Files.createTempDirectory("ring").toFile()
        val uri = Uri.parse("https://example.com/v.mkv")
        val file = File(dir, "ring.bin")
        val failed = AtomicInteger()
        val output = object : RandomAccessFile(file, "rw") {
            override fun write(b: ByteArray, off: Int, len: Int) {
                if (filePointer + len == data.size.toLong() && failed.getAndIncrement() == 0) {
                    throw IOException("disk full")
                }
                super.write(b, off, len)
            }
        }
        val spec = DataSpec(uri)
        val first = ByteArrayDataSource(data).also { it.open(spec) }
        val ring = BufferAheadRing(
            file, 4 * mb, first, spec, data.size.toLong(), { ByteArrayDataSource(data) }, output = output,
        )
        try {
            // Let the download reach the end before reading, so the failed
            // write is the one that saw the end of input.
            Thread.sleep(300)
            assertArrayEquals(data, readAll(ring, data.size))
            assertEquals(true, failed.get() >= 1)
        } finally {
            ring.close()
            dir.deleteRecursively()
        }
    }

    @Test
    fun partialProgressRestartsTheErrorTimeout() {
        val data = Random(37).nextBytes(mb.toInt())
        val dir = Files.createTempDirectory("ring").toFile()
        val uri = Uri.parse("https://example.com/v.mkv")
        // Every connection drops after a quarter of the file: the error never
        // clears, but the download keeps moving, a second apart.
        val upstream = DataSource.Factory { FailingAfter(ByteArrayDataSource(data), mb / 4) }
        val spec = DataSpec(uri)
        val first = upstream.createDataSource().also { it.open(spec) }
        val ring = BufferAheadRing(
            File(dir, "ring.bin"), 4 * mb, first, spec, data.size.toLong(), upstream, errorTimeoutMs = 1_800,
        )
        try {
            // Paused through two drops, so the first failure is older than the
            // timeout by the time the reader catches up with the download.
            Thread.sleep(1_200)
            assertArrayEquals(data, readAll(ring, data.size))
        } finally {
            ring.close()
            dir.deleteRecursively()
        }
    }

    @Test
    fun aRingThatCantBeSetUpFallsBackToTheStream() {
        val data = Random(41).nextBytes((24 * mb).toInt())
        val root = Files.createTempDirectory("ring").toFile()
        // A file where the ring directory should be, so no ring file can be made.
        val dir = File(root, "ring").apply { writeText("") }
        val uri = Uri.parse("https://example.com/v.mkv")
        val source = BufferAheadSource(
            { ByteArrayDataSource(data) }, dir, uri, BufferAheadPlan.WHOLE, 40_000, 0, storageCap = { 64 * mb },
        )
        try {
            val reader = source.createDataSource()
            assertEquals(data.size.toLong(), reader.open(DataSpec(uri)))
            assertEquals(0, source.ringCapacity())
            assertArrayEquals(data, readAll(reader, data.size))
            reader.close()
        } finally {
            source.close()
            root.deleteRecursively()
        }
    }

    @Test
    fun aShortReadNearTheEndKeepsThePlaybackRing() {
        val data = Random(43).nextBytes((40 * mb).toInt())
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
            readAll(reader, mb.toInt())
            reader.close()
            // The ring fills to a ring's worth past where the reader left off.
            awaitAhead(source, 20 * mb)

            // Matroska reads its index from the end of the file, then comes back.
            val tail = data.size - mb
            reader.open(DataSpec.Builder().setUri(uri).setPosition(tail).build())
            assertArrayEquals(data.copyOfRange(tail.toInt(), data.size), readAll(reader, mb.toInt()))
            reader.close()
            assertEquals(20 * mb, source.ringCapacity())
            assertEquals(1, dir.listFiles()!!.size)

            val back = 3 * mb
            reader.open(DataSpec.Builder().setUri(uri).setPosition(back).build())
            assertArrayEquals(data.copyOfRange(back.toInt(), (back + 5 * mb).toInt()), readAll(reader, (5 * mb).toInt()))
            reader.close()
            // The tail and the first open; playback came back to the same ring.
            assertEquals(2, opens.get())
        } finally {
            source.close()
            dir.deleteRecursively()
        }
    }

    @Test
    fun aRingInUseIsNotReplaced() {
        val data = Random(47).nextBytes((60 * mb).toInt())
        val dir = Files.createTempDirectory("ring").toFile()
        val uri = Uri.parse("https://example.com/v.mkv")
        val source = BufferAheadSource(
            { ByteArrayDataSource(data) }, dir, uri, BufferAheadPlan.WHOLE, 40_000, 0, storageCap = { 20 * mb },
        )
        try {
            val playing = source.createDataSource()
            playing.open(DataSpec(uri))
            assertArrayEquals(data.copyOfRange(0, mb.toInt()), readAll(playing, mb.toInt()))

            // A second load far outside the ring while the first still reads it.
            val other = source.createDataSource()
            val at = 40 * mb
            other.open(DataSpec.Builder().setUri(uri).setPosition(at).build())
            assertArrayEquals(data.copyOfRange(at.toInt(), (at + mb).toInt()), readAll(other, mb.toInt()))
            other.close()

            assertArrayEquals(data.copyOfRange(mb.toInt(), (30 * mb).toInt()), readAll(playing, (29 * mb).toInt()))
            playing.close()
            assertEquals(1, dir.listFiles()!!.size)
        } finally {
            source.close()
            dir.deleteRecursively()
        }
    }

    @Test
    fun theDownloadWaitsForTheSlowestReader() {
        val data = Random(53).nextBytes((40 * mb).toInt())
        val dir = Files.createTempDirectory("ring").toFile()
        val uri = Uri.parse("https://example.com/v.mkv")
        val source = BufferAheadSource(
            { ByteArrayDataSource(data) }, dir, uri, BufferAheadPlan.WHOLE, 40_000, 0, storageCap = { 20 * mb },
        )
        try {
            val slow = source.createDataSource()
            slow.open(DataSpec(uri))
            // Inside the ring whatever the download has reached by now.
            val fastAt = 2 * mb
            val fast = source.createDataSource()
            fast.open(DataSpec.Builder().setUri(uri).setPosition(fastAt).build())
            assertEquals(1, dir.listFiles()!!.size)
            assertArrayEquals(
                data.copyOfRange(fastAt.toInt(), (fastAt + 15 * mb).toInt()),
                readAll(fast, (15 * mb).toInt()),
            )
            // Given time, a download that followed only the fast reader would
            // run 20 MB past it and overwrite everything the slow one needs.
            Thread.sleep(500)
            assertEquals(20 * mb, source.ringAheadBytes())
            assertArrayEquals(data.copyOfRange(0, (5 * mb).toInt()), readAll(slow, (5 * mb).toInt()))
            slow.close()
            fast.close()
        } finally {
            source.close()
            dir.deleteRecursively()
        }
    }

    @Test
    fun reconnectsAreReportedToTheBandwidthMeter() {
        val data = Random(59).nextBytes((24 * mb).toInt())
        val opens = AtomicInteger()
        val started = AtomicInteger()
        val transferred = java.util.concurrent.atomic.AtomicLong()
        val meter = object : TransferListener {
            override fun onTransferInitializing(source: DataSource, dataSpec: DataSpec, isNetwork: Boolean) {}
            override fun onTransferStart(source: DataSource, dataSpec: DataSpec, isNetwork: Boolean) {
                started.incrementAndGet()
            }
            override fun onBytesTransferred(source: DataSource, dataSpec: DataSpec, isNetwork: Boolean, bytesTransferred: Int) {
                transferred.addAndGet(bytesTransferred.toLong())
            }
            override fun onTransferEnd(source: DataSource, dataSpec: DataSpec, isNetwork: Boolean) {}
        }
        val dir = Files.createTempDirectory("ring").toFile()
        val uri = Uri.parse("https://example.com/v.mkv")
        val upstream = DataSource.Factory {
            // The first connection drops halfway.
            if (opens.incrementAndGet() == 1) FailingAfter(ByteArrayDataSource(data), 12 * mb) else ByteArrayDataSource(data)
        }
        val source = BufferAheadSource(upstream, dir, uri, BufferAheadPlan.WHOLE, 40_000, 0, storageCap = { 64 * mb })
        try {
            val reader = source.createDataSource()
            reader.addTransferListener(meter)
            reader.open(DataSpec(uri))
            assertArrayEquals(data, readAll(reader, data.size))
            reader.close()
            assertEquals(2, opens.get())
            assertEquals(2, started.get())
            assertEquals(data.size.toLong(), transferred.get())
        } finally {
            source.close()
            dir.deleteRecursively()
        }
    }

    @Test
    fun smallReadsMoveTheMeasuredPosition() {
        val data = Random(61).nextBytes((20 * mb).toInt())
        val dir = Files.createTempDirectory("ring").toFile()
        val uri = Uri.parse("https://example.com/v.mkv")
        val source = BufferAheadSource(
            { ByteArrayDataSource(data) }, dir, uri, BufferAheadPlan.WHOLE, 40_000, 0, storageCap = { 64 * mb },
        )
        try {
            val reader = source.createDataSource()
            reader.open(DataSpec(uri))
            // The whole file is in the ring, so nothing more will arrive.
            awaitAhead(source, data.size.toLong())
            readAll(reader, 100)
            // Served from a 1 MB window, but only 100 bytes were handed out.
            assertEquals(data.size - 100L, source.ringAheadBytes())
            reader.close()
        } finally {
            source.close()
            dir.deleteRecursively()
        }
    }

    @Test
    fun bytesThatArrivedReachTheReaderWhileTheNextSocketReadBlocks() {
        val data = Random(67).nextBytes((4 * mb).toInt())
        val dir = Files.createTempDirectory("ring").toFile()
        val uri = Uri.parse("https://example.com/v.mkv")
        val piece = 64 * 1024
        // Sends one piece, then stalls the way a server can mid-response.
        val stalling = object : DataSource by ByteArrayDataSource(data) {
            private var sent = false
            override fun read(buffer: ByteArray, offset: Int, length: Int): Int {
                if (!sent) {
                    sent = true
                    System.arraycopy(data, 0, buffer, offset, piece)
                    return piece
                }
                try {
                    Thread.sleep(10_000)
                } catch (e: InterruptedException) {
                    throw InterruptedIOException()
                }
                throw IOException("stalled")
            }
        }
        val spec = DataSpec(uri)
        stalling.open(spec)
        val ring = BufferAheadRing(File(dir, "ring.bin"), 4 * mb, stalling, spec, data.size.toLong(), { stalling })
        try {
            // The piece has arrived and the next read is blocked before the
            // reader asks.
            Thread.sleep(200)
            val cursor = ring.first
            val out = ByteArray(mb.toInt())
            val start = System.nanoTime()
            val read = ring.read(cursor, 0, out, 0, out.size)
            val waitedMs = (System.nanoTime() - start) / 1_000_000
            assertEquals(piece, read)
            assertArrayEquals(data.copyOfRange(0, piece), out.copyOfRange(0, piece))
            assertTrue("waited $waitedMs ms", waitedMs < 1_000)
            assertNotEquals(0, ring.readers())
        } finally {
            ring.close()
            dir.deleteRecursively()
        }
    }

    @Test
    fun aRingThatFillsBeforeItsReaderStartsStillServesIt() {
        val data = Random(71).nextBytes((40 * mb).toInt())
        val dir = Files.createTempDirectory("ring").toFile()
        val uri = Uri.parse("https://example.com/v.mkv")
        val spec = DataSpec(uri)
        val first = ByteArrayDataSource(data).also { it.open(spec) }
        val ring = BufferAheadRing(File(dir, "ring.bin"), 4 * mb, first, spec, data.size.toLong(), { ByteArrayDataSource(data) })
        try {
            // The download fills the ring before the opening reader gets going.
            val deadline = System.currentTimeMillis() + 5_000
            while (ring.aheadBytes() < 4 * mb && System.currentTimeMillis() < deadline) Thread.sleep(10)
            assertEquals(4 * mb, ring.aheadBytes())
            // A late attach is refused this close to the overwrite edge, which
            // is why the opening reader's cursor exists from the start.
            assertEquals(null, ring.attach(0))
            assertArrayEquals(data.copyOfRange(0, (8 * mb).toInt()), readAll(ring, (8 * mb).toInt()))
        } finally {
            ring.close()
            dir.deleteRecursively()
        }
    }

    @Test
    fun aDiskThatKeepsFailingWritesFallsBackToTheStream() {
        val data = Random(73).nextBytes((40 * mb).toInt())
        val dir = Files.createTempDirectory("ring").toFile()
        val uri = Uri.parse("https://example.com/v.mkv")
        val opens = AtomicInteger()
        val source = BufferAheadSource(
            { opens.incrementAndGet(); ByteArrayDataSource(data) },
            dir, uri, BufferAheadPlan.WHOLE, 40_000, 0, storageCap = { 20 * mb },
            ringOutput = { file ->
                object : RandomAccessFile(file, "rw") {
                    override fun write(b: ByteArray, off: Int, len: Int) = throw IOException("disk full")
                }
            },
        )
        try {
            val reader = source.createDataSource()
            reader.open(DataSpec(uri))
            val out = ByteArray(data.size)
            var at = 0
            // Bytes not yet written still reach the reader, then the ring gives
            // up well before the 20 s error timeout: retries alone aren't progress.
            val start = System.nanoTime()
            val failure = runCatching {
                while (at < out.size) {
                    val read = reader.read(out, at, minOf(64 * 1024, out.size - at))
                    if (read == C.RESULT_END_OF_INPUT) break
                    at += read
                }
            }.exceptionOrNull()
            val waitedMs = (System.nanoTime() - start) / 1_000_000
            assertEquals("disk full", failure?.message)
            assertTrue("gave up after $waitedMs ms", waitedMs < 10_000)
            reader.close()

            // Media3 retries the load from where it stopped: straight from the
            // stream now, and for the rest of the video.
            reader.open(DataSpec.Builder().setUri(uri).setPosition(at.toLong()).build())
            assertEquals(0, source.ringCapacity())
            assertEquals(0, dir.listFiles()!!.size)
            while (at < out.size) {
                val read = reader.read(out, at, minOf(64 * 1024, out.size - at))
                if (read == C.RESULT_END_OF_INPUT) break
                at += read
            }
            assertArrayEquals(data, out)
            reader.close()
            reader.open(DataSpec(uri))
            assertEquals(0, source.ringCapacity())
            reader.close()
            // The ring's first connection and its two retries, then the two
            // direct opens; no ring was tried again.
            assertEquals(5, opens.get())
        } finally {
            source.close()
            dir.deleteRecursively()
        }
    }

    private fun readAll(ring: BufferAheadRing, count: Int): ByteArray {
        val cursor = ring.first
        val out = ByteArray(count)
        var at = 0
        while (at < count) {
            val read = ring.read(cursor, at.toLong(), out, at, minOf(64 * 1024, count - at))
            if (read == C.RESULT_END_OF_INPUT) break
            at += read
        }
        return out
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
