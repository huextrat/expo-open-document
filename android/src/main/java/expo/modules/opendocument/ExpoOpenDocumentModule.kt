package expo.modules.opendocument

import android.content.Intent
import android.net.Uri
import androidx.core.content.FileProvider
import expo.modules.kotlin.modules.Module
import expo.modules.kotlin.modules.ModuleDefinition
import expo.modules.kotlin.exception.CodedException
import java.io.File

class ExpoOpenDocumentModule : Module() {
  override fun definition() = ModuleDefinition {
    Name("ExpoOpenDocument")

    AsyncFunction("presentPreview") { uri: String, mimeType: String? ->
      presentPreview(uri, mimeType)
    }
  }

  private fun presentPreview(uriString: String, mimeType: String?): Boolean {
    return try {
      val context = appContext.reactContext ?: throw DocumentException("No context available")
      
      val uri = Uri.parse(uriString)
      
      val finalMimeType = mimeType ?: getMimeType(uri)
      
      val intent = Intent(Intent.ACTION_VIEW).apply {
        setDataAndType(uri, finalMimeType)
        flags = Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_ACTIVITY_NEW_TASK
      }

      val packageManager = context.packageManager
      if (intent.resolveActivity(packageManager) != null) {
        context.startActivity(intent)
        true
      } else {
        throw DocumentException("No application found to open this document type")
      }
    } catch (e: Exception) {
      throw DocumentException("Failed to open document: ${e.message}")
    }
  }

  private fun getMimeType(uri: Uri): String {
    val extension = when {
      uri.toString().endsWith(".pdf", true) -> "application/pdf"
      uri.toString().endsWith(".doc", true) -> "application/msword"
      uri.toString().endsWith(".docx", true) -> "application/vnd.openxmlformats-officedocument.wordprocessingml.document"
      uri.toString().endsWith(".xls", true) -> "application/vnd.ms-excel"
      uri.toString().endsWith(".xlsx", true) -> "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"
      uri.toString().endsWith(".ppt", true) -> "application/vnd.ms-powerpoint"
      uri.toString().endsWith(".pptx", true) -> "application/vnd.openxmlformats-officedocument.presentationml.presentation"
      uri.toString().endsWith(".txt", true) -> "text/plain"
      uri.toString().endsWith(".jpg", true) || uri.toString().endsWith(".jpeg", true) -> "image/jpeg"
      uri.toString().endsWith(".png", true) -> "image/png"
      uri.toString().endsWith(".gif", true) -> "image/gif"
      else -> "*/*"
    }
    return extension
  }
}

class DocumentException(message: String) : CodedException(message)
