package com.smartphonehowto.app

import android.content.ContentResolver
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.provider.OpenableColumns
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.util.concurrent.Executors

class MainActivity : FlutterActivity() {

    private val io = Executors.newSingleThreadExecutor()
    private val main = Handler(Looper.getMainLooper())
    private var dartReady = false
    private var copying = 0
    private val pending = ArrayList<Intent>()

    override fun onCreate(savedInstanceState: Bundle?) {
        // Copies of earlier shares; queued before any new copy on the same single thread.
        if (savedInstanceState == null) io.execute { File(cacheDir, "shared").deleteRecursively() }
        val launch = intent
        when {
            // Recreated (e.g. reopened from Recents after the process was killed) or relaunched
            // from Recents: Android hands over the original share again, but it was already
            // handled, so start normally instead.
            launch != null && (savedInstanceState != null ||
                launch.flags and Intent.FLAG_ACTIVITY_LAUNCHED_FROM_HISTORY != 0) ->
                intent = mainIntent(launch)
            // The plugin reads the start intent while the activity starts; content shares are
            // copied in the background first and delivered like a share to the running app.
            launch != null && needsCopy(launch) -> {
                intent = mainIntent(launch)
                copyInBackground(launch)
            }
        }
        super.onCreate(savedInstanceState)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // Dart calls "ready" once it listens to the plugin's share stream; earlier events are lost.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, SHARE_CHANNEL).setMethodCallHandler { call, result ->
            if (call.method == "ready") {
                dartReady = true
                flushPending()
                result.success(null)
            } else {
                result.notImplemented()
            }
        }
    }

    override fun onNewIntent(intent: Intent) {
        if (needsCopy(intent)) {
            copyInBackground(intent)
        } else {
            setIntent(intent)
            super.onNewIntent(intent)
        }
    }

    override fun onDestroy() {
        super.onDestroy()
        io.shutdown()
    }

    private fun mainIntent(original: Intent) = Intent(Intent.ACTION_MAIN).apply {
        addCategory(Intent.CATEGORY_LAUNCHER)
        component = original.component
    }

    private fun needsCopy(intent: Intent): Boolean = when (intent.action) {
        Intent.ACTION_SEND -> streamUri(intent)?.scheme == ContentResolver.SCHEME_CONTENT
        Intent.ACTION_SEND_MULTIPLE -> streamUris(intent)?.any { it.scheme == ContentResolver.SCHEME_CONTENT } == true
        else -> false
    }

    /** Copies the shared content off the main thread, then hands the result to the plugin. */
    private fun copyInBackground(intent: Intent) {
        copying++
        io.execute {
            val safe = sanitizeShareIntent(intent)
            main.post {
                copying--
                pending.add(safe)
                flushPending()
            }
        }
    }

    // Shares are delivered in order, only once Dart listens and no copy is still running.
    private fun flushPending() {
        if (!dartReady || copying > 0 || isFinishing || isDestroyed) return
        pending.forEach { deliver(it) }
        pending.clear()
    }

    private fun deliver(intent: Intent) {
        setIntent(intent)
        super.onNewIntent(intent)
    }

    /**
     * Replaces shared content URIs with private copies in the cache (the plugin's own path lookup
     * returns paths of files the app may not read, and it reads them on the main thread); drops
     * the ones that can't be opened, and if none is left, hands over a marker text instead.
     * Runs on the background thread.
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
        var target: File? = null
        return try {
            contentResolver.openInputStream(uri)?.use { input ->
                val dir = File(cacheDir, "shared").apply { mkdirs() }
                // createTempFile picks a unique name: two shared files may have the same display name.
                val name = File(displayName(uri) ?: "file").name
                target = File.createTempFile("shr", "_$name", dir).also { out ->
                    out.outputStream().use { input.copyTo(it) }
                }
                Uri.fromFile(target)
            }
        } catch (e: Exception) {
            target?.delete()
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
        // Keep in sync with shareChannel in lib/main.dart.
        const val SHARE_CHANNEL = "com.smartphonehowto.app/share"
        const val UNREADABLE_SHARE_MARKER = "smartphonehowto:unreadable-share"
    }
}
