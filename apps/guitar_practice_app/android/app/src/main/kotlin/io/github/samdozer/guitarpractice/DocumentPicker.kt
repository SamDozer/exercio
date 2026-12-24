package io.github.samdozer.guitarpractice

import android.app.Activity
import android.content.ActivityNotFoundException
import android.content.Intent
import android.net.Uri
import android.provider.DocumentsContract
import android.util.Log
import io.flutter.plugin.common.MethodChannel
import java.io.ByteArrayOutputStream
import java.io.IOException
import kotlin.concurrent.thread

/**
 * Saves and opens one text file through Android's own file picker.
 *
 * The user chooses the place, so no storage permission is needed and the app
 * never sees any file but the one they picked.
 */
class DocumentPicker(private val activity: Activity) {

    private companion object {
        const val TAG = "DocumentPicker"
        const val REQUEST_SAVE = 6101
        const val REQUEST_OPEN = 6102

        /** Far beyond any real backup; stops a wrong pick exhausting memory. */
        const val MAX_BYTES = 50 * 1024 * 1024

        const val ERROR_BUSY = "busy"
        const val ERROR_NO_PICKER = "no_picker"
        const val ERROR_IO = "io"
        const val ERROR_TOO_LARGE = "too_large"
    }

    private var pending: MethodChannel.Result? = null
    private var textToSave = ""

    /** Answers true when the file was written, false when the user cancelled. */
    fun save(name: String, text: String, result: MethodChannel.Result) {
        textToSave = text
        launch(
            Intent(Intent.ACTION_CREATE_DOCUMENT)
                .addCategory(Intent.CATEGORY_OPENABLE)
                .setType("application/json")
                .putExtra(Intent.EXTRA_TITLE, name),
            REQUEST_SAVE,
            result
        )
    }

    /** Answers the file's text, or null when the user cancelled. */
    fun open(result: MethodChannel.Result) = launch(
        // Any type: file managers often do not recognise .json, and would show
        // the user's own backup greyed out.
        Intent(Intent.ACTION_OPEN_DOCUMENT)
            .addCategory(Intent.CATEGORY_OPENABLE)
            .setType("*/*"),
        REQUEST_OPEN,
        result
    )

    private fun launch(intent: Intent, code: Int, result: MethodChannel.Result) {
        if (pending != null) return result.error(ERROR_BUSY, null, null)
        pending = result
        try {
            @Suppress("DEPRECATION")
            activity.startActivityForResult(intent, code)
        } catch (error: ActivityNotFoundException) {
            pending = null
            result.error(ERROR_NO_PICKER, error.message, null)
        }
    }

    fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?): Boolean {
        if (requestCode != REQUEST_SAVE && requestCode != REQUEST_OPEN) return false
        val saving = requestCode == REQUEST_SAVE
        val uri = data?.data
        val result = pending
        if (result == null) {
            // Android closed the app while the picker was open. The text is
            // gone, but the picker has already created the file.
            if (saving && resultCode == Activity.RESULT_OK && uri != null) {
                thread { deleteIfEmpty(uri) }
            }
            return true
        }
        pending = null

        if (resultCode != Activity.RESULT_OK || uri == null) {
            result.success(if (saving) false else null)
            return true
        }

        val text = textToSave
        textToSave = ""
        thread {
            try {
                val answer: Any = if (saving) write(uri, text) else read(uri)
                activity.runOnUiThread { result.success(answer) }
            } catch (error: TooLargeException) {
                activity.runOnUiThread { result.error(ERROR_TOO_LARGE, null, null) }
            } catch (error: Exception) {
                Log.w(TAG, "Document access failed", error)
                activity.runOnUiThread { result.error(ERROR_IO, error.message, null) }
            }
        }
        return true
    }

    private fun write(uri: Uri, text: String): Boolean {
        try {
            val stream = activity.contentResolver.openOutputStream(uri, "wt")
                ?: throw IOException("No output stream")
            stream.use { it.write(text.toByteArray(Charsets.UTF_8)) }
        } catch (error: Exception) {
            // Half a backup is worse than none: it looks like a safe copy.
            runCatching {
                DocumentsContract.deleteDocument(activity.contentResolver, uri)
            }
            throw error
        }
        return true
    }

    /** An empty backup looks like a safe copy. A file with content is kept. */
    private fun deleteIfEmpty(uri: Uri) {
        runCatching {
            val isEmpty = activity.contentResolver.openInputStream(uri)
                ?.use { it.read() < 0 } ?: false
            if (isEmpty) {
                DocumentsContract.deleteDocument(activity.contentResolver, uri)
            }
        }.onFailure { Log.w(TAG, "Empty file left behind", it) }
    }

    private fun read(uri: Uri): String {
        val stream = activity.contentResolver.openInputStream(uri)
            ?: throw IOException("No input stream")
        return stream.use { input ->
            val out = ByteArrayOutputStream()
            val buffer = ByteArray(64 * 1024)
            while (true) {
                val count = input.read(buffer)
                if (count < 0) break
                out.write(buffer, 0, count)
                if (out.size() > MAX_BYTES) throw TooLargeException()
            }
            out.toString("UTF-8")
        }
    }

    private class TooLargeException : IOException()
}
