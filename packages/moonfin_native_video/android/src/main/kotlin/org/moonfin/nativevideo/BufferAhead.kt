package org.moonfin.nativevideo

import android.net.Uri
import android.os.StatFs
import android.util.Log
import androidx.media3.common.C
import androidx.media3.datasource.DataSource
import androidx.media3.datasource.DataSpec
import androidx.media3.datasource.TransferListener
import java.io.File
import java.io.IOException
import java.io.InterruptedIOException
import java.io.RandomAccessFile

/** How many bytes the disk ring holds past what Media3 keeps in memory. */
internal object BufferAheadPlan {
    const val WHOLE = -1
    private const val MIN_DISK_BYTES = 16L * 1024 * 1024

    /**
     * 0 when memory already covers [seconds], or when what's left of the
     * stream past the open, [remaining] bytes, is too little to need a ring.
     * [bitrate] is the server's figure for the source in bits per second.
     * [storageCap] is the share of free storage the ring may take.
     */
    fun diskBytes(
        seconds: Int,
        remaining: Long,
        bitrate: Long,
        memoryBytes: Long,
        storageCap: Long,
    ): Long {
        if (seconds == 0 || remaining <= 0 || storageCap <= 0) return 0
        val wanted = if (seconds == WHOLE) {
            remaining
        } else {
            if (bitrate <= 0) return 0
            minOf(seconds * bitrate / 8 - memoryBytes, remaining)
        }
        val bytes = minOf(wanted, storageCap)
        return if (bytes < MIN_DISK_BYTES) 0 else bytes
    }
}

/**
 * Feeds the main progressive stream to Media3 through a ring file that a
 * background download keeps filled up to the buffer-ahead choice, so the
 * read-ahead isn't capped by the heap. Bounded reads, streams of unknown
 * length, opens too short to need a ring and choices memory already covers
 * go straight to [upstream].
 */
