package org.moonfin.androidtv

import android.content.Context
import android.net.Uri
import androidx.core.content.FileProvider
import java.io.File

/**
 * Lets an external player open a download. Android keeps other apps out of
 * Moonfin's own folder on shared storage, and some players refuse a plain path
 * wherever the file is. The provider isn't exported, so a player can only read
 * the files its intent grants it.
 */
class DownloadFileProvider : FileProvider() {
    companion object {
        /** Null for a file outside shared storage, which stays private. */
        fun uriFor(context: Context, path: String): Uri? = try {
            getUriForFile(context, "${context.packageName}.downloads", File(path))
        } catch (_: IllegalArgumentException) {
            null
        }
    }
}
