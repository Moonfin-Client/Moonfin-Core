package org.moonfin.nativevideo

import android.content.Context
import android.net.ConnectivityManager
import android.net.Uri
import android.util.Log
import androidx.media3.common.util.UnstableApi
import androidx.media3.database.StandaloneDatabaseProvider
import androidx.media3.datasource.DataSource
import androidx.media3.datasource.DataSpec
import androidx.media3.datasource.DefaultHttpDataSource
import androidx.media3.datasource.FileDataSource
import androidx.media3.datasource.cache.CacheDataSource
import androidx.media3.datasource.cache.CacheWriter
import androidx.media3.datasource.cache.ContentMetadata
import androidx.media3.datasource.cache.ContentMetadataMutations
import androidx.media3.datasource.cache.LeastRecentlyUsedCacheEvictor
import androidx.media3.datasource.cache.SimpleCache
import java.io.File
import java.util.concurrent.ConcurrentHashMap
import java.util.concurrent.Executors

/**
 * Fetches the bytes Media3 reads before its first frame while the app is still
 * asking the server how to play. After one small read to learn the file's
 * layout, the header, the first seconds of media and any index at the end come
 * down over parallel connections into a small disk cache, since one connection
 * to a far server is slow on Android. The player then reads them from there.
 * A detail page can ask for just the header and index ahead of Play, and Play
 * then fetches only what's still missing.
 *
 * Only the latest file is kept and the cache is cleared when the process
 * starts, so a file replaced on the server is never served from an old copy.
 */
@UnstableApi
internal object StartupPrefetch {
    private const val TAG = "StartupPrefetch"
    private const val PROBE_BYTES = 256 * 1024
    private const val CHUNK_BYTES = 1L * 1024 * 1024
    private const val CONNECTIONS = 4
    private const val MIN_MEDIA_BYTES = 3L * 1024 * 1024
    private const val MAX_MEDIA_BYTES = 16L * 1024 * 1024
    private const val MEDIA_SECONDS = 4
    private const val CACHE_BYTES = 96L * 1024 * 1024
    // The player waits on a range that's still arriving, so a request that
    // stalls has to give up quickly and leave the range to the player.
    private const val TIMEOUT_MS = 4_000

    private val lock = Any()
    private var cache: SimpleCache? = null
    private var currentKey: String? = null
    private var currentFull = false
    @Volatile
    private var generation = 0
    private val prober = Executors.newSingleThreadExecutor { Thread(it, "StartupPrefetchProbe").apply { isDaemon = true } }
    private val fetchers = Executors.newFixedThreadPool(CONNECTIONS) { Thread(it, "StartupPrefetch").apply { isDaemon = true } }
    private val writing = ConcurrentHashMap.newKeySet<CacheWriter>()

    /** Same key for every URL of one direct-play file, whatever token or session it carries. */
    fun keyFor(uri: Uri): String? {
        val segments = uri.pathSegments
        val at = segments.indexOfLast { it.equals("videos", ignoreCase = true) }
        if (at < 0 || at + 2 >= segments.size) return null
        if (!segments[at + 2].substringBefore('.').equals("stream", ignoreCase = true)) return null
        val query = uri.queryParameterNames.associateBy { it.lowercase() }
        val static = query["static"]?.let(uri::getQueryParameter)
        if (!static.equals("true", ignoreCase = true)) return null
        val source = query["mediasourceid"]?.let(uri::getQueryParameter) ?: segments[at + 1]
        return "${uri.host}:${uri.port}|$source"
    }

    internal enum class Plan { SKIP, EXTEND, REPLACE }

    /** What a request for [key] does, given the file already being prefetched. */
    internal fun plan(currentKey: String?, currentFull: Boolean, key: String, indexOnly: Boolean): Plan = when {
        key != currentKey -> Plan.REPLACE
        currentFull || indexOnly -> Plan.SKIP
        else -> Plan.EXTEND
    }

