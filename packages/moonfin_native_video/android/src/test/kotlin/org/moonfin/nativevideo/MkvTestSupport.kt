package org.moonfin.nativevideo

import android.net.Uri
import androidx.media3.common.Format
import androidx.media3.datasource.ByteArrayDataSource
import androidx.media3.datasource.DataSpec
import androidx.media3.extractor.DefaultExtractorInput
import androidx.media3.extractor.DiscardingTrackOutput
import androidx.media3.extractor.Extractor
import androidx.media3.extractor.ExtractorOutput
import androidx.media3.extractor.PositionHolder
import androidx.media3.extractor.SeekMap
import androidx.media3.extractor.TrackOutput

/** Keeps what an extractor reads out of an MKV. */
internal class MkvOutput : ExtractorOutput {
    val formats = mutableListOf<Format>()

    /** The track, time, flags, size and offset of every sample. */
    val samples = mutableListOf<List<Number>>()

    lateinit var seekMap: SeekMap

    override fun track(id: Int, type: Int): TrackOutput =
        object : TrackOutput by DiscardingTrackOutput() {
            override fun format(format: Format) {
                formats += format
            }

            override fun sampleMetadata(
                timeUs: Long,
                flags: Int,
                size: Int,
                offset: Int,
                cryptoData: TrackOutput.CryptoData?,
            ) {
                samples += listOf(id, timeUs, flags, size, offset)
            }
        }

    override fun endTracks() = Unit

    override fun seekMap(seekMap: SeekMap) {
        this.seekMap = seekMap
    }
}

/** Reads [bytes] from [start] to the end, reopening them for every seek like the loader does. */
internal fun Extractor.readToEnd(bytes: ByteArray, start: Long = 0) {
    val position = PositionHolder().apply { position = start }
    do {
        val source = ByteArrayDataSource(bytes)
        source.open(DataSpec(Uri.EMPTY, position.position, -1))
        val input = DefaultExtractorInput(source, position.position, bytes.size.toLong())
        var result: Int
        do {
            result = read(input, position)
        } while (result == Extractor.RESULT_CONTINUE)
    } while (result == Extractor.RESULT_SEEK)
}
