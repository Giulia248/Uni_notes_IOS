import Foundation

/// Reads `Library.json` out of a bundle.
enum LibraryLoader {
    static let fileName = "Library"

    enum LoadError: LocalizedError {
        case fileMissing
        case unreadable(any Error)

        var errorDescription: String? {
            switch self {
            case .fileMissing:
                String(localized: "Library.json is missing from the app bundle.")
            case .unreadable(let underlying):
                String(localized: "Library.json could not be read: \(underlying.localizedDescription)")
            }
        }
    }

    static func load(from bundle: Bundle = .main) throws -> NotesLibrary {
        guard let url = bundle.url(forResource: fileName, withExtension: "json") else {
            throw LoadError.fileMissing
        }

        do {
            let data = try Data(contentsOf: url)
            return try JSONDecoder().decode(NotesLibrary.self, from: data)
        } catch {
            throw LoadError.unreadable(error)
        }
    }
}
