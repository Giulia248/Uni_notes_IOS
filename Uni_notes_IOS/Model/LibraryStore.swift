import Foundation

/// Loads `Library.json` from the app bundle and holds the result for the views.
@Observable
final class LibraryStore {
    private(set) var library: NotesLibrary = .empty

    /// Set when the library could not be read, so the home screen can say so
    /// instead of looking empty for no reason.
    private(set) var loadFailureReason: String?

    init(bundle: Bundle = .main) {
        load(from: bundle)
    }

    func load(from bundle: Bundle = .main) {
        do {
            library = try LibraryLoader.load(from: bundle)
            loadFailureReason = nil
        } catch {
            library = .empty
            loadFailureReason = error.localizedDescription
        }
    }
}