    fun prefetch(context: Context, url: String, userAgent: String?, bitrate: Long, indexOnly: Boolean = false) {
        val uri = Uri.parse(url)
        val key = keyFor(uri) ?: return
        // A page only being looked at shouldn't spend a metered connection.
        if (indexOnly && isMetered(context)) return
        val cache = cache(context) ?: return
        val runGeneration: Int
        synchronized(lock) {
            when (plan(currentKey, currentFull, key, indexOnly)) {
                Plan.SKIP -> return
                Plan.EXTEND -> Unit
                Plan.REPLACE -> {
                    writing.forEach(CacheWriter::cancel)
                    currentKey?.let(cache::removeResource)
                    currentKey = key
                }
            }
            currentFull = !indexOnly
            runGeneration = ++generation
        }
        val upstream = DefaultHttpDataSource.Factory()
            .setUserAgent(userAgent)
            .setAllowCrossProtocolRedirects(true)
            .setConnectTimeoutMs(TIMEOUT_MS)
            .setReadTimeoutMs(TIMEOUT_MS)
        val writer = CacheDataSource.Factory()
            .setCache(cache)
            .setCacheKeyFactory { key }
            .setUpstreamDataSourceFactory(upstream)
            // Play extending an index fetch waits for a range still arriving
            // instead of downloading it a second time.
            .setFlags(CacheDataSource.FLAG_BLOCK_ON_CACHE)
        val mediaBytes = if (indexOnly) 0L else (bitrate / 8 * MEDIA_SECONDS).coerceIn(MIN_MEDIA_BYTES, MAX_MEDIA_BYTES)
        prober.execute {
            try {
                val source = writer.createDataSourceForDownloading()
                val probe = ByteArray(PROBE_BYTES)
                var read = 0
                val length: Long
                try {
                    source.open(DataSpec.Builder().setUri(uri).setPosition(0).setLength(PROBE_BYTES.toLong()).setKey(key).build())
                    // A probe read back from the cache comes without headers.
                    length = totalLength(source.responseHeaders)
                        ?: ContentMetadata.getContentLength(cache.getContentMetadata(key)).takeIf { it >= 0 }
                        ?: return@execute
                    while (read < probe.size) {
                        val n = source.read(probe, read, probe.size - read)
                        if (n < 0) break
                        read += n
                    }
                } finally {
                    runCatching { source.close() }
                }
                val mutations = ContentMetadataMutations()
                ContentMetadataMutations.setContentLength(mutations, length)
                cache.applyContentMetadataMutations(key, mutations)
                for (range in StartupLayout.rangesFor(probe.copyOf(read), length, mediaBytes)) {
                    var at = range.first
                    while (at <= range.last) {
                        val start = at
                        val size = minOf(CHUNK_BYTES, range.last + 1 - start)
                        at += size
                        fetchers.execute {
                            val chunk = CacheWriter(
                                writer.createDataSourceForDownloading(),
                                DataSpec.Builder().setUri(uri).setPosition(start).setLength(size).setKey(key).build(),
                                null,
                                null,
                            )
                            writing += chunk
                            try {
                                // Checked after registering, so a newer prefetch can't miss canceling this one.
                                if (runGeneration == generation) chunk.cache()
                            } catch (_: Exception) {
                                // A range that doesn't arrive is left to the player.
                            } finally {
                                writing -= chunk
                            }
                        }
                    }
                }
            } catch (_: Exception) {
                // Without a probe the player reads from the network as usual.
            }
        }
    }

    /**
     * Reads through the prefetched bytes when this URL has them. Reads wait
     * for a range that's still arriving rather than fetching it twice, and
     * anything not prefetched comes from [upstream].
     */
    fun wrap(uri: Uri, upstream: DataSource.Factory): DataSource.Factory {
        val key = keyFor(uri) ?: return upstream
        val cache = synchronized(lock) { cache.takeIf { currentKey == key } } ?: return upstream
        return CacheDataSource.Factory()
            .setCache(cache)
            .setCacheKeyFactory { key }
            .setCacheReadDataSourceFactory(BufferedReadDataSource.Factory(FileDataSource.Factory()))
            .setUpstreamDataSourceFactory(upstream)
            .setCacheWriteDataSinkFactory(null)
            .setFlags(CacheDataSource.FLAG_BLOCK_ON_CACHE or CacheDataSource.FLAG_IGNORE_CACHE_ON_ERROR)
    }

    private fun cache(context: Context): SimpleCache? = synchronized(lock) {
        cache ?: try {
            val dir = File(context.cacheDir, "startup-prefetch")
            val database = StandaloneDatabaseProvider(context)
            SimpleCache.delete(dir, database)
            SimpleCache(dir, LeastRecentlyUsedCacheEvictor(CACHE_BYTES), database).also { cache = it }
        } catch (e: Exception) {
            Log.w(TAG, "cache unavailable: ${e.message}")
            null
        }
    }

    private fun isMetered(context: Context): Boolean =
        (context.getSystemService(Context.CONNECTIVITY_SERVICE) as? ConnectivityManager)
            ?.isActiveNetworkMetered ?: true

    private fun totalLength(headers: Map<String, List<String>>): Long? {
        val range = headers.entries.firstOrNull { it.key.equals("Content-Range", ignoreCase = true) }
            ?.value?.firstOrNull() ?: return null
        return range.substringAfterLast('/').trim().toLongOrNull()
    }
}
