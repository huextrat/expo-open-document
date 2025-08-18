import ExpoModulesCore
import UIKit

public class ExpoOpenDocumentModule: Module {

  public func definition() -> ModuleDefinition {
    Name("ExpoOpenDocument")

    AsyncFunction("presentPreview") { (uri: String, mimeType: String?) -> Bool in
      return try await self.presentPreview(uri: uri, mimeType: mimeType)
    }
  }

  private func presentPreview(uri: String, mimeType: String?) async throws -> Bool {
    guard let url = URL(string: uri) else {
      throw DocumentError.invalidURI
    }

    return try await withCheckedThrowingContinuation { continuation in
      DispatchQueue.main.async {
        guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
          let rootViewController = windowScene.windows.first?.rootViewController
        else {
          continuation.resume(throwing: DocumentError.noViewController)
          return
        }

        let documentController = UIDocumentInteractionController(url: url)
        let documentDelegate = DocumentInteractionDelegate()

        documentController.delegate = documentDelegate

        if documentController.presentPreview(animated: true) {
          continuation.resume(returning: true)
        } else {
          continuation.resume(throwing: DocumentError.presentationFailed)
        }
      }
    }
  }

}

// MARK: - Document Interaction Delegate

class DocumentInteractionDelegate: NSObject, UIDocumentInteractionControllerDelegate {
  func documentInteractionControllerViewControllerForPreview(
    _ controller: UIDocumentInteractionController
  ) -> UIViewController {
    if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
      let rootViewController = windowScene.windows.first?.rootViewController
    {
      return rootViewController
    }
    return UIViewController()
  }
}

// MARK: - Error Types

enum DocumentError: Error, LocalizedError {
  case invalidURI
  case noViewController
  case presentationFailed

  var errorDescription: String? {
    switch self {
    case .invalidURI:
      return "Invalid URI provided"
    case .noViewController:
      return "No view controller available for presentation"
    case .presentationFailed:
      return "Failed to present document preview"
    }
  }
}
