package expo.modules.opendocument

import expo.modules.kotlin.modules.Module
import expo.modules.kotlin.modules.ModuleDefinition
import java.net.URL

class ExpoOpenDocumentModule : Module() {
  override fun definition() = ModuleDefinition {
    Name("ExpoOpenDocument")

    AsyncFunction("presentPreview") { uri: String, scheme: String? ->
      "Not available on Android"
    }
  }
}
