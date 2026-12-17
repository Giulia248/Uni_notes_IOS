import Foundation

/// One set of notes: a title, a short description and the PDF that holds the notes.
struct Lesson: Codable, Identifiable, Hashable {
    /// Stable identifier, written in `Library.json`.
    let id: String

    /// The lesson number as it appears in the notes, for example `1.1.1`.
    let number: String

    let title: String

    /// A short description shown under the title.
    let summary: String

    /// The PDF file name inside `Resources/PDFs`, without the `.pdf` extension.
    let pdf: String

    /// Number and title together, the way the lesson is listed in the index.
    var displayTitle: String {
        number.isEmpty ? title : "\(number) \(title)"
    }

    /// The PDF inside the app bundle, or `nil` when the file is missing.
    func pdfURL(in bundle: Bundle = .main) -> URL? {
        bundle.url(forResource: pdf, withExtension: "pdf")
    }
}