internal class BufferAheadSource(
    private val upstream: DataSource.Factory,
    private val dir: File,
    val uri: Uri,
    val seconds: Int,
    private val bitrate: Long,
    private val memoryBytes: Long,
    private val storageCap: () -> Long = { StatFs(dir.path).availableBytes / 4 },
    // Tests swap in a file that fails writes.
    private val ringOutput: (File) -> RandomAccessFile = { RandomAccessFile(it, "rw") },
) : DataSource.Factory {
    private val lock = Any()
    private var ring: BufferAheadRing? = null
    private var closed = false
    // Set once a ring stops because its writes keep failing. A full or broken
    // disk won't mend itself mid-video, so the rest is read directly.
    private var diskFailed = false

    override fun createDataSource(): DataSource = Reader()

    /** The live ring's size in bytes, or 0 when none has started. */
    fun ringCapacity(): Long = synchronized(lock) { ring?.capacity ?: 0 }

    /**
     * Bytes the ring holds past the player's loading position, 0 without one.
     * Media3's memory buffer ends at that position, so the two add up.
     */
    fun ringAheadBytes(): Long = synchronized(lock) { ring?.aheadBytes() ?: 0 }

    fun close() {
        synchronized(lock) {
            closed = true
            ring?.close()
            ring = null
        }
    }

    /** A cursor in the live ring at [spec]'s position, or null when it doesn't hold it. */
    private fun attachToRing(spec: DataSpec): Pair<BufferAheadRing, BufferAheadRing.Cursor>? = synchronized(lock) {
        val current = ring?.takeIf { it.uri == spec.uri } ?: return null
        current.attach(spec.position)?.let { current to it }
    }

    /**
     * A new ring for [source], already open at [spec] with [length] bytes
     * left, with a cursor for its first reader. Attached under the lock, so
     * no other open can replace the ring before its reader holds it. Null
     * when this open should be read directly. Throws when the ring file
     * can't be set up; [source] is left open either way.
     */
    private fun startRing(
        spec: DataSpec,
        length: Long,
        source: DataSource,
        listeners: List<TransferListener>,
    ): Pair<BufferAheadRing, BufferAheadRing.Cursor>? =
        synchronized(lock) {
            if (closed) return null
            val current = ring
            if (current != null && current.failed) {
                diskFailed = true
                if (current.readers() == 0) {
                    current.close()
                    ring = null
                }
            }
            if (diskFailed) {
                Log.i(TAG, "open at ${spec.position}: disk writes failed earlier, read directly")
                return null
            }
            // A short read, such as a container index near the end of the
            // file, doesn't need a ring and mustn't cost the one playback is
            // filling. Sized as if storage were free, so the old ring's file
            // doesn't decide it.
            if (BufferAheadPlan.diskBytes(seconds, length, bitrate, memoryBytes, Long.MAX_VALUE) == 0L) {
                Log.i(TAG, "open at ${spec.position}: $length bytes left, read directly")
                return null
            }
            if (current != null && current.readers() > 0) {
                // Another load is still reading it.
                Log.i(TAG, "open at ${spec.position}: ring in use, read directly")
                return null
            }
            // The old ring goes first so its file doesn't count against the
            // storage share the new one is sized from.
            current?.close()
            ring = null
            val disk = BufferAheadPlan.diskBytes(
                seconds,
                length,
                bitrate,
                memoryBytes,
                runCatching(storageCap).getOrDefault(0),
            )
            // On logcat because the app's own log isn't readable over adb.
            Log.i(TAG, "open at ${spec.position}: length=$length disk=$disk")
            if (disk == 0L) return null
            dir.mkdirs()
            val file = File.createTempFile("ring", ".bin", dir)
            val next = try {
                BufferAheadRing(
                    file, disk, source, spec, spec.position + length, upstream, listeners,
                    output = ringOutput(file),
                )
            } catch (e: IOException) {
                file.delete()
                throw e
            }
            ring = next
            next to next.first
        }

    private companion object {
        const val TAG = "BufferAhead"
    }

    private inner class Reader : DataSource {
        private val listeners = mutableListOf<TransferListener>()
        private var openUri: Uri? = null
        private var direct: DataSource? = null
        private var reading: BufferAheadRing? = null
        private var cursor: BufferAheadRing.Cursor? = null
        private var position = 0L
        // Matroska parsing reads a few bytes at a time, hundreds of reads per
        // MB. They're served from this copy of the ring instead of each taking
        // the ring's lock and a file read.
        private var window: ByteArray? = null
        private var windowStart = 0L
        private var windowLength = 0

        override fun addTransferListener(transferListener: TransferListener) {
            listeners += transferListener
        }

        override fun open(dataSpec: DataSpec): Long {
            release()
            openUri = dataSpec.uri
            val unbounded = dataSpec.length == C.LENGTH_UNSET.toLong()
            if (unbounded) {
                attachToRing(dataSpec)?.let { (current, attached) ->
                    reading = current
                    cursor = attached
                    position = dataSpec.position
                    Log.i(TAG, "open at ${dataSpec.position}: from ring")
                    return current.length - position
                }
            }
            val source = upstream.createDataSource()
            // Media3's bandwidth meter counts a transfer from its start, so it
            // has to be listening before the open.
            listeners.forEach(source::addTransferListener)
            val length = source.open(dataSpec)
            val next = if (!unbounded || length == C.LENGTH_UNSET.toLong()) {
                null
            } else {
                try {
                    startRing(dataSpec, length, source, listeners.toList())
                } catch (e: IOException) {
                    // No ring, but the stream is open and plays without one.
                    Log.w(TAG, "open at ${dataSpec.position}: ring setup failed, read directly", e)
                    null
                }
            }
            if (next == null) {
                direct = source
                return length
            }
            reading = next.first
            cursor = next.second
            position = dataSpec.position
            return length
        }

        override fun read(buffer: ByteArray, offset: Int, length: Int): Int {
            if (length == 0) return 0
            direct?.let { return it.read(buffer, offset, length) }
            val ring = reading ?: throw IOException("Buffer ahead reader isn't open")
            val cursor = cursor ?: throw IOException("Buffer ahead ring closed")
            var at = position - windowStart
            if (at < 0 || at >= windowLength) {
                val target = window ?: ByteArray(BufferAheadRing.WINDOW_BYTES).also { window = it }
                val read = ring.read(cursor, position, target, 0, target.size)
                if (read == C.RESULT_END_OF_INPUT) return read
                windowStart = position
                windowLength = read
                at = 0L
            }
            val count = minOf(length, windowLength - at.toInt())
            System.arraycopy(window!!, at.toInt(), buffer, offset, count)
            position += count
            // What the window has handed out is no longer needed from the
            // ring, so the stats and the download's room follow it.
            cursor.position = position
            return count
        }

        override fun getUri(): Uri? = openUri

        override fun getResponseHeaders(): Map<String, List<String>> =
            direct?.responseHeaders ?: emptyMap()

        override fun close() {
            val source = direct
            direct = null
            release()
            source?.close()
        }

        private fun release() {
            cursor?.let { reading?.detach(it) }
            cursor = null
            reading = null
            windowLength = 0
        }
    }
}

