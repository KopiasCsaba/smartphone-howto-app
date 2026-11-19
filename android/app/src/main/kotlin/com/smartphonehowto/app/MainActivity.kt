package com.smartphonehowto.app

import android.content.ContentResolver
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity

class MainActivity : FlutterActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        // receive_sharing_intent reads the shared URIs on the main thread while the activity
        // starts and crashes the app when one can't be opened (e.g. no permission grant).
        intent?.let { intent = sanitizeShareIntent(it) }
        super.onCreate(savedInstanceState)
    }

    override fun onNewIntent(intent: Intent) {
        val safe = sanitizeShareIntent(intent)
        setIntent(safe)
        super.onNewIntent(safe)
    }

    /** Drops content URIs the app can't read; if none is left, hands over a marker text instead. */
    private fun sanitizeShareIntent(intent: Intent): Intent {
        try {
            when (intent.action) {
                Intent.ACTION_SEND -> {
                    val uri = streamUri(intent) ?: return intent
                    if (!isReadable(uri)) return unreadableIntent(intent)
                }
                Intent.ACTION_SEND_MULTIPLE -> {
                    val uris = streamUris(intent) ?: return intent
                    val readable = uris.filter { isReadable(it) }
                    if (readable.isEmpty()) return unreadableIntent(intent)
                    if (readable.size != uris.size) {
                        intent.putParcelableArrayListExtra(Intent.EXTRA_STREAM, ArrayList(readable))
                        intent.removeExtra(Intent.EXTRA_MIME_TYPES)
                    }
                }
                Intent.ACTION_VIEW -> {
                    val uri = intent.data ?: return intent
                    if (intent.type != null && !isReadable(uri)) return unreadableIntent(intent)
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

    private fun isReadable(uri: Uri): Boolean {
        if (uri.scheme != ContentResolver.SCHEME_CONTENT) return true
        return try {
            contentResolver.openInputStream(uri)?.close()
            true
        } catch (e: Exception) {
            false
        }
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
