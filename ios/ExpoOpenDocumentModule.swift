import ExpoModulesCore
import UIKit

public class ExpoOpenDocumentModule: Module {
  private var documentController: UIDocumentInteractionController?

  public func definition() -> ModuleDefinition {
    Name("ExpoOpenDocument")

    AsyncFunction("presentPreview") { (uri: String, scheme: String?) -> Bool in
      return try await self.presentPreview(uri: uri, scheme: scheme)
    }
  }

  private func presentPreview(uri: String, scheme: String?) async throws -> Bool {
    return try await withCheckedThrowingContinuation { continuation in
      DispatchQueue.main.async {
          // Encode the URI for URL safety
          guard let encodedUri = uri.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed),
            let url = URL(string: encodedUri)
          else {
            continuation.resume(throwing: DocumentError.invalidURI)
            return
          }

          // Create document interaction controller
          let documentController = UIDocumentInteractionController(url: url)

          // Check if scheme is supported (if provided)
          if let scheme = scheme,
            let schemeURL = URL(string: scheme),
            !UIApplication.shared.canOpenURL(schemeURL)
          {
            continuation.resume(throwing: DocumentError.unsupportedScheme)
            return
          }

          if documentController.presentPreview(animated: true) {
            continuation.resume(returning: true)
          } else {
            continuation.resume(throwing: DocumentError.documentNotSupported)
          }
      }
    }
  }
}

// MARK: - Error Types

enum DocumentError: Error, LocalizedError {
  case invalidURI
  case unsupportedScheme
  case documentNotSupported
  case controllerInitializationFailed

  var errorDescription: String? {
    switch self {
    case .invalidURI:
      return "Invalid URI provided"
    case .unsupportedScheme:
      return "Scheme is not supported"
    case .documentNotSupported:
      return "Document is not supported"
    case .controllerInitializationFailed:
      return "Failed to initialize document controller"
    }
  }
}
