package com.smartphonehowto.app

import android.content.ContentResolver
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.provider.OpenableColumns
import io.flutter.embedding.android.FlutterActivity
import java.io.File

class MainActivity : FlutterActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        // receive_sharing_intent reads the shared URIs on the main thread while the activity
        // starts and crashes the app when one can't be opened (e.g. no permission grant).
        if (savedInstanceState == null) File(cacheDir, "shared").deleteRecursively()
        intent?.let { intent = sanitizeShareIntent(it) }
        super.onCreate(savedInstanceState)
    }

    override fun onNewIntent(intent: Intent) {
        val safe = sanitizeShareIntent(intent)
        setIntent(safe)
        super.onNewIntent(safe)
    }

    /**
     * Replaces shared content URIs with private copies in the cache (the plugin's own path lookup
     * returns paths of files the app may not read); drops the ones that can't be opened, and if
     * none is left, hands over a marker text instead.
     */
    private fun sanitizeShareIntent(intent: Intent): Intent {
        try {
            when (intent.action) {
                Intent.ACTION_SEND -> {
                    val uri = streamUri(intent) ?: return intent
                    val local = localCopy(uri) ?: return unreadableIntent(intent)
                    intent.putExtra(Intent.EXTRA_STREAM, local)
                }
                Intent.ACTION_SEND_MULTIPLE -> {
                    val uris = streamUris(intent) ?: return intent
                    val local = uris.mapNotNull { localCopy(it) }
                    if (local.isEmpty()) return unreadableIntent(intent)
                    if (local.size != uris.size) intent.removeExtra(Intent.EXTRA_MIME_TYPES)
                    intent.putParcelableArrayListExtra(Intent.EXTRA_STREAM, ArrayList(local))
                }
                Intent.ACTION_VIEW -> {
                    val uri = intent.data ?: return intent
                    if (intent.type == null) return intent
                    val local = localCopy(uri) ?: return unreadableIntent(intent)
                    intent.setDataAndType(local, intent.type)
                }
            }
        } catch (e: Exception) {
            return unreadableIntent(intent)
        }
        return intent
    }

    private fun unreadableIntent(original: Intent): Intent =
        Intent(Intent.ACTION_SEND).apply {
            type = "text/plain"
            putExtra(Intent.EXTRA_TEXT, UNREADABLE_SHARE_MARKER)
            flags = original.flags
        }

    /** A file:// copy of a content URI in the cache, the URI itself for other schemes, null if unreadable. */
    private fun localCopy(uri: Uri): Uri? {
        if (uri.scheme != ContentResolver.SCHEME_CONTENT) return uri
        return try {
            val dir = File(cacheDir, "shared").apply { mkdirs() }
            val name = File(displayName(uri) ?: "shared_${System.currentTimeMillis()}").name
            val target = File(dir, "${System.currentTimeMillis()}_$name")
            val input = contentResolver.openInputStream(uri) ?: return null
            input.use { inp -> target.outputStream().use { inp.copyTo(it) } }
            Uri.fromFile(target)
        } catch (e: Exception) {
            null
        }
    }

    private fun displayName(uri: Uri): String? = try {
        contentResolver.query(uri, arrayOf(OpenableColumns.DISPLAY_NAME), null, null, null)?.use {
            if (it.moveToFirst()) it.getString(0) else null
        }
    } catch (e: Exception) {
        null
    }

    @Suppress("DEPRECATION")
    private fun streamUri(intent: Intent): Uri? =
        if (Build.VERSION.SDK_INT >= 33) intent.getParcelableExtra(Intent.EXTRA_STREAM, Uri::class.java)
        else intent.getParcelableExtra(Intent.EXTRA_STREAM)

    @Suppress("DEPRECATION")
    private fun streamUris(intent: Intent): ArrayList<Uri>? =
        if (Build.VERSION.SDK_INT >= 33) intent.getParcelableArrayListExtra(Intent.EXTRA_STREAM, Uri::class.java)
        else intent.getParcelableArrayListExtra(Intent.EXTRA_STREAM)

    companion object {
        // Keep in sync with unreadableShareMarker in lib/screens/exercises/share_exercise2.dart.
        const val UNREADABLE_SHARE_MARKER = "smartphonehowto:unreadable-share"
    }
}