/**
 * A fixed size file used as a ring: content byte p lives at p % capacity.
 * One thread downloads ahead, never more than [capacity] past the slowest
 * reader, so no reader's bytes are overwritten.
 */
internal class BufferAheadRing(
    private val file: File,
    val capacity: Long,
    firstSource: DataSource,
    private val spec: DataSpec,
    val length: Long,
    private val upstream: DataSource.Factory,
    // Media3's bandwidth meter, for the connections the ring opens itself.
    private val listeners: List<TransferListener> = emptyList(),
    private val errorTimeoutMs: Long = ERROR_TIMEOUT_MS,
    // Tests swap in a file that fails writes.
    private val output: RandomAccessFile = RandomAccessFile(file, "rw"),
) {
    /** A reader's place in the ring. */
    class Cursor internal constructor(start: Long) {
        // Volatile rather than locked: it moves on every small read.
        @Volatile
        var position = start
    }

    val uri: Uri get() = spec.uri

    /**
     * The opening reader's cursor, attached before the download starts so
     * the download can't run a ring past it first.
     */
    val first = Cursor(spec.position)

    /** True once writes kept failing and the download stopped for good. */
    @Volatile
    var failed = false
        private set

    private val lock = Object()
    // Plain files, not a FileChannel: Media3 interrupts its loader thread to
    // cancel a load, and an interrupt during a channel read closes the
    // channel for good. Writes never sync, so they stay in the page cache.
    private val input = try {
        RandomAccessFile(file, "r")
    } catch (e: IOException) {
        runCatching { output.close() }
        throw e
    }
    private val origin = spec.position
    private var frontier = spec.position
    private val cursors = mutableListOf(first)
    // Where the last reader left off, while none is attached.
    private var lastReader = spec.position
    private var end = length
    private var error: IOException? = null
    private var errorSinceMs = 0L
    // The furthest byte ever received. Only bytes past it are progress: a
    // retry that fetches the same bytes again isn't.
    private var furthest = spec.position
    // The chunk being downloaded: bytes from frontier that have arrived but
    // aren't in the file yet. A reader waiting at the frontier takes them
    // from here, so a socket read that then blocks can't hold them back.
    private val chunk = ByteArray(CHUNK.toInt())
    private var chunkFilled = 0
    // Volatile so the download sees a close between socket reads.
    @Volatile
    private var closed = false
    private var readerWaiting = false
    private var downloaderWaiting = false
    // For the throughput line on logcat.
    private var reportAtMs = nowMs()
    private var reportFrontier = spec.position
    private var reportReader = spec.position
    private var readerStalls = 0
    private val thread = Thread({ download(firstSource) }, "BufferAhead").apply {
        isDaemon = true
        start()
    }

    /** A cursor at [position], or null when the ring doesn't hold it. */
    fun attach(position: Long): Cursor? = synchronized(lock) {
        // A write in flight may be overwriting up to CHUNK bytes past the
        // oldest kept byte, so those don't count as kept.
        val covered = !closed && !failed && position >= maxOf(origin, frontier - capacity + CHUNK) &&
            position <= frontier + SLACK_BYTES
        if (!covered) return null
        Cursor(position).also {
            cursors += it
            lock.notifyAll()
        }
    }

    fun detach(cursor: Cursor) = synchronized(lock) {
        if (cursors.remove(cursor) && cursors.isEmpty()) lastReader = cursor.position
        lock.notifyAll()
    }

    fun readers(): Int = synchronized(lock) { cursors.size }

    // A reader waiting past the frontier holds nothing ahead.
    fun aheadBytes(): Long = synchronized(lock) { maxOf(0, frontier - readerPosition()) }

    /**
     * Up to [length] bytes at [position] for [cursor]. Waits for the download
     * to reach it, through the download's own retries, and fails only once
     * the download has been failing for [errorTimeoutMs].
     */
    fun read(cursor: Cursor, position: Long, buffer: ByteArray, offset: Int, length: Int): Int {
        val available: Long
        synchronized(lock) {
            cursor.position = position
            // Reads come a window at a time, so each one frees enough room
            // to be worth waking the download for.
            if (downloaderWaiting) lock.notifyAll()
            try {
                if (position >= reachable() && frontier < end && !closed) readerStalls++
                while (!closed && !failed && position >= reachable() && frontier < end && !errorExpired()) {
                    readerWaiting = true
                    lock.wait(WAIT_MS)
                }
            } catch (e: InterruptedException) {
                Thread.currentThread().interrupt()
                throw InterruptedIOException()
            } finally {
                readerWaiting = false
            }
            if (closed) throw IOException("Buffer ahead ring closed")
            if (position >= end) return C.RESULT_END_OF_INPUT
            // The download never runs more than a ring past the slowest
            // reader, so only a position behind it can have been overwritten.
            if (position < frontier - capacity) throw IOException("Buffer ahead data overwritten")
            if (position >= frontier) {
                if (position >= reachable()) throw error ?: IOException("Buffer ahead starved")
                // Arrived, not written yet. The download only appends past
                // chunkFilled and resets it under this lock, so these bytes
                // hold still while they're copied.
                val at = (position - frontier).toInt()
                val count = minOf(length, chunkFilled - at)
                System.arraycopy(chunk, at, buffer, offset, count)
                return count
            }
            available = frontier - position
        }
        val ringOffset = position % capacity
        val count = minOf(length.toLong(), available, capacity - ringOffset).toInt()
        synchronized(input) {
            input.seek(ringOffset)
            input.readFully(buffer, offset, count)
        }
        return count
    }

    fun close() {
        synchronized(lock) {
            closed = true
            lock.notifyAll()
        }
        thread.interrupt()
        runCatching { output.close() }
        runCatching { input.close() }
        file.delete()
    }

    private fun nowMs(): Long = System.nanoTime() / 1_000_000

    // Under lock.
    private fun readerPosition(): Long = cursors.minOfOrNull { it.position } ?: lastReader

    // Under lock: the first byte no reader can have yet.
    private fun reachable(): Long = frontier + chunkFilled

    private fun errorExpired(): Boolean =
        error != null && nowMs() - errorSinceMs >= errorTimeoutMs

    private fun download(firstSource: DataSource) {
        var source: DataSource? = firstSource
        var failures = 0
        var writeFailures = 0
        try {
            while (true) {
                val from: Long
                val room: Long
                synchronized(lock) {
                    downloaderWaiting = true
                    while (!closed && frontier < end && frontier - readerPosition() >= capacity) {
                        report()
                        lock.wait(WAIT_MS)
                    }
                    downloaderWaiting = false
                    report()
                    from = frontier
                    // A reader can be past the frontier after taking bytes
                    // whose write then failed, so it never adds room.
                    room = if (closed || frontier >= end) 0 else capacity - maxOf(0, frontier - readerPosition())
                }
                if (room <= 0) return
                val want = minOf(room, CHUNK, capacity - from % capacity).toInt()
                var filled = 0
                var ended = false
                var failure: IOException? = null
                try {
                    val open = source ?: upstream.createDataSource().also {
                        listeners.forEach(it::addTransferListener)
                        source = it
                        it.open(spec.buildUpon().setPosition(from).setLength(C.LENGTH_UNSET.toLong()).build())
                    }
                    // A socket read gives a few KB, and one write per chunk
                    // costs far less than one per read. Each read is published
                    // to a waiting reader straight away instead.
                    while (filled < want && !closed) {
                        val read = open.read(chunk, filled, want - filled)
                        if (read == C.RESULT_END_OF_INPUT) {
                            ended = true
                            break
                        }
                        filled += read
                        synchronized(lock) {
                            chunkFilled = filled
                            // New bytes arriving are progress, whatever failed before.
                            if (from + filled > furthest) {
                                furthest = from + filled
                                if (error != null) errorSinceMs = nowMs()
                            }
                            if (readerWaiting) lock.notifyAll()
                        }
                    }
                } catch (e: IOException) {
                    failure = e
                }
                var written = filled
                try {
                    if (written > 0) {
                        output.seek(from % capacity)
                        output.write(chunk, 0, written)
                    }
                    writeFailures = 0
                } catch (e: IOException) {
                    // Nothing was kept, so this isn't the end yet: retry
                    // from the same place instead of ending short.
                    written = 0
                    ended = false
                    failure = e
                    writeFailures++
                }
                synchronized(lock) {
                    if (closed) return
                    frontier = from + written
                    chunkFilled = 0
                    if (ended) end = frontier
                    if (failure == null) {
                        error = null
                    } else if (error == null || written > 0) {
                        // Bytes kept before the failure are progress, so the
                        // timeout counts from the latest failure.
                        error = failure
                        errorSinceMs = nowMs()
                    }
                    if (writeFailures >= MAX_WRITE_FAILURES) {
                        // Retrying would fetch the same bytes forever.
                        Log.w(TAG, "ring: writes keep failing, stopping", failure)
                        failed = true
                    }
                    lock.notifyAll()
                }
                if (ended || failed) return
                // A connection that delivered something kept starts the back-off over.
                if (failure == null || written > 0) failures = 0
                if (failure != null) {
                    runCatching { source?.close() }
                    source = null
                    failures++
                    Thread.sleep(minOf(failures * 1000L, 5000L))
                }
            }
        } catch (_: InterruptedException) {
        } finally {
            runCatching { source?.close() }
        }
    }

    // At most one line per REPORT_MS while the ring runs. Called under lock.
    private fun report() {
        val now = nowMs()
        val elapsed = now - reportAtMs
        if (elapsed < REPORT_MS) return
        val reader = readerPosition()
        Log.i(
            TAG,
            "ring: download ${(frontier - reportFrontier) * 8 / 1000 / elapsed} Mbit/s, " +
                "read ${(reader - reportReader) * 8 / 1000 / elapsed} Mbit/s, " +
                "ahead ${maxOf(0, frontier - reader) / MB} of ${capacity / MB} MB, " +
                "readers ${cursors.size}, reader stalls $readerStalls, error ${error?.javaClass?.simpleName}",
        )
        reportAtMs = now
        reportFrontier = frontier
        reportReader = reader
        readerStalls = 0
    }

    companion object {
        const val CHUNK = 1024L * 1024
        const val WINDOW_BYTES = 1024 * 1024
        // Matches the 20 s stream timeouts in Media3VideoView.
        const val ERROR_TIMEOUT_MS = 20_000L
        private const val SLACK_BYTES = 2L * 1024 * 1024
        private const val MAX_WRITE_FAILURES = 3
        private const val WAIT_MS = 500L
        private const val REPORT_MS = 10_000L
        private const val MB = 1024L * 1024
        private const val TAG = "BufferAhead"
    }
}
