package org.moonfin.androidtv

import android.app.Application
import android.content.Intent
import android.net.Uri
import android.provider.OpenableColumns
import java.io.File
import org.junit.Assert.assertArrayEquals
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test
import org.junit.runner.RunWith
import org.robolectric.Robolectric
import org.robolectric.RobolectricTestRunner
import org.robolectric.annotation.Config

@RunWith(RobolectricTestRunner::class)
@Config(sdk = [35], application = Application::class)
class ExternalPlayerIntentTest {
    private val activity = Robolectric.buildActivity(MainActivity::class.java).get()

    private fun intentFor(url: String, vararg subtitles: String): Intent? =
        activity.createExternalPlayerIntent(
            mapOf("url" to url, "title" to "Movie", "subtitles" to subtitles.map { mapOf("url" to it) }),
            requireComponent = false,
        )

    @Suppress("DEPRECATION")
    private fun Intent.subs() = getParcelableArrayExtra("subs")

    private fun Intent.grantsRead() = flags and Intent.FLAG_GRANT_READ_URI_PERMISSION != 0

    @Test
    fun `a download and its subtitles go out as addresses the player may read`() {
        for (folder in listOf(
            "/storage/emulated/0/Android/data/org.moonfin.androidtv/files/Moonfin",
            "/storage/1A2B-3C4D/Android/data/org.moonfin.androidtv/files/Moonfin",
            "/storage/emulated/0/Download/Moonfin",
        )) {
            val intent = intentFor("$folder/Movie #1.mkv", "$folder/a.srt", "$folder/b.ass")!!

            val data = intent.data!!
            assertEquals("content", data.scheme)
            assertEquals("${activity.packageName}.downloads", data.authority)
            activity.contentResolver.query(data, null, null, null, null)!!.use {
                it.moveToFirst()
                assertEquals("Movie #1.mkv", it.getString(it.getColumnIndexOrThrow(OpenableColumns.DISPLAY_NAME)))
            }
            assertTrue(intent.grantsRead())
            val clip = intent.clipData!!
            val granted = List(clip.itemCount) { clip.getItemAt(it).uri }
            assertEquals(listOf("a.srt", "b.ass"), granted.map { it.lastPathSegment })
            assertArrayEquals(granted.toTypedArray(), intent.subs())
            assertEquals("$folder/a.srt", intent.getStringExtra("subtitles_location"))
        }
    }

    @Test
    fun `a stream goes out as it is`() {
        val url = "https://media.example/Videos/1/stream?static=true&api_key=t"
        val subtitle = "https://media.example/Videos/1/Subtitles/2/Stream.srt"

        val intent = intentFor(url, subtitle)!!

        assertEquals(Uri.parse(url), intent.data)
        assertFalse(intent.grantsRead())
        assertNull(intent.clipData)
        assertArrayEquals(arrayOf(Uri.parse(subtitle)), intent.subs())
        assertEquals(subtitle, intent.getStringExtra("subtitles_location"))
    }

    @Test
    fun `a file in private storage isn't handed out`() {
        assertNull(intentFor(File(activity.filesDir, "Moonfin/Movie.mkv").path))
    }
}
