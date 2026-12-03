package com.bastionmesh.bastion

import android.app.Activity
import android.content.Intent
import android.os.Handler
import android.os.Looper
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel

// "Save to phone": opens the system Save dialog (ACTION_CREATE_DOCUMENT) so
// the person picks a folder, such as Downloads, then writes the text there.
// saveText answers true when saved and false when the dialog is cancelled.
// The state lives here, not in the activity, because the engine outlives
// activities and the answer may reach a new one.
object SaveFileChannel {
    private const val NAME = "notoryx/save_file"
    private const val REQUEST = 0x5A7E
    private val main = Handler(Looper.getMainLooper())
    private var pendingResult: MethodChannel.Result? = null
    private var pendingBytes: ByteArray? = null

    fun register(activity: Activity, messenger: BinaryMessenger) {
        MethodChannel(messenger, NAME).setMethodCallHandler { call, result ->
            if (call.method != "saveText") {
                result.notImplemented()
                return@setMethodCallHandler
            }
            if (pendingResult != null) {
                result.error("busy", "A save dialog is already open.", null)
                return@setMethodCallHandler
            }
            val intent = Intent(Intent.ACTION_CREATE_DOCUMENT).apply {
                addCategory(Intent.CATEGORY_OPENABLE)
                type = call.argument<String>("mimeType") ?: "application/octet-stream"
                putExtra(Intent.EXTRA_TITLE, call.argument<String>("fileName") ?: "file")
            }
            pendingResult = result
            pendingBytes = (call.argument<String>("text") ?: "").toByteArray(Charsets.UTF_8)
            try {
                activity.startActivityForResult(intent, REQUEST)
            } catch (e: Exception) {
                finish { it.error("unavailable", e.message ?: "No app can save files.", null) }
            }
        }
    }

    // Called from MainActivity.onActivityResult; true when the answer was ours.
    fun onActivityResult(activity: Activity, requestCode: Int, resultCode: Int, data: Intent?): Boolean {
        if (requestCode != REQUEST) return false
        val uri = data?.data
        val bytes = pendingBytes
        if (resultCode != Activity.RESULT_OK || uri == null || bytes == null) {
            finish { it.success(false) }
            return true
        }
        val resolver = activity.applicationContext.contentResolver
        Thread {
            val error = try {
                val out = resolver.openOutputStream(uri, "wt") ?: throw java.io.IOException("The file could not be opened.")
                out.use { it.write(bytes) }
                null
            } catch (e: Exception) {
                e.message ?: e.toString()
            }
            main.post { finish { if (error == null) it.success(true) else it.error("write", error, null) } }
        }.start()
        return true
    }

    private fun finish(reply: (MethodChannel.Result) -> Unit) {
        val result = pendingResult ?: return
        pendingResult = null
        pendingBytes = null
        reply(result)
    }
}
